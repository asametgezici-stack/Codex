// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appName => 'കോഡെക്സ്';

  @override
  String get codyTitle => 'കോഡിയുടെ';

  @override
  String get codySubtitle =>
      'സ്വൈപ്പുചെയ്യുന്നതിലൂടെ പുതിയ വാർത്തകൾ കണ്ടെത്തുക';

  @override
  String get publish => 'പ്രസിദ്ധീകരിക്കുക';

  @override
  String get selectStoryOptional => '1. സ്റ്റോറി തിരഞ്ഞെടുക്കുക (ഓപ്ഷണൽ)';

  @override
  String get noStoryNeeded =>
      'നിങ്ങളുടെ പോസ്റ്റ് ഒരു സ്റ്റോറിയുമായി ലിങ്ക് ചെയ്യേണ്ടതില്ല.';

  @override
  String get independentPost => 'സ്വതന്ത്ര പോസ്റ്റ്';

  @override
  String get selectColor => 'നിറം തിരഞ്ഞെടുക്കുക';

  @override
  String get sendMessage => 'സന്ദേശമായി അയയ്‌ക്കുക';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nകോഡെക്സ് ആപ്പിൽ ഈ മഹത്തായ കോഡി ഞാൻ കണ്ടെത്തി! ✨\nഇപ്പോൾ ഡൗൺലോഡ് ചെയ്യുക: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'കോഡി സൃഷ്ടിക്കുക';

  @override
  String get livePreview => 'തത്സമയ പ്രിവ്യൂ';

  @override
  String get quoteHint => 'ശ്രദ്ധേയമായ ഒരു ഉദ്ധരണി ഇവിടെ എഴുതുക...';

  @override
  String get gradientPresets => 'ഗ്രേഡിയൻ്റ് പ്രീസെറ്റുകൾ';

  @override
  String get codySuccess => 'കോഡി വിജയകരമായി ചേർത്തു! 🎉';

  @override
  String get codyEmpty => 'ഇതുവരെ കോഡികളൊന്നുമില്ല.';

  @override
  String get saved => 'സംരക്ഷിച്ചു';

  @override
  String get savedTeasersSubtitle => 'നിങ്ങളുടെ സംരക്ഷിച്ച പോസ്റ്റുകൾ';

  @override
  String get noSavedTeasers =>
      'നിങ്ങൾ ഇതുവരെ പോസ്റ്റുകളൊന്നും സംരക്ഷിച്ചിട്ടില്ല.';

  @override
  String get readingList => 'വായന ലിസ്റ്റ്';

  @override
  String get premiumMembership => 'പ്രീമിയം അംഗത്വം';

  @override
  String get premiumBenefit => 'പരിധിയില്ലാത്ത വായനയും എഴുത്തും';

  @override
  String get readingHistory => 'ചരിത്രം വായിക്കുന്നു';

  @override
  String get coinStore => 'നാണയ സ്റ്റോർ';

  @override
  String get dayMode => 'ഡേ മോഡ്';

  @override
  String get nightMode => 'രാത്രി മോഡ്';

  @override
  String get helpSupport => 'സഹായവും പിന്തുണയും';

  @override
  String get shareApp => 'ആപ്പ് പങ്കിടുക';

  @override
  String get viewProfile => 'പ്രൊഫൈൽ കാണുക';

  @override
  String get shareAppText =>
      'കോഡെക്സ് - സ്റ്റോറി റീഡിംഗ് & റൈറ്റിംഗ് പ്ലാറ്റ്ഫോം\n\nആയിരക്കണക്കിന് കഥകൾ കണ്ടെത്തുക, നിങ്ങളുടേത് എഴുതുക!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'കണ്ടെത്തുക';

  @override
  String get noDiscoverContent => 'ഇതുവരെ കണ്ടെത്താനുള്ള ഉള്ളടക്കമൊന്നുമില്ല.';

  @override
  String sharedTeaser(String title) {
    return 'ഒരു കോഡി പങ്കിട്ടു: $title';
  }

  @override
  String sentTo(String name) {
    return '$name എന്നതിലേക്ക് അയച്ചു';
  }

  @override
  String get sendToFriend => 'സുഹൃത്തിന് അയക്കുക';

  @override
  String get searchFriend => 'സുഹൃത്തുക്കളെ തിരയുക...';

  @override
  String get ok => 'ശരി';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get delete => 'ഇല്ലാതാക്കുക';

  @override
  String error(String errorMessage) {
    return 'പിശക്: $errorMessage';
  }

  @override
  String get loading => 'ലോഡ് ചെയ്യുന്നു...';

  @override
  String get trendingStories => 'ട്രെൻഡിംഗ് സ്റ്റോറികൾ 🔥';

  @override
  String get bestOfWeek => 'ആഴ്ചയിലെ ഏറ്റവും മികച്ചത്';

  @override
  String get bestOfWeekDesc => 'ഈ ആഴ്ച ഏറ്റവും കൂടുതൽ വായിച്ചത്';

  @override
  String get hiddenGems => 'മറഞ്ഞിരിക്കുന്ന രത്നങ്ങൾ';

  @override
  String get hiddenGemsDesc => 'കണ്ടുപിടിക്കാൻ കാത്തിരിക്കുന്നു';

  @override
  String get shortAndSweet => 'ഷോർട്ട് & സ്വീറ്റ്';

  @override
  String get shortAndSweetDesc => 'ഒറ്റയിരിപ്പിൽ പൂർത്തിയാക്കാൻ കഴിയുന്ന കഥകൾ';

  @override
  String get featuredCollections => 'തിരഞ്ഞെടുത്ത ശേഖരങ്ങൾ';

  @override
  String get freshAuthors => 'പുതിയ എഴുത്തുകാർ 🌟';

  @override
  String get waitingToBeDiscovered => 'കണ്ടെത്താനായി കാത്തിരിക്കുന്നു 💎';

  @override
  String get whatsYourMood => 'നിങ്ങളുടെ മാനസികാവസ്ഥ എന്താണ്?';

  @override
  String get moodSad => 'ദുഃഖം';

  @override
  String get moodExciting => 'ആവേശകരമായ';

  @override
  String get moodRomantic => 'റൊമാൻ്റിക്';

  @override
  String get moodScary => 'ഭയപ്പെടുത്തുന്ന';

  @override
  String get moodRelaxing => 'വിശ്രമിക്കുന്നു';

  @override
  String get moodMysterious => 'നിഗൂഢമായ';

  @override
  String get moodFunny => 'തമാശ';

  @override
  String get processing => 'പ്രോസസ്സ് ചെയ്യുന്നു...';

  @override
  String get save => 'സംരക്ഷിക്കുക';

  @override
  String get update => 'അപ്ഡേറ്റ്';

  @override
  String get add => 'ചേർക്കുക';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get send => 'അയക്കുക';

  @override
  String get share => 'പങ്കിടുക';

  @override
  String get message => 'സന്ദേശം';

  @override
  String get linkCopied => 'ലിങ്ക് ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി';

  @override
  String get edit => 'എഡിറ്റ് ചെയ്യുക';

  @override
  String get remove => 'നീക്കം ചെയ്യുക';

  @override
  String get unknown => 'അജ്ഞാതം';

  @override
  String get status => 'നില';

  @override
  String get reject => 'നിരസിക്കുക';

  @override
  String get pay => 'പണം നൽകുക';

  @override
  String get price => 'വില';

  @override
  String get yes => 'അതെ';

  @override
  String get no => 'ഇല്ല';

  @override
  String get all => 'എല്ലാം';

  @override
  String loginFailed(String error) {
    return 'ലോഗിൻ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String generalError(String message) {
    return 'പൊതുവായ പിശക്: $message';
  }

  @override
  String get googleUser => 'Google ഉപയോക്താവ്';

  @override
  String get defaultBioReader => 'ഹലോ, ഞാനൊരു പുതിയ വായനക്കാരനാണ്!';

  @override
  String get defaultBioWriter => 'ഹലോ, ഞാനൊരു പുതിയ എഴുത്തുകാരനാണ്!';

  @override
  String get fillAllFields => 'എല്ലാ ഫീൽഡുകളും പൂരിപ്പിക്കുക.';

  @override
  String get ageRestrictionError =>
      'ഈ ആപ്പ് ഉപയോഗിക്കുന്നതിന് നിങ്ങൾക്ക് കുറഞ്ഞത് 13 വയസ്സ് പ്രായമുണ്ടായിരിക്കണം.';

  @override
  String get unknownError => 'ഒരു പിശക് സംഭവിച്ചു, ദയവായി വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get login => 'ലോഗിൻ ചെയ്യുക';

  @override
  String get signup => 'സൈൻ അപ്പ് ചെയ്യുക';

  @override
  String get email => 'ഇമെയിൽ';

  @override
  String get invalidEmail => 'നിങ്ങൾ ഒരു അസാധുവായ ഇമെയിൽ വിലാസം നൽകി.';

  @override
  String get username => 'ഉപയോക്തൃനാമം';

  @override
  String get usernameHint => 'ഉദാ: പുസ്തകപ്പുഴു';

  @override
  String get usernameLengthError => 'കുറഞ്ഞത് 4 പ്രതീകങ്ങൾ.';

  @override
  String get usernameSpaceError => 'സ്‌പെയ്‌സുകൾ ഉൾക്കൊള്ളാൻ കഴിയില്ല.';

  @override
  String get password => 'രഹസ്യവാക്ക്';

  @override
  String get passwordLengthError => 'കുറഞ്ഞത് 6 പ്രതീകങ്ങൾ.';

  @override
  String get gender => 'ലിംഗഭേദം';

  @override
  String get female => 'സ്ത്രീ';

  @override
  String get male => 'പുരുഷൻ';

  @override
  String get preferNotToSay => 'പറയാതിരിക്കാനാണ് ഇഷ്ടം';

  @override
  String get birthDate => 'ജനനത്തീയതി';

  @override
  String get select => 'തിരഞ്ഞെടുക്കുക';

  @override
  String get or => 'അല്ലെങ്കിൽ';

  @override
  String get google => 'ഗൂഗിൾ';

  @override
  String get noAccountSignup => 'അക്കൗണ്ട് ഇല്ലേ? സൈൻ അപ്പ് ചെയ്യുക';

  @override
  String get haveAccountLogin => 'ഇതിനകം ഒരു അക്കൗണ്ട് ഉണ്ടോ? ലോഗിൻ ചെയ്യുക';

  @override
  String get oneLastStep => 'ഒരു അവസാന പടി! 🎉';

  @override
  String get completeInfoToContinue =>
      'തുടരാൻ നിങ്ങളുടെ വിവരങ്ങൾ പൂർത്തിയാക്കുക.';

  @override
  String get chooseUsername => 'ഉപയോക്തൃനാമം തിരഞ്ഞെടുക്കുക';

  @override
  String get completeRegistration => 'പൂർണ്ണമായ രജിസ്ട്രേഷൻ';

  @override
  String get loginNeededTitle => 'ലോഗിൻ ആവശ്യമാണ്';

  @override
  String get loginNeededSubtitle =>
      'ഈ പ്രവർത്തനം നടത്താൻ നിങ്ങൾ ലോഗിൻ ചെയ്യേണ്ടതുണ്ട്.';

  @override
  String get signInWithGoogle => 'Google ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get signInWithApple => 'Apple ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get otherLoginOptions => 'മറ്റ് ലോഗിൻ ഓപ്ഷനുകൾ';

  @override
  String get writerPortal => 'റൈറ്റർ പോർട്ടൽ';

  @override
  String get continuingStories => 'നടന്നുകൊണ്ടിരിക്കുന്നു';

  @override
  String get completedStories => 'പൂർത്തിയാക്കി';

  @override
  String get saving => 'സംരക്ഷിക്കുന്നു...';

  @override
  String get storyPublished => 'സ്റ്റോറി പ്രസിദ്ധീകരിച്ചു!';

  @override
  String get draftCreated => 'ഡ്രാഫ്റ്റ് സൃഷ്ടിച്ചു!';

  @override
  String get writeNewStory => 'പുതിയ കഥ എഴുതുക';

  @override
  String get noCompletedStories =>
      'നിങ്ങൾക്ക് ഇതുവരെ പൂർത്തിയാക്കിയ സ്റ്റോറികൾ ഒന്നുമില്ല.';

  @override
  String get noStoriesYet => 'നിങ്ങൾക്ക് ഇതുവരെ കഥകളൊന്നുമില്ല.';

  @override
  String get untitled => 'പേരില്ലാത്തത്';

  @override
  String get draft => 'ഡ്രാഫ്റ്റ്';

  @override
  String get createNewStory => 'പുതിയ സ്റ്റോറി സൃഷ്‌ടിക്കുക';

  @override
  String get create => 'സൃഷ്ടിക്കുക';

  @override
  String get selectCover => 'കവർ തിരഞ്ഞെടുക്കുക';

  @override
  String get storyTitleLabel => 'കഥയുടെ പേര്';

  @override
  String get categoriesLabel => 'വിഭാഗങ്ങൾ (1 മാത്രം തിരഞ്ഞെടുക്കുക)';

  @override
  String get selectCategory => 'വിഭാഗം തിരഞ്ഞെടുക്കുക';

  @override
  String get selectCategorySingle => 'വിഭാഗം തിരഞ്ഞെടുക്കുക (1 മാത്രം)';

  @override
  String get heroes => 'വീരന്മാർ';

  @override
  String get addCharacterName => 'പ്രതീകത്തിൻ്റെ പേര് ചേർക്കുക';

  @override
  String get targetAudience => 'ടാർഗെറ്റ് പ്രേക്ഷകർ';

  @override
  String get adultLabel => 'മുതിർന്നവർ (18+)';

  @override
  String get descriptionIntro => 'വിവരണം / ആമുഖം';

  @override
  String get writeIntroWithAI => 'AI ഉപയോഗിച്ച് ആമുഖം എഴുതുക';

  @override
  String get summaryHint =>
      'വായനക്കാരെ ആകർഷിക്കുന്ന ഒരു ആമുഖമോ സംഗ്രഹമോ എഴുതുക...';

  @override
  String get addTagHint => 'ടാഗ് ചേർക്കുക (എൻ്റർ അമർത്തുക)';

  @override
  String get copyrights => 'പകർപ്പവകാശം';

  @override
  String get copyrightType => 'പകർപ്പവകാശ തരം';

  @override
  String get allRightsReserved => 'എല്ലാ അവകാശങ്ങളും നിക്ഷിപ്തം';

  @override
  String get allRightsReservedDesc =>
      'ഈ കൃതിയുടെ എല്ലാ അവകാശങ്ങളും രചയിതാവിനുണ്ട്. അനുമതിയില്ലാതെ അതിൻ്റെ ഒരു ഭാഗവും പുനർനിർമ്മിക്കാൻ പാടില്ല.';

  @override
  String get publicDomain => 'പൊതു ഡൊമെയ്ൻ';

  @override
  String get publicDomainDesc =>
      'ഈ സൃഷ്ടി പകർപ്പവകാശ നിയന്ത്രണങ്ങളില്ലാത്തതാണ്. ആർക്കും അത് ഉപയോഗിക്കാനും പരിഷ്കരിക്കാനും വിതരണം ചെയ്യാനും കഴിയും.';

  @override
  String get creativeCommonsAttribution => 'ക്രിയേറ്റീവ് കോമൺസ് (ആട്രിബ്യൂഷൻ)';

  @override
  String get creativeCommonsAttributionDesc =>
      'രചയിതാവിന് ഉചിതമായ ക്രെഡിറ്റ് നൽകുന്നിടത്തോളം മറ്റുള്ളവർക്ക് ഈ സൃഷ്ടി പങ്കിടാനും പൊരുത്തപ്പെടുത്താനും കഴിയും.';

  @override
  String get creativeCommonsNonCommercial => 'ക്രിയേറ്റീവ് കോമൺസ് (വാണിജ്യേതര)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'മറ്റുള്ളവർക്ക് ഈ സൃഷ്ടി വാണിജ്യേതര ആവശ്യങ്ങൾക്കായി മാത്രം ക്രെഡിറ്റ് സഹിതം പങ്കിടാനും പൊരുത്തപ്പെടുത്താനും കഴിയും.';

  @override
  String get copyrightAccept =>
      'ഞാൻ പകർപ്പവകാശ നിയമങ്ങൾ വായിച്ചു, എൻ്റെ കഥ യഥാർത്ഥമാണെന്ന് ഞാൻ സമ്മതിക്കുന്നു.';

  @override
  String get aiRequirementWarning =>
      'AI-യ്‌ക്കായി ശീർഷകവും വിഭാഗവും ഒരു പ്രതീകമെങ്കിലും നൽകുക.';

  @override
  String get aiGenerating => 'AI കഥ ആമുഖം എഴുതുന്നു... 🤖';

  @override
  String get introCreated => 'ആമുഖം സൃഷ്ടിച്ചു! ✨';

  @override
  String get aiNoResponse => 'AI-ക്ക് പ്രതികരിക്കാൻ കഴിഞ്ഞില്ല.';

  @override
  String get draftManagement => 'ഡ്രാഫ്റ്റ് മാനേജ്മെൻ്റ്';

  @override
  String get published => 'പ്രസിദ്ധീകരിച്ചത്';

  @override
  String get completed => 'പൂർത്തിയാക്കി';

  @override
  String get storyCompletedMsg =>
      'കഥ പൂർത്തിയായതായി അടയാളപ്പെടുത്തും.\nകഥ പൂർത്തിയായെന്നും പുതിയ അധ്യായങ്ങളൊന്നും വരില്ലെന്നും ഇത് കാണിക്കുന്നു.\n\nകഥ \'പൂർത്തിയായി\' ടാബിലേക്ക് നീങ്ങും.';

  @override
  String get storyContinuingMsg =>
      'സ്റ്റോറി നടന്നുകൊണ്ടിരിക്കുന്നതായി അടയാളപ്പെടുത്തുകയും \'നടത്തുന്നു\' ടാബിലേക്ക് നീക്കുകയും ചെയ്യും.';

  @override
  String get completeStoryQuestion => 'പൂർണ്ണമായ കഥ?';

  @override
  String get continueStoryQuestion => 'കഥ തുടരണോ?';

  @override
  String get storyCompletedSuccess => 'കഥ പൂർത്തിയായി! 🎉';

  @override
  String get storyReactivated => 'കഥ വീണ്ടും സജീവമാക്കി.';

  @override
  String get editStoryDetails => 'സ്റ്റോറി വിശദാംശങ്ങൾ എഡിറ്റ് ചെയ്യുക';

  @override
  String get isStoryPaidQuestion => 'ഈ കഥയ്ക്ക് പണം ലഭിക്കുമോ?';

  @override
  String get publishing => 'പ്രസിദ്ധീകരിക്കുന്നു...';

  @override
  String get storyPublishedSuccess => 'കഥ പ്രസിദ്ധീകരിച്ചു!';

  @override
  String get chapterUpdated => 'അധ്യായം അപ്ഡേറ്റ് ചെയ്തു!';

  @override
  String get chapterAdded => 'അധ്യായം ചേർത്തു';

  @override
  String get wordCountBonus => '🌟 1000+ വാക്കുകൾ! പോയിൻ്റുകൾ നേടി.';

  @override
  String get chapterDeleted => 'അധ്യായം ഇല്ലാതാക്കി.';

  @override
  String get deleteStoryQuestion => 'സ്റ്റോറി ഇല്ലാതാക്കണോ?';

  @override
  String get deleteStoryWarning =>
      'ഈ പ്രവർത്തനം പഴയപടിയാക്കാനാകില്ല.\n\n- ഡാറ്റാബേസിൽ നിന്ന് സ്റ്റോറി ഇല്ലാതാക്കപ്പെടും.\n- എല്ലാ അധ്യായങ്ങളും ഇല്ലാതാക്കപ്പെടും.\n- ഇത് വായനക്കാരുടെ ലൈബ്രറികളിൽ നിന്ന് നീക്കം ചെയ്യും.\n\nനിങ്ങൾക്ക് ഉറപ്പാണോ?';

  @override
  String get yesDelete => 'അതെ, ഇല്ലാതാക്കുക';

  @override
  String get generalStats => 'പൊതു സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get totalWords => 'ആകെ വാക്കുകൾ';

  @override
  String get totalComments => 'ആകെ അഭിപ്രായങ്ങൾ';

  @override
  String get totalLikes => 'ആകെ ലൈക്കുകൾ';

  @override
  String get readDuration => 'ദൈർഘ്യം വായിക്കുക';

  @override
  String get chapterInteractionAnalysis => 'ചാപ്റ്റർ ഇൻ്ററാക്ഷൻ അനാലിസിസ്';

  @override
  String get mostRatedChapter => 'ഏറ്റവും റേറ്റുചെയ്ത അധ്യായം';

  @override
  String get mostCommentedChapter => 'ഏറ്റവും കൂടുതൽ കമൻ്റ് ചെയ്ത അധ്യായം';

  @override
  String get scopeAnalysis => 'സ്കോപ്പ് വിശകലനം';

  @override
  String get longestChapter => 'ദൈർഘ്യമേറിയ അധ്യായം';

  @override
  String get shortestChapter => 'ഏറ്റവും ചെറിയ അധ്യായം';

  @override
  String get noData => 'ഡാറ്റ ഇല്ല';

  @override
  String get noChaptersAdded => 'ഇതുവരെ അധ്യായങ്ങളൊന്നും ചേർത്തിട്ടില്ല.';

  @override
  String get scheduled => 'ഷെഡ്യൂൾ ചെയ്തു';

  @override
  String get publishToAddChapters =>
      'അധ്യായങ്ങൾ ചേർക്കാൻ ആദ്യം കഥ പ്രസിദ്ധീകരിക്കുക.';

  @override
  String get writeNewChapter => 'പുതിയ അധ്യായം എഴുതുക';

  @override
  String get untitledChapter => 'ശീർഷകമില്ലാത്ത അധ്യായം';

  @override
  String get editorLoadError => 'എഡിറ്റർ ലോഡ് പിശക്';

  @override
  String get chapterUpper => 'അധ്യായം';

  @override
  String get aiWriterAssistant => '✨ AI റൈറ്റർ അസിസ്റ്റൻ്റ്';

  @override
  String get continueStory => 'കഥ തുടരുക';

  @override
  String get aiContinueDesc => 'മുൻ അധ്യായങ്ങൾ വിശകലനം ചെയ്ത് തുടരുന്നു.';

  @override
  String get createDraftScene => 'ഡ്രാഫ്റ്റ് / സീൻ സൃഷ്ടിക്കുക';

  @override
  String get aiDraftDesc =>
      'വിഷയവും കഥാപാത്രങ്ങളും നൽകുക, ദൃശ്യങ്ങൾ സൃഷ്ടിക്കുക.';

  @override
  String get fixGrammar => 'വ്യാകരണവും ഒഴുക്കും പരിഹരിക്കുക';

  @override
  String get aiFixDesc => 'നിലവിലെ വാചകം എഡിറ്റ് ചെയ്യുന്നു.';

  @override
  String get sceneCreator => 'സീൻ സ്രഷ്ടാവ്';

  @override
  String get sceneTopic => 'രംഗം വിഷയം / ഇവൻ്റ്';

  @override
  String get sceneTopicHint => 'ഉദാ: അഹമ്മദ് ഒരു പഴയ നെഞ്ച് കണ്ടെത്തി...';

  @override
  String get sceneCharacters => 'സീനിലെ കഥാപാത്രങ്ങൾ';

  @override
  String get sceneCharactersHint => 'ഉദാ: അഹമ്മദ്, ഐസ്...';

  @override
  String get aiReadingHistory => 'കഴിഞ്ഞ അധ്യായങ്ങൾ വായിച്ച് തുടരുന്നു... 📖';

  @override
  String get storyContinued => 'കഥ തുടർന്നു! ✨';

  @override
  String get turkish => 'ടർക്കിഷ്';

  @override
  String get english => 'ഇംഗ്ലീഷ്';

  @override
  String get russian => 'റഷ്യൻ';

  @override
  String get german => 'ജർമ്മൻ';

  @override
  String get french => 'ഫ്രഞ്ച്';

  @override
  String get spanish => 'സ്പാനിഷ്';

  @override
  String get italian => 'ഇറ്റാലിയൻ';

  @override
  String get aiThinking => 'AI ചിന്തിക്കുന്നു... 🤖';

  @override
  String get added => 'ചേർത്തു';

  @override
  String get aiResults => 'AI ഫലങ്ങൾ';

  @override
  String get publishingOptions => 'പ്രസിദ്ധീകരണ ഓപ്ഷനുകൾ';

  @override
  String get publishNow => 'ഇപ്പോൾ പ്രസിദ്ധീകരിക്കുക';

  @override
  String get publishNowDesc => 'അദ്ധ്യായം ഉടനടി ദൃശ്യമാകും.';

  @override
  String get schedulePublish => 'ഷെഡ്യൂൾ പ്രസിദ്ധീകരിക്കുക';

  @override
  String get schedulePublishDesc =>
      'തീയതിയും സമയവും തിരഞ്ഞെടുക്കാൻ സ്ക്രോൾ ചെയ്യുക.';

  @override
  String get selectDate => 'തീയതി തിരഞ്ഞെടുക്കുക';

  @override
  String get deleteChapter => 'അധ്യായം ഇല്ലാതാക്കുക';

  @override
  String get deleteChapterConfirm => 'ഈ അധ്യായം ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get draftSaved => 'ഡ്രാഫ്റ്റ് സംരക്ഷിച്ചു.';

  @override
  String get editChapter => 'അധ്യായം എഡിറ്റ് ചെയ്യുക';

  @override
  String get newChapter => 'പുതിയ അധ്യായം';

  @override
  String get chapterTitleLabel => 'അധ്യായത്തിൻ്റെ പേര്';

  @override
  String wordCount(int count) {
    return '$count വാക്കുകൾ';
  }

  @override
  String get attention => 'ശ്രദ്ധിക്കുക!';

  @override
  String get seederWarning =>
      'ഇത് ഡാറ്റാബേസിലേക്ക് 50 ഉപയോക്താക്കളെയും നൂറുകണക്കിന് സ്റ്റോറികളെയും ചേർക്കും. തുടരണോ?';

  @override
  String get seederSuccess => 'ടെസ്റ്റ് ഡാറ്റ വിജയകരമായി സൃഷ്ടിച്ചു!';

  @override
  String get fixingData => 'ഡാറ്റ ശരിയാക്കുന്നു... ദയവായി കാത്തിരിക്കുക.';

  @override
  String get dataFixed =>
      'ഡാറ്റ വിജയകരമായി പരിഹരിച്ചു! നിങ്ങൾക്ക് ഇപ്പോൾ തിരയാം.';

  @override
  String get logoUpdated => 'ലോഗോ അപ്‌ഡേറ്റ് ചെയ്‌തു!';

  @override
  String get logoReset => 'ഡിഫോൾട്ട് ലോഗോയിലേക്ക് റീസെറ്റ് ചെയ്യുക.';

  @override
  String get paymentSuccess => 'പേയ്‌മെൻ്റ് വിജയകരം.';

  @override
  String get requestRejected => 'അഭ്യർത്ഥന നിരസിച്ചു';

  @override
  String get userVerified =>
      'ഉപയോക്താവ് പരിശോധിച്ചുറപ്പിച്ചു! ബ്ലൂ ടിക്ക് നൽകി.';

  @override
  String get featuredLimitError =>
      'ഷോകേസിലേക്ക് നിങ്ങൾക്ക് 5 പുസ്തകങ്ങൾ മാത്രമേ ചേർക്കാൻ കഴിയൂ.';

  @override
  String get addedToFeatured => 'ഷോകേസിലേക്ക് പുസ്തകം ചേർത്തു!';

  @override
  String get removedFromFeatured => 'ഷോകേസിൽ നിന്ന് പുസ്തകം നീക്കം ചെയ്തു!';

  @override
  String get addNewPackage => 'പുതിയ പാക്കേജ് ചേർക്കുക';

  @override
  String get editPackage => 'പാക്കേജ് എഡിറ്റ് ചെയ്യുക';

  @override
  String get coinAmountHint => 'നാണയ തുക (ഉദാ: 100)';

  @override
  String get priceHint => 'വില (ടിഎൽ) (ഉദാ: 39.99)';

  @override
  String get deleteConfirmation => 'സ്ഥിരീകരണം ഇല്ലാതാക്കുക';

  @override
  String get packageDeleteWarning =>
      'ഈ പാക്കേജ് സ്റ്റോറിൽ നിന്ന് നീക്കം ചെയ്യപ്പെടും.';

  @override
  String get adminPanel => 'അഡ്‌മിൻ പാനൽ';

  @override
  String get dashboard => 'ഡാഷ്ബോർഡ്';

  @override
  String get sales => 'വിൽപ്പന';

  @override
  String get payments => 'പേയ്മെൻ്റുകൾ';

  @override
  String get approvals => 'അംഗീകാരങ്ങൾ';

  @override
  String get store => 'സ്റ്റോർ';

  @override
  String get showcase => 'ഷോകേസ്';

  @override
  String get settings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get generalStatus => 'പൊതു നില';

  @override
  String get totalRevenue => 'ആകെ വരുമാനം';

  @override
  String get totalExpense => 'ആകെ ചെലവ്';

  @override
  String get netProfit => 'നെറ്റ് ലാഭം';

  @override
  String get totalSales => 'മൊത്തം വിൽപ്പന';

  @override
  String get paidRequests => 'പണമടച്ചുള്ള അഭ്യർത്ഥനകൾ';

  @override
  String get databaseTools => 'ഡാറ്റാബേസ് ടൂളുകൾ';

  @override
  String get createTestData => 'ടെസ്റ്റ് ഡാറ്റ സൃഷ്‌ടിക്കുക (50 ഉപയോക്താക്കൾ)';

  @override
  String get fixData => 'നിലവിലുള്ള ഡാറ്റ ശരിയാക്കുക (കീവേഡുകൾ ചേർക്കുക)';

  @override
  String get searchNameOrEmail => 'പേരോ ഇമെയിലോ തിരയുക';

  @override
  String get noRecordFound => 'ഒരു റെക്കോർഡും കണ്ടെത്തിയില്ല.';

  @override
  String get noRequests => 'അപ്പീലുകളൊന്നുമില്ല.';

  @override
  String get noPendingRequests => 'തീർപ്പാക്കാത്ത അപ്പീലുകളൊന്നുമില്ല.';

  @override
  String get noEmail => 'ഇമെയിൽ ഇല്ല';

  @override
  String get noPackagesAdd => 'പാക്കേജുകളൊന്നുമില്ല. ചേർക്കുക (+)';

  @override
  String get codexCoin => 'കോഡെക്സ് കോയിൻ';

  @override
  String get searchBookTitle => 'സെർച്ച് ബുക്ക് ശീർഷകം...';

  @override
  String get bookNotFound => 'പുസ്തകം കണ്ടെത്തിയില്ല.';

  @override
  String showcaseNumber(int number) {
    return 'ഷോകേസ് നമ്പർ: $number';
  }

  @override
  String get addToShowcase => 'ഷോകേസിലേക്ക് ചേർക്കുക';

  @override
  String get full5of5 => 'പൂർണ്ണ (5/5)';

  @override
  String get appearanceLogo => 'രൂപഭാവവും ലോഗോയും';

  @override
  String get currentLogo => 'നിലവിലെ ലോഗോ';

  @override
  String get uploadLogo => 'ലോഗോ അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get resetToDefault => 'ഡിഫോൾട്ടിലേക്ക് റീസെറ്റ് ചെയ്യുക';

  @override
  String logoSize(int size) {
    return 'ലോഗോ വലുപ്പം: ${size}px';
  }

  @override
  String get themeColors => 'തീം നിറങ്ങൾ';

  @override
  String get primaryColor => 'പ്രാഥമിക നിറം';

  @override
  String get backgroundColor => 'പശ്ചാത്തല നിറം';

  @override
  String get pickColor => 'നിറം തിരഞ്ഞെടുക്കുക';

  @override
  String get editorsChoice => 'എഡിറ്റേഴ്‌സ് ചോയ്‌സ്';

  @override
  String get readNow => 'ഇപ്പോൾ വായിക്കുക';

  @override
  String get storiesOfTheDay => 'ഇന്നത്തെ കഥകൾ 📅';

  @override
  String get completedStoriesSection => 'പൂർത്തിയാക്കിയ കഥകൾ ✅';

  @override
  String get codexPicks => 'കോഡെക്സ് പിക്കുകൾ ✨';

  @override
  String get immersiveStories => 'ആഴത്തിലുള്ള കഥകൾ 😲';

  @override
  String get codexOriginals => 'കോഡെക്സ് ഒറിജിനലുകൾ';

  @override
  String get popularTrend => 'ജനപ്രിയവും ട്രെൻഡിംഗും';

  @override
  String get browseCategories => 'വിഭാഗങ്ങൾ ബ്രൗസ് ചെയ്യുക';

  @override
  String get homeTab => 'വീട്';

  @override
  String get exploreTab => 'പര്യവേക്ഷണം ചെയ്യുക';

  @override
  String get writeTab => 'എഴുതുക';

  @override
  String get libraryTab => 'ലൈബ്രറി';

  @override
  String get profileTab => 'പ്രൊഫൈൽ';

  @override
  String get codexAiEnabled => 'കോഡെക്സ് എഐ പ്രവർത്തനക്ഷമമാക്കി';

  @override
  String get aiRequirementTitle => '💡 സിസ്റ്റം ആവശ്യകതകൾ';

  @override
  String get aiRequirementBody =>
      'കോഡെക്‌സ് AI എന്നത് കഥാ കഥാപാത്രങ്ങളുമായി തത്സമയ ഇടപെടൽ അനുവദിക്കുന്ന ഉയർന്ന-പ്രകടന ബുദ്ധിയാണ്. മികച്ച അനുഭവത്തിനായി, ഇനിപ്പറയുന്ന സവിശേഷതകൾ ഞങ്ങൾ ശുപാർശ ചെയ്യുന്നു:';

  @override
  String get aiWarningRisk =>
      '⚠️ മുന്നറിയിപ്പ്: ആവശ്യകതകൾക്ക് താഴെയുള്ള ഉപകരണങ്ങൾ കാലതാമസമോ അപ്രതീക്ഷിത ക്രാഷുകളോ അനുഭവപ്പെട്ടേക്കാം.';

  @override
  String get aiMinRam => '• കുറഞ്ഞത് 4GB റാം (6GB+ ശുപാർശ ചെയ്യുന്നു)';

  @override
  String get aiGpuRequired => '• OpenCL പിന്തുണയുള്ള GPU';

  @override
  String get startAiChat => 'AI ചാറ്റ് ആരംഭിക്കുക';

  @override
  String get writersOfWeek => 'ആഴ്ചയിലെ എഴുത്തുകാർ';

  @override
  String get mostActive => 'ഏറ്റവും സജീവം';

  @override
  String get continueReading => 'വായന തുടരുക';

  @override
  String get whereYouLeftOff => 'നിങ്ങൾ എവിടെയാണ് ഉപേക്ഷിച്ചത്';

  @override
  String get noStories => 'ഇതുവരെ കഥകളൊന്നുമില്ല.';

  @override
  String get writersFlow => 'എഴുത്തുകാരുടെ ഒഴുക്ക്';

  @override
  String get storyDownloading => 'സ്റ്റോറി ഡൗൺലോഡ് ചെയ്യുന്നു...';

  @override
  String get downloadComplete => 'ഡൗൺലോഡ് പൂർത്തിയായി!';

  @override
  String get deleteConfirmationTitle => 'ഇല്ലാതാക്കണോ?';

  @override
  String get deleteConfirmationBody =>
      'ഈ സ്റ്റോറി നിങ്ങളുടെ ഉപകരണത്തിൽ നിന്ന് ഇല്ലാതാക്കപ്പെടും.';

  @override
  String get downloadsDeleted => 'ഡൗൺലോഡുകൾ ഇല്ലാതാക്കി.';

  @override
  String get addedToLibrary => 'ലൈബ്രറിയിലേക്ക് ചേർത്തു!';

  @override
  String get removedFromLibrary => 'ലൈബ്രറിയിൽ നിന്ന് നീക്കം ചെയ്തു.';

  @override
  String get offlineWarning =>
      'ഇൻ്റർനെറ്റും സ്റ്റോറിയും ഡൗൺലോഡ് ചെയ്തിട്ടില്ല.';

  @override
  String get offlineSelectChapter =>
      'ഓഫ്‌ലൈൻ മോഡ്: ദയവായി ഒരു അധ്യായം തിരഞ്ഞെടുക്കുക.';

  @override
  String get noChapters => 'ഇതുവരെ അധ്യായങ്ങളൊന്നുമില്ല.';

  @override
  String get chapter => 'അധ്യായം';

  @override
  String get chapters => 'അധ്യായങ്ങൾ';

  @override
  String get chapterNotDownloaded => 'ഈ അധ്യായം ഡൗൺലോഡ് ചെയ്തിട്ടില്ല!';

  @override
  String get lockedChapter => 'പൂട്ടിയ അദ്ധ്യായം';

  @override
  String get lockedContentWarning =>
      'ഇതൊരു കോഡെക്സ് ഒറിജിനൽ ഉള്ളടക്കമാണ്. വായിക്കാൻ നിങ്ങൾ അൺലോക്ക് ചെയ്യണം.';

  @override
  String get unlock => 'അൺലോക്ക് ചെയ്യുക';

  @override
  String get unlockCost => 'ചെലവ്: 5 നാണയങ്ങൾ';

  @override
  String get chapterUnlockedEnjoy => 'ചാപ്റ്റർ അൺലോക്ക് ചെയ്തു! ആസ്വദിക്കൂ.';

  @override
  String get insufficientCoins => 'അപര്യാപ്തമായ നാണയങ്ങൾ';

  @override
  String get insufficientCoinsBody =>
      'നിങ്ങൾക്ക് മതിയായ ബാലൻസ് ഇല്ല. സ്റ്റോറിൽ പോകണോ?';

  @override
  String get goToStore => 'സ്റ്റോറിലേക്ക് പോകുക';

  @override
  String get tipSent => 'നുറുങ്ങ് അയച്ചു!';

  @override
  String get supportAuthor => 'പിന്തുണ രചയിതാവ്';

  @override
  String get supportAuthorBody =>
      'നിങ്ങൾക്ക് ഈ സ്റ്റോറി ഇഷ്ടപ്പെട്ടെങ്കിൽ, രചയിതാവിനെ പിന്തുണയ്ക്കാൻ നിങ്ങൾക്ക് നാണയങ്ങൾ അയയ്ക്കാം.';

  @override
  String get likes => 'ഇഷ്ടപ്പെടുന്നു';

  @override
  String get comments => 'അഭിപ്രായങ്ങൾ';

  @override
  String get views => 'കാഴ്ചകൾ';

  @override
  String get readingTime => 'മിനിറ്റ് വായിച്ചു';

  @override
  String get offlineMode => 'ഓഫ്‌ലൈൻ മോഡ്';

  @override
  String get storyDownloadedOfflineMsg =>
      'ഈ സ്റ്റോറി ഡൗൺലോഡ് ചെയ്തു. നിങ്ങൾക്ക് വായിക്കാൻ തുടങ്ങാം.';

  @override
  String get deleteOfflineData => 'സ്റ്റോറി ഇല്ലാതാക്കുക (ഓഫ്‌ലൈൻ ഡാറ്റ)';

  @override
  String get noInternetOrStoryNotFound =>
      'ഇൻ്റർനെറ്റോ സ്റ്റോറിയോ കണ്ടെത്തിയില്ല.';

  @override
  String get author => 'രചയിതാവ്';

  @override
  String get noSummary => 'സംഗ്രഹമില്ല.';

  @override
  String get summary => 'സംഗ്രഹം';

  @override
  String get characters => 'വീരന്മാർ';

  @override
  String get adultWarning => 'മുതിർന്നവർ (18+)';

  @override
  String get general => 'ജനറൽ';

  @override
  String get copyrightUnknown => 'പകർപ്പവകാശം അജ്ഞാതമാണ്';

  @override
  String get startReading => 'വായന ആരംഭിക്കുക';

  @override
  String get youMayAlsoLike => 'നിങ്ങൾക്കും ഇഷ്ടപ്പെടാം';

  @override
  String get cost5Coins => 'ചെലവ്: 5 നാണയങ്ങൾ';

  @override
  String get chapterUnlockedMsg => 'ചാപ്റ്റർ അൺലോക്ക് ചെയ്തു! ആസ്വദിക്കൂ.';

  @override
  String get tipSentMsg => 'നുറുങ്ങ് അയച്ചു!';

  @override
  String get downloadCompleteMsg => 'ഡൗൺലോഡ് പൂർത്തിയായി!';

  @override
  String get insufficientBalance => 'അപര്യാപ്തമായ ബാലൻസ്';

  @override
  String get tipSentSuccess => 'നുറുങ്ങ് അയച്ചു! 🎉';

  @override
  String get chapterLockedTitle => 'ചാപ്റ്റർ ലോക്ക് ചെയ്തു';

  @override
  String get chapterLockedDesc =>
      'വായിക്കാൻ നിങ്ങൾ ഈ കോഡെക്സ് ഒറിജിനൽ ചാപ്റ്റർ അൺലോക്ക് ചെയ്യണം.';

  @override
  String get unlockWith5Coins => '5 നാണയങ്ങൾ ഉപയോഗിച്ച് അൺലോക്ക് ചെയ്യുക';

  @override
  String get addInlineComment => 'ഇൻലൈൻ അഭിപ്രായം ചേർക്കുക';

  @override
  String get commentedText => 'കമൻ്റ് ചെയ്ത വാചകം:';

  @override
  String get yourComment => 'നിങ്ങളുടെ അഭിപ്രായം:';

  @override
  String get writeYourOpinion => 'നിങ്ങളുടെ അഭിപ്രായം എഴുതൂ...';

  @override
  String get saveComment => 'അഭിപ്രായം സംരക്ഷിക്കുക';

  @override
  String get inlineCommentSaved => 'ഇൻലൈൻ അഭിപ്രായം സംരക്ഷിച്ചു!';

  @override
  String get chapterComments => 'അധ്യായം അഭിപ്രായങ്ങൾ';

  @override
  String get inlineComments => 'ഇൻലൈൻ അഭിപ്രായങ്ങൾ';

  @override
  String get beFirstToComment => 'അഭിപ്രായമിടുന്ന ആദ്യത്തെയാളാകൂ!';

  @override
  String get noInlineComments =>
      'ഇതുവരെ ഇൻലൈൻ കമൻ്റുകളൊന്നുമില്ല. ഒരെണ്ണം ചേർക്കാൻ വാചകം തിരഞ്ഞെടുക്കുക!';

  @override
  String get writeChapterComment => 'നിങ്ങളുടെ അഭിപ്രായം എഴുതൂ...';

  @override
  String get commentSent => 'അഭിപ്രായം അയച്ചു!';

  @override
  String get appearanceSettings => 'രൂപഭാവ ക്രമീകരണങ്ങൾ';

  @override
  String get theme => 'തീം';

  @override
  String get dayTheme => 'ദിവസം';

  @override
  String get sepiaTheme => 'സെപിയ';

  @override
  String get nightTheme => 'രാത്രി';

  @override
  String get fontSize => 'ഫോണ്ട് വലിപ്പം';

  @override
  String get fontType => 'ഫോണ്ട് തരം';

  @override
  String get defaultFont => 'സ്ഥിരസ്ഥിതി';

  @override
  String get serifFont => 'സെരിഫ്';

  @override
  String get monospaceFont => 'മോണോസ്പേസ്';

  @override
  String get supportWriterTitle => 'സപ്പോർട്ട് റൈറ്റർ 🎁';

  @override
  String get supportWriterDesc => 'രചയിതാവിന് നന്ദി പറയാൻ നാണയങ്ങൾ അയയ്ക്കുക.';

  @override
  String get editProfile => 'പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get setProfilePic => 'പ്രൊഫൈൽ ചിത്രം സജ്ജമാക്കുക';

  @override
  String get setCoverPic => 'കവർ ചിത്രം സജ്ജമാക്കുക';

  @override
  String get usernameError =>
      'ഉപയോക്തൃനാമം കുറഞ്ഞത് 4 പ്രതീകങ്ങൾ ആയിരിക്കണം കൂടാതെ സ്‌പെയ്‌സുകളില്ല.';

  @override
  String get basicInfo => 'അടിസ്ഥാന വിവരം';

  @override
  String get displayName => 'പേര് പ്രദർശിപ്പിക്കുക';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'വിശദാംശങ്ങൾ';

  @override
  String get location => 'ലൊക്കേഷൻ';

  @override
  String get birthDateLabel => 'ജനനത്തീയതി (DD-MM-YYYY)';

  @override
  String get writingStyle => 'എഴുത്ത് ശൈലി';

  @override
  String get website => 'വെബ്സൈറ്റ്';

  @override
  String get favGenre => 'പ്രിയപ്പെട്ട വിഭാഗം';

  @override
  String get updateFullStory => 'മുഴുവൻ കഥയും അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get updated => 'അപ്ഡേറ്റ് ചെയ്തു!';

  @override
  String get writerWallet => 'എഴുത്തുകാരൻ വാലറ്റ് 💰';

  @override
  String get pleaseLogin => 'ദയവായി ലോഗിൻ ചെയ്യുക.';

  @override
  String get walletNotFound => 'വാലറ്റ് ഡാറ്റ കണ്ടെത്തിയില്ല.';

  @override
  String get activateWallet => 'വാലറ്റ് സജീവമാക്കുക';

  @override
  String get totalEarnings => 'മൊത്തം വരുമാനം';

  @override
  String get earned => 'സമ്പാദിച്ചു';

  @override
  String get commission => 'കമ്മീഷൻ';

  @override
  String get net => 'വല';

  @override
  String get withdrawMoney => 'പണം പിൻവലിക്കുക';

  @override
  String get lastTransactions => 'അവസാന ഇടപാടുകൾ';

  @override
  String get noTransactions => 'ഇതുവരെ ഇടപാടുകളൊന്നുമില്ല.';

  @override
  String get boughtChapter => 'ഒരു അധ്യായം വാങ്ങി';

  @override
  String get withdrawalRequest => 'പിൻവലിക്കൽ അഭ്യർത്ഥന';

  @override
  String withdrawableAmount(double amount) {
    return 'പിൻവലിക്കാവുന്നത്: $amount ₺';
  }

  @override
  String get fullName => 'മുഴുവൻ പേര്';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'തുക (TL)';

  @override
  String get submitRequest => 'അഭ്യർത്ഥന സമർപ്പിക്കുക';

  @override
  String get requestReceived => 'പിൻവലിക്കൽ അഭ്യർത്ഥന ലഭിച്ചു!';

  @override
  String get newFollower => 'പുതിയ അനുയായി 🎉';

  @override
  String get startedFollowingYou => 'നിങ്ങളെ പിന്തുടരാൻ തുടങ്ങി!';

  @override
  String get unfollow => 'പിന്തുടരാതിരിക്കുക';

  @override
  String get follow => 'പിന്തുടരുക';

  @override
  String get weeklyRank => 'പ്രതിവാര റാങ്ക്';

  @override
  String youAreRanked(int rank) {
    return 'നിങ്ങൾ #$rank റാങ്കിലാണ്';
  }

  @override
  String get readingStats => 'കണക്കുകൾ വായിക്കുന്നു';

  @override
  String get words => 'വാക്കുകൾ';

  @override
  String get books => 'പുസ്തകങ്ങൾ';

  @override
  String get points => 'പോയിൻ്റുകൾ';

  @override
  String get streak => 'സ്ട്രീക്ക്';

  @override
  String get badgeCollection => 'ബാഡ്ജ് ശേഖരണം';

  @override
  String get favGenres => 'പ്രിയപ്പെട്ട വിഭാഗങ്ങൾ';

  @override
  String get viewTable => 'പട്ടിക കാണുക';

  @override
  String get stories => 'കഥകൾ';

  @override
  String get boards => 'ബോർഡുകൾ';

  @override
  String get achievements => 'നേട്ടങ്ങൾ';

  @override
  String get about => 'കുറിച്ച്';

  @override
  String get addNewPhoto => 'പുതിയ ഫോട്ടോ ചേർക്കുക';

  @override
  String get uploading => 'അപ്‌ലോഡ് ചെയ്യുന്നു...';

  @override
  String get boardEmpty => 'ബോർഡ് ശൂന്യം';

  @override
  String get sharePhoto => 'ഫോട്ടോ പങ്കിടുക';

  @override
  String get writeDescription => 'വിവരണം എഴുതൂ...';

  @override
  String get fastUploadStarted => 'വേഗത്തിലുള്ള അപ്‌ലോഡ് ആരംഭിച്ചു...';

  @override
  String get success => 'വിജയം!';

  @override
  String get deletePhotoWarning =>
      'ഈ ഫോട്ടോ നിങ്ങളുടെ ബോർഡിൽ നിന്ന് ശാശ്വതമായി ഇല്ലാതാക്കപ്പെടും.';

  @override
  String get photoDeleted => 'ഫോട്ടോ ഇല്ലാതാക്കി.';

  @override
  String get wordHunter => 'വേഡ് ഹണ്ടർ';

  @override
  String get chapterBeast => 'ചാപ്റ്റർ ബീസ്റ്റ്';

  @override
  String get masterWriter => 'മാസ്റ്റർ റൈറ്റർ';

  @override
  String get wordWizard => 'വേഡ് വിസാർഡ്';

  @override
  String get commentator => 'കമൻ്റേറ്റർ';

  @override
  String get critic => 'ക്രിട്ടിക്';

  @override
  String get phenomenon => 'പ്രതിഭാസം';

  @override
  String get explorer => 'എക്സ്പ്ലോറർ';

  @override
  String get streakCatcher => 'സ്ട്രീക്ക് ക്യാച്ചർ';

  @override
  String get librarian => 'ലൈബ്രേറിയൻ';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' എന്നതിൽ കഥകളൊന്നുമില്ല.';
  }

  @override
  String get messages => 'സന്ദേശങ്ങൾ';

  @override
  String get noMessagesYet => 'ഇതുവരെ സന്ദേശങ്ങളൊന്നുമില്ല.';

  @override
  String get searchUser => 'ഉപയോക്താവിനെ തിരയുക...';

  @override
  String get userNotFound => 'ഉപയോക്താവിനെ കണ്ടെത്തിയില്ല';

  @override
  String get noChatHistory => 'ചരിത്രമില്ല. ഹലോ പറയൂ! 👋';

  @override
  String get photoMessage => '📷 ഫോട്ടോ';

  @override
  String get writeMessage => 'സന്ദേശം എഴുതുക...';

  @override
  String get rooms => 'മുറികൾ';

  @override
  String get pinnedMessages => 'പിൻ ചെയ്‌ത സന്ദേശങ്ങൾ';

  @override
  String slowModeHint(int count) {
    return 'സ്ലോ മോഡ് സജീവമാണ് (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName എന്നതിൽ സന്ദേശം...';
  }

  @override
  String get searchMessagesHint => 'സന്ദേശങ്ങളിൽ തിരയുക...';

  @override
  String get channelType => 'ചാനൽ തരം';

  @override
  String get generalChannel => 'പൊതുവായത് (എല്ലാവർക്കും പോസ്റ്റ് ചെയ്യാം)';

  @override
  String get announcementChannel => 'അറിയിപ്പ് ചാനൽ';

  @override
  String get onlyAdminsCanPost =>
      'അഡ്മിൻമാർക്ക് മാത്രമേ പോസ്റ്റ് ചെയ്യാൻ കഴിയൂ.';

  @override
  String get channelName => 'ചാനലിൻ്റെ പേര്';

  @override
  String get readingBuddy => 'വായനക്കാരൻ';

  @override
  String get matchModeClosed => 'മാച്ച് മോഡ് അടച്ചു';

  @override
  String get matchModeDesc =>
      'നിങ്ങളെപ്പോലെ തന്നെ പുസ്തകങ്ങൾ വായിക്കുന്ന ആളുകളെ കണ്ടുമുട്ടാൻ മാച്ച് സിസ്റ്റം പ്രവർത്തനക്ഷമമാക്കുക.\n\nനിങ്ങളുടെ ഫോട്ടോകളും താൽപ്പര്യങ്ങളും നിങ്ങളുടെ കാർഡായി പ്രവർത്തിക്കും.';

  @override
  String get startMatching => 'പൊരുത്തപ്പെടുത്തൽ ആരംഭിക്കുക';

  @override
  String get whoAreYouLookingFor => 'നിങ്ങൾ ആരെയാണ് അന്വേഷിക്കുന്നത്?';

  @override
  String get everyone => 'എല്ലാവരും';

  @override
  String get matchFound => '🔥 മത്സരം കണ്ടെത്തി!';

  @override
  String matchedWith(String name) {
    return 'നിങ്ങൾ $name എന്നതുമായി പൊരുത്തപ്പെട്ടു!';
  }

  @override
  String get startChattingDesc =>
      'നിങ്ങൾക്ക് സന്ദേശങ്ങളുടെ സ്ക്രീനിൽ ചാറ്റിംഗ് ആരംഭിക്കാം.';

  @override
  String get keepSwiping => 'സ്വൈപ്പുചെയ്യുന്നത് തുടരുക';

  @override
  String get writeMessageBtn => 'സന്ദേശം എഴുതുക';

  @override
  String get noOneLeft => 'ഇപ്പോൾ മത്സരങ്ങളൊന്നും അവശേഷിക്കുന്നില്ല.';

  @override
  String noOneInCat(String category) {
    return '$category-ൽ ആരെയും കണ്ടെത്തിയില്ല.';
  }

  @override
  String get resetHistoryRetry => 'ചരിത്രം പുനഃസജ്ജീകരിച്ച് വീണ്ടും ശ്രമിക്കുക';

  @override
  String get sameBookReason => 'ഒരേ പുസ്തകം വായിക്കുന്നു 📖';

  @override
  String get commonInterestsReason => 'പൊതു താൽപ്പര്യങ്ങൾ 🎭';

  @override
  String get discoverNewReason => 'പുതിയ ഒരാളെ കണ്ടെത്തൂ 👋';

  @override
  String get myLibrary => 'എൻ്റെ ലൈബ്രറി';

  @override
  String get downloads => 'ഡൗൺലോഡുകൾ';

  @override
  String get libraryEmpty =>
      'ലൈബ്രറി ശൂന്യമാണ്.\nപര്യവേക്ഷണത്തിൽ നിന്ന് സ്റ്റോറികൾ ചേർക്കുക!';

  @override
  String get downloadsEmpty =>
      'ഡൗൺലോഡുകളൊന്നുമില്ല.\nനിങ്ങൾക്ക് സ്റ്റോറി വിശദാംശങ്ങളിൽ നിന്ന് ഡൗൺലോഡ് ചെയ്യാം.';

  @override
  String get deletingAllNotifications =>
      'എല്ലാ അറിയിപ്പുകളും ഇല്ലാതാക്കുന്നു...';

  @override
  String get noNotificationsToDelete => 'ഇല്ലാതാക്കാൻ അറിയിപ്പുകളൊന്നുമില്ല.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count അറിയിപ്പുകൾ ഇല്ലാതാക്കി.';
  }

  @override
  String deleteError(String error) {
    return 'ഇല്ലാതാക്കുന്നതിൽ പിശക്: $error';
  }

  @override
  String get notifications => 'അറിയിപ്പുകൾ';

  @override
  String get deleteAllConfirm => 'എല്ലാം ഇല്ലാതാക്കുക';

  @override
  String get deleteAllWarning =>
      'എല്ലാ അറിയിപ്പുകളും ഇല്ലാതാക്കപ്പെടും. നിങ്ങൾക്ക് ഉറപ്പാണോ?';

  @override
  String get profileInfoMissing =>
      'പ്രൊഫൈൽ വിവരങ്ങൾ കാണുന്നില്ല. അറിയിപ്പ് രജിസ്ട്രേഷൻ പിശക്.';

  @override
  String get noNotifications => 'ഇതുവരെ അറിയിപ്പുകളൊന്നുമില്ല.';

  @override
  String get newChapterPrefix => 'പുതിയ അധ്യായം:';

  @override
  String get newInlineCommentTitle => 'പുതിയ ഇൻലൈൻ കമൻ്റ് 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name നിങ്ങളുടെ തിരഞ്ഞെടുപ്പിൽ അഭിപ്രായമിട്ടു.';
  }

  @override
  String get deleteAccountWarning =>
      'നിങ്ങൾ 30 ദിവസത്തിനുള്ളിൽ ലോഗിൻ ചെയ്താൽ, നിങ്ങളുടെ അക്കൗണ്ട് പുനഃസ്ഥാപിക്കാം.\n30 ദിവസത്തിന് ശേഷം, എല്ലാ ഡാറ്റയും ശാശ്വതമായി ഇല്ലാതാക്കപ്പെടും.';

  @override
  String get continueBtn => 'തുടരുക';

  @override
  String get securityCheck => 'സുരക്ഷാ പരിശോധന';

  @override
  String get enterPasswordConfirm => 'സ്ഥിരീകരിക്കാൻ പാസ്‌വേഡ് നൽകുക.';

  @override
  String get verificationRequest => 'വെരിഫിക്കേഷൻ അഭ്യർത്ഥന';

  @override
  String get verificationRequestDesc =>
      'നിങ്ങളുടെ അക്കൗണ്ട് യഥാർത്ഥവും ശ്രദ്ധേയവുമാണെന്ന് നിങ്ങൾ സ്ഥിരീകരിക്കുന്നുണ്ടോ?\n\nഅഡ്മിൻ പാനലിൽ ഒരു അഭ്യർത്ഥന സൃഷ്ടിക്കും.';

  @override
  String get submitApplication => 'അപേക്ഷ സമർപ്പിക്കുക';

  @override
  String get applicationSent => 'അപേക്ഷ വിജയകരമായി അയച്ചു!';

  @override
  String get verifiedAccount => 'പരിശോധിച്ചുറപ്പിച്ച അക്കൗണ്ട്';

  @override
  String get applicationUnderReview => 'അപേക്ഷ അവലോകനത്തിലാണ്';

  @override
  String get requestVerification => 'അഭ്യർത്ഥന പരിശോധന';

  @override
  String get account => 'അക്കൗണ്ട്';

  @override
  String get logout => 'പുറത്തുകടക്കുക';

  @override
  String get codexStore => 'കോഡെക്സ് സ്റ്റോർ 💎';

  @override
  String get webPaymentNotSupported => 'വെബ് പേയ്‌മെൻ്റ് പിന്തുണയ്ക്കുന്നില്ല';

  @override
  String get useMobileForCoins =>
      'നാണയങ്ങൾ വാങ്ങാനോ പരസ്യങ്ങൾ കാണാനോ ഞങ്ങളുടെ മൊബൈൽ ആപ്പ് ഉപയോഗിക്കുക.';

  @override
  String get paymentFailed => 'പേയ്‌മെൻ്റ് പരാജയപ്പെട്ടു.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'വിജയം! $amount നാണയങ്ങൾ ലോഡ് ചെയ്തു.';
  }

  @override
  String get freeCoin => 'സൗജന്യ നാണയം';

  @override
  String get watchAdEarnCoin => 'പരസ്യം കാണുക, ഒരു നാണയം നേടൂ!';

  @override
  String get watch => 'കാണുക';

  @override
  String get googlePlayPackages => 'Google Play പാക്കേജുകൾ';

  @override
  String get appStorePackages => 'ആപ്പ് സ്റ്റോർ പാക്കേജുകൾ';

  @override
  String get productNotFound => 'ഉൽപ്പന്നം കണ്ടെത്തിയില്ല.';

  @override
  String get storeConnectionFailed => 'സ്റ്റോർ കണക്ഷൻ പരാജയപ്പെട്ടു.';

  @override
  String get leaderboard => 'ലീഡർബോർഡ് 🏆';

  @override
  String get metricWord => 'വാക്ക്';

  @override
  String get metricRating => 'റേറ്റിംഗ്';

  @override
  String get metricFollower => 'അനുയായി';

  @override
  String shareImageText(String url) {
    return 'കോഡെക്സ് ആപ്പിൽ ഇത് പരിശോധിക്കുക: $url';
  }

  @override
  String get ended => 'അവസാനിച്ചു';

  @override
  String get continueReadingBtn => 'വായന തുടരുക';

  @override
  String get newMatchGreeting => 'ഇതൊരു മത്സരമാണ്! ഹലോ പറയൂ 👋';

  @override
  String get ongoing => 'നടന്നുകൊണ്ടിരിക്കുന്നു';

  @override
  String get newStory => 'പുതിയ കഥ';

  @override
  String get categorySelectLabel => 'വിഭാഗം തിരഞ്ഞെടുപ്പ്';

  @override
  String get youngAdult => 'യംഗ് അഡൾട്ട്';

  @override
  String get newAdult => 'പുതിയ മുതിർന്നവർ';

  @override
  String get adult => 'മുതിർന്നവർ';

  @override
  String get createStoryTitle => 'കഥ സൃഷ്ടിക്കുക';

  @override
  String get createButton => 'സൃഷ്ടിക്കുക';

  @override
  String get coverSelect => 'കവർ തിരഞ്ഞെടുക്കുക';

  @override
  String get pickCategory => 'വിഭാഗം തിരഞ്ഞെടുക്കുക';

  @override
  String get addCharacterLabel => 'പ്രതീകം ചേർക്കുക';

  @override
  String get targetAudienceLabel => 'ടാർഗെറ്റ് പ്രേക്ഷകർ';

  @override
  String get descriptionIntroLabel => 'ആമുഖം / വിവരണം';

  @override
  String get aiIntroButton => 'AI ഉപയോഗിച്ച് ആമുഖം എഴുതുക';

  @override
  String get introHint => 'നിങ്ങളുടെ കഥ ചുരുക്കമായി അവതരിപ്പിക്കുക...';

  @override
  String get addTagLabel => 'ടാഗ് ചേർക്കുക';

  @override
  String get copyrightsLabel => 'പകർപ്പവകാശം';

  @override
  String get copyrightTypeLabel => 'പകർപ്പവകാശ തരം';

  @override
  String get copyrightAcceptLabel =>
      'പകർപ്പവകാശങ്ങളും നിയമങ്ങളും ഞാൻ അംഗീകരിക്കുന്നു.';

  @override
  String get searchHint => 'പുസ്തകം, വിഷയം അല്ലെങ്കിൽ ടാഗ് തിരയുക...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName എന്നതിൽ തിരയുക...';
  }

  @override
  String get works => 'പ്രവർത്തിക്കുന്നു';

  @override
  String get woman => 'സ്ത്രീ';

  @override
  String get man => 'മനുഷ്യൻ';

  @override
  String get startChatting => 'ചാറ്റിംഗ് ആരംഭിക്കുക';

  @override
  String get matchScreenTitle => 'മാച്ച് സ്ക്രീൻ';

  @override
  String get filter => 'ഫിൽട്ടർ ചെയ്യുക';

  @override
  String get noMatchesLeft => 'മത്സരങ്ങളൊന്നും അവശേഷിക്കുന്നില്ല';

  @override
  String noMatchesFilter(String gender) {
    return '$gender-ൽ പൊരുത്തങ്ങളൊന്നുമില്ല';
  }

  @override
  String get resetHistory => 'ചരിത്രം പുനഃസജ്ജമാക്കുക';

  @override
  String get notSpecified => 'വ്യക്തമാക്കിയിട്ടില്ല';

  @override
  String get catAction => 'ആക്ഷൻ';

  @override
  String get catSciFi => 'സയൻസ് ഫിക്ഷൻ';

  @override
  String get catDystopia => 'ഡിസ്റ്റോപ്പിയൻ';

  @override
  String get catFantasy => 'ഫാൻ്റസി';

  @override
  String get catTeen => 'ടീൻ ഫിക്ഷൻ';

  @override
  String get catChickLit => 'ചിക്ക്ലിറ്റ്';

  @override
  String get catThriller => 'ത്രില്ലർ';

  @override
  String get catMystery => 'നിഗൂഢത';

  @override
  String get catHorror => 'ഹൊറർ';

  @override
  String get catWerewolf => 'വെർവുൾഫ്';

  @override
  String get catNonFiction => 'നോൺ-ഫിക്ഷൻ';

  @override
  String get catHumor => 'നർമ്മം';

  @override
  String get catParanormal => 'അസാധാരണമായ';

  @override
  String get catRomance => 'റൊമാൻസ്';

  @override
  String get catSpiritual => 'ആത്മീയ';

  @override
  String get catPoetry => 'കവിത';

  @override
  String get catHistorical => 'ഹിസ്റ്റോറിക്കൽ ഫിക്ഷൻ';

  @override
  String get catVampire => 'വാമ്പയർ';

  @override
  String get catLiterary => 'ലിറ്റററി ഫിക്ഷൻ';

  @override
  String get catFanfic => 'ഫാൻഫിക്';

  @override
  String get catDrama => 'നാടകം';

  @override
  String get catFuturistic => 'ഫ്യൂച്ചറിസ്റ്റിക്';

  @override
  String get catClassics => 'ക്ലാസിക്കുകൾ';

  @override
  String get catBiography => 'ജീവചരിത്രം';

  @override
  String get catPhilosophy => 'തത്വശാസ്ത്രം';

  @override
  String get catNovella => 'നോവൽ';

  @override
  String get cantStopReading => 'വായന നിർത്താൻ കഴിയില്ല';

  @override
  String get home => 'വീട്';

  @override
  String get explore => 'പര്യവേക്ഷണം ചെയ്യുക';

  @override
  String get write => 'എഴുതുക';

  @override
  String get library => 'ലൈബ്രറി';

  @override
  String get profile => 'പ്രൊഫൈൽ';

  @override
  String get writersOfTheWeek => 'ആഴ്ചയിലെ എഴുത്തുകാർ';

  @override
  String get downloaded => 'ഡൗൺലോഡ് ചെയ്തു';

  @override
  String get emptyLibrary =>
      'ലൈബ്രറി ശൂന്യം. പര്യവേക്ഷണത്തിൽ നിന്ന് പുതിയ സ്റ്റോറികൾ ചേർക്കുക.';

  @override
  String get emptyDownloads =>
      'ഇതുവരെ സ്‌റ്റോറികളൊന്നും ഡൗൺലോഡ് ചെയ്‌തിട്ടില്ല.';

  @override
  String get sendTip => 'നുറുങ്ങ് അയയ്ക്കുക';

  @override
  String get profileTitle => 'പ്രൊഫൈൽ';

  @override
  String get followers => 'പിന്തുടരുന്നവർ';

  @override
  String get following => 'പിന്തുടരുന്നു';

  @override
  String get readingLists => 'ശേഖരങ്ങൾ';

  @override
  String get aboutMe => 'എന്നെ കുറിച്ച്';

  @override
  String get joined => 'ചേർന്നു';

  @override
  String get logOut => 'പുറത്തുകടക്കുക';

  @override
  String get deleteAccount => 'അക്കൗണ്ട് ഇല്ലാതാക്കുക';

  @override
  String get noWorksYet => 'ഇതുവരെ വർക്കുകളൊന്നും പങ്കിട്ടിട്ടില്ല.';

  @override
  String get noReadingLists =>
      'ഇതുവരെ വായന ലിസ്‌റ്റുകളൊന്നും സൃഷ്‌ടിച്ചിട്ടില്ല.';

  @override
  String get editProfileTitle => 'പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get changeProfilePhoto => 'പ്രൊഫൈൽ ഫോട്ടോ മാറ്റുക';

  @override
  String get changeCoverPhoto => 'മുഖചിത്രം മാറ്റുക';

  @override
  String get enterUsername => 'ഉപയോക്തൃനാമം നൽകുക';

  @override
  String get bioHint => 'നിങ്ങളെത്തന്നെ ചുരുക്കി വിവരിക്കുക...';

  @override
  String get websiteHint => 'വെബ്സൈറ്റ് അല്ലെങ്കിൽ സോഷ്യൽ മീഡിയ ലിങ്ക്';

  @override
  String get locationHint => 'നഗരം, രാജ്യം';

  @override
  String get saveChanges => 'മാറ്റങ്ങൾ സംരക്ഷിക്കുക';

  @override
  String get profileUpdated => 'പ്രൊഫൈൽ വിജയകരമായി അപ്ഡേറ്റ് ചെയ്തു!';

  @override
  String get uploadingImage => 'ചിത്രം അപ്‌ലോഡ് ചെയ്യുന്നു...';

  @override
  String get imageUploadError => 'ചിത്രം അപ്‌ലോഡ് ചെയ്യുന്നതിൽ പിശക്.';

  @override
  String get enterValidUrl => 'ദയവായി സാധുവായ ഒരു URL നൽകുക.';

  @override
  String get createdBoards => 'ബോർഡുകൾ സൃഷ്ടിച്ചു';

  @override
  String get earnedBadges => 'സമ്പാദിച്ച ബാഡ്ജുകൾ';

  @override
  String get totalPoints => 'ആകെ പോയിൻ്റുകൾ';

  @override
  String get userBio => 'ഉപയോക്തൃ ബയോ';

  @override
  String get noBadgesYet => 'ഇതുവരെ ബാഡ്ജുകളൊന്നും നേടിയിട്ടില്ല.';

  @override
  String get supportButton => 'പിന്തുണ';

  @override
  String get sendGift => 'സമ്മാനം അയയ്ക്കുക';

  @override
  String get gift => 'സമ്മാനം';

  @override
  String get supportConfirmTitle => 'പിന്തുണ എഴുത്തുകാരൻ';

  @override
  String get supportConfirmMsg =>
      'ഈ സ്റ്റോറിയെ പിന്തുണയ്ക്കാൻ നിങ്ങൾക്ക് നാണയങ്ങൾ അയയ്ക്കാൻ താൽപ്പര്യമുണ്ടോ?';

  @override
  String get giftSentThanks => 'നിങ്ങളുടെ പിന്തുണയ്ക്ക് നന്ദി! 🎁';

  @override
  String get onlineStatus => 'ഓൺലൈൻ';

  @override
  String get offlineStatus => 'ഓഫ്‌ലൈൻ';

  @override
  String get typingStatus => 'ടൈപ്പ് ചെയ്യുന്നു...';

  @override
  String lastSeen(String time) {
    return 'അവസാനം കണ്ടത്: $time';
  }

  @override
  String get typeSomething => 'എന്തെങ്കിലും ടൈപ്പ് ചെയ്യുക...';

  @override
  String get deleteChatTitle => 'ചാറ്റ് ഇല്ലാതാക്കുക';

  @override
  String get deleteChatConfirm =>
      'ഈ ചാറ്റ് ശാശ്വതമായി ഇല്ലാതാക്കപ്പെടും. നിങ്ങൾക്ക് ഉറപ്പാണോ?';

  @override
  String get blockUserTitle => 'ഉപയോക്താവിനെ തടയുക';

  @override
  String get blockUserConfirm => 'ഈ ഉപയോക്താവിനെ തടയണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get muteNotifications => 'അറിയിപ്പുകൾ നിശബ്ദമാക്കുക';

  @override
  String get unmuteNotifications => 'അറിയിപ്പുകൾ അൺമ്യൂട്ട് ചെയ്യുക';

  @override
  String get yesterday => 'ഇന്നലെ';

  @override
  String get audioMessage => 'ഓഡിയോ സന്ദേശം';

  @override
  String get videoMessage => 'വീഡിയോ';

  @override
  String get fileMessage => 'ഫയൽ';

  @override
  String get markAllRead => 'എല്ലാം വായിച്ചതായി അടയാളപ്പെടുത്തുക';

  @override
  String get clearAll => 'എല്ലാം മായ്‌ക്കുക';

  @override
  String get notificationSettings => 'അറിയിപ്പ് ക്രമീകരണങ്ങൾ';

  @override
  String newFollowerNotif(String name) {
    return '$name നിങ്ങളെ പിന്തുടരാൻ തുടങ്ങി.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name നിങ്ങളുടെ സ്റ്റോറി ഇഷ്ടപ്പെട്ടു: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name നിങ്ങളുടെ സ്റ്റോറിയിൽ അഭിപ്രായമിട്ടു.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'പുതിയ അധ്യായം';
  }

  @override
  String get systemMessage => 'സിസ്റ്റം സന്ദേശം';

  @override
  String get earlier => 'നേരത്തെ';

  @override
  String get newNotif => 'പുതിയത്';

  @override
  String get monthlyRank => 'പ്രതിമാസ റാങ്ക്';

  @override
  String get allTimeRank => 'എല്ലാ സമയത്തും';

  @override
  String get topWriters => 'മുൻനിര എഴുത്തുകാർ';

  @override
  String get topReaders => 'മുൻനിര വായനക്കാർ';

  @override
  String get rankColumn => 'റാങ്ക്';

  @override
  String get scoreColumn => 'സ്കോർ';

  @override
  String get userColumn => 'ഉപയോക്താവ്';

  @override
  String get retention => 'നിലനിർത്തൽ';

  @override
  String get audience => 'പ്രേക്ഷകർ';

  @override
  String get avgReadingTime => 'ശരാശരി വായന സമയം';

  @override
  String get readerRetention => 'വായനക്കാരനെ നിലനിർത്തൽ';

  @override
  String get ageGroups => 'പ്രായ ഗ്രൂപ്പുകൾ';

  @override
  String get dailyReadsTitle => 'പ്രതിദിന വായനകൾ (കഴിഞ്ഞ 14 ദിവസം)';

  @override
  String get noDailyData => 'ഇതുവരെ പ്രതിദിന ഡാറ്റയില്ല.';

  @override
  String get dailyDataDesc =>
      'വായന ആരംഭിക്കുമ്പോൾ നിങ്ങൾ തീയതി അടിസ്ഥാനമാക്കിയുള്ള ഗ്രാഫ് ഇവിടെ കാണും.';

  @override
  String get noReadingData => 'ഇതുവരെ ഡാറ്റ റീഡിംഗ് ഇല്ല.';

  @override
  String get readingDataDesc =>
      'വായനക്കാർ അധ്യായങ്ങൾ വായിക്കുമ്പോൾ ഗ്രാഫ് ദൃശ്യമാകും.';

  @override
  String get realReadingStats =>
      'അധ്യായമനുസരിച്ച് യഥാർത്ഥ വായന സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get noAudienceData => 'മതിയായ പ്രേക്ഷക ഡാറ്റ ഇല്ല.';

  @override
  String get audienceDataDesc =>
      'പ്രേക്ഷകർ വർദ്ധിക്കുന്നതിനനുസരിച്ച് ഡാറ്റ ദൃശ്യമാകും.';

  @override
  String get writerSubscription => 'റൈറ്റർ സബ്സ്ക്രിപ്ഷൻ';

  @override
  String get subscribe => 'SUBSCRIBE ചെയ്യുക';

  @override
  String get subscribed => 'സബ്സ്ക്രൈബ് ചെയ്തു';

  @override
  String subscriptionInfo(int amount) {
    return 'സബ്സ്ക്രിപ്ഷൻ: $amount നാണയങ്ങൾ / മാസം';
  }

  @override
  String get subscribeConfirm => 'നിങ്ങൾക്ക് വരിക്കാരാകണോ?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'പ്രതിമാസം സബ്‌സ്‌ക്രൈബുചെയ്‌ത് $name രചയിതാവിനെ പിന്തുണയ്ക്കുക.\n\nവില: $name നാണയങ്ങൾ';
  }

  @override
  String get insufficientCoinsSub => 'അപര്യാപ്തമായ ബാലൻസ്. സ്റ്റോറിൽ പോകണോ?';

  @override
  String get subscriptionSuccess => 'സബ്സ്ക്രൈബ് ചെയ്തു!';

  @override
  String get subscriptionRevenue =>
      'വരുമാന നേട്ടത്തിൽ നിന്ന് പ്രയോജനം ലഭിക്കും';

  @override
  String get shareQuote => 'ഉദ്ധരണി പങ്കിടുക';

  @override
  String get shareAsImage => 'ചിത്രമായി പങ്കിടുക';

  @override
  String get shareOnInstagram => 'പങ്കിടുക';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle എന്നതിൽ നിന്നുള്ള ഉദ്ധരണി...';
  }

  @override
  String get codexOriginal => 'കോഡെക്സ് ഒറിജിനൽ';

  @override
  String get subscriptionApply => 'സബ്സ്ക്രൈബർ രചയിതാവിൻ്റെ അപേക്ഷ';

  @override
  String get subscriptionActive => 'സബ്സ്ക്രിപ്ഷൻ സജീവമാണ്';

  @override
  String get subscriptionPending =>
      'സബ്‌സ്‌ക്രിപ്‌ഷൻ അപേക്ഷ തീർച്ചപ്പെടുത്തിയിട്ടില്ല';

  @override
  String get subscriptionDialogTitle => 'സബ്സ്ക്രിപ്ഷൻ അപേക്ഷ';

  @override
  String get subscriptionRequirementMsg =>
      'വരുമാനം നേടുന്നതിനും സബ്‌സ്‌ക്രിപ്‌ഷനുകൾ തുറക്കുന്നതിനും, നിങ്ങൾ പാലിക്കണം:';

  @override
  String get subscriptionRequirement1 =>
      'കുറഞ്ഞത് ഒരു പുസ്തകമെങ്കിലും പ്രസിദ്ധീകരിക്കുക';

  @override
  String get subscriptionRequirement2 => 'ആകെ 10,000 വായനകൾ';

  @override
  String get verificationRequirement3 => '1,000 അനുയായികൾ';

  @override
  String get verificationRequirementMsg =>
      'പരിശോധിച്ച ബാഡ്‌ജിനായി (ബ്ലൂ ടിക്ക്), നിങ്ങൾ കാണണം:';

  @override
  String get verificationApply => 'അക്കൗണ്ട് സ്ഥിരീകരണ അപേക്ഷ';

  @override
  String get verificationPending => 'പരിശോധനാ അപേക്ഷ തീർച്ചപ്പെടുത്തിയിട്ടില്ല';

  @override
  String get verificationActive => 'പരിശോധിച്ച അക്കൗണ്ട്';

  @override
  String get sendApplication => 'അപേക്ഷ സമർപ്പിക്കുക';

  @override
  String get cleanupFeatured => 'അസാധുവായ എൻട്രികൾ വൃത്തിയാക്കുക';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count അസാധുവായ എൻട്രികൾ വൃത്തിയാക്കി.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name-ലേക്ക് സബ്‌സ്‌ക്രൈബുചെയ്യുക!';
  }

  @override
  String get subscribeBenefit =>
      'എക്സ്ക്ലൂസീവ് ഉള്ളടക്കം ആക്സസ് ചെയ്ത് നിങ്ങളുടെ രചയിതാവിനെ പിന്തുണയ്ക്കുക.';

  @override
  String get startSubscription => 'സബ്‌സ്‌ക്രിപ്‌ഷൻ ആരംഭിക്കുക';

  @override
  String get searchPlaceholder => 'പുസ്തകമോ രചയിതാവോ തിരയുക...';

  @override
  String get noResultsFound => 'ഫലങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get offlineSyncError => 'ഓഫ്‌ലൈൻ ഡാറ്റ സമന്വയം പരാജയപ്പെട്ടു.';

  @override
  String get minWithdrawLimit => 'ഏറ്റവും കുറഞ്ഞ പിൻവലിക്കൽ പരിധി';

  @override
  String get minWithdrawLimitShort => 'മിനി. പിൻവലിക്കുക';

  @override
  String get insufficientLimit => 'അപര്യാപ്തമായ പരിധി';

  @override
  String get giftAndSales => 'സമ്മാനങ്ങളും ചാപ്റ്റർ വിൽപ്പനയും';

  @override
  String get subscriptionEarnings => 'സബ്സ്ക്രിപ്ഷൻ വരുമാനം';

  @override
  String get grossEarnings => 'മൊത്ത വരുമാനം:';

  @override
  String get deductionRate => 'കിഴിവ് നിരക്ക്:';

  @override
  String get netEarnings => 'മൊത്തം വരുമാനം:';

  @override
  String get subscriptionIncome => 'സബ്സ്ക്രിപ്ഷൻ വരുമാനം';

  @override
  String get chapterSaleIncome => 'അധ്യായം വിൽപ്പന വരുമാനം';

  @override
  String get unknownReader => 'അജ്ഞാത വായനക്കാരൻ';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ഐഡി';

  @override
  String get sponsoredAd => 'സ്പോൺസർ ചെയ്ത പരസ്യം';

  @override
  String get adDescription =>
      'പ്രീമിയം ലഭിക്കുന്നതിലൂടെ പരസ്യങ്ങൾ നീക്കം ചെയ്യുക!';

  @override
  String get lookNow => 'ഇപ്പോൾ പരിശോധിക്കുക';

  @override
  String crossedPathMsg(String roadName) {
    return 'നിങ്ങൾ $roadName-ൽ പാതകൾ കടന്നു';
  }

  @override
  String get reportUser => 'ഉപയോക്താവിനെ റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get reportReasonDesc => 'ദയവായി നിങ്ങളുടെ കാരണം പറയുക:';

  @override
  String get reason => 'കാരണം...';

  @override
  String get userUnblocked => 'ഉപയോക്താവിനെ തടഞ്ഞത് മാറ്റി.';

  @override
  String get youBlockedThisUser =>
      'നിങ്ങൾ ഈ ഉപയോക്താവിനെ തടഞ്ഞു. സന്ദേശം അയയ്ക്കാൻ കഴിയില്ല.';

  @override
  String get editMessage => 'എഡിറ്റ് ചെയ്യുക';

  @override
  String get deleteMessage => 'സന്ദേശം ഇല്ലാതാക്കുക';

  @override
  String get replyMessage => 'മറുപടി നൽകുക';

  @override
  String get messageDeleted => 'ഈ സന്ദേശം ഇല്ലാതാക്കി';

  @override
  String get messageEdited => '(എഡിറ്റഡ്)';

  @override
  String get you => 'നിങ്ങൾ';

  @override
  String get privacyPolicyTitle => 'സ്വകാര്യതാ നയം';

  @override
  String get termsOfUseTitle => 'ഉപയോഗ നിബന്ധനകൾ';

  @override
  String get privacyPolicyContent =>
      'സ്വകാര്യതാ നയവും ഡാറ്റ പരിരക്ഷയും\nഅവസാനം അപ്ഡേറ്റ് ചെയ്തത്: ഡിസംബർ 27, 2025\n\n1. ആമുഖം\nകോഡെക്സ് (\"അപ്ലിക്കേഷൻ\", \"ഞങ്ങൾ\"), ഞങ്ങളുടെ ഉപയോക്താക്കളുടെ (\"ഉപയോക്താവ്\", \"നിങ്ങൾ\") സ്വകാര്യത സംരക്ഷിക്കാൻ പ്രതിജ്ഞാബദ്ധമാണ്. നിങ്ങൾ ഞങ്ങളുടെ മൊബൈൽ ആപ്ലിക്കേഷൻ ഉപയോഗിക്കുമ്പോൾ നിങ്ങളുടെ സ്വകാര്യ ഡാറ്റ എങ്ങനെ ശേഖരിക്കപ്പെടുന്നു, പ്രോസസ്സ് ചെയ്യുന്നു, സംഭരിക്കുന്നു, പങ്കിടുന്നു എന്ന് ഈ സ്വകാര്യതാ നയം വിശദമായി വിശദീകരിക്കുന്നു.\n\n2. ഡാറ്റ ശേഖരിച്ചു\nഞങ്ങളുടെ സേവനങ്ങൾ നൽകുന്നതിനും മെച്ചപ്പെടുത്തുന്നതിനും, ഞങ്ങൾ ഇനിപ്പറയുന്ന തരത്തിലുള്ള ഡാറ്റ ശേഖരിക്കുന്നു:\n\nഎ. നിങ്ങൾ നൽകുന്ന വിവരങ്ങൾ:\n• അക്കൗണ്ട് വിവരങ്ങൾ: ഇമെയിൽ വിലാസം, ഉപയോക്തൃനാമം, പാസ്‌വേഡ് (എൻക്രിപ്റ്റ് ചെയ്‌തത്), രജിസ്‌ട്രേഷൻ സമയത്ത് നൽകിയ പ്രൊഫൈൽ ഫോട്ടോ.\n• ഉപയോക്തൃ ഉള്ളടക്കം (UGC): എഴുതിയ കഥകൾ, പുസ്‌തകങ്ങൾ, അധ്യായ ഉള്ളടക്കം, അഭിപ്രായങ്ങൾ, ഇൻലൈൻ അഭിപ്രായങ്ങൾ, വായനാ ലിസ്‌റ്റുകൾ എന്നിവ സൃഷ്‌ടിച്ചു.\n• ആശയവിനിമയം: ഞങ്ങളുടെ പിന്തുണാ ടീമുമായുള്ള കത്തിടപാടുകൾ.\n\nബി. സ്വയമേവ ശേഖരിച്ച വിവരങ്ങൾ:\n• ഉപകരണ വിവരം: ഉപകരണ മോഡൽ, ഓപ്പറേറ്റിംഗ് സിസ്റ്റം പതിപ്പ്, അദ്വിതീയ ഉപകരണ ഐഡൻ്റിഫയറുകൾ (ഉപകരണ ഐഡി), IP വിലാസം.\n• ഉപയോഗ ഡാറ്റ: വായനാ ദൈർഘ്യം, കണ്ട പേജുകൾ, ക്ലിക്കുകൾ, ഇടപെടലുകൾ, ഇൻ-ആപ്പ് നാവിഗേഷൻ ചരിത്രം.\n• ലൊക്കേഷൻ ഡാറ്റ: അനലിറ്റിക്‌സിന് പൊതുവായ ലൊക്കേഷൻ ഡാറ്റ (രാജ്യം/നഗര തലം) ഉപയോഗിച്ചേക്കാം (കൃത്യമായ ജിപിഎസ് ട്രാക്കിംഗ് ഇല്ല).\n\n3. ഡാറ്റ ഉപയോഗത്തിൻ്റെ ഉദ്ദേശ്യം\nഇനിപ്പറയുന്ന ആവശ്യങ്ങൾക്കായി ഞങ്ങൾ ശേഖരിച്ച ഡാറ്റ ഉപയോഗിക്കുന്നു:\n• സേവന വ്യവസ്ഥ: പ്രധാന സവിശേഷതകൾ നൽകുന്നതിന് (കഥകൾ വായിക്കൽ/എഴുതുക).\n• വ്യക്തിപരമാക്കൽ: നിങ്ങളുടെ താൽപ്പര്യങ്ങൾക്ക് അനുയോജ്യമായ പുസ്തകങ്ങൾ ശുപാർശ ചെയ്യുന്നതിനും പ്രസക്തമായ പരസ്യങ്ങൾ പ്രദർശിപ്പിക്കുന്നതിനും.\n• സുരക്ഷ: വഞ്ചന തടയുന്നതിനും സ്പാം ഉള്ളടക്കം തടയുന്നതിനും അക്കൗണ്ട് ആക്സസ് സുരക്ഷിതമാക്കുന്നതിനും.\n• അനലിറ്റിക്സ്: ആപ്ലിക്കേഷൻ പ്രകടനം അളക്കുന്നതിനും ബഗുകൾ പരിഹരിക്കുന്നതിനും.\n• നിയമപരമായ ബാധ്യതകൾ: നിയമപരമായ അഭ്യർത്ഥനകളോട് പ്രതികരിക്കാൻ.\n\n4. മൂന്നാം കക്ഷി സേവനങ്ങളും പങ്കിടലും\nആപ്ലിക്കേഷൻ പ്രവർത്തനത്തിനായി നിങ്ങളുടെ ഡാറ്റ ഇനിപ്പറയുന്ന വിശ്വസ്ത മൂന്നാം കക്ഷി സേവന ദാതാക്കളുമായി പങ്കിട്ടേക്കാം:\n\n• Google ഫയർബേസ്:\n  - പ്രാമാണീകരണം: സുരക്ഷിത ഐഡൻ്റിറ്റി പ്രാമാണീകരണത്തിനായി.\n  - ഫയർസ്റ്റോറും സ്റ്റോറേജും: നിങ്ങളുടെ ഡാറ്റയും ചിത്രങ്ങളും ക്ലൗഡിൽ സംഭരിക്കുന്നതിന്.\n  - അനലിറ്റിക്സ്: ഉപയോഗ സ്ഥിതിവിവരക്കണക്കുകൾ അജ്ഞാതമായി വിശകലനം ചെയ്യാൻ.\n  - ക്രാഷ്ലൈറ്റിക്സ്: ആപ്ലിക്കേഷൻ ക്രാഷ് റിപ്പോർട്ടുകൾ പരിശോധിക്കാൻ.\n\n• Google AdMob:\n  - ആപ്പിൽ വ്യക്തിഗതമാക്കിയ പരസ്യങ്ങൾ നൽകുന്നതിന് ഉപകരണ ഐഡൻ്റിഫയറുകൾ (പരസ്യം ചെയ്യൽ ഐഡി) ഉപയോഗിക്കുന്നു.\n\n5. ഡാറ്റ സെക്യൂരിറ്റി\nനിങ്ങളുടെ ഡാറ്റ ഇൻഡസ്ട്രി-സ്റ്റാൻഡേർഡ് സെക്യൂരിറ്റി പ്രോട്ടോക്കോളുകൾ (SSL/TLS എൻക്രിപ്ഷൻ) മുഖേന പരിരക്ഷിക്കുകയും സുരക്ഷിതമായ Firebase സെർവറുകളിൽ സംഭരിക്കുകയും ചെയ്യുന്നു. എന്നിരുന്നാലും, ഇൻ്റർനെറ്റിലൂടെയുള്ള ഒരു പ്രക്ഷേപണവും 100% സുരക്ഷിതമാണെന്ന് ഉറപ്പുനൽകാൻ കഴിയില്ല.\n\n6. കുട്ടികളുടെ സ്വകാര്യത\nഞങ്ങളുടെ അപേക്ഷ 13 വയസ്സിന് താഴെയുള്ള കുട്ടികളെ ഉദ്ദേശിച്ചുള്ളതല്ല. 13 വയസ്സിന് താഴെയുള്ള ഒരു കുട്ടിയിൽ നിന്ന് ഞങ്ങൾ ബോധപൂർവ്വം വ്യക്തിഗത ഡാറ്റ ശേഖരിച്ചതായി കണ്ടെത്തിയാൽ, ഞങ്ങൾ അത് ഉടനടി ഇല്ലാതാക്കും.\n\n7. ഡാറ്റ ഇല്ലാതാക്കൽ (അക്കൗണ്ട് ഇല്ലാതാക്കൽ)\nക്രമീകരണങ്ങളിലെ \"അക്കൗണ്ട് ഇല്ലാതാക്കുക\" ഓപ്ഷൻ ഉപയോഗിച്ച് ഉപയോക്താക്കൾക്ക് എപ്പോൾ വേണമെങ്കിലും അവരുടെ അക്കൗണ്ടും എല്ലാ സ്വകാര്യ വിവരങ്ങളും ശാശ്വതമായി ഇല്ലാതാക്കാം. ഇല്ലാതാക്കൽ പ്രക്രിയ മാറ്റാനാവാത്തതാണ്, കൂടാതെ എല്ലാ ഉള്ളടക്കവും (കഥകൾ, അഭിപ്രായങ്ങൾ) ഡാറ്റാബേസിൽ നിന്ന് നീക്കം ചെയ്യുകയോ അജ്ഞാതമാക്കുകയോ ചെയ്യുന്നു.\n\n8. ഞങ്ങളെ ബന്ധപ്പെടുക\nഈ നയത്തെക്കുറിച്ച് നിങ്ങൾക്ക് ചോദ്യങ്ങളുണ്ടെങ്കിൽ, ദയവായി ഞങ്ങളെ ബന്ധപ്പെടുക:\nഇമെയിൽ: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'ഉപയോഗ നിബന്ധനകൾ (EULA)\nഅവസാനം അപ്ഡേറ്റ് ചെയ്തത്: ഡിസംബർ 27, 2025\n\n1. പാർട്ടികളും സ്വീകാര്യതയും\nകോഡെക്‌സ് ആപ്ലിക്കേഷനും (\"ഉപയോക്താവ്\") കോഡെക്സും (\"കമ്പനി\") ഡൗൺലോഡ് ചെയ്യുകയും ഉപയോഗിക്കുകയും ചെയ്യുന്ന ഏതൊരാളും തമ്മിലുള്ള ഒരു ബന്ധിത കരാറാണ് ഈ ഉപയോഗ നിബന്ധനകൾ. ആപ്ലിക്കേഷൻ ഉപയോഗിക്കുന്നതിലൂടെ, നിങ്ങൾ ഈ നിബന്ധനകൾ അംഗീകരിക്കുന്നു.\n\n2. അക്കൗണ്ട് സെക്യൂരിറ്റി\n• ഉപയോക്താക്കൾ അവരുടെ അക്കൗണ്ട് സുരക്ഷയ്ക്ക് വ്യക്തിപരമായി ഉത്തരവാദികളാണ്.\n• പാസ്‌വേഡ് പങ്കിടുന്നത് കർശനമായി നിരോധിച്ചിരിക്കുന്നു.\n• മറ്റുള്ളവരുടെ പേരിൽ അക്കൗണ്ടുകൾ സൃഷ്ടിക്കുന്നതോ ആൾമാറാട്ട അക്കൗണ്ടുകളോ അനുവദനീയമല്ല.\n\n3. ഉള്ളടക്ക നയവും ഉപയോക്തൃ പെരുമാറ്റവും (UGC)\nഉള്ളടക്കം നിർമ്മിക്കാൻ കോഡെക്സ് ഉപയോക്താക്കളെ അനുവദിക്കുന്നു. ഇനിപ്പറയുന്ന പ്രവർത്തനങ്ങൾ കർശനമായി നിരോധിച്ചിരിക്കുന്നു, ഇത് സ്ഥിരമായ അക്കൗണ്ട് അവസാനിപ്പിക്കുന്നതിന് (നിരോധിക്കുന്നതിന്) കാരണമാകും:\n\nഎ. നിരോധിത ഉള്ളടക്കം:\n• വിദ്വേഷ സംഭാഷണം: വംശം, മതം, ലിംഗഭേദം, ലൈംഗിക ആഭിമുഖ്യം അല്ലെങ്കിൽ വംശീയ ഉത്ഭവം എന്നിവയെ അടിസ്ഥാനമാക്കിയുള്ള വിവേചനവും അപമാനവും.\n• അക്രമവും ഭീഷണിപ്പെടുത്തലും: ഭീഷണികൾ, ഉപദ്രവിക്കൽ, ആത്മഹത്യാ പ്രോത്സാഹനം, അല്ലെങ്കിൽ അങ്ങേയറ്റത്തെ അക്രമം അടങ്ങിയ ടെക്സ്റ്റുകൾ.\n• അശ്ലീലസാഹിത്യം: വ്യക്തമായ ലൈംഗിക സാമഗ്രികളും കുട്ടികളെ ദുരുപയോഗം ചെയ്യുന്ന ഉള്ളടക്കവും.\n• നിയമവിരുദ്ധ പ്രവർത്തനങ്ങൾ: മയക്കുമരുന്ന് കടത്ത്, ആയുധ വിൽപ്പന, അല്ലെങ്കിൽ കുറ്റകൃത്യത്തിന് പ്രേരണ.\n\nബി. സ്പാമും കൃത്രിമത്വവും:\n• ആവർത്തിച്ചുള്ള അഭിപ്രായങ്ങൾ, വ്യാജ വായനയുടെ എണ്ണം അല്ലെങ്കിൽ സിസ്റ്റം കൃത്രിമത്വം.\n\n4. ബൗദ്ധിക സ്വത്തും പകർപ്പവകാശവും\n• രചയിതാവിൻ്റെ അവകാശങ്ങൾ: കോഡക്സിൽ എഴുതിയ കഥകളുടെയും പുസ്തകങ്ങളുടെയും പകർപ്പവകാശം 100% നിങ്ങൾക്കുള്ളതാണ്. നിങ്ങളുടെ ജോലിയുടെ മേൽ യാതൊരു ഉടമസ്ഥാവകാശവും കോഡെക്സ് അവകാശപ്പെടുന്നില്ല.\n• ലൈസൻസ് ഗ്രാൻ്റ്: ആപ്പിലേക്ക് ഉള്ളടക്കം അപ്‌ലോഡ് ചെയ്യുന്നതിലൂടെ, ആപ്പിനുള്ളിൽ ഈ ഉള്ളടക്കം പ്രദർശിപ്പിക്കാനും പ്രസിദ്ധീകരിക്കാനും പ്രമോട്ട് ചെയ്യാനും സംഭരിക്കാനും ലോകമെമ്പാടുമുള്ള റോയൽറ്റി രഹിത ലൈസൻസ് നിങ്ങൾ കോഡെക്സിന് നൽകുന്നു.\n• പകർപ്പവകാശ ലംഘനം: അനുമതിയില്ലാതെ മറ്റൊരാളുടെ സൃഷ്ടി പകർത്തുന്നത് (കോപ്പിയടി) നിരോധിച്ചിരിക്കുന്നു. ലംഘനം നടത്തുന്ന ഉള്ളടക്കം നീക്കം ചെയ്യപ്പെടും, ആവർത്തിച്ചുള്ള കുറ്റവാളികളുടെ അക്കൗണ്ടുകൾ അടയ്‌ക്കും.\n\n5. സബ്‌സ്‌ക്രിപ്‌ഷനും വെർച്വൽ ഉൽപ്പന്നങ്ങളും (കോയിൻ)\n• കോയിൻ സിസ്റ്റം: ആപ്പിൽ വാങ്ങിയ \"കോയിനുകൾ\" വെർച്വൽ ഉൽപ്പന്നങ്ങളാണ്, യഥാർത്ഥ കറൻസിയല്ല.\n• റീഫണ്ട് നയം: ഡിജിറ്റൽ സാധനങ്ങളുടെ സ്വഭാവം കാരണം, കോയിൻ വാങ്ങലുകൾ റീഫണ്ട് ചെയ്യാനാകില്ല.\n• വരുമാന മാതൃക: കോഡെക്‌സ് നിശ്ചയിച്ചിട്ടുള്ള നിയമങ്ങൾക്കും പരിധികൾക്കും ഉള്ളിൽ സബ്‌സ്‌ക്രിപ്‌ഷൻ സംവിധാനത്തിലൂടെ നേടിയ പേഔട്ടുകൾ രചയിതാക്കൾക്ക് അഭ്യർത്ഥിക്കാം.\n\n6. നിരാകരണം\nആപ്ലിക്കേഷൻ നൽകിയിരിക്കുന്നത് \"അതുപോലെയാണ്\". കോഡെക്‌സ് തടസ്സമില്ലാത്തതോ പിശകുകളില്ലാത്തതോ ആയ പ്രവർത്തനത്തിനോ എല്ലാ നഷ്ടങ്ങളിൽ നിന്നുമുള്ള ഡാറ്റ സംരക്ഷണത്തിനോ ഉറപ്പുനൽകുന്നില്ല. ഉപയോക്താവ് പങ്കിട്ട ഉള്ളടക്കത്തിന് കോഡെക്‌സിന് ബാധ്യതയില്ല.\n\n7. മാറ്റങ്ങൾ\nഎപ്പോൾ വേണമെങ്കിലും ഈ നിബന്ധനകൾ അപ്‌ഡേറ്റ് ചെയ്യാനുള്ള അവകാശം കോഡെക്‌സിനുണ്ട്. പ്രധാന മാറ്റങ്ങൾ അപ്ലിക്കേഷനിൽ അറിയിക്കും.';

  @override
  String get genreTraveler => 'ജെനർ ട്രാവലർ';

  @override
  String get marathonRunner => 'മാരത്തൺ റണ്ണർ';

  @override
  String get speedReader => 'സ്പീഡ് റീഡർ';

  @override
  String get libraryWorm => 'ലൈബ്രറി വേം';

  @override
  String get loyalReader => 'വിശ്വസ്ത വായനക്കാരൻ';

  @override
  String get consistencyKing => 'സ്ഥിരത രാജാവ്';

  @override
  String get bestSeller => 'ബെസ്റ്റ് സെല്ലർ';

  @override
  String get lordOfWords => 'വാക്കുകളുടെ നാഥൻ';

  @override
  String get firstStep => 'ആദ്യ ഘട്ടം';

  @override
  String get sharer => 'പങ്കിടുന്നയാൾ';

  @override
  String get patron => 'രക്ഷാധികാരി';

  @override
  String get founder => 'സ്ഥാപക അംഗം';

  @override
  String get level => 'ലെവൽ';

  @override
  String get locked => 'ലോക്ക് ചെയ്തു';

  @override
  String get writersOfTheDay => 'ഈ ദിവസത്തെ എഴുത്തുകാർ';

  @override
  String get noCommentsYet => 'ഇതുവരെ അഭിപ്രായങ്ങളൊന്നുമില്ല.';

  @override
  String get storyWorld => 'കഥ ലോകം';

  @override
  String get exploreStoryWorld => 'സ്റ്റോറി വേൾഡ് പര്യവേക്ഷണം ചെയ്യുക';

  @override
  String get worldAndGlossary => 'വേൾഡ് & ഗ്ലോസറി';

  @override
  String get timeline => 'ടൈംലൈൻ';

  @override
  String get addCharacter => 'പ്രതീകം ചേർക്കുക';

  @override
  String get editCharacter => 'പ്രതീകം എഡിറ്റ് ചെയ്യുക';

  @override
  String get charNameLabel => 'പേര്';

  @override
  String get charRoleLabel => 'വേഷം (ഉദാ: നായകൻ)';

  @override
  String get charDescLabel => 'സ്വഭാവഗുണങ്ങൾ/വ്യക്തിത്വം';

  @override
  String get noCharactersYet => 'ഇതുവരെ പ്രതീകങ്ങളൊന്നും ചേർത്തിട്ടില്ല.';

  @override
  String get unnamed => 'പേരില്ല';

  @override
  String get newEntry => 'പുതിയ എൻട്രി';

  @override
  String get termNameLabel => 'ടേം പേര്';

  @override
  String get descriptionLabel => 'വിവരണം';

  @override
  String get typeLocation => 'സ്ഥാനം';

  @override
  String get typeTerm => 'കാലാവധി';

  @override
  String get typeLocationLabel => 'സ്ഥാനം';

  @override
  String get typeTermLabel => 'കാലാവധി';

  @override
  String get typeItem => 'ഇനം';

  @override
  String get typeMagic => 'മാന്ത്രികത';

  @override
  String get noDescription => 'വിവരണമില്ല.';

  @override
  String get addEvent => 'ഇവൻ്റ് ചേർക്കുക';

  @override
  String get eventHint => 'ഇവൻ്റ് സൂചന';

  @override
  String get addToPlaylist => 'ലിസ്റ്റിലേക്ക് ചേർക്കുക';

  @override
  String get createPlaylist => 'പുതിയ ലിസ്റ്റ് സൃഷ്ടിക്കുക';

  @override
  String get playlistNameHint => 'പട്ടികയുടെ പേര് (ഉദാ: മികച്ച ഹൊറർ കഥകൾ)';

  @override
  String get noPlaylists => 'നിങ്ങൾക്ക് ലിസ്റ്റുകളൊന്നുമില്ല.';

  @override
  String get noPublicPlaylists => 'ഈ ഉപയോക്താവിനായി പൊതു ലിസ്റ്റുകളൊന്നുമില്ല.';

  @override
  String get addedToPlaylist => 'പട്ടികയിൽ ചേർത്തു';

  @override
  String get removedFromPlaylist => 'പട്ടികയിൽ നിന്ന് നീക്കം ചെയ്തു';

  @override
  String get deletePlaylistQuestion =>
      'ഈ ലിസ്റ്റ് ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get discussionTitle => 'ചർച്ചകൾ';

  @override
  String get discussionPlaceholder => 'നിങ്ങളുടെ ചിന്തകൾ പങ്കുവെക്കൂ...';

  @override
  String get globalFeed => 'ആഗോള';

  @override
  String get followingFeed => 'പിന്തുടരുന്നു';

  @override
  String get repost => 'വീണ്ടും പോസ്റ്റ് ചെയ്യുക';

  @override
  String get reply => 'മറുപടി നൽകുക';

  @override
  String get loadMore => 'കൂടുതൽ ലോഡ് ചെയ്യുക';

  @override
  String characterLimit(int count) {
    return 'ശേഷിക്കുന്നത്: $count';
  }

  @override
  String get reposted => 'വീണ്ടും പോസ്റ്റ് ചെയ്തു';

  @override
  String get discussionDetailTitle => 'ചർച്ചയുടെ വിശദാംശങ്ങൾ';

  @override
  String get discussionDeleted => 'ഈ ചർച്ച ഇല്ലാതാക്കി.';

  @override
  String get commentsTitle => 'അഭിപ്രായങ്ങൾ';

  @override
  String get noComments => 'ഇതുവരെ അഭിപ്രായങ്ങളൊന്നുമില്ല.';

  @override
  String get writeComment => 'അഭിപ്രായം എഴുതൂ...';

  @override
  String replyingTo(String userName) {
    return '$userName എന്നതിന് മറുപടി നൽകുന്നു';
  }

  @override
  String get hintReply => 'മറുപടി എഴുതൂ...';

  @override
  String get hintComment => 'അഭിപ്രായം എഴുതൂ...';

  @override
  String get selectStory => 'കഥ തിരഞ്ഞെടുക്കുക';

  @override
  String get searchBook => 'പുസ്തകം തിരയുക...';

  @override
  String get noResults => 'ഫലങ്ങളൊന്നുമില്ല.';

  @override
  String get anonymous => 'അജ്ഞാതൻ';

  @override
  String get emptyFollowing => 'ഇനിപ്പറയുന്ന ഫീഡ് ശൂന്യമാണ്.';

  @override
  String get quoteShared => 'ഉദ്ധരണി പങ്കിട്ടു!';

  @override
  String get quote => 'ഉദ്ധരണി';

  @override
  String get quoteSubtitle => 'അഭിപ്രായത്തോടെ പങ്കിടുക';

  @override
  String get reportReason => 'കാരണം റിപ്പോർട്ട് ചെയ്യുക...';

  @override
  String get writeSomething => 'എന്തെങ്കിലും എഴുതൂ...';

  @override
  String get authorLabel => 'രചയിതാവ്';

  @override
  String get readButton => 'വായിക്കുക';

  @override
  String shareText(String content) {
    return '$content \n\nകോഡെക്സ് ആപ്പിൽ പങ്കിട്ടു.';
  }

  @override
  String get timeJustNow => 'ഇപ്പോൾ തന്നെ';

  @override
  String timeMinutes(int count) {
    return '$count മിനിറ്റ് മുമ്പ്';
  }

  @override
  String timeHours(int count) {
    return '$count മണിക്കൂർ മുമ്പ്';
  }

  @override
  String timeDays(int count) {
    return '$count ദിവസം മുമ്പ്';
  }

  @override
  String get popularSearches => 'ജനപ്രിയ തിരയലുകൾ';

  @override
  String get discussionsTab => 'ചർച്ചകൾ';

  @override
  String get booksTab => 'പുസ്തകങ്ങൾ';

  @override
  String get noDiscussionFound =>
      'പൊരുത്തപ്പെടുന്ന ചർച്ചകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get incomeSection => 'വരുമാനം';

  @override
  String get blockUser => 'തടഞ്ഞ ഉപയോക്താക്കൾ';

  @override
  String get noBlockedUsers => 'തടഞ്ഞ ഉപയോക്താക്കളില്ല.';

  @override
  String get unblockSuccess => 'ഉപയോക്താവിനെ തടഞ്ഞത് മാറ്റി.';

  @override
  String get userBlocked => 'ഉപയോക്താവിനെ തടഞ്ഞു';

  @override
  String get reportSent => 'റിപ്പോർട്ട് അയച്ചു.';

  @override
  String get userBlockedDescription =>
      'നിങ്ങൾ ഈ ഉപയോക്താവിനെ തടഞ്ഞതിനാൽ നിങ്ങൾക്ക് ഈ പ്രൊഫൈൽ കാണാൻ കഴിയില്ല.';

  @override
  String get unblockUserCapital => 'അൺബ്ലോക്ക് ചെയ്യുക';

  @override
  String get addToList => 'ലിസ്റ്റിലേക്ക് ചേർക്കുക';

  @override
  String get createNewList => 'പുതിയ ലിസ്റ്റ് സൃഷ്ടിക്കുക';

  @override
  String get listNameHint => 'പട്ടികയുടെ പേര് (ഉദാ: ദുഃഖ കഥകൾ)';

  @override
  String get noListsYet => 'നിങ്ങൾക്ക് ഇതുവരെ ലിസ്റ്റുകളൊന്നുമില്ല.';

  @override
  String get untitledList => 'പേരില്ലാത്ത പട്ടിക';

  @override
  String get seeAll => 'എല്ലാം കാണുക';

  @override
  String get noTrendingTags => 'ഇതുവരെ ട്രെൻഡിംഗ് ടാഗുകളൊന്നുമില്ല';

  @override
  String get quickSearch => 'ദ്രുത തിരയൽ';

  @override
  String get trendingTitle => 'നിങ്ങൾക്കായി ട്രെൻഡുചെയ്യുന്നു';

  @override
  String get confirmPassword => 'പുതിയ പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get passwordsDoNotMatch => 'പാസ്‌വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല.';

  @override
  String get usernameAlreadyExists =>
      'ഉപയോക്തൃനാമം ഇതിനകം എടുത്തിട്ടുണ്ട്, ദയവായി മറ്റൊന്ന് ശ്രമിക്കുക.';

  @override
  String get googleAccountRestored => 'പഴയ അക്കൗണ്ട് പുനഃസ്ഥാപിച്ചു.';

  @override
  String get ageRequiredForGoogle => 'തുടരാൻ ജനനത്തീയതി തിരഞ്ഞെടുക്കുക.';

  @override
  String get emailAlreadyInUse => 'ഇമെയിൽ ഇതിനകം ഉപയോഗത്തിലാണ്.';

  @override
  String get weakPassword => 'പാസ്‌വേഡ് വളരെ ദുർബലമാണ്.';

  @override
  String get passwordWrong => 'തെറ്റായ പാസ്‌വേഡ്';

  @override
  String get logoutConfirmation => 'ലോഗ്ഔട്ട് ചെയ്യണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get pioneerBadge => 'പയനിയർ';

  @override
  String get pioneerBadgeDesc => 'കോഡെക്‌സിൻ്റെ ആദ്യകാല അംഗം';

  @override
  String registrationRank(int rank) {
    return 'രജിസ്ട്രേഷൻ റാങ്ക്: $rank';
  }

  @override
  String get verifiedBadge => 'പരിശോധിച്ചുറപ്പിച്ചു';

  @override
  String get verifiedBadgeDesc => 'പരിശോധിച്ച എഴുത്തുകാരൻ';

  @override
  String get wordHunterDesc => '10,000 വാക്കുകൾ കണ്ടെത്തി';

  @override
  String get chapterBeastDesc => '50 അധ്യായങ്ങൾ വായിക്കുക';

  @override
  String get genreTravelerDesc => '5 വ്യത്യസ്ത വിഭാഗങ്ങളിൽ വായിക്കുക';

  @override
  String get marathonRunnerDesc => '3 മണിക്കൂർ നിർത്താതെ വായിക്കുക';

  @override
  String get speedReaderDesc => 'ഒറ്റ ദിവസം കൊണ്ട് പുസ്തകം തീർത്തു';

  @override
  String get libraryWormDesc => '20 പുസ്തകങ്ങൾ ലൈബ്രറിയിൽ ചേർത്തു';

  @override
  String get loyalReaderDesc => 'തുടർച്ചയായി 7 ദിവസം ലോഗിൻ ചെയ്തു';

  @override
  String get consistencyKingDesc => 'ഒരു മാസം എല്ലാ ദിവസവും എഴുതി';

  @override
  String get bestSellerDesc => '1000 വായനക്കാരിൽ എത്തി';

  @override
  String get lordOfWordsDesc => '100,000 വാക്കുകൾ എഴുതി';

  @override
  String get firstStepDesc => 'ആദ്യ കഥ പ്രസിദ്ധീകരിച്ചു';

  @override
  String get sharerDesc => 'സുഹൃത്തുക്കളുമായി 10 കഥകൾ പങ്കിട്ടു';

  @override
  String get patronDesc => 'നാണയങ്ങൾ ഉപയോഗിച്ച് ഒരു എഴുത്തുകാരനെ പിന്തുണച്ചു';

  @override
  String get founderDesc => 'ആദ്യത്തെ 100 അംഗങ്ങളിൽ ഒരാൾ';

  @override
  String get like => 'ഇഷ്ടപ്പെടുക';

  @override
  String get nope => 'ഇല്ല';

  @override
  String get superLike => 'സൂപ്പർ ലൈക്ക്';

  @override
  String get swipeLimitReached => 'പ്രതിദിന സ്വൈപ്പ് പരിധിയിലെത്തി!';

  @override
  String get hour => 'മണിക്കൂർ';

  @override
  String get minute => 'മിനിറ്റ്';

  @override
  String get second => 'സെക്കൻ്റ്';

  @override
  String get charImageLabel => 'പ്രതീക ചിത്രം';

  @override
  String get editEntry => 'എൻട്രി എഡിറ്റ് ചെയ്യുക';

  @override
  String get type => 'ടൈപ്പ് ചെയ്യുക';

  @override
  String get noEntriesYet => 'ഇതുവരെ എൻട്രികളൊന്നുമില്ല.';

  @override
  String get editEvent => 'ഇവൻ്റ് എഡിറ്റ് ചെയ്യുക';

  @override
  String get noEventsYet => 'ഇതുവരെ ഇവൻ്റുകളൊന്നുമില്ല.';

  @override
  String get search => 'തിരയുക';

  @override
  String get matureContentInfo =>
      'ഈ സ്റ്റോറിയിൽ മുതിർന്നവർക്കുള്ള ഉള്ളടക്കം (അക്രമം, ഭാഷ, അല്ലെങ്കിൽ ലൈംഗികത) അടങ്ങിയിട്ടുണ്ടോ?';

  @override
  String get freeChaptersCount => 'സൗജന്യ അധ്യായങ്ങളുടെ എണ്ണം';

  @override
  String get storyTitleHint => 'നിങ്ങളുടെ കഥയ്ക്ക് ഒരു തലക്കെട്ട് നൽകുക...';

  @override
  String get freeChaptersCountLabel => 'സൗജന്യ അധ്യായങ്ങളുടെ എണ്ണം';

  @override
  String get storySummaryHint =>
      'വായനക്കാരെ ആകർഷിക്കാൻ ഒരു ചെറിയ സംഗ്രഹം എഴുതുക.';

  @override
  String get trending => 'ട്രെൻഡിംഗ്';

  @override
  String get newLabel => 'പുതിയത്';

  @override
  String get mostPopularWork => 'ഏറ്റവും ജനപ്രിയമായ ജോലി';

  @override
  String get joinedAt => 'യിൽ ചേർന്നു';

  @override
  String get socialMedia => 'സോഷ്യൽ മീഡിയ';

  @override
  String get months => 'മാസങ്ങൾ';

  @override
  String get paymentMethodInfo => 'പേയ്‌മെൻ്റ് രീതി വിവരങ്ങൾ';

  @override
  String get paymentMethodHint =>
      'പേയ്‌മെൻ്റ് രീതി തിരഞ്ഞെടുക്കുക അല്ലെങ്കിൽ ചേർക്കുക';

  @override
  String get systemDeduction => 'സിസ്റ്റം ഡിഡക്ഷൻ';

  @override
  String get popularFeed => 'ജനപ്രിയ ഫീഡ്';

  @override
  String get discussionSearchHint => 'പുസ്തകം, വിഷയം അല്ലെങ്കിൽ ടാഗ് തിരയുക...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മറുപടികൾ കാണുക',
      one: '1 മറുപടി കാണുക',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count കഥകൾ',
      one: '1 കഥ',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' ലിസ്റ്റ് പരിശോധിക്കുക! $name സ്റ്റോറികൾ അടങ്ങിയിരിക്കുന്നു.';
  }

  @override
  String get sharePost => 'പങ്കിടുക';

  @override
  String get noDiscussions => 'ഇവിടെ നിശബ്ദത. നിശബ്ദത തകർക്കുക!';

  @override
  String get social => 'സാമൂഹികം';

  @override
  String get system => 'സിസ്റ്റം';

  @override
  String get notificationsTitle => 'അറിയിപ്പുകൾ';

  @override
  String get unblockUser => 'തടഞ്ഞത് മാറ്റുക';

  @override
  String get charactersLabel => 'കഥാപാത്രങ്ങൾ';

  @override
  String get today => 'ഇന്ന്';

  @override
  String get startDiscussion => 'ചർച്ച ആരംഭിക്കുക';

  @override
  String get reportPost => 'റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get legalSection => 'നിയമപരമായ';

  @override
  String get noTrending => 'ഇതുവരെ ട്രെൻഡിംഗൊന്നുമില്ല';

  @override
  String get amount => 'തുക';

  @override
  String get invalidFeaturedCleared =>
      'അസാധുവായ ഫീച്ചർ ചെയ്ത എൻട്രികൾ വൃത്തിയാക്കി.';

  @override
  String get blockConfirmation => 'ഈ ഉപയോക്താവിനെ തടയണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get recommendationsForYou => 'നിങ്ങൾക്കുള്ള ശുപാർശകൾ';

  @override
  String get noRecommendations => 'ഇതുവരെ ശുപാർശകളൊന്നുമില്ല.';

  @override
  String get noStoriesFound => 'കഥകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get users => 'ഉപയോക്താക്കൾ';

  @override
  String get searchForUsers => 'ഉപയോക്താക്കളെ തിരയാൻ ടൈപ്പ് ചെയ്യുക...';

  @override
  String get noUsersFound => 'ഉപയോക്താക്കളെ കണ്ടെത്തിയില്ല.';

  @override
  String get requests => 'അഭ്യർത്ഥനകൾ';

  @override
  String get matches => 'മത്സരങ്ങൾ';

  @override
  String get noMatchesYet => 'ഇതുവരെ പൊരുത്തങ്ങളൊന്നുമില്ല.';

  @override
  String get selected => 'തിരഞ്ഞെടുത്തു';

  @override
  String get mostLikedChapter => 'ഏറ്റവും ഇഷ്ടപ്പെട്ട അധ്യായം';

  @override
  String get cantMessage => 'സന്ദേശം അയയ്ക്കാൻ കഴിയില്ല';

  @override
  String get copy => 'പകർത്തുക';

  @override
  String get addSection => 'വിഭാഗം ചേർക്കുക';

  @override
  String get popularTags => 'ജനപ്രിയ ടാഗുകൾ';

  @override
  String get writerStats => 'എഴുത്തുകാരൻ്റെ സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get mustLogin => 'നിങ്ങൾ ലോഗിൻ ചെയ്യണം';

  @override
  String get readyToExploreWorld =>
      'പുതിയ ലോകങ്ങൾ പര്യവേക്ഷണം ചെയ്യാൻ തയ്യാറാണോ?';

  @override
  String get viewWorld => 'ലോകം കാണുക';

  @override
  String get resume => 'പുനരാരംഭിക്കുക';

  @override
  String get finish => 'പൂർത്തിയാക്കുക';

  @override
  String get tags => 'ടാഗുകൾ';

  @override
  String get adultContentWarning =>
      'മുതിർന്നവർക്കുള്ള ഉള്ളടക്ക മുന്നറിയിപ്പ് (18+)';

  @override
  String get freeChapters => 'സ്വതന്ത്ര ചാപ്റ്ററുകൾ';

  @override
  String get codexPremium => 'കോഡെക്സ് പ്രീമിയം';

  @override
  String get proLabel => 'പി.ആർ.ഒ';

  @override
  String get user => 'ഉപയോക്താവ്';

  @override
  String get photoSent => '📸 ഫോട്ടോ അയച്ചു';

  @override
  String get photoMessage2 => '📸 ഫോട്ടോ';

  @override
  String get contentLoadError => 'ഉള്ളടക്കം ലോഡുചെയ്യുന്നതിൽ പിശക്.';

  @override
  String get paymentError => 'പേയ്‌മെൻ്റ് പിശക്';

  @override
  String get errorGeneric => 'പിശക്';

  @override
  String get storyLanguage => 'കഥാ ഭാഷ';

  @override
  String get contentLanguagePref => 'ഉള്ളടക്ക ഭാഷാ മുൻഗണന';

  @override
  String get contentLangDesc =>
      'എക്സ്പ്ലോർ പേജിൽ ഏത് ഭാഷാ ഉള്ളടക്കമാണ് നിങ്ങൾ കാണാൻ ആഗ്രഹിക്കുന്നത്?';

  @override
  String get contentSection => 'ഉള്ളടക്കം';

  @override
  String get chinese => 'ചൈനീസ്';

  @override
  String get hindi => 'ഹിന്ദി';

  @override
  String get portuguese => 'പോർച്ചുഗീസ്';

  @override
  String get japanese => 'ജാപ്പനീസ്';

  @override
  String get arabic => 'അറബി';

  @override
  String get korean => 'കൊറിയൻ';

  @override
  String get sendFeedback => 'ഫീഡ്‌ബാക്ക് അയയ്‌ക്കുക';

  @override
  String get feedbackPlaceholder =>
      'പിശക്, നിർദ്ദേശം അല്ലെങ്കിൽ പരാതി എഴുതുക...';

  @override
  String get feedbackSent => 'സന്ദേശം അയച്ചു!';

  @override
  String get noFeedback => 'ഇതുവരെ സന്ദേശങ്ങളൊന്നുമില്ല.';

  @override
  String get writeReply => 'നിങ്ങളുടെ മറുപടി എഴുതൂ...';

  @override
  String get replySent => 'മറുപടി അയച്ചു!';

  @override
  String get systemAndFeedback => 'സിസ്റ്റം';

  @override
  String get signature => 'ഒപ്പ്';

  @override
  String get codexTeam => 'കോഡെക്സ് ടീം';

  @override
  String get feedbackTitle => 'പ്രതികരണം';

  @override
  String get feedbackSubtitle =>
      'നിങ്ങളിൽ നിന്ന് കേൾക്കാൻ ഞങ്ങൾ ആഗ്രഹിക്കുന്നു!';

  @override
  String get feedbackHint => 'നിങ്ങളുടെ അഭിപ്രായം ഇവിടെ എഴുതുക...';

  @override
  String get feedbackError =>
      'ഫീഡ്ബാക്ക് അയയ്ക്കാൻ കഴിഞ്ഞില്ല. ദയവായി പിന്നീട് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get feedbackTypeLabel => 'ഫീഡ്ബാക്ക് തരം';

  @override
  String get bugReport => 'ബഗ് റിപ്പോർട്ട്';

  @override
  String get featureRequest => 'ഫീച്ചർ അഭ്യർത്ഥന';

  @override
  String get generalFeedback => 'പൊതുവായ ഫീഡ്ബാക്ക്';

  @override
  String get selectFeedbackType => 'ഫീഡ്ബാക്ക് തരം തിരഞ്ഞെടുക്കുക';

  @override
  String get feedbackTypeRequired => 'ഫീഡ്‌ബാക്ക് തരം ആവശ്യമാണ്.';

  @override
  String get yourMessage => 'നിങ്ങളുടെ സന്ദേശം';

  @override
  String get adminReply => 'അഡ്മിൻ മറുപടി';

  @override
  String get waitingForReply => 'മറുപടിക്കായി കാത്തിരിക്കുന്നു...';

  @override
  String get updateAvailableTitle => 'പുതിയ അപ്ഡേറ്റ് ലഭ്യമാണ്!';

  @override
  String get updateAvailableDesc =>
      'മികച്ച അനുഭവത്തിനും പുതിയ ഫീച്ചറുകൾക്കുമായി അപ്‌ഡേറ്റ് ഡൗൺലോഡ് ചെയ്യുക.';

  @override
  String get updateRequiredDesc =>
      'ആപ്പ് ഉപയോഗിക്കുന്നത് തുടരാൻ നിങ്ങൾ ഈ അപ്ഡേറ്റ് ഇൻസ്റ്റാൾ ചെയ്യണം.';

  @override
  String get updateNowButton => 'ഇപ്പോൾ അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get updateLaterButton => 'പിന്നീട്';

  @override
  String get updateRequiredWarning => 'ഈ അപ്ഡേറ്റ് ആവശ്യമാണ്';

  @override
  String get tutorialHomeWalletTitle => 'വാലറ്റ് & സ്റ്റോർ';

  @override
  String get tutorialHomeWalletDesc =>
      'നിങ്ങളുടെ കോഡെക്സ് കോയിൻ ബാലൻസ് കാണുക, സ്റ്റോറിൽ നിന്ന് പുതിയ നാണയങ്ങൾ വാങ്ങുക.';

  @override
  String get tutorialHomeNotificationsTitle => 'അറിയിപ്പുകൾ';

  @override
  String get tutorialHomeNotificationsDesc =>
      'നിങ്ങളുടെ സ്റ്റോറികളെക്കുറിച്ചും പുതിയ അനുയായികളെക്കുറിച്ചും തൽക്ഷണ അറിയിപ്പുകൾ നേടുക.';

  @override
  String get tutorialHomeChatTitle => 'സന്ദേശങ്ങൾ';

  @override
  String get tutorialHomeChatDesc =>
      'മറ്റ് എഴുത്തുകാർക്കും വായനക്കാർക്കും സന്ദേശം നൽകുക.';

  @override
  String get tutorialHomeForumTitle => 'ഫോറം & ചർച്ച';

  @override
  String get tutorialHomeForumDesc =>
      'സമൂഹവുമായി സംവദിക്കാനും വിഷയങ്ങൾ ചർച്ച ചെയ്യാനും ഇവിടെ ഉപയോഗിക്കുക.';

  @override
  String get tutorialHomeWriteTitle => 'കഥ എഴുതുക';

  @override
  String get tutorialHomeWriteDesc =>
      'നിങ്ങളുടെ സ്വന്തം സ്റ്റോറി സൃഷ്‌ടിക്കാനും അത് ലോകത്തെ അറിയിക്കാനും ഈ ബട്ടൺ ക്ലിക്ക് ചെയ്യുക.';

  @override
  String get tutorialHomeProfileTitle => 'എൻ്റെ പ്രൊഫൈൽ';

  @override
  String get tutorialHomeProfileDesc =>
      'നിങ്ങളുടെ സ്റ്റോറികളും പ്രൊഫൈൽ ക്രമീകരണങ്ങളും നിയന്ത്രിക്കാൻ ഇവിടെ പോകുക.';

  @override
  String get tutorialHomeMatchTitle => 'റൈറ്റർ മാച്ച്';

  @override
  String get tutorialHomeMatchDesc =>
      'പുതിയ എഴുത്തുകാരെ കണ്ടെത്താനും അവരുമായി പൊരുത്തപ്പെടുത്താനും ഈ ബട്ടൺ ഉപയോഗിക്കുക! ശ്രമിക്കാം.';

  @override
  String get tutorialChatNewMsgTitle => 'പുതിയ സന്ദേശം';

  @override
  String get tutorialChatNewMsgDesc =>
      'ഇവിടെ നിന്ന് ഒരു പുതിയ ചാറ്റ് ആരംഭിക്കുക.';

  @override
  String get tutorialChatSearchTitle => 'തിരയുക';

  @override
  String get tutorialChatSearchDesc =>
      'നിങ്ങളുടെ നിലവിലുള്ള ചാറ്റുകളിൽ തിരയുക.';

  @override
  String get tutorialProfileEditTitle => 'പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get tutorialProfileEditDesc =>
      'നിങ്ങളുടെ ബയോ, ഉപയോക്തൃനാമം, പ്രൊഫൈൽ ഫോട്ടോകൾ എന്നിവ ഇവിടെ അപ്ഡേറ്റ് ചെയ്യുക.';

  @override
  String get tutorialProfileSettingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get tutorialProfileSettingsDesc =>
      'ആപ്പ് മുൻഗണനകൾ, സ്വകാര്യതാ ക്രമീകരണങ്ങൾ, തീം എന്നിവ ഇവിടെ മാനേജ് ചെയ്യുക.';

  @override
  String get tutorialSearchTitle => 'സമഗ്രമായ തിരയൽ';

  @override
  String get tutorialSearchDesc =>
      'കഥയുടെ പേര്, രചയിതാവ് അല്ലെങ്കിൽ കീവേഡുകൾ പ്രകാരം തിരയുക.';

  @override
  String get tutorialSearchCategoriesTitle => 'വിഭാഗങ്ങൾ';

  @override
  String get tutorialSearchCategoriesDesc =>
      'നിങ്ങൾക്ക് താൽപ്പര്യമുള്ള വിഭാഗങ്ങൾ തിരഞ്ഞെടുത്ത് സ്റ്റോറികൾ ഫിൽട്ടർ ചെയ്യുക.';

  @override
  String get tutorialDiscussionTitle => 'ചർച്ചാ വിഷയങ്ങൾ';

  @override
  String get tutorialDiscussionDesc =>
      'നിങ്ങൾക്ക് കമ്മ്യൂണിറ്റിയുമായി സംവദിക്കാൻ കഴിയുന്ന നിലവിലെ ചർച്ചകൾ കാണുക.';

  @override
  String get tutorialDiscussionAddTitle => 'പുതിയ വിഷയം തുറക്കുക';

  @override
  String get tutorialDiscussionAddDesc =>
      'നിങ്ങളുടെ സ്വന്തം ചർച്ചാ വിഷയം ആരംഭിക്കാൻ ഈ ബട്ടൺ ഉപയോഗിക്കുക.';

  @override
  String get tutorialCoinPackagesTitle => 'കോഡെക്സ് കോയിൻ പാക്കേജുകൾ';

  @override
  String get tutorialCoinPackagesDesc =>
      'ഒറിജിനൽ സ്റ്റോറികൾ ആക്സസ് ചെയ്യാനും എഴുത്തുകാരെ പിന്തുണയ്ക്കാനും നാണയങ്ങൾ നേടുക.';

  @override
  String get tutorialCoinFreeTitle => 'സൗജന്യ നാണയം';

  @override
  String get tutorialCoinFreeDesc =>
      'പരസ്യങ്ങളോ ദൈനംദിന ബോണസുകളോ കാണുന്നതിലൂടെ സൗജന്യ നാണയങ്ങൾ നേടുക.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'റാങ്ക് ഫിൽട്ടറുകൾ';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'പ്രതിവാര, പ്രതിമാസ അല്ലെങ്കിൽ എല്ലാ സമയത്തും മികച്ചവ കാണുക.';

  @override
  String get tutorialLeaderboardListTitle => 'പോഡിയം';

  @override
  String get tutorialLeaderboardListDesc =>
      'ആപ്പിൻ്റെ ഏറ്റവും ജനപ്രിയ എഴുത്തുകാരെയും കഥകളെയും കണ്ടെത്തുക.';

  @override
  String get tutorialCreateStoryCoverTitle => 'സ്റ്റോറി കവർ';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'വായനക്കാരെ ആകർഷിക്കാൻ ശ്രദ്ധേയമായ ഒരു കവർ ഫോട്ടോ അപ്‌ലോഡ് ചെയ്യുക.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'കഥയുടെ വിശദാംശങ്ങൾ';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'ശീർഷകം, സംഗ്രഹം, വിഭാഗങ്ങൾ എന്നിവ സജ്ജീകരിച്ച് നിങ്ങളുടെ സ്റ്റോറി നിർവചിക്കുക.';

  @override
  String get tutorialWriteStatsTitle => 'എഴുത്തുകാരൻ്റെ സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get tutorialWriteStatsDesc =>
      'നിങ്ങളുടെ കഥകളുടെ മൊത്തം വായനകളും ലൈക്കുകളും പിന്തുടരുന്നവരും ഇവിടെ ട്രാക്ക് ചെയ്യുക.';

  @override
  String get tutorialWriteCreateTitle => 'പുതിയ സ്റ്റോറി സൃഷ്ടിക്കുക';

  @override
  String get tutorialWriteCreateDesc =>
      'നിങ്ങളുടെ ഭാവന അഴിച്ചുവിടുക! ഒരു പുതിയ സ്റ്റോറി എഴുതാൻ ഈ ബട്ടൺ ഉപയോഗിക്കുക.';

  @override
  String get tutorialReadingSettingsTitle => 'രൂപഭാവ ക്രമീകരണങ്ങൾ';

  @override
  String get tutorialReadingSettingsDesc =>
      'ഫോണ്ട് വലുപ്പം, തരം, പശ്ചാത്തല നിറം എന്നിവ നിങ്ങൾക്ക് ഇഷ്ടമുള്ളത് പോലെ ക്രമീകരിക്കുക.';

  @override
  String get tutorialReadingTtsTitle => 'വോയ്സ് റീഡിംഗ്';

  @override
  String get tutorialReadingTtsDesc =>
      'കഥ കേൾക്കണോ? ഈ ബട്ടൺ ഉപയോഗിച്ച് വോയ്‌സ് റീഡിംഗ് ആരംഭിക്കുക.';

  @override
  String get tutorialReadingLikeTitle => 'ലൈക്കും കമൻ്റും';

  @override
  String get tutorialReadingLikeDesc =>
      'രചയിതാവിനെ പിന്തുണയ്ക്കാനും അഭിപ്രായങ്ങളിൽ ചിന്തകൾ പങ്കിടാനും കഥ ലൈക്ക് ചെയ്യുക.';

  @override
  String get tutorialMatchCardTitle => 'റൈറ്റർ കാർഡുകൾ';

  @override
  String get tutorialMatchCardDesc =>
      'എഴുത്തുകാരുടെ പ്രൊഫൈലുകളും ജനപ്രിയ സ്റ്റോറികളും ഇവിടെ കാണുക.';

  @override
  String get tutorialMatchLikeTitle => 'ഇഷ്ടപ്പെടുക';

  @override
  String get tutorialMatchLikeDesc =>
      'എഴുത്തുകാരനെ ലൈക്ക് ചെയ്യാൻ വലത്തേക്ക് സ്വൈപ്പ് ചെയ്യുക അല്ലെങ്കിൽ ഈ ബട്ടൺ അമർത്തുക.';

  @override
  String get tutorialMatchDislikeTitle => 'കടന്നുപോകുക';

  @override
  String get tutorialMatchDislikeDesc =>
      'താൽപ്പര്യമില്ലെങ്കിൽ ഇടത്തേക്ക് സ്വൈപ്പ് ചെയ്യുക അല്ലെങ്കിൽ ഈ ബട്ടൺ അമർത്തുക.';

  @override
  String get tutorialMatchSuperLikeTitle => 'സൂപ്പർ ലൈക്ക്';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'ഒരുപാട് ഇഷ്ടപ്പെട്ടോ? ശ്രദ്ധ ആകർഷിക്കാൻ സൂപ്പർ ലൈക്ക്!';

  @override
  String get tutorialSkip => 'ഒഴിവാക്കുക';

  @override
  String get tutorialContinueReadingTitle => 'വായന തുടരുക';

  @override
  String get tutorialContinueReadingDesc =>
      'നിങ്ങൾ നിർത്തിയിടത്ത് നിന്ന് നിങ്ങളുടെ കഥകൾ തുടരുക.';

  @override
  String get tutorialStoryCardsTitle => 'സ്റ്റോറി കാർഡുകൾ';

  @override
  String get tutorialStoryCardsDesc =>
      'വായിക്കാൻ തുടങ്ങാനോ വിശദാംശങ്ങൾ കാണാനോ ടാപ്പ് ചെയ്യുക.';

  @override
  String get tutorialLibraryTitle => 'നിങ്ങളുടെ ലൈബ്രറി';

  @override
  String get tutorialLibraryDesc =>
      'നിങ്ങളുടെ സംരക്ഷിച്ച സ്റ്റോറികൾ, ഡൗൺലോഡുകൾ, വായന ലിസ്റ്റുകൾ എന്നിവ ഇവിടെ ആക്‌സസ് ചെയ്യുക.';

  @override
  String get tutorialMenuSettingsTitle => 'മെനുവും ക്രമീകരണങ്ങളും';

  @override
  String get tutorialMenuSettingsDesc =>
      'ഈ മെനുവിൽ ക്രമീകരണങ്ങൾ, തീം ഓപ്ഷനുകൾ, ലീഡർബോർഡ് എന്നിവയും മറ്റും കണ്ടെത്തുക.';

  @override
  String get tutorialWelcomeTitle => 'കോഡെക്സിലേക്ക് സ്വാഗതം!';

  @override
  String get tutorialWelcomeDesc =>
      'ആപ്പ് നിങ്ങൾക്ക് പരിചയപ്പെടുത്താം. ടൂർ തുടരാനോ ഒഴിവാക്കാനോ എവിടെയും ടാപ്പ് ചെയ്യുക.';

  @override
  String get totalLabel => 'ആകെ';

  @override
  String get reactionsLabel => 'പ്രതികരണങ്ങൾ';

  @override
  String get voiceNotesLabel => 'ശബ്ദ കുറിപ്പുകൾ';

  @override
  String get recordLabel => 'രേഖപ്പെടുത്തുക';

  @override
  String get noVoiceNotes => 'ഇതുവരെ ശബ്ദ കുറിപ്പുകളൊന്നുമില്ല';

  @override
  String get firstVoiceNotePrompt => 'ആദ്യത്തെ വോയിസ് നോട്ട് വിടൂ!';

  @override
  String get microphonePermissionRequired => 'മൈക്രോഫോൺ അനുമതി ആവശ്യമാണ്';

  @override
  String get saveVoiceNote => 'വോയ്സ് നോട്ട് സംരക്ഷിക്കുക';

  @override
  String paragraphRecordingLabel(int index) {
    return '$index ഖണ്ഡികയ്‌ക്കായുള്ള വോയ്‌സ് റെക്കോർഡിംഗ്';
  }

  @override
  String maxRecordingTime(String time) {
    return 'പരമാവധി $time';
  }

  @override
  String get startRecordingPrompt =>
      'റെക്കോർഡിംഗ് ആരംഭിക്കാൻ ബട്ടൺ ടാപ്പുചെയ്യുക';

  @override
  String get voiceNoteUploadError => 'വോയ്‌സ് നോട്ട് അപ്‌ലോഡ് പരാജയപ്പെട്ടു';

  @override
  String get report => 'റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get podcastStudio => 'പോഡ്‌കാസ്റ്റ് സ്റ്റുഡിയോ';

  @override
  String get soundEffects => 'സൗണ്ട് ഇഫക്റ്റുകൾ';

  @override
  String get startNarrationPrompt =>
      'അധ്യായം വിവരിക്കുന്നത് ആരംഭിക്കാൻ റെക്കോർഡ് ബട്ടൺ ടാപ്പ് ചെയ്യുക';

  @override
  String get narrationUploading => 'ആഖ്യാനം അപ്‌ലോഡ് ചെയ്യുന്നു...';

  @override
  String get narrationUploadSuccess => 'അപ്‌ലോഡ് ചെയ്‌തു!';

  @override
  String get narrationUploadError => 'അപ്‌ലോഡ് പരാജയപ്പെട്ടു';

  @override
  String get selectNarration => 'ആഖ്യാനം തിരഞ്ഞെടുക്കുക';

  @override
  String narratorLabel(String name) {
    return 'ആഖ്യാതാവ്: $name';
  }

  @override
  String get noNarrations => 'ഇതുവരെ വിവരണങ്ങളൊന്നുമില്ല';

  @override
  String get firstNarrationPrompt => 'ആദ്യത്തെ ഓഡിയോബുക്ക് റെക്കോർഡ് ചെയ്യുക!';

  @override
  String get pendingNarrationsEmpty => 'ശേഷിക്കുന്ന വിവരണങ്ങളൊന്നുമില്ല';

  @override
  String get approve => 'അംഗീകരിക്കുക';

  @override
  String get nowPlaying => 'ഇപ്പോൾ കളിക്കുന്നു';

  @override
  String get sleepTimer => 'സ്ലീപ്പ് ടൈമർ';

  @override
  String minutesLabel(int minutes) {
    return '$minutes മിനിറ്റ്';
  }

  @override
  String get endOfChapter => 'അധ്യായത്തിൻ്റെ അവസാനം';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes മിനിറ്റിന് ശേഷം നിർത്തുക';
  }

  @override
  String get newAudioChapter => 'പുതിയ ഓഡിയോ ചാപ്റ്റർ';

  @override
  String get editAudioChapter => 'അധ്യായം എഡിറ്റ് ചെയ്യുക';

  @override
  String get recordingStatusLabel => 'റെക്കോർഡ് ചെയ്യുന്നു...';

  @override
  String get recordingCompleteLabel => 'റെക്കോർഡിംഗ് പൂർത്തിയായി';

  @override
  String get rerecordLabel => 'വീണ്ടും റെക്കോർഡ് ചെയ്യുക';

  @override
  String get readyToRecordLabel => 'റെക്കോർഡ് ചെയ്യാൻ തയ്യാറാണ്';

  @override
  String get startRecordingActionLabel =>
      'റെക്കോർഡിംഗ് ആരംഭിക്കാൻ ബട്ടൺ ടാപ്പുചെയ്യുക';

  @override
  String get storyFormat => 'സ്റ്റോറി ഫോർമാറ്റ്';

  @override
  String get writtenStory => 'എഴുതിയ കഥ';

  @override
  String get writeText => 'വാചകമായി എഴുതുക';

  @override
  String get audioStory => 'ഓഡിയോ സ്റ്റോറി';

  @override
  String get recordAudio => 'ഓഡിയോ ആയി റെക്കോർഡ് ചെയ്യുക';

  @override
  String get audioStoryInfo =>
      'നിങ്ങളുടെ സ്റ്റോറി ഓഡിയോ ആയി റെക്കോർഡ് ചെയ്യും. മൈക്രോഫോൺ ഉപയോഗിച്ച് നിങ്ങൾക്ക് ഓരോ അധ്യായവും വായിക്കാം.';

  @override
  String get effectRain => 'മഴ';

  @override
  String get effectThunder => 'ഇടിമുഴക്കം';

  @override
  String get effectWind => 'കാറ്റ്';

  @override
  String get effectFire => 'തീ';

  @override
  String get effectOcean => 'സമുദ്ര തിരമാലകൾ';

  @override
  String get effectBirds => 'പക്ഷികൾ';

  @override
  String get effectFootsteps => 'കാൽപ്പാടുകൾ';

  @override
  String get effectDoor => 'വാതിൽ തുറക്കൽ';

  @override
  String get effectKnock => 'വാതിൽ മുട്ടുന്നു';

  @override
  String get effectGlass => 'ഗ്ലാസ് പൊട്ടൽ';

  @override
  String get effectSuspense => 'സസ്പെൻസ്';

  @override
  String get effectRomantic => 'റൊമാൻ്റിക്';

  @override
  String get effectHappy => 'സന്തോഷം';

  @override
  String get effectSad => 'ദുഃഖം';

  @override
  String get effectHorror => 'ഹൊറർ';

  @override
  String get effectCrowd => 'ആൾക്കൂട്ടം';

  @override
  String get effectCity => 'നഗരം';

  @override
  String get effectForest => 'വനം';

  @override
  String get anonymousLabel => 'അജ്ഞാതൻ';

  @override
  String get categoryNature => 'പ്രകൃതി';

  @override
  String get categoryAction => 'ആക്ഷൻ';

  @override
  String get categoryMusic => 'സംഗീതം';

  @override
  String get categoryAmbience => 'അന്തരീക്ഷം';

  @override
  String get pleaseEnterChapterTitle => 'ദയവായി അധ്യായത്തിൻ്റെ പേര് നൽകുക';

  @override
  String get pleaseRecordAudio => 'ഓഡിയോ റെക്കോർഡ് ചെയ്യുക';

  @override
  String get paragraph => 'ഖണ്ഡിക';

  @override
  String get noPendingNarrations => 'ശേഷിക്കുന്ന വിവരണങ്ങളൊന്നുമില്ല';

  @override
  String effectsCount(int count) {
    return '$count ഇഫക്റ്റുകൾ';
  }

  @override
  String get studioGain => 'നേട്ടം';

  @override
  String get studioReverb => 'റിവേർബ്';

  @override
  String get studioNoiseReduction => 'ശബ്ദം കുറയ്ക്കൽ';

  @override
  String get micSettings => 'മൈക്ക് ക്രമീകരണങ്ങൾ';

  @override
  String get waveform => 'തരംഗരൂപം';

  @override
  String get fromYourVoice => 'നിങ്ങളുടെ ശബ്ദത്തിൽ നിന്ന്';

  @override
  String get listenNow => 'ഇപ്പോൾ കേൾക്കുക';

  @override
  String get minutes => 'മിനിറ്റ്';

  @override
  String get effectPiano => 'പിയാനോ';

  @override
  String get speed => 'വേഗത';

  @override
  String get likeVerb => 'ഇഷ്ടപ്പെടുക';

  @override
  String get studioRecording => 'റെക്കോർഡിംഗ്';

  @override
  String get studioPaused => 'താൽക്കാലികമായി നിർത്തി';

  @override
  String get studioResume => 'പുനരാരംഭിക്കുക';

  @override
  String get studioStop => 'നിർത്തുക';

  @override
  String get studioTrimStart => 'ട്രിം സ്റ്റാർട്ട്';

  @override
  String get studioTrimEnd => 'ട്രിം എൻഡ്';

  @override
  String get studioDeleteSegment => 'സെഗ്മെൻ്റ് ഇല്ലാതാക്കുക';

  @override
  String get studioNoiseRemoval => 'നോയിസ് റിമൂവൽ';

  @override
  String get studioAudioCleaning => 'ഓഡിയോ ക്ലീനിംഗ്';

  @override
  String get studioEffectsLibrary => 'ഇഫക്ട്സ് ലൈബ്രറി';

  @override
  String get authorNote => 'രചയിതാവിൻ്റെ കുറിപ്പ്';

  @override
  String get listenAuthorNote => 'രചയിതാവിൻ്റെ കുറിപ്പ് ശ്രദ്ധിക്കുക';

  @override
  String get addToCollection => 'ശേഖരത്തിലേക്ക് ചേർക്കുക';

  @override
  String get createCollection => 'ശേഖരം സൃഷ്ടിക്കുക';

  @override
  String get collectionName => 'ശേഖരത്തിൻ്റെ പേര്';

  @override
  String get myCollections => 'എൻ്റെ ശേഖരങ്ങൾ';

  @override
  String get readyToRecord => 'റെക്കോർഡ് ചെയ്യാൻ തയ്യാറാണ്';

  @override
  String get script => 'സ്ക്രിപ്റ്റ്';

  @override
  String get autoScroll => 'യാന്ത്രിക സ്ക്രോൾ';

  @override
  String get discardRecordingTitle => 'റെക്കോർഡിംഗ് നിരസിക്കുക';

  @override
  String get discardRecordingDesc => 'റെക്കോർഡിംഗ് വിവരണം നിരസിക്കുക';

  @override
  String get uploadSuccess => 'അപ്‌ലോഡ് വിജയം';

  @override
  String uploadFailed(String error) {
    return 'അപ്‌ലോഡ് പരാജയപ്പെട്ടു';
  }

  @override
  String get narrationPublishedTitle => 'ആഖ്യാനം പ്രസിദ്ധീകരിച്ചു';

  @override
  String get narrationPublishedDesc => 'വിവരണം പ്രസിദ്ധീകരിച്ച വിവരണം';

  @override
  String get micPermissionRequired => 'മൈക്രോഫോൺ അനുമതി ആവശ്യമാണ്';

  @override
  String get giftLabel => 'സമ്മാന ലേബൽ';

  @override
  String get bookmark => 'ബുക്ക്മാർക്ക്';

  @override
  String get bookmarkAdded => 'ബുക്ക്‌മാർക്ക് ചേർത്തു';

  @override
  String get bookmarkRemoved => 'ബുക്ക്‌മാർക്ക് നീക്കം ചെയ്‌തു';

  @override
  String get selectGift => 'സമ്മാനം തിരഞ്ഞെടുക്കുക';

  @override
  String giftSent(String name) {
    return 'സമ്മാനം അയച്ചത്: $name';
  }

  @override
  String get premiumListening => 'പ്രീമിയം ലിസണിംഗ്';

  @override
  String get noCollectionsYet => 'ഇതുവരെ ശേഖരങ്ങളൊന്നുമില്ല.';

  @override
  String get createFirstCollection => 'നിങ്ങളുടെ ആദ്യ ശേഖരം സൃഷ്ടിക്കുക!';

  @override
  String storiesCount(int count) {
    return '$count സ്റ്റോറികൾ';
  }

  @override
  String get addedToCollection => 'ശേഖരത്തിൽ ചേർത്തു';

  @override
  String get removedFromCollection => 'ശേഖരത്തിൽ നിന്ന് നീക്കം ചെയ്തു';

  @override
  String get reviewRecording => 'റിവ്യൂ റെക്കോർഡിംഗ്';

  @override
  String get rerecord => 'വീണ്ടും റെക്കോർഡ്';

  @override
  String get exitRecordingTitle => 'റെക്കോർഡിംഗിൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get exitRecordingMessage =>
      'റെക്കോർഡിംഗ് സന്ദേശത്തിൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get effectAdded => 'പ്രഭാവം ചേർത്തു';

  @override
  String get cutRegions => 'പ്രദേശങ്ങൾ മുറിക്കുക';

  @override
  String get recording => 'റെക്കോർഡിംഗ്';

  @override
  String get ready => 'തയ്യാറാണ്';

  @override
  String get voiceNote => 'വോയ്സ് നോട്ട്';

  @override
  String get ecoCancellation => 'ഇക്കോ റദ്ദാക്കൽ';

  @override
  String get audioCompression => 'ഓഡിയോ കംപ്രഷൻ';

  @override
  String get scriptReading => 'വായന';

  @override
  String get scriptWriting => 'എഴുത്ത്';

  @override
  String get scriptWritingHint => 'സ്ക്രിപ്റ്റ് റൈറ്റിംഗ് സൂചന';

  @override
  String get enterScriptHint => 'സ്ക്രിപ്റ്റ് സൂചന നൽകുക';

  @override
  String get audioEditor => 'ഓഡിയോ എഡിറ്റർ';

  @override
  String get trimAudio => 'ഓഡിയോ ട്രിം ചെയ്യുക';

  @override
  String get audioEffects => 'ഓഡിയോ ഇഫക്റ്റുകൾ';

  @override
  String get fadeEffects => 'ഫേഡ് ഇഫക്റ്റുകൾ';

  @override
  String get backgroundMusic => 'പശ്ചാത്തല സംഗീതം';

  @override
  String get noiseReduction => 'ശബ്ദം കുറയ്ക്കൽ';

  @override
  String get bassBoost => 'ബാസ് ബൂസ്റ്റ്';

  @override
  String get reverb => 'റിവേർബ്';

  @override
  String get duration => 'ദൈർഘ്യം';

  @override
  String get applyChanges => 'മാറ്റങ്ങൾ പ്രയോഗിക്കുക';

  @override
  String get bgMusicRain => 'മഴ';

  @override
  String get bgMusicForest => 'വനം';

  @override
  String get bgMusicPiano => 'പിയാനോ';

  @override
  String get bgMusicLofi => 'ലോഫി';

  @override
  String get bgMusicOcean => 'സമുദ്രം';

  @override
  String get bgMusicCafe => 'കഫേ';

  @override
  String get equalizer => 'ഇക്വലൈസർ';

  @override
  String get bass => 'ബാസ്';

  @override
  String get treble => 'ട്രിബിൾ';

  @override
  String get reset => 'പുനഃസജ്ജമാക്കുക';

  @override
  String get addBookmark => 'ബുക്ക്മാർക്ക് ചേർക്കുക';

  @override
  String get bookmarks => 'ബുക്ക്മാർക്കുകൾ';

  @override
  String get noBookmarks => 'ഇതുവരെ ബുക്ക്‌മാർക്കുകളൊന്നുമില്ല.';

  @override
  String get downloadForOffline => 'ഓഫ്‌ലൈനായി ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get downloading => 'ഡൗൺലോഡ് ചെയ്യുന്നു...';

  @override
  String get deleteDownload => 'ഡൗൺലോഡ് ഇല്ലാതാക്കുക';

  @override
  String get deleteDownloadConfirm => 'ഡൗൺലോഡ് ഇല്ലാതാക്കുക സ്ഥിരീകരിക്കുക';

  @override
  String get shareAtTime => 'കൃത്യസമയത്ത് പങ്കിടുക';

  @override
  String get searchWord => 'വേഡ് തിരയുക';

  @override
  String get chapterTitle => 'അധ്യായത്തിൻ്റെ പേര്';

  @override
  String get apply => 'അപേക്ഷിക്കുക';

  @override
  String get maxDistance => 'പരമാവധി ദൂരം';

  @override
  String get defaultUserName => 'ഉപയോക്താവ്';

  @override
  String get insufficientCoinsForSuperLike =>
      'എഡിറ്റേഴ്‌സ് ചോയ്‌സിന് അപര്യാപ്തമായ നാണയങ്ങൾ!';

  @override
  String get km => 'കി.മീ';

  @override
  String get storyNotFound => 'കഥ കണ്ടെത്തിയില്ല';

  @override
  String get continueListening => 'കേൾക്കുന്നത് തുടരുക';

  @override
  String get continueReadingPrefix => 'നിങ്ങൾ എവിടെ ഉപേക്ഷിച്ചു:';

  @override
  String get startListening => 'കേൾക്കാൻ തുടങ്ങുക';

  @override
  String get minutesAbbr => 'മിനിറ്റ്';

  @override
  String get audioNote => 'ഓഡിയോ കുറിപ്പ്';

  @override
  String get commentAction => 'അഭിപ്രായം';

  @override
  String get commentNotificationTitle => 'നിങ്ങളുടെ കഥയിലെ പുതിയ അഭിപ്രായം! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username ഒരു ഉദ്ധരണിയിൽ അഭിപ്രായമിട്ടു: \"$username\"';
  }

  @override
  String get tokenError => 'ടോക്കൺ വിവരങ്ങൾ ലഭ്യമല്ല.';

  @override
  String get socialLikeNotifTitle => 'പുതിയ ലൈക്ക്';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name നിങ്ങളുടെ പോസ്റ്റ് ഇഷ്ടപ്പെട്ടു: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'പുതിയ മറുപടി';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return 'നിങ്ങളുടെ പോസ്റ്റിന് $name മറുപടി നൽകി: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'ഉദ്ധരിച്ചു';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name നിങ്ങളുടെ പോസ്റ്റ് ഉദ്ധരിച്ചു: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'വീണ്ടും പോസ്റ്റ് ചെയ്തു';

  @override
  String socialRepostNotifBody(String name) {
    return '$name നിങ്ങളുടെ പോസ്റ്റ് വീണ്ടും പോസ്റ്റ് ചെയ്തു.';
  }

  @override
  String get codexCoinRateTR => '1 കോഡെക്സ് കോയിൻ = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 കോഡെക്സ് കോയിൻ = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'തുക കോഡെക്സ് കോയിൻ';
  }

  @override
  String get adminPanelSubtitle => 'മാനേജ്മെൻ്റും ക്രമീകരണങ്ങളും';

  @override
  String get loginRequired => 'ദയവായി ലോഗിൻ ചെയ്യുക';

  @override
  String get noDrafts => 'ഡ്രാഫ്റ്റുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get defaultShareText => 'കോഡെക്സ് കഥകളിൽ നിന്നുള്ള ഉദ്ധരണി...';

  @override
  String get requiredField => 'ഈ ഫീൽഡ് ആവശ്യമാണ്';

  @override
  String get passwordMismatch => 'പാസ്‌വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല';

  @override
  String get other => 'മറ്റുള്ളവ';

  @override
  String get postUpdated => 'പോസ്റ്റ് അപ്ഡേറ്റ് ചെയ്തു!';

  @override
  String get commentDeleted => 'അഭിപ്രായം ഇല്ലാതാക്കി!';

  @override
  String get editComment => 'അഭിപ്രായം എഡിറ്റ് ചെയ്യുക';

  @override
  String get commentUpdated => 'അഭിപ്രായം അപ്ഡേറ്റ് ചെയ്തു!';

  @override
  String get userBlockedYou => 'ഈ ഉപയോക്താവ് നിങ്ങളെ തടഞ്ഞു';

  @override
  String get unblock => 'തടഞ്ഞത് മാറ്റുക';

  @override
  String get premiumSubscription => 'കോഡെക്സ് പ്രീമിയം';

  @override
  String get premiumActive => 'സജീവം';

  @override
  String get premiumFeatureNoAds => 'പരസ്യരഹിത അനുഭവം';

  @override
  String get premiumFeatureMonthlyCoins => 'എല്ലാ മാസവും 45 കോഡെക്സ് നാണയങ്ങൾ';

  @override
  String get premiumFeatureBadge => 'എക്സ്ക്ലൂസീവ് പ്രീമിയം ബാഡ്ജ്';

  @override
  String premiumExpiryDate(String date) {
    return 'കാലഹരണപ്പെടുന്നത്: $date';
  }

  @override
  String get purchaseButton => 'വാങ്ങുക';

  @override
  String get restorePurchases => 'വാങ്ങലുകൾ പുനഃസ്ഥാപിക്കുക';

  @override
  String get coinPackageSubtitle => 'കോഡെക്സ് കോയിൻ പാക്കേജ്';

  @override
  String get premiumActivated => 'പ്രീമിയം അംഗത്വം സജീവമാക്കി! 🎉';

  @override
  String get giftReceivedTitle => 'സമ്മാനം ലഭിച്ചു! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '\'$senderName\' എന്നതിനായി $senderName നിങ്ങൾക്ക് $senderName നാണയങ്ങൾ അയച്ചു!';
  }

  @override
  String get giftSentTitle => 'സമ്മാനം അയച്ചു ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'നിങ്ങൾ $amount നാണയങ്ങൾ രചയിതാവിന് $amount അയച്ചു.';
  }

  @override
  String get premiumActiveTitle => 'പ്രീമിയം സജീവം! 🌟';

  @override
  String get premiumActiveBody =>
      'നിങ്ങളുടെ Codex Premium അംഗത്വം വിജയകരമായി സജീവമാക്കി. നന്ദി!';

  @override
  String get coinsLoadedTitle => 'നാണയങ്ങൾ ലോഡ് ചെയ്തു 💰';

  @override
  String coinsLoadedBody(int amount) {
    return 'നിങ്ങളുടെ അക്കൗണ്ടിലേക്ക് $amount നാണയങ്ങൾ ചേർത്തു. സന്തോഷകരമായ വായന!';
  }

  @override
  String get editorsChoiceDesc =>
      'നിർബന്ധമായും വായിക്കുക, തീർച്ചയായും പരിശോധിക്കുക';

  @override
  String get channels => 'ചാനലുകൾ';

  @override
  String get createChannel => 'ചാനൽ സൃഷ്ടിക്കുക';

  @override
  String get channelDesc => 'വിവരണം';

  @override
  String get channelNameHint => 'ഉദാ: ബുക്ക് ക്ലബ്ബ്';

  @override
  String get joinChannel => 'ചാനലിൽ ചേരുക';

  @override
  String get channelMembers => 'അംഗങ്ങൾ';

  @override
  String get noChannels => 'ഇതുവരെ ചാനലുകളൊന്നുമില്ല. ഒരെണ്ണം സൃഷ്‌ടിക്കുക!';

  @override
  String get createChannelTitle => 'ചാനൽ സൃഷ്ടിക്കുക';

  @override
  String get noPinnedMessages => 'പിൻ ചെയ്‌ത സന്ദേശങ്ങളൊന്നുമില്ല.';

  @override
  String pinnedBy(String senderName) {
    return '$senderName പിൻ ചെയ്‌തത്';
  }

  @override
  String slowModeActive(int seconds) {
    return 'സ്ലോ മോഡ് സജീവമാണ്. ദയവായി ${seconds}s കാത്തിരിക്കൂ.';
  }

  @override
  String get uploadingMedia => 'മീഡിയ അപ്‌ലോഡ് ചെയ്യുന്നു...';

  @override
  String get shareImage => 'ചിത്രം പങ്കിടുക';

  @override
  String get shareVideo => 'വീഡിയോ പങ്കിടുക';

  @override
  String get camera => 'ക്യാമറ';

  @override
  String get moderationSettings => 'മോഡറേഷൻ ക്രമീകരണങ്ങൾ';

  @override
  String get slowMode => 'സ്ലോ മോഡ്';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'സന്ദേശങ്ങൾക്കിടയിൽ ${seconds}s കാത്തിരിപ്പ് സമയം';
  }

  @override
  String get selectDuration => 'കാലാവധി തിരഞ്ഞെടുക്കുക';

  @override
  String userMutedFor(String duration) {
    return '$duration എന്നതിനായി ഉപയോക്താവിനെ നിശബ്ദമാക്കി';
  }

  @override
  String get myProfile => 'എൻ്റെ പ്രൊഫൈൽ';

  @override
  String get promoteToAdmin => 'അഡ്മിൻ ആയി പ്രമോട്ടുചെയ്യുക';

  @override
  String get demoteAdmin => 'അഡ്മിനെ നീക്കം ചെയ്യുക';

  @override
  String get muteUser => 'നിശബ്ദമാക്കുക';

  @override
  String get kick => 'ചവിട്ടുക';

  @override
  String get ban => 'നിരോധിക്കുക';

  @override
  String get unpinMessage => 'സന്ദേശം അൺപിൻ ചെയ്യുക';

  @override
  String get pinMessage => 'പിൻ സന്ദേശം';

  @override
  String welcomeToRoom(String roomName) {
    return '#$roomName റൂമിലേക്ക് സ്വാഗതം!';
  }

  @override
  String get startConversation => 'സംഭാഷണം ആരംഭിക്കുക.';

  @override
  String get typeToSearch => 'തിരയാൻ ടൈപ്പ് ചെയ്യുക';

  @override
  String noResultsFor(String query) {
    return '\"$query\" എന്നതിന് ഫലങ്ങളൊന്നുമില്ല';
  }

  @override
  String get changePassword => 'പാസ്‌വേഡ് മാറ്റുക';

  @override
  String get oldPassword => 'പഴയ പാസ്‌വേഡ്';

  @override
  String get newPassword => 'പുതിയ പാസ്‌വേഡ്';

  @override
  String get passwordRequired => 'പാസ്‌വേഡ് ആവശ്യമാണ്';

  @override
  String get incorrectPassword => 'തെറ്റായ പാസ്‌വേഡ്';

  @override
  String get passwordUpdated => 'പാസ്‌വേഡ് വിജയകരമായി അപ്‌ഡേറ്റ് ചെയ്‌തു';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName എന്നതിനായുള്ള പാസ്‌വേഡ് നൽകുക';
  }

  @override
  String get textChannels => 'ടെക്സ്റ്റ് ചാനലുകൾ';

  @override
  String get createTextChannel => 'ടെക്സ്റ്റ് ചാനൽ സൃഷ്ടിക്കുക';

  @override
  String get textChannel => 'ടെക്സ്റ്റ് ചാനൽ';

  @override
  String get lockedChannel => 'ലോക്ക് ചെയ്‌ത ചാനൽ (എൻക്രിപ്റ്റ് ചെയ്‌തത്)';

  @override
  String get editChannel => 'ചാനൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get channelDescription => 'ചാനൽ വിവരണം';

  @override
  String get members => 'അംഗങ്ങൾ';

  @override
  String get online => 'ഓൺലൈനിൽ';

  @override
  String get offline => 'ഓഫ്‌ലൈൻ';

  @override
  String get owner => 'ഉടമ';

  @override
  String get admin => 'അഡ്മിൻ';

  @override
  String slowModeDesc(int seconds) {
    return 'ഓരോ $seconds സെക്കൻഡിലും അംഗങ്ങൾക്ക് സന്ദേശം അയയ്‌ക്കാൻ കഴിയും.';
  }

  @override
  String get channelCreated => 'ചാനൽ സൃഷ്ടിച്ചു';

  @override
  String get channelDeleted => 'ചാനൽ ഇല്ലാതാക്കി';

  @override
  String get deleteChannelConfirm =>
      'ഈ ചാനൽ ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ? പഴയപടിയാക്കാനാകില്ല.';

  @override
  String get leaveChannelConfirm => 'ഈ ചാനൽ വിടണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get messagePinned => 'സന്ദേശം പിൻ ചെയ്‌തു';

  @override
  String get messageUnpinned => 'സന്ദേശം അൺപിൻ ചെയ്‌തു';

  @override
  String get searchChannels => 'ചാനലുകൾ തിരയുക';

  @override
  String get searchMembers => 'അംഗങ്ങളെ തിരയുക';

  @override
  String get noMembers => 'അംഗങ്ങളെ കണ്ടെത്തിയില്ല';

  @override
  String get gallery => 'ഗാലറി';

  @override
  String get copyText => 'വാചകം പകർത്തുക';

  @override
  String get readingListCreated => 'വായന ലിസ്റ്റ് സൃഷ്ടിച്ചു';

  @override
  String get readingListDeleted => 'വായന ലിസ്റ്റ് ഇല്ലാതാക്കി';

  @override
  String get addToReadingList => 'വായനാ പട്ടികയിലേക്ക് ചേർക്കുക';

  @override
  String get createReadingList => 'വായനാ പട്ടിക സൃഷ്ടിക്കുക';

  @override
  String get publicList => 'പൊതു';

  @override
  String get privateList => 'സ്വകാര്യ ലിസ്റ്റ്';

  @override
  String get emptyReadingList => 'ഈ വായന ലിസ്റ്റ് ശൂന്യമാണ്';

  @override
  String get join => 'ചേരുക';

  @override
  String get required => 'ആവശ്യമാണ്';

  @override
  String get closeSearch => 'തിരയൽ അടയ്ക്കുക';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'ഞാൻ കോഡെക്സിൽ ഉണ്ടാക്കിയ വായനാ ലിസ്റ്റ് \'$listName\' പരിശോധിക്കുക! $listName മികച്ച സ്റ്റോറികൾ അടങ്ങിയിരിക്കുന്നു.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'എൻ്റെ കോഡെക്സ് വായന ലിസ്റ്റ്: $listName';
  }

  @override
  String get noReadingListsCreated =>
      'നിങ്ങൾ ഇതുവരെ ലിസ്റ്റുകളൊന്നും സൃഷ്‌ടിച്ചിട്ടില്ല.';

  @override
  String get noPublicReadingLists =>
      'ഈ ഉപയോക്താവിനായി പൊതു ലിസ്റ്റുകളൊന്നുമില്ല.';

  @override
  String get untitledCollection => 'ശീർഷകമില്ലാത്ത ശേഖരം';

  @override
  String get shareList => 'ഷെയർ ലിസ്റ്റ്';

  @override
  String get addMembers => 'അംഗങ്ങളെ ചേർക്കുക';

  @override
  String get broadcastChannel => 'ബ്രോഡ്കാസ്റ്റ് ചാനൽ';

  @override
  String get broadcastRoom => 'ബ്രോഡ്കാസ്റ്റ് റൂം';

  @override
  String get onlyAdminsCanPostInRoom =>
      'അഡ്മിൻമാർക്ക് മാത്രമേ ഈ മുറിയിൽ പോസ്റ്റ് ചെയ്യാൻ കഴിയൂ.';

  @override
  String get roomCapacity => 'മുറിയുടെ ശേഷി';

  @override
  String get unlimited => 'അൺലിമിറ്റഡ്';

  @override
  String usersCount(int count) {
    return '$count ഉപയോക്താക്കൾ';
  }

  @override
  String get roomFull => 'റൂം ഫുൾ';

  @override
  String get joinRoom => 'മുറിയിൽ ചേരുക';

  @override
  String chapterAge(String age) {
    return 'അധ്യായം $age';
  }

  @override
  String get synopsis => 'സംഗ്രഹം';

  @override
  String get nextBook => 'അടുത്ത പുസ്തകം';

  @override
  String get currentlyReading => 'നിലവിൽ വായിക്കുന്നു';

  @override
  String get editorsChoiceAction => 'എഡിറ്ററുടെ തിരഞ്ഞെടുപ്പ്';

  @override
  String matchScore(int score) {
    return '%$score പൊരുത്തം';
  }

  @override
  String get nearby => 'സമീപത്ത്';

  @override
  String get editMatchProfile => 'മാച്ച് പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get photosMax5 => 'ഫോട്ടോകൾ (പരമാവധി 6)';

  @override
  String get booksReadCount => 'പുസ്തകങ്ങൾ വായിച്ചു';

  @override
  String get favoriteBook => 'പ്രിയപ്പെട്ട പുസ്തകം';

  @override
  String get top10Books => 'പ്രിയപ്പെട്ട പുസ്തകങ്ങൾ';

  @override
  String get bookLabel => 'പുസ്തകം';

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
  String get publishedANewStory => 'ഒരു പുതിയ കഥ പ്രസിദ്ധീകരിച്ചു';

  @override
  String get publishedANewChapter => 'ഒരു പുതിയ അധ്യായം പ്രസിദ്ധീകരിച്ചു';

  @override
  String get codexChatTitle => 'കോഡെക്സുമായി ചാറ്റ് ചെയ്യുക';

  @override
  String get codexChatSubtitle => 'കഥാപാത്രങ്ങളുമായി ചാറ്റ് ചെയ്യുക';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'കോഡെക്സ് തയ്യാറാക്കുന്നു...';

  @override
  String get codexActivate => 'കോഡെക്സ് സജീവമാക്കുക';

  @override
  String get codexLoadingInfo =>
      'കോഡെക്സ് എഞ്ചിൻ ഡൗൺലോഡ് ചെയ്യുന്നു (~2.5 GB). പൂർണ്ണമായും ഓഫ്‌ലൈൻ ഉപയോഗത്തിനുള്ള ഒറ്റത്തവണ പ്രക്രിയയാണിത്.';

  @override
  String get codexFirstTimeInfo =>
      'ഈ പ്രതീകവുമായി ചാറ്റ് ചെയ്യുന്നതിന്, എനിക്ക് നിങ്ങളുടെ ഫോണിലേക്ക് (~2.5 GB) കോഡെക്സ് എഞ്ചിൻ ഡൗൺലോഡ് ചെയ്യേണ്ടതുണ്ട്. ഒരിക്കൽ ഡൗൺലോഡ് ചെയ്‌താൽ, ഇത് 100% ഓഫ്‌ലൈനായി പ്രവർത്തിക്കും.';

  @override
  String get stopDownload => 'ഡൗൺലോഡ് നിർത്തുക';

  @override
  String get codexOfflineSupport => 'ഡൗൺലോഡ് ചെയ്ത ശേഷം ഇൻ്റർനെറ്റ് ആവശ്യമില്ല';

  @override
  String get poweredByCodex => 'കോഡെക്സ് അധികാരപ്പെടുത്തിയത്';

  @override
  String get aboutCodex => 'കോഡെക്സിനെ കുറിച്ച്';

  @override
  String get codexDescription =>
      'കോഡെക്സ് സ്റ്റോറിക്ക് വേണ്ടി പ്രത്യേകം വികസിപ്പിച്ചെടുത്ത ഒരു കുത്തക AI എഞ്ചിനാണ്. എല്ലാ പ്രോസസ്സിംഗും നിങ്ങളുടെ ഉപകരണത്തിൽ നേരിട്ട് നടക്കുന്നു.';

  @override
  String get codexLabelEngine => '🚀 എഞ്ചിൻ';

  @override
  String get codexLabelPrivacy => '🔒 സ്വകാര്യത';

  @override
  String get codexLabelInternet => '🌐 ഇൻ്റർനെറ്റ്';

  @override
  String get codexLabelChat => '💬 ചാറ്റ്';

  @override
  String get codexStatusUnlimitedChat => 'പരിധിയില്ലാത്ത സന്ദേശമയയ്‌ക്കൽ';

  @override
  String get codexStatusPrivacyInfo =>
      'ഡാറ്റ ഒരിക്കലും ഉപകരണത്തിൽ നിന്ന് പുറത്തുപോകില്ല';

  @override
  String get codexStatusNoInternet => 'ആവശ്യമില്ല (പൂർണ്ണമായി ഓഫ്‌ലൈൻ)';

  @override
  String get codexStatusCheckingDevice => 'ഉപകരണം പരിശോധിക്കുന്നു...';

  @override
  String get codexStatusCheckingModel => 'മോഡൽ ഫയൽ പരിശോധിക്കുന്നു...';

  @override
  String get codexStatusLoadingContext =>
      'അധ്യായങ്ങളും കഥാപാത്ര സന്ദർഭങ്ങളും ലോഡുചെയ്യുന്നു...';

  @override
  String get codexStatusStartingSession => 'പ്രതീക സെഷൻ ആരംഭിക്കുന്നു...';

  @override
  String get codexToChatWith => 'ചാറ്റ് ചെയ്യാൻ';

  @override
  String codexChatHint(String characterName) {
    return '$characterName എന്നതുമായി സംസാരിക്കുക...';
  }

  @override
  String get codexModelNotReady =>
      'മോഡൽ ഫയൽ കണ്ടെത്തിയില്ല. ആദ്യം ഡൗൺലോഡ് ചെയ്യുക.';

  @override
  String get storyWorldTitle => 'കഥ ലോകം';

  @override
  String get charactersTab => 'കഥാപാത്രങ്ങൾ';

  @override
  String get glossaryTab => 'ഗ്ലോസറി';

  @override
  String get timelineTab => 'ടൈംലൈൻ';

  @override
  String get factionsTab => 'വിഭാഗങ്ങൾ';

  @override
  String get worldMapTab => 'ലോക ഭൂപടം';

  @override
  String get relationMapTab => 'റിലേഷൻ മാപ്പ്';

  @override
  String get factionName => 'വിഭാഗത്തിൻ്റെ പേര്';

  @override
  String get factionMotto => 'മുദ്രാവാക്യം';

  @override
  String get factionMottoHint => 'ഉദാ: ഐക്യമാണ് ശക്തി...';

  @override
  String get factionDescription => 'വിവരണം';

  @override
  String get factionColor => 'നിറം';

  @override
  String get factionMembers => 'അംഗങ്ങൾ';

  @override
  String get addFaction => 'ഫാക്ഷൻ ചേർക്കുക';

  @override
  String get editFaction => 'വിഭാഗം എഡിറ്റ് ചെയ്യുക';

  @override
  String get noFactionsYet => 'ഇതുവരെ വിഭാഗങ്ങളൊന്നും ചേർത്തിട്ടില്ല.';

  @override
  String get selectMembers => 'അംഗങ്ങളെ തിരഞ്ഞെടുക്കുക';

  @override
  String memberCount(int count) {
    return '$count അംഗങ്ങൾ';
  }

  @override
  String get addRelation => 'ബന്ധം ചേർക്കുക';

  @override
  String get editRelation => 'ബന്ധം എഡിറ്റ് ചെയ്യുക';

  @override
  String get relationType => 'ടൈപ്പ് ചെയ്യുക';

  @override
  String get relationRomantic => '❤️ റൊമാൻ്റിക്';

  @override
  String get relationEnemy => '⚔️ ശത്രു';

  @override
  String get relationFamily => '👨👩👧 കുടുംബം';

  @override
  String get relationAlly => '🤝 സഖ്യകക്ഷി';

  @override
  String get relationRival => '🔥 എതിരാളി';

  @override
  String get relationMentor => '🎓 ഉപദേഷ്ടാവ്';

  @override
  String get relationBetrayal => '💔 വഞ്ചന';

  @override
  String get relationServant => '🛡️ സേവകൻ';

  @override
  String get relationPolitical => '🏛️ രാഷ്ട്രീയ';

  @override
  String get relationMysterious => '❓ നിഗൂഢമായ';

  @override
  String get relationDescription => 'വിവരണം';

  @override
  String get relationStrength => 'ബന്ധ ശക്തി';

  @override
  String get relationDirection => 'ദിശ';

  @override
  String get oneWay => 'ഒരു വഴി';

  @override
  String get twoWay => 'രണ്ട് വഴി';

  @override
  String get showAll => 'എല്ലാം';

  @override
  String get connections => 'കണക്ഷനുകൾ';

  @override
  String get noRelationsYet => 'ഇതുവരെ കഥാപാത്ര ബന്ധങ്ങളൊന്നും ചേർത്തിട്ടില്ല.';

  @override
  String get selectCharacter => 'പ്രതീകം തിരഞ്ഞെടുക്കുക';

  @override
  String get fromCharacter => 'നിന്ന്';

  @override
  String get toCharacter => 'ലേക്ക്';

  @override
  String get characterStatus => 'നില';

  @override
  String get statusAlive => 'ജീവനോടെ';

  @override
  String get statusDead => 'മരിച്ചു';

  @override
  String get statusMissing => 'കാണുന്നില്ല';

  @override
  String get statusUnknown => 'അജ്ഞാതം';

  @override
  String get firstAppearance => 'ആദ്യ രൂപം';

  @override
  String get firstAppearanceHint => 'ഉദാ: അധ്യായം 3';

  @override
  String get personalityTraits => 'വ്യക്തിത്വ സവിശേഷതകൾ';

  @override
  String get addTrait => 'സ്വഭാവം ചേർക്കുക';

  @override
  String get traitName => 'സ്വഭാവത്തിൻ്റെ പേര്';

  @override
  String get traitNameHint => 'ഉദാ: ധൈര്യം';

  @override
  String get traitValue => 'മൂല്യം (1-10)';

  @override
  String get characterGallery => 'പ്രതീക ഗാലറി';

  @override
  String get addImage => 'ചിത്രം ചേർക്കുക';

  @override
  String get characterProfile => 'പ്രതീക പ്രൊഫൈൽ';

  @override
  String get worldMap => 'ലോക ഭൂപടം';

  @override
  String get uploadMap => 'മാപ്പ് അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get addPin => 'പിൻ ചേർക്കുക';

  @override
  String get editPin => 'പിൻ എഡിറ്റ് ചെയ്യുക';

  @override
  String get pinTitle => 'ലൊക്കേഷൻ്റെ പേര്';

  @override
  String get pinDescription => 'ലൊക്കേഷൻ വിവരണം';

  @override
  String get noPinsYet => 'ഇതുവരെ പിന്നുകളൊന്നും ചേർത്തിട്ടില്ല.';

  @override
  String get noMapYet => 'ലോക ഭൂപടമൊന്നും ഇതുവരെ അപ്‌ലോഡ് ചെയ്‌തിട്ടില്ല.';

  @override
  String get tapToAddPin => 'ഒരു പിൻ ചേർക്കാൻ മാപ്പിൽ ടാപ്പ് ചെയ്യുക';

  @override
  String get authorControls => 'രചയിതാവിൻ്റെ നിയന്ത്രണങ്ങൾ';

  @override
  String get visibilitySettings => 'ദൃശ്യപരത ക്രമീകരണങ്ങൾ';

  @override
  String get hideItem => 'മറയ്ക്കുക';

  @override
  String get showItem => 'കാണിക്കുക';

  @override
  String get spoilerProtection => 'സ്‌പോയിലർ സംരക്ഷണം';

  @override
  String get visibleAfterChapter => 'അധ്യായത്തിന് ശേഷം ദൃശ്യമാണ്';

  @override
  String get worldStats => 'ലോക സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get hiddenItems => 'മറഞ്ഞിരിക്കുന്ന ഇനങ്ങൾ';

  @override
  String get visibleItems => 'ദൃശ്യമായ ഇനങ്ങൾ';

  @override
  String get exploreWorld => 'ലോകം പര്യവേക്ഷണം ചെയ്യുക';

  @override
  String get worldBuilding => 'ലോക കെട്ടിടം';

  @override
  String get noContentYet => 'ഇതുവരെ ഉള്ളടക്കമൊന്നും ചേർത്തിട്ടില്ല.';

  @override
  String get writeToCreateStory => 'ഒരു കഥ സൃഷ്ടിക്കാൻ എഴുതുക';

  @override
  String get recordToCreateStory =>
      'ഒരു സ്റ്റോറി സൃഷ്ടിക്കാൻ റെക്കോർഡ് ചെയ്യുക';

  @override
  String get voiceNoteManagementDesc =>
      'നിങ്ങളുടെ സ്റ്റോറിയിൽ ഒരു വോയ്‌സ് നോട്ട് ഘടിപ്പിച്ചിട്ടുണ്ട്. നിങ്ങൾ എന്താണ് ചെയ്യാൻ ആഗ്രഹിക്കുന്നത്?';

  @override
  String get draftAutoLoaded => 'ഡ്രാഫ്റ്റ് സ്വയമേവ ലോഡ് ചെയ്തു';

  @override
  String get draftFound => 'ഡ്രാഫ്റ്റ് കണ്ടെത്തി';

  @override
  String get draftRestoreQuestion =>
      'നിങ്ങൾക്ക് സംരക്ഷിക്കാത്ത ഡ്രാഫ്റ്റ് ഉണ്ട്. നിങ്ങൾക്ക് ഇത് ലോഡ് ചെയ്യാൻ താൽപ്പര്യമുണ്ടോ?';

  @override
  String get noDelete => 'ഇല്ല, ഇല്ലാതാക്കുക';

  @override
  String get yesLoad => 'അതെ, ലോഡ് ചെയ്യുക';

  @override
  String get selectHint => 'തിരഞ്ഞെടുക്കുക...';

  @override
  String get currentMembers => 'നിലവിലെ അംഗങ്ങൾ';

  @override
  String get charactersCount => 'പ്രതീകങ്ങൾ എണ്ണുക';

  @override
  String get wordCountLabel => 'വാക്കുകൾ എണ്ണുക';

  @override
  String get overview => 'അവലോകനം';

  @override
  String get analytics => 'അനലിറ്റിക്സ്';

  @override
  String get quickLook => 'പെട്ടെന്നുള്ള നോട്ടം';

  @override
  String get likesNoun => 'ഇഷ്ടപ്പെടുന്നു';

  @override
  String get commentsNoun => 'അഭിപ്രായങ്ങൾ';

  @override
  String get libraryNoun => 'ലൈബ്രറി';

  @override
  String get authorNoteTab => 'രചയിതാവിൻ്റെ കുറിപ്പ്';

  @override
  String get storyTip => 'കഥ ടിപ്പ്';

  @override
  String get dashboardAuthorNoteDesc =>
      'നിങ്ങളുടെ മുഖചിത്രം ഉയർന്ന നിലവാരമുള്ളതാണെന്ന് ഉറപ്പാക്കുക. വായനക്കാർ ആകർഷകമായ കവറുകളിൽ 40% കൂടുതൽ ക്ലിക്ക് ചെയ്യുന്നു.';

  @override
  String get formatInteractive => 'ഇൻ്ററാക്ടീവ് സ്റ്റോറി';

  @override
  String get formatStandard => 'സ്റ്റാൻഡേർഡ്';

  @override
  String get interactiveStoryDesc =>
      'റീഡർ ചോയ്‌സുകളെ അടിസ്ഥാനമാക്കി ശാഖകളുള്ള പാതകളും വ്യത്യസ്ത അവസാനങ്ങളും ഉപയോഗിച്ച് ഒരു സംവേദനാത്മക ഫിക്ഷൻ സൃഷ്ടിക്കുക.';

  @override
  String get standardStoryDesc =>
      'അദ്ധ്യായം തോറും എഴുതിയ പരമ്പരാഗത രേഖീയ വായനാനുഭവം.';

  @override
  String get nodes => 'നോഡുകൾ';

  @override
  String get roadmap => 'റോഡ്മാപ്പ്';

  @override
  String get howToWriteInteractive =>
      'ഒരു ഇൻ്ററാക്ടീവ് സ്റ്റോറി എങ്ങനെ എഴുതാം?';

  @override
  String get howToWriteStep1Title => 'ആരംഭ നോഡ് സൃഷ്ടിക്കുക';

  @override
  String get howToWriteStep1Desc =>
      'നിങ്ങൾ ചേർക്കുന്ന ആദ്യ നോഡ് സ്റ്റോറിയുടെ എൻട്രി പോയിൻ്റായി മാറുന്നു.';

  @override
  String get howToWriteStep2Title => 'കഥാ വാചകം എഴുതുക';

  @override
  String get howToWriteStep2Desc =>
      'നോഡിനുള്ളിൽ വായനക്കാരൻ കാണുന്ന ഖണ്ഡികകൾ എഴുതുക.';

  @override
  String get howToWriteStep3Title => 'തീരുമാന ഓപ്ഷനുകൾ ചേർക്കുക';

  @override
  String get howToWriteStep3Desc =>
      'വായനക്കാരന് \'ഇടത്തേക്ക് പോകുക\', \'വലത്തേക്ക് പോകുക\' തുടങ്ങിയ ബട്ടണുകൾ ചേർക്കുക.';

  @override
  String get howToWriteStep4Title => 'നോഡുകൾ ഒരുമിച്ച് ബന്ധിപ്പിക്കുക';

  @override
  String get howToWriteStep4Desc =>
      'ഓരോ തീരുമാനവും ഏത് നോഡിലേക്കാണ് നയിക്കുന്നതെന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get howToWriteStep5Title => 'അവസാന പോയിൻ്റുകൾ സജ്ജമാക്കുക';

  @override
  String get howToWriteStep5Desc =>
      'കഥ അവസാനിക്കുന്നിടത്ത് \'എൻഡ് പോയിൻ്റ്\' എന്ന് അടയാളപ്പെടുത്തുക.';

  @override
  String get gotItClose => 'മനസ്സിലായി, അടുത്ത്';

  @override
  String get totalNodes => 'മൊത്തം നോഡുകൾ';

  @override
  String get endPoints => 'അവസാന പോയിൻ്റുകൾ';

  @override
  String get noChoiceNodes => 'ചോയ്‌സുകളൊന്നുമില്ല';

  @override
  String get unlinkedOptions => 'അൺലിങ്ക് ചെയ്‌തു';

  @override
  String get fullyLinked => 'പൂർണ്ണമായും ലിങ്ക് ചെയ്‌തു';

  @override
  String get missingLink => 'ലിങ്ക് വിട്ടുപോയിരിക്കുന്നു';

  @override
  String get noOptions => 'ഓപ്‌ഷനുകളൊന്നുമില്ല';

  @override
  String get endNode => 'എൻഡ് നോഡ്';

  @override
  String get unlinked => 'അൺലിങ്ക് ചെയ്‌തു';

  @override
  String get notSet => 'സജ്ജമാക്കിയിട്ടില്ല';

  @override
  String nodeOptions(int count) {
    return 'ഓപ്ഷനുകൾ: $count';
  }

  @override
  String get deleteNodeWarning =>
      'ഈ നോഡും അതിൻ്റെ ലിങ്ക് ചെയ്‌ത ഓപ്‌ഷനുകളും ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get treeStartNode => 'നോഡ് ആരംഭിക്കുക';

  @override
  String get treeNormalNode => 'റെഗുലർ നോഡ്';

  @override
  String get treeEndNode => 'എൻഡ് നോഡ്';

  @override
  String get treeWarning => 'കാണുന്നില്ല/പിശക്';

  @override
  String routeTo(String target) {
    return 'ലക്ഷ്യം: $target';
  }

  @override
  String get nodeEditor => 'നോഡ് എഡിറ്റർ';

  @override
  String get addNode => 'പുതിയ നോഡ് ചേർക്കുക';

  @override
  String get editNode => 'നോഡ് എഡിറ്റ് ചെയ്യുക';

  @override
  String get nodeTitle => 'നോഡ് ശീർഷകം';

  @override
  String get nodeContent => 'കഥയുടെ ഉള്ളടക്കം';

  @override
  String get nodeTitleHint => 'ഉദാ: ഇരുണ്ട വനം';

  @override
  String get nodeContentHint =>
      'കഥയുടെ ഈ ഭാഗത്ത് എന്താണ് സംഭവിക്കുന്നത്? രംഗം വിവരിക്കുക...';

  @override
  String get nodeIsEnd => 'ഇതൊരു END പോയിൻ്റാണോ?';

  @override
  String get nodeIsEndDesc =>
      'തിരഞ്ഞെടുത്താൽ, ഓപ്‌ഷനുകളൊന്നും നൽകില്ല, കഥ ഇവിടെ അവസാനിക്കും.';

  @override
  String get options => 'ഓപ്ഷനുകൾ';

  @override
  String get addOption => 'ഓപ്ഷൻ ചേർക്കുക';

  @override
  String get optionTextHint => 'ഉദാ: വനത്തിലേക്ക് കൂടുതൽ ആഴത്തിൽ പോകുക';

  @override
  String get targetNodeNotSet => 'ടാർഗെറ്റ് നോഡ് സജ്ജീകരിച്ചിട്ടില്ല';

  @override
  String targetNodeSet(String target) {
    return 'ലക്ഷ്യം: $target';
  }

  @override
  String get selectTargetNode => 'ടാർഗെറ്റ് നോഡ് തിരഞ്ഞെടുക്കുക';

  @override
  String get nodeStartStart => 'വീണ്ടും ആരംഭിക്കുക';

  @override
  String nodeTransitions(int count) {
    return 'ഘട്ടം $count';
  }

  @override
  String get decisionRequired => 'തീരുമാനം ആവശ്യമാണ്:';

  @override
  String get noOptionForReader =>
      'ഇവിടെ വായനക്കാർക്കായി ഓപ്ഷനുകളൊന്നും ചേർത്തിട്ടില്ല.';

  @override
  String get optionNotLinked =>
      'ഈ ഓപ്‌ഷൻ ഇതുവരെ ഒരു നോഡിലേക്കും ലിങ്ക് ചെയ്‌തിട്ടില്ല!';

  @override
  String get storyEnd => 'അവസാനം';

  @override
  String storyEndSteps(int count) {
    return '$count ഘട്ടങ്ങളിലൂടെയാണ് നിങ്ങൾ ഈ അവസാനത്തിലെത്തിയത്!';
  }

  @override
  String get storyEndChoices =>
      'നിങ്ങളുടെ തിരഞ്ഞെടുപ്പുകൾ നിങ്ങളെ ഈ അവസാനത്തിലേക്ക് നയിച്ചു.';

  @override
  String get playAgainDiff =>
      'വ്യത്യസ്‌ത ചോയ്‌സുകൾ ഉപയോഗിച്ച് വീണ്ടും കളിക്കുക';

  @override
  String get badgeInteractive => 'ഇൻ്ററാക്ടീവ്';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'ഓഡിയോബുക്ക്';

  @override
  String get likeLoginRequired =>
      'ലൈക്ക് ചെയ്യുന്നതിന് നിങ്ങൾ ലോഗിൻ ചെയ്യേണ്ടതുണ്ട്.';

  @override
  String get giftLoginRequired =>
      'ഒരു സമ്മാനം അയയ്ക്കാൻ നിങ്ങൾ ലോഗിൻ ചെയ്യേണ്ടതുണ്ട്.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount നാണയങ്ങൾ രചയിതാവിന് അയച്ചു! നന്ദി 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'സമ്മാനം അയയ്‌ക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'ഒരു പിശക് സംഭവിച്ചു: $error';
  }

  @override
  String get targetNodeNotFound => 'ടാർഗെറ്റ് നോഡ് കണ്ടെത്തിയില്ല.';

  @override
  String get noDataFound => 'വിവരങ്ങളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get goBack => 'തിരികെ പോകുക';

  @override
  String welcomeUser(String name) {
    return 'സ്വാഗതം, $name';
  }

  @override
  String get writeJourneyReady =>
      'നിങ്ങളുടെ കർത്തൃത്വ യാത്രയിൽ ഇന്ന് നിങ്ങൾക്ക് എന്തുചെയ്യാൻ കഴിയും?';

  @override
  String get coAuthors => 'സഹ രചയിതാക്കൾ';

  @override
  String get addCoAuthor => 'ചേർക്കുക';

  @override
  String get noCoAuthorsYet => 'ഇതുവരെ സഹ രചയിതാക്കളില്ല.';

  @override
  String get searchUserHint => 'ഉപയോക്തൃനാമം ഉപയോഗിച്ച് തിരയുക...';

  @override
  String get coAuthorInviteTitle => 'സഹ-രചയിതാവിൻ്റെ ക്ഷണം';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName നിങ്ങളെ \'$senderName\' എന്ന കഥയുടെ സഹ-രചയിതാവായി ചേർത്തു!';
  }

  @override
  String get unnamedStory => 'പേരിടാത്ത കഥ';

  @override
  String get anonymousWriter => 'ഒരു എഴുത്തുകാരൻ';

  @override
  String currentlyEditing(String name) {
    return 'നിലവിൽ എഡിറ്റ് ചെയ്യുന്നത്: $name';
  }

  @override
  String get unnamedCoAuthor => 'സഹ-രചയിതാവ്';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'കോഡെക്‌സ് ഒറിജിനലുകൾക്കായി 3 അധ്യായങ്ങളെങ്കിലും സൗജന്യമായി നൽകാൻ ഞങ്ങൾ ശുപാർശ ചെയ്യുന്നു. വായനക്കാർ ആദ്യ അധ്യായങ്ങൾ ആസ്വദിക്കുകയാണെങ്കിൽ, കഥയുടെ ബാക്കി ഭാഗം വാങ്ങാൻ അവർ ആഗ്രഹിക്കും.';

  @override
  String get swipeUpForNextCody =>
      'അടുത്ത കോഡികൾക്കായി മുകളിലേക്ക് സ്വൈപ്പ് ചെയ്യുക';

  @override
  String get featuresSection => 'സവിശേഷതകൾ';

  @override
  String get codexWrapped => 'കോഡെക്സ് പൊതിഞ്ഞു';

  @override
  String get codexWrappedDesc => 'നിങ്ങളുടെ വാർഷിക വായന സംഗ്രഹം';

  @override
  String get readingChallenges => 'വായനാ വെല്ലുവിളികൾ';

  @override
  String get readingChallengesDesc => 'നിങ്ങളുടെ വായന ലക്ഷ്യങ്ങൾ സജ്ജമാക്കുക';

  @override
  String get writingStreak => 'എഴുത്ത് സ്ട്രീക്ക്';

  @override
  String get writingStreakDesc =>
      'നിങ്ങളുടെ ദൈനംദിന എഴുത്ത് ശീലം ട്രാക്ക് ചെയ്യുക';

  @override
  String get bookClubs => 'ബുക്ക് ക്ലബ്ബുകൾ';

  @override
  String get bookClubsDesc => 'ഒരുമിച്ച് വായിക്കുകയും ചർച്ച ചെയ്യുകയും ചെയ്യുക';

  @override
  String get writingMarathon => 'മാരത്തൺ എഴുതുന്നു';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-രീതിയിലുള്ള ഇവൻ്റുകൾ';

  @override
  String get wrappedLoading => 'നിങ്ങളുടെ വർഷം സംഗ്രഹിക്കുന്നു...';

  @override
  String get wrappedNoData => 'ഇതുവരെ മതിയായ ഡാറ്റ ഇല്ല';

  @override
  String get wrappedNoDataDesc =>
      'പൊതിഞ്ഞ നിങ്ങളുടെ കോഡെക്സ് അൺലോക്ക് ചെയ്യാൻ വായനയും എഴുത്തും തുടരുക!';

  @override
  String get wrappedSwipe => 'സ്വൈപ്പ് ചെയ്യുക';

  @override
  String wrappedYourYear(int year) {
    return '$year നിങ്ങളുടെ വർഷമായിരുന്നു!';
  }

  @override
  String get wrappedStoriesRead => 'വായിച്ച കഥകൾ';

  @override
  String get wrappedTopGenre => 'മുൻനിര വിഭാഗം';

  @override
  String get wrappedTopGenreDesc => 'നിങ്ങളുടെ ഹൃദയം കവർന്ന തരം';

  @override
  String get wrappedReadingTime => 'ആകെ വായന സമയം';

  @override
  String get wrappedReadingTimeDesc => 'മണിക്കൂറുകൾ കഥകളിൽ മുഴുകി';

  @override
  String get wrappedWordsRead => 'വാക്ക് മാരത്തൺ';

  @override
  String get wrappedWordsReadDesc => 'വായിച്ച വാക്കുകൾ';

  @override
  String get wrappedWriterSoul => 'എഴുത്തുകാരൻ്റെ ആത്മാവ്';

  @override
  String get wrappedWriterSoulDesc => 'എഴുതിയ വാക്കുകൾ';

  @override
  String wrappedPercentile(int percentile) {
    return 'നിങ്ങൾ ഏറ്റവും ഉയർന്ന $percentile% ആണ്!';
  }

  @override
  String get wrappedPercentileDesc => 'കോഡെക്സ് വായനക്കാർക്കിടയിൽ';

  @override
  String get wrappedLongestStreak => 'ഏറ്റവും ദൈർഘ്യമേറിയ സ്ട്രീക്ക്';

  @override
  String get wrappedLongestStreakDesc =>
      'തുടർച്ചയായ എഴുത്ത് ദിവസങ്ങൾ - ഗംഭീരം!';

  @override
  String get quizTitle => 'നിങ്ങൾ ഏത് കഥാപാത്രമാണ്?';

  @override
  String get quizDesc => 'വ്യക്തിത്വ ക്വിസ് എടുക്കുക!';

  @override
  String get quizYouAre => 'നിങ്ങൾ...';

  @override
  String quizShareText(String name) {
    return 'എനിക്ക് $name ലഭിച്ചു! നിങ്ങൾ ഏത് കഥാപാത്രമാണ്? #കോഡെക്സ്';
  }

  @override
  String get quizChatBtn => 'ചാറ്റ്';

  @override
  String get quoteStudioTitle => 'ഉദ്ധരണി കാർഡ്';

  @override
  String get quoteStudioShareBtn => 'പങ്കിടുക';

  @override
  String get quoteCardTitle => 'ഉദ്ധരണി കാർഡ്';

  @override
  String get quoteShare => 'പങ്കിടുക';

  @override
  String get challengesTitle => 'വായനാ വെല്ലുവിളികൾ';

  @override
  String get challengesEmpty => 'ഇതുവരെ ലക്ഷ്യങ്ങളൊന്നും നിശ്ചയിച്ചിട്ടില്ല';

  @override
  String get challengesEmptyDesc =>
      'നിങ്ങളുടെ പ്രചോദനം വർദ്ധിപ്പിക്കുന്നതിന് വായന ലക്ഷ്യങ്ങൾ സജ്ജമാക്കുക!';

  @override
  String get challengesAddGoal => 'ലക്ഷ്യം ചേർക്കുക';

  @override
  String get challengesPickGoal => 'ഒരു ലക്ഷ്യം തിരഞ്ഞെടുക്കുക';

  @override
  String get challengesSetTarget => 'നിങ്ങളുടെ ലക്ഷ്യം സജ്ജമാക്കുക';

  @override
  String challengesGoalSet(int target) {
    return 'ഗോൾ സെറ്റ്: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year വായന ലക്ഷ്യം';
  }

  @override
  String get challengeGenreExplorer => 'ജെനർ എക്സ്പ്ലോറർ';

  @override
  String get challengeNewAuthors => 'പുതിയ രചയിതാവിൻ്റെ കണ്ടെത്തൽ';

  @override
  String get challengeReadingMarathon => 'മാരത്തൺ വായന';

  @override
  String get challengeChapterHunter => 'ചാപ്റ്റർ ഹണ്ടർ';

  @override
  String get streakTitle => 'എഴുത്ത് സ്ട്രീക്ക്';

  @override
  String get streakDaysInRow => 'തുടർച്ചയായി ദിവസങ്ങൾ';

  @override
  String streakLongest(int days) {
    return 'ദൈർഘ്യമേറിയത്: $days ദിവസം';
  }

  @override
  String get streakCalendar => 'കലണ്ടർ എഴുതുന്നു';

  @override
  String get streakDailyGoal => 'പ്രതിദിന ലക്ഷ്യം';

  @override
  String get streakRecordStreak => 'റെക്കോർഡ് സ്ട്രീക്ക്';

  @override
  String get streakFreezing => 'സ്ട്രീക്ക് മരവിക്കുന്നു!';

  @override
  String get streakFreezingDesc =>
      'നിങ്ങൾ ഇന്ന് എഴുതിയിട്ടില്ല. 10 നാണയങ്ങൾക്കായി നിങ്ങളുടെ സ്ട്രീക്ക് രക്ഷിക്കൂ!';

  @override
  String get streakRescue => 'രക്ഷാപ്രവർത്തനം';

  @override
  String get streakRescued => 'സ്ട്രീക്ക് രക്ഷപ്പെട്ടു! 🔥';

  @override
  String get streakNotEnoughCoins => 'ആവശ്യത്തിന് നാണയമില്ല';

  @override
  String get streakLessLabel => 'കുറവ്';

  @override
  String get streakMoreLabel => 'കൂടുതൽ';

  @override
  String get streakWords => 'വാക്കുകൾ';

  @override
  String get bookClubTitle => 'ബുക്ക് ക്ലബ്ബുകൾ';

  @override
  String get bookClubDiscover => 'കണ്ടെത്തുക';

  @override
  String get bookClubMine => 'എൻ്റെ ക്ലബ്ബുകൾ';

  @override
  String get bookClubCreate => 'ക്ലബ് സൃഷ്ടിക്കുക';

  @override
  String get bookClubJoin => 'ചേരുക';

  @override
  String get bookClubJoined => 'ക്ലബ്ബിൽ ചേർന്നു! 🎉';

  @override
  String get bookClubCreated => 'ക്ലബ് സൃഷ്ടിച്ചു! 🎉';

  @override
  String get bookClubNoClubs =>
      'ഇതുവരെ ക്ലബ്ബുകളൊന്നുമില്ല. ആദ്യത്തേത് സൃഷ്ടിക്കുക!';

  @override
  String get bookClubNoJoined => 'നിങ്ങൾ ഇതുവരെ ഒരു ക്ലബ്ബിലും ചേർന്നിട്ടില്ല';

  @override
  String get bookClubName => 'ക്ലബ്ബിൻ്റെ പേര്';

  @override
  String get bookClubDescription => 'വിവരണം';

  @override
  String get bookClubStoryId => 'സ്റ്റോറി ഐഡി (ഓപ്ഷണൽ)';

  @override
  String bookClubMembers(int count) {
    return '$count അംഗങ്ങൾ';
  }

  @override
  String get liveReadingTitle => 'തത്സമയ വായന';

  @override
  String get liveLabel => 'തത്സമയം';

  @override
  String get liveListeners => 'ശ്രോതാക്കൾ';

  @override
  String get liveYouAreReading => 'നിങ്ങൾ വായിക്കുന്നു';

  @override
  String get liveYouAreListening => 'കേൾക്കുന്നു';

  @override
  String get liveReading => 'നിങ്ങൾ വായിക്കുന്നു';

  @override
  String get liveListening => 'കേൾക്കുന്നു';

  @override
  String get liveWriteMsg => 'ഒരു സന്ദേശം എഴുതൂ...';

  @override
  String get liveChatHint => 'ഒരു സന്ദേശം ടൈപ്പ് ചെയ്യുക...';

  @override
  String get liveSessionEnded => 'സെഷൻ അവസാനിച്ചു';

  @override
  String get betaReaderTitle => 'ബീറ്റ റീഡറുകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get betaReaderInfo =>
      'തിരഞ്ഞെടുത്ത വായനക്കാർക്ക് അധ്യായം പ്രസിദ്ധീകരിക്കുന്നതിന് മുമ്പ് വായിക്കാനും അഭിപ്രായമിടാനും കഴിയും. നിങ്ങൾക്ക് 5 പേരെ വരെ തിരഞ്ഞെടുക്കാം.';

  @override
  String betaReaderSend(int count) {
    return 'അയയ്‌ക്കുക ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count ബീറ്റ റീഡറുകളിലേക്ക് അയച്ചു! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'അനുയായികളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get betaInviteTitle => '📝 ബീറ്റ റീഡിംഗ് ക്ഷണം';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'പ്രസിദ്ധീകരിക്കുന്നതിന് മുമ്പ് \"$storyTitle\" — $storyTitle വായിക്കാൻ നിങ്ങളെ ക്ഷണിച്ചു!';
  }

  @override
  String get marathonTitle => 'മാരത്തൺ എഴുതുന്നു';

  @override
  String get marathonStyle => 'NaNoWriMo സ്റ്റൈൽ';

  @override
  String get marathonActiveEvents => 'സജീവ ഇവൻ്റുകൾ';

  @override
  String get marathonLeaderboard => '🏆 ലീഡർബോർഡ്';

  @override
  String get marathonNoEvents => 'ഇപ്പോൾ സജീവ ഇവൻ്റുകളൊന്നുമില്ല';

  @override
  String get marathonComingSoon => 'ബിഗ് മാരത്തൺ നവംബറിൽ ആരംഭിക്കുന്നു!';

  @override
  String get marathonJoin => 'ചേരുക';

  @override
  String marathonTargetWords(int target) {
    return 'ലക്ഷ്യം: $target വാക്കുകൾ';
  }

  @override
  String get marathonJoined => 'നിങ്ങൾ മാരത്തണിൽ ചേർന്നു! ✍️';

  @override
  String get marathonWords => 'വാക്കുകൾ';

  @override
  String marathonTarget(int count) {
    return 'ലക്ഷ്യം: $count വാക്കുകൾ';
  }

  @override
  String marathonWordCount(int count) {
    return '$count വാക്കുകൾ';
  }

  @override
  String get giftChapterTitle => '🎁 എപ്പിസോഡ് സമ്മാനം!';

  @override
  String get giftChapterPrice => '5 നാണയങ്ങൾക്ക്';

  @override
  String get giftSearchUser => 'ഉപയോക്താവിനെ തിരയുക...';

  @override
  String get giftSendBtn => '🎁 അയയ്ക്കുക';

  @override
  String get giftNotEnoughCoins => 'ആവശ്യത്തിന് നാണയമില്ല';

  @override
  String get giftAlreadyOwned =>
      'ഈ ഉപയോക്താവ് ഇതിനകം തന്നെ ഈ അധ്യായം സ്വന്തമാക്കിയിട്ടുണ്ട്';

  @override
  String get giftNotifTitle => '🎁 ചാപ്റ്റർ സമ്മാനം!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender നിങ്ങൾക്ക് \"$sender\" എന്ന അധ്യായം സമ്മാനിച്ചു!';
  }

  @override
  String get audioComments => 'ഓഡിയോ അഭിപ്രായങ്ങൾ';

  @override
  String get audioCommentsRecord => 'രേഖപ്പെടുത്തുക';

  @override
  String get audioCommentsStop => 'നിർത്തുക';

  @override
  String get audioCommentsEmpty =>
      'ഇതുവരെ ഓഡിയോ കമൻ്റുകളൊന്നുമില്ല. ഒന്നാമനാകൂ! 🎙️';

  @override
  String get audioCommentAdded => 'ഓഡിയോ അഭിപ്രായം ചേർത്തു!';

  @override
  String get spoilerLabel => '⚠️ സ്‌പോയിലർ - വെളിപ്പെടുത്താൻ ടാപ്പുചെയ്യുക';

  @override
  String purchaseBuyAll(int price) {
    return 'എല്ലാം വാങ്ങുക ($price നാണയങ്ങൾ)';
  }

  @override
  String get purchaseBuyAllDesc =>
      'എല്ലാ അധ്യായങ്ങളും ഒരേസമയം അൺലോക്ക് ചെയ്യുക';

  @override
  String get purchaseBuyAllTitle => 'എല്ലാ ചാപ്റ്ററുകളും വാങ്ങുക';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price നാണയങ്ങൾക്കായി എല്ലാ ചാപ്റ്ററുകളും അൺലോക്ക് ചെയ്യണോ? (20% കിഴിവ്!)';
  }

  @override
  String get purchaseBuyBtn => 'വാങ്ങുക';

  @override
  String get purchaseSuccess => 'എല്ലാ അധ്യായങ്ങളും അൺലോക്ക് ചെയ്തു! 🎉';

  @override
  String get pdfExportTitle => 'PDF ആയി ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get pdfExportDesc => 'കഥ ഓഫ്‌ലൈനിൽ വായിക്കുക';

  @override
  String get pdfGenerating => 'PDF സൃഷ്‌ടിക്കുന്നു...';

  @override
  String get pdfGenerateError => 'PDF സൃഷ്ടിക്കാൻ കഴിഞ്ഞില്ല';

  @override
  String get voiceMappingTitle => 'വോയ്സ് മാപ്പിംഗ്';

  @override
  String get voiceMappingSave => 'സംരക്ഷിക്കുക';

  @override
  String get voiceMappingInfo =>
      'ഓരോ കഥാപാത്രത്തിനും വ്യത്യസ്ത ശബ്ദം തിരഞ്ഞെടുക്കുക. ടിടിഎസ് വായനയ്ക്കിടെ, ഡയലോഗുകൾ മാപ്പ് ചെയ്ത ശബ്ദം ഉപയോഗിച്ച് വായിക്കും.';

  @override
  String get voiceMappingSaved => 'വോയ്‌സ് മാപ്പിംഗുകൾ സംരക്ഷിച്ചു! 🎙️';

  @override
  String get voiceMappingNarrator => 'ആഖ്യാതാവ്';

  @override
  String get fanficLabel => 'ഫാൻ ഫിക്ഷൻ';

  @override
  String get fanficOriginalStory => 'ഒറിജിനൽ സ്റ്റോറി';

  @override
  String get fanficBadge => 'ഫാൻ ഫിക്ഷൻ';

  @override
  String get fanficCreateLabel => 'ഇതൊരു ഫാൻ ഫിക്ഷനാണോ?';

  @override
  String get fanficSelectOriginal => 'യഥാർത്ഥ കഥ തിരഞ്ഞെടുക്കുക';

  @override
  String get storyViews => 'കാഴ്ചകൾ';

  @override
  String get storyLikes => 'ഇഷ്ടപ്പെടുന്നു';

  @override
  String get storyStatus => 'നില';

  @override
  String get storyCompleted => 'പൂർത്തിയാക്കി';

  @override
  String get storyOngoing => 'നടന്നുകൊണ്ടിരിക്കുന്നു';

  @override
  String get storyCopyright => 'പകർപ്പവകാശം';

  @override
  String get storyAllRightsReserved => 'എല്ലാ അവകാശങ്ങളും നിക്ഷിപ്തം';

  @override
  String get storyTargetAudience => 'ടാർഗെറ്റ് പ്രേക്ഷകർ';

  @override
  String get storyGeneral => 'ജനറൽ';

  @override
  String storyChapter(int num) {
    return 'അധ്യായം $num';
  }

  @override
  String get settingsLibrary => 'ലൈബ്രറി';

  @override
  String get editorPicksManagement => 'എഡിറ്റേഴ്‌സ് പിക്‌സ് മാനേജ്‌മെൻ്റ്';

  @override
  String get editorPicksAddList => 'ലിസ്റ്റ് ചേർക്കുക';

  @override
  String get editorPicksCreateNew => 'പുതിയത് സൃഷ്ടിക്കുക';

  @override
  String get editorPicksShowOnHome => 'ഹോമിൽ കാണിക്കുക';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'ഈ ഫീച്ചർ ഓഫായിരിക്കുമ്പോൾ, ഹോം പേജിൽ പിക്കുകൾ ദൃശ്യമാകില്ല.';

  @override
  String get editorPicksNoneYet => 'ഇതുവരെ എഡിറ്റർ തിരഞ്ഞെടുത്തിട്ടില്ല';

  @override
  String get editorPicksGetStarted =>
      '\"ലിസ്‌റ്റ് ചേർക്കുക\" അല്ലെങ്കിൽ \"പുതിയത് സൃഷ്‌ടിക്കുക\" ഉപയോഗിച്ച് ആരംഭിക്കുക';

  @override
  String get editorPicksUntitled => 'ശീർഷകമില്ലാത്തത്';

  @override
  String get editorPicksUnknown => 'അജ്ഞാതം';

  @override
  String editorPicksStoryCount(int count) {
    return '$count സ്റ്റോറികൾ';
  }

  @override
  String get editorPicksDeactivate => 'നിർജ്ജീവമാക്കുക';

  @override
  String get editorPicksActivate => 'സജീവമാക്കുക';

  @override
  String get editorPicksChangePriority => 'മുൻഗണന മാറ്റുക';

  @override
  String get editorPicksEdit => 'എഡിറ്റ് ചെയ്യുക';

  @override
  String get editorPicksDeleteLabel => 'ഇല്ലാതാക്കുക';

  @override
  String get editorPicksPriorityHint => 'മുൻഗണന (ഉയർന്നത് = മുകളിൽ)';

  @override
  String get editorPicksCancel => 'റദ്ദാക്കുക';

  @override
  String get editorPicksSave => 'സംരക്ഷിക്കുക';

  @override
  String get editorPicksDeleteTitle => 'പിക്ക് ഇല്ലാതാക്കുക';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" ഇല്ലാതാക്കപ്പെടും. നിങ്ങൾക്ക് ഉറപ്പാണോ?';
  }

  @override
  String get editorPicksDeleteButton => 'ഇല്ലാതാക്കുക';

  @override
  String get editorPicksImportPublicLists =>
      'പൊതു ലിസ്റ്റുകൾ ഇറക്കുമതി ചെയ്യുക';

  @override
  String get editorPicksNoPublicLists =>
      'പൊതു വായന ലിസ്റ്റുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get editorPicksUnnamed => 'പേരില്ല';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator സ്റ്റോറികൾ';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return 'എഡിറ്ററുടെ പിക്കുകളിലേക്ക് \"$title\" ചേർത്തു!';
  }

  @override
  String get editorPicksDefaultCurator => 'കോഡെക്സ് എഡിറ്റർമാർ';

  @override
  String get editorPicksNewPickTitle => 'പുതിയ എഡിറ്റർ തിരഞ്ഞെടുക്കൽ';

  @override
  String get editorPicksTitleLabel => 'തലക്കെട്ട്';

  @override
  String get editorPicksTitleHint => 'മഴക്കാലത്തേക്ക്...';

  @override
  String get editorPicksCuratorLabel => 'എഡിറ്ററുടെ പേര്';

  @override
  String get editorPicksCoverUrlLabel => 'കവർ URL (ഓപ്ഷണൽ)';

  @override
  String get editorPicksTagsLabel => 'ടാഗുകൾ (കോമയാൽ വേർതിരിച്ചത്)';

  @override
  String get editorPicksTagsHint => 'റൊമാൻ്റിക്, സാഹസികത';

  @override
  String get editorPicksCreateButton => 'സൃഷ്ടിക്കുക';

  @override
  String get editorPicksCreatedSuccess => 'പുതിയ തിരഞ്ഞെടുപ്പ് സൃഷ്ടിച്ചു!';

  @override
  String get editorPicksEditTitle => 'എഡിറ്റ് പിക്ക്';

  @override
  String get editorPicksCoverUrlShort => 'കവർ URL';

  @override
  String get editorPicksTagsShortLabel => 'ടാഗുകൾ (കോമ)';

  @override
  String get editorPicksUpdateButton => 'അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get editorPicksSectionTitle => 'എഡിറ്റർ തിരഞ്ഞെടുത്തവ';

  @override
  String get storyDnaTitle => 'നിങ്ങളുടെ കഥ ഡിഎൻഎ';

  @override
  String get storyDnaSubtitle => 'നിങ്ങളുടെ വായനാ ശീലങ്ങൾ';

  @override
  String get writerStories => 'കഥകൾ';

  @override
  String get writerReads => 'വായിക്കുന്നു';

  @override
  String get writerFollowers => 'അനുയായികൾ';

  @override
  String get searchInStories => 'കഥകളിൽ തിരയുക...';

  @override
  String get collaboratorsTab => 'സഹകാരികൾ';

  @override
  String get quickActions => 'ദ്രുത പ്രവർത്തനങ്ങൾ';

  @override
  String get previewAction => 'പ്രിവ്യൂ';

  @override
  String get finishAction => 'പൂർത്തിയാക്കുക';

  @override
  String get continueAction => 'തുടരുക';

  @override
  String get mapTab => 'മാപ്പ്';

  @override
  String get relationsTab => 'ബന്ധങ്ങൾ';

  @override
  String get detailedAnalysis => 'വിശദമായ വിശകലനം';

  @override
  String get analyticsSubtitle =>
      'നിങ്ങളുടെ സ്റ്റോറി പ്രകടനവും പ്രേക്ഷകരും കണ്ടെത്തുക.';

  @override
  String get editMetadata => 'മെറ്റാഡാറ്റ എഡിറ്റ് ചെയ്യുക';

  @override
  String get markAsCompleted => 'പൂർത്തിയായതായി അടയാളപ്പെടുത്തുക';

  @override
  String get markAsOngoing => 'നടന്നുകൊണ്ടിരിക്കുന്നതായി അടയാളപ്പെടുത്തുക';

  @override
  String get dangerZone => 'അപകടമേഖല';

  @override
  String get deleteStoryPermanently => 'സ്റ്റോറി ശാശ്വതമായി ഇല്ലാതാക്കുക';

  @override
  String get globalRanking => 'ഗ്ലോബൽ റാങ്കിംഗ്';

  @override
  String get newAudioChapterTitle => 'പുതിയ ഓഡിയോ ചാപ്റ്റർ';

  @override
  String get untitledStory => 'തലക്കെട്ടില്ലാത്ത';

  @override
  String get anAuthor => 'ഒരു രചയിതാവ്';

  @override
  String get tapToContinue => 'തുടരാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get deleteDraft => 'ഡ്രാഫ്റ്റ് ഇല്ലാതാക്കുക';

  @override
  String get deleteDraftConfirm =>
      'ഈ ഡ്രാഫ്റ്റ് ശാശ്വതമായി ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get deleteAction => 'ഇല്ലാതാക്കുക';

  @override
  String get analysisTab => 'വിശകലനം';

  @override
  String get notEnoughChaptersForAnalysis =>
      'വിശകലനത്തിന് മതിയായ അധ്യായങ്ങൾ ഇല്ല.';

  @override
  String get engagementScore => 'ഇടപഴകൽ സ്കോർ';

  @override
  String get readingConsistency => 'വായന സ്ഥിരത';

  @override
  String get chapterTransitionRate => 'ചാപ്റ്റർ ട്രാൻസിഷൻ റേറ്റ് (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'സബ്സ്ക്രിപ്ഷൻ നിയന്ത്രിക്കുക';

  @override
  String get mySubscribers => 'എൻ്റെ വരിക്കാർ';

  @override
  String get mySubscribersDesc => 'നിങ്ങളുടെ വരിക്കാരെ കാണുക';

  @override
  String get appearance => 'രൂപഭാവം';

  @override
  String get mySubscriptionsTitle => 'എൻ്റെ സബ്സ്ക്രിപ്ഷനുകൾ';

  @override
  String get webVersionBeta => 'വെബ് പതിപ്പ് (ബീറ്റ)';

  @override
  String get webServer => 'വെബ് സെർവർ';

  @override
  String webServerRunning(String url) {
    return 'ഓട്ടം: $url';
  }

  @override
  String get webServerDesc =>
      'നിങ്ങളുടെ ഡെസ്ക്ടോപ്പ് ബ്രൗസറിൽ നിന്ന് നിങ്ങളുടെ സ്റ്റോറികൾ എഴുതുക';

  @override
  String get addressCopied => 'വിലാസം ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി!';

  @override
  String get webVersionTitle => 'കോഡെക്സ് വെബ് പതിപ്പ്';

  @override
  String get betaLabel => 'ബീറ്റ';

  @override
  String get webVersionDesc =>
      'കോഡെക്സ് വെബ് പതിപ്പ് നിലവിൽ ബീറ്റയിലും സജീവമായ വികസനത്തിലാണ്. ആപ്പ് ഉപയോഗിക്കുന്ന രചയിതാക്കൾക്ക് മാത്രമായി ഈ ഫീച്ചർ ലഭ്യമാണ്.';

  @override
  String get whyWebVersion => 'എന്തുകൊണ്ട് വെബ് പതിപ്പ്?';

  @override
  String get webFeature1 =>
      'ഒരു വലിയ സ്ക്രീനിൽ സുഖകരമായി എഴുതുക — നിങ്ങളുടെ സ്റ്റോറികൾ കൂടുതൽ കാര്യക്ഷമമായി എഴുതാൻ നിങ്ങളുടെ ഡെസ്ക്ടോപ്പിൻ്റെ വൈഡ് സ്ക്രീനും പൂർണ്ണ കീബോർഡും ഉപയോഗിക്കുക.';

  @override
  String get webFeature2 =>
      'തൽക്ഷണ സമന്വയം - നിങ്ങളുടെ ഫോണിലോ വെബിലോ നിങ്ങൾ എഴുതുന്നതെല്ലാം മറ്റൊരു പ്ലാറ്റ്‌ഫോമിൽ തൽക്ഷണം ദൃശ്യമാകും.';

  @override
  String get webFeature3 =>
      'പ്രൊഫഷണൽ എഴുത്ത് അനുഭവം - വിശാലമായ എഡിറ്റർ, നൂതന ടൂൾബാർ, ഡെസ്ക്ടോപ്പിന് അനുയോജ്യമായ ഇൻ്റർഫേസ് എന്നിവ ഉപയോഗിച്ച് നിങ്ങളുടെ രചയിതാവിൻ്റെ അനുഭവത്തെ അടുത്ത ഘട്ടത്തിലേക്ക് കൊണ്ടുപോകുക.';

  @override
  String get connectionInfo => 'കണക്ഷൻ വിവരം';

  @override
  String get connectionDesc =>
      'മുകളിലെ വിലാസം നിങ്ങളുടെ കമ്പ്യൂട്ടറിൻ്റെ ബ്രൗസറിൽ തുറക്കുക. നിങ്ങളുടെ ഫോണും കമ്പ്യൂട്ടറും ഒരേ വൈഫൈ നെറ്റ്‌വർക്കിൽ ആയിരിക്കണം.';

  @override
  String get betaWarning =>
      'ബീറ്റ സമയത്ത് ചില സവിശേഷതകൾ പരിമിതപ്പെടുത്തിയേക്കാം, അല്ലെങ്കിൽ അപ്രതീക്ഷിത പിശകുകൾ സംഭവിക്കാം. ഇത് 13 വ്യത്യസ്ത ഭാഷകളെ പിന്തുണയ്ക്കുന്നു, പക്ഷേ വിവർത്തനങ്ങൾ നഷ്‌ടപ്പെട്ടേക്കാം. നിങ്ങളുടെ അഭിപ്രായം ഞങ്ങൾക്ക് വളരെ വിലപ്പെട്ടതാണ്.';

  @override
  String get okButton => 'ശരി';

  @override
  String get themeTitle => 'തീം';

  @override
  String get themeLight => 'വെളിച്ചം';

  @override
  String get themeDark => 'ഇരുട്ട്';

  @override
  String get themeSystem => 'സിസ്റ്റം';

  @override
  String get chooseTheme => 'തീം തിരഞ്ഞെടുക്കുക';

  @override
  String get followDeviceSetting => 'ഉപകരണ ക്രമീകരണം പിന്തുടരുക';

  @override
  String get brightTheme => 'ബ്രൈറ്റ് തീം';

  @override
  String get darkThemeDesc => 'ഇരുണ്ട തീം';

  @override
  String get wrappedTotalReadTime => 'ആകെ വായന സമയം';

  @override
  String get wrappedReadHoursDesc => 'മണിക്കൂറുകൾ കഥകളിലേക്ക് ഊളിയിട്ടു';

  @override
  String get wrappedWordMarathon => 'വാക്ക് മാരത്തൺ';

  @override
  String get wrappedAuthorSoul => 'രചയിതാവ് സോൾ';

  @override
  String get wrappedWordsWrittenDesc => 'എഴുതിയ വാക്കുകൾ';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'ടോപ്പ് $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'കോഡെക്സ് വായനക്കാർക്കിടയിൽ';

  @override
  String wrappedStreakDays(int days) {
    return '$days ദിവസം';
  }

  @override
  String get wrappedStreakDesc => 'തുടർച്ചയായി എഴുതി - അത്ഭുതം!';

  @override
  String get wrappedKeepExploring => 'പര്യവേക്ഷണം തുടരുക!';

  @override
  String get challengeYearlyBooksDesc => 'ഈ വർഷം നിങ്ങൾ എത്ര കഥകൾ വായിക്കും?';

  @override
  String get challengeMonthlyGenres => 'ജെനർ എക്സ്പ്ലോറർ';

  @override
  String get challengeMonthlyGenresDesc =>
      'ഈ മാസം വ്യത്യസ്ത വിഭാഗങ്ങളിലുള്ള കഥകൾ വായിക്കുക';

  @override
  String get challengeNewAuthorsDesc => 'ഈ വർഷം പുതിയ എഴുത്തുകാരെ കണ്ടെത്തൂ';

  @override
  String get challengeReadingHours => 'മാരത്തൺ വായന';

  @override
  String get challengeReadingHoursDesc =>
      'ഈ വർഷം നിങ്ങൾ എത്ര മണിക്കൂർ വായിക്കും?';

  @override
  String get challengeChaptersRead => 'ചാപ്റ്റർ ഹണ്ടർ';

  @override
  String get challengeChaptersReadDesc =>
      'ഈ വർഷം നിങ്ങൾ എത്ര അധ്യായങ്ങൾ പൂർത്തിയാക്കും?';

  @override
  String get challengeTypeTitle1 => 'വാർഷിക വായന ലക്ഷ്യം';

  @override
  String get challengeTypeTitle2 => 'ജെനർ എക്സ്പ്ലോറർ';

  @override
  String get challengeTypeTitle3 => 'പുതിയ രചയിതാവിൻ്റെ കണ്ടെത്തൽ';

  @override
  String get challengeTypeTitle4 => 'മാരത്തൺ വായന';

  @override
  String get challengeTypeTitle5 => 'ചാപ്റ്റർ ഹണ്ടർ';

  @override
  String get challengeTypeDesc1 => 'കഥകൾ വായിച്ചു';

  @override
  String get challengeTypeDesc2 => 'വ്യത്യസ്ത വിഭാഗങ്ങൾ കണ്ടെത്തുക';

  @override
  String get challengeTypeDesc3 => 'പുതിയ എഴുത്തുകാരെ കണ്ടെത്തുക';

  @override
  String get challengeTypeDesc4 => 'വായന സമയം';

  @override
  String get challengeTypeDesc5 => 'അധ്യായങ്ങൾ പൂർത്തിയാക്കുക';

  @override
  String get bookClubNotStarted => 'ഇതുവരെ തുടങ്ങിയിട്ടില്ല';

  @override
  String get bookClubDefaultName => 'ബുക്ക് ക്ലബ്ബ്';

  @override
  String get bookClubWeek1 => 'ആഴ്ച 1';

  @override
  String get challengeDefault => 'വെല്ലുവിളി';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'ടൈപ്പ് ചെയ്യുന്നു...';

  @override
  String get startChatConversation =>
      'സംഭാഷണം ആരംഭിക്കുന്നതിന് ആദ്യ സന്ദേശം അയയ്‌ക്കുക.';

  @override
  String get chatBubblePost => 'പോസ്റ്റ്';

  @override
  String get chatBubblePostNotFound => 'പോസ്റ്റ് കണ്ടെത്തിയില്ല';

  @override
  String get chatBubbleAnonymous => 'അജ്ഞാതൻ';

  @override
  String get chatBubbleStory => 'കഥ';

  @override
  String get chatBubbleRead => 'വായിക്കുക';

  @override
  String get errorLoadingContent => 'ഉള്ളടക്കം ലോഡുചെയ്യുന്നതിൽ പിശക്.';

  @override
  String get newLikeTitle => 'പുതിയ ലൈക്ക്!';

  @override
  String chapterWithNumber(int number) {
    return 'അധ്യായം $number';
  }

  @override
  String get nextChapter => 'അടുത്ത അധ്യായം';

  @override
  String get prevChapter => 'മുൻ അധ്യായം';

  @override
  String get shareSelectedText => 'തിരഞ്ഞെടുത്ത വാചകം പങ്കിടുക';

  @override
  String get selectTextFirst => 'ആദ്യം ടെക്സ്റ്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String get shareAsDiscussionDescription =>
      'ചർച്ചകളിൽ ഒരു പോസ്റ്റായി പങ്കിടുക';

  @override
  String get shareStoryToFriendDescription => 'കഥ ഒരു സന്ദേശമായി അയക്കുക';

  @override
  String get selectTextToShare => 'പങ്കിടാൻ ടെക്‌സ്‌റ്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String get autoArrange => 'സ്വയമേവ ക്രമീകരിക്കുക';

  @override
  String get factionPowerInfluence => 'ശക്തിയും സ്വാധീന മൂല്യങ്ങളും';

  @override
  String get factionPower => 'ശക്തി';

  @override
  String get factionInfluence => 'സ്വാധീനം';

  @override
  String get factionLeader => 'വിഭാഗം നേതാവ്';

  @override
  String get factionLeaderRole => 'നേതാവ്';

  @override
  String get factionNoLeaderSelected => 'നേതാവിനെ തിരഞ്ഞെടുത്തിട്ടില്ല';

  @override
  String get factionNoLeader => 'നേതാവില്ല';

  @override
  String get factionNoMembers => 'ഈ വിഭാഗത്തിൽ ഇതുവരെ അംഗങ്ങളില്ല.';

  @override
  String factionPowerPercent(String value) {
    return 'ഫാക്ഷൻ പവർ: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'സ്വാധീനം: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'നേതാവ്: $name';
  }

  @override
  String get factionPowerLabel => 'ശക്തി';

  @override
  String get factionInfluenceLabel => 'സ്വാധീനം';

  @override
  String get timelineDateLabel => 'തീയതി / സമയം';

  @override
  String get mapLoadError =>
      'മാപ്പ് ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല (CORS / നെറ്റ്‌വർക്ക്)';

  @override
  String get mapCartographyPanel => 'കാർട്ടോഗ്രാഫി പാനൽ';

  @override
  String get mapAllLocations => 'എല്ലാ സ്ഥാനങ്ങളും';

  @override
  String get mapNoLocationsFound => 'ലൊക്കേഷനുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get mapPinLocationType => 'ലൊക്കേഷൻ തരം';

  @override
  String get mapPinDefault => 'സ്റ്റാൻഡേർഡ് പോയിൻ്റ്';

  @override
  String get mapPinCastle => 'കാസിൽ / കോട്ട';

  @override
  String get mapPinCity => 'നഗരം / സെറ്റിൽമെൻ്റ്';

  @override
  String get mapPinForest => 'വനം / പ്രദേശം';

  @override
  String get mapPinDungeon => 'തടവറ / നിലവറ';

  @override
  String get mapPinTemple => 'ക്ഷേത്രം / വിശുദ്ധ പ്രദേശം';

  @override
  String get relationTreeView => 'കുടുംബ വൃക്ഷം';

  @override
  String get relationNetworkView => 'റിലേഷൻ നെറ്റ്‌വർക്ക്';

  @override
  String generationLevel(int level) {
    return 'ജനറേഷൻ $level';
  }

  @override
  String get spouse => 'ഇണ';

  @override
  String get siblings => 'സഹോദരങ്ങൾ';

  @override
  String get descendants => 'സന്തതികൾ';

  @override
  String get ancestors => 'പൂർവ്വികർ';

  @override
  String get familyTreeTab => 'കുടുംബ വൃക്ഷം';

  @override
  String get moreFamilyTrees => 'കൂടുതൽ';

  @override
  String get createFamilyTree => 'ഫാമിലി ട്രീ സൃഷ്ടിക്കുക';

  @override
  String get familyTreeName => 'കുടുംബപ്പേര്';

  @override
  String get familyTreeNameHint => 'ഉദാ. ക്രാളി കുടുംബം';

  @override
  String get addFamilyMember => 'അംഗത്തെ ചേർക്കുക';

  @override
  String get editFamilyMember => 'അംഗം എഡിറ്റ് ചെയ്യുക';

  @override
  String get memberName => 'പേര്';

  @override
  String get memberNameHint => 'വ്യക്തിയുടെ പേര് നൽകുക';

  @override
  String get relatedTo => 'ബന്ധപ്പെട്ടത്';

  @override
  String get relationLabelTitle => 'ബന്ധം';

  @override
  String get relationLabelHint => 'ഉദാ. മകൻ, മകൾ, ഭാര്യ, പേരക്കുട്ടി...';

  @override
  String get familyFounder => 'കുടുംബ സ്ഥാപകൻ';

  @override
  String get noFamilyTreesYet =>
      'കുടുംബ വൃക്ഷങ്ങളൊന്നും ഇതുവരെ സൃഷ്ടിച്ചിട്ടില്ല.';

  @override
  String get noMembersYet =>
      'ഈ മരത്തിൽ ഇതുവരെ അംഗങ്ങളില്ല.\nസ്ഥാപകനെ ചേർത്തുകൊണ്ട് ആരംഭിക്കുക.';

  @override
  String get deleteFamilyTree => 'ഫാമിലി ട്രീ ഇല്ലാതാക്കുക';

  @override
  String get deleteMember => 'അംഗത്തെ ഇല്ലാതാക്കുക';

  @override
  String get familyTreeDeleteConfirm =>
      'ഈ ഫാമിലി ട്രീയും അതിലെ എല്ലാ അംഗങ്ങളും ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get memberDeleteConfirm => 'ഈ അംഗത്തെ ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get familyTreeCreated => 'കുടുംബ വൃക്ഷം സൃഷ്ടിച്ചു.';

  @override
  String get selectNone => 'ഒന്നുമില്ല (റൂട്ട് പൂർവ്വികൻ)';

  @override
  String get founderLabel => 'സ്ഥാപകൻ';

  @override
  String get swipeUpDiscover => 'കണ്ടെത്താൻ മുകളിലേക്ക് സ്വൈപ്പ് ചെയ്യുക';

  @override
  String get postSaved => 'പോസ്റ്റ് സംരക്ഷിച്ചു!';

  @override
  String get postUnsaved => 'സംരക്ഷിച്ചതിൽ നിന്ന് പോസ്റ്റ് നീക്കം ചെയ്തു.';

  @override
  String dailySwipesRemaining(int count) {
    return 'പ്രതിദിന സ്വൈപ്പുകൾ ഇടത്തേക്ക്: $count';
  }

  @override
  String get matchEveryone => 'എല്ലാവരും';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'പങ്കിട്ട താൽപ്പര്യം: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'പങ്കിട്ട ഫിക്ഷൻ രുചി ✍️';

  @override
  String get authorCompatibility => 'രചയിതാവിൻ്റെ അനുയോജ്യത ✨';

  @override
  String get itsAMatch => 'ഇത് ഒരു മത്സരമാണ്! 🎉';

  @override
  String get icebreakerPrompt =>
      'ഐസ് ബ്രേക്കർ: അവരോട് ചോദിക്കുക:\n\"എഴുതുമ്പോൾ നിങ്ങളെ ഏറ്റവും പ്രചോദിപ്പിക്കുന്നത് എന്താണ്?\" ✍️';

  @override
  String get addBook => 'പുസ്തകം ചേർക്കുക';

  @override
  String get matchProfilePreviewReason => 'പ്രൊഫൈൽ പ്രിവ്യൂ ✨';

  @override
  String get profileDefaultName => 'പേര്';

  @override
  String get genrePsychology => 'മനഃശാസ്ത്രം';

  @override
  String get genrePersonalGrowth => 'വ്യക്തിഗത വളർച്ച';

  @override
  String get focusModeTitle => 'ഫോക്കസ് മോഡ് (പോമോഡോറോ)';

  @override
  String get focusModeTooltip => 'ഫോക്കസ് മോഡ് (പോമോഡോറോ)';

  @override
  String get focusModeDescription =>
      'നിങ്ങളുടെ വായനാ സമയം സജ്ജമാക്കി ശ്രദ്ധ കേന്ദ്രീകരിക്കുക. സമയം കഴിയുമ്പോൾ നിങ്ങൾക്ക് 25 XP ലഭിക്കും!';

  @override
  String get focusModeComplete =>
      'നിങ്ങൾ ഫോക്കസ് മോഡ് വിജയകരമായി പൂർത്തിയാക്കി! നിങ്ങൾ 25 XP നേടി.';

  @override
  String get focusModeCongrats => 'അഭിനന്ദനങ്ങൾ!';

  @override
  String get focusModeClose => 'അടയ്ക്കുക';

  @override
  String get focusModePause => 'താൽക്കാലികമായി നിർത്തുക';

  @override
  String get focusModeResume => 'പുനരാരംഭിക്കുക';

  @override
  String get focusModeStop => 'നിർത്തുക';

  @override
  String get focusModeTestLabel => '10 സെക്കൻഡ് (ടെസ്റ്റ് മോഡ്)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes മിനിറ്റ്';
  }

  @override
  String get messagesTab => 'സന്ദേശങ്ങൾ';

  @override
  String get newDiscussion => 'പുതിയ ചർച്ച';

  @override
  String get filters => 'ഫിൽട്ടറുകൾ';

  @override
  String get allPosts => 'എല്ലാ പോസ്റ്റുകളും';

  @override
  String get popularTopics => 'ജനപ്രിയ വിഷയങ്ങൾ';

  @override
  String get myPosts => 'എൻ്റെ പോസ്റ്റുകൾ';

  @override
  String get communityFeed => 'കമ്മ്യൂണിറ്റി ഫീഡ്';

  @override
  String get searchDiscussionsHint => 'ചർച്ചകൾ തിരയുക...';

  @override
  String get popupAnnouncements => 'പോപ്പ്അപ്പ് പ്രഖ്യാപനങ്ങൾ';

  @override
  String get popupAnnouncementsDesc =>
      'ആപ്പിലും വെബ് ലോഞ്ചിലും ഉപയോക്താക്കൾക്ക് പ്രദർശിപ്പിക്കുന്ന ഇഷ്‌ടാനുസൃത അറിയിപ്പ് പോപ്പ്അപ്പുകൾ നിയന്ത്രിക്കുക.';

  @override
  String get newPopupAnnouncement => 'പുതിയ പോപ്പ്അപ്പ് പ്രഖ്യാപനം';

  @override
  String get editPopupAnnouncement => 'പ്രഖ്യാപനം എഡിറ്റ് ചെയ്യുക';

  @override
  String get popupTitle => 'പ്രഖ്യാപനത്തിൻ്റെ പേര്';

  @override
  String get popupMessage => 'അറിയിപ്പ് സന്ദേശം';

  @override
  String get popupImageUrl => 'ബാനർ ഇമേജ് URL (ഓപ്ഷണൽ)';

  @override
  String get popupButtonText => 'ബട്ടൺ ടെക്സ്റ്റ്';

  @override
  String get popupActionUrl => 'പ്രവർത്തന ലിങ്ക് (URL - ഓപ്ഷണൽ)';

  @override
  String get popupActiveDays => 'പ്രദർശന ദൈർഘ്യം';

  @override
  String get popupPlatform => 'ടാർഗെറ്റ് പ്ലാറ്റ്ഫോം';

  @override
  String get popupAllPlatforms => 'എല്ലാ പ്ലാറ്റ്ഫോമുകളും';

  @override
  String get popupOnlyMobile => 'മൊബൈൽ മാത്രം';

  @override
  String get popupOnlyWeb => 'വെബ് മാത്രം';

  @override
  String get popupPublishNow => 'ഇപ്പോൾ പ്രസിദ്ധീകരിക്കുക';

  @override
  String get popupAutoTranslateAll => 'എല്ലാ ഭാഷകളിലേക്കും വിവർത്തനം ചെയ്യുക';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 ഭാഷകളിലേക്ക് സ്വയമേവ വിവർത്തനം ചെയ്‌തു! അവലോകനം ചെയ്യാൻ ടാബുകൾ പരിശോധിക്കുക.';

  @override
  String get popupPreview => 'പ്രിവ്യൂ';

  @override
  String get popupPreviewMode => 'പ്രിവ്യൂ മോഡ് (അഡ്മിൻ ടെസ്റ്റ്)';

  @override
  String get popupStatistics => 'സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get popupViews => 'കാഴ്ചകൾ';

  @override
  String get popupClicks => 'ക്ലിക്കുകൾ';

  @override
  String get popupCtr => 'ക്ലിക്ക്-ത്രൂ റേറ്റ് (CTR)';

  @override
  String get popupRemainingDays => 'ശേഷിക്കുന്ന കാലയളവ്';

  @override
  String get popupUnlimited => 'അൺലിമിറ്റഡ് / അനിശ്ചിതത്വം';

  @override
  String get popupResetStats => 'സ്ഥിതിവിവരക്കണക്കുകൾ പുനഃസജ്ജമാക്കുക';

  @override
  String get popupDeleteConfirm => 'ഈ അറിയിപ്പ് ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get popupResetStatsConfirm =>
      'സ്റ്റാറ്റിസ്റ്റിക്കൽ കൗണ്ടറുകൾ പുനഃസജ്ജമാക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get popupNoAnnouncements =>
      'പോപ്പ്അപ്പ് അറിയിപ്പുകളൊന്നും ഇതുവരെ ചേർത്തിട്ടില്ല.';

  @override
  String get popupInspectNow => 'ഇപ്പോൾ പരിശോധിക്കുക';

  @override
  String get subscriptionMobileOnlyNotice =>
      'രചയിതാവിനെ സബ്‌സ്‌ക്രൈബുചെയ്യാനും പ്രീമിയം ഉള്ളടക്കം ആക്‌സസ് ചെയ്യാനും, ദയവായി കോഡെക്‌സ് മൊബൈൽ ആപ്പ് ഉപയോഗിക്കുക.';

  @override
  String get subscriptionRequiredNotice =>
      'സബ്‌സ്‌ക്രിപ്‌ഷൻ അപേക്ഷ അംഗീകരിക്കുകയോ സജീവമല്ല.';

  @override
  String get directMessages => 'നേരിട്ടുള്ള സന്ദേശങ്ങൾ';

  @override
  String get selectChatToStart =>
      'ചാറ്റിംഗ് ആരംഭിക്കാൻ ലിസ്റ്റിൽ നിന്ന് ഒരു സംഭാഷണം തിരഞ്ഞെടുക്കുക.';

  @override
  String get searchChats => 'ചാറ്റുകൾ അല്ലെങ്കിൽ ഉപയോക്താക്കളെ തിരയുക...';

  @override
  String get typeYourMessage => 'ഒരു സന്ദേശം ടൈപ്പ് ചെയ്യുക...';

  @override
  String get onlineNow => 'ഓൺലൈൻ';

  @override
  String get adminPortal => 'കോഡെക്സ് അഡ്മിൻ പോർട്ടൽ';

  @override
  String get adminPortalSubtitle =>
      'പൂർണ്ണമായ സിസ്റ്റം, ഉള്ളടക്കം, ഉപയോക്തൃ മാനേജ്മെൻ്റ് സെൻ്റർ';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'സ്റ്റോറി ഇല്ലാതാക്കുക';

  @override
  String get kullanicilarinCihazDilineGore =>
      'ഇത് ഉപയോക്താക്കളുടെ ഉപകരണ ഭാഷയ്ക്ക് അനുസൃതമായി ഇമോജി ഫ്ലവർ അറിയിപ്പുകൾ അയയ്ക്കുന്നു.';

  @override
  String get profilBasariylaTamamlandi => 'പ്രൊഫൈൽ വിജയകരമായി പൂർത്തിയാക്കി!';

  @override
  String get yetkisizErisim => '⛔ അനധികൃത പ്രവേശനം';

  @override
  String get yeniHikayeBaslat => 'പുതിയ കഥ ആരംഭിക്കുക';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'നിങ്ങളുടെ പ്രൊഫൈലിൻ്റെ മുകളിൽ ദൃശ്യമാകുന്ന വലിയ ചിത്രം. ശുപാർശ ചെയ്യുന്നത്: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ ഉപയോക്താവിനെ എണ്ണാൻ അറിയിപ്പ് അയച്ചു!';

  @override
  String get buHikayeYetiskinIcerik =>
      'ഈ സ്റ്റോറിയിൽ മുതിർന്നവർക്കുള്ള ഉള്ളടക്കം അടങ്ങിയിരിക്കുന്നു.';

  @override
  String get gider => 'ചെലവ്';

  @override
  String get dugumKaydedildi => 'നോഡ് സംരക്ഷിച്ചു.';

  @override
  String get str1Bolum => '1 എപ്പിസോഡ്';

  @override
  String get yeniBolumYaz => 'ഒരു പുതിയ അധ്യായം എഴുതുക';

  @override
  String get hikayeYayinlansinMi => 'കഥ പ്രസിദ്ധീകരിക്കണോ?';

  @override
  String get kanalBulunamadi => 'ചാനൽ കണ്ടെത്തിയില്ല.';

  @override
  String get str7Gun1Hafta => '7 ദിവസം (1 ആഴ്ച)';

  @override
  String get hataNexterror => 'പിശക്: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'പണം സമ്പാദിക്കുക, വാങ്ങൽ, ഉത്തരവാദിത്തങ്ങൾ';

  @override
  String get istatistiklerSifirlandi => 'സ്ഥിതിവിവരക്കണക്കുകൾ പുനഃസജ്ജമാക്കി.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'ഇതുവരെ അഭിപ്രായങ്ങളൊന്നുമില്ല.\\nഅഭിപ്രായമിടുന്ന ആദ്യത്തെയാളാകൂ!';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'ഹാൻഡ്‌സ് ഫ്രീ സ്മാർട്ട് സ്‌ക്രോളിംഗ്';

  @override
  String get bolumBasligiYazin => 'ഒരു വിഭാഗത്തിൻ്റെ പേര് എഴുതുക...';

  @override
  String get hikayeyiSil1 => 'സ്റ്റോറി ഇല്ലാതാക്കുക';

  @override
  String get bosBolumEkle => 'ശൂന്യമായ വിഭാഗം ചേർക്കുക';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'നിങ്ങളുടെ സ്വന്തം കഥയിലേക്ക് നിങ്ങൾക്ക് സമ്മാനങ്ങൾ അയയ്ക്കാൻ കഴിയില്ല!';

  @override
  String get ortalamaOkumaSuresi => 'ശരാശരി വായന സമയം';

  @override
  String get kapakFotografiGuncellendi => 'കവർ ഫോട്ടോ അപ്‌ഡേറ്റ് ചെയ്‌തു!';

  @override
  String get buHikayeIcinHediye =>
      'സമ്മാനം അയയ്ക്കൽ ഫീച്ചർ ഈ സ്റ്റോറിയിൽ സജീവമല്ല.';

  @override
  String get henuzTartismaBulunmuyor => 'ഇതുവരെ ചർച്ചകളൊന്നും നടന്നിട്ടില്ല.';

  @override
  String get girisYapmalisiniz => 'നിങ്ങൾ ലോഗിൻ ചെയ്യണം.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'മാന്ത്രികൻ നിങ്ങളുടെ സാഹസികത ഒരുക്കിയിരിക്കുന്നു!';

  @override
  String get magazaUrunIdSku => 'സ്റ്റോർ ഉൽപ്പന്ന ഐഡി (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'എല്ലാ ഉപയോക്താക്കൾക്കും അറിയിപ്പ് അയയ്‌ക്കുക';

  @override
  String get bolumleriYonet => 'വിഭാഗങ്ങൾ കൈകാര്യം ചെയ്യുക';

  @override
  String get girisYapmanizGerekiyor => 'നിങ്ങൾ ലോഗിൻ ചെയ്യേണ്ടതുണ്ട്';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'നിങ്ങൾ നോഡുകൾ ചേർക്കുമ്പോൾ, റോഡ് മാപ്പ് സ്വയമേവ സൃഷ്ടിക്കപ്പെടും.';

  @override
  String get islemYapiliyor => 'ഇടപാട് പുരോഗമിക്കുന്നു...';

  @override
  String get ulkeDagilimi => '🌍 രാജ്യ വിതരണം';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(ഡാറ്റ[';

  @override
  String get metinKopyalandi => 'വാചകം പകർത്തി';

  @override
  String get secenekI1Orn => 'ഓപ്ഷൻ i + 1 (ഉദാ: ഇടത്തേക്ക് നീക്കുക)';

  @override
  String get profilFotografi => 'പ്രൊഫൈൽ ഫോട്ടോ';

  @override
  String get sonGuncellenen => 'അവസാനം അപ്ഡേറ്റ് ചെയ്തത്';

  @override
  String get sesDosyasiBasariylaYuklendi => 'ഓഡിയോ ഫയൽ അപ്‌ലോഡ് ചെയ്‌തു.';

  @override
  String get buyut => 'വലുതാക്കുക';

  @override
  String get hikayeBasariylaSilindi => 'സ്റ്റോറി വിജയകരമായി ഇല്ലാതാക്കി.';

  @override
  String get henuzKullaniciDilVerisi =>
      'ഇതുവരെ ഉപയോക്തൃ ഭാഷാ ഡാറ്റ ഒന്നുമില്ല.';

  @override
  String get codexYoneticiKonsolu => 'കോഡെക്സ് അഡ്മിൻ കൺസോൾ';

  @override
  String get str30Gun1Ay => '30 ദിവസം (1 മാസം)';

  @override
  String get sesEsleme => 'വോയ്സ് മാച്ചിംഗ്';

  @override
  String get pleaseSelectAChannel => 'ദയവായി ഒരു ചാനൽ ചിത്രം തിരഞ്ഞെടുക്കുക';

  @override
  String get coinMiktari => 'കോയിൻ തുക';

  @override
  String get siralamayiGuncelle => 'റാങ്കിംഗ് അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 കോഡെക്സ്. എല്ലാ അവകാശങ്ങളും നിക്ഷിപ്തം.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'നിങ്ങളുടെ വോട്ട് വിജയകരമായി രജിസ്റ്റർ ചെയ്തു! കഥയുടെ വിധി നിർണ്ണയിക്കപ്പെടുന്നു.';

  @override
  String get gelir => 'വരുമാനം';

  @override
  String get birMesajYazinGondermek =>
      'ഒരു സന്ദേശം ടൈപ്പ് ചെയ്യുക... (അയയ്‌ക്കാൻ നൽകുക, പുതിയ ലൈനിനായി Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'നിങ്ങളുടെ അക്കൗണ്ട് സുരക്ഷയും ഉപയോക്തൃ മുൻഗണനകളും നിയന്ത്രിക്കുക.';

  @override
  String get profilFotografiGuncellendi => 'പ്രൊഫൈൽ ഫോട്ടോ അപ്‌ഡേറ്റ് ചെയ്‌തു!';

  @override
  String get profiliGor => 'പ്രൊഫൈൽ കാണുക';

  @override
  String get gelismisOzellikler => 'വിപുലമായ ഫീച്ചറുകൾ';

  @override
  String get sekmeBulunamadi => 'ടാബ് കണ്ടെത്തിയില്ല';

  @override
  String get appleGirisHatasiE => 'ആപ്പിൾ ലോഗിൻ പിശക്: ഇ';

  @override
  String get profiliGoruntule => 'പ്രൊഫൈൽ കാണുക';

  @override
  String get detayIcinTikla => 'വിശദാംശങ്ങൾക്ക് ക്ലിക്ക് ചെയ്യുക';

  @override
  String get yapayZekaOzellikleriniTum =>
      'എല്ലാ ഉപയോക്താക്കൾക്കും AI സവിശേഷതകൾ ഓൺ/ഓഫ് ചെയ്യുക.';

  @override
  String get str1BuradanBasla => '1. ഇവിടെ ആരംഭിക്കുക';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് ലോഗ് ഔട്ട് ചെയ്യണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get ornekAlintiEkle => '🎲 സാമ്പിൾ ഉദ്ധരണി ചേർക്കുക';

  @override
  String get str3Gun => '3 ദിവസം';

  @override
  String get hikayeDallanmaHaritasi => 'സ്റ്റോറി ബ്രാഞ്ചിംഗ് മാപ്പ്';

  @override
  String get enCokOkunan10 => 'ഏറ്റവും കൂടുതൽ വായിക്കപ്പെട്ട 10 വാർത്തകൾ';

  @override
  String get yazarVeyaKullaniciAra => 'രചയിതാവിനെയോ ഉപയോക്താവിനെയോ തിരയുക...';

  @override
  String get buyuMaceraOkulVe =>
      'മാജിക്, സാഹസികത, സ്കൂൾ, ആഴത്തിലുള്ള പ്രപഞ്ചങ്ങൾ';

  @override
  String get ornCodex32Buyuk => 'ഉദാ: കോഡെക്സ് 3.2 പ്രധാന അപ്ഡേറ്റ്!';

  @override
  String get yeniBolumOlusturVe => 'പുതിയ പാർട്ടീഷൻ ഉണ്ടാക്കി മൌണ്ട് ചെയ്യുക';

  @override
  String get otomatikTaslakOlusturur => 'സ്വയമേവ ഡ്രാഫ്റ്റുകൾ സൃഷ്ടിക്കുന്നു';

  @override
  String get yorumunuzuYazin => 'നിങ്ങളുടെ അഭിപ്രായം എഴുതൂ...';

  @override
  String get lutfenBirHikayeSecin => 'ദയവായി ഒരു കഥ തിരഞ്ഞെടുക്കുക.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'പണമടച്ചുള്ള സ്റ്റോറിയായി പ്രസിദ്ധീകരിക്കുക';

  @override
  String get degistir => 'മാറ്റുക';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ ഭാഷകളിൽ[തിരഞ്ഞെടുത്ത ഭാഷ] ഉപയോക്താവിനെ എണ്ണാൻ അറിയിപ്പ് അയച്ചു!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'പ്ലേ ചെയ്യാൻ ഫയലുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get yoneticiPaneliniAc => 'അഡ്മിൻ പാനൽ തുറക്കുക';

  @override
  String get siralama => 'ക്രമീകരണം';

  @override
  String get henuzMesajinizYok => 'നിങ്ങൾക്ക് ഇതുവരെ സന്ദേശങ്ങളൊന്നുമില്ല';

  @override
  String get str10801620Onerilir => '1080×1620 ശുപാർശ ചെയ്യുന്നു';

  @override
  String get okumaHizi => 'വായന വേഗത';

  @override
  String get lutfenEnAzBir =>
      'കുറഞ്ഞത് ഒരു ഭാഷയിലെങ്കിലും ശീർഷകവും അറിയിപ്പ് വാചകവും പൂരിപ്പിക്കുക.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'റഫറൽ ലിങ്ക് (URL - എല്ലാ ഭാഷകൾക്കും പൊതുവായത്)';

  @override
  String get str14Gun2Hafta => '14 ദിവസം (2 ആഴ്ച)';

  @override
  String get str10Bolum => '10 എപ്പിസോഡുകൾ';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'ഇതുവരെ ലിംഗവിവരങ്ങളൊന്നുമില്ല.';

  @override
  String get platformKurallariKullanimKosullari =>
      'പ്ലാറ്റ്ഫോം നിയമങ്ങൾ, ഉപയോഗ നിബന്ധനകൾ, സ്വകാര്യതാ നയങ്ങൾ.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'നിങ്ങളുടെ സ്റ്റോറികളിലും കമൻ്റുകളിലും ദൃശ്യമാകുന്ന വൃത്താകൃതിയിലുള്ള അവതാർ.';

  @override
  String get sehirDagilimi => '🏙️ സിറ്റി ഡിസ്ട്രിബ്യൂഷൻ';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'എല്ലാ ഉപയോക്താക്കൾക്കും അറിയിപ്പ് അയയ്ക്കുന്നു.';

  @override
  String get tumHayaletVerileriSiler =>
      'എല്ലാ ഗോസ്റ്റ് ഡാറ്റയും ഇല്ലാതാക്കുകയും കൗണ്ടറുകൾ യഥാർത്ഥ ഡാറ്റയിലേക്ക് സമന്വയിപ്പിക്കുകയും ചെയ്യുന്നു.';

  @override
  String get altin => 'സ്വർണ്ണം';

  @override
  String get enCokBegenilen => 'ഏറ്റവും ഇഷ്ടപ്പെട്ടത്';

  @override
  String get magazaUrunId => 'സ്റ്റോർ ഉൽപ്പന്ന ഐഡി';

  @override
  String get enFazla2Secenek => 'പരമാവധി 2 ഓപ്ഷനുകൾ';

  @override
  String get kisaBirAltNot =>
      'നിങ്ങൾക്ക് ഒരു ചെറിയ അടിക്കുറിപ്പോ സന്ദർഭമോ ചേർക്കാം.';

  @override
  String get kapakResmiSec => 'കവർ ചിത്രം തിരഞ്ഞെടുക്കുക';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'പ്രഖ്യാപന വാചകം ഉപയോക്താക്കൾക്ക് കാണിക്കും...';

  @override
  String get buBolumuSilmekIstediginize =>
      'ഈ വിഭാഗം ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ? ഈ പ്രവർത്തനം പഴയപടിയാക്കാനാകില്ല.';

  @override
  String get nasilYapilir => 'എങ്ങനെ?';

  @override
  String get dileOzelBildirim => 'ഭാഷാ പ്രത്യേക അറിയിപ്പ്';

  @override
  String get fotografYuklenemediE =>
      'ഫോട്ടോ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: ഇ';

  @override
  String get yeniBolumOlusturulduVe =>
      'പുതിയ വിഭാഗം സൃഷ്‌ടിക്കുകയും ലിങ്ക് ചെയ്യുകയും ചെയ്‌തു: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'ചാനലിലേക്ക് ഇതുവരെ സന്ദേശങ്ങളൊന്നും അയച്ചിട്ടില്ല.';

  @override
  String get ozelBirArkaPlan =>
      'ഒരു ഇഷ്‌ടാനുസൃത പശ്ചാത്തല ഫോട്ടോ അപ്‌ലോഡ് ചെയ്യുക അല്ലെങ്കിൽ വർണ്ണ ഗ്രേഡിയൻ്റുകൾ ഇഷ്ടാനുസൃതമാക്കുക.';

  @override
  String get yeniDuyuru => 'പുതിയ പ്രഖ്യാപനം';

  @override
  String get str90Gun3Ay => '90 ദിവസം (3 മാസം)';

  @override
  String get duyuruSilindi => 'അറിയിപ്പ് ഇല്ലാതാക്കി.';

  @override
  String get hataSnapshoterror => 'പിശക്: snapshot.error';

  @override
  String get yorumGonderilemedi => 'അഭിപ്രായം അയയ്ക്കാൻ കഴിഞ്ഞില്ല.';

  @override
  String get duyuruyuSil => 'പ്രഖ്യാപനം ഇല്ലാതാക്കുക';

  @override
  String get buHikayeyeIlkYorumu => 'ഈ സ്റ്റോറിയിൽ ആദ്യം അഭിപ്രായം പറയൂ!';

  @override
  String get ilkBolumuYaz => 'ആദ്യ അധ്യായം എഴുതുക';

  @override
  String get gelismisDuzenleyici => 'വിപുലമായ എഡിറ്റർ';

  @override
  String get bildirimIcerigi => 'അറിയിപ്പ് ഉള്ളടക്കം';

  @override
  String get bolumBasligi => 'വിഭാഗത്തിൻ്റെ പേര്...';

  @override
  String get buHikayeninTelifHaklari => 'ഈ കഥയുടെ പകർപ്പവകാശം എനിക്കുള്ളതാണ്.';

  @override
  String get coinMiktari1 => 'നാണയങ്ങളുടെ അളവ്';

  @override
  String get sesEslemeleriKaydedildi => 'ശബ്ദ പൊരുത്തങ്ങൾ റെക്കോർഡുചെയ്‌തു!';

  @override
  String get str3YazarNotuAciklama =>
      '3. രചയിതാവിൻ്റെ കുറിപ്പ് / വിവരണം (ഓപ്ഷണൽ)';

  @override
  String get kirpBaslangic => 'ട്രിം സ്റ്റാർട്ട്';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'നിങ്ങളുടെ സൃഷ്ടികളിൽ നിന്ന് പണം സമ്പാദിക്കുക, നിങ്ങളുടെ രചയിതാവിൻ്റെ നില വർദ്ധിപ്പിക്കുക, ഇവൻ്റുകളിൽ പങ്കെടുക്കുക.';

  @override
  String get enCokOkunan => 'ഏറ്റവും കൂടുതൽ വായിച്ചത്';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ ബഹുഭാഷാ പോപ്പ്-അപ്പ് പ്രഖ്യാപനം വിജയകരമായി പ്രസിദ്ധീകരിച്ചു!';

  @override
  String get sesliOkumaTts => 'ഉറക്കെ വായിക്കുക (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (കറൻസി സിം)';

  @override
  String get onizleTest => 'പ്രിവ്യൂ (ടെസ്റ്റ്)';

  @override
  String get ceviriHatasiE => 'വിവർത്തന പിശക്: ഇ';

  @override
  String get hataE => 'പിശക്: ഇ';

  @override
  String get sesDosyasiSecilirkenHata =>
      'ഓഡിയോ ഫയൽ തിരഞ്ഞെടുക്കുന്നതിൽ പിശക്: ഇ';

  @override
  String get konumAlinamadiE => 'ലൊക്കേഷൻ ലഭിക്കുന്നതിൽ പരാജയപ്പെട്ടു: ഇ';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'അറ്റകുറ്റപ്പണികൾ സീക്വൻസ് ഡാറ്റ സംരക്ഷിക്കുന്നു.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ എല്ലാ ഉപയോക്താക്കൾക്കും വിജയകരമായി വിതരണം ചെയ്തു.';

  @override
  String get anaSayfayaDon => 'ഹോം പേജിലേക്ക് മടങ്ങുക';

  @override
  String get yeniSohbetBaslat => 'പുതിയ ചാറ്റ് ആരംഭിക്കുക';

  @override
  String get satis => 'വിൽപ്പന';

  @override
  String get vazgec => 'റദ്ദാക്കുക';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'വായനക്കാരുടെ ശ്രദ്ധ പിടിച്ചുപറ്റുന്ന ഒരു പഞ്ച് വാക്യമോ ഉദ്ധരണിയോ എഴുതുക.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'ഒരു പരസ്യരഹിത അനുഭവത്തിനും എക്സ്ക്ലൂസീവ് എപ്പിസോഡുകൾക്കും മറ്റും അപ്ഗ്രേഡ് ചെയ്യുക.';

  @override
  String get koleksiyonAdi => 'ശേഖരത്തിൻ്റെ പേര്...';

  @override
  String get yeniYorum => 'പുതിയ അഭിപ്രായം';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'നിങ്ങളുടെ കഥ വായനക്കാർക്ക് ദൃശ്യമാകും. നിങ്ങൾക്ക് തുടരണോ?';

  @override
  String get kucult => 'കുറയ്ക്കുക';

  @override
  String get sistemOnarildiResult => '✅ സിസ്റ്റം റിപ്പയർ ചെയ്തു: ഫലം[';

  @override
  String get topluSistemMesaji => 'ബൾക്ക് സിസ്റ്റം സന്ദേശം';

  @override
  String get str365Gun1Yil => '365 ദിവസം (1 വർഷം)';

  @override
  String get burasiHenuzBaglanmadi => 'ഈ സ്ഥലം ഇതുവരെ ബന്ധിപ്പിച്ചിട്ടില്ല!';

  @override
  String get dileOzelTopluBildirim => 'ഭാഷാ-നിർദ്ദിഷ്ട ബൾക്ക് അറിയിപ്പ്';

  @override
  String get mesajIcerigi => 'സന്ദേശ ഉള്ളടക്കം';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'മാസ്റ്റർ വോയ്‌സ് അഭിനേതാക്കളിൽ നിന്ന് നിങ്ങൾക്ക് കേൾക്കാൻ കഴിയുന്ന എപ്പിസോഡുകൾ';

  @override
  String get ayarlarYakindaEklenecek => 'ക്രമീകരണങ്ങൾ ഉടൻ ചേർക്കും';

  @override
  String get simdiYukselt => 'ഇപ്പോൾ അപ്ഗ്രേഡ് ചെയ്യുക';

  @override
  String get yorumBegenisi => 'കമൻ്റ് ലൈക്കുകൾ';

  @override
  String get oynatmaHatasiE => 'പ്ലേബാക്ക് പിശക്: ഇ';

  @override
  String get gorselAfisUrlIstege => 'ചിത്രം / ബാനർ URL (ഓപ്ഷണൽ - പൊതുവായത്)';

  @override
  String get hemenBaslayalim => 'നമുക്ക് ഇപ്പോൾ ആരംഭിക്കാം!';

  @override
  String get gecersizGorselUrl => '⚠️ അസാധുവായ ഇമേജ് URL';

  @override
  String get ileri => 'മുന്നോട്ട്';

  @override
  String get gumus => 'വെള്ളി';

  @override
  String get yazarlar => 'രചയിതാക്കൾ';

  @override
  String get siteyeDon => 'സൈറ്റിലേക്ക് മടങ്ങുക';

  @override
  String get destekYaniti => 'പിന്തുണ പ്രതികരണം';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'കണ്ടെത്തൽ ഫീഡിൽ ഉദ്ധരണികൾ പങ്കിടുക';

  @override
  String get str1HikayeBaglantisiIstege => '1. സ്റ്റോറി ലിങ്ക് (ഓപ്ഷണൽ)';

  @override
  String get usernameStreakGunSeri =>
      '@ഉപയോക്തൃനാമം • 🔥 സ്ട്രീക്ക് ഡേ സീരിയൽ • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'പ്രതിമാസം സ്വയമേവ പുതുക്കുന്നു';

  @override
  String get ornIncele => 'ഉദാ: അവലോകനം';

  @override
  String get yetiskinIcerik18 => 'മുതിർന്നവർക്കുള്ള ഉള്ളടക്കം (18+)';

  @override
  String get yorumunuzGonderildi => 'നിങ്ങളുടെ അഭിപ്രായം അയച്ചു!';

  @override
  String get baskaBirHikayedenIlham =>
      'മറ്റൊരു കഥയിൽ നിന്ന് പ്രചോദനം ഉൾക്കൊണ്ട്';

  @override
  String get baslikVeIcerikBos => 'ശീർഷകവും ഉള്ളടക്കവും ശൂന്യമായിരിക്കരുത്!';

  @override
  String get lutfenOnceBirDilde =>
      'ദയവായി ആദ്യം ഒരു ഭാഷയിൽ തലക്കെട്ടും സന്ദേശവും എഴുതുക, തുടർന്ന് സ്വയമേവ വിവർത്തനം ചെയ്യുക.';

  @override
  String get herkeseGonder => 'എല്ലാവർക്കും അയയ്ക്കുക';

  @override
  String get kapakFotografi => 'കവർ ഫോട്ടോ';

  @override
  String get cikar => 'പലിശ';

  @override
  String get henuzYasVerisiBulunmuyor => 'ഇതുവരെ പ്രായ വിവരങ്ങളൊന്നുമില്ല.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'ശീർഷകം (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'ദയവായി ഒരു ഉദ്ധരണി അല്ലെങ്കിൽ ടീസർ വാചകം നൽകുക.';

  @override
  String get mesajiniz => 'നിങ്ങളുടെ സന്ദേശം...';

  @override
  String get hataOlustuE => 'പിശക് സംഭവിച്ചു: ഇ';

  @override
  String get bildirimlerGonderiliyor => '🚀 അറിയിപ്പുകൾ അയയ്‌ക്കുന്നു...';

  @override
  String get yalnizcaCodex => 'കോഡെക്സ് മാത്രം';

  @override
  String get toplulugunEnCokOkudugu =>
      'സമൂഹം ഏറ്റവും കൂടുതൽ വായിക്കുകയും സംസാരിക്കുകയും ചെയ്യുന്ന കഥകൾ';

  @override
  String get ortakliktanCikar => 'പങ്കാളിത്തത്തിൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get bolumKaydedildi => 'എപ്പിസോഡ് റെക്കോർഡ് ചെയ്തു';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'സിസ്റ്റം അഡ്മിനിസ്ട്രേഷൻ, മോഡറേഷൻ, ഫിനാൻസ്, ഷോകേസ് ടൂളുകൾ എന്നിവ ആക്സസ് ചെയ്യുക.';

  @override
  String get alintilandi => 'ഉദ്ധരിച്ചു';

  @override
  String get dahaFazlaGor => 'കൂടുതൽ കാണുക';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'വിസാർഡ് ഉപയോഗിച്ച് ആരംഭിക്കുക (ആമുഖം + 2 അവസാനങ്ങൾ)';

  @override
  String get str1Gun => '1 ദിവസം';

  @override
  String get gorselGonder => 'ചിത്രം അയയ്ക്കുക';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'തീർപ്പാക്കാത്ത സബ്‌സ്‌ക്രിപ്‌ഷൻ അപേക്ഷകളൊന്നുമില്ല.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ ഓഡിയോ സ്റ്റോറികളും ആഖ്യാനങ്ങളും';

  @override
  String get bolumSilindi => 'വിഭാഗം ഇല്ലാതാക്കി';

  @override
  String get ornHarikaHaber => 'ഉദാ: മഹത്തായ വാർത്ത! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'നിങ്ങളുടെ സ്റ്റോറി വിശദമായി ലോകവുമായി പങ്കിടുക';

  @override
  String get hikayeleriniKesfetYazVe =>
      'നിങ്ങളുടെ കഥകൾ കണ്ടെത്തുക, എഴുതുക, പങ്കിടുക.';

  @override
  String get hikayeyiGoruntule => 'കഥ കാണുക';

  @override
  String get bildirimBasligi => 'അറിയിപ്പ് ശീർഷകം';

  @override
  String get ornYeniBolumYayinlandi =>
      'ഉദാ: പുതിയ എപ്പിസോഡ് പുറത്തിറങ്ങി, ഇപ്പോൾ വായിക്കൂ! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'സമൂഹത്തിൻ്റെ തിളങ്ങുന്ന പുതിയ എഴുത്തുകാർ';

  @override
  String get silinecek => 'ഇല്ലാതാക്കും';

  @override
  String get buPaneleErismekIcin =>
      'ഈ പാനൽ ആക്സസ് ചെയ്യുന്നതിന് നിങ്ങൾ ലോഗിൻ ചെയ്യണം.';

  @override
  String get str2AlintiTeaserMetni => '2. ഉദ്ധരണി & ടീസർ വാചകം';

  @override
  String get henuzAktifOkurVerisi => 'സജീവമായ റീഡർ ഡാറ്റ ഇതുവരെ ഇല്ല.';

  @override
  String get tirnakIcineAl => '❝ ഇത് ഉദ്ധരണികളിൽ ഉൾപ്പെടുത്തുക';

  @override
  String get ornBolum4 => 'ഉദാ: അധ്യായം 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ ബഹുഭാഷാ പ്രഖ്യാപനം അപ്ഡേറ്റ് ചെയ്തു!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ ഉപയോക്താക്കളുടെ എണ്ണം അപ്‌ഡേറ്റുചെയ്‌തു, നഷ്‌ടമായ പ്രൊഫൈൽ നന്നാക്കി!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'ഉയർന്ന സ്‌കോറുകളുള്ള മറഞ്ഞിരിക്കുന്ന മുത്തുകൾ കണ്ടെത്താനായി കാത്തിരിക്കുന്നു';

  @override
  String get fiyat => 'വില (\\)';

  @override
  String get kirpBitisSil => 'അവസാനം ട്രിം ചെയ്യുക (ഇല്ലാതാക്കുക)';

  @override
  String get kapsamliSistemOnarimi => 'സമഗ്രമായ സിസ്റ്റം റിപ്പയർ';

  @override
  String get romanVeyaOykuKurgusu => 'ഒരു നോവലോ ചെറുകഥയോ സൃഷ്ടിക്കുക';

  @override
  String get str4GorselDegradeTasarimi => '4. വിഷ്വൽ & ഗ്രേഡിയൻ്റ് ഡിസൈൻ';

  @override
  String get henuzBolumEklenmemis => 'ഇതുവരെ അധ്യായങ്ങളൊന്നും ചേർത്തിട്ടില്ല.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'ദയവായി ഒരു ഉദ്ധരണി അല്ലെങ്കിൽ ബ്ലർബ് എഴുതുക.';

  @override
  String get teaserPaylas => 'ടീസർ പങ്കിടുക';

  @override
  String get monetizationAndResponsibilities =>
      'പണം സമ്പാദിക്കുക, വാങ്ങൽ, ഉത്തരവാദിത്തങ്ങൾ';

  @override
  String get voiceMappingsSaved => 'ശബ്ദ പൊരുത്തങ്ങൾ റെക്കോർഡുചെയ്‌തു!';

  @override
  String get storyLinkOptional => '1. സ്റ്റോറി ലിങ്ക് (ഓപ്ഷണൽ)';

  @override
  String get quoteTeaserTextTitle => '2. ഉദ്ധരണി & ടീസർ വാചകം';

  @override
  String get writeCatchySentenceOrQuote =>
      'വായനക്കാരുടെ ശ്രദ്ധ പിടിച്ചുപറ്റുന്ന ഒരു പഞ്ച് വാക്യമോ ഉദ്ധരണിയോ എഴുതുക.';

  @override
  String get authorNoteOptional => '3. രചയിതാവിൻ്റെ കുറിപ്പ് / വിവരണം (ഓപ്ഷണൽ)';

  @override
  String get addShortNoteOrContext =>
      'നിങ്ങൾക്ക് ഒരു ചെറിയ അടിക്കുറിപ്പോ സന്ദർഭമോ ചേർക്കാം.';

  @override
  String get imageAndGradientDesign => '4. വിഷ്വൽ & ഗ്രേഡിയൻ്റ് ഡിസൈൻ';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'ഒരു ഇഷ്‌ടാനുസൃത പശ്ചാത്തല ഫോട്ടോ അപ്‌ലോഡ് ചെയ്യുക അല്ലെങ്കിൽ വർണ്ണ ഗ്രേഡിയൻ്റുകൾ ഇഷ്ടാനുസൃതമാക്കുക.';

  @override
  String get copyrightBelongsToMe => 'ഈ കഥയുടെ പകർപ്പവകാശം എനിക്കുള്ളതാണ്.';

  @override
  String get matureContent18 => 'മുതിർന്നവർക്കുള്ള ഉള്ളടക്കം (18+)';

  @override
  String get storyContainsMatureContent =>
      'ഈ സ്റ്റോറിയിൽ മുതിർന്നവർക്കുള്ള ഉള്ളടക്കം അടങ്ങിയിരിക്കുന്നു.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'നിങ്ങൾക്ക് കോഡക്സിൽ മാത്രം വായിക്കാനാകുന്ന എക്സ്ക്ലൂസീവ് സീരീസ്';

  @override
  String get mostReadAndDiscussedStories =>
      'സമൂഹം ഏറ്റവും കൂടുതൽ വായിക്കുകയും സംസാരിക്കുകയും ചെയ്യുന്ന കഥകൾ';

  @override
  String get top10ReadStories => 'ഏറ്റവും കൂടുതൽ വായിക്കപ്പെട്ട 10 വാർത്തകൾ';

  @override
  String get audioStoriesAndNarrations => '🎙️ ഓഡിയോ സ്റ്റോറികളും ആഖ്യാനങ്ങളും';

  @override
  String get episodesNarratedByMasters =>
      'മാസ്റ്റർ വോയ്‌സ് അഭിനേതാക്കളിൽ നിന്ന് നിങ്ങൾക്ക് കേൾക്കാൻ കഴിയുന്ന എപ്പിസോഡുകൾ';

  @override
  String get magicAdventureSchoolUniverses =>
      'മാജിക്, സാഹസികത, സ്കൂൾ, ആഴത്തിലുള്ള പ്രപഞ്ചങ്ങൾ';

  @override
  String get newShiningAuthorsOfCommunity =>
      'സമൂഹത്തിൻ്റെ തിളങ്ങുന്ന പുതിയ എഴുത്തുകാർ';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'ഉയർന്ന സ്‌കോറുകളുള്ള മറഞ്ഞിരിക്കുന്ന മുത്തുകൾ കണ്ടെത്താനായി കാത്തിരിക്കുന്നു';

  @override
  String get manageAccountSecurityPreferences =>
      'നിങ്ങളുടെ അക്കൗണ്ട് സുരക്ഷയും ഉപയോക്തൃ മുൻഗണനകളും നിയന്ത്രിക്കുക.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'നിങ്ങളുടെ സൃഷ്ടികളിൽ നിന്ന് പണം സമ്പാദിക്കുക, നിങ്ങളുടെ രചയിതാവിൻ്റെ നില വർദ്ധിപ്പിക്കുക, ഇവൻ്റുകളിൽ പങ്കെടുക്കുക.';

  @override
  String get platformRulesTermsPrivacy =>
      'പ്ലാറ്റ്ഫോം നിയമങ്ങൾ, ഉപയോഗ നിബന്ധനകൾ, സ്വകാര്യതാ നയങ്ങൾ.';

  @override
  String get accessAdminToolsAndFinance =>
      'സിസ്റ്റം അഡ്മിനിസ്ട്രേഷൻ, മോഡറേഷൻ, ഫിനാൻസ്, ഷോകേസ് ടൂളുകൾ എന്നിവ ആക്സസ് ചെയ്യുക.';

  @override
  String get startNewStory => 'പുതിയ കഥ ആരംഭിക്കുക';

  @override
  String get createNovelOrStoryPlot => 'ഒരു നോവലോ ചെറുകഥയോ സൃഷ്ടിക്കുക';

  @override
  String get shareQuoteInExploreFeed => 'കണ്ടെത്തൽ ഫീഡിൽ ഉദ്ധരണികൾ പങ്കിടുക';

  @override
  String get supportReply => 'പിന്തുണ പ്രതികരണം';

  @override
  String get invalidImageUrlWarning => '⚠️ അസാധുവായ ഇമേജ് URL';

  @override
  String get incomeHeader => 'വരുമാനം';

  @override
  String get expenseHeader => 'പോകുന്നു';

  @override
  String get salesHeader => 'വിൽപ്പന';

  @override
  String get bulkSystemMessage => 'ബൾക്ക് സിസ്റ്റം സന്ദേശം';

  @override
  String get sendsNotificationToAllUsers =>
      'എല്ലാ ഉപയോക്താക്കൾക്കും അറിയിപ്പ് അയയ്ക്കുന്നു.';

  @override
  String get languageSpecificBulkNotification =>
      'ഭാഷാ-നിർദ്ദിഷ്ട ബൾക്ക് അറിയിപ്പ്';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'ഇത് ഉപയോക്താക്കളുടെ ഉപകരണ ഭാഷയ്ക്ക് അനുസൃതമായി ഇമോജി ഫ്ലവർ അറിയിപ്പുകൾ അയയ്ക്കുന്നു.';

  @override
  String get updateRankings => 'റാങ്കിംഗ് അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get repairsRecordOrderData =>
      'അറ്റകുറ്റപ്പണികൾ സീക്വൻസ് ഡാറ്റ സംരക്ഷിക്കുന്നു.';

  @override
  String get comprehensiveSystemRepair => 'സമഗ്രമായ സിസ്റ്റം റിപ്പയർ';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'എല്ലാ ഗോസ്റ്റ് ഡാറ്റയും ഇല്ലാതാക്കുകയും കൗണ്ടറുകൾ യഥാർത്ഥ ഡാറ്റയിലേക്ക് സമന്വയിപ്പിക്കുകയും ചെയ്യുന്നു.';

  @override
  String get coverPhotoLabel => 'കവർ ഫോട്ടോ';

  @override
  String get coverPhotoDesc =>
      'നിങ്ങളുടെ പ്രൊഫൈലിൻ്റെ മുകളിൽ ദൃശ്യമാകുന്ന വലിയ ചിത്രം. ശുപാർശ ചെയ്യുന്നത്: 1500x500px';

  @override
  String get profilePhotoLabel => 'പ്രൊഫൈൽ ഫോട്ടോ';

  @override
  String get profilePhotoDesc =>
      'നിങ്ങളുടെ സ്റ്റോറികളിലും കമൻ്റുകളിലും ദൃശ്യമാകുന്ന വൃത്താകൃതിയിലുള്ള അവതാർ.';

  @override
  String get silverTier => 'വെള്ളി';

  @override
  String get goldTier => 'സ്വർണ്ണം';

  @override
  String get payAction => 'പണം നൽകുക';

  @override
  String get deleteStoryPermanentlyDesc =>
      'ഈ പ്രവർത്തനം പഴയപടിയാക്കാനാകില്ല. നിങ്ങളുടെ സ്റ്റോറിയും അതിലെ അധ്യായങ്ങളും കഥാപാത്രങ്ങളും പൂർണ്ണമായും ഇല്ലാതാക്കി.';

  @override
  String get sendAction => 'അയയ്ക്കുക';

  @override
  String get quotedLabel => 'ഉദ്ധരിച്ചു';

  @override
  String get likesLabel => 'പോലെ';

  @override
  String get commentLikesLabel => 'കമൻ്റ് ലൈക്കുകൾ';

  @override
  String get newReplyLabel => 'പുതിയ മറുപടി';

  @override
  String get chaptersHeader => 'വിഭാഗങ്ങൾ';

  @override
  String get appearanceHeader => 'കാണുക';

  @override
  String get libraryNav => 'ലൈബ്രറി';

  @override
  String get evetOkumaEkraninda => 'അതെ! വായന സ്ക്രീനിൽ';

  @override
  String get epikDunyalar => 'ഇതിഹാസ ലോകങ്ങൾ';

  @override
  String get kaldiginYerdenDevamEt => 'നിങ്ങൾ നിർത്തിയിടത്ത് തുടരുക';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'സമയം ഒരു മിഥ്യയായിരുന്നു; ആ മിഥ്യാധാരണയിൽ നഷ്ടപ്പെട്ട രണ്ട് ആത്മാക്കളായിരുന്നു ഞങ്ങൾ.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'വിലനിർണ്ണയ ക്രമീകരണങ്ങൾ എഡിറ്റുചെയ്യുന്നതിന്, നിങ്ങൾ ആദ്യം രചയിതാവിൻ്റെ പോർട്ടലിൽ നിന്ന് പണമടച്ചുള്ള യഥാർത്ഥ സൃഷ്ടി പ്രസിദ്ധീകരിച്ചിരിക്കണം.';

  @override
  String get danAlmakGerekebilirVeya =>
      'മെയിൻസ്‌ക്രീനിൽ നിന്നോ അല്ലെങ്കിൽ ലളിതമായി നിങ്ങൾക്കത് നേടേണ്ടി വന്നേക്കാം';

  @override
  String get sifremiUnuttum => 'എൻ്റെ പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get kalbimeDanisirim => 'ഞാൻ എൻ്റെ ഹൃദയത്തെ പരിശോധിക്കുന്നു';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'ഒരു കഥയുടെ പ്രപഞ്ചം വിശദമായി പറയാൻ നിങ്ങളെ അനുവദിക്കുന്ന ഒരു പ്രത്യേക വിഭാഗമാണ് സ്റ്റോറി വേൾഡ്. ഇതിന് മൂന്ന് ടാബുകൾ ഉണ്ട്:\\n\\n• കഥാപാത്രങ്ങൾ: കഥയിലെ കഥാപാത്രങ്ങളുടെ പ്രൊഫൈലുകൾ, സ്വഭാവസവിശേഷതകൾ, ബന്ധങ്ങൾ.\\n• ലോകവും നിഘണ്ടുവും: സ്റ്റോറിക്ക് പ്രത്യേകമായ നിബന്ധനകളും സ്ഥലങ്ങളും ആശയങ്ങളും.\\n• ടൈംലൈൻ: കഥയിലെ സംഭവങ്ങളുടെ കാലക്രമം.\\n\\nകഥയുടെ വിശദാംശ പേജിൽ.';

  @override
  String get tartismaCodex => 'ചർച്ച - കോഡെക്സ്';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount അധ്യായം';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'കർത്തൃത്വ ബാഡ്ജ് പിശക്: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'പെർഫോമൻസ് മെട്രിക്‌സ്';

  @override
  String get hikayeDiliniSecin => 'കഥയുടെ ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get maceraVeKesif => 'സാഹസികതയും പര്യവേക്ഷണവും';

  @override
  String get baglanmadi => 'ബന്ധിപ്പിച്ചിട്ടില്ല!';

  @override
  String get islemIptalEdildi => 'ഇടപാട് റദ്ദാക്കി.';

  @override
  String get googlePlayStoreGuvenli =>
      'Google Play സ്റ്റോർ സുരക്ഷിത പേയ്‌മെൻ്റ്';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs രജിസ്റ്റർ ചെയ്ത ഉപയോക്താവ്';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'അവസാന സമയം തുടക്കത്തിന് മുമ്പായിരിക്കണം!';

  @override
  String get kuslar => 'പക്ഷികൾ';

  @override
  String get ispanya => 'സ്പെയിൻ';

  @override
  String get ctrOrani => 'CTR നിരക്ക്';

  @override
  String get premium => 'പ്രീമിയം\\';

  @override
  String get hizliGecildi => 'അത് വേഗത്തിലായിരുന്നു';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost നാണയങ്ങൾ ഉപയോഗിച്ച് അൺലോക്ക് ചെയ്യുക';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'ചേർത്തു: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'പശ്ചാത്തല സന്ദേശ ഹാൻഡ്‌ലർ പിശക്: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'ബൾക്ക് പർച്ചേസ് കിഴിവ് (മുഴുവൻ പുസ്തകം)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'സഹാനുഭൂതിയും അനുകമ്പയും';

  @override
  String get yetersizBakiyeVeyaBir =>
      'അപര്യാപ്തമായ ഫണ്ടുകൾ അല്ലെങ്കിൽ ഒരു പിശക് സംഭവിച്ചു.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'ഈ വിഭാഗം നിങ്ങളുടെ വരിക്കാർക്കായി മാത്രം നിർമ്മിക്കുക.';

  @override
  String get codexCoinPackage => 'കോഡെക്സ് കോയിൻ പാക്കേജ്';

  @override
  String get muzikZatenCaliyor => 'സംഗീതം ഇതിനകം പ്ലേ ചെയ്യുന്നു.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper ഡീബഗ്: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'വിൽപ്പന റിപ്പോർട്ടുകൾ';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'ടർക്കിഷ്, ഇംഗ്ലീഷ്, മറ്റ് പിന്തുണയ്‌ക്കുന്ന ഭാഷകൾ എന്നിവയ്‌ക്കിടയിൽ മാറാൻ പ്രൊഫൈൽ > ക്രമീകരണങ്ങൾ > ഭാഷ എന്നതിലേക്ക് പോകുക.';

  @override
  String get hakkimizda => 'ഞങ്ങളെ കുറിച്ച്';

  @override
  String get kategori => 'വിഭാഗം';

  @override
  String get guvendigimInsanlaraSorarim =>
      'എനിക്ക് വിശ്വാസമുള്ളവരോട് ഞാൻ ചോദിക്കുന്നു';

  @override
  String get kalpCarpintisi => 'ഹൃദയമിടിപ്പ്';

  @override
  String get sistemTemaAyarlari => 'സിസ്റ്റം & തീം ക്രമീകരണങ്ങൾ';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x വേഗത';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee നാണയങ്ങൾ';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'ബട്ടൺ ഉപയോഗിച്ച് നിങ്ങൾക്ക് അത് ആക്സസ് ചെയ്യാൻ കഴിയും.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'നിങ്ങളുടെ ഇൻബോക്സിൽ ഇമെയിൽ കാണുന്നില്ലെങ്കിൽ, ദയവായി നിങ്ങളുടെ **സ്പാം** ഫോൾഡർ പരിശോധിക്കുക.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg മുമ്പ്';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'യുദ്ധത്തിൽ ഏത് ആയുധമാണ് നിങ്ങൾ തിരഞ്ഞെടുക്കുന്നത്?';

  @override
  String get insanSesiniOnPlana => 'മനുഷ്യശബ്ദം മുന്നിൽ കൊണ്ടുവരുന്നു';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'നിങ്ങളുടെ ആദ്യ കഥ സൃഷ്ടിക്കാൻ';

  @override
  String get aylikAbonelik => 'പ്രതിമാസ സബ്സ്ക്രിപ്ഷൻ';

  @override
  String get gonderiniYenidenPaylasti =>
      '] നിങ്ങളുടെ പോസ്റ്റ് വീണ്ടും പങ്കിട്ടു.';

  @override
  String get elaraYilmaz => 'എലര യിൽമാസ്';

  @override
  String populerAkisHatasiE(Object e) {
    return 'ജനപ്രിയ സ്ട്രീം പിശക്: $e';
  }

  @override
  String get istatistiklerPerformans => 'സ്ഥിതിവിവരക്കണക്കുകളും പ്രകടനവും';

  @override
  String get butonunuKullanin => 'ബട്ടൺ ഉപയോഗിക്കുക.';

  @override
  String get morRuya => 'പർപ്പിൾ സ്വപ്നം';

  @override
  String get ruyalarindaNeGorursun =>
      'നിങ്ങളുടെ സ്വപ്നങ്ങളിൽ നിങ്ങൾ എന്താണ് കാണുന്നത്?';

  @override
  String get liderBenYonetirim => 'നേതാവ് - ഞാൻ നയിക്കുന്നു';

  @override
  String get studyoYankisi => 'സ്റ്റുഡിയോ എക്കോ';

  @override
  String get yazarinMelekYatirimcisiOl => 'രചയിതാവിൻ്റെ ഏഞ്ചൽ നിക്ഷേപകനാകുക';

  @override
  String get str45CodexCoinsCredited =>
      '45 കോഡെക്സ് നാണയങ്ങൾ എല്ലാ മാസവും നിങ്ങളുടെ അക്കൗണ്ടിലേക്ക് സ്വയമേവ ക്രെഡിറ്റ് ചെയ്യപ്പെടും.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'മുകളിലെ ബാറിലെ ബെൽ ഐക്കണിൽ നിന്ന് നിങ്ങൾക്ക് അറിയിപ്പുകൾ ആക്സസ് ചെയ്യാൻ കഴിയും. പുതിയ ഫോളോവേഴ്‌സ്, എപ്പിസോഡ് ലൈക്കുകൾ, കമൻ്റുകൾ, പൊരുത്തങ്ങൾ തുടങ്ങിയ ഇവൻ്റുകളുടെ അറിയിപ്പുകൾ നിങ്ങൾക്ക് ലഭിക്കും.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'ഫോർമാറ്റുകളിലൊന്ന് തിരഞ്ഞെടുത്ത് നിങ്ങളുടെ അധ്യായങ്ങൾ എഴുതാൻ ആരംഭിക്കുക. വിപുലമായ റിച്ച് ടെക്സ്റ്റ് എഡിറ്റർ ഉപയോഗിച്ച് നിങ്ങൾക്ക് നിങ്ങളുടെ വാചകം ഫോർമാറ്റ് ചെയ്യാൻ കഴിയും.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'ഞാൻ മറ്റുള്ളവരെ സംരക്ഷിക്കാൻ ശ്രമിക്കുന്നു';

  @override
  String get hikayeninBuKisminiHenuz =>
      'കഥയുടെ ഈ ഭാഗം നിങ്ങൾ ഇതുവരെ എഴുതിയിട്ടില്ല...';

  @override
  String get digerBelirtilmemis => 'മറ്റുള്ളവ / വ്യക്തമാക്കാത്തത്';

  @override
  String get hikayeTamamlandiMi => 'കഥ പൂർത്തിയായോ?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'പ്രൊഫൈൽ ലഭ്യമാക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'പ്രൊഫൈൽ > ക്രമീകരണം > അക്കൗണ്ട് മാനേജ്മെൻ്റ് എന്നതിൽ നിന്ന് നിങ്ങൾക്ക് നിങ്ങളുടെ അക്കൗണ്ട് ശാശ്വതമായി ഇല്ലാതാക്കാം. ഇല്ലാതാക്കുന്നതിന് പാസ്‌വേഡ് പരിശോധന ആവശ്യമാണ്. ഈ പ്രവർത്തനം മാറ്റാനാകില്ല, നിങ്ങളുടെ എല്ലാ സ്റ്റോറികളും കമൻ്റുകളും ഡാറ്റയും ശാശ്വതമായി ഇല്ലാതാക്കപ്പെടും.';

  @override
  String get abonelikBasarili => 'സബ്സ്ക്രിപ്ഷൻ വിജയിച്ചു!';

  @override
  String get esi => 'ഭാര്യ';

  @override
  String get sirlar => 'രഹസ്യങ്ങൾ';

  @override
  String get enKaliteliGorunumIcin =>
      'മികച്ച നിലവാരമുള്ള കാഴ്‌ചയ്‌ക്കായി, 1:1 അനുപാതവും (ചതുരം) കുറഞ്ഞത് 1080x1080px വലുപ്പവുമുള്ള ഒരു ചിത്രം തിരഞ്ഞെടുക്കാൻ ഞങ്ങൾ ശുപാർശ ചെയ്യുന്നു.';

  @override
  String get rusca => '🇷🇺 റഷ്യൻ (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'സംക്ഷിപ്ത വിവരണം (സിനോപ്സിസ് / ബ്ലർബ്)';

  @override
  String get kalkisaSonOnSaniye =>
      'പറന്നുയരാൻ പത്തു സെക്കൻഡ്. ലോകം താഴെ ഒരു ചെറിയ നീല ബിന്ദുവായി മാറുന്നത് വരെ ഞാൻ തിരിഞ്ഞു നോക്കിയില്ല. ജീവിച്ചിരുന്ന അവസാനത്തെ ആളുകൾ ഞങ്ങളായിരുന്നു.';

  @override
  String get ogle => 'ഉച്ച';

  @override
  String get eserUcretlendirmesi => 'ജോലിയുടെ വിലനിർണ്ണയം';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item. ശേഷിക്കുന്ന ദിവസങ്ങൾ';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'എവിടെയും ബന്ധിപ്പിച്ചിട്ടില്ല (തിരഞ്ഞെടുക്കാൻ ടാപ്പ് ചെയ്യുക)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'എയ്ഞ്ചൽ ഇൻവെസ്റ്റേഴ്സ് ഓഫ് ദി സ്റ്റോറി (ബോസ് വാൾ)';

  @override
  String get yonetimPaneli => 'അഡ്മിനിസ്ട്രേഷൻ പാനൽ';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'സ്ഥിരീകരണ ഇമെയിൽ വീണ്ടും അയച്ചു. ദയവായി നിങ്ങളുടെ ഇൻബോക്സ് പരിശോധിക്കുക.';

  @override
  String get yeniProfilCercevenAktif =>
      'നിങ്ങളുടെ പുതിയ പ്രൊഫൈൽ ഫ്രെയിം സജീവമാണ്!';

  @override
  String get karanlikOrmanaDogruKossun => 'അവൻ ഇരുണ്ട വനത്തിലേക്ക് ഓടട്ടെ';

  @override
  String get yasSiniri => 'പ്രായപരിധി';

  @override
  String get kategori1 => 'വിഭാഗം *';

  @override
  String get seftali => '🍑 പീച്ച്';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'വിജയിച്ചു';

  @override
  String get ispanyolcaEs => 'സ്പാനിഷ് (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'എല്ലാ പരസ്യങ്ങളും നീക്കം ചെയ്തു, തടസ്സമില്ലാത്ത വായനാനുഭവം.';

  @override
  String get ortalamaOkunmaHikaye => 'ശരാശരി വായനകൾ / കഥകൾ';

  @override
  String get derinSulardaGecenBir => 'ആഴക്കടലിൽ അതിജീവനത്തിനായുള്ള പോരാട്ടം.';

  @override
  String get cevrimici => ') • ഓൺലൈൻ';

  @override
  String get gecmistenSil => 'ചരിത്രത്തിൽ നിന്ന് ഇല്ലാതാക്കുക';

  @override
  String get sosyalMedyaBaglantilar => 'സോഷ്യൽ മീഡിയയും ലിങ്കുകളും';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle തത്സമയമാണ്! ഇപ്പോൾ വായിക്കാൻ തുടങ്ങുക.';
  }

  @override
  String get userProfileSynced => '👤 ഉപയോക്തൃ പ്രൊഫൈൽ സമന്വയിപ്പിച്ചു';

  @override
  String get kapakResmi => 'കവർ ചിത്രം';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - പ്രൊഫൈൽ - കോഡെക്സ്';
  }

  @override
  String get yazili => 'എഴുതിയത്';

  @override
  String get tartismaKonusu => 'ചർച്ചാ വിഷയം';

  @override
  String get googlePlayUzerinden => 'Google Play വഴി';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle-ൽ നിന്ന് കേൾക്കുക - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount ബൾക്ക് ഡിസ്കൗണ്ട്';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'ഖണ്ഡികകൾ.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'കഥയുടെ പേര്';

  @override
  String get hizSpeed => 'വേഗത';

  @override
  String get yeniMesajYaz => 'പുതിയ സന്ദേശം എഴുതുക';

  @override
  String get yildizTozuGunlukleri => 'സ്റ്റാർഡസ്റ്റ് ക്രോണിക്കിൾസ്';

  @override
  String get affederimHerkesHataYapar =>
      'ക്ഷമിക്കണം, എല്ലാവരും തെറ്റുകൾ വരുത്തുന്നു';

  @override
  String get topluBildirimGonder => 'കൂട്ട അറിയിപ്പ് അയയ്‌ക്കുക';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'നിഗൂഢ ദ്വീപ്: ആദ്യ ഘട്ടം';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'അറിയിപ്പ് അനുമതി നൽകി!';

  @override
  String get magarayaSaklan => 'ഗുഹയിൽ ഒളിക്കുക';

  @override
  String get arabic1 => 'അറബി';

  @override
  String get kitapOkurArastirmaYaparim =>
      'ഞാൻ പുസ്തകങ്ങൾ വായിക്കുകയും ഗവേഷണം നടത്തുകയും ചെയ്യുന്നു.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice നാണയങ്ങൾ / അധ്യായം';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(കാഴ്ചകൾ) കാഴ്ചകൾ';
  }

  @override
  String get earnedcoins => 'സമ്പാദിച്ച നാണയങ്ങൾ';

  @override
  String get birHikayeninDetaySayfasinda => 'ഒരു കഥയുടെ വിശദമായ പേജിൽ';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'ഞാൻ എൻ്റെ സുഹൃത്തുക്കളോടൊപ്പം സമയം ചെലവഴിക്കുന്നു';

  @override
  String get geriBildirimlerIletisim => 'ഫീഡ്‌ബാക്കും കോൺടാക്‌റ്റും';

  @override
  String get aylikAbonelikUcretiCodex =>
      'പ്രതിമാസ സബ്സ്ക്രിപ്ഷൻ ഫീസ് (കോഡെക്സ് കോയിൻ):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'ബൾക്ക് അറിയിപ്പ് ഇല്ലാതാക്കൽ പിശക് (ചിലത് ഇതിനകം ഇല്ലാതാക്കിയിരിക്കാം): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'ബട്ടണിൽ ക്ലിക്കുചെയ്തുകൊണ്ട് നിങ്ങൾക്ക് ഒരു പുതിയ സ്റ്റോറി സൃഷ്ടിക്കാൻ കഴിയും. നിങ്ങളുടെ സ്റ്റോറിയിലേക്ക് ശീർഷകം, കവർ ചിത്രം, വിഭാഗം, ടാഗുകൾ, പ്രതീക വിവരങ്ങൾ എന്നിവ ചേർക്കുക. പിന്നെ';

  @override
  String get satinAlmalarGeriYukleniyor => 'വാങ്ങലുകൾ പുനഃസ്ഥാപിക്കുന്നു...';

  @override
  String get bolumlerHalinde => 'വിഭാഗങ്ങളിൽ';

  @override
  String get okumaEkranininAltKismindaki =>
      'റീഡിംഗ് സ്‌ക്രീനിൻ്റെ താഴെയുള്ള കമൻ്റ് ഐക്കണിൽ ക്ലിക്കുചെയ്‌ത് എപ്പിസോഡിനെക്കുറിച്ച് നിങ്ങൾക്ക് അഭിപ്രായമിടാം. നിങ്ങൾക്ക് വാചകത്തിലെ ഒരു ഖണ്ഡിക തിരഞ്ഞെടുത്ത് ആ വിഭാഗത്തിലേക്ക് നേരിട്ട് ഒരു ഇൻലൈൻ അഭിപ്രായം ഇടാനും കഴിയും.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ ഉപയോക്തൃ പ്രൊഫൈൽ സമന്വയിപ്പിക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'നിശബ്ദ സമന്വയ സ്ഥിതിവിവരക്കണക്ക് പിശക്: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'പ്രതിവാര ലീഡർബോർഡ്';

  @override
  String get toplamBegeni => 'ആകെ ലൈക്കുകൾ';

  @override
  String get okuyucuSeviyeGruplariRpg => 'റീഡർ ലെവൽ ഗ്രൂപ്പുകൾ (RPG)';

  @override
  String get ingilizceEn => 'ഇംഗ്ലീഷ് (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'ലോകത്തെ മാറ്റിമറിച്ച ഒരു കണ്ടുപിടുത്തവുമായി';

  @override
  String get mutluDonus => 'ഹാപ്പി റിട്ടേൺ';

  @override
  String get terkSayisi => 'കൊഴിഞ്ഞുപോക്കുകളുടെ എണ്ണം';

  @override
  String get karanlikSular => 'ഇരുണ്ട വെള്ളം';

  @override
  String get studyoMikseri => 'സ്റ്റുഡിയോ മിക്സർ';

  @override
  String get golgeSehir => 'ഷാഡോ സിറ്റി';

  @override
  String get hikayeBasariylaYayinlandi => 'കഥ വിജയകരമായി പ്രസിദ്ധീകരിച്ചു!';

  @override
  String get zirveOdakClimax => 'ഉച്ചകോടി ഫോക്കസ് (ക്ലൈമാക്സ്)';

  @override
  String get okumayaHazirMisin => 'നിങ്ങൾ വായിക്കാൻ തയ്യാറാണോ?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'നിങ്ങളുടെ കഥ എഴുതാനോ എഡിറ്റ് ചെയ്യാനോ കഴിയുന്ന സഹ-രചയിതാക്കളെ ചേർക്കുക.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'ഉപയോക്തൃനാമ മാറ്റങ്ങൾ നിയന്ത്രിച്ചിരിക്കുന്നു. $days-ന് ശേഷം നിങ്ങൾക്ക് ഒരു പുതിയ പേര് തിരഞ്ഞെടുക്കാം.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'ഞാൻ ] ആയി! നിങ്ങൾ ഏത് കഥാപാത്രമാണ്? #കോഡെക്സ്';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'പ്രപഞ്ചത്തിൻ്റെ അവസാന അറ്റത്ത് ഞാൻ നിൽക്കുമ്പോൾ, തിരിഞ്ഞുനോക്കാൻ ഒന്നുമില്ലായിരുന്നു.';

  @override
  String get kitaplar => 'പുസ്തകങ്ങൾ';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 ഉപയോക്തൃ പ്രൊഫൈൽ കാഷെ ചെയ്‌തു: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'കോഡെക്സ് കോയിൻ ഒരു ഇൻ-ആപ്പ് വെർച്വൽ കറൻസിയാണ്. ഇനിപ്പറയുന്ന വഴികളിൽ നിങ്ങൾക്ക് സമ്പാദിക്കാം:\\n\\n• പ്രതിദിന ലോഗിൻ\\n• സ്റ്റോറികൾ വായിക്കൽ\\n• കമൻ്റിംഗ്\\n• നേട്ട ബാഡ്ജുകൾ നേടൽ\\n• ലീഡർബോർഡിൽ ഉയർന്ന റാങ്ക്\\n\\nകൂടാതെ കോയിൻ സ്റ്റോറും\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'ഐക്കണിൽ ക്ലിക്കുചെയ്തുകൊണ്ട് നിങ്ങൾക്ക് ഒരു നാണയ ടിപ്പ് രചയിതാവിന് അയയ്ക്കാം. രചയിതാവിനെ പിന്തുണയ്ക്കുന്നതിനുള്ള മികച്ച മാർഗമാണിത്.';

  @override
  String get tumVerileriToplarim => 'ഞാൻ എല്ലാ ഡാറ്റയും ശേഖരിക്കുന്നു';

  @override
  String get matchBenzerOkumaZevklerine =>
      'സമാന വായനാ അഭിരുചികളുള്ള മറ്റ് വായനക്കാരുമായി പൊരുത്തപ്പെടുത്താൻ നിങ്ങളെ അനുവദിക്കുന്ന ഒരു സാമൂഹിക സവിശേഷതയാണ് പൊരുത്തം. ടിൻഡർ പോലുള്ള സ്വൈപ്പ് ഇൻ്റർഫേസ് ഉപയോഗിച്ച് നിങ്ങൾക്ക് മറ്റ് ഉപയോക്താക്കളെ ലൈക്ക് ചെയ്യുകയോ കൈമാറുകയോ ചെയ്യാം. ഒരു മ്യൂച്വൽ ലൈക്ക് ഉണ്ടെങ്കിൽ, നിങ്ങൾ പൊരുത്തപ്പെടും, നിങ്ങൾക്ക് നേരിട്ട് ഒരു ചാറ്റ് ആരംഭിക്കാം. ഫിൽട്ടർ ക്രമീകരണങ്ങൾ ഉപയോഗിച്ച് നിങ്ങൾക്ക് ഇഷ്ടപ്പെട്ട വിഭാഗവും ഭാഷാ മാനദണ്ഡവും വ്യക്തമാക്കാൻ കഴിയും.';

  @override
  String get populer => 'ജനപ്രിയം';

  @override
  String get dunya => 'ലോകം';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'നിങ്ങൾ ഇതുവരെ ഒരു റീഡർ തീരുമാനം ചേർത്തിട്ടില്ല.\\nനിങ്ങൾക്ക് പരമാവധി 2 വ്യത്യസ്ത വഴികൾ ചേർക്കാം.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'ഓഡിയോ പ്ലേയർ സൃഷ്ടിക്കാൻ കഴിഞ്ഞില്ല: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'സബ്‌സ്‌ക്രിപ്‌ഷൻ നിയന്ത്രിക്കുന്നത് Google Play വഴിയാണ്. കാലഹരണപ്പെടുന്ന തീയതിക്ക് 24 മണിക്കൂർ മുമ്പെങ്കിലും റദ്ദാക്കിയില്ലെങ്കിൽ ഇത് യാന്ത്രികമായി പുതുക്കും.';

  @override
  String get buyu => 'മാന്ത്രികത';

  @override
  String get yuksekOnemliBildirimler => 'ഉയർന്ന പ്രധാന അറിയിപ്പുകൾ';

  @override
  String get isimsiz => 'ശീർഷകമില്ലാത്തത്';

  @override
  String get belcika => 'ബെൽജിയം';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'വിലനിർണ്ണയം വിജയകരമായി അപ്ഡേറ്റ് ചെയ്തു! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'ഒരു ഇമെയിൽ ലിങ്ക് ചെയ്യുക. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) കൂടാതെ Sie auf den Link ക്ലിക്ക് ചെയ്യുക.';

  @override
  String get degradeRengiSecin => 'ഗ്രേഡിയൻ്റ് കളർ തിരഞ്ഞെടുക്കുക';

  @override
  String get yazardanOzel => '📖 രചയിതാവിൽ നിന്നുള്ള പ്രത്യേകം';

  @override
  String get ozelLinkUrlHttps => 'ഇഷ്‌ടാനുസൃത ലിങ്ക് URL (https://...)';

  @override
  String get etiketler => 'ടാഗുകൾ';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ സിസ്റ്റം റിപ്പയർ ചെയ്തു: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'ഞാൻ ഉടൻ നടപടിയെടുക്കും';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'സ്റ്റോറി തിരയൽ പിശക്: $e';
  }

  @override
  String get bildirim => 'അറിയിപ്പ്';

  @override
  String get hayattaEnOnemliDegerin =>
      'നിങ്ങളുടെ ജീവിതത്തിലെ ഏറ്റവും പ്രധാനപ്പെട്ട മൂല്യം എന്താണ്?';

  @override
  String get buBolumSadeceYazarin =>
      'ഈ വിഭാഗം രചയിതാവിൻ്റെ വരിക്കാർക്ക് മാത്രമുള്ളതാണ്. അത് വായിക്കാൻ നിങ്ങൾ രചയിതാവിനെ സബ്‌സ്‌ക്രൈബ് ചെയ്യണം.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] അഭിപ്രായത്തിന് മറുപടി നൽകി: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'രചയിതാവിന് ഒരു നാണയം ടിപ്പ് അയയ്‌ക്കുന്നതിന് റീഡിംഗ് സ്‌ക്രീനിലെ ഐക്കൺ. അത്\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ഇമെയിൽ ഇതുവരെ പരിശോധിച്ചിട്ടില്ല. നിങ്ങളുടെ ഇൻബോക്സിലെ ലിങ്കിൽ ക്ലിക്ക് ചെയ്യുക.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'നിങ്ങൾ തടഞ്ഞ ഉപയോക്താക്കളെ പട്ടികപ്പെടുത്തുകയും നിയന്ത്രിക്കുകയും ചെയ്യുക.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'എനിക്ക് അവനിൽ നിന്ന് കണ്ണെടുക്കാൻ കഴിഞ്ഞില്ല. മഴയത്ത് ഞങ്ങൾ രണ്ടുപേരും മാത്രമായിരുന്നു സമയം പോയത് പോലെ.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'നിങ്ങളുടെ സ്റ്റോറി ഓഡിയോ ഉപയോഗിച്ച് റെക്കോർഡ് ചെയ്യാൻ അനുവദിക്കുന്ന ഒരു പ്രൊഫഷണൽ ടൂളാണ് പോഡ്‌കാസ്റ്റ് സ്റ്റുഡിയോ. നിങ്ങൾക്ക് ഓഡിയോ റെക്കോർഡുചെയ്യാനും താൽക്കാലികമായി നിർത്താനും മാർക്കറുകൾ ചേർക്കാനും വേഗത ക്രമീകരിക്കാനും നിങ്ങളുടെ റെക്കോർഡിംഗ് എഡിറ്റുചെയ്യാനും കഴിയും. റെക്കോർഡ് ചെയ്‌ത ശബ്‌ദങ്ങൾ നിങ്ങളുടെ കഥയുടെ ഭാഗങ്ങളിൽ വോയ്‌സ് ആഖ്യാനമായി ചേർക്കാനാകും.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'റീസെറ്റ് ഇമെയിൽ അയയ്‌ക്കുന്നതിൽ പരാജയപ്പെട്ടു:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'പിശക്: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'ചെയ്തു!';

  @override
  String get instagramKullaniciAdi => 'ഇൻസ്റ്റാഗ്രാം ഉപയോക്തൃനാമം';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar ഇ-മെയിലും verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'പശ്ചാത്തലത്തിൽ സന്ദേശം ലഭിച്ചു: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'ചാറ്റ് സൃഷ്ടിക്കുന്നതിൽ പിശക്: ഉപയോക്തൃ ഡാറ്റയൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- ജനനത്തീയതി=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'വെറും ഓഡിയോ പ്ലഗിൻ കണ്ടെത്തിയില്ല: $e';
  }

  @override
  String get profildekiKanalAdi => 'പ്രൊഫൈലിലെ ചാനലിൻ്റെ പേര്';

  @override
  String get yonet => 'കൈകാര്യം ചെയ്യുക';

  @override
  String get yazarAdiVeyaKullanici => 'രചയിതാവിൻ്റെ പേരോ ഉപയോക്തൃനാമമോ നൽകുക';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'സ്റ്റോറി ക്രമീകരണങ്ങളും മെറ്റാഡാറ്റയും';

  @override
  String get toplulukGundemi => 'കമ്മ്യൂണിറ്റി അജണ്ട';

  @override
  String get userProfileSynced1 => '✅ ഉപയോക്തൃ പ്രൊഫൈൽ സമന്വയിപ്പിച്ചു';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'ആർഗ്യുമെൻ്റ് തിരയൽ പിശക്: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'നിങ്ങളുടെ സ്റ്റോറി പൂർത്തിയായെങ്കിൽ, ഈ ഓപ്‌ഷൻ ഓണാക്കുക.';

  @override
  String countKullanici(int count, String pct) {
    return '$count ഉപയോക്താക്കൾ (%$count)';
  }

  @override
  String get caylak => 'പുതുമുഖം';

  @override
  String get baslangicSecildiIlerletip =>
      'തിരഞ്ഞെടുത്തത് ആരംഭിക്കുക. മുന്നേറുക';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'നിങ്ങൾ സ്ഥിരീകരിച്ചുകഴിഞ്ഞാൽ, നിർദ്ദിഷ്ട തുക നിങ്ങളുടെ വാലറ്റിൽ നിന്ന് കുറയ്ക്കും. നിങ്ങളുടെ പിന്തുണ നേരിട്ട് രചയിതാവിൽ എത്തുന്നു!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'സംഗീത സേവനം ലഭ്യമല്ല - ഒഴിവാക്കി.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'ഇൻപുട്ട് ഫയൽ കണ്ടെത്തിയില്ല: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'നിങ്ങൾക്ക് ഇതിനകം ഒരു ചാനൽ ഉണ്ട്. നിങ്ങൾക്ക് ഒരു ചാനൽ മാത്രമേ സൃഷ്ടിക്കാൻ കഴിയൂ.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ ഏറ്റവും സജീവമായ ഉപയോക്താക്കളും വായനാ സമയവും';

  @override
  String get toplamBolum => 'ആകെ വിഭാഗം';

  @override
  String get emailAdresineBirDogrulama =>
      'ഞങ്ങൾ ഇമെയിലിലേക്ക് ഒരു സ്ഥിരീകരണ ലിങ്ക് അയച്ചു. ദയവായി നിങ്ങളുടെ ഇൻബോക്സ് (സ്പാം) പരിശോധിച്ച് ലിങ്കിൽ ക്ലിക്ക് ചെയ്യുക.';

  @override
  String get isiHaritasi => 'ഹീറ്റ്മാപ്പ്';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'സംവേദനാത്മക കഥകളിൽ, വായനക്കാർ അവർ തിരഞ്ഞെടുക്കുന്ന തിരഞ്ഞെടുപ്പുകൾ ഉപയോഗിച്ച് കഥയുടെ ഗതി നിർണ്ണയിക്കുന്നു.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'രചയിതാക്കൾക്ക് അവരുടെ പൂട്ടിയ വിഭാഗങ്ങളിൽ നിന്നുള്ള ചില നാണയ വരുമാനം യഥാർത്ഥ പണമാക്കി മാറ്റാനാകും. നിങ്ങളുടെ മൊത്ത വരുമാനം, നികുതി കിഴിവുകൾ, അറ്റ ​​വരുമാനം എന്നിവ നിങ്ങളുടെ വാലറ്റ് സ്ക്രീനിൽ കാണാൻ കഴിയും. നിങ്ങൾ ഏറ്റവും കുറഞ്ഞ തുകയിൽ എത്തുമ്പോൾ നിങ്ങൾക്ക് പിൻവലിക്കൽ അഭ്യർത്ഥന സൃഷ്ടിക്കാൻ കഴിയും.';

  @override
  String get favoriRepligimOldu => 'അതെൻ്റെ പ്രിയപ്പെട്ട വരിയായി';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'പ്രഖ്യാപന വാചകം ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice നാണയങ്ങൾ';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'ആയിരക്കണക്കിന് ഒറിജിനൽ സ്റ്റോറികൾ വായിക്കുക, നിങ്ങളുടെ സ്വന്തം ലോകം എഴുതുക, വായനക്കാരുടെ വലിയൊരു സമൂഹവുമായി സംവദിക്കുക.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin മുമ്പ്';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'പിശക് ഉപയോക്തൃ പ്രൊഫൈൽ: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'നിങ്ങൾ ഒരു അപകടം നേരിടുമ്പോൾ നിങ്ങളുടെ ആദ്യ പ്രതികരണം എന്താണ്?';

  @override
  String get maincharacters => 'പ്രധാന കഥാപാത്രങ്ങൾ';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ നഗരവും രാജ്യ വിതരണവും';

  @override
  String get deniseFrancais => 'ഡെനിസ് (ഫ്രാൻകായിസ്)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'സ്ഥിതിവിവരക്കണക്കുകൾ, വിൽപ്പന, പിൻവലിക്കൽ അഭ്യർത്ഥനകൾ, രചയിതാവിൻ്റെ സ്ഥിരീകരണങ്ങൾ, സ്റ്റോർഫ്രണ്ട്, സിസ്റ്റം ക്രമീകരണങ്ങൾ എന്നിവ ഉൾപ്പെടെ എല്ലാ അഡ്മിനിസ്ട്രേറ്റീവ് ടൂളുകളും ആക്സസ് ചെയ്യുക.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'വാക്കുകൾ - നയതന്ത്രമാണ് ഏറ്റവും നല്ല ആയുധം';

  @override
  String get barisGetirenBirLider => 'സമാധാനം കൊണ്ടുവരുന്ന നേതാവെന്ന നിലയിൽ';

  @override
  String get abonelikBasvurulari => 'സബ്സ്ക്രിപ്ഷൻ ആപ്ലിക്കേഷനുകൾ';

  @override
  String get icerikBos => 'ഉള്ളടക്കം ശൂന്യമാണ്...';

  @override
  String get silver => 'വെള്ളി';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'സാമ്പത്തിക വരുമാന പൈപ്പ്ലൈൻ';

  @override
  String get emojiEkleHizliDokun => 'ഇമോജി ചേർക്കുക (വേഗത്തിലുള്ള ടാപ്പ്):';

  @override
  String get ortalamaBegeniHikaye => 'ശരാശരി ലൈക്കുകൾ / സ്റ്റോറികൾ';

  @override
  String get murdum => '🌙 പ്ലം';

  @override
  String get epostamiDogruladim => 'ഞാൻ എൻ്റെ ഇമെയിൽ പരിശോധിച്ചു';

  @override
  String get buEserUcretsizdirGelir =>
      'ഈ ജോലി സൗജന്യമാണ്. വരുമാന സ്ഥിതിവിവരക്കണക്കുകൾ കാണുന്നതിന്, നിങ്ങൾ ക്രമീകരണ പാനലിൽ നിന്ന് ഉൽപ്പന്ന പ്രീമിയം / പണമടയ്ക്കണം.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price നാണയങ്ങൾക്കായി എല്ലാ ചാപ്റ്ററുകളും അൺലോക്ക് ചെയ്യണോ? (20% കിഴിവ്!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen-ൽ ഉപയോക്തൃ കൗണ്ടർ ലഭ്യമാക്കുന്നതിൽ പരാജയപ്പെട്ടു: $e';
  }

  @override
  String get inceleniyor => 'അവലോകനത്തിലാണ്';

  @override
  String get premiumUyeliginizAktif => 'നിങ്ങളുടെ പ്രീമിയം അംഗത്വം സജീവമാണ്!';

  @override
  String get enPopuler => 'ഏറ്റവും ജനപ്രിയമായത്';

  @override
  String get ispremium => 'പ്രീമിയം ആണ്';

  @override
  String get bizeUlasin => 'ഞങ്ങളെ ബന്ധപ്പെടുക';

  @override
  String get sesiTakipEt => 'ശബ്ദം പിന്തുടരുക';

  @override
  String get startingCharacterSession => '🤖 ക്യാരക്ടർ സെഷൻ ആരംഭിക്കുന്നു...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'പ്രൊഫൈൽ ലോഡ് ചെയ്യുന്നതിൽ പിശക്: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'ഇൻ-ആപ്പ് സന്ദേശമയയ്‌ക്കൽ വഴി നിങ്ങൾക്ക് മറ്റ് ഉപയോക്താക്കളുമായി പരസ്പരം ചാറ്റ് ചെയ്യാം. കമ്മ്യൂണിറ്റി ചാനലുകളിൽ ചേരുന്നതിലൂടെ നിങ്ങൾക്ക് ഗ്രൂപ്പ് ചാറ്റുകളിലും പങ്കെടുക്കാം. പ്രത്യേക വിഷയങ്ങളെ അടിസ്ഥാനമാക്കിയാണ് ചാനലുകൾ ക്രമീകരിച്ചിരിക്കുന്നത്.';

  @override
  String get yeniKesifler => '✨ പുതിയ കണ്ടെത്തലുകൾ';

  @override
  String get okumaAlaniGenisligi => 'റീഡിംഗ് ഏരിയ വീതി';

  @override
  String kesfetHatasiE(Object e) {
    return 'കണ്ടെത്തൽ പിശക്: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'ലീഡർബോർഡ് രചയിതാക്കളെ വിവിധ മെട്രിക്‌സ് അനുസരിച്ച് റാങ്ക് ചെയ്യുന്നു:\\n\\n• വാക്കുകളുടെ എണ്ണം\\n• വർക്കുകളുടെ എണ്ണം\\n• വായനകളുടെ എണ്ണം\\n• അധ്യായങ്ങളുടെ എണ്ണം\\n• അവലോകന സ്‌കോർ\\n• കമൻ്റുകളുടെ എണ്ണം\\n• പിന്തുടരുന്നവരുടെ എണ്ണം\\n\\nവ്യത്യസ്ത മെട്രിക്‌സ് തിരഞ്ഞെടുത്ത് നിങ്ങൾക്ക് ഫിൽട്ടർ ചെയ്യാം. മികച്ച 3 ഉപയോക്താക്കളെ പോഡിയത്തിൽ പ്രത്യേകം അവതരിപ്പിച്ചിരിക്കുന്നു.';

  @override
  String get bolumBasinaUcret => 'ഓരോ എപ്പിസോഡും വില';

  @override
  String diffindaysGunOnce(Object diff) {
    return 'ദിവസങ്ങൾക്ക് മുമ്പ് $diff.inDays';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) കോഡെക്സ് കോയിൻ ഉപയോഗിച്ച് ഒരു പിന്തുണക്കാരനാകുക';
  }

  @override
  String get codexTarziYorumlar => 'കോഡെക്സ് ശൈലി അഭിപ്രായങ്ങൾ';

  @override
  String get uyariDallananHikayelerYazmak =>
      'മുന്നറിയിപ്പ്: ശാഖകളുള്ള കഥകൾ എഴുതുന്നത് ഗൗരവമായ ശ്രദ്ധയും ആസൂത്രണവും ആവശ്യമാണ്. ഇത് വളരെ ബുദ്ധിമുട്ടുള്ള ഇനമാണ്. പരിചയസമ്പന്നരായ എഴുത്തുകാർക്ക് മാത്രം ശുപാർശ ചെയ്യുന്നു.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'റീഡിംഗ് സ്‌ക്രീനിലെ ടൂൾബാറിലെ സ്പീക്കർ ഐക്കണിൽ ക്ലിക്കുചെയ്‌ത് നിങ്ങൾക്ക് റീഡിംഗ് അലൗഡ് മോഡ് ഓണാക്കാനാകും. ആപ്പ് നിങ്ങൾക്ക് വിഭാഗം ഉച്ചത്തിൽ വായിക്കുന്നു. നിങ്ങൾക്ക് വായനയുടെ വേഗതയും വോളിയവും ക്രമീകരിക്കാൻ കഴിയും. നിങ്ങളുടെ പുരോഗതി സ്വയമേവ സംരക്ഷിക്കപ്പെടും.';

  @override
  String get kategoriOlustur => 'വിഭാഗം സൃഷ്ടിക്കുക';

  @override
  String get premiumexpirydate => 'പ്രീമിയം കാലഹരണപ്പെട്ട തീയതി';

  @override
  String get premiumSubscriptionProductNot =>
      'പ്രീമിയം സബ്‌സ്‌ക്രിപ്‌ഷൻ ഉൽപ്പന്നം കണ്ടെത്തിയില്ല';

  @override
  String get buOzellikSuAn =>
      'ഈ സവിശേഷത നിലവിൽ അഡ്മിനിസ്ട്രേറ്റർ പ്രവർത്തനരഹിതമാക്കിയിരിക്കുന്നു.';

  @override
  String get premiumBenefits => 'പ്രീമിയം ആനുകൂല്യങ്ങൾ';

  @override
  String get katiliSimdiAnladim => 'കൊലയാളിയെ എനിക്കിപ്പോൾ മനസ്സിലായി';

  @override
  String get gemiSeniFarkEtti =>
      'കപ്പൽ നിങ്ങളെ ശ്രദ്ധിച്ചു! നിങ്ങൾ സുരക്ഷിതമായി നിങ്ങളുടെ കുടുംബവുമായും വീടുമായും വീണ്ടും ഒന്നിച്ചു.';

  @override
  String get onceki => 'മുമ്പത്തെ';

  @override
  String get satirAraligi => 'ലൈൻ സ്പേസിംഗ്';

  @override
  String get str0Bolum => '] ?? 0 വിഭാഗം';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'ബട്ടണിൽ ക്ലിക്കുചെയ്ത് നിങ്ങളുടെ ഉപയോക്തൃനാമം, ജീവചരിത്രം, പ്രൊഫൈൽ, കവർ ഫോട്ടോ എന്നിവ അപ്ഡേറ്റ് ചെയ്യാം.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'പ്രാരംഭ പിശക്: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'വാങ്ങലുകൾ പുനഃസ്ഥാപിക്കാൻ കഴിഞ്ഞില്ല: $e';
  }

  @override
  String get guncellendi => 'അപ്ഡേറ്റ് ചെയ്തു';

  @override
  String get ozetBlurb => 'സംഗ്രഹം / ബ്ലർബ്';

  @override
  String get henuzAktifVeyaKayitli =>
      'ഇതുവരെ സജീവമായതോ രജിസ്റ്റർ ചെയ്തതോ ആയ അറിയിപ്പുകളൊന്നുമില്ല';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'കോഡെക്സ് AI നിങ്ങളെ കഥാ കഥാപാത്രങ്ങളുമായി AI- പവർ ചാറ്റ് ചെയ്യാൻ അനുവദിക്കുന്നു. AI മോഡൽ നിങ്ങളുടെ ഉപകരണത്തിൽ നേരിട്ട് പ്രവർത്തിക്കുന്നു (Codex AI 2B), ഇൻ്റർനെറ്റ് ആവശ്യമില്ല, നിങ്ങളുടെ ഡാറ്റ നിങ്ങളുടെ ഉപകരണത്തിൽ നിന്ന് പുറത്തുപോകില്ല. സ്റ്റോറി വിശദാംശ പേജിൽ നിന്ന് നിങ്ങൾക്ക് ക്യാരക്ടർ ചാറ്റ് ആക്സസ് ചെയ്യാൻ കഴിയും.';

  @override
  String get gencKizEdebiyati => 'യുവ പെൺകുട്ടികളുടെ സാഹിത്യം';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'ഓഡിയോ വിഭാഗം: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'എല്ലാം കാണുക >';

  @override
  String get bilgiler => 'വിവരം';

  @override
  String get aksam => 'വൈകുന്നേരം';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'ഒരു പാസ്‌വേഡ് റീസെറ്റ് ലിങ്ക് ലഭിക്കുന്നതിന് നിങ്ങളുടെ ഇമെയിൽ വിലാസം നൽകുക.';

  @override
  String bolumlerChapterslength(int count) {
    return 'അധ്യായങ്ങൾ ($count.length)';
  }

  @override
  String get bilinmiyor => 'അജ്ഞാതൻ';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'നിങ്ങളുടെ വായനക്കാരുടെ എണ്ണം, ഇടപെടലുകൾ, നിങ്ങളുടെ സ്റ്റോറിയുടെ വളർച്ചാ ചാർട്ട് എന്നിവ പരിശോധിക്കുക.';

  @override
  String get kaydirarakHikayeKesfet =>
      'സ്വൈപ്പുചെയ്യുന്നതിലൂടെ സ്റ്റോറികൾ കണ്ടെത്തുക';

  @override
  String get dil => 'ഭാഷ *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'ഓഡിയോ സജ്ജീകരണ പിശക്: $e';
  }

  @override
  String get estetikOkumaTemalari => 'സൗന്ദര്യാത്മക വായന തീമുകൾ';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] അവൻ്റെ പോസ്റ്റിൽ അഭിപ്രായമിട്ടു: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'സാഹിത്യത്തിൻ്റെയും ഭാവനയുടെയും ഡിജിറ്റൽ ലോകം';

  @override
  String get vitrinIcerik => 'ഷോകേസും ഉള്ളടക്കവും';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'ഓഡിയോ എപ്പിസോഡ്: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'മാനേജ്മെൻ്റ് മെനു';

  @override
  String get ozelKoleksiyonlar => 'പ്രത്യേക ശേഖരങ്ങൾ';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'ഒരു ടാഗ് ടൈപ്പ് ചെയ്ത് എൻ്റർ ചെയ്യുക';

  @override
  String badgeResetHatasiE(Object e) {
    return 'ബാഡ്‌ജ് റീസെറ്റ് പിശക്: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - പുതിയ അധ്യായം!';
  }

  @override
  String get characterThoughts => 'പ്രതീക ചിന്തകൾ';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. അധ്യായം';
  }

  @override
  String hataOlustu(String error) {
    return 'ഒരു പിശക് സംഭവിച്ചു: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName ചർച്ച - കോഡെക്സ്';
  }

  @override
  String get fiyatUsd => 'വില (\$ USD)';

  @override
  String get gunBatimi => 'സൂര്യാസ്തമയം';

  @override
  String get netKazanc => 'അറ്റ വരുമാനം';

  @override
  String get onceAnalizEderim => 'ഞാൻ ആദ്യം വിശകലനം ചെയ്യുന്നു';

  @override
  String get kapiCalma => 'വാതിൽ മുട്ടുന്നു';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'വാതിലുകളെല്ലാം അടഞ്ഞപ്പോൾ ജനലിലൂടെ നക്ഷത്രങ്ങൾ തിളങ്ങാൻ തുടങ്ങി.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'പ്രായം 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'നിങ്ങളുടെ ബാലൻസ് ട്രാക്ക് ചെയ്യുകയും പേയ്‌മെൻ്റ് അഭ്യർത്ഥനകൾ നിയന്ത്രിക്കുകയും ചെയ്യുക.';

  @override
  String get kapagiDegistir => 'കവർ മാറ്റിസ്ഥാപിക്കുക';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'ആപ്പിൾ ലോഗിൻ പിശക്: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'പൂർണ്ണമായ പ്രൊഫൈൽ സംരക്ഷിക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ഡയഗ്നോസ്റ്റിക്] ProfileCheckWrapper -> AuthScreen തിരികെ നൽകുന്നു';

  @override
  String get abonelereOzelAvantajlar => 'വരിക്കാർക്കുള്ള പ്രത്യേക നേട്ടങ്ങൾ:';

  @override
  String get cinsiyetDagilimi => 'സിംഗിൾ ഡിസ്ട്രിബ്യൂഷൻ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 അഭിപ്രായങ്ങളിലും പ്രൊഫൈലിലും തിളങ്ങുന്ന പ്രത്യേക ബോസ് ബാഡ്ജ്';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'പ്ലെയർ ഡിസ്പോസ് പിശക്: $e';
  }

  @override
  String get youCanCreateReading =>
      'നിങ്ങളുടെ പ്രൊഫൈലിൽ നിന്നോ പര്യവേക്ഷണ വിഭാഗത്തിൽ നിന്നോ നിങ്ങൾക്ക് വായനാ ലിസ്‌റ്റുകൾ സൃഷ്‌ടിക്കാം. മറ്റ് ഉപയോക്താക്കളുമായി പങ്കിടുന്നതിന് തീം ശേഖരങ്ങൾ നിർമ്മിക്കുക (ഉദാ.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'എഡിറ്റർ ലോഡ് ചെയ്യുന്നതിൽ പിശക്: $e';
  }

  @override
  String get yazarStudyosu => 'റൈറ്റർ സ്റ്റുഡിയോ';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'നിങ്ങളുടെ ഡാറ്റ എങ്ങനെയാണ് പ്രോസസ്സ് ചെയ്യുന്നതെന്ന് അറിയുക.';

  @override
  String get yoneticiPaneliCodex => 'അഡ്മിൻ പാനൽ - കോഡെക്സ്';

  @override
  String get aliciBulunamadi => 'വാങ്ങുന്നയാളെ കണ്ടെത്തിയില്ല';

  @override
  String get buHikayeyiVeDiger =>
      'ഈ സ്റ്റോറിയും മറ്റ് അധ്യായങ്ങളും വായിക്കാൻ, ദയവായി നിങ്ങളുടെ കോഡെക്സ് അക്കൗണ്ടിലേക്ക് ലോഗിൻ ചെയ്യുക.';

  @override
  String get hikayeSayfasindaki => '👑 സ്റ്റോറി പേജിൽ';

  @override
  String get epostaniziDogrulayin => 'നിങ്ങളുടെ ഇമെയിൽ പരിശോധിക്കുക';

  @override
  String get yanitAlinamadi => 'പ്രതികരണമൊന്നും ലഭിച്ചില്ല.';

  @override
  String paylasimHatasiE(Object e) {
    return 'പങ്കിടൽ പിശക്: $e';
  }

  @override
  String get abonelikAyarlariniYonet =>
      'സബ്‌സ്‌ക്രിപ്‌ഷൻ ക്രമീകരണങ്ങൾ നിയന്ത്രിക്കുക';

  @override
  String bolumI1(Object i) {
    return 'വിഭാഗം $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'ചാറ്റ് എഞ്ചിൻ ആരംഭിക്കുന്നതിൽ പരാജയപ്പെട്ടു. അപ്ലിക്കേഷൻ അടച്ച് തുറന്ന് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'പ്രതിമാസ സബ്‌സ്‌ക്രിപ്‌ഷനോടൊപ്പം കോഡെക്‌സ് പ്രീമിയം ഇനിപ്പറയുന്ന ആനുകൂല്യങ്ങൾ നൽകുന്നു:\\n\\n• പരസ്യരഹിത അനുഭവം\\n• എല്ലാ മാസവും 45 കോഡെക്സ് നാണയങ്ങൾ\\n• നിങ്ങളുടെ പ്രൊഫൈലിലും അഭിപ്രായങ്ങളിലും പ്രത്യേക പ്രീമിയം ബാഡ്ജ്\\n\\nസബ്‌സ്‌ക്രിപ്‌ഷൻ നിയന്ത്രിക്കുന്നത് Google Play വഴിയാണ്.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado ഇ-മെയിൽ. വെരിഫിക് സുവാ കൈക്സ ഡി എൻട്രാഡ.';

  @override
  String get francais => 'ഫ്രഞ്ചായികൾ';

  @override
  String get yetersizCodexCoinBakiyesi =>
      'കോഡെക്സ് കോയിൻ ബാലൻസ് അപര്യാപ്തമാണ്.';

  @override
  String get bolumdekiDigerOkurlar => 'വിഭാഗത്തിലെ മറ്റ് വായനക്കാർ';

  @override
  String get kategorisiz => 'വർഗ്ഗീകരിക്കാത്തത്';

  @override
  String get yasGruplari => 'പ്രായ ഗ്രൂപ്പുകൾ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'പ്രതിമാസ സബ്സ്ക്രിപ്ഷൻ ഫീസ് (കോഡെക്സ് കോയിൻ):';

  @override
  String get isaret => 'അടയാളം';

  @override
  String get parazitFiltresi => 'നോയ്സ് ഫിൽട്ടർ';

  @override
  String paragrafIndex1(int index) {
    return 'ഖണ്ഡിക #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 സമതുലിതമായ ഒഴുക്ക്';

  @override
  String get okumaEkranindaBirMetin =>
      'റീഡിംഗ് സ്‌ക്രീനിൽ, വാചകത്തിൻ്റെ ഒരു ഭാഗം ദീർഘനേരം അമർത്തി അത് തിരഞ്ഞെടുക്കുക';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'സ്‌റ്റോറി വിശദാംശ പേജിലെ ഡൗൺലോഡ് ബട്ടൺ ക്ലിക്കുചെയ്‌ത് നിങ്ങളുടെ ഉപകരണത്തിൽ സ്റ്റോറി സംരക്ഷിക്കാനാകും. ഡൗൺലോഡ് ചെയ്ത സ്റ്റോറികൾ ഇൻ്റർനെറ്റ് കണക്ഷൻ ഇല്ലാതെ തന്നെ വായിക്കാം. ലൈബ്രറി > ഡൗൺലോഡ് ടാബിൽ നിന്ന് നിങ്ങൾ ഡൗൺലോഡ് ചെയ്ത എല്ലാ സ്റ്റോറികളും ആക്‌സസ് ചെയ്യാൻ കഴിയും.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'സ്ട്രീം പിശക് പിന്തുടരുക: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'ഞാൻ സാഹചര്യം വിശകലനം ചെയ്യുകയും എന്തുകൊണ്ടെന്ന് മനസ്സിലാക്കാൻ ശ്രമിക്കുകയും ചെയ്യുന്നു';

  @override
  String get ilkYorumuSenYaz => 'അഭിപ്രായമിടുന്ന ആദ്യത്തെയാളാകൂ! ✨';

  @override
  String get erisimi => 'പ്രവേശനം';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'ഓത്ത് സ്റ്റാറ്റസ് പരിശോധന പിശക്: $e';
  }

  @override
  String get eBasin => 'അമർത്തുക.';

  @override
  String get kaydetVeUygula => 'സംരക്ഷിച്ച് പ്രയോഗിക്കുക';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount അഭിപ്രായം';
  }

  @override
  String get biyografiHakkimda => 'ജീവചരിത്രം / എന്നെ കുറിച്ച്';

  @override
  String get kararlilikVeGuc => 'ദൃഢനിശ്ചയവും ശക്തിയും';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'പ്രാരംഭ ഘട്ടത്തിൽ കഥയെ പിന്തുണയ്ക്കുകയും പ്രത്യേക ആനുകൂല്യങ്ങൾ നേടുകയും ചെയ്യുക!';

  @override
  String get characteranalysis => 'സ്വഭാവ വിശകലനം';

  @override
  String get edebiEstetikYaziTipleri =>
      'സാഹിത്യവും സൗന്ദര്യാത്മകവുമായ ഫോണ്ടുകൾ';

  @override
  String paragraphsidxviews(Object idx) {
    return 'ഖണ്ഡികകൾ.$idx.കാഴ്ചകൾ';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) മിനിറ്റ് / ഉപയോക്താവ്';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 സ്പാനിഷ് (എസ്പാനോൾ)';

  @override
  String get pasif => 'നിഷ്ക്രിയം';

  @override
  String get studyodanCik => 'സ്റ്റുഡിയോ വിടണോ?';

  @override
  String get hedefKitleyiSecin => 'ടാർഗെറ്റ് പ്രേക്ഷകരെ തിരഞ്ഞെടുക്കുക';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'ഞാൻ അഭിമുഖീകരിക്കുന്നു, ഞാൻ നേരിട്ട് സംസാരിക്കുന്നു';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length ഫലം)';
  }

  @override
  String get takipEdiliyor => 'പിന്തുടരുന്നു';

  @override
  String get premiumAvantajlari => 'പ്രീമിയം ആനുകൂല്യങ്ങൾ';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'ഞങ്ങൾ അടയാളപ്പെടുത്തിയ സ്ഥലങ്ങളിൽ സ്പർശിച്ചുകൊണ്ട് നിങ്ങൾക്ക് ഉടൻ എഴുതാൻ തുടങ്ങാം!';

  @override
  String get isminiSuAnGeri =>
      'നിങ്ങൾക്ക് ഇപ്പോൾ നിങ്ങളുടെ പേര് തിരികെ ലഭിക്കും.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(ഇഷ്‌ടപ്പെടുന്നു) ലൈക്കുകൾ';
  }

  @override
  String get henuzYeniBirAktivite => 'ഇതുവരെ പുതിയ പ്രവർത്തനങ്ങളൊന്നുമില്ല.';

  @override
  String get str3544Yas => '35 - 44 വയസ്സ്';

  @override
  String get francais1 => '🇫🇷ഫ്രാൻകായിസ്';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'നിങ്ങളുടെ അധ്യായങ്ങൾ പതിവായി പ്രസിദ്ധീകരിക്കുന്നതും വായനക്കാരുടെ അഭിപ്രായങ്ങളോട് പ്രതികരിക്കുന്നതും നിങ്ങളുടെ സ്റ്റോറിയുടെ കണ്ടെത്തൽ നിരക്ക് 60% വർദ്ധിപ്പിക്കുന്നു.';

  @override
  String get gecersizDugum => 'അസാധുവായ നോഡ്!';

  @override
  String get okuyucuSayfasi => 'റീഡർ പേജ്';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ കാഷെ എല്ലാ പിശകുകളും മായ്‌ക്കുക: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'വിഭാഗം പുനർനാമകരണം ചെയ്യുക';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'സ്ഥിരീകരണ ഇമെയിൽ വീണ്ടും അയയ്‌ക്കുക';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'കോയിൻ സ്റ്റോറിലേക്ക് നയിക്കും.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'സിസ്റ്റം അഡ്മിനിസ്ട്രേറ്റർമാർക്ക് മാത്രമേ അഡ്മിൻ പാനൽ ലഭ്യമാകൂ. ഈ പേജ് ആക്സസ് ചെയ്യാൻ നിങ്ങൾക്ക് അനുമതിയില്ല.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'ഉപയോക്തൃ പോസ്റ്റുകൾ ലഭ്യമാക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 വർഷം മുമ്പ്';
  }

  @override
  String get paragraphindex => 'ഖണ്ഡിക സൂചിക';

  @override
  String get yeniPaketEkle => 'പുതിയ പാക്കേജ് ചേർക്കുക';

  @override
  String get coin => 'നാണയം';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'കഥകളുടെ ഏറ്റവും ശ്രദ്ധേയമായ ഉദ്ധരണികളും ഓഡിയോ ട്രെയിലറുകളും റീൽസ് ഫോർമാറ്റിൽ കാണുകയും കേൾക്കുകയും ചെയ്യുക.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName ഒരു പുതിയ സ്റ്റോറി പ്രസിദ്ധീകരിച്ചു: $authorName';
  }

  @override
  String get buycoins => 'വാങ്ങൽ നാണയങ്ങൾ';

  @override
  String get henriFrancais => 'ഹെൻറി (ഫ്രാൻകായിസ്)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'സിസ്റ്റം മാനേജ്മെൻ്റ് & കൺട്രോൾ സ്റ്റേഷൻ';

  @override
  String get hikayeBulunamadi => 'കഥയൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get italyancaIt => 'ഇറ്റാലിയൻ (ഐടി)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'വരുമാന നുറുങ്ങ്: നിങ്ങളുടെ പരിവർത്തന നിരക്ക് $conversionRate.toStringAsFixed(1)% ആണ്! അറ്റാദായം ഏകദേശം 60% വർദ്ധിപ്പിക്കുന്നതിന് 5 മുതൽ 8 നാണയങ്ങൾ വരെയുള്ള ചാപ്റ്റർ വില ക്രമീകരിക്കുന്നത് പരിഗണിക്കുക.';
  }

  @override
  String get karakterAdiYazipEnter =>
      'പ്രതീകത്തിൻ്റെ പേര് ടൈപ്പ് ചെയ്ത് എൻ്റർ ചെയ്യുക';

  @override
  String get arapca => '🇸🇦 അറബിക് (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'നിങ്ങൾക്ക് $price നാണയങ്ങൾ ഉപയോഗിച്ച് എല്ലാ അധ്യായങ്ങളും അൺലോക്ക് ചെയ്യണോ? (20% കിഴിവ്!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'റൈറ്റിംഗ് സ്റ്റുഡിയോ - കോഡെക്സ്';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'പാസ്‌വേഡ് സൃഷ്ടിക്കാൻ കഴിഞ്ഞില്ല: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice നാണയം / അധ്യായം';
  }

  @override
  String get bildirimlerCodex => 'അറിയിപ്പുകൾ - കോഡെക്സ്';

  @override
  String get okumaModuTercihi => 'റീഡിംഗ് മോഡ് മുൻഗണന';

  @override
  String get ilkBolumeTiklaVe =>
      'ആദ്യ അധ്യായത്തിൽ ക്ലിക്ക് ചെയ്ത് നിങ്ങളുടെ കഥ പറയാൻ തുടങ്ങുക.';

  @override
  String get istatistik => 'സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get suresiDoldu => 'കാലഹരണപ്പെട്ടു';

  @override
  String get epostaGonder => 'ഇമെയിൽ അയയ്ക്കുക';

  @override
  String get newProfileFrameUnlocked =>
      'പുതിയ പ്രൊഫൈൽ ഫ്രെയിം അൺലോക്ക് ചെയ്തു!';

  @override
  String get coinMagazasiCodex => 'നാണയ സ്റ്റോർ - കോഡെക്സ്';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return 'ശേഖരത്തിലേക്ക് $selectedCollections.നീളം ചേർത്തു';
  }

  @override
  String get sistemDuyurusu => 'സിസ്റ്റം അറിയിപ്പ്';

  @override
  String get hikayeOzeti => 'കഥാ സംഗ്രഹം';

  @override
  String get spirituel => 'ആത്മീയ';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 കോഡെക്സ് നാണയങ്ങൾ എല്ലാ മാസവും നിങ്ങളുടെ അക്കൗണ്ടിലേക്ക് സ്വയമേവ ചേർക്കപ്പെടും.';

  @override
  String get henuzCody => 'ഇനിയും കോഡി';

  @override
  String get sagUstMenudekiCekmece =>
      'മുകളിൽ വലത് മെനുവിലെ ഡ്രോയർ മെനുവിൽ നിന്ന്';

  @override
  String get oGeceSokakLambalari =>
      'അന്നു രാത്രി തെരുവുവിളക്കുകൾ അണഞ്ഞില്ല. എന്നാൽ ഇരുട്ടിന് എന്നത്തേക്കാളും മൂർച്ചയുണ്ടായിരുന്നു. എന്നെ കാത്തിരിക്കുന്നത് എന്താണെന്ന് എനിക്കറിയില്ലായിരുന്നു...';

  @override
  String get ingilizceEnglish => '🇬🇧 ഇംഗ്ലീഷ്';

  @override
  String get goToProfileSettings1 =>
      'നിങ്ങളുടെ അക്കൗണ്ട് ശാശ്വതമായി ഇല്ലാതാക്കാൻ പ്രൊഫൈൽ > ക്രമീകരണങ്ങൾ > അക്കൗണ്ട് മാനേജ്മെൻ്റ് എന്നതിലേക്ക് പോകുക. പാസ്‌വേഡ് പരിശോധന ആവശ്യമാണ്. ഈ പ്രവർത്തനം പഴയപടിയാക്കാനാകില്ല, നിങ്ങളുടെ എല്ലാ സ്റ്റോറികളും കമൻ്റുകളും ഡാറ്റയും ശാശ്വതമായി നീക്കം ചെയ്യും.';

  @override
  String get birDildeYazinTek =>
      'ഒരു ഭാഷയിൽ എഴുതുക, അത് ഒറ്റ ക്ലിക്കിലൂടെ എല്ലാ ഭാഷകളിലേക്കും സ്വയമേവ വിവർത്തനം ചെയ്യപ്പെടും.';

  @override
  String get yourPremiumMembershipIs => 'നിങ്ങളുടെ പ്രീമിയം അംഗത്വം സജീവമാണ്!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [ഡയഗ്നോസ്റ്റിക്] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'പ്രൊഫൈൽ ചിത്രം തിരഞ്ഞെടുക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String get editorunSeckileri => 'എഡിറ്റർ തിരഞ്ഞെടുത്തവ';

  @override
  String get begeniOrani => 'ലൈക്ക് റേറ്റ്';

  @override
  String get someChaptersInOriginal =>
      'ഒറിജിനൽ സീരീസ് സ്റ്റോറികളിലെ ചില അധ്യായങ്ങൾ ലോക്ക് ചെയ്തിരിക്കാം. നാണയങ്ങൾ ചെലവഴിച്ചുകൊണ്ട് നിങ്ങൾക്ക് അവ അൺലോക്ക് ചെയ്യാം. നിങ്ങൾ ഒരു ലോക്ക് ചെയ്‌ത ചാപ്റ്റർ ടാപ്പുചെയ്യുമ്പോൾ, ആവശ്യമായ നാണയ തുക പ്രദർശിപ്പിക്കും. നിങ്ങൾ ചെയ്തില്ലെങ്കിൽ';

  @override
  String get kaderiniSec => 'നിങ്ങളുടെ വിധി തിരഞ്ഞെടുക്കുക';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'അറിയിപ്പ് സംരക്ഷിക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String get yazarBulunamadi => 'രചയിതാവിനെ കണ്ടെത്തിയില്ല.';

  @override
  String get diplomatikBirSekildeCozum => 'നയതന്ത്രപരമായി ഞാൻ പരിഹാരം കാണും';

  @override
  String userProfileSyncError(Object e) {
    return '❌ ഉപയോക്തൃ പ്രൊഫൈൽ സമന്വയ പിശക്: $e';
  }

  @override
  String get hizliEmojiEkle => 'ദ്രുത ഇമോജി ചേർക്കുക:';

  @override
  String get latestversion => 'ഏറ്റവും പുതിയ പതിപ്പ്';

  @override
  String get buKanalUygulamaIci => 'ഈ ചാനൽ ഇൻ-ആപ്പ് അലേർട്ടുകൾക്കുള്ളതാണ്.';

  @override
  String get kilicDogrudanVeGuclu => 'വാൾ - നേരിട്ടുള്ളതും ശക്തവുമാണ്';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ ഉപയോക്തൃ പ്രൊഫൈൽ ലോഡ് ചെയ്യുന്നതിൽ പിശക്: $e';
  }

  @override
  String get suresiz => 'അനിശ്ചിതമായി';

  @override
  String get duyurular => 'പ്രഖ്യാപനങ്ങൾ';

  @override
  String get bilinmeyenYazar => 'അജ്ഞാത രചയിതാവ്';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'നിങ്ങളുടെ പ്രൊഫൈൽ പേജിൽ നിന്നോ എക്സ്പ്ലോർ വിഭാഗത്തിൽ നിന്നോ നിങ്ങൾക്ക് വായനാ ലിസ്‌റ്റുകൾ സൃഷ്‌ടിക്കാം. നിങ്ങൾക്ക് തീമാറ്റിക് ലിസ്റ്റുകൾ തയ്യാറാക്കാനും അവ മറ്റ് ഉപയോക്താക്കളുമായി പങ്കിടാനും കഴിയും (ഉദാ.';

  @override
  String get gizliSehir => 'രഹസ്യ നഗരം';

  @override
  String get toUpdateYourUsername =>
      'നിങ്ങളുടെ ഉപയോക്തൃനാമം, ബയോ, പ്രൊഫൈൽ ഫോട്ടോ, കവർ ചിത്രം എന്നിവ അപ്ഡേറ്റ് ചെയ്യാൻ.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount നാണയം';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'മരങ്ങളിൽ നിന്ന് വരുന്ന വിചിത്രമായ ശബ്ദങ്ങൾ നിങ്ങളെ ഭയപ്പെടുത്തുന്നു. നീ എന്ത് ചെയ്യും?';

  @override
  String get kesfetCodex => 'കണ്ടെത്തുക - കോഡെക്സ്';

  @override
  String get cevriliyor => 'വിവർത്തനം ചെയ്യുന്നു...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned നാണയങ്ങൾ';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'വില ($currencySym)';
  }

  @override
  String get grossCoins => 'മൊത്ത നാണയങ്ങൾ';

  @override
  String get linkDeRedefinicoEnviado =>
      'ഇമെയിലിനുള്ള പുനർനിർവചിക്കുന്നതിനുള്ള ലിങ്ക്. സ്ഥിരീകരണം അല്ലെങ്കിൽ സ്പാം.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'പ്രിയപ്പെട്ടവരുമായി സമാധാനപരമായ ജീവിതം';

  @override
  String get immersifKaydirma => 'ഇമ്മേഴ്‌സീവ് ഷിഫ്റ്റ്';

  @override
  String get platformPayi30 => 'പ്ലാറ്റ്ഫോം ഷെയർ (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.ആദ്യ രൂപം: $l10n';
  }

  @override
  String get issizSahil => 'വിജനമായ തീരം';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 പേപ്പർ';

  @override
  String get ozetHizliAksiyon => 'സംഗ്രഹവും വേഗത്തിലുള്ള പ്രവർത്തനവും';

  @override
  String get profilEkraninizda => 'നിങ്ങളുടെ പ്രൊഫൈൽ സ്ക്രീനിൽ';

  @override
  String get enCokBegeniAlan => 'ഏറ്റവും ഇഷ്ടപ്പെട്ട രചയിതാക്കൾ';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'ബൾക്ക് സന്ദേശം';

  @override
  String get ask => '#സ്നേഹം';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - നിയന്ത്രിക്കുക - കോഡെക്സ്';
  }

  @override
  String get silindi => ']!) (ഇല്ലാതാക്കി)';

  @override
  String get etkilesim => 'ഇടപെടൽ';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - കണ്ടെത്തുക - കോഡെക്സ്';
  }

  @override
  String get matchprofile => 'മാച്ച് പ്രൊഫൈൽ';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'നിങ്ങൾക്ക് പ്രസിദ്ധീകരിച്ച ഒരു സ്റ്റോറി ഇല്ല. സ്വതന്ത്രമായും കോഡി';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'ബട്ടൺ ഉപയോഗിച്ച് നിങ്ങൾക്ക് ആവശ്യമുള്ള ഏത് രചയിതാവിനെയും ക്ഷണിക്കാൻ കഴിയും.';

  @override
  String get platformOzeti => 'പ്ലാറ്റ്ഫോം സംഗ്രഹം';

  @override
  String get sessizOkumaOdasiSilent => 'സൈലൻ്റ് റീഡിംഗ് റൂം (സൈലൻ്റ് ലോഞ്ച്)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'ഹലോ, ഞാൻ $characterName ആണ്. ഇതാണ് എൻ്റെ ശബ്ദം.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'പ്രൊഫൈൽ > ക്രമീകരണങ്ങൾ > ഭാഷ എന്ന വിഭാഗത്തിൽ നിങ്ങൾക്ക് ടർക്കിഷ്, ഇംഗ്ലീഷ് അല്ലെങ്കിൽ പിന്തുണയ്ക്കുന്ന മറ്റ് ഭാഷകൾക്കിടയിൽ ആപ്ലിക്കേഷൻ ഭാഷ മാറ്റാനാകും.';

  @override
  String get kesifAkisi => 'ഡിസ്കവറി സ്ട്രീം';

  @override
  String get str14GunlukOkumaGrafigi => '14 ദിവസത്തെ വായനാ ചാർട്ട്';

  @override
  String get marsGunlukleri => 'മാർസ് ക്രോണിക്കിൾസ്';

  @override
  String get ruscaRu => 'റഷ്യൻ (RU)';

  @override
  String get str2534Yas => '25 - 34 വയസ്സ്';

  @override
  String get sikSorulanSorular => 'പതിവായി ചോദിക്കുന്ന ചോദ്യങ്ങൾ';

  @override
  String get sicakKumlarVeUcsuz =>
      'കുളിർ മണലും അനന്തമായ കടലും... ചക്രവാളത്തിൽ ഒരു സിലൗറ്റ് ഉണ്ട്.';

  @override
  String get toplamOkunma => 'മൊത്തം വായനകൾ';

  @override
  String genderprofiledata(Object profileData) {
    return '- ലിംഗഭേദം=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'രചയിതാവിനെ സബ്‌സ്‌ക്രൈബുചെയ്യുന്നതിന്, ദയവായി കോഡെക്‌സ് മൊബൈൽ ആപ്ലിക്കേഷൻ വഴി സബ്‌സ്‌ക്രൈബുചെയ്യുക.';

  @override
  String get tiktokKullaniciAdi => 'TikTok ഉപയോക്തൃനാമം';

  @override
  String get kapali => 'അടച്ചു';

  @override
  String get kapakResmiIcin169 =>
      'കവർ ചിത്രത്തിനായി, 16:9 അനുപാതത്തിൽ (വൈഡ്‌സ്‌ക്രീൻ) (ഉദാ: 1920x1080px) ഉയർന്ന റെസല്യൂഷൻ ചിത്രം തിരഞ്ഞെടുക്കാൻ ശുപാർശ ചെയ്യുന്നു.';

  @override
  String get emelKadin => 'എമൽ (സ്ത്രീ)';

  @override
  String get esyazar => 'സഹ-രചയിതാവ്';

  @override
  String get profilepic => 'പ്രൊഫൈൽ ചിത്രം';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen-ൽ ഉപയോക്തൃ കൌണ്ടർ അപ്ഡേറ്റ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $e';
  }

  @override
  String get onYourProfileScreen =>
      'നിങ്ങളുടെ പ്രൊഫൈൽ സ്ക്രീനിൽ, ടാപ്പ് ചെയ്യുക';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'സ്ട്രീമിംഗ് ശുപാർശ: %$completionRate വായനക്കാർ പുസ്തകം അവസാനം വരെ വായിക്കുന്നു. ആദ്യ അധ്യായങ്ങളിൽ നിങ്ങൾക്ക് ക്ലിഫ്ഹാംഗർ (കൗതുക ഘടകം) നിരക്കുകൾ ശക്തിപ്പെടുത്താം.';
  }

  @override
  String get yeniEklenenler => 'പുതുതായി ചേർത്തത്';

  @override
  String get insiraSeuEmailPara =>
      'Receber ഉം ലിങ്ക് ഡിഫിനിഷോക്കായി Insira seu ഇമെയിൽ ചെയ്യുക.';

  @override
  String get authorsCanConvertA =>
      'രചയിതാക്കൾക്ക് അവരുടെ പൂട്ടിയ അധ്യായങ്ങളിൽ നിന്നുള്ള നാണയ വരുമാനത്തിൻ്റെ ഒരു പങ്ക് യഥാർത്ഥ പണമാക്കി മാറ്റാനാകും. നിങ്ങളുടെ വാലറ്റ് സ്‌ക്രീനിൽ, നിങ്ങളുടെ മൊത്ത വരുമാനം, നികുതി കിഴിവുകൾ, മൊത്തം വരുമാനം എന്നിവ കാണാൻ കഴിയും. മിനിമം ത്രെഷോൾഡിൽ എത്തിക്കഴിഞ്ഞാൽ, നിങ്ങൾക്ക് പിൻവലിക്കൽ അഭ്യർത്ഥന സമർപ്പിക്കാം.';

  @override
  String get enCokYorumAlan => 'ഏറ്റവും കൂടുതൽ അഭിപ്രായങ്ങളുള്ള രചയിതാക്കൾ';

  @override
  String get abonelik => 'സബ്സ്ക്രിപ്ഷൻ';

  @override
  String get tekrarGonderSecondss => 'വീണ്ടും അയയ്‌ക്കുക (സെക്കൻഡ്)';

  @override
  String get appleAppStoreGuvenli =>
      'ആപ്പിൾ ആപ്പ് സ്റ്റോർ സുരക്ഷിത പേയ്‌മെൻ്റ് (സ്റ്റോർകിറ്റ്)';

  @override
  String get cince => '🇨🇳 ചൈനീസ് (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'അഭിനന്ദനങ്ങൾ! നിങ്ങൾ $widget.storyTitle-ൻ്റെ ഔദ്യോഗിക ഏഞ്ചൽ നിക്ഷേപകനായി!';
  }

  @override
  String get okumakIcinGirisYapin => 'വായിക്കാൻ ലോഗിൻ ചെയ്യുക';

  @override
  String get yayindanAl => 'വീണ്ടെടുക്കുക';

  @override
  String get oglu => 'മകൻ';

  @override
  String get stratejikOyunlarOynarim => 'ഞാൻ തന്ത്രപരമായ ഗെയിമുകൾ കളിക്കുന്നു';

  @override
  String tokenHatasiE(Object e) {
    return 'ടോക്കൺ പിശക്: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'ഓരോ കഥാപാത്രത്തിനും വ്യത്യസ്തമായ ശബ്ദം തിരഞ്ഞെടുക്കുക. TTS വായനയ്ക്കിടെ, ജോടിയാക്കിയ ശബ്‌ദം ഉപയോഗിച്ച് ഡയലോഗുകൾ സ്വയമേവ വായിക്കപ്പെടും.';

  @override
  String get kizi => 'മകൾ';

  @override
  String get hazirDegradeTemalari => 'റെഡി ഗ്രേഡിയൻ്റ് തീമുകൾ';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.ദൈർഘ്യ ഖണ്ഡിക';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'ലൈബ്രറി പ്രവർത്തന പിശക്: $e';
  }

  @override
  String get ayarlarCodex => 'ക്രമീകരണങ്ങൾ - കോഡെക്സ്';

  @override
  String get eYukselterekNetGelirinizi =>
      'വർദ്ധിപ്പിക്കുന്നതിലൂടെ നിങ്ങളുടെ അറ്റവരുമാനം 60% വർദ്ധിപ്പിക്കുക';

  @override
  String get telifSecin => 'പകർപ്പവകാശം തിരഞ്ഞെടുക്കുക';

  @override
  String get anaKategori => 'പ്രധാന വിഭാഗം';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'ഉദാഹരണം: പുതിയ എപ്പിസോഡുകളിലേക്കുള്ള 1 ആഴ്‌ച നേരത്തെ ആക്‌സസ്, കഥാപാത്രത്തിന് പേരിടാനുള്ള അവകാശം...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'വിനിമയ നിരക്ക് പിൻവലിക്കൽ പിശക്: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'പ്ലാറ്റ്‌ഫോം പിശക് (സംഗീതം): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: 15 സെക്കൻഡിന് ശേഷം സമാരംഭിക്കൽ സമയം കഴിഞ്ഞു';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'ഓപ്ഷൻ ഉപയോഗിക്കുക. നിങ്ങൾ ബ്ലോക്ക് ചെയ്‌ത ഉപയോക്താക്കളെ ക്രമീകരണം > ബ്ലോക്ക് ചെയ്‌ത ഉപയോക്താക്കൾ എന്നതിൽ നിയന്ത്രിക്കാനാകും.';

  @override
  String get okunmaOrani => 'റീഡ് റേറ്റ്';

  @override
  String get brutKazanc => 'മൊത്ത വരുമാനം';

  @override
  String get amerikaBirlesikDevletleri => 'യുണൈറ്റഡ് സ്റ്റേറ്റ്സ്';

  @override
  String get kullaniciAdinizi2Haftada =>
      'ഓരോ 2 ആഴ്ചയിലും നിങ്ങൾക്ക് ഉപയോക്തൃനാമം മാറ്റാം. 2 ആഴ്‌ചയ്‌ക്കുള്ളിൽ നിങ്ങളുടെ പഴയ പേര് തിരികെ ലഭിക്കും.';

  @override
  String get cormorantGaramond => 'കോർമോറൻ്റ് ഗാരമണ്ട്';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'അറിയിപ്പ് സേവന പിശക്: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ഇമെയിൽ വിജയകരമായി പരിശോധിച്ചു!';

  @override
  String get kufur2 => 'ആണയിടൽ2';

  @override
  String get telifHakki => 'പകർപ്പവകാശം';

  @override
  String get konumSehir => 'സ്ഥാനം / നഗരം';

  @override
  String get gorselYuklenemedi => 'ചിത്രം ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'ഇതുവരെ എപ്പിസോഡുകളൊന്നും റിലീസ് ചെയ്യുകയോ റെക്കോർഡ് ചെയ്യുകയോ ചെയ്‌തിട്ടില്ല';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: ആവശ്യകതകൾ പരാജയപ്പെട്ടോ അല്ലെങ്കിൽ കാലഹരണപ്പെട്ടോ എന്ന് പരിശോധിക്കുക: $e';
  }

  @override
  String get tartismalarCodex => 'ചർച്ചകൾ - കോഡെക്സ്';

  @override
  String get yazarlikAraclari => 'എഴുത്ത് ഉപകരണങ്ങൾ';

  @override
  String get kapi => 'വാതിൽ';

  @override
  String get birArkadasinSeniHayal =>
      'ഒരു സുഹൃത്ത് നിങ്ങളെ നിരാശപ്പെടുത്തി. നിങ്ങൾ എന്ത് ചെയ്താലും?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'വായനക്കാരൻ്റെ തിരഞ്ഞെടുപ്പിനെ ആശ്രയിച്ച് 2 വ്യത്യസ്ത അവസാനങ്ങൾ എഴുതുക.';

  @override
  String get coinSales => 'നാണയവും വിൽപ്പനയും';

  @override
  String get ucretsizEser => 'സ്വതന്ത്ര ജോലി';

  @override
  String hataOlustuE1(Object e) {
    return 'പിശക് സംഭവിച്ചു: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'പിന്നീട് വീണ്ടും കാണാം! 👋';

  @override
  String get iletisim => 'ബന്ധപ്പെടുക';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'ഫോട്ടോ അപ്‌ലോഡ് പിശക്: $e';
  }

  @override
  String get telifHakkiLisansi => 'പകർപ്പവകാശ ലൈസൻസ്';

  @override
  String get muzikBittiVeDurdu => 'സംഗീതം അവസാനിച്ചു, നിന്നു.';

  @override
  String get altMenudeki => 'ഉപമെനുവിൽ';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'ലിങ്ക് zum Zurücksetzen ഒരു ഇമെയിൽ gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'അജ്ഞാത ഉപയോക്താവ്';

  @override
  String get seninleEtkilesimeGecti => 'നിങ്ങളോട് സംവദിച്ചു';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'തീയതി: $formatDate(ഡാറ്റ[';
  }

  @override
  String get str1317Yas => '13 - 17 വയസ്സ്';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'ബട്ടണിൽ ക്ലിക്കുചെയ്തുകൊണ്ട് നിങ്ങൾക്ക് സ്റ്റോറി ലൈബ്രറിയിലേക്ക് ചേർക്കാം. നിങ്ങളുടെ ലൈബ്രറിയിൽ രണ്ട് ഭാഗങ്ങളുണ്ട്: റീഡിംഗ് ലിസ്റ്റ് (നിങ്ങൾ സംരക്ഷിച്ച സ്റ്റോറികൾ), ഡൗൺലോഡുകൾ (ഓഫ്‌ലൈൻ വായനയ്ക്കായി നിങ്ങൾ ഡൗൺലോഡ് ചെയ്ത സ്റ്റോറികൾ).';

  @override
  String get paraCekmeTalepleri => 'പിൻവലിക്കൽ അഭ്യർത്ഥനകൾ';

  @override
  String get silver1 => 'വെള്ളി';

  @override
  String get basliksiz => 'പേരില്ലാത്തത്';

  @override
  String get enCokBegenilenler => 'ഏറ്റവും ഇഷ്ടപ്പെട്ടത്';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'സ്റ്റോർ പിശക്: $response.error';
  }

  @override
  String get tanitimlar => '🎬 പ്രമോഷനുകൾ';

  @override
  String get ortakYazarAraEkle =>
      'സഹ-രചയിതാക്കളെ തിരയുകയും ചേർക്കുകയും ചെയ്യുക';

  @override
  String get yazarlikStudyosu => 'റൈറ്റിംഗ് സ്റ്റുഡിയോ';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'സ്ഥിതിഗതികൾ നയതന്ത്രപരമായി പരിഹരിക്കാൻ ഞാൻ ശ്രമിക്കും.';

  @override
  String get ozelLinkBasligi => 'ഇഷ്‌ടാനുസൃത ലിങ്ക് ശീർഷകം';

  @override
  String get okuyucuReaksiyonlariDuygu => 'വായനക്കാരുടെ പ്രതികരണങ്ങൾ (ഇമോഷൻ)';

  @override
  String profileInitErrorE(Object e) {
    return 'പ്രൊഫൈൽ ഇനിറ്റ് പിശക്: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'സ്പോൺസർഷിപ്പ് നടപടികൾ പൂർത്തിയാക്കാനായില്ല. അപര്യാപ്തമായ ഫണ്ടുകൾ ഉണ്ടാകാം.';

  @override
  String get hikayeyiYayinla => 'കഥ പ്രസിദ്ധീകരിക്കുക';

  @override
  String durdurmaHatasiE(Object e) {
    return 'സ്റ്റോപ്പ് പിശക്: $e';
  }

  @override
  String get yazarTavsiyesi => 'രചയിതാവിൻ്റെ ശുപാർശ';

  @override
  String get henuzBirOrtakYazar => 'സഹ രചയിതാക്കളെ ഇതുവരെ ചേർത്തിട്ടില്ല.';

  @override
  String get abonelikAppStoreUzerinden =>
      'ആപ്പ് സ്റ്റോർ വഴിയാണ് സബ്‌സ്‌ക്രിപ്‌ഷൻ നിയന്ത്രിക്കുന്നത്. കാലഹരണപ്പെടുന്ന തീയതിക്ക് 24 മണിക്കൂർ മുമ്പെങ്കിലും റദ്ദാക്കിയില്ലെങ്കിൽ ഇത് യാന്ത്രികമായി പുതുക്കും.';

  @override
  String get maraton => 'മാരത്തൺ';

  @override
  String get characterdescription => 'പ്രതീക വിവരണം';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'കഥാപാത്രം പഴയ കോട്ടയിൽ പ്രവേശിക്കണോ അതോ കാട്ടിലേക്ക് രക്ഷപ്പെടണോ?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'ആദ്യ സന്ദേശം അയച്ചുകൊണ്ട് സംഭാഷണം ആരംഭിക്കുക!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'ഉറങ്ങുന്നതിന് മുമ്പുള്ള ഇമ്മേഴ്‌സീവ് മിസ്റ്ററി & ത്രില്ലർ കഥകൾ';

  @override
  String get yayinlananHikayeler => 'പ്രസിദ്ധീകരിച്ച കഥകൾ';

  @override
  String get newprofileimage => 'പുതിയ പ്രൊഫൈൽ ഇമേജ്';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'ഘട്ടം $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'ഓപ്ഷൻ ഉപയോഗിക്കുക. നിങ്ങളുടെ ഉദ്ധരണി സ്‌റ്റോറി കവറിനൊപ്പം ഒരു സ്റ്റൈലിഷ് വിഷ്വലായി സൃഷ്‌ടിക്കപ്പെടും, നിങ്ങൾക്ക് അത് സോഷ്യൽ മീഡിയയിൽ പങ്കിടാം.';

  @override
  String get cokDilliDuyuruSistemi => 'ബഹുഭാഷാ പ്രഖ്യാപന സംവിധാനം';

  @override
  String get okumaDeneyiminiziBirUst =>
      'നിങ്ങളുടെ വായനാനുഭവം അടുത്ത ഘട്ടത്തിലേക്ക് കൊണ്ടുപോകുക';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories സ്റ്റോറി • $stories(അനുയായികൾ) പിന്തുടരുന്നവർ';
  }

  @override
  String get hizliAtlanan => '⚡ ദ്രുത ഒഴിവാക്കൽ';

  @override
  String get profilCodex => 'പ്രൊഫൈൽ - കോഡെക്സ്';

  @override
  String get estetikOkumaTemalariPastel =>
      'സൗന്ദര്യാത്മക വായനാ തീമുകളും പാസ്റ്റൽ മോഡുകളും';

  @override
  String usernameprofiledata(Object profileData) {
    return '- ഉപയോക്തൃനാമം=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'ജോലിയുടെ വിലനിർണ്ണയ ക്രമീകരണങ്ങൾ';

  @override
  String get askinBinbirTonu => 'സ്നേഹത്തിൻ്റെ ആയിരം ഷേഡുകൾ';

  @override
  String get fransizcaFr => 'ഫ്രഞ്ച് (FR)';

  @override
  String get kaldir => 'നീക്കം ചെയ്യുക';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] ഷോകേസ്: $lang / 5';
  }

  @override
  String get premiumprovider => 'പ്രീമിയം പ്രൊവൈഡർ';

  @override
  String get secenekA => 'ഓപ്ഷൻ എ';

  @override
  String get incele => 'അവലോകനം';

  @override
  String get enviamosUmLinkDe =>
      'എൻവിയാമോസ് ഇമെയിലിനായി പരിശോധിച്ചുറപ്പിച്ച ലിങ്ക്. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'കമ്മ്യൂണിറ്റി അംഗങ്ങൾക്ക് കഥകളെക്കുറിച്ചോ പൊതുവായ വിഷയങ്ങളെക്കുറിച്ചോ പോസ്റ്റുചെയ്യാൻ കഴിയുന്ന ഒരു ഫോറം ഏരിയയാണ് ചർച്ചകൾ. നിങ്ങൾക്ക് പോസ്റ്റുകൾ സൃഷ്‌ടിക്കാനും കമൻ്റിടാനും ലൈക്ക് ചെയ്യാനും മറ്റുള്ളവരുടെ പോസ്റ്റുകളിൽ ചേരാനും കഴിയും.';

  @override
  String get haftaninEnIyileri => 'ആഴ്ചയിലെ ഏറ്റവും മികച്ചത്';

  @override
  String get acikTema => 'തീം തുറക്കുക';

  @override
  String get turkiye => 'തുർക്കി';

  @override
  String get sesli => 'ഉച്ചത്തിൽ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'നിങ്ങൾ കുടുങ്ങിയതായി നിങ്ങൾ കരുതി, പക്ഷേ നിങ്ങൾ സ്വയം ഒരു വികസിത ഭൂഗർഭ നഗരത്തിൽ കണ്ടെത്തി...';

  @override
  String get ispremiumonly => 'പ്രീമിയം മാത്രം';

  @override
  String get enAktifAksam => 'ഏറ്റവും സജീവമായത്: വൈകുന്നേരം';

  @override
  String get gezinmekIcinYonTuslari =>
      'നാവിഗേറ്റ് ചെയ്യാൻ അമ്പടയാള കീകൾ / സ്പേസ്ബാർ';

  @override
  String get narrationBasariylaYuklendi =>
      'വിവരണം വിജയകരമായി അപ്‌ലോഡ് ചെയ്‌തു!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'ചിത്രം തിരഞ്ഞെടുക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String get topluSistemMesaji1 => 'ബൾക്ക് സിസ്റ്റം സന്ദേശം';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'ഖണ്ഡികകൾ.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'ടൈംട്രാവൽ';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'കോൺഫിഗർ ലിസണിംഗ് പിശക്: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'മാർക്കർ ചേർത്തു: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [ഡയഗ്നോസ്റ്റിക്] പ്രൊഫൈൽ ചെക്ക് റാപ്പർ -> റിട്ടേണിംഗ് ലോഡിംഗ് സ്കാർഫോൾഡ്';

  @override
  String get kullaniciDilDagilimi => '🌐 ഉപയോക്തൃ ഭാഷാ വിതരണം';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'കഥയിൽ അടുത്തതായി എന്താണ് സംഭവിക്കുന്നത്?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'വായനക്കാരിൽ നിന്ന് പിന്തുണ ലഭിക്കുന്നതിന് നിങ്ങൾക്ക് രചയിതാവ് സബ്‌സ്‌ക്രിപ്‌ഷൻ സിസ്റ്റത്തിൽ ചേരാനും അപേക്ഷ സമർപ്പിക്കാനും കഴിയും. നിങ്ങളുടെ അപേക്ഷ അഡ്മിനിസ്ട്രേറ്റർമാർ അവലോകനം ചെയ്യും.';

  @override
  String get bagimsizCody => 'സ്വതന്ത്ര കോഡി';

  @override
  String konumHatasiE(Object e) {
    return 'ലൊക്കേഷൻ പിശക്: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'ഹീറ്റ് മാപ്പിനായി ഇതുവരെ ഒരു വിഭാഗവും പ്രസിദ്ധീകരിച്ചിട്ടില്ല.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'പാസ്‌വേഡ് റീസെറ്റ് ലിങ്ക് ഇമെയിലിലേക്ക് അയച്ചു. നിങ്ങളുടെ ഇൻബോക്സും സ്പാം ഫോൾഡറും പരിശോധിക്കുക.';

  @override
  String get yazmayaDevamEtmekIcin => 'എഴുത്ത് തുടരാൻ ക്ലിക്ക് ചെയ്യുക';

  @override
  String get yorumunuBegendi => 'നിങ്ങളുടെ അഭിപ്രായം ഇഷ്ടപ്പെട്ടു.';

  @override
  String get studyoAraclari => 'സ്റ്റുഡിയോ ഉപകരണങ്ങൾ';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'ഇരുട്ട് വരുന്നു, നിങ്ങൾ തയ്യാറാകണം.';

  @override
  String get turkce => '🇹🇷 ടർക്കിഷ്';

  @override
  String get yeniKoleksiyonOlustur => 'പുതിയ ശേഖരം സൃഷ്ടിക്കുക';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'അഭിനന്ദനങ്ങൾ! നഷ്ടപ്പെട്ട നിധി കാട്ടിൽ ആഴത്തിൽ കണ്ടെത്തി നിങ്ങൾ സമ്പന്നനായി.';

  @override
  String get yazarAbonesi => 'രചയിതാവ് വരിക്കാരൻ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'നിങ്ങൾ തടയാൻ ആഗ്രഹിക്കുന്ന ഉപയോക്താവിൻ്റെ പ്രൊഫൈൽ പേജിലേക്കും മെനുവിൽ നിന്നും പോകുക';

  @override
  String get ozelLinkUrl => 'ഇഷ്‌ടാനുസൃത ലിങ്ക് URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'ലൈബ്രറി പരിശോധന പിശക്: $e';
  }

  @override
  String get str1Bolum1 => 'ഭാഗം 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'ഫയർബേസ് ആരംഭിക്കുന്നതിൽ പരാജയപ്പെട്ടു - ഓത്ത് ഒഴിവാക്കുന്നു';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] നിങ്ങളുടെ പോസ്റ്റ് ഉദ്ധരിച്ചു: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'മധ്യസ്ഥൻ - എല്ലാവർക്കും സന്തോഷമാകട്ടെ';

  @override
  String get turkceAhmetemel => 'ടർക്കിഷ് (അഹ്മെത്/എമൽ)';

  @override
  String get codexKullanimKosullariVe =>
      'കോഡെക്സ് ഉപയോഗ നിബന്ധനകളും കമ്മ്യൂണിറ്റി മാർഗ്ഗനിർദ്ദേശങ്ങളും.';

  @override
  String get coinGelir => 'നാണയവും വരുമാനവും';

  @override
  String get devamEtmekIcinRecord => 'തുടരാൻ\\റെക്കോർഡ് ചെയ്യുക.';

  @override
  String get hazirlaniyor => 'തയ്യാറെടുക്കുന്നു...';

  @override
  String get moderasyonBasvuru => 'മോഡറേഷനും അപേക്ഷയും';

  @override
  String get codexAiLetsYou =>
      'കൃത്രിമബുദ്ധി ഉപയോഗിച്ച് കഥാ കഥാപാത്രങ്ങളുമായി ചാറ്റ് ചെയ്യാൻ കോഡെക്സ് AI നിങ്ങളെ അനുവദിക്കുന്നു. AI മോഡൽ (ജെമ്മ 2B) പൂർണ്ണമായും നിങ്ങളുടെ ഉപകരണത്തിൽ പ്രവർത്തിക്കുന്നു, ഇൻ്റർനെറ്റ് ആവശ്യമില്ല, നിങ്ങളുടെ ഡാറ്റ ഒരിക്കലും നിങ്ങളുടെ ഫോണിൽ നിന്ന് പുറത്തുപോകില്ല. സ്റ്റോറി വിശദാംശ പേജിൽ നിന്ന് പ്രതീക ചാറ്റ് ആക്സസ് ചെയ്യുക.';

  @override
  String get iniKesfet => 'കണ്ടെത്തുക';

  @override
  String get platformIstatistikleri => 'പ്ലാറ്റ്ഫോം സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get charactername => 'കഥാപാത്രത്തിൻ്റെ പേര്';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'നിങ്ങളുടെ അക്കൗണ്ട് ശാശ്വതമായി ഇല്ലാതാക്കുക. ഈ പ്രവർത്തനം പഴയപടിയാക്കാനാകില്ല.';

  @override
  String get sadeceAbonelerIcin => 'വരിക്കാർക്ക് മാത്രം';

  @override
  String get buyuBilgiGuctur => 'മാജിക് - അറിവ് ശക്തിയാണ്';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'ഒറിജിനൽ സീരീസ് സ്റ്റോറികളിലെ ചില അധ്യായങ്ങൾ ലോക്ക് ചെയ്തിരിക്കാം. നാണയങ്ങൾ ചെലവഴിച്ചുകൊണ്ട് നിങ്ങൾക്ക് ഈ വിഭാഗങ്ങൾ തുറക്കാൻ കഴിയും. നിങ്ങൾ ലോക്ക് ചെയ്‌ത വിഭാഗത്തിൽ ക്ലിക്കുചെയ്യുമ്പോൾ, ആവശ്യമായ നാണയങ്ങളുടെ അളവ് കാണിക്കും. നിങ്ങൾക്ക് മതിയായ ഫണ്ടുകൾ ഇല്ലെങ്കിൽ, കോയിൻ സ്റ്റോർ സന്ദർശിക്കുക\\';

  @override
  String get ilgiAlanlariTurler => 'താൽപ്പര്യങ്ങളും തരങ്ങളും';

  @override
  String get ozelAbonelikSistemiIle =>
      'ഒരു പ്രത്യേക സബ്‌സ്‌ക്രിപ്‌ഷൻ സംവിധാനം ഉപയോഗിച്ച് വരുമാനം നേടാൻ ആരംഭിക്കുക.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — കോഡെക്സ് ഉപയോഗിച്ച് സൃഷ്ടിച്ചത്';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'ആകെ $sortedEntries.ദൈർഘ്യം വ്യത്യസ്ത ഭാഷ';
  }

  @override
  String get firstappearance => 'ആദ്യരൂപം';

  @override
  String get kalabaliklaraIlhamVerdigini => 'ജനക്കൂട്ടത്തെ പ്രചോദിപ്പിക്കുന്നു';

  @override
  String get toplamOkunma1 => 'ആകെ വായനകൾ';

  @override
  String get secenekEklenmemisYolKesik =>
      'ഓപ്‌ഷനുകളൊന്നും ചേർത്തിട്ടില്ല (ഡെഡ് എൻഡ്)';

  @override
  String get oGeceSokakLambalari1 =>
      'അന്നു രാത്രി തെരുവുവിളക്കുകൾ അണഞ്ഞില്ല. എന്നാൽ ഇരുട്ടിന് എന്നത്തേക്കാളും മൂർച്ചയുണ്ടായിരുന്നു.';

  @override
  String get ask1 => 'സ്നേഹം';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'നിങ്ങളുടെ കഥയ്ക്ക് ശ്രദ്ധേയമായ ഒരു പേര് നൽകുക';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName എന്നതിനായുള്ള പ്രത്യേക സന്ദേശം';
  }

  @override
  String get henuzBirBolumYok => 'ഇതുവരെ അധ്യായങ്ങളൊന്നുമില്ല';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.അറബിക്';
  }

  @override
  String get mesajlarCodex => 'സന്ദേശങ്ങൾ - കോഡെക്സ്';

  @override
  String get kullaniciAdiHandle => 'ഉപയോക്തൃനാമം (@ഹാൻഡിൽ)';

  @override
  String get appStoreUzerinden => 'ആപ്പ് സ്റ്റോർ വഴി';

  @override
  String get anaKarakterler => 'പ്രധാന കഥാപാത്രങ്ങൾ';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.കോസ്റ്റ് കോയിൻ';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'ഏറ്റവും കൂടുതൽ വോട്ടുകളുള്ള ഓപ്ഷൻ അനുസരിച്ച് രചയിതാവ് അടുത്ത അധ്യായം എഴുതും! ($poll.totalVotes വോട്ടുകൾ രേഖപ്പെടുത്തി)';
  }

  @override
  String get efektlerUygulaniyor => 'ഇഫക്റ്റുകൾ പ്രയോഗിക്കുന്നു...';

  @override
  String get muzikManuelOlarakDurduruldu => 'സംഗീതം സ്വമേധയാ നിർത്തി.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'വായനക്കാരെ ആകർഷിക്കുന്ന ഒരു ചെറിയ വിവരണം എഴുതുക. ഇതാണ് നിങ്ങളുടെ കഥയുടെ ഷോകേസ് ടെക്‌സ്‌റ്റ്...';

  @override
  String get hikayeTaslagaAlindi => 'കഥ തയ്യാറാക്കിയത്';

  @override
  String hataEmessage(Object e) {
    return 'പിശക്: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(എഞ്ചിൻ ആരംഭിക്കുന്നതിൽ പരാജയപ്പെട്ടു)';

  @override
  String get icgudumeGuvenirim => 'ഞാൻ എൻ്റെ സഹജാവബോധം വിശ്വസിക്കുന്നു';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost കോയിൻ ഉപയോഗിച്ച് അൺലോക്ക് ചെയ്യുക';
  }

  @override
  String get kahramaninZihninden => 'നായകൻ്റെ മനസ്സിൽ നിന്ന്';

  @override
  String get enCokOkunanlar => 'ഏറ്റവും കൂടുതൽ വായിച്ചത്';

  @override
  String get birKullanici => 'ഒരു ഉപയോക്താവ്';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'അതെ! ഒരു രചയിതാവ് എന്ന നിലയിൽ, നിങ്ങളുടെ അധ്യായങ്ങളിലേക്ക് വോയ്‌സ് കുറിപ്പുകൾ ചേർക്കാനാകും. അധ്യായം വായിക്കുമ്പോൾ വായനക്കാർക്ക് രചയിതാവിൻ്റെ ശബ്ദ കുറിപ്പ് കേൾക്കാനാകും. ഈ സവിശേഷത വായനക്കാരും എഴുത്തുകാരും തമ്മിലുള്ള ബന്ധം ശക്തിപ്പെടുത്തുന്നു.';

  @override
  String get fransizcaFrancais => '🇫🇷 ഫ്രഞ്ച് (ഫ്രാൻകായിസ്)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'കോൺഫിഗറേഷൻ ലോഡ് പിശക്: $e';
  }

  @override
  String get populerYazarlar => 'ജനപ്രിയ രചയിതാക്കൾ';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'പുതിയ ഫിക്ഷൻ, നേരിട്ടുള്ള അധ്യായങ്ങൾ എഴുതുക, നിങ്ങളുടെ വായനക്കാരുടെ എണ്ണം വർദ്ധിപ്പിക്കുക.';

  @override
  String yorumHatasiE(Object e) {
    return 'കമൻ്റ് പിശക്: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'വികാരാധീനമായ പ്രണയങ്ങൾ, മറക്കാനാവാത്ത കണ്ടുമുട്ടലുകൾ, തീവ്രമായ വികാരങ്ങൾ';

  @override
  String get premiumOnly => 'പ്രീമിയം മാത്രം';

  @override
  String get seniEnIyiTanimlayan =>
      'ഏത് സവിശേഷതയാണ് നിങ്ങളെ മികച്ച രീതിയിൽ നിർവചിക്കുന്നത്?';

  @override
  String get uyeliginizAktif => 'നിങ്ങളുടെ അംഗത്വം സജീവമാണ്';

  @override
  String get cografiKonum => 'ഭൂമിശാസ്ത്രപരമായ സ്ഥാനം';

  @override
  String get kararNoktasi => 'തീരുമാന പോയിൻ്റ്';

  @override
  String get example1WeekEarly =>
      'ഉദാഹരണം: അധ്യായങ്ങളിലേക്കുള്ള 1 ആഴ്‌ച നേരത്തെയുള്ള ആക്‌സസ്, കഥാപാത്രത്തിന് പേരിടാനുള്ള അവകാശം...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'സന്ദേശമയയ്‌ക്കൽ ആരംഭിക്കുന്നതിനോ പുതിയ സംഭാഷണം തുറക്കുന്നതിനോ ഇടത് പാനൽ ഉപയോഗിക്കുക.';

  @override
  String get editorunVitrini => 'എഡിറ്റേഴ്‌സ് ഷോകേസ്';

  @override
  String get paylastiginBirSeyiBegendi => 'നിങ്ങൾ പങ്കിട്ട ചിലത് ഇഷ്ടപ്പെട്ടു';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'നിങ്ങൾക്ക് ഈ ഉപയോക്താവുമായി സംവദിക്കാൻ കഴിയില്ല.';

  @override
  String get str0Coin => '] ?? 0 നാണയം';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count ഉപയോക്താക്കൾ (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'സഹായത്തിനായി വിളിക്കുക';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'മാന്ത്രിക രാജ്യങ്ങളും ഡ്രാഗണുകളും ഐതിഹാസിക യാത്രകളും';

  @override
  String get bolumBitirmeOrani => 'വകുപ്പ് പൂർത്തിയാക്കൽ നിരക്ക്';

  @override
  String get yetersiz => 'അപര്യാപ്തമായ';

  @override
  String get alintiBegeni => 'ഉദ്ധരണി / ലൈക്ക്';

  @override
  String get sonAktiviteler => 'ഏറ്റവും പുതിയ പ്രവർത്തനങ്ങൾ';

  @override
  String get codexOrijinal => 'കോഡെക്സ് ഒറിജിനൽ';

  @override
  String get ingiltere => 'ഇംഗ്ലണ്ട്';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'പരിശോധിച്ചുറപ്പിച്ച രചയിതാവ് ബാഡ്ജ് നേടിക്കൊണ്ട് നിങ്ങളുടെ വിശ്വാസ്യത വർദ്ധിപ്പിക്കുക.';

  @override
  String get gunlukOkuma => 'ദൈനംദിന വായന';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'ആപ്പിലേക്ക് ഉപയോക്താക്കളെ ആകർഷിക്കാൻ ഇമോജികൾ ഉപയോഗിച്ച് ആകർഷകമായ അറിയിപ്പുകൾ അയയ്ക്കുക.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'വായനക്കാർക്ക് വോട്ടുചെയ്യാൻ കഴിയുന്ന വിഭാഗത്തിൻ്റെ അവസാനം ഒരു വോട്ടെടുപ്പ് ചേർക്കുക.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'ടെക്സ്റ്റ് എക്സ്ട്രാക്ഷൻ പിശക്: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'ഔട്ട്പുട്ട് പിശക്: $e';
  }

  @override
  String get yasDagilimi => '🎂 വയസ്സ് വിതരണം';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'വരുമാന നുറുങ്ങ്: നിങ്ങളുടെ പരിവർത്തന നിരക്ക് $conversionRate.toStringAsFixed(1)% ആണ്! ഓരോ എപ്പിസോഡിനും നാണയത്തിൻ്റെ വില: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'പ്രീമിയം സ്റ്റാറ്റസ് പരിശോധന പരാജയപ്പെട്ടു: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 ലിംഗ വിതരണം';

  @override
  String get birKullanici1 => 'ഒരു ഉപയോക്താവ്';

  @override
  String get henuzBirMesajlasmaGecmisi => 'ഇതുവരെ സന്ദേശമയയ്‌ക്കൽ ചരിത്രമില്ല.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM ലിസണർ പിശക്: $e';
  }

  @override
  String get normalBolumUcreti => 'സാധാരണ സെക്ഷൻ ഫീസ്';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'കഥ വിവരണം ഇതുവരെ ചേർത്തിട്ടില്ല.';

  @override
  String get sesNetlestirme => 'വോയ്സ് ക്ലാരിഫിക്കേഷൻ';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'കവർ ഇമേജ് തിരഞ്ഞെടുക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length ശേഖരത്തിലേക്ക് ചേർക്കുക';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name അയച്ചു!';
  }

  @override
  String get seviyeAtladin => 'നിങ്ങൾ മുകളിലേക്ക് ഉയർന്നു! 🎉';

  @override
  String get birGruptaHangiRolu =>
      'ഒരു ഗ്രൂപ്പിൽ നിങ്ങൾ എന്ത് പങ്ക് വഹിക്കുന്നു?';

  @override
  String get finansMagaza => 'ഫിനാൻസ് & സ്റ്റോർ';

  @override
  String get sagUstMenudekiCekmece1 =>
      'മുകളിൽ വലത് മെനുവിലെ ഡ്രോയർ മെനുവിൽ നിന്നുള്ള തീം ടോഗിൾ സ്വിച്ച് ഉപയോഗിച്ച് നിങ്ങൾക്ക് നൈറ്റ് മോഡും ഡേ മോഡും തമ്മിൽ മാറാം.';

  @override
  String get enCokTakipciliYazarlar => 'ഏറ്റവും കൂടുതൽ പിന്തുടരുന്ന എഴുത്തുകാർ';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(സന്ദർഭം)!.ഖണ്ഡിക $AppLocalizations! + 1 - $AppLocalizations.of(സന്ദർഭം)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'അവൻ തൻ്റെ ഭാഗം സമ്മാനിച്ചു!';

  @override
  String get firtinaHerSeyiYok =>
      'കൊടുങ്കാറ്റ് എല്ലാം തകർത്തു. നിങ്ങൾ ഇപ്പോൾ ഈ ദ്വീപിൻ്റെ പുതിയ ഭരണാധികാരിയാണ്...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'കോഡെക്സ് ആപ്പിൽ ഈ മികച്ച സംവേദനാത്മക സ്റ്റോറി വായിക്കുക: $storyTitle';
  }

  @override
  String get akisKayip => 'ഒഴുക്കും നഷ്ടവും';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'ട്രെൻഡ് ലഭ്യമാക്കൽ പിശക്: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'ജീവചരിത്രമൊന്നും ഇതുവരെ ചേർത്തിട്ടില്ല.';

  @override
  String get coinprice => 'നാണയവില';

  @override
  String get sonYildizGemisi => 'ദി ലാസ്റ്റ് സ്റ്റാർഷിപ്പ്';

  @override
  String get iyiBirBaslikVe =>
      'ഒരു നല്ല തലക്കെട്ടും സംഗ്രഹവും നിങ്ങളുടെ വായനക്കാരെ 60% കൂടുതൽ ആകർഷിക്കുന്നു. ഹ്രസ്വവും ആകർഷകവുമായ രീതിയിൽ എഴുതുക.';

  @override
  String get profileimg => 'പ്രൊഫൈൽImg';

  @override
  String get ozgurluk => 'സ്വാതന്ത്ര്യം';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'നിങ്ങൾ പോകുകയാണെങ്കിൽ, നിങ്ങളുടെ രജിസ്ട്രേഷൻ ഇല്ലാതാക്കപ്പെടും. നിങ്ങൾക്ക് ഉറപ്പാണോ?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'നിങ്ങളുടെ പ്രൊഫൈലിലും കമൻ്റുകളിലും പ്രത്യേക പ്രീമിയം ബാഡ്ജ് ദൃശ്യമാകും.';

  @override
  String get isvicre => 'സ്വിറ്റ്സർലൻഡ്';

  @override
  String bolumDocid(Object doc) {
    return 'വിഭാഗം $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'ഏറ്റവും കൂടുതൽ അഭിപ്രായപ്പെട്ടത്';

  @override
  String get kizilGezegendeYasaminIlk =>
      'ചുവന്ന ഗ്രഹത്തിലെ ജീവിതത്തിൻ്റെ ആദ്യ പടികൾ.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'ചാറ്റ് സൃഷ്ടിക്കുന്നതിൽ പിശക്: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'ഈ പ്രദേശത്തെക്കുറിച്ച് ഇതുവരെ വിശദമായ ചരിത്രമോ വിശദീകരണമോ ഇല്ല.';

  @override
  String get yukle => 'അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get efsaneOlarakHatirlananBir =>
      'ഒരു ഇതിഹാസമായി ഓർക്കുന്ന ഒരു നായകനുമായി';

  @override
  String get hataOlustu1 => 'പിശക് സംഭവിച്ചു:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'നിങ്ങൾക്ക് ആദ്യം മുതൽ ആരംഭിക്കാം അല്ലെങ്കിൽ ഞങ്ങളുടെ റെഡിമെയ്ഡ് ടെംപ്ലേറ്റ് ഉപയോഗിച്ച് നിമിഷങ്ങൾക്കുള്ളിൽ നിങ്ങളുടെ സ്റ്റോറി സജ്ജീകരിക്കാം.';

  @override
  String get girisYapKayitOl => 'ലോഗിൻ / സൈൻ അപ്പ് ചെയ്യുക';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'മുൻഭാഗത്ത് സന്ദേശം ലഭിച്ചു: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'റൂമിൻ്റെ പേര് മാറ്റുക';

  @override
  String get onemliBilgilendirme => '⚠️ പ്രധാന വിവരങ്ങൾ';

  @override
  String get isimsizDugum => 'ശീർഷകമില്ലാത്ത നോഡ്';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 മാസം മുമ്പ്';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'നിങ്ങളുടെ അക്കൗണ്ട് പാസ്‌വേഡ് സുരക്ഷിതമായി അപ്‌ഡേറ്റ് ചെയ്യുക.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'നിങ്ങൾക്ക് ഇതുവരെ വായനാ ചരിത്രമൊന്നുമില്ല.\\nഒരു കഥ വായിക്കാൻ തുടങ്ങൂ!';

  @override
  String bolumI11(Object i) {
    return 'വിഭാഗം $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'അപകടകരമായ ഉപേക്ഷിക്കൽ പോയിൻ്റ്';

  @override
  String get gizliGucSessizceHallederim =>
      'മറഞ്ഞിരിക്കുന്ന ശക്തി - ഞാൻ അത് നിശബ്ദമായി കൈകാര്യം ചെയ്യുന്നു';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'കണ്ണുതുറന്നപ്പോൾ അപരിചിതമായ ഒരു ദ്വീപിലാണ് നിങ്ങൾ കണ്ടെത്തിയത്. നിങ്ങളുടെ മുൻപിൽ രണ്ട് വഴികളുണ്ട്...';

  @override
  String hosGeldinUsername(String userName) {
    return 'സ്വാഗതം, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google ലോഗിൻ പിശക്: $e';
  }

  @override
  String get cikVeSil => 'പുറത്തുകടക്കുക, ഇല്ലാതാക്കുക';

  @override
  String get codexIkiAnaHikaye =>
      'കോഡെക്സ് രണ്ട് പ്രധാന സ്റ്റോറി ഫോർമാറ്റുകൾ വാഗ്ദാനം ചെയ്യുന്നു:\\n\\n• സാധാരണ കഥ: പരമ്പരാഗത പുസ്തക ശൈലിയിൽ അധ്യായങ്ങൾ എഴുതുന്നു.\\n• ചാറ്റ് സ്റ്റോറി: സന്ദേശമയയ്ക്കൽ ഫോർമാറ്റിൽ കഥപറച്ചിൽ (WhatsApp-ശൈലി ഡയലോഗ്).\\n\\nനിങ്ങൾക്ക് രണ്ട് ഫോർമാറ്റുകളിലും ചാപ്റ്ററുകൾ ചേർക്കാനും എഡിറ്റ് ചെയ്യാനും പ്രസിദ്ധീകരിക്കാനും കഴിയും.';

  @override
  String get codexPremiumMonthlySubscription =>
      'കോഡെക്‌സ് പ്രീമിയം പ്രതിമാസ സബ്‌സ്‌ക്രിപ്‌ഷൻ നൽകുന്നു:\\n\\n• പരസ്യരഹിത അനുഭവം\\n• എല്ലാ മാസവും 45 കോഡെക്‌സ് കോയിനുകൾ\\n• നിങ്ങളുടെ പ്രൊഫൈലിലെയും കമൻ്റുകളിലെയും എക്‌സ്‌ക്ലൂസീവ് പ്രീമിയം ബാഡ്‌ജ്\\n\\nസബ്‌സ്‌ക്രിപ്‌ഷൻ മാനേജ് ചെയ്യുന്നത് Google Play വഴിയാണ്.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X ഉപയോക്തൃനാമം';

  @override
  String get bolumSayisi => 'എപ്പിസോഡുകളുടെ എണ്ണം';

  @override
  String get kitaplikta => 'ലൈബ്രറിയിൽ';

  @override
  String get okurunYapabilecegi2Farkli =>
      'വായനക്കാരന് എടുക്കാൻ കഴിയുന്ന 2 വ്യത്യസ്ത തീരുമാനങ്ങൾ പട്ടികപ്പെടുത്തുക.';

  @override
  String get yazarOnaylariMaviTik => 'രചയിതാവിൻ്റെ അംഗീകാരം (ബ്ലൂ ടിക്ക്)';

  @override
  String get yayinlananHikaye => 'പ്രസിദ്ധീകരിച്ച കഥ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'ആപ്ലിക്കേഷൻ തുറക്കുന്ന ഉപയോക്താക്കൾക്ക് ഒരു പ്രത്യേക അറിയിപ്പ് കാണിക്കാൻ മുകളിൽ ക്ലിക്ക് ചെയ്യുക.';

  @override
  String get yayinlaniyor => 'പ്രസിദ്ധീകരിക്കുന്നു...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price നാണയം/മാസം';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'വ്യത്യസ്ത അക്കൗണ്ട് ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യുക/ലോഗ് ഔട്ട് ചെയ്യുക';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'പ്ലാറ്റ്‌ഫോമിലെ എല്ലാ ഉപയോക്താക്കൾക്കും ഒഴിവാക്കലുകളില്ലാതെ ഈ സന്ദേശം അയയ്‌ക്കും. ദയവായി ശ്രദ്ധാപൂർവ്വം ഉപയോഗിക്കുക.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'സമയം അതിക്രമിച്ചിരിക്കുന്നു. നമ്മൾ സത്യം കണ്ടെത്തുമോ?';

  @override
  String get yazarStudyosu1 => 'റൈറ്റർ സ്റ്റുഡിയോ';

  @override
  String get secki => 'തിരഞ്ഞെടുപ്പ്';

  @override
  String get danismanPlanYaparim =>
      'കൺസൾട്ടൻ്റ് - ഞാൻ പദ്ധതികൾ തയ്യാറാക്കുന്നു';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'പ്രപഞ്ചത്തിൻ്റെ അവസാന അറ്റത്ത് ഞാൻ നിൽക്കുമ്പോൾ, തിരിഞ്ഞുനോക്കാൻ ഒന്നുമില്ലായിരുന്നു. ഒരു കുശുകുശുപ്പവും തിളങ്ങുന്ന ഓർമ്മയും മാത്രം.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'വോയ്‌സ് മെമ്മോ അപ്‌ലോഡ് പിശക്: $e';
  }

  @override
  String get herTurluSoruVe => 'എന്തെങ്കിലും ചോദ്യങ്ങൾക്കും നിർദ്ദേശങ്ങൾക്കും';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'നിശബ്ദമായ മുറിയിൽ വായനക്കാരുമായി സമന്വയിപ്പിച്ച് നേരിയ മഴയും ലോഫി റിഥവും';

  @override
  String get profilCodex1 => '- പ്രൊഫൈൽ - കോഡെക്സ്';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'സംഗീത പ്ലേബാക്ക് പിശക്: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'അധ്യായത്തെക്കുറിച്ച് ഒരു അഭിപ്രായം എഴുതാൻ റീഡിംഗ് സ്‌ക്രീനിൻ്റെ ചുവടെയുള്ള കമൻ്റ് ഐക്കണിൽ ടാപ്പ് ചെയ്യുക. ആ പ്രത്യേക വിഭാഗത്തിൽ നേരിട്ട് ഒരു ഇൻലൈൻ അഭിപ്രായം രേഖപ്പെടുത്താൻ നിങ്ങൾക്ക് ഒരു ഖണ്ഡിക തിരഞ്ഞെടുക്കാനും കഴിയും.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'ഇന്നലെ $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 ഐ റെസ്റ്റ് (ബ്ലൂ ലൈറ്റ് ഫിൽട്ടർ)';

  @override
  String get podcastTarzi => 'പോഡ്കാസ്റ്റ് ശൈലി';

  @override
  String get tumHikayeler => 'എല്ലാ കഥകളും';

  @override
  String get baslangic => 'ആരംഭിക്കുക';

  @override
  String get kararAnketiEkle => 'തീരുമാന സർവേ ചേർക്കുക';

  @override
  String get buttonInTheBottom =>
      'ഒരു പുതിയ സ്റ്റോറി സൃഷ്‌ടിക്കുന്നതിന് ചുവടെയുള്ള മെനുവിലെ ബട്ടൺ. ഒരു ശീർഷകം, കവർ ചിത്രം, വിഭാഗം, ടാഗുകൾ, പ്രതീക വിവരങ്ങൾ എന്നിവ ചേർക്കുക. എന്നിട്ട് അവയ്ക്കിടയിൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get dileGoreBildirimGonder => 'ഭാഷയിൽ അറിയിപ്പ് അയയ്ക്കുക';

  @override
  String get anaSayfadaVeyaKesfet =>
      'ഹോം പേജിലോ എക്സ്പ്ലോർ വിഭാഗത്തിലോ ഒരു സ്റ്റോറി ക്ലിക്ക് ചെയ്യുക. കഥയുടെ വിശദാംശ പേജിൽ';

  @override
  String get oGeceSokakLambalari2 =>
      'അന്നു രാത്രി തെരുവുവിളക്കുകൾ അണഞ്ഞില്ല. പക്ഷെ ഇരുട്ടിന് എന്നത്തേക്കാളും മൂർച്ചയുണ്ടായിരുന്നു...';

  @override
  String get interaktif => 'സംവേദനാത്മക';

  @override
  String get codexYazari => 'കോഡെക്സ് രചയിതാവ്';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: സ്വൈപ്പുകൾ വായിക്കുന്നതിൽ പിശക് (നിയമങ്ങൾ പരിശോധിക്കുക): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'ഈ രചയിതാവിനെ സബ്‌സ്‌ക്രൈബ് ചെയ്യുന്നതിലൂടെ, നിങ്ങൾക്ക് എക്‌സ്‌ക്ലൂസീവ് എപ്പിസോഡുകൾ, പിന്നാമ്പുറ ഉള്ളടക്കം, രചയിതാവിൻ്റെ കമ്മ്യൂണിറ്റി പ്രത്യേകാവകാശങ്ങൾ എന്നിവയിലേക്ക് ആക്‌സസ് ലഭിക്കും.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss മുമ്പ്';
  }

  @override
  String get comez => 'തുടക്കക്കാരൻ';

  @override
  String get introduceTuCorreoPara =>
      'tu correo para recibir un enlace de restablecimiento അവതരിപ്പിക്കുക.';

  @override
  String get dileGoreBildirim => 'ഭാഷ അനുസരിച്ചുള്ള അറിയിപ്പ്';

  @override
  String get topluAlimdaBolumUcreti => 'ബൾക്ക് പർച്ചേസിനുള്ള സെക്ഷൻ ഫീസ്';

  @override
  String get fotograf => 'ഫോട്ടോ';

  @override
  String get donusumOrani => 'പരിവർത്തന നിരക്ക്';

  @override
  String get kategoriSecin => 'വിഭാഗം തിരഞ്ഞെടുക്കുക';

  @override
  String get netGelirYazaraKalan => 'അറ്റവരുമാനം (ബാക്കിയുള്ളത് രചയിതാവിന്)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'ഓഡിയോ വിവരണമുള്ള അധ്യായങ്ങളിൽ, ഒരു പ്രീമിയം ഓഡിയോ പ്ലെയർ തുറക്കുന്നു. കരോക്കെ ശൈലിയിലുള്ള ടെക്‌സ്‌റ്റ് ട്രാക്കിംഗ്, ഇക്വലൈസർ, ബുക്ക്‌മാർക്കിംഗ്, സ്പീഡ് കൺട്രോൾ, സ്ലീപ്പ് ടൈമർ, ഡൗൺലോഡുകൾ തുടങ്ങിയ സവിശേഷതകൾ ഇത് വാഗ്ദാനം ചെയ്യുന്നു.';

  @override
  String get geceOkumalari => 'രാത്രി വായനകൾ';

  @override
  String get ahmetYilmaz => 'അഹ്മത് യിൽമാസ്';

  @override
  String get anExclusiveBadgeAppears =>
      'നിങ്ങളുടെ പ്രൊഫൈലിലും അഭിപ്രായങ്ങളിലും ഒരു പ്രത്യേക ബാഡ്ജ് ദൃശ്യമാകുന്നു.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'ഈ കഥ സൗജന്യമാണ്. നാണയങ്ങൾ സമ്പാദിക്കാൻ ആരംഭിക്കുന്നതിന് ക്രമീകരണങ്ങളിൽ വിലനിർണ്ണയ ഓപ്ഷനുകൾ മാറ്റുക.';

  @override
  String get kullaniciDuzeltildi => '] ഉപയോക്താവ് തിരുത്തി.';

  @override
  String get buradaHerSeyGorundugunden =>
      'ഇവിടെ എല്ലാം തോന്നുന്നതിനേക്കാൾ വളരെ വ്യത്യസ്തമാണ് ...';

  @override
  String get genelBakis => 'അവലോകനം';

  @override
  String countKisi(int count) {
    return '$count ആളുകൾ';
  }

  @override
  String hataE1(Object e) {
    return 'പിശക്: $e';
  }

  @override
  String get secenekB => 'ഓപ്ഷൻ ബി';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:പറഞ്ഞു|അവൻ ചോദിച്ചു|ആക്രോശിച്ചു|ആശൂഷിച്ചു|പറഞ്ഞു)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] കോഡെക്സ് കോയിൻ';

  @override
  String get codexCoinsAreThe =>
      'ആപ്പിലെ വെർച്വൽ കറൻസിയാണ് കോഡെക്സ് നാണയങ്ങൾ. നിങ്ങൾക്ക് അവ ഇനിപ്പറയുന്ന രീതിയിൽ സമ്പാദിക്കാം:\\n\\n• പ്രതിദിന ലോഗിൻ\\n• സ്റ്റോറികൾ വായിക്കൽ\\n• വിടുന്നു\\n• നേട്ടങ്ങളുടെ ബാഡ്ജുകൾ നേടുന്നു\\n• ലീഡർബോർഡിൽ ഉയർന്ന റാങ്ക്\\n\\nനിങ്ങൾക്ക് Google Play വഴി കോയിൻ സ്റ്റോറിൽ നിന്ന് നാണയങ്ങൾ വാങ്ങാനും കഴിയും.';

  @override
  String get yonetDuzenle => 'നിയന്ത്രിക്കുക & എഡിറ്റ് ചെയ്യുക';

  @override
  String get sonSoruSeninHikyen =>
      'അവസാന ചോദ്യം: നിങ്ങളുടെ കഥ എങ്ങനെ അവസാനിക്കണം?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'ബട്ടൺ അമർത്തി നിങ്ങൾക്ക് വായന ആരംഭിക്കാം. റീഡിംഗ് സ്ക്രീനിൽ നിങ്ങൾക്ക് ടെക്സ്റ്റ് സൈസ്, ഫോണ്ട്, ലൈൻ സ്പേസിംഗ്, റീഡിംഗ് തീം (ലൈറ്റ്, ഡാർക്ക്, സെപിയ, പേപ്പർ) എന്നിവ മാറ്റാൻ കഴിയും.';

  @override
  String get tamamlandi1 => 'പൂർത്തിയാക്കി';

  @override
  String get takipciler => 'അനുയായികൾ';

  @override
  String get dugum => 'നോഡ്';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'നിങ്ങളുടെ സ്വന്തം കഥ എഴുതാനും സമൂഹവുമായി ചർച്ച ചെയ്യാനും മറ്റും ഞങ്ങളോടൊപ്പം ചേരുക.';

  @override
  String get premiumEserinizBulunmuyor => 'നിങ്ങൾക്ക് പ്രീമിയം വർക്ക് ഇല്ല';

  @override
  String get huzun => '#ദുഃഖം';

  @override
  String get buyukSavaslarVeZaferler => 'വലിയ യുദ്ധങ്ങളും വിജയങ്ങളും';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ഡയഗ്നോസ്റ്റിക്] ProfileCheckWrapper -> Returning CompleteProfileScreen';

  @override
  String get takipEt => 'പിന്തുടരുക';

  @override
  String get noPremiumStoriesYet => 'ഇതുവരെ പ്രീമിയം സ്റ്റോറികളൊന്നുമില്ല';

  @override
  String get turkceTr => 'ടർക്കിഷ് (TR)';

  @override
  String get islemler => 'ഇടപാടുകൾ';

  @override
  String get dengeliOkuma => 'സമതുലിതമായ വായന';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'ഭൂതകാലത്തിൻ്റെ നിഴലുകൾ നമ്മെ പിന്തുടരുന്നു...';

  @override
  String get ortKalmaSuresi => 'ശരാശരി താമസത്തിൻ്റെ ദൈർഘ്യം';

  @override
  String get kufur1 => 'ആണയിടൽ1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'വിഭാഗം: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'ഈ രചയിതാവിനെ പിന്തുണച്ചുകൊണ്ട് മികച്ച കഥകൾ നിർമ്മിക്കാനും പുതിയ ലോകം സൃഷ്ടിക്കാനും സഹായിക്കൂ! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'നിങ്ങളുടെ പ്രസിദ്ധീകരിച്ച ഒരു സ്റ്റോറിയിലേക്ക് നിങ്ങളുടേത് ലിങ്ക് ചെയ്യുക.';

  @override
  String get aktifKullanicilarGorecek => 'സജീവം (ഉപയോക്താക്കൾ കാണും)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return 'ഈ വിഭാഗത്തിൽ $activeReaders വായിക്കുന്നു';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - കണ്ടെത്തുക - കോഡെക്സ്';
  }

  @override
  String get butonunaTiklayin => 'ബട്ടൺ ക്ലിക്ക് ചെയ്യുക.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'എനിക്ക് നിന്നോട് ഒരു വലിയ രഹസ്യം പറയാനുണ്ട്... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount ആളുകൾ നിലവിൽ നിങ്ങളോടൊപ്പം ഈ സ്റ്റോറി വായിക്കുന്നു';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - ചർച്ചകൾ - കോഡെക്സ്';
  }

  @override
  String get channelNameOnProfile => 'പ്രൊഫൈലിലെ ചാനലിൻ്റെ പേര്';

  @override
  String initialMessageHatasiE(Object e) {
    return 'പ്രാരംഭ സന്ദേശ പിശക്: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ദിവസത്തിലെ സജീവ വായനാ സമയം';

  @override
  String get profilimCodex => 'എൻ്റെ പ്രൊഫൈൽ - കോഡെക്സ്';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'ക്ലിക്ക് ചെയ്യുന്നതിലൂടെ, നിങ്ങൾ വായിച്ച എല്ലാ സ്റ്റോറികളും അവസാനത്തെ എപ്പിസോഡും നിങ്ങളുടെ വായനാ സമയവും കാണാൻ കഴിയും.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ഡയഗ്നോസ്റ്റിക്] ProfileCheckWrapper -> MainScreen മടങ്ങുന്നു!';

  @override
  String get bunuOkuyanlarSunuDa => 'ഇത് വായിക്കുന്നവർ ഇതും വായിക്കുക';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'ഉപയോക്താക്കൾ അപ്ലിക്കേഷനോ വെബ്‌സൈറ്റോ തുറക്കുമ്പോൾ ദൃശ്യമാകുന്ന അറിയിപ്പുകൾ നിയന്ത്രിക്കുക, അവരുടെ ദൈർഘ്യം, ഇവിടെ കാണുക/ക്ലിക്ക് നിരക്കുകൾ.';

  @override
  String get banaGercektenGuveniyorMusun =>
      'നിനക്ക് എന്നെ ശരിക്കും വിശ്വാസമുണ്ടോ?';

  @override
  String get yazaski => 'സമ്മർ ലവ്';

  @override
  String get kagit1 => 'പേപ്പർ';

  @override
  String get chaptersWithAudioNarration =>
      'ഓഡിയോ ആഖ്യാനത്തോടുകൂടിയ ചാപ്റ്ററുകൾ കരോക്കെ-സ്റ്റൈൽ ടെക്സ്റ്റ് ട്രാക്കിംഗ്, ഇക്വലൈസർ, ബുക്ക്മാർക്കിംഗ്, സ്പീഡ് കൺട്രോൾ, സ്ലീപ്പ് ടൈമർ, ഡൗൺലോഡ് ഓപ്ഷനുകൾ എന്നിവ ഉൾക്കൊള്ളുന്ന ഒരു പ്രീമിയം ഓഡിയോ പ്ലെയർ തുറക്കുന്നു.';

  @override
  String get isimsizEser => 'പേരില്ലാത്ത വർക്ക്';

  @override
  String get henuzHikayeBulunamadi => 'ഇതുവരെ കഥകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - പര്യവേക്ഷണം - കോഡെക്സ്';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'കണ്ണടച്ചാൽ കേൾക്കുന്ന ശബ്ദം യഥാർത്ഥത്തിൽ ഭൂതകാലത്തിൻ്റെ നിശബ്ദമായ അലർച്ചയാണ്.';

  @override
  String get kullaniciYok => 'ഉപയോക്താക്കളില്ല!';

  @override
  String get str1824Yas => '18 - 24 വയസ്സ്';

  @override
  String get yorumOrani => 'കമൻ്റ് നിരക്ക്';

  @override
  String get isimsizKitap => 'പേരില്ലാത്ത പുസ്തകം';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'വെറും_ഓഡിയോയിൽ നിന്നാണ് സംഗീതം ആരംഭിച്ചത്.';

  @override
  String get terkNoktasi => '🔴 ഉപേക്ഷിക്കൽ പോയിൻ്റ്';

  @override
  String get italya => 'ഇറ്റലി';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount നാണയങ്ങൾ';
  }

  @override
  String get sistemYapilandirma => 'സിസ്റ്റവും കോൺഫിഗറേഷനും';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inമിനിറ്റുകൾ മുമ്പ്';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'നിങ്ങളുടെ ഒഴിവുസമയങ്ങളിൽ നിങ്ങൾ എന്താണ് ചെയ്യുന്നത്?';

  @override
  String get ara => 'തിരയുക...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours മണിക്കൂർ മുമ്പ്';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned നാണയങ്ങൾ';
  }

  @override
  String get acilisPopupDuyurulari => 'പോപ്പ്-അപ്പ് പ്രഖ്യാപനങ്ങൾ തുറക്കുന്നു';

  @override
  String get zorBirKararVermek =>
      'നിങ്ങൾ ബുദ്ധിമുട്ടുള്ള ഒരു തീരുമാനം എടുക്കണം. നിങ്ങൾ എന്ത് ചെയ്താലും?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] നിങ്ങൾ പങ്കിട്ട ചിലത് ഇഷ്ടപ്പെട്ടു.';

  @override
  String get profilepicurl => 'പ്രൊഫൈൽPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'അവൻ കോട്ടയിലെ രഹസ്യ വാതിൽ തുറക്കട്ടെ';

  @override
  String get sistemMesaji => 'സിസ്റ്റം സന്ദേശം';

  @override
  String get codex => 'കോഡക്സ് ✨';

  @override
  String get hedefDil => 'ലക്ഷ്യ ഭാഷ';

  @override
  String get ozet => 'സംഗ്രഹം';

  @override
  String get satislar => 'വിൽപ്പന';

  @override
  String get odemeler => 'പേയ്മെൻ്റുകൾ';

  @override
  String get magaza => 'സ്റ്റോർ';

  @override
  String get belirtmekIstemiyorum => 'പറയാതിരിക്കാനാണ് മുൻഗണന';

  @override
  String get sohbetEt => 'ചാറ്റ്';

  @override
  String get begeni => 'ഇഷ്ടപ്പെടുക';

  @override
  String get yeniYanit => 'പുതിയ മറുപടി';

  @override
  String get konumIzniReddedildi => 'ലൊക്കേഷൻ അനുമതി നിഷേധിച്ചു';

  @override
  String get harikaBirHikayeYaz => 'ഒരു വലിയ കഥ എഴുതൂ!';

  @override
  String get paylas => 'പങ്കിടുക';

  @override
  String get yolunSonuBelirsiz => 'പാതയുടെ അവസാനം അനിശ്ചിതത്വത്തിലാണ്...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'സമ്പാദ്യം, വാങ്ങൽ, ഉത്തരവാദിത്തങ്ങൾ';

  @override
  String get codexWrapped1 => 'കോഡെക്സ് പൊതിഞ്ഞു';

  @override
  String get memberAddedSuccessfully => 'അംഗം ചേർത്തു!';

  @override
  String get addMember => 'അംഗത്തെ ചേർക്കുക';

  @override
  String get searchByUsername => 'ഉപയോക്തൃനാമം ഉപയോഗിച്ച് തിരയുക...';

  @override
  String get shareChannel => 'ചാനൽ പങ്കിടുക';

  @override
  String get addMembers1 => 'അംഗങ്ങളെ ചേർക്കുക';

  @override
  String get editChannel1 => 'ചാനൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get deleteChannel => 'ചാനൽ ഇല്ലാതാക്കുക';

  @override
  String get thisActionCannotBeUndone => 'ഈ പ്രവർത്തനം പഴയപടിയാക്കാനാകില്ല';

  @override
  String get deleteChannel1 => 'ചാനൽ ഇല്ലാതാക്കണോ?';

  @override
  String get leaveChannel => 'ചാനൽ വിടുക';

  @override
  String get youWillNoLongerReceiveMessages =>
      'നിങ്ങൾക്ക് ഇനി സന്ദേശങ്ങൾ ലഭിക്കില്ല';

  @override
  String get leaveChannel1 => 'ചാനൽ വിടണോ?';

  @override
  String get inviteOthersToJoin => 'ചേരാൻ മറ്റുള്ളവരെ ക്ഷണിക്കുക';

  @override
  String get channelId => 'ചാനൽ ഐഡി';

  @override
  String get channelIdCopiedToClipboard =>
      'ചാനൽ ഐഡി ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി';

  @override
  String get channelOwner => 'ചാനൽ ഉടമ';

  @override
  String get roomManagement => 'റൂം മാനേജ്മെൻ്റ്';

  @override
  String get changePassword1 => 'പാസ്‌വേഡ് മാറ്റുക';

  @override
  String get detayPaneli => 'വിശദാംശ പാനൽ';

  @override
  String get dilLanguage => 'ഭാഷ';

  @override
  String get hedefDil1 => 'ഹെഡെഫ് ദിൽ:';

  @override
  String get sistemiOnar => 'റിപ്പയർ സിസ്റ്റം';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'വായനക്കാരെ ആകർഷിക്കാൻ ശ്രദ്ധേയമായ ഒരു വാക്യമോ ഉദ്ധരണിയോ എഴുതുക.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'നിങ്ങൾക്ക് ഒരു ചെറിയ സബ്ടൈറ്റിലോ സന്ദർഭമോ ചേർക്കാം.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'ഒരു ഇഷ്‌ടാനുസൃത പശ്ചാത്തല ഫോട്ടോ അപ്‌ലോഡ് ചെയ്യുക അല്ലെങ്കിൽ വർണ്ണ ഗ്രേഡിയൻ്റുകൾ ഇഷ്ടാനുസൃതമാക്കുക.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'നിങ്ങളുടെ കഥയ്ക്ക് ശ്രദ്ധേയമായ ഒരു പേര് നൽകുക';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'ഈ കഥയുടെ പകർപ്പവകാശം എനിക്കുണ്ട്.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'ഈ സ്റ്റോറിയിൽ മുതിർന്നവർക്കുള്ള ഉള്ളടക്കം അടങ്ങിയിരിക്കുന്നു.';

  @override
  String get codexOriginals1 => 'കോഡെക്സ് ഒറിജിനലുകൾ';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'സമൂഹം ഏറ്റവും കൂടുതൽ വായിക്കുകയും ചർച്ച ചെയ്യുകയും ചെയ്ത കഥകൾ';

  @override
  String get enCokOkunan10Hikaye => 'ഏറ്റവും കൂടുതൽ വായിക്കപ്പെട്ട 10 വാർത്തകൾ';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'മാജിക്, സാഹസികത, സ്കൂൾ, ആഴത്തിലുള്ള പ്രപഞ്ചങ്ങൾ';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'ഉയർന്ന റേറ്റിംഗ് ഉള്ള, മറഞ്ഞിരിക്കുന്ന രത്നങ്ങൾ കണ്ടെത്താനായി കാത്തിരിക്കുന്നു';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'നിങ്ങളുടെ അക്കൗണ്ട് സുരക്ഷയും ഉപയോക്തൃ മുൻഗണനകളും നിയന്ത്രിക്കുക.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'നിങ്ങളുടെ സൃഷ്ടികളിൽ നിന്ന് സമ്പാദിക്കുക, നിങ്ങളുടെ രചയിതാവിൻ്റെ സ്റ്റാറ്റസ് അപ്‌ഗ്രേഡ് ചെയ്യുക, ഇവൻ്റുകളിൽ ചേരുക.';

  @override
  String get toplulukEtkinlikler => 'കമ്മ്യൂണിറ്റി & ഇവൻ്റുകൾ';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'പ്ലാറ്റ്ഫോം നിയമങ്ങൾ, ഉപയോഗ നിബന്ധനകൾ, സ്വകാര്യതാ നയങ്ങൾ.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'സിസ്റ്റം മാനേജ്മെൻ്റ്, മോഡറേഷൻ, ഫിനാൻസ്, ഷോകേസ് ടൂളുകൾ എന്നിവ ആക്സസ് ചെയ്യുക.';

  @override
  String get kutuphane => 'ലൈബ്രറി';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'ഒരു നോവൽ അല്ലെങ്കിൽ കഥ ഫിക്ഷൻ സൃഷ്ടിക്കുക';

  @override
  String get bolumHediyesi => '🎁 ബോലം ഹെഡിയേസി!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'ഈ ചാനൽ ഇൻ-ആപ്പ് അലേർട്ടുകൾക്കുള്ളതാണ്.';

  @override
  String get codexPremium1 => 'കോഡെക്സ് പ്രീമിയം';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'ഉപകരണ ഭാഷയെ അടിസ്ഥാനമാക്കി ഇമോജി അറിയിപ്പുകൾ അയയ്ക്കുന്നു.';

  @override
  String get addPeopleToRoom => 'റൂമിലേക്ക് ആളുകളെ ചേർക്കുക';

  @override
  String get searchMembers1 => 'അംഗങ്ങളെ തിരയുക';

  @override
  String get noAccessibleMembersFound =>
      'ആക്സസ് ചെയ്യാവുന്ന അംഗങ്ങളെ കണ്ടെത്തിയില്ല.';

  @override
  String get roomName => 'മുറിയുടെ പേര്';

  @override
  String get categoryName => 'വിഭാഗത്തിൻ്റെ പേര്';

  @override
  String get voiceRoomFree => 'വോയിസ് റൂം (സൗജന്യമായി)';

  @override
  String get imageUrlOptional => 'ചിത്ര URL (ഓപ്ഷണൽ)';

  @override
  String get perdePitch => 'പിച്ച്';

  @override
  String get syncStats => 'സ്ഥിതിവിവരക്കണക്കുകൾ സമന്വയിപ്പിക്കുക';

  @override
  String get shareToChannel => 'ചാനലിൽ പങ്കിടുക';

  @override
  String commentCountYorum(int count) {
    return '$count അഭിപ്രായങ്ങൾ';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories സ്റ്റോറികൾ • $stories പിന്തുടരുന്നവർ';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — കോഡെക്സ് ഉപയോഗിച്ച് സൃഷ്ടിച്ചത്';
  }

  @override
  String priceCoinAy(String price) {
    return '$price നാണയങ്ങൾ/മാസം';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes മിനിറ്റ്';
  }

  @override
  String wordCountKelime(int count) {
    return '$count വാക്കുകൾ';
  }

  @override
  String durumStatus(String status) {
    return 'സ്റ്റാറ്റസ്: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'ലോഗോ വലുപ്പം: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'തീയതി: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'ഒരു ടാഗ് ടൈപ്പ് ചെയ്ത് എൻ്റർ അമർത്തുക';

  @override
  String get karakterAdiYazipEnterBasin =>
      'ഒരു പ്രതീക നാമം ടൈപ്പ് ചെയ്ത് എൻ്റർ അമർത്തുക';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'നിങ്ങൾക്ക് കോഡക്സിൽ മാത്രം വായിക്കാനാകുന്ന എക്സ്ക്ലൂസീവ് സീരീസ്';

  @override
  String codexWrappedYear(String year) {
    return 'കോഡെക്സ് പൊതിഞ്ഞത് $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 കോഡെക്സ് പൊതിഞ്ഞ $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'മാർക്കർ $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'ഞാൻ $name ആണ്! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ സിസ്റ്റം റിപ്പയർ ചെയ്തു: $result';
  }

  @override
  String get varsayilan => 'ഡിഫോൾട്ട്';

  @override
  String get ornBolum4tenDiyalog =>
      'ഉദാ., നാലാം അദ്ധ്യായത്തിൽ നിന്നുള്ള അവിസ്മരണീയമായ ഒരു ഡയലോഗ്...';

  @override
  String get profilFotografiSubtitle =>
      'നിങ്ങളുടെ സ്റ്റോറികളിലും കമൻ്റുകളിലും ദൃശ്യമാകുന്ന വൃത്താകൃതിയിലുള്ള അവതാർ.';

  @override
  String get kapakFotografiSubtitle =>
      'നിങ്ങളുടെ പ്രൊഫൈലിൻ്റെ മുകളിൽ ദൃശ്യമാകാൻ വിശാലമായ ദൃശ്യം. ശുപാർശ ചെയ്യുന്നത്: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName നിങ്ങൾക്ക് \"$senderName\" എന്ന അധ്യായം സമ്മാനിച്ചു!';
  }

  @override
  String get birOkur => 'ഒരു വായനക്കാരൻ';

  @override
  String get codysStudyo => 'കോഡി സ്റ്റുഡിയോ';

  @override
  String get yeniCodysTeaserOlustur => 'പുതിയ കോഡിയുടെ ടീസർ സൃഷ്‌ടിക്കുക';

  @override
  String get codysYayinla => 'കോഡി പ്രസിദ്ധീകരിക്കുക';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'എക്സ്പ്ലോറിൽ കോഡിയുടെ ടീസർ പ്രസിദ്ധീകരിക്കുക';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. സ്റ്റോറി കണക്ഷൻ (ഓപ്ഷണൽ)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'നിങ്ങളുടെ പ്രസിദ്ധീകരിച്ച സ്‌റ്റോറികളിലൊന്നിലേക്ക് നിങ്ങളുടെ കോഡിയുടെ ടീസർ ലിങ്ക് ചെയ്യുക.';

  @override
  String get alintiTeaserMetni => '2. ഉദ്ധരണി & ടീസർ വാചകം';

  @override
  String get yazarNotuAciklama => '3. രചയിതാവിൻ്റെ കുറിപ്പ് / വിവരണം (ഓപ്ഷണൽ)';

  @override
  String get gorselDegradeTasarimi => '4. വിഷ്വൽ & ഗ്രേഡിയൻ്റ് ഡിസൈൻ';

  @override
  String get bagimsizCodys => 'സ്വതന്ത്ര കോഡിയുടെ';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'നിങ്ങൾക്ക് പ്രസിദ്ധീകരിച്ച വാർത്തകളൊന്നുമില്ല. നിങ്ങൾക്ക് സ്വതന്ത്രമായി കോഡി പ്രസിദ്ധീകരിക്കാനും കഴിയും.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'ഒരു കോഡി പങ്കിടാൻ നിങ്ങൾ ലോഗിൻ ചെയ്യണം.';

  @override
  String get codysBasariylaYayinlandi => 'കോഡി വിജയകരമായി പ്രസിദ്ധീകരിച്ചു! 🎉';

  @override
  String get codysOlusturCodex => 'കോഡി - കോഡെക്സ് സൃഷ്ടിക്കുക';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return '\"$title\" നോഡ് ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" ഇല്ലാതാക്കി.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'കോഡെക്സ് ആപ്പിൽ ഈ അത്ഭുതകരമായ സംവേദനാത്മക സ്റ്റോറി വായിക്കുക: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'വായനക്കാരെ ആകർഷിക്കാൻ ഒരു ചെറിയ വിവരണം എഴുതുക. ഇതാണ് നിങ്ങളുടെ കഥയുടെ ഷോകേസ് ടെക്‌സ്‌റ്റ്...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'പാസ്‌വേഡ് സൃഷ്‌ടിക്കാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String get buradanBaslaUst => '1. ഇവിടെ ആരംഭിക്കുക';

  @override
  String get hikayeSonuUst => 'കഥ അവസാനം';

  @override
  String get kararNoktasiUst => 'തീരുമാന പോയിൻ്റ്';

  @override
  String get son => 'അവസാനം';

  @override
  String get eksik => 'കാണുന്നില്ല';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'വിഭാഗം *';

  @override
  String get dilZorunlu => 'ഭാഷ *';

  @override
  String get hedefKitle => 'ടാർഗെറ്റ് പ്രേക്ഷകർ';

  @override
  String get kapakResmiUst => 'കവർ ചിത്രം';

  @override
  String get orijinal => 'ഒറിജിനൽ';

  @override
  String get isimsizHikaye => 'പേരിടാത്ത കഥ';

  @override
  String get azOnce => 'ഇപ്പോൾ തന്നെ';

  @override
  String get begen => 'ഇഷ്ടപ്പെടുക';

  @override
  String get yorum => 'അഭിപ്രായം';

  @override
  String get hediye => 'സമ്മാനം';

  @override
  String get geri => 'തിരികെ';

  @override
  String get yetiskin => 'പക്വത';

  @override
  String get karakterler => 'കഥാപാത്രങ്ങൾ';

  @override
  String get evet => 'അതെ';

  @override
  String get hayir => 'ഇല്ല';

  @override
  String get genel => 'ജനറൽ';

  @override
  String get detaylar => 'വിശദാംശങ്ങൾ';

  @override
  String get ayarlar => 'ക്രമീകരണങ്ങൾ';

  @override
  String get yeniHikayeOlustur => 'പുതിയ സ്റ്റോറി സൃഷ്ടിക്കുക';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'നിങ്ങളുടെ കഥയുടെ അടിസ്ഥാന വിവരങ്ങൾ നിർവചിക്കുക';

  @override
  String get anonim => 'അജ്ഞാതൻ';

  @override
  String get bolumlerUpper => 'അധ്യായങ്ങൾ';

  @override
  String get yazarUpper => 'രചയിതാവ്';

  @override
  String get yorumlarUpper => 'അഭിപ്രായങ്ങൾ';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'ഇൻ്ററാക്ടീവ്';

  @override
  String get goruntulenmeStat => 'കാഴ്ചകൾ';

  @override
  String get begeniStat => 'ഇഷ്ടപ്പെടുന്നു';

  @override
  String get yorumStat => 'അഭിപ്രായങ്ങൾ';

  @override
  String get kelimeStat => 'വാക്കുകൾ';

  @override
  String get okumaStat => 'വായന സമയം';

  @override
  String get yayinTarihiLabel => 'പ്രസിദ്ധീകരിച്ച തീയതി';

  @override
  String get durumLabel => 'നില';

  @override
  String get dilLabel => 'ഭാഷ';

  @override
  String get telifLabel => 'പകർപ്പവകാശം';

  @override
  String get hedefKitleLabel => 'ടാർഗെറ്റ് പ്രേക്ഷകർ';

  @override
  String get kelimeSuffix => 'വാക്കുകൾ';

  @override
  String get dakikaSuffix => 'മിനിറ്റ്';

  @override
  String get saatSuffix => 'എച്ച്';

  @override
  String bolumParam(Object number) {
    return 'അധ്യായം $number';
  }

  @override
  String get badgeOriginal => 'ഒറിജിനൽ';

  @override
  String get readsCountSuffix => 'വായിക്കുന്നു';

  @override
  String get likesCountSuffix => 'ഇഷ്ടപ്പെടുന്നു';

  @override
  String get collectionNightReadsTitle => 'രാത്രി വായനകൾ';

  @override
  String get collectionNightReadsSubtitle =>
      'ഉറങ്ങുന്നതിന് മുമ്പുള്ള ഇമ്മേഴ്‌സീവ് മിസ്റ്ററി & ത്രില്ലർ കഥകൾ';

  @override
  String get collectionEpicWorldsTitle => 'ഇതിഹാസ ലോകങ്ങൾ';

  @override
  String get collectionEpicWorldsSubtitle =>
      'മാന്ത്രിക രാജ്യങ്ങൾ, ഡ്രാഗണുകൾ, ഐതിഹാസിക യാത്രകൾ';

  @override
  String get collectionHeartbeatTitle => 'ഹൃദയമിടിപ്പ്';

  @override
  String get collectionHeartbeatSubtitle =>
      'വികാരാധീനമായ പ്രണയങ്ങൾ, മറക്കാനാവാത്ത കണ്ടുമുട്ടലുകൾ, തീവ്രമായ വികാരങ്ങൾ';

  @override
  String get tagTrailers => '🎬 ട്രെയിലറുകൾ';

  @override
  String get tagAudio => '🎙️ ഓഡിയോ';

  @override
  String get tagNewDiscoveries => '✨ പുതിയ കണ്ടെത്തലുകൾ';

  @override
  String get startCodysFeed => 'കോഡിയുടെ ഫീഡ് ആരംഭിക്കുക';

  @override
  String get firstChapter => 'അധ്യായം 1';

  @override
  String get untitledBook => 'പേരില്ലാത്ത പുസ്തകം';

  @override
  String get tagGlobal => 'ആഗോള';

  @override
  String get enYeni => 'ഏറ്റവും പുതിയത്';

  @override
  String get sonuc => 'ഫലങ്ങൾ';

  @override
  String get aboutUs => 'ഞങ്ങളെ കുറിച്ച്';

  @override
  String get rules => 'കമ്മ്യൂണിറ്റി നിയമങ്ങൾ';

  @override
  String get contact => 'ബന്ധപ്പെടുക & പിന്തുണ';

  @override
  String get legalNotice => 'നിയമപരമായ അറിയിപ്പ്';

  @override
  String get aboutUsTitle => 'കോഡെക്സിനെ കുറിച്ച്';

  @override
  String get aboutUsContent =>
      'കോഡെക്‌സിലേക്ക് സ്വാഗതം - ഡിജിറ്റൽ കഥപറച്ചിലിൻ്റെ ഭാവി\n\n1. നമ്മൾ ആരാണ്\nലോകമെമ്പാടുമുള്ള വായനക്കാർക്കും രചയിതാക്കൾക്കുമായി രൂപകൽപ്പന ചെയ്‌തിരിക്കുന്ന അടുത്ത തലമുറ സംവേദനാത്മക സ്റ്റോറി റീഡിംഗ്, ക്രിയേറ്റീവ് റൈറ്റിംഗ് പ്ലാറ്റ്‌ഫോമാണ് കോഡെക്സ്. ഇമ്മേഴ്‌സീവ് വിഷ്വൽ ഡിസൈൻ, ബ്രാഞ്ച് അധിഷ്‌ഠിത വിവരണ ചോയ്‌സ് മെക്കാനിക്‌സ്, കമ്മ്യൂണിറ്റി ചർച്ചകൾ, സ്രഷ്‌ടാക്കളുടെ ധനസമ്പാദനം എന്നിവ വെബ്, iOS, Android എന്നിവയിൽ ലഭ്യമായ തടസ്സമില്ലാത്ത ക്രോസ്-പ്ലാറ്റ്‌ഫോം അനുഭവത്തിലേക്ക് ഞങ്ങൾ സമന്വയിപ്പിക്കുന്നു.\n\n2. ഇൻ്ററാക്ടീവ് വായനാനുഭവം\n- റീഡർ ചോയ്‌സുകൾ: പ്രധാന ജംഗ്ഷൻ പോയിൻ്റുകളിൽ സ്റ്റോറിലൈൻ രൂപപ്പെടുത്തുകയും ഇതര അവസാനങ്ങൾ പര്യവേക്ഷണം ചെയ്യുകയും ചെയ്യുക.\n- കോഡി ഹ്രസ്വ ഉദ്ധരണികൾ: ഇഷ്‌ടാനുസൃത ഗ്രേഡിയൻ്റ് കാർഡുകൾ ഉപയോഗിച്ച് രൂപകൽപ്പന ചെയ്‌ത ആകർഷകമായ സ്റ്റോറി നിമിഷങ്ങളും ഉദ്ധരണികളും ടീസറുകളും കണ്ടെത്തുക.\n- ഓഡിയോയും ആഖ്യാനവും: സമ്പന്നമായ ആഖ്യാന ഓഡിയോയും ഇമ്മേഴ്‌സീവ് സൗണ്ട്‌ട്രാക്ക് പ്ലേബാക്കും ഉള്ള കഥകൾ ശ്രദ്ധിക്കുക.\n- തത്സമയ ചർച്ചകളും ഇൻ-ലൈൻ കമൻ്റുകളും: അധ്യായത്തിലെ ഖണ്ഡികകൾക്കുള്ളിൽ തന്നെ സഹ വായനക്കാരുമായി ബന്ധപ്പെടുക.\n\n3. എഴുത്തുകാർക്കും സ്രഷ്‌ടാക്കൾക്കും\n- ക്രിയേറ്റർ മോണിറ്റൈസേഷൻ: പ്രീമിയം ചാപ്റ്റർ ലോക്കുകൾ, റീഡർ ടിപ്പിംഗ്, എക്‌സ്‌ക്ലൂസീവ് രചയിതാവ് സബ്‌സ്‌ക്രിപ്‌ഷനുകൾ എന്നിവയിലൂടെ നിങ്ങളുടെ സ്‌റ്റോറികളിൽ നിന്ന് വരുമാനം നേടുക.\n- ക്രിയേറ്റർ സ്റ്റുഡിയോ: ഡ്രാഫ്റ്റ് സ്റ്റോറികൾ, ക്യാരക്ടർ ഷീറ്റുകൾ നിയന്ത്രിക്കുക, ബ്രാഞ്ച് നോഡുകൾ സജ്ജീകരിക്കുക, അനലിറ്റിക്സ് ട്രാക്ക് ചെയ്യുക, ചാപ്റ്റർ അൺലോക്ക് പ്രൈസിംഗ് ഇഷ്ടാനുസൃതമാക്കുക.\n- പരിശോധിച്ച രചയിതാവ് ബാഡ്ജുകൾ: പ്രശസ്തി ഉണ്ടാക്കുക, ട്രെൻഡിംഗ് ബിൽബോർഡുകളിൽ കണ്ടെത്തൽ നേടുക, നിങ്ങളുടെ ബാങ്ക് അക്കൗണ്ടിലേക്ക് നേരിട്ട് വരുമാനം പിൻവലിക്കുക.\n\n4. ഗ്ലോബൽ ആക്സസ്സിബിലിറ്റി\nകോഡെക്‌സ് 60 ആഗോള ഭാഷകളിലേക്ക് തൽക്ഷണ വിവർത്തനവും പ്രതികരിക്കുന്ന വെബ് ഡിസൈനും ഉപയോഗിച്ച് പ്രാദേശികവൽക്കരിച്ചിരിക്കുന്നു, എല്ലാ ഭൂഖണ്ഡത്തിലുടനീളമുള്ള കഥാകാരന്മാരെയും വായനക്കാരെയും ശാക്തീകരിക്കുന്നു.\n\nദൗത്യം: ഓരോ ശബ്ദത്തെയും അവരുടെ കഥ പറയാൻ ശാക്തീകരിക്കുകയും വായനക്കാർക്ക് അതിരുകളില്ലാത്ത ആഴത്തിലുള്ള ലോകങ്ങൾ നൽകുകയും ചെയ്യുക.';

  @override
  String get communityRulesTitle =>
      'കമ്മ്യൂണിറ്റി മാർഗ്ഗനിർദ്ദേശങ്ങളും ഉള്ളടക്ക നിയമങ്ങളും';

  @override
  String get communityRulesContent =>
      'കോഡെക്സ് കമ്മ്യൂണിറ്റി മാർഗ്ഗനിർദ്ദേശങ്ങളും ഉള്ളടക്ക നയങ്ങളും\nഅവസാനം അപ്ഡേറ്റ് ചെയ്തത്: 2026\n\n1. ബഹുമാനവും സുരക്ഷയും\nക്രിയാത്മകമായ ആവിഷ്‌കാരത്തിനുള്ള സ്വാഗതസംഘമാണ് കോഡെക്‌സ്. ഇനിപ്പറയുന്നവയ്ക്ക് ഞങ്ങൾ സഹിഷ്ണുത പാലിക്കുന്നില്ല:\n- വംശം, വംശം, മതം, വൈകല്യം, ലിംഗഭേദം അല്ലെങ്കിൽ ലൈംഗിക ആഭിമുഖ്യം എന്നിവയെ ലക്ഷ്യം വച്ചുള്ള ഉപദ്രവം, ഭീഷണിപ്പെടുത്തൽ, ഭീഷണികൾ അല്ലെങ്കിൽ വിദ്വേഷ പ്രസംഗം.\n- ഡോക്‌സിംഗ്, സ്വകാര്യ വ്യക്തിഗത വിശദാംശങ്ങൾ പങ്കിടൽ അല്ലെങ്കിൽ മറ്റ് വ്യക്തികളെയോ സ്രഷ്‌ടാക്കളെയോ ആൾമാറാട്ടം നടത്തുക.\n\n2. ബൗദ്ധിക സ്വത്തും ഒറിജിനൽ ജോലിയും\n- കോഡക്സിൽ പ്രസിദ്ധീകരിച്ച യഥാർത്ഥ സ്റ്റോറികൾക്കുള്ള നിങ്ങളുടെ ബൗദ്ധിക സ്വത്തവകാശത്തിൻ്റെ 100% നിങ്ങൾ നിലനിർത്തുന്നു.\n- കോപ്പിയടി, പകർത്തൽ, വ്യക്തമായ അനുമതിയില്ലാതെ വിവർത്തനം ചെയ്യുക അല്ലെങ്കിൽ പകർപ്പവകാശമുള്ള സൃഷ്ടികൾ അപ്‌ലോഡ് ചെയ്യുന്നത് കർശനമായി നിരോധിച്ചിരിക്കുന്നു.\n- ആവർത്തിച്ചുള്ള പകർപ്പവകാശ ലംഘനം അക്കൗണ്ട് ശാശ്വതമായ സസ്പെൻഷനിലും ഉള്ളടക്കം നീക്കം ചെയ്യലിലും കലാശിക്കുന്നു.\n\n3. പക്വതയും സെൻസിറ്റീവും ആയ ഉള്ളടക്കം\n- മുതിർന്നവർക്കുള്ള തീമുകൾ (അക്രമം, സ്പഷ്ടമായ പ്രണയം, സൈക്കോളജിക്കൽ ത്രില്ലറുകൾ) അടങ്ങുന്ന സ്റ്റോറികൾ പ്രസിദ്ധീകരിക്കുമ്പോൾ 18+ മുതിർന്നവർക്കുള്ള ലേബൽ ഉപയോഗിച്ച് ശരിയായി ടാഗ് ചെയ്തിരിക്കണം.\n- ലേബൽ ചെയ്യാത്ത വ്യക്തമായ ഉള്ളടക്കമോ പ്രായപൂർത്തിയാകാത്തവരെ ഉപദ്രവിക്കുന്ന ഉള്ളടക്കമോ ഉടനടി ശാശ്വതമായി ഇല്ലാതാക്കപ്പെടും.\n\n4. ന്യായമായ ഉപയോഗവും കമ്മ്യൂണിറ്റി പെരുമാറ്റവും\n- പ്രമോഷണൽ ലിങ്കുകളോ അപ്രസക്തമായ ഉള്ളടക്കമോ ഉള്ള കമൻ്റ് വിഭാഗങ്ങൾ, ചർച്ചാ ബോർഡുകൾ, വായന ലിസ്റ്റുകൾ എന്നിവ സ്പാം ചെയ്യരുത്.\n- റീഡിംഗ് മെട്രിക്‌സ് കൃത്രിമത്വം, കൃത്രിമ വോട്ട് ബൂസ്‌റ്റിംഗ് അല്ലെങ്കിൽ ബോട്ടിംഗ് അക്കൗണ്ടുകൾ എന്നിവ കർശനമായി നിരോധിച്ചിരിക്കുന്നു.';

  @override
  String get contactUsTitle => 'കോൺടാക്റ്റ് & സഹായ കേന്ദ്രം';

  @override
  String get contactUsContent =>
      'സഹായം ആവശ്യമുണ്ടോ അതോ ചോദ്യങ്ങളുണ്ടോ? ഞങ്ങൾ നിങ്ങൾക്കായി ഇവിടെയുണ്ട്\n\n1. ഔദ്യോഗിക പിന്തുണ ഇമെയിൽ\nസാങ്കേതിക സഹായം, അക്കൗണ്ട് അന്വേഷണങ്ങൾ, പേയ്‌മെൻ്റ്/വാലറ്റ് ചോദ്യങ്ങൾ അല്ലെങ്കിൽ പൊതുവായ ഫീഡ്‌ബാക്ക് എന്നിവയ്ക്കായി:\n- ഇമെയിൽ: hello@codexstories.com\n- സാധാരണ പ്രതികരണ സമയം: 24-48 പ്രവൃത്തി മണിക്കൂറിനുള്ളിൽ.\n\n2. രചയിതാവും സ്ഥിരീകരണ പിന്തുണയും\nപരിശോധിച്ച ബാഡ്‌ജ് നില, സബ്‌സ്‌ക്രിപ്‌ഷൻ വരുമാന പങ്കാളിത്തം അല്ലെങ്കിൽ കരാർ അന്വേഷണങ്ങൾ എന്നിവയ്‌ക്കായി അപേക്ഷിക്കുന്ന ഒരു എഴുത്തുകാരനാണ് നിങ്ങളെങ്കിൽ:\n- സബ്ജക്റ്റ് ലൈൻ പ്രിഫിക്‌സ്: [രചയിതാവിൻ്റെ പിന്തുണ] അല്ലെങ്കിൽ [പരിശോധിച്ചുറപ്പിക്കൽ അഭ്യർത്ഥന]\n- അയയ്‌ക്കുക: hello@codexstories.com\n\n3. പകർപ്പവകാശവും ഡിഎംസിഎയും എടുത്ത നോട്ടീസുകൾ\nകോഡെക്സിലെ ഉള്ളടക്കം നിങ്ങളുടെ പകർപ്പവകാശം ലംഘിക്കുന്നതായി നിങ്ങൾ വിശ്വസിക്കുന്നുവെങ്കിൽ, ദയവായി നൽകുക:\n- പകർപ്പവകാശമുള്ള സൃഷ്ടിയുടെ തിരിച്ചറിയൽ.\n- ലംഘിക്കുന്ന മെറ്റീരിയലിൻ്റെ URL/ലിങ്ക്.\n- ഉടമസ്ഥതയുടെ തെളിവും ബന്ധപ്പെടാനുള്ള വിവരങ്ങളും.\n- വിഷയം [DMCA അറിയിപ്പ്] സഹിതം hello@codexstories.com എന്ന വിലാസത്തിലേക്ക് അയയ്‌ക്കുക.\n\n4. സോഷ്യൽ & കമ്മ്യൂണിറ്റി\nപ്ലാറ്റ്ഫോം അപ്ഡേറ്റുകൾ, എഴുത്ത് മത്സരങ്ങൾ, വായനാ വെല്ലുവിളികൾ എന്നിവയ്ക്കായി ഞങ്ങളുടെ ഔദ്യോഗിക ചാനലുകൾ പിന്തുടരുക.';

  @override
  String get legalDisclosureFullContent =>
      'നിയമപരമായ വിവരങ്ങൾ, ധനസമ്പാദന നയം, നിരാകരണം\nഅവസാനം അപ്ഡേറ്റ് ചെയ്തത്: 2026\n\n1. ഡിജിറ്റൽ കോയിൻ ഇക്കോണമി\n- കോഡക്സിനുള്ളിൽ വാങ്ങിയ നാണയങ്ങൾ പ്രീമിയം ചാപ്റ്ററുകൾ, ടിപ്പ് രചയിതാക്കൾ, എക്സ്ക്ലൂസീവ് ഉള്ളടക്കം എന്നിവ അൺലോക്ക് ചെയ്യാൻ മാത്രമായി ഉപയോഗിക്കുന്ന വെർച്വൽ ഇൻ-ആപ്പ് ഉൽപ്പന്നങ്ങളാണ്.\n- വെർച്വൽ നാണയങ്ങൾക്ക് തത്തുല്യമായ പണമില്ല, പ്ലാറ്റ്‌ഫോമിന് പുറത്ത് റീഫണ്ട് ചെയ്യാനോ കൈമാറ്റം ചെയ്യാനോ കഴിയില്ല.\n\n2. എഴുത്തുകാരുടെ വരുമാനവും പിൻവലിക്കലുകളും\n- ലോക്ക് ചെയ്‌ത ചാപ്റ്ററുകൾ, സബ്‌സ്‌ക്രൈബർ പാസുകൾ, നുറുങ്ങുകൾ എന്നിവയിലൂടെ നാണയങ്ങൾ സമ്പാദിക്കുന്ന പരിശോധിച്ചുറപ്പിച്ച എഴുത്തുകാർക്ക് റൈറ്റർ വാലറ്റ് വഴി ഫിയറ്റ് പേഔട്ടുകൾ അഭ്യർത്ഥിക്കാം.\n- പേഔട്ട് അഭ്യർത്ഥനകൾ മിനിമം പിൻവലിക്കൽ പരിധികൾ, സ്റ്റാൻഡേർഡ് പ്രോസസ്സിംഗ് പരിശോധന, പ്രാദേശിക നികുതി നിയന്ത്രണങ്ങൾ എന്നിവയ്ക്ക് വിധേയമാണ്.\n\n3. പ്ലാറ്റ്ഫോം ഫീയും പ്രവർത്തന ചെലവും\n- സെർവർ ഇൻഫ്രാസ്ട്രക്ചർ, ക്ലൗഡ് ഡാറ്റ സ്റ്റോറേജ്, പേയ്‌മെൻ്റ് പ്രോസസർ കമ്മീഷനുകൾ, തുടർച്ചയായ ഫീച്ചർ മെയിൻ്റനൻസ് എന്നിവ കവർ ചെയ്യുന്നതിനായി കോഡെക്‌സ് ഒരു സാധാരണ പ്ലാറ്റ്‌ഫോം ഫീസ് നിലനിർത്തുന്നു.\n\n4. ബാധ്യതയുടെ നിരാകരണം\n- എല്ലാ ഉപയോക്താക്കൾ സൃഷ്ടിച്ച സ്റ്റോറികൾ, അഭിപ്രായങ്ങൾ, ചർച്ചകൾ എന്നിവ അതത് രചയിതാക്കളുടെ കാഴ്ചപ്പാടുകളെ മാത്രം പ്രതിനിധീകരിക്കുന്നു.\n- സേവനം തടസ്സമില്ലാത്തതോ പിശകുകളില്ലാത്തതോ ആയിരിക്കുമെന്ന് കോഡെക്സ് ഉറപ്പുനൽകുന്നില്ല, എന്നാൽ പരമാവധി വിശ്വാസ്യതയ്ക്കും ഡാറ്റ സമഗ്രതയ്ക്കും വേണ്ടി പരിശ്രമിക്കുന്നു.';

  @override
  String get webGuestBannerText =>
      'കോഡക്‌സിലെ കഥകളും അധ്യായങ്ങളും വായിക്കാൻ ദയവായി ലോഗിൻ ചെയ്യുക.';

  @override
  String get storyPricingSettings => 'സ്റ്റോറി വിലനിർണ്ണയ ക്രമീകരണങ്ങൾ';

  @override
  String get manageStory => 'കൈകാര്യം ചെയ്യുക';

  @override
  String get notificationsSeoDesc =>
      'കോഡെക്സ് അറിയിപ്പുകളും ഫീഡ്ബാക്ക് കേന്ദ്രവും.';

  @override
  String get notificationsSubtitle =>
      'നിങ്ങളുടെ സ്റ്റോറികൾ, വായനാ ഇടപെടലുകൾ, കമ്മ്യൂണിറ്റി അറിയിപ്പുകൾ എന്നിവയിലെ പ്രവർത്തനം';

  @override
  String get markAllReadSuccess =>
      'എല്ലാ അറിയിപ്പുകളും വായിച്ചതായി അടയാളപ്പെടുത്തി.';

  @override
  String get supportAndFeedback => 'പിന്തുണയും പ്രതികരണവും';

  @override
  String get noNotificationsYet => 'ഇതുവരെ അറിയിപ്പുകളൊന്നുമില്ല.';

  @override
  String get contactCodexTeam => 'കോഡെക്സ് ടീമുമായി ബന്ധപ്പെടുക';

  @override
  String get contactCodexTeamDesc =>
      'നിങ്ങളുടെ ഫീഡ്‌ബാക്ക്, ഫീച്ചർ ആശയങ്ങൾ അല്ലെങ്കിൽ സാങ്കേതിക പ്രശ്‌നങ്ങൾ ഞങ്ങളുമായി പങ്കിടുക.';

  @override
  String get feedbackSentSuccess =>
      'നിങ്ങളുടെ ഫീഡ്‌ബാക്ക് വിജയകരമായി അയച്ചു. നന്ദി!';

  @override
  String get loginToViewNotifications =>
      'നിങ്ങളുടെ അറിയിപ്പുകൾ കാണാൻ ലോഗിൻ ചെയ്യുക';

  @override
  String get leaderboardSeoDesc =>
      'കോഡെക്സ് ലീഡർബോർഡ്: മികച്ച റാങ്കിംഗ് എഴുത്തുകാർ, ട്രെൻഡിംഗ് വർക്കുകൾ, ഏറ്റവും സജീവമായ വായനക്കാർ.';

  @override
  String get leaderboardSubtitle =>
      'മികച്ച റാങ്കിംഗ് എഴുത്തുകാർ, ട്രെൻഡിംഗ് വർക്കുകൾ, കോഡെക്സിലെ ഏറ്റവും സജീവമായ വായനക്കാർ';

  @override
  String get metricReads => 'വായിക്കുന്നു';

  @override
  String get liste => 'ലിസ്റ്റ്';

  @override
  String get alinti => 'ഉദ്ധരണി';

  @override
  String get kategorilerVeKanallar => 'വിഭാഗങ്ങളും ചാനലുകളും';

  @override
  String get tartismaBaslatAciklama =>
      'നിങ്ങളുടെ ചിന്തകൾ സമൂഹവുമായി പങ്കിടുക, ചോദ്യങ്ങൾ ചോദിക്കുക അല്ലെങ്കിൽ സിദ്ധാന്തങ്ങൾ ചർച്ച ചെയ്യുക.';

  @override
  String get reklamKoduHtmlScript =>
      'പരസ്യ കോഡ് (HTML / സ്ക്രിപ്റ്റ് / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'വേഗത്തിൽ പ്രസിദ്ധീകരിക്കാൻ';

  @override
  String get gundemdekiKonular => 'ട്രെൻഡിംഗ് വിഷയങ്ങൾ';

  @override
  String get ilkTartismayiSenBaslat =>
      'ഇതുവരെ വിഷയങ്ങളൊന്നും ഇവിടെ തുറന്നിട്ടില്ല. ഒരു ചർച്ച ആരംഭിക്കുന്ന ആദ്യത്തെയാളാകൂ!';

  @override
  String get etiketEkleHint =>
      'ടാഗുകൾ ചേർക്കുക (ഉദാ. #ഫാൻ്റസി, #കഥാപാത്രങ്ങൾ)...';

  @override
  String get tartismaIcerigi => 'ചർച്ചാ ഉള്ളടക്കം';

  @override
  String get hikayeBagla => 'കഥ അറ്റാച്ചുചെയ്യുക';

  @override
  String get reklamKoduHint =>
      'നിങ്ങളുടെ <script>...</script> അല്ലെങ്കിൽ <ins class=\'adsbygoogle\'>...</ins> കോഡ് ഇവിടെ ഒട്ടിക്കുക';

  @override
  String get inceleDetay => 'പര്യവേക്ഷണം ചെയ്യുക';

  @override
  String get sohbetlerdeAra => 'ചാറ്റുകളിൽ തിരയുക...';

  @override
  String get bannerBaslik => 'ബാനർ ശീർഷകം';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'വെബ്‌സൈറ്റിലുടനീളം നേറ്റീവ്, സ്‌ക്രിപ്റ്റ് പരസ്യ പ്ലേസ്‌മെൻ്റുകൾ പ്രവർത്തനക്ഷമമാക്കുന്നു.';

  @override
  String get saatOnce => 'മണിക്കൂറുകൾക്ക് മുമ്പ്';

  @override
  String get lutfenBirBaslikGirin => 'ദയവായി ഒരു തലക്കെട്ട് നൽകുക';

  @override
  String get sponsorlu => 'സ്പോൺസർ ചെയ്തത്';

  @override
  String get sponsorluIcerik => 'സ്പോൺസർ ചെയ്ത ഉള്ളടക്കം';

  @override
  String get gorsel => 'ചിത്രം';

  @override
  String get kanallardaAra => 'ചാനലുകളിൽ തിരയുക...';

  @override
  String get sen => 'നിങ്ങൾ';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'ചർച്ച വിജയകരമായി പ്രസിദ്ധീകരിച്ചു!';

  @override
  String get oku => 'വായിക്കുക';

  @override
  String get tartismaIcerikHint =>
      'നിങ്ങളുടെ ചിന്തകൾ എന്താണ്? വിശദാംശങ്ങൾ ഇവിടെ എഴുതുക...';

  @override
  String get hikayeSec => 'ഒരു സ്റ്റോറി തിരഞ്ഞെടുക്കുക';

  @override
  String get tartismaBasligiHint =>
      'പ്രധാന വിഷയം സംഗ്രഹിച്ചുകൊണ്ട് ശ്രദ്ധേയമായ ഒരു തലക്കെട്ട് എഴുതുക...';

  @override
  String get sponsorluIcerikAciklama =>
      'ഞങ്ങളുടെ കമ്മ്യൂണിറ്റിക്കായി ക്യൂറേറ്റ് ചെയ്‌ത ശുപാർശകളും പ്രസാധക പ്രഖ്യാപനങ്ങളും.';

  @override
  String get baglantiPanoyaKopyalandi => 'ലിങ്ക് ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി!';

  @override
  String get haftaninYazarlari => 'ആഴ്ചയിലെ എഴുത്തുകാർ';

  @override
  String get egik => 'ഇറ്റാലിക്';

  @override
  String get birHataOlustu => 'ഒരു പിശക് സംഭവിച്ചു';

  @override
  String get teoriVeInceleme => 'സിദ്ധാന്തവും അവലോകനവും';

  @override
  String get yenile => 'പുതുക്കുക';

  @override
  String get gorselEkle => 'ചിത്രം ചേർക്കുക';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'ക്രമീകരണങ്ങൾ വിജയകരമായി സംരക്ഷിച്ചു!';

  @override
  String get lutfenBirIcerikGirin => 'ദയവായി ചർച്ചാ ഉള്ളടക്കം നൽകുക';

  @override
  String get yazarlarYukleniyor => 'എഴുത്തുകാരെ ലോഡുചെയ്യുന്നു...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'കസ്റ്റം സ്പോൺസർ / പ്രൊമോഷൻ ബാനർ ക്രമീകരണങ്ങൾ';

  @override
  String get sonucBulunamadi => 'ഫലങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get ornekBannerAciklama =>
      'ഉദാ: ഞങ്ങളുടെ പുതിയ ഫാൻ്റസി സീരീസ് ഇപ്പോൾ കണ്ടെത്തൂ!';

  @override
  String get yeniBirTartismaBaslat => 'ഒരു പുതിയ ചർച്ച ആരംഭിക്കുക';

  @override
  String get iptal => 'റദ്ദാക്കുക';

  @override
  String get dakikaOnce => 'മിനിറ്റ് മുമ്പ്';

  @override
  String get mesajlar => 'സന്ദേശങ്ങൾ';

  @override
  String get toplulukKurallariKisa =>
      'മാന്യമായ ഭാഷ ഉപയോഗിക്കുക, സ്‌പോയിലർമാരെ കുറിച്ച് മുന്നറിയിപ്പ് നൽകുക, പകർപ്പവകാശത്തെ മാനിക്കുക.';

  @override
  String get ornekBannerBaslik => 'ഉദാ: ആഴ്ചയിലെ ഫീച്ചർ ചെയ്ത പുസ്തകം';

  @override
  String get birKanalSecin => 'ഒരു ചാനൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get reklamAyarlariniKaydet => 'പരസ്യ ക്രമീകരണങ്ങൾ സംരക്ഷിക്കുക';

  @override
  String get bannerHedefBaglanti => 'ബാനർ ടാർഗെറ്റ് ലിങ്ക് (URL)';

  @override
  String get kanallar => 'ചാനലുകൾ';

  @override
  String get reklamlariEtkinlestir => 'പരസ്യങ്ങൾ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get tartismaBasligi => 'ചർച്ചയുടെ തലക്കെട്ട്';

  @override
  String get kalin => 'ബോൾഡ്';

  @override
  String get hikayeAraHint => 'കഥയുടെ പേരോ രചയിതാവോ തിരയുക...';

  @override
  String get bagliHikaye => 'അറ്റാച്ച്ഡ് സ്റ്റോറി';

  @override
  String get yeniBirSohbetBaslatin =>
      'ഒരു വായനക്കാരനുമായോ എഴുത്തുകാരുമായോ ചാറ്റ് ചെയ്യാൻ പുതിയ സന്ദേശ ബട്ടൺ തിരയുക അല്ലെങ്കിൽ ഉപയോഗിക്കുക.';

  @override
  String get tartismayiYayinla => 'ചർച്ച പ്രസിദ്ധീകരിക്കുക';

  @override
  String get profil => 'പ്രൊഫൈൽ';

  @override
  String get yazarlikTavsiyesi => 'എഴുത്ത് ഉപദേശം';

  @override
  String get kod => 'കോഡ്';

  @override
  String get reklamYonetimi => 'പരസ്യ മാനേജ്മെൻ്റ്';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'നിങ്ങളുടെ ചിന്തകളോ സിദ്ധാന്തങ്ങളോ ചോദ്യങ്ങളോ സമൂഹവുമായി പങ്കിടുക...';

  @override
  String get reklamYonetimiAciklama =>
      'വെബ്‌സൈറ്റിലുടനീളം പരസ്യവും സ്പോൺസർ സ്‌പെയ്‌സുകളും കോൺഫിഗർ ചെയ്യുക.';

  @override
  String get toplulukKurallari => 'കമ്മ്യൂണിറ്റി മാർഗ്ഗനിർദ്ദേശങ്ങൾ';

  @override
  String get hikayeHakkinda => 'കഥയെക്കുറിച്ച്';

  @override
  String get bannerAciklama => 'ബാനർ വിവരണം';

  @override
  String get bannerGorselUrl => 'ബാനർ ഇമേജ് URL';

  @override
  String get direktMesajlar => 'നേരിട്ടുള്ള സന്ദേശങ്ങൾ';

  @override
  String get kesfet => 'പര്യവേക്ഷണം ചെയ്യുക';

  @override
  String get birSohbetSecin => 'ഒരു ചാറ്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String get pulseSixtyLanguagesLiterature => '60 ഭാഷകളിൽ സാഹിത്യം';

  @override
  String get pulseAudioStoriesAndNarration => 'ഓഡിയോ കഥകളും ആഖ്യാനവും';

  @override
  String get pulseInteractiveAndCoAuthored => 'ഇന്ററാക്ടീവ് & മൾട്ടി-ഓതർ';

  @override
  String get pulseWriterAndReaderClubs =>
      'എഴുത്തുകാരുടെയും വായനക്കാരുടെയും ക്ലബ്ബുകൾ';

  @override
  String get appleSignInAdminTitle => 'Apple ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get appleSignInAdminSubtitle =>
      'വെബ്, മൊബൈൽ ഉപയോക്താക്കൾക്കായി Apple ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക എന്ന ഓപ്ഷൻ കാണിക്കുക അല്ലെങ്കിൽ മറയ്ക്കുക.';

  @override
  String get secureAuthNote =>
      'സുരക്ഷിതവും എൻക്രിപ്റ്റ് ചെയ്തതുമായ ലോഗിൻ • നിങ്ങളുടെ സ്വകാര്യത പരിരക്ഷിച്ചിരിക്കുന്നു';

  @override
  String get kitapKulubu => 'ബുക്ക് ക്ലബ്ബ്';

  @override
  String get yazarlikTavsiyeleri => 'എഴുത്ത് ഉപദേശങ്ങൾ';

  @override
  String get karakterAnalizi => 'കഥാപാത്ര വിശകലനം';

  @override
  String get evrenTasarimi => 'ലോക നിർമ്മാണം';

  @override
  String get sesliHikayeler => 'ഓഡിയോ കഥകൾ';

  @override
  String get codexUyesi => 'Codex അംഗം';

  @override
  String get tartisma => 'ചർച്ച';

  @override
  String get tumAkis => 'എല്ലാ ഫീഡുകളും';

  @override
  String get populerVeTrend => 'ജനപ്രിയവും ട്രെൻഡിംഗും';

  @override
  String get benimBasliklarim => 'എന്റെ വിഷയങ്ങൾ';

  @override
  String get okur => 'വായനക്കാരൻ';

  @override
  String get anladim => 'മനസ്സിലായി';

  @override
  String get baglantiyiKopyala => 'ലിങ്ക് പകർത്തുക';

  @override
  String get tartisBaglantiKopyalandi =>
      'ചർച്ച ലിങ്ക് ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി!';

  @override
  String get buYorumuSilmekIstediginize =>
      'ഈ അഭിപ്രായം ഇല്ലാതാക്കണമെന്ന് ഉറപ്പാണോ?';

  @override
  String get yorumuSil => 'അഭിപ്രായം ഇല്ലാതാക്കുക';

  @override
  String get userProfileNotFoundDesc =>
      'നിങ്ങൾ തിരയുന്ന ഉപയോക്തൃ പ്രൊഫൈൽ നിലവിലില്ല അല്ലെങ്കിൽ ഇല്ലാതാക്കി.';

  @override
  String get accountDeleted => 'അക്കൗണ്ട് ഇല്ലാതാക്കി';

  @override
  String get accountDeletedDesc =>
      'ഈ ഉപയോക്താവ് അവരുടെ അക്കൗണ്ട് ഇല്ലാതാക്കി അല്ലെങ്കിൽ അക്കൗണ്ട് സജീവമല്ല.';

  @override
  String get yazaraAboneOl => 'രചയിതാവിനെ സബ്‌സ്‌ക്രൈബ് ചെയ്യുക';

  @override
  String get jetonPaketleri => 'കോയിൻ പാക്കേജുകൾ';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s ലിങ്ക് ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി!';

  @override
  String get seckinIcerik => 'പ്രീമിയം ഉള്ളടക്കം';

  @override
  String get yazarProfilineGit => 'പ്രൊഫൈലിലേക്ക് പോകുക';

  @override
  String get kayitliKitaplar => 'സംരക്ഷിച്ച കഥകൾ';

  @override
  String get kutuphanemdeAraHint => 'ലൈബ്രറിയിൽ തിരയുക (ശീർഷകം, രചയിതാവ്)...';

  @override
  String get sonEklenenler => 'അടുത്തിടെ ചേർത്തത്';

  @override
  String get sonOkunanlar => 'അടുത്തിടെ വായിച്ചത്';

  @override
  String get dilVeBolge => 'ഭാഷയും പ്രദേശവും';

  @override
  String get gorselIipucu => 'ചിത്ര നുറുങ്ങ്';

  @override
  String get galeriyiAc => 'ഗാലറി തുറക്കുക';

  @override
  String get versiyon => 'പതിപ്പ്';

  @override
  String get bugunKatildin => 'ഇന്ന് ചേർന്നു';

  @override
  String get bugunKatildi => 'ഇന്ന് ചേർന്നു';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'നിങ്ങൾക്ക് ഇതുവരെ സബ്‌സ്‌ക്രിപ്ഷനുകളൊന്നുമില്ല.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'നിങ്ങളുടെ പ്രിയപ്പെട്ട എഴുത്തുകാരെ പിന്തുണയ്ക്കാൻ നിങ്ങൾക്ക് സബ്‌സ്‌ക്രൈബ് ചെയ്യാം.';

  @override
  String get toplamAbonelik => 'ആകെ സബ്‌സ്‌ക്രിപ്ഷനുകൾ';

  @override
  String get sizeOzelAvantajlar => 'നിങ്ങളുടെ പ്രത്യേക ആനുകൂല്യങ്ങൾ:';

  @override
  String get bolumOkundu => 'അധ്യായങ്ങൾ വായിച്ചു';

  @override
  String get kararSorusu => 'തീരുമാന ചോദ്യം';

  @override
  String get kararSorusuOrnek => 'ഉദാ: സാറ വാതിൽ തുറക്കണമോ?';

  @override
  String get henuzAbonenizBulunmuyor => 'നിങ്ങൾക്ക് ഇതുവരെ വരിക്കാറില്ല.';

  @override
  String get satinAlAction => 'വാങ്ങുക';

  @override
  String get tumunuSatinAl => 'എല്ലാ അധ്യായങ്ങളും വാങ്ങുക';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'എല്ലാ അധ്യായങ്ങളും ഒറ്റയടിക്ക് അൺലോക്ക് ചെയ്യുക';

  @override
  String get tumBolumlerAcildi => 'എല്ലാ അധ്യായങ്ങളും അൺലോക്ക് ചെയ്തു! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'വില വിജയകരമായി അപ്‌ഡേറ്റ് ചെയ്‌തു! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'ഇഷ്ടാനുസൃത അധ്യായവും ബൾക്ക് അൺലോക്ക് വിലയും സജ്ജമാക്കുക';

  @override
  String get yetersizBakiyeHata =>
      'അപര്യാപ്തമായ ബാലൻസ് അല്ലെങ്കിൽ ഒരു പിശക് സംഭവിച്ചു.';

  @override
  String get readAction => 'വായിക്കുക';

  @override
  String get inceleAction => 'കാണുക';

  @override
  String get yeniListeOlustur => 'പുതിയ ലിസ്റ്റ് സൃഷ്ടിക്കുക';

  @override
  String get koleksiyonOlusturuldu => 'ശേഖരം സൃഷ്ടിച്ചു!';

  @override
  String get listeyiSil => 'ലിസ്റ്റ് ഇല്ലാതാക്കുക';

  @override
  String get listeSilindi => 'ലിസ്റ്റ് ഇല്ലാതാക്കി.';

  @override
  String get inLibrary => 'ലൈബ്രറിയിൽ';

  @override
  String get addToLibrary => 'ലൈബ്രറിയിലേക്ക് ചേർക്കുക';

  @override
  String get harikaExclamation => 'അതിശയം!';

  @override
  String get abonelereSunulanAvantajlar => 'വരിക്കാർക്കുള്ള ആനുകൂല്യങ്ങൾ:';

  @override
  String get toplamAbone => 'ആകെ വരിക്കാർ';

  @override
  String get communityNewsHeadline => 'കമ്മ്യൂണിറ്റി പൾസ്';

  @override
  String get communityLiveBadge => 'ലൈവ്';

  @override
  String communityUserJoined(String name) {
    return '$name Codex-ൽ ചേർന്നു! സ്വാഗതം! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name തന്റെ ആദ്യ പുസ്തകം പ്രസിദ്ധീകരിച്ചു: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name പുതിയൊരു കഥ പങ്കിട്ടു: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» ഇപ്പോൾ ട്രെൻഡിംഗിലാണ്! 🔥';
  }

  @override
  String get communityJustNow => 'ഇപ്പോൾ തന്നെ';

  @override
  String get communityViewAction => 'കാണുക';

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
  String get exploreSubtitle => 'കഥകളും ലോകങ്ങളും രചയിതാക്കളും കണ്ടെത്തുക';

  @override
  String get popularGenres => 'ജനപ്രിയ വിഭാഗങ്ങൾ';

  @override
  String get genresCountSuffix => 'വിഭാഗങ്ങൾ';

  @override
  String get curatedBadge => 'തിരഞ്ഞെടുത്തവ';

  @override
  String get topTenBadge => 'ടോപ്പ് 10';

  @override
  String get trendingRankBadge => 'ട്രെൻഡിംഗ്';

  @override
  String get storyCountUnit => 'കൃതികൾ';

  @override
  String get codexOriginalBadge => 'CODEX യഥാർത്ഥം';

  @override
  String get newReleases => 'പുതിയ റിലീസുകൾ';

  @override
  String get popularAuthors => 'ജനപ്രിയ എഴുത്തുകാർ';

  @override
  String get anonymousUser => 'അജ്ഞാതൻ';

  @override
  String get newBadge => 'പുതിയത്';

  @override
  String get chapterDecisionPoll =>
      'അധ്യായത്തിന്റെ അവസാനത്തിലെ തീരുമാന വോട്ടെടുപ്പ്';

  @override
  String get pollClosed => 'അവസാനിച്ചു';

  @override
  String pollSubtitleDesc(int count) {
    return 'കൂടുതൽ വോട്ടുകളുടെ അടിസ്ഥാനത്തിൽ രചയിതാവിന് അടുത്ത അധ്യായം രൂപപ്പെടുത്താം • $count വോട്ടുകൾ';
  }

  @override
  String pollVoteCount(int count) {
    return '$count വോട്ടുകൾ';
  }

  @override
  String get endOfChapterPollTitle =>
      'അധ്യായത്തിന്റെ അവസാനത്തിലെ തീരുമാന / പ്രവചന വോട്ടെടുപ്പ്';

  @override
  String get addEndOfChapterPoll =>
      'അധ്യായത്തിന്റെ അവസാനം വോട്ടെടുപ്പ് ചേർക്കുക';

  @override
  String get endOfChapterPollDesc =>
      'വായനക്കാർക്ക് അധ്യായത്തിന്റെ അവസാനം കഥാ തെരഞ്ഞെടുപ്പുകളിൽ വോട്ട് ചെയ്യാം.';

  @override
  String get updateChapterAndPollDesc =>
      'മാറ്റങ്ങളും വോട്ടെടുപ്പ് ക്രമീകരണങ്ങളും പുതുക്കുക.';

  @override
  String get pollBadge => 'വോട്ടെടുപ്പ്';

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
