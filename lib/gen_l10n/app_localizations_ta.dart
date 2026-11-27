// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appName => 'கோடெக்ஸ்';

  @override
  String get codyTitle => 'கோடி தான்';

  @override
  String get codySubtitle => 'ஸ்வைப் செய்வதன் மூலம் புதிய கதைகளைக் கண்டறியவும்';

  @override
  String get publish => 'வெளியிடு';

  @override
  String get selectStoryOptional =>
      '1. கதையைத் தேர்ந்தெடுக்கவும் (விரும்பினால்)';

  @override
  String get noStoryNeeded =>
      'உங்கள் இடுகையை ஒரு கதையுடன் இணைக்க வேண்டியதில்லை.';

  @override
  String get independentPost => 'சுதந்திர பதவி';

  @override
  String get selectColor => 'வண்ணத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get sendMessage => 'செய்தியாக அனுப்பவும்';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nகோடெக்ஸ் பயன்பாட்டில் இந்த சிறந்த கோடியைக் கண்டுபிடித்தேன்! ✨\nஇப்போது பதிவிறக்கவும்: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'கோடியை உருவாக்கவும்';

  @override
  String get livePreview => 'நேரடி முன்னோட்டம்';

  @override
  String get quoteHint => 'ஒரு அற்புதமான மேற்கோளை இங்கே எழுதுங்கள்...';

  @override
  String get gradientPresets => 'கிரேடியன்ட் முன்னமைவுகள்';

  @override
  String get codySuccess => 'கோடி வெற்றிகரமாக சேர்க்கப்பட்டது! 🎉';

  @override
  String get codyEmpty => 'இன்னும் கோடிகள் இல்லை.';

  @override
  String get saved => 'சேமிக்கப்பட்டது';

  @override
  String get savedTeasersSubtitle => 'உங்கள் சேமித்த இடுகைகள்';

  @override
  String get noSavedTeasers =>
      'நீங்கள் இதுவரை எந்த இடுகைகளையும் சேமிக்கவில்லை.';

  @override
  String get readingList => 'வாசிப்பு பட்டியல்';

  @override
  String get premiumMembership => 'பிரீமியம் உறுப்பினர்';

  @override
  String get premiumBenefit => 'வரம்பற்ற வாசிப்பு மற்றும் எழுதுதல்';

  @override
  String get readingHistory => 'வரலாறு படித்தல்';

  @override
  String get coinStore => 'நாணயக் கடை';

  @override
  String get dayMode => 'நாள் முறை';

  @override
  String get nightMode => 'இரவு முறை';

  @override
  String get helpSupport => 'உதவி & ஆதரவு';

  @override
  String get shareApp => 'ஆப்ஸைப் பகிரவும்';

  @override
  String get viewProfile => 'சுயவிவரத்தைக் காண்க';

  @override
  String get shareAppText =>
      'கோடெக்ஸ் - கதை படித்தல் & எழுதும் தளம்\n\nஆயிரக்கணக்கான கதைகளைக் கண்டுபிடி, சொந்தமாக எழுதுங்கள்!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'கண்டறியவும்';

  @override
  String get noDiscoverContent => 'இதுவரை கண்டறிய எந்த உள்ளடக்கமும் இல்லை.';

  @override
  String sharedTeaser(String title) {
    return 'ஒரு கோடியைப் பகிர்ந்துள்ளார்: $title';
  }

  @override
  String sentTo(String name) {
    return '$name க்கு அனுப்பப்பட்டது';
  }

  @override
  String get sendToFriend => 'நண்பருக்கு அனுப்புங்கள்';

  @override
  String get searchFriend => 'நண்பர்களைத் தேடு...';

  @override
  String get ok => 'சரி';

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get delete => 'நீக்கு';

  @override
  String error(String errorMessage) {
    return 'பிழை: $errorMessage';
  }

  @override
  String get loading => 'ஏற்றுகிறது...';

  @override
  String get trendingStories => 'டிரெண்டிங் கதைகள் 🔥';

  @override
  String get bestOfWeek => 'வாரத்தின் சிறந்தது';

  @override
  String get bestOfWeekDesc => 'இந்த வாரம் அதிகம் படித்தது';

  @override
  String get hiddenGems => 'மறைக்கப்பட்ட ரத்தினங்கள்';

  @override
  String get hiddenGemsDesc => 'கண்டுபிடிக்க காத்திருக்கிறது';

  @override
  String get shortAndSweet => 'குறுகிய மற்றும் இனிமையானது';

  @override
  String get shortAndSweetDesc => 'ஒரே அமர்வில் முடிக்கக்கூடிய கதைகள்';

  @override
  String get featuredCollections => 'சிறப்புத் தொகுப்புகள்';

  @override
  String get freshAuthors => 'புதிய ஆசிரியர்கள் 🌟';

  @override
  String get waitingToBeDiscovered => 'கண்டுபிடிக்க காத்திருக்கிறது 💎';

  @override
  String get whatsYourMood => 'உங்கள் மனநிலை என்ன?';

  @override
  String get moodSad => 'வருத்தம்';

  @override
  String get moodExciting => 'பரபரப்பானது';

  @override
  String get moodRomantic => 'காதல்';

  @override
  String get moodScary => 'பயங்கரமான';

  @override
  String get moodRelaxing => 'ஓய்வெடுக்கிறது';

  @override
  String get moodMysterious => 'மர்மமான';

  @override
  String get moodFunny => 'வேடிக்கையானது';

  @override
  String get processing => 'செயலாக்குகிறது...';

  @override
  String get save => 'சேமிக்கவும்';

  @override
  String get update => 'புதுப்பிக்கவும்';

  @override
  String get add => 'சேர்';

  @override
  String get close => 'மூடு';

  @override
  String get send => 'அனுப்பு';

  @override
  String get share => 'பகிரவும்';

  @override
  String get message => 'செய்தி';

  @override
  String get linkCopied => 'இணைப்பு கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get edit => 'திருத்தவும்';

  @override
  String get remove => 'அகற்று';

  @override
  String get unknown => 'தெரியவில்லை';

  @override
  String get status => 'நிலை';

  @override
  String get reject => 'நிராகரிக்கவும்';

  @override
  String get pay => 'செலுத்து';

  @override
  String get price => 'விலை';

  @override
  String get yes => 'ஆம்';

  @override
  String get no => 'இல்லை';

  @override
  String get all => 'அனைத்து';

  @override
  String loginFailed(String error) {
    return 'உள்நுழைவு தோல்வி: $error';
  }

  @override
  String generalError(String message) {
    return 'பொதுவான பிழை: $message';
  }

  @override
  String get googleUser => 'Google பயனர்';

  @override
  String get defaultBioReader => 'வணக்கம், நான் ஒரு புதிய வாசகர்!';

  @override
  String get defaultBioWriter => 'வணக்கம், நான் ஒரு புதிய எழுத்தாளர்!';

  @override
  String get fillAllFields => 'அனைத்து துறைகளையும் நிரப்பவும்.';

  @override
  String get ageRestrictionError =>
      'இந்தப் பயன்பாட்டைப் பயன்படுத்த உங்களுக்கு குறைந்தது 13 வயது இருக்க வேண்டும்.';

  @override
  String get unknownError => 'பிழை ஏற்பட்டது, மீண்டும் முயற்சிக்கவும்.';

  @override
  String get login => 'உள்நுழைக';

  @override
  String get signup => 'பதிவு செய்யவும்';

  @override
  String get email => 'மின்னஞ்சல்';

  @override
  String get invalidEmail => 'தவறான மின்னஞ்சல் முகவரியை உள்ளிட்டுள்ளீர்கள்.';

  @override
  String get username => 'பயனர் பெயர்';

  @override
  String get usernameHint => 'எ.கா: புத்தகப்புழு';

  @override
  String get usernameLengthError => 'குறைந்தது 4 எழுத்துகள்.';

  @override
  String get usernameSpaceError => 'இடைவெளிகளைக் கொண்டிருக்க முடியாது.';

  @override
  String get password => 'கடவுச்சொல்';

  @override
  String get passwordLengthError => 'குறைந்தது 6 எழுத்துகள்.';

  @override
  String get gender => 'பாலினம்';

  @override
  String get female => 'பெண்';

  @override
  String get male => 'ஆண்';

  @override
  String get preferNotToSay => 'சொல்லாமல் இருக்க விருப்பம்';

  @override
  String get birthDate => 'பிறந்த தேதி';

  @override
  String get select => 'தேர்ந்தெடு';

  @override
  String get or => 'அல்லது';

  @override
  String get google => 'கூகுள்';

  @override
  String get noAccountSignup => 'கணக்கு இல்லையா? பதிவு செய்யவும்';

  @override
  String get haveAccountLogin => 'ஏற்கனவே கணக்கு உள்ளதா? உள்நுழைக';

  @override
  String get oneLastStep => 'ஒரு கடைசி படி! 🎉';

  @override
  String get completeInfoToContinue =>
      'தொடர, உங்கள் தகவலைப் பூர்த்தி செய்யவும்.';

  @override
  String get chooseUsername => 'பயனர்பெயரை தேர்வு செய்யவும்';

  @override
  String get completeRegistration => 'முழுமையான பதிவு';

  @override
  String get loginNeededTitle => 'உள்நுழைவு தேவை';

  @override
  String get loginNeededSubtitle =>
      'இந்த செயலைச் செய்ய நீங்கள் உள்நுழைய வேண்டும்.';

  @override
  String get signInWithGoogle => 'Google மூலம் உள்நுழையவும்';

  @override
  String get signInWithApple => 'ஆப்பிள் மூலம் உள்நுழையவும்';

  @override
  String get otherLoginOptions => 'பிற உள்நுழைவு விருப்பங்கள்';

  @override
  String get writerPortal => 'எழுத்தாளர் போர்டல்';

  @override
  String get continuingStories => 'நடந்து கொண்டிருக்கிறது';

  @override
  String get completedStories => 'முடிக்கப்பட்டது';

  @override
  String get saving => 'சேமிக்கிறது...';

  @override
  String get storyPublished => 'கதை வெளியிடப்பட்டது!';

  @override
  String get draftCreated => 'வரைவு உருவாக்கப்பட்டது!';

  @override
  String get writeNewStory => 'புதிய கதையை எழுதுங்கள்';

  @override
  String get noCompletedStories =>
      'உங்களிடம் இன்னும் முடிக்கப்பட்ட கதைகள் எதுவும் இல்லை.';

  @override
  String get noStoriesYet => 'உங்களிடம் இன்னும் கதைகள் எதுவும் இல்லை.';

  @override
  String get untitled => 'பெயரிடப்படாதது';

  @override
  String get draft => 'வரைவு';

  @override
  String get createNewStory => 'புதிய கதையை உருவாக்கவும்';

  @override
  String get create => 'உருவாக்கு';

  @override
  String get selectCover => 'அட்டையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get storyTitleLabel => 'கதை தலைப்பு';

  @override
  String get categoriesLabel => 'வகைகள் (1ஐ மட்டும் தேர்ந்தெடுக்கவும்)';

  @override
  String get selectCategory => 'வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get selectCategorySingle => 'வகையைத் தேர்ந்தெடு (மட்டும் 1)';

  @override
  String get heroes => 'ஹீரோக்கள்';

  @override
  String get addCharacterName => 'எழுத்தின் பெயரைச் சேர்க்கவும்';

  @override
  String get targetAudience => 'இலக்கு பார்வையாளர்கள்';

  @override
  String get adultLabel => 'வயது வந்தோர் (18+)';

  @override
  String get descriptionIntro => 'விளக்கம் / அறிமுகம்';

  @override
  String get writeIntroWithAI => 'AI உடன் அறிமுகத்தை எழுதுங்கள்';

  @override
  String get summaryHint =>
      'வாசகர்களை ஈர்க்கும் ஒரு அறிமுகம் அல்லது சுருக்கத்தை எழுதுங்கள்...';

  @override
  String get addTagHint => 'குறியைச் சேர் (Enter ஐ அழுத்தவும்)';

  @override
  String get copyrights => 'காப்புரிமைகள்';

  @override
  String get copyrightType => 'காப்புரிமை வகை';

  @override
  String get allRightsReserved => 'அனைத்து உரிமைகளும் பாதுகாக்கப்பட்டவை';

  @override
  String get allRightsReservedDesc =>
      'இந்த படைப்பிற்கான அனைத்து உரிமைகளும் ஆசிரியருக்கு சொந்தமானது. அதன் எந்தப் பகுதியையும் அனுமதியின்றி மீண்டும் உருவாக்க முடியாது.';

  @override
  String get publicDomain => 'பொது டொமைன்';

  @override
  String get publicDomainDesc =>
      'இந்தப் படைப்பு பதிப்புரிமைக் கட்டுப்பாடுகள் அற்றது. யார் வேண்டுமானாலும் பயன்படுத்தலாம், மாற்றலாம் மற்றும் விநியோகிக்கலாம்.';

  @override
  String get creativeCommonsAttribution => 'கிரியேட்டிவ் காமன்ஸ் (பண்பு)';

  @override
  String get creativeCommonsAttributionDesc =>
      'மற்றவர்கள் இந்த படைப்பை ஆசிரியருக்கு தகுந்த மரியாதை கொடுக்கும் வரை பகிர்ந்து கொள்ளலாம் மற்றும் மாற்றியமைக்கலாம்.';

  @override
  String get creativeCommonsNonCommercial => 'கிரியேட்டிவ் காமன்ஸ் (வணிகமற்ற)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'மற்றவர்கள் இந்த வேலையை வணிக நோக்கங்களுக்காக மட்டுமே, கிரெடிட்டுடன் பகிர்ந்து கொள்ளலாம் மற்றும் மாற்றியமைக்கலாம்.';

  @override
  String get copyrightAccept =>
      'நான் பதிப்புரிமை விதிகளைப் படித்தேன், எனது கதை அசல் என்பதை ஒப்புக்கொள்கிறேன்.';

  @override
  String get aiRequirementWarning =>
      'AIக்கான தலைப்பு, வகை மற்றும் குறைந்தது ஒரு எழுத்தையாவது உள்ளிடவும்.';

  @override
  String get aiGenerating => 'AI கதை அறிமுகத்தை எழுதுகிறது... 🤖';

  @override
  String get introCreated => 'அறிமுகம் உருவாக்கப்பட்டது! ✨';

  @override
  String get aiNoResponse => 'AI பதிலளிக்க முடியவில்லை.';

  @override
  String get draftManagement => 'வரைவு மேலாண்மை';

  @override
  String get published => 'வெளியிடப்பட்டது';

  @override
  String get completed => 'முடிக்கப்பட்டது';

  @override
  String get storyCompletedMsg =>
      'கதை முடிந்ததாகக் குறிக்கப்படும்.\nகதை முடிந்துவிட்டது, புதிய அத்தியாயங்கள் வராது என்பதை இது காட்டுகிறது.\n\nகதை \'முடிந்தது\' தாவலுக்கு நகரும்.';

  @override
  String get storyContinuingMsg =>
      'கதை நடப்பதாகக் குறிக்கப்பட்டு, \'நடந்து கொண்டிருக்கிறது\' தாவலுக்கு நகர்த்தப்படும்.';

  @override
  String get completeStoryQuestion => 'முழுமையான கதையா?';

  @override
  String get continueStoryQuestion => 'கதையைத் தொடரவா?';

  @override
  String get storyCompletedSuccess => 'கதை முடிந்தது! 🎉';

  @override
  String get storyReactivated => 'கதை மீண்டும் இயக்கப்பட்டது.';

  @override
  String get editStoryDetails => 'கதை விவரங்களைத் திருத்தவும்';

  @override
  String get isStoryPaidQuestion => 'இந்தக் கதைக்கு பணம் கிடைக்குமா?';

  @override
  String get publishing => 'வெளியிடுகிறது...';

  @override
  String get storyPublishedSuccess => 'கதை வெளியிடப்பட்டது!';

  @override
  String get chapterUpdated => 'அத்தியாயம் புதுப்பிக்கப்பட்டது!';

  @override
  String get chapterAdded => 'அத்தியாயம் சேர்க்கப்பட்டது';

  @override
  String get wordCountBonus => '🌟 1000+ வார்த்தைகள்! புள்ளிகள் பெற்றார்.';

  @override
  String get chapterDeleted => 'அத்தியாயம் நீக்கப்பட்டது.';

  @override
  String get deleteStoryQuestion => 'கதையை நீக்கவா?';

  @override
  String get deleteStoryWarning =>
      'இந்தச் செயலைச் செயல்தவிர்க்க முடியாது.\n\n- தரவுத்தளத்திலிருந்து கதை நீக்கப்படும்.\n- அனைத்து அத்தியாயங்களும் நீக்கப்படும்.\n- இது வாசகர்களின் நூலகங்களிலிருந்து அகற்றப்படும்.\n\nநீங்கள் உறுதியாக இருக்கிறீர்களா?';

  @override
  String get yesDelete => 'ஆம், நீக்கு';

  @override
  String get generalStats => 'பொது புள்ளிவிவரங்கள்';

  @override
  String get totalWords => 'மொத்த வார்த்தைகள்';

  @override
  String get totalComments => 'மொத்த கருத்துகள்';

  @override
  String get totalLikes => 'மொத்த விருப்பங்கள்';

  @override
  String get readDuration => 'படிக்கும் காலம்';

  @override
  String get chapterInteractionAnalysis => 'அத்தியாயம் தொடர்பு பகுப்பாய்வு';

  @override
  String get mostRatedChapter => 'மிகவும் மதிப்பிடப்பட்ட அத்தியாயம்';

  @override
  String get mostCommentedChapter => 'மிகவும் கருத்துரைக்கப்பட்ட அத்தியாயம்';

  @override
  String get scopeAnalysis => 'ஸ்கோப் பகுப்பாய்வு';

  @override
  String get longestChapter => 'மிக நீண்ட அத்தியாயம்';

  @override
  String get shortestChapter => 'குறுகிய அத்தியாயம்';

  @override
  String get noData => 'தரவு இல்லை';

  @override
  String get noChaptersAdded =>
      'இன்னும் அத்தியாயங்கள் எதுவும் சேர்க்கப்படவில்லை.';

  @override
  String get scheduled => 'திட்டமிடப்பட்டது';

  @override
  String get publishToAddChapters =>
      'அத்தியாயங்களைச் சேர்க்க முதலில் கதையை வெளியிடவும்.';

  @override
  String get writeNewChapter => 'புதிய அத்தியாயத்தை எழுதுங்கள்';

  @override
  String get untitledChapter => 'பெயரிடப்படாத அத்தியாயம்';

  @override
  String get editorLoadError => 'எடிட்டர் ஏற்றுவதில் பிழை';

  @override
  String get chapterUpper => 'அத்தியாயம்';

  @override
  String get aiWriterAssistant => '✨ AI எழுத்தாளர் உதவியாளர்';

  @override
  String get continueStory => 'கதையைத் தொடரவும்';

  @override
  String get aiContinueDesc =>
      'முந்தைய அத்தியாயங்களை பகுப்பாய்வு செய்து தொடர்கிறது.';

  @override
  String get createDraftScene => 'வரைவு / காட்சியை உருவாக்கவும்';

  @override
  String get aiDraftDesc =>
      'தலைப்பு மற்றும் கதாபாத்திரங்களை கொடுங்கள், காட்சியை உருவாக்குங்கள்.';

  @override
  String get fixGrammar => 'இலக்கணம் மற்றும் ஓட்டத்தை சரிசெய்யவும்';

  @override
  String get aiFixDesc => 'தற்போதைய உரையைத் திருத்துகிறது.';

  @override
  String get sceneCreator => 'காட்சியை உருவாக்கியவர்';

  @override
  String get sceneTopic => 'காட்சி தலைப்பு / நிகழ்வு';

  @override
  String get sceneTopicHint =>
      'உதாரணம்: அகமது ஒரு பழைய மார்பைக் கண்டுபிடித்தார்...';

  @override
  String get sceneCharacters => 'காட்சியில் பாத்திரங்கள்';

  @override
  String get sceneCharactersHint => 'உதாரணம்: அகமது, அய்ஸ்...';

  @override
  String get aiReadingHistory =>
      'கடந்த அத்தியாயங்களைப் படித்து, தொடர்கிறேன்... 📖';

  @override
  String get storyContinued => 'கதை தொடர்ந்தது! ✨';

  @override
  String get turkish => 'துருக்கிய';

  @override
  String get english => 'ஆங்கிலம்';

  @override
  String get russian => 'ரஷ்யன்';

  @override
  String get german => 'ஜெர்மன்';

  @override
  String get french => 'பிரெஞ்சு';

  @override
  String get spanish => 'ஸ்பானிஷ்';

  @override
  String get italian => 'இத்தாலியன்';

  @override
  String get aiThinking => 'AI சிந்திக்கிறது... 🤖';

  @override
  String get added => 'சேர்க்கப்பட்டது';

  @override
  String get aiResults => 'AI முடிவுகள்';

  @override
  String get publishingOptions => 'பப்ளிஷிங் விருப்பங்கள்';

  @override
  String get publishNow => 'இப்போது வெளியிடவும்';

  @override
  String get publishNowDesc => 'அத்தியாயம் உடனடியாக தெரியும்.';

  @override
  String get schedulePublish => 'அட்டவணை வெளியிடு';

  @override
  String get schedulePublishDesc =>
      'தேதி மற்றும் நேரத்தைத் தேர்ந்தெடுக்க உருட்டவும்.';

  @override
  String get selectDate => 'தேதியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get deleteChapter => 'அத்தியாயத்தை நீக்கு';

  @override
  String get deleteChapterConfirm =>
      'இந்த அத்தியாயத்தை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get draftSaved => 'வரைவு சேமிக்கப்பட்டது.';

  @override
  String get editChapter => 'அத்தியாயத்தைத் திருத்தவும்';

  @override
  String get newChapter => 'புதிய அத்தியாயம்';

  @override
  String get chapterTitleLabel => 'அத்தியாயத்தின் தலைப்பு';

  @override
  String wordCount(int count) {
    return '$count வார்த்தைகள்';
  }

  @override
  String get attention => 'கவனம்!';

  @override
  String get seederWarning =>
      'இது தரவுத்தளத்தில் 50 பயனர்களையும் நூற்றுக்கணக்கான கதைகளையும் சேர்க்கும். தொடரவா?';

  @override
  String get seederSuccess => 'சோதனை தரவு வெற்றிகரமாக உருவாக்கப்பட்டது!';

  @override
  String get fixingData => 'தரவைச் சரிசெய்கிறது... காத்திருக்கவும்.';

  @override
  String get dataFixed =>
      'தரவு வெற்றிகரமாக சரி செய்யப்பட்டது! நீங்கள் இப்போது தேடலாம்.';

  @override
  String get logoUpdated => 'லோகோ புதுப்பிக்கப்பட்டது!';

  @override
  String get logoReset => 'இயல்புநிலை லோகோவிற்கு மீட்டமைக்கவும்.';

  @override
  String get paymentSuccess => 'பணம் செலுத்துதல் வெற்றிகரமாக உள்ளது.';

  @override
  String get requestRejected => 'கோரிக்கை நிராகரிக்கப்பட்டது';

  @override
  String get userVerified =>
      'பயனர் சரிபார்க்கப்பட்டது! ப்ளூ டிக் கொடுக்கப்பட்டது.';

  @override
  String get featuredLimitError =>
      'ஷோகேஸில் நீங்கள் 5 புத்தகங்களை மட்டுமே சேர்க்க முடியும்.';

  @override
  String get addedToFeatured => 'ஷோகேஸில் புத்தகம் சேர்க்கப்பட்டது!';

  @override
  String get removedFromFeatured => 'ஷோகேஸிலிருந்து புத்தகம் அகற்றப்பட்டது!';

  @override
  String get addNewPackage => 'புதிய தொகுப்பைச் சேர்க்கவும்';

  @override
  String get editPackage => 'தொகுப்பைத் திருத்தவும்';

  @override
  String get coinAmountHint => 'நாணயத் தொகை (எ.கா: 100)';

  @override
  String get priceHint => 'விலை (TL) (எ.கா: 39.99)';

  @override
  String get deleteConfirmation => 'உறுதிப்படுத்தலை நீக்கு';

  @override
  String get packageDeleteWarning =>
      'இந்த பேக்கேஜ் கடையில் இருந்து அகற்றப்படும்.';

  @override
  String get adminPanel => 'நிர்வாக குழு';

  @override
  String get dashboard => 'டாஷ்போர்டு';

  @override
  String get sales => 'விற்பனை';

  @override
  String get payments => 'கொடுப்பனவுகள்';

  @override
  String get approvals => 'ஒப்புதல்கள்';

  @override
  String get store => 'ஸ்டோர்';

  @override
  String get showcase => 'காட்சி பெட்டி';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get generalStatus => 'பொது நிலை';

  @override
  String get totalRevenue => 'மொத்த வருவாய்';

  @override
  String get totalExpense => 'மொத்த செலவு';

  @override
  String get netProfit => 'நிகர லாபம்';

  @override
  String get totalSales => 'மொத்த விற்பனை';

  @override
  String get paidRequests => 'கட்டண கோரிக்கைகள்';

  @override
  String get databaseTools => 'தரவுத்தள கருவிகள்';

  @override
  String get createTestData => 'சோதனைத் தரவை உருவாக்கு (50 பயனர்கள்)';

  @override
  String get fixData =>
      'தற்போதுள்ள தரவைச் சரிசெய்யவும் (முக்கிய வார்த்தைகளைச் சேர்க்கவும்)';

  @override
  String get searchNameOrEmail => 'பெயர் அல்லது மின்னஞ்சலைத் தேடவும்';

  @override
  String get noRecordFound => 'எந்த பதிவும் கிடைக்கவில்லை.';

  @override
  String get noRequests => 'மேல்முறையீடுகள் இல்லை.';

  @override
  String get noPendingRequests => 'நிலுவையில் உள்ள மேல்முறையீடுகள் இல்லை.';

  @override
  String get noEmail => 'மின்னஞ்சல் இல்லை';

  @override
  String get noPackagesAdd => 'தொகுப்புகள் இல்லை. சேர் (+)';

  @override
  String get codexCoin => 'கோடெக்ஸ் நாணயம்';

  @override
  String get searchBookTitle => 'புத்தகத்தின் தலைப்பு...';

  @override
  String get bookNotFound => 'புத்தகம் கிடைக்கவில்லை.';

  @override
  String showcaseNumber(int number) {
    return 'காட்சி எண்: $number';
  }

  @override
  String get addToShowcase => 'ஷோகேஸில் சேர்';

  @override
  String get full5of5 => 'முழு (5/5)';

  @override
  String get appearanceLogo => 'தோற்றம் & லோகோ';

  @override
  String get currentLogo => 'தற்போதைய லோகோ';

  @override
  String get uploadLogo => 'லோகோவைப் பதிவேற்றவும்';

  @override
  String get resetToDefault => 'இயல்புநிலைக்கு மீட்டமைக்கவும்';

  @override
  String logoSize(int size) {
    return 'லோகோ அளவு: ${size}px';
  }

  @override
  String get themeColors => 'தீம் நிறங்கள்';

  @override
  String get primaryColor => 'முதன்மை நிறம்';

  @override
  String get backgroundColor => 'பின்னணி நிறம்';

  @override
  String get pickColor => 'நிறத்தைத் தேர்ந்தெடுங்கள்';

  @override
  String get editorsChoice => 'ஆசிரியர் தேர்வு';

  @override
  String get readNow => 'இப்போது படிக்கவும்';

  @override
  String get storiesOfTheDay => 'அன்றைய கதைகள் 📅';

  @override
  String get completedStoriesSection => 'முடிக்கப்பட்ட கதைகள் ✅';

  @override
  String get codexPicks => 'கோடெக்ஸ் தேர்வுகள் ✨';

  @override
  String get immersiveStories => 'ஆழ்ந்த கதைகள் 😲';

  @override
  String get codexOriginals => 'கோடெக்ஸ் அசல்கள்';

  @override
  String get popularTrend => 'பிரபலமான & பிரபலம்';

  @override
  String get browseCategories => 'வகைகளை உலாவுக';

  @override
  String get homeTab => 'வீடு';

  @override
  String get exploreTab => 'ஆராயுங்கள்';

  @override
  String get writeTab => 'எழுது';

  @override
  String get libraryTab => 'நூலகம்';

  @override
  String get profileTab => 'சுயவிவரம்';

  @override
  String get codexAiEnabled => 'கோடெக்ஸ் AI இயக்கப்பட்டது';

  @override
  String get aiRequirementTitle => '💡 கணினி தேவைகள்';

  @override
  String get aiRequirementBody =>
      'கோடெக்ஸ் AI என்பது உயர்-செயல்திறன் நுண்ணறிவு ஆகும், இது கதை பாத்திரங்களுடன் நிகழ்நேர தொடர்புகளை அனுமதிக்கிறது. சிறந்த அனுபவத்திற்கு, பின்வரும் விவரக்குறிப்புகளைப் பரிந்துரைக்கிறோம்:';

  @override
  String get aiWarningRisk =>
      '⚠️ எச்சரிக்கை: தேவைக்குக் குறைவான சாதனங்கள் தாமதம் அல்லது எதிர்பாராத செயலிழப்புகளை சந்திக்கலாம்.';

  @override
  String get aiMinRam =>
      '• குறைந்தபட்சம் 4ஜிபி ரேம் (6ஜிபி+ பரிந்துரைக்கப்படுகிறது)';

  @override
  String get aiGpuRequired => '• OpenCL ஆதரவுடன் GPU';

  @override
  String get startAiChat => 'AI அரட்டையைத் தொடங்கவும்';

  @override
  String get writersOfWeek => 'வாரத்தின் எழுத்தாளர்கள்';

  @override
  String get mostActive => 'மிகவும் செயலில்';

  @override
  String get continueReading => 'தொடர்ந்து படிக்கவும்';

  @override
  String get whereYouLeftOff => 'நீங்கள் விட்டுச் சென்ற இடம்';

  @override
  String get noStories => 'இன்னும் கதைகள் இல்லை.';

  @override
  String get writersFlow => 'எழுத்தாளர்களின் ஓட்டம்';

  @override
  String get storyDownloading => 'கதை பதிவிறக்கம்...';

  @override
  String get downloadComplete => 'பதிவிறக்கம் முடிந்தது!';

  @override
  String get deleteConfirmationTitle => 'நீக்கவா?';

  @override
  String get deleteConfirmationBody =>
      'இந்தக் கதை உங்கள் சாதனத்திலிருந்து நீக்கப்படும்.';

  @override
  String get downloadsDeleted => 'பதிவிறக்கங்கள் நீக்கப்பட்டன.';

  @override
  String get addedToLibrary => 'நூலகத்தில் சேர்க்கப்பட்டது!';

  @override
  String get removedFromLibrary => 'நூலகத்திலிருந்து அகற்றப்பட்டது.';

  @override
  String get offlineWarning =>
      'இணையம் இல்லை மற்றும் கதை பதிவிறக்கம் செய்யப்படவில்லை.';

  @override
  String get offlineSelectChapter =>
      'ஆஃப்லைன் பயன்முறை: ஒரு அத்தியாயத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get noChapters => 'இன்னும் அத்தியாயங்கள் இல்லை.';

  @override
  String get chapter => 'அத்தியாயம்';

  @override
  String get chapters => 'அத்தியாயங்கள்';

  @override
  String get chapterNotDownloaded =>
      'இந்த அத்தியாயம் பதிவிறக்கம் செய்யப்படவில்லை!';

  @override
  String get lockedChapter => 'பூட்டப்பட்ட அத்தியாயம்';

  @override
  String get lockedContentWarning =>
      'இது ஒரு கோடெக்ஸ் அசல் உள்ளடக்கம். படிக்க நீங்கள் திறக்க வேண்டும்.';

  @override
  String get unlock => 'திறக்கவும்';

  @override
  String get unlockCost => 'விலை: 5 நாணயங்கள்';

  @override
  String get chapterUnlockedEnjoy => 'அத்தியாயம் திறக்கப்பட்டது! மகிழுங்கள்.';

  @override
  String get insufficientCoins => 'போதுமான நாணயங்கள் இல்லை';

  @override
  String get insufficientCoinsBody =>
      'உங்களிடம் போதுமான இருப்பு இல்லை. கடைக்குச் செல்லவா?';

  @override
  String get goToStore => 'கடைக்குச் செல்லவும்';

  @override
  String get tipSent => 'உதவிக்குறிப்பு அனுப்பப்பட்டது!';

  @override
  String get supportAuthor => 'ஆதரவு ஆசிரியர்';

  @override
  String get supportAuthorBody =>
      'இந்தக் கதை உங்களுக்குப் பிடித்திருந்தால், ஆசிரியருக்கு ஆதரவாக நாணயங்களை அனுப்பலாம்.';

  @override
  String get likes => 'விரும்புகிறது';

  @override
  String get comments => 'கருத்துகள்';

  @override
  String get views => 'காட்சிகள்';

  @override
  String get readingTime => 'நிமிடம் படித்தேன்';

  @override
  String get offlineMode => 'ஆஃப்லைன் பயன்முறை';

  @override
  String get storyDownloadedOfflineMsg =>
      'இந்தக் கதை பதிவிறக்கம் செய்யப்பட்டது. நீங்கள் படிக்க ஆரம்பிக்கலாம்.';

  @override
  String get deleteOfflineData => 'கதையை நீக்கு (ஆஃப்லைன் தரவு)';

  @override
  String get noInternetOrStoryNotFound => 'இணையம் அல்லது கதை கிடைக்கவில்லை.';

  @override
  String get author => 'ஆசிரியர்';

  @override
  String get noSummary => 'சுருக்கம் இல்லை.';

  @override
  String get summary => 'சுருக்கம்';

  @override
  String get characters => 'ஹீரோக்கள்';

  @override
  String get adultWarning => 'வயது வந்தோர் (18+)';

  @override
  String get general => 'பொது';

  @override
  String get copyrightUnknown => 'பதிப்புரிமை தெரியவில்லை';

  @override
  String get startReading => 'படிக்கத் தொடங்குங்கள்';

  @override
  String get youMayAlsoLike => 'நீங்களும் விரும்பலாம்';

  @override
  String get cost5Coins => 'விலை: 5 நாணயங்கள்';

  @override
  String get chapterUnlockedMsg => 'அத்தியாயம் திறக்கப்பட்டது! மகிழுங்கள்.';

  @override
  String get tipSentMsg => 'உதவிக்குறிப்பு அனுப்பப்பட்டது!';

  @override
  String get downloadCompleteMsg => 'பதிவிறக்கம் முடிந்தது!';

  @override
  String get insufficientBalance => 'போதாத இருப்பு';

  @override
  String get tipSentSuccess => 'உதவிக்குறிப்பு அனுப்பப்பட்டது! 🎉';

  @override
  String get chapterLockedTitle => 'அத்தியாயம் பூட்டப்பட்டது';

  @override
  String get chapterLockedDesc =>
      'இந்த கோடெக்ஸ் அசல் அத்தியாயத்தைப் படிக்க நீங்கள் திறக்க வேண்டும்.';

  @override
  String get unlockWith5Coins => '5 நாணயங்களுடன் திறக்கவும்';

  @override
  String get addInlineComment => 'இன்லைன் கருத்தைச் சேர்க்கவும்';

  @override
  String get commentedText => 'கருத்துரை உரை:';

  @override
  String get yourComment => 'உங்கள் கருத்து:';

  @override
  String get writeYourOpinion => 'உங்கள் கருத்தை எழுதுங்கள்...';

  @override
  String get saveComment => 'கருத்தைச் சேமிக்கவும்';

  @override
  String get inlineCommentSaved => 'இன்லைன் கருத்து சேமிக்கப்பட்டது!';

  @override
  String get chapterComments => 'அத்தியாயத்தின் கருத்துகள்';

  @override
  String get inlineComments => 'இன்லைன் கருத்துகள்';

  @override
  String get beFirstToComment => 'முதலில் கருத்து தெரிவிக்கவும்!';

  @override
  String get noInlineComments =>
      'இதுவரை இன்லைன் கருத்துகள் இல்லை. ஒன்றைச் சேர்க்க உரையைத் தேர்ந்தெடுக்கவும்!';

  @override
  String get writeChapterComment => 'உங்கள் கருத்தை எழுதுங்கள்...';

  @override
  String get commentSent => 'கருத்து அனுப்பப்பட்டது!';

  @override
  String get appearanceSettings => 'தோற்ற அமைப்புகள்';

  @override
  String get theme => 'தீம்';

  @override
  String get dayTheme => 'நாள்';

  @override
  String get sepiaTheme => 'செபியா';

  @override
  String get nightTheme => 'இரவு';

  @override
  String get fontSize => 'எழுத்துரு அளவு';

  @override
  String get fontType => 'எழுத்துரு வகை';

  @override
  String get defaultFont => 'இயல்புநிலை';

  @override
  String get serifFont => 'செரிஃப்';

  @override
  String get monospaceFont => 'மோனோஸ்பேஸ்';

  @override
  String get supportWriterTitle => 'ஆதரவு எழுத்தாளர் 🎁';

  @override
  String get supportWriterDesc =>
      'ஆசிரியருக்கு நன்றி தெரிவிக்க நாணயங்களை அனுப்பவும்.';

  @override
  String get editProfile => 'சுயவிவரத்தைத் திருத்து';

  @override
  String get setProfilePic => 'சுயவிவரப் படத்தை அமைக்கவும்';

  @override
  String get setCoverPic => 'அட்டைப் படத்தை அமைக்கவும்';

  @override
  String get usernameError =>
      'பயனர்பெயரில் குறைந்தது 4 எழுத்துகள் இருக்க வேண்டும் மற்றும் இடைவெளிகள் இல்லாமல் இருக்க வேண்டும்.';

  @override
  String get basicInfo => 'அடிப்படை தகவல்';

  @override
  String get displayName => 'NAME ஐக் காட்டு';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'விவரங்கள்';

  @override
  String get location => 'இடம்';

  @override
  String get birthDateLabel => 'பிறந்த தேதி (DD-MM-YYYY)';

  @override
  String get writingStyle => 'எழுதும் நடை';

  @override
  String get website => 'இணையதளம்';

  @override
  String get favGenre => 'பிடித்த வகை';

  @override
  String get updateFullStory => 'முழு கதையையும் புதுப்பிக்கவும்';

  @override
  String get updated => 'புதுப்பிக்கப்பட்டது!';

  @override
  String get writerWallet => 'எழுத்தாளர் வாலட் 💰';

  @override
  String get pleaseLogin => 'உள்நுழையவும்.';

  @override
  String get walletNotFound => 'வாலட் தரவு கிடைக்கவில்லை.';

  @override
  String get activateWallet => 'Wallet ஐ இயக்கவும்';

  @override
  String get totalEarnings => 'மொத்த வருவாய்';

  @override
  String get earned => 'சம்பாதித்தது';

  @override
  String get commission => 'கமிஷன்';

  @override
  String get net => 'நிகர';

  @override
  String get withdrawMoney => 'பணத்தை திரும்பப் பெறுங்கள்';

  @override
  String get lastTransactions => 'கடைசி பரிவர்த்தனைகள்';

  @override
  String get noTransactions => 'இதுவரை பரிவர்த்தனைகள் இல்லை.';

  @override
  String get boughtChapter => 'ஒரு அத்தியாயம் வாங்கினார்';

  @override
  String get withdrawalRequest => 'திரும்பப் பெறுதல் கோரிக்கை';

  @override
  String withdrawableAmount(double amount) {
    return 'திரும்பப் பெறக்கூடியது: $amount ₺';
  }

  @override
  String get fullName => 'முழுப் பெயர்';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'தொகை (TL)';

  @override
  String get submitRequest => 'கோரிக்கையை சமர்ப்பிக்கவும்';

  @override
  String get requestReceived => 'திரும்பப் பெறுவதற்கான கோரிக்கை பெறப்பட்டது!';

  @override
  String get newFollower => 'புதிய பின்தொடர்பவர் 🎉';

  @override
  String get startedFollowingYou => 'உன்னைப் பின்தொடர ஆரம்பித்தேன்!';

  @override
  String get unfollow => 'பின்தொடர வேண்டாம்';

  @override
  String get follow => 'பின்பற்றவும்';

  @override
  String get weeklyRank => 'வாராந்திர ரேங்க்';

  @override
  String youAreRanked(int rank) {
    return 'நீங்கள் #$rank தரவரிசையில் உள்ளீர்கள்';
  }

  @override
  String get readingStats => 'படிக்கும் புள்ளிவிவரங்கள்';

  @override
  String get words => 'வார்த்தைகள்';

  @override
  String get books => 'புத்தகங்கள்';

  @override
  String get points => 'புள்ளிகள்';

  @override
  String get streak => 'ஸ்ட்ரீக்';

  @override
  String get badgeCollection => 'பேட்ஜ் சேகரிப்பு';

  @override
  String get favGenres => 'பிடித்த வகைகள்';

  @override
  String get viewTable => 'அட்டவணையைப் பார்க்கவும்';

  @override
  String get stories => 'கதைகள்';

  @override
  String get boards => 'பலகைகள்';

  @override
  String get achievements => 'சாதனைகள்';

  @override
  String get about => 'பற்றி';

  @override
  String get addNewPhoto => 'புதிய புகைப்படத்தைச் சேர்க்கவும்';

  @override
  String get uploading => 'பதிவேற்றுகிறது...';

  @override
  String get boardEmpty => 'பலகை காலி';

  @override
  String get sharePhoto => 'புகைப்படத்தைப் பகிரவும்';

  @override
  String get writeDescription => 'விளக்கம் எழுது...';

  @override
  String get fastUploadStarted => 'விரைவான பதிவேற்றம் தொடங்கியது...';

  @override
  String get success => 'வெற்றி!';

  @override
  String get deletePhotoWarning =>
      'இந்தப் படம் உங்கள் போர்டில் இருந்து நிரந்தரமாக நீக்கப்படும்.';

  @override
  String get photoDeleted => 'புகைப்படம் நீக்கப்பட்டது.';

  @override
  String get wordHunter => 'வார்த்தை வேட்டைக்காரன்';

  @override
  String get chapterBeast => 'அத்தியாயம் மிருகம்';

  @override
  String get masterWriter => 'மாஸ்டர் ரைட்டர்';

  @override
  String get wordWizard => 'வார்த்தை வழிகாட்டி';

  @override
  String get commentator => 'வர்ணனையாளர்';

  @override
  String get critic => 'விமர்சகர்';

  @override
  String get phenomenon => 'நிகழ்வு';

  @override
  String get explorer => 'எக்ஸ்ப்ளோரர்';

  @override
  String get streakCatcher => 'ஸ்ட்ரீக் கேட்சர்';

  @override
  String get librarian => 'நூலகர்';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' இல் கதைகள் இல்லை.';
  }

  @override
  String get messages => 'செய்திகள்';

  @override
  String get noMessagesYet => 'இதுவரை செய்திகள் இல்லை.';

  @override
  String get searchUser => 'பயனர் தேடு...';

  @override
  String get userNotFound => 'பயனர் கிடைக்கவில்லை';

  @override
  String get noChatHistory => 'வரலாறு இல்லை. வணக்கம் சொல்லுங்கள்! 👋';

  @override
  String get photoMessage => '📷 புகைப்படம்';

  @override
  String get writeMessage => 'செய்தியை எழுது...';

  @override
  String get rooms => 'அறைகள்';

  @override
  String get pinnedMessages => 'பின் செய்யப்பட்ட செய்திகள்';

  @override
  String slowModeHint(int count) {
    return 'மெதுவான பயன்முறை செயலில் உள்ளது (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName இல் செய்தி...';
  }

  @override
  String get searchMessagesHint => 'செய்திகளில் தேடு...';

  @override
  String get channelType => 'சேனல் வகை';

  @override
  String get generalChannel => 'பொது (அனைவரும் இடுகையிடலாம்)';

  @override
  String get announcementChannel => 'அறிவிப்பு சேனல்';

  @override
  String get onlyAdminsCanPost => 'நிர்வாகிகள் மட்டுமே இடுகையிட முடியும்.';

  @override
  String get channelName => 'சேனல் பெயர்';

  @override
  String get readingBuddy => 'படிக்கும் நண்பா';

  @override
  String get matchModeClosed => 'போட்டி முறை மூடப்பட்டது';

  @override
  String get matchModeDesc =>
      'உங்களைப் போன்ற புத்தகங்களைப் படிக்கும் நபர்களைச் சந்திக்க மேட்ச் சிஸ்டத்தை இயக்கவும்.\n\nஉங்கள் புகைப்படங்களும் ஆர்வங்களும் உங்கள் அட்டையாகச் செயல்படும்.';

  @override
  String get startMatching => 'பொருத்தத்தைத் தொடங்கவும்';

  @override
  String get whoAreYouLookingFor => 'யாரைத் தேடுகிறீர்கள்?';

  @override
  String get everyone => 'அனைவரும்';

  @override
  String get matchFound => '🔥 போட்டி கிடைத்தது!';

  @override
  String matchedWith(String name) {
    return 'நீங்கள் $name உடன் பொருந்தினீர்கள்!';
  }

  @override
  String get startChattingDesc =>
      'நீங்கள் செய்திகள் திரையில் அரட்டையடிக்கத் தொடங்கலாம்.';

  @override
  String get keepSwiping => 'ஸ்வைப் செய்து கொண்டே இருங்கள்';

  @override
  String get writeMessageBtn => 'செய்தியை எழுதுங்கள்';

  @override
  String get noOneLeft => 'இப்போதைக்கு போட்டிகள் எதுவும் இல்லை.';

  @override
  String noOneInCat(String category) {
    return '$category இல் யாரும் இல்லை.';
  }

  @override
  String get resetHistoryRetry =>
      'வரலாற்றை மீட்டமைத்து மீண்டும் முயற்சிக்கவும்';

  @override
  String get sameBookReason => 'ஒரே புத்தகத்தைப் படித்தல் 📖';

  @override
  String get commonInterestsReason => 'பொதுவான ஆர்வங்கள் 🎭';

  @override
  String get discoverNewReason => 'புதிய ஒருவரைக் கண்டறியவும் 👋';

  @override
  String get myLibrary => 'என் நூலகம்';

  @override
  String get downloads => 'பதிவிறக்கங்கள்';

  @override
  String get libraryEmpty =>
      'நூலகம் காலியாக உள்ளது.\nஆய்வில் இருந்து கதைகளைச் சேர்க்கவும்!';

  @override
  String get downloadsEmpty =>
      'பதிவிறக்கங்கள் இல்லை.\nகதை விவரங்களிலிருந்து பதிவிறக்கம் செய்யலாம்.';

  @override
  String get deletingAllNotifications =>
      'அனைத்து அறிவிப்புகளையும் நீக்குகிறது...';

  @override
  String get noNotificationsToDelete => 'நீக்குவதற்கு அறிவிப்புகள் இல்லை.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count அறிவிப்புகள் நீக்கப்பட்டன.';
  }

  @override
  String deleteError(String error) {
    return 'நீக்குவதில் பிழை: $error';
  }

  @override
  String get notifications => 'அறிவிப்புகள்';

  @override
  String get deleteAllConfirm => 'அனைத்தையும் நீக்கு';

  @override
  String get deleteAllWarning =>
      'அனைத்து அறிவிப்புகளும் நீக்கப்படும். நீங்கள் உறுதியாக இருக்கிறீர்களா?';

  @override
  String get profileInfoMissing =>
      'சுயவிவரத் தகவல் இல்லை. அறிவிப்பு பதிவு பிழை.';

  @override
  String get noNotifications => 'இதுவரை எந்த அறிவிப்பும் இல்லை.';

  @override
  String get newChapterPrefix => 'புதிய அத்தியாயம்:';

  @override
  String get newInlineCommentTitle => 'புதிய இன்லைன் கருத்து 💬';

  @override
  String commentedOnSelection(String name) {
    return 'உங்கள் தேர்வில் $name கருத்து தெரிவித்துள்ளார்.';
  }

  @override
  String get deleteAccountWarning =>
      'நீங்கள் 30 நாட்களுக்குள் உள்நுழைந்தால், உங்கள் கணக்கை மீட்டெடுக்கலாம்.\n30 நாட்களுக்குப் பிறகு, எல்லா தரவும் நிரந்தரமாக நீக்கப்படும்.';

  @override
  String get continueBtn => 'தொடரவும்';

  @override
  String get securityCheck => 'பாதுகாப்பு சோதனை';

  @override
  String get enterPasswordConfirm => 'உறுதிப்படுத்த கடவுச்சொல்லை உள்ளிடவும்.';

  @override
  String get verificationRequest => 'சரிபார்ப்பு கோரிக்கை';

  @override
  String get verificationRequestDesc =>
      'உங்கள் கணக்கு அசல் மற்றும் குறிப்பிடத்தக்கது என்பதை உறுதிப்படுத்துகிறீர்களா?\n\nநிர்வாகி குழுவில் கோரிக்கை உருவாக்கப்படும்.';

  @override
  String get submitApplication => 'விண்ணப்பத்தை சமர்ப்பிக்கவும்';

  @override
  String get applicationSent => 'விண்ணப்பம் வெற்றிகரமாக அனுப்பப்பட்டது!';

  @override
  String get verifiedAccount => 'சரிபார்க்கப்பட்ட கணக்கு';

  @override
  String get applicationUnderReview => 'விண்ணப்பம் மதிப்பாய்வில் உள்ளது';

  @override
  String get requestVerification => 'சரிபார்ப்பு கோரிக்கை';

  @override
  String get account => 'கணக்கு';

  @override
  String get logout => 'வெளியேறு';

  @override
  String get codexStore => 'கோடெக்ஸ் ஸ்டோர் 💎';

  @override
  String get webPaymentNotSupported => 'இணைய கட்டணம் ஆதரிக்கப்படவில்லை';

  @override
  String get useMobileForCoins =>
      'நாணயங்களை வாங்க அல்லது விளம்பரங்களைப் பார்க்க எங்கள் மொபைல் பயன்பாட்டைப் பயன்படுத்தவும்.';

  @override
  String get paymentFailed => 'பணம் செலுத்த முடியவில்லை.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'வெற்றி! $amount நாணயங்கள் ஏற்றப்பட்டன.';
  }

  @override
  String get freeCoin => 'இலவச நாணயம்';

  @override
  String get watchAdEarnCoin =>
      'விளம்பரத்தைப் பாருங்கள், 1 நாணயத்தைப் பெறுங்கள்!';

  @override
  String get watch => 'பார்க்கவும்';

  @override
  String get googlePlayPackages => 'Google Play தொகுப்புகள்';

  @override
  String get appStorePackages => 'ஆப் ஸ்டோர் தொகுப்புகள்';

  @override
  String get productNotFound => 'தயாரிப்பு கிடைக்கவில்லை.';

  @override
  String get storeConnectionFailed => 'ஸ்டோர் இணைப்பு தோல்வியடைந்தது.';

  @override
  String get leaderboard => 'லீடர்போர்டு 🏆';

  @override
  String get metricWord => 'வார்த்தை';

  @override
  String get metricRating => 'மதிப்பீடு';

  @override
  String get metricFollower => 'பின்பற்றுபவர்';

  @override
  String shareImageText(String url) {
    return 'கோடெக்ஸ் பயன்பாட்டில் இதைப் பார்க்கவும்: $url';
  }

  @override
  String get ended => 'முடிந்தது';

  @override
  String get continueReadingBtn => 'தொடர்ந்து படிக்கவும்';

  @override
  String get newMatchGreeting => 'இது ஒரு போட்டி! வணக்கம் 👋 சொல்லுங்கள்';

  @override
  String get ongoing => 'நடந்து கொண்டிருக்கிறது';

  @override
  String get newStory => 'புதிய கதை';

  @override
  String get categorySelectLabel => 'வகை தேர்வு';

  @override
  String get youngAdult => 'இளம் வயது வந்தவர்';

  @override
  String get newAdult => 'புதிய வயது வந்தவர்';

  @override
  String get adult => 'வயது வந்தோர்';

  @override
  String get createStoryTitle => 'கதையை உருவாக்கவும்';

  @override
  String get createButton => 'உருவாக்கு';

  @override
  String get coverSelect => 'கவர் என்பதைத் தேர்ந்தெடுக்கவும்';

  @override
  String get pickCategory => 'வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get addCharacterLabel => 'எழுத்தைச் சேர்க்கவும்';

  @override
  String get targetAudienceLabel => 'இலக்கு பார்வையாளர்கள்';

  @override
  String get descriptionIntroLabel => 'அறிமுகம் / விளக்கம்';

  @override
  String get aiIntroButton => 'AI உடன் அறிமுகத்தை எழுதுங்கள்';

  @override
  String get introHint => 'உங்கள் கதையை சுருக்கமாக அறிமுகப்படுத்துங்கள்...';

  @override
  String get addTagLabel => 'குறியைச் சேர்க்கவும்';

  @override
  String get copyrightsLabel => 'காப்புரிமைகள்';

  @override
  String get copyrightTypeLabel => 'பதிப்புரிமை வகை';

  @override
  String get copyrightAcceptLabel =>
      'நான் பதிப்புரிமை மற்றும் விதிகளை ஏற்கிறேன்.';

  @override
  String get searchHint =>
      'புத்தகம், தலைப்பு அல்லது குறிச்சொல்லைத் தேடுங்கள்...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName இல் தேடவும்...';
  }

  @override
  String get works => 'வேலை செய்கிறது';

  @override
  String get woman => 'பெண்';

  @override
  String get man => 'மனிதன்';

  @override
  String get startChatting => 'அரட்டையைத் தொடங்குங்கள்';

  @override
  String get matchScreenTitle => 'போட்டி திரை';

  @override
  String get filter => 'வடிகட்டி';

  @override
  String get noMatchesLeft => 'போட்டிகள் எதுவும் இல்லை';

  @override
  String noMatchesFilter(String gender) {
    return '$gender இல் பொருத்தங்கள் இல்லை';
  }

  @override
  String get resetHistory => 'வரலாற்றை மீட்டமைக்கவும்';

  @override
  String get notSpecified => 'குறிப்பிடப்படவில்லை';

  @override
  String get catAction => 'செயல்';

  @override
  String get catSciFi => 'அறிவியல் புனைகதை';

  @override
  String get catDystopia => 'டிஸ்டோபியன்';

  @override
  String get catFantasy => 'கற்பனை';

  @override
  String get catTeen => 'டீன் ஃபிக்ஷன்';

  @override
  String get catChickLit => 'சிக்லிட்';

  @override
  String get catThriller => 'த்ரில்லர்';

  @override
  String get catMystery => 'மர்மம்';

  @override
  String get catHorror => 'திகில்';

  @override
  String get catWerewolf => 'ஓநாய்';

  @override
  String get catNonFiction => 'புனைகதை அல்லாதவை';

  @override
  String get catHumor => 'நகைச்சுவை';

  @override
  String get catParanormal => 'அமானுஷ்ய';

  @override
  String get catRomance => 'காதல்';

  @override
  String get catSpiritual => 'ஆன்மீகம்';

  @override
  String get catPoetry => 'கவிதை';

  @override
  String get catHistorical => 'வரலாற்று புனைகதை';

  @override
  String get catVampire => 'காட்டேரி';

  @override
  String get catLiterary => 'இலக்கிய புனைகதை';

  @override
  String get catFanfic => 'ஃபேன்ஃபிக்';

  @override
  String get catDrama => 'நாடகம்';

  @override
  String get catFuturistic => 'எதிர்காலம் சார்ந்த';

  @override
  String get catClassics => 'கிளாசிக்ஸ்';

  @override
  String get catBiography => 'சுயசரிதை';

  @override
  String get catPhilosophy => 'தத்துவம்';

  @override
  String get catNovella => 'நாவல்';

  @override
  String get cantStopReading => 'படிப்பதை நிறுத்த முடியாது';

  @override
  String get home => 'வீடு';

  @override
  String get explore => 'ஆராயுங்கள்';

  @override
  String get write => 'எழுது';

  @override
  String get library => 'நூலகம்';

  @override
  String get profile => 'சுயவிவரம்';

  @override
  String get writersOfTheWeek => 'வாரத்தின் எழுத்தாளர்கள்';

  @override
  String get downloaded => 'பதிவிறக்கம் செய்யப்பட்டது';

  @override
  String get emptyLibrary =>
      'நூலகம் காலியாக உள்ளது. எக்ஸ்ப்ளோரிலிருந்து புதிய கதைகளைச் சேர்க்கவும்.';

  @override
  String get emptyDownloads => 'இன்னும் கதைகள் பதிவிறக்கம் செய்யப்படவில்லை.';

  @override
  String get sendTip => 'உதவிக்குறிப்பு அனுப்பவும்';

  @override
  String get profileTitle => 'சுயவிவரம்';

  @override
  String get followers => 'பின்தொடர்பவர்கள்';

  @override
  String get following => 'தொடர்ந்து';

  @override
  String get readingLists => 'சேகரிப்புகள்';

  @override
  String get aboutMe => 'என்னைப் பற்றி';

  @override
  String get joined => 'சேர்ந்தார்';

  @override
  String get logOut => 'வெளியேறு';

  @override
  String get deleteAccount => 'கணக்கை நீக்கு';

  @override
  String get noWorksYet => 'இதுவரை எந்தப் படைப்புகளும் பகிரப்படவில்லை.';

  @override
  String get noReadingLists =>
      'இன்னும் வாசிப்புப் பட்டியல்கள் எதுவும் உருவாக்கப்படவில்லை.';

  @override
  String get editProfileTitle => 'சுயவிவரத்தைத் திருத்து';

  @override
  String get changeProfilePhoto => 'சுயவிவரப் புகைப்படத்தை மாற்றவும்';

  @override
  String get changeCoverPhoto => 'அட்டைப் படத்தை மாற்றவும்';

  @override
  String get enterUsername => 'பயனர்பெயரை உள்ளிடவும்';

  @override
  String get bioHint => 'உங்களை சுருக்கமாக விவரிக்கவும்...';

  @override
  String get websiteHint => 'இணையதளம் அல்லது சமூக ஊடக இணைப்பு';

  @override
  String get locationHint => 'நகரம், நாடு';

  @override
  String get saveChanges => 'மாற்றங்களைச் சேமிக்கவும்';

  @override
  String get profileUpdated => 'சுயவிவரம் வெற்றிகரமாக புதுப்பிக்கப்பட்டது!';

  @override
  String get uploadingImage => 'படத்தை பதிவேற்றுகிறது...';

  @override
  String get imageUploadError => 'படத்தை பதிவேற்றுவதில் பிழை.';

  @override
  String get enterValidUrl => 'சரியான URL ஐ உள்ளிடவும்.';

  @override
  String get createdBoards => 'பலகைகளை உருவாக்கியது';

  @override
  String get earnedBadges => 'சம்பாதித்த பதக்கங்கள்';

  @override
  String get totalPoints => 'மொத்த புள்ளிகள்';

  @override
  String get userBio => 'பயனர் பயோ';

  @override
  String get noBadgesYet => 'இதுவரை பேட்ஜ்கள் எதுவும் பெறப்படவில்லை.';

  @override
  String get supportButton => 'ஆதரவு';

  @override
  String get sendGift => 'பரிசு அனுப்பு';

  @override
  String get gift => 'பரிசு';

  @override
  String get supportConfirmTitle => 'ஆதரவு எழுத்தாளர்';

  @override
  String get supportConfirmMsg =>
      'இந்தக் கதையை ஆதரிக்க நாணயங்களை அனுப்ப விரும்புகிறீர்களா?';

  @override
  String get giftSentThanks => 'உங்கள் ஆதரவுக்கு நன்றி! 🎁';

  @override
  String get onlineStatus => 'ஆன்லைன்';

  @override
  String get offlineStatus => 'ஆஃப்லைன்';

  @override
  String get typingStatus => 'தட்டச்சு செய்கிறது...';

  @override
  String lastSeen(String time) {
    return 'கடைசியாகப் பார்த்தது: $time';
  }

  @override
  String get typeSomething => 'ஏதாவது தட்டச்சு செய்யவும்...';

  @override
  String get deleteChatTitle => 'அரட்டையை நீக்கு';

  @override
  String get deleteChatConfirm =>
      'இந்த அரட்டை நிரந்தரமாக நீக்கப்படும். நீங்கள் உறுதியாக இருக்கிறீர்களா?';

  @override
  String get blockUserTitle => 'பயனரைத் தடு';

  @override
  String get blockUserConfirm =>
      'இந்தப் பயனரை நிச்சயமாகத் தடுக்க விரும்புகிறீர்களா?';

  @override
  String get muteNotifications => 'அறிவிப்புகளை முடக்கு';

  @override
  String get unmuteNotifications => 'அறிவிப்புகளை முடக்கு';

  @override
  String get yesterday => 'நேற்று';

  @override
  String get audioMessage => 'ஆடியோ செய்தி';

  @override
  String get videoMessage => 'வீடியோ';

  @override
  String get fileMessage => 'கோப்பு';

  @override
  String get markAllRead => 'அனைத்தையும் படித்ததாகக் குறிக்கவும்';

  @override
  String get clearAll => 'அனைத்தையும் அழி';

  @override
  String get notificationSettings => 'அறிவிப்பு அமைப்புகள்';

  @override
  String newFollowerNotif(String name) {
    return '$name உங்களைப் பின்தொடரத் தொடங்கினார்.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name உங்கள் கதையை விரும்பினார்: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name உங்கள் கதையில் கருத்து தெரிவித்துள்ளார்.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'புதிய அத்தியாயம்';
  }

  @override
  String get systemMessage => 'கணினி செய்தி';

  @override
  String get earlier => 'முன்னதாக';

  @override
  String get newNotif => 'புதியது';

  @override
  String get monthlyRank => 'மாதாந்திர தரவரிசை';

  @override
  String get allTimeRank => 'எல்லா நேரமும்';

  @override
  String get topWriters => 'சிறந்த எழுத்தாளர்கள்';

  @override
  String get topReaders => 'சிறந்த வாசகர்கள்';

  @override
  String get rankColumn => 'தரவரிசை';

  @override
  String get scoreColumn => 'மதிப்பெண்';

  @override
  String get userColumn => 'பயனர்';

  @override
  String get retention => 'தக்கவைத்தல்';

  @override
  String get audience => 'பார்வையாளர்கள்';

  @override
  String get avgReadingTime => 'சராசரி படிக்கும் நேரம்';

  @override
  String get readerRetention => 'வாசகர் வைத்திருத்தல்';

  @override
  String get ageGroups => 'வயதுக் குழுக்கள்';

  @override
  String get dailyReadsTitle => 'தினசரி வாசிப்பு (கடந்த 14 நாட்கள்)';

  @override
  String get noDailyData => 'இதுவரை தினசரி தரவு இல்லை.';

  @override
  String get dailyDataDesc =>
      'படிக்கத் தொடங்கும் போது தேதி அடிப்படையிலான வரைபடத்தை இங்கே காண்பீர்கள்.';

  @override
  String get noReadingData => 'இதுவரை படிக்கும் தரவு இல்லை.';

  @override
  String get readingDataDesc =>
      'வாசகர்கள் அத்தியாயங்களைப் படிக்கும்போது வரைபடம் தோன்றும்.';

  @override
  String get realReadingStats =>
      'அத்தியாயம் வாரியாக உண்மையான வாசிப்பு புள்ளிவிவரங்கள்';

  @override
  String get noAudienceData => 'போதுமான பார்வையாளர்கள் தரவு இல்லை.';

  @override
  String get audienceDataDesc =>
      'பார்வையாளர்கள் அதிகரிக்கும் போது தரவு தோன்றும்.';

  @override
  String get writerSubscription => 'எழுத்தாளர் சந்தா';

  @override
  String get subscribe => 'SUBSCRIBE செய்யவும்';

  @override
  String get subscribed => 'குழுசேர்ந்தார்';

  @override
  String subscriptionInfo(int amount) {
    return 'சந்தா: $amount நாணயங்கள் / மாதம்';
  }

  @override
  String get subscribeConfirm => 'நீங்கள் குழுசேர விரும்புகிறீர்களா?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'மாதந்தோறும் சந்தா செலுத்துவதன் மூலம் ஆசிரியரை $name ஆதரிக்கவும்.\n\nவிலை: $name நாணயங்கள்';
  }

  @override
  String get insufficientCoinsSub => 'போதிய இருப்பு இல்லை. கடைக்குச் செல்லவா?';

  @override
  String get subscriptionSuccess => 'வெற்றிகரமாக குழுசேர்ந்தார்!';

  @override
  String get subscriptionRevenue => 'வருவாயில் அனுகூலம் உண்டாகும்';

  @override
  String get shareQuote => 'பகிர்வு மேற்கோள்';

  @override
  String get shareAsImage => 'படமாகப் பகிரவும்';

  @override
  String get shareOnInstagram => 'பகிரவும்';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle இலிருந்து மேற்கோள்...';
  }

  @override
  String get codexOriginal => 'கோடெக்ஸ் அசல்';

  @override
  String get subscriptionApply => 'சந்தாதாரர் ஆசிரியர் விண்ணப்பம்';

  @override
  String get subscriptionActive => 'சந்தா செயலில் உள்ளது';

  @override
  String get subscriptionPending => 'சந்தா விண்ணப்பம் நிலுவையில் உள்ளது';

  @override
  String get subscriptionDialogTitle => 'சந்தா விண்ணப்பம்';

  @override
  String get subscriptionRequirementMsg =>
      'வருவாயைப் பெறவும் சந்தாக்களைத் திறக்கவும், நீங்கள் கண்டிப்பாகச் சந்திக்க வேண்டும்:';

  @override
  String get subscriptionRequirement1 =>
      'குறைந்தது 1 புத்தகத்தையாவது வெளியிடவும்';

  @override
  String get subscriptionRequirement2 => 'மொத்தம் 10,000 படித்தது';

  @override
  String get verificationRequirement3 => '1,000 பின்தொடர்பவர்கள்';

  @override
  String get verificationRequirementMsg =>
      'சரிபார்க்கப்பட்ட பேட்ஜுக்கு (ப்ளூ டிக்), நீங்கள் கண்டிப்பாகச் சந்திக்க வேண்டும்:';

  @override
  String get verificationApply => 'கணக்கு சரிபார்ப்பு விண்ணப்பம்';

  @override
  String get verificationPending => 'சரிபார்ப்பு விண்ணப்பம் நிலுவையில் உள்ளது';

  @override
  String get verificationActive => 'சரிபார்க்கப்பட்ட கணக்கு';

  @override
  String get sendApplication => 'விண்ணப்பத்தை சமர்ப்பிக்கவும்';

  @override
  String get cleanupFeatured => 'தவறான உள்ளீடுகளை சுத்தம் செய்யவும்';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count தவறான உள்ளீடுகள் சுத்தம் செய்யப்பட்டன.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name க்கு குழுசேரவும்!';
  }

  @override
  String get subscribeBenefit =>
      'பிரத்தியேக உள்ளடக்கத்தை அணுகி உங்கள் ஆசிரியருக்கு ஆதரவளிக்கவும்.';

  @override
  String get startSubscription => 'சந்தாவைத் தொடங்கு';

  @override
  String get searchPlaceholder => 'புத்தகம் அல்லது ஆசிரியரைத் தேடு...';

  @override
  String get noResultsFound => 'முடிவுகள் எதுவும் கிடைக்கவில்லை';

  @override
  String get offlineSyncError => 'ஆஃப்லைன் தரவு ஒத்திசைவு தோல்வியடைந்தது.';

  @override
  String get minWithdrawLimit => 'குறைந்தபட்ச திரும்பப் பெறுவதற்கான வரம்பு';

  @override
  String get minWithdrawLimitShort => 'குறைந்தபட்சம் திரும்பப் பெறவும்';

  @override
  String get insufficientLimit => 'போதுமான வரம்பு இல்லை';

  @override
  String get giftAndSales => 'பரிசுகள் & அத்தியாய விற்பனை';

  @override
  String get subscriptionEarnings => 'சந்தா வருவாய்';

  @override
  String get grossEarnings => 'மொத்த வருவாய்:';

  @override
  String get deductionRate => 'கழித்தல் விகிதம்:';

  @override
  String get netEarnings => 'நிகர வருவாய்:';

  @override
  String get subscriptionIncome => 'சந்தா வருமானம்';

  @override
  String get chapterSaleIncome => 'அத்தியாயம் விற்பனை வருமானம்';

  @override
  String get unknownReader => 'தெரியாத வாசகர்';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ஐடி';

  @override
  String get sponsoredAd => 'ஸ்பான்சர் செய்யப்பட்ட விளம்பரம்';

  @override
  String get adDescription => 'பிரீமியம் பெறுவதன் மூலம் விளம்பரங்களை அகற்று!';

  @override
  String get lookNow => 'இப்போது சரிபார்க்கவும்';

  @override
  String crossedPathMsg(String roadName) {
    return 'நீங்கள் $roadName இல் பாதைகளைக் கடந்துவிட்டீர்கள்';
  }

  @override
  String get reportUser => 'பயனரைப் புகாரளிக்கவும்';

  @override
  String get reportReasonDesc => 'உங்கள் காரணத்தைக் கூறுங்கள்:';

  @override
  String get reason => 'காரணம்...';

  @override
  String get userUnblocked => 'பயனர் தடைநீக்கப்பட்டார்.';

  @override
  String get youBlockedThisUser =>
      'இந்தப் பயனரைத் தடுத்துள்ளீர்கள். செய்தியை அனுப்ப முடியாது.';

  @override
  String get editMessage => 'திருத்தவும்';

  @override
  String get deleteMessage => 'செய்தியை நீக்கு';

  @override
  String get replyMessage => 'பதில்';

  @override
  String get messageDeleted => 'இந்த செய்தி நீக்கப்பட்டது';

  @override
  String get messageEdited => '(திருத்தப்பட்டது)';

  @override
  String get you => 'நீங்கள்';

  @override
  String get privacyPolicyTitle => 'தனியுரிமைக் கொள்கை';

  @override
  String get termsOfUseTitle => 'பயன்பாட்டு விதிமுறைகள்';

  @override
  String get privacyPolicyContent =>
      'தனியுரிமைக் கொள்கை & தரவுப் பாதுகாப்பு\nகடைசியாகப் புதுப்பிக்கப்பட்டது: டிசம்பர் 27, 2025\n\n1. அறிமுகம்\nகோடெக்ஸ் (\"பயன்பாடு\", \"நாங்கள்\"), எங்கள் பயனர்களின் (\"பயனர்\", \"நீங்கள்\") தனியுரிமையைப் பாதுகாப்பதில் உறுதியாக உள்ளது. இந்த தனியுரிமைக் கொள்கையானது, எங்கள் மொபைல் பயன்பாட்டைப் பயன்படுத்தும் போது உங்கள் தனிப்பட்ட தரவு எவ்வாறு சேகரிக்கப்படுகிறது, செயலாக்கப்படுகிறது, சேமிக்கப்படுகிறது மற்றும் பகிரப்படுகிறது என்பதை விரிவாக விளக்குகிறது.\n\n2. சேகரிக்கப்பட்ட தரவு\nஎங்கள் சேவைகளை வழங்கவும் மேம்படுத்தவும், பின்வரும் வகையான தரவை நாங்கள் சேகரிக்கிறோம்:\n\nA. நீங்கள் வழங்கும் தகவல்:\n• கணக்குத் தகவல்: மின்னஞ்சல் முகவரி, பயனர்பெயர், கடவுச்சொல் (மறைகுறியாக்கம்) மற்றும் பதிவு செய்யும் போது வழங்கப்பட்ட சுயவிவரப் புகைப்படம்.\n• பயனர் உள்ளடக்கம் (UGC): எழுதப்பட்ட கதைகள், புத்தகங்கள், அத்தியாய உள்ளடக்கம், கருத்துகள், இன்லைன் கருத்துகள் மற்றும் வாசிப்புப் பட்டியல்கள் உருவாக்கப்பட்டன.\n• தொடர்பு: எங்கள் ஆதரவுக் குழுவுடன் கடிதப் பரிமாற்றம்.\n\nB. தானாக சேகரிக்கப்பட்ட தகவல்:\n• சாதனத் தகவல்: சாதன மாதிரி, இயக்க முறைமை பதிப்பு, தனிப்பட்ட சாதன அடையாளங்காட்டிகள் (சாதன ஐடி), ஐபி முகவரி.\n• பயன்பாட்டுத் தரவு: படிக்கும் காலம், பார்த்த பக்கங்கள், கிளிக்குகள், ஊடாடல்கள் மற்றும் பயன்பாட்டில் உள்ள வழிசெலுத்தல் வரலாறு.\n• இருப்பிடத் தரவு: பொது இருப்பிடத் தரவு (நாடு/நகர நிலை) பகுப்பாய்வுக்காகப் பயன்படுத்தப்படலாம் (துல்லியமான GPS கண்காணிப்பு இல்லை).\n\n3. தரவு பயன்பாட்டின் நோக்கம்\nபின்வரும் நோக்கங்களுக்காக சேகரிக்கப்பட்ட தரவைப் பயன்படுத்துகிறோம்:\n• சேவை வழங்குதல்: முக்கிய அம்சங்களை வழங்குவதற்கு (கதைகளை வாசிப்பது/எழுதுதல்).\n• தனிப்பயனாக்கம்: உங்கள் ஆர்வங்களுக்கு ஏற்ற புத்தகங்களைப் பரிந்துரைக்கவும், தொடர்புடைய விளம்பரங்களைக் காட்டவும்.\n• பாதுகாப்பு: மோசடியைத் தடுக்க, ஸ்பேம் உள்ளடக்கத்தைத் தடுக்க மற்றும் கணக்கு அணுகலைப் பாதுகாக்கவும்.\n• பகுப்பாய்வு: பயன்பாட்டின் செயல்திறனை அளவிட மற்றும் பிழைகளை சரிசெய்ய.\n• சட்டக் கடமைகள்: சட்டக் கோரிக்கைகளுக்குப் பதிலளிக்க.\n\n4. மூன்றாம் தரப்பு சேவைகள் & பகிர்வு\nபயன்பாட்டின் செயல்பாட்டிற்காக உங்கள் தரவு பின்வரும் நம்பகமான மூன்றாம் தரப்பு சேவை வழங்குநர்களுடன் பகிரப்படலாம்:\n\n• Google Firebase:\n  - அங்கீகாரம்: பாதுகாப்பான அடையாள அங்கீகாரத்திற்காக.\n  - Firestore & Storage: மேகக்கணியில் உங்கள் தரவு மற்றும் படங்களைச் சேமிக்க.\n  - பகுப்பாய்வு: பயன்பாட்டு புள்ளிவிவரங்களை அநாமதேயமாக பகுப்பாய்வு செய்ய.\n  - Crashlytics: பயன்பாட்டு செயலிழப்பு அறிக்கைகளை ஆய்வு செய்ய.\n\n• Google AdMob:\n  - பயன்பாட்டில் தனிப்பயனாக்கப்பட்ட விளம்பரங்களை வழங்க, சாதன அடையாளங்காட்டிகளைப் (விளம்பர ஐடி) பயன்படுத்துகிறது.\n\n5. தரவு பாதுகாப்பு\nஉங்கள் தரவு தொழில்துறை-தரமான பாதுகாப்பு நெறிமுறைகளால் (SSL/TLS குறியாக்கம்) பாதுகாக்கப்பட்டு பாதுகாப்பான Firebase சேவையகங்களில் சேமிக்கப்படுகிறது. இருப்பினும், இணையத்தில் எந்த பரிமாற்றமும் 100% பாதுகாப்பானது என்று உத்தரவாதம் அளிக்க முடியாது.\n\n6. குழந்தைகளின் தனியுரிமை\nஎங்கள் விண்ணப்பம் 13 வயதுக்குட்பட்ட குழந்தைகளுக்கானது அல்ல. 13 வயதுக்குட்பட்ட குழந்தைகளின் தனிப்பட்ட தரவை நாங்கள் தெரிந்தே சேகரித்ததாகக் கண்டறிந்தால், அதை உடனடியாக நீக்கிவிடுவோம்.\n\n7. தரவு நீக்கம் (கணக்கு நீக்கம்)\nஅமைப்புகளில் உள்ள \"கணக்கை நீக்கு\" விருப்பத்தைப் பயன்படுத்தி எந்த நேரத்திலும் பயனர்கள் தங்கள் கணக்கையும் அனைத்து தனிப்பட்ட தரவையும் நிரந்தரமாக நீக்கலாம். நீக்குதல் செயல்முறை மாற்ற முடியாதது, மேலும் அனைத்து உள்ளடக்கமும் (கதைகள், கருத்துகள்) தரவுத்தளத்திலிருந்து அகற்றப்படும் அல்லது அநாமதேயமாக்கப்படும்.\n\n8. எங்களை தொடர்பு கொள்ளவும்\nஇந்தக் கொள்கையைப் பற்றி ஏதேனும் கேள்விகள் இருந்தால், எங்களைத் தொடர்பு கொள்ளவும்:\nமின்னஞ்சல்: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'பயன்பாட்டு விதிமுறைகள் (EULA)\nகடைசியாகப் புதுப்பிக்கப்பட்டது: டிசம்பர் 27, 2025\n\n1. கட்சிகள் மற்றும் ஏற்றுக்கொள்ளல்\nஇந்த பயன்பாட்டு விதிமுறைகள் கோடெக்ஸ் பயன்பாட்டை (\"பயனர்\") மற்றும் கோடெக்ஸ் (\"கம்பெனி\") பதிவிறக்கம் செய்து பயன்படுத்தும் எவருக்கும் இடையிலான பிணைப்பு ஒப்பந்தமாகும். பயன்பாட்டைப் பயன்படுத்துவதன் மூலம், இந்த விதிமுறைகளை ஏற்கிறீர்கள்.\n\n2. கணக்கு பாதுகாப்பு\n• பயனர்கள் தங்கள் கணக்குப் பாதுகாப்பிற்கு தனிப்பட்ட முறையில் பொறுப்பாவார்கள்.\n• கடவுச்சொல் பகிர்தல் கண்டிப்பாக தடைசெய்யப்பட்டுள்ளது.\n• பிறர் சார்பாக கணக்குகளை உருவாக்குவது அல்லது ஆள்மாறாட்டம் செய்யும் கணக்குகள் அனுமதிக்கப்படாது.\n\n3. உள்ளடக்கக் கொள்கை & பயனர் நடத்தை (UGC)\nகோடெக்ஸ் பயனர்களை உள்ளடக்கத்தை உருவாக்க அனுமதிக்கிறது. பின்வரும் செயல்கள் கண்டிப்பாக தடைசெய்யப்பட்டவை மற்றும் நிரந்தர கணக்கு நிறுத்தம் (தடை):\n\nA. தடைசெய்யப்பட்ட உள்ளடக்கம்:\n• வெறுக்கத்தக்க பேச்சு: இனம், மதம், பாலினம், பாலியல் நோக்குநிலை அல்லது இனத்தின் அடிப்படையில் பாகுபாடு மற்றும் அவமதிப்பு.\n• வன்முறை & கொடுமைப்படுத்துதல்: அச்சுறுத்தல்கள், துன்புறுத்தல், தற்கொலை ஊக்கம் அல்லது தீவிர வன்முறை கொண்ட உரைகள்.\n• ஆபாசம்: வெளிப்படையான பாலியல் பொருட்கள் மற்றும் குழந்தை துஷ்பிரயோகம் சம்பந்தப்பட்ட உள்ளடக்கம்.\n• சட்டவிரோத நடவடிக்கைகள்: போதைப்பொருள் கடத்தல், ஆயுத விற்பனை அல்லது குற்றத்தைத் தூண்டுதல்.\n\nபி. ஸ்பேம் & கையாளுதல்:\n• மீண்டும் மீண்டும் கருத்துரைகள், போலியான வாசிப்பு எண்ணிக்கைகள் அல்லது கணினி கையாளுதல்.\n\n4. அறிவுசார் சொத்து & காப்புரிமை\n• ஆசிரியர் உரிமைகள்: கோடெக்ஸில் எழுதப்பட்ட கதைகள் மற்றும் புத்தகங்களின் பதிப்புரிமை 100% உங்களுக்கானது. உங்கள் பணியின் மீது கோடெக்ஸ் உரிமை கோரவில்லை.\n• லைசென்ஸ் கிராண்ட்: ஆப்ஸில் உள்ளடக்கத்தைப் பதிவேற்றுவதன் மூலம், இந்த உள்ளடக்கத்தைக் காட்ட, வெளியிட, விளம்பரப்படுத்த மற்றும் சேமித்து வைக்க, உலகளாவிய, ராயல்டி இல்லாத உரிமத்தை கோடெக்ஸுக்கு வழங்குகிறீர்கள்.\n• பதிப்புரிமை மீறல்: அனுமதியின்றி மற்றொருவரின் படைப்பை நகலெடுப்பது (திருட்டு) தடைசெய்யப்பட்டுள்ளது. மீறும் உள்ளடக்கம் அகற்றப்படும், மேலும் மீண்டும் மீண்டும் குற்றவாளிகளின் கணக்குகள் மூடப்படும்.\n\n5. சந்தா மற்றும் மெய்நிகர் பொருட்கள் (நாணயம்)\n• நாணய அமைப்பு: பயன்பாட்டில் வாங்கப்படும் \"நாணயங்கள்\" மெய்நிகர் பொருட்கள் மற்றும் உண்மையான நாணயம் அல்ல.\n• பணத்தைத் திரும்பப்பெறுதல் கொள்கை: டிஜிட்டல் பொருட்களின் தன்மை காரணமாக, நாணயம் வாங்கினால் திரும்பப் பெற முடியாது.\n• வருவாய் மாதிரி: சந்தா அமைப்பின் மூலம் சம்பாதித்த கட்டணங்களை ஆசிரியர்கள் கோடெக்ஸ் அமைத்த விதிகள் மற்றும் வரம்புகளுக்குள் கோரலாம்.\n\n6. மறுப்பு\nபயன்பாடு \"உள்ளபடியே\" வழங்கப்படுகிறது. கோடெக்ஸ் தடையில்லா அல்லது பிழை இல்லாத செயல்பாட்டிற்கு உத்தரவாதம் அளிக்காது அல்லது அனைத்து இழப்புகளிலிருந்தும் தரவுப் பாதுகாப்பிற்கு உத்தரவாதம் அளிக்காது. பயனர் பகிர்ந்த உள்ளடக்கத்திற்கு கோடெக்ஸ் பொறுப்பேற்காது.\n\n7. மாற்றங்கள்\nஇந்த விதிமுறைகளை எந்த நேரத்திலும் புதுப்பிக்கும் உரிமையை கோடெக்ஸ் கொண்டுள்ளது. விண்ணப்பத்தில் முக்கிய மாற்றங்கள் அறிவிக்கப்படும்.';

  @override
  String get genreTraveler => 'வகை பயணி';

  @override
  String get marathonRunner => 'மராத்தான் ரன்னர்';

  @override
  String get speedReader => 'ஸ்பீட் ரீடர்';

  @override
  String get libraryWorm => 'நூலகப் புழு';

  @override
  String get loyalReader => 'விசுவாசமான வாசகர்';

  @override
  String get consistencyKing => 'சீரான அரசன்';

  @override
  String get bestSeller => 'சிறந்த விற்பனையாளர்';

  @override
  String get lordOfWords => 'வார்த்தைகளின் இறைவன்';

  @override
  String get firstStep => 'முதல் படி';

  @override
  String get sharer => 'பகிர்ந்தவர்';

  @override
  String get patron => 'புரவலர்';

  @override
  String get founder => 'நிறுவனர் உறுப்பினர்';

  @override
  String get level => 'நிலை';

  @override
  String get locked => 'பூட்டப்பட்டது';

  @override
  String get writersOfTheDay => 'அன்றைய எழுத்தாளர்கள்';

  @override
  String get noCommentsYet => 'இதுவரை கருத்துகள் இல்லை.';

  @override
  String get storyWorld => 'கதை உலகம்';

  @override
  String get exploreStoryWorld => 'கதை உலகத்தை ஆராயுங்கள்';

  @override
  String get worldAndGlossary => 'உலகம் & சொற்களஞ்சியம்';

  @override
  String get timeline => 'காலவரிசை';

  @override
  String get addCharacter => 'எழுத்தைச் சேர்க்கவும்';

  @override
  String get editCharacter => 'எழுத்தைத் திருத்தவும்';

  @override
  String get charNameLabel => 'பெயர்';

  @override
  String get charRoleLabel => 'பாத்திரம் (எ.கா: கதாநாயகன்)';

  @override
  String get charDescLabel => 'பண்புகள்/ஆளுமை';

  @override
  String get noCharactersYet =>
      'இன்னும் எழுத்துக்கள் எதுவும் சேர்க்கப்படவில்லை.';

  @override
  String get unnamed => 'பெயரிடப்படாதது';

  @override
  String get newEntry => 'புதிய நுழைவு';

  @override
  String get termNameLabel => 'கால பெயர்';

  @override
  String get descriptionLabel => 'விளக்கம்';

  @override
  String get typeLocation => 'இடம்';

  @override
  String get typeTerm => 'கால';

  @override
  String get typeLocationLabel => 'இடம்';

  @override
  String get typeTermLabel => 'கால';

  @override
  String get typeItem => 'பொருள்';

  @override
  String get typeMagic => 'மந்திரம்';

  @override
  String get noDescription => 'விளக்கம் இல்லை.';

  @override
  String get addEvent => 'நிகழ்வைச் சேர்க்கவும்';

  @override
  String get eventHint => 'நிகழ்வு குறிப்பு';

  @override
  String get addToPlaylist => 'பட்டியலில் சேர்';

  @override
  String get createPlaylist => 'புதிய பட்டியலை உருவாக்கவும்';

  @override
  String get playlistNameHint => 'பட்டியல் பெயர் (எ.கா: சிறந்த திகில் கதைகள்)';

  @override
  String get noPlaylists => 'உங்களிடம் பட்டியல்கள் இல்லை.';

  @override
  String get noPublicPlaylists =>
      'இந்தப் பயனருக்குப் பொதுப் பட்டியல்கள் இல்லை.';

  @override
  String get addedToPlaylist => 'பட்டியலில் சேர்க்கப்பட்டது';

  @override
  String get removedFromPlaylist => 'பட்டியலில் இருந்து நீக்கப்பட்டது';

  @override
  String get deletePlaylistQuestion =>
      'இந்தப் பட்டியலை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get discussionTitle => 'விவாதங்கள்';

  @override
  String get discussionPlaceholder =>
      'உங்கள் எண்ணங்களை பகிர்ந்து கொள்ளுங்கள்...';

  @override
  String get globalFeed => 'உலகளாவிய';

  @override
  String get followingFeed => 'தொடர்ந்து';

  @override
  String get repost => 'மறுபதிவு';

  @override
  String get reply => 'பதில்';

  @override
  String get loadMore => 'மேலும் ஏற்றவும்';

  @override
  String characterLimit(int count) {
    return 'மீதமுள்ளவை: $count';
  }

  @override
  String get reposted => 'மறுபதிவு செய்யப்பட்டது';

  @override
  String get discussionDetailTitle => 'விவாத விவரம்';

  @override
  String get discussionDeleted => 'இந்த விவாதம் நீக்கப்பட்டது.';

  @override
  String get commentsTitle => 'கருத்துகள்';

  @override
  String get noComments => 'இதுவரை கருத்துகள் இல்லை.';

  @override
  String get writeComment => 'கருத்து எழுது...';

  @override
  String replyingTo(String userName) {
    return '$userName க்கு பதிலளிக்கிறது';
  }

  @override
  String get hintReply => 'பதில் எழுது...';

  @override
  String get hintComment => 'கருத்து எழுது...';

  @override
  String get selectStory => 'கதையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get searchBook => 'புத்தகத்தைத் தேடு...';

  @override
  String get noResults => 'முடிவுகள் இல்லை.';

  @override
  String get anonymous => 'அநாமதேய';

  @override
  String get emptyFollowing => 'பின்வரும் ஊட்டம் காலியாக உள்ளது.';

  @override
  String get quoteShared => 'மேற்கோள் பகிரப்பட்டது!';

  @override
  String get quote => 'மேற்கோள்';

  @override
  String get quoteSubtitle => 'கருத்துடன் பகிரவும்';

  @override
  String get reportReason => 'காரணத்தை தெரிவிக்கவும்...';

  @override
  String get writeSomething => 'ஏதாவது எழுது...';

  @override
  String get authorLabel => 'ஆசிரியர்';

  @override
  String get readButton => 'படிக்கவும்';

  @override
  String shareText(String content) {
    return '$content \n\nகோடெக்ஸ் பயன்பாட்டில் பகிரப்பட்டது.';
  }

  @override
  String get timeJustNow => 'இப்போதுதான்';

  @override
  String timeMinutes(int count) {
    return '$count நிமிடங்களுக்கு முன்பு';
  }

  @override
  String timeHours(int count) {
    return '$count மணிநேரத்திற்கு முன்பு';
  }

  @override
  String timeDays(int count) {
    return '$count நாட்களுக்கு முன்பு';
  }

  @override
  String get popularSearches => 'பிரபலமான தேடல்கள்';

  @override
  String get discussionsTab => 'விவாதங்கள்';

  @override
  String get booksTab => 'புத்தகங்கள்';

  @override
  String get noDiscussionFound => 'பொருந்தக்கூடிய விவாதம் இல்லை.';

  @override
  String get incomeSection => 'வருமானம்';

  @override
  String get blockUser => 'தடுக்கப்பட்ட பயனர்கள்';

  @override
  String get noBlockedUsers => 'தடுக்கப்பட்ட பயனர்கள் இல்லை.';

  @override
  String get unblockSuccess => 'பயனர் தடைநீக்கப்பட்டார்.';

  @override
  String get userBlocked => 'பயனர் தடுக்கப்பட்டார்';

  @override
  String get reportSent => 'அறிக்கை அனுப்பப்பட்டது.';

  @override
  String get userBlockedDescription =>
      'நீங்கள் இந்தப் பயனரைத் தடுத்ததால் இந்தச் சுயவிவரத்தைப் பார்க்க முடியாது.';

  @override
  String get unblockUserCapital => 'தடைநீக்கு';

  @override
  String get addToList => 'பட்டியலில் சேர்';

  @override
  String get createNewList => 'புதிய பட்டியலை உருவாக்கவும்';

  @override
  String get listNameHint => 'பட்டியல் பெயர் (எ.கா: சோகக் கதைகள்)';

  @override
  String get noListsYet => 'உங்களிடம் இன்னும் பட்டியல்கள் இல்லை.';

  @override
  String get untitledList => 'பெயரிடப்படாத பட்டியல்';

  @override
  String get seeAll => 'அனைத்தையும் பார்க்கவும்';

  @override
  String get noTrendingTags => 'இன்னும் பிரபலமான குறிச்சொற்கள் இல்லை';

  @override
  String get quickSearch => 'விரைவான தேடல்';

  @override
  String get trendingTitle => 'உங்களுக்கான டிரெண்டிங்';

  @override
  String get confirmPassword => 'புதிய கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get passwordsDoNotMatch => 'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String get usernameAlreadyExists =>
      'பயனர்பெயர் ஏற்கனவே எடுக்கப்பட்டது, தயவுசெய்து மற்றொன்றை முயற்சிக்கவும்.';

  @override
  String get googleAccountRestored =>
      'பழைய கணக்கு வெற்றிகரமாக மீட்டெடுக்கப்பட்டது.';

  @override
  String get ageRequiredForGoogle => 'தொடர, பிறந்த தேதியைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get emailAlreadyInUse => 'மின்னஞ்சல் ஏற்கனவே பயன்பாட்டில் உள்ளது.';

  @override
  String get weakPassword => 'கடவுச்சொல் மிகவும் பலவீனமானது.';

  @override
  String get passwordWrong => 'தவறான கடவுச்சொல்';

  @override
  String get logoutConfirmation => 'நிச்சயமாக வெளியேற விரும்புகிறீர்களா?';

  @override
  String get pioneerBadge => 'முன்னோடி';

  @override
  String get pioneerBadgeDesc => 'கோடெக்ஸின் ஆரம்பகால உறுப்பினர்';

  @override
  String registrationRank(int rank) {
    return 'பதிவு தரவரிசை: $rank';
  }

  @override
  String get verifiedBadge => 'சரிபார்க்கப்பட்டது';

  @override
  String get verifiedBadgeDesc => 'சரிபார்க்கப்பட்ட எழுத்தாளர்';

  @override
  String get wordHunterDesc => '10,000 வார்த்தைகள் கிடைத்தன';

  @override
  String get chapterBeastDesc => '50 அத்தியாயங்களைப் படியுங்கள்';

  @override
  String get genreTravelerDesc => '5 வெவ்வேறு வகைகளில் படிக்கவும்';

  @override
  String get marathonRunnerDesc => '3 மணி நேரம் இடைவிடாமல் படியுங்கள்';

  @override
  String get speedReaderDesc => 'ஒரே நாளில் புத்தகம் எழுதி முடித்தார்';

  @override
  String get libraryWormDesc => 'நூலகத்தில் 20 புத்தகங்கள் சேர்க்கப்பட்டன';

  @override
  String get loyalReaderDesc => 'தொடர்ந்து 7 நாட்கள் உள்நுழைந்துள்ளார்';

  @override
  String get consistencyKingDesc => 'ஒரு மாதம் ஒவ்வொரு நாளும் எழுதினார்';

  @override
  String get bestSellerDesc => '1,000 வாசகர்களை எட்டியது';

  @override
  String get lordOfWordsDesc => '100,000 வார்த்தைகளுக்கு மேல் எழுதினார்';

  @override
  String get firstStepDesc => 'முதல் கதை வெளியிடப்பட்டது';

  @override
  String get sharerDesc => 'நண்பர்களுடன் 10 கதைகளைப் பகிர்ந்துள்ளார்';

  @override
  String get patronDesc => 'நாணயங்களுடன் ஆசிரியருக்கு ஆதரவளித்தார்';

  @override
  String get founderDesc => 'முதல் 100 உறுப்பினர்களில் ஒருவர்';

  @override
  String get like => 'பிடிக்கும்';

  @override
  String get nope => 'இல்லை';

  @override
  String get superLike => 'சூப்பர் லைக்';

  @override
  String get swipeLimitReached => 'தினசரி ஸ்வைப் வரம்பை அடைந்தது!';

  @override
  String get hour => 'மணி';

  @override
  String get minute => 'நிமிடம்';

  @override
  String get second => 'நொடி';

  @override
  String get charImageLabel => 'பாத்திரப் படம்';

  @override
  String get editEntry => 'பதிவைத் திருத்து';

  @override
  String get type => 'வகை';

  @override
  String get noEntriesYet => 'இதுவரை உள்ளீடுகள் இல்லை.';

  @override
  String get editEvent => 'நிகழ்வைத் திருத்து';

  @override
  String get noEventsYet => 'இதுவரை எந்த நிகழ்வுகளும் இல்லை.';

  @override
  String get search => 'தேடு';

  @override
  String get matureContentInfo =>
      'இந்தக் கதையில் முதிர்ந்த உள்ளடக்கம் (வன்முறை, ஸ்லாங் அல்லது பாலியல்) உள்ளதா?';

  @override
  String get freeChaptersCount => 'இலவச அத்தியாயங்களின் எண்ணிக்கை';

  @override
  String get storyTitleHint => 'உங்கள் கதைக்கு ஒரு தலைப்பைக் கொடுங்கள்...';

  @override
  String get freeChaptersCountLabel => 'இலவச அத்தியாயங்களின் எண்ணிக்கை';

  @override
  String get storySummaryHint =>
      'வாசகர்களை ஈர்க்க ஒரு சிறிய சுருக்கத்தை எழுதுங்கள்.';

  @override
  String get trending => 'டிரெண்டிங்';

  @override
  String get newLabel => 'புதியது';

  @override
  String get mostPopularWork => 'மிகவும் பிரபலமான வேலை';

  @override
  String get joinedAt => 'இல் சேர்ந்தார்';

  @override
  String get socialMedia => 'சமூக ஊடகங்கள்';

  @override
  String get months => 'மாதங்கள்';

  @override
  String get paymentMethodInfo => 'பணம் செலுத்தும் முறை தகவல்';

  @override
  String get paymentMethodHint =>
      'கட்டண முறையைத் தேர்ந்தெடுக்கவும் அல்லது சேர்க்கவும்';

  @override
  String get systemDeduction => 'கணினி விலக்கு';

  @override
  String get popularFeed => 'பிரபலமான ஊட்டம்';

  @override
  String get discussionSearchHint =>
      'புத்தகம், தலைப்பு அல்லது குறிச்சொல்லைத் தேடுங்கள்...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பதில்களைக் காண்க',
      one: '1 பதிலைக் காண்க',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கதைகள்',
      one: '1 கதை',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' பட்டியலைப் பாருங்கள்! $name கதைகள் உள்ளன.';
  }

  @override
  String get sharePost => 'பகிரவும்';

  @override
  String get noDiscussions => 'இங்கே அமைதி. மௌனத்தைக் கலையுங்கள்!';

  @override
  String get social => 'சமூக';

  @override
  String get system => 'அமைப்பு';

  @override
  String get notificationsTitle => 'அறிவிப்புகள்';

  @override
  String get unblockUser => 'தடைநீக்கு';

  @override
  String get charactersLabel => 'பாத்திரங்கள்';

  @override
  String get today => 'இன்று';

  @override
  String get startDiscussion => 'விவாதத்தைத் தொடங்குங்கள்';

  @override
  String get reportPost => 'அறிக்கை';

  @override
  String get legalSection => 'சட்டப்படி';

  @override
  String get noTrending => 'இன்னும் ட்ரெண்டிங் இல்லை';

  @override
  String get amount => 'தொகை';

  @override
  String get invalidFeaturedCleared =>
      'தவறான பிரத்யேக உள்ளீடுகள் சுத்தம் செய்யப்பட்டன.';

  @override
  String get blockConfirmation =>
      'இந்தப் பயனரை நிச்சயமாகத் தடுக்க விரும்புகிறீர்களா?';

  @override
  String get recommendationsForYou => 'உங்களுக்கான பரிந்துரைகள்';

  @override
  String get noRecommendations => 'இதுவரை பரிந்துரைகள் இல்லை.';

  @override
  String get noStoriesFound => 'கதைகள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get users => 'பயனர்கள்';

  @override
  String get searchForUsers => 'பயனர்களைத் தேட தட்டச்சு செய்க...';

  @override
  String get noUsersFound => 'பயனர்கள் யாரும் இல்லை.';

  @override
  String get requests => 'கோரிக்கைகள்';

  @override
  String get matches => 'போட்டிகள்';

  @override
  String get noMatchesYet => 'இன்னும் பொருத்தங்கள் இல்லை.';

  @override
  String get selected => 'தேர்ந்தெடுக்கப்பட்டது';

  @override
  String get mostLikedChapter => 'மிகவும் விரும்பப்பட்ட அத்தியாயம்';

  @override
  String get cantMessage => 'செய்தியை அனுப்ப முடியாது';

  @override
  String get copy => 'நகலெடுக்கவும்';

  @override
  String get addSection => 'பிரிவைச் சேர்க்கவும்';

  @override
  String get popularTags => 'பிரபலமான குறிச்சொற்கள்';

  @override
  String get writerStats => 'எழுத்தாளர் புள்ளிவிவரங்கள்';

  @override
  String get mustLogin => 'நீங்கள் உள்நுழைய வேண்டும்';

  @override
  String get readyToExploreWorld => 'புதிய உலகங்களை ஆராயத் தயாரா?';

  @override
  String get viewWorld => 'உலகத்தைப் பார்க்கவும்';

  @override
  String get resume => 'ரெஸ்யூம்';

  @override
  String get finish => 'முடிக்கவும்';

  @override
  String get tags => 'குறிச்சொற்கள்';

  @override
  String get adultContentWarning => 'முதிர்ந்த உள்ளடக்க எச்சரிக்கை (18+)';

  @override
  String get freeChapters => 'இலவச அத்தியாயங்கள்';

  @override
  String get codexPremium => 'கோடெக்ஸ் பிரீமியம்';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'பயனர்';

  @override
  String get photoSent => '📸 புகைப்படம் அனுப்பப்பட்டது';

  @override
  String get photoMessage2 => '📸 புகைப்படம்';

  @override
  String get contentLoadError => 'உள்ளடக்கத்தை ஏற்றுவதில் பிழை.';

  @override
  String get paymentError => 'பணம் செலுத்துவதில் பிழை';

  @override
  String get errorGeneric => 'பிழை';

  @override
  String get storyLanguage => 'கதை மொழி';

  @override
  String get contentLanguagePref => 'உள்ளடக்க மொழி விருப்பம்';

  @override
  String get contentLangDesc =>
      'ஆய்வுப் பக்கத்தில் எந்த மொழி உள்ளடக்கத்தைப் பார்க்க விரும்புகிறீர்கள்?';

  @override
  String get contentSection => 'உள்ளடக்கம்';

  @override
  String get chinese => 'சீன';

  @override
  String get hindi => 'ஹிந்தி';

  @override
  String get portuguese => 'போர்த்துகீசியம்';

  @override
  String get japanese => 'ஜப்பானியர்';

  @override
  String get arabic => 'அரபு';

  @override
  String get korean => 'கொரியன்';

  @override
  String get sendFeedback => 'கருத்தை அனுப்பவும்';

  @override
  String get feedbackPlaceholder =>
      'பிழை, பரிந்துரை அல்லது புகாரை எழுதுங்கள்...';

  @override
  String get feedbackSent => 'செய்தி அனுப்பப்பட்டது!';

  @override
  String get noFeedback => 'இதுவரை செய்திகள் இல்லை.';

  @override
  String get writeReply => 'உங்கள் பதிலை எழுதுங்கள்...';

  @override
  String get replySent => 'பதில் அனுப்பப்பட்டது!';

  @override
  String get systemAndFeedback => 'அமைப்பு';

  @override
  String get signature => 'கையெழுத்து';

  @override
  String get codexTeam => 'கோடெக்ஸ் குழு';

  @override
  String get feedbackTitle => 'பின்னூட்டம்';

  @override
  String get feedbackSubtitle =>
      'நாங்கள் உங்களிடமிருந்து கேட்க விரும்புகிறோம்!';

  @override
  String get feedbackHint => 'உங்கள் கருத்தை இங்கே எழுதுங்கள்...';

  @override
  String get feedbackError =>
      'கருத்தை அனுப்ப முடியவில்லை. பிறகு முயற்சிக்கவும்.';

  @override
  String get feedbackTypeLabel => 'கருத்து வகை';

  @override
  String get bugReport => 'பிழை அறிக்கை';

  @override
  String get featureRequest => 'அம்ச கோரிக்கை';

  @override
  String get generalFeedback => 'பொதுவான கருத்து';

  @override
  String get selectFeedbackType => 'கருத்து வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get feedbackTypeRequired => 'கருத்து வகை தேவை.';

  @override
  String get yourMessage => 'உங்கள் செய்தி';

  @override
  String get adminReply => 'நிர்வாகி பதில்';

  @override
  String get waitingForReply => 'பதிலுக்காக காத்திருக்கிறது...';

  @override
  String get updateAvailableTitle => 'புதிய புதுப்பிப்பு கிடைக்கிறது!';

  @override
  String get updateAvailableDesc =>
      'சிறந்த அனுபவத்திற்கும் புதிய அம்சங்களுக்கும் புதுப்பிப்பைப் பதிவிறக்கவும்.';

  @override
  String get updateRequiredDesc =>
      'பயன்பாட்டைத் தொடர்ந்து பயன்படுத்த, இந்தப் புதுப்பிப்பை நிறுவ வேண்டும்.';

  @override
  String get updateNowButton => 'இப்போது புதுப்பிக்கவும்';

  @override
  String get updateLaterButton => 'பின்னர்';

  @override
  String get updateRequiredWarning => 'இந்த மேம்படுத்தல் தேவை';

  @override
  String get tutorialHomeWalletTitle => 'வாலட் & ஸ்டோர்';

  @override
  String get tutorialHomeWalletDesc =>
      'உங்கள் கோடெக்ஸ் காயின் இருப்பைப் பார்த்து, கடையில் புதிய நாணயங்களை வாங்கவும்.';

  @override
  String get tutorialHomeNotificationsTitle => 'அறிவிப்புகள்';

  @override
  String get tutorialHomeNotificationsDesc =>
      'உங்கள் கதைகள் மற்றும் புதிய பின்தொடர்பவர்கள் பற்றிய உடனடி அறிவிப்புகளைப் பெறுங்கள்.';

  @override
  String get tutorialHomeChatTitle => 'செய்திகள்';

  @override
  String get tutorialHomeChatDesc =>
      'மற்ற எழுத்தாளர்கள் மற்றும் வாசகர்களுடன் செய்தி.';

  @override
  String get tutorialHomeForumTitle => 'மன்றம் & கலந்துரையாடல்';

  @override
  String get tutorialHomeForumDesc =>
      'சமூகத்துடன் தொடர்பு கொள்ளவும், தலைப்புகளைப் பற்றி விவாதிக்கவும் இங்கே பயன்படுத்தவும்.';

  @override
  String get tutorialHomeWriteTitle => 'கதை எழுது';

  @override
  String get tutorialHomeWriteDesc =>
      'உங்கள் சொந்தக் கதையை உருவாக்கி, அதை உலகுக்கு அறிவிக்க இந்தப் பொத்தானைக் கிளிக் செய்யவும்.';

  @override
  String get tutorialHomeProfileTitle => 'எனது சுயவிவரம்';

  @override
  String get tutorialHomeProfileDesc =>
      'உங்கள் கதைகள் மற்றும் சுயவிவர அமைப்புகளை நிர்வகிக்க இங்கே செல்லவும்.';

  @override
  String get tutorialHomeMatchTitle => 'எழுத்தாளர் போட்டி';

  @override
  String get tutorialHomeMatchDesc =>
      'புதிய எழுத்தாளர்களைக் கண்டறிந்து அவர்களுடன் பொருத்த இந்தப் பொத்தானைப் பயன்படுத்தவும்! முயற்சிப்போம்.';

  @override
  String get tutorialChatNewMsgTitle => 'புதிய செய்தி';

  @override
  String get tutorialChatNewMsgDesc =>
      'இங்கிருந்து புதிய அரட்டையைத் தொடங்கவும்.';

  @override
  String get tutorialChatSearchTitle => 'தேடு';

  @override
  String get tutorialChatSearchDesc => 'ஏற்கனவே உள்ள அரட்டைகளில் தேடவும்.';

  @override
  String get tutorialProfileEditTitle => 'சுயவிவரத்தைத் திருத்து';

  @override
  String get tutorialProfileEditDesc =>
      'உங்கள் சுயசரிதை, பயனர்பெயர் மற்றும் சுயவிவரப் புகைப்படங்களை இங்கே புதுப்பிக்கவும்.';

  @override
  String get tutorialProfileSettingsTitle => 'அமைப்புகள்';

  @override
  String get tutorialProfileSettingsDesc =>
      'பயன்பாட்டு விருப்பத்தேர்வுகள், தனியுரிமை அமைப்புகள் மற்றும் தீம் ஆகியவற்றை இங்கே நிர்வகிக்கவும்.';

  @override
  String get tutorialSearchTitle => 'விரிவான தேடல்';

  @override
  String get tutorialSearchDesc =>
      'கதையின் பெயர், ஆசிரியர் அல்லது முக்கிய வார்த்தைகள் மூலம் தேடவும்.';

  @override
  String get tutorialSearchCategoriesTitle => 'வகைகள்';

  @override
  String get tutorialSearchCategoriesDesc =>
      'நீங்கள் ஆர்வமுள்ள வகைகளைத் தேர்ந்தெடுப்பதன் மூலம் கதைகளை வடிகட்டவும்.';

  @override
  String get tutorialDiscussionTitle => 'விவாத தலைப்புகள்';

  @override
  String get tutorialDiscussionDesc =>
      'நீங்கள் சமூகத்துடன் தொடர்பு கொள்ளக்கூடிய தற்போதைய விவாதங்களைப் பார்க்கவும்.';

  @override
  String get tutorialDiscussionAddTitle => 'புதிய தலைப்பைத் திறக்கவும்';

  @override
  String get tutorialDiscussionAddDesc =>
      'உங்கள் சொந்த விவாதத் தலைப்பைத் தொடங்க இந்தப் பொத்தானைப் பயன்படுத்தவும்.';

  @override
  String get tutorialCoinPackagesTitle => 'கோடெக்ஸ் காயின் தொகுப்புகள்';

  @override
  String get tutorialCoinPackagesDesc =>
      'அசல் கதைகள் மற்றும் ஆதரவு எழுத்தாளர்களை அணுக நாணயங்களைப் பெறுங்கள்.';

  @override
  String get tutorialCoinFreeTitle => 'இலவச நாணயம்';

  @override
  String get tutorialCoinFreeDesc =>
      'விளம்பரங்கள் அல்லது தினசரி போனஸ்களைப் பார்த்து இலவச நாணயங்களைப் பெறுங்கள்.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'தரவரிசை வடிகட்டிகள்';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'வாராந்திர, மாதாந்திர அல்லது எல்லா நேரத்திலும் சிறந்தவற்றைக் காண்க.';

  @override
  String get tutorialLeaderboardListTitle => 'மேடை';

  @override
  String get tutorialLeaderboardListDesc =>
      'பயன்பாட்டின் மிகவும் பிரபலமான எழுத்தாளர்கள் மற்றும் கதைகளைக் கண்டறியவும்.';

  @override
  String get tutorialCreateStoryCoverTitle => 'கதை கவர்';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'வாசகர்களைக் கவர ஒரு கவர்ச்சியான அட்டைப் படத்தைப் பதிவேற்றவும்.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'கதை விவரங்கள்';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'தலைப்பு, சுருக்கம் மற்றும் வகைகளை அமைப்பதன் மூலம் உங்கள் கதையை வரையறுக்கவும்.';

  @override
  String get tutorialWriteStatsTitle => 'எழுத்தாளர் புள்ளிவிவரங்கள்';

  @override
  String get tutorialWriteStatsDesc =>
      'உங்கள் கதைகளின் மொத்த வாசிப்புகள், விருப்பங்கள் மற்றும் பின்தொடர்பவர்களை இங்கே கண்காணிக்கவும்.';

  @override
  String get tutorialWriteCreateTitle => 'புதிய கதையை உருவாக்கவும்';

  @override
  String get tutorialWriteCreateDesc =>
      'உங்கள் கற்பனையை கட்டவிழ்த்து விடுங்கள்! புதிய கதையை எழுத இந்த பொத்தானைப் பயன்படுத்தவும்.';

  @override
  String get tutorialReadingSettingsTitle => 'தோற்ற அமைப்புகள்';

  @override
  String get tutorialReadingSettingsDesc =>
      'நீங்கள் விரும்பியபடி எழுத்துரு அளவு, வகை மற்றும் பின்னணி வண்ணத்தை சரிசெய்யவும்.';

  @override
  String get tutorialReadingTtsTitle => 'குரல் வாசிப்பு';

  @override
  String get tutorialReadingTtsDesc =>
      'கதை கேட்க வேண்டுமா? இந்தப் பொத்தானைக் கொண்டு குரல் வாசிப்பைத் தொடங்கவும்.';

  @override
  String get tutorialReadingLikeTitle => 'லைக் மற்றும் கமெண்ட்';

  @override
  String get tutorialReadingLikeDesc =>
      'ஆசிரியரை ஆதரிக்க கதையை விரும்பவும் மற்றும் கருத்துகளில் எண்ணங்களைப் பகிரவும்.';

  @override
  String get tutorialMatchCardTitle => 'எழுத்தாளர் அட்டைகள்';

  @override
  String get tutorialMatchCardDesc =>
      'எழுத்தாளர் சுயவிவரங்கள் மற்றும் பிரபலமான கதைகளை இங்கே பார்க்கவும்.';

  @override
  String get tutorialMatchLikeTitle => 'பிடிக்கும்';

  @override
  String get tutorialMatchLikeDesc =>
      'எழுத்தாளரை விரும்புவதற்கு வலதுபுறமாக ஸ்வைப் செய்யவும் அல்லது இந்தப் பொத்தானை அழுத்தவும்.';

  @override
  String get tutorialMatchDislikeTitle => 'பாஸ்';

  @override
  String get tutorialMatchDislikeDesc =>
      'விருப்பமில்லை என்றால் இடதுபுறமாக ஸ்வைப் செய்யவும் அல்லது இந்தப் பட்டனை அழுத்தவும்.';

  @override
  String get tutorialMatchSuperLikeTitle => 'சூப்பர் லைக்';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'மிகவும் பிடித்திருக்கிறதா? கவனத்தை ஈர்க்க சூப்பர் லைக்!';

  @override
  String get tutorialSkip => 'தவிர்க்கவும்';

  @override
  String get tutorialContinueReadingTitle => 'தொடர்ந்து படிக்கவும்';

  @override
  String get tutorialContinueReadingDesc =>
      'நீங்கள் விட்ட இடத்திலிருந்து உங்கள் கதைகளைத் தொடரவும்.';

  @override
  String get tutorialStoryCardsTitle => 'கதை அட்டைகள்';

  @override
  String get tutorialStoryCardsDesc =>
      'படிக்கத் தொடங்க அல்லது விவரங்களைப் பார்க்க தட்டவும்.';

  @override
  String get tutorialLibraryTitle => 'உங்கள் நூலகம்';

  @override
  String get tutorialLibraryDesc =>
      'நீங்கள் சேமித்த கதைகள், பதிவிறக்கங்கள் மற்றும் வாசிப்புப் பட்டியல்களை இங்கே அணுகவும்.';

  @override
  String get tutorialMenuSettingsTitle => 'மெனு மற்றும் அமைப்புகள்';

  @override
  String get tutorialMenuSettingsDesc =>
      'இந்த மெனுவில் அமைப்புகள், தீம் விருப்பங்கள், லீடர்போர்டு மற்றும் பலவற்றைக் கண்டறியவும்.';

  @override
  String get tutorialWelcomeTitle => 'கோடெக்ஸுக்கு வரவேற்கிறோம்!';

  @override
  String get tutorialWelcomeDesc =>
      'பயன்பாட்டை உங்களுக்கு அறிமுகப்படுத்துவோம். பயணத்தைத் தொடர அல்லது தவிர்க்க எங்கு வேண்டுமானாலும் தட்டவும்.';

  @override
  String get totalLabel => 'மொத்தம்';

  @override
  String get reactionsLabel => 'எதிர்வினைகள்';

  @override
  String get voiceNotesLabel => 'குரல் குறிப்புகள்';

  @override
  String get recordLabel => 'பதிவு';

  @override
  String get noVoiceNotes => 'இன்னும் குரல் குறிப்புகள் இல்லை';

  @override
  String get firstVoiceNotePrompt => 'முதல் குரல் குறிப்பை விடுங்கள்!';

  @override
  String get microphonePermissionRequired => 'மைக்ரோஃபோன் அனுமதி தேவை';

  @override
  String get saveVoiceNote => 'குரல் குறிப்பைச் சேமிக்கவும்';

  @override
  String paragraphRecordingLabel(int index) {
    return '$index பத்திக்கான குரல் பதிவு';
  }

  @override
  String maxRecordingTime(String time) {
    return 'அதிகபட்சம் $time';
  }

  @override
  String get startRecordingPrompt => 'பதிவைத் தொடங்க பொத்தானைத் தட்டவும்';

  @override
  String get voiceNoteUploadError => 'குரல் குறிப்பு பதிவேற்றம் தோல்வியடைந்தது';

  @override
  String get report => 'அறிக்கை';

  @override
  String get podcastStudio => 'பாட்காஸ்ட் ஸ்டுடியோ';

  @override
  String get soundEffects => 'ஒலி விளைவுகள்';

  @override
  String get startNarrationPrompt =>
      'அத்தியாயத்தை விவரிக்கத் தொடங்க, பதிவு பொத்தானைத் தட்டவும்';

  @override
  String get narrationUploading => 'விவரிப்பு பதிவேற்றப்படுகிறது...';

  @override
  String get narrationUploadSuccess => 'வெற்றிகரமாக பதிவேற்றப்பட்டது!';

  @override
  String get narrationUploadError => 'பதிவேற்றம் தோல்வியடைந்தது';

  @override
  String get selectNarration => 'விவரிப்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String narratorLabel(String name) {
    return 'விவரிப்பவர்: $name';
  }

  @override
  String get noNarrations => 'இன்னும் விவரிப்புகள் இல்லை';

  @override
  String get firstNarrationPrompt => 'முதல் ஆடியோபுக்கை பதிவு செய்யுங்கள்!';

  @override
  String get pendingNarrationsEmpty => 'நிலுவையில் உள்ள விவரிப்புகள் இல்லை';

  @override
  String get approve => 'ஒப்புதல்';

  @override
  String get nowPlaying => 'இப்போது விளையாடுகிறது';

  @override
  String get sleepTimer => 'ஸ்லீப் டைமர்';

  @override
  String minutesLabel(int minutes) {
    return '$minutes நிமிடங்கள்';
  }

  @override
  String get endOfChapter => 'அத்தியாயத்தின் முடிவு';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes நிமிடங்களுக்குப் பிறகு நிறுத்தவும்';
  }

  @override
  String get newAudioChapter => 'புதிய ஆடியோ அத்தியாயம்';

  @override
  String get editAudioChapter => 'அத்தியாயத்தைத் திருத்தவும்';

  @override
  String get recordingStatusLabel => 'பதிவு செய்கிறது...';

  @override
  String get recordingCompleteLabel => 'பதிவு முடிந்தது';

  @override
  String get rerecordLabel => 'மறு பதிவு';

  @override
  String get readyToRecordLabel => 'பதிவு செய்ய தயார்';

  @override
  String get startRecordingActionLabel => 'பதிவைத் தொடங்க பொத்தானைத் தட்டவும்';

  @override
  String get storyFormat => 'கதை வடிவம்';

  @override
  String get writtenStory => 'எழுதப்பட்ட கதை';

  @override
  String get writeText => 'உரையாக எழுதுங்கள்';

  @override
  String get audioStory => 'ஆடியோ கதை';

  @override
  String get recordAudio => 'ஆடியோவாக பதிவு செய்யவும்';

  @override
  String get audioStoryInfo =>
      'உங்கள் கதையை ஆடியோவாக பதிவு செய்வீர்கள். மைக்ரோஃபோன் மூலம் ஒவ்வொரு அத்தியாயத்தையும் படிக்கலாம்.';

  @override
  String get effectRain => 'மழை';

  @override
  String get effectThunder => 'இடி';

  @override
  String get effectWind => 'காற்று';

  @override
  String get effectFire => 'நெருப்பு';

  @override
  String get effectOcean => 'கடல் அலைகள்';

  @override
  String get effectBirds => 'பறவைகள்';

  @override
  String get effectFootsteps => 'அடிச்சுவடுகள்';

  @override
  String get effectDoor => 'கதவு திறப்பு';

  @override
  String get effectKnock => 'கதவு தட்டும்';

  @override
  String get effectGlass => 'கண்ணாடி உடைப்பு';

  @override
  String get effectSuspense => 'சஸ்பென்ஸ்';

  @override
  String get effectRomantic => 'காதல்';

  @override
  String get effectHappy => 'மகிழ்ச்சி';

  @override
  String get effectSad => 'வருத்தம்';

  @override
  String get effectHorror => 'திகில்';

  @override
  String get effectCrowd => 'கூட்டம்';

  @override
  String get effectCity => 'நகரம்';

  @override
  String get effectForest => 'காடு';

  @override
  String get anonymousLabel => 'அநாமதேய';

  @override
  String get categoryNature => 'இயற்கை';

  @override
  String get categoryAction => 'செயல்';

  @override
  String get categoryMusic => 'இசை';

  @override
  String get categoryAmbience => 'சூழல்';

  @override
  String get pleaseEnterChapterTitle => 'அத்தியாயத்தின் தலைப்பை உள்ளிடவும்';

  @override
  String get pleaseRecordAudio => 'ஆடியோவை பதிவு செய்யவும்';

  @override
  String get paragraph => 'பத்தி';

  @override
  String get noPendingNarrations => 'நிலுவையில் உள்ள விவரிப்புகள் இல்லை';

  @override
  String effectsCount(int count) {
    return '$count விளைவுகள்';
  }

  @override
  String get studioGain => 'ஆதாயம்';

  @override
  String get studioReverb => 'எதிரொலி';

  @override
  String get studioNoiseReduction => 'சத்தம் குறைப்பு';

  @override
  String get micSettings => 'மைக் அமைப்புகள்';

  @override
  String get waveform => 'அலைவடிவம்';

  @override
  String get fromYourVoice => 'உங்கள் குரலில் இருந்து';

  @override
  String get listenNow => 'இப்போது கேளுங்கள்';

  @override
  String get minutes => 'நிமிடங்கள்';

  @override
  String get effectPiano => 'பியானோ';

  @override
  String get speed => 'வேகம்';

  @override
  String get likeVerb => 'பிடிக்கும்';

  @override
  String get studioRecording => 'பதிவு செய்தல்';

  @override
  String get studioPaused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get studioResume => 'ரெஸ்யூம்';

  @override
  String get studioStop => 'நிறுத்து';

  @override
  String get studioTrimStart => 'டிரிம் ஸ்டார்ட்';

  @override
  String get studioTrimEnd => 'டிரிம் எண்ட்';

  @override
  String get studioDeleteSegment => 'பிரிவை நீக்கு';

  @override
  String get studioNoiseRemoval => 'இரைச்சல் நீக்கம்';

  @override
  String get studioAudioCleaning => 'ஆடியோ சுத்தம்';

  @override
  String get studioEffectsLibrary => 'விளைவுகள் நூலகம்';

  @override
  String get authorNote => 'ஆசிரியரின் குறிப்பு';

  @override
  String get listenAuthorNote => 'ஆசிரியர் குறிப்பைக் கேளுங்கள்';

  @override
  String get addToCollection => 'சேகரிப்பில் சேர்க்கவும்';

  @override
  String get createCollection => 'சேகரிப்பை உருவாக்கவும்';

  @override
  String get collectionName => 'சேகரிப்பு பெயர்';

  @override
  String get myCollections => 'எனது தொகுப்புகள்';

  @override
  String get readyToRecord => 'பதிவு செய்ய தயார்';

  @override
  String get script => 'ஸ்கிரிப்ட்';

  @override
  String get autoScroll => 'ஆட்டோ ஸ்க்ரோல்';

  @override
  String get discardRecordingTitle => 'பதிவை நிராகரி';

  @override
  String get discardRecordingDesc => 'பதிவு விளக்கத்தை நிராகரி';

  @override
  String get uploadSuccess => 'பதிவேற்றம் வெற்றி';

  @override
  String uploadFailed(String error) {
    return 'பதிவேற்றம் தோல்வியடைந்தது';
  }

  @override
  String get narrationPublishedTitle => 'விவரிப்பு வெளியிடப்பட்டது';

  @override
  String get narrationPublishedDesc => 'விவரிப்பு வெளியிடப்பட்ட விளக்கம்';

  @override
  String get micPermissionRequired => 'மைக்ரோஃபோன் அனுமதி தேவை';

  @override
  String get giftLabel => 'பரிசு லேபிள்';

  @override
  String get bookmark => 'புக்மார்க்';

  @override
  String get bookmarkAdded => 'புக்மார்க் சேர்க்கப்பட்டது';

  @override
  String get bookmarkRemoved => 'புக்மார்க் அகற்றப்பட்டது';

  @override
  String get selectGift => 'பரிசைத் தேர்ந்தெடுக்கவும்';

  @override
  String giftSent(String name) {
    return 'பரிசு அனுப்பப்பட்டது: $name';
  }

  @override
  String get premiumListening => 'பிரீமியம் கேட்பது';

  @override
  String get noCollectionsYet => 'இதுவரை வசூல் இல்லை.';

  @override
  String get createFirstCollection => 'உங்கள் முதல் தொகுப்பை உருவாக்கவும்!';

  @override
  String storiesCount(int count) {
    return '$count கதைகள்';
  }

  @override
  String get addedToCollection => 'சேகரிப்பில் சேர்க்கப்பட்டது';

  @override
  String get removedFromCollection => 'சேகரிப்பிலிருந்து அகற்றப்பட்டது';

  @override
  String get reviewRecording => 'மதிப்பாய்வு பதிவு';

  @override
  String get rerecord => 'மறுபதிவு';

  @override
  String get exitRecordingTitle => 'பதிவிலிருந்து வெளியேறு';

  @override
  String get exitRecordingMessage => 'பதிவுசெய்தல் செய்தியிலிருந்து வெளியேறு';

  @override
  String get effectAdded => 'விளைவு சேர்க்கப்பட்டது';

  @override
  String get cutRegions => 'பகுதிகளை வெட்டுங்கள்';

  @override
  String get recording => 'பதிவு செய்தல்';

  @override
  String get ready => 'தயார்';

  @override
  String get voiceNote => 'குரல் குறிப்பு';

  @override
  String get ecoCancellation => 'சுற்றுச்சூழல் ரத்து';

  @override
  String get audioCompression => 'ஆடியோ சுருக்கம்';

  @override
  String get scriptReading => 'படித்தல்';

  @override
  String get scriptWriting => 'எழுதுதல்';

  @override
  String get scriptWritingHint => 'ஸ்கிரிப்ட் எழுதும் குறிப்பு';

  @override
  String get enterScriptHint => 'ஸ்கிரிப்ட் குறிப்பை உள்ளிடவும்';

  @override
  String get audioEditor => 'ஆடியோ எடிட்டர்';

  @override
  String get trimAudio => 'ஆடியோவை ஒழுங்கமைக்கவும்';

  @override
  String get audioEffects => 'ஆடியோ விளைவுகள்';

  @override
  String get fadeEffects => 'மங்கலான விளைவுகள்';

  @override
  String get backgroundMusic => 'பின்னணி இசை';

  @override
  String get noiseReduction => 'சத்தம் குறைப்பு';

  @override
  String get bassBoost => 'பாஸ் பூஸ்ட்';

  @override
  String get reverb => 'எதிரொலி';

  @override
  String get duration => 'கால அளவு';

  @override
  String get applyChanges => 'மாற்றங்களைப் பயன்படுத்தவும்';

  @override
  String get bgMusicRain => 'மழை';

  @override
  String get bgMusicForest => 'காடு';

  @override
  String get bgMusicPiano => 'பியானோ';

  @override
  String get bgMusicLofi => 'லோஃபி';

  @override
  String get bgMusicOcean => 'பெருங்கடல்';

  @override
  String get bgMusicCafe => 'கஃபே';

  @override
  String get equalizer => 'சமநிலைப்படுத்தி';

  @override
  String get bass => 'பாஸ்';

  @override
  String get treble => 'மும்மடங்கு';

  @override
  String get reset => 'மீட்டமை';

  @override
  String get addBookmark => 'புக்மார்க்கைச் சேர்க்கவும்';

  @override
  String get bookmarks => 'புக்மார்க்குகள்';

  @override
  String get noBookmarks => 'இதுவரை புக்மார்க்குகள் இல்லை.';

  @override
  String get downloadForOffline => 'ஆஃப்லைனில் பதிவிறக்கவும்';

  @override
  String get downloading => 'பதிவிறக்குகிறது...';

  @override
  String get deleteDownload => 'பதிவிறக்கத்தை நீக்கு';

  @override
  String get deleteDownloadConfirm => 'பதிவிறக்கத்தை நீக்கு உறுதிப்படுத்தவும்';

  @override
  String get shareAtTime => 'நேரத்தில் பகிரவும்';

  @override
  String get searchWord => 'சொல் தேடு';

  @override
  String get chapterTitle => 'அத்தியாயத்தின் தலைப்பு';

  @override
  String get apply => 'விண்ணப்பிக்கவும்';

  @override
  String get maxDistance => 'அதிகபட்ச தூரம்';

  @override
  String get defaultUserName => 'பயனர்';

  @override
  String get insufficientCoinsForSuperLike =>
      'எடிட்டர் தேர்வுக்கு போதுமான நாணயங்கள் இல்லை!';

  @override
  String get km => 'கி.மீ';

  @override
  String get storyNotFound => 'கதை கிடைக்கவில்லை';

  @override
  String get continueListening => 'தொடர்ந்து கேளுங்கள்';

  @override
  String get continueReadingPrefix => 'நீங்கள் சென்ற இடம்:';

  @override
  String get startListening => 'கேட்கத் தொடங்கு';

  @override
  String get minutesAbbr => 'நிமிடம்';

  @override
  String get audioNote => 'ஆடியோ குறிப்பு';

  @override
  String get commentAction => 'கருத்து';

  @override
  String get commentNotificationTitle => 'உங்கள் கதையில் புதிய கருத்து! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username ஒரு மேற்கோளில் கருத்து தெரிவித்துள்ளார்: \"$username\"';
  }

  @override
  String get tokenError => 'டோக்கன் தகவல் கிடைக்கவில்லை.';

  @override
  String get socialLikeNotifTitle => 'புதிய விருப்பம்';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name உங்கள் இடுகையை விரும்பினார்: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'புதிய பதில்';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return 'உங்கள் இடுகைக்கு $name பதிலளித்துள்ளார்: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'மேற்கோள் காட்டப்பட்டது';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name உங்கள் இடுகையை மேற்கோள் காட்டியுள்ளார்: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'மறுபதிவு செய்யப்பட்டது';

  @override
  String socialRepostNotifBody(String name) {
    return '$name உங்கள் இடுகையை மறுபதிவு செய்துள்ளார்.';
  }

  @override
  String get codexCoinRateTR => '1 கோடெக்ஸ் நாணயம் = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 கோடெக்ஸ் நாணயம் = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'தொகை CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'மேலாண்மை மற்றும் அமைப்புகள்';

  @override
  String get loginRequired => 'உள்நுழையவும்';

  @override
  String get noDrafts => 'வரைவுகள் எதுவும் இல்லை.';

  @override
  String get defaultShareText => 'கோடெக்ஸ் கதைகளில் இருந்து மேற்கோள்...';

  @override
  String get requiredField => 'இந்த புலம் தேவை';

  @override
  String get passwordMismatch => 'கடவுச்சொற்கள் பொருந்தவில்லை';

  @override
  String get other => 'மற்றவை';

  @override
  String get postUpdated => 'இடுகை புதுப்பிக்கப்பட்டது!';

  @override
  String get commentDeleted => 'கருத்து நீக்கப்பட்டது!';

  @override
  String get editComment => 'கருத்தைத் திருத்து';

  @override
  String get commentUpdated => 'கருத்து புதுப்பிக்கப்பட்டது!';

  @override
  String get userBlockedYou => 'இந்தப் பயனர் உங்களைத் தடுத்துள்ளார்';

  @override
  String get unblock => 'தடைநீக்கு';

  @override
  String get premiumSubscription => 'கோடெக்ஸ் பிரீமியம்';

  @override
  String get premiumActive => 'செயலில்';

  @override
  String get premiumFeatureNoAds => 'விளம்பரமில்லா அனுபவம்';

  @override
  String get premiumFeatureMonthlyCoins =>
      'ஒவ்வொரு மாதமும் 45 கோடெக்ஸ் நாணயங்கள்';

  @override
  String get premiumFeatureBadge => 'பிரத்தியேக பிரீமியம் பேட்ஜ்';

  @override
  String premiumExpiryDate(String date) {
    return 'காலாவதியாகும்: $date';
  }

  @override
  String get purchaseButton => 'கொள்முதல்';

  @override
  String get restorePurchases => 'வாங்குதல்களை மீட்டெடுக்கவும்';

  @override
  String get coinPackageSubtitle => 'கோடெக்ஸ் காயின் தொகுப்பு';

  @override
  String get premiumActivated =>
      'பிரீமியம் மெம்பர்ஷிப் செயல்படுத்தப்பட்டது! 🎉';

  @override
  String get giftReceivedTitle => 'பரிசு கிடைத்தது! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName உங்களுக்கு $senderName \'$senderName\' நாணயங்களை அனுப்பியுள்ளார்!';
  }

  @override
  String get giftSentTitle => 'பரிசு அனுப்பப்பட்டது ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'நீங்கள் $amount நாணயங்களை ஆசிரியருக்கு $amount அனுப்பியுள்ளீர்கள்.';
  }

  @override
  String get premiumActiveTitle => 'பிரீமியம் செயலில்! 🌟';

  @override
  String get premiumActiveBody =>
      'உங்கள் கோடெக்ஸ் பிரீமியம் உறுப்பினர் வெற்றிகரமாக செயல்படுத்தப்பட்டது. நன்றி!';

  @override
  String get coinsLoadedTitle => 'நாணயங்கள் ஏற்றப்பட்டன 💰';

  @override
  String coinsLoadedBody(int amount) {
    return 'உங்கள் கணக்கில் $amount நாணயங்கள் சேர்க்கப்பட்டன. மகிழ்ச்சியான வாசிப்பு!';
  }

  @override
  String get editorsChoiceDesc =>
      'கண்டிப்பாக படிக்கவும், கண்டிப்பாக பார்க்கவும்';

  @override
  String get channels => 'சேனல்கள்';

  @override
  String get createChannel => 'சேனலை உருவாக்கவும்';

  @override
  String get channelDesc => 'விளக்கம்';

  @override
  String get channelNameHint => 'எ.கா: புத்தகக் கழகம்';

  @override
  String get joinChannel => 'சேனலில் சேரவும்';

  @override
  String get channelMembers => 'உறுப்பினர்கள்';

  @override
  String get noChannels => 'இதுவரை சேனல்கள் இல்லை. ஒன்றை உருவாக்கு!';

  @override
  String get createChannelTitle => 'சேனலை உருவாக்கவும்';

  @override
  String get noPinnedMessages => 'பின் செய்யப்பட்ட செய்திகள் இல்லை.';

  @override
  String pinnedBy(String senderName) {
    return '$senderName ஆல் பின் செய்யப்பட்டது';
  }

  @override
  String slowModeActive(int seconds) {
    return 'மெதுவான பயன்முறை செயலில் உள்ளது. ${seconds}s காத்திருக்கவும்.';
  }

  @override
  String get uploadingMedia => 'மீடியாவைப் பதிவேற்றுகிறது...';

  @override
  String get shareImage => 'படத்தைப் பகிரவும்';

  @override
  String get shareVideo => 'வீடியோவைப் பகிரவும்';

  @override
  String get camera => 'கேமரா';

  @override
  String get moderationSettings => 'அளவீட்டு அமைப்புகள்';

  @override
  String get slowMode => 'மெதுவான பயன்முறை';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'செய்திகளுக்கு இடையே ${seconds}s காத்திருப்பு நேரம்';
  }

  @override
  String get selectDuration => 'கால அளவைத் தேர்ந்தெடுக்கவும்';

  @override
  String userMutedFor(String duration) {
    return '$duration க்கு பயனர் முடக்கப்பட்டார்';
  }

  @override
  String get myProfile => 'எனது சுயவிவரம்';

  @override
  String get promoteToAdmin => 'நிர்வாகியாக பதவி உயர்வு';

  @override
  String get demoteAdmin => 'நிர்வாகியை அகற்று';

  @override
  String get muteUser => 'முடக்கு';

  @override
  String get kick => 'உதை';

  @override
  String get ban => 'தடை செய்';

  @override
  String get unpinMessage => 'செய்தியை அகற்று';

  @override
  String get pinMessage => 'பின் செய்தி';

  @override
  String welcomeToRoom(String roomName) {
    return '#$roomName அறைக்கு வரவேற்கிறோம்!';
  }

  @override
  String get startConversation => 'உரையாடலைத் தொடங்குங்கள்.';

  @override
  String get typeToSearch => 'தேட தட்டச்சு செய்யவும்';

  @override
  String noResultsFor(String query) {
    return '\"$query\" க்கான முடிவுகள் இல்லை';
  }

  @override
  String get changePassword => 'கடவுச்சொல்லை மாற்றவும்';

  @override
  String get oldPassword => 'பழைய கடவுச்சொல்';

  @override
  String get newPassword => 'புதிய கடவுச்சொல்';

  @override
  String get passwordRequired => 'கடவுச்சொல் தேவை';

  @override
  String get incorrectPassword => 'தவறான கடவுச்சொல்';

  @override
  String get passwordUpdated => 'கடவுச்சொல் வெற்றிகரமாக புதுப்பிக்கப்பட்டது';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomNameக்கான கடவுச்சொல்லை உள்ளிடவும்';
  }

  @override
  String get textChannels => 'உரை சேனல்கள்';

  @override
  String get createTextChannel => 'உரை சேனலை உருவாக்கவும்';

  @override
  String get textChannel => 'உரை சேனல்';

  @override
  String get lockedChannel => 'பூட்டப்பட்ட சேனல் (குறியாக்கப்பட்ட)';

  @override
  String get editChannel => 'சேனலைத் திருத்தவும்';

  @override
  String get channelDescription => 'சேனல் விளக்கம்';

  @override
  String get members => 'உறுப்பினர்கள்';

  @override
  String get online => 'ஆன்லைன்';

  @override
  String get offline => 'ஆஃப்லைன்';

  @override
  String get owner => 'உரிமையாளர்';

  @override
  String get admin => 'நிர்வாகி';

  @override
  String slowModeDesc(int seconds) {
    return 'உறுப்பினர்கள் ஒவ்வொரு $seconds வினாடிகளுக்கும் செய்தி அனுப்பலாம்.';
  }

  @override
  String get channelCreated => 'சேனல் வெற்றிகரமாக உருவாக்கப்பட்டது';

  @override
  String get channelDeleted => 'சேனல் நீக்கப்பட்டது';

  @override
  String get deleteChannelConfirm =>
      'இந்த சேனலை நிச்சயமாக நீக்க விரும்புகிறீர்களா? செயல்தவிர்க்க முடியாது.';

  @override
  String get leaveChannelConfirm =>
      'நிச்சயமாக இந்தச் சேனலை விட்டு வெளியேற விரும்புகிறீர்களா?';

  @override
  String get messagePinned => 'செய்தி பின் செய்யப்பட்டது';

  @override
  String get messageUnpinned => 'செய்தி அகற்றப்பட்டது';

  @override
  String get searchChannels => 'சேனல்களைத் தேடுங்கள்';

  @override
  String get searchMembers => 'உறுப்பினர்களைத் தேடுங்கள்';

  @override
  String get noMembers => 'உறுப்பினர்கள் இல்லை';

  @override
  String get gallery => 'தொகுப்பு';

  @override
  String get copyText => 'உரையை நகலெடுக்கவும்';

  @override
  String get readingListCreated => 'வாசிப்பு பட்டியல் உருவாக்கப்பட்டது';

  @override
  String get readingListDeleted => 'வாசிப்புப் பட்டியல் நீக்கப்பட்டது';

  @override
  String get addToReadingList => 'வாசிப்புப் பட்டியலில் சேர்க்கவும்';

  @override
  String get createReadingList => 'வாசிப்பு பட்டியலை உருவாக்கவும்';

  @override
  String get publicList => 'பொது';

  @override
  String get privateList => 'தனிப்பட்ட பட்டியல்';

  @override
  String get emptyReadingList => 'இந்த வாசிப்பு பட்டியல் காலியாக உள்ளது';

  @override
  String get join => 'சேருங்கள்';

  @override
  String get required => 'தேவை';

  @override
  String get closeSearch => 'தேடலை மூடு';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'கோடெக்ஸில் நான் உருவாக்கிய \'$listName\' வாசிப்புப் பட்டியலைப் பாருங்கள்! $listName சிறந்த கதைகளைக் கொண்டுள்ளது.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'எனது கோடெக்ஸ் வாசிப்புப் பட்டியல்: $listName';
  }

  @override
  String get noReadingListsCreated =>
      'நீங்கள் இதுவரை எந்தப் பட்டியலையும் உருவாக்கவில்லை.';

  @override
  String get noPublicReadingLists =>
      'இந்தப் பயனருக்குப் பொதுப் பட்டியல்கள் இல்லை.';

  @override
  String get untitledCollection => 'பெயரிடப்படாத தொகுப்பு';

  @override
  String get shareList => 'பகிர்வு பட்டியல்';

  @override
  String get addMembers => 'உறுப்பினர்களைச் சேர்க்கவும்';

  @override
  String get broadcastChannel => 'ஒளிபரப்பு சேனல்';

  @override
  String get broadcastRoom => 'ஒளிபரப்பு அறை';

  @override
  String get onlyAdminsCanPostInRoom =>
      'இந்த அறையில் நிர்வாகிகள் மட்டுமே இடுகையிட முடியும்.';

  @override
  String get roomCapacity => 'அறை கொள்ளளவு';

  @override
  String get unlimited => 'வரம்பற்ற';

  @override
  String usersCount(int count) {
    return '$count பயனர்கள்';
  }

  @override
  String get roomFull => 'அறை நிறைந்தது';

  @override
  String get joinRoom => 'அறையில் சேரவும்';

  @override
  String chapterAge(String age) {
    return 'அத்தியாயம் $age';
  }

  @override
  String get synopsis => 'சுருக்கம்';

  @override
  String get nextBook => 'அடுத்த புத்தகம்';

  @override
  String get currentlyReading => 'தற்போது படிக்கிறேன்';

  @override
  String get editorsChoiceAction => 'ஆசிரியர் தேர்வு';

  @override
  String matchScore(int score) {
    return '%$score பொருத்தம்';
  }

  @override
  String get nearby => 'அருகில்';

  @override
  String get editMatchProfile => 'போட்டி சுயவிவரத்தைத் திருத்தவும்';

  @override
  String get photosMax5 => 'புகைப்படங்கள் (அதிகபட்சம் 6)';

  @override
  String get booksReadCount => 'படித்த புத்தகங்கள்';

  @override
  String get favoriteBook => 'பிடித்த புத்தகம்';

  @override
  String get top10Books => 'பிடித்த புத்தகங்கள்';

  @override
  String get bookLabel => 'புத்தகம்';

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
  String get publishedANewStory => 'ஒரு புதிய கதையை வெளியிட்டார்';

  @override
  String get publishedANewChapter => 'ஒரு புதிய அத்தியாயத்தை வெளியிட்டது';

  @override
  String get codexChatTitle => 'கோடெக்ஸுடன் அரட்டையடிக்கவும்';

  @override
  String get codexChatSubtitle => 'கதாபாத்திரங்களுடன் அரட்டையடிக்கவும்';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'கோடெக்ஸ் தயாராகிறது...';

  @override
  String get codexActivate => 'கோடெக்ஸை செயல்படுத்தவும்';

  @override
  String get codexLoadingInfo =>
      'கோடெக்ஸ் இயந்திரத்தைப் பதிவிறக்குகிறது (~2.5 ஜிபி). இது முழுவதுமாக ஆஃப்லைனில் பயன்படுத்துவதற்கான ஒரு முறை செயல்முறையாகும்.';

  @override
  String get codexFirstTimeInfo =>
      'இந்தக் கேரக்டருடன் அரட்டையடிக்க, உங்கள் ஃபோனில் (~2.5 ஜிபி) நான் கோடெக்ஸ் இன்ஜினைப் பதிவிறக்க வேண்டும். பதிவிறக்கம் செய்தவுடன், இது 100% ஆஃப்லைனில் வேலை செய்கிறது.';

  @override
  String get stopDownload => 'பதிவிறக்கத்தை நிறுத்து';

  @override
  String get codexOfflineSupport => 'பதிவிறக்கிய பிறகு இணையம் தேவையில்லை';

  @override
  String get poweredByCodex => 'கோடெக்ஸ் மூலம் இயக்கப்படுகிறது';

  @override
  String get aboutCodex => 'கோடெக்ஸ் பற்றி';

  @override
  String get codexDescription =>
      'கோடெக்ஸ் என்பது கோடெக்ஸ் ஸ்டோரிக்காக உருவாக்கப்பட்ட தனியுரிம AI இன்ஜின் ஆகும். அனைத்து செயலாக்கங்களும் உங்கள் சாதனத்தில் நேரடியாக நடக்கும்.';

  @override
  String get codexLabelEngine => '🚀 எஞ்சின்';

  @override
  String get codexLabelPrivacy => '🔒 தனியுரிமை';

  @override
  String get codexLabelInternet => '🌐 இணையம்';

  @override
  String get codexLabelChat => '💬 அரட்டை';

  @override
  String get codexStatusUnlimitedChat => 'வரம்பற்ற செய்தியிடல்';

  @override
  String get codexStatusPrivacyInfo => 'தரவு சாதனத்தை விட்டு வெளியேறாது';

  @override
  String get codexStatusNoInternet => 'தேவையில்லை (முழுமையாக ஆஃப்லைனில்)';

  @override
  String get codexStatusCheckingDevice => 'சாதனத்தைச் சரிபார்க்கிறது...';

  @override
  String get codexStatusCheckingModel => 'மாதிரி கோப்பை சரிபார்க்கிறது...';

  @override
  String get codexStatusLoadingContext =>
      'அத்தியாயங்கள் மற்றும் எழுத்துச் சூழலை ஏற்றுகிறது...';

  @override
  String get codexStatusStartingSession => 'எழுத்து அமர்வு தொடங்குகிறது...';

  @override
  String get codexToChatWith => 'அரட்டை அடிக்க';

  @override
  String codexChatHint(String characterName) {
    return '$characterName உடன் பேசுங்கள்...';
  }

  @override
  String get codexModelNotReady =>
      'மாதிரி கோப்பு கிடைக்கவில்லை. முதலில் பதிவிறக்கவும்.';

  @override
  String get storyWorldTitle => 'கதை உலகம்';

  @override
  String get charactersTab => 'பாத்திரங்கள்';

  @override
  String get glossaryTab => 'சொற்களஞ்சியம்';

  @override
  String get timelineTab => 'காலவரிசை';

  @override
  String get factionsTab => 'பிரிவுகள்';

  @override
  String get worldMapTab => 'உலக வரைபடம்';

  @override
  String get relationMapTab => 'உறவு வரைபடம்';

  @override
  String get factionName => 'பிரிவு பெயர்';

  @override
  String get factionMotto => 'பொன்மொழி';

  @override
  String get factionMottoHint => 'உதாரணம்: ஒற்றுமையே பலம்...';

  @override
  String get factionDescription => 'விளக்கம்';

  @override
  String get factionColor => 'நிறம்';

  @override
  String get factionMembers => 'உறுப்பினர்கள்';

  @override
  String get addFaction => 'பிரிவைச் சேர்க்கவும்';

  @override
  String get editFaction => 'பிரிவைத் திருத்து';

  @override
  String get noFactionsYet => 'பிரிவுகள் எதுவும் சேர்க்கப்படவில்லை.';

  @override
  String get selectMembers => 'உறுப்பினர்களைத் தேர்ந்தெடுக்கவும்';

  @override
  String memberCount(int count) {
    return '$count உறுப்பினர்கள்';
  }

  @override
  String get addRelation => 'உறவைச் சேர்க்கவும்';

  @override
  String get editRelation => 'உறவைத் திருத்து';

  @override
  String get relationType => 'வகை';

  @override
  String get relationRomantic => '❤️ காதல்';

  @override
  String get relationEnemy => '⚔️ எதிரி';

  @override
  String get relationFamily => '👨‍👩‍👧 குடும்பம்';

  @override
  String get relationAlly => '🤝 கூட்டாளி';

  @override
  String get relationRival => '🔥 போட்டியாளர்';

  @override
  String get relationMentor => '🎓 வழிகாட்டி';

  @override
  String get relationBetrayal => '💔 துரோகம்';

  @override
  String get relationServant => '🛡️ வேலைக்காரன்';

  @override
  String get relationPolitical => '🏛️ அரசியல்';

  @override
  String get relationMysterious => '❓ மர்மமானது';

  @override
  String get relationDescription => 'விளக்கம்';

  @override
  String get relationStrength => 'உறவு வலிமை';

  @override
  String get relationDirection => 'திசை';

  @override
  String get oneWay => 'ஒரு வழி';

  @override
  String get twoWay => 'இரு வழி';

  @override
  String get showAll => 'அனைத்து';

  @override
  String get connections => 'இணைப்புகள்';

  @override
  String get noRelationsYet =>
      'பாத்திர உறவுகள் எதுவும் இதுவரை சேர்க்கப்படவில்லை.';

  @override
  String get selectCharacter => 'பாத்திரத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get fromCharacter => 'இருந்து';

  @override
  String get toCharacter => 'செய்ய';

  @override
  String get characterStatus => 'நிலை';

  @override
  String get statusAlive => 'உயிருடன்';

  @override
  String get statusDead => 'இறந்து போனது';

  @override
  String get statusMissing => 'காணவில்லை';

  @override
  String get statusUnknown => 'தெரியவில்லை';

  @override
  String get firstAppearance => 'முதல் தோற்றம்';

  @override
  String get firstAppearanceHint => 'எ.கா: அத்தியாயம் 3';

  @override
  String get personalityTraits => 'ஆளுமைப் பண்புகள்';

  @override
  String get addTrait => 'பண்பைச் சேர்க்கவும்';

  @override
  String get traitName => 'பண்பு பெயர்';

  @override
  String get traitNameHint => 'எ.கா: தைரியம்';

  @override
  String get traitValue => 'மதிப்பு (1-10)';

  @override
  String get characterGallery => 'கேரக்டர் கேலரி';

  @override
  String get addImage => 'படத்தைச் சேர்க்கவும்';

  @override
  String get characterProfile => 'எழுத்து விவரக்குறிப்பு';

  @override
  String get worldMap => 'உலக வரைபடம்';

  @override
  String get uploadMap => 'வரைபடத்தைப் பதிவேற்றவும்';

  @override
  String get addPin => 'பின்னைச் சேர்க்கவும்';

  @override
  String get editPin => 'பின்னைத் திருத்து';

  @override
  String get pinTitle => 'இருப்பிடத்தின் பெயர்';

  @override
  String get pinDescription => 'இருப்பிட விளக்கம்';

  @override
  String get noPinsYet => 'இன்னும் பின்கள் எதுவும் சேர்க்கப்படவில்லை.';

  @override
  String get noMapYet => 'இதுவரை உலக வரைபடம் எதுவும் பதிவேற்றப்படவில்லை.';

  @override
  String get tapToAddPin => 'பின்னைச் சேர்க்க வரைபடத்தில் தட்டவும்';

  @override
  String get authorControls => 'ஆசிரியர் கட்டுப்பாடுகள்';

  @override
  String get visibilitySettings => 'தெரிவுநிலை அமைப்புகள்';

  @override
  String get hideItem => 'மறை';

  @override
  String get showItem => 'காட்டு';

  @override
  String get spoilerProtection => 'ஸ்பாய்லர் பாதுகாப்பு';

  @override
  String get visibleAfterChapter => 'அத்தியாயத்திற்குப் பிறகு தெரியும்';

  @override
  String get worldStats => 'உலக புள்ளிவிவரங்கள்';

  @override
  String get hiddenItems => 'மறைக்கப்பட்ட பொருட்கள்';

  @override
  String get visibleItems => 'காணக்கூடிய பொருட்கள்';

  @override
  String get exploreWorld => 'உலகத்தை ஆராயுங்கள்';

  @override
  String get worldBuilding => 'உலக கட்டிடம்';

  @override
  String get noContentYet => 'இதுவரை எந்த உள்ளடக்கமும் சேர்க்கப்படவில்லை.';

  @override
  String get writeToCreateStory => 'ஒரு கதையை உருவாக்க எழுதுங்கள்';

  @override
  String get recordToCreateStory => 'ஒரு கதையை உருவாக்க பதிவு செய்யுங்கள்';

  @override
  String get voiceNoteManagementDesc =>
      'உங்கள் கதையுடன் குரல் குறிப்பு இணைக்கப்பட்டுள்ளது. நீங்கள் என்ன செய்ய விரும்புகிறீர்கள்?';

  @override
  String get draftAutoLoaded => 'வரைவு தானாக ஏற்றப்பட்டது';

  @override
  String get draftFound => 'வரைவு கிடைத்தது';

  @override
  String get draftRestoreQuestion =>
      'உங்களிடம் சேமிக்கப்படாத வரைவு உள்ளது. நீங்கள் அதை ஏற்ற விரும்புகிறீர்களா?';

  @override
  String get noDelete => 'இல்லை, நீக்கு';

  @override
  String get yesLoad => 'ஆம், ஏற்றவும்';

  @override
  String get selectHint => 'தேர்ந்தெடு...';

  @override
  String get currentMembers => 'தற்போதைய உறுப்பினர்கள்';

  @override
  String get charactersCount => 'எழுத்துக்களை எண்ணுங்கள்';

  @override
  String get wordCountLabel => 'வார்த்தைகளை எண்ணுங்கள்';

  @override
  String get overview => 'கண்ணோட்டம்';

  @override
  String get analytics => 'பகுப்பாய்வு';

  @override
  String get quickLook => 'விரைவான பார்வை';

  @override
  String get likesNoun => 'விரும்புகிறது';

  @override
  String get commentsNoun => 'கருத்துகள்';

  @override
  String get libraryNoun => 'நூலகம்';

  @override
  String get authorNoteTab => 'ஆசிரியரின் குறிப்பு';

  @override
  String get storyTip => 'கதை குறிப்பு';

  @override
  String get dashboardAuthorNoteDesc =>
      'உங்கள் அட்டைப் படம் உயர் தரத்தில் இருப்பதை உறுதிசெய்யவும். வாசகர்கள் கவர்ச்சிகரமான அட்டைகளில் 40% அதிகமாக கிளிக் செய்க.';

  @override
  String get formatInteractive => 'ஊடாடும் கதை';

  @override
  String get formatStandard => 'தரநிலை';

  @override
  String get interactiveStoryDesc =>
      'வாசகர் தேர்வுகளின் அடிப்படையில் கிளை பாதைகள் மற்றும் வெவ்வேறு முடிவுகளுடன் ஊடாடும் புனைகதையை உருவாக்கவும்.';

  @override
  String get standardStoryDesc =>
      'அத்தியாயம் அத்தியாயம் எழுதப்பட்ட பாரம்பரிய நேரியல் வாசிப்பு அனுபவம்.';

  @override
  String get nodes => 'முனைகள்';

  @override
  String get roadmap => 'சாலை வரைபடம்';

  @override
  String get howToWriteInteractive => 'ஒரு ஊடாடும் கதையை எழுதுவது எப்படி?';

  @override
  String get howToWriteStep1Title => 'தொடக்க முனையை உருவாக்கவும்';

  @override
  String get howToWriteStep1Desc =>
      'நீங்கள் சேர்க்கும் முதல் முனை கதையின் நுழைவுப் புள்ளியாக மாறும்.';

  @override
  String get howToWriteStep2Title => 'கதை உரையை எழுதுங்கள்';

  @override
  String get howToWriteStep2Desc =>
      'முனையின் உள்ளே வாசகர் பார்க்கும் பத்திகளை எழுதுங்கள்.';

  @override
  String get howToWriteStep3Title => 'முடிவு விருப்பங்களைச் சேர்க்கவும்';

  @override
  String get howToWriteStep3Desc =>
      'வாசகருக்கு \'இடதுபுறம் செல்\', \'வலதுபுறம் செல்\' போன்ற பொத்தான்களைச் சேர்க்கவும்.';

  @override
  String get howToWriteStep4Title => 'முனைகளை ஒன்றாக இணைக்கவும்';

  @override
  String get howToWriteStep4Desc =>
      'ஒவ்வொரு முடிவும் எந்த முனைக்கு வழிவகுக்கும் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get howToWriteStep5Title => 'இறுதிப் புள்ளிகளை அமைக்கவும்';

  @override
  String get howToWriteStep5Desc =>
      'கதை முடிவடையும் முனைகளை \'எண்ட் பாயிண்ட்\' எனக் குறிக்கவும்.';

  @override
  String get gotItClose => 'புரிந்தது, அருகில்';

  @override
  String get totalNodes => 'மொத்த முனைகள்';

  @override
  String get endPoints => 'இறுதிப் புள்ளிகள்';

  @override
  String get noChoiceNodes => 'தேர்வுகள் இல்லை';

  @override
  String get unlinkedOptions => 'இணைக்கப்படவில்லை';

  @override
  String get fullyLinked => 'முழுமையாக இணைக்கப்பட்டுள்ளது';

  @override
  String get missingLink => 'இணைப்பு இல்லை';

  @override
  String get noOptions => 'விருப்பங்கள் இல்லை';

  @override
  String get endNode => 'முனை முனை';

  @override
  String get unlinked => 'இணைக்கப்படவில்லை';

  @override
  String get notSet => 'அமைக்கப்படவில்லை';

  @override
  String nodeOptions(int count) {
    return 'விருப்பங்கள்: $count';
  }

  @override
  String get deleteNodeWarning =>
      'இந்த முனையையும் அதனுடன் இணைக்கப்பட்ட விருப்பங்களையும் நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get treeStartNode => 'தொடக்க முனை';

  @override
  String get treeNormalNode => 'வழக்கமான முனை';

  @override
  String get treeEndNode => 'முனை முனை';

  @override
  String get treeWarning => 'காணவில்லை/பிழை';

  @override
  String routeTo(String target) {
    return 'இலக்கு: $target';
  }

  @override
  String get nodeEditor => 'முனை எடிட்டர்';

  @override
  String get addNode => 'புதிய முனையைச் சேர்க்கவும்';

  @override
  String get editNode => 'முனையைத் திருத்து';

  @override
  String get nodeTitle => 'முனை தலைப்பு';

  @override
  String get nodeContent => 'கதை உள்ளடக்கம்';

  @override
  String get nodeTitleHint => 'எ.கா: இருண்ட காடு';

  @override
  String get nodeContentHint =>
      'கதையின் இந்த பகுதியில் என்ன நடக்கிறது? காட்சியை விவரிக்க...';

  @override
  String get nodeIsEnd => 'இது ஒரு END புள்ளியா?';

  @override
  String get nodeIsEndDesc =>
      'தேர்ந்தெடுக்கப்பட்டால், விருப்பத்தேர்வுகள் வழங்கப்படாது மற்றும் கதை இங்கே முடிவடைகிறது.';

  @override
  String get options => 'விருப்பங்கள்';

  @override
  String get addOption => 'விருப்பத்தைச் சேர்க்கவும்';

  @override
  String get optionTextHint => 'எ.கா: காட்டுக்குள் ஆழமாகச் செல்லுங்கள்';

  @override
  String get targetNodeNotSet => 'இலக்கு முனை அமைக்கப்படவில்லை';

  @override
  String targetNodeSet(String target) {
    return 'இலக்கு: $target';
  }

  @override
  String get selectTargetNode => 'இலக்கு முனையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get nodeStartStart => 'மீண்டும் தொடங்குங்கள்';

  @override
  String nodeTransitions(int count) {
    return 'படி $count';
  }

  @override
  String get decisionRequired => 'முடிவு தேவை:';

  @override
  String get noOptionForReader =>
      'இங்கே வாசகருக்கு விருப்பங்கள் எதுவும் சேர்க்கப்படவில்லை.';

  @override
  String get optionNotLinked =>
      'இந்த விருப்பம் இன்னும் எந்த முனையுடனும் இணைக்கப்படவில்லை!';

  @override
  String get storyEnd => 'முடிவு';

  @override
  String storyEndSteps(int count) {
    return 'இந்த முடிவை $count படிகளில் அடைந்துவிட்டீர்கள்!';
  }

  @override
  String get storyEndChoices =>
      'உங்கள் தேர்வுகள் இந்த முடிவுக்கு உங்களை அழைத்துச் சென்றன.';

  @override
  String get playAgainDiff => 'வெவ்வேறு தேர்வுகளுடன் மீண்டும் விளையாடுங்கள்';

  @override
  String get badgeInteractive => 'ஊடாடும்';

  @override
  String get badgeDuet => 'டூயட்';

  @override
  String get badgeAudioBook => 'ஆடியோபுக்';

  @override
  String get likeLoginRequired => 'விரும்புவதற்கு நீங்கள் உள்நுழைய வேண்டும்.';

  @override
  String get giftLoginRequired => 'பரிசை அனுப்ப நீங்கள் உள்நுழைய வேண்டும்.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount நாணயங்கள் ஆசிரியருக்கு அனுப்பப்பட்டது! நன்றி 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'பரிசு அனுப்ப முடியவில்லை: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'பிழை ஏற்பட்டது: $error';
  }

  @override
  String get targetNodeNotFound => 'இலக்கு முனை காணப்படவில்லை.';

  @override
  String get noDataFound => 'தரவு எதுவும் கிடைக்கவில்லை.';

  @override
  String get goBack => 'திரும்பி செல்';

  @override
  String welcomeUser(String name) {
    return 'வரவேற்கிறோம், $name';
  }

  @override
  String get writeJourneyReady =>
      'உங்கள் ஆசிரியர் பயணத்தில் இன்று நீங்கள் என்ன செய்ய முடியும்?';

  @override
  String get coAuthors => 'இணை ஆசிரியர்கள்';

  @override
  String get addCoAuthor => 'சேர்';

  @override
  String get noCoAuthorsYet => 'இதுவரை இணை ஆசிரியர்கள் இல்லை.';

  @override
  String get searchUserHint => 'பயனர்பெயருடன் தேடவும்...';

  @override
  String get coAuthorInviteTitle => 'இணை ஆசிரியர் அழைப்பு';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName உங்களை \'$senderName\' கதைக்கு இணை ஆசிரியராகச் சேர்த்துள்ளார்!';
  }

  @override
  String get unnamedStory => 'பெயரிடப்படாத கதை';

  @override
  String get anonymousWriter => 'ஒரு எழுத்தாளர்';

  @override
  String currentlyEditing(String name) {
    return 'தற்போது திருத்துகிறது: $name';
  }

  @override
  String get unnamedCoAuthor => 'இணை ஆசிரியர்';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'கோடெக்ஸ் ஒரிஜினல்களுக்கு குறைந்தது 3 அத்தியாயங்களையாவது விட்டுவிடுமாறு பரிந்துரைக்கிறோம். வாசகர்கள் முதல் அத்தியாயங்களை ரசித்தால், அவர்கள் மீதமுள்ள கதையை வாங்க விரும்புவார்கள்.';

  @override
  String get swipeUpForNextCody => 'அடுத்த கோடிக்கு மேலே ஸ்வைப் செய்யவும்';

  @override
  String get featuresSection => 'அம்சங்கள்';

  @override
  String get codexWrapped => 'கோடெக்ஸ் சுற்றப்பட்டது';

  @override
  String get codexWrappedDesc => 'உங்கள் வருடாந்திர வாசிப்பு சுருக்கம்';

  @override
  String get readingChallenges => 'வாசிப்பு சவால்கள்';

  @override
  String get readingChallengesDesc => 'உங்கள் வாசிப்பு இலக்குகளை அமைக்கவும்';

  @override
  String get writingStreak => 'எழுத்துத் தொடர்';

  @override
  String get writingStreakDesc =>
      'உங்கள் தினசரி எழுதும் பழக்கத்தைக் கண்காணிக்கவும்';

  @override
  String get bookClubs => 'புத்தக கிளப்புகள்';

  @override
  String get bookClubsDesc => 'ஒன்றாகப் படித்து விவாதிக்கவும்';

  @override
  String get writingMarathon => 'மராத்தான் எழுதுதல்';

  @override
  String get writingMarathonDesc => 'NaNoWriMo பாணி நிகழ்வுகள்';

  @override
  String get wrappedLoading => 'உங்கள் ஆண்டை சுருக்கமாக...';

  @override
  String get wrappedNoData => 'இன்னும் போதுமான தரவு இல்லை';

  @override
  String get wrappedNoDataDesc =>
      'உங்கள் கோடெக்ஸ் மூடப்பட்டதைத் திறக்க தொடர்ந்து படித்து எழுதுங்கள்!';

  @override
  String get wrappedSwipe => 'ஸ்வைப் செய்யவும்';

  @override
  String wrappedYourYear(int year) {
    return '$year உங்கள் ஆண்டு!';
  }

  @override
  String get wrappedStoriesRead => 'படித்த கதைகள்';

  @override
  String get wrappedTopGenre => 'சிறந்த வகை';

  @override
  String get wrappedTopGenreDesc => 'உங்கள் இதயத்தைத் திருடிய வகை';

  @override
  String get wrappedReadingTime => 'மொத்த வாசிப்பு நேரம்';

  @override
  String get wrappedReadingTimeDesc => 'கதைகளில் மூழ்கி மணிநேரம் கழிந்தது';

  @override
  String get wrappedWordsRead => 'வார்த்தை மராத்தான்';

  @override
  String get wrappedWordsReadDesc => 'படித்த வார்த்தைகள்';

  @override
  String get wrappedWriterSoul => 'எழுத்தாளரின் ஆன்மா';

  @override
  String get wrappedWriterSoulDesc => 'எழுதப்பட்ட வார்த்தைகள்';

  @override
  String wrappedPercentile(int percentile) {
    return 'நீங்கள் முதல் $percentile% இல் உள்ளீர்கள்!';
  }

  @override
  String get wrappedPercentileDesc => 'கோடெக்ஸ் வாசகர்கள் மத்தியில்';

  @override
  String get wrappedLongestStreak => 'நீளமான ஸ்ட்ரீக்';

  @override
  String get wrappedLongestStreakDesc => 'தொடர்ந்து எழுதும் நாட்கள் - அருமை!';

  @override
  String get quizTitle => 'நீங்கள் எந்த கதாபாத்திரம்?';

  @override
  String get quizDesc => 'ஆளுமை வினாடி வினா எடுங்கள்!';

  @override
  String get quizYouAre => 'நீங்கள்...';

  @override
  String quizShareText(String name) {
    return 'எனக்கு $name கிடைத்தது! நீங்கள் எந்த கதாபாத்திரம்? #கோடெக்ஸ்';
  }

  @override
  String get quizChatBtn => 'அரட்டை';

  @override
  String get quoteStudioTitle => 'மேற்கோள் அட்டை';

  @override
  String get quoteStudioShareBtn => 'பகிரவும்';

  @override
  String get quoteCardTitle => 'மேற்கோள் அட்டை';

  @override
  String get quoteShare => 'பகிரவும்';

  @override
  String get challengesTitle => 'வாசிப்பு சவால்கள்';

  @override
  String get challengesEmpty => 'இன்னும் இலக்குகள் அமைக்கப்படவில்லை';

  @override
  String get challengesEmptyDesc =>
      'உங்கள் ஊக்கத்தை அதிகரிக்க வாசிப்பு இலக்குகளை அமைக்கவும்!';

  @override
  String get challengesAddGoal => 'இலக்கைச் சேர்க்கவும்';

  @override
  String get challengesPickGoal => 'ஒரு இலக்கைத் தேர்ந்தெடுங்கள்';

  @override
  String get challengesSetTarget => 'உங்கள் இலக்கை அமைக்கவும்';

  @override
  String challengesGoalSet(int target) {
    return 'இலக்கு தொகுப்பு: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year வாசிப்பு இலக்கு';
  }

  @override
  String get challengeGenreExplorer => 'வகை எக்ஸ்ப்ளோரர்';

  @override
  String get challengeNewAuthors => 'புதிய ஆசிரியர் கண்டுபிடிப்பு';

  @override
  String get challengeReadingMarathon => 'மராத்தான் வாசிப்பு';

  @override
  String get challengeChapterHunter => 'அத்தியாயம் வேட்டைக்காரன்';

  @override
  String get streakTitle => 'எழுத்துத் தொடர்';

  @override
  String get streakDaysInRow => 'ஒரு வரிசையில் நாட்கள்';

  @override
  String streakLongest(int days) {
    return 'நீளமானது: $days நாட்கள்';
  }

  @override
  String get streakCalendar => 'நாட்காட்டி எழுதுதல்';

  @override
  String get streakDailyGoal => 'தினசரி இலக்கு';

  @override
  String get streakRecordStreak => 'ரெக்கார்ட் ஸ்ட்ரீக்';

  @override
  String get streakFreezing => 'ஸ்ட்ரீக் உறைகிறது!';

  @override
  String get streakFreezingDesc =>
      'இன்று நீங்கள் எழுதவில்லை. 10 காசுகளுக்கு உங்கள் ஸ்ட்ரீக்கைக் காப்பாற்றுங்கள்!';

  @override
  String get streakRescue => 'மீட்பு';

  @override
  String get streakRescued => 'ஸ்ட்ரீக் மீட்கப்பட்டது! 🔥';

  @override
  String get streakNotEnoughCoins => 'போதுமான நாணயங்கள் இல்லை';

  @override
  String get streakLessLabel => 'குறைவாக';

  @override
  String get streakMoreLabel => 'மேலும்';

  @override
  String get streakWords => 'வார்த்தைகள்';

  @override
  String get bookClubTitle => 'புத்தக கிளப்புகள்';

  @override
  String get bookClubDiscover => 'கண்டறியவும்';

  @override
  String get bookClubMine => 'எனது கிளப்புகள்';

  @override
  String get bookClubCreate => 'கிளப்பை உருவாக்கவும்';

  @override
  String get bookClubJoin => 'சேருங்கள்';

  @override
  String get bookClubJoined => 'கிளப்பில் சேர்ந்தார்! 🎉';

  @override
  String get bookClubCreated => 'கிளப் உருவாக்கப்பட்டது! 🎉';

  @override
  String get bookClubNoClubs => 'இதுவரை கிளப் இல்லை. முதல் ஒன்றை உருவாக்கு!';

  @override
  String get bookClubNoJoined => 'நீங்கள் இதுவரை எந்த கிளப்பிலும் சேரவில்லை';

  @override
  String get bookClubName => 'கிளப் பெயர்';

  @override
  String get bookClubDescription => 'விளக்கம்';

  @override
  String get bookClubStoryId => 'கதை ஐடி (விரும்பினால்)';

  @override
  String bookClubMembers(int count) {
    return '$count உறுப்பினர்கள்';
  }

  @override
  String get liveReadingTitle => 'நேரடி வாசிப்பு';

  @override
  String get liveLabel => 'நேரலை';

  @override
  String get liveListeners => 'கேட்பவர்கள்';

  @override
  String get liveYouAreReading => 'நீங்கள் படிக்கிறீர்கள்';

  @override
  String get liveYouAreListening => 'கேட்பது';

  @override
  String get liveReading => 'நீங்கள் படிக்கிறீர்கள்';

  @override
  String get liveListening => 'கேட்பது';

  @override
  String get liveWriteMsg => 'ஒரு செய்தியை எழுது...';

  @override
  String get liveChatHint => 'செய்தியை உள்ளிடவும்...';

  @override
  String get liveSessionEnded => 'அமர்வு முடிந்தது';

  @override
  String get betaReaderTitle => 'பீட்டா வாசகர்களைத் தேர்ந்தெடுக்கவும்';

  @override
  String get betaReaderInfo =>
      'தேர்ந்தெடுக்கப்பட்ட வாசகர்கள் அத்தியாயம் வெளியிடப்படுவதற்கு முன்பு அதைப் படித்து கருத்து தெரிவிக்கலாம். நீங்கள் 5 பேர் வரை தேர்ந்தெடுக்கலாம்.';

  @override
  String betaReaderSend(int count) {
    return 'அனுப்பு ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count பீட்டா வாசகர்களுக்கு அனுப்பப்பட்டது! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'பின்தொடர்பவர்கள் இல்லை';

  @override
  String get betaInviteTitle => '📝 பீட்டா வாசிப்பு அழைப்பு';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return '\"$storyTitle\" - $storyTitle வெளியிடப்படுவதற்கு முன்பு படிக்க அழைக்கப்பட்டுள்ளீர்கள்!';
  }

  @override
  String get marathonTitle => 'மராத்தான் எழுதுதல்';

  @override
  String get marathonStyle => 'NaNoWriMo உடை';

  @override
  String get marathonActiveEvents => 'செயலில் நிகழ்வுகள்';

  @override
  String get marathonLeaderboard => '🏆 லீடர்போர்டு';

  @override
  String get marathonNoEvents => 'செயலில் உள்ள நிகழ்வுகள் எதுவும் இல்லை';

  @override
  String get marathonComingSoon => 'பெரிய மாரத்தான் நவம்பரில் தொடங்குகிறது!';

  @override
  String get marathonJoin => 'சேருங்கள்';

  @override
  String marathonTargetWords(int target) {
    return 'இலக்கு: $target வார்த்தைகள்';
  }

  @override
  String get marathonJoined => 'நீங்கள் மாரத்தானில் சேர்ந்தீர்கள்! ✍️';

  @override
  String get marathonWords => 'வார்த்தைகள்';

  @override
  String marathonTarget(int count) {
    return 'இலக்கு: $count வார்த்தைகள்';
  }

  @override
  String marathonWordCount(int count) {
    return '$count வார்த்தைகள்';
  }

  @override
  String get giftChapterTitle => '🎁 எபிசோட் பரிசு!';

  @override
  String get giftChapterPrice => '5 காசுகளுக்கு';

  @override
  String get giftSearchUser => 'பயனர் தேடு...';

  @override
  String get giftSendBtn => 'அனுப்பு 🎁';

  @override
  String get giftNotEnoughCoins => 'போதுமான நாணயங்கள் இல்லை';

  @override
  String get giftAlreadyOwned =>
      'இந்தப் பயனர் ஏற்கனவே இந்த அத்தியாயத்தை வைத்திருக்கிறார்';

  @override
  String get giftNotifTitle => '🎁 அத்தியாயம் பரிசு!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender உங்களுக்கு \"$sender\" அத்தியாயத்தை பரிசளித்தது!';
  }

  @override
  String get audioComments => 'ஆடியோ கருத்துகள்';

  @override
  String get audioCommentsRecord => 'பதிவு';

  @override
  String get audioCommentsStop => 'நிறுத்து';

  @override
  String get audioCommentsEmpty =>
      'இதுவரை ஆடியோ கருத்துகள் இல்லை. முதல்வராக இருங்கள்! 🎙️';

  @override
  String get audioCommentAdded => 'ஆடியோ கருத்து சேர்க்கப்பட்டது!';

  @override
  String get spoilerLabel => '⚠️ ஸ்பாய்லர் - வெளிப்படுத்த தட்டவும்';

  @override
  String purchaseBuyAll(int price) {
    return 'அனைத்தையும் வாங்கு ($price நாணயங்கள்)';
  }

  @override
  String get purchaseBuyAllDesc =>
      'அனைத்து அத்தியாயங்களையும் ஒரே நேரத்தில் திறக்கவும்';

  @override
  String get purchaseBuyAllTitle => 'அனைத்து அத்தியாயங்களையும் வாங்கவும்';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price நாணயங்களுக்கான அனைத்து அத்தியாயங்களையும் திறக்கவா? (20% தள்ளுபடி!)';
  }

  @override
  String get purchaseBuyBtn => 'வாங்க';

  @override
  String get purchaseSuccess => 'அனைத்து அத்தியாயங்களும் திறக்கப்பட்டன! 🎉';

  @override
  String get pdfExportTitle => 'PDF ஆக பதிவிறக்கவும்';

  @override
  String get pdfExportDesc => 'கதையை ஆஃப்லைனில் படிக்கவும்';

  @override
  String get pdfGenerating => 'PDF ஐ உருவாக்குகிறது...';

  @override
  String get pdfGenerateError => 'PDF ஐ உருவாக்க முடியவில்லை';

  @override
  String get voiceMappingTitle => 'குரல் மேப்பிங்';

  @override
  String get voiceMappingSave => 'சேமிக்கவும்';

  @override
  String get voiceMappingInfo =>
      'ஒவ்வொரு கதாபாத்திரத்திற்கும் வெவ்வேறு குரலைத் தேர்ந்தெடுக்கவும். TTS வாசிப்பின் போது, ​​மேப் செய்யப்பட்ட குரலுடன் உரையாடல்கள் வாசிக்கப்படும்.';

  @override
  String get voiceMappingSaved => 'குரல் மேப்பிங் சேமிக்கப்பட்டது! 🎙️';

  @override
  String get voiceMappingNarrator => 'கதை சொல்பவர்';

  @override
  String get fanficLabel => 'ரசிகர் புனைகதை';

  @override
  String get fanficOriginalStory => 'அசல் கதை';

  @override
  String get fanficBadge => 'ரசிகர் புனைகதை';

  @override
  String get fanficCreateLabel => 'இது ரசிகர்களின் கற்பனையா?';

  @override
  String get fanficSelectOriginal => 'அசல் கதையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get storyViews => 'காட்சிகள்';

  @override
  String get storyLikes => 'விரும்புகிறது';

  @override
  String get storyStatus => 'நிலை';

  @override
  String get storyCompleted => 'முடிக்கப்பட்டது';

  @override
  String get storyOngoing => 'நடந்து கொண்டிருக்கிறது';

  @override
  String get storyCopyright => 'காப்புரிமை';

  @override
  String get storyAllRightsReserved => 'அனைத்து உரிமைகளும் பாதுகாக்கப்பட்டவை';

  @override
  String get storyTargetAudience => 'இலக்கு பார்வையாளர்கள்';

  @override
  String get storyGeneral => 'பொது';

  @override
  String storyChapter(int num) {
    return 'அத்தியாயம் $num';
  }

  @override
  String get settingsLibrary => 'நூலகம்';

  @override
  String get editorPicksManagement => 'ஆசிரியர் தேர்வு மேலாண்மை';

  @override
  String get editorPicksAddList => 'பட்டியலைச் சேர்க்கவும்';

  @override
  String get editorPicksCreateNew => 'புதிதாக உருவாக்கவும்';

  @override
  String get editorPicksShowOnHome => 'முகப்பில் காட்டு';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'இந்த அம்சம் முடக்கப்பட்டிருக்கும் போது, முகப்புப் பக்கத்தில் தேர்வுகள் தோன்றாது.';

  @override
  String get editorPicksNoneYet => 'இதுவரை எடிட்டர் தேர்வுகள் இல்லை';

  @override
  String get editorPicksGetStarted =>
      '\"பட்டியலைச் சேர்\" அல்லது \"புதியதை உருவாக்கு\" என்பதன் மூலம் தொடங்கவும்';

  @override
  String get editorPicksUntitled => 'பெயரிடப்படாதது';

  @override
  String get editorPicksUnknown => 'தெரியவில்லை';

  @override
  String editorPicksStoryCount(int count) {
    return '$count கதைகள்';
  }

  @override
  String get editorPicksDeactivate => 'செயலிழக்கச் செய்';

  @override
  String get editorPicksActivate => 'செயல்படுத்து';

  @override
  String get editorPicksChangePriority => 'முன்னுரிமையை மாற்றவும்';

  @override
  String get editorPicksEdit => 'திருத்தவும்';

  @override
  String get editorPicksDeleteLabel => 'நீக்கு';

  @override
  String get editorPicksPriorityHint => 'முன்னுரிமை (அதிக = மேல்)';

  @override
  String get editorPicksCancel => 'ரத்துசெய்';

  @override
  String get editorPicksSave => 'சேமிக்கவும்';

  @override
  String get editorPicksDeleteTitle => 'தேர்வு நீக்கவும்';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" நீக்கப்படும். நீங்கள் உறுதியாக இருக்கிறீர்களா?';
  }

  @override
  String get editorPicksDeleteButton => 'நீக்கு';

  @override
  String get editorPicksImportPublicLists =>
      'பொதுப் பட்டியல்களை இறக்குமதி செய்';

  @override
  String get editorPicksNoPublicLists =>
      'பொது வாசிப்புப் பட்டியல்கள் எதுவும் இல்லை';

  @override
  String get editorPicksUnnamed => 'பெயரிடப்படாதது';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator கதைகள்';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return 'எடிட்டரின் தேர்வுகளில் \"$title\" சேர்க்கப்பட்டது!';
  }

  @override
  String get editorPicksDefaultCurator => 'கோடெக்ஸ் எடிட்டர்கள்';

  @override
  String get editorPicksNewPickTitle => 'புதிய எடிட்டர் தேர்வு';

  @override
  String get editorPicksTitleLabel => 'தலைப்பு';

  @override
  String get editorPicksTitleHint => 'மழை நாட்களுக்கு...';

  @override
  String get editorPicksCuratorLabel => 'ஆசிரியர் பெயர்';

  @override
  String get editorPicksCoverUrlLabel => 'கவர் URL (விரும்பினால்)';

  @override
  String get editorPicksTagsLabel => 'குறிச்சொற்கள் (கமாவால் பிரிக்கப்பட்டது)';

  @override
  String get editorPicksTagsHint => 'காதல், சாகசம்';

  @override
  String get editorPicksCreateButton => 'உருவாக்கு';

  @override
  String get editorPicksCreatedSuccess => 'புதிய தேர்வு உருவாக்கப்பட்டது!';

  @override
  String get editorPicksEditTitle => 'திருத்து தேர்வு';

  @override
  String get editorPicksCoverUrlShort => 'கவர் URL';

  @override
  String get editorPicksTagsShortLabel => 'குறிச்சொற்கள் (காற்புள்ளி)';

  @override
  String get editorPicksUpdateButton => 'புதுப்பிக்கவும்';

  @override
  String get editorPicksSectionTitle => 'எடிட்டரின் தேர்வுகள்';

  @override
  String get storyDnaTitle => 'உங்கள் கதை டிஎன்ஏ';

  @override
  String get storyDnaSubtitle => 'உங்கள் வாசிப்பு பழக்கம்';

  @override
  String get writerStories => 'கதைகள்';

  @override
  String get writerReads => 'படிக்கிறார்';

  @override
  String get writerFollowers => 'பின்பற்றுபவர்கள்';

  @override
  String get searchInStories => 'கதைகளில் தேடு...';

  @override
  String get collaboratorsTab => 'கூட்டுப்பணியாளர்கள்';

  @override
  String get quickActions => 'விரைவான செயல்கள்';

  @override
  String get previewAction => 'முன்னோட்டம்';

  @override
  String get finishAction => 'முடிக்கவும்';

  @override
  String get continueAction => 'தொடரவும்';

  @override
  String get mapTab => 'வரைபடம்';

  @override
  String get relationsTab => 'உறவுகள்';

  @override
  String get detailedAnalysis => 'விரிவான பகுப்பாய்வு';

  @override
  String get analyticsSubtitle =>
      'உங்கள் கதை செயல்திறன் மற்றும் பார்வையாளர்களைக் கண்டறியவும்.';

  @override
  String get editMetadata => 'மெட்டாடேட்டாவைத் திருத்தவும்';

  @override
  String get markAsCompleted => 'முடிந்ததாகக் குறிக்கவும்';

  @override
  String get markAsOngoing => 'நடப்பதாகக் குறிக்கவும்';

  @override
  String get dangerZone => 'ஆபத்து மண்டலம்';

  @override
  String get deleteStoryPermanently => 'கதையை நிரந்தரமாக நீக்கு';

  @override
  String get globalRanking => 'உலகளாவிய தரவரிசை';

  @override
  String get newAudioChapterTitle => 'புதிய ஆடியோ அத்தியாயம்';

  @override
  String get untitledStory => 'தலைப்பில்லாதது';

  @override
  String get anAuthor => 'ஒரு ஆசிரியர்';

  @override
  String get tapToContinue => 'தொடர, தட்டவும்';

  @override
  String get deleteDraft => 'வரைவை நீக்கு';

  @override
  String get deleteDraftConfirm =>
      'இந்த வரைவை நிரந்தரமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get deleteAction => 'நீக்கு';

  @override
  String get analysisTab => 'பகுப்பாய்வு';

  @override
  String get notEnoughChaptersForAnalysis =>
      'பகுப்பாய்விற்கு போதுமான அத்தியாயங்கள் இல்லை.';

  @override
  String get engagementScore => 'நிச்சயதார்த்த மதிப்பெண்';

  @override
  String get readingConsistency => 'வாசிப்பு நிலைத்தன்மை';

  @override
  String get chapterTransitionRate => 'அத்தியாய மாற்றம் விகிதம் (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'சந்தாவை நிர்வகிக்கவும்';

  @override
  String get mySubscribers => 'எனது சந்தாதாரர்கள்';

  @override
  String get mySubscribersDesc => 'உங்கள் சந்தாதாரர்களைப் பார்க்கவும்';

  @override
  String get appearance => 'தோற்றம்';

  @override
  String get mySubscriptionsTitle => 'எனது சந்தாக்கள்';

  @override
  String get webVersionBeta => 'இணைய பதிப்பு (பீட்டா)';

  @override
  String get webServer => 'இணைய சேவையகம்';

  @override
  String webServerRunning(String url) {
    return 'இயங்குகிறது: $url';
  }

  @override
  String get webServerDesc =>
      'உங்கள் டெஸ்க்டாப் உலாவியில் இருந்து உங்கள் கதைகளை எழுதுங்கள்';

  @override
  String get addressCopied => 'முகவரி கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது!';

  @override
  String get webVersionTitle => 'கோடெக்ஸ் வலை பதிப்பு';

  @override
  String get betaLabel => 'பீட்டா';

  @override
  String get webVersionDesc =>
      'கோடெக்ஸ் இணையப் பதிப்பு தற்போது பீட்டாவில் உள்ளது மற்றும் செயலில் வளர்ச்சியில் உள்ளது. இந்த அம்சம் பயன்பாட்டைப் பயன்படுத்தும் ஆசிரியர்களுக்கு மட்டுமே கிடைக்கும்.';

  @override
  String get whyWebVersion => 'இணைய பதிப்பு ஏன்?';

  @override
  String get webFeature1 =>
      'ஒரு பெரிய திரையில் வசதியாக எழுதுங்கள் — உங்கள் கதைகளை மிகவும் திறமையாக எழுத உங்கள் டெஸ்க்டாப்பின் அகலத் திரை மற்றும் முழு விசைப்பலகையைப் பயன்படுத்தவும்.';

  @override
  String get webFeature2 =>
      'உடனடி ஒத்திசைவு - உங்கள் தொலைபேசி அல்லது இணையத்தில் நீங்கள் எழுதும் அனைத்தும் உடனடியாக மற்ற இயங்குதளத்தில் தோன்றும்.';

  @override
  String get webFeature3 =>
      'தொழில்முறை எழுத்து அனுபவம் - பரந்த எடிட்டர், மேம்பட்ட கருவிப்பட்டி மற்றும் டெஸ்க்டாப்-டைலார்ட் இடைமுகம் மூலம் உங்கள் ஆசிரியர் அனுபவத்தை அடுத்த கட்டத்திற்கு கொண்டு செல்லுங்கள்.';

  @override
  String get connectionInfo => 'இணைப்புத் தகவல்';

  @override
  String get connectionDesc =>
      'மேலே உள்ள முகவரியை உங்கள் கணினியின் உலாவியில் திறக்கவும். உங்கள் ஃபோனும் கணினியும் ஒரே வைஃபை நெட்வொர்க்கில் இருக்க வேண்டும்.';

  @override
  String get betaWarning =>
      'பீட்டாவின் போது சில அம்சங்கள் வரம்பிடப்படலாம் அல்லது எதிர்பாராத பிழைகள் ஏற்படலாம். இது 13 வெவ்வேறு மொழிகளை ஆதரிக்கிறது ஆனால் மொழிபெயர்ப்புகள் விடுபட்டிருக்கலாம். உங்கள் கருத்து எங்களுக்கு மிகவும் மதிப்புமிக்கது.';

  @override
  String get okButton => 'சரி';

  @override
  String get themeTitle => 'தீம்';

  @override
  String get themeLight => 'ஒளி';

  @override
  String get themeDark => 'இருள்';

  @override
  String get themeSystem => 'அமைப்பு';

  @override
  String get chooseTheme => 'தீம் தேர்வு செய்யவும்';

  @override
  String get followDeviceSetting => 'சாதன அமைப்பைப் பின்பற்றவும்';

  @override
  String get brightTheme => 'பிரகாசமான தீம்';

  @override
  String get darkThemeDesc => 'இருண்ட தீம்';

  @override
  String get wrappedTotalReadTime => 'மொத்த வாசிப்பு நேரம்';

  @override
  String get wrappedReadHoursDesc => 'மணிநேரம் கதைகளில் மூழ்கியது';

  @override
  String get wrappedWordMarathon => 'வார்த்தை மராத்தான்';

  @override
  String get wrappedAuthorSoul => 'ஆசிரியர் சோல்';

  @override
  String get wrappedWordsWrittenDesc => 'எழுதப்பட்ட வார்த்தைகள்';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'மேல் $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'கோடெக்ஸ் வாசகர்கள் மத்தியில்';

  @override
  String wrappedStreakDays(int days) {
    return '$days நாட்கள்';
  }

  @override
  String get wrappedStreakDesc => 'தொடர்ச்சியாக எழுதினார் - அற்புதம்!';

  @override
  String get wrappedKeepExploring => 'தொடர்ந்து ஆராயுங்கள்!';

  @override
  String get challengeYearlyBooksDesc =>
      'இந்த வருடம் எத்தனை கதைகள் படிப்பீர்கள்?';

  @override
  String get challengeMonthlyGenres => 'வகை எக்ஸ்ப்ளோரர்';

  @override
  String get challengeMonthlyGenresDesc =>
      'இந்த மாதம் வெவ்வேறு வகைகளில் கதைகளைப் படியுங்கள்';

  @override
  String get challengeNewAuthorsDesc =>
      'இந்த ஆண்டு புதிய எழுத்தாளர்களைக் கண்டறியவும்';

  @override
  String get challengeReadingHours => 'மராத்தான் வாசிப்பு';

  @override
  String get challengeReadingHoursDesc =>
      'இந்த வருடம் எத்தனை மணி நேரம் படிப்பீர்கள்?';

  @override
  String get challengeChaptersRead => 'அத்தியாயம் வேட்டைக்காரன்';

  @override
  String get challengeChaptersReadDesc =>
      'இந்த ஆண்டு எத்தனை அத்தியாயங்களை முடிப்பீர்கள்?';

  @override
  String get challengeTypeTitle1 => 'ஆண்டு வாசிப்பு இலக்கு';

  @override
  String get challengeTypeTitle2 => 'வகை எக்ஸ்ப்ளோரர்';

  @override
  String get challengeTypeTitle3 => 'புதிய ஆசிரியர் கண்டுபிடிப்பு';

  @override
  String get challengeTypeTitle4 => 'மராத்தான் வாசிப்பு';

  @override
  String get challengeTypeTitle5 => 'அத்தியாயம் வேட்டைக்காரன்';

  @override
  String get challengeTypeDesc1 => 'கதைகள் படிக்க';

  @override
  String get challengeTypeDesc2 => 'வெவ்வேறு வகைகளைக் கண்டறியவும்';

  @override
  String get challengeTypeDesc3 => 'புதிய ஆசிரியர்களைக் கண்டறியவும்';

  @override
  String get challengeTypeDesc4 => 'படிக்கும் நேரம்';

  @override
  String get challengeTypeDesc5 => 'அத்தியாயங்களை முடிக்க';

  @override
  String get bookClubNotStarted => 'இன்னும் தொடங்கவில்லை';

  @override
  String get bookClubDefaultName => 'புத்தக கிளப்';

  @override
  String get bookClubWeek1 => 'வாரம் 1';

  @override
  String get challengeDefault => 'சவால்';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'தட்டச்சு செய்கிறது...';

  @override
  String get startChatConversation =>
      'உரையாடலைத் தொடங்க முதல் செய்தியை அனுப்பவும்.';

  @override
  String get chatBubblePost => 'இடுகை';

  @override
  String get chatBubblePostNotFound => 'இடுகை கிடைக்கவில்லை';

  @override
  String get chatBubbleAnonymous => 'அநாமதேய';

  @override
  String get chatBubbleStory => 'கதை';

  @override
  String get chatBubbleRead => 'படிக்கவும்';

  @override
  String get errorLoadingContent => 'உள்ளடக்கத்தை ஏற்றுவதில் பிழை.';

  @override
  String get newLikeTitle => 'புதிய விருப்பம்!';

  @override
  String chapterWithNumber(int number) {
    return 'அத்தியாயம் $number';
  }

  @override
  String get nextChapter => 'அடுத்த அத்தியாயம்';

  @override
  String get prevChapter => 'முந்தைய அத்தியாயம்';

  @override
  String get shareSelectedText => 'தேர்ந்தெடுக்கப்பட்ட உரையைப் பகிரவும்';

  @override
  String get selectTextFirst => 'முதலில் உரையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get shareAsDiscussionDescription => 'விவாதங்களில் இடுகையாகப் பகிரவும்';

  @override
  String get shareStoryToFriendDescription => 'கதையை ஒரு செய்தியாக அனுப்பவும்';

  @override
  String get selectTextToShare => 'பகிர உரையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get autoArrange => 'தானாக ஏற்பாடு';

  @override
  String get factionPowerInfluence => 'சக்தி மற்றும் செல்வாக்கு மதிப்புகள்';

  @override
  String get factionPower => 'சக்தி';

  @override
  String get factionInfluence => 'செல்வாக்கு';

  @override
  String get factionLeader => 'பிரிவு தலைவர்';

  @override
  String get factionLeaderRole => 'தலைவர்';

  @override
  String get factionNoLeaderSelected => 'தலைவர் தேர்ந்தெடுக்கப்படவில்லை';

  @override
  String get factionNoLeader => 'தலைவர் இல்லை';

  @override
  String get factionNoMembers =>
      'இந்தக் கோஷ்டியில் இதுவரை உறுப்பினர்கள் இல்லை.';

  @override
  String factionPowerPercent(String value) {
    return 'பிரிவு சக்தி: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'செல்வாக்கு: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'தலைவர்: $name';
  }

  @override
  String get factionPowerLabel => 'சக்தி';

  @override
  String get factionInfluenceLabel => 'செல்வாக்கு';

  @override
  String get timelineDateLabel => 'தேதி / நேரம்';

  @override
  String get mapLoadError => 'வரைபடத்தை ஏற்ற முடியவில்லை (CORS / Network)';

  @override
  String get mapCartographyPanel => 'கார்ட்டோகிராபி பேனல்';

  @override
  String get mapAllLocations => 'அனைத்து இடங்களும்';

  @override
  String get mapNoLocationsFound => 'இருப்பிடங்கள் எதுவும் இல்லை.';

  @override
  String get mapPinLocationType => 'இருப்பிட வகை';

  @override
  String get mapPinDefault => 'நிலையான புள்ளி';

  @override
  String get mapPinCastle => 'கோட்டை / கோட்டை';

  @override
  String get mapPinCity => 'நகரம் / குடியேற்றம்';

  @override
  String get mapPinForest => 'காடு / பிராந்தியம்';

  @override
  String get mapPinDungeon => 'நிலவறை / பாதாள அறை';

  @override
  String get mapPinTemple => 'கோவில் / புனித பகுதி';

  @override
  String get relationTreeView => 'குடும்ப மரம்';

  @override
  String get relationNetworkView => 'தொடர்பு நெட்வொர்க்';

  @override
  String generationLevel(int level) {
    return 'தலைமுறை $level';
  }

  @override
  String get spouse => 'மனைவி';

  @override
  String get siblings => 'உடன்பிறந்தவர்கள்';

  @override
  String get descendants => 'சந்ததியினர்';

  @override
  String get ancestors => 'முன்னோர்கள்';

  @override
  String get familyTreeTab => 'குடும்ப மரம்';

  @override
  String get moreFamilyTrees => 'மேலும்';

  @override
  String get createFamilyTree => 'குடும்ப மரத்தை உருவாக்கவும்';

  @override
  String get familyTreeName => 'குடும்பப் பெயர்';

  @override
  String get familyTreeNameHint => 'எ.கா. கிராலி குடும்பம்';

  @override
  String get addFamilyMember => 'உறுப்பினரைச் சேர்க்கவும்';

  @override
  String get editFamilyMember => 'உறுப்பினரைத் திருத்து';

  @override
  String get memberName => 'பெயர்';

  @override
  String get memberNameHint => 'நபரின் பெயரை உள்ளிடவும்';

  @override
  String get relatedTo => 'தொடர்புடையது';

  @override
  String get relationLabelTitle => 'உறவு';

  @override
  String get relationLabelHint => 'எ.கா. மகன், மகள், மனைவி, பேரக்குழந்தை...';

  @override
  String get familyFounder => 'குடும்ப நிறுவனர்';

  @override
  String get noFamilyTreesYet =>
      'குடும்ப மரங்கள் எதுவும் இதுவரை உருவாக்கப்படவில்லை.';

  @override
  String get noMembersYet =>
      'இந்த மரத்தில் இன்னும் உறுப்பினர்கள் இல்லை.\nநிறுவனரைச் சேர்ப்பதன் மூலம் தொடங்கவும்.';

  @override
  String get deleteFamilyTree => 'குடும்ப மரத்தை நீக்கு';

  @override
  String get deleteMember => 'உறுப்பினரை நீக்கு';

  @override
  String get familyTreeDeleteConfirm =>
      'இந்தக் குடும்ப மரத்தையும் அதன் அனைத்து உறுப்பினர்களையும் நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get memberDeleteConfirm =>
      'இந்த உறுப்பினரை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get familyTreeCreated => 'குடும்ப மரம் உருவாக்கப்பட்டது.';

  @override
  String get selectNone => 'எதுவும் இல்லை (வேர் மூதாதையர்)';

  @override
  String get founderLabel => 'நிறுவனர்';

  @override
  String get swipeUpDiscover => 'கண்டறிய மேலே ஸ்வைப் செய்யவும்';

  @override
  String get postSaved => 'இடுகை சேமிக்கப்பட்டது!';

  @override
  String get postUnsaved => 'சேமித்ததில் இருந்து இடுகை அகற்றப்பட்டது.';

  @override
  String dailySwipesRemaining(int count) {
    return 'தினசரி ஸ்வைப்கள் இடதுபுறம்: $count';
  }

  @override
  String get matchEveryone => 'அனைவரும்';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'பகிரப்பட்ட ஆர்வம்: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'பகிர்ந்த புனைகதை சுவை ✍️';

  @override
  String get authorCompatibility => 'ஆசிரியர் இணக்கத்தன்மை ✨';

  @override
  String get itsAMatch => 'இது ஒரு போட்டி! 🎉';

  @override
  String get icebreakerPrompt =>
      'ஐஸ்பிரேக்கர்: அவர்களிடம் கேளுங்கள்:\n\"எழுதும்போது உங்களை மிகவும் தூண்டுவது எது?\" ✍️';

  @override
  String get addBook => 'புத்தகத்தைச் சேர்க்கவும்';

  @override
  String get matchProfilePreviewReason => 'சுயவிவர முன்னோட்டம் ✨';

  @override
  String get profileDefaultName => 'பெயர்';

  @override
  String get genrePsychology => 'உளவியல்';

  @override
  String get genrePersonalGrowth => 'தனிப்பட்ட வளர்ச்சி';

  @override
  String get focusModeTitle => 'ஃபோகஸ் பயன்முறை (போமோடோரோ)';

  @override
  String get focusModeTooltip => 'ஃபோகஸ் பயன்முறை (போமோடோரோ)';

  @override
  String get focusModeDescription =>
      'உங்கள் வாசிப்பு நேரத்தை அமைத்து கவனம் செலுத்துங்கள். நேரம் முடிந்ததும் 25 XP பெறுவீர்கள்!';

  @override
  String get focusModeComplete =>
      'ஃபோகஸ் பயன்முறையை வெற்றிகரமாக முடித்துவிட்டீர்கள்! நீங்கள் 25 XP பெற்றுள்ளீர்கள்.';

  @override
  String get focusModeCongrats => 'வாழ்த்துகள்!';

  @override
  String get focusModeClose => 'மூடு';

  @override
  String get focusModePause => 'இடைநிறுத்தம்';

  @override
  String get focusModeResume => 'ரெஸ்யூம்';

  @override
  String get focusModeStop => 'நிறுத்து';

  @override
  String get focusModeTestLabel => '10 நொடி (சோதனை முறை)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes நிமிடம்';
  }

  @override
  String get messagesTab => 'செய்திகள்';

  @override
  String get newDiscussion => 'புதிய விவாதம்';

  @override
  String get filters => 'வடிகட்டிகள்';

  @override
  String get allPosts => 'அனைத்து இடுகைகள்';

  @override
  String get popularTopics => 'பிரபலமான தலைப்புகள்';

  @override
  String get myPosts => 'எனது இடுகைகள்';

  @override
  String get communityFeed => 'சமூக ஊட்டம்';

  @override
  String get searchDiscussionsHint => 'தேடல் விவாதங்கள்...';

  @override
  String get popupAnnouncements => 'பாப்அப் அறிவிப்புகள்';

  @override
  String get popupAnnouncementsDesc =>
      'பயன்பாடு மற்றும் இணைய வெளியீட்டில் பயனர்களுக்குக் காட்டப்படும் தனிப்பயன் அறிவிப்பு பாப்அப்களை நிர்வகிக்கவும்.';

  @override
  String get newPopupAnnouncement => 'புதிய பாப்அப் அறிவிப்பு';

  @override
  String get editPopupAnnouncement => 'அறிவிப்பைத் திருத்தவும்';

  @override
  String get popupTitle => 'அறிவிப்பு தலைப்பு';

  @override
  String get popupMessage => 'அறிவிப்பு செய்தி';

  @override
  String get popupImageUrl => 'பேனர் பட URL (விரும்பினால்)';

  @override
  String get popupButtonText => 'பொத்தான் உரை';

  @override
  String get popupActionUrl => 'செயல் இணைப்பு (URL - விருப்பமானது)';

  @override
  String get popupActiveDays => 'காட்சி காலம்';

  @override
  String get popupPlatform => 'இலக்கு தளம்';

  @override
  String get popupAllPlatforms => 'அனைத்து தளங்களும்';

  @override
  String get popupOnlyMobile => 'மொபைல் மட்டுமே';

  @override
  String get popupOnlyWeb => 'இணையம் மட்டுமே';

  @override
  String get popupPublishNow => 'இப்போது வெளியிடவும்';

  @override
  String get popupAutoTranslateAll => 'அனைத்து மொழிகளுக்கும் மொழிபெயர்க்கவும்';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 மொழிகளில் தானாக மொழிபெயர்க்கப்பட்டது! மதிப்பாய்வு செய்ய தாவல்களைச் சரிபார்க்கவும்.';

  @override
  String get popupPreview => 'முன்னோட்டம்';

  @override
  String get popupPreviewMode => 'முன்னோட்ட முறை (நிர்வாக சோதனை)';

  @override
  String get popupStatistics => 'புள்ளிவிவரங்கள்';

  @override
  String get popupViews => 'காட்சிகள்';

  @override
  String get popupClicks => 'கிளிக்குகள்';

  @override
  String get popupCtr => 'கிளிக் மூலம் விகிதம் (CTR)';

  @override
  String get popupRemainingDays => 'மீதமுள்ள காலம்';

  @override
  String get popupUnlimited => 'வரம்பற்ற / காலவரையற்ற';

  @override
  String get popupResetStats => 'புள்ளிவிவரங்களை மீட்டமைக்கவும்';

  @override
  String get popupDeleteConfirm =>
      'இந்த அறிவிப்பை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get popupResetStatsConfirm =>
      'புள்ளியியல் கவுண்டர்களை நிச்சயமாக மீட்டமைக்க விரும்புகிறீர்களா?';

  @override
  String get popupNoAnnouncements =>
      'பாப்அப் அறிவிப்புகள் எதுவும் இதுவரை சேர்க்கப்படவில்லை.';

  @override
  String get popupInspectNow => 'இப்போது ஆய்வு செய்யுங்கள்';

  @override
  String get subscriptionMobileOnlyNotice =>
      'ஆசிரியருக்கு குழுசேர மற்றும் பிரீமியம் உள்ளடக்கத்தை அணுக, கோடெக்ஸ் மொபைல் பயன்பாட்டைப் பயன்படுத்தவும்.';

  @override
  String get subscriptionRequiredNotice =>
      'சந்தா விண்ணப்பம் அங்கீகரிக்கப்படவில்லை அல்லது செயலில் இல்லை.';

  @override
  String get directMessages => 'நேரடி செய்திகள்';

  @override
  String get selectChatToStart =>
      'அரட்டையைத் தொடங்க பட்டியலிலிருந்து உரையாடலைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get searchChats => 'அரட்டைகள் அல்லது பயனர்களைத் தேடு...';

  @override
  String get typeYourMessage => 'செய்தியை உள்ளிடவும்...';

  @override
  String get onlineNow => 'ஆன்லைன்';

  @override
  String get adminPortal => 'கோடெக்ஸ் நிர்வாக போர்டல்';

  @override
  String get adminPortalSubtitle =>
      'முழுமையான அமைப்பு, உள்ளடக்கம் மற்றும் பயனர் மேலாண்மை மையம்';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'கதையை நீக்கு';

  @override
  String get kullanicilarinCihazDilineGore =>
      'இது பயனர்களின் சாதன மொழிக்கு ஏற்ப ஈமோஜி மலர் அறிவிப்புகளை அனுப்புகிறது.';

  @override
  String get profilBasariylaTamamlandi => 'சுயவிவரம் வெற்றிகரமாக முடிந்தது!';

  @override
  String get yetkisizErisim => '⛔ அங்கீகரிக்கப்படாத அணுகல்';

  @override
  String get yeniHikayeBaslat => 'புதிய கதையைத் தொடங்குங்கள்';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'உங்கள் சுயவிவரத்தின் மேலே தோன்றும் பெரிய படம். பரிந்துரைக்கப்படுகிறது: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ பயனரை எண்ணுவதற்கு அறிவிப்பு அனுப்பப்பட்டது!';

  @override
  String get buHikayeYetiskinIcerik =>
      'இந்தக் கதையில் வயது வந்தோருக்கான உள்ளடக்கம் உள்ளது.';

  @override
  String get gider => 'செலவு';

  @override
  String get dugumKaydedildi => 'முனை சேமிக்கப்பட்டது.';

  @override
  String get str1Bolum => '1 அத்தியாயம்';

  @override
  String get yeniBolumYaz => 'ஒரு புதிய அத்தியாயத்தை எழுதுங்கள்';

  @override
  String get hikayeYayinlansinMi => 'கதையை வெளியிடவா?';

  @override
  String get kanalBulunamadi => 'சேனல் கிடைக்கவில்லை.';

  @override
  String get str7Gun1Hafta => '7 நாட்கள் (1 வாரம்)';

  @override
  String get hataNexterror => 'பிழை: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'பணம் சம்பாதித்தல், வாங்குதல் மற்றும் பொறுப்புகள்';

  @override
  String get istatistiklerSifirlandi =>
      'புள்ளிவிவரங்கள் மீட்டமைக்கப்பட்டுள்ளன.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'இதுவரை கருத்துகள் எதுவும் இல்லை.\\nமுதலில் கருத்து தெரிவிக்கவும்!';

  @override
  String get ellerSerbestAkilliKaydirma => 'ஹேண்ட்ஸ்-ஃப்ரீ ஸ்மார்ட் ஸ்க்ரோலிங்';

  @override
  String get bolumBasligiYazin => 'ஒரு பகுதியின் தலைப்பை எழுதுங்கள்...';

  @override
  String get hikayeyiSil1 => 'கதையை நீக்கு';

  @override
  String get bosBolumEkle => 'வெற்றுப் பகுதியைச் சேர்க்கவும்';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'உங்கள் சொந்த கதைக்கு நீங்கள் பரிசுகளை அனுப்ப முடியாது!';

  @override
  String get ortalamaOkumaSuresi => 'சராசரி வாசிப்பு நேரம்';

  @override
  String get kapakFotografiGuncellendi => 'அட்டைப் படம் புதுப்பிக்கப்பட்டது!';

  @override
  String get buHikayeIcinHediye =>
      'பரிசு அனுப்பும் அம்சம் இந்தக் கதையில் செயலில் இல்லை.';

  @override
  String get henuzTartismaBulunmuyor => 'இன்னும் விவாதங்கள் இல்லை.';

  @override
  String get girisYapmalisiniz => 'நீங்கள் உள்நுழைய வேண்டும்.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'மந்திரவாதி உங்கள் சாகசத்தை தயார் செய்துள்ளார்!';

  @override
  String get magazaUrunIdSku => 'ஸ்டோர் தயாரிப்பு ஐடி (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'அனைத்து பயனர்களுக்கும் அறிவிப்பை அனுப்பவும்';

  @override
  String get bolumleriYonet => 'பிரிவுகளை நிர்வகிக்கவும்';

  @override
  String get girisYapmanizGerekiyor => 'நீங்கள் உள்நுழைய வேண்டும்';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'நீங்கள் முனைகளைச் சேர்க்கும்போது, சாலை வரைபடம் தானாகவே உருவாக்கப்படும்.';

  @override
  String get islemYapiliyor => 'பரிவர்த்தனை நடந்து கொண்டிருக்கிறது...';

  @override
  String get ulkeDagilimi => '🌍 நாடு விநியோகம்';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(தரவு[';

  @override
  String get metinKopyalandi => 'உரை நகலெடுக்கப்பட்டது';

  @override
  String get secenekI1Orn => 'விருப்பம் i + 1 (எ.கா: இடதுபுறம் நகர்த்து)';

  @override
  String get profilFotografi => 'சுயவிவரப் புகைப்படம்';

  @override
  String get sonGuncellenen => 'கடைசியாக புதுப்பிக்கப்பட்டது';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'ஆடியோ கோப்பு வெற்றிகரமாக பதிவேற்றப்பட்டது.';

  @override
  String get buyut => 'பெரிதாக்க';

  @override
  String get hikayeBasariylaSilindi => 'கதை வெற்றிகரமாக நீக்கப்பட்டது.';

  @override
  String get henuzKullaniciDilVerisi => 'பயனர் மொழி தரவு இன்னும் இல்லை.';

  @override
  String get codexYoneticiKonsolu => 'கோடெக்ஸ் நிர்வாக கன்சோல்';

  @override
  String get str30Gun1Ay => '30 நாட்கள் (1 மாதம்)';

  @override
  String get sesEsleme => 'குரல் பொருத்தம்';

  @override
  String get pleaseSelectAChannel => 'சேனல் படத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get coinMiktari => 'நாணயத் தொகை';

  @override
  String get siralamayiGuncelle => 'தரவரிசையைப் புதுப்பிக்கவும்';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 கோடெக்ஸ். அனைத்து உரிமைகளும் பாதுகாக்கப்பட்டவை.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'உங்கள் வாக்கு பதிவு செய்யப்பட்டது! கதையின் தலைவிதி தீர்மானிக்கப்படுகிறது.';

  @override
  String get gelir => 'வருமானம்';

  @override
  String get birMesajYazinGondermek =>
      'ஒரு செய்தியை உள்ளிடவும்... (அனுப்புவதற்கு உள்ளிடவும், புதிய வரிக்கு Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'உங்கள் கணக்கு பாதுகாப்பு மற்றும் பயனர் விருப்பங்களை நிர்வகிக்கவும்.';

  @override
  String get profilFotografiGuncellendi =>
      'சுயவிவரப் புகைப்படம் புதுப்பிக்கப்பட்டது!';

  @override
  String get profiliGor => 'சுயவிவரத்தைப் பார்க்கவும்';

  @override
  String get gelismisOzellikler => 'மேம்பட்ட அம்சங்கள்';

  @override
  String get sekmeBulunamadi => 'தாவல் கிடைக்கவில்லை';

  @override
  String get appleGirisHatasiE => 'ஆப்பிள் உள்நுழைவு பிழை: இ';

  @override
  String get profiliGoruntule => 'சுயவிவரத்தைக் காண்க';

  @override
  String get detayIcinTikla => 'விவரங்களுக்கு கிளிக் செய்யவும்';

  @override
  String get yapayZekaOzellikleriniTum =>
      'அனைத்து பயனர்களுக்கும் AI அம்சங்களை இயக்கவும்/முடக்கவும்.';

  @override
  String get str1BuradanBasla => '1. இங்கே தொடங்கவும்';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'உங்கள் கணக்கிலிருந்து நிச்சயமாக வெளியேற விரும்புகிறீர்களா?';

  @override
  String get ornekAlintiEkle => '🎲 மாதிரி மேற்கோளைச் சேர்க்கவும்';

  @override
  String get str3Gun => '3 நாட்கள்';

  @override
  String get hikayeDallanmaHaritasi => 'கதை கிளை வரைபடம்';

  @override
  String get enCokOkunan10 => 'அதிகம் படிக்கப்பட்ட முதல் 10 கதைகள்';

  @override
  String get yazarVeyaKullaniciAra => 'ஆசிரியர் அல்லது பயனரைத் தேடுங்கள்...';

  @override
  String get buyuMaceraOkulVe =>
      'மேஜிக், சாகசம், பள்ளி மற்றும் அதிவேக பிரபஞ்சங்கள்';

  @override
  String get ornCodex32Buyuk => 'எ.கா: கோடெக்ஸ் 3.2 மேஜர் அப்டேட்!';

  @override
  String get yeniBolumOlusturVe => 'புதிய பகிர்வை உருவாக்கி ஏற்றவும்';

  @override
  String get otomatikTaslakOlusturur => 'தானாகவே வரைவுகளை உருவாக்குகிறது';

  @override
  String get yorumunuzuYazin => 'உங்கள் கருத்தை எழுதுங்கள்...';

  @override
  String get lutfenBirHikayeSecin =>
      'தயவுசெய்து ஒரு கதையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'பணம் செலுத்திய கதையாக வெளியிடவும்';

  @override
  String get degistir => 'மாற்றம்';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ மொழிகளில்[தேர்ந்தெடுக்கப்பட்ட மொழி] பயனரை எண்ணுவதற்கு அறிவிப்பு அனுப்பப்பட்டது!';

  @override
  String get oynatilacakDosyaBulunamadi => 'விளையாட கோப்புகள் எதுவும் இல்லை';

  @override
  String get yoneticiPaneliniAc => 'நிர்வாக குழுவைத் திறக்கவும்';

  @override
  String get siralama => 'ஏற்பாடு';

  @override
  String get henuzMesajinizYok => 'உங்களிடம் இதுவரை எந்த செய்தியும் இல்லை';

  @override
  String get str10801620Onerilir => '1080×1620 பரிந்துரைக்கப்படுகிறது';

  @override
  String get okumaHizi => 'படிக்கும் வேகம்';

  @override
  String get lutfenEnAzBir =>
      'குறைந்தபட்சம் ஒரு மொழியில் தலைப்பு மற்றும் அறிவிப்பு உரையை நிரப்பவும்.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'பரிந்துரை இணைப்பு (URL - அனைத்து மொழிகளுக்கும் பொதுவானது)';

  @override
  String get str14Gun2Hafta => '14 நாட்கள் (2 வாரங்கள்)';

  @override
  String get str10Bolum => '10 அத்தியாயங்கள்';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'இதுவரை பாலின தரவு எதுவும் இல்லை.';

  @override
  String get platformKurallariKullanimKosullari =>
      'இயங்குதள விதிகள், பயன்பாட்டு விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கைகள்.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'உங்கள் கதைகளிலும் கருத்துகளிலும் தோன்றும் வட்ட அவதாரம்.';

  @override
  String get sehirDagilimi => '🏙️ நகர விநியோகம்';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'அனைத்து பயனர்களுக்கும் அறிவிப்பை அனுப்புகிறது.';

  @override
  String get tumHayaletVerileriSiler =>
      'அனைத்து பேய் தரவையும் நீக்குகிறது மற்றும் கவுண்டர்களை உண்மையான தரவுகளுடன் ஒத்திசைக்கிறது.';

  @override
  String get altin => 'தங்கம்';

  @override
  String get enCokBegenilen => 'மிகவும் விரும்பப்பட்டது';

  @override
  String get magazaUrunId => 'ஸ்டோர் தயாரிப்பு ஐடி';

  @override
  String get enFazla2Secenek => 'அதிகபட்சம் 2 விருப்பங்கள்';

  @override
  String get kisaBirAltNot =>
      'நீங்கள் சுருக்கமான அடிக்குறிப்பு அல்லது சூழலைச் சேர்க்கலாம்.';

  @override
  String get kapakResmiSec => 'அட்டைப் படத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'பயனர்களுக்குக் காட்டப்படும் அறிவிப்பு உரை...';

  @override
  String get buBolumuSilmekIstediginize =>
      'இந்தப் பிரிவை நிச்சயமாக நீக்க விரும்புகிறீர்களா? இந்தச் செயலைச் செயல்தவிர்க்க முடியாது.';

  @override
  String get nasilYapilir => 'எப்படி?';

  @override
  String get dileOzelBildirim => 'மொழி குறிப்பிட்ட அறிவிப்பு';

  @override
  String get fotografYuklenemediE => 'புகைப்படத்தை ஏற்றுவதில் தோல்வி: இ';

  @override
  String get yeniBolumOlusturulduVe =>
      'புதிய பிரிவு உருவாக்கப்பட்டு இணைக்கப்பட்டது: ஒதுக்கிட தலைப்பு';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'சேனலுக்கு இதுவரை செய்திகள் எதுவும் அனுப்பப்படவில்லை.';

  @override
  String get ozelBirArkaPlan =>
      'தனிப்பயன் பின்னணி புகைப்படத்தைப் பதிவேற்றவும் அல்லது வண்ண சாய்வுகளைத் தனிப்பயனாக்கவும்.';

  @override
  String get yeniDuyuru => 'புதிய அறிவிப்பு';

  @override
  String get str90Gun3Ay => '90 நாட்கள் (3 மாதங்கள்)';

  @override
  String get duyuruSilindi => 'அறிவிப்பு நீக்கப்பட்டது.';

  @override
  String get hataSnapshoterror => 'பிழை: snapshot.error';

  @override
  String get yorumGonderilemedi => 'கருத்தை அனுப்ப முடியவில்லை.';

  @override
  String get duyuruyuSil => 'அறிவிப்பை நீக்கு';

  @override
  String get buHikayeyeIlkYorumu =>
      'இந்தக் கதையைப் பற்றி முதலில் கருத்துத் தெரிவிக்கவும்!';

  @override
  String get ilkBolumuYaz => 'முதல் அத்தியாயத்தை எழுதுங்கள்';

  @override
  String get gelismisDuzenleyici => 'மேம்பட்ட ஆசிரியர்';

  @override
  String get bildirimIcerigi => 'அறிவிப்பு உள்ளடக்கம்';

  @override
  String get bolumBasligi => 'பிரிவின் தலைப்பு...';

  @override
  String get buHikayeninTelifHaklari =>
      'இந்த கதையின் காப்புரிமை எனக்கு சொந்தமானது.';

  @override
  String get coinMiktari1 => 'நாணயங்களின் அளவு';

  @override
  String get sesEslemeleriKaydedildi =>
      'குரல் பொருத்தங்கள் பதிவு செய்யப்பட்டன!';

  @override
  String get str3YazarNotuAciklama =>
      '3. ஆசிரியரின் குறிப்பு / விளக்கம் (விரும்பினால்)';

  @override
  String get kirpBaslangic => 'டிரிம் ஸ்டார்ட்';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'உங்கள் படைப்புகளிலிருந்து பணம் சம்பாதிக்கவும், உங்கள் ஆசிரியரின் நிலையை அதிகரிக்கவும் மற்றும் நிகழ்வுகளில் பங்கேற்கவும்.';

  @override
  String get enCokOkunan => 'அதிகம் படித்தவை';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ பன்மொழி பாப்-அப் அறிவிப்பு வெற்றிகரமாக வெளியிடப்பட்டது!';

  @override
  String get sesliOkumaTts => 'உரக்கப் படியுங்கள் (TTS)';

  @override
  String get fiyatCurrencysym => 'விலை (நாணய சிம்)';

  @override
  String get onizleTest => 'முன்னோட்டம் (சோதனை)';

  @override
  String get ceviriHatasiE => 'மொழிபெயர்ப்பு பிழை: இ';

  @override
  String get hataE => 'பிழை: இ';

  @override
  String get sesDosyasiSecilirkenHata =>
      'ஆடியோ கோப்பைத் தேர்ந்தெடுப்பதில் பிழை: இ';

  @override
  String get konumAlinamadiE => 'இருப்பிடத்தைப் பெறுவதில் தோல்வி: இ';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'ரிப்பேர் வரிசைத் தரவைச் சேமிக்கிறது.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ அனைத்து பயனர்களுக்கும் வெற்றிகரமாக வழங்கப்பட்டது.';

  @override
  String get anaSayfayaDon => 'முகப்புப் பக்கத்திற்குத் திரும்பு';

  @override
  String get yeniSohbetBaslat => 'புதிய அரட்டையைத் தொடங்கவும்';

  @override
  String get satis => 'விற்பனை';

  @override
  String get vazgec => 'ரத்து செய்';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'வாசகர்களின் கவனத்தை ஈர்க்கும் ஒரு பஞ்ச் வாக்கியம் அல்லது மேற்கோளை எழுதுங்கள்.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'விளம்பரமில்லா அனுபவம், பிரத்தியேக எபிசோடுகள் மற்றும் பலவற்றைப் பெற மேம்படுத்தவும்.';

  @override
  String get koleksiyonAdi => 'சேகரிப்பின் பெயர்...';

  @override
  String get yeniYorum => 'புதிய கருத்து';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'உங்கள் கதை வாசகர்களுக்குத் தெரியும். தொடர வேண்டுமா?';

  @override
  String get kucult => 'குறைக்க';

  @override
  String get sistemOnarildiResult => '✅ சிஸ்டம் பழுது: முடிவு[';

  @override
  String get topluSistemMesaji => 'மொத்த கணினி செய்தி';

  @override
  String get str365Gun1Yil => '365 நாட்கள் (1 வருடம்)';

  @override
  String get burasiHenuzBaglanmadi => 'இந்த இடம் இன்னும் இணைக்கப்படவில்லை!';

  @override
  String get dileOzelTopluBildirim => 'மொழி சார்ந்த மொத்த அறிவிப்பு';

  @override
  String get mesajIcerigi => 'செய்தி உள்ளடக்கம்';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'மாஸ்டர் குரல் நடிகர்களிடமிருந்து நீங்கள் கேட்கக்கூடிய அத்தியாயங்கள்';

  @override
  String get ayarlarYakindaEklenecek => 'அமைப்புகள் விரைவில் சேர்க்கப்படும்';

  @override
  String get simdiYukselt => 'இப்போது மேம்படுத்தவும்';

  @override
  String get yorumBegenisi => 'கருத்து விருப்பங்கள்';

  @override
  String get oynatmaHatasiE => 'பின்னணி பிழை: இ';

  @override
  String get gorselAfisUrlIstege =>
      'படம் / பேனர் URL (விரும்பினால் - பொதுவானது)';

  @override
  String get hemenBaslayalim => 'இப்போது தொடங்குவோம்!';

  @override
  String get gecersizGorselUrl => '⚠️ தவறான பட URL';

  @override
  String get ileri => 'முன்னோக்கி';

  @override
  String get gumus => 'வெள்ளி';

  @override
  String get yazarlar => 'ஆசிரியர்கள்';

  @override
  String get siteyeDon => 'தளத்திற்குத் திரும்பு';

  @override
  String get destekYaniti => 'ஆதரவு பதில்';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'கண்டுபிடிப்பு ஊட்டத்தில் மேற்கோள்களைப் பகிரவும்';

  @override
  String get str1HikayeBaglantisiIstege => '1. கதை இணைப்பு (விரும்பினால்)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 ஸ்ட்ரீக் டே சீரியல் • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'தானாக மாதந்தோறும் புதுப்பிக்கப்படும்';

  @override
  String get ornIncele => 'எ.கா: விமர்சனம்';

  @override
  String get yetiskinIcerik18 => 'வயது வந்தோர் உள்ளடக்கம் (18+)';

  @override
  String get yorumunuzGonderildi => 'உங்கள் கருத்து அனுப்பப்பட்டது!';

  @override
  String get baskaBirHikayedenIlham => 'மற்றொரு கதையால் ஈர்க்கப்பட்டது';

  @override
  String get baslikVeIcerikBos =>
      'தலைப்பு மற்றும் உள்ளடக்கம் காலியாக இருக்கக்கூடாது!';

  @override
  String get lutfenOnceBirDilde =>
      'முதலில் ஒரு மொழியில் தலைப்பு மற்றும் செய்தியை எழுதவும், பின்னர் தானாக மொழிபெயர்க்கவும்.';

  @override
  String get herkeseGonder => 'அனைவருக்கும் அனுப்பவும்';

  @override
  String get kapakFotografi => 'அட்டைப் படம்';

  @override
  String get cikar => 'வட்டி';

  @override
  String get henuzYasVerisiBulunmuyor => 'இன்னும் வயது தரவு இல்லை.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'தலைப்பு (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'மேற்கோள் அல்லது டீஸர் உரையை உள்ளிடவும்.';

  @override
  String get mesajiniz => 'உங்கள் செய்தி...';

  @override
  String get hataOlustuE => 'பிழை ஏற்பட்டது: இ';

  @override
  String get bildirimlerGonderiliyor => '🚀 அறிவிப்புகள் அனுப்பப்படுகின்றன...';

  @override
  String get yalnizcaCodex => 'கோடெக்ஸ் மட்டுமே';

  @override
  String get toplulugunEnCokOkudugu =>
      'சமூகம் அதிகம் படிக்கும் மற்றும் பேசும் கதைகள்';

  @override
  String get ortakliktanCikar => 'கூட்டாண்மையிலிருந்து வெளியேறு';

  @override
  String get bolumKaydedildi => 'எபிசோட் பதிவு செய்யப்பட்டது';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'அணுகல் அமைப்பு நிர்வாகம், மிதமான, நிதி மற்றும் காட்சி கருவிகள்.';

  @override
  String get alintilandi => 'மேற்கோள் காட்டப்பட்டது';

  @override
  String get dahaFazlaGor => 'மேலும் பார்க்கவும்';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'வழிகாட்டியுடன் தொடங்கவும் (அறிமுகம் + 2 முடிவுகள்)';

  @override
  String get str1Gun => '1 நாள்';

  @override
  String get gorselGonder => 'படத்தை அனுப்பு';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'நிலுவையில் உள்ள சந்தா விண்ணப்பங்கள் எதுவும் இல்லை.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ ஆடியோ கதைகள் & கதைகள்';

  @override
  String get bolumSilindi => 'பிரிவு நீக்கப்பட்டது';

  @override
  String get ornHarikaHaber => 'எ.கா: அருமையான செய்தி! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'உங்கள் கதையை விவரித்து உலகத்துடன் பகிர்ந்து கொள்ளுங்கள்';

  @override
  String get hikayeleriniKesfetYazVe =>
      'உங்கள் கதைகளைக் கண்டறியவும், எழுதவும் மற்றும் பகிரவும்.';

  @override
  String get hikayeyiGoruntule => 'கதையைப் பார்க்கவும்';

  @override
  String get bildirimBasligi => 'அறிவிப்பு தலைப்பு';

  @override
  String get ornYeniBolumYayinlandi =>
      'எ.கா: புதிய எபிசோட் வெளியிடப்பட்டது, இப்போதே படியுங்கள்! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'சமூகத்தின் ஒளிரும் புதிய எழுத்தாளர்கள்';

  @override
  String get silinecek => 'நீக்கப்படும்';

  @override
  String get buPaneleErismekIcin =>
      'இந்த பேனலை அணுக நீங்கள் உள்நுழைய வேண்டும்.';

  @override
  String get str2AlintiTeaserMetni => '2. மேற்கோள் & டீஸர் உரை';

  @override
  String get henuzAktifOkurVerisi =>
      'இதுவரை செயலில் உள்ள வாசகர் தரவு எதுவும் இல்லை.';

  @override
  String get tirnakIcineAl => '❝ மேற்கோள்களில் அதை இணைக்கவும்';

  @override
  String get ornBolum4 => 'எ.கா: அத்தியாயம் 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ பன்மொழி அறிவிப்பு புதுப்பிக்கப்பட்டது!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ பயனர் எண்ணிக்கை புதுப்பிக்கப்பட்டது, காணாமல் போன சுயவிவரம் சரி செய்யப்பட்டது!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'அதிக மதிப்பெண்களுடன் மறைக்கப்பட்ட முத்துக்கள் கண்டுபிடிக்கப்பட காத்திருக்கின்றன';

  @override
  String get fiyat => 'விலை (\\)';

  @override
  String get kirpBitisSil => 'டிரிம் எண்ட் (நீக்கு)';

  @override
  String get kapsamliSistemOnarimi => 'விரிவான கணினி பழுது';

  @override
  String get romanVeyaOykuKurgusu => 'ஒரு நாவல் அல்லது சிறுகதையை உருவாக்கவும்';

  @override
  String get str4GorselDegradeTasarimi => '4. காட்சி & சாய்வு வடிவமைப்பு';

  @override
  String get henuzBolumEklenmemis =>
      'இன்னும் அத்தியாயங்கள் எதுவும் சேர்க்கப்படவில்லை.';

  @override
  String get lutfenBirAlintiVeya1 => 'மேற்கோள் அல்லது விளக்கத்தை எழுதவும்.';

  @override
  String get teaserPaylas => 'டீசரைப் பகிரவும்';

  @override
  String get monetizationAndResponsibilities =>
      'பணம் சம்பாதித்தல், வாங்குதல் மற்றும் பொறுப்புகள்';

  @override
  String get voiceMappingsSaved => 'குரல் பொருத்தங்கள் பதிவு செய்யப்பட்டன!';

  @override
  String get storyLinkOptional => '1. கதை இணைப்பு (விரும்பினால்)';

  @override
  String get quoteTeaserTextTitle => '2. மேற்கோள் & டீஸர் உரை';

  @override
  String get writeCatchySentenceOrQuote =>
      'வாசகர்களின் கவனத்தை ஈர்க்கும் ஒரு பஞ்ச் வாக்கியம் அல்லது மேற்கோளை எழுதுங்கள்.';

  @override
  String get authorNoteOptional =>
      '3. ஆசிரியரின் குறிப்பு / விளக்கம் (விரும்பினால்)';

  @override
  String get addShortNoteOrContext =>
      'நீங்கள் சுருக்கமான அடிக்குறிப்பு அல்லது சூழலைச் சேர்க்கலாம்.';

  @override
  String get imageAndGradientDesign => '4. காட்சி & சாய்வு வடிவமைப்பு';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'தனிப்பயன் பின்னணி புகைப்படத்தைப் பதிவேற்றவும் அல்லது வண்ண சாய்வுகளைத் தனிப்பயனாக்கவும்.';

  @override
  String get copyrightBelongsToMe =>
      'இந்த கதையின் காப்புரிமை எனக்கு சொந்தமானது.';

  @override
  String get matureContent18 => 'வயது வந்தோர் உள்ளடக்கம் (18+)';

  @override
  String get storyContainsMatureContent =>
      'இந்தக் கதையில் வயது வந்தோருக்கான உள்ளடக்கம் உள்ளது.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'நீங்கள் கோடெக்ஸில் மட்டுமே படிக்கக்கூடிய பிரத்யேக தொடர்';

  @override
  String get mostReadAndDiscussedStories =>
      'சமூகம் அதிகம் படிக்கும் மற்றும் பேசும் கதைகள்';

  @override
  String get top10ReadStories => 'அதிகம் படிக்கப்பட்ட முதல் 10 கதைகள்';

  @override
  String get audioStoriesAndNarrations => '🎙️ ஆடியோ கதைகள் & கதைகள்';

  @override
  String get episodesNarratedByMasters =>
      'மாஸ்டர் குரல் நடிகர்களிடமிருந்து நீங்கள் கேட்கக்கூடிய அத்தியாயங்கள்';

  @override
  String get magicAdventureSchoolUniverses =>
      'மேஜிக், சாகசம், பள்ளி மற்றும் அதிவேக பிரபஞ்சங்கள்';

  @override
  String get newShiningAuthorsOfCommunity =>
      'சமூகத்தின் ஒளிரும் புதிய எழுத்தாளர்கள்';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'அதிக மதிப்பெண்களுடன் மறைக்கப்பட்ட முத்துக்கள் கண்டுபிடிக்கப்பட காத்திருக்கின்றன';

  @override
  String get manageAccountSecurityPreferences =>
      'உங்கள் கணக்கு பாதுகாப்பு மற்றும் பயனர் விருப்பங்களை நிர்வகிக்கவும்.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'உங்கள் படைப்புகளிலிருந்து பணம் சம்பாதிக்கவும், உங்கள் ஆசிரியரின் நிலையை அதிகரிக்கவும் மற்றும் நிகழ்வுகளில் பங்கேற்கவும்.';

  @override
  String get platformRulesTermsPrivacy =>
      'இயங்குதள விதிகள், பயன்பாட்டு விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கைகள்.';

  @override
  String get accessAdminToolsAndFinance =>
      'அணுகல் அமைப்பு நிர்வாகம், மிதமான, நிதி மற்றும் காட்சி கருவிகள்.';

  @override
  String get startNewStory => 'புதிய கதையைத் தொடங்குங்கள்';

  @override
  String get createNovelOrStoryPlot =>
      'ஒரு நாவல் அல்லது சிறுகதையை உருவாக்கவும்';

  @override
  String get shareQuoteInExploreFeed =>
      'கண்டுபிடிப்பு ஊட்டத்தில் மேற்கோள்களைப் பகிரவும்';

  @override
  String get supportReply => 'ஆதரவு பதில்';

  @override
  String get invalidImageUrlWarning => '⚠️ தவறான பட URL';

  @override
  String get incomeHeader => 'வருமானம்';

  @override
  String get expenseHeader => 'செல்கிறது';

  @override
  String get salesHeader => 'விற்பனை';

  @override
  String get bulkSystemMessage => 'மொத்த கணினி செய்தி';

  @override
  String get sendsNotificationToAllUsers =>
      'அனைத்து பயனர்களுக்கும் அறிவிப்பை அனுப்புகிறது.';

  @override
  String get languageSpecificBulkNotification => 'மொழி சார்ந்த மொத்த அறிவிப்பு';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'இது பயனர்களின் சாதன மொழிக்கு ஏற்ப ஈமோஜி மலர் அறிவிப்புகளை அனுப்புகிறது.';

  @override
  String get updateRankings => 'தரவரிசையைப் புதுப்பிக்கவும்';

  @override
  String get repairsRecordOrderData => 'ரிப்பேர் வரிசைத் தரவைச் சேமிக்கிறது.';

  @override
  String get comprehensiveSystemRepair => 'விரிவான கணினி பழுது';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'அனைத்து பேய் தரவையும் நீக்குகிறது மற்றும் கவுண்டர்களை உண்மையான தரவுகளுடன் ஒத்திசைக்கிறது.';

  @override
  String get coverPhotoLabel => 'அட்டைப் படம்';

  @override
  String get coverPhotoDesc =>
      'உங்கள் சுயவிவரத்தின் மேலே தோன்றும் பெரிய படம். பரிந்துரைக்கப்படுகிறது: 1500x500px';

  @override
  String get profilePhotoLabel => 'சுயவிவரப் புகைப்படம்';

  @override
  String get profilePhotoDesc =>
      'உங்கள் கதைகளிலும் கருத்துகளிலும் தோன்றும் வட்ட அவதாரம்.';

  @override
  String get silverTier => 'வெள்ளி';

  @override
  String get goldTier => 'தங்கம்';

  @override
  String get payAction => 'செலுத்து';

  @override
  String get deleteStoryPermanentlyDesc =>
      'இந்தச் செயலைச் செயல்தவிர்க்க முடியாது. உங்கள் கதை, அதன் அத்தியாயங்கள் மற்றும் கதாபாத்திரங்கள் முற்றிலும் நீக்கப்பட்டன.';

  @override
  String get sendAction => 'அனுப்பு';

  @override
  String get quotedLabel => 'மேற்கோள் காட்டப்பட்டது';

  @override
  String get likesLabel => 'போன்ற';

  @override
  String get commentLikesLabel => 'கருத்து விருப்பங்கள்';

  @override
  String get newReplyLabel => 'புதிய பதில்';

  @override
  String get chaptersHeader => 'பிரிவுகள்';

  @override
  String get appearanceHeader => 'காண்க';

  @override
  String get libraryNav => 'நூலகம்';

  @override
  String get evetOkumaEkraninda => 'ஆம்! வாசிப்புத் திரையில்';

  @override
  String get epikDunyalar => 'காவிய உலகங்கள்';

  @override
  String get kaldiginYerdenDevamEt => 'நீங்கள் விட்ட இடத்தில் தொடரவும்';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'காலம் ஒரு மாயை; அந்த மாயையில் தொலைந்து போன இரண்டு உள்ளங்கள் நாங்கள்.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'விலை அமைப்புகளைத் திருத்த, நீங்கள் முதலில் ஆசிரியர் போர்ட்டலில் இருந்து பணம் செலுத்திய அசல் படைப்பை வெளியிட்டிருக்க வேண்டும்.';

  @override
  String get danAlmakGerekebilirVeya =>
      'நீங்கள் அதை MainScreen இலிருந்து அல்லது வெறுமனே பெற வேண்டியிருக்கலாம்';

  @override
  String get sifremiUnuttum => 'எனது கடவுச்சொல் மறந்துவிட்டதா?';

  @override
  String get kalbimeDanisirim => 'நான் என் இதயத்தை ஆலோசிக்கிறேன்';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'கதை உலகம் என்பது ஒரு கதையின் பிரபஞ்சத்தை விவரிக்க உங்களை அனுமதிக்கும் ஒரு சிறப்புப் பகுதியாகும். இதில் மூன்று தாவல்கள் உள்ளன:\\n\\n• கதாபாத்திரங்கள்: கதையில் உள்ள கதாபாத்திரங்களின் சுயவிவரங்கள், பண்புகள் மற்றும் உறவுகள்.\\n• உலகம் & அகராதி: கதைக்கான விதிமுறைகள், இடங்கள் மற்றும் கருத்துக்கள்.\\n• காலவரிசை: கதையின் நிகழ்வுகளின் காலவரிசை வரிசை.\\n\\nகதை விவரம் பக்கத்தில்.';

  @override
  String get tartismaCodex => 'விவாதம் - கோடெக்ஸ்';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount அத்தியாயம்';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'ஆசிரியர் பேட்ஜ் பிழை: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'செயல்திறன் அளவீடுகள்';

  @override
  String get hikayeDiliniSecin => 'கதை மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get maceraVeKesif => 'சாகசம் மற்றும் ஆய்வு';

  @override
  String get baglanmadi => 'இணைக்கப்படவில்லை!';

  @override
  String get islemIptalEdildi => 'பரிவர்த்தனை ரத்து செய்யப்பட்டது.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store பாதுகாப்பான கட்டணம்';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs பதிவுசெய்யப்பட்ட பயனர்';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'இறுதி நேரம் தொடக்கத்திற்கு முன்னதாக இருக்க வேண்டும்!';

  @override
  String get kuslar => 'பறவைகள்';

  @override
  String get ispanya => 'ஸ்பெயின்';

  @override
  String get ctrOrani => 'CTR விகிதம்';

  @override
  String get premium => 'பிரீமியம்\\';

  @override
  String get hizliGecildi => 'அது வேகமாக இருந்தது';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost நாணயங்கள் மூலம் திறக்கவும்';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'சேர்க்கப்பட்டது: $widget.தற்போதைய விளைவுகள்!.நீளம்';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'பின்னணி செய்தி கையாளுதல் பிழை: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'மொத்த கொள்முதல் தள்ளுபடி (முழு புத்தகம்)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'பச்சாதாபம் மற்றும் இரக்கம்';

  @override
  String get yetersizBakiyeVeyaBir =>
      'போதுமான நிதி இல்லை அல்லது பிழை ஏற்பட்டது.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'இந்த பகுதியை உங்கள் சந்தாதாரர்களுக்காக மட்டும் உருவாக்கவும்.';

  @override
  String get codexCoinPackage => 'கோடெக்ஸ் காயின் தொகுப்பு';

  @override
  String get muzikZatenCaliyor => 'இசை ஏற்கனவே ஒலிக்கிறது.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper பிழைத்திருத்தம்: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'விற்பனை அறிக்கைகள்';

  @override
  String get subscriptionpricecoins => 'சந்தா விலை நாணயங்கள்';

  @override
  String get goToProfileSettings =>
      'துருக்கியம், ஆங்கிலம் மற்றும் பிற ஆதரிக்கப்படும் மொழிகளுக்கு இடையில் மாற, சுயவிவரம் > அமைப்புகள் > மொழி என்பதற்குச் செல்லவும்.';

  @override
  String get hakkimizda => 'எங்களைப் பற்றி';

  @override
  String get kategori => 'வகை';

  @override
  String get guvendigimInsanlaraSorarim =>
      'நான் நம்பிக்கை கொண்டவர்களிடம் கேட்கிறேன்';

  @override
  String get kalpCarpintisi => 'இதயத் துடிப்பு';

  @override
  String get sistemTemaAyarlari => 'சிஸ்டம் & தீம் அமைப்புகள்';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x வேகம்';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee நாணயங்கள்';
  }

  @override
  String get butonuylaErisebilirsiniz => 'பொத்தானைக் கொண்டு அதை அணுகலாம்.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'உங்கள் இன்பாக்ஸில் மின்னஞ்சலைப் பார்க்கவில்லை என்றால், உங்கள் **ஸ்பேம்** கோப்புறையைச் சரிபார்க்கவும்.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg முன்பு';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'போரில் எந்த ஆயுதத்தை தேர்ந்தெடுப்பீர்கள்?';

  @override
  String get insanSesiniOnPlana => 'மனிதக் குரலை முன்னுக்குக் கொண்டுவருகிறது';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'உங்கள் முதல் கதையை உருவாக்க';

  @override
  String get aylikAbonelik => 'மாதாந்திர சந்தா';

  @override
  String get gonderiniYenidenPaylasti =>
      '] உங்கள் இடுகையை மீண்டும் பகிர்ந்துள்ளார்.';

  @override
  String get elaraYilmaz => 'எலர யில்மாஸ்';

  @override
  String populerAkisHatasiE(Object e) {
    return 'பிரபலமான ஸ்ட்ரீம் பிழை: $e';
  }

  @override
  String get istatistiklerPerformans => 'புள்ளியியல் & செயல்திறன்';

  @override
  String get butonunuKullanin => 'பொத்தானைப் பயன்படுத்தவும்.';

  @override
  String get morRuya => 'ஊதா கனவு';

  @override
  String get ruyalarindaNeGorursun =>
      'உங்கள் கனவில் நீங்கள் என்ன பார்க்கிறீர்கள்?';

  @override
  String get liderBenYonetirim => 'தலைவர் - நான் வழிநடத்துகிறேன்';

  @override
  String get studyoYankisi => 'ஸ்டுடியோ எக்கோ';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'ஆசிரியரின் ஏஞ்சல் முதலீட்டாளராகுங்கள்';

  @override
  String get str45CodexCoinsCredited =>
      '45 கோடெக்ஸ் நாணயங்கள் ஒவ்வொரு மாதமும் தானாகவே உங்கள் கணக்கில் வரவு வைக்கப்படும்.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'மேல் பட்டியில் உள்ள பெல் ஐகானிலிருந்து உங்கள் அறிவிப்புகளை அணுகலாம். புதிய பின்தொடர்பவர்கள், எபிசோட் விருப்பங்கள், கருத்துகள் மற்றும் போட்டிகள் போன்ற நிகழ்வுகளின் அறிவிப்புகளைப் பெறுவீர்கள்.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'வடிவங்களில் ஒன்றைத் தேர்ந்தெடுத்து உங்கள் அத்தியாயங்களை எழுதத் தொடங்குங்கள். மேம்பட்ட ரிச் டெக்ஸ்ட் எடிட்டரைக் கொண்டு உங்கள் உரையை வடிவமைக்கலாம்.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'நான் மற்றவர்களைப் பாதுகாக்க முயற்சிக்கிறேன்';

  @override
  String get hikayeninBuKisminiHenuz =>
      'கதையின் இந்தப் பகுதியை நீங்கள் இன்னும் எழுதவில்லை...';

  @override
  String get digerBelirtilmemis => 'மற்றவை / குறிப்பிடப்படாதவை';

  @override
  String get hikayeTamamlandiMi => 'கதை முடிந்ததா?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'சுயவிவரத்தைப் பெறுவதில் பிழை: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'சுயவிவரம் > அமைப்புகள் > கணக்கு மேலாண்மை என்பதிலிருந்து உங்கள் கணக்கை நிரந்தரமாக நீக்கலாம். நீக்குவதற்கு கடவுச்சொல் சரிபார்ப்பு தேவை. இந்தச் செயல் மீள முடியாதது மற்றும் உங்களின் அனைத்து கதைகள், கருத்துகள் மற்றும் தரவு நிரந்தரமாக நீக்கப்படும்.';

  @override
  String get abonelikBasarili => 'சந்தா வெற்றி!';

  @override
  String get esi => 'மனைவி';

  @override
  String get sirlar => 'இரகசியங்கள்';

  @override
  String get enKaliteliGorunumIcin =>
      'சிறந்த தரமான பார்வைக்கு, 1:1 விகிதம் (சதுரம்) மற்றும் குறைந்தபட்சம் 1080x1080px அளவு கொண்ட படத்தைத் தேர்ந்தெடுக்க பரிந்துரைக்கிறோம்.';

  @override
  String get rusca => '🇷🇺 ரஷியன் (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'சுருக்கமான விளக்கம் (சுருக்கம் / ப்ளர்ப்)';

  @override
  String get kalkisaSonOnSaniye =>
      'புறப்படுவதற்கு பத்து வினாடிகள். உலகம் கீழே ஒரு சிறிய நீல புள்ளியாக மாறும் வரை நான் திரும்பிப் பார்க்கவில்லை. நாங்கள்தான் கடைசியாக உயிருடன் இருந்தவர்கள்.';

  @override
  String get ogle => 'மதியம்';

  @override
  String get eserUcretlendirmesi => 'வேலை விலை';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.மீதமுள்ள நாட்கள் நாட்கள்';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'எங்கும் இணைக்கப்படவில்லை (தேர்ந்தெடுக்க தட்டவும்)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'ஏஞ்சல் இன்வெஸ்டர்ஸ் ஆஃப் தி ஸ்டோரி (பாஸ் வால்)';

  @override
  String get yonetimPaneli => 'நிர்வாக குழு';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'சரிபார்ப்பு மின்னஞ்சல் மீண்டும் அனுப்பப்பட்டது. உங்கள் இன்பாக்ஸை சரிபார்க்கவும்.';

  @override
  String get yeniProfilCercevenAktif =>
      'உங்கள் புதிய சுயவிவர சட்டகம் செயலில் உள்ளது!';

  @override
  String get karanlikOrmanaDogruKossun => 'இருண்ட காட்டை நோக்கி ஓடட்டும்';

  @override
  String get yasSiniri => 'வயது வரம்பு';

  @override
  String get kategori1 => 'வகை *';

  @override
  String get seftali => '🍑 பீச்';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'வெற்றிகரமான';

  @override
  String get ispanyolcaEs => 'ஸ்பானிஷ் (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'அனைத்து விளம்பரங்களும் அகற்றப்பட்டன, தடையில்லா வாசிப்பு அனுபவம்.';

  @override
  String get ortalamaOkunmaHikaye => 'சராசரி வாசிப்பு / கதைகள்';

  @override
  String get derinSulardaGecenBir => 'ஆழமான நீரில் உயிர்வாழ்வதற்கான போராட்டம்.';

  @override
  String get cevrimici => ') • ஆன்லைன்';

  @override
  String get gecmistenSil => 'வரலாற்றிலிருந்து நீக்கு';

  @override
  String get sosyalMedyaBaglantilar => 'சமூக ஊடகம் & இணைப்புகள்';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle நேரலையில் உள்ளது! இப்போது படிக்க ஆரம்பியுங்கள்.';
  }

  @override
  String get userProfileSynced => '👤 பயனர் சுயவிவரம் ஒத்திசைக்கப்பட்டது';

  @override
  String get kapakResmi => 'அட்டைப் படம்';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - சுயவிவரம் - கோடெக்ஸ்';
  }

  @override
  String get yazili => 'எழுதப்பட்டது';

  @override
  String get tartismaKonusu => 'விவாதத்தின் தலைப்பு';

  @override
  String get googlePlayUzerinden => 'Google Play வழியாக';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle இலிருந்து கேளுங்கள் - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount மொத்த தள்ளுபடி';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'பத்திகள்.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'கதை தலைப்பு';

  @override
  String get hizSpeed => 'வேகம்';

  @override
  String get yeniMesajYaz => 'புதிய செய்தியை எழுதுங்கள்';

  @override
  String get yildizTozuGunlukleri => 'ஸ்டார்டஸ்ட் க்ரோனிகல்ஸ்';

  @override
  String get affederimHerkesHataYapar =>
      'மன்னிக்கவும், எல்லோரும் தவறு செய்கிறார்கள்';

  @override
  String get topluBildirimGonder => 'வெகுஜன அறிவிப்பை அனுப்பவும்';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'மர்ம தீவு: முதல் படி';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'அறிவிப்பு அனுமதி வழங்கப்பட்டது!';

  @override
  String get magarayaSaklan => 'குகையில் ஒளிந்துகொள்';

  @override
  String get arabic1 => 'அரபு';

  @override
  String get kitapOkurArastirmaYaparim =>
      'நான் புத்தகங்கள் படித்து ஆராய்ச்சி செய்கிறேன்.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice நாணயங்கள் / அத்தியாயம்';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(பார்வைகள்) பார்வைகள்';
  }

  @override
  String get earnedcoins => 'சம்பாதித்த நாணயங்கள்';

  @override
  String get birHikayeninDetaySayfasinda => 'ஒரு கதையின் விவரம் பக்கத்தில்';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'நான் எனது நண்பர்களுடன் நேரத்தை செலவிடுகிறேன்';

  @override
  String get geriBildirimlerIletisim => 'கருத்து & தொடர்பு';

  @override
  String get aylikAbonelikUcretiCodex =>
      'மாதாந்திர சந்தா கட்டணம் (கோடெக்ஸ் நாணயம்):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'மொத்த அறிவிப்பு நீக்கல் பிழை (சில ஏற்கனவே நீக்கப்பட்டிருக்கலாம்): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'பொத்தானைக் கிளிக் செய்வதன் மூலம் புதிய கதையை உருவாக்கலாம். உங்கள் கதையில் தலைப்பு, அட்டைப் படம், வகை, குறிச்சொற்கள் மற்றும் எழுத்துத் தகவலைச் சேர்க்கவும். பிறகு';

  @override
  String get satinAlmalarGeriYukleniyor => 'வாங்குதல்களை மீட்டெடுக்கிறது...';

  @override
  String get bolumlerHalinde => 'பிரிவுகளில்';

  @override
  String get okumaEkranininAltKismindaki =>
      'வாசிப்புத் திரையின் கீழே உள்ள கருத்து ஐகானைக் கிளிக் செய்வதன் மூலம் எபிசோடில் நீங்கள் கருத்து தெரிவிக்கலாம். நீங்கள் உரையில் ஒரு பத்தியைத் தேர்ந்தெடுத்து, அந்தப் பகுதிக்கு நேரடியாக ஒரு இன்லைன் கருத்தை இடலாம்.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ பயனர் சுயவிவரத்தை ஒத்திசைப்பதில் பிழை: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'அமைதியான ஒத்திசைவு புள்ளிவிவரப் பிழை: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'வாராந்திர லீடர்போர்டு';

  @override
  String get toplamBegeni => 'மொத்த விருப்பங்கள்';

  @override
  String get okuyucuSeviyeGruplariRpg => 'வாசகர் நிலை குழுக்கள் (RPG)';

  @override
  String get ingilizceEn => 'ஆங்கிலம் (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'உலகை மாற்றிய ஒரு கண்டுபிடிப்புடன்';

  @override
  String get mutluDonus => 'ஹேப்பி ரிட்டர்ன்';

  @override
  String get terkSayisi => 'கைவிடப்பட்டவர்களின் எண்ணிக்கை';

  @override
  String get karanlikSular => 'இருண்ட நீர்';

  @override
  String get studyoMikseri => 'ஸ்டுடியோ கலவை';

  @override
  String get golgeSehir => 'நிழல் நகரம்';

  @override
  String get hikayeBasariylaYayinlandi => 'கதை வெற்றிகரமாக வெளியிடப்பட்டது!';

  @override
  String get zirveOdakClimax => 'உச்சிமாநாடு கவனம் (கிளைமாக்ஸ்)';

  @override
  String get okumayaHazirMisin => 'நீங்கள் படிக்கத் தயாரா?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'உங்கள் கதையை நீங்கள் எழுத அல்லது திருத்தக்கூடிய இணை ஆசிரியர்களைச் சேர்க்கவும்.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'பயனர்பெயர் மாற்றங்கள் தடைசெய்யப்பட்டுள்ளன. $daysக்குப் பிறகு நீங்கள் புதிய பெயரைத் தேர்ந்தெடுக்கலாம்.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'நான் ஆனேன் ]! நீங்கள் எந்த கதாபாத்திரம்? #கோடெக்ஸ்';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'நான் பிரபஞ்சத்தின் கடைசி விளிம்பில் நின்றபோது, திரும்பிப் பார்க்க எதுவும் இல்லை.';

  @override
  String get kitaplar => 'புத்தகங்கள்';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 பயனர் சுயவிவரம் தற்காலிகமாக சேமிக்கப்பட்டது: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'கோடெக்ஸ் நாணயம் என்பது பயன்பாட்டில் உள்ள மெய்நிகர் நாணயமாகும். பின்வரும் வழிகளில் நீங்கள் சம்பாதிக்கலாம்:\\n\\n• தினசரி உள்நுழைவு\\n• கதைகளைப் படித்தல்\\n• கருத்து தெரிவித்தல்\\n• சாதனை பேட்ஜ்களை சம்பாதித்தல்\\n• லீடர்போர்டில் உயர்ந்த தரவரிசை\\n\\nமேலும் காயின் ஸ்டோர்\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'ஐகானைக் கிளிக் செய்வதன் மூலம் ஆசிரியருக்கு நாணய உதவிக்குறிப்பை அனுப்பலாம். ஆசிரியருக்கு ஆதரவளிக்க இது ஒரு சிறந்த வழியாகும்.';

  @override
  String get tumVerileriToplarim => 'நான் எல்லா தரவையும் சேகரிக்கிறேன்';

  @override
  String get matchBenzerOkumaZevklerine =>
      'மேட்ச் என்பது ஒரு சமூக அம்சமாகும், இது ஒத்த வாசிப்பு ரசனை கொண்ட மற்ற வாசகர்களுடன் உங்களைப் பொருத்த உதவுகிறது. டிண்டர் போன்ற ஸ்வைப் இடைமுகத்துடன் நீங்கள் மற்ற பயனர்களை விரும்பலாம் அல்லது அனுப்பலாம். மியூச்சுவல் லைக் இருந்தால், நீங்கள் பொருத்தமாக இருப்பீர்கள், நீங்கள் நேரடியாக அரட்டையைத் தொடங்கலாம். வடிகட்டி அமைப்புகளுடன் உங்களுக்கு விருப்பமான வகை மற்றும் மொழி அளவுகோல்களை நீங்கள் குறிப்பிடலாம்.';

  @override
  String get populer => 'பிரபலமானது';

  @override
  String get dunya => 'உலகம்';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'நீங்கள் இன்னும் வாசகர் முடிவைச் சேர்க்கவில்லை.\\nஅதிகபட்சம் 2 வெவ்வேறு வழிகளைச் சேர்க்கலாம்.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'ஆடியோ பிளேயரை உருவாக்க முடியவில்லை: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Google Play மூலம் சந்தா நிர்வகிக்கப்படுகிறது. காலாவதி தேதிக்கு குறைந்தபட்சம் 24 மணிநேரத்திற்கு முன் ரத்து செய்யாவிட்டால் அது தானாகவே புதுப்பிக்கப்படும்.';

  @override
  String get buyu => 'மந்திரம்';

  @override
  String get yuksekOnemliBildirimler => 'மிக முக்கியமான அறிவிப்புகள்';

  @override
  String get isimsiz => 'பெயரிடப்படாதது';

  @override
  String get belcika => 'பெல்ஜியம்';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'விலை நிர்ணயம் வெற்றிகரமாக புதுப்பிக்கப்பட்டது! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'ஒரு மின்னஞ்சலை இணைக்கவும். Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) மற்றும் Sie auf den Link ஐ கிளிக் செய்யவும்.';

  @override
  String get degradeRengiSecin => 'சாய்வு நிறத்தை தேர்வு செய்யவும்';

  @override
  String get yazardanOzel => '📖 ஆசிரியரின் சிறப்பு';

  @override
  String get ozelLinkUrlHttps => 'தனிப்பயன் இணைப்பு URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ சிஸ்டம் பழுது: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'உடனடியாக நடவடிக்கை எடுப்பேன்';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'கதை தேடல் பிழை: $e';
  }

  @override
  String get bildirim => 'அறிவிப்பு';

  @override
  String get hayattaEnOnemliDegerin =>
      'வாழ்க்கையில் உங்கள் மிக முக்கியமான மதிப்பு என்ன?';

  @override
  String get buBolumSadeceYazarin =>
      'இந்த பகுதி ஆசிரியரின் சந்தாதாரர்களுக்கு மட்டுமே பிரத்தியேகமானது. அதைப் படிக்க நீங்கள் ஆசிரியருக்கு குழுசேர வேண்டும்.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] கருத்துக்கு பதிலளித்தார்: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ஆசிரியருக்கு நாணய உதவிக்குறிப்பை அனுப்ப வாசிப்புத் திரையில் உள்ள ஐகான். இது\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'மின்னஞ்சல் இன்னும் சரிபார்க்கப்படவில்லை. உங்கள் இன்பாக்ஸில் உள்ள இணைப்பைக் கிளிக் செய்யவும்.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'நீங்கள் தடுத்துள்ள பயனர்களைப் பட்டியலிட்டு நிர்வகிக்கவும்.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'என்னால் அவனிடமிருந்து கண்களை எடுக்க முடியவில்லை. மழையில் நாங்கள் இருவர் மட்டும் நேரம் நின்று போனது போல் இருந்தது.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio என்பது ஒரு தொழில்முறை கருவியாகும், இது உங்கள் கதையை ஆடியோவுடன் பதிவு செய்ய அனுமதிக்கிறது. நீங்கள் ஆடியோவைப் பதிவுசெய்யலாம், அதை இடைநிறுத்தலாம், குறிப்பான்களைச் சேர்க்கலாம், வேகத்தைச் சரிசெய்யலாம் மற்றும் உங்கள் பதிவைத் திருத்தலாம். பதிவுசெய்யப்பட்ட ஒலிகளை உங்கள் கதையின் சில பகுதிகளுக்கு குரல் விளக்கமாகச் சேர்க்கலாம்.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'மீட்டமை மின்னஞ்சலை அனுப்ப முடியவில்லை:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'பிழை: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'முடிந்தது!';

  @override
  String get instagramKullaniciAdi => 'Instagram பயனர்பெயர்';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar மின்னஞ்சல் மேலும் சரிபார்க்கவும்';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'பின்னணியில் செய்தி பெறப்பட்டது: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'அரட்டை உருவாக்கும் பிழை: பயனர் தரவு எதுவும் இல்லை';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- பிறந்த தேதி=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'வெறும் ஆடியோ செருகுநிரல் கிடைக்கவில்லை: $e';
  }

  @override
  String get profildekiKanalAdi => 'சுயவிவரத்தில் சேனல் பெயர்';

  @override
  String get yonet => 'நிர்வகிக்கவும்';

  @override
  String get yazarAdiVeyaKullanici =>
      'ஆசிரியர் பெயர் அல்லது பயனர் பெயரை உள்ளிடவும்';

  @override
  String get hikayeAyarlariMetaVerileri => 'கதை அமைப்புகள் & மெட்டாடேட்டா';

  @override
  String get toplulukGundemi => 'சமூக நிகழ்ச்சி நிரல்';

  @override
  String get userProfileSynced1 => '✅ பயனர் சுயவிவரம் ஒத்திசைக்கப்பட்டது';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'வாதத் தேடல் பிழை: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'உங்கள் கதை முடிந்தால், இந்த விருப்பத்தை இயக்கவும்.';

  @override
  String countKullanici(int count, String pct) {
    return '$count பயனர்கள் (%$count)';
  }

  @override
  String get caylak => 'புதுமுகம்';

  @override
  String get baslangicSecildiIlerletip =>
      'தேர்ந்தெடுக்கப்பட்டதைத் தொடங்கவும். முன்கூட்டியே';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'நீங்கள் உறுதிப்படுத்தியவுடன், குறிப்பிட்ட தொகை உங்கள் வாலட்டில் இருந்து கழிக்கப்படும். உங்கள் ஆதரவு நேரடியாக ஆசிரியரை சென்றடைகிறது!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'இசை சேவை கிடைக்கவில்லை - தவிர்க்கப்பட்டது.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'உள்ளீட்டு கோப்பு கிடைக்கவில்லை: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'உங்களிடம் ஏற்கனவே ஒரு சேனல் உள்ளது. நீங்கள் ஒரு சேனலை மட்டுமே உருவாக்க முடியும்.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ மிகவும் செயலில் உள்ள பயனர்கள் & படிக்கும் நேரம்';

  @override
  String get toplamBolum => 'மொத்த பிரிவு';

  @override
  String get emailAdresineBirDogrulama =>
      'மின்னஞ்சலுக்கு சரிபார்ப்பு இணைப்பை அனுப்பியுள்ளோம். உங்கள் இன்பாக்ஸை (மற்றும் ஸ்பேம்) சரிபார்த்து, இணைப்பைக் கிளிக் செய்யவும்.';

  @override
  String get isiHaritasi => 'வெப்ப வரைபடம்';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'ஊடாடும் கதைகளில், வாசகர்கள் அவர்கள் செய்யும் தேர்வுகளைக் கொண்டு கதையின் போக்கைத் தீர்மானிக்கிறார்கள்.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'ஆசிரியர்கள் தங்கள் பூட்டப்பட்ட பிரிவுகளிலிருந்து சில நாணய வருமானத்தை உண்மையான பணமாக மாற்றலாம். உங்கள் வாலட் திரையில் உங்கள் மொத்த வருவாய், வரி விலக்குகள் மற்றும் நிகர வருவாய் ஆகியவற்றைக் காணலாம். நீங்கள் குறைந்தபட்ச தொகையை அடைந்தவுடன் திரும்பப் பெறுவதற்கான கோரிக்கையை உருவாக்கலாம்.';

  @override
  String get favoriRepligimOldu => 'அது எனக்கு மிகவும் பிடித்த வரியாக மாறியது';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'அறிவிப்பு உரை ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice நாணயங்கள்';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'ஆயிரக்கணக்கான அசல் கதைகளைப் படிக்கவும், உங்கள் சொந்த உலகத்தை எழுதவும் மற்றும் வாசகர்களின் பெரிய சமூகத்துடன் தொடர்பு கொள்ளவும்.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin முன்பு';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'பிழை பயனர் சுயவிவரம்: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'நீங்கள் ஆபத்தை சந்திக்கும் போது உங்கள் முதல் எதிர்வினை என்ன?';

  @override
  String get maincharacters => 'முக்கிய பாத்திரங்கள்';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ நகரம் மற்றும் நாடு விநியோகம்';

  @override
  String get deniseFrancais => 'டெனிஸ் (பிரான்சாய்ஸ்)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'புள்ளிவிவரங்கள், விற்பனை, திரும்பப் பெறுதல் கோரிக்கைகள், ஆசிரியர் உறுதிப்படுத்தல்கள், ஸ்டோர்ஃபிரண்ட் மற்றும் சிஸ்டம் அமைப்புகள் உட்பட அனைத்து நிர்வாகக் கருவிகளையும் அணுகவும்.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'வார்த்தைகள் - இராஜதந்திரம் சிறந்த ஆயுதம்';

  @override
  String get barisGetirenBirLider => 'அமைதியைக் கொண்டுவரும் தலைவனாக';

  @override
  String get abonelikBasvurulari => 'சந்தா விண்ணப்பங்கள்';

  @override
  String get icerikBos => 'உள்ளடக்கம் காலியாக உள்ளது...';

  @override
  String get silver => 'வெள்ளி';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'நிதி வருவாய் பைப்லைன்';

  @override
  String get emojiEkleHizliDokun => 'ஈமோஜியைச் சேர் (விரைவு தட்டவும்):';

  @override
  String get ortalamaBegeniHikaye => 'சராசரி விருப்பங்கள் / கதைகள்';

  @override
  String get murdum => '🌙 பிளம்';

  @override
  String get epostamiDogruladim => 'எனது மின்னஞ்சலைச் சரிபார்த்தேன்';

  @override
  String get buEserUcretsizdirGelir =>
      'இந்த வேலை இலவசம். வருவாய் புள்ளிவிவரங்களைப் பார்க்க, நீங்கள் தயாரிப்பு பிரீமியம் / செட்டிங்ஸ் பேனலில் இருந்து செலுத்த வேண்டும்.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price நாணயங்களுக்கான அனைத்து அத்தியாயங்களையும் திறக்கவா? (20% தள்ளுபடி!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen இல் பயனர் கவுண்டரைப் பெறுவதில் தோல்வி: $e';
  }

  @override
  String get inceleniyor => 'மதிப்பாய்வில் உள்ளது';

  @override
  String get premiumUyeliginizAktif =>
      'உங்கள் பிரீமியம் உறுப்பினர் செயலில் உள்ளது!';

  @override
  String get enPopuler => 'மிகவும் பிரபலமானது';

  @override
  String get ispremium => 'பிரீமியம்';

  @override
  String get bizeUlasin => 'எங்களை தொடர்பு கொள்ளவும்';

  @override
  String get sesiTakipEt => 'குரலைப் பின்பற்றுங்கள்';

  @override
  String get startingCharacterSession => '🤖 எழுத்து அமர்வு தொடங்குதல்...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'சுயவிவரத்தை ஏற்றுவதில் பிழை: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'ஆப்ஸ் மெசேஜிங் மூலம் மற்ற பயனர்களுடன் ஒருவருக்கு ஒருவர் அரட்டை அடிக்கலாம். சமூக சேனல்களில் சேருவதன் மூலம் நீங்கள் குழு அரட்டைகளிலும் பங்கேற்கலாம். சேனல்கள் குறிப்பிட்ட தலைப்புகளில் ஒழுங்கமைக்கப்பட்டுள்ளன.';

  @override
  String get yeniKesifler => '✨ புதிய கண்டுபிடிப்புகள்';

  @override
  String get okumaAlaniGenisligi => 'படிக்கும் பகுதி அகலம்';

  @override
  String kesfetHatasiE(Object e) {
    return 'கண்டறிதல் பிழை: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'லீடர்போர்டு பல்வேறு அளவீடுகளின்படி ஆசிரியர்களை வரிசைப்படுத்துகிறது:\\n\\n• வார்த்தைகளின் எண்ணிக்கை\\n• படைப்புகளின் எண்ணிக்கை\\n• படித்தவர்களின் எண்ணிக்கை\\n• அத்தியாயங்களின் எண்ணிக்கை\\n• மதிப்பாய்வு மதிப்பெண்\\n• கருத்துகளின் எண்ணிக்கை\\n• பின்தொடர்பவர்களின் எண்ணிக்கை\\n\\nவெவ்வேறு அளவீடுகளைத் தேர்ந்தெடுப்பதன் மூலம் நீங்கள் வடிகட்டலாம். சிறந்த 3 பயனர்கள் மேடையில் சிறப்பாக இடம்பெற்றுள்ளனர்.';

  @override
  String get bolumBasinaUcret => 'ஒரு அத்தியாயத்திற்கான விலை';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inநாட்களுக்கு முன்பு';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) கோடெக்ஸ் நாணயத்துடன் ஒரு ஆதரவாளராகுங்கள்';
  }

  @override
  String get codexTarziYorumlar => 'கோடெக்ஸ் பாணி கருத்துகள்';

  @override
  String get uyariDallananHikayelerYazmak =>
      'எச்சரிக்கை: கிளை கதைகளை எழுதுவது தீவிர கவனம் மற்றும் திட்டமிடல் தேவை. இது மிகவும் கடினமான இனம். அனுபவம் வாய்ந்த எழுத்தாளர்களுக்கு மட்டுமே பரிந்துரைக்கப்படுகிறது.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'வாசிப்புத் திரையில் உள்ள கருவிப்பட்டியில் உள்ள ஸ்பீக்கர் ஐகானைக் கிளிக் செய்வதன் மூலம் ரீடிங் அலவுட் பயன்முறையை இயக்கலாம். ஆப்ஸ் பிரிவை உங்களுக்கு சத்தமாக வாசிக்கும். நீங்கள் வாசிப்பு வேகம் மற்றும் ஒலி அளவை சரிசெய்யலாம். உங்கள் முன்னேற்றம் தானாகவே சேமிக்கப்படும்.';

  @override
  String get kategoriOlustur => 'வகையை உருவாக்கவும்';

  @override
  String get premiumexpirydate => 'பிரீமியம் காலாவதி தேதி';

  @override
  String get premiumSubscriptionProductNot =>
      'பிரீமியம் சந்தா தயாரிப்பு கிடைக்கவில்லை';

  @override
  String get buOzellikSuAn =>
      'இந்த அம்சம் தற்போது நிர்வாகியால் முடக்கப்பட்டுள்ளது.';

  @override
  String get premiumBenefits => 'பிரீமியம் நன்மைகள்';

  @override
  String get katiliSimdiAnladim => 'கொலைகாரனை இப்போது புரிந்து கொண்டேன்';

  @override
  String get gemiSeniFarkEtti =>
      'கப்பல் உன்னை கவனித்தது! நீங்கள் உங்கள் குடும்பத்துடனும் வீட்டிலும் பாதுகாப்பாக மீண்டும் இணைந்தீர்கள்.';

  @override
  String get onceki => 'முந்தைய';

  @override
  String get satirAraligi => 'வரி இடைவெளி';

  @override
  String get str0Bolum => '] ?? 0 பிரிவு';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'பொத்தானைக் கிளிக் செய்வதன் மூலம் உங்கள் பயனர்பெயர், சுயசரிதை, சுயவிவரம் மற்றும் அட்டைப் படத்தைப் புதுப்பிக்கலாம்.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'துவக்கப் பிழை: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'வாங்குதல்களை மீட்டெடுக்க முடியவில்லை: $e';
  }

  @override
  String get guncellendi => 'புதுப்பிக்கப்பட்டது';

  @override
  String get ozetBlurb => 'சுருக்கம் / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'இதுவரை செயலில் அல்லது பதிவு செய்யப்பட்ட அறிவிப்புகள் எதுவும் இல்லை';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'கோடெக்ஸ் AI, கதைக் கதாபாத்திரங்களுடன் AI-இயக்கப்படும் அரட்டையைப் பெற உங்களை அனுமதிக்கிறது. AI மாடல் நேரடியாக உங்கள் சாதனத்தில் (Codex AI 2B) வேலை செய்யும், இணையம் தேவையில்லை மற்றும் உங்கள் தரவு உங்கள் சாதனத்தை விட்டு வெளியேறாது. கதை விவரம் பக்கத்திலிருந்து எழுத்து அரட்டையை அணுகலாம்.';

  @override
  String get gencKizEdebiyati => 'இளம் பெண்கள் இலக்கியம்';

  @override
  String get coinbalance => 'நாணய இருப்பு';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'ஆடியோ பிரிவு: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'அனைத்தையும் பார்க்கவும் >';

  @override
  String get bilgiler => 'தகவல்';

  @override
  String get aksam => 'மாலை';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'கடவுச்சொல் மீட்டமைப்பு இணைப்பைப் பெற உங்கள் மின்னஞ்சல் முகவரியை உள்ளிடவும்.';

  @override
  String bolumlerChapterslength(int count) {
    return 'அத்தியாயங்கள் ($count.length)';
  }

  @override
  String get bilinmiyor => 'தெரியவில்லை';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'உங்கள் வாசகர்கள், தொடர்புகள் மற்றும் உங்கள் கதையின் வளர்ச்சி அட்டவணையை ஆராயுங்கள்.';

  @override
  String get kaydirarakHikayeKesfet =>
      'ஸ்வைப் செய்வதன் மூலம் கதைகளைக் கண்டறியவும்';

  @override
  String get dil => 'மொழி *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'ஆடியோ அமைவு பிழை: $e';
  }

  @override
  String get estetikOkumaTemalari => 'அழகியல் வாசிப்பு தீம்கள்';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] அவரது இடுகையில் கருத்துரைத்தார்: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'இலக்கியம் மற்றும் கற்பனையின் டிஜிட்டல் உலகம்';

  @override
  String get vitrinIcerik => 'காட்சி பெட்டி & உள்ளடக்கம்';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'ஆடியோ எபிசோட்: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'மேலாண்மை மெனு';

  @override
  String get ozelKoleksiyonlar => 'சிறப்பு தொகுப்புகள்';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'குறிச்சொல்லைத் தட்டச்சு செய்து உள்ளிடவும்';

  @override
  String badgeResetHatasiE(Object e) {
    return 'பேட்ஜ் மீட்டமைப்பு பிழை: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - புதிய அத்தியாயம்!';
  }

  @override
  String get characterThoughts => 'பாத்திர எண்ணங்கள்';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. அத்தியாயம்';
  }

  @override
  String hataOlustu(String error) {
    return 'பிழை ஏற்பட்டது: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName கலந்துரையாடல் - கோடெக்ஸ்';
  }

  @override
  String get fiyatUsd => 'விலை (\$ USD)';

  @override
  String get gunBatimi => 'சூரிய அஸ்தமனம்';

  @override
  String get netKazanc => 'நிகர வருவாய்';

  @override
  String get onceAnalizEderim => 'நான் முதலில் பகுப்பாய்வு செய்கிறேன்';

  @override
  String get kapiCalma => 'கதவு தட்டும்';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'கதவுகள் அனைத்தும் மூடப்பட்டதும், ஜன்னல்கள் வழியாக நட்சத்திரங்கள் பிரகாசிக்க ஆரம்பித்தன.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'வயது 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'உங்கள் இருப்பைக் கண்காணித்து, உங்கள் கட்டணக் கோரிக்கைகளை நிர்வகிக்கவும்.';

  @override
  String get kapagiDegistir => 'அட்டையை மாற்றவும்';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'ஆப்பிள் உள்நுழைவு பிழை: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'முழு சுயவிவரத்தைச் சேமிப்பதில் பிழை: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [கண்டறிதல்] ProfileCheckWrapper -> AuthScreen திரும்புகிறது';

  @override
  String get abonelereOzelAvantajlar => 'சந்தாதாரர்களுக்கான சிறப்பு நன்மைகள்:';

  @override
  String get cinsiyetDagilimi => 'பால் விநியோகம்';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 கருத்துகள் மற்றும் சுயவிவரத்தில் ஜொலிக்கும் சிறப்பு பாஸ் பேட்ஜ்';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'வீரர் அகற்றும் பிழை: $e';
  }

  @override
  String get youCanCreateReading =>
      'உங்கள் சுயவிவரம் அல்லது ஆய்வுப் பிரிவில் இருந்து வாசிப்புப் பட்டியலை உருவாக்கலாம். பிற பயனர்களுடன் பகிர்ந்து கொள்ள கருப்பொருள் தொகுப்புகளை உருவாக்கவும் (எ.கா.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'எடிட்டர் ஏற்றுவதில் பிழை: $e';
  }

  @override
  String get yazarStudyosu => 'எழுத்தாளர் ஸ்டுடியோ';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'உங்கள் தரவு எவ்வாறு செயலாக்கப்படுகிறது என்பதைப் பற்றி அறிக.';

  @override
  String get yoneticiPaneliCodex => 'நிர்வாக குழு - கோடெக்ஸ்';

  @override
  String get aliciBulunamadi => 'வாங்குபவர் கிடைக்கவில்லை';

  @override
  String get buHikayeyiVeDiger =>
      'இந்தக் கதையையும் மற்ற அத்தியாயங்களையும் படிக்க, உங்கள் கோடெக்ஸ் கணக்கில் உள்நுழையவும்.';

  @override
  String get hikayeSayfasindaki => '👑 கதை பக்கத்தில்';

  @override
  String get epostaniziDogrulayin => 'உங்கள் மின்னஞ்சலைச் சரிபார்க்கவும்';

  @override
  String get yanitAlinamadi => 'பதில் வரவில்லை.';

  @override
  String paylasimHatasiE(Object e) {
    return 'பகிர்வதில் பிழை: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'சந்தா அமைப்புகளை நிர்வகிக்கவும்';

  @override
  String bolumI1(Object i) {
    return 'பிரிவு $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'அரட்டை இயந்திரம் தொடங்குவதில் தோல்வி. பயன்பாட்டை மூடி, திறப்பதன் மூலம் மீண்டும் முயற்சிக்கவும்.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper பிழைத்திருத்தம்: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'கோடெக்ஸ் பிரீமியம் மாதாந்திர சந்தாவுடன் பின்வரும் பலன்களை வழங்குகிறது:\\n\\n• விளம்பரமில்லா அனுபவம்\\n• ஒவ்வொரு மாதமும் 45 கோடெக்ஸ் நாணயங்கள்\\n• உங்கள் சுயவிவரத்தில் சிறப்பு பிரீமியம் பேட்ஜ் மற்றும் கருத்துகள்\\n\\nசந்தா Google Play மூலம் நிர்வகிக்கப்படுகிறது.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado மின்னஞ்சல். சரிபார்ப்பு sua caixa de entrada.';

  @override
  String get francais => 'ஃப்ரென்சாய்ஸ்';

  @override
  String get yetersizCodexCoinBakiyesi =>
      'போதுமான கோடெக்ஸ் நாணய இருப்பு இல்லை.';

  @override
  String get bolumdekiDigerOkurlar => 'பிரிவில் உள்ள மற்ற வாசகர்கள்';

  @override
  String get kategorisiz => 'வகைப்படுத்தப்படாத';

  @override
  String get yasGruplari => 'வயது குழுக்கள்';

  @override
  String get monthlySubscriptionFeeCodex =>
      'மாதாந்திர சந்தா கட்டணம் (கோடெக்ஸ் நாணயம்):';

  @override
  String get isaret => 'அடையாளம்';

  @override
  String get parazitFiltresi => 'இரைச்சல் வடிகட்டி';

  @override
  String paragrafIndex1(int index) {
    return 'பத்தி #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 சமச்சீர் ஓட்டம்';

  @override
  String get okumaEkranindaBirMetin =>
      'வாசிப்புத் திரையில், உரையின் ஒரு பகுதியை நீண்ட நேரம் அழுத்துவதன் மூலம் தேர்ந்தெடுக்கவும்';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'கதை விவரம் பக்கத்தில் உள்ள பதிவிறக்க பொத்தானைக் கிளிக் செய்வதன் மூலம் உங்கள் சாதனத்தில் கதையைச் சேமிக்கலாம். பதிவிறக்கம் செய்யப்பட்ட கதைகளை இணைய இணைப்பு இல்லாமல் படிக்கலாம். லைப்ரரி > பதிவிறக்கங்கள் தாவலில் இருந்து நீங்கள் பதிவிறக்கிய அனைத்து கதைகளையும் அணுகலாம்.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'ஸ்ட்ரீம் பிழையைப் பின்தொடரவும்: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'நான் நிலைமையை பகுப்பாய்வு செய்து ஏன் என்பதை புரிந்து கொள்ள முயற்சிக்கிறேன்';

  @override
  String get ilkYorumuSenYaz => 'முதலில் கருத்து தெரிவிக்கவும்! ✨';

  @override
  String get erisimi => 'அணுகல்';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'அங்கீகார நிலை சரிபார்ப்பு பிழை: $e';
  }

  @override
  String get eBasin => 'அழுத்தவும்.';

  @override
  String get kaydetVeUygula => 'சேமித்து விண்ணப்பிக்கவும்';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount கருத்து';
  }

  @override
  String get biyografiHakkimda => 'சுயசரிதை / என்னைப் பற்றி';

  @override
  String get kararlilikVeGuc => 'உறுதியும் வலிமையும்';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'ஆரம்ப கட்டத்தில் கதையை ஆதரித்து சிறப்பு சலுகைகளைப் பெறுங்கள்!';

  @override
  String get characteranalysis => 'பாத்திர பகுப்பாய்வு';

  @override
  String get edebiEstetikYaziTipleri =>
      'இலக்கிய மற்றும் அழகியல் எழுத்துருக்கள்';

  @override
  String paragraphsidxviews(Object idx) {
    return 'பத்திகள்.$idx.பார்வைகள்';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) நிமிடங்கள் / பயனர்';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 ஸ்பானிஷ் (எஸ்பானோல்)';

  @override
  String get pasif => 'செயலற்ற';

  @override
  String get studyodanCik => 'ஸ்டுடியோவை விட்டு வெளியேறவா?';

  @override
  String get hedefKitleyiSecin => 'இலக்கு பார்வையாளர்களைத் தேர்ந்தெடுக்கவும்';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'நான் எதிர்கொள்கிறேன், நேரடியாகப் பேசுகிறேன்';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.நீள முடிவு)';
  }

  @override
  String get takipEdiliyor => 'பின்பற்றப்படுகிறது';

  @override
  String get premiumAvantajlari => 'பிரீமியம் நன்மைகள்';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'நாம் குறித்த இடங்களைத் தொட்டு உடனடியாக எழுதத் தொடங்கலாம்!';

  @override
  String get isminiSuAnGeri => 'உங்கள் பெயரை இப்போதே திரும்பப் பெறலாம்.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(விருப்பங்கள்) விருப்பங்கள்';
  }

  @override
  String get henuzYeniBirAktivite => 'புதிய செயல்பாடுகள் எதுவும் இல்லை.';

  @override
  String get str3544Yas => '35 - 44 வயது';

  @override
  String get francais1 => '🇫🇷பிரான்சாய்ஸ்';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'உங்கள் அத்தியாயங்களைத் தொடர்ந்து வெளியிடுவதும், உங்கள் வாசகர்களின் கருத்துகளுக்குப் பதிலளிப்பதும் உங்கள் கதையின் கண்டுபிடிப்பு விகிதத்தை 60% அதிகரிக்கிறது.';

  @override
  String get gecersizDugum => 'தவறான முனை!';

  @override
  String get okuyucuSayfasi => 'வாசகர் பக்கம்';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ கேச் அனைத்து பிழையையும் அழிக்கவும்: $e';
  }

  @override
  String get isprofilesetupdone => 'ProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'வகையை மறுபெயரிடவும்';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'சரிபார்ப்பு மின்னஞ்சலை மீண்டும் அனுப்பவும்';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'நாணயக் கடைக்கு அனுப்பப்படும்.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'நிர்வாக குழு கணினி நிர்வாகிகளுக்கு மட்டுமே கிடைக்கும். இந்தப் பக்கத்தை அணுக உங்களுக்கு அனுமதி இல்லை.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'பயனர் இடுகைகளைப் பெறுவதில் பிழை: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 ஆண்டுகளுக்கு முன்பு';
  }

  @override
  String get paragraphindex => 'பத்தி அட்டவணை';

  @override
  String get yeniPaketEkle => 'புதிய தொகுப்பைச் சேர்க்கவும்';

  @override
  String get coin => 'நாணயம்';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'கதைகளின் மிகவும் குறிப்பிடத்தக்க மேற்கோள்கள் மற்றும் ஆடியோ டிரெய்லர்களை ரீல் வடிவத்தில் பார்க்கவும் கேட்கவும்.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName ஒரு புதிய கதையை வெளியிட்டது: $authorName';
  }

  @override
  String get buycoins => 'வாங்க நாணயங்கள்';

  @override
  String get henriFrancais => 'ஹென்றி (பிரான்சாய்ஸ்)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'கணினி மேலாண்மை & கட்டுப்பாட்டு நிலையம்';

  @override
  String get hikayeBulunamadi => 'கதை எதுவும் கிடைக்கவில்லை.';

  @override
  String get italyancaIt => 'இத்தாலியன் (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'வருவாய் உதவிக்குறிப்பு: உங்கள் மாற்று விகிதம் $conversionRate.toStringAsFixed(1)%! நிகர வருமானத்தை ஏறக்குறைய 60% அதிகரிக்க, அத்தியாயத்தின் விலையை 5 முதல் 8 நாணயங்கள் வரை சரிசெய்வதைக் கருத்தில் கொள்ளுங்கள்.';
  }

  @override
  String get karakterAdiYazipEnter =>
      'எழுத்துப் பெயரைத் தட்டச்சு செய்து உள்ளிடவும்';

  @override
  String get arapca => '🇸🇦 அரபு (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return '$price நாணயங்கள் மூலம் அனைத்து அத்தியாயங்களையும் திறக்க விரும்புகிறீர்களா? (20% தள்ளுபடி!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'ரைட்டிங் ஸ்டுடியோ - கோடெக்ஸ்';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'கடவுச்சொல்லை உருவாக்க முடியவில்லை: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice நாணயம் / அத்தியாயம்';
  }

  @override
  String get bildirimlerCodex => 'அறிவிப்புகள் - கோடெக்ஸ்';

  @override
  String get okumaModuTercihi => 'வாசிப்பு முறை விருப்பம்';

  @override
  String get ilkBolumeTiklaVe =>
      'முதல் அத்தியாயத்தைக் கிளிக் செய்து உங்கள் கதையைச் சொல்லத் தொடங்குங்கள்.';

  @override
  String get istatistik => 'புள்ளிவிவரங்கள்';

  @override
  String get suresiDoldu => 'காலாவதியானது';

  @override
  String get epostaGonder => 'மின்னஞ்சல் அனுப்பவும்';

  @override
  String get newProfileFrameUnlocked => 'புதிய சுயவிவர சட்டகம் திறக்கப்பட்டது!';

  @override
  String get coinMagazasiCodex => 'நாணயக் கடை - கோடெக்ஸ்';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.தொகுப்பில் நீளம் சேர்க்கப்பட்டது';
  }

  @override
  String get sistemDuyurusu => 'கணினி அறிவிப்பு';

  @override
  String get hikayeOzeti => 'கதை சுருக்கம்';

  @override
  String get spirituel => 'ஆன்மீகம்';

  @override
  String get herAyHesabinizaOtomatik =>
      'ஒவ்வொரு மாதமும் 45 கோடெக்ஸ் நாணயங்கள் தானாகவே உங்கள் கணக்கில் சேர்க்கப்படும்.';

  @override
  String get henuzCody => 'இன்னும் கோடி';

  @override
  String get sagUstMenudekiCekmece =>
      'மேல் வலது மெனுவில் உள்ள டிராயர் மெனுவிலிருந்து';

  @override
  String get oGeceSokakLambalari =>
      'அன்று இரவு தெருவிளக்குகள் எரியவே இல்லை. ஆனால் இருள் முன்னெப்போதையும் விட கூர்மையாக இருந்தது. எனக்காக என்ன காத்திருக்கிறது என்று தெரியவில்லை...';

  @override
  String get ingilizceEnglish => '🇬🇧 ஆங்கிலம்';

  @override
  String get goToProfileSettings1 =>
      'உங்கள் கணக்கை நிரந்தரமாக நீக்க, சுயவிவரம் > அமைப்புகள் > கணக்கு மேலாண்மை என்பதற்குச் செல்லவும். கடவுச்சொல் சரிபார்ப்பு தேவை. இந்தச் செயலைச் செயல்தவிர்க்க முடியாது மேலும் உங்கள் கதைகள், கருத்துகள் மற்றும் தரவு அனைத்தையும் நிரந்தரமாக நீக்கிவிடும்.';

  @override
  String get birDildeYazinTek =>
      'ஒரு மொழியில் எழுதுங்கள், ஒரே கிளிக்கில் அது தானாகவே அனைத்து மொழிகளிலும் மொழிபெயர்க்கப்படும்.';

  @override
  String get yourPremiumMembershipIs =>
      'உங்கள் பிரீமியம் உறுப்பினர் செயலில் உள்ளது!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [கண்டறிதல்] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'சுயவிவரப் படத்தைத் தேர்ந்தெடுப்பதில் பிழை: $e';
  }

  @override
  String get editorunSeckileri => 'எடிட்டரின் தேர்வுகள்';

  @override
  String get begeniOrani => 'லைக் ரேட்';

  @override
  String get someChaptersInOriginal =>
      'அசல் தொடர் கதைகளில் சில அத்தியாயங்கள் பூட்டப்பட்டிருக்கலாம். நாணயங்களைச் செலவழிப்பதன் மூலம் அவற்றைத் திறக்கலாம். பூட்டிய அத்தியாயத்தைத் தட்டும்போது, ​​தேவையான நாணயத் தொகை காட்டப்படும். நீங்கள் செய்யவில்லை என்றால்';

  @override
  String get kaderiniSec => 'உங்கள் விதியைத் தேர்ந்தெடுங்கள்';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'அறிவிப்பு சேமிப்பு பிழை: $e';
  }

  @override
  String get yazarBulunamadi => 'ஆசிரியர் கிடைக்கவில்லை.';

  @override
  String get diplomatikBirSekildeCozum => 'ராஜதந்திர ரீதியில் தீர்வு காண்பேன்';

  @override
  String userProfileSyncError(Object e) {
    return '❌ பயனர் சுயவிவர ஒத்திசைவு பிழை: $e';
  }

  @override
  String get hizliEmojiEkle => 'விரைவான ஈமோஜியைச் சேர்க்கவும்:';

  @override
  String get latestversion => 'சமீபத்திய பதிப்பு';

  @override
  String get buKanalUygulamaIci =>
      'இந்த சேனல் ஆப்ஸ் சார்ந்த விழிப்பூட்டல்களுக்கானது.';

  @override
  String get kilicDogrudanVeGuclu => 'வாள் - நேரடி மற்றும் சக்திவாய்ந்த';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ பயனர் சுயவிவரத்தை ஏற்றுவதில் பிழை: $e';
  }

  @override
  String get suresiz => 'காலவரையின்றி';

  @override
  String get duyurular => 'அறிவிப்புகள்';

  @override
  String get bilinmeyenYazar => 'அறியப்படாத ஆசிரியர்';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'உங்கள் சுயவிவரப் பக்கம் அல்லது ஆய்வுப் பிரிவில் இருந்து வாசிப்புப் பட்டியலை உருவாக்கலாம். நீங்கள் கருப்பொருள் பட்டியல்களைத் தயாரித்து மற்ற பயனர்களுடன் பகிர்ந்து கொள்ளலாம் (எ.கா.';

  @override
  String get gizliSehir => 'இரகசிய நகரம்';

  @override
  String get toUpdateYourUsername =>
      'உங்கள் பயனர்பெயர், சுயசரிதை, சுயவிவரப் புகைப்படம் மற்றும் அட்டைப் படத்தைப் புதுப்பிக்க.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount நாணயம்';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'மரங்களிலிருந்து வரும் விசித்திரமான சத்தங்கள் உங்களை பயமுறுத்துகின்றன. என்ன செய்வீர்கள்?';

  @override
  String get kesfetCodex => 'டிஸ்கவர் - கோடெக்ஸ்';

  @override
  String get cevriliyor => 'மொழிபெயர்க்கிறது...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned நாணயங்கள்';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'விலை ($currencySym)';
  }

  @override
  String get grossCoins => 'மொத்த நாணயங்கள்';

  @override
  String get linkDeRedefinicoEnviado =>
      'மின்னஞ்சலுக்கான மறுவரையறைக்கான இணைப்பு. சரிபார்ப்பு அல்லது ஸ்பேம்.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'அன்புக்குரியவர்களுடன் அமைதியான வாழ்க்கை';

  @override
  String get immersifKaydirma => 'மூழ்கும் மாற்றம்';

  @override
  String get platformPayi30 => 'இயங்குதளப் பங்கு (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.முதல் தோற்றம்: $l10n';
  }

  @override
  String get issizSahil => 'வெறிச்சோடிய கரை';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 காகிதம்';

  @override
  String get ozetHizliAksiyon => 'சுருக்கம் & விரைவான செயல்';

  @override
  String get profilEkraninizda => 'உங்கள் சுயவிவரத் திரையில்';

  @override
  String get enCokBegeniAlan => 'மிகவும் விரும்பப்பட்ட ஆசிரியர்கள்';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'மொத்த செய்தி';

  @override
  String get ask => '#காதல்';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - நிர்வகி - கோடெக்ஸ்';
  }

  @override
  String get silindi => ']!) (நீக்கப்பட்டது)';

  @override
  String get etkilesim => 'தொடர்பு';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - டிஸ்கவர் - கோடெக்ஸ்';
  }

  @override
  String get matchprofile => 'பொருத்த சுயவிவரம்';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'உங்களிடம் வெளியிடப்பட்ட கதை இல்லை. கோடியும் சுதந்திரமாக';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'பொத்தானைப் பயன்படுத்தி நீங்கள் விரும்பும் எந்த ஆசிரியரையும் அழைக்கலாம்.';

  @override
  String get platformOzeti => 'பிளாட்ஃபார்ம் சுருக்கம்';

  @override
  String get sessizOkumaOdasiSilent =>
      'அமைதியான வாசிப்பு அறை (சைலண்ட் லவுஞ்ச்)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'வணக்கம், நான் $characterName. இது என் குரல்.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'சுயவிவரம் > அமைப்புகள் > மொழி பிரிவில் துருக்கி, ஆங்கிலம் அல்லது பிற ஆதரிக்கப்படும் மொழிகளுக்கு இடையே பயன்பாட்டு மொழியை மாற்றலாம்.';

  @override
  String get kesifAkisi => 'டிஸ்கவரி ஸ்ட்ரீம்';

  @override
  String get str14GunlukOkumaGrafigi => '14 நாள் வாசிப்பு விளக்கப்படம்';

  @override
  String get marsGunlukleri => 'செவ்வாய் நாளாகமம்';

  @override
  String get ruscaRu => 'ரஷ்யன் (RU)';

  @override
  String get str2534Yas => '25 - 34 ஆண்டுகள்';

  @override
  String get sikSorulanSorular => 'அடிக்கடி கேட்கப்படும் கேள்விகள்';

  @override
  String get sicakKumlarVeUcsuz =>
      'சூடான மணல் மற்றும் முடிவில்லா கடல் ... அடிவானத்தில் ஒரு நிழல் உள்ளது.';

  @override
  String get toplamOkunma => 'மொத்த வாசிப்புகள்';

  @override
  String genderprofiledata(Object profileData) {
    return '- பாலினம்=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'ஆசிரியருக்கு குழுசேர, தயவுசெய்து கோடெக்ஸ் மொபைல் பயன்பாட்டின் மூலம் குழுசேரவும்.';

  @override
  String get tiktokKullaniciAdi => 'TikTok பயனர்பெயர்';

  @override
  String get kapali => 'மூடப்பட்டது';

  @override
  String get kapakResmiIcin169 =>
      'அட்டைப் படத்திற்கு, 16:9 விகிதத்தில் (அகலத்திரை) (எ.கா: 1920x1080px) உயர் தெளிவுத்திறன் கொண்ட படத்தைத் தேர்ந்தெடுக்க பரிந்துரைக்கப்படுகிறது.';

  @override
  String get emelKadin => 'எமல் (பெண்)';

  @override
  String get esyazar => 'இணை ஆசிரியர்';

  @override
  String get profilepic => 'சுயவிவரப் படம்';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen இல் பயனர் கவுண்டரைப் புதுப்பிக்க முடியவில்லை: $e';
  }

  @override
  String get onYourProfileScreen => 'உங்கள் சுயவிவரத் திரையில், தட்டவும்';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'ஸ்ட்ரீமிங் பரிந்துரை: %$completionRate வாசகர்கள் புத்தகத்தை இறுதிவரை படிக்கிறார்கள். முதல் அத்தியாயங்களில் கிளிஃப்ஹேங்கர் (ஆர்வம் உறுப்பு) விகிதங்களை நீங்கள் பலப்படுத்தலாம்.';
  }

  @override
  String get yeniEklenenler => 'புதிதாக சேர்க்கப்பட்டது';

  @override
  String get insiraSeuEmailPara =>
      'Receber um link de redefinição க்கான Insira seu மின்னஞ்சல்.';

  @override
  String get authorsCanConvertA =>
      'ஆசிரியர்கள் தங்கள் பூட்டப்பட்ட அத்தியாயங்களிலிருந்து நாணய வருவாயின் ஒரு பங்கை உண்மையான பணமாக மாற்றலாம். உங்கள் Wallet திரையில், உங்கள் மொத்த வருவாய், வரி விலக்குகள் மற்றும் நிகர வருவாய் ஆகியவற்றைக் காணலாம். குறைந்தபட்ச வரம்பை அடைந்ததும், திரும்பப் பெறுவதற்கான கோரிக்கையைச் சமர்ப்பிக்கலாம்.';

  @override
  String get enCokYorumAlan => 'அதிக கருத்துகளைக் கொண்ட ஆசிரியர்கள்';

  @override
  String get abonelik => 'சந்தா';

  @override
  String get tekrarGonderSecondss => 'மீண்டும் அனுப்பு (வினாடிகள்)';

  @override
  String get appleAppStoreGuvenli =>
      'ஆப்பிள் ஆப் ஸ்டோர் பாதுகாப்பான கட்டணம் (ஸ்டோர்கிட்)';

  @override
  String get cince => '🇨🇳 சீனம் (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'வாழ்த்துகள்! நீங்கள் $widget.storyTitle இன் அதிகாரப்பூர்வ ஏஞ்சல் முதலீட்டாளராகிவிட்டீர்கள்!';
  }

  @override
  String get okumakIcinGirisYapin => 'படிக்க உள்நுழைக';

  @override
  String get yayindanAl => 'மீட்டெடுக்கவும்';

  @override
  String get oglu => 'மகன்';

  @override
  String get stratejikOyunlarOynarim =>
      'நான் மூலோபாய விளையாட்டுகளை விளையாடுகிறேன்';

  @override
  String tokenHatasiE(Object e) {
    return 'டோக்கன் பிழை: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'ஒவ்வொரு கதாபாத்திரத்திற்கும் வெவ்வேறு குரலைத் தேர்வு செய்யவும். TTS வாசிப்பின் போது, ​​உரையாடல்கள் தானாக இணைக்கப்பட்ட குரலுடன் வாசிக்கப்படும்.';

  @override
  String get kizi => 'மகள்';

  @override
  String get hazirDegradeTemalari => 'தயாராக கிரேடியன்ட் தீம்கள்';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.நீளம் பத்தி';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'நூலக செயல்பாட்டில் பிழை: $e';
  }

  @override
  String get ayarlarCodex => 'அமைப்புகள் - கோடெக்ஸ்';

  @override
  String get eYukselterekNetGelirinizi =>
      'அதிகரிப்பதன் மூலம் உங்கள் நிகர வருமானத்தை 60% அதிகரிக்கவும்';

  @override
  String get telifSecin => 'பதிப்புரிமையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get anaKategori => 'முக்கிய வகை';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'எடுத்துக்காட்டு: புதிய எபிசோட்களுக்கான 1 வார முன்கூட்டிய அணுகல், கதாபாத்திரத்திற்கு பெயரிடும் உரிமை...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'மாற்று விகிதம் திரும்பப் பெறுவதில் பிழை: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'மேடைப் பிழை (இசை): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: துவக்கம் 15 வினாடிகளுக்குப் பிறகு முடிந்தது';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'விருப்பத்தைப் பயன்படுத்தவும். நீங்கள் தடுத்த பயனர்களை அமைப்புகள் > தடுக்கப்பட்ட பயனர்கள் என்பதில் நிர்வகிக்கலாம்.';

  @override
  String get okunmaOrani => 'வாசிப்பு விகிதம்';

  @override
  String get brutKazanc => 'மொத்த வருவாய்';

  @override
  String get amerikaBirlesikDevletleri => 'அமெரிக்கா';

  @override
  String get kullaniciAdinizi2Haftada =>
      'ஒவ்வொரு 2 வாரங்களுக்கும் உங்கள் பயனர்பெயரை மாற்றலாம். உங்கள் பழைய பெயரை 2 வாரங்களுக்குள் திரும்பப் பெறலாம்.';

  @override
  String get cormorantGaramond => 'கார்மோரண்ட் கேரமண்ட்';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'அறிவிப்பு சேவை பிழை: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'மின்னஞ்சல் வெற்றிகரமாக சரிபார்க்கப்பட்டது!';

  @override
  String get kufur2 => 'சத்தியம் 2';

  @override
  String get telifHakki => 'காப்புரிமை';

  @override
  String get konumSehir => 'இடம் / நகரம்';

  @override
  String get gorselYuklenemedi => 'படத்தை ஏற்ற முடியவில்லை';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'இதுவரை எபிசோடுகள் எதுவும் வெளியிடப்படவில்லை அல்லது பதிவு செய்யப்படவில்லை';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: தேவைகள் தோல்வியடைந்ததா அல்லது காலாவதியாகிவிட்டதா என சரிபார்க்கவும்: $e';
  }

  @override
  String get tartismalarCodex => 'விவாதங்கள் - கோடெக்ஸ்';

  @override
  String get yazarlikAraclari => 'எழுதும் கருவிகள்';

  @override
  String get kapi => 'கதவு';

  @override
  String get birArkadasinSeniHayal =>
      'ஒரு நண்பர் உங்களை ஏமாற்றினார். நீங்கள் என்ன செய்தாலும்?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'வாசகரின் விருப்பத்தைப் பொறுத்து 2 வெவ்வேறு முடிவுகளை எழுதவும்.';

  @override
  String get coinSales => 'நாணயம் மற்றும் விற்பனை';

  @override
  String get ucretsizEser => 'இலவச வேலை';

  @override
  String hataOlustuE1(Object e) {
    return 'பிழை ஏற்பட்டது: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'மீண்டும் சந்திப்போம்! 👋';

  @override
  String get iletisim => 'தொடர்பு கொள்ளவும்';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'புகைப்படப் பதிவேற்றப் பிழை: $e';
  }

  @override
  String get telifHakkiLisansi => 'காப்புரிமை உரிமம்';

  @override
  String get muzikBittiVeDurdu => 'இசை முடிந்து நின்றது.';

  @override
  String get altMenudeki => 'துணைமெனுவில்';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'ஹீரோ_பிரீமியம்_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Zum Zurücksetzen ஒரு மின்னஞ்சலை இணைக்கவும். Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'தெரியாத பயனர்';

  @override
  String get seninleEtkilesimeGecti => 'உங்களுடன் தொடர்பு கொண்டார்';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'தேதி: $formatDate(தரவு[';
  }

  @override
  String get str1317Yas => '13 - 17 ஆண்டுகள்';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'பொத்தானைக் கிளிக் செய்வதன் மூலம் உங்கள் நூலகத்தில் கதையைச் சேர்க்கலாம். உங்கள் நூலகம் இரண்டு பகுதிகளைக் கொண்டுள்ளது: வாசிப்புப் பட்டியல் (நீங்கள் சேமித்த கதைகள்) மற்றும் பதிவிறக்கங்கள் (ஆஃப்லைனில் படிக்க நீங்கள் பதிவிறக்கிய கதைகள்).';

  @override
  String get paraCekmeTalepleri => 'திரும்பப் பெறுதல் கோரிக்கைகள்';

  @override
  String get silver1 => 'வெள்ளி';

  @override
  String get basliksiz => 'பெயரிடப்படாதது';

  @override
  String get enCokBegenilenler => 'மிகவும் பிடித்தது';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'ஸ்டோர் பிழை: $response.பிழை';
  }

  @override
  String get tanitimlar => '🎬 விளம்பரங்கள்';

  @override
  String get ortakYazarAraEkle => 'இணை ஆசிரியர்களைத் தேடி & சேர்';

  @override
  String get yazarlikStudyosu => 'ரைட்டிங் ஸ்டுடியோ';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'இராஜதந்திர ரீதியில் நிலைமையை தீர்க்க முயற்சிப்பேன்.';

  @override
  String get ozelLinkBasligi => 'தனிப்பயன் இணைப்பு தலைப்பு';

  @override
  String get okuyucuReaksiyonlariDuygu => 'வாசகர் எதிர்வினைகள் (உணர்ச்சி)';

  @override
  String profileInitErrorE(Object e) {
    return 'சுயவிவர துவக்க பிழை: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'ஸ்பான்சர்ஷிப் செயல்முறையை முடிக்க முடியவில்லை. போதிய நிதி இல்லாமல் இருக்கலாம்.';

  @override
  String get hikayeyiYayinla => 'கதையை வெளியிடவும்';

  @override
  String durdurmaHatasiE(Object e) {
    return 'நிறுத்தப் பிழை: $e';
  }

  @override
  String get yazarTavsiyesi => 'ஆசிரியர் பரிந்துரை';

  @override
  String get henuzBirOrtakYazar => 'இணை ஆசிரியர்கள் இதுவரை சேர்க்கப்படவில்லை.';

  @override
  String get abonelikAppStoreUzerinden =>
      'ஆப் ஸ்டோர் மூலம் சந்தா நிர்வகிக்கப்படுகிறது. காலாவதி தேதிக்கு குறைந்தபட்சம் 24 மணிநேரத்திற்கு முன் ரத்து செய்யாவிட்டால் அது தானாகவே புதுப்பிக்கப்படும்.';

  @override
  String get maraton => 'மாரத்தான்';

  @override
  String get characterdescription => 'பாத்திர விளக்கம்';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'கதாபாத்திரம் பழைய கோட்டைக்குள் நுழைய வேண்டுமா அல்லது காட்டுக்குள் தப்பிச் செல்ல வேண்டுமா?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'முதல் செய்தியை அனுப்புவதன் மூலம் உரையாடலைத் தொடங்குங்கள்!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'தூங்கும் முன் அதிவேக மர்மம் & திரில்லர் கதைகள்';

  @override
  String get yayinlananHikayeler => 'வெளியிடப்பட்ட கதைகள்';

  @override
  String get newprofileimage => 'புதிய சுயவிவரப் படம்';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'படி $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'விருப்பத்தைப் பயன்படுத்தவும். உங்கள் மேற்கோள் கதை அட்டையுடன் ஸ்டைலான காட்சியாக உருவாக்கப்படும், அதை நீங்கள் சமூக ஊடகங்களில் பகிரலாம்.';

  @override
  String get cokDilliDuyuruSistemi => 'பன்மொழி அறிவிப்பு அமைப்பு';

  @override
  String get okumaDeneyiminiziBirUst =>
      'உங்கள் வாசிப்பு அனுபவத்தை அடுத்த கட்டத்திற்கு கொண்டு செல்லுங்கள்';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories கதை • $stories(பின்தொடர்பவர்கள்) பின்தொடர்பவர்கள்';
  }

  @override
  String get hizliAtlanan => '⚡ விரைவு தவிர்க்கவும்';

  @override
  String get profilCodex => 'சுயவிவரம் - கோடெக்ஸ்';

  @override
  String get estetikOkumaTemalariPastel =>
      'அழகியல் வாசிப்பு தீம்கள் & வெளிர் முறைகள்';

  @override
  String usernameprofiledata(Object profileData) {
    return '- பயனர்பெயர்=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'வேலை விலை அமைப்புகள்';

  @override
  String get askinBinbirTonu => 'அன்பின் ஆயிரம் நிழல்கள்';

  @override
  String get fransizcaFr => 'பிரஞ்சு (FR)';

  @override
  String get kaldir => 'அகற்று';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] ஷோகேஸ்: $lang / 5';
  }

  @override
  String get premiumprovider => 'பிரீமியம் வழங்குபவர்';

  @override
  String get secenekA => 'விருப்பம் ஏ';

  @override
  String get incele => 'மதிப்பாய்வு';

  @override
  String get enviamosUmLinkDe =>
      'என்வியாமோஸ் மின்னஞ்சலுக்கான சரிபார்ப்பு இணைப்பு. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'விவாதங்கள் என்பது சமூக உறுப்பினர்கள் கதைகள் அல்லது பொதுவான தலைப்புகளைப் பற்றி இடுகையிடக்கூடிய ஒரு மன்றப் பகுதியாகும். நீங்கள் இடுகைகளை உருவாக்கலாம், கருத்து தெரிவிக்கலாம், விரும்பலாம் மற்றும் மற்றவர்களின் இடுகைகளில் சேரலாம்.';

  @override
  String get haftaninEnIyileri => 'வாரத்தின் சிறந்தவை';

  @override
  String get acikTema => 'தீம் திறக்கவும்';

  @override
  String get turkiye => 'துருக்கி';

  @override
  String get sesli => 'சத்தமாக';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'நீங்கள் சிக்கியதாக நினைத்தீர்கள், ஆனால் நீங்கள் ஒரு மேம்பட்ட நிலத்தடி நகரத்தில் இருப்பதைக் கண்டீர்கள்.';

  @override
  String get ispremiumonly => 'பிரீமியம் மட்டுமே';

  @override
  String get enAktifAksam => 'மிகவும் செயலில்: மாலை';

  @override
  String get gezinmekIcinYonTuslari => 'வழிசெலுத்த அம்பு விசைகள் / ஸ்பேஸ்பார்';

  @override
  String get narrationBasariylaYuklendi =>
      'விவரிப்பு வெற்றிகரமாக பதிவேற்றப்பட்டது!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'படத்தைத் தேர்ந்தெடுப்பதில் பிழை: $e';
  }

  @override
  String get topluSistemMesaji1 => 'மொத்த சிஸ்டம் செய்தி';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'பத்திகள்.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'டைம் டிராவல்';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'உள்ளமைவு கேட்கும் பிழை: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'குறிப்பான் சேர்க்கப்பட்டது: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [கண்டறிதல்] ProfileCheckWrapper -> Returning Loading Scaffold';

  @override
  String get kullaniciDilDagilimi => '🌐 பயனர் மொழி விநியோகம்';

  @override
  String get hikayeninBirSonrakiBolumunde => 'கதையில் அடுத்து என்ன நடக்கிறது?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'நீங்கள் ஆசிரியர் சந்தா அமைப்பில் சேரலாம் மற்றும் உங்கள் விண்ணப்பத்தை உங்கள் வாசகர்களின் ஆதரவைப் பெறச் சமர்ப்பிக்கலாம். உங்கள் விண்ணப்பம் நிர்வாகிகளால் மதிப்பாய்வு செய்யப்படும்.';

  @override
  String get bagimsizCody => 'சுதந்திர கோடி';

  @override
  String konumHatasiE(Object e) {
    return 'இருப்பிடப் பிழை: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'வெப்ப வரைபடத்திற்கு இதுவரை எந்தப் பகுதியும் வெளியிடப்படவில்லை.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'கடவுச்சொல் மீட்டமைப்பு இணைப்பு மின்னஞ்சலுக்கு அனுப்பப்பட்டது. உங்கள் இன்பாக்ஸ் மற்றும் ஸ்பேம் கோப்புறையைச் சரிபார்க்கவும்.';

  @override
  String get yazmayaDevamEtmekIcin => 'தொடர்ந்து எழுத கிளிக் செய்யவும்';

  @override
  String get yorumunuBegendi => 'உங்கள் கருத்தை விரும்பினேன்.';

  @override
  String get studyoAraclari => 'ஸ்டுடியோ கருவிகள்';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'இருள் வருகிறது, நீங்கள் தயாராக இருக்க வேண்டும்.';

  @override
  String get turkce => '🇹🇷 துருக்கிய';

  @override
  String get yeniKoleksiyonOlustur => 'புதிய தொகுப்பை உருவாக்கவும்';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'வாழ்த்துகள்! தொலைந்து போன புதையலை காட்டில் ஆழமாகக் கண்டுபிடித்து பணக்காரர் ஆனீர்கள்.';

  @override
  String get yazarAbonesi => 'ஆசிரியர் சந்தாதாரர்';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'நீங்கள் தடுக்க விரும்பும் பயனரின் சுயவிவரப் பக்கத்திற்குச் சென்று மெனுவிலிருந்து';

  @override
  String get ozelLinkUrl => 'தனிப்பயன் இணைப்பு URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'நூலக சரிபார்ப்பு பிழை: $e';
  }

  @override
  String get str1Bolum1 => 'பகுதி 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase ஐத் தொடங்குவதில் தோல்வி - அங்கீகாரத்தைத் தவிர்க்கிறது';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] உங்கள் இடுகையை மேற்கோள் காட்டினார்: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'மத்தியஸ்தர் - அனைவரும் மகிழ்ச்சியாக இருக்கட்டும்';

  @override
  String get turkceAhmetemel => 'துருக்கியம் (அஹ்மத்/எமல்)';

  @override
  String get codexKullanimKosullariVe =>
      'கோடெக்ஸ் பயன்பாட்டு விதிமுறைகள் மற்றும் சமூக வழிகாட்டுதல்கள்.';

  @override
  String get coinGelir => 'நாணயம் & வருமானம்';

  @override
  String get devamEtmekIcinRecord => 'தொடர பதிவு.';

  @override
  String get hazirlaniyor => 'தயாராகிறது...';

  @override
  String get moderasyonBasvuru => 'மாடரேஷன் & விண்ணப்பம்';

  @override
  String get codexAiLetsYou =>
      'செயற்கை நுண்ணறிவைப் பயன்படுத்தி கதை கதாபாத்திரங்களுடன் அரட்டை அடிக்க கோடெக்ஸ் AI உங்களை அனுமதிக்கிறது. AI மாடல் (Codex AI 2B) முழுவதுமாக உங்கள் சாதனத்தில் இயங்குகிறது, இணையம் தேவையில்லை, உங்கள் தரவு உங்கள் மொபைலில் இருந்து வெளியேறாது. கதை விவரம் பக்கத்திலிருந்து எழுத்து அரட்டையை அணுகவும்.';

  @override
  String get iniKesfet => 'கண்டறியவும்';

  @override
  String get platformIstatistikleri => 'மேடை புள்ளிவிவரங்கள்';

  @override
  String get charactername => 'பாத்திரப்பெயர்';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'உங்கள் கணக்கை நிரந்தரமாக நீக்கவும். இந்தச் செயலைச் செயல்தவிர்க்க முடியாது.';

  @override
  String get sadeceAbonelerIcin => 'சந்தாதாரர்களுக்கு மட்டும்';

  @override
  String get buyuBilgiGuctur => 'மந்திரம் - அறிவு என்பது சக்தி';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'அசல் தொடர் கதைகளில் சில அத்தியாயங்கள் பூட்டப்பட்டிருக்கலாம். நாணயங்களைச் செலவழிப்பதன் மூலம் இந்தப் பிரிவுகளைத் திறக்கலாம். பூட்டிய பிரிவில் கிளிக் செய்தால், தேவையான அளவு நாணயங்கள் காட்டப்படும். உங்களிடம் போதுமான நிதி இல்லை என்றால், Coin Store ஐப் பார்வையிடவும்\\';

  @override
  String get ilgiAlanlariTurler => 'ஆர்வங்கள் & வகைகள்';

  @override
  String get ozelAbonelikSistemiIle =>
      'சிறப்பு சந்தா அமைப்பு மூலம் வருமானம் ஈட்டத் தொடங்குங்கள்.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — கோடெக்ஸ் மூலம் உருவாக்கப்பட்டது';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'மொத்தம் $sortedEntries.நீளம் வெவ்வேறு மொழி';
  }

  @override
  String get firstappearance => 'முதல் தோற்றம்';

  @override
  String get kalabaliklaraIlhamVerdigini => 'கூட்டத்தை ஊக்குவிக்கிறது';

  @override
  String get toplamOkunma1 => 'மொத்த வாசிப்புகள்';

  @override
  String get secenekEklenmemisYolKesik =>
      'விருப்பங்கள் எதுவும் சேர்க்கப்படவில்லை (டெட் எண்ட்)';

  @override
  String get oGeceSokakLambalari1 =>
      'அன்று இரவு தெருவிளக்குகள் எரியவே இல்லை. ஆனால் இருள் முன்னெப்போதையும் விட கூர்மையாக இருந்தது.';

  @override
  String get ask1 => 'அன்பு';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'உங்கள் கதைக்கு ஒரு அற்புதமான பெயரைக் கொடுங்கள்';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userNameக்கான சிறப்புச் செய்தி';
  }

  @override
  String get henuzBirBolumYok => 'இன்னும் அத்தியாயங்கள் இல்லை';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.அரபு';
  }

  @override
  String get mesajlarCodex => 'செய்திகள் - கோடெக்ஸ்';

  @override
  String get kullaniciAdiHandle => 'பயனர்பெயர் (@கைப்பிடி)';

  @override
  String get appStoreUzerinden => 'ஆப் ஸ்டோர் வழியாக';

  @override
  String get anaKarakterler => 'முக்கிய கதாபாத்திரங்கள்';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.செலவு நாணயம்';
  }

  @override
  String get baslik => 'தலைப்பு *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'அதிக வாக்குகள் பெற்ற விருப்பத்திற்கு ஏற்ப அடுத்த அத்தியாயத்தை எழுதுவார் ஆசிரியர்! ($poll. மொத்த வாக்குகள் பதிவான வாக்குகள்)';
  }

  @override
  String get efektlerUygulaniyor => 'விளைவுகள் பயன்படுத்தப்படுகின்றன...';

  @override
  String get muzikManuelOlarakDurduruldu => 'இசை கைமுறையாக நிறுத்தப்பட்டது.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'வாசகர்களைக் கவரும் வகையில் ஒரு சிறிய விளக்கத்தை எழுதுங்கள். இது உங்கள் கதைக்கான காட்சி உரை...';

  @override
  String get hikayeTaslagaAlindi => 'கதை வரையப்பட்டது';

  @override
  String hataEmessage(Object e) {
    return 'பிழை: $e.செய்தி';
  }

  @override
  String get motorBaslatilamadi => '(இயந்திரம் தொடங்குவதில் தோல்வி)';

  @override
  String get icgudumeGuvenirim => 'நான் என் உள்ளுணர்வை நம்புகிறேன்';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost நாணயம் மூலம் திறக்கவும்';
  }

  @override
  String get kahramaninZihninden => 'ஹீரோவின் மனதில் இருந்து';

  @override
  String get enCokOkunanlar => 'அதிகம் படித்தவை';

  @override
  String get birKullanici => 'ஒரு பயனர்';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'ஆம்! ஆசிரியராக, உங்கள் அத்தியாயங்களில் குரல் குறிப்புகளைச் சேர்க்கலாம். அத்தியாயத்தைப் படிக்கும்போது வாசகர்கள் ஆசிரியரின் குரல் குறிப்பைக் கேட்கலாம். இந்த அம்சம் வாசகர்-எழுத்தாளர் பிணைப்பை வலுப்படுத்துகிறது.';

  @override
  String get fransizcaFrancais => '🇫🇷 பிரஞ்சு (பிரான்சாய்ஸ்)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'கட்டமைப்பு ஏற்றுதல் பிழை: $e';
  }

  @override
  String get populerYazarlar => 'பிரபலமான ஆசிரியர்கள்';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'புதிய புனைகதைகளை எழுதுங்கள், நேரடி அத்தியாயங்கள் மற்றும் உங்கள் வாசகர்களை வளர்த்துக் கொள்ளுங்கள்.';

  @override
  String yorumHatasiE(Object e) {
    return 'கருத்து பிழை: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'உணர்ச்சிமிக்க காதல்கள், மறக்க முடியாத சந்திப்புகள் மற்றும் தீவிர உணர்ச்சிகள்';

  @override
  String get premiumOnly => 'பிரீமியம் மட்டும்';

  @override
  String get seniEnIyiTanimlayan =>
      'எந்த அம்சம் உங்களை சிறப்பாக வரையறுக்கிறது?';

  @override
  String get uyeliginizAktif => 'உங்கள் உறுப்பினர் செயலில் உள்ளது';

  @override
  String get cografiKonum => 'புவியியல் இருப்பிடம்';

  @override
  String get kararNoktasi => 'முடிவு புள்ளி';

  @override
  String get example1WeekEarly =>
      'உதாரணம்: அத்தியாயங்களுக்கான 1 வார முன்கூட்டிய அணுகல், கதாபாத்திரத்திற்கு பெயரிடும் உரிமைகள்...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'செய்தி அனுப்ப அல்லது புதிய உரையாடலைத் தொடங்க இடது பேனலைப் பயன்படுத்தவும்.';

  @override
  String get editorunVitrini => 'எடிட்டர்ஸ் ஷோகேஸ்';

  @override
  String get paylastiginBirSeyiBegendi => 'நீங்கள் பகிர்ந்த ஒன்றை விரும்பினேன்';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'இந்த பயனருடன் நீங்கள் தொடர்பு கொள்ள முடியாது.';

  @override
  String get str0Coin => '] ?? 0 நாணயம்';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count பயனர்கள் (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'உதவிக்கு அழைக்கவும்';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'மந்திர ராஜ்ஜியங்கள், டிராகன்கள் மற்றும் புகழ்பெற்ற பயணங்கள்';

  @override
  String get bolumBitirmeOrani => 'துறை நிறைவு விகிதம்';

  @override
  String get yetersiz => 'போதாது';

  @override
  String get alintiBegeni => 'மேற்கோள் / விருப்பம்';

  @override
  String get sonAktiviteler => 'சமீபத்திய செயல்பாடுகள்';

  @override
  String get codexOrijinal => 'கோடெக்ஸ் அசல்';

  @override
  String get ingiltere => 'இங்கிலாந்து';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'சரிபார்க்கப்பட்ட ஆசிரியர் பேட்ஜைப் பெறுவதன் மூலம் உங்கள் நம்பகத்தன்மையை அதிகரிக்கவும்.';

  @override
  String get gunlukOkuma => 'தினசரி வாசிப்பு';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'பயன்பாட்டிற்கு பயனர்களை ஈர்க்க ஈமோஜிகளுடன் ஈர்க்கும் அறிவிப்புகளை அனுப்பவும்.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'வாசகர்கள் வாக்களிக்கக்கூடிய பகுதியின் முடிவில் வாக்கெடுப்பைச் சேர்க்கவும்.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'உரை பிரித்தெடுத்தல் பிழை: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'வெளியீடு பிழை: $e';
  }

  @override
  String get yasDagilimi => '🎂 வயது விநியோகம்';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'வருமான உதவிக்குறிப்பு: உங்கள் மாற்று விகிதம் $conversionRate.toStringAsFixed(1)%! ஒரு அத்தியாயத்திற்கான நாணயத்தின் விலை: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'பிரீமியம் நிலை சரிபார்ப்பு தோல்வியடைந்தது: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 பால் விநியோகம்';

  @override
  String get birKullanici1 => 'ஒரு பயனர்';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'இதுவரை செய்தி அனுப்பிய வரலாறு இல்லை.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM கேட்பவர் பிழை: $e';
  }

  @override
  String get normalBolumUcreti => 'சாதாரண பிரிவு கட்டணம்';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'கதை விளக்கம் இன்னும் சேர்க்கப்படவில்லை.';

  @override
  String get sesNetlestirme => 'குரல் தெளிவுபடுத்தல்';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'அட்டைப் படத்தைத் தேர்ந்தெடுப்பதில் பிழை: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.நீளம் சேகரிப்பில் சேர்';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.பெயர் அனுப்பப்பட்டது!';
  }

  @override
  String get seviyeAtladin => 'நீங்கள் உயர்ந்துவிட்டீர்கள்! 🎉';

  @override
  String get birGruptaHangiRolu =>
      'ஒரு குழுவில் நீங்கள் என்ன பங்கு வகிக்கிறீர்கள்?';

  @override
  String get finansMagaza => 'நிதி & ஸ்டோர்';

  @override
  String get sagUstMenudekiCekmece1 =>
      'மேல் வலது மெனுவில் உள்ள டிராயர் மெனுவிலிருந்து தீம் டோக்கிள் ஸ்விட்சைப் பயன்படுத்தி நைட் மோட் மற்றும் டே மோடுக்கு இடையே மாறலாம்.';

  @override
  String get enCokTakipciliYazarlar => 'மிகவும் பின்தொடரும் ஆசிரியர்கள்';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(சூழல்)!.பத்தி $AppLocalizations! + 1 - $AppLocalizations.of(சூழல்)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'அவர் தனது பங்கை பரிசளித்தார்!';

  @override
  String get firtinaHerSeyiYok =>
      'புயல் எல்லாவற்றையும் அழித்துவிட்டது. நீங்கள் இப்போது இந்த தீவின் புதிய ஆட்சியாளர் ...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'கோடெக்ஸ் பயன்பாட்டில் இந்த சிறந்த ஊடாடும் கதையைப் படிக்கவும்: $storyTitle';
  }

  @override
  String get akisKayip => 'ஓட்டம் மற்றும் இழப்பு';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'போக்கு பெறுதல் பிழை: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'சுயசரிதை இன்னும் சேர்க்கப்படவில்லை.';

  @override
  String get coinprice => 'நாணய விலை';

  @override
  String get sonYildizGemisi => 'தி லாஸ்ட் ஸ்டார்ஷிப்';

  @override
  String get iyiBirBaslikVe =>
      'ஒரு நல்ல தலைப்பு மற்றும் சுருக்கம் உங்கள் வாசகரை 60% அதிகமாக ஈர்க்கிறது. சுருக்கமாகவும் ஈர்க்கக்கூடியதாகவும் எழுதுங்கள்.';

  @override
  String get profileimg => 'சுயவிவரம்';

  @override
  String get ozgurluk => 'சுதந்திரம்';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'நீங்கள் வெளியேறினால், உங்கள் பதிவு நீக்கப்படும். நீங்கள் உறுதியாக இருக்கிறீர்களா?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'உங்கள் சுயவிவரத்திலும் கருத்துகளிலும் சிறப்பு பிரீமியம் பேட்ஜ் தோன்றும்.';

  @override
  String get isvicre => 'சுவிட்சர்லாந்து';

  @override
  String bolumDocid(Object doc) {
    return 'பிரிவு $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'மிகவும் கருத்து';

  @override
  String get kizilGezegendeYasaminIlk =>
      'சிவப்பு கிரகத்தில் வாழ்க்கையின் முதல் படிகள்.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'அரட்டை உருவாக்கும் பிழை: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'இந்த பிராந்தியத்தைப் பற்றிய விரிவான சரித்திரமோ விளக்கமோ இதுவரை இல்லை.';

  @override
  String get yukle => 'பதிவேற்றவும்';

  @override
  String get efsaneOlarakHatirlananBir =>
      'ஒரு புராணக்கதையாக நினைவுகூரப்பட்ட ஒரு ஹீரோவுடன்';

  @override
  String get hataOlustu1 => 'பிழை ஏற்பட்டது:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'எங்களின் ஆயத்த டெம்ப்ளேட்டைப் பயன்படுத்தி நீங்கள் புதிதாக தொடங்கலாம் அல்லது உங்கள் கதையை நொடிகளில் அமைக்கலாம்.';

  @override
  String get girisYapKayitOl => 'உள்நுழையவும் / பதிவு செய்யவும்';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'முன்புறத்தில் செய்தி பெறப்பட்டது: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'அறையின் பெயரை மாற்றவும்';

  @override
  String get onemliBilgilendirme => '⚠️ முக்கிய தகவல்';

  @override
  String get isimsizDugum => 'பெயரிடப்படாத முனை';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 மாதங்களுக்கு முன்பு';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'உங்கள் கணக்கின் கடவுச்சொல்லைப் பாதுகாப்பாகப் புதுப்பிக்கவும்.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'உங்களிடம் இதுவரை படித்த வரலாறு இல்லை.\\nகதையைப் படிக்கத் தொடங்குங்கள்!';

  @override
  String bolumI11(Object i) {
    return 'பிரிவு $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'அபாயகரமான கைவிடுதல் புள்ளி';

  @override
  String get gizliGucSessizceHallederim =>
      'மறைக்கப்பட்ட சக்தி - நான் அதை அமைதியாக கையாளுகிறேன்';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'நீங்கள் கண்களைத் திறந்தபோது, அறிமுகமில்லாத தீவில் இருப்பதைக் கண்டீர்கள். உங்கள் முன் இரண்டு பாதைகள் உள்ளன...';

  @override
  String hosGeldinUsername(String userName) {
    return 'வரவேற்கிறோம், $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google உள்நுழைவு பிழை: $e';
  }

  @override
  String get cikVeSil => 'வெளியேறி நீக்கு';

  @override
  String get codexIkiAnaHikaye =>
      'கோடெக்ஸ் இரண்டு முக்கிய கதை வடிவங்களை வழங்குகிறது:\\n\\n• சாதாரண கதை: பாரம்பரிய புத்தக பாணியில் அத்தியாயங்களை எழுதுதல்.\\n• அரட்டை கதை: செய்தி வடிவத்தில் கதை சொல்லுதல் (WhatsApp பாணி உரையாடல்).\\n\\nநீங்கள் இரண்டு வடிவங்களிலும் அத்தியாயங்களைச் சேர்க்கலாம், திருத்தலாம் மற்றும் வெளியிடலாம்.';

  @override
  String get codexPremiumMonthlySubscription =>
      'கோடெக்ஸ் பிரீமியம் மாதாந்திர சந்தா வழங்குகிறது:\\n\\n• விளம்பரமில்லா அனுபவம்\\n• ஒவ்வொரு மாதமும் 45 கோடெக்ஸ் நாணயங்கள்\\n• உங்கள் சுயவிவரம் மற்றும் கருத்துகளில் பிரத்தியேக பிரீமியம் பேட்ஜ்\\n\\nசந்தா Google Play மூலம் நிர்வகிக்கப்படுகிறது.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X பயனர்பெயர்';

  @override
  String get bolumSayisi => 'அத்தியாயங்களின் எண்ணிக்கை';

  @override
  String get kitaplikta => 'நூலகத்தில்';

  @override
  String get okurunYapabilecegi2Farkli =>
      'வாசகர் எடுக்கக்கூடிய 2 வெவ்வேறு முடிவுகளை பட்டியலிடுங்கள்.';

  @override
  String get yazarOnaylariMaviTik => 'ஆசிரியர் ஒப்புதல் (ப்ளூ டிக்)';

  @override
  String get yayinlananHikaye => 'வெளியிடப்பட்ட கதை';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'பயன்பாட்டைத் திறக்கும் பயனர்களுக்கு சிறப்பு அறிவிப்பைக் காட்ட மேலே கிளிக் செய்யவும்.';

  @override
  String get yayinlaniyor => 'வெளியிடுகிறது...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price நாணயம்/மாதம்';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'வெவ்வேறு கணக்கு மூலம் உள்நுழையவும் / வெளியேறவும்';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'இந்தச் செய்தி பிளாட்ஃபார்மில் உள்ள அனைத்துப் பயனர்களுக்கும் விதிவிலக்கு இல்லாமல் அனுப்பப்படும். கவனமாக பயன்படுத்தவும்.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'நேரம் ஓடிக்கொண்டிருக்கிறது. உண்மையைக் கண்டுபிடிப்போமா?';

  @override
  String get yazarStudyosu1 => 'எழுத்தாளர் ஸ்டுடியோ';

  @override
  String get secki => 'தேர்வு';

  @override
  String get danismanPlanYaparim => 'ஆலோசகர் - நான் திட்டங்களை உருவாக்குகிறேன்';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'நான் பிரபஞ்சத்தின் கடைசி விளிம்பில் நின்றபோது, திரும்பிப் பார்க்க எதுவும் இல்லை. ஒரு கிசுகிசுப்பு மற்றும் பிரகாசமான நினைவகம்.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'குரல் மெமோ பதிவேற்றப் பிழை: $e';
  }

  @override
  String get herTurluSoruVe => 'ஏதேனும் கேள்விகள் மற்றும் பரிந்துரைகளுக்கு';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'லேசான மழை & லோஃபி ரிதம் அமைதியான அறையில் வாசகர்களுடன் ஒத்திசைகிறது';

  @override
  String get profilCodex1 => '- சுயவிவரம் - கோடெக்ஸ்';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'இசை பின்னணி பிழை: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'அத்தியாயத்தைப் பற்றிய கருத்தை எழுத வாசிப்புத் திரையின் கீழே உள்ள கருத்து ஐகானைத் தட்டவும். குறிப்பிட்ட பிரிவில் நேரடியாக ஒரு இன்லைன் கருத்தை இடுவதற்கு ஒரு பத்தியையும் நீங்கள் தேர்ந்தெடுக்கலாம்.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'நேற்று $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 கண் ஓய்வு (நீல ஒளி வடிகட்டி)';

  @override
  String get podcastTarzi => 'போட்காஸ்ட் பாணி';

  @override
  String get tumHikayeler => 'அனைத்து கதைகள்';

  @override
  String get baslangic => 'தொடங்கு';

  @override
  String get kararAnketiEkle => 'முடிவுக் கணக்கெடுப்பைச் சேர்க்கவும்';

  @override
  String get buttonInTheBottom =>
      'புதிய கதையை உருவாக்க கீழ் மெனுவில் உள்ள பொத்தான். தலைப்பு, அட்டைப் படம், வகை, குறிச்சொற்கள் மற்றும் எழுத்துத் தகவலைச் சேர்க்கவும். பின்னர் இடையே தேர்வு செய்யவும்';

  @override
  String get dileGoreBildirimGonder => 'மொழி மூலம் அறிவிப்பை அனுப்பவும்';

  @override
  String get anaSayfadaVeyaKesfet =>
      'முகப்புப் பக்கத்தில் அல்லது ஆய்வுப் பிரிவில் உள்ள ஒரு கதையைக் கிளிக் செய்யவும். கதை விவரம் பக்கத்தில்';

  @override
  String get oGeceSokakLambalari2 =>
      'அன்று இரவு தெருவிளக்குகள் எரியவே இல்லை. ஆனால் இருள் முன்னெப்போதையும் விட கூர்மையாக இருந்தது.';

  @override
  String get interaktif => 'ஊடாடும்';

  @override
  String get codexYazari => 'கோடெக்ஸ் ஆசிரியர்';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'மேட்ச் சர்வீஸ்: ஸ்வைப்களைப் படிப்பதில் பிழை (விதிகளைச் சரிபார்க்கவும்): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'இந்த ஆசிரியருக்கு குழுசேர்வதன் மூலம், பிரத்தியேக அத்தியாயங்கள், திரைக்குப் பின்னால் உள்ள உள்ளடக்கம் மற்றும் ஆசிரியர் சமூக சலுகைகள் ஆகியவற்றுக்கான அணுகலைப் பெறுவீர்கள்.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss முன்பு';
  }

  @override
  String get comez => 'புதியவர்';

  @override
  String get introduceTuCorreoPara =>
      'tu correo para recibir un enlace de restablecimiento ஐ அறிமுகப்படுத்துங்கள்.';

  @override
  String get dileGoreBildirim => 'மொழி மூலம் அறிவிப்பு';

  @override
  String get topluAlimdaBolumUcreti => 'மொத்தமாக வாங்குவதற்கான பிரிவு கட்டணம்';

  @override
  String get fotograf => 'புகைப்படம்';

  @override
  String get donusumOrani => 'மாற்று விகிதம்';

  @override
  String get kategoriSecin => 'வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get netGelirYazaraKalan => 'நிகர வருமானம் (மீதமானது ஆசிரியருக்கு)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'ஆடியோ விவரிப்புடன் கூடிய அத்தியாயங்களில், பிரீமியம் ஆடியோ பிளேயர் திறக்கிறது. இது கரோக்கி பாணி உரை கண்காணிப்பு, சமநிலைப்படுத்தி, புக்மார்க்கிங், வேகக் கட்டுப்பாடு, தூக்க நேரம் மற்றும் பதிவிறக்கங்கள் போன்ற அம்சங்களை வழங்குகிறது.';

  @override
  String get geceOkumalari => 'இரவு வாசிப்புகள்';

  @override
  String get ahmetYilmaz => 'அஹ்மத் யில்மாஸ்';

  @override
  String get anExclusiveBadgeAppears =>
      'உங்கள் சுயவிவரத்திலும் கருத்துகளிலும் பிரத்யேக பேட்ஜ் தோன்றும்.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'இந்தக் கதை இலவசம். நாணயங்களைப் பெறத் தொடங்க, அமைப்புகளில் விலையிடல் விருப்பங்களை மாற்றவும்.';

  @override
  String get kullaniciDuzeltildi => '] பயனர் சரி செய்யப்பட்டார்.';

  @override
  String get buradaHerSeyGorundugunden =>
      'இங்கே எல்லாம் தோன்றுவதை விட வித்தியாசமாக இருக்கிறது ...';

  @override
  String get genelBakis => 'மேலோட்டம்';

  @override
  String countKisi(int count) {
    return '$count மக்கள்';
  }

  @override
  String hataE1(Object e) {
    return 'பிழை: $e';
  }

  @override
  String get secenekB => 'விருப்பம் பி';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?: சொன்னார்|அவர் கேட்டார்|கத்தினார்|கிசுகிசுத்தார்|சொன்னார்)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] கோடெக்ஸ் நாணயம்';

  @override
  String get codexCoinsAreThe =>
      'கோடெக்ஸ் நாணயங்கள் பயன்பாட்டில் உள்ள மெய்நிகர் நாணயமாகும். நீங்கள் அவற்றைப் பெறலாம்:\\n\\n• தினசரி உள்நுழைவு\\n• கதைகளைப் படித்தல்\\n• வெளியேறுதல்\\n• சாதனை பேட்ஜ்களை சம்பாதித்தல்\\n• லீடர்போர்டில் உயர் தரவரிசை\\n\\nநீங்கள் Google Play வழியாக Coin Store இலிருந்து நாணயங்களையும் வாங்கலாம்.';

  @override
  String get yonetDuzenle => 'நிர்வகி & திருத்து';

  @override
  String get sonSoruSeninHikyen =>
      'கடைசி கேள்வி: உங்கள் கதையை எப்படி முடிக்க வேண்டும்?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'பட்டனை அழுத்தி படிக்க ஆரம்பிக்கலாம். வாசிப்புத் திரையில் உரை அளவு, எழுத்துரு, வரி இடைவெளி மற்றும் வாசிப்பு தீம் (ஒளி, இருண்ட, செபியா, காகிதம்) ஆகியவற்றை நீங்கள் மாற்றலாம்.';

  @override
  String get tamamlandi1 => 'நிறைவு';

  @override
  String get takipciler => 'பின்பற்றுபவர்கள்';

  @override
  String get dugum => 'முனை';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'உங்களின் சொந்தக் கதையை எழுதவும், சமூகத்துடன் விவாதிக்கவும் மேலும் பலவற்றைச் செய்யவும் எங்களுடன் சேருங்கள்.';

  @override
  String get premiumEserinizBulunmuyor => 'உங்களுக்கு பிரீமியம் வேலை இல்லை';

  @override
  String get huzun => '#துக்கம்';

  @override
  String get buyukSavaslarVeZaferler => 'பெரிய போர்கள் மற்றும் வெற்றிகள்';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [கண்டறிதல்] ProfileCheckWrapper -> Returning CompleteProfileScreen';

  @override
  String get takipEt => 'பின்பற்றவும்';

  @override
  String get noPremiumStoriesYet => 'இன்னும் பிரீமியம் கதைகள் இல்லை';

  @override
  String get turkceTr => 'துருக்கியம் (TR)';

  @override
  String get islemler => 'பரிவர்த்தனைகள்';

  @override
  String get dengeliOkuma => 'சமச்சீர் வாசிப்பு';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'கடந்த கால நிழல்கள் நம்மை பின் தொடர்கின்றன...';

  @override
  String get ortKalmaSuresi => 'சராசரி தங்கியிருக்கும் காலம்';

  @override
  String get kufur1 => 'சத்தியம்1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'பிரிவு: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'அவரை ஆதரிப்பதன் மூலம் சிறந்த கதைகளை உருவாக்கவும் புதிய உலகங்களை உருவாக்கவும் இந்த ஆசிரியருக்கு உதவுங்கள்! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'உங்களுடைய வெளியிடப்பட்ட கதையுடன் உங்களுடையதை இணைக்கவும்.';

  @override
  String get aktifKullanicilarGorecek => 'செயலில் (பயனர்கள் பார்ப்பார்கள்)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return 'இந்தப் பிரிவில் $activeReaders படிக்கிறது';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - டிஸ்கவர் - கோடெக்ஸ்';
  }

  @override
  String get butonunaTiklayin => 'பொத்தானை கிளிக் செய்யவும்.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'உன்னிடம் ஒரு பெரிய ரகசியம் சொல்ல வேண்டும்... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount மக்கள் தற்போது இந்தக் கதையை உங்களுடன் படிக்கிறார்கள்';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - விவாதங்கள் - கோடெக்ஸ்';
  }

  @override
  String get channelNameOnProfile => 'சுயவிவரத்தில் சேனல் பெயர்';

  @override
  String initialMessageHatasiE(Object e) {
    return 'ஆரம்ப செய்தி பிழை: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'நாளின் ஆக்டிவ் ரீடிங் ஹவர்ஸ்';

  @override
  String get profilimCodex => 'எனது சுயவிவரம் - கோடெக்ஸ்';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'கிளிக் செய்வதன் மூலம், நீங்கள் படித்த அனைத்து கதைகள், நீங்கள் விட்டுச் சென்ற கடைசி அத்தியாயம் மற்றும் உங்கள் வாசிப்பு நேரம் ஆகியவற்றைக் காணலாம்.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [கண்டறிதல்] ProfileCheckWrapper -> MainScreen திரும்புகிறது!';

  @override
  String get bunuOkuyanlarSunuDa => 'இதைப் படிப்பவர்கள் இதையும் படியுங்கள்';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'பயனர்கள் பயன்பாடு அல்லது இணையதளத்தைத் திறக்கும் போது தோன்றும் அறிவிப்புகளை நிர்வகிக்கவும், அவற்றின் கால அளவு மற்றும் விகிதங்களைப் பார்க்கவும்/கிளிக் செய்யவும்.';

  @override
  String get banaGercektenGuveniyorMusun =>
      'நீங்கள் உண்மையில் என்னை நம்புகிறீர்களா?';

  @override
  String get yazaski => 'சம்மர் லவ்';

  @override
  String get kagit1 => 'காகிதம்';

  @override
  String get chaptersWithAudioNarration =>
      'ஆடியோ விவரிப்புடன் கூடிய அத்தியாயங்கள், கரோக்கி-பாணியில் உரை கண்காணிப்பு, சமநிலைப்படுத்தி, புக்மார்க்கிங், வேகக் கட்டுப்பாடு, ஸ்லீப் டைமர் மற்றும் பதிவிறக்க விருப்பங்களைக் கொண்ட பிரீமியம் ஆடியோ பிளேயரைத் திறக்கும்.';

  @override
  String get isimsizEser => 'பெயரிடப்படாத வேலை';

  @override
  String get henuzHikayeBulunamadi => 'இதுவரை கதைகள் எதுவும் கிடைக்கவில்லை';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - ஆய்வு - கோடெக்ஸ்';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'கண்களை மூடும்போது நீங்கள் கேட்கும் சத்தம் உண்மையில் கடந்த காலத்தின் அமைதியான அலறல்.';

  @override
  String get kullaniciYok => 'பயனர்கள் இல்லை!';

  @override
  String get str1824Yas => '18 - 24 ஆண்டுகள்';

  @override
  String get yorumOrani => 'கருத்து விகிதம்';

  @override
  String get isimsizKitap => 'பெயரிடப்படாத புத்தகம்';

  @override
  String get muzikJustaudioIleBaslatildi => 'இசை just_audio உடன் தொடங்கியது.';

  @override
  String get terkNoktasi => '🔴 கைவிடல் புள்ளி';

  @override
  String get italya => 'இத்தாலி';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount நாணயங்கள்';
  }

  @override
  String get sistemYapilandirma => 'சிஸ்டம் & கன்ஃபிகரேஷன்';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inநிமிடங்களுக்கு முன்பு';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'உங்கள் ஓய்வு நேரத்தில் என்ன செய்வீர்கள்?';

  @override
  String get ara => 'தேடு...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours மணிநேரத்திற்கு முன்பு';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned நாணயங்கள்';
  }

  @override
  String get acilisPopupDuyurulari => 'பாப்-அப் அறிவிப்புகளைத் திறக்கிறது';

  @override
  String get zorBirKararVermek =>
      'நீங்கள் கடினமான முடிவை எடுக்க வேண்டும். நீங்கள் என்ன செய்தாலும்?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] நீங்கள் பகிர்ந்த ஒன்றை விரும்பினேன்.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'அவர் கோட்டையின் ரகசியக் கதவைத் திறக்கட்டும்';

  @override
  String get sistemMesaji => 'கணினி செய்தி';

  @override
  String get codex => 'கோடெக்ஸ் ✨';

  @override
  String get hedefDil => 'இலக்கு மொழி';

  @override
  String get ozet => 'சுருக்கம்';

  @override
  String get satislar => 'விற்பனை';

  @override
  String get odemeler => 'கொடுப்பனவுகள்';

  @override
  String get magaza => 'ஸ்டோர்';

  @override
  String get belirtmekIstemiyorum => 'வேண்டாம் என்று விரும்பு';

  @override
  String get sohbetEt => 'அரட்டை';

  @override
  String get begeni => 'பிடிக்கும்';

  @override
  String get yeniYanit => 'புதிய பதில்';

  @override
  String get konumIzniReddedildi => 'இருப்பிட அனுமதி மறுக்கப்பட்டது';

  @override
  String get harikaBirHikayeYaz => 'ஒரு சிறந்த கதையை எழுதுங்கள்!';

  @override
  String get paylas => 'பகிரவும்';

  @override
  String get yolunSonuBelirsiz => 'பாதையின் முடிவு நிச்சயமற்றது...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'சம்பாதித்தல், வாங்குதல் மற்றும் பொறுப்புகள்';

  @override
  String get codexWrapped1 => 'கோடெக்ஸ் சுற்றப்பட்டது';

  @override
  String get memberAddedSuccessfully => 'உறுப்பினர் சேர்க்கப்பட்டது!';

  @override
  String get addMember => 'உறுப்பினரைச் சேர்க்கவும்';

  @override
  String get searchByUsername => 'பயனர் பெயர் மூலம் தேடு...';

  @override
  String get shareChannel => 'சேனலைப் பகிரவும்';

  @override
  String get addMembers1 => 'உறுப்பினர்களைச் சேர்க்கவும்';

  @override
  String get editChannel1 => 'சேனலைத் திருத்தவும்';

  @override
  String get deleteChannel => 'சேனலை நீக்கு';

  @override
  String get thisActionCannotBeUndone =>
      'இந்தச் செயலைச் செயல்தவிர்க்க முடியாது';

  @override
  String get deleteChannel1 => 'சேனலை நீக்கவா?';

  @override
  String get leaveChannel => 'சேனலை விட்டு வெளியேறு';

  @override
  String get youWillNoLongerReceiveMessages =>
      'நீங்கள் இனி செய்திகளைப் பெற மாட்டீர்கள்';

  @override
  String get leaveChannel1 => 'சேனலை விட்டு வெளியேறவா?';

  @override
  String get inviteOthersToJoin => 'சேர மற்றவர்களை அழைக்கவும்';

  @override
  String get channelId => 'சேனல் ஐடி';

  @override
  String get channelIdCopiedToClipboard =>
      'சேனல் ஐடி கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get channelOwner => 'சேனல் உரிமையாளர்';

  @override
  String get roomManagement => 'அறை மேலாண்மை';

  @override
  String get changePassword1 => 'கடவுச்சொல்லை மாற்றவும்';

  @override
  String get detayPaneli => 'விவரக் குழு';

  @override
  String get dilLanguage => 'மொழி';

  @override
  String get hedefDil1 => 'ஹெடெஃப் தில்:';

  @override
  String get sistemiOnar => 'பழுதுபார்க்கும் அமைப்பு';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'வாசகர்களைக் கவரும் வகையில் ஒரு அற்புதமான வாக்கியம் அல்லது மேற்கோளை எழுதுங்கள்.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'நீங்கள் ஒரு சிறிய வசனம் அல்லது சூழலைச் சேர்க்கலாம்.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'தனிப்பயன் பின்னணி புகைப்படத்தைப் பதிவேற்றவும் அல்லது வண்ண சாய்வுகளைத் தனிப்பயனாக்கவும்.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'உங்கள் கதைக்கு ஒரு அற்புதமான பெயரைக் கொடுங்கள்';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'இந்தக் கதையின் காப்புரிமை எனக்குச் சொந்தமானது.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'இந்தக் கதையில் வயது வந்தோருக்கான உள்ளடக்கம் உள்ளது.';

  @override
  String get codexOriginals1 => 'கோடெக்ஸ் அசல்';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'சமூகத்தால் அதிகம் படிக்கப்பட்ட மற்றும் விவாதிக்கப்பட்ட கதைகள்';

  @override
  String get enCokOkunan10Hikaye => 'அதிகம் படிக்கப்பட்ட முதல் 10 கதைகள்';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'மேஜிக், சாகசம், பள்ளி மற்றும் அதிவேக பிரபஞ்சங்கள்';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'உயர் தரமதிப்பீடு, மறைக்கப்பட்ட ரத்தினங்கள் கண்டுபிடிக்க காத்திருக்கின்றன';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'உங்கள் கணக்கு பாதுகாப்பு மற்றும் பயனர் விருப்பங்களை நிர்வகிக்கவும்.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'உங்கள் படைப்புகளிலிருந்து சம்பாதிக்கவும், உங்கள் ஆசிரியர் நிலையை மேம்படுத்தவும் மற்றும் நிகழ்வுகளில் சேரவும்.';

  @override
  String get toplulukEtkinlikler => 'சமூகம் & நிகழ்வுகள்';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'இயங்குதள விதிகள், பயன்பாட்டு விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கைகள்.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'கணினி மேலாண்மை, கட்டுப்பாடு, நிதி மற்றும் காட்சிப்படுத்தல் கருவிகளை அணுகவும்.';

  @override
  String get kutuphane => 'நூலகம்';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'ஒரு நாவல் அல்லது கதை புனைகதை உருவாக்கவும்';

  @override
  String get bolumHediyesi => '🎁 போல்ம் ஹெடியேசி!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'இந்த சேனல் ஆப்ஸ் சார்ந்த விழிப்பூட்டல்களுக்கானது.';

  @override
  String get codexPremium1 => 'கோடெக்ஸ் பிரீமியம்';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'சாதன மொழியின் அடிப்படையில் ஈமோஜி அறிவிப்புகளை அனுப்புகிறது.';

  @override
  String get addPeopleToRoom => 'அறைக்கு நபர்களைச் சேர்க்கவும்';

  @override
  String get searchMembers1 => 'உறுப்பினர்களைத் தேடுங்கள்';

  @override
  String get noAccessibleMembersFound => 'அணுகக்கூடிய உறுப்பினர்கள் இல்லை.';

  @override
  String get roomName => 'அறையின் பெயர்';

  @override
  String get categoryName => 'வகை பெயர்';

  @override
  String get voiceRoomFree => 'குரல் அறை (இலவசம்)';

  @override
  String get imageUrlOptional => 'பட URL (விரும்பினால்)';

  @override
  String get perdePitch => 'பிட்ச்';

  @override
  String get syncStats => 'புள்ளிவிவரங்களை ஒத்திசைக்கவும்';

  @override
  String get shareToChannel => 'சேனலில் பகிரவும்';

  @override
  String commentCountYorum(int count) {
    return '$count கருத்துகள்';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories கதைகள் • $stories பின்தொடர்பவர்கள்';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — கோடெக்ஸ் மூலம் உருவாக்கப்பட்டது';
  }

  @override
  String priceCoinAy(String price) {
    return '$price நாணயங்கள்/மாதம்';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes நிமிடம்';
  }

  @override
  String wordCountKelime(int count) {
    return '$count வார்த்தைகள்';
  }

  @override
  String durumStatus(String status) {
    return 'நிலை: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'லோகோ அளவு: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'தேதி: $date';
  }

  @override
  String get etiketYazipEnterBasin =>
      'குறிச்சொல்லைத் தட்டச்சு செய்து Enter ஐ அழுத்தவும்';

  @override
  String get karakterAdiYazipEnterBasin =>
      'எழுத்துப் பெயரைத் தட்டச்சு செய்து Enter ஐ அழுத்தவும்';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'நீங்கள் கோடெக்ஸில் மட்டுமே படிக்கக்கூடிய பிரத்யேக தொடர்';

  @override
  String codexWrappedYear(String year) {
    return 'கோடெக்ஸ் மூடப்பட்டிருக்கும் $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 கோடெக்ஸ் மூடப்பட்டிருக்கும் $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'குறிப்பான் $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'நான் $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ சிஸ்டம் பழுது: $result';
  }

  @override
  String get varsayilan => 'இயல்புநிலை';

  @override
  String get ornBolum4tenDiyalog =>
      'எ.கா., அத்தியாயம் 4ல் இருந்து ஒரு மறக்க முடியாத உரையாடல்...';

  @override
  String get profilFotografiSubtitle =>
      'உங்கள் கதைகளிலும் கருத்துகளிலும் தோன்றும் வட்ட அவதாரம்.';

  @override
  String get kapakFotografiSubtitle =>
      'உங்கள் சுயவிவரத்தின் மேலே தோன்றும் பரந்த காட்சி. பரிந்துரைக்கப்படுகிறது: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName உங்களுக்கு \"$senderName\" அத்தியாயத்தை பரிசளித்தது!';
  }

  @override
  String get birOkur => 'ஒரு வாசகர்';

  @override
  String get codysStudyo => 'கோடிஸ் ஸ்டுடியோ';

  @override
  String get yeniCodysTeaserOlustur => 'புதிய கோடியின் டீசரை உருவாக்கவும்';

  @override
  String get codysYayinla => 'கோடியை வெளியிடுங்கள்';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'எக்ஸ்ப்ளோரில் கோடியின் டீசரை வெளியிடவும்';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. கதை இணைப்பு (விரும்பினால்)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'உங்கள் கோடியின் டீசரை நீங்கள் வெளியிட்ட கதைகளில் ஒன்றோடு இணைக்கவும்.';

  @override
  String get alintiTeaserMetni => '2. மேற்கோள் & டீஸர் உரை';

  @override
  String get yazarNotuAciklama =>
      '3. ஆசிரியர் குறிப்பு / விளக்கம் (விரும்பினால்)';

  @override
  String get gorselDegradeTasarimi => '4. காட்சி & சாய்வு வடிவமைப்பு';

  @override
  String get bagimsizCodys => 'சுதந்திர கோடிகள்';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'உங்களிடம் வெளியிடப்பட்ட கதைகள் எதுவும் இல்லை. நீங்கள் சுதந்திரமாக கோடியை வெளியிடலாம்.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'ஒரு கோடியைப் பகிர நீங்கள் உள்நுழைய வேண்டும்.';

  @override
  String get codysBasariylaYayinlandi => 'கோடி வெற்றிகரமாக வெளியிடப்பட்டது! 🎉';

  @override
  String get codysOlusturCodex => 'கோடியை உருவாக்கவும் - கோடெக்ஸ்';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return '\"$title\" முனையை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" நீக்கப்பட்டது.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'கோடெக்ஸ் பயன்பாட்டில் இந்த அற்புதமான ஊடாடும் கதையைப் படிக்கவும்: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'வாசகர்களை கவரும் வகையில் ஒரு சிறிய விளக்கத்தை எழுதுங்கள். இது உங்கள் கதைக்கான காட்சி உரை...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'கடவுச்சொல்லை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get buradanBaslaUst => '1. இங்கே தொடங்கவும்';

  @override
  String get hikayeSonuUst => 'கதை முடிவு';

  @override
  String get kararNoktasiUst => 'முடிவு புள்ளி';

  @override
  String get son => 'முடிவு';

  @override
  String get eksik => 'காணவில்லை';

  @override
  String get baslikZorunlu => 'தலைப்பு *';

  @override
  String get kategoriZorunlu => 'வகை *';

  @override
  String get dilZorunlu => 'மொழி *';

  @override
  String get hedefKitle => 'இலக்கு பார்வையாளர்கள்';

  @override
  String get kapakResmiUst => 'அட்டைப் படம்';

  @override
  String get orijinal => 'அசல்';

  @override
  String get isimsizHikaye => 'பெயரிடப்படாத கதை';

  @override
  String get azOnce => 'இப்போதுதான்';

  @override
  String get begen => 'பிடிக்கும்';

  @override
  String get yorum => 'கருத்து';

  @override
  String get hediye => 'பரிசு';

  @override
  String get geri => 'மீண்டும்';

  @override
  String get yetiskin => 'முதிர்ச்சியடைந்தது';

  @override
  String get karakterler => 'பாத்திரங்கள்';

  @override
  String get evet => 'ஆம்';

  @override
  String get hayir => 'இல்லை';

  @override
  String get genel => 'பொது';

  @override
  String get detaylar => 'விவரங்கள்';

  @override
  String get ayarlar => 'அமைப்புகள்';

  @override
  String get yeniHikayeOlustur => 'புதிய கதையை உருவாக்கவும்';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'உங்கள் கதையின் அடிப்படை தகவலை வரையறுக்கவும்';

  @override
  String get anonim => 'அநாமதேய';

  @override
  String get bolumlerUpper => 'அத்தியாயங்கள்';

  @override
  String get yazarUpper => 'ஆசிரியர்';

  @override
  String get yorumlarUpper => 'கருத்துகள்';

  @override
  String get duetBadge => 'டூயட்';

  @override
  String get interaktifUpper => 'ஊடாடும்';

  @override
  String get goruntulenmeStat => 'காட்சிகள்';

  @override
  String get begeniStat => 'விரும்புகிறது';

  @override
  String get yorumStat => 'கருத்துகள்';

  @override
  String get kelimeStat => 'வார்த்தைகள்';

  @override
  String get okumaStat => 'படிக்கும் நேரம்';

  @override
  String get yayinTarihiLabel => 'வெளியிடப்பட்ட தேதி';

  @override
  String get durumLabel => 'நிலை';

  @override
  String get dilLabel => 'மொழி';

  @override
  String get telifLabel => 'காப்புரிமை';

  @override
  String get hedefKitleLabel => 'இலக்கு பார்வையாளர்கள்';

  @override
  String get kelimeSuffix => 'வார்த்தைகள்';

  @override
  String get dakikaSuffix => 'நிமிடம்';

  @override
  String get saatSuffix => 'ம';

  @override
  String bolumParam(Object number) {
    return 'அத்தியாயம் $number';
  }

  @override
  String get badgeOriginal => 'அசல்';

  @override
  String get readsCountSuffix => 'படிக்கிறார்';

  @override
  String get likesCountSuffix => 'விரும்புகிறது';

  @override
  String get collectionNightReadsTitle => 'இரவு படிக்கிறது';

  @override
  String get collectionNightReadsSubtitle =>
      'தூங்கும் முன் அதிவேக மர்மம் & திரில்லர் கதைகள்';

  @override
  String get collectionEpicWorldsTitle => 'காவிய உலகங்கள்';

  @override
  String get collectionEpicWorldsSubtitle =>
      'மந்திர ராஜ்ஜியங்கள், டிராகன்கள் மற்றும் புகழ்பெற்ற பயணங்கள்';

  @override
  String get collectionHeartbeatTitle => 'இதயத்துடிப்பு';

  @override
  String get collectionHeartbeatSubtitle =>
      'உணர்ச்சிமிக்க காதல்கள், மறக்க முடியாத சந்திப்புகள் மற்றும் தீவிர உணர்ச்சிகள்';

  @override
  String get tagTrailers => '🎬 டிரெய்லர்கள்';

  @override
  String get tagAudio => '🎙️ ஆடியோ';

  @override
  String get tagNewDiscoveries => '✨ புதிய கண்டுபிடிப்புகள்';

  @override
  String get startCodysFeed => 'கோடியின் ஊட்டத்தைத் தொடங்கவும்';

  @override
  String get firstChapter => 'அத்தியாயம் 1';

  @override
  String get untitledBook => 'பெயரிடப்படாத புத்தகம்';

  @override
  String get tagGlobal => 'உலகளாவிய';

  @override
  String get enYeni => 'புதியது';

  @override
  String get sonuc => 'முடிவுகள்';

  @override
  String get aboutUs => 'எங்களைப் பற்றி';

  @override
  String get rules => 'சமூக விதிகள்';

  @override
  String get contact => 'தொடர்பு மற்றும் ஆதரவு';

  @override
  String get legalNotice => 'சட்ட அறிவிப்பு';

  @override
  String get aboutUsTitle => 'கோடெக்ஸ் பற்றி';

  @override
  String get aboutUsContent =>
      'கோடெக்ஸுக்கு வரவேற்கிறோம் - டிஜிட்டல் கதை சொல்லுதலின் எதிர்காலம்\n\n1. நாங்கள் யார்\nகோடெக்ஸ் என்பது உலகம் முழுவதும் உள்ள வாசகர்கள் மற்றும் ஆசிரியர்களுக்காக வடிவமைக்கப்பட்ட அடுத்த தலைமுறை ஊடாடும் கதை வாசிப்பு மற்றும் படைப்பு எழுதும் தளமாகும். இணையம், iOS மற்றும் ஆண்ட்ராய்டில் கிடைக்கும் இடையறாத கிராஸ்-பிளாட்ஃபார்ம் அனுபவத்தில் அதிவேகமான காட்சி வடிவமைப்பு, கிளை அடிப்படையிலான விவரிப்புத் தேர்வு இயக்கவியல், சமூக விவாதங்கள் மற்றும் படைப்பாளியின் பணமாக்குதலைக் கலக்கிறோம்.\n\n2. ஊடாடும் வாசிப்பு அனுபவம்\n- வாசகர் விருப்பத்தேர்வுகள்: முக்கிய சந்திப்பு புள்ளிகளில் கதைக்களத்தை வடிவமைத்து, மாற்று முடிவுகளை ஆராயவும்.\n- கோடி சிறு மேற்கோள்கள்: தனிப்பயன் கிரேடியன்ட் கார்டுகளுடன் வடிவமைக்கப்பட்ட கதையின் தருணங்கள், மேற்கோள்கள் மற்றும் டீஸர்களைக் கண்டறியவும்.\n- ஆடியோ & விவரிப்பு: சிறந்த விவரிப்பு ஆடியோ மற்றும் அதிவேக ஒலிப்பதிவு பின்னணியுடன் கதைகளைக் கேளுங்கள்.\n- நேரலை விவாதங்கள் & இன்-லைன் கருத்துகள்: அத்தியாயத்தின் பத்திகளுக்குள்ளேயே சக வாசகர்களுடன் இணையுங்கள்.\n\n3. எழுத்தாளர்கள் மற்றும் படைப்பாளர்களுக்கு\n- கிரியேட்டர் பணமாக்குதல்: பிரீமியம் அத்தியாய பூட்டுகள், ரீடர் டிப்பிங் மற்றும் பிரத்தியேக ஆசிரியர் சந்தாக்கள் மூலம் உங்கள் கதைகளிலிருந்து வருமானம் ஈட்டவும்.\n- கிரியேட்டர் ஸ்டுடியோ: வரைவு கதைகள், எழுத்துத் தாள்களை நிர்வகிக்கவும், கிளை முனைகளை அமைக்கவும், பகுப்பாய்வுகளை கண்காணிக்கவும் மற்றும் அத்தியாயம் திறக்கும் விலையைத் தனிப்பயனாக்கவும்.\n- சரிபார்க்கப்பட்ட ஆசிரியர் பேட்ஜ்கள்: நற்பெயரைக் கட்டியெழுப்பவும், பிரபலமான விளம்பரப் பலகைகளைக் கண்டறியவும், உங்கள் வங்கிக் கணக்கில் வருவாயை நேரடியாகப் பெறவும்.\n\n4. உலகளாவிய அணுகல்\nகோடெக்ஸ் 60 உலகளாவிய மொழிகளில் உடனடி மொழிபெயர்ப்பு மற்றும் பதிலளிக்கக்கூடிய வலை வடிவமைப்பு, ஒவ்வொரு கண்டத்திலும் உள்ள கதைசொல்லிகள் மற்றும் வாசகர்களை மேம்படுத்துகிறது.\n\nநோக்கம்: ஒவ்வொரு குரலும் தங்கள் கதையைச் சொல்லவும், வாசகர்களுக்கு எல்லையற்ற அதிவேக உலகங்களை வழங்கவும்.';

  @override
  String get communityRulesTitle => 'சமூக வழிகாட்டுதல்கள் & உள்ளடக்க விதிகள்';

  @override
  String get communityRulesContent =>
      'கோடெக்ஸ் சமூக வழிகாட்டுதல்கள் & உள்ளடக்கக் கொள்கைகள்\nகடைசியாக புதுப்பிக்கப்பட்டது: 2026\n\n1. மரியாதை மற்றும் பாதுகாப்பு\nகோடெக்ஸ் என்பது ஆக்கப்பூர்வமான வெளிப்பாட்டிற்கான வரவேற்பு சமூகமாகும். பூஜ்ஜிய சகிப்புத்தன்மையை நாங்கள் பராமரிக்கிறோம்:\n- இனம், இனம், மதம், இயலாமை, பாலினம் அல்லது பாலியல் நோக்குநிலையை இலக்காகக் கொண்ட துன்புறுத்தல், கொடுமைப்படுத்துதல், அச்சுறுத்தல்கள் அல்லது வெறுப்பு பேச்சு.\n- Doxxing, தனிப்பட்ட தனிப்பட்ட விவரங்களைப் பகிர்தல் அல்லது பிற தனிநபர்கள் அல்லது படைப்பாளர்களைப் போல ஆள்மாறாட்டம் செய்தல்.\n\n2. அறிவுசார் சொத்து & அசல் வேலை\n- கோடெக்ஸில் வெளியிடப்பட்ட அசல் கதைகளுக்கான உங்கள் அறிவுசார் சொத்துரிமைகளில் 100% நீங்கள் வைத்திருக்கிறீர்கள்.\n- கருத்துத் திருட்டு, நகலெடுப்பது, வெளிப்படையான அனுமதியின்றி மொழிபெயர்ப்பது அல்லது பதிப்புரிமை பெற்ற படைப்புகளைப் பதிவேற்றுவது கண்டிப்பாகத் தடைசெய்யப்பட்டுள்ளது.\n- பதிப்புரிமை மீறல் நிரந்தர கணக்கு இடைநீக்கம் மற்றும் உள்ளடக்கத்தை அகற்றுவதில் விளைகிறது.\n\n3. முதிர்ந்த & உணர்திறன் உள்ளடக்கம்\n- முதிர்ந்த கருப்பொருள்களைக் கொண்ட கதைகள் (வன்முறை, வெளிப்படையான காதல், உளவியல் த்ரில்லர்கள்) வெளியிடப்பட்டவுடன் 18+ வயது முதிர்ந்த லேபிளுடன் சரியாகக் குறிக்கப்பட வேண்டும்.\n- லேபிளிடப்படாத வெளிப்படையான உள்ளடக்கம் அல்லது சிறார்களுக்கு தீங்கு விளைவிக்கும் உள்ளடக்கம் உடனடியாக நிரந்தரமாக நீக்கப்படும்.\n\n4. நியாயமான பயன்பாடு & சமூக நடத்தை\n- விளம்பர இணைப்புகள் அல்லது பொருத்தமற்ற உள்ளடக்கத்துடன் கருத்துப் பிரிவுகள், விவாதப் பலகைகள் அல்லது வாசிப்புப் பட்டியல்களை ஸ்பேம் செய்ய வேண்டாம்.\n- வாசிப்பு அளவீடுகளைக் கையாளுதல், செயற்கையான வாக்குகளைப் பெருக்குதல் அல்லது கணக்குப் போடுதல் ஆகியவை கண்டிப்பாகத் தடைசெய்யப்பட்டுள்ளன.';

  @override
  String get contactUsTitle => 'தொடர்பு & உதவி மையம்';

  @override
  String get contactUsContent =>
      'உதவி தேவையா அல்லது கேள்விகள் உள்ளதா? உங்களுக்காக நாங்கள் இருக்கிறோம்\n\n1. அதிகாரப்பூர்வ ஆதரவு மின்னஞ்சல்\nதொழில்நுட்ப உதவி, கணக்கு விசாரணைகள், பணம் செலுத்துதல்/வாலட் கேள்விகள் அல்லது பொதுவான கருத்துகளுக்கு:\n- மின்னஞ்சல்: hello@codexstories.com\n- வழக்கமான பதில் நேரம்: 24-48 வணிக மணி நேரத்திற்குள்.\n\n2. ஆசிரியர் மற்றும் சரிபார்ப்பு ஆதரவு\nசரிபார்க்கப்பட்ட பேட்ஜ் நிலை, சந்தா வருவாய் கூட்டாண்மை அல்லது ஒப்பந்த விசாரணைகளுக்கு விண்ணப்பிக்கும் எழுத்தாளராக நீங்கள் இருந்தால்:\n- தலைப்பு வரி முன்னொட்டு: [ஆசிரியர் ஆதரவு] அல்லது [சரிபார்ப்பு கோரிக்கை]\n- hello@codexstories.com க்கு அனுப்பவும்\n\n3. காப்புரிமை & DMCA எடுக்கப்பட்ட அறிவிப்புகள்\nகோடெக்ஸில் உள்ள உள்ளடக்கம் உங்கள் பதிப்புரிமையை மீறுவதாக நீங்கள் நம்பினால், தயவுசெய்து வழங்கவும்:\n- பதிப்புரிமை பெற்ற படைப்பின் அடையாளம்.\n- மீறும் பொருளின் URL/இணைப்பு.\n- உரிமைச் சான்று மற்றும் தொடர்புத் தகவல்.\n- பொருள் [DMCA அறிவிப்பு] உடன் hello@codexstories.com க்கு அனுப்பவும்.\n\n4. சமூகம் & சமூகம்\nஇயங்குதள புதுப்பிப்புகள், எழுதும் போட்டிகள் மற்றும் வாசிப்பு சவால்களுக்கு எங்கள் அதிகாரப்பூர்வ சேனல்களைப் பின்தொடரவும்.';

  @override
  String get legalDisclosureFullContent =>
      'சட்டத் தகவல், பணமாக்குதல் கொள்கை & பொறுப்புத் துறப்பு\nகடைசியாக புதுப்பிக்கப்பட்டது: 2026\n\n1. டிஜிட்டல் நாணயம் பொருளாதாரம்\n- கோடெக்ஸில் வாங்கப்பட்ட நாணயங்கள், பிரீமியம் அத்தியாயங்கள், உதவிக்குறிப்பு ஆசிரியர்கள் மற்றும் பிரத்தியேக உள்ளடக்கத்தை அணுக பிரத்யேகமாகப் பயன்படுத்தப்படும் மெய்நிகர் பயன்பாட்டு பொருட்கள் ஆகும்.\n- மெய்நிகர் நாணயங்கள் ரொக்கத்திற்கு சமமான பணத்தை வைத்திருக்காது மற்றும் தளத்திற்கு வெளியே திரும்பப் பெறவோ அல்லது மாற்றவோ முடியாது.\n\n2. எழுத்தாளர் வருவாய் & திரும்பப் பெறுதல்\n- பூட்டப்பட்ட அத்தியாயங்கள், சந்தாதாரர் பாஸ்கள் மற்றும் உதவிக்குறிப்புகள் மூலம் நாணயங்களை சம்பாதிக்கும் சரிபார்க்கப்பட்ட எழுத்தாளர்கள் ரைட்டர் வாலட் வழியாக ஃபியட் பேஅவுட்களைக் கோரலாம்.\n- செலுத்துதல் கோரிக்கைகள் குறைந்தபட்ச திரும்பப் பெறும் வரம்புகள், நிலையான செயலாக்க சரிபார்ப்பு மற்றும் பிராந்திய வரி விதிமுறைகளுக்கு உட்பட்டது.\n\n3. பிளாட்ஃபார்ம் கட்டணம் & இயக்க செலவுகள்\n- கோடெக்ஸ் சேவையக உள்கட்டமைப்பு, கிளவுட் தரவு சேமிப்பு, கட்டணச் செயலி கமிஷன்கள் மற்றும் தொடர்ச்சியான அம்ச பராமரிப்பு ஆகியவற்றை உள்ளடக்கிய நிலையான இயங்குதளக் கட்டணத்தை வைத்திருக்கிறது.\n\n4. பொறுப்பு மறுப்பு\n- பயனர் உருவாக்கிய கதைகள், கருத்துகள் மற்றும் விவாதங்கள் அனைத்தும் அந்தந்த ஆசிரியர்களின் பார்வைகளை மட்டுமே குறிக்கின்றன.\n- கோடெக்ஸ் சேவை தடையின்றி அல்லது பிழையின்றி இருக்கும் என்று உத்தரவாதம் அளிக்கவில்லை, ஆனால் அதிகபட்ச நம்பகத்தன்மை மற்றும் தரவு ஒருமைப்பாட்டிற்காக பாடுபடுகிறது.';

  @override
  String get webGuestBannerText =>
      'கோடெக்ஸில் கதைகள் மற்றும் அத்தியாயங்களைப் படிக்க உள்நுழையவும்.';

  @override
  String get storyPricingSettings => 'கதை விலை அமைப்புகள்';

  @override
  String get manageStory => 'நிர்வகிக்கவும்';

  @override
  String get notificationsSeoDesc =>
      'கோடெக்ஸ் அறிவிப்புகள் மற்றும் கருத்து மையம்.';

  @override
  String get notificationsSubtitle =>
      'உங்கள் கதைகள், வாசிப்பு தொடர்புகள் மற்றும் சமூக அறிவிப்புகள் மீதான செயல்பாடு';

  @override
  String get markAllReadSuccess =>
      'அனைத்து அறிவிப்புகளும் படித்ததாகக் குறிக்கப்பட்டன.';

  @override
  String get supportAndFeedback => 'ஆதரவு & கருத்து';

  @override
  String get noNotificationsYet => 'இதுவரை எந்த அறிவிப்பும் இல்லை.';

  @override
  String get contactCodexTeam => 'கோடெக்ஸ் குழுவைத் தொடர்பு கொள்ளவும்';

  @override
  String get contactCodexTeamDesc =>
      'உங்கள் கருத்து, அம்ச யோசனைகள் அல்லது தொழில்நுட்ப சிக்கல்களை எங்களுடன் பகிர்ந்து கொள்ளுங்கள்.';

  @override
  String get feedbackSentSuccess =>
      'உங்கள் கருத்து வெற்றிகரமாக அனுப்பப்பட்டது. நன்றி!';

  @override
  String get loginToViewNotifications =>
      'உங்கள் அறிவிப்புகளைப் பார்க்க உள்நுழைக';

  @override
  String get leaderboardSeoDesc =>
      'கோடெக்ஸ் லீடர்போர்டு: சிறந்த தரவரிசை எழுத்தாளர்கள், பிரபலமான படைப்புகள் மற்றும் மிகவும் சுறுசுறுப்பான வாசகர்கள்.';

  @override
  String get leaderboardSubtitle =>
      'சிறந்த தரவரிசை எழுத்தாளர்கள், பிரபலமான படைப்புகள் மற்றும் கோடெக்ஸில் மிகவும் சுறுசுறுப்பான வாசகர்கள்';

  @override
  String get metricReads => 'படிக்கிறார்';

  @override
  String get liste => 'பட்டியல்';

  @override
  String get alinti => 'மேற்கோள்';

  @override
  String get kategorilerVeKanallar => 'வகைகள் மற்றும் சேனல்கள்';

  @override
  String get tartismaBaslatAciklama =>
      'உங்கள் எண்ணங்களை சமூகத்துடன் பகிர்ந்து கொள்ளுங்கள், கேள்விகளைக் கேளுங்கள் அல்லது கோட்பாடுகளைப் பற்றி விவாதிக்கவும்.';

  @override
  String get reklamKoduHtmlScript =>
      'விளம்பரக் குறியீடு (HTML / ஸ்கிரிப்ட் / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'விரைவாக வெளியிட வேண்டும்';

  @override
  String get gundemdekiKonular => 'பிரபலமான தலைப்புகள்';

  @override
  String get ilkTartismayiSenBaslat =>
      'இங்கு இதுவரை தலைப்புகள் எதுவும் திறக்கப்படவில்லை. விவாதத்தைத் தொடங்கும் முதல் நபராக இருங்கள்!';

  @override
  String get etiketEkleHint =>
      'குறிச்சொற்களைச் சேர்க்கவும் (எ.கா. #பேண்டஸி, #எழுத்துகள்)...';

  @override
  String get tartismaIcerigi => 'கலந்துரையாடல் உள்ளடக்கம்';

  @override
  String get hikayeBagla => 'கதையை இணைக்கவும்';

  @override
  String get reklamKoduHint =>
      'உங்கள் <script>...</script> அல்லது <ins class=\'adsbygoogle\'>...</ins> குறியீட்டை இங்கே ஒட்டவும்';

  @override
  String get inceleDetay => 'ஆராயுங்கள்';

  @override
  String get sohbetlerdeAra => 'அரட்டைகளில் தேடு...';

  @override
  String get bannerBaslik => 'பேனர் தலைப்பு';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'இணையதளம் முழுவதும் சொந்த மற்றும் ஸ்கிரிப்ட் விளம்பர இடங்களை இயக்குகிறது.';

  @override
  String get saatOnce => 'மணி நேரம் முன்பு';

  @override
  String get lutfenBirBaslikGirin => 'தலைப்பை உள்ளிடவும்';

  @override
  String get sponsorlu => 'நிதியுதவி';

  @override
  String get sponsorluIcerik => 'ஸ்பான்சர் செய்யப்பட்ட உள்ளடக்கம்';

  @override
  String get gorsel => 'படம்';

  @override
  String get kanallardaAra => 'சேனல்களில் தேடு...';

  @override
  String get sen => 'நீங்கள்';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'விவாதம் வெற்றிகரமாக வெளியிடப்பட்டது!';

  @override
  String get oku => 'படிக்கவும்';

  @override
  String get tartismaIcerikHint =>
      'உங்கள் எண்ணங்கள் என்ன? விவரங்களை இங்கே எழுதுங்கள்...';

  @override
  String get hikayeSec => 'ஒரு கதையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get tartismaBasligiHint =>
      'முக்கிய தலைப்பை சுருக்கமாக ஒரு அழுத்தமான தலைப்பை எழுதுங்கள்...';

  @override
  String get sponsorluIcerikAciklama =>
      'எங்கள் சமூகத்திற்கான பரிந்துரைக்கப்பட்ட பரிந்துரைகள் மற்றும் வெளியீட்டாளர் அறிவிப்புகள்.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'இணைப்பு கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது!';

  @override
  String get haftaninYazarlari => 'வாரத்தின் எழுத்தாளர்கள்';

  @override
  String get egik => 'சாய்வு';

  @override
  String get birHataOlustu => 'பிழை ஏற்பட்டது';

  @override
  String get teoriVeInceleme => 'கோட்பாடு & மதிப்பாய்வு';

  @override
  String get yenile => 'புதுப்பிக்கவும்';

  @override
  String get gorselEkle => 'படத்தைச் சேர்க்கவும்';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'அமைப்புகள் வெற்றிகரமாகச் சேமிக்கப்பட்டன!';

  @override
  String get lutfenBirIcerikGirin => 'விவாத உள்ளடக்கத்தை உள்ளிடவும்';

  @override
  String get yazarlarYukleniyor => 'எழுத்தாளர்களை ஏற்றுகிறது...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'தனிப்பயன் ஸ்பான்சர் / விளம்பர பேனர் அமைப்புகள்';

  @override
  String get sonucBulunamadi => 'முடிவுகள் எதுவும் கிடைக்கவில்லை';

  @override
  String get ornekBannerAciklama =>
      'எ.கா.: எங்களின் புதிய கற்பனைத் தொடரை இப்போது கண்டறியவும்!';

  @override
  String get yeniBirTartismaBaslat => 'புதிய விவாதத்தைத் தொடங்குங்கள்';

  @override
  String get iptal => 'ரத்து செய்';

  @override
  String get dakikaOnce => 'நிமிடங்களுக்கு முன்பு';

  @override
  String get mesajlar => 'செய்திகள்';

  @override
  String get toplulukKurallariKisa =>
      'மரியாதைக்குரிய மொழியைப் பயன்படுத்தவும், ஸ்பாய்லர்களைப் பற்றி எச்சரிக்கவும், பதிப்புரிமையை மதிக்கவும்.';

  @override
  String get ornekBannerBaslik => 'எ.கா.: வாரத்தின் சிறப்புப் புத்தகம்';

  @override
  String get birKanalSecin => 'சேனலைத் தேர்ந்தெடுக்கவும்';

  @override
  String get reklamAyarlariniKaydet => 'விளம்பர அமைப்புகளைச் சேமிக்கவும்';

  @override
  String get bannerHedefBaglanti => 'பேனர் இலக்கு இணைப்பு (URL)';

  @override
  String get kanallar => 'சேனல்கள்';

  @override
  String get reklamlariEtkinlestir => 'விளம்பரங்களை இயக்கு';

  @override
  String get tartismaBasligi => 'விவாத தலைப்பு';

  @override
  String get kalin => 'தடித்த';

  @override
  String get hikayeAraHint => 'கதையின் தலைப்பு அல்லது ஆசிரியரைத் தேடுங்கள்...';

  @override
  String get bagliHikaye => 'இணைக்கப்பட்ட கதை';

  @override
  String get yeniBirSohbetBaslatin =>
      'வாசகர் அல்லது எழுத்தாளருடன் அரட்டையடிக்க புதிய செய்தி பொத்தானைத் தேடவும் அல்லது பயன்படுத்தவும்.';

  @override
  String get tartismayiYayinla => 'விவாதத்தை வெளியிடவும்';

  @override
  String get profil => 'சுயவிவரம்';

  @override
  String get yazarlikTavsiyesi => 'எழுதும் அறிவுரை';

  @override
  String get kod => 'குறியீடு';

  @override
  String get reklamYonetimi => 'விளம்பர மேலாண்மை';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'உங்கள் எண்ணங்கள், கோட்பாடுகள் அல்லது கேள்விகளை சமூகத்துடன் பகிர்ந்து கொள்ளுங்கள்...';

  @override
  String get reklamYonetimiAciklama =>
      'இணையதளம் முழுவதும் விளம்பரம் மற்றும் ஸ்பான்சர் இடைவெளிகளை உள்ளமைக்கவும்.';

  @override
  String get toplulukKurallari => 'சமூக வழிகாட்டுதல்கள்';

  @override
  String get hikayeHakkinda => 'கதை பற்றி';

  @override
  String get bannerAciklama => 'பேனர் விளக்கம்';

  @override
  String get bannerGorselUrl => 'பேனர் பட URL';

  @override
  String get direktMesajlar => 'நேரடி செய்திகள்';

  @override
  String get kesfet => 'ஆராயுங்கள்';

  @override
  String get birSohbetSecin => 'அரட்டையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get pulseSixtyLanguagesLiterature => '60 மொழிகளில் இலக்கியம்';

  @override
  String get pulseAudioStoriesAndNarration => 'ஆடியோ கதைகள் & விவரிப்பு';

  @override
  String get pulseInteractiveAndCoAuthored => 'ஊடாடும் & பல எழுத்தாளர்கள்';

  @override
  String get pulseWriterAndReaderClubs =>
      'எழுத்தாளர்கள் & வாசகர்கள் கிளப்புகள்';

  @override
  String get appleSignInAdminTitle => 'Apple மூலம் உள்நுழைக';

  @override
  String get appleSignInAdminSubtitle =>
      'வலை மற்றும் மொபைல் பயனர்களுக்கான Apple மூலம் உள்நுழைவு விருப்பத்தைக் காண்பி அல்லது மறைக்கவும்.';

  @override
  String get secureAuthNote =>
      'பாதுகாப்பான & மறைகுறியாக்கப்பட்ட உள்நுழைவு • உங்கள் தனியுரிமை பாதுகாக்கப்படுகிறது';

  @override
  String get kitapKulubu => 'புத்தகக் கழகம்';

  @override
  String get yazarlikTavsiyeleri => 'எழுத்து ஆலோசனைகள்';

  @override
  String get karakterAnalizi => 'கதாபாத்திர பகுப்பாய்வு';

  @override
  String get evrenTasarimi => 'உலக உருவாக்கம்';

  @override
  String get sesliHikayeler => 'ஆடியோ கதைகள்';

  @override
  String get codexUyesi => 'Codex உறுப்பினர்';

  @override
  String get tartisma => 'விவாதம்';

  @override
  String get tumAkis => 'அனைத்து ஊட்டங்கள்';

  @override
  String get populerVeTrend => 'பிரபலமானவை & ட்ரெண்டிங்';

  @override
  String get benimBasliklarim => 'என் தலைப்புகள்';

  @override
  String get okur => 'வாசகர்';

  @override
  String get anladim => 'புரிந்தது';

  @override
  String get baglantiyiKopyala => 'இணைப்பை நகலெடு';

  @override
  String get tartisBaglantiKopyalandi =>
      'விவாத இணைப்பு கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது!';

  @override
  String get buYorumuSilmekIstediginize =>
      'இந்த கருத்தை நீக்க விரும்புகிறீர்களா?';

  @override
  String get yorumuSil => 'கருத்தை நீக்கு';

  @override
  String get userProfileNotFoundDesc =>
      'நீங்கள் தேடும் பயனர் சுயவிவரம் இல்லை அல்லது நீக்கப்பட்டது.';

  @override
  String get accountDeleted => 'கணக்கு நீக்கப்பட்டது';

  @override
  String get accountDeletedDesc =>
      'இந்த பயனர் தனது கணக்கை நீக்கிவிட்டார் அல்லது கணக்கு செயலில் இல்லை.';

  @override
  String get yazaraAboneOl => 'எழுத்தாளருக்கு குழுசேரவும்';

  @override
  String get jetonPaketleri => 'நாணய தொகுப்புகள்';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s இணைப்பு கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது!';

  @override
  String get seckinIcerik => 'பிரீமியம் உள்ளடக்கம்';

  @override
  String get yazarProfilineGit => 'சுயவிவரத்திற்குச் செல்லவும்';

  @override
  String get kayitliKitaplar => 'சேமிக்கப்பட்ட கதைகள்';

  @override
  String get kutuphanemdeAraHint =>
      'நூலகத்தில் தேடுங்கள் (தலைப்பு, ஆசிரியர்)...';

  @override
  String get sonEklenenler => 'சமீபத்தில் சேர்க்கப்பட்டது';

  @override
  String get sonOkunanlar => 'சமீபத்தில் படித்தவை';

  @override
  String get dilVeBolge => 'மொழி மற்றும் பிராந்தியம்';

  @override
  String get gorselIipucu => 'படக்குறிப்பு';

  @override
  String get galeriyiAc => 'கேலரியைத் திற';

  @override
  String get versiyon => 'பதிப்பு';

  @override
  String get bugunKatildin => 'இன்று சேர்ந்தார்';

  @override
  String get bugunKatildi => 'இன்று சேர்ந்தார்';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'உங்களிடம் இன்னும் எந்த சந்தாக்களும் இல்லை.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'உங்களுக்குப் பிடித்த எழுத்தாளர்களை ஆதரிக்க நீங்கள் குழுசேரலாம்.';

  @override
  String get toplamAbonelik => 'மொத்த சந்தாக்கள்';

  @override
  String get sizeOzelAvantajlar => 'உங்கள் பிரத்யேக நன்மைகள்:';

  @override
  String get bolumOkundu => 'அத்தியாயங்கள் படிக்கப்பட்டன';

  @override
  String get kararSorusu => 'முடிவு கேள்வி';

  @override
  String get kararSorusuOrnek => 'எ.கா. சாரா கதவைத் திறக்க வேண்டுமா?';

  @override
  String get henuzAbonenizBulunmuyor =>
      'உங்களுக்கு இதுவரை சந்தாதாரர்கள் இல்லை.';

  @override
  String get satinAlAction => 'வாங்கவும்';

  @override
  String get tumunuSatinAl => 'அனைத்து அத்தியாயங்களையும் வாங்கவும்';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'அனைத்து அத்தியாயங்களையும் ஒரே நேரத்தில் திறக்கவும்';

  @override
  String get tumBolumlerAcildi => 'அனைத்து அத்தியாயங்களும் திறக்கப்பட்டன! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'விலை வெற்றிகரமாக புதுப்பிக்கப்பட்டது! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'தனிப்பயன் அத்தியாயம் மற்றும் மொத்த திறப்பு விலையை அமைக்கவும்';

  @override
  String get yetersizBakiyeHata => 'இருப்பு போதாது அல்லது பிழை ஏற்பட்டது.';

  @override
  String get readAction => 'படி';

  @override
  String get inceleAction => 'பார்';

  @override
  String get yeniListeOlustur => 'புதிய பட்டியலை உருவாக்கு';

  @override
  String get koleksiyonOlusturuldu => 'தொகுப்பு உருவாக்கப்பட்டது!';

  @override
  String get listeyiSil => 'பட்டியலை நீக்கு';

  @override
  String get listeSilindi => 'பட்டியல் நீக்கப்பட்டது.';

  @override
  String get inLibrary => 'நூலகத்தில்';

  @override
  String get addToLibrary => 'நூலகத்தில் சேர்';

  @override
  String get harikaExclamation => 'அற்புதம்!';

  @override
  String get abonelereSunulanAvantajlar => 'சந்தாதாரர்களுக்கான நன்மைகள்:';

  @override
  String get toplamAbone => 'மொத்த சந்தாதாரர்கள்';

  @override
  String get communityNewsHeadline => 'சமூக துடிப்பு';

  @override
  String get communityLiveBadge => 'நேரலை';

  @override
  String communityUserJoined(String name) {
    return '$name Codex இல் இணைந்தார்! நல்வரவு! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name தனது முதல் புத்தகத்தை வெளியிட்டார்: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name ஒரு புதிய கதையைப் பகிர்ந்தார்: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» இப்போது பிரபலமாக உள்ளது! 🔥';
  }

  @override
  String get communityJustNow => 'சற்று முன்';

  @override
  String get communityViewAction => 'பார்';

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
  String get exploreSubtitle =>
      'கதைகள், பிரபஞ்சங்கள் மற்றும் எழுத்தாளர்களைக் கண்டறியுங்கள்';

  @override
  String get popularGenres => 'பிரபலமான வகைகள்';

  @override
  String get genresCountSuffix => 'வகைகள்';

  @override
  String get curatedBadge => 'தேர்ந்தெடுக்கப்பட்டது';

  @override
  String get topTenBadge => 'டாப் 10';

  @override
  String get trendingRankBadge => 'டிரெண்டிங்';

  @override
  String get storyCountUnit => 'படைப்புகள்';

  @override
  String get codexOriginalBadge => 'CODEX அசல்';

  @override
  String get newReleases => 'புதிய வெளியீடுகள்';

  @override
  String get popularAuthors => 'பிரபல எழுத்தாளர்கள்';

  @override
  String get anonymousUser => 'பெயரற்ற';

  @override
  String get newBadge => 'புதியது';

  @override
  String get chapterDecisionPoll => 'அத்தியாய முடிவின் தீர்மான வாக்கெடுப்பு';

  @override
  String get pollClosed => 'முடிவடைந்தது';

  @override
  String pollSubtitleDesc(int count) {
    return 'அதிக வாக்குகளின் அடிப்படையில் ஆசிரியர் அடுத்த அத்தியாயத்தை எழுதலாம் • $count வாக்குகள்';
  }

  @override
  String pollVoteCount(int count) {
    return '$count வாக்குகள்';
  }

  @override
  String get endOfChapterPollTitle =>
      'அத்தியாய முடிவின் தீர்மானம் / கணிப்பு வாக்கெடுப்பு';

  @override
  String get addEndOfChapterPoll =>
      'அத்தியாய இறுதியில் வாக்கெடுப்பைச் சேர்க்கவும்';

  @override
  String get endOfChapterPollDesc =>
      'வாசகர்கள் அத்தியாயத்தின் முடிவில் கதையின் தேர்வுகளுக்கு வாக்களிக்கலாம்.';

  @override
  String get updateChapterAndPollDesc =>
      'மாற்றங்கள் மற்றும் வாக்கெடுப்பு அமைப்புகளைப் புதுப்பிக்கவும்.';

  @override
  String get pollBadge => 'வாக்கெடுப்பு';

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
