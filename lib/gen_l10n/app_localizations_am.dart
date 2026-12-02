// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appName => 'ኮዴክስ';

  @override
  String get codyTitle => 'ኮዲ';

  @override
  String get codySubtitle => 'በማንሸራተት አዳዲስ ታሪኮችን ያግኙ';

  @override
  String get publish => 'አትም';

  @override
  String get selectStoryOptional => '1. ታሪክ ምረጥ (ከተፈለገ)';

  @override
  String get noStoryNeeded => 'ልጥፍዎን ከአንድ ታሪክ ጋር ማገናኘት የለብዎትም።';

  @override
  String get independentPost => 'ገለልተኛ ፖስት';

  @override
  String get selectColor => 'ቀለም ይምረጡ';

  @override
  String get sendMessage => 'እንደ መልእክት ላክ';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nይህን ታላቅ ኮዲ በኮዴክስ መተግበሪያ ላይ አገኘሁት! ✨\nአሁን አውርድ፡ play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'ኮዲ ፍጠር';

  @override
  String get livePreview => 'የቀጥታ ቅድመ እይታ';

  @override
  String get quoteHint => 'እዚህ ላይ አስደናቂ ጥቅስ ፃፉ...';

  @override
  String get gradientPresets => 'የግራዲየንት ቅድመ-ቅምጦች';

  @override
  String get codySuccess => 'ኮዲ በተሳካ ሁኔታ ታክሏል! 🎉';

  @override
  String get codyEmpty => 'እስካሁን ምንም ኮዲዎች የሉም።';

  @override
  String get saved => 'ተቀምጧል';

  @override
  String get savedTeasersSubtitle => 'የተቀመጡ ልጥፎችህ';

  @override
  String get noSavedTeasers => 'እስካሁን ምንም ልጥፎች አላስቀመጡም።';

  @override
  String get readingList => 'የንባብ ዝርዝር';

  @override
  String get premiumMembership => 'የፕሪሚየም አባልነት';

  @override
  String get premiumBenefit => 'ያልተገደበ ማንበብ እና መጻፍ';

  @override
  String get readingHistory => 'የንባብ ታሪክ';

  @override
  String get coinStore => 'የሳንቲም መደብር';

  @override
  String get dayMode => 'የቀን ሁነታ';

  @override
  String get nightMode => 'የምሽት ሁነታ';

  @override
  String get helpSupport => 'እገዛ እና ድጋፍ';

  @override
  String get shareApp => 'መተግበሪያ አጋራ';

  @override
  String get viewProfile => 'መገለጫ ይመልከቱ';

  @override
  String get shareAppText =>
      'ኮዴክስ - ታሪክ ማንበብ እና መጻፍ መድረክ\n\nበሺዎች የሚቆጠሩ ታሪኮችን ያግኙ ፣ የራስዎን ይፃፉ!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'አግኝ';

  @override
  String get noDiscoverContent => 'እስካሁን የተገኘ ምንም ይዘት የለም።';

  @override
  String sharedTeaser(String title) {
    return 'ኮዲ አጋርቷል፡ $title';
  }

  @override
  String sentTo(String name) {
    return 'ወደ $name ተልኳል';
  }

  @override
  String get sendToFriend => 'ወደ ጓደኛ ላክ';

  @override
  String get searchFriend => 'ጓደኞችን ፈልግ...';

  @override
  String get ok => 'እሺ';

  @override
  String get cancel => 'ሰርዝ';

  @override
  String get delete => 'ሰርዝ';

  @override
  String error(String errorMessage) {
    return 'ስህተት፡$errorMessage';
  }

  @override
  String get loading => 'በመጫን ላይ...';

  @override
  String get trendingStories => 'በመታየት ላይ ያሉ ታሪኮች 🔥';

  @override
  String get bestOfWeek => 'የሳምንቱ ምርጥ';

  @override
  String get bestOfWeekDesc => 'በዚህ ሳምንት ብዙ አንብብ';

  @override
  String get hiddenGems => 'የተደበቁ እንቁዎች';

  @override
  String get hiddenGemsDesc => 'እስኪገኝ በመጠበቅ ላይ';

  @override
  String get shortAndSweet => 'አጭር እና ጣፋጭ';

  @override
  String get shortAndSweetDesc => 'በአንድ ቁጭታ መጨረስ የምትችላቸው ታሪኮች';

  @override
  String get featuredCollections => 'ተለይተው የቀረቡ ስብስቦች';

  @override
  String get freshAuthors => 'ትኩስ ደራሲዎች 🌟';

  @override
  String get waitingToBeDiscovered => '💎 ለማግኘት በመጠባበቅ ላይ';

  @override
  String get whatsYourMood => 'ስሜትህ ምንድን ነው?';

  @override
  String get moodSad => 'ያሳዝናል';

  @override
  String get moodExciting => 'አስደሳች';

  @override
  String get moodRomantic => 'የፍቅር ስሜት';

  @override
  String get moodScary => 'አስፈሪ';

  @override
  String get moodRelaxing => 'ዘና የሚያደርግ';

  @override
  String get moodMysterious => 'ሚስጥራዊ';

  @override
  String get moodFunny => 'አስቂኝ';

  @override
  String get processing => 'በማስሄድ ላይ...';

  @override
  String get save => 'አስቀምጥ';

  @override
  String get update => 'አዘምን';

  @override
  String get add => 'አክል';

  @override
  String get close => 'ዝጋ';

  @override
  String get send => 'ላክ';

  @override
  String get share => 'አጋራ';

  @override
  String get message => 'መልእክት';

  @override
  String get linkCopied => 'ማገናኛ ወደ ቅንጥብ ሰሌዳ ተቀድቷል።';

  @override
  String get edit => 'አርትዕ';

  @override
  String get remove => 'አስወግድ';

  @override
  String get unknown => 'ያልታወቀ';

  @override
  String get status => 'ሁኔታ';

  @override
  String get reject => 'እምቢ';

  @override
  String get pay => 'ይክፈሉ።';

  @override
  String get price => 'ዋጋ';

  @override
  String get yes => 'አዎ';

  @override
  String get no => 'አይ';

  @override
  String get all => 'ሁሉም';

  @override
  String loginFailed(String error) {
    return 'መግባት አልተሳካም፦ $error';
  }

  @override
  String generalError(String message) {
    return 'አጠቃላይ ስህተት፡$message';
  }

  @override
  String get googleUser => 'ጎግል ተጠቃሚ';

  @override
  String get defaultBioReader => 'ሰላም፣ አዲስ አንባቢ ነኝ!';

  @override
  String get defaultBioWriter => 'ጤና ይስጥልኝ ፣ እኔ አዲስ ጸሐፊ ነኝ!';

  @override
  String get fillAllFields => 'እባክዎ ሁሉንም መስኮች ይሙሉ።';

  @override
  String get ageRestrictionError => 'ይህን መተግበሪያ ለመጠቀም ቢያንስ 13 አመት መሆን አለቦት።';

  @override
  String get unknownError => 'ስህተት ተከስቷል፣ እባክዎ እንደገና ይሞክሩ።';

  @override
  String get login => 'ግባ';

  @override
  String get signup => 'ይመዝገቡ';

  @override
  String get email => 'ኢሜይል';

  @override
  String get invalidEmail => 'ልክ ያልሆነ የኢሜይል አድራሻ አስገብተዋል።';

  @override
  String get username => 'የተጠቃሚ ስም';

  @override
  String get usernameHint => 'ለምሳሌ: bookworm';

  @override
  String get usernameLengthError => 'ቢያንስ 4 ቁምፊዎች።';

  @override
  String get usernameSpaceError => 'ክፍተቶችን መያዝ አይቻልም።';

  @override
  String get password => 'የይለፍ ቃል';

  @override
  String get passwordLengthError => 'ቢያንስ 6 ቁምፊዎች።';

  @override
  String get gender => 'ጾታ';

  @override
  String get female => 'ሴት';

  @override
  String get male => 'ወንድ';

  @override
  String get preferNotToSay => 'ላለመናገር እመርጣለሁ።';

  @override
  String get birthDate => 'የልደት ቀን';

  @override
  String get select => 'ይምረጡ';

  @override
  String get or => 'ወይም';

  @override
  String get google => 'ጎግል';

  @override
  String get noAccountSignup => 'መለያ የለህም? ይመዝገቡ';

  @override
  String get haveAccountLogin => 'መለያ አለህ? ግባ';

  @override
  String get oneLastStep => 'አንድ የመጨረሻ እርምጃ! 🎉';

  @override
  String get completeInfoToContinue => 'ለመቀጠል መረጃዎን ያጠናቅቁ።';

  @override
  String get chooseUsername => 'የተጠቃሚ ስም ይምረጡ';

  @override
  String get completeRegistration => 'የተሟላ ምዝገባ';

  @override
  String get loginNeededTitle => 'መግባት ያስፈልጋል';

  @override
  String get loginNeededSubtitle => 'ይህንን ተግባር ለመፈጸም በመለያ መግባት አለብዎት።';

  @override
  String get signInWithGoogle => 'በGoogle ይግቡ';

  @override
  String get signInWithApple => 'በአፕል ይግቡ';

  @override
  String get otherLoginOptions => 'ሌሎች የመግቢያ አማራጮች';

  @override
  String get writerPortal => 'ጸሐፊ ፖርታል';

  @override
  String get continuingStories => 'በመካሄድ ላይ';

  @override
  String get completedStories => 'ተጠናቅቋል';

  @override
  String get saving => 'በማስቀመጥ ላይ...';

  @override
  String get storyPublished => 'ታሪክ ታትሟል!';

  @override
  String get draftCreated => 'ረቂቅ ተፈጥሯል!';

  @override
  String get writeNewStory => 'አዲስ ታሪክ ጻፍ';

  @override
  String get noCompletedStories => 'እስካሁን ምንም የተጠናቀቁ ታሪኮች የሉዎትም።';

  @override
  String get noStoriesYet => 'እስካሁን ምንም ታሪኮች የሉዎትም።';

  @override
  String get untitled => 'ርዕስ አልባ';

  @override
  String get draft => 'ረቂቅ';

  @override
  String get createNewStory => 'አዲስ ታሪክ ፍጠር';

  @override
  String get create => 'ፍጠር';

  @override
  String get selectCover => 'ሽፋን ይምረጡ';

  @override
  String get storyTitleLabel => 'የታሪክ ርዕስ';

  @override
  String get categoriesLabel => 'ምድቦች (1 ብቻ ይምረጡ)';

  @override
  String get selectCategory => 'ምድብ ይምረጡ';

  @override
  String get selectCategorySingle => 'ምድብ ይምረጡ (1 ብቻ)';

  @override
  String get heroes => 'ጀግኖች';

  @override
  String get addCharacterName => 'የቁምፊ ስም ጨምር';

  @override
  String get targetAudience => 'ዒላማ ታዳሚዎች';

  @override
  String get adultLabel => 'አዋቂ (18+)';

  @override
  String get descriptionIntro => 'መግለጫ / መግቢያ';

  @override
  String get writeIntroWithAI => 'መግቢያን ከ AI ጋር ይፃፉ';

  @override
  String get summaryHint => 'አንባቢዎችን የሚያገናኝ መግቢያ ወይም ማጠቃለያ ይጻፉ...';

  @override
  String get addTagHint => 'መለያ አክል (አስገባን ተጫን)';

  @override
  String get copyrights => 'የቅጂ መብቶች';

  @override
  String get copyrightType => 'የቅጂ መብት አይነት';

  @override
  String get allRightsReserved => 'ሁሉም መብቶች የተጠበቁ ናቸው።';

  @override
  String get allRightsReservedDesc =>
      'ደራሲው ለዚህ ሥራ ሁሉም መብቶች አሉት. የትኛውም ክፍል ያለፈቃድ ሊባዛ አይችልም።';

  @override
  String get publicDomain => 'የህዝብ ጎራ';

  @override
  String get publicDomainDesc =>
      'ይህ ስራ ከቅጂ መብት ገደቦች የጸዳ ነው። ማንኛውም ሰው ሊጠቀምበት፣ ሊያስተካክለው እና ሊያሰራጭ ይችላል።';

  @override
  String get creativeCommonsAttribution => 'የጋራ ፈጠራ (ባለቤትነት)';

  @override
  String get creativeCommonsAttributionDesc =>
      'ሌሎች ለጸሐፊው ተገቢውን ክብር እስከሰጡ ድረስ ይህን ሥራ ማጋራት እና ማስተካከል ይችላሉ።';

  @override
  String get creativeCommonsNonCommercial => 'የጋራ ፈጠራ (ንግድ ያልሆኑ)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'ሌሎች ይህን ስራ ለንግድ ላልሆኑ ዓላማዎች ብቻ በዱቤ ማጋራት እና ማስተካከል ይችላሉ።';

  @override
  String get copyrightAccept =>
      'የቅጂ መብት ደንቦቹን አንብቤአለሁ እና ታሪኬ የመጀመሪያ እንደሆነ ተስማምቻለሁ።';

  @override
  String get aiRequirementWarning => 'እባክህ ርዕስ፣ ምድብ እና ቢያንስ አንድ ቁምፊ ለ AI አስገባ።';

  @override
  String get aiGenerating => 'AI የታሪኩን መግቢያ እየፃፈው ነው... 🤖';

  @override
  String get introCreated => 'መግቢያ ተፈጠረ! ✨';

  @override
  String get aiNoResponse => 'AI ምላሽ መስጠት አልቻለም።';

  @override
  String get draftManagement => 'ረቂቅ አስተዳደር';

  @override
  String get published => 'ታትሟል';

  @override
  String get completed => 'ተጠናቅቋል';

  @override
  String get storyCompletedMsg =>
      'ታሪክ እንደ ተጠናቀቀ ምልክት ይደረግበታል።\nይህ የሚያሳየው ታሪኩ መጠናቀቁን እና ምንም አዲስ ምዕራፎች አይመጡም.\n\nታሪኩ ወደ \'የተጠናቀቀ\' ትር ይሄዳል።';

  @override
  String get storyContinuingMsg =>
      'ታሪክ እንደ ቀጣይነት ምልክት ይደረግበታል እና ወደ «የቀጠለ» ትር ይንቀሳቀሳል።';

  @override
  String get completeStoryQuestion => 'የተሟላ ታሪክ?';

  @override
  String get continueStoryQuestion => 'ታሪክ ይቀጥል?';

  @override
  String get storyCompletedSuccess => 'ታሪክ ተጠናቀቀ! 🎉';

  @override
  String get storyReactivated => 'ታሪክ እንደገና ነቅቷል።';

  @override
  String get editStoryDetails => 'የታሪክ ዝርዝሮችን ያርትዑ';

  @override
  String get isStoryPaidQuestion => 'ይህ ታሪክ ይከፈላል?';

  @override
  String get publishing => 'በማተም ላይ...';

  @override
  String get storyPublishedSuccess => 'ታሪክ ታትሟል!';

  @override
  String get chapterUpdated => 'ምዕራፍ ዘምኗል!';

  @override
  String get chapterAdded => 'ምዕራፍ ታክሏል።';

  @override
  String get wordCountBonus => '🌟 1000+ ቃላት! የተገኙ ነጥቦች።';

  @override
  String get chapterDeleted => 'ምዕራፍ ተሰርዟል።';

  @override
  String get deleteStoryQuestion => 'ታሪክ ይሰረዝ?';

  @override
  String get deleteStoryWarning =>
      'ይህ እርምጃ ሊቀለበስ አይችልም።\n\n- ታሪክ ከመረጃ ቋት ይሰረዛል።\n- ሁሉም ክፍሎች ይሰረዛሉ.\n- ከአንባቢዎች ቤተ መጻሕፍት ይወገዳል.\n\nኧረ';

  @override
  String get yesDelete => 'አዎ ሰርዝ';

  @override
  String get generalStats => 'አጠቃላይ ስታቲስቲክስ';

  @override
  String get totalWords => 'ጠቅላላ ቃላት';

  @override
  String get totalComments => 'ጠቅላላ አስተያየቶች';

  @override
  String get totalLikes => 'ጠቅላላ መውደዶች';

  @override
  String get readDuration => 'ቆይታ አንብብ';

  @override
  String get chapterInteractionAnalysis => 'የምዕራፍ መስተጋብር ትንተና';

  @override
  String get mostRatedChapter => 'በጣም ደረጃ የተሰጠው ምዕራፍ';

  @override
  String get mostCommentedChapter => 'በጣም አስተያየት የተሰጠበት ምዕራፍ';

  @override
  String get scopeAnalysis => 'ወሰን ትንታኔ';

  @override
  String get longestChapter => 'ረጅሙ ምዕራፍ';

  @override
  String get shortestChapter => 'በጣም አጭር ምዕራፍ';

  @override
  String get noData => 'ምንም ውሂብ የለም';

  @override
  String get noChaptersAdded => 'እስካሁን ምንም ምዕራፍ አልተጨመረም።';

  @override
  String get scheduled => 'መርሐግብር ተይዞለታል';

  @override
  String get publishToAddChapters => 'ምዕራፎችን ለመጨመር መጀመሪያ ታሪክን ያትሙ።';

  @override
  String get writeNewChapter => 'አዲስ ምዕራፍ ጻፍ';

  @override
  String get untitledChapter => 'ርዕስ የሌለው ምዕራፍ';

  @override
  String get editorLoadError => 'የአርታዒ ጭነት ስህተት';

  @override
  String get chapterUpper => 'ምዕራፍ';

  @override
  String get aiWriterAssistant => '✨ AI ጸሐፊ ረዳት';

  @override
  String get continueStory => 'ታሪክ ይቀጥሉ';

  @override
  String get aiContinueDesc => 'ያለፉትን ምዕራፎች ተንትኖ ይቀጥላል።';

  @override
  String get createDraftScene => 'ረቂቅ / ትዕይንት ይፍጠሩ';

  @override
  String get aiDraftDesc => 'ርዕስ እና ገጸ-ባህሪያትን ይስጡ, ትዕይንትን ይፍጠሩ.';

  @override
  String get fixGrammar => 'ሰዋሰው እና ፍሰትን ያስተካክሉ';

  @override
  String get aiFixDesc => 'የአሁኑን ጽሑፍ ያስተካክላል።';

  @override
  String get sceneCreator => 'ትዕይንት ፈጣሪ';

  @override
  String get sceneTopic => 'የትዕይንት ርዕስ / ክስተት';

  @override
  String get sceneTopicHint => 'ለምሳሌ አህመድ ያረጀ ደረት አገኘ...';

  @override
  String get sceneCharacters => 'በትዕይንት ውስጥ ያሉ ገጸ-ባህሪያት';

  @override
  String get sceneCharactersHint => 'ለምሳሌ አህመድ፣ አይሴ...';

  @override
  String get aiReadingHistory => 'ያለፉትን ምዕራፎች በማንበብ እና በመቀጠል... 📖';

  @override
  String get storyContinued => 'ታሪኩ ቀጠለ! ✨';

  @override
  String get turkish => 'ቱርክኛ';

  @override
  String get english => 'እንግሊዝኛ';

  @override
  String get russian => 'ራሽያኛ';

  @override
  String get german => 'ጀርመንኛ';

  @override
  String get french => 'ፈረንሳይኛ';

  @override
  String get spanish => 'ስፓኒሽ';

  @override
  String get italian => 'ጣልያንኛ';

  @override
  String get aiThinking => 'AI እያሰበ ነው... 🤖';

  @override
  String get added => 'ታክሏል።';

  @override
  String get aiResults => 'የ AI ውጤቶች';

  @override
  String get publishingOptions => 'የህትመት አማራጮች';

  @override
  String get publishNow => 'አሁን ያትሙ';

  @override
  String get publishNowDesc => 'ክፍል ወዲያውኑ ይታያል.';

  @override
  String get schedulePublish => 'መርሐግብር ማተም';

  @override
  String get schedulePublishDesc => 'ቀን እና ሰዓት ለመምረጥ ያሸብልሉ።';

  @override
  String get selectDate => 'ቀን ይምረጡ';

  @override
  String get deleteChapter => 'ምዕራፍ ሰርዝ';

  @override
  String get deleteChapterConfirm => 'እርግጠኛ ነዎት ይህን ምዕራፍ መሰረዝ ይፈልጋሉ?';

  @override
  String get draftSaved => 'ረቂቅ ተቀምጧል።';

  @override
  String get editChapter => 'ምዕራፍ አርትዕ';

  @override
  String get newChapter => 'አዲስ ምዕራፍ';

  @override
  String get chapterTitleLabel => 'የምዕራፍ ርዕስ';

  @override
  String wordCount(int count) {
    return '$count ቃላት';
  }

  @override
  String get attention => 'ትኩረት!';

  @override
  String get seederWarning =>
      'ይህ 50 ተጠቃሚዎችን እና በመቶዎች የሚቆጠሩ ታሪኮችን ወደ ዳታቤዝ ያክላል። ይቀጥል?';

  @override
  String get seederSuccess => 'የሙከራ ውሂብ በተሳካ ሁኔታ ተፈጥሯል!';

  @override
  String get fixingData => 'ውሂብ በማስተካከል ላይ... እባክዎ ይጠብቁ።';

  @override
  String get dataFixed => 'ውሂብ በተሳካ ሁኔታ ተስተካክሏል! አሁን መፈለግ ይችላሉ።';

  @override
  String get logoUpdated => 'አርማ ተዘምኗል!';

  @override
  String get logoReset => 'ወደ ነባሪ አርማ ዳግም አስጀምር።';

  @override
  String get paymentSuccess => 'ክፍያ ተሳክቷል።';

  @override
  String get requestRejected => 'ጥያቄ ውድቅ ተደርጓል';

  @override
  String get userVerified => 'ተጠቃሚው ተረጋግጧል! ሰማያዊ ምልክት ተሰጠ።';

  @override
  String get featuredLimitError => 'ለማሳየት 5 መጽሐፍትን ብቻ ማከል ይችላሉ።';

  @override
  String get addedToFeatured => 'መጽሐፍ ወደ ማሳያ ታክሏል!';

  @override
  String get removedFromFeatured => 'መጽሐፍ ከማሳያ ተወግዷል!';

  @override
  String get addNewPackage => 'አዲስ ጥቅል ጨምር';

  @override
  String get editPackage => 'ጥቅል አርትዕ';

  @override
  String get coinAmountHint => 'የሳንቲም መጠን (ለምሳሌ፡ 100)';

  @override
  String get priceHint => 'ዋጋ (ቲኤል) (ለምሳሌ፡ 39.99)';

  @override
  String get deleteConfirmation => 'ማረጋገጫን ሰርዝ';

  @override
  String get packageDeleteWarning => 'ይህ ጥቅል ከመደብር ይወገዳል።';

  @override
  String get adminPanel => 'የአድሚን ፓናል';

  @override
  String get dashboard => 'ዳሽቦርድ';

  @override
  String get sales => 'ሽያጭ';

  @override
  String get payments => 'ክፍያዎች';

  @override
  String get approvals => 'ማጽደቂያዎች';

  @override
  String get store => 'ማከማቻ';

  @override
  String get showcase => 'አሳይ';

  @override
  String get settings => 'ቅንብሮች';

  @override
  String get generalStatus => 'አጠቃላይ ሁኔታ';

  @override
  String get totalRevenue => 'ጠቅላላ ገቢ';

  @override
  String get totalExpense => 'ጠቅላላ ወጪ';

  @override
  String get netProfit => 'የተጣራ ትርፍ';

  @override
  String get totalSales => 'ጠቅላላ ሽያጮች';

  @override
  String get paidRequests => 'የሚከፈልባቸው ጥያቄዎች';

  @override
  String get databaseTools => 'ዳታባሴ መሳሪያዎች';

  @override
  String get createTestData => 'የሙከራ ውሂብ ፍጠር (50 ተጠቃሚዎች)';

  @override
  String get fixData => 'ነባሩን ውሂብ አስተካክል (ቁልፍ ቃላትን አክል)';

  @override
  String get searchNameOrEmail => 'ስም ወይም ኢሜል ይፈልጉ';

  @override
  String get noRecordFound => 'ምንም መዝገብ አልተገኘም።';

  @override
  String get noRequests => 'ምንም ይግባኝ የለም.';

  @override
  String get noPendingRequests => 'ምንም በመጠባበቅ ላይ ያሉ ይግባኞች የሉም።';

  @override
  String get noEmail => 'ኢሜል የለም';

  @override
  String get noPackagesAdd => 'ምንም ጥቅል የለም። አክል (+)';

  @override
  String get codexCoin => 'CODEX ሳንቲም';

  @override
  String get searchBookTitle => 'የመፅሀፍ ርዕስ ፈልግ...';

  @override
  String get bookNotFound => 'መጽሐፍ አልተገኘም።';

  @override
  String showcaseNumber(int number) {
    return 'የማሳያ ቁጥር፡ $number';
  }

  @override
  String get addToShowcase => 'ወደ ማሳያ ጨምር';

  @override
  String get full5of5 => 'ሙሉ (5/5)';

  @override
  String get appearanceLogo => 'መልክ እና አርማ';

  @override
  String get currentLogo => 'የአሁኑ አርማ';

  @override
  String get uploadLogo => 'ሎጎን ይስቀሉ';

  @override
  String get resetToDefault => 'ወደ ነባሪ ዳግም አስጀምር';

  @override
  String logoSize(int size) {
    return 'አርማ መጠን፡${size}px';
  }

  @override
  String get themeColors => 'ጭብጥ ቀለሞች';

  @override
  String get primaryColor => 'ዋና ቀለም';

  @override
  String get backgroundColor => 'የጀርባ ቀለም';

  @override
  String get pickColor => 'ቀለም ይምረጡ';

  @override
  String get editorsChoice => 'የአርታዒ ምርጫ';

  @override
  String get readNow => 'አሁን አንብብ';

  @override
  String get storiesOfTheDay => 'የእለቱ ታሪኮች 📅';

  @override
  String get completedStoriesSection => 'የተጠናቀቁ ታሪኮች ✅';

  @override
  String get codexPicks => 'ኮዴክስ ምርጫዎች ✨';

  @override
  String get immersiveStories => 'መሳጭ ታሪኮች 😲';

  @override
  String get codexOriginals => 'ኮዴክስ ኦሪጅናል';

  @override
  String get popularTrend => 'ታዋቂ እና በመታየት ላይ ያሉ';

  @override
  String get browseCategories => 'ምድቦችን አስስ';

  @override
  String get homeTab => 'ቤት';

  @override
  String get exploreTab => 'ያስሱ';

  @override
  String get writeTab => 'ጻፍ';

  @override
  String get libraryTab => 'ቤተ-መጽሐፍት';

  @override
  String get profileTab => 'መገለጫ';

  @override
  String get codexAiEnabled => 'CODEX AI ነቅቷል።';

  @override
  String get aiRequirementTitle => '💡 የስርዓት መስፈርቶች';

  @override
  String get aiRequirementBody =>
      'ኮዴክስ AI ከታሪክ ገጸ-ባህሪያት ጋር በቅጽበት መስተጋብር የሚፈቅድ ከፍተኛ አፈጻጸም ያለው የማሰብ ችሎታ ነው። ለበለጠ ልምድ፣ የሚከተሉትን ዝርዝሮች እንመክራለን፦';

  @override
  String get aiWarningRisk =>
      '⚠️ ማስጠንቀቂያ፡ ከሚያስፈልጉት በታች ያሉ መሳሪያዎች መዘግየት ወይም ያልተጠበቁ ብልሽቶች ሊያጋጥማቸው ይችላል።';

  @override
  String get aiMinRam => '• ቢያንስ 4GB RAM (6GB+ ይመከራል)';

  @override
  String get aiGpuRequired => '• ጂፒዩ ከOpenCL ድጋፍ ጋር';

  @override
  String get startAiChat => 'AI Chat ጀምር';

  @override
  String get writersOfWeek => 'የሳምንቱ ጸሐፊዎች';

  @override
  String get mostActive => 'በጣም ንቁ';

  @override
  String get continueReading => 'ማንበቡን ቀጥል';

  @override
  String get whereYouLeftOff => 'ያቆምክበት';

  @override
  String get noStories => 'እስካሁን ምንም ታሪኮች የሉም።';

  @override
  String get writersFlow => 'የጸሐፊዎች ፍሰት';

  @override
  String get storyDownloading => 'ታሪክ በማውረድ ላይ...';

  @override
  String get downloadComplete => 'ማውረድ ተጠናቋል!';

  @override
  String get deleteConfirmationTitle => 'ይሰረዝ?';

  @override
  String get deleteConfirmationBody => 'ይህ ታሪክ ከመሣሪያዎ ይሰረዛል።';

  @override
  String get downloadsDeleted => 'ውርዶች ተሰርዘዋል።';

  @override
  String get addedToLibrary => 'ወደ ቤተ-መጽሐፍት ታክሏል!';

  @override
  String get removedFromLibrary => 'ከቤተ-መጽሐፍት ተወግዷል።';

  @override
  String get offlineWarning => 'ምንም ኢንተርኔት እና ታሪክ አልወረደም።';

  @override
  String get offlineSelectChapter => 'ከመስመር ውጭ ሁነታ፡ እባክዎን አንድ ምዕራፍ ይምረጡ።';

  @override
  String get noChapters => 'እስካሁን ምንም ምዕራፎች የሉም።';

  @override
  String get chapter => 'ምዕራፍ';

  @override
  String get chapters => 'ምዕራፎች';

  @override
  String get chapterNotDownloaded => 'ይህ ምዕራፍ አልወረደም!';

  @override
  String get lockedChapter => 'የተቆለፈ ምዕራፍ';

  @override
  String get lockedContentWarning => 'ይህ የኮዴክስ ኦሪጅናል ይዘት ነው። ለማንበብ መክፈት አለብህ።';

  @override
  String get unlock => 'ክፈት';

  @override
  String get unlockCost => 'ዋጋ: 5 ሳንቲሞች';

  @override
  String get chapterUnlockedEnjoy => 'ምዕራፍ ተከፍቷል! ይደሰቱ።';

  @override
  String get insufficientCoins => 'በቂ ያልሆኑ ሳንቲሞች';

  @override
  String get insufficientCoinsBody => 'በቂ ሚዛን የለዎትም። ወደ መደብር ሂድ?';

  @override
  String get goToStore => 'ወደ መደብሩ ይሂዱ';

  @override
  String get tipSent => 'ጠቃሚ ምክር ተልኳል!';

  @override
  String get supportAuthor => 'ደራሲን ይደግፉ';

  @override
  String get supportAuthorBody =>
      'ይህን ታሪክ ከወደዳችሁት ደራሲውን ለመደገፍ ሳንቲም መላክ ትችላላችሁ።';

  @override
  String get likes => 'መውደዶች';

  @override
  String get comments => 'አስተያየቶች';

  @override
  String get views => 'እይታዎች';

  @override
  String get readingTime => 'ደቂቃ አንብብ';

  @override
  String get offlineMode => 'ከመስመር ውጭ ሁነታ';

  @override
  String get storyDownloadedOfflineMsg => 'ይህ ታሪክ ወርዷል። ማንበብ መጀመር ትችላለህ።';

  @override
  String get deleteOfflineData => 'ታሪክ ሰርዝ (ከመስመር ውጭ ውሂብ)';

  @override
  String get noInternetOrStoryNotFound => 'ምንም በይነመረብ ወይም ታሪክ አልተገኘም።';

  @override
  String get author => 'ደራሲ';

  @override
  String get noSummary => 'ምንም ማጠቃለያ የለም።';

  @override
  String get summary => 'ማጠቃለያ';

  @override
  String get characters => 'ጀግኖች';

  @override
  String get adultWarning => 'አዋቂ (18+)';

  @override
  String get general => 'አጠቃላይ';

  @override
  String get copyrightUnknown => 'የቅጂ መብት አልታወቀም።';

  @override
  String get startReading => 'ማንበብ ጀምር';

  @override
  String get youMayAlsoLike => 'እርስዎም ሊወዱት ይችላሉ';

  @override
  String get cost5Coins => 'ዋጋ: 5 ሳንቲሞች';

  @override
  String get chapterUnlockedMsg => 'ምዕራፍ ተከፍቷል! ይደሰቱ።';

  @override
  String get tipSentMsg => 'ጠቃሚ ምክር ተልኳል!';

  @override
  String get downloadCompleteMsg => 'ማውረድ ተጠናቋል!';

  @override
  String get insufficientBalance => 'በቂ ያልሆነ ሚዛን';

  @override
  String get tipSentSuccess => 'ጠቃሚ ምክር ተልኳል! 🎉';

  @override
  String get chapterLockedTitle => 'ምዕራፍ ተቆልፏል';

  @override
  String get chapterLockedDesc => 'ለማንበብ ይህን የኮዴክስ ኦሪጅናል ምዕራፍ መክፈት አለብህ።';

  @override
  String get unlockWith5Coins => 'በ 5 ሳንቲሞች ይክፈቱ';

  @override
  String get addInlineComment => 'የመስመር ላይ አስተያየት ያክሉ';

  @override
  String get commentedText => 'አስተያየት የተሰጠበት ጽሑፍ፡-';

  @override
  String get yourComment => 'የእርስዎ አስተያየት፡-';

  @override
  String get writeYourOpinion => 'አስተያየትዎን ይፃፉ…';

  @override
  String get saveComment => 'አስተያየት አስቀምጥ';

  @override
  String get inlineCommentSaved => 'የመስመር ላይ አስተያየት ተቀምጧል!';

  @override
  String get chapterComments => 'ምዕራፍ አስተያየቶች';

  @override
  String get inlineComments => 'የመስመር ላይ አስተያየቶች';

  @override
  String get beFirstToComment => 'አስተያየት ለመስጠት የመጀመሪያው ይሁኑ!';

  @override
  String get noInlineComments =>
      'እስካሁን ምንም የመስመር ላይ አስተያየቶች የሉም። አንድ ለመጨመር ጽሑፍ ይምረጡ!';

  @override
  String get writeChapterComment => 'አስተያየትህን ጻፍ...';

  @override
  String get commentSent => 'አስተያየት ተልኳል!';

  @override
  String get appearanceSettings => 'የመልክ ቅንብሮች';

  @override
  String get theme => 'ጭብጥ';

  @override
  String get dayTheme => 'ቀን';

  @override
  String get sepiaTheme => 'ሴፒያ';

  @override
  String get nightTheme => 'ምሽት';

  @override
  String get fontSize => 'የቅርጸ ቁምፊ መጠን';

  @override
  String get fontType => 'የፊደል ዓይነት';

  @override
  String get defaultFont => 'ነባሪ';

  @override
  String get serifFont => 'ሰሪፍ';

  @override
  String get monospaceFont => 'ሞኖስፔስ';

  @override
  String get supportWriterTitle => 'የድጋፍ ጸሐፊ 🎁';

  @override
  String get supportWriterDesc => 'ደራሲውን ለማመስገን ሳንቲሞችን ይላኩ።';

  @override
  String get editProfile => 'መገለጫን አርትዕ';

  @override
  String get setProfilePic => 'የመገለጫ ሥዕል አዘጋጅ';

  @override
  String get setCoverPic => 'የሽፋን ስዕል አዘጋጅ';

  @override
  String get usernameError => 'የተጠቃሚ ስም ቢያንስ 4 ቁምፊዎች እና ባዶ ቦታ መሆን የለበትም።';

  @override
  String get basicInfo => 'መሰረታዊ መረጃ';

  @override
  String get displayName => 'ስም አሳይ';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'ባዮ';

  @override
  String get details => 'ዝርዝሮች';

  @override
  String get location => 'LOCATION';

  @override
  String get birthDateLabel => 'የልደት ቀን (ቀን-ወወ-ዓዓዓ)';

  @override
  String get writingStyle => 'የአጻጻፍ ስልት';

  @override
  String get website => 'ድህረ ገጽ';

  @override
  String get favGenre => 'ተወዳጅ ዘውግ';

  @override
  String get updateFullStory => 'ሙሉ ታሪክን አዘምን';

  @override
  String get updated => 'ተዘምኗል!';

  @override
  String get writerWallet => 'ጸሐፊ Wallet 💰';

  @override
  String get pleaseLogin => 'እባክዎ ይግቡ።';

  @override
  String get walletNotFound => 'የኪስ ቦርሳ ውሂብ አልተገኘም።';

  @override
  String get activateWallet => 'Walletን ያንቁ';

  @override
  String get totalEarnings => 'ጠቅላላ ገቢዎች';

  @override
  String get earned => 'የተገኘ';

  @override
  String get commission => 'ኮሚሽን';

  @override
  String get net => 'መረቡ';

  @override
  String get withdrawMoney => 'ገንዘብ ማውጣት';

  @override
  String get lastTransactions => 'የመጨረሻ ግብይቶች';

  @override
  String get noTransactions => 'እስካሁን ምንም ግብይቶች የሉም።';

  @override
  String get boughtChapter => 'ምዕራፍ ገዛ';

  @override
  String get withdrawalRequest => 'የመውጣት ጥያቄ';

  @override
  String withdrawableAmount(double amount) {
    return 'ሊወጣ የሚችል፡ $amount ₺';
  }

  @override
  String get fullName => 'ሙሉ ስም';

  @override
  String get iban => 'አይባን';

  @override
  String get amountTL => 'መጠን (ቲኤል)';

  @override
  String get submitRequest => 'ጥያቄ አስገባ';

  @override
  String get requestReceived => 'የመውጣት ጥያቄ ተቀብሏል!';

  @override
  String get newFollower => 'አዲስ ተከታይ 🎉';

  @override
  String get startedFollowingYou => 'አንተን መከተል ጀመረ!';

  @override
  String get unfollow => 'ተከተል';

  @override
  String get follow => 'ተከተል';

  @override
  String get weeklyRank => 'ሳምንታዊ ደረጃ';

  @override
  String youAreRanked(int rank) {
    return 'እርስዎ #$rank ደረጃ አግኝተዋል';
  }

  @override
  String get readingStats => 'የንባብ ስታቲስቲክስ';

  @override
  String get words => 'ቃላት';

  @override
  String get books => 'መጽሐፍት';

  @override
  String get points => 'ነጥቦች';

  @override
  String get streak => 'ዥረት';

  @override
  String get badgeCollection => 'ባጅ መሰብሰብ';

  @override
  String get favGenres => 'ተወዳጅ ዘውጎች';

  @override
  String get viewTable => 'ጠረጴዛን ይመልከቱ';

  @override
  String get stories => 'ታሪኮች';

  @override
  String get boards => 'ቦርዶች';

  @override
  String get achievements => 'ስኬቶች';

  @override
  String get about => 'ስለ';

  @override
  String get addNewPhoto => 'አዲስ ፎቶ ጨምር';

  @override
  String get uploading => 'በመስቀል ላይ...';

  @override
  String get boardEmpty => 'ቦርድ ባዶ';

  @override
  String get sharePhoto => 'ፎቶ አጋራ';

  @override
  String get writeDescription => 'መግለጫ ጻፍ...';

  @override
  String get fastUploadStarted => 'ፈጣን ጭነት ተጀመረ...';

  @override
  String get success => 'ስኬት!';

  @override
  String get deletePhotoWarning => 'ይህ ፎቶ ከቦርድዎ እስከመጨረሻው ይሰረዛል።';

  @override
  String get photoDeleted => 'ፎቶ ተሰርዟል።';

  @override
  String get wordHunter => 'ቃል አዳኝ';

  @override
  String get chapterBeast => 'ምዕራፍ አውሬ';

  @override
  String get masterWriter => 'ዋና ጸሐፊ';

  @override
  String get wordWizard => 'የቃል አዋቂ';

  @override
  String get commentator => 'አስተያየት ሰጪ';

  @override
  String get critic => 'ትችት';

  @override
  String get phenomenon => 'PHENOMON';

  @override
  String get explorer => 'ኤክስፕሎረር';

  @override
  String get streakCatcher => 'ስትሪክ ካቸር';

  @override
  String get librarian => 'ሊብራሪያን';

  @override
  String noStoriesInCat(String category) {
    return 'በ\'$category\' ውስጥ ምንም ታሪኮች የሉም።';
  }

  @override
  String get messages => 'መልዕክቶች';

  @override
  String get noMessagesYet => 'እስካሁን ምንም መልዕክቶች የሉም።';

  @override
  String get searchUser => 'ተጠቃሚን ፈልግ...';

  @override
  String get userNotFound => 'ተጠቃሚ አልተገኘም።';

  @override
  String get noChatHistory => 'ታሪክ የለም። ሰላም በሉ! 👋';

  @override
  String get photoMessage => '📷 ፎቶ';

  @override
  String get writeMessage => 'መልእክት ጻፍ...';

  @override
  String get rooms => 'ክፍሎች';

  @override
  String get pinnedMessages => 'የተሰኩ መልዕክቶች';

  @override
  String slowModeHint(int count) {
    return 'የዝግታ ሁነታ ንቁ (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'መልዕክት በ$roomName...';
  }

  @override
  String get searchMessagesHint => 'በመልእክቶች ውስጥ ይፈልጉ…';

  @override
  String get channelType => 'የሰርጥ አይነት';

  @override
  String get generalChannel => 'አጠቃላይ (ሁሉም ሰው መለጠፍ ይችላል)';

  @override
  String get announcementChannel => 'የማስታወቂያ ቻናል';

  @override
  String get onlyAdminsCanPost => 'መለጠፍ የሚችሉት አስተዳዳሪዎች ብቻ ናቸው።';

  @override
  String get channelName => 'የሰርጥ ስም';

  @override
  String get readingBuddy => 'ጓደኛ ማንበብ';

  @override
  String get matchModeClosed => 'የማመሳሰል ሁነታ ተዘግቷል።';

  @override
  String get matchModeDesc =>
      'ከእርስዎ ጋር ተመሳሳይ መጽሐፍትን የሚያነቡ ሰዎችን ለማግኘት የግጥሚያ ስርዓትን ያንቁ።\n\nየእርስዎ ፎቶዎች እና ፍላጎቶች እንደ ካርድዎ ሆነው ያገለግላሉ።';

  @override
  String get startMatching => 'ማዛመድን ጀምር';

  @override
  String get whoAreYouLookingFor => 'ማንን ነው የምትፈልገው?';

  @override
  String get everyone => 'ሁሉም ሰው';

  @override
  String get matchFound => '🔥 ግጥሚያ ተገኝቷል!';

  @override
  String matchedWith(String name) {
    return 'ከ$name ጋር ተመሳስለዋል!';
  }

  @override
  String get startChattingDesc => 'በመልእክቶች ማያ ገጽ ውስጥ ማውራት መጀመር ትችላለህ።';

  @override
  String get keepSwiping => 'ማወዛወዝዎን ይቀጥሉ';

  @override
  String get writeMessageBtn => 'መልእክት ጻፍ';

  @override
  String get noOneLeft => 'ለአሁን ምንም ተዛማጅ የለም።';

  @override
  String noOneInCat(String category) {
    return 'በ$category ውስጥ ማንም አልተገኘም።';
  }

  @override
  String get resetHistoryRetry => 'ታሪክን ዳግም አስጀምር እና እንደገና ሞክር';

  @override
  String get sameBookReason => 'ተመሳሳይ መጽሐፍ ማንበብ 📖';

  @override
  String get commonInterestsReason => 'የጋራ ፍላጎቶች 🎭';

  @override
  String get discoverNewReason => 'አዲስ ሰው ያግኙ 👋';

  @override
  String get myLibrary => 'የእኔ ቤተ-መጽሐፍት';

  @override
  String get downloads => 'ውርዶች';

  @override
  String get libraryEmpty => 'ቤተ መፃህፍት ባዶ ነው።\nከአስሱ ታሪኮችን ያክሉ!';

  @override
  String get downloadsEmpty => 'ምንም ውርዶች የሉም።\nከታሪክ ዝርዝሮች ማውረድ ይችላሉ።';

  @override
  String get deletingAllNotifications => 'ሁሉንም ማሳወቂያዎች በመሰረዝ ላይ...';

  @override
  String get noNotificationsToDelete => 'የሚሰረዙ ማሳወቂያዎች የሉም።';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count ማሳወቂያዎች ተሰርዘዋል።';
  }

  @override
  String deleteError(String error) {
    return 'በመሰረዝ ላይ ስህተት፦ $error';
  }

  @override
  String get notifications => 'ማሳወቂያዎች';

  @override
  String get deleteAllConfirm => 'ሁሉንም ሰርዝ';

  @override
  String get deleteAllWarning => 'ሁሉም ማሳወቂያዎች ይሰረዛሉ። ኧረ';

  @override
  String get profileInfoMissing => 'የመገለጫ መረጃ ይጎድላል። የማሳወቂያ ምዝገባ ስህተት።';

  @override
  String get noNotifications => 'እስካሁን ምንም ማሳወቂያዎች የሉም።';

  @override
  String get newChapterPrefix => 'አዲስ ምዕራፍ፡-';

  @override
  String get newInlineCommentTitle => 'አዲስ የመስመር ላይ አስተያየት 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name በመረጣችሁ ላይ አስተያየት ሰጥቷል።';
  }

  @override
  String get deleteAccountWarning =>
      'በ30 ቀናት ውስጥ ከገቡ መለያዎን ወደነበረበት መመለስ ይችላሉ።\nከ30 ቀናት በኋላ ሁሉም ውሂብ በቋሚነት ይሰረዛል።';

  @override
  String get continueBtn => 'ቀጥል';

  @override
  String get securityCheck => 'የደህንነት ማረጋገጫ';

  @override
  String get enterPasswordConfirm => 'ለማረጋገጥ እባክዎ የይለፍ ቃል ያስገቡ።';

  @override
  String get verificationRequest => 'የማረጋገጫ ጥያቄ';

  @override
  String get verificationRequestDesc =>
      'መለያዎ የመጀመሪያ እና ታዋቂ መሆኑን አረጋግጠዋል?\n\nጥያቄ በአስተዳዳሪ ፓነል ውስጥ ይፈጠራል።';

  @override
  String get submitApplication => 'ማመልከቻ አስገባ';

  @override
  String get applicationSent => 'መተግበሪያ በተሳካ ሁኔታ ተልኳል!';

  @override
  String get verifiedAccount => 'የተረጋገጠ መለያ';

  @override
  String get applicationUnderReview => 'ትግበራ በግምገማ ላይ';

  @override
  String get requestVerification => 'ማረጋገጫ ጠይቅ';

  @override
  String get account => 'መለያ';

  @override
  String get logout => 'ውጣ';

  @override
  String get codexStore => 'ኮዴክስ መደብር 💎';

  @override
  String get webPaymentNotSupported => 'የድር ክፍያ አይደገፍም።';

  @override
  String get useMobileForCoins =>
      'ሳንቲሞችን ለመግዛት ወይም ማስታወቂያዎችን ለመመልከት የሞባይል መተግበሪያችንን ይጠቀሙ።';

  @override
  String get paymentFailed => 'ክፍያ አልተሳካም።';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'ስኬት! $amount ሳንቲሞች ተጭነዋል።';
  }

  @override
  String get freeCoin => 'ነፃ ሳንቲም';

  @override
  String get watchAdEarnCoin => 'ማስታወቂያ ይመልከቱ፣ 1 ሳንቲም ያግኙ!';

  @override
  String get watch => 'ይመልከቱ';

  @override
  String get googlePlayPackages => 'Google Play ጥቅሎች';

  @override
  String get appStorePackages => 'የመተግበሪያ መደብር ጥቅሎች';

  @override
  String get productNotFound => 'ምርት አልተገኘም።';

  @override
  String get storeConnectionFailed => 'የመደብር ግንኙነት አልተሳካም።';

  @override
  String get leaderboard => 'መሪ ሰሌዳ 🏆';

  @override
  String get metricWord => 'ቃል';

  @override
  String get metricRating => 'ደረጃ መስጠት';

  @override
  String get metricFollower => 'ተከታይ';

  @override
  String shareImageText(String url) {
    return 'ይህንን በኮዴክስ መተግበሪያ ላይ ይመልከቱ፡ $url';
  }

  @override
  String get ended => 'አልቋል';

  @override
  String get continueReadingBtn => 'ማንበቡን ይቀጥሉ';

  @override
  String get newMatchGreeting => 'ግጥሚያ ነው! ሰላም በሉ 👋';

  @override
  String get ongoing => 'በመካሄድ ላይ';

  @override
  String get newStory => 'አዲስ ታሪክ';

  @override
  String get categorySelectLabel => 'የምድብ ምርጫ';

  @override
  String get youngAdult => 'ወጣት አዋቂ';

  @override
  String get newAdult => 'አዲስ አዋቂ';

  @override
  String get adult => 'አዋቂ';

  @override
  String get createStoryTitle => 'ታሪክ ፍጠር';

  @override
  String get createButton => 'ፍጠር';

  @override
  String get coverSelect => 'ሽፋን ይምረጡ';

  @override
  String get pickCategory => 'ምድብ ይምረጡ';

  @override
  String get addCharacterLabel => 'ቁምፊ ያክሉ';

  @override
  String get targetAudienceLabel => 'የዒላማ ታዳሚዎች';

  @override
  String get descriptionIntroLabel => 'መግቢያ / መግለጫ';

  @override
  String get aiIntroButton => 'መግቢያን ከ AI ጋር ይፃፉ';

  @override
  String get introHint => 'ታሪክህን በአጭሩ አስተዋውቀው...';

  @override
  String get addTagLabel => 'መለያ አክል';

  @override
  String get copyrightsLabel => 'የቅጂ መብቶች';

  @override
  String get copyrightTypeLabel => 'የቅጂ መብት አይነት';

  @override
  String get copyrightAcceptLabel => 'የቅጂ መብቶችን እና ደንቦችን እቀበላለሁ።';

  @override
  String get searchHint => 'መጽሐፍ፣ ርዕስ ወይም መለያ ይፈልጉ...';

  @override
  String categorySearchHint(String categoryName) {
    return 'በ$categoryName ውስጥ ይፈልጉ...';
  }

  @override
  String get works => 'ይሰራል';

  @override
  String get woman => 'ሴት';

  @override
  String get man => 'ሰው';

  @override
  String get startChatting => 'መወያየት ጀምር';

  @override
  String get matchScreenTitle => 'ተዛማጅ ማያ';

  @override
  String get filter => 'አጣራ';

  @override
  String get noMatchesLeft => 'ምንም ተዛማጅ አልቀረም።';

  @override
  String noMatchesFilter(String gender) {
    return 'በ$gender ውስጥ ምንም ተዛማጅ የለም';
  }

  @override
  String get resetHistory => 'ታሪክን ዳግም አስጀምር';

  @override
  String get notSpecified => 'አልተገለጸም።';

  @override
  String get catAction => 'ድርጊት';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'ዲስቶፒያን';

  @override
  String get catFantasy => 'ምናባዊ';

  @override
  String get catTeen => 'የወጣቶች ልብ ወለድ';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'ትሪለር';

  @override
  String get catMystery => 'ምስጢር';

  @override
  String get catHorror => 'አስፈሪ';

  @override
  String get catWerewolf => 'ወረዎልፍ';

  @override
  String get catNonFiction => 'ልቦለድ ያልሆነ';

  @override
  String get catHumor => 'ቀልድ';

  @override
  String get catParanormal => 'ፓራኖርማል';

  @override
  String get catRomance => 'የፍቅር ጓደኝነት';

  @override
  String get catSpiritual => 'መንፈሳዊ';

  @override
  String get catPoetry => 'ግጥም';

  @override
  String get catHistorical => 'ታሪካዊ ልቦለድ';

  @override
  String get catVampire => 'ቫምፓየር';

  @override
  String get catLiterary => 'ስነ-ጽሑፋዊ ልቦለድ';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'ድራማ';

  @override
  String get catFuturistic => 'የወደፊቱ ጊዜ';

  @override
  String get catClassics => 'ክላሲኮች';

  @override
  String get catBiography => 'የህይወት ታሪክ';

  @override
  String get catPhilosophy => 'ፍልስፍና';

  @override
  String get catNovella => 'novella';

  @override
  String get cantStopReading => 'ማንበብ ማቆም አልተቻለም';

  @override
  String get home => 'ቤት';

  @override
  String get explore => 'ያስሱ';

  @override
  String get write => 'ጻፍ';

  @override
  String get library => 'ቤተ መፃህፍት';

  @override
  String get profile => 'መገለጫ';

  @override
  String get writersOfTheWeek => 'የሳምንቱ ፀሐፊዎች';

  @override
  String get downloaded => 'ወርዷል';

  @override
  String get emptyLibrary => 'ቤተ መፃህፍቱ ባዶ ነው። ከአስስ አዲስ ታሪኮችን ያክሉ።';

  @override
  String get emptyDownloads => 'እስካሁን ምንም ወሬ አልወረደም።';

  @override
  String get sendTip => 'ጠቃሚ ምክር ላክ';

  @override
  String get profileTitle => 'መገለጫ';

  @override
  String get followers => 'ተከታዮች';

  @override
  String get following => 'በመከተል ላይ';

  @override
  String get readingLists => 'ስብስቦች';

  @override
  String get aboutMe => 'ስለ እኔ';

  @override
  String get joined => 'ተቀላቅሏል።';

  @override
  String get logOut => 'ውጣ';

  @override
  String get deleteAccount => 'መለያ ሰርዝ';

  @override
  String get noWorksYet => 'እስካሁን ምንም የተጋሩ ስራዎች የሉም።';

  @override
  String get noReadingLists => 'እስካሁን ምንም የንባብ ዝርዝሮች አልተፈጠሩም።';

  @override
  String get editProfileTitle => 'መገለጫ አርትዕ';

  @override
  String get changeProfilePhoto => 'የመገለጫ ፎቶ ቀይር';

  @override
  String get changeCoverPhoto => 'የሽፋን ፎቶ ቀይር';

  @override
  String get enterUsername => 'የተጠቃሚ ስም አስገባ';

  @override
  String get bioHint => 'እራስዎን በአጭሩ ይግለጹ…';

  @override
  String get websiteHint => 'ድር ጣቢያ ወይም ማህበራዊ ሚዲያ አገናኝ';

  @override
  String get locationHint => 'ከተማ ፣ ሀገር';

  @override
  String get saveChanges => 'ለውጦችን ያስቀምጡ';

  @override
  String get profileUpdated => 'መገለጫ በተሳካ ሁኔታ ዘምኗል!';

  @override
  String get uploadingImage => 'ምስል በመስቀል ላይ...';

  @override
  String get imageUploadError => 'ምስል በመስቀል ላይ ስህተት።';

  @override
  String get enterValidUrl => 'እባክህ የሚሰራ URL አስገባ።';

  @override
  String get createdBoards => 'የተፈጠሩ ሰሌዳዎች';

  @override
  String get earnedBadges => 'የተገኙ ባጆች';

  @override
  String get totalPoints => 'ጠቅላላ ነጥቦች';

  @override
  String get userBio => 'የተጠቃሚ ባዮ';

  @override
  String get noBadgesYet => 'እስካሁን ምንም ባጅ አልተገኘም።';

  @override
  String get supportButton => 'ድጋፍ';

  @override
  String get sendGift => 'ስጦታ ላክ';

  @override
  String get gift => 'ስጦታ';

  @override
  String get supportConfirmTitle => 'የድጋፍ ጸሐፊ';

  @override
  String get supportConfirmMsg => 'ይህንን ታሪክ ለመደገፍ ሳንቲም መላክ ይፈልጋሉ?';

  @override
  String get giftSentThanks => 'ስለ ድጋፍዎ እናመሰግናለን! 🎁';

  @override
  String get onlineStatus => 'በመስመር ላይ';

  @override
  String get offlineStatus => 'ከመስመር ውጭ';

  @override
  String get typingStatus => 'በመተየብ ላይ...';

  @override
  String lastSeen(String time) {
    return 'መጨረሻ የታየው፡$time';
  }

  @override
  String get typeSomething => 'የሆነ ነገር ይተይቡ...';

  @override
  String get deleteChatTitle => 'ውይይትን ሰርዝ';

  @override
  String get deleteChatConfirm => 'ይህ ውይይት እስከመጨረሻው ይሰረዛል። ኧረ';

  @override
  String get blockUserTitle => 'ተጠቃሚን አግድ';

  @override
  String get blockUserConfirm => 'እርግጠኛ ነዎት ይህን ተጠቃሚ ማገድ ይፈልጋሉ?';

  @override
  String get muteNotifications => 'ማሳወቂያዎችን ድምጸ-ከል አድርግ';

  @override
  String get unmuteNotifications => 'የማሳወቂያዎችን ድምጸ-ከል አንሳ';

  @override
  String get yesterday => 'ትናንት';

  @override
  String get audioMessage => 'የድምጽ መልእክት';

  @override
  String get videoMessage => 'ቪዲዮ';

  @override
  String get fileMessage => 'ፋይል';

  @override
  String get markAllRead => 'ሁሉንም እንደተነበቡ ምልክት ያድርጉበት';

  @override
  String get clearAll => 'ሁሉንም አጽዳ';

  @override
  String get notificationSettings => 'የማሳወቂያ ቅንብሮች';

  @override
  String newFollowerNotif(String name) {
    return '$name አንተን መከተል ጀምሯል።';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name ታሪክህን ወደውታል፡$name';
  }

  @override
  String commentedNotif(String name) {
    return '$name በታሪክዎ ላይ አስተያየት ሰጥቷል።';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'አዲስ ምዕራፍ';
  }

  @override
  String get systemMessage => 'የስርዓት መልእክት';

  @override
  String get earlier => 'ቀደም ብሎ';

  @override
  String get newNotif => 'አዲስ';

  @override
  String get monthlyRank => 'ወርሃዊ ደረጃ';

  @override
  String get allTimeRank => 'ሁል ጊዜ';

  @override
  String get topWriters => 'ከፍተኛ ጸሐፊዎች';

  @override
  String get topReaders => 'ከፍተኛ አንባቢዎች';

  @override
  String get rankColumn => 'ደረጃ';

  @override
  String get scoreColumn => 'ነጥብ';

  @override
  String get userColumn => 'ተጠቃሚ';

  @override
  String get retention => 'ማቆየት።';

  @override
  String get audience => 'ታዳሚዎች';

  @override
  String get avgReadingTime => 'አማካኝ የንባብ ጊዜ';

  @override
  String get readerRetention => 'አንባቢ ማቆየት።';

  @override
  String get ageGroups => 'የዕድሜ ቡድኖች';

  @override
  String get dailyReadsTitle => 'ዕለታዊ ንባብ (ያለፉት 14 ቀናት)';

  @override
  String get noDailyData => 'እስካሁን ምንም ዕለታዊ ውሂብ የለም።';

  @override
  String get dailyDataDesc => 'ማንበብ ሲጀምር ቀን ላይ የተመሰረተ ግራፍ ያያሉ።';

  @override
  String get noReadingData => 'እስካሁን ምንም የማንበብ ውሂብ የለም።';

  @override
  String get readingDataDesc => 'አንባቢዎች ምዕራፎችን ሲያነቡ ግራፍ ይታያል።';

  @override
  String get realReadingStats => 'እውነተኛ የንባብ ስታቲስቲክስ በምዕራፍ';

  @override
  String get noAudienceData => 'በቂ የተመልካች መረጃ የለም።';

  @override
  String get audienceDataDesc => 'ታዳሚ ሲጨምር ውሂብ ይታያል።';

  @override
  String get writerSubscription => 'የጸሐፊ ምዝገባ';

  @override
  String get subscribe => 'ሰብስክራይብ ያድርጉ';

  @override
  String get subscribed => 'ተመዝግቧል';

  @override
  String subscriptionInfo(int amount) {
    return 'የደንበኝነት ምዝገባ: $amount ሳንቲሞች / በወር';
  }

  @override
  String get subscribeConfirm => 'መመዝገብ ትፈልጋለህ?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'በየወሩ በመመዝገብ ደራሲ $nameን ይደግፉ።\n\nዋጋ፡ $name ሳንቲሞች';
  }

  @override
  String get insufficientCoinsSub => 'በቂ ያልሆነ ሚዛን. ወደ መደብር ሂድ?';

  @override
  String get subscriptionSuccess => 'በተሳካ ሁኔታ ተመዝግበዋል!';

  @override
  String get subscriptionRevenue => 'ከገቢ ጥቅም ተጠቃሚ መሆን';

  @override
  String get shareQuote => 'ጥቅስ አጋራ';

  @override
  String get shareAsImage => 'እንደ ምስል አጋራ';

  @override
  String get shareOnInstagram => 'አጋራ';

  @override
  String quoteFromStory(String storyTitle) {
    return 'ጥቅስ ከ$storyTitle...';
  }

  @override
  String get codexOriginal => 'ኮዴክስ ኦሪጅናል';

  @override
  String get subscriptionApply => 'የተመዝጋቢ ደራሲ መተግበሪያ';

  @override
  String get subscriptionActive => 'የደንበኝነት ምዝገባ ንቁ';

  @override
  String get subscriptionPending => 'የደንበኝነት ምዝገባ ማመልከቻ በመጠባበቅ ላይ';

  @override
  String get subscriptionDialogTitle => 'የደንበኝነት ምዝገባ ማመልከቻ';

  @override
  String get subscriptionRequirementMsg =>
      'ገቢ ለማግኘት እና ምዝገባዎችን ለመክፈት የሚከተሉትን ማሟላት አለብዎት:';

  @override
  String get subscriptionRequirement1 => 'ቢያንስ 1 መጽሐፍ ያትሙ';

  @override
  String get subscriptionRequirement2 => '10,000 አጠቃላይ ንባብ';

  @override
  String get verificationRequirement3 => '1,000 ተከታዮች';

  @override
  String get verificationRequirementMsg => 'ለተረጋገጠ ባጅ (ሰማያዊ ምልክት) ማሟላት አለቦት፡-';

  @override
  String get verificationApply => 'የመለያ ማረጋገጫ ማመልከቻ';

  @override
  String get verificationPending => 'የማረጋገጫ ማመልከቻ በመጠባበቅ ላይ';

  @override
  String get verificationActive => 'የተረጋገጠ መለያ';

  @override
  String get sendApplication => 'ማመልከቻ አስገባ';

  @override
  String get cleanupFeatured => 'ትክክል ያልሆኑ ግቤቶችን አጽዳ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'የጸዱ $count ልክ ያልሆኑ ግቤቶች።';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'ለ$name ይመዝገቡ!';
  }

  @override
  String get subscribeBenefit => 'ልዩ ይዘት ይድረሱ እና ደራሲዎን ይደግፉ።';

  @override
  String get startSubscription => 'ምዝገባ ጀምር';

  @override
  String get searchPlaceholder => 'መጽሐፍን ወይም ደራሲን ይፈልጉ...';

  @override
  String get noResultsFound => 'ምንም ውጤቶች አልተገኙም።';

  @override
  String get offlineSyncError => 'ከመስመር ውጭ የውሂብ ማመሳሰል አልተሳካም።';

  @override
  String get minWithdrawLimit => 'ዝቅተኛ የማውጣት ገደብ';

  @override
  String get minWithdrawLimitShort => 'ደቂቃ ማውጣት';

  @override
  String get insufficientLimit => 'በቂ ያልሆነ ገደብ';

  @override
  String get giftAndSales => 'ስጦታዎች እና የምዕራፍ ሽያጭ';

  @override
  String get subscriptionEarnings => 'የደንበኝነት ምዝገባ ገቢዎች';

  @override
  String get grossEarnings => 'ጠቅላላ ገቢ፡-';

  @override
  String get deductionRate => 'የመቀነስ መጠን፡-';

  @override
  String get netEarnings => 'የተጣራ ገቢ፡';

  @override
  String get subscriptionIncome => 'የደንበኝነት ምዝገባ ገቢ';

  @override
  String get chapterSaleIncome => 'ምዕራፍ የሽያጭ ገቢ';

  @override
  String get unknownReader => 'ያልታወቀ አንባቢ';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet መታወቂያ';

  @override
  String get sponsoredAd => 'ስፖንሰር የተደረገ ማስታወቂያ';

  @override
  String get adDescription => 'ፕሪሚየም በማግኘት ማስታወቂያዎችን ያስወግዱ!';

  @override
  String get lookNow => 'አሁን ያረጋግጡ';

  @override
  String crossedPathMsg(String roadName) {
    return '$roadName ላይ መንገድ አቋርጠዋል';
  }

  @override
  String get reportUser => 'ተጠቃሚን ሪፖርት አድርግ';

  @override
  String get reportReasonDesc => 'እባክዎን ምክንያትዎን ይግለጹ፡-';

  @override
  String get reason => 'ምክንያት...';

  @override
  String get userUnblocked => 'ተጠቃሚው ታግዷል።';

  @override
  String get youBlockedThisUser => 'ይህን ተጠቃሚ አግደውታል። መልእክት መላክ አልተቻለም።';

  @override
  String get editMessage => 'አርትዕ';

  @override
  String get deleteMessage => 'መልእክት ሰርዝ';

  @override
  String get replyMessage => 'መልስ';

  @override
  String get messageDeleted => 'ይህ መልእክት ተሰርዟል።';

  @override
  String get messageEdited => '(የተስተካከለ)';

  @override
  String get you => 'አንተ';

  @override
  String get privacyPolicyTitle => 'የግላዊነት ፖሊሲ';

  @override
  String get termsOfUseTitle => 'የአጠቃቀም ውል';

  @override
  String get privacyPolicyContent =>
      'የግላዊነት ፖሊሲ እና የውሂብ ጥበቃ\nመጨረሻ የተሻሻለው፡ ዲሴምበር 27፣ 2025\n\n1. መግቢያ\nኮዴክስ (\"መተግበሪያ\", \"እኛ\") የተጠቃሚዎቻችንን ግላዊነት ለመጠበቅ ቁርጠኛ ነው (\"ተጠቃሚ\", \"እርስዎ\"). ይህ የግላዊነት ፖሊሲ የሞባይል አፕሊኬሽን ሲጠቀሙ የግል መረጃዎ እንዴት እንደሚሰበሰብ፣ እንደሚቀነባበር፣ እንደሚከማች እና እንደሚጋራ በዝርዝር ያብራራል።\n\n2. ውሂብ ተሰብስቧል\nአገልግሎቶቻችንን ለማቅረብ እና ለማሻሻል የሚከተሉትን የመረጃ አይነቶች እንሰበስባለን፡\n\nሀ. ያቀረቡት መረጃ፡-\n• የመለያ መረጃ፡ የኢሜል አድራሻ፣ የተጠቃሚ ስም፣ የይለፍ ቃል (የተመሰጠረ) እና የመገለጫ ፎቶ በምዝገባ ወቅት የቀረበ።\n• የተጠቃሚ ይዘት (UGC)፡ የተፃፉ ታሪኮች፣ መጽሃፎች፣ የምዕራፍ ይዘት፣ አስተያየቶች፣ የመስመር ውስጥ አስተያየቶች እና የንባብ ዝርዝሮች ተፈጥረዋል።\n• ግንኙነት፡ ከድጋፍ ቡድናችን ጋር ያለ ግንኙነት።\n\nለ. በራስ-ሰር የተሰበሰበ መረጃ፡-\n• የመሣሪያ መረጃ፡ የመሣሪያ ሞዴል፣ የስርዓተ ክወና ስሪት፣ ልዩ የመሣሪያ መለያዎች (የመሣሪያ መታወቂያ)፣ አይፒ አድራሻ።\n• የአጠቃቀም ውሂብ፡ የንባብ ቆይታ፣ የታዩ ገፆች፣ ጠቅታዎች፣ መስተጋብሮች እና የውስጠ-መተግበሪያ አሰሳ ታሪክ።\n• የአካባቢ መረጃ፡ አጠቃላይ የአካባቢ መረጃ (የአገር/ከተማ ደረጃ) ለትንታኔ ጥቅም ላይ ሊውል ይችላል (ትክክለኛ የጂፒኤስ መከታተያ የለም)።\n\n3. የውሂብ አጠቃቀም ዓላማ\nየተሰበሰበውን መረጃ ለሚከተሉት ዓላማዎች እንጠቀማለን፡\n• የአገልግሎት አቅርቦት፡ ዋና ባህሪያትን ለማቅረብ (ታሪኮችን ማንበብ/መፃፍ)።\n• ግላዊነት ማላበስ፡- ከፍላጎትዎ ጋር የሚስማሙ መጽሐፍትን ለመምከር እና ተዛማጅ ማስታወቂያዎችን ለማሳየት።\n• ደህንነት፡ ማጭበርበርን ለመከላከል፣ የአይፈለጌ መልእክት ይዘትን ያግዱ እና ደህንነቱ የተጠበቀ የመለያ መዳረሻ።\n• ትንታኔ፡ የመተግበሪያ አፈጻጸምን ለመለካት እና ሳንካዎችን ለማስተካከል።\n• ህጋዊ ግዴታዎች፡ ህጋዊ ጥያቄዎችን ለመመለስ።\n\n4. የሶስተኛ ወገን አገልግሎቶች እና መጋራት\nለትግበራ ስራ ውሂብዎ ለሚከተሉት የታመኑ የሶስተኛ ወገን አገልግሎት አቅራቢዎች ሊጋራ ይችላል፡\n\n• Google Firebase፡\n  - ማረጋገጫ፡ ለአስተማማኝ የማንነት ማረጋገጫ።\n  - ፋየር ማከማቻ እና ማከማቻ፡ ውሂብዎን እና ምስሎችን በደመና ውስጥ ለማከማቸት።\n  ትንታኔ፡- ስም-አልባ የአጠቃቀም ስታቲስቲክስን ለመተንተን።\n  - ክራሽሊቲክስ፡ የመተግበሪያ ብልሽት ሪፖርቶችን ለመመርመር።\n\n• ጎግል አድሞብ፡-\n  - በመተግበሪያው ውስጥ ለግል የተበጁ ማስታወቂያዎችን ለማቅረብ የመሣሪያ መለያዎችን (የማስታወቂያ መታወቂያ) ይጠቀማል።\n\n5. የውሂብ ደህንነት\nየእርስዎ ውሂብ በኢንዱስትሪ ደረጃ የደህንነት ፕሮቶኮሎች (SSL/TLS ምስጠራ) የተጠበቀ እና ደህንነቱ በተጠበቀ የFirebase አገልጋዮች ላይ ተከማችቷል። ነገር ግን ምንም አይነት የበይነመረብ ስርጭት 100% አስተማማኝ ዋስትና ሊሰጥ አይችልም.\n\n6. የልጆች ግላዊነት\nየእኛ መተግበሪያ ከ13 ዓመት በታች ለሆኑ ህጻናት የታሰበ አይደለም። ከ13 አመት በታች ካሉ ህጻን እያወቅን የግል መረጃ እንደሰበሰብን ካወቅን ወዲያውኑ እናጠፋዋለን።\n\n7. የውሂብ ስረዛ (መለያ ስረዛ)\nተጠቃሚዎች በቅንብሮች ውስጥ ያለውን \"መለያ ሰርዝ\" አማራጭን በመጠቀም በማንኛውም ጊዜ መለያቸውን እና ሁሉንም የግል ውሂባቸውን በቋሚነት መሰረዝ ይችላሉ። የስረዛው ሂደት የማይመለስ ነው፣ እና ሁሉም ይዘቶች (ታሪኮች፣ አስተያየቶች) ከመረጃ ቋቱ ይወገዳሉ ወይም ማንነታቸው ያልተገለጸ ነው።\n\n8. አግኙን።\nስለዚህ ፖሊሲ ጥያቄዎች ካሉዎት፣ እባክዎ ያነጋግሩን፡-\nኢሜል፡ hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'የአጠቃቀም ውል (EULA)\nመጨረሻ የተሻሻለው፡ ዲሴምበር 27፣ 2025\n\n1. ፓርቲዎች እና መቀበል\nእነዚህ የአጠቃቀም ውሎች የኮዴክስ አፕሊኬሽን (\"ተጠቃሚ\") እና ኮዴክስ (\"ኩባንያ\") አውርዶ በሚጠቀም ማንኛውም ሰው መካከል ያለ አስገዳጅ ውል ነው። መተግበሪያውን በመጠቀም፣ በእነዚህ ውሎች ተስማምተዋል።\n\n2. የመለያ ደህንነት\n• ተጠቃሚዎች ለመለያ ደህንነታቸው በግል ተጠያቂ ናቸው።\n• የይለፍ ቃል መጋራት በጥብቅ የተከለከለ ነው።\n• ሌሎችን ወክሎ መለያ መፍጠር ወይም የማስመሰል ሂሳቦችን መፍጠር አይፈቀድም።\n\n3. የይዘት ፖሊሲ እና የተጠቃሚ ምግባር (UGC)\nኮዴክስ ተጠቃሚዎች ይዘት እንዲያዘጋጁ ያስችላቸዋል። የሚከተሉት ድርጊቶች በጥብቅ የተከለከሉ ናቸው እና ዘላቂ መለያ መቋረጥን ያስከትላሉ።\n\nሀ. የተከለከለ ይዘት፡-\n• የጥላቻ ንግግር፡ በዘር፣ በሀይማኖት፣ በፆታ፣ በፆታዊ ዝንባሌ ወይም በጎሳ ላይ የተመሰረተ አድልዎ እና ዘለፋ።\n• ሁከት እና ጉልበተኝነት፡ ማስፈራራት፣ ማስፈራራት፣ ራስን ማጥፋት ማበረታታት፣ ወይም ከፍተኛ ጥቃትን የያዙ ጽሑፎች።\n• የብልግና ሥዕሎች፡ ግልጽ የሆነ ወሲባዊ ቁሶች እና የልጆች ጥቃትን የሚያካትቱ ይዘቶች።\n• ህገወጥ ተግባራት፡ የአደንዛዥ ዕፅ ዝውውር፣ የጦር መሳሪያ ሽያጭ ወይም ለወንጀል ማነሳሳት።\n\nለ. አይፈለጌ መልዕክት እና ማጭበርበር፡\n• ተደጋጋሚ አስተያየቶች፣ የውሸት የንባብ ቆጠራዎች፣ ወይም የስርዓት መጠቀሚያ።\n\n4. አእምሯዊ ንብረት እና የቅጂ መብት\n• የደራሲ መብቶች፡ በኮዴክስ ላይ የተፃፉ ታሪኮች እና መጽሃፎች የቅጂ መብት 100% ለእርስዎ ነው። ኮዴክስ በስራዎ ላይ ምንም ባለቤትነት እንደሌለው ይናገራል።\n• የፍቃድ ስጦታ፡ ይዘትን ወደ መተግበሪያው በመስቀል፣ ይህንን ይዘት በመተግበሪያው ውስጥ ለማሳየት፣ ለማተም፣ ለማስተዋወቅ እና ለማከማቸት ኮዴክስ ከሮያሊቲ ነጻ የሆነ አለምአቀፍ ፍቃድ ትሰጣላችሁ።\n• የቅጂ መብት መጣስ፡- የሌላ ሰውን ስራ ያለፈቃድ መቅዳት ክልክል ነው። የሚጥስ ይዘት ይወገዳል፣ እና ተደጋጋሚ የወንጀለኞች መለያዎች ይዘጋሉ።\n\n5. የደንበኝነት ምዝገባ እና ምናባዊ ምርቶች (ሳንቲም)\n• የሳንቲም ሲስተም፡ በመተግበሪያው ውስጥ የተገዙ \"ሳንቲሞች\" ምናባዊ ምርቶች እንጂ እውነተኛ ምንዛሪ አይደሉም።\n• የተመላሽ ገንዘብ ፖሊሲ፡ በዲጂታል እቃዎች ባህሪ ምክንያት የሳንቲም ግዢዎች ተመላሽ አይሆኑም.\n• የገቢ ሞዴል፡ ደራሲዎች በኮዴክስ በተቀመጡት ደንቦች እና ገደቦች ውስጥ በምዝገባ ስርዓቱ ያገኙትን ክፍያዎች መጠየቅ ይችላሉ።\n\n6. ማስተባበያ\nማመልከቻው የቀረበው \"AS IS\" ነው. ኮዴክስ ያልተቋረጠ ወይም ከስህተት የጸዳ ክዋኔ ወይም የውሂብ ጥበቃን ዋስትና አይሰጥም። ኮዴክስ በተጠቃሚ ለተጋራ ይዘት ተጠያቂ አይደለም።\n\n7. ለውጦች\nኮዴክስ እነዚህን ውሎች በማንኛውም ጊዜ የማዘመን መብቱ የተጠበቀ ነው። ዋና ለውጦች በማመልከቻው ውስጥ እንዲያውቁት ይደረጋሉ።';

  @override
  String get genreTraveler => 'የዘውግ ተጓዥ';

  @override
  String get marathonRunner => 'የማራቶን ሯጭ';

  @override
  String get speedReader => 'የፍጥነት አንባቢ';

  @override
  String get libraryWorm => 'የቤተ መፃህፍት ትል';

  @override
  String get loyalReader => 'ታማኝ አንባቢ';

  @override
  String get consistencyKing => 'ወጥነት ንጉሥ';

  @override
  String get bestSeller => 'ምርጥ ሻጭ';

  @override
  String get lordOfWords => 'የቃላት ጌታ';

  @override
  String get firstStep => 'የመጀመሪያ ደረጃ';

  @override
  String get sharer => 'ሼር አድራጊ';

  @override
  String get patron => 'ደጋፊ';

  @override
  String get founder => 'መስራች አባል';

  @override
  String get level => 'ደረጃ';

  @override
  String get locked => 'ተቆልፏል';

  @override
  String get writersOfTheDay => 'የዕለቱ ፀሐፊዎች';

  @override
  String get noCommentsYet => 'እስካሁን ምንም አስተያየት የለም።';

  @override
  String get storyWorld => 'ታሪክ አለም';

  @override
  String get exploreStoryWorld => 'የታሪክ ዓለምን ያስሱ';

  @override
  String get worldAndGlossary => 'ዓለም እና መዝገበ ቃላት';

  @override
  String get timeline => 'የጊዜ መስመር';

  @override
  String get addCharacter => 'ቁምፊ ያክሉ';

  @override
  String get editCharacter => 'ቁምፊ አርትዕ';

  @override
  String get charNameLabel => 'ስም';

  @override
  String get charRoleLabel => 'ሚና (ለምሳሌ፡ ዋና ተዋናይ)';

  @override
  String get charDescLabel => 'ባህሪያት / ስብዕና';

  @override
  String get noCharactersYet => 'እስካሁን ምንም ቁምፊዎች አልተጨመሩም።';

  @override
  String get unnamed => 'ያልተሰየመ';

  @override
  String get newEntry => 'አዲስ መግቢያ';

  @override
  String get termNameLabel => 'የውል ስም';

  @override
  String get descriptionLabel => 'መግለጫ';

  @override
  String get typeLocation => 'አካባቢ';

  @override
  String get typeTerm => 'ጊዜ';

  @override
  String get typeLocationLabel => 'አካባቢ';

  @override
  String get typeTermLabel => 'ጊዜ';

  @override
  String get typeItem => 'ንጥል';

  @override
  String get typeMagic => 'አስማት';

  @override
  String get noDescription => 'መግለጫ የለም።';

  @override
  String get addEvent => 'ክስተት አክል';

  @override
  String get eventHint => 'የክስተት ፍንጭ';

  @override
  String get addToPlaylist => 'ወደ ዝርዝር ያክሉ';

  @override
  String get createPlaylist => 'አዲስ ዝርዝር ይፍጠሩ';

  @override
  String get playlistNameHint => 'የዝርዝር ስም (ለምሳሌ፡ ምርጥ አስፈሪ ታሪኮች)';

  @override
  String get noPlaylists => 'ምንም ዝርዝሮች የሉዎትም።';

  @override
  String get noPublicPlaylists => 'ለዚህ ተጠቃሚ ምንም ይፋዊ ዝርዝሮች የሉም።';

  @override
  String get addedToPlaylist => 'ወደ ዝርዝር ታክሏል።';

  @override
  String get removedFromPlaylist => 'ከዝርዝሩ ተወግዷል';

  @override
  String get deletePlaylistQuestion => 'እርግጠኛ ነዎት ይህን ዝርዝር መሰረዝ ይፈልጋሉ?';

  @override
  String get discussionTitle => 'ውይይቶች';

  @override
  String get discussionPlaceholder => 'ሀሳባችሁን አካፍሉን...';

  @override
  String get globalFeed => 'ዓለም አቀፍ';

  @override
  String get followingFeed => 'በመከተል ላይ';

  @override
  String get repost => 'እንደገና ይለጥፉ';

  @override
  String get reply => 'መልስ';

  @override
  String get loadMore => 'ተጨማሪ ጫን';

  @override
  String characterLimit(int count) {
    return 'የቀረው፡ $count';
  }

  @override
  String get reposted => 'በድጋሚ ተለጠፈ';

  @override
  String get discussionDetailTitle => 'የውይይት ዝርዝር';

  @override
  String get discussionDeleted => 'ይህ ውይይት ተሰርዟል።';

  @override
  String get commentsTitle => 'አስተያየቶች';

  @override
  String get noComments => 'እስካሁን ምንም አስተያየት የለም።';

  @override
  String get writeComment => 'አስተያየት ጻፍ...';

  @override
  String replyingTo(String userName) {
    return 'ለ$userName ምላሽ መስጠት';
  }

  @override
  String get hintReply => 'ምላሽ ጻፍ...';

  @override
  String get hintComment => 'አስተያየት ጻፍ...';

  @override
  String get selectStory => 'ታሪክ ይምረጡ';

  @override
  String get searchBook => 'መጽሐፍ ፈልግ...';

  @override
  String get noResults => 'ምንም ውጤት የለም።';

  @override
  String get anonymous => 'ስም የለሽ';

  @override
  String get emptyFollowing => 'የሚከተለው ምግብ ባዶ ነው።';

  @override
  String get quoteShared => 'ጥቅስ ተጋርቷል!';

  @override
  String get quote => 'ጥቅስ';

  @override
  String get quoteSubtitle => 'በአስተያየት ያካፍሉ';

  @override
  String get reportReason => 'ምክንያት ሪፖርት አድርግ...';

  @override
  String get writeSomething => 'የሆነ ነገር ጻፍ...';

  @override
  String get authorLabel => 'ደራሲ';

  @override
  String get readButton => 'አንብብ';

  @override
  String shareText(String content) {
    return '$content \n\nበኮዴክስ መተግበሪያ ላይ ተጋርቷል።';
  }

  @override
  String get timeJustNow => 'ልክ አሁን';

  @override
  String timeMinutes(int count) {
    return '$count ደቂቃዎች በፊት';
  }

  @override
  String timeHours(int count) {
    return '$count ሰዓታት በፊት';
  }

  @override
  String timeDays(int count) {
    return '$count ቀናት በፊት';
  }

  @override
  String get popularSearches => 'ታዋቂ ፍለጋዎች';

  @override
  String get discussionsTab => 'ውይይቶች';

  @override
  String get booksTab => 'መጽሐፍት።';

  @override
  String get noDiscussionFound => 'ምንም ተዛማጅ ውይይት አልተገኘም።';

  @override
  String get incomeSection => 'ገቢ';

  @override
  String get blockUser => 'የታገዱ ተጠቃሚዎች';

  @override
  String get noBlockedUsers => 'ምንም የታገዱ ተጠቃሚዎች የሉም።';

  @override
  String get unblockSuccess => 'ተጠቃሚው ታግዷል።';

  @override
  String get userBlocked => 'ተጠቃሚ ታግዷል';

  @override
  String get reportSent => 'ሪፖርት ተልኳል።';

  @override
  String get userBlockedDescription => 'ይህንን ተጠቃሚ ስላገዱት ይህን መገለጫ ማየት አይችሉም።';

  @override
  String get unblockUserCapital => 'እገዳ አንሳ';

  @override
  String get addToList => 'ወደ ዝርዝር ያክሉ';

  @override
  String get createNewList => 'አዲስ ዝርዝር ይፍጠሩ';

  @override
  String get listNameHint => 'የዝርዝር ስም (ለምሳሌ፡ አሳዛኝ ታሪኮች)';

  @override
  String get noListsYet => 'እስካሁን ምንም ዝርዝሮች የሎትም።';

  @override
  String get untitledList => 'ርዕስ አልባ ዝርዝር';

  @override
  String get seeAll => 'ሁሉንም ይመልከቱ';

  @override
  String get noTrendingTags => 'እስካሁን ምንም በመታየት ላይ ያሉ መለያዎች የሉም';

  @override
  String get quickSearch => 'ፈጣን ፍለጋ';

  @override
  String get trendingTitle => 'ለእርስዎ በመታየት ላይ ያለ';

  @override
  String get confirmPassword => 'አዲስ የይለፍ ቃል ያረጋግጡ';

  @override
  String get passwordsDoNotMatch => 'የይለፍ ቃሎች አይዛመዱም።';

  @override
  String get usernameAlreadyExists => 'የተጠቃሚ ስም አስቀድሞ ተወስዷል፣ እባክዎ ሌላ ይሞክሩ።';

  @override
  String get googleAccountRestored => 'የድሮ መለያ በተሳካ ሁኔታ ወደነበረበት ተመልሷል።';

  @override
  String get ageRequiredForGoogle => 'ለመቀጠል እባክዎ የልደት ቀን ይምረጡ።';

  @override
  String get emailAlreadyInUse => 'ኢሜይል አስቀድሞ ጥቅም ላይ ውሏል።';

  @override
  String get weakPassword => 'የይለፍ ቃል በጣም ደካማ ነው።';

  @override
  String get passwordWrong => 'የተሳሳተ የይለፍ ቃል';

  @override
  String get logoutConfirmation => 'እርግጠኛ ነህ መውጣት ትፈልጋለህ?';

  @override
  String get pioneerBadge => 'አቅኚ';

  @override
  String get pioneerBadgeDesc => 'የኮዴክስ የመጀመሪያ አባል';

  @override
  String registrationRank(int rank) {
    return 'የምዝገባ ደረጃ፡ $rank';
  }

  @override
  String get verifiedBadge => 'የተረጋገጠ';

  @override
  String get verifiedBadgeDesc => 'የተረጋገጠ ጸሐፊ';

  @override
  String get wordHunterDesc => '10,000 ቃላት ተገኝተዋል';

  @override
  String get chapterBeastDesc => '50 ምዕራፎችን አንብብ';

  @override
  String get genreTravelerDesc => 'በ5 የተለያዩ ዘውጎች አንብብ';

  @override
  String get marathonRunnerDesc => 'ለ 3 ሰዓታት ያለማቋረጥ ያንብቡ';

  @override
  String get speedReaderDesc => 'በአንድ ቀን ውስጥ መጽሐፍ ጨርሷል';

  @override
  String get libraryWormDesc => '20 መጽሐፍትን ወደ ቤተ-መጽሐፍት ታክሏል።';

  @override
  String get loyalReaderDesc => 'ለተከታታይ 7 ቀናት ገብቷል።';

  @override
  String get consistencyKingDesc => 'ለአንድ ወር በየቀኑ ይፃፉ';

  @override
  String get bestSellerDesc => '1,000 አንባቢዎች ደርሷል';

  @override
  String get lordOfWordsDesc => 'ከ100,000 በላይ ቃላትን ጻፈ';

  @override
  String get firstStepDesc => 'የመጀመሪያ ታሪክ ታትሟል';

  @override
  String get sharerDesc => '10 ታሪኮችን ከጓደኞች ጋር አጋርቷል።';

  @override
  String get patronDesc => 'ደራሲን በሳንቲም ደግፈዋል';

  @override
  String get founderDesc => 'ከመጀመሪያዎቹ 100 አባላት አንዱ';

  @override
  String get like => 'እንደ';

  @override
  String get nope => 'አይደለም';

  @override
  String get superLike => 'ልዕለ መውደድ';

  @override
  String get swipeLimitReached => 'ዕለታዊ የማንሸራተት ገደብ ላይ ደርሷል!';

  @override
  String get hour => 'ሰዓት';

  @override
  String get minute => 'ደቂቃ';

  @override
  String get second => 'ሰከንድ';

  @override
  String get charImageLabel => 'የባህርይ ምስል';

  @override
  String get editEntry => 'ግቤትን ያርትዑ';

  @override
  String get type => 'ዓይነት';

  @override
  String get noEntriesYet => 'እስካሁን ምንም ግቤቶች የሉም።';

  @override
  String get editEvent => 'ክስተት አርትዕ';

  @override
  String get noEventsYet => 'እስካሁን ምንም ክስተቶች የሉም።';

  @override
  String get search => 'ፈልግ';

  @override
  String get matureContentInfo =>
      'ይህ ታሪክ የበሰሉ ይዘቶች (ጥቃት፣ ቃላቶች ወይም ወሲባዊነት) ይዟል?';

  @override
  String get freeChaptersCount => 'ነፃ የምዕራፎች ብዛት';

  @override
  String get storyTitleHint => 'ታሪክህን ርዕስ ስጠው...';

  @override
  String get freeChaptersCountLabel => 'ነፃ የምዕራፎች ብዛት';

  @override
  String get storySummaryHint => 'አንባቢዎችን ለማያያዝ አጭር ማጠቃለያ ይጻፉ።';

  @override
  String get trending => 'በመታየት ላይ ያለ';

  @override
  String get newLabel => 'አዲስ';

  @override
  String get mostPopularWork => 'በጣም ተወዳጅ ሥራ';

  @override
  String get joinedAt => 'ተቀላቅለዋል በ';

  @override
  String get socialMedia => 'ማህበራዊ ሚዲያ';

  @override
  String get months => 'ወራት';

  @override
  String get paymentMethodInfo => 'የመክፈያ ዘዴ መረጃ';

  @override
  String get paymentMethodHint => 'የመክፈያ ዘዴ ይምረጡ ወይም ያክሉ';

  @override
  String get systemDeduction => 'የስርዓት ቅነሳ';

  @override
  String get popularFeed => 'ታዋቂ ምግብ';

  @override
  String get discussionSearchHint => 'መጽሐፍ፣ ርዕስ ወይም መለያ ይፈልጉ...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ምላሾችን ይመልከቱ',
      one: '1 ምላሽ ይመልከቱ',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ታሪኮች',
      one: '1 ታሪክ',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' ዝርዝርን ይመልከቱ! $name ታሪኮችን ይዟል።';
  }

  @override
  String get sharePost => 'አጋራ';

  @override
  String get noDiscussions => 'እዚህ ጸጥ በል. ዝምታውን ሰበረ!';

  @override
  String get social => 'ማህበራዊ';

  @override
  String get system => 'ስርዓት';

  @override
  String get notificationsTitle => 'ማሳወቂያዎች';

  @override
  String get unblockUser => 'እገዳ አንሳ';

  @override
  String get charactersLabel => 'ገጸ-ባህሪያት';

  @override
  String get today => 'ዛሬ';

  @override
  String get startDiscussion => 'ውይይት ጀምር';

  @override
  String get reportPost => 'ሪፖርት አድርግ';

  @override
  String get legalSection => 'ህጋዊ';

  @override
  String get noTrending => 'እስካሁን ምንም በመታየት ላይ የለም።';

  @override
  String get amount => 'መጠን';

  @override
  String get invalidFeaturedCleared => 'ልክ ያልሆኑ ተለይተው የቀረቡ ግቤቶች ጸድተዋል።';

  @override
  String get blockConfirmation => 'እርግጠኛ ነዎት ይህን ተጠቃሚ ማገድ ይፈልጋሉ?';

  @override
  String get recommendationsForYou => 'ለእርስዎ ምክሮች';

  @override
  String get noRecommendations => 'እስካሁን ምንም ምክሮች የሉም።';

  @override
  String get noStoriesFound => 'ምንም ታሪኮች አልተገኙም።';

  @override
  String get users => 'ተጠቃሚዎች';

  @override
  String get searchForUsers => 'ተጠቃሚዎችን ለመፈለግ ይተይቡ...';

  @override
  String get noUsersFound => 'ምንም ተጠቃሚዎች አልተገኙም።';

  @override
  String get requests => 'ጥያቄዎች';

  @override
  String get matches => 'ግጥሚያዎች';

  @override
  String get noMatchesYet => 'እስካሁን ምንም ተዛማጅ የለም።';

  @override
  String get selected => 'ተመርጧል';

  @override
  String get mostLikedChapter => 'በጣም የተወደደው ምዕራፍ';

  @override
  String get cantMessage => 'መልእክት መላክ አልተቻለም';

  @override
  String get copy => 'ቅዳ';

  @override
  String get addSection => 'ክፍል ጨምር';

  @override
  String get popularTags => 'ታዋቂ መለያዎች';

  @override
  String get writerStats => 'የጸሐፊ ስታቲስቲክስ';

  @override
  String get mustLogin => 'መግባት አለብህ';

  @override
  String get readyToExploreWorld => 'አዳዲስ ዓለሞችን ለማሰስ ዝግጁ ነዎት?';

  @override
  String get viewWorld => 'ዓለምን ይመልከቱ';

  @override
  String get resume => 'ከቆመበት ቀጥል';

  @override
  String get finish => 'ጨርስ';

  @override
  String get tags => 'መለያዎች';

  @override
  String get adultContentWarning => 'የበሰለ የይዘት ማስጠንቀቂያ (18+)';

  @override
  String get freeChapters => 'ነጻ ምዕራፎች';

  @override
  String get codexPremium => 'CODEX ፕሪሚየም';

  @override
  String get proLabel => 'ፕሮ';

  @override
  String get user => 'ተጠቃሚ';

  @override
  String get photoSent => '📸 ፎቶ ተልኳል።';

  @override
  String get photoMessage2 => '📸 ፎቶ';

  @override
  String get contentLoadError => 'ይዘትን መጫን ላይ ስህተት።';

  @override
  String get paymentError => 'የክፍያ ስህተት';

  @override
  String get errorGeneric => 'ስህተት';

  @override
  String get storyLanguage => 'የታሪክ ቋንቋ';

  @override
  String get contentLanguagePref => 'የይዘት ቋንቋ ምርጫ';

  @override
  String get contentLangDesc => 'በአሰሳ ገጹ ላይ የትኛውን የቋንቋ ይዘት ማየት ይፈልጋሉ?';

  @override
  String get contentSection => 'ይዘት';

  @override
  String get chinese => 'ቻይንኛ';

  @override
  String get hindi => 'ሂንዲ';

  @override
  String get portuguese => 'ፖርቱጋልኛ';

  @override
  String get japanese => 'ጃፓንኛ';

  @override
  String get arabic => 'አረብኛ';

  @override
  String get korean => 'ኮሪያኛ';

  @override
  String get sendFeedback => 'ግብረ መልስ ላክ';

  @override
  String get feedbackPlaceholder => 'ስህተት፣ አስተያየት ወይም ቅሬታ ጻፍ...';

  @override
  String get feedbackSent => 'መልእክት ተላልፏል!';

  @override
  String get noFeedback => 'እስካሁን ምንም መልዕክቶች የሉም።';

  @override
  String get writeReply => 'ምላሽህን ጻፍ...';

  @override
  String get replySent => 'ምላሽ ተልኳል!';

  @override
  String get systemAndFeedback => 'ስርዓት';

  @override
  String get signature => 'ፊርማ';

  @override
  String get codexTeam => 'CODEX ቡድን';

  @override
  String get feedbackTitle => 'ግብረ መልስ';

  @override
  String get feedbackSubtitle => 'ከእርስዎ መስማት እንፈልጋለን!';

  @override
  String get feedbackHint => 'አስተያየትህን እዚህ ጻፍ...';

  @override
  String get feedbackError => 'ግብረመልስ መላክ አልተቻለም። እባክዎ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get feedbackTypeLabel => 'የግብረመልስ አይነት';

  @override
  String get bugReport => 'የሳንካ ሪፖርት';

  @override
  String get featureRequest => 'የባህሪ ጥያቄ';

  @override
  String get generalFeedback => 'አጠቃላይ ግብረመልስ';

  @override
  String get selectFeedbackType => 'የግብረመልስ አይነት ይምረጡ';

  @override
  String get feedbackTypeRequired => 'የግብረመልስ አይነት ያስፈልጋል።';

  @override
  String get yourMessage => 'መልእክትህ';

  @override
  String get adminReply => 'የአስተዳዳሪ ምላሽ';

  @override
  String get waitingForReply => 'ምላሽ በመጠበቅ ላይ...';

  @override
  String get updateAvailableTitle => 'አዲስ ማሻሻያ አለ!';

  @override
  String get updateAvailableDesc => 'ለተሻለ ልምድ እና አዲስ ባህሪያት ዝመናውን ያውርዱ።';

  @override
  String get updateRequiredDesc => 'መተግበሪያውን መጠቀም ለመቀጠል ይህን ዝመና መጫን አለብዎት።';

  @override
  String get updateNowButton => 'አሁን አዘምን';

  @override
  String get updateLaterButton => 'በኋላ';

  @override
  String get updateRequiredWarning => 'ይህ ዝማኔ ያስፈልጋል';

  @override
  String get tutorialHomeWalletTitle => 'የኪስ ቦርሳ እና ማከማቻ';

  @override
  String get tutorialHomeWalletDesc =>
      'የኮዴክስ ሳንቲም ሂሳብዎን ይመልከቱ እና አዲስ ሳንቲሞችን ከመደብር ይግዙ።';

  @override
  String get tutorialHomeNotificationsTitle => 'ማሳወቂያዎች';

  @override
  String get tutorialHomeNotificationsDesc =>
      'ስለ ታሪኮችዎ እና አዳዲስ ተከታዮች ፈጣን ማሳወቂያዎችን ያግኙ።';

  @override
  String get tutorialHomeChatTitle => 'መልዕክቶች';

  @override
  String get tutorialHomeChatDesc => 'ከሌሎች ጸሃፊዎች እና አንባቢዎች ጋር መልእክት።';

  @override
  String get tutorialHomeForumTitle => 'መድረክ እና ውይይት';

  @override
  String get tutorialHomeForumDesc =>
      'ከማህበረሰቡ ጋር ለመገናኘት እና ርዕሶችን ለመወያየት እዚህ ይጠቀሙ።';

  @override
  String get tutorialHomeWriteTitle => 'ታሪክ ጻፍ';

  @override
  String get tutorialHomeWriteDesc =>
      'የራስዎን ታሪክ ለመፍጠር እና ለአለም ለማስተዋወቅ ይህን ቁልፍ ይጫኑ።';

  @override
  String get tutorialHomeProfileTitle => 'የእኔ መገለጫ';

  @override
  String get tutorialHomeProfileDesc =>
      'ታሪኮችዎን እና የመገለጫ ቅንብሮችዎን ለማስተዳደር ወደዚህ ይሂዱ።';

  @override
  String get tutorialHomeMatchTitle => 'የጸሐፊ ተዛማጅ';

  @override
  String get tutorialHomeMatchDesc =>
      'ለማግኘት እና ከአዳዲስ ጸሃፊዎች ጋር ለማዛመድ ይህን ቁልፍ ይጠቀሙ! እንሞክር።';

  @override
  String get tutorialChatNewMsgTitle => 'አዲስ መልእክት';

  @override
  String get tutorialChatNewMsgDesc => 'አዲስ ውይይት ከዚህ ጀምር።';

  @override
  String get tutorialChatSearchTitle => 'ፈልግ';

  @override
  String get tutorialChatSearchDesc => 'አሁን ባሉ ቻቶችዎ ውስጥ ይፈልጉ።';

  @override
  String get tutorialProfileEditTitle => 'መገለጫ አርትዕ';

  @override
  String get tutorialProfileEditDesc =>
      'የእርስዎን የህይወት ታሪክ፣ የተጠቃሚ ስም እና የመገለጫ ፎቶዎችን እዚህ ያዘምኑ።';

  @override
  String get tutorialProfileSettingsTitle => 'ቅንብሮች';

  @override
  String get tutorialProfileSettingsDesc =>
      'የመተግበሪያ ምርጫዎችን፣ የግላዊነት ቅንብሮችን እና ገጽታን እዚህ ያቀናብሩ።';

  @override
  String get tutorialSearchTitle => 'አጠቃላይ ፍለጋ';

  @override
  String get tutorialSearchDesc => 'በታሪክ ስም፣ ደራሲ ወይም ቁልፍ ቃላት ይፈልጉ።';

  @override
  String get tutorialSearchCategoriesTitle => 'ምድቦች';

  @override
  String get tutorialSearchCategoriesDesc => 'የሚፈልጓቸውን ዘውጎች በመምረጥ ታሪኮችን ያጣሩ።';

  @override
  String get tutorialDiscussionTitle => 'የውይይት ርዕሶች';

  @override
  String get tutorialDiscussionDesc =>
      'ከማህበረሰቡ ጋር መስተጋብር የሚፈጥሩበትን ወቅታዊ ውይይቶችን ይመልከቱ።';

  @override
  String get tutorialDiscussionAddTitle => 'አዲስ ርዕስ ክፈት';

  @override
  String get tutorialDiscussionAddDesc =>
      'የራስዎን የውይይት ርዕስ ለመጀመር ይህንን ቁልፍ ይጠቀሙ።';

  @override
  String get tutorialCoinPackagesTitle => 'የኮዴክስ ሳንቲም ጥቅሎች';

  @override
  String get tutorialCoinPackagesDesc =>
      'ኦሪጅናል ታሪኮችን ለማግኘት ሳንቲሞችን ያግኙ እና ጸሐፊዎችን ይደግፉ።';

  @override
  String get tutorialCoinFreeTitle => 'ነፃ ሳንቲም';

  @override
  String get tutorialCoinFreeDesc =>
      'ማስታወቂያዎችን ወይም ዕለታዊ ጉርሻዎችን በመመልከት ነፃ ሳንቲሞችን ያግኙ።';

  @override
  String get tutorialLeaderboardFiltersTitle => 'የደረጃ ማጣሪያዎች';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'ሳምንታዊ፣ ወርሃዊ ወይም ሁሉም ጊዜ ምርጦችን ይመልከቱ።';

  @override
  String get tutorialLeaderboardListTitle => 'መድረክ';

  @override
  String get tutorialLeaderboardListDesc =>
      'የመተግበሪያውን በጣም ታዋቂ ጸሐፊዎች እና ታሪኮችን ያግኙ።';

  @override
  String get tutorialCreateStoryCoverTitle => 'የታሪክ ሽፋን';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'አንባቢዎችን ለማስደመም የሚያስደንቅ የሽፋን ፎቶ ይስቀሉ።';

  @override
  String get tutorialCreateStoryDetailsTitle => 'የታሪክ ዝርዝሮች';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'ርዕስ፣ ማጠቃለያ እና ዘውጎችን በማቀናበር ታሪክዎን ይግለጹ።';

  @override
  String get tutorialWriteStatsTitle => 'የጸሐፊ ስታቲስቲክስ';

  @override
  String get tutorialWriteStatsDesc =>
      'አጠቃላይ የተነበቡ፣የተወደዱ እና የታሪክዎ ተከታዮችን እዚህ ይከታተሉ።';

  @override
  String get tutorialWriteCreateTitle => 'አዲስ ታሪክ ፍጠር';

  @override
  String get tutorialWriteCreateDesc =>
      'ሃሳባችሁን ፍቱ! አዲስ ታሪክ መጻፍ ለመጀመር ይህን ቁልፍ ይጠቀሙ።';

  @override
  String get tutorialReadingSettingsTitle => 'የመልክ ቅንብሮች';

  @override
  String get tutorialReadingSettingsDesc =>
      'እንደፈለጉት የቅርጸ ቁምፊ መጠን፣ አይነት እና የጀርባ ቀለም ያስተካክሉ።';

  @override
  String get tutorialReadingTtsTitle => 'የድምጽ ንባብ';

  @override
  String get tutorialReadingTtsDesc =>
      'ታሪኩን ማዳመጥ ይፈልጋሉ? በዚህ ቁልፍ የድምጽ ማንበብ ይጀምሩ።';

  @override
  String get tutorialReadingLikeTitle => 'ላይክ እና አስተያየት ይስጡ';

  @override
  String get tutorialReadingLikeDesc =>
      'ደራሲውን ለመደገፍ ታሪኩን ላይክ ያድርጉ እና በአስተያየቶች ውስጥ ሀሳቦችን ያካፍሉ።';

  @override
  String get tutorialMatchCardTitle => 'የጸሐፊ ካርዶች';

  @override
  String get tutorialMatchCardDesc => 'የጸሐፊ መገለጫዎችን እና ታዋቂ ታሪኮችን እዚህ ይመልከቱ።';

  @override
  String get tutorialMatchLikeTitle => 'እንደ';

  @override
  String get tutorialMatchLikeDesc =>
      'ጸሐፊውን ለመውደድ ወደ ቀኝ ያንሸራትቱ ወይም ይህን ቁልፍ ይጫኑ።';

  @override
  String get tutorialMatchDislikeTitle => 'ማለፍ';

  @override
  String get tutorialMatchDislikeDesc =>
      'ፍላጎት ከሌለው ወደ ግራ ያንሸራትቱ ወይም ይህን ቁልፍ ይጫኑ።';

  @override
  String get tutorialMatchSuperLikeTitle => 'ልዕለ መውደድ';

  @override
  String get tutorialMatchSuperLikeDesc => 'ብዙ ወደውታል? ትኩረት ለማግኘት ልዕለ መውደድ!';

  @override
  String get tutorialSkip => 'ዝለል';

  @override
  String get tutorialContinueReadingTitle => 'ማንበቡን ይቀጥሉ';

  @override
  String get tutorialContinueReadingDesc => 'ታሪኮችህን ካቆምክበት ቀጥል።';

  @override
  String get tutorialStoryCardsTitle => 'የታሪክ ካርዶች';

  @override
  String get tutorialStoryCardsDesc => 'ማንበብ ለመጀመር ወይም ዝርዝሮችን ለማየት ንካ።';

  @override
  String get tutorialLibraryTitle => 'የእርስዎ ቤተ-መጽሐፍት።';

  @override
  String get tutorialLibraryDesc =>
      'የተቀመጡ ታሪኮችዎን፣ ማውረዶችዎን እና የንባብ ዝርዝሮችዎን እዚህ ይድረሱ።';

  @override
  String get tutorialMenuSettingsTitle => 'ምናሌ እና ቅንብሮች';

  @override
  String get tutorialMenuSettingsDesc =>
      'በዚህ ምናሌ ውስጥ ቅንብሮችን፣ የገጽታ አማራጮችን፣ የመሪዎች ሰሌዳን እና ሌሎችንም ያግኙ።';

  @override
  String get tutorialWelcomeTitle => 'ወደ Codex እንኳን በደህና መጡ!';

  @override
  String get tutorialWelcomeDesc =>
      'መተግበሪያውን እናስተዋውቅዎ። ጉብኝትን ለመቀጠል ወይም ለመዝለል የትኛውም ቦታ ላይ መታ ያድርጉ።';

  @override
  String get totalLabel => 'ጠቅላላ';

  @override
  String get reactionsLabel => 'ምላሾች';

  @override
  String get voiceNotesLabel => 'የድምጽ ማስታወሻዎች';

  @override
  String get recordLabel => 'መዝገብ';

  @override
  String get noVoiceNotes => 'እስካሁን ምንም የድምጽ ማስታወሻዎች የሉም';

  @override
  String get firstVoiceNotePrompt => 'የመጀመሪያውን የድምፅ ማስታወሻ ይተው!';

  @override
  String get microphonePermissionRequired => 'የማይክሮፎን ፍቃድ ያስፈልጋል';

  @override
  String get saveVoiceNote => 'የድምጽ ማስታወሻ አስቀምጥ';

  @override
  String paragraphRecordingLabel(int index) {
    return 'የድምጽ ቅጂ ለአንቀጽ $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'ከፍተኛው$time';
  }

  @override
  String get startRecordingPrompt => 'መቅዳት ለመጀመር አዝራሩን መታ ያድርጉ';

  @override
  String get voiceNoteUploadError => 'የድምጽ ማስታወሻ መስቀል አልተሳካም።';

  @override
  String get report => 'ሪፖርት አድርግ';

  @override
  String get podcastStudio => 'ፖድካስት ስቱዲዮ';

  @override
  String get soundEffects => 'የድምፅ ውጤቶች';

  @override
  String get startNarrationPrompt => 'ምዕራፍ መተረክ ለመጀመር የመቅጃ ቁልፍን ነካ ያድርጉ';

  @override
  String get narrationUploading => 'ትረካ በመስቀል ላይ...';

  @override
  String get narrationUploadSuccess => 'በተሳካ ሁኔታ ተጭኗል!';

  @override
  String get narrationUploadError => 'መጫን አልተሳካም።';

  @override
  String get selectNarration => 'ትረካ ይምረጡ';

  @override
  String narratorLabel(String name) {
    return 'ተራኪ፡ $name';
  }

  @override
  String get noNarrations => 'እስካሁን ምንም ትረካ የለም።';

  @override
  String get firstNarrationPrompt => 'የመጀመሪያውን ኦዲዮ መጽሐፍ ይቅረጹ!';

  @override
  String get pendingNarrationsEmpty => 'በመጠባበቅ ላይ ያሉ ትረካዎች የሉም';

  @override
  String get approve => 'አጽድቅ';

  @override
  String get nowPlaying => 'አሁን በመጫወት ላይ';

  @override
  String get sleepTimer => 'የእንቅልፍ ጊዜ ቆጣሪ';

  @override
  String minutesLabel(int minutes) {
    return '$minutes ደቂቃዎች';
  }

  @override
  String get endOfChapter => 'የምዕራፉ መጨረሻ';

  @override
  String stopAfterMinutes(int minutes) {
    return 'ከ$minutes ደቂቃዎች በኋላ ያቁሙ';
  }

  @override
  String get newAudioChapter => 'አዲስ የድምጽ ክፍል';

  @override
  String get editAudioChapter => 'ምዕራፍ አርትዕ';

  @override
  String get recordingStatusLabel => 'በመቅዳት ላይ...';

  @override
  String get recordingCompleteLabel => 'ቀረጻ ተጠናቋል';

  @override
  String get rerecordLabel => 'እንደገና ይቅረጹ';

  @override
  String get readyToRecordLabel => 'ለመቅዳት ዝግጁ';

  @override
  String get startRecordingActionLabel => 'መቅዳት ለመጀመር አዝራሩን መታ ያድርጉ';

  @override
  String get storyFormat => 'የታሪክ ቅርጸት';

  @override
  String get writtenStory => 'የተጻፈ ታሪክ';

  @override
  String get writeText => 'እንደ ጽሑፍ ይፃፉ';

  @override
  String get audioStory => 'የድምጽ ታሪክ';

  @override
  String get recordAudio => 'እንደ ኦዲዮ ይቅረጹ';

  @override
  String get audioStoryInfo =>
      'ታሪክህን እንደ ኦዲዮ ትቀርጻለህ። እያንዳንዱን ምዕራፍ በማይክሮፎን ማንበብ ይችላሉ።';

  @override
  String get effectRain => 'ዝናብ';

  @override
  String get effectThunder => 'ነጎድጓድ';

  @override
  String get effectWind => 'ንፋስ';

  @override
  String get effectFire => 'እሳት';

  @override
  String get effectOcean => 'የውቅያኖስ ሞገዶች';

  @override
  String get effectBirds => 'ወፎች';

  @override
  String get effectFootsteps => 'የእግር ደረጃዎች';

  @override
  String get effectDoor => 'በር መክፈቻ';

  @override
  String get effectKnock => 'በር ማንኳኳት';

  @override
  String get effectGlass => 'ብርጭቆ መስበር';

  @override
  String get effectSuspense => 'ተንጠልጣይ';

  @override
  String get effectRomantic => 'የፍቅር ስሜት';

  @override
  String get effectHappy => 'ደስተኛ';

  @override
  String get effectSad => 'ያሳዝናል';

  @override
  String get effectHorror => 'አስፈሪ';

  @override
  String get effectCrowd => 'ሕዝብ';

  @override
  String get effectCity => 'ከተማ';

  @override
  String get effectForest => 'ጫካ';

  @override
  String get anonymousLabel => 'ስም የለሽ';

  @override
  String get categoryNature => 'ተፈጥሮ';

  @override
  String get categoryAction => 'ድርጊት';

  @override
  String get categoryMusic => 'ሙዚቃ';

  @override
  String get categoryAmbience => 'ድባብ';

  @override
  String get pleaseEnterChapterTitle => 'እባክህ የምዕራፉን ርዕስ አስገባ';

  @override
  String get pleaseRecordAudio => 'እባክዎን ኦዲዮ ይቅረጹ';

  @override
  String get paragraph => 'አንቀጽ';

  @override
  String get noPendingNarrations => 'በመጠባበቅ ላይ ያሉ ትረካዎች የሉም';

  @override
  String effectsCount(int count) {
    return '$count ውጤቶች';
  }

  @override
  String get studioGain => 'ማግኘት';

  @override
  String get studioReverb => 'ተገላቢጦሽ';

  @override
  String get studioNoiseReduction => 'የድምፅ ቅነሳ';

  @override
  String get micSettings => 'የማይክሮፎን ቅንብሮች';

  @override
  String get waveform => 'ሞገድ ቅርጽ';

  @override
  String get fromYourVoice => 'ከድምጽህ';

  @override
  String get listenNow => 'አሁን ያዳምጡ';

  @override
  String get minutes => 'ደቂቃዎች';

  @override
  String get effectPiano => 'ፒያኖ';

  @override
  String get speed => 'ፍጥነት';

  @override
  String get likeVerb => 'እንደ';

  @override
  String get studioRecording => 'መቅዳት';

  @override
  String get studioPaused => 'ባለበት ቆሟል';

  @override
  String get studioResume => 'ከቆመበት ቀጥል';

  @override
  String get studioStop => 'አቁም';

  @override
  String get studioTrimStart => 'ጅምር ይከርክሙ';

  @override
  String get studioTrimEnd => 'ጫፍ ጫፍ';

  @override
  String get studioDeleteSegment => 'ክፍልን ሰርዝ';

  @override
  String get studioNoiseRemoval => 'የድምጽ ማስወገድ';

  @override
  String get studioAudioCleaning => 'የድምጽ ማጽዳት';

  @override
  String get studioEffectsLibrary => 'ተፅእኖዎች ቤተ-መጽሐፍት';

  @override
  String get authorNote => 'የደራሲው ማስታወሻ';

  @override
  String get listenAuthorNote => 'የደራሲ ማስታወሻ ያዳምጡ';

  @override
  String get addToCollection => 'ወደ ስብስብ ያክሉ';

  @override
  String get createCollection => 'ስብስብ ይፍጠሩ';

  @override
  String get collectionName => 'የስብስብ ስም';

  @override
  String get myCollections => 'የእኔ ስብስቦች';

  @override
  String get readyToRecord => 'ለመቅዳት ዝግጁ';

  @override
  String get script => 'ስክሪፕት';

  @override
  String get autoScroll => 'ራስ-አሸብልል';

  @override
  String get discardRecordingTitle => 'መቅዳትን አስወግድ';

  @override
  String get discardRecordingDesc => 'የመቅዳት መግለጫን ያስወግዱ';

  @override
  String get uploadSuccess => 'ስኬትን ጫን';

  @override
  String uploadFailed(String error) {
    return 'መጫን አልተሳካም።';
  }

  @override
  String get narrationPublishedTitle => 'ትረካ ታትሟል';

  @override
  String get narrationPublishedDesc => 'ትረካ የታተመ መግለጫ';

  @override
  String get micPermissionRequired => 'የማይክሮፎን ፍቃድ ያስፈልጋል';

  @override
  String get giftLabel => 'የስጦታ መለያ';

  @override
  String get bookmark => 'ዕልባት';

  @override
  String get bookmarkAdded => 'ዕልባት ታክሏል።';

  @override
  String get bookmarkRemoved => 'ዕልባት ተወግዷል';

  @override
  String get selectGift => 'ስጦታ ይምረጡ';

  @override
  String giftSent(String name) {
    return 'ስጦታ ተልኳል፡ $name';
  }

  @override
  String get premiumListening => 'ፕሪሚየም ማዳመጥ';

  @override
  String get noCollectionsYet => 'እስካሁን ምንም ስብስቦች የሉም።';

  @override
  String get createFirstCollection => 'የመጀመሪያ ስብስብዎን ይፍጠሩ!';

  @override
  String storiesCount(int count) {
    return '$count ታሪኮች';
  }

  @override
  String get addedToCollection => 'ወደ ስብስብ ታክሏል።';

  @override
  String get removedFromCollection => 'ከስብስብ ተወግዷል';

  @override
  String get reviewRecording => 'ቀረጻን ይገምግሙ';

  @override
  String get rerecord => 'መዝገብ';

  @override
  String get exitRecordingTitle => 'ከመቅዳት ውጣ';

  @override
  String get exitRecordingMessage => 'ከቀረጻ መልእክት ውጣ';

  @override
  String get effectAdded => 'ተፅዕኖ ታክሏል።';

  @override
  String get cutRegions => 'ክልሎችን ይቁረጡ';

  @override
  String get recording => 'መቅዳት';

  @override
  String get ready => 'ዝግጁ';

  @override
  String get voiceNote => 'የድምጽ ማስታወሻ';

  @override
  String get ecoCancellation => 'የኢኮ ስረዛ';

  @override
  String get audioCompression => 'የድምጽ መጨናነቅ';

  @override
  String get scriptReading => 'ማንበብ';

  @override
  String get scriptWriting => 'መጻፍ';

  @override
  String get scriptWritingHint => 'የስክሪፕት አጻጻፍ ፍንጭ';

  @override
  String get enterScriptHint => 'የስክሪፕት ፍንጭ አስገባ';

  @override
  String get audioEditor => 'የድምጽ አርታዒ';

  @override
  String get trimAudio => 'ኦዲዮን ይከርክሙ';

  @override
  String get audioEffects => 'የድምጽ ውጤቶች';

  @override
  String get fadeEffects => 'የደበዘዙ ውጤቶች';

  @override
  String get backgroundMusic => 'ዳራ ሙዚቃ';

  @override
  String get noiseReduction => 'የድምፅ ቅነሳ';

  @override
  String get bassBoost => 'ባስ ማበልጸጊያ';

  @override
  String get reverb => 'ተገላቢጦሽ';

  @override
  String get duration => 'ቆይታ';

  @override
  String get applyChanges => 'ለውጦችን ተግብር';

  @override
  String get bgMusicRain => 'ዝናብ';

  @override
  String get bgMusicForest => 'ጫካ';

  @override
  String get bgMusicPiano => 'ፒያኖ';

  @override
  String get bgMusicLofi => 'ሎፊ';

  @override
  String get bgMusicOcean => 'ውቅያኖስ';

  @override
  String get bgMusicCafe => 'ካፌ';

  @override
  String get equalizer => 'አመጣጣኝ';

  @override
  String get bass => 'ባስ';

  @override
  String get treble => 'ትሬብል';

  @override
  String get reset => 'ዳግም አስጀምር';

  @override
  String get addBookmark => 'ዕልባት ጨምር';

  @override
  String get bookmarks => 'ዕልባቶች';

  @override
  String get noBookmarks => 'እስካሁን ምንም ዕልባቶች የሉም።';

  @override
  String get downloadForOffline => 'ከመስመር ውጭ ያውርዱ';

  @override
  String get downloading => 'በማውረድ ላይ...';

  @override
  String get deleteDownload => 'አውርድን ሰርዝ';

  @override
  String get deleteDownloadConfirm => 'አውርድን ሰርዝ አረጋግጥ';

  @override
  String get shareAtTime => 'በጊዜ አጋራ';

  @override
  String get searchWord => 'ቃል ፈልግ';

  @override
  String get chapterTitle => 'የምዕራፍ ርዕስ';

  @override
  String get apply => 'ያመልክቱ';

  @override
  String get maxDistance => 'ከፍተኛ ርቀት';

  @override
  String get defaultUserName => 'ተጠቃሚ';

  @override
  String get insufficientCoinsForSuperLike => 'ለአርታዒ ምርጫ በቂ ሳንቲሞች!';

  @override
  String get km => 'ኪ.ሜ';

  @override
  String get storyNotFound => 'ታሪክ አልተገኘም።';

  @override
  String get continueListening => 'ማዳመጥዎን ይቀጥሉ';

  @override
  String get continueReadingPrefix => 'የሄድክበት፡';

  @override
  String get startListening => 'ማዳመጥ ጀምር';

  @override
  String get minutesAbbr => 'ደቂቃ';

  @override
  String get audioNote => 'የድምጽ ማስታወሻ';

  @override
  String get commentAction => 'አስተያየት';

  @override
  String get commentNotificationTitle => 'ስለ ታሪክዎ አዲስ አስተያየት! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username በአንድ ጥቅስ ላይ አስተያየት ሰጥቷል፡ \"$username\"';
  }

  @override
  String get tokenError => 'የማስመሰያ መረጃ አይገኝም።';

  @override
  String get socialLikeNotifTitle => 'አዲስ መውደድ';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name ልጥፍዎን ወደውታል፡ \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'አዲስ ምላሽ';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name ለልጥፍዎ ምላሽ ሰጥተዋል፡ \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'ተጠቅሷል';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name ልጥፍዎን ጠቅሷል፡ \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'በድጋሚ ተለጠፈ';

  @override
  String socialRepostNotifBody(String name) {
    return '$name ልጥፍዎን በድጋሚ ለጥፏል።';
  }

  @override
  String get codexCoinRateTR => '1 Codex Coin = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'መጠን CODEX Coin';
  }

  @override
  String get adminPanelSubtitle => 'አስተዳደር እና ቅንብሮች';

  @override
  String get loginRequired => 'እባክዎ ይግቡ';

  @override
  String get noDrafts => 'ምንም ረቂቆች አልተገኙም።';

  @override
  String get defaultShareText => 'ከኮዴክስ ታሪኮች ጥቅስ...';

  @override
  String get requiredField => 'ይህ መስክ ያስፈልጋል';

  @override
  String get passwordMismatch => 'የይለፍ ቃሎች አይዛመዱም።';

  @override
  String get other => 'ሌላ';

  @override
  String get postUpdated => 'ልጥፍ ተዘምኗል!';

  @override
  String get commentDeleted => 'አስተያየት ተሰርዟል!';

  @override
  String get editComment => 'አስተያየት አርትዕ';

  @override
  String get commentUpdated => 'አስተያየት ተዘምኗል!';

  @override
  String get userBlockedYou => 'ይህ ተጠቃሚ አግዶሃል';

  @override
  String get unblock => 'እገዳ አንሳ';

  @override
  String get premiumSubscription => 'ኮዴክስ ፕሪሚየም';

  @override
  String get premiumActive => 'ንቁ';

  @override
  String get premiumFeatureNoAds => 'ከማስታወቂያ-ነጻ ተሞክሮ';

  @override
  String get premiumFeatureMonthlyCoins => 'በየወሩ 45 የኮዴክስ ሳንቲሞች';

  @override
  String get premiumFeatureBadge => 'ልዩ ፕሪሚየም ባጅ';

  @override
  String premiumExpiryDate(String date) {
    return 'ጊዜው ያበቃል: $date';
  }

  @override
  String get purchaseButton => 'ግዢ';

  @override
  String get restorePurchases => 'ግዢዎችን ወደነበሩበት ይመልሱ';

  @override
  String get coinPackageSubtitle => 'የኮዴክስ ሳንቲም ጥቅል';

  @override
  String get premiumActivated => 'የፕሪሚየም አባልነት ነቅቷል! 🎉';

  @override
  String get giftReceivedTitle => 'ስጦታ ተቀብሏል! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName ለ\'$senderName\' $senderName ሳንቲም ልኮልዎታል!';
  }

  @override
  String get giftSentTitle => 'ስጦታ ተልኳል።';

  @override
  String giftSentBody(String authorName, int amount) {
    return '$amount ሳንቲሞችን ለደራሲ $amount ልከሃል።';
  }

  @override
  String get premiumActiveTitle => 'ፕሪሚየም ንቁ! 🌟';

  @override
  String get premiumActiveBody =>
      'የእርስዎ Codex Premium አባልነት በተሳካ ሁኔታ ነቅቷል። አመሰግናለሁ!';

  @override
  String get coinsLoadedTitle => 'ሳንቲሞች ተጭነዋል 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount ሳንቲሞች ወደ መለያዎ ታክለዋል። መልካም ንባብ!';
  }

  @override
  String get editorsChoiceDesc => 'መነበብ ያለበት፣ በእርግጠኝነት ይመልከቱ';

  @override
  String get channels => 'ቻናሎች';

  @override
  String get createChannel => 'ቻናል ይፍጠሩ';

  @override
  String get channelDesc => 'መግለጫ';

  @override
  String get channelNameHint => 'ለምሳሌ፡ የመጽሐፍ ክበብ';

  @override
  String get joinChannel => 'ቻናሉን ይቀላቀሉ';

  @override
  String get channelMembers => 'አባላት';

  @override
  String get noChannels => 'እስካሁን ምንም ሰርጦች የሉም። አንድ ፍጠር!';

  @override
  String get createChannelTitle => 'ቻናል ይፍጠሩ';

  @override
  String get noPinnedMessages => 'ምንም የተሰኩ መልዕክቶች የሉም።';

  @override
  String pinnedBy(String senderName) {
    return 'የተሰካው በ$senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'የዝግታ ሁነታ ንቁ። እባክዎን ${seconds}s ይጠብቁ።';
  }

  @override
  String get uploadingMedia => 'ሚዲያ በመስቀል ላይ...';

  @override
  String get shareImage => 'ምስል አጋራ';

  @override
  String get shareVideo => 'ቪዲዮ አጋራ';

  @override
  String get camera => 'ካሜራ';

  @override
  String get moderationSettings => 'የአወያይነት ቅንብሮች';

  @override
  String get slowMode => 'የዝግታ ሁነታ';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'በመልእክቶች መካከል ${seconds}s የጥበቃ ጊዜ';
  }

  @override
  String get selectDuration => 'ቆይታ ይምረጡ';

  @override
  String userMutedFor(String duration) {
    return 'ተጠቃሚ ለ$duration ድምጸ-ከል ተደርጓል';
  }

  @override
  String get myProfile => 'የእኔ መገለጫ';

  @override
  String get promoteToAdmin => 'ወደ አስተዳዳሪ ያስተዋውቁ';

  @override
  String get demoteAdmin => 'አስተዳዳሪን ያስወግዱ';

  @override
  String get muteUser => 'ድምጸ-ከል አድርግ';

  @override
  String get kick => 'ምታ';

  @override
  String get ban => 'አግድ';

  @override
  String get unpinMessage => 'መልእክት ንቀል';

  @override
  String get pinMessage => 'ፒን መልእክት';

  @override
  String welcomeToRoom(String roomName) {
    return 'ወደ # $roomName ክፍል እንኳን በደህና መጡ!';
  }

  @override
  String get startConversation => 'ውይይት ጀምር።';

  @override
  String get typeToSearch => 'ለመፈለግ ይተይቡ';

  @override
  String noResultsFor(String query) {
    return 'ለ \"$query\" ምንም ውጤቶች የሉም';
  }

  @override
  String get changePassword => 'የይለፍ ቃል ቀይር';

  @override
  String get oldPassword => 'የድሮ የይለፍ ቃል';

  @override
  String get newPassword => 'አዲስ የይለፍ ቃል';

  @override
  String get passwordRequired => 'የይለፍ ቃል ያስፈልጋል';

  @override
  String get incorrectPassword => 'የተሳሳተ የይለፍ ቃል';

  @override
  String get passwordUpdated => 'የይለፍ ቃል በተሳካ ሁኔታ ዘምኗል';

  @override
  String enterRoomPassword(String roomName) {
    return 'ለ#$roomName የይለፍ ቃል ያስገቡ';
  }

  @override
  String get textChannels => 'የጽሑፍ ቻናሎች';

  @override
  String get createTextChannel => 'የጽሑፍ ቻናል ይፍጠሩ';

  @override
  String get textChannel => 'የጽሑፍ ቻናል';

  @override
  String get lockedChannel => 'የተቆለፈ ቻናል (የተመሰጠረ)';

  @override
  String get editChannel => 'ቻናል አርትዕ';

  @override
  String get channelDescription => 'የሰርጥ መግለጫ';

  @override
  String get members => 'አባላት';

  @override
  String get online => 'በመስመር ላይ';

  @override
  String get offline => 'ከመስመር ውጭ';

  @override
  String get owner => 'ባለቤት';

  @override
  String get admin => 'አስተዳዳሪ';

  @override
  String slowModeDesc(int seconds) {
    return 'አባላት በየ$seconds ሴኮንድ መልእክት መላክ ይችላሉ።';
  }

  @override
  String get channelCreated => 'ቻናል በተሳካ ሁኔታ ተፈጥሯል።';

  @override
  String get channelDeleted => 'ቻናል ተሰርዟል።';

  @override
  String get deleteChannelConfirm =>
      'እርግጠኛ ነዎት ይህን ቻናል መሰረዝ ይፈልጋሉ? መቀልበስ አይቻልም።';

  @override
  String get leaveChannelConfirm => 'እርግጠኛ ነዎት ይህን ቻናል መልቀቅ ይፈልጋሉ?';

  @override
  String get messagePinned => 'መልእክት ተሰክቷል።';

  @override
  String get messageUnpinned => 'መልዕክት ተነቅሏል።';

  @override
  String get searchChannels => 'ቻናሎችን ፈልግ';

  @override
  String get searchMembers => 'አባላትን ፈልግ';

  @override
  String get noMembers => 'ምንም አባላት አልተገኙም።';

  @override
  String get gallery => 'ማዕከለ-ስዕላት';

  @override
  String get copyText => 'ጽሑፍ ቅዳ';

  @override
  String get readingListCreated => 'የንባብ ዝርዝር ተፈጥሯል።';

  @override
  String get readingListDeleted => 'የንባብ ዝርዝር ተሰርዟል።';

  @override
  String get addToReadingList => 'ወደ የንባብ ዝርዝር ያክሉ';

  @override
  String get createReadingList => 'የንባብ ዝርዝር ይፍጠሩ';

  @override
  String get publicList => 'የህዝብ';

  @override
  String get privateList => 'የግል ዝርዝር';

  @override
  String get emptyReadingList => 'ይህ የንባብ ዝርዝር ባዶ ነው።';

  @override
  String get join => 'ተቀላቀል';

  @override
  String get required => 'ያስፈልጋል';

  @override
  String get closeSearch => 'ፍለጋን ዝጋ';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'በኮዴክስ ላይ የሰራሁትን \'$listName\' የንባብ ዝርዝር ይመልከቱ! $listName ምርጥ ታሪኮችን ይዟል።';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'የእኔ ኮዴክስ ንባብ ዝርዝር፡ $listName';
  }

  @override
  String get noReadingListsCreated => 'እስካሁን ምንም ዝርዝር አልፈጠርክም።';

  @override
  String get noPublicReadingLists => 'ለዚህ ተጠቃሚ ምንም ይፋዊ ዝርዝሮች የሉም።';

  @override
  String get untitledCollection => 'ርዕስ አልባ ስብስብ';

  @override
  String get shareList => 'ዝርዝር አጋራ';

  @override
  String get addMembers => 'አባላትን ያክሉ';

  @override
  String get broadcastChannel => 'የስርጭት ቻናል';

  @override
  String get broadcastRoom => 'የስርጭት ክፍል';

  @override
  String get onlyAdminsCanPostInRoom => 'በዚህ ክፍል ውስጥ አስተዳዳሪዎች ብቻ መለጠፍ ይችላሉ።';

  @override
  String get roomCapacity => 'የክፍል አቅም';

  @override
  String get unlimited => 'ያልተገደበ';

  @override
  String usersCount(int count) {
    return '$count ተጠቃሚዎች';
  }

  @override
  String get roomFull => 'ክፍል ሙሉ';

  @override
  String get joinRoom => 'ክፍል ይቀላቀሉ';

  @override
  String chapterAge(String age) {
    return 'ምዕራፍ $age';
  }

  @override
  String get synopsis => 'ማጠቃለያ';

  @override
  String get nextBook => 'ቀጣይ መጽሐፍ';

  @override
  String get currentlyReading => 'በአሁኑ ጊዜ በማንበብ ላይ';

  @override
  String get editorsChoiceAction => 'የአርታዒ ምርጫ';

  @override
  String matchScore(int score) {
    return '%$score ተዛማጅ';
  }

  @override
  String get nearby => 'አቅራቢያ';

  @override
  String get editMatchProfile => 'የግጥሚያ መገለጫን ያርትዑ';

  @override
  String get photosMax5 => 'ፎቶዎች (ከፍተኛ 6)';

  @override
  String get booksReadCount => 'መጽሃፍት ይነበባሉ';

  @override
  String get favoriteBook => 'ተወዳጅ መጽሐፍ';

  @override
  String get top10Books => 'ተወዳጅ መጽሐፍት';

  @override
  String get bookLabel => 'መጽሐፍ';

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
  String get publishedANewStory => 'አዲስ ታሪክ አሳተመ';

  @override
  String get publishedANewChapter => 'አዲስ ምዕራፍ አሳተመ';

  @override
  String get codexChatTitle => 'ከኮዴክስ ጋር ይወያዩ';

  @override
  String get codexChatSubtitle => 'ከቁምፊዎች ጋር ይወያዩ';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'ኮዴክስን በማዘጋጀት ላይ...';

  @override
  String get codexActivate => 'ኮዴክስን ያንቁ';

  @override
  String get codexLoadingInfo =>
      'የኮዴክስ ሞተር (~ 2.5 ጊባ) በማውረድ ላይ። ይህ ሙሉ ለሙሉ ከመስመር ውጭ ለመጠቀም የአንድ ጊዜ ሂደት ነው።';

  @override
  String get codexFirstTimeInfo =>
      'ከዚህ ቁምፊ ጋር ለመወያየት የኮዴክስ ሞተርን ወደ ስልክዎ (~2.5 ጂቢ) ማውረድ አለብኝ። አንዴ ከወረደ 100% ከመስመር ውጭ ይሰራል።';

  @override
  String get stopDownload => 'ማውረድ አቁም';

  @override
  String get codexOfflineSupport => 'ካወረዱ በኋላ ምንም በይነመረብ አያስፈልግም';

  @override
  String get poweredByCodex => 'በኮዴክስ የተጎላበተ';

  @override
  String get aboutCodex => 'ስለ ኮዴክስ';

  @override
  String get codexDescription =>
      'ኮዴክስ በተለይ ለኮዴክስ ታሪክ የተሰራ የባለቤትነት AI ሞተር ነው። ሁሉም ሂደት የሚከናወነው በቀጥታ በመሣሪያዎ ላይ ነው።';

  @override
  String get codexLabelEngine => '🚀 ሞተር';

  @override
  String get codexLabelPrivacy => '🔒 ግላዊነት';

  @override
  String get codexLabelInternet => '🌐 ኢንተርኔት';

  @override
  String get codexLabelChat => '💬 ውይይት';

  @override
  String get codexStatusUnlimitedChat => 'ያልተገደበ መልዕክት';

  @override
  String get codexStatusPrivacyInfo => 'ውሂብ ከመሣሪያው ፈጽሞ አይወጣም።';

  @override
  String get codexStatusNoInternet => 'አያስፈልግም (ሙሉ ከመስመር ውጭ)';

  @override
  String get codexStatusCheckingDevice => 'መሣሪያን በመፈተሽ ላይ...';

  @override
  String get codexStatusCheckingModel => 'የሞዴል ፋይልን በመፈተሽ ላይ...';

  @override
  String get codexStatusLoadingContext => 'ምዕራፎችን እና የቁምፊ አውድ በመጫን ላይ...';

  @override
  String get codexStatusStartingSession => 'የቁምፊ ክፍለ ጊዜ በመጀመር ላይ...';

  @override
  String get codexToChatWith => 'ጋር ለመወያየት';

  @override
  String codexChatHint(String characterName) {
    return 'ከ$characterName ጋር ይነጋገሩ...';
  }

  @override
  String get codexModelNotReady => 'የሞዴል ፋይል አልተገኘም። እባክዎ መጀመሪያ ያውርዱ።';

  @override
  String get storyWorldTitle => 'ታሪክ አለም';

  @override
  String get charactersTab => 'ገጸ-ባህሪያት';

  @override
  String get glossaryTab => 'መዝገበ ቃላት';

  @override
  String get timelineTab => 'የጊዜ መስመር';

  @override
  String get factionsTab => 'አንጃዎች';

  @override
  String get worldMapTab => 'የዓለም ካርታ';

  @override
  String get relationMapTab => 'የግንኙነት ካርታ';

  @override
  String get factionName => 'የክፍል ስም';

  @override
  String get factionMotto => 'መሪ ቃል';

  @override
  String get factionMottoHint => 'ለምሳሌ፡ አንድነት ጥንካሬ ነው...';

  @override
  String get factionDescription => 'መግለጫ';

  @override
  String get factionColor => 'ቀለም';

  @override
  String get factionMembers => 'አባላት';

  @override
  String get addFaction => 'አንጃን ጨምር';

  @override
  String get editFaction => 'ክፍልን ያርትዑ';

  @override
  String get noFactionsYet => 'እስካሁን ምንም አንጃዎች አልተጨመሩም።';

  @override
  String get selectMembers => 'አባላትን ይምረጡ';

  @override
  String memberCount(int count) {
    return '$count አባላት';
  }

  @override
  String get addRelation => 'ግንኙነት አክል';

  @override
  String get editRelation => 'ግንኙነት አርትዕ';

  @override
  String get relationType => 'ዓይነት';

  @override
  String get relationRomantic => '❤️ ሮማንቲክ';

  @override
  String get relationEnemy => '⚔️ ጠላት';

  @override
  String get relationFamily => '👨‍👩‍👧 ቤተሰብ';

  @override
  String get relationAlly => '🤝 አሊ';

  @override
  String get relationRival => '🔥 ተቀናቃኝ';

  @override
  String get relationMentor => '🎓 መካሪ';

  @override
  String get relationBetrayal => '💔 ክህደት';

  @override
  String get relationServant => '🛡️ አገልጋይ';

  @override
  String get relationPolitical => '🏛️ ፖለቲካ';

  @override
  String get relationMysterious => '❓ ሚስጥራዊ';

  @override
  String get relationDescription => 'መግለጫ';

  @override
  String get relationStrength => 'የግንኙነት ጥንካሬ';

  @override
  String get relationDirection => 'አቅጣጫ';

  @override
  String get oneWay => 'አንድ መንገድ';

  @override
  String get twoWay => 'ባለ ሁለት መንገድ';

  @override
  String get showAll => 'ሁሉም';

  @override
  String get connections => 'ግንኙነቶች';

  @override
  String get noRelationsYet => 'እስካሁን ምንም የባህርይ ግንኙነት አልታከለም።';

  @override
  String get selectCharacter => 'ቁምፊ ይምረጡ';

  @override
  String get fromCharacter => 'ከ';

  @override
  String get toCharacter => 'ለ';

  @override
  String get characterStatus => 'ሁኔታ';

  @override
  String get statusAlive => 'ሕያው';

  @override
  String get statusDead => 'የሞተ';

  @override
  String get statusMissing => 'የጠፋ';

  @override
  String get statusUnknown => 'ያልታወቀ';

  @override
  String get firstAppearance => 'የመጀመሪያ መልክ';

  @override
  String get firstAppearanceHint => 'ምሳሌ፡ ምዕራፍ 3';

  @override
  String get personalityTraits => 'ስብዕና ባህሪያት';

  @override
  String get addTrait => 'ባህሪ ጨምር';

  @override
  String get traitName => 'የባህርይ ስም';

  @override
  String get traitNameHint => 'ለምሳሌ፡ ድፍረት';

  @override
  String get traitValue => 'ዋጋ (1-10)';

  @override
  String get characterGallery => 'የባህርይ ጋለሪ';

  @override
  String get addImage => 'ምስል አክል';

  @override
  String get characterProfile => 'የባህርይ መገለጫ';

  @override
  String get worldMap => 'የዓለም ካርታ';

  @override
  String get uploadMap => 'ካርታ ስቀል';

  @override
  String get addPin => 'ፒን ጨምር';

  @override
  String get editPin => 'ፒን አርትዕ';

  @override
  String get pinTitle => 'የአካባቢ ስም';

  @override
  String get pinDescription => 'የአካባቢ መግለጫ';

  @override
  String get noPinsYet => 'እስካሁን ምንም ፒኖች አልተጨመሩም።';

  @override
  String get noMapYet => 'እስካሁን ምንም የዓለም ካርታ አልተጫነም።';

  @override
  String get tapToAddPin => 'ፒን ለመጨመር በካርታው ላይ መታ ያድርጉ';

  @override
  String get authorControls => 'የደራሲ መቆጣጠሪያዎች';

  @override
  String get visibilitySettings => 'የታይነት ቅንብሮች';

  @override
  String get hideItem => 'ደብቅ';

  @override
  String get showItem => 'አሳይ';

  @override
  String get spoilerProtection => 'የስለላ ጥበቃ';

  @override
  String get visibleAfterChapter => 'ከምዕራፍ በኋላ የሚታይ';

  @override
  String get worldStats => 'የዓለም ስታቲስቲክስ';

  @override
  String get hiddenItems => 'የተደበቁ ዕቃዎች';

  @override
  String get visibleItems => 'የሚታዩ እቃዎች';

  @override
  String get exploreWorld => 'አለምን አስስ';

  @override
  String get worldBuilding => 'የዓለም ግንባታ';

  @override
  String get noContentYet => 'እስካሁን ምንም ይዘት አልተጨመረም።';

  @override
  String get writeToCreateStory => 'ታሪክ ለመፍጠር ይፃፉ';

  @override
  String get recordToCreateStory => 'ታሪክ ለመፍጠር ይቅዱ';

  @override
  String get voiceNoteManagementDesc =>
      'ከታሪክዎ ጋር የተያያዘ የድምጽ ማስታወሻ አለ። ምን ማድረግ ይፈልጋሉ?';

  @override
  String get draftAutoLoaded => 'ረቂቅ በራስ ተጭኗል';

  @override
  String get draftFound => 'ረቂቅ ተገኝቷል';

  @override
  String get draftRestoreQuestion => 'ያልተቀመጠ ረቂቅ አለህ። እሱን መጫን ይፈልጋሉ?';

  @override
  String get noDelete => 'አይ፣ ሰርዝ';

  @override
  String get yesLoad => 'አዎ ጫን';

  @override
  String get selectHint => 'ይምረጡ...';

  @override
  String get currentMembers => 'የአሁን አባላት';

  @override
  String get charactersCount => 'ቁምፊዎችን መቁጠር';

  @override
  String get wordCountLabel => 'ቃላትን መቁጠር';

  @override
  String get overview => 'አጠቃላይ እይታ';

  @override
  String get analytics => 'ትንታኔ';

  @override
  String get quickLook => 'ፈጣን እይታ';

  @override
  String get likesNoun => 'መውደዶች';

  @override
  String get commentsNoun => 'አስተያየቶች';

  @override
  String get libraryNoun => 'ቤተ መፃህፍት';

  @override
  String get authorNoteTab => 'የደራሲው ማስታወሻ';

  @override
  String get storyTip => 'ታሪክ ጠቃሚ ምክር';

  @override
  String get dashboardAuthorNoteDesc =>
      'የሽፋን ምስልዎ ከፍተኛ ጥራት ያለው መሆኑን ያረጋግጡ። አንባቢዎች ማራኪ ሽፋኖችን 40% ተጨማሪ ጠቅ ያድርጉ።';

  @override
  String get formatInteractive => 'በይነተገናኝ ታሪክ';

  @override
  String get formatStandard => 'መደበኛ';

  @override
  String get interactiveStoryDesc =>
      'በአንባቢ ምርጫዎች ላይ በመመስረት ከቅርንጫፎች መንገዶች እና የተለያዩ መጨረሻዎች ጋር በይነተገናኝ ልብ ወለድ ይፍጠሩ።';

  @override
  String get standardStoryDesc => 'ባህላዊ መስመራዊ የንባብ ልምድ በምዕራፍ የተጻፈ።';

  @override
  String get nodes => 'አንጓዎች';

  @override
  String get roadmap => 'የመንገድ ካርታ';

  @override
  String get howToWriteInteractive => 'በይነተገናኝ ታሪክ እንዴት እንደሚፃፍ?';

  @override
  String get howToWriteStep1Title => 'የጀምር መስቀለኛ መንገድ ይፍጠሩ';

  @override
  String get howToWriteStep1Desc => 'መጀመሪያ ያከሉት መስቀለኛ መንገድ የታሪኩ መግቢያ ነጥብ ይሆናል።';

  @override
  String get howToWriteStep2Title => 'የታሪክ ጽሑፍ ፃፍ';

  @override
  String get howToWriteStep2Desc => 'አንባቢው በአንቀጹ ውስጥ የሚያያቸውን አንቀጾች ይጻፉ።';

  @override
  String get howToWriteStep3Title => 'የውሳኔ አማራጮችን ያክሉ';

  @override
  String get howToWriteStep3Desc =>
      'ለአንባቢ እንደ \'ወደ ግራ ሂድ\'፣ \'ወደ ቀኝ ሂድ\' ያሉ አዝራሮችን ያክሉ።';

  @override
  String get howToWriteStep4Title => 'የአገናኝ አንጓዎች አንድ ላይ';

  @override
  String get howToWriteStep4Desc => 'እያንዳንዱ ውሳኔ ወደ የትኛው አንጓ ይምረጡ።';

  @override
  String get howToWriteStep5Title => 'የመጨረሻ ነጥቦችን አዘጋጅ';

  @override
  String get howToWriteStep5Desc =>
      'ታሪኩ የሚያልቅበትን አንጓዎች እንደ \'የመጨረሻ ነጥብ\' ምልክት ያድርጉበት።';

  @override
  String get gotItClose => 'ገባኝ ፣ ቅርብ';

  @override
  String get totalNodes => 'ጠቅላላ አንጓዎች';

  @override
  String get endPoints => 'የመጨረሻ ነጥቦች';

  @override
  String get noChoiceNodes => 'ምንም ምርጫዎች የሉም';

  @override
  String get unlinkedOptions => 'ግንኙነት ተቋርጧል';

  @override
  String get fullyLinked => 'ሙሉ በሙሉ የተገናኘ';

  @override
  String get missingLink => 'የሚጎድል አገናኝ';

  @override
  String get noOptions => 'ምንም አማራጮች የሉም';

  @override
  String get endNode => 'መጨረሻ መስቀለኛ መንገድ';

  @override
  String get unlinked => 'ግንኙነት ተቋርጧል';

  @override
  String get notSet => 'አልተዘጋጀም።';

  @override
  String nodeOptions(int count) {
    return 'አማራጮች፡$count';
  }

  @override
  String get deleteNodeWarning =>
      'እርግጠኛ ነዎት ይህን መስቀለኛ መንገድ እና የተገናኙት አማራጮቹን መሰረዝ ይፈልጋሉ?';

  @override
  String get treeStartNode => 'መስቀለኛ መንገድን ጀምር';

  @override
  String get treeNormalNode => 'መደበኛ መስቀለኛ መንገድ';

  @override
  String get treeEndNode => 'መጨረሻ መስቀለኛ መንገድ';

  @override
  String get treeWarning => 'የጠፋ/ስህተት';

  @override
  String routeTo(String target) {
    return 'ዒላማ፡ $target';
  }

  @override
  String get nodeEditor => 'መስቀለኛ አርታዒ';

  @override
  String get addNode => 'አዲስ መስቀለኛ መንገድ ያክሉ';

  @override
  String get editNode => 'መስቀለኛ መንገድ አርትዕ';

  @override
  String get nodeTitle => 'የመስቀለኛ መንገድ ርዕስ';

  @override
  String get nodeContent => 'የታሪክ ይዘት';

  @override
  String get nodeTitleHint => 'ለምሳሌ፡- ጨለማው ጫካ';

  @override
  String get nodeContentHint => 'በዚህ የታሪኩ ክፍል ውስጥ ምን ይሆናል? ሁኔታውን ግለጽ...';

  @override
  String get nodeIsEnd => 'ይህ የመጨረሻ ነጥብ ነው?';

  @override
  String get nodeIsEndDesc => 'ከተመረጠ ምንም አማራጮች አልተሰጡም እና ታሪኩ እዚህ ያበቃል።';

  @override
  String get options => 'አማራጮች';

  @override
  String get addOption => 'አማራጭ ያክሉ';

  @override
  String get optionTextHint => 'ለምሳሌ: ወደ ጫካው ጠልቀው ይሂዱ';

  @override
  String get targetNodeNotSet => 'የዒላማ መስቀለኛ መንገድ አልተዘጋጀም።';

  @override
  String targetNodeSet(String target) {
    return 'ዒላማ፡ $target';
  }

  @override
  String get selectTargetNode => 'የዒላማ መስቀለኛ መንገድን ይምረጡ';

  @override
  String get nodeStartStart => 'እንደገና ጀምር';

  @override
  String nodeTransitions(int count) {
    return 'ደረጃ $count';
  }

  @override
  String get decisionRequired => 'የሚያስፈልገው ውሳኔ፡-';

  @override
  String get noOptionForReader => 'እዚህ ለአንባቢ ምንም አማራጮች አልተጨመሩም።';

  @override
  String get optionNotLinked => 'ይህ አማራጭ እስካሁን ከማንኛውም መስቀለኛ መንገድ ጋር አልተገናኘም!';

  @override
  String get storyEnd => 'መጨረሻው';

  @override
  String storyEndSteps(int count) {
    return 'እዚህ መጨረሻ ላይ በ$count ደረጃዎች ደርሰዋል!';
  }

  @override
  String get storyEndChoices => 'ምርጫዎችህ ወደዚህ ፍጻሜ መራህ።';

  @override
  String get playAgainDiff => 'በተለያዩ ምርጫዎች እንደገና ይጫወቱ';

  @override
  String get badgeInteractive => 'በይነተገናኝ';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'ኦዲዮ መጽሐፍ';

  @override
  String get likeLoginRequired => 'ለመውደድ መግባት አለብህ።';

  @override
  String get giftLoginRequired => 'ስጦታ ለመላክ መግባት አለብህ።';

  @override
  String giftSentSuccess(int amount) {
    return '$amount ሳንቲሞች ለደራሲ ተልከዋል! አመሰግናለሁ 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'ስጦታ መላክ አልተሳካም፦ $error';
  }

  @override
  String errorOccurred(String error) {
    return 'ስህተት ተከስቷል፡$error';
  }

  @override
  String get targetNodeNotFound => 'የዒላማ መስቀለኛ መንገድ አልተገኘም።';

  @override
  String get noDataFound => 'ምንም ውሂብ አልተገኘም።';

  @override
  String get goBack => 'ተመለስ';

  @override
  String welcomeUser(String name) {
    return 'እንኳን ደህና መጣህ $name';
  }

  @override
  String get writeJourneyReady => 'ዛሬ በደራሲነት ጉዞዎ ላይ ምን ማድረግ ይችላሉ?';

  @override
  String get coAuthors => 'ተባባሪ ደራሲዎች';

  @override
  String get addCoAuthor => 'አክል';

  @override
  String get noCoAuthorsYet => 'እስካሁን ምንም ተባባሪ ደራሲዎች የሉም።';

  @override
  String get searchUserHint => 'በተጠቃሚ ስም ፈልግ...';

  @override
  String get coAuthorInviteTitle => 'የአብሮ ደራሲ ግብዣ';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName ለታሪኩ \'$senderName\' ተባባሪ ደራሲ አድርጎ ጨምሯል!';
  }

  @override
  String get unnamedStory => 'ያልተሰየመ ታሪክ';

  @override
  String get anonymousWriter => 'ደራሲ';

  @override
  String currentlyEditing(String name) {
    return 'በአሁኑ ጊዜ በማርትዕ ላይ፡ $name';
  }

  @override
  String get unnamedCoAuthor => 'አብሮ ደራሲ';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'ለ Codex Originals ቢያንስ 3 ምዕራፎችን በነጻ እንዲተው እንመክራለን። አንባቢዎች በመጀመሪያዎቹ ምዕራፎች ከተደሰቱ ቀሪውን ታሪክ መግዛት ይፈልጋሉ።';

  @override
  String get swipeUpForNextCody => 'ለሚቀጥለው ኮዲ ወደ ላይ ያንሸራትቱ';

  @override
  String get featuresSection => 'ባህሪያት';

  @override
  String get codexWrapped => 'ኮዴክስ ተጠቅልሎ';

  @override
  String get codexWrappedDesc => 'የእርስዎ ዓመታዊ የንባብ ማጠቃለያ';

  @override
  String get readingChallenges => 'የማንበብ ተግዳሮቶች';

  @override
  String get readingChallengesDesc => 'የማንበብ ግቦችዎን ያዘጋጁ';

  @override
  String get writingStreak => 'የአጻጻፍ ስልት';

  @override
  String get writingStreakDesc => 'የእለት ተእለት የመጻፍ ልማድህን ተከታተል።';

  @override
  String get bookClubs => 'የመጽሐፍ ክለቦች';

  @override
  String get bookClubsDesc => 'አብራችሁ አንብባችሁ ተወያዩ';

  @override
  String get writingMarathon => 'ማራቶን መጻፍ';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-ቅጥ ክስተቶች';

  @override
  String get wrappedLoading => 'አመትህን በማጠቃለል...';

  @override
  String get wrappedNoData => 'እስካሁን በቂ መረጃ የለም።';

  @override
  String get wrappedNoDataDesc =>
      'የእርስዎን Codex Wrapped ለመክፈት ማንበብ እና መጻፍ ይቀጥሉ!';

  @override
  String get wrappedSwipe => 'ያንሸራትቱ';

  @override
  String wrappedYourYear(int year) {
    return '$year የእርስዎ ዓመት ነበር!';
  }

  @override
  String get wrappedStoriesRead => 'ታሪኮች ይነበባሉ';

  @override
  String get wrappedTopGenre => 'ከፍተኛ ዘውግ';

  @override
  String get wrappedTopGenreDesc => 'ልብህን የሰረቀው ዘውግ';

  @override
  String get wrappedReadingTime => 'ጠቅላላ የንባብ ጊዜ';

  @override
  String get wrappedReadingTimeDesc => 'ወደ ታሪኮች ለመጥለቅ የቆዩ ሰዓታት';

  @override
  String get wrappedWordsRead => 'የቃል ማራቶን';

  @override
  String get wrappedWordsReadDesc => 'የሚነበቡ ቃላት';

  @override
  String get wrappedWriterSoul => 'የጸሐፊው ነፍስ';

  @override
  String get wrappedWriterSoulDesc => 'የተፃፉ ቃላት';

  @override
  String wrappedPercentile(int percentile) {
    return 'እርስዎ ከፍተኛው $percentile% ውስጥ ነዎት!';
  }

  @override
  String get wrappedPercentileDesc => 'በኮዴክስ አንባቢዎች መካከል';

  @override
  String get wrappedLongestStreak => 'ረጅሙ ጅምር';

  @override
  String get wrappedLongestStreakDesc => 'ተከታታይ የጽሑፍ ቀናት - ግሩም!';

  @override
  String get quizTitle => 'እርስዎ የትኛው ባህሪ ነዎት?';

  @override
  String get quizDesc => 'የግለሰባዊ ጥያቄዎችን ይውሰዱ!';

  @override
  String get quizYouAre => 'አንተ...';

  @override
  String quizShareText(String name) {
    return '$name አገኘሁ! የትኛው ገፀ ባህሪ ነህ? #ኮዴክስ';
  }

  @override
  String get quizChatBtn => 'ተወያይ';

  @override
  String get quoteStudioTitle => 'የጥቅስ ካርድ';

  @override
  String get quoteStudioShareBtn => 'አጋራ';

  @override
  String get quoteCardTitle => 'የጥቅስ ካርድ';

  @override
  String get quoteShare => 'አጋራ';

  @override
  String get challengesTitle => 'የማንበብ ተግዳሮቶች';

  @override
  String get challengesEmpty => 'እስካሁን ምንም ግቦች አልተቀመጡም።';

  @override
  String get challengesEmptyDesc => 'ተነሳሽነትዎን ለማሳደግ የንባብ ግቦችን ያዘጋጁ!';

  @override
  String get challengesAddGoal => 'ግብ ጨምር';

  @override
  String get challengesPickGoal => 'ግብ ይምረጡ';

  @override
  String get challengesSetTarget => 'ዒላማህን አዘጋጅ';

  @override
  String challengesGoalSet(int target) {
    return 'የግብ ስብስብ፡ $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year የንባብ ግብ';
  }

  @override
  String get challengeGenreExplorer => 'የዘውግ አሳሽ';

  @override
  String get challengeNewAuthors => 'አዲስ ደራሲ ግኝት';

  @override
  String get challengeReadingMarathon => 'የንባብ ማራቶን';

  @override
  String get challengeChapterHunter => 'ምዕራፍ አዳኝ';

  @override
  String get streakTitle => 'የአጻጻፍ ስልት';

  @override
  String get streakDaysInRow => 'በተከታታይ ቀናት';

  @override
  String streakLongest(int days) {
    return 'ረጅሙ፡ $days ቀናት';
  }

  @override
  String get streakCalendar => 'የቀን መቁጠሪያ መጻፍ';

  @override
  String get streakDailyGoal => 'ዕለታዊ ግብ';

  @override
  String get streakRecordStreak => 'ሪከርድ ሪከርድ';

  @override
  String get streakFreezing => 'ስትሮክ እየቀዘቀዘ ነው!';

  @override
  String get streakFreezingDesc => 'ዛሬ አልፃፉም። ለ 10 ሳንቲሞች ጅራፍዎን ያድኑ!';

  @override
  String get streakRescue => 'ማዳን';

  @override
  String get streakRescued => 'ጅራፍ ታድጓል! 🔥';

  @override
  String get streakNotEnoughCoins => 'በቂ ሳንቲሞች የሉም';

  @override
  String get streakLessLabel => 'ያነሰ';

  @override
  String get streakMoreLabel => 'ተጨማሪ';

  @override
  String get streakWords => 'ቃላት';

  @override
  String get bookClubTitle => 'የመጽሐፍ ክለቦች';

  @override
  String get bookClubDiscover => 'አግኝ';

  @override
  String get bookClubMine => 'የእኔ ክለቦች';

  @override
  String get bookClubCreate => 'ክለብ ይፍጠሩ';

  @override
  String get bookClubJoin => 'ተቀላቀል';

  @override
  String get bookClubJoined => 'ክለቡን ተቀላቀለ! 🎉';

  @override
  String get bookClubCreated => 'ክለብ ተፈጠረ! 🎉';

  @override
  String get bookClubNoClubs => 'እስካሁን ምንም ክለቦች የሉም። የመጀመሪያውን ይፍጠሩ!';

  @override
  String get bookClubNoJoined => 'እስካሁን ምንም ክለቦችን አልተቀላቀልክም።';

  @override
  String get bookClubName => 'የክለብ ስም';

  @override
  String get bookClubDescription => 'መግለጫ';

  @override
  String get bookClubStoryId => 'የታሪክ መታወቂያ (አማራጭ)';

  @override
  String bookClubMembers(int count) {
    return '$count አባላት';
  }

  @override
  String get liveReadingTitle => 'የቀጥታ ንባብ';

  @override
  String get liveLabel => 'ቀጥታ ስርጭት';

  @override
  String get liveListeners => 'አድማጮች';

  @override
  String get liveYouAreReading => 'እያነበብክ ነው።';

  @override
  String get liveYouAreListening => 'ማዳመጥ';

  @override
  String get liveReading => 'እያነበብክ ነው።';

  @override
  String get liveListening => 'ማዳመጥ';

  @override
  String get liveWriteMsg => 'መልእክት ጻፍ...';

  @override
  String get liveChatHint => 'መልዕክት ይተይቡ...';

  @override
  String get liveSessionEnded => 'ክፍለ ጊዜው አልቋል';

  @override
  String get betaReaderTitle => 'ቤታ አንባቢን ይምረጡ';

  @override
  String get betaReaderInfo =>
      'የተመረጡ አንባቢዎች ምዕራፉን ከመታተሙ በፊት ማንበብ እና አስተያየት መስጠት ይችላሉ። እስከ 5 ሰዎች መምረጥ ይችላሉ.';

  @override
  String betaReaderSend(int count) {
    return 'ላክ ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'ወደ $count ቤታ አንባቢዎች ተልኳል! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'ምንም ተከታዮች አልተገኙም።';

  @override
  String get betaInviteTitle => '📝 የቅድመ-ይሁንታ ንባብ ግብዣ';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return '\"$storyTitle\" — $storyTitle ከመታተሙ በፊት እንዲያነቡ ተጋብዘዋል!';
  }

  @override
  String get marathonTitle => 'ማራቶን መጻፍ';

  @override
  String get marathonStyle => 'NaNoWriMo ዘይቤ';

  @override
  String get marathonActiveEvents => 'ንቁ ክስተቶች';

  @override
  String get marathonLeaderboard => '🏆 የመሪዎች ሰሌዳ';

  @override
  String get marathonNoEvents => 'አሁን ምንም ንቁ ክስተቶች የሉም';

  @override
  String get marathonComingSoon => 'ትልቅ ማራቶን በህዳር ይጀምራል!';

  @override
  String get marathonJoin => 'ተቀላቀል';

  @override
  String marathonTargetWords(int target) {
    return 'ዒላማ፡ $target ቃላት';
  }

  @override
  String get marathonJoined => 'ማራቶንን ተቀላቅለዋል! ✍️';

  @override
  String get marathonWords => 'ቃላት';

  @override
  String marathonTarget(int count) {
    return 'ዒላማ፡ $count ቃላት';
  }

  @override
  String marathonWordCount(int count) {
    return '$count ቃላት';
  }

  @override
  String get giftChapterTitle => '🎁 የትዕይንት ክፍል ስጦታ!';

  @override
  String get giftChapterPrice => 'ለ 5 ሳንቲሞች';

  @override
  String get giftSearchUser => 'ተጠቃሚን ፈልግ...';

  @override
  String get giftSendBtn => 'ላክ 🎁';

  @override
  String get giftNotEnoughCoins => 'በቂ ሳንቲሞች የሉም';

  @override
  String get giftAlreadyOwned => 'ይህ ተጠቃሚ አስቀድሞ የዚህ ምዕራፍ ባለቤት ነው።';

  @override
  String get giftNotifTitle => '🎁 ምዕራፍ ስጦታ!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender ምዕራፍ \"$sender\" ሰጥተውዎታል!';
  }

  @override
  String get audioComments => 'የድምጽ አስተያየቶች';

  @override
  String get audioCommentsRecord => 'መዝገብ';

  @override
  String get audioCommentsStop => 'አቁም';

  @override
  String get audioCommentsEmpty =>
      'እስካሁን ምንም የድምጽ አስተያየቶች የሉም። የመጀመሪያው ይሁኑ! 🎙️';

  @override
  String get audioCommentAdded => 'የድምጽ አስተያየት ታክሏል!';

  @override
  String get spoilerLabel => '⚠️ ስፒለር — ለመግለጥ መታ ያድርጉ';

  @override
  String purchaseBuyAll(int price) {
    return 'ሁሉንም ይግዙ ($price ሳንቲሞች)';
  }

  @override
  String get purchaseBuyAllDesc => 'ሁሉንም ምዕራፎች በአንድ ጊዜ ይክፈቱ';

  @override
  String get purchaseBuyAllTitle => 'ሁሉንም ምዕራፎች ይግዙ';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'ለ$price ሳንቲሞች ሁሉንም ምዕራፎች ይከፈቱ? (20% ቅናሽ!)';
  }

  @override
  String get purchaseBuyBtn => 'ይግዙ';

  @override
  String get purchaseSuccess => 'ሁሉም ምዕራፎች ተከፍተዋል! 🎉';

  @override
  String get pdfExportTitle => 'እንደ PDF አውርድ';

  @override
  String get pdfExportDesc => 'ታሪኩን ከመስመር ውጭ ያንብቡ';

  @override
  String get pdfGenerating => 'ፒዲኤፍ በማመንጨት ላይ...';

  @override
  String get pdfGenerateError => 'ፒዲኤፍ መፍጠር አልተቻለም';

  @override
  String get voiceMappingTitle => 'የድምጽ ካርታ ስራ';

  @override
  String get voiceMappingSave => 'አስቀምጥ';

  @override
  String get voiceMappingInfo =>
      'ለእያንዳንዱ ቁምፊ የተለየ ድምጽ ይምረጡ። በTTS ንባብ ጊዜ ንግግሮች በካርታ በተዘጋጀ ድምጽ ይነበባሉ።';

  @override
  String get voiceMappingSaved => 'የድምጽ ካርታዎች ተቀምጠዋል! 🎙️';

  @override
  String get voiceMappingNarrator => 'ተራኪ';

  @override
  String get fanficLabel => 'የደጋፊ ልብ ወለድ';

  @override
  String get fanficOriginalStory => 'ኦሪጅናል ታሪክ';

  @override
  String get fanficBadge => 'የደጋፊ ልቦለድ';

  @override
  String get fanficCreateLabel => 'ይህ የደጋፊ ልብ ወለድ ነው?';

  @override
  String get fanficSelectOriginal => 'ዋናውን ታሪክ ይምረጡ';

  @override
  String get storyViews => 'እይታዎች';

  @override
  String get storyLikes => 'መውደዶች';

  @override
  String get storyStatus => 'ሁኔታ';

  @override
  String get storyCompleted => 'ተጠናቀቀ';

  @override
  String get storyOngoing => 'በመካሄድ ላይ';

  @override
  String get storyCopyright => 'የቅጂ መብት';

  @override
  String get storyAllRightsReserved => 'ሁሉም መብቶች የተጠበቁ ናቸው።';

  @override
  String get storyTargetAudience => 'የዒላማ ታዳሚዎች';

  @override
  String get storyGeneral => 'አጠቃላይ';

  @override
  String storyChapter(int num) {
    return 'ምዕራፍ $num';
  }

  @override
  String get settingsLibrary => 'ቤተ መፃህፍት';

  @override
  String get editorPicksManagement => 'የአርታዒ ምርጫዎች አስተዳደር';

  @override
  String get editorPicksAddList => 'ዝርዝር አክል';

  @override
  String get editorPicksCreateNew => 'አዲስ ፍጠር';

  @override
  String get editorPicksShowOnHome => 'ቤት ላይ አሳይ';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'ይህ ባህሪ ሲጠፋ ምርጫዎች በመነሻ ገጹ ላይ አይታዩም።';

  @override
  String get editorPicksNoneYet => 'እስካሁን ምንም የአርታዒ ምርጫ የለም።';

  @override
  String get editorPicksGetStarted => 'በ\"ዝርዝር አክል\" ወይም \"አዲስ ፍጠር\" ጀምር';

  @override
  String get editorPicksUntitled => 'ርዕስ አልባ';

  @override
  String get editorPicksUnknown => 'ያልታወቀ';

  @override
  String editorPicksStoryCount(int count) {
    return '$count ታሪኮች';
  }

  @override
  String get editorPicksDeactivate => 'አቦዝን';

  @override
  String get editorPicksActivate => 'አግብር';

  @override
  String get editorPicksChangePriority => 'ቅድሚያ ቀይር';

  @override
  String get editorPicksEdit => 'አርትዕ';

  @override
  String get editorPicksDeleteLabel => 'ሰርዝ';

  @override
  String get editorPicksPriorityHint => 'ቅድሚያ (ከፍተኛ = ከፍተኛ)';

  @override
  String get editorPicksCancel => 'ሰርዝ';

  @override
  String get editorPicksSave => 'አስቀምጥ';

  @override
  String get editorPicksDeleteTitle => 'ምርጫን ሰርዝ';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" ይሰረዛል። ኧረ';
  }

  @override
  String get editorPicksDeleteButton => 'ሰርዝ';

  @override
  String get editorPicksImportPublicLists => 'ይፋዊ ዝርዝሮችን አስመጣ';

  @override
  String get editorPicksNoPublicLists => 'ምንም የህዝብ ንባብ ዝርዝሮች አልተገኙም።';

  @override
  String get editorPicksUnnamed => 'ያልተሰየመ';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator ታሪኮች';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" ወደ የአርታዒ ምርጫዎች ታክሏል!';
  }

  @override
  String get editorPicksDefaultCurator => 'ኮዴክስ አርታዒያን';

  @override
  String get editorPicksNewPickTitle => 'የአዲስ አርታዒ ምርጫ';

  @override
  String get editorPicksTitleLabel => 'ርዕስ';

  @override
  String get editorPicksTitleHint => 'ለዝናባማ ቀናት...';

  @override
  String get editorPicksCuratorLabel => 'የአርታዒ ስም';

  @override
  String get editorPicksCoverUrlLabel => 'የሽፋን URL (አማራጭ)';

  @override
  String get editorPicksTagsLabel => 'መለያዎች (በነጠላ ሰረዝ ተለያይተዋል)';

  @override
  String get editorPicksTagsHint => 'የፍቅር, ጀብዱ';

  @override
  String get editorPicksCreateButton => 'ፍጠር';

  @override
  String get editorPicksCreatedSuccess => 'አዲስ ምርጫ ተፈጥሯል!';

  @override
  String get editorPicksEditTitle => 'ምርጫን ያርትዑ';

  @override
  String get editorPicksCoverUrlShort => 'የሽፋን URL';

  @override
  String get editorPicksTagsShortLabel => 'መለያዎች (ነጠላ ሰረዝ)';

  @override
  String get editorPicksUpdateButton => 'አዘምን';

  @override
  String get editorPicksSectionTitle => 'የአርታዒ ምርጫዎች';

  @override
  String get storyDnaTitle => 'የእርስዎ ታሪክ ዲ.ኤን.ኤ';

  @override
  String get storyDnaSubtitle => 'የማንበብ ልማዶችህ';

  @override
  String get writerStories => 'ታሪኮች';

  @override
  String get writerReads => 'ያነባል።';

  @override
  String get writerFollowers => 'ተከታዮች';

  @override
  String get searchInStories => 'በተረት ፈልግ...';

  @override
  String get collaboratorsTab => 'ተባባሪዎች';

  @override
  String get quickActions => 'ፈጣን እርምጃዎች';

  @override
  String get previewAction => 'ቅድመ እይታ';

  @override
  String get finishAction => 'ጨርስ';

  @override
  String get continueAction => 'ቀጥል';

  @override
  String get mapTab => 'ካርታ';

  @override
  String get relationsTab => 'ግንኙነት';

  @override
  String get detailedAnalysis => 'ዝርዝር ትንታኔ';

  @override
  String get analyticsSubtitle => 'የእርስዎን ታሪክ አፈጻጸም እና ታዳሚ ያግኙ።';

  @override
  String get editMetadata => 'ዲበ ውሂብን ያርትዑ';

  @override
  String get markAsCompleted => 'እንደተጠናቀቀ ምልክት አድርግበት';

  @override
  String get markAsOngoing => 'እንደቀጠለ ምልክት አድርግበት';

  @override
  String get dangerZone => 'አደገኛ ዞን';

  @override
  String get deleteStoryPermanently => 'ታሪክን እስከመጨረሻው ሰርዝ';

  @override
  String get globalRanking => 'ግሎባል ደረጃ አሰጣጥ';

  @override
  String get newAudioChapterTitle => 'አዲስ የድምጽ ክፍል';

  @override
  String get untitledStory => 'ርዕስ የሌለው';

  @override
  String get anAuthor => 'ደራሲ';

  @override
  String get tapToContinue => 'ለመቀጠል መታ ያድርጉ';

  @override
  String get deleteDraft => 'ረቂቅ ሰርዝ';

  @override
  String get deleteDraftConfirm => 'እርግጠኛ ነዎት ይህን ረቂቅ እስከመጨረሻው መሰረዝ ይፈልጋሉ?';

  @override
  String get deleteAction => 'ሰርዝ';

  @override
  String get analysisTab => 'ትንተና';

  @override
  String get notEnoughChaptersForAnalysis => 'ለመተንተን በቂ ምዕራፎች የሉም።';

  @override
  String get engagementScore => 'የተሳትፎ ውጤት';

  @override
  String get readingConsistency => 'የንባብ ወጥነት';

  @override
  String get chapterTransitionRate => 'የምዕራፍ ሽግግር መጠን (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'የደንበኝነት ምዝገባን ያስተዳድሩ';

  @override
  String get mySubscribers => 'የእኔ ተመዝጋቢዎች';

  @override
  String get mySubscribersDesc => 'ተመዝጋቢዎችዎን ይመልከቱ';

  @override
  String get appearance => 'መልክ';

  @override
  String get mySubscriptionsTitle => 'የእኔ ምዝገባዎች';

  @override
  String get webVersionBeta => 'የድር ስሪት (ቤታ)';

  @override
  String get webServer => 'የድር አገልጋይ';

  @override
  String webServerRunning(String url) {
    return 'በመሮጥ ላይ፡ $url';
  }

  @override
  String get webServerDesc => 'ታሪኮችዎን ከዴስክቶፕዎ አሳሽ ይፃፉ';

  @override
  String get addressCopied => 'አድራሻ ወደ ቅንጥብ ሰሌዳ ተቀድቷል!';

  @override
  String get webVersionTitle => 'ኮዴክስ ድር ስሪት';

  @override
  String get betaLabel => 'ቤታ';

  @override
  String get webVersionDesc =>
      'የኮዴክስ ድር ስሪት በአሁኑ ጊዜ በቅድመ-ይሁንታ ላይ እና በእንቅስቃሴ ላይ ነው። ይህ ባህሪ መተግበሪያውን ለሚጠቀሙ ደራሲዎች ብቻ ይገኛል።';

  @override
  String get whyWebVersion => 'ለምን የድር ስሪት?';

  @override
  String get webFeature1 =>
      'በትልቁ ስክሪን ላይ በምቾት ይፃፉ — ታሪኮችዎን በብቃት ለመፃፍ የዴስክቶፕዎን ሰፊ ስክሪን እና ሙሉ ቁልፍ ሰሌዳ ይጠቀሙ።';

  @override
  String get webFeature2 =>
      'ቅጽበታዊ ማመሳሰል — በስልክዎ ወይም በድርዎ ላይ የሚጽፉት ሁሉም ነገር ወዲያውኑ በሌላኛው መድረክ ላይ ይታያል።';

  @override
  String get webFeature3 =>
      'ሙያዊ የመጻፍ ልምድ — ሰፊ አርታኢ፣ የላቀ የመሳሪያ አሞሌ እና ዴስክቶፕን በተበጀ በይነገጽ የጸሐፊዎን ልምድ ወደሚቀጥለው ደረጃ ይውሰዱት።';

  @override
  String get connectionInfo => 'የግንኙነት መረጃ';

  @override
  String get connectionDesc =>
      'ከላይ ያለውን አድራሻ በኮምፒተርዎ አሳሽ ውስጥ ይክፈቱ። ስልክዎ እና ኮምፒውተርዎ በተመሳሳይ የWi-Fi አውታረ መረብ ላይ መሆን አለባቸው።';

  @override
  String get betaWarning =>
      'አንዳንድ ባህሪያት በቅድመ-ይሁንታ ጊዜ የተገደቡ ሊሆኑ ይችላሉ፣ ወይም ያልተጠበቁ ስህተቶች ሊከሰቱ ይችላሉ። 13 የተለያዩ ቋንቋዎችን ይደግፋል ነገር ግን የጎደሉ ትርጉሞች ሊኖሩ ይችላሉ. የእርስዎ አስተያየት ለእኛ በጣም ጠቃሚ ነው።';

  @override
  String get okButton => 'እሺ';

  @override
  String get themeTitle => 'ጭብጥ';

  @override
  String get themeLight => 'ብርሃን';

  @override
  String get themeDark => 'ጨለማ';

  @override
  String get themeSystem => 'ስርዓት';

  @override
  String get chooseTheme => 'ገጽታ ይምረጡ';

  @override
  String get followDeviceSetting => 'የመሣሪያ ቅንብርን ይከተሉ';

  @override
  String get brightTheme => 'ብሩህ ገጽታ';

  @override
  String get darkThemeDesc => 'ጨለማ ጭብጥ';

  @override
  String get wrappedTotalReadTime => 'ጠቅላላ የንባብ ጊዜ';

  @override
  String get wrappedReadHoursDesc => 'ሰአታት ወደ ታሪኮች ዘልቀው ገቡ';

  @override
  String get wrappedWordMarathon => 'የቃል ማራቶን';

  @override
  String get wrappedAuthorSoul => 'ደራሲ ነፍስ';

  @override
  String get wrappedWordsWrittenDesc => 'የተፃፉ ቃላት';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'ከፍተኛ $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'በኮዴክስ አንባቢዎች መካከል';

  @override
  String wrappedStreakDays(int days) {
    return '$days ቀናት';
  }

  @override
  String get wrappedStreakDesc => 'በተከታታይ ጽፏል - አስደናቂ!';

  @override
  String get wrappedKeepExploring => 'ማሰስዎን ይቀጥሉ!';

  @override
  String get challengeYearlyBooksDesc => 'በዚህ አመት ስንት ታሪኮችን ታነባለህ?';

  @override
  String get challengeMonthlyGenres => 'የዘውግ አሳሽ';

  @override
  String get challengeMonthlyGenresDesc => 'በዚህ ወር ታሪኮችን በተለያዩ ዘውጎች ያንብቡ';

  @override
  String get challengeNewAuthorsDesc => 'በዚህ ዓመት አዳዲስ ደራሲዎችን ያግኙ';

  @override
  String get challengeReadingHours => 'የንባብ ማራቶን';

  @override
  String get challengeReadingHoursDesc => 'በዚህ አመት ስንት ሰዓት ታነባለህ?';

  @override
  String get challengeChaptersRead => 'ምዕራፍ አዳኝ';

  @override
  String get challengeChaptersReadDesc => 'በዚህ አመት ስንት ምዕራፎችን ትጨርሳለህ?';

  @override
  String get challengeTypeTitle1 => 'አመታዊ የንባብ ግብ';

  @override
  String get challengeTypeTitle2 => 'የዘውግ አሳሽ';

  @override
  String get challengeTypeTitle3 => 'አዲስ ደራሲ ግኝት';

  @override
  String get challengeTypeTitle4 => 'የንባብ ማራቶን';

  @override
  String get challengeTypeTitle5 => 'ምዕራፍ አዳኝ';

  @override
  String get challengeTypeDesc1 => 'ታሪኮችን ማንበብ';

  @override
  String get challengeTypeDesc2 => 'የተለያዩ ዘውጎችን ያግኙ';

  @override
  String get challengeTypeDesc3 => 'አዳዲስ ደራሲዎችን ያግኙ';

  @override
  String get challengeTypeDesc4 => 'የንባብ ሰዓቶች';

  @override
  String get challengeTypeDesc5 => 'ምዕራፎችን ማጠናቀቅ';

  @override
  String get bookClubNotStarted => 'ገና አልተጀመረም።';

  @override
  String get bookClubDefaultName => 'የመጽሐፍ ክበብ';

  @override
  String get bookClubWeek1 => 'ሳምንት 1';

  @override
  String get challengeDefault => 'ፈታኝ';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'በመተየብ ላይ...';

  @override
  String get startChatConversation => 'ውይይቱን ለመጀመር የመጀመሪያውን መልእክት ይላኩ።';

  @override
  String get chatBubblePost => 'ለጥፍ';

  @override
  String get chatBubblePostNotFound => 'ልጥፍ አልተገኘም።';

  @override
  String get chatBubbleAnonymous => 'ስም የለሽ';

  @override
  String get chatBubbleStory => 'ታሪክ';

  @override
  String get chatBubbleRead => 'አንብብ';

  @override
  String get errorLoadingContent => 'ይዘትን መጫን ላይ ስህተት።';

  @override
  String get newLikeTitle => 'አዲስ መውደድ!';

  @override
  String chapterWithNumber(int number) {
    return 'ምዕራፍ $number';
  }

  @override
  String get nextChapter => 'ቀጣይ ምዕራፍ';

  @override
  String get prevChapter => 'ያለፈው ምዕራፍ';

  @override
  String get shareSelectedText => 'የተመረጠውን ጽሑፍ አጋራ';

  @override
  String get selectTextFirst => 'መጀመሪያ ጽሑፍ ይምረጡ';

  @override
  String get shareAsDiscussionDescription => 'በውይይቶች ውስጥ እንደ ልጥፍ አጋራ';

  @override
  String get shareStoryToFriendDescription => 'ታሪኩን እንደ መልእክት ላኩ።';

  @override
  String get selectTextToShare => 'ለማጋራት ጽሑፍ ይምረጡ';

  @override
  String get autoArrange => 'በራስ-አደራደር';

  @override
  String get factionPowerInfluence => 'የኃይል እና ተጽዕኖ እሴቶች';

  @override
  String get factionPower => 'ኃይል';

  @override
  String get factionInfluence => 'ተጽዕኖ';

  @override
  String get factionLeader => 'አንጃ መሪ';

  @override
  String get factionLeaderRole => 'መሪ';

  @override
  String get factionNoLeaderSelected => 'መሪ አልተመረጠም።';

  @override
  String get factionNoLeader => 'መሪ የለም።';

  @override
  String get factionNoMembers => 'በዚህ ክፍል ውስጥ እስካሁን ምንም አባላት የሉም።';

  @override
  String factionPowerPercent(String value) {
    return 'የክፍል ኃይል፡ $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'ተጽዕኖ፡ $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'መሪ፡ $name';
  }

  @override
  String get factionPowerLabel => 'ኃይል';

  @override
  String get factionInfluenceLabel => 'ተጽዕኖ';

  @override
  String get timelineDateLabel => 'ቀን / ሰዓት';

  @override
  String get mapLoadError => 'ካርታ መጫን አልተቻለም (CORS / Network)';

  @override
  String get mapCartographyPanel => 'የካርቶግራፊ ፓነል';

  @override
  String get mapAllLocations => 'ሁሉም ቦታዎች';

  @override
  String get mapNoLocationsFound => 'ምንም አካባቢዎች አልተገኙም።';

  @override
  String get mapPinLocationType => 'የአካባቢ አይነት';

  @override
  String get mapPinDefault => 'መደበኛ ነጥብ';

  @override
  String get mapPinCastle => 'ቤተመንግስት / ጠንካራ ቦታ';

  @override
  String get mapPinCity => 'ከተማ / ሰፈራ';

  @override
  String get mapPinForest => 'ጫካ / ክልል';

  @override
  String get mapPinDungeon => 'የወህኒ ቤት / ሴላር';

  @override
  String get mapPinTemple => 'መቅደስ/የተቀደሰ አካባቢ';

  @override
  String get relationTreeView => 'የቤተሰብ ዛፍ';

  @override
  String get relationNetworkView => 'ግንኙነት አውታረ መረብ';

  @override
  String generationLevel(int level) {
    return 'ትውልድ $level';
  }

  @override
  String get spouse => 'የትዳር ጓደኛ';

  @override
  String get siblings => 'እህትማማቾች';

  @override
  String get descendants => 'ዘሮች';

  @override
  String get ancestors => 'ቅድመ አያቶች';

  @override
  String get familyTreeTab => 'የቤተሰብ ዛፍ';

  @override
  String get moreFamilyTrees => 'ተጨማሪ';

  @override
  String get createFamilyTree => 'የቤተሰብ ዛፍ ይፍጠሩ';

  @override
  String get familyTreeName => 'የቤተሰብ ስም';

  @override
  String get familyTreeNameHint => 'ለምሳሌ. የክራውሊ ቤተሰብ';

  @override
  String get addFamilyMember => 'አባል ጨምር';

  @override
  String get editFamilyMember => 'አባል አርትዕ';

  @override
  String get memberName => 'ስም';

  @override
  String get memberNameHint => 'የሰው ስም አስገባ';

  @override
  String get relatedTo => 'ተዛማጅ ከ';

  @override
  String get relationLabelTitle => 'ግንኙነት';

  @override
  String get relationLabelHint => 'ለምሳሌ. ልጅ፣ ሴት ልጅ፣ የትዳር ጓደኛ፣ የልጅ ልጅ...';

  @override
  String get familyFounder => 'የቤተሰብ መስራች';

  @override
  String get noFamilyTreesYet => 'እስካሁን ምንም የቤተሰብ ዛፎች አልተፈጠሩም።';

  @override
  String get noMembersYet => 'በዚህ ዛፍ ውስጥ እስካሁን ምንም አባላት የሉም።\nመስራቹን በማከል ይጀምሩ።';

  @override
  String get deleteFamilyTree => 'የቤተሰብ ዛፍን ሰርዝ';

  @override
  String get deleteMember => 'አባል ሰርዝ';

  @override
  String get familyTreeDeleteConfirm =>
      'እርግጠኛ ነዎት ይህን የቤተሰብ ዛፍ እና ሁሉንም አባላቶቹን መሰረዝ ይፈልጋሉ?';

  @override
  String get memberDeleteConfirm => 'እርግጠኛ ነዎት ይህን አባል መሰረዝ ይፈልጋሉ?';

  @override
  String get familyTreeCreated => 'የቤተሰብ ዛፍ ተፈጠረ.';

  @override
  String get selectNone => 'የለም (ሥር ቅድመ አያት)';

  @override
  String get founderLabel => 'መስራች';

  @override
  String get swipeUpDiscover => 'ለማግኘት ወደ ላይ ያንሸራትቱ';

  @override
  String get postSaved => 'ልጥፍ ተቀምጧል!';

  @override
  String get postUnsaved => 'ልጥፍ ከተቀመጠው ተወግዷል።';

  @override
  String dailySwipesRemaining(int count) {
    return 'ዕለታዊ ማንሸራተት ወደ ግራ፡ $count';
  }

  @override
  String get matchEveryone => 'ሁሉም ሰው';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'የጋራ ፍላጎት፡ $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'የጋራ ልብወለድ ጣዕም ✍️';

  @override
  String get authorCompatibility => 'የደራሲ ተኳኋኝነት ✨';

  @override
  String get itsAMatch => 'ግጥሚያ ነው! 🎉';

  @override
  String get icebreakerPrompt =>
      'የበረዶ ሰባሪ፡ ጠይቋቸው፡-\n\" ስትጽፍ በጣም የሚያነሳሳህ ምንድን ነው?\" ✍️';

  @override
  String get addBook => 'መጽሐፍ ጨምር';

  @override
  String get matchProfilePreviewReason => 'የመገለጫ ቅድመ እይታ ✨';

  @override
  String get profileDefaultName => 'ስም';

  @override
  String get genrePsychology => 'ሳይኮሎጂ';

  @override
  String get genrePersonalGrowth => 'የግል እድገት';

  @override
  String get focusModeTitle => 'የትኩረት ሁነታ (ፖሞዶሮ)';

  @override
  String get focusModeTooltip => 'የትኩረት ሁነታ (ፖሞዶሮ)';

  @override
  String get focusModeDescription =>
      'የማንበብ ጊዜዎን ያዘጋጁ እና ትኩረት ይስጡ። ጊዜው ሲያልቅ 25 XP ያገኛሉ!';

  @override
  String get focusModeComplete => 'የትኩረት ሁነታን በተሳካ ሁኔታ አጠናቅቀዋል! 25 XP አግኝተዋል።';

  @override
  String get focusModeCongrats => 'እንኳን ደስ አላችሁ!';

  @override
  String get focusModeClose => 'ዝጋ';

  @override
  String get focusModePause => 'ለአፍታ አቁም';

  @override
  String get focusModeResume => 'ከቆመበት ቀጥል';

  @override
  String get focusModeStop => 'አቁም';

  @override
  String get focusModeTestLabel => '10 ሰከንድ (የሙከራ ሁነታ)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes ደቂቃ';
  }

  @override
  String get messagesTab => 'መልዕክቶች';

  @override
  String get newDiscussion => 'አዲስ ውይይት';

  @override
  String get filters => 'ማጣሪያዎች';

  @override
  String get allPosts => 'ሁሉም ልጥፎች';

  @override
  String get popularTopics => 'ታዋቂ ርዕሶች';

  @override
  String get myPosts => 'የእኔ ልጥፎች';

  @override
  String get communityFeed => 'የማህበረሰብ ምግብ';

  @override
  String get searchDiscussionsHint => 'ውይይቶችን ፈልግ...';

  @override
  String get popupAnnouncements => 'የብቅ-ባይ ማስታወቂያዎች';

  @override
  String get popupAnnouncementsDesc =>
      'በመተግበሪያ እና በድር ጅምር ላይ ለተጠቃሚዎች የሚታዩ ብጁ የማስታወቂያ ብቅ-ባዮችን ያቀናብሩ።';

  @override
  String get newPopupAnnouncement => 'አዲስ የብቅ-ባይ ማስታወቂያ';

  @override
  String get editPopupAnnouncement => 'ማስታወቂያ ያርትዑ';

  @override
  String get popupTitle => 'የማስታወቂያ ርዕስ';

  @override
  String get popupMessage => 'የማስታወቂያ መልእክት';

  @override
  String get popupImageUrl => 'የባነር ምስል ዩአርኤል (አማራጭ)';

  @override
  String get popupButtonText => 'የአዝራር ጽሑፍ';

  @override
  String get popupActionUrl => 'የድርጊት ማገናኛ (ዩአርኤል - አማራጭ)';

  @override
  String get popupActiveDays => 'የማሳያ ቆይታ';

  @override
  String get popupPlatform => 'የዒላማ መድረክ';

  @override
  String get popupAllPlatforms => 'ሁሉም መድረኮች';

  @override
  String get popupOnlyMobile => 'ሞባይል ብቻ';

  @override
  String get popupOnlyWeb => 'ድር ብቻ';

  @override
  String get popupPublishNow => 'አሁን ያትሙ';

  @override
  String get popupAutoTranslateAll => 'ወደ ሁሉም ቋንቋዎች ተርጉም።';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ በተሳካ ሁኔታ በራስ-ሰር ወደ 13 ቋንቋዎች ተተርጉሟል! ለመገምገም ትሮችን ይመልከቱ።';

  @override
  String get popupPreview => 'ቅድመ እይታ';

  @override
  String get popupPreviewMode => 'ቅድመ እይታ ሁነታ (የአስተዳዳሪ ሙከራ)';

  @override
  String get popupStatistics => 'ስታትስቲክስ';

  @override
  String get popupViews => 'እይታዎች';

  @override
  String get popupClicks => 'ጠቅታዎች';

  @override
  String get popupCtr => 'የጠቅታ መጠን (CTR)';

  @override
  String get popupRemainingDays => 'የሚቀረው ቆይታ';

  @override
  String get popupUnlimited => 'ያልተገደበ / ያልተወሰነ';

  @override
  String get popupResetStats => 'ስታቲስቲክስን ዳግም አስጀምር';

  @override
  String get popupDeleteConfirm => 'እርግጠኛ ነዎት ይህን ማስታወቂያ መሰረዝ ይፈልጋሉ?';

  @override
  String get popupResetStatsConfirm =>
      'እርግጠኛ ነዎት የስታቲስቲክ ቆጣሪዎችን ዳግም ማስጀመር ይፈልጋሉ?';

  @override
  String get popupNoAnnouncements => 'እስካሁን ምንም ብቅ ባይ ማስታወቂያዎች አልተጨመሩም።';

  @override
  String get popupInspectNow => 'አሁን መርምር';

  @override
  String get subscriptionMobileOnlyNotice =>
      'ለደራሲው ደንበኝነት ለመመዝገብ እና ፕሪሚየም ይዘትን ለማግኘት፣ እባክዎ የኮዴክስ ሞባይል መተግበሪያን ይጠቀሙ።';

  @override
  String get subscriptionRequiredNotice =>
      'የደንበኝነት ምዝገባ ማመልከቻ አልጸደቀም ወይም ገቢር አይደለም።';

  @override
  String get directMessages => 'ቀጥተኛ መልዕክቶች';

  @override
  String get selectChatToStart => 'መወያየት ለመጀመር ከዝርዝሩ ውስጥ ንግግር ምረጥ።';

  @override
  String get searchChats => 'ውይይቶችን ወይም ተጠቃሚዎችን ፈልግ...';

  @override
  String get typeYourMessage => 'መልዕክት ይተይቡ...';

  @override
  String get onlineNow => 'በመስመር ላይ';

  @override
  String get adminPortal => 'ኮዴክስ አስተዳዳሪ ፖርታል';

  @override
  String get adminPortalSubtitle => 'የተሟላ ሥርዓት፣ ይዘት እና የተጠቃሚ አስተዳደር ማዕከል';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'ታሪክ ሰርዝ';

  @override
  String get kullanicilarinCihazDilineGore =>
      'በተጠቃሚው መሣሪያ ቋንቋ መሰረት የኢሞጂ አበባ ማሳወቂያዎችን ይልካል።';

  @override
  String get profilBasariylaTamamlandi => 'መገለጫ በተሳካ ሁኔታ ተጠናቅቋል!';

  @override
  String get yetkisizErisim => '⛔ ያልተፈቀደ መዳረሻ';

  @override
  String get yeniHikayeBaslat => 'አዲስ ታሪክ ጀምር';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'በመገለጫዎ አናት ላይ የሚታይ ትልቅ ምስል። የሚመከር፡ 1500x500 ፒክስል';

  @override
  String get countKullaniciyaBildirimGonderildi => '✅ ተጠቃሚን ለመቁጠር ማሳወቂያ ተልኳል!';

  @override
  String get buHikayeYetiskinIcerik => 'ይህ ታሪክ የአዋቂዎችን ይዘት ይዟል።';

  @override
  String get gider => 'ወጪ';

  @override
  String get dugumKaydedildi => 'መስቀለኛ መንገድ ተቀምጧል.';

  @override
  String get str1Bolum => '1 ክፍል';

  @override
  String get yeniBolumYaz => 'አዲስ ምዕራፍ ጻፍ';

  @override
  String get hikayeYayinlansinMi => 'ታሪኩን ያትሙ?';

  @override
  String get kanalBulunamadi => 'ቻናል አልተገኘም።';

  @override
  String get str7Gun1Hafta => '7 ቀናት (1 ሳምንት)';

  @override
  String get hataNexterror => 'ስህተት፡ next.ስህተት';

  @override
  String get paraKazanmaSatinAlma => 'ገንዘብ ማግኘት, ግዢ እና ኃላፊነቶች';

  @override
  String get istatistiklerSifirlandi => 'ስታቲስቲክስ ዳግም ተጀምሯል።';

  @override
  String get henuzYorumYoknilkYorumu =>
      'እስካሁን ምንም አስተያየት የለም።\\nአስተያየት ለመስጠት የመጀመሪያው ይሁኑ!';

  @override
  String get ellerSerbestAkilliKaydirma => 'ከእጅ-ነጻ ስማርት ማሸብለል';

  @override
  String get bolumBasligiYazin => 'የክፍል ርዕስ ጻፍ...';

  @override
  String get hikayeyiSil1 => 'ታሪክ ሰርዝ';

  @override
  String get bosBolumEkle => 'ባዶ ክፍልን ያክሉ';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz => 'ለራስህ ታሪክ ስጦታ መላክ አትችልም!';

  @override
  String get ortalamaOkumaSuresi => 'አማካይ የንባብ ጊዜ';

  @override
  String get kapakFotografiGuncellendi => 'የሽፋን ፎቶ ተዘምኗል!';

  @override
  String get buHikayeIcinHediye => 'የስጦታ መላኪያ ባህሪ ለዚህ ታሪክ ንቁ አይደለም።';

  @override
  String get henuzTartismaBulunmuyor => 'እስካሁን ምንም ውይይቶች የሉም።';

  @override
  String get girisYapmalisiniz => 'መግባት አለብህ።';

  @override
  String get sihirbazMaceraniziHazirladi => 'ጠንቋዩ ጀብዱዎን አዘጋጅቷል!';

  @override
  String get magazaUrunIdSku => 'የማከማቻ ምርት መታወቂያ (ኤስኬዩ)';

  @override
  String get tumKullanicilaraBildirimGonder => 'ለሁሉም ተጠቃሚዎች ማስታወቂያ ላክ';

  @override
  String get bolumleriYonet => 'ክፍሎችን ያስተዳድሩ';

  @override
  String get girisYapmanizGerekiyor => 'መግባት አለብህ';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'አንጓዎችን ሲጨምሩ የመንገድ ካርታው በራስ-ሰር ይፈጠራል።';

  @override
  String get islemYapiliyor => 'ግብይት በሂደት ላይ...';

  @override
  String get ulkeDagilimi => '🌍 የሀገር ክፍፍል';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate (ውሂብ[';

  @override
  String get metinKopyalandi => 'ጽሑፍ ተቀድቷል።';

  @override
  String get secenekI1Orn => 'አማራጭ i + 1 (ለምሳሌ፡ ወደ ግራ ውሰድ)';

  @override
  String get profilFotografi => 'የመገለጫ ፎቶ';

  @override
  String get sonGuncellenen => 'መጨረሻ የዘመነው';

  @override
  String get sesDosyasiBasariylaYuklendi => 'የድምጽ ፋይሉ በተሳካ ሁኔታ ተሰቅሏል።';

  @override
  String get buyut => 'ማስፋት';

  @override
  String get hikayeBasariylaSilindi => 'ታሪኩ በተሳካ ሁኔታ ተሰርዟል።';

  @override
  String get henuzKullaniciDilVerisi => 'እስካሁን ምንም የተጠቃሚ ቋንቋ ውሂብ የለም።';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 ቀናት (1 ወር)';

  @override
  String get sesEsleme => 'የድምጽ ማዛመድ';

  @override
  String get pleaseSelectAChannel => 'እባክዎ የሰርጥ ምስል ይምረጡ';

  @override
  String get coinMiktari => 'የሳንቲም መጠን';

  @override
  String get siralamayiGuncelle => 'ደረጃ አሰጣጥን አዘምን';

  @override
  String get str2026CodexTumHaklari => '© 2026 ኮዴክስ. ሁሉም መብቶች የተጠበቁ ናቸው።';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'ድምጽዎ በተሳካ ሁኔታ ተመዝግቧል! የታሪኩ እጣ ፈንታ እየተወሰነ ነው።';

  @override
  String get gelir => 'ገቢ';

  @override
  String get birMesajYazinGondermek =>
      'መልዕክት ይተይቡ... (ለመላክ አስገባ፣ ለአዲስ መስመር Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'የመለያዎን ደህንነት እና የተጠቃሚ ምርጫዎችን ያስተዳድሩ።';

  @override
  String get profilFotografiGuncellendi => 'የመገለጫ ፎቶ ተዘምኗል!';

  @override
  String get profiliGor => 'መገለጫ ይመልከቱ';

  @override
  String get gelismisOzellikler => 'የላቀ ባህሪያት';

  @override
  String get sekmeBulunamadi => 'ትር አልተገኘም።';

  @override
  String get appleGirisHatasiE => 'የአፕል መግቢያ ስህተት፡- ሠ';

  @override
  String get profiliGoruntule => 'መገለጫ ይመልከቱ';

  @override
  String get detayIcinTikla => 'ለዝርዝሩ ጠቅ ያድርጉ';

  @override
  String get yapayZekaOzellikleriniTum => 'ለሁሉም ተጠቃሚዎች የ AI ባህሪያትን ያብሩ/ያጥፉ።';

  @override
  String get str1BuradanBasla => '1. እዚህ ጀምር';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'እርግጠኛ ነህ ከመለያህ መውጣት ትፈልጋለህ?';

  @override
  String get ornekAlintiEkle => '🎲 የናሙና ጥቅስ ያክሉ';

  @override
  String get str3Gun => '3 ቀናት';

  @override
  String get hikayeDallanmaHaritasi => 'የታሪክ ቅርንጫፍ ካርታ';

  @override
  String get enCokOkunan10 => 'በጣም የተነበቡ 10 ምርጥ ታሪኮች';

  @override
  String get yazarVeyaKullaniciAra => 'ደራሲን ወይም ተጠቃሚን ፈልግ...';

  @override
  String get buyuMaceraOkulVe => 'አስማት፣ ጀብዱ፣ ትምህርት ቤት እና አስማጭ ዩኒቨርስ';

  @override
  String get ornCodex32Buyuk => 'ምሳሌ፡ Codex 3.2 ዋና ዝመና!';

  @override
  String get yeniBolumOlusturVe => 'Create & Link New Chapter';

  @override
  String get otomatikTaslakOlusturur => 'በራስ-ሰር ረቂቆችን ይፈጥራል';

  @override
  String get yorumunuzuYazin => 'አስተያየትህን ጻፍ...';

  @override
  String get lutfenBirHikayeSecin => 'እባክዎ ታሪክ ይምረጡ።';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'እንደ የሚከፈልበት ታሪክ ያትሙ';

  @override
  String get degistir => 'ለውጥ';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ ተጠቃሚን በቋንቋዎች ለመቁጠር ማሳወቂያ ተልኳል[የተመረጠ ቋንቋ]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'የሚጫወቱ ፋይሎች አልተገኙም።';

  @override
  String get yoneticiPaneliniAc => 'የአስተዳዳሪ ፓነልን ይክፈቱ';

  @override
  String get siralama => 'ዝግጅት';

  @override
  String get henuzMesajinizYok => 'እስካሁን ምንም መልእክት የሎትም።';

  @override
  String get str10801620Onerilir => '1080×1620 ይመከራል';

  @override
  String get okumaHizi => 'የንባብ ፍጥነት';

  @override
  String get lutfenEnAzBir => 'እባክዎን ርእስ እና የማስታወቂያ ጽሁፍ ቢያንስ በአንድ ቋንቋ ይሙሉ።';

  @override
  String get yonlendirmeLinkiUrlTum => 'ሪፈራል ማገናኛ (ዩአርኤል - ለሁሉም ቋንቋዎች የተለመደ)';

  @override
  String get str14Gun2Hafta => '14 ቀናት (2 ሳምንታት)';

  @override
  String get str10Bolum => '10 ክፍሎች';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'እስካሁን ምንም የፆታ መረጃ የለም።';

  @override
  String get platformKurallariKullanimKosullari =>
      'የመሣሪያ ስርዓት ህጎች፣ የአጠቃቀም ውል እና የግላዊነት ፖሊሲዎች።';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'በእርስዎ ታሪኮች እና አስተያየቶች ውስጥ የሚታይ ክብ አምሳያ።';

  @override
  String get sehirDagilimi => '🏙️ የከተማ ስርጭት';

  @override
  String get tumKullanicilaraBildirimGonderir => 'ለሁሉም ተጠቃሚዎች ማሳወቂያ ይልካል።';

  @override
  String get tumHayaletVerileriSiler =>
      'ሁሉንም የ ghost ውሂብ ይሰርዛል እና ቆጣሪዎቹን ከእውነተኛ ውሂብ ጋር ያመሳስለዋል።';

  @override
  String get altin => 'ወርቅ';

  @override
  String get enCokBegenilen => 'በጣም የተወደደ';

  @override
  String get magazaUrunId => 'የመደብር ምርት መታወቂያ';

  @override
  String get enFazla2Secenek => 'ከፍተኛው 2 አማራጮች';

  @override
  String get kisaBirAltNot => 'አጭር የግርጌ ማስታወሻ ወይም አውድ ማከል ትችላለህ።';

  @override
  String get kapakResmiSec => 'የሽፋን ምስልን ይምረጡ';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'ለተጠቃሚዎች የሚታይ የማስታወቂያ ጽሑፍ...';

  @override
  String get buBolumuSilmekIstediginize =>
      'እርግጠኛ ነዎት ይህን ክፍል መሰረዝ ይፈልጋሉ? ይህ እርምጃ ሊቀለበስ አይችልም።';

  @override
  String get nasilYapilir => 'እንዴት ነው?';

  @override
  String get dileOzelBildirim => 'የቋንቋ ልዩ ማስታወቂያ';

  @override
  String get fotografYuklenemediE => 'ፎቶን መጫን አልተሳካም፡ ሠ';

  @override
  String get yeniBolumOlusturulduVe => 'አዲስ ክፍል የተፈጠረ እና የተገናኘ፡ የቦታ ያዥ ርዕስ';

  @override
  String get kanalaHenuzMesajGonderilmemis => 'እስካሁን ምንም መልእክት ወደ ቻናሉ አልተላከም።';

  @override
  String get ozelBirArkaPlan => 'ብጁ የጀርባ ፎቶ ይስቀሉ ወይም የቀለም ቅልመትን ያብጁ።';

  @override
  String get yeniDuyuru => 'አዲስ ማስታወቂያ';

  @override
  String get str90Gun3Ay => '90 ቀናት (3 ወራት)';

  @override
  String get duyuruSilindi => 'ማስታወቂያው ተሰርዟል።';

  @override
  String get hataSnapshoterror => 'ስህተት፡ snapshot.error';

  @override
  String get yorumGonderilemedi => 'አስተያየት መላክ አልተቻለም።';

  @override
  String get duyuruyuSil => 'ማስታወቂያ ሰርዝ';

  @override
  String get buHikayeyeIlkYorumu => 'በዚህ ታሪክ ላይ አስተያየት ለመስጠት የመጀመሪያው ይሁኑ!';

  @override
  String get ilkBolumuYaz => 'የመጀመሪያውን ምዕራፍ ጻፍ';

  @override
  String get gelismisDuzenleyici => 'የላቀ አርታዒ';

  @override
  String get bildirimIcerigi => 'የማሳወቂያ ይዘት';

  @override
  String get bolumBasligi => 'የክፍል ርዕስ...';

  @override
  String get buHikayeninTelifHaklari => 'የዚህ ታሪክ የቅጂ መብት የእኔ ነው።';

  @override
  String get coinMiktari1 => 'የሳንቲሞች ብዛት';

  @override
  String get sesEslemeleriKaydedildi => 'የድምፅ ግጥሚያዎች ተመዝግበዋል!';

  @override
  String get str3YazarNotuAciklama => '3. የጸሐፊው ማስታወሻ / መግለጫ (አማራጭ)';

  @override
  String get kirpBaslangic => 'ጅምር ይከርክሙ';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'ከስራዎችዎ ገንዘብ ያግኙ፣ የደራሲዎን ሁኔታ ያሳድጉ እና በክስተቶች ላይ ይሳተፉ።';

  @override
  String get enCokOkunan => 'በብዛት የተነበበ';

  @override
  String get cokDilliPopupDuyuru => '✅ የብዝሃ ቋንቋ ብቅ-ባይ ማስታወቂያ በተሳካ ሁኔታ ታትሟል!';

  @override
  String get sesliOkumaTts => 'ጮክ ብለህ አንብብ (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (ምንዛሬ ሲም)';

  @override
  String get onizleTest => 'ቅድመ እይታ (ሙከራ)';

  @override
  String get ceviriHatasiE => 'የትርጉም ስህተት፡- ሠ';

  @override
  String get hataE => 'ስህተት፡ ኢ';

  @override
  String get sesDosyasiSecilirkenHata => 'የድምጽ ፋይል መምረጥ ላይ ስህተት፡- ሠ';

  @override
  String get konumAlinamadiE => 'አካባቢ ማግኘት አልተሳካም፡ ሠ';

  @override
  String get kayitSirasiVerileriniOnarir => 'የጥገና ቅደም ተከተል ውሂብ ያስቀምጣል።';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ በተሳካ ሁኔታ ለሁሉም ተጠቃሚዎች ደርሷል።';

  @override
  String get anaSayfayaDon => 'ወደ መነሻ ገጽ ተመለስ';

  @override
  String get yeniSohbetBaslat => 'አዲስ ውይይት ጀምር';

  @override
  String get satis => 'ሽያጭ';

  @override
  String get vazgec => 'ሰርዝ';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'የአንባቢዎችን ትኩረት የሚስብ ጡጫ አረፍተ ነገር ወይም ጥቅስ ይጻፉ።';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'ከማስታወቂያ ነጻ የሆነ ልምድ፣ ልዩ ክፍሎችን እና ሌሎችንም ያሻሽሉ።';

  @override
  String get koleksiyonAdi => 'የስብስብ ስም...';

  @override
  String get yeniYorum => 'አዲስ አስተያየት';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'ታሪክህ ለአንባቢዎች የሚታይ ይሆናል። መቀጠል ትፈልጋለህ?';

  @override
  String get kucult => 'ቀንስ';

  @override
  String get sistemOnarildiResult => '✅ ስርዓት ተስተካክሏል፡ ውጤት[';

  @override
  String get topluSistemMesaji => 'የጅምላ ስርዓት መልእክት';

  @override
  String get str365Gun1Yil => '365 ቀናት (1 ዓመት)';

  @override
  String get burasiHenuzBaglanmadi => 'ይህ ቦታ እስካሁን አልተገናኘም!';

  @override
  String get dileOzelTopluBildirim => 'ቋንቋ-ተኮር የጅምላ ማስታወቂያ';

  @override
  String get mesajIcerigi => 'የመልእክት ይዘት';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'ከዋና የድምጽ ተዋናዮች ማዳመጥ የምትችላቸው ክፍሎች';

  @override
  String get ayarlarYakindaEklenecek => 'ቅንጅቶች በቅርቡ ይታከላሉ።';

  @override
  String get simdiYukselt => 'አሁን አሻሽል።';

  @override
  String get yorumBegenisi => 'አስተያየት መውደዶች';

  @override
  String get oynatmaHatasiE => 'የመልሶ ማጫወት ስህተት፡- ሠ';

  @override
  String get gorselAfisUrlIstege => 'ምስል / ባነር ዩአርኤል (አማራጭ - የተለመደ)';

  @override
  String get hemenBaslayalim => 'አሁን እንጀምር!';

  @override
  String get gecersizGorselUrl => '⚠️ ልክ ያልሆነ የምስል URL';

  @override
  String get ileri => 'ወደፊት';

  @override
  String get gumus => 'ብር';

  @override
  String get yazarlar => 'ደራሲያን';

  @override
  String get siteyeDon => 'ወደ ጣቢያ ተመለስ';

  @override
  String get destekYaniti => 'የድጋፍ ምላሽ';

  @override
  String get kesifAkisindaAlintiPaylasin => 'በግኝት ምግብ ውስጥ ጥቅሶችን ያጋሩ';

  @override
  String get str1HikayeBaglantisiIstege => '1. ታሪክ አገናኝ (አማራጭ)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 ተከታታይ ቀን • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'በየወሩ በራስ-ሰር ይታደሳል';

  @override
  String get ornIncele => 'ለምሳሌ፡ ግምገማ';

  @override
  String get yetiskinIcerik18 => 'የአዋቂዎች ይዘት (18+)';

  @override
  String get yorumunuzGonderildi => 'አስተያየትህ ተልኳል!';

  @override
  String get baskaBirHikayedenIlham => 'በሌላ ታሪክ ተመስጦ';

  @override
  String get baslikVeIcerikBos => 'ርዕስ እና ይዘት ባዶ ሊሆኑ አይችሉም!';

  @override
  String get lutfenOnceBirDilde =>
      'እባኮትን ርዕስ እና መልእክት መጀመሪያ በአንድ ቋንቋ ፃፉ እና በራስ ሰር ተርጉም።';

  @override
  String get herkeseGonder => 'ለሁሉም ሰው ላክ';

  @override
  String get kapakFotografi => 'የሽፋን ፎቶ';

  @override
  String get cikar => 'ወለድ';

  @override
  String get henuzYasVerisiBulunmuyor => 'እስካሁን ምንም የዕድሜ መረጃ የለም።';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'ርዕስ (የቋንቋ ስሞች[የተመረጡትLangTab] ?? የተመረጠLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'እባክህ የጥቅስ ወይም የቲዘር ጽሁፍ አስገባ።';

  @override
  String get mesajiniz => 'መልእክትህ...';

  @override
  String get hataOlustuE => 'ስህተት ተከስቷል፡ ሠ';

  @override
  String get bildirimlerGonderiliyor => '🚀 ማሳወቂያዎች እየተላኩ ነው...';

  @override
  String get yalnizcaCodex => 'ኮዴክስ ብቻ';

  @override
  String get toplulugunEnCokOkudugu => 'ማህበረሰቡ በብዛት የሚያነባቸው እና የሚያወራቸው ታሪኮች';

  @override
  String get ortakliktanCikar => 'ከሽርክና ውጣ';

  @override
  String get bolumKaydedildi => 'ክፍል ተመዝግቧል';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'የመዳረሻ ስርዓት አስተዳደር, ልከኝነት, ፋይናንስ እና ማሳያ መሳሪያዎች.';

  @override
  String get alintilandi => 'ተጠቅሷል';

  @override
  String get dahaFazlaGor => 'የበለጠ ይመልከቱ';

  @override
  String get sihirbazlaBaslaGiris2 => 'በጠንቋይ ይጀምሩ (መግቢያ + 2 መጨረሻዎች)';

  @override
  String get str1Gun => '1 ቀን';

  @override
  String get gorselGonder => 'ምስል ላክ';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'ምንም በመጠባበቅ ላይ ያሉ የደንበኝነት ምዝገባ ማመልከቻዎች የሉም።';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ ኦዲዮ ታሪኮች እና ትረካዎች';

  @override
  String get bolumSilindi => 'ክፍል ተሰርዟል።';

  @override
  String get ornHarikaHaber => 'ለምሳሌ፡ ታላቅ ዜና! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla => 'ታሪክህን ዘርዝረህ ለአለም አጋራ';

  @override
  String get hikayeleriniKesfetYazVe => 'ታሪኮችዎን ያግኙ ፣ ይፃፉ እና ያካፍሉ።';

  @override
  String get hikayeyiGoruntule => 'ታሪክን ይመልከቱ';

  @override
  String get bildirimBasligi => 'የማሳወቂያ ርዕስ';

  @override
  String get ornYeniBolumYayinlandi => 'ምሳሌ፡ አዲሱ ክፍል ተለቋል፣ አሁን ያንብቡት! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'አዲስ አንጸባራቂ የማህበረሰቡ ጸሃፊዎች';

  @override
  String get silinecek => 'ይሰረዛል';

  @override
  String get buPaneleErismekIcin => 'ይህን ፓነል ለመድረስ መግባት አለብህ።';

  @override
  String get str2AlintiTeaserMetni => '2. ጥቅስ እና አስተማሪ ጽሑፍ';

  @override
  String get henuzAktifOkurVerisi => 'እስካሁን ምንም የነቃ አንባቢ ውሂብ የለም።';

  @override
  String get tirnakIcineAl => '❝ በጥቅሶች ውስጥ አስገባ';

  @override
  String get ornBolum4 => 'ምሳሌ፡ ምዕራፍ 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ የብዙ ቋንቋ ማስታወቂያ ተዘምኗል!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ ተጠቃሚ የዘመነ ፣የጠፋው መገለጫ ተጠግኗል!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'ከፍተኛ ነጥብ ለማግኘት የሚጠባበቁ የተደበቁ ዕንቁዎች';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'ጫፍን ይከርክሙ (ሰርዝ)';

  @override
  String get kapsamliSistemOnarimi => 'አጠቃላይ የስርዓት ጥገና';

  @override
  String get romanVeyaOykuKurgusu => 'ልቦለድ ወይም አጭር ልቦለድ ይፍጠሩ';

  @override
  String get str4GorselDegradeTasarimi => '4. የእይታ እና የግራዲየንት ንድፍ';

  @override
  String get henuzBolumEklenmemis => 'እስካሁን ምንም ምዕራፎች አልተጨመሩም።';

  @override
  String get lutfenBirAlintiVeya1 => 'እባኮትን ጥቅስ ይፃፉ ወይም ብዥታ ይፃፉ።';

  @override
  String get teaserPaylas => 'Teaser አጋራ';

  @override
  String get monetizationAndResponsibilities => 'ገንዘብ ማግኘት, ግዢ እና ኃላፊነቶች';

  @override
  String get voiceMappingsSaved => 'የድምፅ ግጥሚያዎች ተመዝግበዋል!';

  @override
  String get storyLinkOptional => '1. ታሪክ አገናኝ (አማራጭ)';

  @override
  String get quoteTeaserTextTitle => '2. ጥቅስ እና አስተማሪ ጽሑፍ';

  @override
  String get writeCatchySentenceOrQuote =>
      'የአንባቢዎችን ትኩረት የሚስብ ጡጫ አረፍተ ነገር ወይም ጥቅስ ይጻፉ።';

  @override
  String get authorNoteOptional => '3. የጸሐፊው ማስታወሻ / መግለጫ (አማራጭ)';

  @override
  String get addShortNoteOrContext => 'አጭር የግርጌ ማስታወሻ ወይም አውድ ማከል ትችላለህ።';

  @override
  String get imageAndGradientDesign => '4. የእይታ እና የግራዲየንት ንድፍ';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'ብጁ የጀርባ ፎቶ ይስቀሉ ወይም የቀለም ቅልመትን ያብጁ።';

  @override
  String get copyrightBelongsToMe => 'የዚህ ታሪክ የቅጂ መብት የእኔ ነው።';

  @override
  String get matureContent18 => 'የአዋቂዎች ይዘት (18+)';

  @override
  String get storyContainsMatureContent => 'ይህ ታሪክ የአዋቂዎችን ይዘት ይዟል።';

  @override
  String get exclusiveSeriesOnlyOnCodex => 'በኮዴክስ ላይ ብቻ ማንበብ የሚችሉት ልዩ ተከታታይ';

  @override
  String get mostReadAndDiscussedStories =>
      'ማህበረሰቡ በብዛት የሚያነባቸው እና የሚያወራቸው ታሪኮች';

  @override
  String get top10ReadStories => 'በጣም የተነበቡ 10 ምርጥ ታሪኮች';

  @override
  String get audioStoriesAndNarrations => '🎙️ ኦዲዮ ታሪኮች እና ትረካዎች';

  @override
  String get episodesNarratedByMasters => 'ከዋና የድምጽ ተዋናዮች ማዳመጥ የምትችላቸው ክፍሎች';

  @override
  String get magicAdventureSchoolUniverses =>
      'አስማት፣ ጀብዱ፣ ትምህርት ቤት እና አስማጭ ዩኒቨርስ';

  @override
  String get newShiningAuthorsOfCommunity => 'አዲስ አንጸባራቂ የማህበረሰቡ ጸሃፊዎች';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'ከፍተኛ ነጥብ ለማግኘት የሚጠባበቁ የተደበቁ ዕንቁዎች';

  @override
  String get manageAccountSecurityPreferences =>
      'የመለያዎን ደህንነት እና የተጠቃሚ ምርጫዎችን ያስተዳድሩ።';

  @override
  String get earnFromWorksAndJoinEvents =>
      'ከስራዎችዎ ገንዘብ ያግኙ፣ የደራሲዎን ሁኔታ ያሳድጉ እና በክስተቶች ላይ ይሳተፉ።';

  @override
  String get platformRulesTermsPrivacy =>
      'የመሣሪያ ስርዓት ህጎች፣ የአጠቃቀም ውል እና የግላዊነት ፖሊሲዎች።';

  @override
  String get accessAdminToolsAndFinance =>
      'የመዳረሻ ስርዓት አስተዳደር, ልከኝነት, ፋይናንስ እና ማሳያ መሳሪያዎች.';

  @override
  String get startNewStory => 'አዲስ ታሪክ ጀምር';

  @override
  String get createNovelOrStoryPlot => 'ልቦለድ ወይም አጭር ልቦለድ ይፍጠሩ';

  @override
  String get shareQuoteInExploreFeed => 'በግኝት ምግብ ውስጥ ጥቅሶችን ያጋሩ';

  @override
  String get supportReply => 'የድጋፍ ምላሽ';

  @override
  String get invalidImageUrlWarning => '⚠️ ልክ ያልሆነ የምስል URL';

  @override
  String get incomeHeader => 'ገቢ';

  @override
  String get expenseHeader => 'ይሄዳል';

  @override
  String get salesHeader => 'ሽያጭ';

  @override
  String get bulkSystemMessage => 'የጅምላ ስርዓት መልእክት';

  @override
  String get sendsNotificationToAllUsers => 'ለሁሉም ተጠቃሚዎች ማሳወቂያ ይልካል።';

  @override
  String get languageSpecificBulkNotification => 'ቋንቋ-ተኮር የጅምላ ማስታወቂያ';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'በተጠቃሚው መሣሪያ ቋንቋ መሰረት የኢሞጂ አበባ ማሳወቂያዎችን ይልካል።';

  @override
  String get updateRankings => 'ደረጃ አሰጣጥን አዘምን';

  @override
  String get repairsRecordOrderData => 'የጥገና ቅደም ተከተል ውሂብ ያስቀምጣል።';

  @override
  String get comprehensiveSystemRepair => 'አጠቃላይ የስርዓት ጥገና';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'ሁሉንም የ ghost ውሂብ ይሰርዛል እና ቆጣሪዎቹን ከእውነተኛ ውሂብ ጋር ያመሳስለዋል።';

  @override
  String get coverPhotoLabel => 'የሽፋን ፎቶ';

  @override
  String get coverPhotoDesc =>
      'በመገለጫዎ አናት ላይ የሚታይ ትልቅ ምስል። የሚመከር፡ 1500x500 ፒክስል';

  @override
  String get profilePhotoLabel => 'የመገለጫ ፎቶ';

  @override
  String get profilePhotoDesc => 'በእርስዎ ታሪኮች እና አስተያየቶች ውስጥ የሚታይ ክብ አምሳያ።';

  @override
  String get silverTier => 'ብር';

  @override
  String get goldTier => 'ወርቅ';

  @override
  String get payAction => 'ይክፈሉ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'ይህ እርምጃ ሊቀለበስ አይችልም። ታሪክህ፣ ምዕራፎቹ እና ገፀ ባህሪያቱ ሙሉ በሙሉ ተሰርዘዋል።';

  @override
  String get sendAction => 'ላክ';

  @override
  String get quotedLabel => 'ተጠቅሷል';

  @override
  String get likesLabel => 'እንደ';

  @override
  String get commentLikesLabel => 'አስተያየት መውደዶች';

  @override
  String get newReplyLabel => 'አዲስ ምላሽ';

  @override
  String get chaptersHeader => 'ክፍሎች';

  @override
  String get appearanceHeader => 'እይታ';

  @override
  String get libraryNav => 'ላይብረሪ';

  @override
  String get evetOkumaEkraninda => 'አዎ! በንባብ ማያ ገጽ ላይ';

  @override
  String get epikDunyalar => 'ኢፒክ ዓለማት';

  @override
  String get kaldiginYerdenDevamEt => 'ካቆሙበት ይቀጥሉ';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'ጊዜ ቅዠት ነበር; በዚያ ቅዠት የጠፋን ሁለት ነፍሳት ነበርን።';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'የዋጋ አወጣጥ ቅንብሮችን ለማርትዕ መጀመሪያ የሚከፈልበት ዋናውን ሥራ ከጸሐፊው ፖርታል ላይ አትመዋል።';

  @override
  String get danAlmakGerekebilirVeya => 'ከዋናው ማያ ገጽ ወይም በቀላሉ ማግኘት ያስፈልግህ ይሆናል።';

  @override
  String get sifremiUnuttum => 'የይለፍ ቃሌን ረሳሁት?';

  @override
  String get kalbimeDanisirim => 'ልቤን አማክራለሁ።';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'የታሪክ ዓለም የአንድን ታሪክ አጽናፈ ሰማይ በዝርዝር እንዲገልጹ የሚያስችልዎ ልዩ ክፍል ነው። ሶስት ትሮች አሉት፡\\n\\n• ገፀ-ባህሪያት፡ የታሪኩ ገፀ-ባህሪያት መገለጫዎች፣ ባህሪያት እና ግንኙነቶች።\\n• አለም እና መዝገበ ቃላት፡ ለታሪኩ የተለዩ ውሎች፣ ቦታዎች እና ጽንሰ ሀሳቦች።';

  @override
  String get tartismaCodex => 'ውይይት - ኮዴክስ';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount ምዕራፍ';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'የደራሲነት ባጅ ስህተት፡$e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.ቁልፍ የህዝብ መገለጫ$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'የአፈጻጸም መለኪያዎች';

  @override
  String get hikayeDiliniSecin => 'የታሪክ ቋንቋ ይምረጡ';

  @override
  String get maceraVeKesif => 'ጀብዱ እና አሰሳ';

  @override
  String get baglanmadi => 'አልተገናኘም!';

  @override
  String get islemIptalEdildi => 'ግብይቱ ተሰርዟል።';

  @override
  String get googlePlayStoreGuvenli => 'Google Play መደብር ደህንነቱ የተጠበቀ ክፍያ';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs የተመዘገበ ተጠቃሚ';
  }

  @override
  String get bitisZamaniBaslangictanIleri => 'የመጨረሻው ጊዜ ከመጀመሪያው በፊት መሆን አለበት!';

  @override
  String get kuslar => 'ወፎች';

  @override
  String get ispanya => 'ስፔን';

  @override
  String get ctrOrani => 'የሲቲአር መጠን';

  @override
  String get premium => 'ፕሪሚየም\\';

  @override
  String get hizliGecildi => 'በጣም ፈጣን ነበር።';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'በ$coinCost ሳንቲሞች ይክፈቱ';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'ታክሏል፡ $widget.currentEffects!.ርዝመት';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'የበስተጀርባ መልእክት ተቆጣጣሪ ስህተት፡$e';
  }

  @override
  String get topluAlimIndirimiTum => 'የጅምላ ግዢ ቅናሽ (ሙሉ መጽሐፍ)';

  @override
  String get aytugCan => 'አይቱግ ካን';

  @override
  String get empatiVeSefkat => 'ርህራሄ እና ርህራሄ';

  @override
  String get yetersizBakiyeVeyaBir => 'በቂ ያልሆነ ገንዘብ ወይም ስህተት ተከስቷል።';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'ይህንን ክፍል ለደንበኝነት ተመዝጋቢዎችዎ ብቻ ያድርጉት።';

  @override
  String get codexCoinPackage => 'የኮዴክስ ሳንቲም ጥቅል';

  @override
  String get muzikZatenCaliyor => 'ሙዚቃው ቀድሞውኑ እየተጫወተ ነው።';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper ማረም፡ uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'የሽያጭ ሪፖርቶች';

  @override
  String get subscriptionpricecoins => 'የደንበኝነት ምዝገባPriceCoins';

  @override
  String get goToProfileSettings =>
      'በቱርክ፣ እንግሊዝኛ እና ሌሎች በሚደገፉ ቋንቋዎች መካከል ለመቀያየር ወደ መገለጫ > መቼቶች > ቋንቋ ይሂዱ።';

  @override
  String get hakkimizda => 'ስለ እኛ';

  @override
  String get kategori => 'ምድብ';

  @override
  String get guvendigimInsanlaraSorarim => 'የማምንባቸውን ሰዎች እጠይቃለሁ።';

  @override
  String get kalpCarpintisi => 'የልብ ምቶች';

  @override
  String get sistemTemaAyarlari => 'የስርዓት እና ገጽታ ቅንብሮች';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1) x ፍጥነት';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee ሳንቲሞች';
  }

  @override
  String get butonuylaErisebilirsiniz => 'በአዝራሩ ሊደርሱበት ይችላሉ.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'በገቢ መልእክት ሳጥንዎ ውስጥ ኢሜይሉን ካላዩ፣ እባክዎ የእርስዎን ** አይፈለጌ መልእክት ** አቃፊ ያረጋግጡ።';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.በቀናት በፊት';
  }

  @override
  String get savastaHangiSilahiSecersin => 'በጦርነት ውስጥ የትኛውን መሳሪያ ትመርጣለህ?';

  @override
  String get insanSesiniOnPlana => 'የሰውን ድምጽ ወደ ፊት ያመጣል';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'የመጀመሪያ ታሪክዎን ለመፍጠር';

  @override
  String get aylikAbonelik => 'ወርሃዊ የደንበኝነት ምዝገባ';

  @override
  String get gonderiniYenidenPaylasti => '] ልጥፍዎን እንደገና አጋርቷል።';

  @override
  String get elaraYilmaz => 'ኤላራ ይልማዝ';

  @override
  String populerAkisHatasiE(Object e) {
    return 'ታዋቂ የዥረት ስህተት፡$e';
  }

  @override
  String get istatistiklerPerformans => 'ስታቲስቲክስ እና አፈጻጸም';

  @override
  String get butonunuKullanin => 'አዝራሩን ተጠቀም።';

  @override
  String get morRuya => 'ሐምራዊ ህልም';

  @override
  String get ruyalarindaNeGorursun => 'በሕልምህ ውስጥ ምን ታያለህ?';

  @override
  String get liderBenYonetirim => 'መሪ - እኔ እመራለሁ';

  @override
  String get studyoYankisi => 'ስቱዲዮ ኢኮ';

  @override
  String get yazarinMelekYatirimcisiOl => 'የደራሲው መልአክ ባለሀብት ይሁኑ';

  @override
  String get str45CodexCoinsCredited =>
      'በየወሩ 45 የኮዴክስ ሳንቲሞች በራስ ሰር ወደ ሂሳብዎ ገቢ ይደረጋል።';

  @override
  String get ustCubuktakiZilIkonundan =>
      'ከላይኛው አሞሌ ላይ ካለው የደወል ምልክት ማሳወቂያዎችዎን መድረስ ይችላሉ። እንደ አዲስ ተከታዮች፣ የትዕይንት ክፍል መውደዶች፣ አስተያየቶች እና ግጥሚያዎች ያሉ የክስተቶች ማሳወቂያዎች ይደርሰዎታል።';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'ከቅርጸቶቹ ውስጥ አንዱን በመምረጥ ምዕራፎችዎን መጻፍ ይጀምሩ። ጽሑፍህን በላቁ የበለጸገ ጽሑፍ አርታኢ መቅረጽ ትችላለህ።';

  @override
  String get baskalariniKorumayaCalisirim => 'ሌሎችን ለመጠበቅ እሞክራለሁ።';

  @override
  String get hikayeninBuKisminiHenuz => 'ይህን የታሪኩን ክፍል እስካሁን አልፃፉትም...';

  @override
  String get digerBelirtilmemis => 'ሌላ / አልተገለጸም';

  @override
  String get hikayeTamamlandiMi => 'ታሪኩ ተጠናቅቋል?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'መገለጫ ማምጣት ላይ ስህተት፡$e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'መለያህን ከመገለጫ > መቼት > መለያ አስተዳደር እስከመጨረሻው መሰረዝ ትችላለህ። ለመሰረዝ የይለፍ ቃል ማረጋገጫ ያስፈልጋል። ይህ እርምጃ የማይቀለበስ ነው እና ሁሉም የእርስዎ ታሪኮች፣ አስተያየቶች እና ውሂብ እስከመጨረሻው ይሰረዛሉ።';

  @override
  String get abonelikBasarili => 'የደንበኝነት ምዝገባ ተሳክቷል!';

  @override
  String get esi => 'ሚስት';

  @override
  String get sirlar => 'ሚስጥሮች';

  @override
  String get enKaliteliGorunumIcin =>
      'ለበለጠ ጥራት እይታ በ 1: 1 ሬሾ (ካሬ) እና ቢያንስ 1080x1080 ፒክስል መጠን ያለው ምስል እንዲመርጡ እንመክራለን.';

  @override
  String get rusca => '🇷🇺 ሩሲያኛ (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'አጭር መግለጫ (ማጠቃለያ / ድብዘዛ)';

  @override
  String get kalkisaSonOnSaniye =>
      'መነሳቱ አስር ሰከንድ ይቀራል። አለም ከታች ትንሽ ሰማያዊ ነጥብ እስክትሆን ድረስ ወደ ኋላ አላልኩም። እኛ የመጨረሻዎቹ ሰዎች ነበርን።';

  @override
  String get ogle => 'ቀትር';

  @override
  String get eserUcretlendirmesi => 'የሥራ ዋጋ';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.ቀሪ ቀናት';
  }

  @override
  String get birYereBaglanmadiSecmek => 'ከየትኛውም ቦታ ጋር አልተገናኘም (ለመምረጥ መታ ያድርጉ)';

  @override
  String get hikayeninMelekYatirimcilariPatron => 'የታሪኩ መልአክ ባለሀብቶች (አለቃ ግድግዳ)';

  @override
  String get yonetimPaneli => 'የአስተዳደር ፓነል';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'የማረጋገጫ ኢሜይሉ እንደገና ተልኳል። እባክዎ የገቢ መልእክት ሳጥንዎን ያረጋግጡ።';

  @override
  String get yeniProfilCercevenAktif => 'አዲሱ የመገለጫ ፍሬምዎ ንቁ ነው!';

  @override
  String get karanlikOrmanaDogruKossun => 'ወደ ጨለማው ጫካ ይሮጥ';

  @override
  String get yasSiniri => 'የዕድሜ ገደብ';

  @override
  String get kategori1 => 'ምድብ *';

  @override
  String get seftali => '🍑 ኮክ';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'ስኬታማ';

  @override
  String get ispanyolcaEs => 'ስፓኒሽ (ኢኤስ)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'ሁሉም ማስታወቂያዎች ተወግደዋል፣ ያልተቋረጠ የማንበብ ልምድ።';

  @override
  String get ortalamaOkunmaHikaye => 'አማካይ ንባቦች / ታሪኮች';

  @override
  String get derinSulardaGecenBir => 'በጥልቅ ውሃ ውስጥ ለመዳን የሚደረግ ትግል።';

  @override
  String get cevrimici => ') • በመስመር ላይ';

  @override
  String get gecmistenSil => 'ከታሪክ ሰርዝ';

  @override
  String get sosyalMedyaBaglantilar => 'ማህበራዊ ሚዲያ እና አገናኞች';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle በቀጥታ ነው! አሁን ማንበብ ጀምር።';
  }

  @override
  String get userProfileSynced => '👤 የተጠቃሚ መገለጫ ተመሳስሏል።';

  @override
  String get kapakResmi => 'የሽፋን ምስል';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - መገለጫ - ኮዴክስ';
  }

  @override
  String get yazili => 'ተፃፈ';

  @override
  String get tartismaKonusu => 'የውይይት ርዕስ';

  @override
  String get googlePlayUzerinden => 'በ Google Play በኩል';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'ከ$widget ያዳምጡ።ታሪክ ርዕስ - $widget.ምዕራፍ ርዕስ\\n$widget(_አቀማመጥ):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount የጅምላ ቅናሽ';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'አንቀጾች.$idx.ጠቅላላDwell';
  }

  @override
  String get hikayeBasligi => 'የታሪክ ርዕስ';

  @override
  String get hizSpeed => 'ፍጥነት';

  @override
  String get yeniMesajYaz => 'አዲስ መልእክት ጻፍ';

  @override
  String get yildizTozuGunlukleri => 'የስታርዱስት ዜና መዋዕል';

  @override
  String get affederimHerkesHataYapar => 'ይቅርታ ሁሉም ሰው ይሳሳታል።';

  @override
  String get topluBildirimGonder => 'የጅምላ ማስታወቂያ ላክ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'መገለጫ_pic$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'ሚስጥራዊ ደሴት፡ የመጀመሪያ ደረጃ';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'ተዛማጅ_መገለጫዎች/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'የማሳወቂያ ፍቃድ ተሰጥቷል!';

  @override
  String get magarayaSaklan => 'በዋሻው ውስጥ መደበቅ';

  @override
  String get arabic1 => 'አረብኛ';

  @override
  String get kitapOkurArastirmaYaparim => 'መጽሐፍትን አንብቤ ምርምር አደርጋለሁ።';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice ሳንቲሞች / ምዕራፍ';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(እይታዎች) እይታዎች';
  }

  @override
  String get earnedcoins => 'የተገኘ ሳንቲም';

  @override
  String get birHikayeninDetaySayfasinda => 'በአንድ ታሪክ ዝርዝር ገጽ ላይ';

  @override
  String get arkadaslarimlaVakitGeciririm => 'ከጓደኞቼ ጋር ጊዜ አሳልፋለሁ';

  @override
  String get geriBildirimlerIletisim => 'ግብረ መልስ እና ግንኙነት';

  @override
  String get aylikAbonelikUcretiCodex => 'ወርሃዊ የደንበኝነት ምዝገባ ክፍያ (የኮዴክስ ሳንቲም)';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'የጅምላ ማሳወቂያ ስረዛ ስህተት (አንዳንዶቹ ቀድሞውኑ ተሰርዘው ሊሆን ይችላል)፡- \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'አዝራሩን ጠቅ በማድረግ አዲስ ታሪክ መፍጠር ይችላሉ። በታሪክዎ ላይ ርዕስ፣ የሽፋን ምስል፣ ምድብ፣ መለያዎች እና የቁምፊ መረጃ ያክሉ። ከዚያም';

  @override
  String get satinAlmalarGeriYukleniyor => 'ግዢዎችን ወደነበሩበት በመመለስ ላይ...';

  @override
  String get bolumlerHalinde => 'በክፍሎች';

  @override
  String get okumaEkranininAltKismindaki =>
      'በማንበቢያ ስክሪኑ ግርጌ ላይ ያለውን የአስተያየት አዶ ጠቅ በማድረግ ስለ ክፍሉ አስተያየት መስጠት ይችላሉ። እንዲሁም በጽሁፉ ውስጥ አንድ አንቀፅ መርጠህ በውስጥ መስመር አስተያየት መስጠት ትችላለህ።';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ የተጠቃሚ መገለጫን ማመሳሰል ላይ ስህተት፡$e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'የዝምታ ማመሳሰል ስታትስቲክስ ስህተት፡$e';
  }

  @override
  String get haftalikLiderlikTablosu => 'ሳምንታዊ የመሪዎች ሰሌዳ';

  @override
  String get toplamBegeni => 'ጠቅላላ መውደዶች';

  @override
  String get okuyucuSeviyeGruplariRpg => 'የአንባቢ ደረጃ ቡድኖች (RPG)';

  @override
  String get ingilizceEn => 'እንግሊዝኛ (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'ዓለምን በለወጠው ፈጠራ';

  @override
  String get mutluDonus => 'መልካም መመለሻ';

  @override
  String get terkSayisi => 'የመውጣት ብዛት';

  @override
  String get karanlikSular => 'ጥቁር ውሃዎች';

  @override
  String get studyoMikseri => 'ስቱዲዮ ማደባለቅ';

  @override
  String get golgeSehir => 'ጥላ ከተማ';

  @override
  String get hikayeBasariylaYayinlandi => 'ታሪክ በተሳካ ሁኔታ ታትሟል!';

  @override
  String get zirveOdakClimax => 'የሰሚት ትኩረት (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'ለማንበብ ዝግጁ ኖት?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'ታሪክዎን የሚጽፉበት ወይም የሚያርትዑበት አብሮ ደራሲዎችን ያክሉ።';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'የተጠቃሚ ስም ለውጦች የተገደቡ ናቸው። ከ$days በኋላ አዲስ ስም መምረጥ ይችላሉ።';
  }

  @override
  String get oldumSenHangiKaraktersin => 'ሆንኩኝ ]! የትኛው ገፀ ባህሪ ነህ? #ኮዴክስ';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'በመጨረሻው የአጽናፈ ሰማይ ጫፍ ላይ ስቆም ወደ ኋላ መለስ ብዬ ለማየት የቀረ ነገር አልነበረም።';

  @override
  String get kitaplar => 'መጽሐፍት';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 የተጠቃሚ መገለጫ የተሸጎጠ: $cachedUser. የተጠቃሚ ስም';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin የውስጠ-መተግበሪያ ምናባዊ ገንዘብ ነው። በሚከተሉት መንገዶች ገቢ ማግኘት ይችላሉ፡\\n\\n• በየቀኑ መግባት\\n• ታሪኮችን ማንበብ\\n• አስተያየት መስጠት\\n• የስኬት ባጆችን ማግኘት\\n• በመሪዎች ሰሌዳው ላይ ከፍተኛ ደረጃ መስጠት\\n\\nእንዲሁም የሳንቲም መደብር\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'አዶውን ጠቅ በማድረግ የሳንቲም ጠቃሚ ምክር ለጸሃፊው መላክ ይችላሉ። ደራሲውን ለመደገፍ ጥሩ መንገድ ነው.';

  @override
  String get tumVerileriToplarim => 'ሁሉንም ውሂብ እሰበስባለሁ';

  @override
  String get matchBenzerOkumaZevklerine =>
      'ተዛማጅ ከሌሎች ተመሳሳይ የንባብ ጣዕም ካላቸው አንባቢዎች ጋር እንዲዛመድ የሚያስችልዎ ማህበራዊ ባህሪ ነው። በ Tinder-like swipe በይነገጽ ሌሎች ተጠቃሚዎችን መውደድ ወይም ማለፍ ይችላሉ። የጋራ መውደድ ካለ፣ እርስዎ ይዛመዳሉ እና በቀጥታ ውይይት መጀመር ይችላሉ። የመረጡትን ዘውግ እና የቋንቋ መስፈርት በማጣሪያ ቅንብሮች መግለጽ ይችላሉ።';

  @override
  String get populer => 'ታዋቂ';

  @override
  String get dunya => 'ዓለም';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'እስካሁን የአንባቢ ውሳኔ አላከልክም።\\nቢበዛ 2 የተለያዩ መንገዶች ማከል ትችላለህ።';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'ኦዲዮ ማጫወቻን መፍጠር አልተቻለም፡$e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'የደንበኝነት ምዝገባ የሚተዳደረው በGoogle Play በኩል ነው። ጊዜው ካለፈበት ቀን ቢያንስ 24 ሰዓታት በፊት ካልተሰረዘ በስተቀር በራስ-ሰር ይታደሳል።';

  @override
  String get buyu => 'አስማት';

  @override
  String get yuksekOnemliBildirimler => 'ከፍተኛ ጠቃሚ ማሳወቂያዎች';

  @override
  String get isimsiz => 'ርዕስ አልባ';

  @override
  String get belcika => 'ቤልጂየም';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'የዋጋ አሰጣጥ በተሳካ ሁኔታ ዘምኗል! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungs አገናኝ ኢሜይል gesendet. Bitte überprüfen Sie Ihren Posteingang (እና አይፈለጌ መልእክት-ኦርደርነር) እና የ Sie auf den ሊንክን ጠቅ ያድርጉ።';

  @override
  String get degradeRengiSecin => 'የግራዲየንት ቀለም ይምረጡ';

  @override
  String get yazardanOzel => '📖 ልዩ ከጸሐፊው።';

  @override
  String get ozelLinkUrlHttps => 'ብጁ አገናኝ URL (https://...)';

  @override
  String get etiketler => 'መለያዎች';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ የተስተካከለ ስርዓት፡ $result[';
  }

  @override
  String get hemenHareketeGecerim => 'ወዲያውኑ እርምጃ እወስዳለሁ';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'የታሪክ ፍለጋ ስህተት፡$e';
  }

  @override
  String get bildirim => 'ማስታወቂያ';

  @override
  String get hayattaEnOnemliDegerin => 'በህይወትዎ ውስጥ በጣም አስፈላጊው ዋጋዎ ምንድነው?';

  @override
  String get buBolumSadeceYazarin =>
      'ይህ ክፍል ለደራሲው ተመዝጋቢዎች ብቻ የተወሰነ ነው። ለማንበብ ለደራሲው መመዝገብ አለቦት።';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] ለአስተያየቱ ምላሽ ሰጥተዋል፡ $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.ቁልፍ የተጠቃሚ መገለጫ$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ለጸሐፊው የሳንቲም ጠቃሚ ምክር ለመላክ በማንበቢያ ስክሪኑ ላይ ምልክት ያድርጉ። እሱ';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ኢሜይሉ እስካሁን አልተረጋገጠም። እባክዎ በገቢ መልእክት ሳጥንዎ ውስጥ ያለውን ሊንክ ይጫኑ።';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'ያገድካቸውን ተጠቃሚዎች ይዘርዝሩ እና ያቀናብሩ።';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'አይኖቼን ከእሱ ላይ ማንሳት አልቻልኩም። ሁለታችንም በዝናብ ውስጥ ነበርን እና ጊዜው የቆመ ያህል ነበር።';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'ፖድካስት ስቱዲዮ ታሪክዎን በድምጽ እንዲቀዱ የሚያስችልዎ ሙያዊ መሳሪያ ነው። ድምጽ መቅዳት፣ ለአፍታ ማቆም፣ ማርከሮችን ማከል፣ ፍጥነቱን ማስተካከል እና ቀረጻዎን ማስተካከል ይችላሉ። የተቀዱ ድምፆች ወደ የታሪክዎ ክፍሎች እንደ የድምጽ ትረካ ሊታከሉ ይችላሉ።';

  @override
  String get sifirlamaMailiGonderilemedi => 'ዳግም ማስጀመር ኢሜይል መላክ አልተሳካም፡-';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'ስህተት፡ $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'ተከናውኗል!';

  @override
  String get instagramKullaniciAdi => 'የ Instagram ተጠቃሚ ስም';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar ኢ-ሜይል እንዲሁ verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'መልእክት ከበስተጀርባ ደርሷል፡ $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'የውይይት መፍጠር ስህተት፡ ምንም የተጠቃሚ ውሂብ አልተገኘም።';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- የልደት ቀን=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'ልክ ኦዲዮ ተሰኪ አልተገኘም፦ $e';
  }

  @override
  String get profildekiKanalAdi => 'የሰርጥ ስም በመገለጫ ውስጥ';

  @override
  String get yonet => 'አስተዳድር';

  @override
  String get yazarAdiVeyaKullanici => 'የደራሲውን ስም ወይም የተጠቃሚ ስም ያስገቡ';

  @override
  String get hikayeAyarlariMetaVerileri => 'የታሪክ ቅንብሮች እና ዲበ ውሂብ';

  @override
  String get toplulukGundemi => 'የማህበረሰብ አጀንዳ';

  @override
  String get userProfileSynced1 => '✅ የተጠቃሚ መገለጫ ተመሳስሏል።';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'የክርክር ፍለጋ ስህተት፡$e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'ታሪክዎ የተሟላ ከሆነ፣ ይህን አማራጭ ያብሩት።';

  @override
  String countKullanici(int count, String pct) {
    return '$count ተጠቃሚዎች (%$count)';
  }

  @override
  String get caylak => 'ጀማሪ';

  @override
  String get baslangicSecildiIlerletip => 'ጀምር ተመርጧል። በቅድሚያ';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'አንዴ ካረጋገጡ በኋላ የተጠቀሰው መጠን ከኪስ ቦርሳዎ ላይ ይቀነሳል። የእርስዎ ድጋፍ በቀጥታ ለጸሐፊው ይደርሳል!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor => 'የሙዚቃ አገልግሎት አይገኝም - ተዘሏል።';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'የግቤት ፋይል አልተገኘም፦ $inputPath';
  }

  @override
  String get zatenBirKanalinizVar => 'ቻናል አለህ። አንድ ቻናል ብቻ መፍጠር ይችላሉ።';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ በጣም ንቁ ተጠቃሚዎች እና የንባብ ጊዜ';

  @override
  String get toplamBolum => 'ጠቅላላ ክፍል';

  @override
  String get emailAdresineBirDogrulama =>
      'የማረጋገጫ አገናኝ ወደ ኢሜል ልከናል። እባክዎ የገቢ መልእክት ሳጥንዎን (እና አይፈለጌ መልእክት) ያረጋግጡ እና አገናኙን ጠቅ ያድርጉ።';

  @override
  String get isiHaritasi => 'የሙቀት ካርታ';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'በይነተገናኝ ታሪኮች ውስጥ አንባቢዎች በመረጡት ምርጫ የታሪኩን ሂደት ይወስናሉ።';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'ደራሲዎች የተወሰነውን የሳንቲሙን ገቢ ከተቆለፉት ክፍሎቻቸው ወደ እውነተኛ ገንዘብ መለወጥ ይችላሉ። ጠቅላላ ገቢዎን፣ የግብር ተቀናሾችዎን እና የተጣራ ገቢዎን በኪስ ቦርሳዎ ማያ ገጽ ላይ ማየት ይችላሉ። ዝቅተኛው መጠን ላይ ሲደርሱ የመውጣት ጥያቄ መፍጠር ይችላሉ።';

  @override
  String get favoriRepligimOldu => 'የእኔ ተወዳጅ መስመር ሆነ';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'የማስታወቂያ ጽሑፍ ($kLanguageNames[የተመረጠLangTab] ?? የተመረጠLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice ሳንቲሞች';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'በሺዎች የሚቆጠሩ ኦሪጅናል ታሪኮችን ያንብቡ፣ የራስዎን አለም ይፃፉ እና ከብዙ አንባቢዎች ማህበረሰብ ጋር ይገናኙ።';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.ከደቂቃ በፊት';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'የተጠቃሚ መገለጫ ስህተት፡$e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk => 'አደጋ ሲያጋጥምዎ የመጀመሪያ ምላሽዎ ምንድነው?';

  @override
  String get maincharacters => 'ዋና ገጸ-ባህሪያት';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ የከተማ እና የሀገር ክፍፍል';

  @override
  String get deniseFrancais => 'ዴኒስ (ፍራንሷ)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'ስታቲስቲክስ፣ ሽያጭ፣ የመውጣት ጥያቄዎችን፣ የደራሲ ማረጋገጫዎችን፣ የመደብር ፊትን እና የስርዓት ቅንብሮችን ጨምሮ ሁሉንም የአስተዳደር መሳሪያዎች ይድረሱ።';

  @override
  String get kelimelerDiplomasiEnIyi => 'ቃላት - ዲፕሎማሲ በጣም ጥሩው መሳሪያ ነው';

  @override
  String get barisGetirenBirLider => 'ሰላምን የሚያመጣ መሪ';

  @override
  String get abonelikBasvurulari => 'የደንበኝነት ምዝገባ ማመልከቻዎች';

  @override
  String get icerikBos => 'ይዘቱ ባዶ ነው...';

  @override
  String get silver => 'ብር';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'የተጠቃሚ_መገለጫ$userId';
  }

  @override
  String get finansalGelirPipeline => 'የፋይናንስ ገቢ ቧንቧ መስመር';

  @override
  String get emojiEkleHizliDokun => 'ስሜት ገላጭ ምስል ያክሉ (ፈጣን መታ ያድርጉ)';

  @override
  String get ortalamaBegeniHikaye => 'አማካይ መውደዶች / ታሪኮች';

  @override
  String get murdum => '🌙 ፕለም';

  @override
  String get epostamiDogruladim => 'ኢሜይሌን አረጋግጫለሁ።';

  @override
  String get buEserUcretsizdirGelir =>
      'ይህ ሥራ ነፃ ነው. የገቢ ስታቲስቲክስን ለማየት፣ ምርቱን ከቅንብሮች ፓነል ከፍተኛ/የተከፈለ ማድረግ አለብዎት።';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'ለ$price ሳንቲሞች ሁሉንም ምዕራፎች ይከፈቱ? (20% ቅናሽ!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'በተሟላ የመገለጫ ስክሪን ውስጥ የተጠቃሚ ቆጣሪ ማምጣት አልተሳካም፡ $e';
  }

  @override
  String get inceleniyor => 'በግምገማ ላይ';

  @override
  String get premiumUyeliginizAktif => 'የእርስዎ ፕሪሚየም አባልነት ንቁ ነው!';

  @override
  String get enPopuler => 'በጣም ታዋቂ';

  @override
  String get ispremium => 'ፕሪሚየም ነው።';

  @override
  String get bizeUlasin => 'ያግኙን';

  @override
  String get sesiTakipEt => 'ድምጹን ተከተል';

  @override
  String get startingCharacterSession => '🤖 የጀማሪ ቁምፊ ክፍለ ጊዜ...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'የመገለጫ ጭነት ስህተት፡$e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'በውስጠ-መተግበሪያ መልእክት አማካኝነት ከሌሎች ተጠቃሚዎች ጋር አንድ ለአንድ መወያየት ይችላሉ። እንዲሁም የማህበረሰብ ቻናሎችን በመቀላቀል በቡድን ቻቶች ላይ መሳተፍ ይችላሉ። ቻናሎች የተደራጁት በተወሰኑ ርዕሰ ጉዳዮች ዙሪያ ነው።';

  @override
  String get yeniKesifler => '✨ አዳዲስ ግኝቶች';

  @override
  String get okumaAlaniGenisligi => 'የንባብ አካባቢ ስፋት';

  @override
  String kesfetHatasiE(Object e) {
    return 'የግኝት ስህተት፡$e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'መሪ ሰሌዳው ደራሲያንን በተለያዩ መለኪያዎች ደረጃ ያስቀምጣቸዋል፡\\n\\n• የቃላት ብዛት\\n• የስራ ብዛት\\n• የንባብ ብዛት\\n• የምዕራፎች ብዛት\\n• የግምገማ ነጥብ\\n• የአስተያየቶች ብዛት\\n• የተከታዮች ብዛት\\n\\nየተለያዩ መለኪያዎችን በመምረጥ ማጣራት ይችላሉ። ዋናዎቹ 3 ተጠቃሚዎች በልዩ መድረክ ላይ ተለይተው ይታወቃሉ።';

  @override
  String get bolumBasinaUcret => 'ዋጋ በየክፍል';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.በቀናት በፊት';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_የተመረጠ ደረጃ) በኮዴክስ ሳንቲም ደጋፊ ይሁኑ';
  }

  @override
  String get codexTarziYorumlar => 'የኮዴክስ ዘይቤ አስተያየቶች';

  @override
  String get uyariDallananHikayelerYazmak =>
      'ማስጠንቀቂያ፡ የቅርንጫፍ ታሪኮችን መጻፍ ከፍተኛ ትኩረት እና እቅድ ማውጣትን ይጠይቃል። በጣም አስቸጋሪ ዝርያ ነው. ልምድ ላላቸው ጸሃፊዎች ብቻ የሚመከር።';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'በንባብ ስክሪኑ ላይ ባለው የመሳሪያ አሞሌ ላይ ያለውን የድምጽ ማጉያ አዶን ጠቅ በማድረግ የንባብ ሁነታን ማብራት ይችላሉ። መተግበሪያው ክፍሉን ጮክ ብሎ ያነብልዎታል። የንባብ ፍጥነት እና ድምጽ ማስተካከል ይችላሉ. እድገትዎ በራስ-ሰር ይቀመጣል።';

  @override
  String get kategoriOlustur => 'ምድብ ፍጠር';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot => 'የፕሪሚየም የደንበኝነት ምዝገባ ምርት አልተገኘም።';

  @override
  String get buOzellikSuAn => 'ይህ ባህሪ በአሁኑ ጊዜ በአስተዳዳሪው ተሰናክሏል።';

  @override
  String get premiumBenefits => 'ፕሪሚየም ጥቅሞች';

  @override
  String get katiliSimdiAnladim => 'ገዳዩ አሁን ገብቶኛል።';

  @override
  String get gemiSeniFarkEtti => 'መርከቡ አስተውሎሃል! ከቤተሰብዎ እና ከቤትዎ ጋር በሰላም ተገናኙ።';

  @override
  String get onceki => 'ቀዳሚ';

  @override
  String get satirAraligi => 'የመስመር ክፍተት';

  @override
  String get str0Bolum => ']?? 0 ክፍል';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'አዝራሩን በመጫን የተጠቃሚ ስምህን ፣ የህይወት ታሪክህን ፣ መገለጫህን እና የሽፋን ፎቶህን ማዘመን ትችላለህ።';

  @override
  String baslatmaHatasiE(Object e) {
    return 'የማስጀመር ስህተት፡$e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'ግዢዎች ወደነበሩበት ሊመለሱ አልቻሉም፡$e';
  }

  @override
  String get guncellendi => 'ተዘምኗል';

  @override
  String get ozetBlurb => 'ማጠቃለያ / ብዥታ';

  @override
  String get henuzAktifVeyaKayitli => 'እስካሁን ምንም ንቁ ወይም የተመዘገቡ ማስታወቂያዎች የሉም';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI ከታሪክ ገጸ-ባህሪያት ጋር በ AI የተጎላበተ ውይይት እንዲያደርጉ ይፈቅድልዎታል። የ AI ሞዴሉ በቀጥታ በመሳሪያዎ (Codex AI 2B) ላይ ይሰራል፣ ኢንተርኔት አይፈልግም እና ውሂብዎ ከመሳሪያዎ አይወጣም። የቁምፊ ቻቱን ከታሪኩ ዝርዝር ገጽ ማግኘት ይችላሉ።';

  @override
  String get gencKizEdebiyati => 'ወጣት ልጃገረዶች ሥነ ጽሑፍ';

  @override
  String get coinbalance => 'ሳንቲም ሚዛን';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'የድምጽ ክፍል: $titleController. ጽሑፍ ($titleController)';
  }

  @override
  String get tumunuGor => 'ሁሉንም ይመልከቱ >';

  @override
  String get bilgiler => 'መረጃ';

  @override
  String get aksam => 'ምሽት';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'የይለፍ ቃል ዳግም ማስጀመሪያ አገናኝ ለመቀበል የኢሜል አድራሻዎን ያስገቡ።';

  @override
  String bolumlerChapterslength(int count) {
    return 'ምዕራፎች ($count.ርዝመት)';
  }

  @override
  String get bilinmiyor => 'ያልታወቀ';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'የእርስዎን አንባቢነት፣ መስተጋብር እና የታሪክዎን የእድገት ገበታ ይፈትሹ።';

  @override
  String get kaydirarakHikayeKesfet => 'ታሪኮችን በማንሸራተት ያግኙ';

  @override
  String get dil => 'ቋንቋ *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'የድምጽ ማዋቀር ስህተት፡$e';
  }

  @override
  String get estetikOkumaTemalari => 'ውበት ያለው የንባብ ገጽታዎች';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] በልጥፍ ላይ አስተያየት ሰጥቷል: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'የስነ-ጽሁፍ እና ምናባዊ ዲጂታል ዓለም';

  @override
  String get vitrinIcerik => 'ማሳያ እና ይዘት';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'የድምጽ ክፍል፡$chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'የአስተዳደር ምናሌ';

  @override
  String get ozelKoleksiyonlar => 'ልዩ ስብስቦች';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- ፕሮፋይል ሴቱፕ ተከናውኗል=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'መለያ ተይብ እና አስገባ';

  @override
  String badgeResetHatasiE(Object e) {
    return 'ባጅ ዳግም ማስጀመር ስህተት፡$e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - አዲስ ምዕራፍ!';
  }

  @override
  String get characterThoughts => 'የባህርይ አስተሳሰቦች';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. ምዕራፍ';
  }

  @override
  String hataOlustu(String error) {
    return 'ስህተት ተከስቷል፡$error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName ውይይት - ኮዴክስ';
  }

  @override
  String get fiyatUsd => 'ዋጋ (\$ USD)';

  @override
  String get gunBatimi => 'ጀንበር ስትጠልቅ';

  @override
  String get netKazanc => 'የተጣራ ገቢዎች';

  @override
  String get onceAnalizEderim => 'አስቀድሜ ተንትኛለሁ።';

  @override
  String get kapiCalma => 'በር ማንኳኳት';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'ሁሉም በሮች ሲዘጉ ኮከቦች በመስኮቶች ውስጥ ያበራሉ።';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-ኢ-ሜይል erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'ዕድሜ 45+';

  @override
  String get bakiyeniziTakipEdinVe => 'ቀሪ ሂሳብዎን ይከታተሉ እና የክፍያ ጥያቄዎችዎን ያስተዳድሩ።';

  @override
  String get kapagiDegistir => 'ሽፋንን ይተኩ';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'የአፕል የመግባት ስህተት፡$e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'ሙሉ መገለጫ ማስቀመጥ ላይ ስህተት፡$e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ዲያግኖስቲክስ] ፕሮፋይልCheckWrapper -> AuthScreen በመመለስ ላይ';

  @override
  String get abonelereOzelAvantajlar => 'ለተመዝጋቢዎች ልዩ ጥቅሞች:';

  @override
  String get cinsiyetDagilimi => 'የጾታ ስርጭት';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 ልዩ የአለቃ ባጅ በአስተያየቶች እና ፕሮፋይል ላይ የሚያበራ';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'የተጫዋች ማስወገድ ስህተት፡$e';
  }

  @override
  String get youCanCreateReading =>
      'የንባብ ዝርዝሮችን ከመገለጫዎ ወይም ከአስሱ ክፍል መፍጠር ይችላሉ። ከሌሎች ተጠቃሚዎች ጋር ለመጋራት ጭብጥ ያላቸው ስብስቦችን ይገንቡ (ለምሳሌ፣';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'የአርታዒ ጭነት ስህተት፡$e';
  }

  @override
  String get yazarStudyosu => 'ጸሐፊ ስቱዲዮ';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'የእርስዎ ውሂብ እንዴት እንደሚሰራ ይወቁ።';

  @override
  String get yoneticiPaneliCodex => 'የአስተዳዳሪ ፓነል - ኮዴክስ';

  @override
  String get aliciBulunamadi => 'ገዢ አልተገኘም።';

  @override
  String get buHikayeyiVeDiger =>
      'ይህንን ታሪክ እና ሌሎች ምዕራፎችን ለማንበብ፣ እባክዎ ወደ ኮዴክስ መለያዎ ይግቡ።';

  @override
  String get hikayeSayfasindaki => '👑 በታሪኩ ገፅ ላይ';

  @override
  String get epostaniziDogrulayin => 'ኢሜልዎን ያረጋግጡ';

  @override
  String get yanitAlinamadi => 'ምንም ምላሽ አልተገኘም።';

  @override
  String paylasimHatasiE(Object e) {
    return 'የማጋራት ስህተት፡$e';
  }

  @override
  String get abonelikAyarlariniYonet => 'የደንበኝነት ምዝገባ ቅንብሮችን ያቀናብሩ';

  @override
  String bolumI1(Object i) {
    return 'ክፍል $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'የውይይት ሞተሩ መጀመር አልቻለም። እባክዎ ማመልከቻውን በመዝጋት እና በመክፈት እንደገና ይሞክሩ።';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper ማረም፡ ProvideData=$currentUser?.providerData.map((p) => p.providerId)።toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium በወርሃዊ ምዝገባ የሚከተሉትን ጥቅማጥቅሞች ያቀርባል፡\\n\\n• ከማስታወቂያ ነጻ ተሞክሮ\\n• 45 Codex Coins በየወሩ\\n• ልዩ ፕሪሚየም ባጅ በመገለጫዎ እና አስተያየቶችዎ ላይ\\n\\nየደንበኝነት ምዝገባ በGoogle Play በኩል ነው የሚተዳደረው።';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado ኢ-ሜል። Verifique sua caixa ደ entrada.';

  @override
  String get francais => 'ፈረንሳይኛ';

  @override
  String get yetersizCodexCoinBakiyesi => 'በቂ ያልሆነ የኮዴክስ ሳንቲም ቀሪ ሂሳብ።';

  @override
  String get bolumdekiDigerOkurlar => 'በክፍል ውስጥ ያሉ ሌሎች አንባቢዎች';

  @override
  String get kategorisiz => 'ያልተመደበ';

  @override
  String get yasGruplari => 'የዕድሜ ቡድኖች';

  @override
  String get monthlySubscriptionFeeCodex =>
      'ወርሃዊ የደንበኝነት ምዝገባ ክፍያ (የኮዴክስ ሳንቲም)';

  @override
  String get isaret => 'ምልክት';

  @override
  String get parazitFiltresi => 'የድምጽ ማጣሪያ';

  @override
  String paragrafIndex1(int index) {
    return 'አንቀጽ #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **አይፈለጌ መልዕክት/ጀንክ-ኦርድነር**።';

  @override
  String get dengeliAkis => 'ሚዛናዊ ፍሰት';

  @override
  String get okumaEkranindaBirMetin =>
      'በማንበቢያ ስክሪኑ ላይ በረጅሙ በመጫን አንድ ጽሑፍ ይምረጡ እና ከዚያ';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'በታሪኩ ዝርዝር ገጽ ላይ የማውረድ ቁልፍን ጠቅ በማድረግ ታሪኩን ወደ መሳሪያዎ ማስቀመጥ ይችላሉ። የወረዱ ታሪኮች ያለበይነመረብ ግንኙነት ሊነበቡ ይችላሉ። ያወረዷቸውን ታሪኮች ሁሉ ከቤተ-መጽሐፍት > የውርዶች ትር ማግኘት ትችላለህ።';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'የዥረት ስህተትን ተከተል፡$e';
  }

  @override
  String get durumuAnalizEdipNeden => 'ሁኔታውን ተንትኜ ምክንያቱን ለመረዳት እሞክራለሁ።';

  @override
  String get ilkYorumuSenYaz => 'አስተያየት ለመስጠት የመጀመሪያው ይሁኑ! ✨';

  @override
  String get erisimi => 'መዳረሻ';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'የማረጋገጫ ሁኔታ ፍተሻ ስህተት፡$e';
  }

  @override
  String get eBasin => 'ይጫኑ።';

  @override
  String get kaydetVeUygula => 'ያስቀምጡ እና ያመልክቱ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount አስተያየት';
  }

  @override
  String get biyografiHakkimda => 'የህይወት ታሪክ / ስለ እኔ';

  @override
  String get kararlilikVeGuc => 'ቆራጥነት እና ጥንካሬ';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'ታሪኩን በመጀመሪያ ደረጃ ይደግፉ እና ልዩ መብቶችን ያግኙ!';

  @override
  String get characteranalysis => 'ባህሪ ትንተና';

  @override
  String get edebiEstetikYaziTipleri => 'ሥነ-ጽሑፍ እና ውበት ቅርጸ-ቁምፊዎች';

  @override
  String paragraphsidxviews(Object idx) {
    return 'አንቀጾች.$idx. እይታዎች';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) ደቂቃዎች/ተጠቃሚ';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 ስፓኒሽ (ኢስፓኞል)';

  @override
  String get pasif => 'ተገብሮ';

  @override
  String get studyodanCik => 'ከስቱዲዮ ይውጡ?';

  @override
  String get hedefKitleyiSecin => 'የታለመ ታዳሚ ይምረጡ';

  @override
  String get yuzlesirimDogrudanKonusurum => 'ፊት ለፊት እጋፈጣለሁ, በቀጥታ እናገራለሁ';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory. የርዝመት ውጤት)';
  }

  @override
  String get takipEdiliyor => 'እየተከተለ ነው።';

  @override
  String get premiumAvantajlari => 'ፕሪሚየም ጥቅሞች';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'ምልክት ያደረግንባቸውን ቦታዎች በመንካት ወዲያውኑ መጻፍ መጀመር ይችላሉ!';

  @override
  String get isminiSuAnGeri => 'ስምህን አሁን መመለስ ትችላለህ።';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(የተወደዱ) መውደዶች';
  }

  @override
  String get henuzYeniBirAktivite => 'እስካሁን ምንም አዲስ እንቅስቃሴዎች የሉም።';

  @override
  String get str3544Yas => '35-44 ዓመታት';

  @override
  String get francais1 => '🇫🇷ፍራንሷ';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'ምዕራፎችዎን በመደበኛነት ማተም እና ለአንባቢዎችዎ አስተያየት ምላሽ መስጠት የታሪክዎን ግኝት መጠን በ 60% ይጨምራል።';

  @override
  String get gecersizDugum => 'ልክ ያልሆነ መስቀለኛ መንገድ!';

  @override
  String get okuyucuSayfasi => 'አንባቢ ገጽ';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ መሸጎጫ አጽዳ ሁሉም ስህተት፡ $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupተከናውኗል';

  @override
  String get kategoriyiYenidenAdlandir => 'ምድብ እንደገና ይሰይሙ';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'የማረጋገጫ ኢሜይልን እንደገና ላክ';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'ወደ ሳንቲም መደብር ይመራል።';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'የአስተዳዳሪ ፓነል የሚገኘው ለስርዓት አስተዳዳሪዎች ብቻ ነው። ይህን ገጽ የመድረስ ፍቃድ የለዎትም።';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'የተጠቃሚ ልጥፎችን ማምጣት ላይ ስህተት፡$e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.በቀናት ~/ 365 ዓመታት በፊት';
  }

  @override
  String get paragraphindex => 'አንቀጽ ኢንዴክስ';

  @override
  String get yeniPaketEkle => 'አዲስ ጥቅል ያክሉ';

  @override
  String get coin => 'ሳንቲም';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'በሪል ቅርፀት በጣም አስደናቂ የሆኑትን የታሪኮቹ ጥቅሶችን እና የድምጽ ማስታወቂያዎችን ይመልከቱ እና ያዳምጡ።';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName አዲስ ታሪክ አሳተመ፡ $authorName';
  }

  @override
  String get buycoins => 'ሳንቲሞችን ይግዙ';

  @override
  String get henriFrancais => 'ሄንሪ (ፍራንሷ)';

  @override
  String get sistemYonetimDenetlemeIstasyonu => 'የስርዓት አስተዳደር እና መቆጣጠሪያ ጣቢያ';

  @override
  String get hikayeBulunamadi => 'ምንም ታሪክ አልተገኘም።';

  @override
  String get italyancaIt => 'ጣልያንኛ (አይቲ)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'የገቢ ጠቃሚ ምክር፡ የልወጣዎ መጠን $conversionRate.toStringAsFixed(1)% ነው! የተጣራ ገቢን ወደ 60% ገደማ ለማሳደግ የምዕራፍ ዋጋን ከ5 እስከ 8 ሳንቲም ማስተካከል ያስቡበት።';
  }

  @override
  String get karakterAdiYazipEnter => 'የቁምፊ ስም ያስገቡ እና ያስገቡ';

  @override
  String get arapca => '🇸🇦 አረብኛ (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'ሁሉንም ምዕራፎች በ$price ሳንቲሞች መክፈት ይፈልጋሉ? (20% ቅናሽ!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'ስቱዲዮ መጻፍ - ኮዴክስ';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'የይለፍ ቃል መፍጠር አልተቻለም፡$e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice ሳንቲም / ምዕራፍ';
  }

  @override
  String get bildirimlerCodex => 'ማሳወቂያዎች - ኮዴክስ';

  @override
  String get okumaModuTercihi => 'የንባብ ሁነታ ምርጫ';

  @override
  String get ilkBolumeTiklaVe => 'የመጀመሪያውን ምዕራፍ ጠቅ ያድርጉ እና ታሪክዎን መንገር ይጀምሩ።';

  @override
  String get istatistik => 'ስታቲስቲክስ';

  @override
  String get suresiDoldu => 'ጊዜው ያለፈበት';

  @override
  String get epostaGonder => 'ኢሜል ላክ';

  @override
  String get newProfileFrameUnlocked => 'አዲስ የመገለጫ ፍሬም ተከፍቷል!';

  @override
  String get coinMagazasiCodex => 'የሳንቲም መደብር - ኮዴክስ';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections. ርዝመት ወደ ስብስብ ታክሏል።';
  }

  @override
  String get sistemDuyurusu => 'የስርዓት ማስታወቂያ';

  @override
  String get hikayeOzeti => 'የታሪክ ማጠቃለያ';

  @override
  String get spirituel => 'መንፈሳዊ';

  @override
  String get herAyHesabinizaOtomatik =>
      'በየወሩ 45 የኮዴክስ ሳንቲሞች በራስ ሰር ወደ መለያዎ ይታከላሉ።';

  @override
  String get henuzCody => 'ኮዲ ገና';

  @override
  String get sagUstMenudekiCekmece => 'በላይኛው ቀኝ ምናሌ ውስጥ ካለው መሳቢያ ምናሌ ውስጥ';

  @override
  String get oGeceSokakLambalari =>
      'የመንገዱ መብራቶች በዚያ ምሽት ጠፍተው አያውቁም። ጨለማው ግን ከመቼውም ጊዜ በላይ የሰላ ነበር። ምን እንደሚጠብቀኝ አላውቅም ነበር…';

  @override
  String get ingilizceEnglish => '🇬🇧 እንግሊዘኛ';

  @override
  String get goToProfileSettings1 =>
      'መለያዎን እስከመጨረሻው ለመሰረዝ ወደ መገለጫ > መቼት > መለያ አስተዳደር ይሂዱ። የይለፍ ቃል ማረጋገጫ ያስፈልጋል። ይህ እርምጃ ሊቀለበስ አይችልም እና ሁሉንም የእርስዎን ታሪኮች፣ አስተያየቶች እና ውሂብ እስከመጨረሻው ያስወግዳል።';

  @override
  String get birDildeYazinTek =>
      'በአንድ ቋንቋ ይጻፉ እና በአንድ ጠቅታ ወደ ሁሉም ቋንቋዎች በራስ-ሰር ይተረጎማል።';

  @override
  String get yourPremiumMembershipIs => 'የእርስዎ ፕሪሚየም አባልነት ንቁ ነው!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [ዲያግኖስቲክስ] ProfileCheckWrapper.build: ተጠቃሚ=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'የመገለጫ ስዕል ምርጫ ስህተት፡$e';
  }

  @override
  String get editorunSeckileri => 'የአርታዒ ምርጫዎች';

  @override
  String get begeniOrani => 'ልክ እንደ ተመን';

  @override
  String get someChaptersInOriginal =>
      'በኦሪጅናል ተከታታይ ታሪኮች ውስጥ ያሉ አንዳንድ ምዕራፎች ተቆልፈው ሊሆኑ ይችላሉ። ሳንቲሞችን በማውጣት መክፈት ይችላሉ። የተቆለፈ ምዕራፍ ሲነኩ የሚፈለገው የሳንቲም መጠን ይታያል። ካልሆንክ';

  @override
  String get kaderiniSec => 'እጣ ፈንታህን ምረጥ';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'የማሳወቂያ ቆጣቢ ስህተት፡$e';
  }

  @override
  String get yazarBulunamadi => 'ደራሲ አልተገኘም።';

  @override
  String get diplomatikBirSekildeCozum => 'በዲፕሎማሲያዊ መንገድ መፍትሄ አገኛለሁ።';

  @override
  String userProfileSyncError(Object e) {
    return '❌ የተጠቃሚ መገለጫ ማመሳሰል ስህተት፡$e';
  }

  @override
  String get hizliEmojiEkle => 'ፈጣን ስሜት ገላጭ ምስል አክል፡';

  @override
  String get latestversion => 'የቅርብ ጊዜ ስሪት';

  @override
  String get buKanalUygulamaIci => 'ይህ ቻናል ለውስጠ-መተግበሪያ ማንቂያዎች ነው።';

  @override
  String get kilicDogrudanVeGuclu => 'ሰይፍ - ቀጥተኛ እና ኃይለኛ';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ የተጠቃሚ መገለጫን መጫን ላይ ስህተት፦ $e';
  }

  @override
  String get suresiz => 'ላልተወሰነ ጊዜ';

  @override
  String get duyurular => 'ማስታወቂያዎች';

  @override
  String get bilinmeyenYazar => 'ያልታወቀ ደራሲ';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'የንባብ ዝርዝሮችን ከመገለጫ ገጽዎ ወይም ከአስሱ ክፍል መፍጠር ይችላሉ። ጭብጥ ዝርዝሮችን ማዘጋጀት እና ለሌሎች ተጠቃሚዎች ማጋራት ይችላሉ (ለምሳሌ፦';

  @override
  String get gizliSehir => 'ሚስጥራዊ ከተማ';

  @override
  String get toUpdateYourUsername =>
      'የተጠቃሚ ስምህን ፣ የህይወት ታሪክህን ፣ የመገለጫ ፎቶህን እና የሽፋን ምስልህን ለማዘመን።';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount ሳንቲም';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'ከዛፎች የሚመጡ እንግዳ ድምፆች ያስፈራዎታል. ምን ታደርጋለህ?';

  @override
  String get kesfetCodex => 'ያግኙ - ኮዴክስ';

  @override
  String get cevriliyor => 'በመተርጎም ላይ...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned ሳንቲሞች';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'ዋጋ ($currencySym)';
  }

  @override
  String get grossCoins => 'ጠቅላላ ሳንቲሞች';

  @override
  String get linkDeRedefinicoEnviado =>
      'አገናኝ de redefinição enviado para ኢሜይል። አረጋግጥ ወይም አይፈለጌ መልዕክት።';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'ከሚወዷቸው ሰዎች ጋር ሰላማዊ ሕይወት';

  @override
  String get immersifKaydirma => 'አስማጭ Shift';

  @override
  String get platformPayi30 => 'መድረክ አጋራ (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n. የመጀመሪያ መልክ፡ $l10n';
  }

  @override
  String get issizSahil => 'በረሃማ የባህር ዳርቻ';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'መገለጫ_pic$currentUserId';
  }

  @override
  String get kagit => '📄 ወረቀት';

  @override
  String get ozetHizliAksiyon => 'ማጠቃለያ እና ፈጣን እርምጃ';

  @override
  String get profilEkraninizda => 'በመገለጫዎ ማያ ገጽ ላይ';

  @override
  String get enCokBegeniAlan => 'በጣም የተወደዱ ደራሲዎች';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.የቁልፍ መገለጫ$HiveCacheService';
  }

  @override
  String get topluMesaj => 'የጅምላ መልእክት';

  @override
  String get ask => '#ፍቅር';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - አስተዳድር - ኮዴክስ';
  }

  @override
  String get silindi => ']!) (ተሰርዟል)';

  @override
  String get etkilesim => 'መስተጋብር';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim () - ያግኙ - ኮዴክስ';
  }

  @override
  String get matchprofile => 'ተዛማጅ መገለጫ';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'የታተመ ታሪክ የለዎትም። ኮዲ እንዲሁ ራሱን ችሎ';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'አዝራሩን በመጠቀም የሚፈልጉትን ማንኛውንም ደራሲ መጋበዝ ይችላሉ።';

  @override
  String get platformOzeti => 'የፕላትፎርም ማጠቃለያ';

  @override
  String get sessizOkumaOdasiSilent => 'ጸጥ ያለ የንባብ ክፍል (የጸጥታ ላውንጅ)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'ሰላም፣ እኔ $characterName ነኝ። ይህ የኔ ድምፅ ነው።';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'የመተግበሪያውን ቋንቋ በቱርክ፣ እንግሊዝኛ ወይም ሌሎች የሚደገፉ ቋንቋዎች በመገለጫ > መቼቶች > የቋንቋ ክፍል ውስጥ መቀየር ይችላሉ።';

  @override
  String get kesifAkisi => 'የግኝት ዥረት';

  @override
  String get str14GunlukOkumaGrafigi => 'የ14 ቀን ንባብ ገበታ';

  @override
  String get marsGunlukleri => 'ማርስ ዜና መዋዕል';

  @override
  String get ruscaRu => 'ሩሲያኛ (RU)';

  @override
  String get str2534Yas => '25 - 34 ዓመታት';

  @override
  String get sikSorulanSorular => 'በተደጋጋሚ የሚጠየቁ ጥያቄዎች';

  @override
  String get sicakKumlarVeUcsuz =>
      'ሞቅ ያለ አሸዋ እና ማለቂያ የሌለው ባህር... ከአድማስ ላይ የምስል ማሳያ አለ።';

  @override
  String get toplamOkunma => 'ጠቅላላ የተነበበ';

  @override
  String genderprofiledata(Object profileData) {
    return '- ጾታ=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'ለደራሲው ለመመዝገብ፣ እባክዎ በኮዴክስ የሞባይል መተግበሪያ በኩል ይመዝገቡ።';

  @override
  String get tiktokKullaniciAdi => 'የቲክ ቶክ የተጠቃሚ ስም';

  @override
  String get kapali => 'ተዘግቷል።';

  @override
  String get kapakResmiIcin169 =>
      'ለሽፋን ምስል, ባለ 16: 9 ሬሾ (ሰፊ ስክሪን) (ለምሳሌ: 1920x1080px) ከፍተኛ ጥራት ያለው ምስል እንዲመርጡ ይመከራል.';

  @override
  String get emelKadin => 'ኤሜል (ሴት)';

  @override
  String get esyazar => 'አብሮ ደራሲ';

  @override
  String get profilepic => 'የመገለጫ ምስል';

  @override
  String failedToUpdateUser(Object e) {
    return 'የተሟላ የመገለጫ ስክሪን ውስጥ የተጠቃሚ ቆጣሪ ማዘመን አልተሳካም: $e';
  }

  @override
  String get onYourProfileScreen => 'በመገለጫዎ ማያ ገጽ ላይ፣ መታ ያድርጉ';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'የዥረት ጥቆማ፡ %$completionRate አንባቢዎች መጽሐፉን እስከመጨረሻው አንብበውታል። በመጀመሪያዎቹ ምዕራፎች ውስጥ የገደል መስቀያ (የማወቅ ጉጉት) ደረጃዎችን ማጠናከር ይችላሉ።';
  }

  @override
  String get yeniEklenenler => 'አዲስ የተጨመረ';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu ኢ-ሜል para receber um link de redefinição።';

  @override
  String get authorsCanConvertA =>
      'ደራሲዎች የሳንቲም ገቢን ድርሻ ከተቆለፉት ምዕራፎቻቸው ወደ እውነተኛ ገንዘብ መቀየር ይችላሉ። በWallet ስክሪንዎ ላይ ጠቅላላ ገቢዎን፣ የግብር ተቀናሾችዎን እና የተጣራ ገቢዎን ማየት ይችላሉ። አንዴ ዝቅተኛው ገደብ ከደረሱ፣ የማስወጣት ጥያቄ ማስገባት ይችላሉ።';

  @override
  String get enCokYorumAlan => 'በጣም ብዙ አስተያየቶች ያላቸው ደራሲዎች';

  @override
  String get abonelik => 'የደንበኝነት ምዝገባ';

  @override
  String get tekrarGonderSecondss => 'እንደገና ላክ (ሰከንድ)';

  @override
  String get appleAppStoreGuvenli =>
      'የአፕል መተግበሪያ መደብር ደህንነቱ የተጠበቀ ክፍያ (StoreKit)';

  @override
  String get cince => '🇨🇳 ቻይንኛ (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'እንኳን ደስ አላችሁ! የ$widget. የታሪክ ርዕስ ኦፊሴላዊ መልአክ ኢንቨስተር ሆነዋል!';
  }

  @override
  String get okumakIcinGirisYapin => 'ለማንበብ ይግቡ';

  @override
  String get yayindanAl => 'ሰርስረህ አውጣ';

  @override
  String get oglu => 'ልጅ';

  @override
  String get stratejikOyunlarOynarim => 'ስልታዊ ጨዋታዎችን እጫወታለሁ።';

  @override
  String tokenHatasiE(Object e) {
    return 'የማስመሰያ ስህተት፡$e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'ለእያንዳንዱ ቁምፊ የተለየ ድምጽ ይምረጡ። በTTS ንባብ ጊዜ፣ ንግግሮች በተጣመረ ድምጽ በራስ-ሰር ይነበባሉ።';

  @override
  String get kizi => 'ሴት ልጅ';

  @override
  String get hazirDegradeTemalari => 'ዝግጁ የግራዲየንት ገጽታዎች';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs. ርዝመት አንቀጽ';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'የቤተ መፃህፍት አሰራር ስህተት፡$e';
  }

  @override
  String get ayarlarCodex => 'ቅንብሮች - ኮዴክስ';

  @override
  String get eYukselterekNetGelirinizi => 'በመጨመር የተጣራ ገቢዎን በ60% ያሳድጉ';

  @override
  String get telifSecin => 'የቅጂ መብት ይምረጡ';

  @override
  String get anaKategori => 'ዋና ምድብ';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.ማራቶን ቃላት';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'ምሳሌ፡ ከ1 ሳምንት ቀደም ብሎ አዳዲስ ክፍሎችን ማግኘት፣ ገጸ ባህሪውን የመጥራት መብት...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'የምንዛሪ ተመን ማውጣት ስህተት፡$e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'የመድረክ ስህተት (ሙዚቃ): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper፡ ጅምር ከ15 ሰ በኋላ አልቋል';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'አማራጩን ተጠቀም። ያገድካቸው ተጠቃሚዎች በቅንብሮች > የታገዱ ተጠቃሚዎች ውስጥ ሊተዳደሩ ይችላሉ።';

  @override
  String get okunmaOrani => 'የንባብ ደረጃ';

  @override
  String get brutKazanc => 'ጠቅላላ ገቢ';

  @override
  String get amerikaBirlesikDevletleri => 'ዩናይትድ ስቴትስ';

  @override
  String get kullaniciAdinizi2Haftada =>
      'በየ2 ሳምንቱ የተጠቃሚ ስምህን መቀየር ትችላለህ። የድሮ ስምዎን በ2 ሳምንታት ውስጥ መልሰው ማግኘት ይችላሉ።';

  @override
  String get cormorantGaramond => 'Cormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'የማሳወቂያ አገልግሎት ስህተት፡$e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ኢሜል በተሳካ ሁኔታ ተረጋግጧል!';

  @override
  String get kufur2 => 'መሳደብ2';

  @override
  String get telifHakki => 'የቅጂ መብት';

  @override
  String get konumSehir => 'አካባቢ / ከተማ';

  @override
  String get gorselYuklenemedi => 'ምስል መጫን አልተሳካም።';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'እስካሁን ምንም ክፍሎች አልተለቀቁም ወይም አልተመዘገቡም።';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ ሙሉ የመገለጫ ስክሪን፡ የፍተሻ መስፈርቶች አልተሳኩም ወይም ጊዜው አልፎበታል፡$e';
  }

  @override
  String get tartismalarCodex => 'ውይይቶች - ኮዴክስ';

  @override
  String get yazarlikAraclari => 'የመጻፊያ መሳሪያዎች';

  @override
  String get kapi => 'በር';

  @override
  String get birArkadasinSeniHayal => 'አንድ ጓደኛ አሳዝኖሃል። ምን ታደርጋለህ?';

  @override
  String get okurunSecimineGoreVaracagi => 'እንደ አንባቢው ምርጫ 2 የተለያዩ መጨረሻዎችን ይጻፉ።';

  @override
  String get coinSales => 'ሳንቲም እና ሽያጭ';

  @override
  String get ucretsizEser => 'ነፃ ሥራ';

  @override
  String hataOlustuE1(Object e) {
    return 'ስህተት ተከስቷል፡$e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'በኋላ እንደገና እንገናኝ! 👋';

  @override
  String get iletisim => 'ተገናኝ';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'የፎቶ ሰቀላ ስህተት፡$e';
  }

  @override
  String get telifHakkiLisansi => 'የቅጂ መብት ፈቃድ';

  @override
  String get muzikBittiVeDurdu => 'ሙዚቃው አብቅቶ ቆመ።';

  @override
  String get altMenudeki => 'በንዑስ ሜኑ ውስጥ';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'ጀግና_ፕሪሚየም$story.መታወቂያ';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'አገናኝ zum Zurücksetzen አንድ ኢሜይል gesendet. ቢቲ አይፈለጌ መልዕክት-ኦርድነር prüfen.';

  @override
  String get bilinmeyenKullanici => 'ያልታወቀ ተጠቃሚ';

  @override
  String get seninleEtkilesimeGecti => 'ከእርስዎ ጋር ተገናኝቷል';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'ቀን፡ $formatDate(ውሂብ[';
  }

  @override
  String get str1317Yas => '13-17 ዓመታት';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'አዝራሩን ጠቅ በማድረግ ታሪኩን ወደ ቤተ-መጽሐፍትዎ ማከል ይችላሉ። ቤተ-መጽሐፍትዎ ሁለት ክፍሎችን ያቀፈ ነው፡ የንባብ ዝርዝር (ያከማቹት ታሪኮች) እና ማውረዶች (ከመስመር ውጭ ለማንበብ የወረዱዋቸው ታሪኮች)።';

  @override
  String get paraCekmeTalepleri => 'የማስወጣት ጥያቄዎች';

  @override
  String get silver1 => 'ብር';

  @override
  String get basliksiz => 'ርዕስ አልባ';

  @override
  String get enCokBegenilenler => 'በጣም የተወደደ';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'የማከማቻ ስህተት፡$response.ስህተት';
  }

  @override
  String get tanitimlar => '🎬 ማስተዋወቂያዎች';

  @override
  String get ortakYazarAraEkle => 'ተባባሪ ደራሲዎችን ይፈልጉ እና ያክሉ';

  @override
  String get yazarlikStudyosu => 'ስቱዲዮ መጻፍ';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'ሁኔታውን በዲፕሎማሲያዊ መንገድ ለመፍታት እሞክራለሁ።';

  @override
  String get ozelLinkBasligi => 'ብጁ አገናኝ ርዕስ';

  @override
  String get okuyucuReaksiyonlariDuygu => 'የአንባቢ ምላሾች (ስሜታዊ)';

  @override
  String profileInitErrorE(Object e) {
    return 'የመገለጫ መግቢያ ስህተት፡$e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'የስፖንሰርሺፕ ሂደቱ ሊጠናቀቅ አልቻለም። በቂ ያልሆነ ገንዘብ ሊኖር ይችላል.';

  @override
  String get hikayeyiYayinla => 'ታሪኩን ያትሙ';

  @override
  String durdurmaHatasiE(Object e) {
    return 'የማቆም ስህተት፡$e';
  }

  @override
  String get yazarTavsiyesi => 'የደራሲ ምክር';

  @override
  String get henuzBirOrtakYazar => 'እስካሁን ምንም ተባባሪ ደራሲዎች አልተጨመሩም።';

  @override
  String get abonelikAppStoreUzerinden =>
      'የደንበኝነት ምዝገባ የሚተዳደረው በApp Store ነው። ጊዜው ካለፈበት ቀን ቢያንስ 24 ሰዓታት በፊት ካልተሰረዘ በስተቀር በራስ-ሰር ይታደሳል።';

  @override
  String get maraton => 'ማራቶን';

  @override
  String get characterdescription => 'የቁምፊ መግለጫ';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'ገጸ ባህሪው ወደ አሮጌው ቤተመንግስት መግባት አለበት ወይንስ ወደ ጫካው ማምለጥ አለበት?';

  @override
  String get ilkMesajiGondererekSohbeti => 'የመጀመሪያውን መልእክት በመላክ ውይይቱን ጀምር!';

  @override
  String get uykudanOnceSurukleyiciGizem => 'ከመተኛቱ በፊት መሳጭ ሚስጥራዊ እና አስደሳች ታሪኮች';

  @override
  String get yayinlananHikayeler => 'የታተሙ ታሪኮች';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'ደረጃ $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'አማራጩን ተጠቀም። ጥቅስዎ ከታሪኩ ሽፋን ጋር እንደ የሚያምር እይታ ይፈጠራል እና በማህበራዊ ሚዲያ ላይ ማጋራት ይችላሉ።';

  @override
  String get cokDilliDuyuruSistemi => 'የብዙ ቋንቋ ማስታወቂያ ስርዓት';

  @override
  String get okumaDeneyiminiziBirUst => 'የንባብ ልምድዎን ወደ ሌላ ደረጃ ይውሰዱ';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories ታሪክ • $stories(ተከታዮች) ተከታዮች';
  }

  @override
  String get hizliAtlanan => '⚡ ፈጣን ዝለል';

  @override
  String get profilCodex => 'መገለጫ - ኮዴክስ';

  @override
  String get estetikOkumaTemalariPastel => 'ውበት ያለው የንባብ ገጽታዎች እና የፓስቴል ሁነታዎች';

  @override
  String usernameprofiledata(Object profileData) {
    return '- የተጠቃሚ ስም=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'የሥራ ዋጋ ቅንብሮች';

  @override
  String get askinBinbirTonu => 'አንድ ሺህ የፍቅር ጥላዎች';

  @override
  String get fransizcaFr => 'ፈረንሳይኛ (FR)';

  @override
  String get kaldir => 'አስወግድ';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] ማሳያ፡ $lang / 5';
  }

  @override
  String get premiumprovider => 'ፕሪሚየም አቅራቢ';

  @override
  String get secenekA => 'አማራጭ ሀ';

  @override
  String get incele => 'ግምገማ';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para ኢሜይል። Verifique sua caixa de entrada (e pasta de spam) እና ማገናኛን ጠቅ ያድርጉ።';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'ውይይቶች የማህበረሰቡ አባላት ስለ ታሪኮች ወይም አጠቃላይ ርዕሰ ጉዳዮች የሚለጥፉበት መድረክ ነው። ልጥፎችን መፍጠር፣ አስተያየት መስጠት፣ መውደድ እና የሌሎችን ልጥፎች መቀላቀል ትችላለህ።';

  @override
  String get haftaninEnIyileri => 'የሳምንቱ ምርጥ';

  @override
  String get acikTema => 'ጭብጥ ክፈት';

  @override
  String get turkiye => 'ቱርክ';

  @override
  String get sesli => 'ጮሆ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'ወጥመድ ውስጥ የገባህ መስሎህ ነበር፣ ነገር ግን እራስህን ያገኘኸው የላቀ የመሬት ውስጥ ከተማ ውስጥ ነው...';

  @override
  String get ispremiumonly => 'ፕሪሚየም ብቻ ነው።';

  @override
  String get enAktifAksam => 'በጣም ንቁ: ምሽት';

  @override
  String get gezinmekIcinYonTuslari => 'ለመዳሰስ የቀስት ቁልፎች / የቦታ አሞሌ';

  @override
  String get narrationBasariylaYuklendi => 'ትረካ በተሳካ ሁኔታ ተሰቅሏል!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.አሁን().ሚሊሰከንዶች ጀምሮEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'የምስል ምርጫ ስህተት፡$e';
  }

  @override
  String get topluSistemMesaji1 => 'የጅምላ ስርዓት መልእክት';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'አንቀጾች.$lastActiveParagraph. dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'የመስማት ስህተትን ማዋቀር፦ $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'ምልክት ማድረጊያ ታክሏል፡$formatTime(_መቅዳት ሰከንድ)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [ዲያግኖስቲክስ] ProfileCheckWrapper -> የመጫኛ ስካፎል በመመለስ ላይ';

  @override
  String get kullaniciDilDagilimi => '🌐 የተጠቃሚ ቋንቋ ስርጭት';

  @override
  String get hikayeninBirSonrakiBolumunde => 'በታሪኩ ውስጥ ቀጥሎ ምን ይሆናል?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'ከአንባቢዎችዎ ድጋፍ ለማግኘት የደራሲውን ምዝገባ ስርዓት መቀላቀል እና ማመልከቻዎን ማስገባት ይችላሉ። ማመልከቻዎ በአስተዳዳሪዎች ይገመገማል።';

  @override
  String get bagimsizCody => 'ገለልተኛ ኮዲ';

  @override
  String konumHatasiE(Object e) {
    return 'የአካባቢ ስህተት፡$e';
  }

  @override
  String get isiHaritasiIcinHenuz => 'ለሙቀት ካርታ እስካሁን የታተመ ክፍል የለም።';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'የይለፍ ቃል ዳግም ማስጀመሪያ አገናኝ ወደ ኢሜል ተልኳል። የእርስዎን የገቢ መልእክት ሳጥን እና አይፈለጌ መልእክት አቃፊ ይፈትሹ።';

  @override
  String get yazmayaDevamEtmekIcin => 'መጻፍ ለመቀጠል ይንኩ።';

  @override
  String get yorumunuBegendi => 'አስተያየትህን ወደውታል።';

  @override
  String get studyoAraclari => 'የስቱዲዮ መሳሪያዎች';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'ጨለማ እየመጣ ነው, ዝግጁ መሆን አለብህ.';

  @override
  String get turkce => '🇹🇷 ቱርክኛ';

  @override
  String get yeniKoleksiyonOlustur => 'አዲስ ስብስብ ይፍጠሩ';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'እንኳን ደስ አላችሁ! የጠፋውን ሀብት በጫካ ውስጥ አግኝተህ ሀብታም ሆንክ።';

  @override
  String get yazarAbonesi => 'ደራሲ ተመዝጋቢ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'ለማገድ ወደሚፈልጉት የተጠቃሚው የመገለጫ ገጽ እና ከምናሌው ይሂዱ';

  @override
  String get ozelLinkUrl => 'ብጁ አገናኝ URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'የቤተ መፃህፍት ማጣራት ስህተት፡$e';
  }

  @override
  String get str1Bolum1 => 'ክፍል 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebaseን ማስጀመር አልተሳካም - ማረጋገጥን መዝለል';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] ልጥፍህን ጠቅሷል፡ $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'አስታራቂ - ሁሉም ሰው ደስተኛ ይሁን';

  @override
  String get turkceAhmetemel => 'ቱርክኛ (አህሜት/ኤሜል)';

  @override
  String get codexKullanimKosullariVe => 'የኮዴክስ የአጠቃቀም ውል እና የማህበረሰብ መመሪያዎች።';

  @override
  String get coinGelir => 'ሳንቲም እና ገቢ';

  @override
  String get devamEtmekIcinRecord => 'ለመቀጠል ይቅዱ።';

  @override
  String get hazirlaniyor => 'በመዘጋጀት ላይ...';

  @override
  String get moderasyonBasvuru => 'ሞዴሬሽን እና መተግበሪያ';

  @override
  String get codexAiLetsYou =>
      'ኮዴክስ AI አርቴፊሻል ኢንተለጀንስ በመጠቀም ከታሪክ ገፀ-ባህሪያት ጋር እንዲወያዩ ያስችልዎታል። የ AI ሞዴል (Codex AI 2B) ሙሉ በሙሉ በመሳሪያዎ ላይ ይሰራል፣ ኢንተርኔት አይፈልግም፣ እና የእርስዎ ውሂብ ከስልክዎ አይወጣም። ከታሪኩ ዝርዝር ገጽ የቁምፊ ውይይት ይድረሱ።';

  @override
  String get iniKesfet => 'አግኝ';

  @override
  String get platformIstatistikleri => 'የመድረክ ስታቲስቲክስ';

  @override
  String get charactername => 'የባህርይ ስም';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'መለያህን እስከመጨረሻው ሰርዝ። ይህ እርምጃ ሊቀለበስ አይችልም።';

  @override
  String get sadeceAbonelerIcin => 'ለተመዝጋቢዎች ብቻ';

  @override
  String get buyuBilgiGuctur => 'አስማት - እውቀት ኃይል ነው';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'በኦሪጅናል ተከታታይ ታሪኮች ውስጥ ያሉ አንዳንድ ምዕራፎች ተቆልፈው ሊሆኑ ይችላሉ። ሳንቲሞችን በማውጣት እነዚህን ክፍሎች መክፈት ይችላሉ። በተቆለፈ ክፍል ላይ ጠቅ ሲያደርጉ የሚፈለገው የሳንቲም መጠን ይታያል። በቂ ገንዘብ ከሌልዎት፣ የሳንቲም መደብርን ይጎብኙ።';

  @override
  String get ilgiAlanlariTurler => 'ፍላጎቶች እና ዘውጎች';

  @override
  String get ozelAbonelikSistemiIle => 'በልዩ የደንበኝነት ምዝገባ ስርዓት ገቢ ማግኘት ይጀምሩ።';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle - በኮዴክስ የተፈጠረ';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'ጠቅላላ $sortedEntries. የተለያየ ቋንቋ ርዝመት';
  }

  @override
  String get firstappearance => 'የመጀመሪያ መልክ';

  @override
  String get kalabaliklaraIlhamVerdigini => 'ህዝቡን ማነሳሳት።';

  @override
  String get toplamOkunma1 => 'ጠቅላላ የተነበበ';

  @override
  String get secenekEklenmemisYolKesik => 'ምንም አማራጮች አልተጨመሩም (የሞተ መጨረሻ)';

  @override
  String get oGeceSokakLambalari1 =>
      'የመንገዱ መብራቶች በዚያ ምሽት ጠፍተው አያውቁም። ጨለማው ግን ከመቼውም ጊዜ በላይ የሰላ ነበር።';

  @override
  String get ask1 => 'ፍቅር';

  @override
  String get hikayenizeCarpiciBirIsim => 'ለታሪክዎ አስደናቂ ስም ይስጡት።';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'ለ$userName ልዩ መልእክት';
  }

  @override
  String get henuzBirBolumYok => 'እስካሁን ምንም ምዕራፎች የሉም';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.አረብኛ';
  }

  @override
  String get mesajlarCodex => 'መልዕክቶች - ኮዴክስ';

  @override
  String get kullaniciAdiHandle => 'የተጠቃሚ ስም (@handle)';

  @override
  String get appStoreUzerinden => 'በመተግበሪያ መደብር በኩል';

  @override
  String get anaKarakterler => 'ዋና ገጸ ባህሪያት';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!. ኮስት ሳንቲም';
  }

  @override
  String get baslik => 'ርዕስ *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'ደራሲው ብዙ ድምጽ በተገኘበት ምርጫ መሰረት ቀጣዩን ምዕራፍ ይጽፋል! ($poll. ጠቅላላ ድምጾች የተሰጡ)';
  }

  @override
  String get efektlerUygulaniyor => 'ተፅዕኖዎች ተተግብረዋል...';

  @override
  String get muzikManuelOlarakDurduruldu => 'ሙዚቃው በእጅ ቆሟል።';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'አንባቢዎችን የሚስብ አጭር መግለጫ ይጻፉ። ይህ ለታሪክዎ ማሳያ ጽሑፍ ነው...';

  @override
  String get hikayeTaslagaAlindi => 'ታሪክ ተዘጋጅቷል።';

  @override
  String hataEmessage(Object e) {
    return 'ስህተት፡$e.መልዕክት';
  }

  @override
  String get motorBaslatilamadi => '(ሞተሩ መጀመር አልቻለም)';

  @override
  String get icgudumeGuvenirim => 'በደመ ነፍስ አምናለሁ።';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'በ$coinCost ሳንቲም ይክፈቱ';
  }

  @override
  String get kahramaninZihninden => 'ከጀግናው አእምሮ';

  @override
  String get enCokOkunanlar => 'በብዛት የተነበቡ';

  @override
  String get birKullanici => 'ተጠቃሚ';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'አዎ! እንደ ደራሲ፣ በምዕራፎችዎ ላይ የድምፅ ማስታወሻዎችን ማከል ይችላሉ። አንባቢዎች ምዕራፉን በሚያነቡበት ጊዜ የጸሐፊውን የድምፅ ማስታወሻ ማዳመጥ ይችላሉ። ይህ ባህሪ የአንባቢ-ጸሐፊን ትስስር ያጠናክራል.';

  @override
  String get fransizcaFrancais => '🇫🇷 ፈረንሳይኛ (ፍራንሷ)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'የማዋቀር ስህተት፦ $e';
  }

  @override
  String get populerYazarlar => 'ታዋቂ ደራሲዎች';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'አዲስ ልቦለድ ይፃፉ፣ ቀጥታ ምዕራፎችን ይፃፉ እና አንባቢዎን ያሳድጉ።';

  @override
  String yorumHatasiE(Object e) {
    return 'የአስተያየት ስህተት፡$e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'ስሜታዊ ፍቅሮች, የማይረሱ ግንኙነቶች እና ኃይለኛ ስሜቶች';

  @override
  String get premiumOnly => 'ፕሪሚየም ብቻ';

  @override
  String get seniEnIyiTanimlayan => 'የትኛው ባህሪ እርስዎን በተሻለ ሁኔታ ይገልፃል?';

  @override
  String get uyeliginizAktif => 'አባልነትዎ ንቁ ነው።';

  @override
  String get cografiKonum => 'ጂኦግራፊያዊ አካባቢ';

  @override
  String get kararNoktasi => 'የውሳኔ ነጥብ';

  @override
  String get example1WeekEarly =>
      'ምሳሌ፡ 1 ሳምንት ቀደም ብሎ ምዕራፎችን ማግኘት፣ የቁምፊ ስም የመስጠት መብቶች...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'መልእክት ለመጀመር ወይም አዲስ ውይይት ለመክፈት የግራውን ፓነል ይጠቀሙ።';

  @override
  String get editorunVitrini => 'የአርታዒ ማሳያ';

  @override
  String get paylastiginBirSeyiBegendi => 'ያጋሩትን ነገር ወደውታል።';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz => 'ከዚህ ተጠቃሚ ጋር መገናኘት አይችሉም።';

  @override
  String get str0Coin => ']?? 0 ሳንቲም';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count ተጠቃሚዎች (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'ለእርዳታ ይደውሉ';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'አስማታዊ መንግስታት፣ ድራጎኖች እና አፈ ታሪክ ጉዞዎች';

  @override
  String get bolumBitirmeOrani => 'የመምሪያው ማጠናቀቂያ ደረጃ';

  @override
  String get yetersiz => 'በቂ ያልሆነ';

  @override
  String get alintiBegeni => 'ጥቅስ / መውደድ';

  @override
  String get sonAktiviteler => 'የቅርብ ጊዜ እንቅስቃሴዎች';

  @override
  String get codexOrijinal => 'ኮዴክስ ኦሪጅናል';

  @override
  String get ingiltere => 'እንግሊዝ';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'የተረጋገጠ የደራሲ ባጅ በማግኘት ታማኝነትዎን ያሳድጉ።';

  @override
  String get gunlukOkuma => 'ዕለታዊ ንባብ';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'ተጠቃሚዎችን ወደ መተግበሪያው ለመሳብ አሳታፊ ማሳወቂያዎችን በኢሞጂ ይላኩ።';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'አንባቢዎች ድምጽ በሚሰጡበት ክፍል መጨረሻ ላይ የሕዝብ አስተያየት ያክሉ።';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'የጽሁፍ ማውጣት ስህተት፡$e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'የውጤት ስህተት፡$e';
  }

  @override
  String get yasDagilimi => '🎂 የዕድሜ ስርጭት';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'የገቢ ጠቃሚ ምክር፡ የልወጣዎ መጠን $conversionRate.toStringAsFixed(1)% ላይ ነው! የሳንቲም ዋጋ በአንድ ክፍል፡ 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'የፕሪሚየም ሁኔታ ፍተሻ አልተሳካም፦ $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 የሥርዓተ-ፆታ ስርጭት';

  @override
  String get birKullanici1 => 'ተጠቃሚ';

  @override
  String get henuzBirMesajlasmaGecmisi => 'እስካሁን ምንም የመልእክት ታሪክ የለም።';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'የFCM አድማጭ ስህተት፡$e';
  }

  @override
  String get normalBolumUcreti => 'መደበኛ ክፍል ክፍያ';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'የታሪክ መግለጫ እስካሁን አልታከለም።';

  @override
  String get sesNetlestirme => 'የድምጽ ማብራሪያ';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'የሽፋን ምስል ምርጫ ስህተት፡$e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.ርዝመት ወደ ስብስብ አክል';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.የስጦታ.ስም ተልኳል!';
  }

  @override
  String get seviyeAtladin => 'ከፍ ከፍ አድርገዋል! 🎉';

  @override
  String get birGruptaHangiRolu => 'በቡድን ውስጥ ምን ሚና ይጫወታሉ?';

  @override
  String get finansMagaza => 'ፋይናንስ እና መደብር';

  @override
  String get sagUstMenudekiCekmece1 =>
      'ከላይ በቀኝ ሜኑ ውስጥ ካለው መሳቢያው ሜኑ የገጽታ መቀያየርን በመጠቀም በምሽት ሁነታ እና በቀን ሁነታ መካከል መቀያየር ይችላሉ።';

  @override
  String get enCokTakipciliYazarlar => 'በጣም የሚከተሏቸው ደራሲዎች';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.የ(አውድ)!.አንቀጽ $AppLocalizations! + 1 - $AppLocalizations.የ(አውድ)!.የድምፅ ማስታወሻዎች መለያ';
  }

  @override
  String get bolumunuHediyeEtti => 'የራሱን ድርሻ ሰጥቷል!';

  @override
  String get firtinaHerSeyiYok =>
      'አውሎ ነፋሱ ሁሉንም ነገር አጠፋ። እርስዎ አሁን የዚህ ደሴት ገዥ ነዎት ...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'ይህን ታላቅ በይነተገናኝ ታሪክ በኮዴክስ መተግበሪያ ውስጥ ያንብቡ፡ $storyTitle';
  }

  @override
  String get akisKayip => 'ፍሰት እና ኪሳራ';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'የአዝማሚያ የማምጣት ስህተት፡$e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'እስካሁን ምንም የህይወት ታሪክ አልታከለም።';

  @override
  String get coinprice => 'ሳንቲም ዋጋ';

  @override
  String get sonYildizGemisi => 'የመጨረሻው ስታርሺፕ';

  @override
  String get iyiBirBaslikVe =>
      'ጥሩ ርዕስ እና ማጠቃለያ አንባቢዎን 60% የበለጠ ይስባል። አጭር እና አሳታፊ ይጻፉ።';

  @override
  String get profileimg => 'መገለጫImg';

  @override
  String get ozgurluk => 'ነፃነት';

  @override
  String get cikarsanizKaydinizSilinecekEmin => 'ከወጡ፣ ምዝገባዎ ይሰረዛል። ኧረ';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'ልዩ ፕሪሚየም ባጅ በመገለጫዎ እና በአስተያየቶችዎ ላይ ይታያል።';

  @override
  String get isvicre => 'ስዊዘርላንድ';

  @override
  String bolumDocid(Object doc) {
    return 'ክፍል $doc.መታወቂያ';
  }

  @override
  String get enCokYorumlananlar => 'በጣም አስተያየት የተደረገበት';

  @override
  String get kizilGezegendeYasaminIlk => 'በቀይ ፕላኔት ላይ የህይወት የመጀመሪያ ደረጃዎች.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'የውይይት መፍጠር ስህተት፡$e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'ስለዚህ ክልል እስካሁን ምንም ዝርዝር ዘገባ ወይም ማብራሪያ የለም።';

  @override
  String get yukle => 'ስቀል';

  @override
  String get efsaneOlarakHatirlananBir => 'እንደ አፈ ታሪክ ከሚታወስ ጀግና ጋር';

  @override
  String get hataOlustu1 => 'ስህተት ተከስቷል፡-';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'የተዘጋጀውን አብነት በመጠቀም ከባዶ መጀመር ወይም ታሪክዎን በሰከንዶች ውስጥ ማዋቀር ይችላሉ።';

  @override
  String get girisYapKayitOl => 'ይግቡ / ይመዝገቡ';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'መልእክት በፊት ለፊት ደርሷል፡$message.ማሳወቂያ?. ርዕስ';
  }

  @override
  String get odayiYenidenAdlandir => 'ክፍልን እንደገና ይሰይሙ';

  @override
  String get onemliBilgilendirme => '⚠️ ጠቃሚ መረጃ';

  @override
  String get isimsizDugum => 'ርዕስ የሌለው መስቀለኛ መንገድ';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.በቀናት ~/ ከ30 ወራት በፊት';
  }

  @override
  String get hesapSifreniziGuvenliBir => 'የመለያዎን ይለፍ ቃል ደህንነቱ በተጠበቀ ሁኔታ ያዘምኑ።';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'እስካሁን ምንም የማንበብ ታሪክ የሎትም።\\nታሪክ ማንበብ ጀምር!';

  @override
  String bolumI11(Object i) {
    return 'ክፍል $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'አደገኛ የመተው ነጥብ';

  @override
  String get gizliGucSessizceHallederim => 'የተደበቀ ኃይል - በጸጥታ እይዘዋለሁ';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'ዓይንህን ስትከፍት እራስህን በማታውቀው ደሴት ላይ አገኘህ። ከፊትህ ሁለት መንገዶች አሉ ...';

  @override
  String hosGeldinUsername(String userName) {
    return 'እንኳን ደህና መጣህ $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'የጎግል መግቢያ ስህተት፡$e';
  }

  @override
  String get cikVeSil => 'ተው እና ሰርዝ';

  @override
  String get codexIkiAnaHikaye =>
      'ኮዴክስ ሁለት ዋና የታሪክ ቅርጸቶችን ያቀርባል፡\\n\\n• መደበኛ ታሪክ፡ ምዕራፎችን በባህላዊ የመጻሕፍት ስልት መጻፍ።';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium ወርሃዊ ምዝገባ የሚከተሉትን ያቀርባል፡\\n\\n• ከማስታወቂያ ነጻ ተሞክሮ\\n• በየወሩ 45 የኮዴክስ ሳንቲሞች\\n• ልዩ ፕሪሚየም ባጅ በመገለጫዎ እና አስተያየቶችዎ ላይ\\n\\nየደንበኝነት ምዝገባ በGoogle Play በኩል ነው የሚተዳደረው።';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X የተጠቃሚ ስም';

  @override
  String get bolumSayisi => 'የትዕይንት ክፍሎች ብዛት';

  @override
  String get kitaplikta => 'በቤተ-መጽሐፍት ውስጥ';

  @override
  String get okurunYapabilecegi2Farkli =>
      'አንባቢው ሊያደርጋቸው የሚችላቸውን 2 የተለያዩ ውሳኔዎችን ዘርዝር።';

  @override
  String get yazarOnaylariMaviTik => 'የደራሲ ማጽደቅ (ሰማያዊ ምልክት)';

  @override
  String get yayinlananHikaye => 'የታተመ ታሪክ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'መተግበሪያውን ለሚከፍቱ ተጠቃሚዎች ልዩ ማስታወቂያ ለማሳየት ከላይ ጠቅ ያድርጉ።';

  @override
  String get yayinlaniyor => 'በማተም ላይ...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price ሳንቲም/በወር';
  }

  @override
  String get farkliHesaplaGirisYap => 'በተለያዩ መለያ ይግቡ/ይውጡ';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'ይህ መልእክት በመድረኩ ላይ ላሉ ሁሉም ተጠቃሚዎች ያለምንም ልዩነት ይላካል። እባክዎ በጥንቃቄ ይጠቀሙ።';

  @override
  String get zamanDaraliyorGercegiBulabilecek => 'ጊዜው እያለቀ ነው። እውነቱን እናገኝ ይሆን?';

  @override
  String get yazarStudyosu1 => 'ጸሐፊ ስቱዲዮ';

  @override
  String get secki => 'ምርጫ';

  @override
  String get danismanPlanYaparim => 'አማካሪ - እቅዶችን እዘጋጃለሁ';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'በመጨረሻው የአጽናፈ ሰማይ ጫፍ ላይ ስቆም ወደ ኋላ መለስ ብዬ ለማየት የቀረ ነገር አልነበረም። ሹክሹክታ እና አንጸባራቂ ትውስታ ብቻ።';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'የድምጽ ማስታወሻ ሰቀላ ስህተት፡$e';
  }

  @override
  String get herTurluSoruVe => 'ለማንኛውም ጥያቄዎች እና ጥቆማዎች';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'ቀላል ዝናብ እና የሎፊ ሪትም በጸጥታ ክፍል ውስጥ ካሉ አንባቢዎች ጋር በማመሳሰል';

  @override
  String get profilCodex1 => '- መገለጫ - ኮዴክስ';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'የሙዚቃ መልሶ ማጫወት ስህተት፡$e';
  }

  @override
  String get tapTheCommentIcon =>
      'ስለ ምዕራፉ አስተያየት ለመጻፍ ከማንበቢያ ስክሪኑ ግርጌ ያለውን የአስተያየት አዶ ይንኩ። እንዲሁም በዚያ የተወሰነ ክፍል ላይ በቀጥታ የመስመር ላይ አስተያየት ለመተው አንቀጽ መምረጥ ትችላለህ።';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'ትላንትና $DateFormat.Hm().ቅርጸት(ቀን)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 የአይን እረፍት (ሰማያዊ ብርሃን ማጣሪያ)';

  @override
  String get podcastTarzi => 'ፖድካስት ቅጥ';

  @override
  String get tumHikayeler => 'ሁሉም ታሪኮች';

  @override
  String get baslangic => 'ጀምር';

  @override
  String get kararAnketiEkle => 'የውሳኔ ዳሰሳ ጨምር';

  @override
  String get buttonInTheBottom =>
      'አዲስ ታሪክ ለመፍጠር ከታች ባለው ምናሌ ውስጥ አዝራር. ርዕስ፣ የሽፋን ምስል፣ ምድብ፣ መለያዎች እና የቁምፊ መረጃ ያክሉ። ከዚያ መካከል ይምረጡ';

  @override
  String get dileGoreBildirimGonder => 'ማስታወቂያ በቋንቋ ላክ';

  @override
  String get anaSayfadaVeyaKesfet =>
      'በመነሻ ገጽ ላይ ወይም በአሰሳ ክፍል ላይ አንድ ታሪክን ጠቅ ያድርጉ። በታሪኩ ዝርዝር ገጽ ላይ';

  @override
  String get oGeceSokakLambalari2 =>
      'የመንገዱ መብራቶች በዚያ ምሽት ጠፍተው አያውቁም። ጨለማው ግን ከመቼውም ጊዜ በላይ የሰላ ነበር...';

  @override
  String get interaktif => 'በይነተገናኝ';

  @override
  String get codexYazari => 'ኮዴክስ ደራሲ';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'ተዛማጅ አገልግሎት፡ ማንሸራተቻዎችን ማንበብ ላይ ስህተት (ደንቦችን ይመልከቱ)፡$e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'ለዚህ ደራሲ በመመዝገብ፣ ልዩ ክፍሎችን፣ ከትዕይንት በስተጀርባ ያለውን ይዘት እና የደራሲ ማህበረሰብ ልዩ መብቶችን ያገኛሉ።';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.በሰዓታት በፊት';
  }

  @override
  String get comez => 'ጀማሪ';

  @override
  String get introduceTuCorreoPara =>
      'tu correo para recibir un enlace de restablecimiento ያስተዋውቁ።';

  @override
  String get dileGoreBildirim => 'ማስታወቂያ በቋንቋ';

  @override
  String get topluAlimdaBolumUcreti => 'ለጅምላ ግዢ የክፍል ክፍያ';

  @override
  String get fotograf => 'ፎቶ';

  @override
  String get donusumOrani => 'የልወጣ መጠን';

  @override
  String get kategoriSecin => 'ምድብ ይምረጡ';

  @override
  String get netGelirYazaraKalan => 'የተጣራ ገቢ (ለደራሲ የቀረው)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'የድምጽ ትረካ ባላቸው ምዕራፎች ውስጥ፣ ፕሪሚየም የድምጽ ማጫወቻ ይከፈታል። እንደ የካራኦኬ አይነት የጽሁፍ ክትትል፣አመጣጣኝ፣ዕልባት፣የፍጥነት መቆጣጠሪያ፣የእንቅልፍ ቆጣሪ እና ማውረዶች ያሉ ባህሪያትን ያቀርባል።';

  @override
  String get geceOkumalari => 'የምሽት ንባቦች';

  @override
  String get ahmetYilmaz => 'አህመት ይልማዝ';

  @override
  String get anExclusiveBadgeAppears => 'ልዩ ባጅ በመገለጫዎ እና በአስተያየቶችዎ ላይ ይታያል።';

  @override
  String get profileimageurl => 'መገለጫImageUrl';

  @override
  String get thisStoryIsFree =>
      'ይህ ታሪክ ነፃ ነው። ሳንቲሞችን ማግኘት ለመጀመር በቅንብሮች ውስጥ የዋጋ አማራጮችን ይቀይሩ።';

  @override
  String get kullaniciDuzeltildi => '] ተጠቃሚ ተስተካክሏል።';

  @override
  String get buradaHerSeyGorundugunden => 'እዚህ ሁሉም ነገር ከሚመስለው በጣም የተለየ ነው ...';

  @override
  String get genelBakis => 'አጠቃላይ እይታ';

  @override
  String countKisi(int count) {
    return '$count ሰዎች';
  }

  @override
  String hataE1(Object e) {
    return 'ስህተት፡$e';
  }

  @override
  String get secenekB => 'አማራጭ ለ';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?: አለ| ጠየቀ|ጮኸ|በሹክሹክታ|አለ)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX Coin';

  @override
  String get codexCoinsAreThe =>
      'ኮዴክስ ሳንቲሞች የውስጠ-መተግበሪያ ምናባዊ ምንዛሬ ናቸው። እነሱን ማግኘት የሚችሉት፡\\n\\n• በየቀኑ መግባት\\n• ታሪኮችን በማንበብ\\n• በመውጣት\\n• የስኬት ባጆችን በማግኘት\\n• በመሪ ሰሌዳው ላይ ከፍተኛ ደረጃ በመስጠት\\n\\nእንዲሁም በGoogle Play በኩል ሳንቲሞችን ከ Coin Store መግዛት ይችላሉ።';

  @override
  String get yonetDuzenle => 'ያቀናብሩ እና ያርትዑ';

  @override
  String get sonSoruSeninHikyen => 'የመጨረሻ ጥያቄ፡- ታሪክህ እንዴት ማለቅ አለበት?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'ቁልፉን በመጫን ማንበብ መጀመር ይችላሉ። በማንበቢያ ስክሪኑ ላይ የጽሑፍ መጠን፣ ቅርጸ-ቁምፊ፣ የመስመር ክፍተት እና የንባብ ጭብጥ (ብርሃን፣ ጨለማ፣ ሴፒያ፣ ወረቀት) መቀየር ይችላሉ።';

  @override
  String get tamamlandi1 => 'ተጠናቋል';

  @override
  String get takipciler => 'ተከታዮች';

  @override
  String get dugum => 'መስቀለኛ መንገድ';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'የራስዎን ታሪክ ለመፃፍ፣ ከማህበረሰቡ ጋር ለመወያየት እና ሌሎችንም ለመፃፍ ይቀላቀሉን።';

  @override
  String get premiumEserinizBulunmuyor => 'ፕሪሚየም ስራ የለዎትም።';

  @override
  String get huzun => '#ሀዘን';

  @override
  String get buyukSavaslarVeZaferler => 'ታላላቅ ጦርነቶች እና ድሎች';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ዲያግኖስቲክስ] ፕሮፋይልCheckWrapper -> የተሟላ የመገለጫ ማያ ገጽ በመመለስ ላይ';

  @override
  String get takipEt => 'ተከተሉ';

  @override
  String get noPremiumStoriesYet => 'ገና ምንም ፕሪሚየም ታሪኮች የሉም';

  @override
  String get turkceTr => 'ቱርክኛ (TR)';

  @override
  String get islemler => 'ግብይቶች';

  @override
  String get dengeliOkuma => 'ሚዛናዊ ንባብ';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor => 'ያለፈው ጥላ ይከተለናል...';

  @override
  String get ortKalmaSuresi => 'አማካኝ የመቆያ ርዝመት';

  @override
  String get kufur1 => 'መሳደብ1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'ክፍል፡ $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'ይህንን ደራሲ በመደገፍ የተሻሉ ታሪኮችን እንዲያዘጋጅ እና አዲስ አለም እንዲፈጥር እርዱት! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle => 'የእርስዎን ከታተመ ታሪክዎ ጋር ያገናኙት።';

  @override
  String get aktifKullanicilarGorecek => 'ንቁ (ተጠቃሚዎች ያያሉ)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders በዚህ ክፍል ውስጥ ይነበባል';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - ያግኙ - ኮዴክስ';
  }

  @override
  String get butonunaTiklayin => 'አዝራሩን ጠቅ ያድርጉ።';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'የምነግርህ ትልቅ ሚስጥር አለኝ... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.የአንባቢ ብዛት ሰዎች በአሁኑ ጊዜ ከእርስዎ ጋር ይህን ታሪክ እያነበቡ ነው።';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - ውይይቶች - ኮዴክስ';
  }

  @override
  String get channelNameOnProfile => 'የሰርጥ ስም በመገለጫ ላይ';

  @override
  String initialMessageHatasiE(Object e) {
    return 'የመጀመርያ መልእክት ስህተት፡$e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'የቀኑ ንቁ የንባብ ሰዓቶች';

  @override
  String get profilimCodex => 'የእኔ መገለጫ - ኮዴክስ';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'ጠቅ በማድረግ ያነበብካቸውን ታሪኮች፣ ያቆምከውን የመጨረሻ ክፍል እና የንባብ ጊዜህን ማየት ትችላለህ።';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ዲያግኖስቲክስ] ፕሮፋይልCheckWrapper -> ዋና ማያ ገጽን በመመለስ ላይ!';

  @override
  String get bunuOkuyanlarSunuDa => 'ይህን የሚያነቡ ሰዎች ይህን ያንብቡ';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'ተጠቃሚዎች አፕሊኬሽኑን ወይም ድህረ ገጹን ሲከፍቱ የሚታዩትን ማስታወቂያዎች፣ የቆይታ ጊዜያቸውን እና የእይታ/የጠቅታ ዋጋ እዚህ ያስተዳድሩ።';

  @override
  String get banaGercektenGuveniyorMusun => 'በእውነት ታምነኛለህ?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'ወረቀት';

  @override
  String get chaptersWithAudioNarration =>
      'የድምጽ ትረካ ያላቸው ምዕራፎች የካራኦኬ አይነት የጽሑፍ ክትትል፣ አመጣጣኝ፣ ዕልባት፣ የፍጥነት መቆጣጠሪያ፣ የእንቅልፍ ጊዜ ቆጣሪ እና የማውረድ አማራጮችን የሚያሳይ ፕሪሚየም ኦዲዮ ማጫወቻን ይከፍታሉ።';

  @override
  String get isimsizEser => 'ርዕስ አልባ ሥራ';

  @override
  String get henuzHikayeBulunamadi => 'እስካሁን ምንም ታሪኮች አልተገኙም።';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - አስስ - ኮዴክስ';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'አይኖችዎን ሲጨፍኑ የሚሰሙት ድምጽ ያለፈው ጸጥ ያለ ጩኸት ነው።';

  @override
  String get kullaniciYok => 'ተጠቃሚዎች የሉም!';

  @override
  String get str1824Yas => '18 - 24 ዓመታት';

  @override
  String get yorumOrani => 'የአስተያየት ደረጃ';

  @override
  String get isimsizKitap => 'ርዕስ የሌለው መጽሐፍ';

  @override
  String get muzikJustaudioIleBaslatildi => 'ሙዚቃ በድምጽ_ብቻ ጀመረ።';

  @override
  String get terkNoktasi => '🔴 የመተው ነጥብ';

  @override
  String get italya => 'ጣሊያን';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount ሳንቲሞች';
  }

  @override
  String get sistemYapilandirma => 'ስርዓት እና ውቅረት';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.ከደቂቃዎች በፊት';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'በትርፍ ጊዜዎ ምን ያደርጋሉ?';

  @override
  String get ara => 'ፈልግ...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.ሰዓታት በፊት';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned ሳንቲሞች';
  }

  @override
  String get acilisPopupDuyurulari => 'ብቅ-ባይ ማስታወቂያዎችን በመክፈት ላይ';

  @override
  String get zorBirKararVermek => 'ከባድ ውሳኔ ማድረግ አለብዎት. ምን ታደርጋለህ?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] እርስዎ ያጋሩትን ነገር ወድደዋል።';

  @override
  String get profilepicurl => 'መገለጫPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'በቤተ መንግስት ውስጥ ሚስጥራዊውን በር ይክፈት።';

  @override
  String get sistemMesaji => 'የስርዓት መልእክት';

  @override
  String get codex => 'ኮዴክስ ✨';

  @override
  String get hedefDil => 'የዒላማ ቋንቋ';

  @override
  String get ozet => 'ማጠቃለያ';

  @override
  String get satislar => 'ሽያጭ';

  @override
  String get odemeler => 'ክፍያዎች';

  @override
  String get magaza => 'ማከማቻ';

  @override
  String get belirtmekIstemiyorum => 'ላለመናገር እመርጣለሁ።';

  @override
  String get sohbetEt => 'ተወያይ';

  @override
  String get begeni => 'እንደ';

  @override
  String get yeniYanit => 'አዲስ ምላሽ';

  @override
  String get konumIzniReddedildi => 'የአካባቢ ፈቃድ ተከልክሏል።';

  @override
  String get harikaBirHikayeYaz => 'ታላቅ ታሪክ ጻፍ!';

  @override
  String get paylas => 'አጋራ';

  @override
  String get yolunSonuBelirsiz => 'የመንገዱ መጨረሻ እርግጠኛ አይደለም…';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar => 'ገቢ, ግዢ እና ኃላፊነቶች';

  @override
  String get codexWrapped1 => 'ኮዴክስ ተጠቅልሎ';

  @override
  String get memberAddedSuccessfully => 'አባል በተሳካ ሁኔታ ታክሏል!';

  @override
  String get addMember => 'አባል ጨምር';

  @override
  String get searchByUsername => 'በተጠቃሚ ስም ፈልግ...';

  @override
  String get shareChannel => 'ቻናል አጋራ';

  @override
  String get addMembers1 => 'አባላትን ያክሉ';

  @override
  String get editChannel1 => 'ቻናል አርትዕ';

  @override
  String get deleteChannel => 'ቻናል ሰርዝ';

  @override
  String get thisActionCannotBeUndone => 'ይህ እርምጃ ሊቀለበስ አይችልም።';

  @override
  String get deleteChannel1 => 'ሰርጥ ይሰረዝ?';

  @override
  String get leaveChannel => 'ከሰርጥ ይውጡ';

  @override
  String get youWillNoLongerReceiveMessages => 'ከአሁን በኋላ መልዕክቶች አይደርሱዎትም።';

  @override
  String get leaveChannel1 => 'ከሰርጡ ይውጡ?';

  @override
  String get inviteOthersToJoin => 'ሌሎች እንዲቀላቀሉ ጋብዝ';

  @override
  String get channelId => 'የሰርጥ መታወቂያ';

  @override
  String get channelIdCopiedToClipboard => 'የሰርጥ መታወቂያ ወደ ቅንጥብ ሰሌዳ ተቀድቷል።';

  @override
  String get channelOwner => 'የቻናል ባለቤት';

  @override
  String get roomManagement => 'የክፍል አስተዳደር';

  @override
  String get changePassword1 => 'የይለፍ ቃል ቀይር';

  @override
  String get detayPaneli => 'ዝርዝር ፓነል';

  @override
  String get dilLanguage => 'ቋንቋ';

  @override
  String get hedefDil1 => 'ሄዴፍ ዲል፡';

  @override
  String get sistemiOnar => 'የጥገና ሥርዓት';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'አንባቢዎችን ለመሳብ አስደናቂ ዓረፍተ ነገር ይጻፉ ወይም ይጠቅሱ።';

  @override
  String get kisaBirAltNotVeyaBaglam => 'አጭር የትርጉም ጽሑፍ ወይም አውድ ማከል ይችላሉ።';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'ብጁ የጀርባ ፎቶ ይስቀሉ ወይም የቀለም ቅልመትን ያብጁ።';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'ለታሪክዎ አስደናቂ ስም ይስጡት።';

  @override
  String get buHikayeninTelifHaklariBanaAittir => 'የዚህ ታሪክ የቅጂ መብት ባለቤት ነኝ።';

  @override
  String get buHikayeYetiskinIcerikBarindirir => 'ይህ ታሪክ የአዋቂዎችን ይዘት ይዟል።';

  @override
  String get codexOriginals1 => 'ኮዴክስ ኦሪጅናል';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'አብዛኛው በማህበረሰቡ የተነበበ እና የተወያየበት ታሪኮች';

  @override
  String get enCokOkunan10Hikaye => 'በጣም የተነበቡ 10 ምርጥ ታሪኮች';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'አስማት፣ ጀብዱ፣ ትምህርት ቤት እና አስማጭ ዩኒቨርስ';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'ከፍተኛ ደረጃ የተሰጣቸው የተደበቁ እንቁዎች ለማግኘት በመጠባበቅ ላይ';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'የመለያዎን ደህንነት እና የተጠቃሚ ምርጫዎችን ያስተዳድሩ።';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'ከስራዎችዎ ያግኙ፣ የደራሲዎን ሁኔታ ያሻሽሉ እና ክስተቶችን ይቀላቀሉ።';

  @override
  String get toplulukEtkinlikler => 'ማህበረሰብ እና ክስተቶች';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'የመሣሪያ ስርዓት ህጎች፣ የአጠቃቀም ውል እና የግላዊነት ፖሊሲዎች።';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'የመዳረሻ ስርዓት አስተዳደር፣ ልከኝነት፣ ፋይናንስ እና የማሳያ መሳሪያዎች።';

  @override
  String get kutuphane => 'ቤተ መፃህፍት';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'ልብ ወለድ ወይም ታሪክ ልቦለድ ይፍጠሩ';

  @override
  String get bolumHediyesi => '🎁ብሎም ሕዲየሲ!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'ይህ ቻናል ለውስጠ-መተግበሪያ ማንቂያዎች ነው።';

  @override
  String get codexPremium1 => 'ኮዴክስ ፕሪሚየም';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'በመሳሪያ ቋንቋ ላይ በመመስረት የኢሞጂ ማሳወቂያዎችን ይልካል።';

  @override
  String get addPeopleToRoom => 'ሰዎችን ወደ ክፍል ያክሉ';

  @override
  String get searchMembers1 => 'አባላትን ይፈልጉ';

  @override
  String get noAccessibleMembersFound => 'ምንም ተደራሽ አባላት አልተገኙም።';

  @override
  String get roomName => 'የክፍል ስም';

  @override
  String get categoryName => 'የምድብ ስም';

  @override
  String get voiceRoomFree => 'የድምጽ ክፍል (ነጻ)';

  @override
  String get imageUrlOptional => 'የምስል URL (አማራጭ)';

  @override
  String get perdePitch => 'ጫጫታ';

  @override
  String get syncStats => 'የማመሳሰል ስታትስቲክስ';

  @override
  String get shareToChannel => 'ወደ ቻናል አጋራ';

  @override
  String commentCountYorum(int count) {
    return '$count አስተያየቶች';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories ታሪኮች • $stories ተከታዮች';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle - በኮዴክስ የተፈጠረ';
  }

  @override
  String priceCoinAy(String price) {
    return '$price ሳንቲሞች በወር';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes ደቂቃ';
  }

  @override
  String wordCountKelime(int count) {
    return '$count ቃላት';
  }

  @override
  String durumStatus(String status) {
    return 'ሁኔታ፡ $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'አርማ መጠን፡${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'ቀን፡ $date';
  }

  @override
  String get etiketYazipEnterBasin => 'መለያ ይተይቡ እና አስገባን ይጫኑ';

  @override
  String get karakterAdiYazipEnterBasin => 'የቁምፊ ስም ያስገቡ እና አስገባን ይጫኑ';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'ልዩ ተከታታይ በኮዴክስ ላይ ብቻ ማንበብ ይችላሉ።';

  @override
  String codexWrappedYear(String year) {
    return 'ኮዴክስ ተጠቅልሎ $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 ኮዴክስ ተጠቅልሎ $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle - $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'ምልክት ማድረጊያ $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'እኔ $name ነኝ! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ የተስተካከለ ስርዓት፡ $result';
  }

  @override
  String get varsayilan => 'ነባሪ';

  @override
  String get ornBolum4tenDiyalog => 'ለምሳሌ፡- የማይረሳ ውይይት ከምዕራፍ 4...';

  @override
  String get profilFotografiSubtitle =>
      'በእርስዎ ታሪኮች እና አስተያየቶች ውስጥ የሚታይ ክብ አምሳያ።';

  @override
  String get kapakFotografiSubtitle =>
      'በመገለጫዎ አናት ላይ ለመታየት ሰፊ እይታ። የሚመከር፡ 1500x500 ፒክስል';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ምዕራፍ \"$senderName\" ሰጥተውዎታል!';
  }

  @override
  String get birOkur => 'አንባቢ';

  @override
  String get codysStudyo => 'ኮዲ ስቱዲዮ';

  @override
  String get yeniCodysTeaserOlustur => 'አዲስ የኮዲ ቲሴር ይፍጠሩ';

  @override
  String get codysYayinla => 'ኮዲዎችን ያትሙ';

  @override
  String get codysTeaseriniKesfetteYayinla => 'በ Explore ላይ የኮዲ ቲሰርን ያትሙ';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. የታሪክ ግንኙነት (አማራጭ)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'የCody\'s teaser ከታተሙ ታሪኮችዎ ከአንዱ ጋር ያገናኙት።';

  @override
  String get alintiTeaserMetni => '2. ጥቅስ እና አስተማሪ ጽሑፍ';

  @override
  String get yazarNotuAciklama => '3. የደራሲ ማስታወሻ / መግለጫ (አማራጭ)';

  @override
  String get gorselDegradeTasarimi => '4. የእይታ እና የግራዲየንት ንድፍ';

  @override
  String get bagimsizCodys => 'ገለልተኛ ኮዲዎች';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'ምንም የታተሙ ታሪኮች የሉዎትም። እንዲሁም ኮዲዎችን በግል ማተም ይችላሉ።';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz => 'ኮዲ ለማጋራት መግባት አለብህ።';

  @override
  String get codysBasariylaYayinlandi => 'ኮዲ በተሳካ ሁኔታ ታትሟል! 🎉';

  @override
  String get codysOlusturCodex => 'ኮዲ - ኮዴክስ ይፍጠሩ';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'እርግጠኛ ነህ መስቀለኛ መንገድ \"$title\" መሰረዝ ትፈልጋለህ?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" ተሰርዟል።';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'ይህን አስደናቂ በይነተገናኝ ታሪክ በኮዴክስ መተግበሪያ ላይ ያንብቡ፡$storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'አንባቢዎችን ለመማረክ አጭር መግለጫ ጻፍ። ይህ ለታሪክዎ ማሳያ ጽሑፍ ነው...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'የይለፍ ቃል መፍጠር አልተቻለም፡$error';
  }

  @override
  String get buradanBaslaUst => '1. እዚህ ጀምር';

  @override
  String get hikayeSonuUst => 'ታሪክ መጨረሻ';

  @override
  String get kararNoktasiUst => 'የውሳኔ ነጥብ';

  @override
  String get son => 'መጨረሻ';

  @override
  String get eksik => 'የጠፋ';

  @override
  String get baslikZorunlu => 'ርዕስ *';

  @override
  String get kategoriZorunlu => 'ምድብ *';

  @override
  String get dilZorunlu => 'ቋንቋ *';

  @override
  String get hedefKitle => 'ዒላማ ታዳሚዎች';

  @override
  String get kapakResmiUst => 'የሽፋን ምስል';

  @override
  String get orijinal => 'ኦሪጅናል';

  @override
  String get isimsizHikaye => 'ርዕስ የሌለው ታሪክ';

  @override
  String get azOnce => 'ልክ አሁን';

  @override
  String get begen => 'እንደ';

  @override
  String get yorum => 'አስተያየት';

  @override
  String get hediye => 'ስጦታ';

  @override
  String get geri => 'ተመለስ';

  @override
  String get yetiskin => 'ጎልማሳ';

  @override
  String get karakterler => 'ገጸ-ባህሪያት';

  @override
  String get evet => 'አዎ';

  @override
  String get hayir => 'አይ';

  @override
  String get genel => 'አጠቃላይ';

  @override
  String get detaylar => 'ዝርዝሮች';

  @override
  String get ayarlar => 'ቅንብሮች';

  @override
  String get yeniHikayeOlustur => 'አዲስ ታሪክ ፍጠር';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin => 'የታሪክዎን መሰረታዊ መረጃ ይግለጹ';

  @override
  String get anonim => 'ስም የለሽ';

  @override
  String get bolumlerUpper => 'ምዕራፎች';

  @override
  String get yazarUpper => 'ደራሲ';

  @override
  String get yorumlarUpper => 'አስተያየቶች';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'በይነተገናኝ';

  @override
  String get goruntulenmeStat => 'እይታዎች';

  @override
  String get begeniStat => 'መውደዶች';

  @override
  String get yorumStat => 'አስተያየቶች';

  @override
  String get kelimeStat => 'ቃላት';

  @override
  String get okumaStat => 'የንባብ ጊዜ';

  @override
  String get yayinTarihiLabel => 'የታተመበት ቀን';

  @override
  String get durumLabel => 'ሁኔታ';

  @override
  String get dilLabel => 'ቋንቋ';

  @override
  String get telifLabel => 'የቅጂ መብት';

  @override
  String get hedefKitleLabel => 'የዒላማ ታዳሚዎች';

  @override
  String get kelimeSuffix => 'ቃላት';

  @override
  String get dakikaSuffix => 'ደቂቃ';

  @override
  String get saatSuffix => 'ሸ';

  @override
  String bolumParam(Object number) {
    return 'ምዕራፍ $number';
  }

  @override
  String get badgeOriginal => 'ኦሪጅናል';

  @override
  String get readsCountSuffix => 'ያነባል።';

  @override
  String get likesCountSuffix => 'መውደዶች';

  @override
  String get collectionNightReadsTitle => 'የምሽት ንባብ';

  @override
  String get collectionNightReadsSubtitle =>
      'ከመተኛቱ በፊት መሳጭ ሚስጥራዊ እና አስደሳች ታሪኮች';

  @override
  String get collectionEpicWorldsTitle => 'ኢፒክ ዓለማት';

  @override
  String get collectionEpicWorldsSubtitle =>
      'አስማታዊ መንግስታት፣ ድራጎኖች እና አፈ ታሪክ ጉዞዎች';

  @override
  String get collectionHeartbeatTitle => 'የልብ ምት';

  @override
  String get collectionHeartbeatSubtitle =>
      'ስሜት ቀስቃሽ የፍቅር ግንኙነቶች፣ የማይረሱ ግጥሚያዎች እና ኃይለኛ ስሜቶች';

  @override
  String get tagTrailers => '🎬 የፊልም ማስታወቂያዎች';

  @override
  String get tagAudio => '🎙️ ኦዲዮ';

  @override
  String get tagNewDiscoveries => '✨ አዳዲስ ግኝቶች';

  @override
  String get startCodysFeed => 'የኮዲ ምግብን ይጀምሩ';

  @override
  String get firstChapter => 'ምዕራፍ 1';

  @override
  String get untitledBook => 'ርዕስ የሌለው መጽሐፍ';

  @override
  String get tagGlobal => 'ዓለም አቀፍ';

  @override
  String get enYeni => 'አዲሱ';

  @override
  String get sonuc => 'ውጤቶች';

  @override
  String get aboutUs => 'ስለ እኛ';

  @override
  String get rules => 'የማህበረሰብ ህጎች';

  @override
  String get contact => 'ያነጋግሩ እና ድጋፍ';

  @override
  String get legalNotice => 'የህግ ማስታወቂያ';

  @override
  String get aboutUsTitle => 'ስለ ኮዴክስ';

  @override
  String get aboutUsContent =>
      'እንኳን ወደ ኮዴክስ በደህና መጡ - የዲጂታል ታሪክ አተረጓጎም የወደፊት\n\n1. እኛ ማን ነን\nኮዴክስ ለአለም አቀፍ አንባቢዎች እና ደራሲያን የተነደፈ የቀጣይ ትውልድ በይነተገናኝ ታሪክ ንባብ እና የፈጠራ ጽሑፍ መድረክ ነው። መሳጭ ምስላዊ ንድፍን፣ በቅርንጫፍ ላይ የተመሰረተ የትረካ ምርጫ መካኒኮችን፣ የማህበረሰብ ውይይቶችን እና የፈጣሪን ገቢ መፍጠርን በድር፣ iOS እና አንድሮይድ ላይ ወደሚገኝ እንከን የለሽ የመድረክ-መድረክ ልምድ እንቀላቅላለን።\n\n2. በይነተገናኝ የማንበብ ልምድ\n- የአንባቢ ምርጫዎች፡ የታሪኩን መስመር በቁልፍ መገናኛ ነጥቦች ላይ ይቅረጹ እና አማራጭ ፍጻሜዎችን ያስሱ።\n- ኮዲ አጫጭር ጥቅሶች፡ በብጁ የግራዲየንት ካርዶች የተሰሩ ማራኪ የታሪክ አፍታዎችን፣ ጥቅሶችን እና አስተማሪዎችን ያግኙ።\n- ኦዲዮ እና ትረካ፡ ታሪኮችን ከበለጸገ ትረካ ኦዲዮ እና አስማጭ የድምፅ መልሶ ማጫወት ያዳምጡ።\n- የቀጥታ ውይይቶች እና የመስመር ላይ አስተያየቶች፡ በምዕራፍ አንቀጾች ውስጥ ከአንባቢዎች ጋር ይገናኙ።\n\n3. ለጸሐፊዎች እና ለፈጣሪዎች\n- የፈጣሪ ገቢ መፍጠር፡ ከታሪኮችዎ በፕሪሚየም ምእራፍ መቆለፊያዎች፣ የአንባቢ ምክሮች እና ልዩ የደራሲ ምዝገባዎች ገቢ ያግኙ።\n- ፈጣሪ ስቱዲዮ፡ ታሪኮችን ረቂቅ፣ የገጸ-ባህሪያትን ያቀናብሩ፣ የቅርንጫፍ ኖዶችን ያዘጋጁ፣ ትንታኔዎችን ይከታተሉ እና የምዕራፍ መክፈቻ ዋጋን ያብጁ።\n- የተረጋገጠ የደራሲ ባጆች፡ ስም ይገንቡ፣ በመታየት ላይ ባሉ የማስታወቂያ ሰሌዳዎች ላይ መገኘትን ያግኙ እና ገቢን በቀጥታ ወደ ባንክ ሂሳብዎ ያወጡት።\n\n4. ዓለም አቀፍ ተደራሽነት\nኮዴክስ በ60 አለምአቀፍ ቋንቋዎች በቅጽበት ትርጉም እና ምላሽ ሰጪ የድር ዲዛይን፣ ተረት ሰሪዎችን እና አንባቢዎችን በሁሉም አህጉር በማጎልበት የተተረጎመ ነው።\n\nተልእኮ፡- እያንዳንዱን ድምጽ ታሪካቸውን እንዲናገሩ እና ለአንባቢዎች ወሰን የለሽ አስማጭ ዓለማትን ለማቅረብ ኃይል መስጠት።';

  @override
  String get communityRulesTitle => 'የማህበረሰብ መመሪያዎች እና የይዘት ህጎች';

  @override
  String get communityRulesContent =>
      'የኮዴክስ ማህበረሰብ መመሪያዎች እና የይዘት ፖሊሲዎች\nመጨረሻ የዘመነው፡ 2026\n\n1. አክብሮት እና ደህንነት\nኮዴክስ ለፈጠራ አገላለጽ እንግዳ ተቀባይ ማህበረሰብ ነው። ለሚከተሉት ዜሮ ትዕግስት እንጠብቃለን፡-\n- ዘርን፣ ጎሳን፣ ሃይማኖትን፣ አካል ጉዳተኝነትን፣ ጾታን ወይም የፆታ ዝንባሌን ያነጣጠረ ትንኮሳ፣ ማስፈራራት፣ ዛቻ ወይም የጥላቻ ንግግር።\n- Doxxing፣ የግል የግል ዝርዝሮችን መጋራት ወይም ሌሎች ግለሰቦችን ወይም ፈጣሪዎችን ማስመሰል።\n\n2. አእምሯዊ ንብረት እና ኦሪጅናል ሥራ\n- በኮዴክስ ላይ ለሚታተሙ ኦሪጅናል ታሪኮች 100% የአእምሯዊ ንብረት መብቶችዎን ያቆያሉ።\n- ያለግልጽ ፍቃድ ማጭበርበር፣ መቅዳት፣ መተርጎም ወይም የቅጂ መብት የተጠበቁ ስራዎችን መስቀል በጥብቅ የተከለከለ ነው።\n- የቅጂ መብት ጥሰትን መድገም የቋሚ መለያ መታገድ እና የይዘት መወገድን ያስከትላል።\n\n3. የበሰለ እና ስሜታዊ ይዘት\n- የጎለመሱ ጭብጦች (ጥቃት፣ ግልጽ የፍቅር ስሜት፣ ስነ ልቦናዊ ስሜት ቀስቃሽ ታሪኮች) የያዙ ታሪኮች በሚታተሙበት ጊዜ 18+ የበሰሉ መለያዎች በትክክል መለያ ሊደረግላቸው ይገባል።\n- ያልተሰየመ ግልጽ ይዘት ወይም ለአካለ መጠን ያልደረሱ ልጆችን የሚጎዳ ይዘት ወዲያውኑ ይሰረዛል።\n\n4. ፍትሃዊ አጠቃቀም እና የማህበረሰብ ምግባር\n- የአስተያየት ክፍሎችን፣ የውይይት ሰሌዳዎችን ወይም የንባብ ዝርዝሮችን ከማስተዋወቂያ አገናኞች ወይም ተዛማጅነት ከሌለው ይዘት ጋር አይፈለጌ መልዕክት አታድርጉ።\n- የንባብ መለኪያዎችን፣ ሰው ሰራሽ ድምጽን ከፍ ማድረግ ወይም መለያዎችን ማስፈንጠር በጥብቅ የተከለከለ ነው።';

  @override
  String get contactUsTitle => 'የእውቂያ እና የእገዛ ማዕከል';

  @override
  String get contactUsContent =>
      'እርዳታ ይፈልጋሉ ወይም ጥያቄዎች አሉዎት? እኛ ለእርስዎ እዚህ ነን\n\n1. ኦፊሴላዊ የድጋፍ ኢሜይል\nለቴክኒካል ድጋፍ፣ የመለያ ጥያቄዎች፣ የክፍያ/የኪስ ቦርሳ ጥያቄዎች፣ ወይም አጠቃላይ አስተያየት፡-\n- ኢሜል፡ hello@codexstories.com\n- የተለመደ የምላሽ ጊዜ፡ በ24-48 የስራ ሰዓታት ውስጥ።\n\n2. ደራሲ እና የማረጋገጫ ድጋፍ\nለተረጋገጠ የባጅ ሁኔታ፣ የደንበኝነት ምዝገባ ገቢ ሽርክና ወይም የውል መጠይቆች የሚያመለክቱ ጸሃፊ ከሆኑ፡-\n- የርዕሰ ጉዳይ መስመር ቅድመ ቅጥያ፡ [የደራሲ ድጋፍ] ወይም [የማረጋገጫ ጥያቄ]\n- ወደ hello@codexstories.com ላክ\n\n3. የቅጂ መብት እና ዲኤምሲኤ ማውረድ ማሳወቂያዎች\nበኮዴክስ ላይ ያለ ይዘት የቅጂ መብትዎን ይጥሳል ብለው ካመኑ እባክዎን ያቅርቡ፡\n- የቅጂ መብት ያለው ሥራን መለየት.\n- ዩአርኤል/ የጥሰቱ ቁሳቁስ አገናኝ።\n- የባለቤትነት ማረጋገጫ እና የእውቂያ መረጃ.\n- ወደ hello@codexstories.com ከርዕሰ ጉዳይ ጋር ይላኩ [DMCA ማስታወቂያ]።\n\n4. ማህበራዊ እና ማህበረሰብ\nለመድረክ ማሻሻያ፣ የውድድር መፃፍ እና የማንበብ ተግዳሮቶችን ለማግኘት ኦፊሴላዊ ቻናሎቻችንን ይከተሉ።';

  @override
  String get legalDisclosureFullContent =>
      'ህጋዊ መረጃ፣ የገቢ መፍጠር ፖሊሲ እና የክህደት ቃል\nመጨረሻ የዘመነው፡ 2026\n\n1. ዲጂታል ሳንቲም ኢኮኖሚ\n- በኮዴክስ ውስጥ የተገዙ ሳንቲሞች ፕሪሚየም ምዕራፎችን፣ ጠቃሚ ምክሮችን ለመክፈት እና ልዩ ይዘትን ለመድረስ ብቻ የሚያገለግሉ የውስጠ-መተግበሪያ ዕቃዎች ናቸው።\n- ምናባዊ ሳንቲሞች ምንም አይነት የገንዘብ መጠን አይይዙም እና ገንዘብ መመለስ ወይም ከመድረክ ውጭ ማስተላለፍ አይችሉም።\n\n2. የጸሐፊ ገቢ እና ማስወጣት\n- በተቆለፉ ምዕራፎች፣ የደንበኝነት ተመዝጋቢ ማለፊያዎች እና ጠቃሚ ምክሮች ሳንቲሞችን የሚያገኙ የተረጋገጡ ጸሃፊዎች የ fiat ክፍያዎችን በጸሐፊ Wallet በኩል መጠየቅ ይችላሉ።\n- የክፍያ ጥያቄዎች ዝቅተኛ የመልቀቂያ ገደቦች ፣ መደበኛ ሂደት ማረጋገጫ እና የክልል የታክስ ህጎች ተገዢ ናቸው።\n\n3. የፕላትፎርም ክፍያ እና የስራ ማስኬጃ ወጪዎች\n- ኮዴክስ የአገልጋይ መሠረተ ልማትን፣ የደመና መረጃ ማከማቻን፣ የክፍያ ፕሮሰሰር ኮሚሽኖችን እና ተከታታይ የባህሪ ጥገናን ለመሸፈን መደበኛ የመድረክ ክፍያን ይይዛል።\n\n4. ተጠያቂነትን ማስተባበያ\n- ሁሉም በተጠቃሚ የመነጩ ታሪኮች፣ አስተያየቶች እና ውይይቶች የየራሳቸውን ደራሲያን እይታዎች ብቻ ይወክላሉ።\n- ኮዴክስ አገልግሎቱ ያልተቋረጠ ወይም ከስህተት የጸዳ እንዲሆን ዋስትና አይሰጥም ነገር ግን ከፍተኛ አስተማማኝነት እና የውሂብ ታማኝነት ለማግኘት ይጥራል።';

  @override
  String get webGuestBannerText => 'በኮዴክስ ላይ ታሪኮችን እና ምዕራፎችን ለማንበብ እባክዎ ይግቡ።';

  @override
  String get storyPricingSettings => 'የታሪክ ዋጋ ቅንብሮች';

  @override
  String get manageStory => 'አስተዳድር';

  @override
  String get notificationsSeoDesc => 'የኮዴክስ ማሳወቂያዎች እና የግብረመልስ ማዕከል።';

  @override
  String get notificationsSubtitle =>
      'በእርስዎ ታሪኮች፣ የንባብ መስተጋብር እና የማህበረሰብ ማስታወቂያዎች ላይ ያለ እንቅስቃሴ';

  @override
  String get markAllReadSuccess => 'ሁሉም ማሳወቂያዎች እንደተነበቡ ምልክት ተደርጎባቸዋል።';

  @override
  String get supportAndFeedback => 'ድጋፍ እና ግብረመልስ';

  @override
  String get noNotificationsYet => 'እስካሁን ምንም ማሳወቂያዎች የሉም።';

  @override
  String get contactCodexTeam => 'የኮዴክስ ቡድንን ያነጋግሩ';

  @override
  String get contactCodexTeamDesc =>
      'የእርስዎን ግብረመልስ፣ የባህሪ ሃሳቦችን ወይም ቴክኒካዊ ጉዳዮችን ከእኛ ጋር ያጋሩ።';

  @override
  String get feedbackSentSuccess => 'ግብረ መልስዎ በተሳካ ሁኔታ ተልኳል። አመሰግናለሁ!';

  @override
  String get loginToViewNotifications => 'ማሳወቂያዎችዎን ለማየት ይግቡ';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard፡ ከፍተኛ ደረጃ ያላቸው ጸሃፊዎች፣ በመታየት ላይ ያሉ ስራዎች እና በጣም ንቁ አንባቢዎች።';

  @override
  String get leaderboardSubtitle =>
      'ከፍተኛ ደረጃ ያላቸው ጸሃፊዎች፣ በመታየት ላይ ያሉ ስራዎች እና በኮዴክስ ላይ በጣም ንቁ አንባቢዎች';

  @override
  String get metricReads => 'ያነባል።';

  @override
  String get liste => 'ዝርዝር';

  @override
  String get alinti => 'ጥቅስ';

  @override
  String get kategorilerVeKanallar => 'ምድቦች እና ቻናሎች';

  @override
  String get tartismaBaslatAciklama =>
      'ሃሳብዎን ከማህበረሰቡ ጋር ያካፍሉ፣ጥያቄዎችን ይጠይቁ ወይም ንድፈ ሃሳቦችን ይወያዩ።';

  @override
  String get reklamKoduHtmlScript => 'የማስታወቂያ ኮድ (ኤችቲኤምኤል / ስክሪፕት / ጉግል አድሴንስ)';

  @override
  String get yayinlaKisaYol => 'በፍጥነት ለማተም';

  @override
  String get gundemdekiKonular => 'በመታየት ላይ ያሉ ርዕሶች';

  @override
  String get ilkTartismayiSenBaslat =>
      'እስካሁን ምንም ርዕሰ ጉዳዮች እዚህ አልተከፈቱም። ውይይት ለመጀመር የመጀመሪያው ይሁኑ!';

  @override
  String get etiketEkleHint => 'መለያዎችን አክል (ለምሳሌ #ምናባዊ፣ #ገጸ-ባህሪያት)...';

  @override
  String get tartismaIcerigi => 'የውይይት ይዘት';

  @override
  String get hikayeBagla => 'ታሪክ አያይዝ';

  @override
  String get reklamKoduHint =>
      'የእርስዎን <script>...</script> ወይም <ins class=\'adsbygoogle\'>...</ins> ኮድ እዚህ ይለጥፉ';

  @override
  String get inceleDetay => 'ያስሱ';

  @override
  String get sohbetlerdeAra => 'በውይይት ፈልግ...';

  @override
  String get bannerBaslik => 'የባነር ርዕስ';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'በድረ-ገጹ ላይ ቤተኛ እና ስክሪፕት ማስታወቂያ ማስቀመጥን ያስችላል።';

  @override
  String get saatOnce => 'ከሰዓታት በፊት';

  @override
  String get lutfenBirBaslikGirin => 'እባክህ ርዕስ አስገባ';

  @override
  String get sponsorlu => 'ስፖንሰር የተደረገ';

  @override
  String get sponsorluIcerik => 'ስፖንሰር የተደረገ ይዘት';

  @override
  String get gorsel => 'ምስል';

  @override
  String get kanallardaAra => 'ቻናሎች ውስጥ ይፈልጉ...';

  @override
  String get sen => 'አንተ';

  @override
  String get tartismaBasariylaOlusturuldu => 'ውይይት በተሳካ ሁኔታ ታትሟል!';

  @override
  String get oku => 'አንብብ';

  @override
  String get tartismaIcerikHint => 'ሀሳብህ ምንድን ነው? ዝርዝሩን እዚህ ይፃፉ...';

  @override
  String get hikayeSec => 'ታሪክ ይምረጡ';

  @override
  String get tartismaBasligiHint => 'ዋናውን ርዕስ ጠቅለል አድርጎ የሚገልጽ አሳማኝ ርዕስ ጻፍ...';

  @override
  String get sponsorluIcerikAciklama =>
      'ለማኅበረሰባችን የተመረጡ ምክሮች እና የአሳታሚ ማስታወቂያዎች።';

  @override
  String get baglantiPanoyaKopyalandi => 'ማገናኛ ወደ ቅንጥብ ሰሌዳ ተቀድቷል!';

  @override
  String get haftaninYazarlari => 'የሳምንቱ ፀሐፊዎች';

  @override
  String get egik => 'ኢታሊክ';

  @override
  String get birHataOlustu => 'ስህተት ተከስቷል።';

  @override
  String get teoriVeInceleme => 'ቲዎሪ እና ግምገማ';

  @override
  String get yenile => 'አድስ';

  @override
  String get gorselEkle => 'ምስል አክል';

  @override
  String get ayarlarBasariylaKaydedildi => 'ቅንብሮች በተሳካ ሁኔታ ተቀምጠዋል!';

  @override
  String get lutfenBirIcerikGirin => 'እባክዎ የውይይት ይዘት ያስገቡ';

  @override
  String get yazarlarYukleniyor => 'ጸሐፊዎችን በመጫን ላይ...';

  @override
  String get ozelSponsorBannerAyarlari => 'ብጁ ስፖንሰር/ማስተዋወቂያ ባነር ቅንብሮች';

  @override
  String get sonucBulunamadi => 'ምንም ውጤቶች አልተገኙም።';

  @override
  String get ornekBannerAciklama => 'ለምሳሌ፡ አዲሱን ምናባዊ ተከታታዮቻችንን አሁን ያግኙ!';

  @override
  String get yeniBirTartismaBaslat => 'አዲስ ውይይት ጀምር';

  @override
  String get iptal => 'ሰርዝ';

  @override
  String get dakikaOnce => 'ከደቂቃዎች በፊት';

  @override
  String get mesajlar => 'መልዕክቶች';

  @override
  String get toplulukKurallariKisa =>
      'አክብሮት የተሞላበት ቋንቋ ተጠቀም፣ ስለ አጥፊዎች አስጠንቅቅ እና የቅጂ መብትን አክብር።';

  @override
  String get ornekBannerBaslik => 'ለምሳሌ፡- ተለይቶ የቀረበ የሳምንቱ መጽሐፍ';

  @override
  String get birKanalSecin => 'ቻናል ይምረጡ';

  @override
  String get reklamAyarlariniKaydet => 'የማስታወቂያ ቅንብሮችን አስቀምጥ';

  @override
  String get bannerHedefBaglanti => 'የሰንደቅ ዓላማ አገናኝ (ዩአርኤል)';

  @override
  String get kanallar => 'ቻናሎች';

  @override
  String get reklamlariEtkinlestir => 'ማስታወቂያዎችን አንቃ';

  @override
  String get tartismaBasligi => 'የውይይት ርዕስ';

  @override
  String get kalin => 'ደፋር';

  @override
  String get hikayeAraHint => 'የፍለጋ ታሪክ ርዕስ ወይም ደራሲ...';

  @override
  String get bagliHikaye => 'የተያያዘ ታሪክ';

  @override
  String get yeniBirSohbetBaslatin =>
      'ከአንባቢ ወይም ጸሐፊ ጋር መወያየት ለመጀመር አዲሱን የመልእክት ቁልፍ ይፈልጉ ወይም ይጠቀሙ።';

  @override
  String get tartismayiYayinla => 'ውይይት ያትሙ';

  @override
  String get profil => 'መገለጫ';

  @override
  String get yazarlikTavsiyesi => 'የጽሑፍ ምክር';

  @override
  String get kod => 'ኮድ';

  @override
  String get reklamYonetimi => 'የማስታወቂያ አስተዳደር';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'ሃሳቦችዎን፣ ንድፈ ሃሳቦችዎን ወይም ጥያቄዎችዎን ከማህበረሰቡ ጋር ያካፍሉ።';

  @override
  String get reklamYonetimiAciklama =>
      'በድር ጣቢያው ላይ ማስታወቂያን ያዋቅሩ እና ቦታዎችን ስፖንሰር ያድርጉ።';

  @override
  String get toplulukKurallari => 'የማህበረሰብ መመሪያዎች';

  @override
  String get hikayeHakkinda => 'ስለ ታሪክ';

  @override
  String get bannerAciklama => 'ባነር መግለጫ';

  @override
  String get bannerGorselUrl => 'ባነር ምስል ዩአርኤል';

  @override
  String get direktMesajlar => 'ቀጥተኛ መልዕክቶች';

  @override
  String get kesfet => 'ያስሱ';

  @override
  String get birSohbetSecin => 'ውይይት ይምረጡ';

  @override
  String get pulseSixtyLanguagesLiterature => 'ስነ-ጽሁፍ በ60 ቋንቋዎች';

  @override
  String get pulseAudioStoriesAndNarration => 'የድምጽ ታሪኮች እና ትረካዎች';

  @override
  String get pulseInteractiveAndCoAuthored => 'ተግባራዊ እና ባለብዙ-ደራሲ';

  @override
  String get pulseWriterAndReaderClubs => 'የደራሲያን እና የአንባቢዎች ክለቦች';

  @override
  String get appleSignInAdminTitle => 'በ Apple ይግቡ';

  @override
  String get appleSignInAdminSubtitle =>
      'ለድር እና ለሞባይል ተጠቃሚዎች በ Apple የመግቢያ አማራጭን አሳይ ወይም ደብቅ።';

  @override
  String get secureAuthNote =>
      'ደህንነቱ የተጠበቀ እና የተመሰጠረ መግቢያ • የእርስዎ ግላዊነት የተጠበቀ ነው';

  @override
  String get kitapKulubu => 'የመጽሐፍ ክበብ';

  @override
  String get yazarlikTavsiyeleri => 'የመጻፍ ምክሮች';

  @override
  String get karakterAnalizi => 'የባህሪ ትንተና';

  @override
  String get evrenTasarimi => 'ዓለም ግንባታ';

  @override
  String get sesliHikayeler => 'የድምጽ ታሪኮች';

  @override
  String get codexUyesi => 'የCodex አባል';

  @override
  String get tartisma => 'ውይይት';

  @override
  String get tumAkis => 'ሁሉም ምግቦች';

  @override
  String get populerVeTrend => 'ታዋቂ እና በመታየት ላይ ያሉ';

  @override
  String get benimBasliklarim => 'የእኔ አርእስቶች';

  @override
  String get okur => 'አንባቢ';

  @override
  String get anladim => 'ገባኝ';

  @override
  String get baglantiyiKopyala => 'አገናኝ ቅዳ';

  @override
  String get tartisBaglantiKopyalandi => 'የውይይት አገናኝ ወደ ቅንጥብ ሰሌዳ ተቀድቷል!';

  @override
  String get buYorumuSilmekIstediginize => 'እርግጠኛ ነዎት ይህን አስተያየት መሰረዝ ይፈልጋሉ?';

  @override
  String get yorumuSil => 'አስተያየትን ሰርዝ';

  @override
  String get userProfileNotFoundDesc => 'የሚፈልጉት የተጠቃሚ መገለጫ የለም ወይም ተሰርዟል።';

  @override
  String get accountDeleted => 'መለያ ተሰርዟል';

  @override
  String get accountDeletedDesc =>
      'ይህ ተጠቃሚ መለያውን ሰርዟል ወይም መለያው ከአሁን በኋላ ንቁ አይደለም።';

  @override
  String get yazaraAboneOl => 'ለደራሲው ይመዝገቡ';

  @override
  String get jetonPaketleri => 'የሳንቲም ጥቅሎች';

  @override
  String get codyBaglantisiKopyalandi => 'የCody\'s አገናኝ ወደ ቅንጥብ ሰሌዳ ተቀድቷል!';

  @override
  String get seckinIcerik => 'ፕሪሚየም ይዘት';

  @override
  String get yazarProfilineGit => 'ወደ መገለጫ ይሂዱ';

  @override
  String get kayitliKitaplar => 'የተቀመጡ ታሪኮች';

  @override
  String get kutuphanemdeAraHint => 'በቤተ-መጽሐፍት ውስጥ ይፈልጉ (ርዕስ ፣ ደራሲ)...';

  @override
  String get sonEklenenler => 'በቅርቡ የታከሉ';

  @override
  String get sonOkunanlar => 'በቅርቡ የተነበበ';

  @override
  String get dilVeBolge => 'ቋንቋ እና ክልል';

  @override
  String get gorselIipucu => 'የምስል ፍንጭ';

  @override
  String get galeriyiAc => 'ማዕከለ-ስዕላትን ይክፈቱ';

  @override
  String get versiyon => 'ስሪት';

  @override
  String get bugunKatildin => 'ዛሬ ተቀላቅለዋል';

  @override
  String get bugunKatildi => 'ዛሬ ተቀላቅለዋል';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz => 'እስካሁን ምንም ምዝገባዎች የሉዎትም።';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'የሚወዷቸውን ደራሲያን ለመደገፍ መመዝገብ ይችላሉ።';

  @override
  String get toplamAbonelik => 'ጠቅላላ ምዝገባዎች';

  @override
  String get sizeOzelAvantajlar => 'የእርስዎ ብቸኛ ጥቅሞች:';

  @override
  String get bolumOkundu => 'ምዕራፎች ተነበዋል';

  @override
  String get kararSorusu => 'የውሳኔ ጥያቄ';

  @override
  String get kararSorusuOrnek => 'ለምሳሌ ሳራ በሩን መክፈት አለባት?';

  @override
  String get henuzAbonenizBulunmuyor => 'እስካሁን ምንም ተመዝጋቢዎች የሉዎትም።';

  @override
  String get satinAlAction => 'ይግዙ';

  @override
  String get tumunuSatinAl => 'ሁሉንም ምዕራፎች ይግዙ';

  @override
  String get tumBolumleriTekSeferdeAc => 'ሁሉንም ምዕራፎች በአንድ ጊዜ ይክፈቱ';

  @override
  String get tumBolumlerAcildi => 'ሁሉም ምዕራፎች ተከፍተዋል! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'ዋጋ በተሳካ ሁኔታ ተዘምኗል! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle => 'ብጁ ምዕራፍ እና የጅምላ መክፈቻ ዋጋ ያዘጋጁ';

  @override
  String get yetersizBakiyeHata => 'በቂ ያልሆነ ቀሪ ሂሳብ ወይም ስህተት ተከስቷል።';

  @override
  String get readAction => 'አንብብ';

  @override
  String get inceleAction => 'ይመልከቱ';

  @override
  String get yeniListeOlustur => 'አዲስ ዝርዝር ፍጠር';

  @override
  String get koleksiyonOlusturuldu => 'ስብስብ ተፈጥሯል!';

  @override
  String get listeyiSil => 'ዝርዝር ሰርዝ';

  @override
  String get listeSilindi => 'ዝርዝር ተሰርዟል።';

  @override
  String get inLibrary => 'በቤተ-መጽሐፍት ውስጥ';

  @override
  String get addToLibrary => 'ወደ ቤተ-መጽሐፍት አክል';

  @override
  String get harikaExclamation => 'ድንቅ!';

  @override
  String get abonelereSunulanAvantajlar => 'ለተመዝጋቢዎች ጥቅሞች:';

  @override
  String get toplamAbone => 'ጠቅላላ ተመዝጋቢዎች';

  @override
  String get communityNewsHeadline => 'የማህበረሰብ እንቅስቃሴ';

  @override
  String get communityLiveBadge => 'በቀጥታ';

  @override
  String communityUserJoined(String name) {
    return '$name ኮዴክስን ተቀላቅለዋል! እንኳን ደህና መጡ! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name የመጀመሪያ መጽሐፋቸውን አሳትመዋል: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name አዲስ ታሪክ አጋርተዋል: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» አሁን በመታየት ላይ ነው! 🔥';
  }

  @override
  String get communityJustNow => 'አሁን';

  @override
  String get communityViewAction => 'ይመልከቱ';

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
  String get exploreSubtitle => 'ታሪኮችን፣ ዓለማትን እና ደራሲያንን ያግኙ';

  @override
  String get popularGenres => 'ተወዳጅ ዘውጎች';

  @override
  String get genresCountSuffix => 'ዘውጎች';

  @override
  String get curatedBadge => 'የተመረጡ';

  @override
  String get topTenBadge => 'ምርጥ 10';

  @override
  String get trendingRankBadge => 'በወቅቱ ተወዳጅ';

  @override
  String get storyCountUnit => 'ሥራዎች';

  @override
  String get codexOriginalBadge => 'የኮዴክስ የመጀመሪያ';

  @override
  String get newReleases => 'አዳዲስ የተለቀቁ';

  @override
  String get popularAuthors => 'ተወዳጅ ደራሲያን';

  @override
  String get anonymousUser => 'ስም የለሽ';

  @override
  String get newBadge => 'አዲስ';

  @override
  String get chapterDecisionPoll => 'የምዕራፍ መጨረሻ ውሳኔ የሕዝብ አስተያየት መስጫ';

  @override
  String get pollClosed => 'ተዘግቷል';

  @override
  String pollSubtitleDesc(int count) {
    return 'ደራሲው በአብላጫ ድምፅ መሠረት ቀጣዩን ምዕራፍ ሊያዘጋጅ ይችላል • $count ድምጾች';
  }

  @override
  String pollVoteCount(int count) {
    return '$count ድምጾች';
  }

  @override
  String get endOfChapterPollTitle => 'የምዕራፍ መጨረሻ ውሳኔ / ትንበያ አስተያየት መስጫ';

  @override
  String get addEndOfChapterPoll => 'የምዕራፍ መጨረሻ የሕዝብ አስተያየት መስጫ አክል';

  @override
  String get endOfChapterPollDesc =>
      'አንባቢዎች በምዕራፉ መጨረሻ በታሪኩ ምርጫዎች ላይ ድምጽ መስጠት ይችላሉ።';

  @override
  String get updateChapterAndPollDesc => 'ለውጦችን እና የሕዝብ አስተያየት ቅንብሮችን ያዘምኑ።';

  @override
  String get pollBadge => 'ድምጽ መስጫ';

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
