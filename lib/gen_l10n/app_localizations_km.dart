// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class AppLocalizationsKm extends AppLocalizations {
  AppLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get appName => 'កូដឌិច';

  @override
  String get codyTitle => 'ខូឌី';

  @override
  String get codySubtitle => 'ស្វែងរករឿងថ្មីៗដោយអូស';

  @override
  String get publish => 'បោះពុម្ពផ្សាយ';

  @override
  String get selectStoryOptional => '1. ជ្រើសរើសរឿង (ស្រេចចិត្ត)';

  @override
  String get noStoryNeeded =>
      'អ្នកមិនចាំបាច់ភ្ជាប់ការបង្ហោះរបស់អ្នកទៅរឿងនោះទេ។';

  @override
  String get independentPost => 'ប៉ុស្តិ៍ឯករាជ្យ';

  @override
  String get selectColor => 'ជ្រើសរើសពណ៌';

  @override
  String get sendMessage => 'ផ្ញើជាសារ';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nខ្ញុំបានរកឃើញ Cody ដ៏អស្ចារ្យនេះនៅលើកម្មវិធី Codex! ✨\nទាញយកឥឡូវនេះ៖ play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'បង្កើត Cody';

  @override
  String get livePreview => 'ការមើលជាមុន';

  @override
  String get quoteHint => 'សរសេរសម្រង់ដ៏គួរឱ្យចាប់អារម្មណ៍នៅទីនេះ ...';

  @override
  String get gradientPresets => 'ការកំណត់ពណ៌ជម្រាល';

  @override
  String get codySuccess => 'Cody បានបន្ថែមដោយជោគជ័យ! 🎉';

  @override
  String get codyEmpty => 'មិនទាន់មាន Codys នៅឡើយទេ។';

  @override
  String get saved => 'បានរក្សាទុក';

  @override
  String get savedTeasersSubtitle => 'ប្រកាសដែលបានរក្សាទុករបស់អ្នក។';

  @override
  String get noSavedTeasers => 'អ្នកមិនទាន់បានរក្សាទុកការបង្ហោះណាមួយនៅឡើយទេ។';

  @override
  String get readingList => 'បញ្ជីអាន';

  @override
  String get premiumMembership => 'សមាជិកភាពពិសេស';

  @override
  String get premiumBenefit => 'ការអាន និងការសរសេរគ្មានដែនកំណត់';

  @override
  String get readingHistory => 'ការអានប្រវត្តិសាស្រ្ត';

  @override
  String get coinStore => 'ហាងលក់កាក់';

  @override
  String get dayMode => 'របៀបថ្ងៃ';

  @override
  String get nightMode => 'របៀបពេលយប់';

  @override
  String get helpSupport => 'ជំនួយ និងគាំទ្រ';

  @override
  String get shareApp => 'ចែករំលែកកម្មវិធី';

  @override
  String get viewProfile => 'មើលប្រវត្តិរូប';

  @override
  String get shareAppText =>
      'Codex - វេទិកាអាន និងសរសេររឿង\n\nស្វែងរករឿងរាប់ពាន់ សរសេរដោយខ្លួនឯង!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'ស្វែងយល់';

  @override
  String get noDiscoverContent => 'មិនទាន់មានខ្លឹមសារដែលត្រូវស្វែងរកនៅឡើយ។';

  @override
  String sharedTeaser(String title) {
    return 'បានចែករំលែក ការប្រកាស របស់ Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'ផ្ញើទៅ $name';
  }

  @override
  String get sendToFriend => 'ផ្ញើទៅមិត្ត';

  @override
  String get searchFriend => 'ស្វែងរកមិត្ត...';

  @override
  String get ok => 'យល់ព្រម';

  @override
  String get cancel => 'បោះបង់';

  @override
  String get delete => 'លុប';

  @override
  String error(String errorMessage) {
    return 'កំហុស៖ $errorMessage';
  }

  @override
  String get loading => 'កំពុង​ផ្ទុក...';

  @override
  String get trendingStories => 'រឿងកំពុងពេញនិយម🔥';

  @override
  String get bestOfWeek => 'ល្អបំផុតប្រចាំសប្តាហ៍';

  @override
  String get bestOfWeekDesc => 'ភាគច្រើនអាននៅសប្តាហ៍នេះ។';

  @override
  String get hiddenGems => 'ត្បូងលាក់';

  @override
  String get hiddenGemsDesc => 'រង់ចាំការរកឃើញ';

  @override
  String get shortAndSweet => 'ខ្លី & ផ្អែម';

  @override
  String get shortAndSweetDesc => 'រឿងដែលអ្នកអាចបញ្ចប់ដោយអង្គុយតែមួយ';

  @override
  String get featuredCollections => 'បណ្តុំពិសេស';

  @override
  String get freshAuthors => 'អ្នកនិពន្ធថ្មីៗ🌟';

  @override
  String get waitingToBeDiscovered => 'រង់ចាំការរកឃើញ 💎';

  @override
  String get whatsYourMood => 'តើអ្នកមានអារម្មណ៍យ៉ាងណា?';

  @override
  String get moodSad => 'សោកសៅ';

  @override
  String get moodExciting => 'គួរឱ្យរំភើប';

  @override
  String get moodRomantic => 'មនោសញ្ចេតនា';

  @override
  String get moodScary => 'គួរឱ្យខ្លាច';

  @override
  String get moodRelaxing => 'សម្រាក';

  @override
  String get moodMysterious => 'អាថ៌កំបាំង';

  @override
  String get moodFunny => 'កំប្លែង';

  @override
  String get processing => 'កំពុងដំណើរការ...';

  @override
  String get save => 'រក្សាទុក';

  @override
  String get update => 'ធ្វើបច្ចុប្បន្នភាព';

  @override
  String get add => 'បន្ថែម';

  @override
  String get close => 'បិទ';

  @override
  String get send => 'ផ្ញើ';

  @override
  String get share => 'ចែករំលែក';

  @override
  String get message => 'សារ';

  @override
  String get linkCopied => 'តំណត្រូវបានចម្លងទៅក្ដារតម្បៀតខ្ទាស់';

  @override
  String get edit => 'កែសម្រួល';

  @override
  String get remove => 'ដកចេញ';

  @override
  String get unknown => 'មិនស្គាល់';

  @override
  String get status => 'ស្ថានភាព';

  @override
  String get reject => 'បដិសេធ';

  @override
  String get pay => 'បង់';

  @override
  String get price => 'តម្លៃ';

  @override
  String get yes => 'បាទ';

  @override
  String get no => 'ទេ';

  @override
  String get all => 'ទាំងអស់។';

  @override
  String loginFailed(String error) {
    return 'ការចូលបានបរាជ័យ៖ $error';
  }

  @override
  String generalError(String message) {
    return 'កំហុសទូទៅ៖ $message';
  }

  @override
  String get googleUser => 'អ្នកប្រើប្រាស់ Google';

  @override
  String get defaultBioReader => 'សួស្តី ខ្ញុំជាអ្នកអានថ្មី!';

  @override
  String get defaultBioWriter => 'សួស្តី ខ្ញុំជាអ្នកនិពន្ធថ្មី!';

  @override
  String get fillAllFields => 'សូមបំពេញគ្រប់វិស័យ។';

  @override
  String get ageRestrictionError =>
      'អ្នកត្រូវតែមានអាយុយ៉ាងតិច 13 ឆ្នាំដើម្បីប្រើកម្មវិធីនេះ។';

  @override
  String get unknownError => 'កំហុសបានកើតឡើង សូមព្យាយាមម្តងទៀត។';

  @override
  String get login => 'ចូល';

  @override
  String get signup => 'ចុះឈ្មោះ';

  @override
  String get email => 'អ៊ីមែល';

  @override
  String get invalidEmail => 'អ្នកបានបញ្ចូលអាសយដ្ឋានអ៊ីមែលមិនត្រឹមត្រូវ។';

  @override
  String get username => 'ឈ្មោះអ្នកប្រើប្រាស់';

  @override
  String get usernameHint => 'ឧទាហរណ៍៖ ដង្កូវសៀវភៅ';

  @override
  String get usernameLengthError => 'យ៉ាងហោចណាស់ 4 តួអក្សរ។';

  @override
  String get usernameSpaceError => 'មិន​អាច​មាន​ចន្លោះ។';

  @override
  String get password => 'ពាក្យសម្ងាត់';

  @override
  String get passwordLengthError => 'យ៉ាងហោចណាស់ 6 តួអក្សរ។';

  @override
  String get gender => 'ភេទ';

  @override
  String get female => 'ស្រី';

  @override
  String get male => 'ប្រុស';

  @override
  String get preferNotToSay => 'ចូលចិត្តមិននិយាយ';

  @override
  String get birthDate => 'ថ្ងៃខែឆ្នាំកំណើត';

  @override
  String get select => 'ជ្រើសរើស';

  @override
  String get or => 'ឬ';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'មិនមានគណនីមែនទេ? ចុះឈ្មោះ';

  @override
  String get haveAccountLogin => 'មានគណនីរួចហើយ? ចូល';

  @override
  String get oneLastStep => 'មួយជំហានចុងក្រោយ! 🎉';

  @override
  String get completeInfoToContinue => 'បំពេញព័ត៌មានរបស់អ្នកដើម្បីបន្ត។';

  @override
  String get chooseUsername => 'ជ្រើសរើសឈ្មោះអ្នកប្រើប្រាស់';

  @override
  String get completeRegistration => 'ការចុះឈ្មោះពេញលេញ';

  @override
  String get loginNeededTitle => 'តម្រូវឱ្យចូល';

  @override
  String get loginNeededSubtitle =>
      'អ្នក​ត្រូវ​ចូល​ដើម្បី​អនុវត្ត​សកម្មភាព​នេះ។';

  @override
  String get signInWithGoogle => 'ចូលជាមួយ Google';

  @override
  String get signInWithApple => 'ចូលជាមួយ Apple';

  @override
  String get otherLoginOptions => 'ជម្រើសចូលផ្សេងទៀត។';

  @override
  String get writerPortal => 'អ្នកនិពន្ធ ផតថល';

  @override
  String get continuingStories => 'កំពុងដំណើរការ';

  @override
  String get completedStories => 'បានបញ្ចប់';

  @override
  String get saving => 'កំពុងរក្សាទុក...';

  @override
  String get storyPublished => 'ផ្សាយរឿងហើយ!';

  @override
  String get draftCreated => 'ព្រាង​បាន​បង្កើត​ឡើង!';

  @override
  String get writeNewStory => 'សរសេររឿងថ្មី។';

  @override
  String get noCompletedStories => 'អ្នកមិនទាន់មានរឿងដែលបានបញ្ចប់នៅឡើយទេ។';

  @override
  String get noStoriesYet => 'អ្នកមិនទាន់មានរឿងអីទេ។';

  @override
  String get untitled => 'UNTITLED';

  @override
  String get draft => 'សេចក្តីព្រាង';

  @override
  String get createNewStory => 'បង្កើតរឿងថ្មី។';

  @override
  String get create => 'បង្កើត';

  @override
  String get selectCover => 'ជ្រើសរើសគម្រប';

  @override
  String get storyTitleLabel => 'ចំណងជើងរឿង';

  @override
  String get categoriesLabel => 'ប្រភេទ (ជ្រើសរើសតែ 1)';

  @override
  String get selectCategory => 'ជ្រើសរើសប្រភេទ';

  @override
  String get selectCategorySingle => 'ជ្រើសរើសប្រភេទ (មានតែ 1)';

  @override
  String get heroes => 'វីរបុរស';

  @override
  String get addCharacterName => 'បន្ថែមឈ្មោះតួអក្សរ';

  @override
  String get targetAudience => 'ទស្សនិកជនគោលដៅ';

  @override
  String get adultLabel => 'មនុស្សពេញវ័យ (18+)';

  @override
  String get descriptionIntro => 'ការពិពណ៌នា / INTRO';

  @override
  String get writeIntroWithAI => 'សរសេរ Intro ជាមួយ AI';

  @override
  String get summaryHint =>
      'សរសេរ​សេចក្តី​ណែនាំ ឬ​សេចក្តី​សង្ខេប​ដែល​ទាក់​ចិត្ត​អ្នក​អាន...';

  @override
  String get addTagHint => 'បន្ថែមស្លាក (ចុចបញ្ចូល)';

  @override
  String get copyrights => 'រក្សាសិទ្ធិ';

  @override
  String get copyrightType => 'ប្រភេទរក្សាសិទ្ធិ';

  @override
  String get allRightsReserved => 'រក្សាសិទ្ធិគ្រប់យ៉ាង';

  @override
  String get allRightsReservedDesc =>
      'អ្នកនិពន្ធមានសិទ្ធិទាំងអស់ចំពោះការងារនេះ។ គ្មានផ្នែកណាមួយអាចផលិតឡើងវិញដោយគ្មានការអនុញ្ញាតឡើយ។';

  @override
  String get publicDomain => 'ដែនសាធារណៈ';

  @override
  String get publicDomainDesc =>
      'ការងារនេះមិនមានការរឹតបន្តឹងលើការរក្សាសិទ្ធិទេ។ នរណាម្នាក់អាចប្រើប្រាស់ កែប្រែ និងចែកចាយវាបាន។';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (គុណលក្ខណៈ)';

  @override
  String get creativeCommonsAttributionDesc =>
      'អ្នកផ្សេងទៀតអាចចែករំលែក និងកែសម្រួលការងារនេះ ដរាបណាពួកគេផ្តល់ឥណទានសមរម្យដល់អ្នកនិពន្ធ។';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (មិន​មែន​ពាណិជ្ជកម្ម)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'អ្នកផ្សេងទៀតអាចចែករំលែក និងសម្រួលការងារនេះសម្រាប់គោលបំណងមិនមែនពាណិជ្ជកម្មតែប៉ុណ្ណោះ ជាមួយនឹងឥណទាន។';

  @override
  String get copyrightAccept =>
      'ខ្ញុំបានអានច្បាប់រក្សាសិទ្ធិ ហើយខ្ញុំយល់ព្រមថារឿងរបស់ខ្ញុំគឺដើម។';

  @override
  String get aiRequirementWarning =>
      'សូមបញ្ចូលចំណងជើង ប្រភេទ និងយ៉ាងហោចណាស់តួអក្សរមួយសម្រាប់ AI ។';

  @override
  String get aiGenerating => 'អាយ.អាយ. កំពុងសរសេររឿងដំបូង... 🤖';

  @override
  String get introCreated => 'បង្កើត Intro! ✨';

  @override
  String get aiNoResponse => 'AI មិនអាចឆ្លើយតបបានទេ។';

  @override
  String get draftManagement => 'ការគ្រប់គ្រងពង្រាង';

  @override
  String get published => 'បោះពុម្ពផ្សាយ';

  @override
  String get completed => 'បានបញ្ចប់';

  @override
  String get storyCompletedMsg =>
      'រឿងនឹងត្រូវបានសម្គាល់ថាបានបញ្ចប់។\nនេះ​បង្ហាញ​ថា​រឿង​នេះ​ត្រូវ​បាន​បញ្ចប់ ហើយ​នឹង​មិន​មាន​ជំពូក​ថ្មី​មក​ដល់​ទេ។\n\nរឿងនឹងផ្លាស់ទីទៅផ្ទាំង \'បានបញ្ចប់\' ។';

  @override
  String get storyContinuingMsg =>
      'រឿងនឹងត្រូវបានសម្គាល់ថាកំពុងបន្ត ហើយផ្លាស់ទីទៅផ្ទាំង \'កំពុងបន្ត\'។';

  @override
  String get completeStoryQuestion => 'រឿងពេញ?';

  @override
  String get continueStoryQuestion => 'បន្តរឿង?';

  @override
  String get storyCompletedSuccess => 'ចប់រឿង! 🎉';

  @override
  String get storyReactivated => 'រឿងរ៉ាវបានដំណើរការឡើងវិញ។';

  @override
  String get editStoryDetails => 'កែសម្រួលព័ត៌មានលំអិត';

  @override
  String get isStoryPaidQuestion => 'តើរឿងនេះនឹងត្រូវបង់ទេ?';

  @override
  String get publishing => 'កំពុងបោះពុម្ព...';

  @override
  String get storyPublishedSuccess => 'ផ្សាយរឿង!';

  @override
  String get chapterUpdated => 'បានធ្វើបច្ចុប្បន្នភាពជំពូក!';

  @override
  String get chapterAdded => 'ជំពូកបន្ថែម';

  @override
  String get wordCountBonus => '🌟 1000+ ពាក្យ! ពិន្ទុដែលទទួលបាន។';

  @override
  String get chapterDeleted => 'ជំពូកត្រូវបានលុប។';

  @override
  String get deleteStoryQuestion => 'លុបរឿង?';

  @override
  String get deleteStoryWarning =>
      'សកម្មភាពនេះមិនអាចត្រឡប់វិញបានទេ។\n\n- រឿងនឹងត្រូវបានលុបចេញពីមូលដ្ឋានទិន្នន័យ។\n- ជំពូកទាំងអស់នឹងត្រូវបានលុប។\n- វានឹងត្រូវបានយកចេញពីបណ្ណាល័យរបស់អ្នកអាន។\n\nតើអ្នកប្រាកដទេ?';

  @override
  String get yesDelete => 'បាទ លុប';

  @override
  String get generalStats => 'ស្ថិតិទូទៅ';

  @override
  String get totalWords => 'សរុបពាក្យ';

  @override
  String get totalComments => 'មតិយោបល់សរុប';

  @override
  String get totalLikes => 'ការចូលចិត្តសរុប';

  @override
  String get readDuration => 'អាន DURATION';

  @override
  String get chapterInteractionAnalysis => 'ជំពូក ការវិភាគអន្តរកម្ម';

  @override
  String get mostRatedChapter => 'ជំពូក​ដែល​បាន​វាយតម្លៃ​ច្រើន​បំផុត';

  @override
  String get mostCommentedChapter => 'ជំពូកដែលមានមតិភាគច្រើន';

  @override
  String get scopeAnalysis => 'ការវិភាគវិសាលភាព';

  @override
  String get longestChapter => 'ជំពូកវែងបំផុត។';

  @override
  String get shortestChapter => 'ជំពូកខ្លីបំផុត។';

  @override
  String get noData => 'គ្មានទិន្នន័យ';

  @override
  String get noChaptersAdded => 'មិនទាន់មានជំពូកបន្ថែមទេ។';

  @override
  String get scheduled => 'កាលវិភាគ';

  @override
  String get publishToAddChapters => 'បោះពុម្ពផ្សាយរឿងដំបូងដើម្បីបន្ថែមជំពូក។';

  @override
  String get writeNewChapter => 'សរសេរជំពូកថ្មី។';

  @override
  String get untitledChapter => 'ជំពូកគ្មានចំណងជើង';

  @override
  String get editorLoadError => 'កំហុសក្នុងការផ្ទុកកម្មវិធីនិពន្ធ';

  @override
  String get chapterUpper => 'ជំពូក';

  @override
  String get aiWriterAssistant => '✨ ជំនួយការអ្នកនិពន្ធ AI';

  @override
  String get continueStory => 'បន្តរឿង';

  @override
  String get aiContinueDesc => 'វិភាគជំពូកមុន ហើយបន្ត។';

  @override
  String get createDraftScene => 'បង្កើតសេចក្តីព្រាង / ឈុតឆាក';

  @override
  String get aiDraftDesc => 'ផ្តល់ប្រធានបទ និងតួអង្គ បង្កើតឈុតឆាក។';

  @override
  String get fixGrammar => 'ជួសជុលវេយ្យាករណ៍ & លំហូរ';

  @override
  String get aiFixDesc => 'កែសម្រួលអត្ថបទបច្ចុប្បន្ន។';

  @override
  String get sceneCreator => 'អ្នកបង្កើតឈុតឆាក';

  @override
  String get sceneTopic => 'ប្រធានបទ/ព្រឹត្តិការណ៍';

  @override
  String get sceneTopicHint => 'ឧទាហរណ៍៖ Ahmed រកឃើញទ្រូងចាស់...';

  @override
  String get sceneCharacters => 'តួអង្គក្នុងឈុត';

  @override
  String get sceneCharactersHint => 'ឧទាហរណ៍៖ Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'ការអានជំពូកកន្លងមក ហើយបន្ត... 📖';

  @override
  String get storyContinued => 'រឿងបន្ត! ✨';

  @override
  String get turkish => 'ទួរគី';

  @override
  String get english => 'ភាសាអង់គ្លេស';

  @override
  String get russian => 'រុស្សី';

  @override
  String get german => 'អាឡឺម៉ង់';

  @override
  String get french => 'បារាំង';

  @override
  String get spanish => 'ភាសាអេស្ប៉ាញ';

  @override
  String get italian => 'អ៊ីតាលី';

  @override
  String get aiThinking => 'អាយ.. គិត... 🤖';

  @override
  String get added => 'បន្ថែម';

  @override
  String get aiResults => 'លទ្ធផល AI';

  @override
  String get publishingOptions => 'ជម្រើសបោះពុម្ព';

  @override
  String get publishNow => 'បោះផ្សាយឥឡូវនេះ';

  @override
  String get publishNowDesc => 'ជំពូកអាចមើលឃើញភ្លាមៗ។';

  @override
  String get schedulePublish => 'កាលវិភាគចេញផ្សាយ';

  @override
  String get schedulePublishDesc => 'រមូរដើម្បីជ្រើសរើសកាលបរិច្ឆេទ និងពេលវេលា។';

  @override
  String get selectDate => 'ជ្រើសរើសកាលបរិច្ឆេទ';

  @override
  String get deleteChapter => 'លុបជំពូក';

  @override
  String get deleteChapterConfirm => 'តើអ្នកប្រាកដថាចង់លុបជំពូកនេះទេ?';

  @override
  String get draftSaved => 'សេចក្តីព្រាងត្រូវបានរក្សាទុក។';

  @override
  String get editChapter => 'កែសម្រួលជំពូក';

  @override
  String get newChapter => 'ជំពូកថ្មី។';

  @override
  String get chapterTitleLabel => 'ចំណងជើងជំពូក';

  @override
  String wordCount(int count) {
    return '$count ពាក្យ';
  }

  @override
  String get attention => 'យកចិត្តទុកដាក់!';

  @override
  String get seederWarning =>
      'វានឹងបន្ថែមអ្នកប្រើប្រាស់ 50 នាក់ និងរឿងរ៉ាវរាប់រយទៅមូលដ្ឋានទិន្នន័យ។ បន្ត?';

  @override
  String get seederSuccess => 'បង្កើតទិន្នន័យសាកល្បងដោយជោគជ័យ!';

  @override
  String get fixingData => 'កំពុងជួសជុលទិន្នន័យ... សូមរង់ចាំ។';

  @override
  String get dataFixed =>
      'ទិន្នន័យត្រូវបានជួសជុលដោយជោគជ័យ! អ្នកអាចស្វែងរកឥឡូវនេះ។';

  @override
  String get logoUpdated => 'LOGO បានធ្វើបច្ចុប្បន្នភាព!';

  @override
  String get logoReset => 'កំណត់ឡើងវិញទៅនិមិត្តសញ្ញាលំនាំដើម។';

  @override
  String get paymentSuccess => 'ការទូទាត់បានជោគជ័យ។';

  @override
  String get requestRejected => 'សំណើត្រូវបានបដិសេធ';

  @override
  String get userVerified =>
      'អ្នកប្រើប្រាស់បានផ្ទៀងផ្ទាត់! សញ្ញាពណ៌ខៀវ ផ្តល់ឱ្យ។';

  @override
  String get featuredLimitError =>
      'អ្នកអាចបន្ថែមបានតែ 5 សៀវភៅប៉ុណ្ណោះដើម្បីបង្ហាញ។';

  @override
  String get addedToFeatured => 'សៀវភៅត្រូវបានបន្ថែមទៅកន្លែងតាំងបង្ហាញ!';

  @override
  String get removedFromFeatured => 'សៀវភៅត្រូវបានដកចេញពីកន្លែងតាំងបង្ហាញ!';

  @override
  String get addNewPackage => 'បន្ថែមកញ្ចប់ថ្មី។';

  @override
  String get editPackage => 'កែសម្រួលកញ្ចប់';

  @override
  String get coinAmountHint => 'ចំនួនកាក់ (EX: 100)';

  @override
  String get priceHint => 'PRICE (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'លុបការបញ្ជាក់';

  @override
  String get packageDeleteWarning => 'កញ្ចប់នេះនឹងត្រូវដកចេញពីហាង។';

  @override
  String get adminPanel => 'ផ្ទាំងគ្រប់គ្រង';

  @override
  String get dashboard => 'ផ្ទាំងគ្រប់គ្រង';

  @override
  String get sales => 'ការលក់';

  @override
  String get payments => 'ការទូទាត់';

  @override
  String get approvals => 'ការអនុម័ត';

  @override
  String get store => 'ហាង';

  @override
  String get showcase => 'ការបង្ហាញ';

  @override
  String get settings => 'ការកំណត់';

  @override
  String get generalStatus => 'ស្ថានភាពទូទៅ';

  @override
  String get totalRevenue => 'ប្រាក់ចំណូលសរុប';

  @override
  String get totalExpense => 'ការចំណាយសរុប';

  @override
  String get netProfit => 'ប្រាក់ចំណេញសុទ្ធ';

  @override
  String get totalSales => 'ការលក់សរុប';

  @override
  String get paidRequests => 'សំណើដែលបានបង់';

  @override
  String get databaseTools => 'ឧបករណ៍មូលដ្ឋានទិន្នន័យ';

  @override
  String get createTestData => 'បង្កើតទិន្នន័យសាកល្បង (អ្នកប្រើប្រាស់ 50 នាក់)';

  @override
  String get fixData => 'ជួសជុលទិន្នន័យដែលមានស្រាប់ (បន្ថែមពាក្យគន្លឹះ)';

  @override
  String get searchNameOrEmail => 'ស្វែងរកឈ្មោះ ឬអ៊ីមែល';

  @override
  String get noRecordFound => 'រកមិនឃើញកំណត់ត្រាទេ។';

  @override
  String get noRequests => 'គ្មានការប្តឹងឧទ្ធរណ៍ទេ។';

  @override
  String get noPendingRequests => 'គ្មាន​បណ្តឹង​តវ៉ា​ដែល​កំពុង​រង់ចាំ។';

  @override
  String get noEmail => 'គ្មានអ៊ីមែល';

  @override
  String get noPackagesAdd => 'គ្មានកញ្ចប់។ បន្ថែម (+)';

  @override
  String get codexCoin => 'កាក់ CODEX';

  @override
  String get searchBookTitle => 'ស្វែងរកសៀវភៅចំណងជើង...';

  @override
  String get bookNotFound => 'រកមិនឃើញសៀវភៅទេ។';

  @override
  String showcaseNumber(int number) {
    return 'លេខបង្ហាញ៖ $number';
  }

  @override
  String get addToShowcase => 'បន្ថែមទៅកន្លែងបង្ហាញ';

  @override
  String get full5of5 => 'ពេញ (5/5)';

  @override
  String get appearanceLogo => 'រូបរាង និងឡូហ្គោ';

  @override
  String get currentLogo => 'និមិត្តសញ្ញាបច្ចុប្បន្ន';

  @override
  String get uploadLogo => 'ផ្ទុកឡើង LOGO';

  @override
  String get resetToDefault => 'កំណត់ឡើងវិញទៅលំនាំដើម';

  @override
  String logoSize(int size) {
    return 'ទំហំឡូហ្គោ៖ ${size}px';
  }

  @override
  String get themeColors => 'ពណ៌ប្រធានបទ';

  @override
  String get primaryColor => 'ពណ៌ចម្បង';

  @override
  String get backgroundColor => 'ពណ៌ផ្ទៃខាងក្រោយ';

  @override
  String get pickColor => 'ជ្រើសរើសពណ៌';

  @override
  String get editorsChoice => 'ជម្រើសរបស់អ្នកនិពន្ធ';

  @override
  String get readNow => 'អានឥឡូវនេះ';

  @override
  String get storiesOfTheDay => 'រឿងរ៉ាវប្រចាំថ្ងៃ 📅';

  @override
  String get completedStoriesSection => '✅រឿងដែលបានបញ្ចប់';

  @override
  String get codexPicks => 'CODEX Picks ✨';

  @override
  String get immersiveStories => 'រឿងរ៉ាវដ៏អស្ចារ្យ 😲';

  @override
  String get codexOriginals => 'កូដដើម';

  @override
  String get popularTrend => 'ពេញនិយម និងកំពុងពេញនិយម';

  @override
  String get browseCategories => 'រកមើលប្រភេទ';

  @override
  String get homeTab => 'ផ្ទះ';

  @override
  String get exploreTab => 'រុករក';

  @override
  String get writeTab => 'សរសេរ';

  @override
  String get libraryTab => 'បណ្ណាល័យ';

  @override
  String get profileTab => 'ប្រវត្តិរូប';

  @override
  String get codexAiEnabled => 'CODEX AI បានបើក';

  @override
  String get aiRequirementTitle => '💡តម្រូវការប្រព័ន្ធ';

  @override
  String get aiRequirementBody =>
      'Codex AI គឺជាភាពវៃឆ្លាតដែលមានប្រសិទ្ធភាពខ្ពស់ដែលអនុញ្ញាតឱ្យមានអន្តរកម្មក្នុងពេលជាក់ស្តែងជាមួយតួអង្គរឿង។ សម្រាប់បទពិសោធន៍ដ៏ល្អបំផុត យើងសូមផ្តល់អនុសាសន៍ដូចខាងក្រោម៖';

  @override
  String get aiWarningRisk =>
      '⚠️ ការព្រមាន៖ ឧបករណ៍ខាងក្រោមតម្រូវការអាចជួបប្រទះភាពយឺតយ៉ាវ ឬគាំងដោយមិនបានរំពឹងទុក។';

  @override
  String get aiMinRam => '• RAM អប្បបរមា 4GB (បានណែនាំ 6GB+)';

  @override
  String get aiGpuRequired => '• GPU ដែលមានការគាំទ្រ OpenCL';

  @override
  String get startAiChat => 'ចាប់ផ្តើម AI Chat';

  @override
  String get writersOfWeek => 'អ្នកនិពន្ធប្រចាំសប្តាហ៍';

  @override
  String get mostActive => 'សកម្មបំផុត។';

  @override
  String get continueReading => 'បន្តការអាន';

  @override
  String get whereYouLeftOff => 'កន្លែងដែលអ្នកចាកចេញ';

  @override
  String get noStories => 'មិនទាន់មានរឿងទេ។';

  @override
  String get writersFlow => 'លំហូរអ្នកនិពន្ធ';

  @override
  String get storyDownloading => 'កំពុងទាញយករឿង...';

  @override
  String get downloadComplete => 'Download ចប់!';

  @override
  String get deleteConfirmationTitle => 'លុប?';

  @override
  String get deleteConfirmationBody =>
      'រឿងនេះនឹងត្រូវបានលុបចេញពីឧបករណ៍របស់អ្នក។';

  @override
  String get downloadsDeleted => 'ការទាញយកត្រូវបានលុប។';

  @override
  String get addedToLibrary => 'បញ្ចូលទៅក្នុងបណ្ណាល័យ!';

  @override
  String get removedFromLibrary => 'បាន​យក​ចេញ​ពី​បណ្ណាល័យ។';

  @override
  String get offlineWarning => 'គ្មានអ៊ីនធឺណិត និងរឿងមិនត្រូវបានទាញយកទេ។';

  @override
  String get offlineSelectChapter => 'របៀបក្រៅបណ្តាញ៖ សូមជ្រើសរើសជំពូកមួយ។';

  @override
  String get noChapters => 'មិនទាន់មានជំពូកនៅឡើយទេ។';

  @override
  String get chapter => 'ជំពូក';

  @override
  String get chapters => 'ជំពូក';

  @override
  String get chapterNotDownloaded => 'ជំពូកនេះមិនត្រូវបានទាញយកទេ!';

  @override
  String get lockedChapter => 'ជំពូក​ដែល​បាន​ចាក់សោ';

  @override
  String get lockedContentWarning =>
      'នេះគឺជាខ្លឹមសារដើម Codex ។ អ្នកត្រូវតែដោះសោដើម្បីអាន។';

  @override
  String get unlock => 'ដោះសោ';

  @override
  String get unlockCost => 'តម្លៃ៖ ៥ កាក់';

  @override
  String get chapterUnlockedEnjoy => 'ជំពូក​ដោះ​សោ​! រីករាយ។';

  @override
  String get insufficientCoins => 'កាក់មិនគ្រប់គ្រាន់';

  @override
  String get insufficientCoinsBody => 'អ្នកមិនមានសមតុល្យគ្រប់គ្រាន់ទេ។ ទៅហាង?';

  @override
  String get goToStore => 'ចូលទៅកាន់ហាង';

  @override
  String get tipSent => 'គន្លឹះ​ផ្ញើ​មក!';

  @override
  String get supportAuthor => 'គាំទ្រអ្នកនិពន្ធ';

  @override
  String get supportAuthorBody =>
      'ប្រសិនបើអ្នកចូលចិត្តរឿងនេះ អ្នកអាចផ្ញើកាក់ដើម្បីគាំទ្រអ្នកនិពន្ធ។';

  @override
  String get likes => 'ចូលចិត្ត';

  @override
  String get comments => 'មតិយោបល់';

  @override
  String get views => 'ទស្សនៈ';

  @override
  String get readingTime => 'នាទីអាន';

  @override
  String get offlineMode => 'របៀបក្រៅបណ្តាញ';

  @override
  String get storyDownloadedOfflineMsg =>
      'រឿងនេះត្រូវបានទាញយក។ អ្នកអាចចាប់ផ្តើមអាន។';

  @override
  String get deleteOfflineData => 'លុបរឿង (ទិន្នន័យក្រៅបណ្តាញ)';

  @override
  String get noInternetOrStoryNotFound => 'រកមិនឃើញអ៊ីនធឺណិត ឬរឿងទេ។';

  @override
  String get author => 'អ្នកនិពន្ធ';

  @override
  String get noSummary => 'គ្មានសេចក្តីសង្ខេបទេ។';

  @override
  String get summary => 'សង្ខេប';

  @override
  String get characters => 'វីរបុរស';

  @override
  String get adultWarning => 'មនុស្សពេញវ័យ (18+)';

  @override
  String get general => 'ទូទៅ';

  @override
  String get copyrightUnknown => 'រក្សាសិទ្ធិមិនស្គាល់';

  @override
  String get startReading => 'ចាប់ផ្តើមការអាន';

  @override
  String get youMayAlsoLike => 'អ្នកក៏អាចចូលចិត្តផងដែរ។';

  @override
  String get cost5Coins => 'តម្លៃ៖ ៥ កាក់';

  @override
  String get chapterUnlockedMsg => 'ជំពូក​ដោះ​សោ​! រីករាយ។';

  @override
  String get tipSentMsg => 'គន្លឹះ​ផ្ញើ​មក!';

  @override
  String get downloadCompleteMsg => 'Download ចប់!';

  @override
  String get insufficientBalance => 'សមតុល្យមិនគ្រប់គ្រាន់';

  @override
  String get tipSentSuccess => 'បានផ្ញើគន្លឹះ! 🎉';

  @override
  String get chapterLockedTitle => 'ជំពូកត្រូវបានចាក់សោ';

  @override
  String get chapterLockedDesc =>
      'អ្នកត្រូវតែដោះសោជំពូកដើម Codex នេះដើម្បីអាន។';

  @override
  String get unlockWith5Coins => 'ដោះសោជាមួយ 5 កាក់';

  @override
  String get addInlineComment => 'បន្ថែមមតិយោបល់ក្នុងបណ្តាញ';

  @override
  String get commentedText => 'អត្ថបទដែលបានបញ្ចេញមតិ៖';

  @override
  String get yourComment => 'មតិយោបល់របស់អ្នក៖';

  @override
  String get writeYourOpinion => 'សរសេរយោបល់របស់អ្នក ...';

  @override
  String get saveComment => 'រក្សាទុកមតិ';

  @override
  String get inlineCommentSaved => 'បាន​រក្សា​ទុក​មតិ​ក្នុង​បណ្ដាញ!';

  @override
  String get chapterComments => 'ជំពូកមតិ';

  @override
  String get inlineComments => 'មតិយោបល់ក្នុងជួរ';

  @override
  String get beFirstToComment => 'ធ្វើជាអ្នកបញ្ចេញមតិមុនគេ!';

  @override
  String get noInlineComments =>
      'មិន​ទាន់​មាន​មតិ​យោបល់​ក្នុង​បណ្ដាញ​នៅ​ឡើយ​ទេ។ ជ្រើសរើសអត្ថបទដើម្បីបន្ថែមមួយ!';

  @override
  String get writeChapterComment => 'សរសេរមតិរបស់អ្នក...';

  @override
  String get commentSent => 'បញ្ចេញមតិ!';

  @override
  String get appearanceSettings => 'ការកំណត់រូបរាង';

  @override
  String get theme => 'ប្រធានបទ';

  @override
  String get dayTheme => 'ថ្ងៃ';

  @override
  String get sepiaTheme => 'ស៊ីភីយ៉ា';

  @override
  String get nightTheme => 'យប់';

  @override
  String get fontSize => 'ទំហំពុម្ពអក្សរ';

  @override
  String get fontType => 'ប្រភេទពុម្ពអក្សរ';

  @override
  String get defaultFont => 'លំនាំដើម';

  @override
  String get serifFont => 'សឺរីហ្វ';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'ជំនួយអ្នកនិពន្ធ🎁';

  @override
  String get supportWriterDesc => 'ផ្ញើកាក់ដើម្បីថ្លែងអំណរគុណដល់អ្នកនិពន្ធ។';

  @override
  String get editProfile => 'កែសម្រួលប្រវត្តិរូប';

  @override
  String get setProfilePic => 'កំណត់រូបភាពប្រវត្តិរូប';

  @override
  String get setCoverPic => 'កំណត់រូបភាពគម្រប';

  @override
  String get usernameError =>
      'ឈ្មោះអ្នកប្រើត្រូវតែមានយ៉ាងហោចណាស់ 4 តួអក្សរ និងគ្មានចន្លោះ។';

  @override
  String get basicInfo => 'ព័ត៌មានមូលដ្ឋាន';

  @override
  String get displayName => 'បង្ហាញឈ្មោះ';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'ប៊ី.អូ';

  @override
  String get details => 'ព័ត៌មានលម្អិត';

  @override
  String get location => 'ទីតាំង';

  @override
  String get birthDateLabel => 'ថ្ងៃខែឆ្នាំកំណើត (DD-MM-YYYY)';

  @override
  String get writingStyle => 'រចនាប័ទ្មសរសេរ';

  @override
  String get website => 'គេហទំព័រ';

  @override
  String get favGenre => 'ប្រភេទដែលចូលចិត្ត';

  @override
  String get updateFullStory => 'ធ្វើបច្ចុប្បន្នភាពរឿងពេញ';

  @override
  String get updated => 'អាប់ដេត!';

  @override
  String get writerWallet => 'កាបូបអ្នកសរសេរ 💰';

  @override
  String get pleaseLogin => 'សូមចូល។';

  @override
  String get walletNotFound => 'រកមិនឃើញទិន្នន័យកាបូបទេ។';

  @override
  String get activateWallet => 'បើកដំណើរការកាបូប';

  @override
  String get totalEarnings => 'ប្រាក់ចំណូលសរុប';

  @override
  String get earned => 'ទទួលបាន';

  @override
  String get commission => 'គណៈកម្មការ';

  @override
  String get net => 'សុទ្ធ';

  @override
  String get withdrawMoney => 'ដកប្រាក់';

  @override
  String get lastTransactions => 'ប្រតិបត្តិការចុងក្រោយ';

  @override
  String get noTransactions => 'មិនមានប្រតិបត្តិការនៅឡើយទេ។';

  @override
  String get boughtChapter => 'បានទិញជំពូកមួយ។';

  @override
  String get withdrawalRequest => 'សំណើដកប្រាក់';

  @override
  String withdrawableAmount(double amount) {
    return 'អាចដកបាន៖ $amount ₺';
  }

  @override
  String get fullName => 'ឈ្មោះពេញ';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'ចំនួនទឹកប្រាក់ (TL)';

  @override
  String get submitRequest => 'ដាក់ស្នើសំណើ';

  @override
  String get requestReceived => 'សំណើដកប្រាក់ត្រូវបានទទួល!';

  @override
  String get newFollower => 'អ្នកតាមដានថ្មី 🎉';

  @override
  String get startedFollowingYou => 'បានចាប់ផ្តើមតាមអ្នក!';

  @override
  String get unfollow => 'មិនធ្វើតាម';

  @override
  String get follow => 'ធ្វើតាម';

  @override
  String get weeklyRank => 'ចំណាត់ថ្នាក់ប្រចាំសប្តាហ៍';

  @override
  String youAreRanked(int rank) {
    return 'អ្នកត្រូវបានចាត់ថ្នាក់ #$rank';
  }

  @override
  String get readingStats => 'ការអានស្ថិតិ';

  @override
  String get words => 'ពាក្យ';

  @override
  String get books => 'សៀវភៅ';

  @override
  String get points => 'ពិន្ទុ';

  @override
  String get streak => 'ស្ទ្រីក';

  @override
  String get badgeCollection => 'ការប្រមូលផ្លាកសញ្ញា';

  @override
  String get favGenres => 'ប្រភេទដែលចូលចិត្ត';

  @override
  String get viewTable => 'មើលតារាង';

  @override
  String get stories => 'រឿង';

  @override
  String get boards => 'ក្តារ';

  @override
  String get achievements => 'សមិទ្ធិផល';

  @override
  String get about => 'អំពី';

  @override
  String get addNewPhoto => 'បន្ថែមរូបថតថ្មី។';

  @override
  String get uploading => 'កំពុងបង្ហោះ...';

  @override
  String get boardEmpty => 'ក្រុមប្រឹក្សាទទេ';

  @override
  String get sharePhoto => 'ចែករំលែករូបថត';

  @override
  String get writeDescription => 'សរសេរការពិពណ៌នា...';

  @override
  String get fastUploadStarted => 'ការបង្ហោះលឿនបានចាប់ផ្តើម...';

  @override
  String get success => 'ជោគជ័យ!';

  @override
  String get deletePhotoWarning =>
      'រូបថតនេះនឹងត្រូវបានលុបជាអចិន្ត្រៃយ៍ពីក្តាររបស់អ្នក។';

  @override
  String get photoDeleted => 'រូបថតត្រូវបានលុប។';

  @override
  String get wordHunter => 'អ្នកប្រមាញ់ពាក្យ';

  @override
  String get chapterBeast => 'ជំពូក​សត្វ​សាហាវ';

  @override
  String get masterWriter => 'អ្នកនិពន្ធមេ';

  @override
  String get wordWizard => 'ពាក្យ WIZARD';

  @override
  String get commentator => 'អ្នកធ្វើអត្ថាធិប្បាយ';

  @override
  String get critic => 'រិះគន់';

  @override
  String get phenomenon => 'បាតុភូត';

  @override
  String get explorer => 'អ្នករុករក';

  @override
  String get streakCatcher => 'ស្ទ្រីកចាប់';

  @override
  String get librarian => 'បណ្ណារក្ស';

  @override
  String noStoriesInCat(String category) {
    return 'គ្មានរឿងនៅក្នុង \'$category\' ទេ។';
  }

  @override
  String get messages => 'សារ';

  @override
  String get noMessagesYet => 'មិនមានសារនៅឡើយទេ។';

  @override
  String get searchUser => 'ស្វែងរកអ្នកប្រើប្រាស់...';

  @override
  String get userNotFound => 'រកមិនឃើញអ្នកប្រើប្រាស់ទេ។';

  @override
  String get noChatHistory => 'គ្មានប្រវត្តិ។ ជំរាបសួរ! 👋';

  @override
  String get photoMessage => '📷 រូបថត';

  @override
  String get writeMessage => 'សរសេរសារ...';

  @override
  String get rooms => 'បន្ទប់';

  @override
  String get pinnedMessages => 'សារដែលបានខ្ទាស់';

  @override
  String slowModeHint(int count) {
    return 'របៀបយឺតសកម្ម (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'សារក្នុង $roomName...';
  }

  @override
  String get searchMessagesHint => 'ស្វែងរកក្នុងសារ...';

  @override
  String get channelType => 'ប្រភេទឆានែល';

  @override
  String get generalChannel => 'ទូទៅ (អ្នក​រាល់​គ្នា​អាច​បង្ហោះ)';

  @override
  String get announcementChannel => 'ប៉ុស្តិ៍ប្រកាស';

  @override
  String get onlyAdminsCanPost => 'មានតែអ្នកគ្រប់គ្រងទេដែលអាចបង្ហោះបាន។';

  @override
  String get channelName => 'ឈ្មោះឆានែល';

  @override
  String get readingBuddy => 'ការអានមិត្តភក្ដិ';

  @override
  String get matchModeClosed => 'បានបិទរបៀបការប្រកួត';

  @override
  String get matchModeDesc =>
      'បើកដំណើរការប្រព័ន្ធប្រកួត ដើម្បីជួបមនុស្សដែលកំពុងអានសៀវភៅដូចគ្នាជាមួយអ្នក។\n\nរូបថត និងចំណាប់អារម្មណ៍របស់អ្នកនឹងដើរតួជាកាតរបស់អ្នក។';

  @override
  String get startMatching => 'ចាប់ផ្តើមការផ្គូផ្គង';

  @override
  String get whoAreYouLookingFor => 'តើអ្នកកំពុងស្វែងរកអ្នកណា?';

  @override
  String get everyone => 'គ្រប់គ្នា';

  @override
  String get matchFound => '🔥រកឃើញហើយ!';

  @override
  String matchedWith(String name) {
    return 'អ្នកត្រូវគ្នាជាមួយ $name!';
  }

  @override
  String get startChattingDesc =>
      'អ្នកអាចចាប់ផ្តើមជជែកនៅក្នុងអេក្រង់ Messages ។';

  @override
  String get keepSwiping => 'បន្តអូស';

  @override
  String get writeMessageBtn => 'សរសេរសារ';

  @override
  String get noOneLeft => 'មិនមានការប្រកួតនៅសល់សម្រាប់ពេលនេះទេ។';

  @override
  String noOneInCat(String category) {
    return 'គ្មាននរណាម្នាក់បានរកឃើញនៅក្នុង $category ទេ។';
  }

  @override
  String get resetHistoryRetry => 'កំណត់ប្រវត្តិឡើងវិញ និងព្យាយាមម្តងទៀត';

  @override
  String get sameBookReason => 'ការអានសៀវភៅដូចគ្នា📖';

  @override
  String get commonInterestsReason => 'ចំណាប់អារម្មណ៍ទូទៅ🎭';

  @override
  String get discoverNewReason => 'ស្វែងរកមនុស្សថ្មី👋';

  @override
  String get myLibrary => 'បណ្ណាល័យរបស់ខ្ញុំ';

  @override
  String get downloads => 'ទាញយក';

  @override
  String get libraryEmpty => 'បណ្ណាល័យគឺទទេ។\nបន្ថែមរឿងពី Explore!';

  @override
  String get downloadsEmpty =>
      'គ្មានការទាញយកទេ។\nអ្នកអាចទាញយកពីព័ត៌មានលម្អិតរឿង។';

  @override
  String get deletingAllNotifications => 'កំពុងលុបការជូនដំណឹងទាំងអស់...';

  @override
  String get noNotificationsToDelete => 'មិនមានការជូនដំណឹងដើម្បីលុបទេ។';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'ការជូនដំណឹង $count ត្រូវបានលុប។';
  }

  @override
  String deleteError(String error) {
    return 'កំហុសក្នុងការលុប៖ $error';
  }

  @override
  String get notifications => 'ការជូនដំណឹង';

  @override
  String get deleteAllConfirm => 'លុបទាំងអស់។';

  @override
  String get deleteAllWarning =>
      'ការជូនដំណឹងទាំងអស់នឹងត្រូវបានលុប។ តើអ្នកប្រាកដទេ?';

  @override
  String get profileInfoMissing =>
      'បាត់ព័ត៌មានប្រវត្តិរូប។ កំហុសក្នុងការចុះឈ្មោះការជូនដំណឹង។';

  @override
  String get noNotifications => 'មិនមានការជូនដំណឹងនៅឡើយទេ។';

  @override
  String get newChapterPrefix => 'ជំពូកថ្មី៖';

  @override
  String get newInlineCommentTitle => 'មតិក្នុងអ៊ីនធឺណេតថ្មី💬';

  @override
  String commentedOnSelection(String name) {
    return '$name បានផ្តល់យោបល់លើការជ្រើសរើសរបស់អ្នក។';
  }

  @override
  String get deleteAccountWarning =>
      'ប្រសិនបើអ្នកចូលក្នុងរយៈពេល 30 ថ្ងៃ អ្នកអាចស្តារគណនីរបស់អ្នកឡើងវិញ។\nបន្ទាប់ពី 30 ថ្ងៃ ទិន្នន័យទាំងអស់នឹងត្រូវបានលុបជាអចិន្ត្រៃយ៍។';

  @override
  String get continueBtn => 'បន្ត';

  @override
  String get securityCheck => 'ការត្រួតពិនិត្យសុវត្ថិភាព';

  @override
  String get enterPasswordConfirm => 'សូមបញ្ចូលពាក្យសម្ងាត់ដើម្បីបញ្ជាក់។';

  @override
  String get verificationRequest => 'សំណើផ្ទៀងផ្ទាត់';

  @override
  String get verificationRequestDesc =>
      'តើអ្នកបញ្ជាក់ថាគណនីរបស់អ្នកគឺដើម និងគួរឱ្យកត់សម្គាល់ទេ?\n\nសំណើនឹងត្រូវបានបង្កើតនៅក្នុងផ្ទាំងគ្រប់គ្រង។';

  @override
  String get submitApplication => 'ដាក់ពាក្យស្នើសុំ';

  @override
  String get applicationSent => 'ពាក្យសុំត្រូវបានផ្ញើដោយជោគជ័យ!';

  @override
  String get verifiedAccount => 'គណនីដែលបានផ្ទៀងផ្ទាត់';

  @override
  String get applicationUnderReview => 'កម្មវិធីក្រោមការវាយតម្លៃ';

  @override
  String get requestVerification => 'ស្នើសុំការផ្ទៀងផ្ទាត់';

  @override
  String get account => 'គណនី';

  @override
  String get logout => 'ចេញ';

  @override
  String get codexStore => 'ហាង Codex 💎';

  @override
  String get webPaymentNotSupported => 'ការទូទាត់តាមគេហទំព័រមិនគាំទ្រទេ។';

  @override
  String get useMobileForCoins =>
      'សូមប្រើកម្មវិធីទូរស័ព្ទរបស់យើងដើម្បីទិញកាក់ ឬមើលការផ្សាយពាណិជ្ជកម្ម។';

  @override
  String get paymentFailed => 'ការទូទាត់បានបរាជ័យ។';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'ជោគជ័យ! $amount កាក់ត្រូវបានផ្ទុក។';
  }

  @override
  String get freeCoin => 'កាក់ឥតគិតថ្លៃ';

  @override
  String get watchAdEarnCoin => 'មើលការផ្សាយពាណិជ្ជកម្ម ទទួលបាន 1 កាក់!';

  @override
  String get watch => 'មើល';

  @override
  String get googlePlayPackages => 'កញ្ចប់ Google Play';

  @override
  String get appStorePackages => 'កញ្ចប់ App Store';

  @override
  String get productNotFound => 'រកមិនឃើញផលិតផល។';

  @override
  String get storeConnectionFailed => 'ការតភ្ជាប់ហាងបានបរាជ័យ។';

  @override
  String get leaderboard => 'តារាងពិន្ទុ🏆';

  @override
  String get metricWord => 'ពាក្យ';

  @override
  String get metricRating => 'ការវាយតម្លៃ';

  @override
  String get metricFollower => 'អ្នកដើរតាម';

  @override
  String shareImageText(String url) {
    return 'សូមពិនិត្យមើលវានៅលើកម្មវិធី Codex៖ $url';
  }

  @override
  String get ended => 'ចប់';

  @override
  String get continueReadingBtn => 'បន្តការអាន';

  @override
  String get newMatchGreeting => 'វាជាការប្រកួត! និយាយសួស្តី 👋';

  @override
  String get ongoing => 'កំពុងដំណើរការ';

  @override
  String get newStory => 'រឿងថ្មី។';

  @override
  String get categorySelectLabel => 'ការជ្រើសរើសប្រភេទ';

  @override
  String get youngAdult => 'មនុស្សពេញវ័យវ័យក្មេង';

  @override
  String get newAdult => 'មនុស្សពេញវ័យថ្មី។';

  @override
  String get adult => 'មនុស្សពេញវ័យ';

  @override
  String get createStoryTitle => 'បង្កើតរឿង';

  @override
  String get createButton => 'បង្កើត';

  @override
  String get coverSelect => 'ជ្រើសរើសគម្រប';

  @override
  String get pickCategory => 'ជ្រើសរើសប្រភេទ';

  @override
  String get addCharacterLabel => 'បន្ថែមតួអក្សរ';

  @override
  String get targetAudienceLabel => 'ទស្សនិកជនគោលដៅ';

  @override
  String get descriptionIntroLabel => 'សេចក្តីណែនាំ / ការពិពណ៌នា';

  @override
  String get aiIntroButton => 'សរសេរ Intro ជាមួយ AI';

  @override
  String get introHint => 'សូមណែនាំរឿងរបស់អ្នកដោយសង្ខេប...';

  @override
  String get addTagLabel => 'បន្ថែមស្លាក';

  @override
  String get copyrightsLabel => 'រក្សាសិទ្ធិ';

  @override
  String get copyrightTypeLabel => 'ប្រភេទរក្សាសិទ្ធិ';

  @override
  String get copyrightAcceptLabel => 'ខ្ញុំទទួលយកការរក្សាសិទ្ធិ និងច្បាប់។';

  @override
  String get searchHint => 'ស្វែងរកសៀវភៅ ប្រធានបទ ឬស្លាក...';

  @override
  String categorySearchHint(String categoryName) {
    return 'ស្វែងរកក្នុង $categoryName...';
  }

  @override
  String get works => 'ការងារ';

  @override
  String get woman => 'ស្ត្រី';

  @override
  String get man => 'បុរស';

  @override
  String get startChatting => 'ចាប់ផ្តើមជជែក';

  @override
  String get matchScreenTitle => 'អេក្រង់ផ្គូផ្គង';

  @override
  String get filter => 'តម្រង';

  @override
  String get noMatchesLeft => 'គ្មានការប្រកួតនៅសល់ទេ។';

  @override
  String noMatchesFilter(String gender) {
    return 'គ្មានការផ្គូផ្គងនៅក្នុង $gender';
  }

  @override
  String get resetHistory => 'កំណត់ប្រវត្តិឡើងវិញ';

  @override
  String get notSpecified => 'មិនបានបញ្ជាក់';

  @override
  String get catAction => 'សកម្មភាព';

  @override
  String get catSciFi => 'វិទ្យាសាស្ត្រ';

  @override
  String get catDystopia => 'ឌីស្តូបៀន';

  @override
  String get catFantasy => 'ស្រមើស្រមៃ';

  @override
  String get catTeen => 'រឿងប្រឌិតយុវវ័យ';

  @override
  String get catChickLit => 'ឈីកលីត';

  @override
  String get catThriller => 'រន្ធត់';

  @override
  String get catMystery => 'អាថ៌កំបាំង';

  @override
  String get catHorror => 'ភ័យរន្ធត់';

  @override
  String get catWerewolf => 'សត្វចចក';

  @override
  String get catNonFiction => 'មិនប្រឌិត';

  @override
  String get catHumor => 'កំប្លែង';

  @override
  String get catParanormal => 'មិនធម្មតា';

  @override
  String get catRomance => 'មនោសញ្ចេតនា';

  @override
  String get catSpiritual => 'ខាងវិញ្ញាណ';

  @override
  String get catPoetry => 'កំណាព្យ';

  @override
  String get catHistorical => 'រឿងប្រឌិតប្រវត្តិសាស្ត្រ';

  @override
  String get catVampire => 'បិសាច';

  @override
  String get catLiterary => 'ប្រឌិតអក្សរសាស្ត្រ';

  @override
  String get catFanfic => 'អ្នកគាំទ្រ';

  @override
  String get catDrama => 'ល្ខោន';

  @override
  String get catFuturistic => 'អនាគតនិយម';

  @override
  String get catClassics => 'បុរាណ';

  @override
  String get catBiography => 'ជីវប្រវត្តិ';

  @override
  String get catPhilosophy => 'ទស្សនវិជ្ជា';

  @override
  String get catNovella => 'ប្រលោមលោក';

  @override
  String get cantStopReading => 'មិនអាចបញ្ឈប់ការអានបានទេ។';

  @override
  String get home => 'ផ្ទះ';

  @override
  String get explore => 'រុករក';

  @override
  String get write => 'សរសេរ';

  @override
  String get library => 'បណ្ណាល័យ';

  @override
  String get profile => 'ប្រវត្តិរូប';

  @override
  String get writersOfTheWeek => 'អ្នកនិពន្ធប្រចាំសប្តាហ៍';

  @override
  String get downloaded => 'បានទាញយក';

  @override
  String get emptyLibrary => 'បណ្ណាល័យទទេ។ បន្ថែមរឿងថ្មីពី រុករក។';

  @override
  String get emptyDownloads => 'មិនទាន់បានទាញយករឿងនៅឡើយទេ។';

  @override
  String get sendTip => 'ផ្ញើព័ត៌មានជំនួយ';

  @override
  String get profileTitle => 'ប្រវត្តិរូប';

  @override
  String get followers => 'អ្នកតាមដាន';

  @override
  String get following => 'កំពុងតាម';

  @override
  String get readingLists => 'បណ្តុំ';

  @override
  String get aboutMe => 'អំពីខ្ញុំ';

  @override
  String get joined => 'បានចូលរួម';

  @override
  String get logOut => 'ចេញ';

  @override
  String get deleteAccount => 'លុបគណនី';

  @override
  String get noWorksYet => 'មិន​ទាន់​មាន​ការ​ចែក​រំលែក​ការងារ​នៅ​ឡើយ​ទេ។';

  @override
  String get noReadingLists => 'មិនទាន់បានបង្កើតបញ្ជីអាននៅឡើយទេ។';

  @override
  String get editProfileTitle => 'កែសម្រួលប្រវត្តិរូប';

  @override
  String get changeProfilePhoto => 'ផ្លាស់ប្តូររូបថតកម្រងព័ត៌មាន';

  @override
  String get changeCoverPhoto => 'ផ្លាស់ប្តូររូបថតគម្រប';

  @override
  String get enterUsername => 'បញ្ចូលឈ្មោះអ្នកប្រើប្រាស់';

  @override
  String get bioHint => 'រៀបរាប់​ខ្លួន​ឯង​យ៉ាង​ខ្លី...';

  @override
  String get websiteHint => 'គេហទំព័រ ឬបណ្តាញទំនាក់ទំនងសង្គម';

  @override
  String get locationHint => 'ទីក្រុង, ប្រទេស';

  @override
  String get saveChanges => 'រក្សាទុកការផ្លាស់ប្តូរ';

  @override
  String get profileUpdated => 'បានធ្វើបច្ចុប្បន្នភាពទម្រង់ដោយជោគជ័យ!';

  @override
  String get uploadingImage => 'កំពុងបង្ហោះរូបភាព...';

  @override
  String get imageUploadError => 'កំហុសក្នុងការបង្ហោះរូបភាព។';

  @override
  String get enterValidUrl => 'សូមបញ្ចូល URL ត្រឹមត្រូវ។';

  @override
  String get createdBoards => 'ក្រុមប្រឹក្សាភិបាលដែលបានបង្កើត';

  @override
  String get earnedBadges => 'ផ្លាកសញ្ញាដែលទទួលបាន';

  @override
  String get totalPoints => 'ពិន្ទុសរុប';

  @override
  String get userBio => 'ជីវប្រវត្តិអ្នកប្រើប្រាស់';

  @override
  String get noBadgesYet => 'មិនទាន់ទទួលបានស្លាកសញ្ញានៅឡើយទេ';

  @override
  String get supportButton => 'គាំទ្រ';

  @override
  String get sendGift => 'ផ្ញើអំណោយ';

  @override
  String get gift => 'អំណោយ';

  @override
  String get supportConfirmTitle => 'គាំទ្រអ្នកនិពន្ធ';

  @override
  String get supportConfirmMsg => 'តើអ្នកចង់ផ្ញើកាក់ដើម្បីគាំទ្ររឿងនេះទេ?';

  @override
  String get giftSentThanks => 'អរគុណសម្រាប់ការគាំទ្ររបស់អ្នក! 🎁';

  @override
  String get onlineStatus => 'អនឡាញ';

  @override
  String get offlineStatus => 'ក្រៅបណ្តាញ';

  @override
  String get typingStatus => 'កំពុងវាយ...';

  @override
  String lastSeen(String time) {
    return 'បានឃើញចុងក្រោយ៖ $time';
  }

  @override
  String get typeSomething => 'វាយអ្វីមួយ...';

  @override
  String get deleteChatTitle => 'លុបការជជែក';

  @override
  String get deleteChatConfirm =>
      'ការជជែកនេះនឹងត្រូវបានលុបជាអចិន្ត្រៃយ៍។ តើអ្នកប្រាកដទេ?';

  @override
  String get blockUserTitle => 'រារាំងអ្នកប្រើប្រាស់';

  @override
  String get blockUserConfirm =>
      'តើអ្នកប្រាកដថាចង់ទប់ស្កាត់អ្នកប្រើប្រាស់នេះទេ?';

  @override
  String get muteNotifications => 'បិទការជូនដំណឹង';

  @override
  String get unmuteNotifications => 'បើកការជូនដំណឹង';

  @override
  String get yesterday => 'ម្សិលមិញ';

  @override
  String get audioMessage => 'សារអូឌីយ៉ូ';

  @override
  String get videoMessage => 'វីដេអូ';

  @override
  String get fileMessage => 'ឯកសារ';

  @override
  String get markAllRead => 'សម្គាល់ទាំងអស់ថាបានអានហើយ។';

  @override
  String get clearAll => 'ជម្រះទាំងអស់។';

  @override
  String get notificationSettings => 'ការកំណត់ការជូនដំណឹង';

  @override
  String newFollowerNotif(String name) {
    return '$name បានចាប់ផ្តើមតាមអ្នក។';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name ចូលចិត្តរឿងរបស់អ្នក៖ $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name បានផ្តល់យោបល់លើរឿងរបស់អ្នក។';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'ជំពូកថ្មី។';
  }

  @override
  String get systemMessage => 'សារប្រព័ន្ធ';

  @override
  String get earlier => 'មុន។';

  @override
  String get newNotif => 'ថ្មី។';

  @override
  String get monthlyRank => 'ចំណាត់ថ្នាក់ប្រចាំខែ';

  @override
  String get allTimeRank => 'គ្រប់ពេលវេលា';

  @override
  String get topWriters => 'អ្នកនិពន្ធកំពូល';

  @override
  String get topReaders => 'អ្នកអានកំពូល';

  @override
  String get rankColumn => 'ចំណាត់ថ្នាក់';

  @override
  String get scoreColumn => 'ពិន្ទុ';

  @override
  String get userColumn => 'អ្នកប្រើប្រាស់';

  @override
  String get retention => 'ការរក្សាទុក';

  @override
  String get audience => 'ទស្សនិកជន';

  @override
  String get avgReadingTime => 'មធ្យម ពេលវេលាអាន';

  @override
  String get readerRetention => 'ការរក្សាអ្នកអាន';

  @override
  String get ageGroups => 'ក្រុមអាយុ';

  @override
  String get dailyReadsTitle => 'ការអានប្រចាំថ្ងៃ (14 ថ្ងៃចុងក្រោយ)';

  @override
  String get noDailyData => 'មិនមានទិន្នន័យប្រចាំថ្ងៃនៅឡើយទេ។';

  @override
  String get dailyDataDesc =>
      'អ្នកនឹងឃើញក្រាហ្វផ្អែកលើកាលបរិច្ឆេទនៅទីនេះនៅពេលអានចាប់ផ្តើម។';

  @override
  String get noReadingData => 'មិនមានទិន្នន័យអាននៅឡើយទេ។';

  @override
  String get readingDataDesc => 'ក្រាហ្វនឹងបង្ហាញនៅពេលអ្នកអានអានជំពូក។';

  @override
  String get realReadingStats => 'ស្ថិតិការអានពិតប្រាកដតាមជំពូក';

  @override
  String get noAudienceData => 'មិនមានទិន្នន័យទស្សនិកជនគ្រប់គ្រាន់ទេ។';

  @override
  String get audienceDataDesc => 'ទិន្នន័យនឹងបង្ហាញនៅពេលទស្សនិកជនកើនឡើង។';

  @override
  String get writerSubscription => 'ការជាវអ្នកនិពន្ធ';

  @override
  String get subscribe => 'ជាវ';

  @override
  String get subscribed => 'បានជាវ';

  @override
  String subscriptionInfo(int amount) {
    return 'ការជាវ៖ $amount កាក់ / ខែ';
  }

  @override
  String get subscribeConfirm => 'តើអ្នកចង់ជាវទេ?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'គាំទ្រអ្នកនិពន្ធ $name ដោយជាវប្រចាំខែ។\n\nតម្លៃ៖ $name កាក់';
  }

  @override
  String get insufficientCoinsSub => 'សមតុល្យមិនគ្រប់គ្រាន់។ ទៅហាង?';

  @override
  String get subscriptionSuccess => 'បានជាវដោយជោគជ័យ!';

  @override
  String get subscriptionRevenue => 'ទទួលបានអត្ថប្រយោជន៍ពីចំណូល';

  @override
  String get shareQuote => 'ចែករំលែកសម្រង់';

  @override
  String get shareAsImage => 'ចែករំលែកជារូបភាព';

  @override
  String get shareOnInstagram => 'ចែករំលែក';

  @override
  String quoteFromStory(String storyTitle) {
    return 'ដកស្រង់ពី $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ដើម';

  @override
  String get subscriptionApply => 'កម្មវិធី​អ្នក​និពន្ធ​អ្នក​ជាវ';

  @override
  String get subscriptionActive => 'ការជាវសកម្ម';

  @override
  String get subscriptionPending => 'ការជាវកម្មវិធីកំពុងរង់ចាំ';

  @override
  String get subscriptionDialogTitle => 'កម្មវិធីជាវ';

  @override
  String get subscriptionRequirementMsg =>
      'ដើម្បីទទួលបានប្រាក់ចំណូល និងបើកការជាវ អ្នកត្រូវតែជួប៖';

  @override
  String get subscriptionRequirement1 => 'បោះពុម្ពសៀវភៅយ៉ាងហោចណាស់ 1 ក្បាល';

  @override
  String get subscriptionRequirement2 => 'ការអានសរុប 10,000';

  @override
  String get verificationRequirement3 => 'អ្នកតាមដាន 1,000';

  @override
  String get verificationRequirementMsg =>
      'សម្រាប់ផ្លាកសញ្ញាដែលបានផ្ទៀងផ្ទាត់ (សញ្ញាពណ៌ខៀវ) អ្នកត្រូវតែជួប៖';

  @override
  String get verificationApply => 'កម្មវិធីផ្ទៀងផ្ទាត់គណនី';

  @override
  String get verificationPending => 'ពាក្យសុំផ្ទៀងផ្ទាត់កំពុងរង់ចាំ';

  @override
  String get verificationActive => 'គណនីដែលបានផ្ទៀងផ្ទាត់';

  @override
  String get sendApplication => 'ដាក់ពាក្យស្នើសុំ';

  @override
  String get cleanupFeatured => 'សម្អាតធាតុមិនត្រឹមត្រូវ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'បានសម្អាត $count ធាតុមិនត្រឹមត្រូវ។';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'ជាវ $name!';
  }

  @override
  String get subscribeBenefit =>
      'ចូលប្រើខ្លឹមសារផ្តាច់មុខ និងគាំទ្រអ្នកនិពន្ធរបស់អ្នក។';

  @override
  String get startSubscription => 'ចាប់ផ្តើមការជាវ';

  @override
  String get searchPlaceholder => 'ស្វែងរកសៀវភៅ ឬអ្នកនិពន្ធ...';

  @override
  String get noResultsFound => 'រកមិនឃើញលទ្ធផលទេ។';

  @override
  String get offlineSyncError => 'ការធ្វើសមកាលកម្មទិន្នន័យក្រៅបណ្តាញបានបរាជ័យ។';

  @override
  String get minWithdrawLimit => 'ដែនកំណត់ដកអប្បបរមា';

  @override
  String get minWithdrawLimitShort => 'នាទី ដក';

  @override
  String get insufficientLimit => 'ដែនកំណត់មិនគ្រប់គ្រាន់';

  @override
  String get giftAndSales => 'អំណោយ & ការលក់ជំពូក';

  @override
  String get subscriptionEarnings => 'ចំណូលពីការជាវ';

  @override
  String get grossEarnings => 'ប្រាក់ចំណូលសរុប៖';

  @override
  String get deductionRate => 'អត្រាកាត់ប្រាក់៖';

  @override
  String get netEarnings => 'ប្រាក់ចំណូលសុទ្ធ៖';

  @override
  String get subscriptionIncome => 'ប្រាក់ចំណូលនៃការជាវ';

  @override
  String get chapterSaleIncome => 'ជំពូក​ចំណូល​ពី​ការ​លក់';

  @override
  String get unknownReader => 'អ្នកអានមិនស្គាល់';

  @override
  String get globalPaymentInfo => 'លេខសម្គាល់ Swift / Payoneer / Wallet';

  @override
  String get sponsoredAd => 'ឧបត្ថម្ភការផ្សាយពាណិជ្ជកម្ម';

  @override
  String get adDescription => 'លុបការផ្សាយពាណិជ្ជកម្មដោយទទួលបាន Premium!';

  @override
  String get lookNow => 'ពិនិត្យឥឡូវនេះ';

  @override
  String crossedPathMsg(String roadName) {
    return 'អ្នកបានឆ្លងកាត់ផ្លូវនៅ $roadName';
  }

  @override
  String get reportUser => 'រាយការណ៍អ្នកប្រើប្រាស់';

  @override
  String get reportReasonDesc => 'សូមបញ្ជាក់ហេតុផលរបស់អ្នក៖';

  @override
  String get reason => 'ហេតុផល...';

  @override
  String get userUnblocked => 'អ្នកប្រើប្រាស់ត្រូវបានដោះសោ។';

  @override
  String get youBlockedThisUser =>
      'អ្នកបានទប់ស្កាត់អ្នកប្រើប្រាស់នេះ។ មិនអាចផ្ញើសារបានទេ។';

  @override
  String get editMessage => 'កែសម្រួល';

  @override
  String get deleteMessage => 'លុបសារ';

  @override
  String get replyMessage => 'ឆ្លើយតប';

  @override
  String get messageDeleted => 'សារនេះត្រូវបានលុប';

  @override
  String get messageEdited => '(កែសម្រួល)';

  @override
  String get you => 'អ្នក';

  @override
  String get privacyPolicyTitle => 'គោលការណ៍ឯកជនភាព';

  @override
  String get termsOfUseTitle => 'ល័ក្ខខ័ណ្ឌនៃការប្រើប្រាស់';

  @override
  String get privacyPolicyContent =>
      'គោលការណ៍ឯកជនភាព និងការការពារទិន្នន័យ\nអាប់ដេតចុងក្រោយ៖ ថ្ងៃទី 27 ខែធ្នូ ឆ្នាំ 2025\n\n1. ការណែនាំ\nCodex (\"កម្មវិធី\", \"យើង\") ប្តេជ្ញាការពារភាពឯកជនរបស់អ្នកប្រើប្រាស់របស់យើង (\"អ្នកប្រើប្រាស់\", \"អ្នក\")។ គោលការណ៍ឯកជនភាពនេះពន្យល់លម្អិតអំពីរបៀបដែលទិន្នន័យផ្ទាល់ខ្លួនរបស់អ្នកត្រូវបានប្រមូល ដំណើរការ រក្សាទុក និងចែករំលែកនៅពេលអ្នកប្រើកម្មវិធីទូរស័ព្ទរបស់យើង។\n\n2. ទិន្នន័យត្រូវបានប្រមូល\nដើម្បីផ្តល់ និងកែលម្អសេវាកម្មរបស់យើង យើងប្រមូលប្រភេទទិន្នន័យខាងក្រោម៖\n\nA. ព័ត៌មានដែលអ្នកផ្តល់៖\n• ព័ត៌មានគណនី៖ អាសយដ្ឋានអ៊ីមែល ឈ្មោះអ្នកប្រើប្រាស់ ពាក្យសម្ងាត់ (បានអ៊ិនគ្រីប) និងរូបថតប្រវត្តិរូបដែលបានផ្ដល់ឱ្យក្នុងអំឡុងពេលចុះឈ្មោះ។\n• មាតិកាអ្នកប្រើប្រាស់ (UGC)៖ រឿងរ៉ាវដែលបានសរសេរ សៀវភៅ ខ្លឹមសារជំពូក មតិយោបល់ មតិក្នុងជួរ និងបញ្ជីអានដែលបានបង្កើត។\n• ការទំនាក់ទំនង៖ ការឆ្លើយឆ្លងជាមួយក្រុមគាំទ្ររបស់យើង។\n\nខ. ប្រមូលព័ត៌មានដោយស្វ័យប្រវត្តិ៖\n• ព័ត៌មានឧបករណ៍៖ ម៉ូដែលឧបករណ៍ កំណែប្រព័ន្ធប្រតិបត្តិការ ការកំណត់អត្តសញ្ញាណឧបករណ៍ពិសេស (លេខសម្គាល់ឧបករណ៍) អាសយដ្ឋាន IP ។\n• ទិន្នន័យការប្រើប្រាស់៖ រយៈពេលអាន ទំព័រដែលបានមើល ការចុច អន្តរកម្ម និងប្រវត្តិរុករកក្នុងកម្មវិធី។\n• ទិន្នន័យទីតាំង៖ ទិន្នន័យទីតាំងទូទៅ (កម្រិតប្រទេស/ទីក្រុង) អាចត្រូវបានប្រើប្រាស់សម្រាប់ការវិភាគ (មិនមានការតាមដាន GPS ច្បាស់លាស់ទេ)។\n\n3. គោលបំណងនៃការប្រើប្រាស់ទិន្នន័យ\nយើងប្រើប្រាស់ទិន្នន័យដែលប្រមូលបានសម្រាប់គោលបំណងដូចខាងក្រោម៖\n• ការផ្តល់សេវា៖ ដើម្បីផ្តល់មុខងារស្នូល (ការអាន/សរសេររឿង)។\n• ការកំណត់ផ្ទាល់ខ្លួន៖ ដើម្បីណែនាំសៀវភៅដែលសមស្របនឹងចំណាប់អារម្មណ៍របស់អ្នក និងបង្ហាញការផ្សាយពាណិជ្ជកម្មដែលពាក់ព័ន្ធ។\n• សុវត្ថិភាព៖ ដើម្បីការពារការក្លែងបន្លំ រារាំងខ្លឹមសារសារឥតបានការ និងការចូលប្រើគណនីមានសុវត្ថិភាព។\n• ការវិភាគ៖ ដើម្បីវាស់ស្ទង់ការអនុវត្តកម្មវិធី និងជួសជុលកំហុស។\n• កាតព្វកិច្ចផ្លូវច្បាប់៖ ដើម្បីឆ្លើយតបទៅនឹងសំណើផ្លូវច្បាប់។\n\n4. សេវាកម្មភាគីទីបី និងការចែករំលែក\nទិន្នន័យរបស់អ្នកអាចត្រូវបានចែករំលែកជាមួយអ្នកផ្តល់សេវាភាគីទីបីដែលគួរឱ្យទុកចិត្តខាងក្រោមសម្រាប់ប្រតិបត្តិការកម្មវិធី៖\n\n• Google Firebase៖\n  - ការផ្ទៀងផ្ទាត់អត្តសញ្ញាណ៖ សម្រាប់ការផ្ទៀងផ្ទាត់អត្តសញ្ញាណប្រកបដោយសុវត្ថិភាព។\n  - Firestore & Storage៖ ដើម្បីរក្សាទុកទិន្នន័យ និងរូបភាពរបស់អ្នកនៅក្នុងពពក។\n  - វិភាគ៖ ដើម្បីវិភាគស្ថិតិប្រើប្រាស់ដោយអនាមិក។\n  - Crashlytics៖ ដើម្បីពិនិត្យមើលរបាយការណ៍គាំងកម្មវិធី។\n\n• Google AdMob៖\n  - ប្រើឧបករណ៍កំណត់អត្តសញ្ញាណ (លេខសម្គាល់ការផ្សាយពាណិជ្ជកម្ម) ដើម្បីបម្រើការផ្សាយពាណិជ្ជកម្មផ្ទាល់ខ្លួននៅក្នុងកម្មវិធី។\n\n5. សុវត្ថិភាពទិន្នន័យ\nទិន្នន័យរបស់អ្នកត្រូវបានការពារដោយពិធីការសុវត្ថិភាពស្តង់ដារឧស្សាហកម្ម (ការអ៊ិនគ្រីប SSL/TLS) និងត្រូវបានរក្សាទុកនៅលើម៉ាស៊ីនមេ Firebase ដែលមានសុវត្ថិភាព។ ទោះជាយ៉ាងណាក៏ដោយ គ្មានការបញ្ជូនតាមអ៊ីនធឺណិតអាចធានាបាន 100% នោះទេ។\n\n6. ភាពឯកជនរបស់កុមារ\nកម្មវិធីរបស់យើងមិនមានបំណងសម្រាប់កុមារអាយុក្រោម 13 ឆ្នាំទេ។ ប្រសិនបើយើងរកឃើញថាយើងបានប្រមូលទិន្នន័យផ្ទាល់ខ្លួនដោយចេតនាពីក្មេងអាយុក្រោម 13 ឆ្នាំ យើងនឹងលុបវាភ្លាមៗ។\n\n7. ការលុបទិន្នន័យ (ការលុបគណនី)\nអ្នកប្រើប្រាស់អាចលុបគណនីរបស់ពួកគេជាអចិន្ត្រៃយ៍ និងទិន្នន័យផ្ទាល់ខ្លួនទាំងអស់បានគ្រប់ពេលដោយប្រើជម្រើស \"លុបគណនី\" នៅក្នុងការកំណត់។ ដំណើរការលុបមិនអាចត្រឡប់វិញបានទេ ហើយខ្លឹមសារទាំងអស់ (រឿង មតិយោបល់) ត្រូវបានយកចេញពីមូលដ្ឋានទិន្នន័យ ឬអនាមិក។\n\n8. ទាក់ទងយើង\nប្រសិនបើអ្នកមានសំណួរអំពីគោលការណ៍នេះ សូមទាក់ទងមកយើងខ្ញុំ៖\nអ៊ីមែល៖ hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'ល័ក្ខខ័ណ្ឌនៃការប្រើប្រាស់ (EULA)\nអាប់ដេតចុងក្រោយ៖ ថ្ងៃទី 27 ខែធ្នូ ឆ្នាំ 2025\n\n1. ភាគី និងការទទួលយក\nល័ក្ខខ័ណ្ឌនៃការប្រើប្រាស់ទាំងនេះគឺជាកិច្ចសន្យាដែលចងភ្ជាប់រវាងនរណាម្នាក់ដែលទាញយក និងប្រើប្រាស់កម្មវិធី Codex (\"អ្នកប្រើប្រាស់\") និង Codex (\"ក្រុមហ៊ុន\")។ ដោយប្រើកម្មវិធី អ្នកយល់ព្រមនឹងលក្ខខណ្ឌទាំងនេះ។\n\n2. សុវត្ថិភាពគណនី\n• អ្នកប្រើប្រាស់ទទួលខុសត្រូវផ្ទាល់ចំពោះសុវត្ថិភាពគណនីរបស់ពួកគេ។\n• ការចែករំលែកពាក្យសម្ងាត់ត្រូវបានហាមឃាត់យ៉ាងតឹងរ៉ឹង។\n• ការបង្កើតគណនីជំនួសអ្នកដទៃ ឬគណនីក្លែងបន្លំមិនត្រូវបានអនុញ្ញាតទេ។\n\n3. គោលនយោបាយខ្លឹមសារ និងអាកប្បកិរិយារបស់អ្នកប្រើ (UGC)\nCodex អនុញ្ញាតឱ្យអ្នកប្រើប្រាស់ផលិតមាតិកា។ សកម្មភាពខាងក្រោមត្រូវបានហាមឃាត់យ៉ាងតឹងរ៉ឹង ហើយនឹងបណ្តាលឱ្យមានការបិទគណនីជាអចិន្ត្រៃយ៍ (ហាមឃាត់)៖\n\nក. មាតិកាហាមឃាត់៖\n• ពាក្យស្អប់ខ្ពើម៖ ការរើសអើង និងការប្រមាថដោយផ្អែកលើពូជសាសន៍ សាសនា ភេទ ទំនោរផ្លូវភេទ ឬជនជាតិដើម។\n• អំពើហឹង្សា និងការគំរាមកំហែង៖ ការគំរាមកំហែង ការយាយី ការលើកទឹកចិត្តដល់ការធ្វើអត្តឃាត ឬអត្ថបទដែលមានអំពើហិង្សាខ្លាំង។\n• រូបភាពអាសអាភាស៖ សម្ភារៈផ្លូវភេទច្បាស់លាស់ និងខ្លឹមសារណាមួយដែលពាក់ព័ន្ធនឹងការរំលោភបំពានលើកុមារ។\n• សកម្មភាពខុសច្បាប់៖ ការជួញដូរគ្រឿងញៀន ការលក់អាវុធ ឬការញុះញង់ឱ្យប្រព្រឹត្តបទឧក្រិដ្ឋ។\n\nខ. សារឥតបានការ និងឧបាយកល៖\n• មតិច្រំដែល ការរាប់អានក្លែងក្លាយ ឬការរៀបចំប្រព័ន្ធ។\n\n4. កម្មសិទ្ធិបញ្ញា និងកម្មសិទ្ធិបញ្ញា\n• សិទ្ធិអ្នកនិពន្ធ៖ ការរក្សាសិទ្ធិនៃរឿង និងសៀវភៅដែលសរសេរនៅលើ Codex ជាកម្មសិទ្ធិរបស់អ្នក 100% ។ Codex អះអាងថាគ្មានកម្មសិទ្ធិលើការងាររបស់អ្នកទេ។\n• ការផ្តល់អាជ្ញាប័ណ្ណ៖ តាមរយៈការបង្ហោះខ្លឹមសារទៅក្នុងកម្មវិធី អ្នកផ្តល់ឱ្យ Codex នូវអាជ្ញាប័ណ្ណឥតគិតថ្លៃទូទាំងពិភពលោក ដើម្បីបង្ហាញ ផ្សព្វផ្សាយ ផ្សព្វផ្សាយ និងរក្សាទុកមាតិកានេះនៅក្នុងកម្មវិធី។\n• ការរំលោភលើសិទ្ធិអ្នកនិពន្ធ៖ ការចម្លងស្នាដៃរបស់អ្នកដទៃដោយគ្មានការអនុញ្ញាត (ការលួចចម្លង) ត្រូវបានហាមឃាត់។ ខ្លឹមសារដែលបំពាននឹងត្រូវបានយកចេញ ហើយគណនីរបស់អ្នកប្រព្រឹត្តល្មើសម្តងទៀតនឹងត្រូវបិទ។\n\n5. ការជាវ និងផលិតផលនិម្មិត (កាក់)\n• ប្រព័ន្ធកាក់៖ \"កាក់\" ដែលបានទិញក្នុងកម្មវិធីគឺជាផលិតផលនិម្មិត និងមិនមែនជារូបិយប័ណ្ណពិតនោះទេ។\n• គោលការណ៍បង្វិលសង៖ ដោយសារលក្ខណៈនៃទំនិញឌីជីថល ការទិញកាក់មិនអាចដកវិញបានទេ។\n• គំរូប្រាក់ចំណូល៖ អ្នកនិពន្ធអាចស្នើសុំការទូទាត់ដែលរកបានតាមរយៈប្រព័ន្ធជាវនៅក្នុងច្បាប់ និងកម្រិតកំណត់ដោយ Codex ។\n\n6. ការបដិសេធ\nកម្មវិធីត្រូវបានផ្តល់ជូន \"AS IS\" ។ Codex មិនធានាប្រតិបត្តិការគ្មានការរំខាន ឬគ្មានកំហុស ឬការការពារទិន្នន័យប្រឆាំងនឹងការបាត់បង់ទាំងអស់។ Codex មិនទទួលខុសត្រូវចំពោះមាតិកាដែលចែករំលែកដោយអ្នកប្រើប្រាស់ទេ។\n\n7. ការផ្លាស់ប្តូរ\nCodex រក្សាសិទ្ធិដើម្បីធ្វើបច្ចុប្បន្នភាពលក្ខខណ្ឌទាំងនេះនៅពេលណាក៏បាន។ ការផ្លាស់ប្តូរសំខាន់ៗនឹងត្រូវបានជូនដំណឹងនៅក្នុងកម្មវិធី។';

  @override
  String get genreTraveler => 'ប្រភេទអ្នកដំណើរ';

  @override
  String get marathonRunner => 'អ្នករត់ម៉ារ៉ាតុង';

  @override
  String get speedReader => 'កម្មវិធីអានល្បឿន';

  @override
  String get libraryWorm => 'ដង្កូវបណ្ណាល័យ';

  @override
  String get loyalReader => 'អ្នកអានស្មោះត្រង់';

  @override
  String get consistencyKing => 'ស្តេច​សម​ស្រប​';

  @override
  String get bestSeller => 'អ្នកលក់ល្អបំផុត';

  @override
  String get lordOfWords => 'ព្រះអម្ចាស់នៃពាក្យ';

  @override
  String get firstStep => 'ជំហានដំបូង';

  @override
  String get sharer => 'អ្នកចែករំលែក';

  @override
  String get patron => 'អ្នកឧបត្ថម្ភ';

  @override
  String get founder => 'សមាជិកស្ថាបនិក';

  @override
  String get level => 'កម្រិត';

  @override
  String get locked => 'ចាក់សោ';

  @override
  String get writersOfTheDay => 'អ្នកនិពន្ធនៃថ្ងៃ';

  @override
  String get noCommentsYet => 'មិនទាន់មានយោបល់នៅឡើយទេ។';

  @override
  String get storyWorld => 'ពិភពរឿង';

  @override
  String get exploreStoryWorld => 'រុករកពិភពរឿង';

  @override
  String get worldAndGlossary => 'ពិភពលោក និងសទ្ទានុក្រម';

  @override
  String get timeline => 'បន្ទាត់ពេលវេលា';

  @override
  String get addCharacter => 'បន្ថែមតួអក្សរ';

  @override
  String get editCharacter => 'កែសម្រួលតួអក្សរ';

  @override
  String get charNameLabel => 'ឈ្មោះ';

  @override
  String get charRoleLabel => 'តួនាទី (ឧទាហរណ៍៖ តួឯក)';

  @override
  String get charDescLabel => 'លក្ខណៈ/បុគ្គលិកលក្ខណៈ';

  @override
  String get noCharactersYet => 'មិនទាន់មានតួអក្សរបន្ថែមទេ។';

  @override
  String get unnamed => 'គ្មានឈ្មោះ';

  @override
  String get newEntry => 'ធាតុចូលថ្មី។';

  @override
  String get termNameLabel => 'ឈ្មោះពាក្យ';

  @override
  String get descriptionLabel => 'ការពិពណ៌នា';

  @override
  String get typeLocation => 'ទីតាំង';

  @override
  String get typeTerm => 'រយៈពេល';

  @override
  String get typeLocationLabel => 'ទីតាំង';

  @override
  String get typeTermLabel => 'រយៈពេល';

  @override
  String get typeItem => 'ធាតុ';

  @override
  String get typeMagic => 'វេទមន្ត';

  @override
  String get noDescription => 'គ្មានការពិពណ៌នាទេ។';

  @override
  String get addEvent => 'បន្ថែមព្រឹត្តិការណ៍';

  @override
  String get eventHint => 'ព័ត៌មានជំនួយព្រឹត្តិការណ៍';

  @override
  String get addToPlaylist => 'បន្ថែមទៅបញ្ជី';

  @override
  String get createPlaylist => 'បង្កើតបញ្ជីថ្មី។';

  @override
  String get playlistNameHint => 'បញ្ជីឈ្មោះ (ឧទាហរណ៍៖ រឿងភ័យរន្ធត់ល្អបំផុត)';

  @override
  String get noPlaylists => 'អ្នកមិនមានបញ្ជីទេ។';

  @override
  String get noPublicPlaylists =>
      'មិនមានបញ្ជីសាធារណៈសម្រាប់អ្នកប្រើប្រាស់នេះទេ។';

  @override
  String get addedToPlaylist => 'បានបន្ថែមទៅក្នុងបញ្ជី';

  @override
  String get removedFromPlaylist => 'បានដកចេញពីបញ្ជី';

  @override
  String get deletePlaylistQuestion => 'តើអ្នកប្រាកដថាចង់លុបបញ្ជីនេះទេ?';

  @override
  String get discussionTitle => 'ការពិភាក្សា';

  @override
  String get discussionPlaceholder => 'ចែករំលែកគំនិតរបស់អ្នក...';

  @override
  String get globalFeed => 'សកល';

  @override
  String get followingFeed => 'កំពុងតាម';

  @override
  String get repost => 'ផ្សាយឡើងវិញ';

  @override
  String get reply => 'ឆ្លើយតប';

  @override
  String get loadMore => 'ផ្ទុកបន្ថែម';

  @override
  String characterLimit(int count) {
    return 'នៅសល់៖ $count';
  }

  @override
  String get reposted => 'ផ្សាយឡើងវិញ';

  @override
  String get discussionDetailTitle => 'ការពិភាក្សាលម្អិត';

  @override
  String get discussionDeleted => 'ការពិភាក្សានេះត្រូវបានលុប។';

  @override
  String get commentsTitle => 'មតិយោបល់';

  @override
  String get noComments => 'មិនទាន់មានយោបល់នៅឡើយទេ។';

  @override
  String get writeComment => 'សរសេរមតិ...';

  @override
  String replyingTo(String userName) {
    return 'ឆ្លើយតបទៅ $userName';
  }

  @override
  String get hintReply => 'សរសេរឆ្លើយតប...';

  @override
  String get hintComment => 'សរសេរមតិ...';

  @override
  String get selectStory => 'ជ្រើសរើសរឿង';

  @override
  String get searchBook => 'ស្វែងរកសៀវភៅ...';

  @override
  String get noResults => 'គ្មានលទ្ធផល។';

  @override
  String get anonymous => 'អនាមិក';

  @override
  String get emptyFollowing => 'អត្ថបទបន្ទាប់គឺទទេ។';

  @override
  String get quoteShared => 'សម្រង់ចែករំលែក!';

  @override
  String get quote => 'សម្រង់';

  @override
  String get quoteSubtitle => 'ចែករំលែកជាមួយមតិយោបល់';

  @override
  String get reportReason => 'រាយការណ៍ពីមូលហេតុ...';

  @override
  String get writeSomething => 'សរសេរអ្វីមួយ...';

  @override
  String get authorLabel => 'អ្នកនិពន្ធ';

  @override
  String get readButton => 'អាន';

  @override
  String shareText(String content) {
    return '$content \n\nចែករំលែកនៅលើកម្មវិធី Codex ។';
  }

  @override
  String get timeJustNow => 'ឥឡូវនេះ';

  @override
  String timeMinutes(int count) {
    return '$count នាទីមុន។';
  }

  @override
  String timeHours(int count) {
    return '$count ម៉ោងមុន។';
  }

  @override
  String timeDays(int count) {
    return '$count ថ្ងៃមុន។';
  }

  @override
  String get popularSearches => 'ការស្វែងរកពេញនិយម';

  @override
  String get discussionsTab => 'ការពិភាក្សា';

  @override
  String get booksTab => 'សៀវភៅ';

  @override
  String get noDiscussionFound => 'រកមិនឃើញការពិភាក្សាដែលត្រូវគ្នា។';

  @override
  String get incomeSection => 'ចំណូល';

  @override
  String get blockUser => 'អ្នកប្រើប្រាស់ដែលត្រូវបានរារាំង';

  @override
  String get noBlockedUsers => 'គ្មានអ្នកប្រើប្រាស់ដែលត្រូវបានរារាំងទេ។';

  @override
  String get unblockSuccess => 'អ្នកប្រើប្រាស់ត្រូវបានដោះសោ។';

  @override
  String get userBlocked => 'អ្នកប្រើប្រាស់ត្រូវបានរារាំង';

  @override
  String get reportSent => 'បានផ្ញើរបាយការណ៍។';

  @override
  String get userBlockedDescription =>
      'អ្នកមិនអាចមើលកម្រងព័ត៌មាននេះបានទេ ដោយសារអ្នកបានទប់ស្កាត់អ្នកប្រើប្រាស់នេះ។';

  @override
  String get unblockUserCapital => 'ដោះសោ';

  @override
  String get addToList => 'បន្ថែមទៅបញ្ជី';

  @override
  String get createNewList => 'បង្កើតបញ្ជីថ្មី។';

  @override
  String get listNameHint => 'បញ្ជីឈ្មោះ (ឧទាហរណ៍៖ រឿងសោកសៅ)';

  @override
  String get noListsYet => 'អ្នកមិនទាន់មានបញ្ជីឈ្មោះនៅឡើយទេ។';

  @override
  String get untitledList => 'បញ្ជីគ្មានចំណងជើង';

  @override
  String get seeAll => 'មើលទាំងអស់។';

  @override
  String get noTrendingTags => 'មិនទាន់មានស្លាកដែលកំពុងពេញនិយមនៅឡើយ';

  @override
  String get quickSearch => 'ស្វែងរករហ័ស';

  @override
  String get trendingTitle => 'និន្នាការសម្រាប់អ្នក';

  @override
  String get confirmPassword => 'បញ្ជាក់ពាក្យសម្ងាត់ថ្មី។';

  @override
  String get passwordsDoNotMatch => 'ពាក្យសម្ងាត់មិនត្រូវគ្នាទេ។';

  @override
  String get usernameAlreadyExists =>
      'ឈ្មោះអ្នកប្រើត្រូវបានយករួចហើយ សូមសាកល្បងមួយផ្សេងទៀត។';

  @override
  String get googleAccountRestored => 'គណនីចាស់បានស្ដារឡើងវិញដោយជោគជ័យ។';

  @override
  String get ageRequiredForGoogle => 'សូមជ្រើសរើសថ្ងៃខែឆ្នាំកំណើត ដើម្បីបន្ត។';

  @override
  String get emailAlreadyInUse => 'អ៊ីមែលត្រូវបានប្រើប្រាស់រួចហើយ។';

  @override
  String get weakPassword => 'ពាក្យសម្ងាត់ខ្សោយពេក។';

  @override
  String get passwordWrong => 'ពាក្យសម្ងាត់មិនត្រឹមត្រូវ';

  @override
  String get logoutConfirmation => 'តើ​អ្នក​ប្រាកដ​ជា​ចង់​ចេញ?';

  @override
  String get pioneerBadge => 'អ្នកត្រួសត្រាយ';

  @override
  String get pioneerBadgeDesc => 'សមាជិកដំបូងនៃ Codex';

  @override
  String registrationRank(int rank) {
    return 'ចំណាត់ថ្នាក់នៃការចុះឈ្មោះ៖ $rank';
  }

  @override
  String get verifiedBadge => 'ផ្ទៀងផ្ទាត់';

  @override
  String get verifiedBadgeDesc => 'អ្នកនិពន្ធដែលបានផ្ទៀងផ្ទាត់';

  @override
  String get wordHunterDesc => 'បានរកឃើញ 10,000 ពាក្យ';

  @override
  String get chapterBeastDesc => 'អាន 50 ជំពូក';

  @override
  String get genreTravelerDesc => 'អានជា 5 ប្រភេទផ្សេងគ្នា';

  @override
  String get marathonRunnerDesc => 'អានរយៈពេល 3 ម៉ោងមិនឈប់';

  @override
  String get speedReaderDesc => 'សៀវភៅមួយក្បាលបានបញ្ចប់ក្នុងមួយថ្ងៃ';

  @override
  String get libraryWormDesc => 'បានបន្ថែមសៀវភៅចំនួន 20 ក្បាលទៅក្នុងបណ្ណាល័យ';

  @override
  String get loyalReaderDesc => 'ចូល 7 ថ្ងៃជាប់គ្នា។';

  @override
  String get consistencyKingDesc => 'សរសេររាល់ថ្ងៃរយៈពេលមួយខែ';

  @override
  String get bestSellerDesc => 'បានឈានដល់អ្នកអាន 1,000';

  @override
  String get lordOfWordsDesc => 'បានសរសេរជាង 100,000 ពាក្យ';

  @override
  String get firstStepDesc => 'បានបោះពុម្ពរឿងដំបូង';

  @override
  String get sharerDesc => 'ចែករំលែករឿងចំនួន 10 ជាមួយមិត្តភក្តិ';

  @override
  String get patronDesc => 'បានគាំទ្រអ្នកនិពន្ធជាមួយកាក់';

  @override
  String get founderDesc => 'សមាជិកម្នាក់ក្នុងចំណោម 100 នាក់ដំបូង';

  @override
  String get like => 'ចូលចិត្ត';

  @override
  String get nope => 'ទេ';

  @override
  String get superLike => 'ចូលចិត្តខ្លាំង';

  @override
  String get swipeLimitReached => 'ឈានដល់ដែនកំណត់អូសប្រចាំថ្ងៃ!';

  @override
  String get hour => 'ម៉ោង';

  @override
  String get minute => 'នាទី';

  @override
  String get second => 'វិ';

  @override
  String get charImageLabel => 'រូបភាពតួអក្សរ';

  @override
  String get editEntry => 'កែសម្រួលធាតុ';

  @override
  String get type => 'ប្រភេទ';

  @override
  String get noEntriesYet => 'មិនមានធាតុចូលនៅឡើយទេ។';

  @override
  String get editEvent => 'កែសម្រួលព្រឹត្តិការណ៍';

  @override
  String get noEventsYet => 'មិនមានព្រឹត្តិការណ៍នៅឡើយទេ។';

  @override
  String get search => 'ស្វែងរក';

  @override
  String get matureContentInfo =>
      'តើ​រឿង​នេះ​មាន​ខ្លឹមសារ​សម្រាប់​មនុស្ស​ពេញវ័យ (អំពើហឹង្សា ពាក្យ​ស្លោក ឬ​ផ្លូវភេទ)?';

  @override
  String get freeChaptersCount => 'រាប់ជំពូកដោយឥតគិតថ្លៃ';

  @override
  String get storyTitleHint => 'ដាក់ចំណងជើងរឿងរបស់អ្នក...';

  @override
  String get freeChaptersCountLabel => 'រាប់ជំពូកដោយឥតគិតថ្លៃ';

  @override
  String get storySummaryHint =>
      'សរសេរសេចក្តីសង្ខេបខ្លីៗ ដើម្បីទាក់ទាញអ្នកអាន។';

  @override
  String get trending => 'និន្នាការ';

  @override
  String get newLabel => 'ថ្មី';

  @override
  String get mostPopularWork => 'ការងារពេញនិយមបំផុត។';

  @override
  String get joinedAt => 'បាន​ចូលរួម​នៅ';

  @override
  String get socialMedia => 'ប្រព័ន្ធផ្សព្វផ្សាយសង្គម';

  @override
  String get months => 'ខែ';

  @override
  String get paymentMethodInfo => 'ព័ត៌មានអំពីវិធីបង់ប្រាក់';

  @override
  String get paymentMethodHint => 'ជ្រើសរើស ឬបន្ថែមវិធីបង់ប្រាក់';

  @override
  String get systemDeduction => 'ការកាត់ប្រព័ន្ធ';

  @override
  String get popularFeed => 'មតិព័ត៌មានពេញនិយម';

  @override
  String get discussionSearchHint => 'ស្វែងរកសៀវភៅ ប្រធានបទ ឬស្លាក...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'មើល $count ការឆ្លើយតប',
      one: 'មើល ១ ការឆ្លើយតប',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count រឿង',
      one: '១ រឿង',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'ពិនិត្យមើលបញ្ជី \'$name\'! មានរឿង $name ។';
  }

  @override
  String get sharePost => 'ចែករំលែក';

  @override
  String get noDiscussions => 'ស្ងាត់នៅទីនេះ។ បំបែកភាពស្ងៀមស្ងាត់!';

  @override
  String get social => 'សង្គម';

  @override
  String get system => 'ប្រព័ន្ធ';

  @override
  String get notificationsTitle => 'ការជូនដំណឹង';

  @override
  String get unblockUser => 'ឈប់ទប់ស្កាត់';

  @override
  String get charactersLabel => 'តួអក្សរ';

  @override
  String get today => 'ថ្ងៃនេះ';

  @override
  String get startDiscussion => 'ចាប់ផ្តើមការពិភាក្សា';

  @override
  String get reportPost => 'រាយការណ៍';

  @override
  String get legalSection => 'ផ្លូវច្បាប់';

  @override
  String get noTrending => 'មិនទាន់មាននិន្នាការនៅឡើយ';

  @override
  String get amount => 'ចំនួនទឹកប្រាក់';

  @override
  String get invalidFeaturedCleared =>
      'បានសម្អាតធាតុដែលមានលក្ខណៈពិសេសមិនត្រឹមត្រូវ។';

  @override
  String get blockConfirmation =>
      'តើអ្នកប្រាកដថាចង់ទប់ស្កាត់អ្នកប្រើប្រាស់នេះទេ?';

  @override
  String get recommendationsForYou => 'អនុសាសន៍សម្រាប់អ្នក';

  @override
  String get noRecommendations => 'មិនទាន់មានការណែនាំនៅឡើយទេ។';

  @override
  String get noStoriesFound => 'រកមិនឃើញរឿងទេ។';

  @override
  String get users => 'អ្នកប្រើប្រាស់';

  @override
  String get searchForUsers => 'វាយបញ្ចូលដើម្បីស្វែងរកអ្នកប្រើប្រាស់...';

  @override
  String get noUsersFound => 'រកមិនឃើញអ្នកប្រើប្រាស់ទេ។';

  @override
  String get requests => 'សំណើ';

  @override
  String get matches => 'ការប្រកួត';

  @override
  String get noMatchesYet => 'មិនទាន់មានការប្រកួតទេ។';

  @override
  String get selected => 'បានជ្រើសរើស';

  @override
  String get mostLikedChapter => 'ជំពូកដែលចូលចិត្តបំផុត។';

  @override
  String get cantMessage => 'មិនអាចផ្ញើសារបានទេ។';

  @override
  String get copy => 'ចម្លង';

  @override
  String get addSection => 'បន្ថែមផ្នែក';

  @override
  String get popularTags => 'ស្លាកពេញនិយម';

  @override
  String get writerStats => 'ស្ថិតិអ្នកនិពន្ធ';

  @override
  String get mustLogin => 'អ្នកត្រូវតែចូល';

  @override
  String get readyToExploreWorld => 'ត្រៀមខ្លួនដើម្បីស្វែងរកពិភពលោកថ្មីហើយឬនៅ?';

  @override
  String get viewWorld => 'មើលពិភពលោក';

  @override
  String get resume => 'បន្ត';

  @override
  String get finish => 'បញ្ចប់';

  @override
  String get tags => 'ស្លាក';

  @override
  String get adultContentWarning =>
      'ការព្រមានអំពីខ្លឹមសារសម្រាប់មនុស្សពេញវ័យ (18+)';

  @override
  String get freeChapters => 'ជំពូកឥតគិតថ្លៃ';

  @override
  String get codexPremium => 'CODEX ពិសេស';

  @override
  String get proLabel => 'ប្រូ';

  @override
  String get user => 'អ្នកប្រើប្រាស់';

  @override
  String get photoSent => '📸 រូបថតត្រូវបានផ្ញើ';

  @override
  String get photoMessage2 => '📸 រូបថត';

  @override
  String get contentLoadError => 'កំហុសក្នុងការផ្ទុកមាតិកា។';

  @override
  String get paymentError => 'កំហុសក្នុងការទូទាត់';

  @override
  String get errorGeneric => 'កំហុស';

  @override
  String get storyLanguage => 'ភាសារឿង';

  @override
  String get contentLanguagePref => 'ចំណូលចិត្តភាសាមាតិកា';

  @override
  String get contentLangDesc =>
      'តើខ្លឹមសារភាសាមួយណាដែលអ្នកចង់ឃើញនៅលើទំព័ររុករក?';

  @override
  String get contentSection => 'មាតិកា';

  @override
  String get chinese => 'ចិន';

  @override
  String get hindi => 'ហិណ្ឌូ';

  @override
  String get portuguese => 'ព័រទុយហ្គាល់';

  @override
  String get japanese => 'ជប៉ុន';

  @override
  String get arabic => 'ភាសាអារ៉ាប់';

  @override
  String get korean => 'កូរ៉េ';

  @override
  String get sendFeedback => 'ផ្ញើមតិកែលម្អ';

  @override
  String get feedbackPlaceholder => 'សរសេរកំហុស សំណូមពរ ឬការតវ៉ា...';

  @override
  String get feedbackSent => 'សារ​បាន​ផ្ញើ!';

  @override
  String get noFeedback => 'មិនមានសារនៅឡើយទេ។';

  @override
  String get writeReply => 'សរសេរចម្លើយរបស់អ្នក...';

  @override
  String get replySent => 'ឆ្លើយ​តប!';

  @override
  String get systemAndFeedback => 'ប្រព័ន្ធ';

  @override
  String get signature => 'ហត្ថលេខា';

  @override
  String get codexTeam => 'ក្រុម CODEX';

  @override
  String get feedbackTitle => 'មតិកែលម្អ';

  @override
  String get feedbackSubtitle => 'យើងចង់ឮពីអ្នក!';

  @override
  String get feedbackHint => 'សរសេរមតិរបស់អ្នកនៅទីនេះ...';

  @override
  String get feedbackError =>
      'មតិកែលម្អមិនអាចផ្ញើបានទេ។ សូមព្យាយាមម្តងទៀតនៅពេលក្រោយ។';

  @override
  String get feedbackTypeLabel => 'ប្រភេទមតិ';

  @override
  String get bugReport => 'របាយការណ៍កំហុស';

  @override
  String get featureRequest => 'សំណើលក្ខណៈពិសេស';

  @override
  String get generalFeedback => 'មតិទូទៅ';

  @override
  String get selectFeedbackType => 'ជ្រើសរើសប្រភេទមតិកែលម្អ';

  @override
  String get feedbackTypeRequired => 'ប្រភេទមតិប្រតិកម្មគឺត្រូវបានទាមទារ។';

  @override
  String get yourMessage => 'សាររបស់អ្នក។';

  @override
  String get adminReply => 'Admin ឆ្លើយតប';

  @override
  String get waitingForReply => 'រង់ចាំការឆ្លើយតប...';

  @override
  String get updateAvailableTitle => 'អាប់ដេតថ្មីមានហើយ!';

  @override
  String get updateAvailableDesc =>
      'ទាញយកការអាប់ដេតសម្រាប់បទពិសោធន៍កាន់តែប្រសើរ និងមុខងារថ្មីៗ។';

  @override
  String get updateRequiredDesc =>
      'អ្នកត្រូវតែដំឡើងកំណែថ្មីនេះ ដើម្បីបន្តប្រើប្រាស់កម្មវិធី។';

  @override
  String get updateNowButton => 'ធ្វើបច្ចុប្បន្នភាពឥឡូវនេះ';

  @override
  String get updateLaterButton => 'ពេលក្រោយ';

  @override
  String get updateRequiredWarning => 'ការធ្វើបច្ចុប្បន្នភាពនេះត្រូវបានទាមទារ';

  @override
  String get tutorialHomeWalletTitle => 'កាបូប & ហាង';

  @override
  String get tutorialHomeWalletDesc =>
      'មើលសមតុល្យ Codex Coin របស់អ្នក ហើយទិញកាក់ថ្មីពីហាង។';

  @override
  String get tutorialHomeNotificationsTitle => 'ការជូនដំណឹង';

  @override
  String get tutorialHomeNotificationsDesc =>
      'ទទួលបានការជូនដំណឹងភ្លាមៗអំពីរឿងរបស់អ្នក និងអ្នកតាមដានថ្មី។';

  @override
  String get tutorialHomeChatTitle => 'សារ';

  @override
  String get tutorialHomeChatDesc => 'សារជាមួយអ្នកនិពន្ធនិងអ្នកអានផ្សេងទៀត។';

  @override
  String get tutorialHomeForumTitle => 'វេទិកា & ការពិភាក្សា';

  @override
  String get tutorialHomeForumDesc =>
      'ប្រើនៅទីនេះដើម្បីធ្វើអន្តរកម្មជាមួយសហគមន៍ និងពិភាក្សាប្រធានបទ។';

  @override
  String get tutorialHomeWriteTitle => 'សរសេររឿង';

  @override
  String get tutorialHomeWriteDesc =>
      'ចុចប៊ូតុងនេះដើម្បីបង្កើតរឿងផ្ទាល់ខ្លួនរបស់អ្នក ហើយប្រកាសប្រាប់ពិភពលោក។';

  @override
  String get tutorialHomeProfileTitle => 'ប្រវត្តិរូបរបស់ខ្ញុំ';

  @override
  String get tutorialHomeProfileDesc =>
      'ទៅទីនេះដើម្បីគ្រប់គ្រងរឿង និងការកំណត់ប្រវត្តិរូបរបស់អ្នក។';

  @override
  String get tutorialHomeMatchTitle => 'ការប្រកួតអ្នកនិពន្ធ';

  @override
  String get tutorialHomeMatchDesc =>
      'ប្រើប៊ូតុងនេះដើម្បីស្វែងរក និងផ្គូផ្គងជាមួយអ្នកនិពន្ធថ្មី! តោះសាកល្បង។';

  @override
  String get tutorialChatNewMsgTitle => 'សារថ្មី។';

  @override
  String get tutorialChatNewMsgDesc => 'ចាប់ផ្តើមការជជែកថ្មីពីទីនេះ។';

  @override
  String get tutorialChatSearchTitle => 'ស្វែងរក';

  @override
  String get tutorialChatSearchDesc =>
      'ស្វែងរកនៅក្នុងការជជែកដែលមានស្រាប់របស់អ្នក។';

  @override
  String get tutorialProfileEditTitle => 'កែសម្រួលប្រវត្តិរូប';

  @override
  String get tutorialProfileEditDesc =>
      'ធ្វើបច្ចុប្បន្នភាពជីវប្រវត្តិ ឈ្មោះអ្នកប្រើប្រាស់ និងរូបថតកម្រងព័ត៌មានរបស់អ្នកនៅទីនេះ។';

  @override
  String get tutorialProfileSettingsTitle => 'ការកំណត់';

  @override
  String get tutorialProfileSettingsDesc =>
      'គ្រប់គ្រងចំណូលចិត្តកម្មវិធី ការកំណត់ឯកជនភាព និងរូបរាងនៅទីនេះ។';

  @override
  String get tutorialSearchTitle => 'ការស្វែងរកដ៏ទូលំទូលាយ';

  @override
  String get tutorialSearchDesc =>
      'ស្វែងរកតាមឈ្មោះរឿង អ្នកនិពន្ធ ឬពាក្យគន្លឹះ។';

  @override
  String get tutorialSearchCategoriesTitle => 'ប្រភេទ';

  @override
  String get tutorialSearchCategoriesDesc =>
      'ត្រងរឿងដោយជ្រើសរើសប្រភេទដែលអ្នកចាប់អារម្មណ៍។';

  @override
  String get tutorialDiscussionTitle => 'ប្រធានបទពិភាក្សា';

  @override
  String get tutorialDiscussionDesc =>
      'មើលការពិភាក្សាបច្ចុប្បន្នដែលអ្នកអាចធ្វើអន្តរកម្មជាមួយសហគមន៍។';

  @override
  String get tutorialDiscussionAddTitle => 'បើកប្រធានបទថ្មី។';

  @override
  String get tutorialDiscussionAddDesc =>
      'ប្រើប៊ូតុងនេះដើម្បីចាប់ផ្តើមប្រធានបទពិភាក្សាផ្ទាល់ខ្លួនរបស់អ្នក។';

  @override
  String get tutorialCoinPackagesTitle => 'កញ្ចប់កាក់ Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'ទទួលបានកាក់ដើម្បីចូលប្រើរឿងដើម និងគាំទ្រអ្នកនិពន្ធ។';

  @override
  String get tutorialCoinFreeTitle => 'កាក់ឥតគិតថ្លៃ';

  @override
  String get tutorialCoinFreeDesc =>
      'ទទួលបានកាក់ដោយឥតគិតថ្លៃដោយការមើលការផ្សាយពាណិជ្ជកម្មឬប្រាក់រង្វាន់ប្រចាំថ្ងៃ។';

  @override
  String get tutorialLeaderboardFiltersTitle => 'តម្រងចំណាត់ថ្នាក់';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'មើលប្រចាំសប្តាហ៍ ប្រចាំខែ ឬគ្រប់ពេលវេលាល្អបំផុត។';

  @override
  String get tutorialLeaderboardListTitle => 'វេទិកា';

  @override
  String get tutorialLeaderboardListDesc =>
      'ស្វែងយល់ពីអ្នកនិពន្ធ និងរឿងដ៏ពេញនិយមបំផុតរបស់កម្មវិធី។';

  @override
  String get tutorialCreateStoryCoverTitle => 'គម្របរឿង';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'បង្ហោះរូបថតគម្របដ៏ទាក់ទាញមួយដើម្បីទាក់ទាញអ្នកអាន។';

  @override
  String get tutorialCreateStoryDetailsTitle => 'ព័ត៌មានលម្អិតអំពីរឿង';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'កំណត់រឿងរបស់អ្នកដោយកំណត់ចំណងជើង សេចក្ដីសង្ខេប និងប្រភេទ។';

  @override
  String get tutorialWriteStatsTitle => 'ស្ថិតិអ្នកនិពន្ធ';

  @override
  String get tutorialWriteStatsDesc =>
      'តាមដានការអានសរុប ការចូលចិត្ត និងអ្នកតាមដានរឿងរបស់អ្នកនៅទីនេះ។';

  @override
  String get tutorialWriteCreateTitle => 'បង្កើតរឿងថ្មី។';

  @override
  String get tutorialWriteCreateDesc =>
      'បញ្ចេញការស្រមើលស្រមៃរបស់អ្នក! ប្រើប៊ូតុងនេះដើម្បីចាប់ផ្តើមសរសេររឿងថ្មី។';

  @override
  String get tutorialReadingSettingsTitle => 'ការកំណត់រូបរាង';

  @override
  String get tutorialReadingSettingsDesc =>
      'លៃតម្រូវទំហំពុម្ពអក្សរ ប្រភេទ និងពណ៌ផ្ទៃខាងក្រោយតាមដែលអ្នកចូលចិត្ត។';

  @override
  String get tutorialReadingTtsTitle => 'ការអានសំឡេង';

  @override
  String get tutorialReadingTtsDesc =>
      'ចង់ស្តាប់រឿងទេ? ចាប់ផ្តើមអានសំឡេងដោយប្រើប៊ូតុងនេះ។';

  @override
  String get tutorialReadingLikeTitle => 'Like និង Comment';

  @override
  String get tutorialReadingLikeDesc =>
      'ចូលចិត្តរឿងដើម្បីគាំទ្រអ្នកនិពន្ធ និងចែករំលែកគំនិតនៅក្នុងមតិយោបល់។';

  @override
  String get tutorialMatchCardTitle => 'កាតអ្នកនិពន្ធ';

  @override
  String get tutorialMatchCardDesc =>
      'មើលប្រវត្តិរូបអ្នកនិពន្ធ និងរឿងពេញនិយមនៅទីនេះ។';

  @override
  String get tutorialMatchLikeTitle => 'ចូលចិត្ត';

  @override
  String get tutorialMatchLikeDesc =>
      'អូសទៅស្តាំ ឬចុចប៊ូតុងនេះដើម្បីចូលចិត្តអ្នកនិពន្ធ។';

  @override
  String get tutorialMatchDislikeTitle => 'ឆ្លងកាត់';

  @override
  String get tutorialMatchDislikeDesc =>
      'អូសទៅឆ្វេង ឬចុចប៊ូតុងនេះ ប្រសិនបើមិនចាប់អារម្មណ៍។';

  @override
  String get tutorialMatchSuperLikeTitle => 'ចូលចិត្តខ្លាំង';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'ចូលចិត្តច្រើន? Super Like ទទួលបានការចាប់អារម្មណ៍!';

  @override
  String get tutorialSkip => 'រំលង';

  @override
  String get tutorialContinueReadingTitle => 'បន្តការអាន';

  @override
  String get tutorialContinueReadingDesc =>
      'បន្តរឿងរបស់អ្នកពីកន្លែងដែលអ្នកចាកចេញ។';

  @override
  String get tutorialStoryCardsTitle => 'កាតរឿង';

  @override
  String get tutorialStoryCardsDesc =>
      'ប៉ះដើម្បីចាប់ផ្តើមអាន ឬមើលព័ត៌មានលម្អិត។';

  @override
  String get tutorialLibraryTitle => 'បណ្ណាល័យរបស់អ្នក។';

  @override
  String get tutorialLibraryDesc =>
      'ចូលប្រើរឿងដែលអ្នកបានរក្សាទុក ការទាញយក និងបញ្ជីអាននៅទីនេះ។';

  @override
  String get tutorialMenuSettingsTitle => 'ម៉ឺនុយ និងការកំណត់';

  @override
  String get tutorialMenuSettingsDesc =>
      'ស្វែងរកការកំណត់ ជម្រើសស្បែក តារាងពិន្ទុ និងអ្វីៗជាច្រើនទៀតនៅក្នុងម៉ឺនុយនេះ។';

  @override
  String get tutorialWelcomeTitle => 'សូមស្វាគមន៍មកកាន់ Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'តោះណែនាំអ្នកពីកម្មវិធី។ ប៉ះកន្លែងណាមួយដើម្បីបន្ត ឬរំលងដំណើរកម្សាន្ត។';

  @override
  String get totalLabel => 'សរុប';

  @override
  String get reactionsLabel => 'ប្រតិកម្ម';

  @override
  String get voiceNotesLabel => 'កំណត់ចំណាំសំឡេង';

  @override
  String get recordLabel => 'កត់ត្រា';

  @override
  String get noVoiceNotes => 'មិនទាន់មានកំណត់ចំណាំជាសំឡេងនៅឡើយទេ';

  @override
  String get firstVoiceNotePrompt => 'ទុកជាសំឡេងដំបូង!';

  @override
  String get microphonePermissionRequired => 'ទាមទារការអនុញ្ញាតមីក្រូហ្វូន';

  @override
  String get saveVoiceNote => 'រក្សាទុកកំណត់ត្រាសំឡេង';

  @override
  String paragraphRecordingLabel(int index) {
    return 'ការថតសំឡេងសម្រាប់កថាខណ្ឌ $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'អតិបរមា $time';
  }

  @override
  String get startRecordingPrompt => 'ចុចប៊ូតុងដើម្បីចាប់ផ្តើមថត';

  @override
  String get voiceNoteUploadError => 'ការ​បង្ហោះ​ចំណាំ​ជា​សំឡេង​បាន​បរាជ័យ';

  @override
  String get report => 'រាយការណ៍';

  @override
  String get podcastStudio => 'ស្ទូឌីយោផតខាស់';

  @override
  String get soundEffects => 'បែបផែនសំឡេង';

  @override
  String get startNarrationPrompt =>
      'ចុចប៊ូតុងកត់ត្រា ដើម្បីចាប់ផ្តើមការរៀបរាប់ជំពូក';

  @override
  String get narrationUploading => 'កំពុង​បង្ហោះ​ការ​រៀបរាប់...';

  @override
  String get narrationUploadSuccess => 'បង្ហោះដោយជោគជ័យ!';

  @override
  String get narrationUploadError => 'ការបង្ហោះបានបរាជ័យ';

  @override
  String get selectNarration => 'ជ្រើសរើសការរៀបរាប់';

  @override
  String narratorLabel(String name) {
    return 'អ្នករៀបរាប់៖ $name';
  }

  @override
  String get noNarrations => 'មិនទាន់មាននិទានរឿងនៅឡើយ';

  @override
  String get firstNarrationPrompt => 'ថតសំឡេងសៀវភៅដំបូង!';

  @override
  String get pendingNarrationsEmpty => 'គ្មាន​ការ​រៀបរាប់​ដែល​កំពុង​រង់ចាំ';

  @override
  String get approve => 'យល់ព្រម';

  @override
  String get nowPlaying => 'ឥឡូវនេះកំពុងលេង';

  @override
  String get sleepTimer => 'កម្មវិធីកំណត់ម៉ោងគេង';

  @override
  String minutesLabel(int minutes) {
    return '$minutes នាទី។';
  }

  @override
  String get endOfChapter => 'ចុងបញ្ចប់នៃជំពូក';

  @override
  String stopAfterMinutes(int minutes) {
    return 'ឈប់បន្ទាប់ពី $minutes នាទី។';
  }

  @override
  String get newAudioChapter => 'ជំពូកអូឌីយ៉ូថ្មី។';

  @override
  String get editAudioChapter => 'កែសម្រួលជំពូក';

  @override
  String get recordingStatusLabel => 'កំពុងថត...';

  @override
  String get recordingCompleteLabel => 'ការថតចប់';

  @override
  String get rerecordLabel => 'កត់ត្រាឡើងវិញ';

  @override
  String get readyToRecordLabel => 'រួចរាល់ក្នុងការថត';

  @override
  String get startRecordingActionLabel => 'ចុចប៊ូតុងដើម្បីចាប់ផ្តើមថត';

  @override
  String get storyFormat => 'ទម្រង់រឿង';

  @override
  String get writtenStory => 'រឿងរ៉ាវដែលបានសរសេរ';

  @override
  String get writeText => 'សរសេរជាអត្ថបទ';

  @override
  String get audioStory => 'រឿងអូឌីយ៉ូ';

  @override
  String get recordAudio => 'ថតជាសំឡេង';

  @override
  String get audioStoryInfo =>
      'អ្នកនឹងកត់ត្រារឿងរបស់អ្នកជាសំឡេង។ អ្នកអាចអានជំពូកនីមួយៗដោយប្រើមីក្រូហ្វូន។';

  @override
  String get effectRain => 'ភ្លៀង';

  @override
  String get effectThunder => 'ផ្គរលាន់';

  @override
  String get effectWind => 'ខ្យល់';

  @override
  String get effectFire => 'ភ្លើង';

  @override
  String get effectOcean => 'រលកសមុទ្រ';

  @override
  String get effectBirds => 'បក្សី';

  @override
  String get effectFootsteps => 'ជើង';

  @override
  String get effectDoor => 'ការបើកទ្វារ';

  @override
  String get effectKnock => 'ការគោះទ្វារ';

  @override
  String get effectGlass => 'ការបំបែកកញ្ចក់';

  @override
  String get effectSuspense => 'ស្រពិចស្រពិល';

  @override
  String get effectRomantic => 'មនោសញ្ចេតនា';

  @override
  String get effectHappy => 'រីករាយ';

  @override
  String get effectSad => 'សោកសៅ';

  @override
  String get effectHorror => 'ភ័យរន្ធត់';

  @override
  String get effectCrowd => 'ហ្វូងមនុស្ស';

  @override
  String get effectCity => 'ទីក្រុង';

  @override
  String get effectForest => 'ព្រៃ';

  @override
  String get anonymousLabel => 'អនាមិក';

  @override
  String get categoryNature => 'ធម្មជាតិ';

  @override
  String get categoryAction => 'សកម្មភាព';

  @override
  String get categoryMusic => 'តន្ត្រី';

  @override
  String get categoryAmbience => 'បរិយាកាស';

  @override
  String get pleaseEnterChapterTitle => 'សូមបញ្ចូលចំណងជើងជំពូក';

  @override
  String get pleaseRecordAudio => 'សូមថតសំឡេង';

  @override
  String get paragraph => 'កថាខណ្ឌ';

  @override
  String get noPendingNarrations => 'គ្មាន​ការ​រៀបរាប់​ដែល​កំពុង​រង់ចាំ';

  @override
  String effectsCount(int count) {
    return '$count ផលប៉ះពាល់';
  }

  @override
  String get studioGain => 'ទទួលបាន';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'ការកាត់បន្ថយសំលេងរំខាន';

  @override
  String get micSettings => 'ការកំណត់មីក្រូហ្វូន';

  @override
  String get waveform => 'ទម្រង់រលក';

  @override
  String get fromYourVoice => 'ពីសំឡេងរបស់អ្នក។';

  @override
  String get listenNow => 'ស្តាប់ឥឡូវនេះ';

  @override
  String get minutes => 'នាទី';

  @override
  String get effectPiano => 'ព្យាណូ';

  @override
  String get speed => 'ល្បឿន';

  @override
  String get likeVerb => 'ចូលចិត្ត';

  @override
  String get studioRecording => 'ការថត';

  @override
  String get studioPaused => 'ផ្អាក';

  @override
  String get studioResume => 'បន្ត';

  @override
  String get studioStop => 'ឈប់';

  @override
  String get studioTrimStart => 'ចាប់ផ្តើមកាត់';

  @override
  String get studioTrimEnd => 'កាត់ចុង';

  @override
  String get studioDeleteSegment => 'លុបផ្នែក';

  @override
  String get studioNoiseRemoval => 'ការដកសំលេងរំខាន';

  @override
  String get studioAudioCleaning => 'ការសម្អាតសំឡេង';

  @override
  String get studioEffectsLibrary => 'បណ្ណាល័យបែបផែន';

  @override
  String get authorNote => 'កំណត់ចំណាំរបស់អ្នកនិពន្ធ';

  @override
  String get listenAuthorNote => 'ស្តាប់កំណត់ចំណាំរបស់អ្នកនិពន្ធ';

  @override
  String get addToCollection => 'បន្ថែមទៅបណ្តុំ';

  @override
  String get createCollection => 'បង្កើតបណ្តុំ';

  @override
  String get collectionName => 'ឈ្មោះបណ្តុំ';

  @override
  String get myCollections => 'ការប្រមូលរបស់ខ្ញុំ';

  @override
  String get readyToRecord => 'រួចរាល់ក្នុងការថត';

  @override
  String get script => 'ស្គ្រីប';

  @override
  String get autoScroll => 'រំកិលដោយស្វ័យប្រវត្តិ';

  @override
  String get discardRecordingTitle => 'បោះបង់ការថត';

  @override
  String get discardRecordingDesc => 'បោះបង់ការពិពណ៌នាអំពីការថត';

  @override
  String get uploadSuccess => 'បង្ហោះជោគជ័យ';

  @override
  String uploadFailed(String error) {
    return 'ការបង្ហោះបានបរាជ័យ';
  }

  @override
  String get narrationPublishedTitle => 'និទានរឿងបានបោះពុម្ពផ្សាយ';

  @override
  String get narrationPublishedDesc => 'ការពិពណ៌នាដែលបានបោះពុម្ពផ្សាយ';

  @override
  String get micPermissionRequired => 'ទាមទារការអនុញ្ញាតមីក្រូហ្វូន';

  @override
  String get giftLabel => 'ស្លាកអំណោយ';

  @override
  String get bookmark => 'ចំណាំ';

  @override
  String get bookmarkAdded => 'បានបន្ថែមចំណាំ';

  @override
  String get bookmarkRemoved => 'ចំណាំត្រូវបានដកចេញ';

  @override
  String get selectGift => 'ជ្រើសរើសអំណោយ';

  @override
  String giftSent(String name) {
    return 'អំណោយបានផ្ញើទៅ៖ $name';
  }

  @override
  String get premiumListening => 'ការស្តាប់ពិសេស';

  @override
  String get noCollectionsYet => 'មិនទាន់មានបណ្តុំនៅឡើយទេ។';

  @override
  String get createFirstCollection => 'បង្កើតបណ្តុំដំបូងរបស់អ្នក!';

  @override
  String storiesCount(int count) {
    return '$count រឿង';
  }

  @override
  String get addedToCollection => 'បញ្ចូលទៅក្នុងបណ្តុំ';

  @override
  String get removedFromCollection => 'បានដកចេញពីការប្រមូល';

  @override
  String get reviewRecording => 'ពិនិត្យមើលការថត';

  @override
  String get rerecord => 'កំណត់ត្រា';

  @override
  String get exitRecordingTitle => 'ចាកចេញពីការថត';

  @override
  String get exitRecordingMessage => 'ចេញពីសារថត';

  @override
  String get effectAdded => 'បាន​បន្ថែម​ឥទ្ធិពល';

  @override
  String get cutRegions => 'កាត់តំបន់';

  @override
  String get recording => 'ការថត';

  @override
  String get ready => 'រួចរាល់';

  @override
  String get voiceNote => 'កំណត់សម្គាល់សំឡេង';

  @override
  String get ecoCancellation => 'ការលុបចោលអេកូ';

  @override
  String get audioCompression => 'ការបង្ហាប់អូឌីយ៉ូ';

  @override
  String get scriptReading => 'ការអាន';

  @override
  String get scriptWriting => 'ការសរសេរ';

  @override
  String get scriptWritingHint => 'ការណែនាំអំពីការសរសេរស្គ្រីប';

  @override
  String get enterScriptHint => 'បញ្ចូលព័ត៌មានជំនួយស្គ្រីប';

  @override
  String get audioEditor => 'កម្មវិធីនិពន្ធអូឌីយ៉ូ';

  @override
  String get trimAudio => 'កាត់​សំឡេង';

  @override
  String get audioEffects => 'បែបផែនសំឡេង';

  @override
  String get fadeEffects => 'ឥទ្ធិពលបន្ថយ';

  @override
  String get backgroundMusic => 'តន្ត្រីផ្ទៃខាងក្រោយ';

  @override
  String get noiseReduction => 'ការកាត់បន្ថយសំលេងរំខាន';

  @override
  String get bassBoost => 'ការជំរុញបាស';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'រយៈពេល';

  @override
  String get applyChanges => 'អនុវត្តការផ្លាស់ប្តូរ';

  @override
  String get bgMusicRain => 'ភ្លៀង';

  @override
  String get bgMusicForest => 'ព្រៃ';

  @override
  String get bgMusicPiano => 'ព្យាណូ';

  @override
  String get bgMusicLofi => 'ឡូហ្វី';

  @override
  String get bgMusicOcean => 'មហាសមុទ្រ';

  @override
  String get bgMusicCafe => 'ហាងកាហ្វេ';

  @override
  String get equalizer => 'អេក្វាទ័រ';

  @override
  String get bass => 'បាស';

  @override
  String get treble => 'សំឡេងរោទ៍';

  @override
  String get reset => 'កំណត់ឡើងវិញ';

  @override
  String get addBookmark => 'បន្ថែមចំណាំ';

  @override
  String get bookmarks => 'ចំណាំ';

  @override
  String get noBookmarks => 'មិនទាន់មានចំណាំនៅឡើយទេ។';

  @override
  String get downloadForOffline => 'ទាញយកក្រៅបណ្តាញ';

  @override
  String get downloading => 'កំពុងទាញយក...';

  @override
  String get deleteDownload => 'លុបការទាញយក';

  @override
  String get deleteDownloadConfirm => 'លុបការទាញយកបញ្ជាក់';

  @override
  String get shareAtTime => 'ចែករំលែកតាមពេលវេលា';

  @override
  String get searchWord => 'ស្វែងរកពាក្យ';

  @override
  String get chapterTitle => 'ចំណងជើងជំពូក';

  @override
  String get apply => 'អនុវត្ត';

  @override
  String get maxDistance => 'ចម្ងាយអតិបរមា';

  @override
  String get defaultUserName => 'អ្នកប្រើប្រាស់';

  @override
  String get insufficientCoinsForSuperLike =>
      'កាក់មិនគ្រប់គ្រាន់សម្រាប់ជម្រើសរបស់អ្នកនិពន្ធ!';

  @override
  String get km => 'គីឡូម៉ែត្រ';

  @override
  String get storyNotFound => 'រកមិនឃើញរឿងទេ។';

  @override
  String get continueListening => 'បន្តការស្តាប់';

  @override
  String get continueReadingPrefix => 'កន្លែងដែលអ្នកចាកចេញ៖';

  @override
  String get startListening => 'ចាប់ផ្តើមស្តាប់';

  @override
  String get minutesAbbr => 'នាទី';

  @override
  String get audioNote => 'ចំណាំសំឡេង';

  @override
  String get commentAction => 'មតិយោបល់';

  @override
  String get commentNotificationTitle => 'មតិថ្មីលើរឿងរបស់អ្នក! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username បានបញ្ចេញមតិលើសម្រង់មួយ៖ \"$username\"';
  }

  @override
  String get tokenError => 'ព័ត៌មាន​ថូខឹន​មិន​អាច​ប្រើ​បាន​ទេ។';

  @override
  String get socialLikeNotifTitle => 'ចូលចិត្តថ្មី។';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name ចូលចិត្តការបង្ហោះរបស់អ្នក៖ \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'ការឆ្លើយតបថ្មី។';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name បានឆ្លើយតបទៅការបង្ហោះរបស់អ្នក៖ \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'ដកស្រង់';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name បានដកស្រង់ការបង្ហោះរបស់អ្នក៖ \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'ផ្សាយឡើងវិញ';

  @override
  String socialRepostNotifBody(String name) {
    return '$name បានបង្ហោះសាររបស់អ្នកឡើងវិញ។';
  }

  @override
  String get codexCoinRateTR => '1 កាក់ Codex = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 កាក់ Codex = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'ចំនួនទឹកប្រាក់ CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'ការគ្រប់គ្រង និងការកំណត់';

  @override
  String get loginRequired => 'សូមចូល';

  @override
  String get noDrafts => 'រកមិនឃើញសេចក្តីព្រាងទេ។';

  @override
  String get defaultShareText => 'ដកស្រង់ពីរឿង Codex...';

  @override
  String get requiredField => 'វាលនេះត្រូវបានទាមទារ';

  @override
  String get passwordMismatch => 'ពាក្យសម្ងាត់មិនត្រូវគ្នាទេ។';

  @override
  String get other => 'ផ្សេងៗ';

  @override
  String get postUpdated => 'ប្រកាសថ្មី!';

  @override
  String get commentDeleted => 'មតិត្រូវបានលុប!';

  @override
  String get editComment => 'កែសម្រួលមតិ';

  @override
  String get commentUpdated => 'បានធ្វើបច្ចុប្បន្នភាពមតិ!';

  @override
  String get userBlockedYou => 'អ្នកប្រើប្រាស់នេះបានរារាំងអ្នក។';

  @override
  String get unblock => 'ឈប់ទប់ស្កាត់';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'សកម្ម';

  @override
  String get premiumFeatureNoAds => 'បទពិសោធន៍គ្មានការផ្សាយពាណិជ្ជកម្ម';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins ជារៀងរាល់ខែ';

  @override
  String get premiumFeatureBadge => 'ផ្លាកសញ្ញាបុព្វលាភផ្តាច់មុខ';

  @override
  String premiumExpiryDate(String date) {
    return 'ផុតកំណត់៖ $date';
  }

  @override
  String get purchaseButton => 'ទិញ';

  @override
  String get restorePurchases => 'ទិញឡើងវិញ';

  @override
  String get coinPackageSubtitle => 'កញ្ចប់កាក់ Codex';

  @override
  String get premiumActivated => 'សមាជិកភាពពិសេសបានដំណើរការហើយ! 🎉';

  @override
  String get giftReceivedTitle => 'អំណោយទទួលបាន! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName បានផ្ញើអ្នក $senderName កាក់សម្រាប់ \'$senderName\'!';
  }

  @override
  String get giftSentTitle => '✅ ផ្ញើជូនកាដូ';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'អ្នកបានផ្ញើ $amount កាក់ទៅអ្នកនិពន្ធ $amount ។';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'សមាជិកភាព Codex Premium របស់អ្នកត្រូវបានដំណើរការដោយជោគជ័យ។ អរគុណ!';

  @override
  String get coinsLoadedTitle => 'កាក់ផ្ទុក 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount កាក់បានបន្ថែមទៅក្នុងគណនីរបស់អ្នក។ រីករាយក្នុងការអាន!';
  }

  @override
  String get editorsChoiceDesc => 'ត្រូវតែអាន ប្រាកដជាពិនិត្យមើល';

  @override
  String get channels => 'ឆានែល';

  @override
  String get createChannel => 'បង្កើតឆានែល';

  @override
  String get channelDesc => 'ការពិពណ៌នា';

  @override
  String get channelNameHint => 'ឧទាហរណ៍៖ ក្លឹបសៀវភៅ';

  @override
  String get joinChannel => 'ចូលរួមឆានែល';

  @override
  String get channelMembers => 'សមាជិក';

  @override
  String get noChannels => 'មិនទាន់មានប៉ុស្តិ៍នៅឡើយទេ។ បង្កើតមួយ!';

  @override
  String get createChannelTitle => 'បង្កើតឆានែល';

  @override
  String get noPinnedMessages => 'មិនមានសារដែលបានខ្ទាស់ទេ។';

  @override
  String pinnedBy(String senderName) {
    return 'ខ្ទាស់ដោយ $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'របៀបយឺតសកម្ម។ សូមរង់ចាំ ${seconds}s ។';
  }

  @override
  String get uploadingMedia => 'កំពុងផ្ទុកប្រព័ន្ធផ្សព្វផ្សាយ...';

  @override
  String get shareImage => 'ចែករំលែករូបភាព';

  @override
  String get shareVideo => 'ចែករំលែកវីដេអូ';

  @override
  String get camera => 'កាមេរ៉ា';

  @override
  String get moderationSettings => 'ការកំណត់ការសម្របសម្រួល';

  @override
  String get slowMode => 'របៀបយឺត';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s ពេលវេលារង់ចាំរវាងសារ';
  }

  @override
  String get selectDuration => 'ជ្រើសរើសរយៈពេល';

  @override
  String userMutedFor(String duration) {
    return 'អ្នកប្រើប្រាស់បានបិទសំឡេងសម្រាប់ $duration';
  }

  @override
  String get myProfile => 'ប្រវត្តិរូបរបស់ខ្ញុំ';

  @override
  String get promoteToAdmin => 'ផ្សព្វផ្សាយដល់ Admin';

  @override
  String get demoteAdmin => 'ដកអ្នកគ្រប់គ្រងចេញ';

  @override
  String get muteUser => 'បិទសំឡេង';

  @override
  String get kick => 'ទាត់';

  @override
  String get ban => 'ហាម';

  @override
  String get unpinMessage => 'ដកខ្ទាស់សារ';

  @override
  String get pinMessage => 'ខ្ទាស់សារ';

  @override
  String welcomeToRoom(String roomName) {
    return 'សូមស្វាគមន៍មកកាន់បន្ទប់ #$roomName!';
  }

  @override
  String get startConversation => 'ចាប់ផ្តើមការសន្ទនា។';

  @override
  String get typeToSearch => 'វាយបញ្ចូលដើម្បីស្វែងរក';

  @override
  String noResultsFor(String query) {
    return 'គ្មានលទ្ធផលសម្រាប់ \"$query\"';
  }

  @override
  String get changePassword => 'ផ្លាស់ប្តូរពាក្យសម្ងាត់';

  @override
  String get oldPassword => 'ពាក្យសម្ងាត់ចាស់';

  @override
  String get newPassword => 'ពាក្យសម្ងាត់ថ្មី។';

  @override
  String get passwordRequired => 'ទាមទារពាក្យសម្ងាត់';

  @override
  String get incorrectPassword => 'ពាក្យសម្ងាត់មិនត្រឹមត្រូវ';

  @override
  String get passwordUpdated => 'បានធ្វើបច្ចុប្បន្នភាពពាក្យសម្ងាត់ដោយជោគជ័យ';

  @override
  String enterRoomPassword(String roomName) {
    return 'បញ្ចូលពាក្យសម្ងាត់សម្រាប់ #$roomName';
  }

  @override
  String get textChannels => 'អត្ថបទ ឆានែល';

  @override
  String get createTextChannel => 'បង្កើតឆានែលអត្ថបទ';

  @override
  String get textChannel => 'ឆានែលអត្ថបទ';

  @override
  String get lockedChannel => 'ឆានែលជាប់សោ (អ៊ិនគ្រីប)';

  @override
  String get editChannel => 'កែសម្រួលឆានែល';

  @override
  String get channelDescription => 'ការពិពណ៌នាឆានែល';

  @override
  String get members => 'សមាជិក';

  @override
  String get online => 'អនឡាញ';

  @override
  String get offline => 'ក្រៅបណ្តាញ';

  @override
  String get owner => 'ម្ចាស់';

  @override
  String get admin => 'អ្នកគ្រប់គ្រង';

  @override
  String slowModeDesc(int seconds) {
    return 'សមាជិកអាចផ្ញើសាររៀងរាល់ $seconds វិនាទី។';
  }

  @override
  String get channelCreated => 'ប៉ុស្តិ៍ត្រូវបានបង្កើតដោយជោគជ័យ';

  @override
  String get channelDeleted => 'ឆានែលត្រូវបានលុប';

  @override
  String get deleteChannelConfirm =>
      'តើអ្នកប្រាកដថាចង់លុបឆានែលនេះទេ? មិន​អាច​ធ្វើ​វិញ​បាន​ទេ។';

  @override
  String get leaveChannelConfirm => 'តើអ្នកប្រាកដថាចង់ចាកចេញពីឆានែលនេះទេ?';

  @override
  String get messagePinned => 'បានខ្ទាស់សារ';

  @override
  String get messageUnpinned => 'បានដកខ្ទាស់សារ';

  @override
  String get searchChannels => 'ស្វែងរកឆានែល';

  @override
  String get searchMembers => 'ស្វែងរកសមាជិក';

  @override
  String get noMembers => 'រកមិនឃើញសមាជិកទេ។';

  @override
  String get gallery => 'វិចិត្រសាល';

  @override
  String get copyText => 'ចម្លងអត្ថបទ';

  @override
  String get readingListCreated => 'បង្កើតបញ្ជីអាន';

  @override
  String get readingListDeleted => 'បានលុបបញ្ជីអាន';

  @override
  String get addToReadingList => 'បន្ថែមទៅបញ្ជីអាន';

  @override
  String get createReadingList => 'បង្កើតបញ្ជីអាន';

  @override
  String get publicList => 'សាធារណៈ';

  @override
  String get privateList => 'បញ្ជីឯកជន';

  @override
  String get emptyReadingList => 'បញ្ជីអាននេះគឺទទេ';

  @override
  String get join => 'ចូលរួម';

  @override
  String get required => 'ទាមទារ';

  @override
  String get closeSearch => 'បិទការស្វែងរក';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'ពិនិត្យមើលបញ្ជីអាន \'$listName\' ដែលខ្ញុំបានបង្កើតនៅលើ Codex! មាន $listName រឿងដ៏អស្ចារ្យ។';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'បញ្ជីអាន Codex របស់ខ្ញុំ៖ $listName';
  }

  @override
  String get noReadingListsCreated => 'អ្នកមិនទាន់បានបង្កើតបញ្ជីណាមួយនៅឡើយទេ។';

  @override
  String get noPublicReadingLists =>
      'មិនមានបញ្ជីសាធារណៈសម្រាប់អ្នកប្រើប្រាស់នេះទេ។';

  @override
  String get untitledCollection => 'ការប្រមូលគ្មានចំណងជើង';

  @override
  String get shareList => 'បញ្ជីចែករំលែក';

  @override
  String get addMembers => 'បន្ថែមសមាជិក';

  @override
  String get broadcastChannel => 'ប៉ុស្តិ៍ផ្សាយ';

  @override
  String get broadcastRoom => 'បន្ទប់ផ្សាយ';

  @override
  String get onlyAdminsCanPostInRoom =>
      'មានតែអ្នកគ្រប់គ្រងទេដែលអាចបង្ហោះនៅក្នុងបន្ទប់នេះបាន។';

  @override
  String get roomCapacity => 'សមត្ថភាពបន្ទប់';

  @override
  String get unlimited => 'គ្មានដែនកំណត់';

  @override
  String usersCount(int count) {
    return '$count អ្នកប្រើប្រាស់';
  }

  @override
  String get roomFull => 'បន្ទប់ពេញ';

  @override
  String get joinRoom => 'ចូលរួមបន្ទប់';

  @override
  String chapterAge(String age) {
    return 'ជំពូក $age';
  }

  @override
  String get synopsis => 'សង្ខេប';

  @override
  String get nextBook => 'សៀវភៅបន្ទាប់';

  @override
  String get currentlyReading => 'ការអានបច្ចុប្បន្ន';

  @override
  String get editorsChoiceAction => 'ជម្រើសរបស់អ្នកនិពន្ធ';

  @override
  String matchScore(int score) {
    return '%$score ផ្គូផ្គង';
  }

  @override
  String get nearby => 'នៅក្បែរ';

  @override
  String get editMatchProfile => 'កែសម្រួលប្រវត្តិរូបការប្រកួត';

  @override
  String get photosMax5 => 'រូបថត (អតិបរមា 6)';

  @override
  String get booksReadCount => 'សៀវភៅអាន';

  @override
  String get favoriteBook => 'សៀវភៅដែលចូលចិត្ត';

  @override
  String get top10Books => 'សៀវភៅដែលចូលចិត្ត';

  @override
  String get bookLabel => 'សៀវភៅ';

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
  String get publishedANewStory => 'បានបោះពុម្ពរឿងថ្មី។';

  @override
  String get publishedANewChapter => 'បានបោះពុម្ពជំពូកថ្មី។';

  @override
  String get codexChatTitle => 'ជជែកជាមួយ Codex';

  @override
  String get codexChatSubtitle => 'ជជែកជាមួយតួអក្សរ';

  @override
  String get codexChatBadge => 'អាយ';

  @override
  String get codexPreparing => 'កំពុងរៀបចំ Codex...';

  @override
  String get codexActivate => 'បើកដំណើរការ Codex';

  @override
  String get codexLoadingInfo =>
      'កំពុងទាញយកម៉ាស៊ីន Codex (~2.5 GB) ។ នេះគឺជាដំណើរការតែមួយដងសម្រាប់ការប្រើប្រាស់ក្រៅបណ្តាញពេញលេញ។';

  @override
  String get codexFirstTimeInfo =>
      'ដើម្បីជជែកជាមួយតួអក្សរនេះ ខ្ញុំត្រូវទាញយកម៉ាស៊ីន Codex ទៅកាន់ទូរសព្ទរបស់អ្នក (~2.5 GB)។ នៅពេលទាញយករួច វាដំណើរការ 100% ក្រៅបណ្តាញ។';

  @override
  String get stopDownload => 'បញ្ឈប់ការទាញយក';

  @override
  String get codexOfflineSupport => 'មិនចាំបាច់មានអ៊ីនធឺណិតទេបន្ទាប់ពីទាញយក';

  @override
  String get poweredByCodex => 'ដំណើរការដោយ Codex';

  @override
  String get aboutCodex => 'អំពី Codex';

  @override
  String get codexDescription =>
      'Codex គឺជាម៉ាស៊ីន AI ដែលមានកម្មសិទ្ធិដែលត្រូវបានបង្កើតឡើងជាពិសេសសម្រាប់ Codex Story ។ ដំណើរការទាំងអស់កើតឡើងដោយផ្ទាល់នៅលើឧបករណ៍របស់អ្នក។';

  @override
  String get codexLabelEngine => '🚀 ម៉ាស៊ីន';

  @override
  String get codexLabelPrivacy => '🔒 ភាពឯកជន';

  @override
  String get codexLabelInternet => '🌐 អ៊ីនធឺណិត';

  @override
  String get codexLabelChat => '💬 ជជែក';

  @override
  String get codexStatusUnlimitedChat => 'ការផ្ញើសារគ្មានដែនកំណត់';

  @override
  String get codexStatusPrivacyInfo => 'ទិន្នន័យមិនដែលចាកចេញពីឧបករណ៍ទេ។';

  @override
  String get codexStatusNoInternet => 'មិនត្រូវការ (គ្មានអ៊ីនធឺណិតពេញលេញ)';

  @override
  String get codexStatusCheckingDevice => 'កំពុងពិនិត្យឧបករណ៍...';

  @override
  String get codexStatusCheckingModel => 'កំពុងពិនិត្យឯកសារគំរូ...';

  @override
  String get codexStatusLoadingContext => 'កំពុងផ្ទុកជំពូក និងបរិបទតួអក្សរ...';

  @override
  String get codexStatusStartingSession => 'កំពុងចាប់ផ្តើមវគ្គតួអក្សរ...';

  @override
  String get codexToChatWith => 'ដើម្បីជជែកជាមួយ';

  @override
  String codexChatHint(String characterName) {
    return 'និយាយជាមួយ $characterName...';
  }

  @override
  String get codexModelNotReady => 'រកមិនឃើញឯកសារគំរូ។ សូមទាញយកជាមុនសិន។';

  @override
  String get storyWorldTitle => 'ពិភពរឿង';

  @override
  String get charactersTab => 'តួអក្សរ';

  @override
  String get glossaryTab => 'សទ្ទានុក្រម';

  @override
  String get timelineTab => 'បន្ទាត់ពេលវេលា';

  @override
  String get factionsTab => 'បក្សពួក';

  @override
  String get worldMapTab => 'ផែនទីពិភពលោក';

  @override
  String get relationMapTab => 'ផែនទីទំនាក់ទំនង';

  @override
  String get factionName => 'ឈ្មោះបក្សពួក';

  @override
  String get factionMotto => 'បាវចនា';

  @override
  String get factionMottoHint => 'ឧទាហរណ៍៖ សាមគ្គីភាពជាកម្លាំង...';

  @override
  String get factionDescription => 'ការពិពណ៌នា';

  @override
  String get factionColor => 'ពណ៌';

  @override
  String get factionMembers => 'សមាជិក';

  @override
  String get addFaction => 'បន្ថែមបក្សពួក';

  @override
  String get editFaction => 'កែសម្រួលក្រុម';

  @override
  String get noFactionsYet => 'មិនទាន់មានបក្សពួកបន្ថែមទេ។';

  @override
  String get selectMembers => 'ជ្រើសរើសសមាជិក';

  @override
  String memberCount(int count) {
    return '$count សមាជិក';
  }

  @override
  String get addRelation => 'បន្ថែមទំនាក់ទំនង';

  @override
  String get editRelation => 'កែសម្រួលទំនាក់ទំនង';

  @override
  String get relationType => 'ប្រភេទ';

  @override
  String get relationRomantic => '❤️ មនោសញ្ចេតនា';

  @override
  String get relationEnemy => '⚔️ សត្រូវ';

  @override
  String get relationFamily => '👨‍👩‍👧 គ្រួសារ';

  @override
  String get relationAlly => '🤝សម្ព័ន្ធ';

  @override
  String get relationRival => '🔥គូប្រជែង';

  @override
  String get relationMentor => '🎓 អ្នកណែនាំ';

  @override
  String get relationBetrayal => '💔ក្បត់';

  @override
  String get relationServant => '🛡️ អ្នកបម្រើ';

  @override
  String get relationPolitical => '🏛️នយោបាយ';

  @override
  String get relationMysterious => '❓អាថ៌កំបាំង';

  @override
  String get relationDescription => 'ការពិពណ៌នា';

  @override
  String get relationStrength => 'ភាពរឹងមាំនៃទំនាក់ទំនង';

  @override
  String get relationDirection => 'ទិសដៅ';

  @override
  String get oneWay => 'ផ្លូវមួយ។';

  @override
  String get twoWay => 'ផ្លូវពីរ';

  @override
  String get showAll => 'ទាំងអស់។';

  @override
  String get connections => 'ការតភ្ជាប់';

  @override
  String get noRelationsYet => 'មិន​ទាន់​មាន​ទំនាក់ទំនង​តួអក្សរ​បន្ថែម​ទេ។';

  @override
  String get selectCharacter => 'ជ្រើសរើសតួអក្សរ';

  @override
  String get fromCharacter => 'ពី';

  @override
  String get toCharacter => 'ទៅ';

  @override
  String get characterStatus => 'ស្ថានភាព';

  @override
  String get statusAlive => 'នៅរស់';

  @override
  String get statusDead => 'ស្លាប់';

  @override
  String get statusMissing => 'បាត់';

  @override
  String get statusUnknown => 'មិនស្គាល់';

  @override
  String get firstAppearance => 'រូបរាងដំបូង';

  @override
  String get firstAppearanceHint => 'ឧទាហរណ៍៖ ជំពូក ៣';

  @override
  String get personalityTraits => 'បុគ្គលិកលក្ខណៈ';

  @override
  String get addTrait => 'បន្ថែមលក្ខណៈ';

  @override
  String get traitName => 'ឈ្មោះលក្ខណៈ';

  @override
  String get traitNameHint => 'ឧទាហរណ៍៖ ភាពក្លាហាន';

  @override
  String get traitValue => 'តម្លៃ (1-10)';

  @override
  String get characterGallery => 'វិចិត្រសាលតួអក្សរ';

  @override
  String get addImage => 'បន្ថែមរូបភាព';

  @override
  String get characterProfile => 'ប្រវត្តិរូប';

  @override
  String get worldMap => 'ផែនទីពិភពលោក';

  @override
  String get uploadMap => 'បង្ហោះផែនទី';

  @override
  String get addPin => 'បន្ថែមម្ជុល';

  @override
  String get editPin => 'កែសម្រួល Pin';

  @override
  String get pinTitle => 'ឈ្មោះទីតាំង';

  @override
  String get pinDescription => 'ការពិពណ៌នាទីតាំង';

  @override
  String get noPinsYet => 'មិន​ទាន់​បាន​បន្ថែម​ម្ជុល​នៅ​ឡើយ​ទេ។';

  @override
  String get noMapYet => 'មិនទាន់បានបង្ហោះផែនទីពិភពលោកនៅឡើយទេ។';

  @override
  String get tapToAddPin => 'ចុចលើផែនទីដើម្បីបន្ថែមម្ជុល';

  @override
  String get authorControls => 'ការគ្រប់គ្រងអ្នកនិពន្ធ';

  @override
  String get visibilitySettings => 'ការកំណត់ភាពមើលឃើញ';

  @override
  String get hideItem => 'លាក់';

  @override
  String get showItem => 'បង្ហាញ';

  @override
  String get spoilerProtection => 'ការការពារ Spoiler';

  @override
  String get visibleAfterChapter => 'អាចមើលឃើញបន្ទាប់ពីជំពូក';

  @override
  String get worldStats => 'ស្ថិតិពិភពលោក';

  @override
  String get hiddenItems => 'ធាតុដែលលាក់';

  @override
  String get visibleItems => 'ធាតុដែលមើលឃើញ';

  @override
  String get exploreWorld => 'រុករកពិភពលោក';

  @override
  String get worldBuilding => 'អគារពិភពលោក';

  @override
  String get noContentYet => 'មិនទាន់មានខ្លឹមសារបន្ថែមទេ។';

  @override
  String get writeToCreateStory => 'សរសេរដើម្បីបង្កើតរឿង';

  @override
  String get recordToCreateStory => 'កត់ត្រាដើម្បីបង្កើតរឿង';

  @override
  String get voiceNoteManagementDesc =>
      'មានកំណត់ចំណាំសំឡេងដែលភ្ជាប់ជាមួយរឿងរបស់អ្នក។ តើអ្នកចង់ធ្វើអ្វី?';

  @override
  String get draftAutoLoaded => 'សេចក្តីព្រាងដែលផ្ទុកដោយស្វ័យប្រវត្តិ';

  @override
  String get draftFound => 'សេចក្តីព្រាងបានរកឃើញ';

  @override
  String get draftRestoreQuestion =>
      'អ្នកមានសេចក្តីព្រាងដែលមិនបានរក្សាទុក។ តើអ្នកចង់ផ្ទុកវាទេ?';

  @override
  String get noDelete => 'ទេ លុប';

  @override
  String get yesLoad => 'បាទ ផ្ទុក';

  @override
  String get selectHint => 'ជ្រើសរើស...';

  @override
  String get currentMembers => 'សមាជិកបច្ចុប្បន្ន';

  @override
  String get charactersCount => 'រាប់តួអក្សរ';

  @override
  String get wordCountLabel => 'រាប់ពាក្យ';

  @override
  String get overview => 'ទិដ្ឋភាពទូទៅ';

  @override
  String get analytics => 'វិភាគ';

  @override
  String get quickLook => 'រកមើលរហ័ស';

  @override
  String get likesNoun => 'ចូលចិត្ត';

  @override
  String get commentsNoun => 'មតិយោបល់';

  @override
  String get libraryNoun => 'បណ្ណាល័យ';

  @override
  String get authorNoteTab => 'កំណត់ចំណាំរបស់អ្នកនិពន្ធ';

  @override
  String get storyTip => 'រឿងនិទាន';

  @override
  String get dashboardAuthorNoteDesc =>
      'ត្រូវប្រាកដថារូបភាពគម្របរបស់អ្នកមានគុណភាពខ្ពស់។ អ្នកអានចុចលើគម្របទាក់ទាញ 40% បន្ថែមទៀត។';

  @override
  String get formatInteractive => 'រឿងអន្តរកម្ម';

  @override
  String get formatStandard => 'ស្តង់ដារ';

  @override
  String get interactiveStoryDesc =>
      'បង្កើតរឿងប្រឌិតអន្តរកម្មជាមួយនឹងផ្លូវបំបែក និងចុងបញ្ចប់ផ្សេងៗគ្នាដោយផ្អែកលើជម្រើសរបស់អ្នកអាន។';

  @override
  String get standardStoryDesc =>
      'បទពិសោធន៍អានលីនេអ៊ែរតាមបែបប្រពៃណី សរសេរជំពូកដោយជំពូក។';

  @override
  String get nodes => 'ថ្នាំង';

  @override
  String get roadmap => 'ផែនទីផ្លូវ';

  @override
  String get howToWriteInteractive => 'របៀបសរសេររឿងអន្តរកម្ម?';

  @override
  String get howToWriteStep1Title => 'បង្កើតថ្នាំងចាប់ផ្តើម';

  @override
  String get howToWriteStep1Desc =>
      'ថ្នាំងដំបូងដែលអ្នកបន្ថែមក្លាយជាចំណុចចូលរបស់រឿង។';

  @override
  String get howToWriteStep2Title => 'សរសេរអត្ថបទរឿង';

  @override
  String get howToWriteStep2Desc =>
      'សរសេរកថាខណ្ឌដែលអ្នកអាននឹងឃើញនៅខាងក្នុងថ្នាំង។';

  @override
  String get howToWriteStep3Title => 'បន្ថែមជម្រើសនៃការសម្រេចចិត្ត';

  @override
  String get howToWriteStep3Desc =>
      'បន្ថែមប៊ូតុងដូចជា \'ទៅឆ្វេង\', \'ទៅស្តាំ\' សម្រាប់អ្នកអាន។';

  @override
  String get howToWriteStep4Title => 'ភ្ជាប់ថ្នាំងជាមួយគ្នា';

  @override
  String get howToWriteStep4Desc =>
      'ជ្រើសរើសថ្នាំងណាដែលការសម្រេចចិត្តនីមួយៗនាំទៅដល់។';

  @override
  String get howToWriteStep5Title => 'កំណត់ចំណុចបញ្ចប់';

  @override
  String get howToWriteStep5Desc =>
      'សម្គាល់ថ្នាំងដែលរឿងបញ្ចប់ជា \'ចំណុចបញ្ចប់\'។';

  @override
  String get gotItClose => 'យល់ហើយ បិទ';

  @override
  String get totalNodes => 'ថ្នាំងសរុប';

  @override
  String get endPoints => 'ពិន្ទុបញ្ចប់';

  @override
  String get noChoiceNodes => 'គ្មានជម្រើស';

  @override
  String get unlinkedOptions => 'មិនភ្ជាប់';

  @override
  String get fullyLinked => 'ភ្ជាប់យ៉ាងពេញលេញ';

  @override
  String get missingLink => 'បាត់តំណ';

  @override
  String get noOptions => 'គ្មានជម្រើស';

  @override
  String get endNode => 'ថ្នាំងបញ្ចប់';

  @override
  String get unlinked => 'មិនភ្ជាប់';

  @override
  String get notSet => 'មិនបានកំណត់';

  @override
  String nodeOptions(int count) {
    return 'ជម្រើស៖ $count';
  }

  @override
  String get deleteNodeWarning =>
      'តើអ្នកប្រាកដថាចង់លុបថ្នាំងនេះ និងជម្រើសដែលបានភ្ជាប់របស់វាទេ?';

  @override
  String get treeStartNode => 'ចាប់ផ្តើមថ្នាំង';

  @override
  String get treeNormalNode => 'ថ្នាំងធម្មតា។';

  @override
  String get treeEndNode => 'ថ្នាំងបញ្ចប់';

  @override
  String get treeWarning => 'បាត់/កំហុស';

  @override
  String routeTo(String target) {
    return 'គោលដៅ៖ $target';
  }

  @override
  String get nodeEditor => 'កម្មវិធីនិពន្ធ Node';

  @override
  String get addNode => 'បន្ថែមថ្នាំងថ្មី។';

  @override
  String get editNode => 'កែសម្រួលថ្នាំង';

  @override
  String get nodeTitle => 'ចំណងជើងថ្នាំង';

  @override
  String get nodeContent => 'ខ្លឹមសាររឿង';

  @override
  String get nodeTitleHint => 'ឧទាហរណ៍៖ ព្រៃងងឹត';

  @override
  String get nodeContentHint =>
      'តើមានអ្វីកើតឡើងនៅក្នុងផ្នែកនៃរឿងនេះ? រៀបរាប់ពីកន្លែងកើតហេតុ...';

  @override
  String get nodeIsEnd => 'តើ​នេះ​ជា​ចំណុច​បញ្ចប់​ឬ?';

  @override
  String get nodeIsEndDesc =>
      'ប្រសិនបើជ្រើសរើស នោះគ្មានជម្រើសណាមួយត្រូវបានផ្តល់ឱ្យទេ ហើយរឿងនឹងបញ្ចប់នៅទីនេះ។';

  @override
  String get options => 'ជម្រើស';

  @override
  String get addOption => 'បន្ថែមជម្រើស';

  @override
  String get optionTextHint => 'ឧទាហរណ៍៖ ចូលទៅជ្រៅទៅក្នុងព្រៃ';

  @override
  String get targetNodeNotSet => 'ថ្នាំងគោលដៅមិនត្រូវបានកំណត់ទេ។';

  @override
  String targetNodeSet(String target) {
    return 'គោលដៅ៖ $target';
  }

  @override
  String get selectTargetNode => 'ជ្រើសរើសថ្នាំងគោលដៅ';

  @override
  String get nodeStartStart => 'ចាប់ផ្តើមឡើងវិញ';

  @override
  String nodeTransitions(int count) {
    return 'ជំហាន $count';
  }

  @override
  String get decisionRequired => 'ការ​សម្រេច​ចិត្ត​តម្រូវ​ឱ្យ​មាន​:';

  @override
  String get noOptionForReader => 'មិនមានជម្រើសបន្ថែមសម្រាប់អ្នកអាននៅទីនេះទេ។';

  @override
  String get optionNotLinked =>
      'ជម្រើសនេះមិនទាន់បានភ្ជាប់ទៅ node ណាមួយនៅឡើយទេ!';

  @override
  String get storyEnd => 'ចប់';

  @override
  String storyEndSteps(int count) {
    return 'អ្នកឈានដល់ការបញ្ចប់នេះក្នុងជំហាន $count!';
  }

  @override
  String get storyEndChoices => 'ការជ្រើសរើសរបស់អ្នកនាំអ្នកទៅកាន់ទីបញ្ចប់នេះ។';

  @override
  String get playAgainDiff => 'លេងម្តងទៀតជាមួយនឹងជម្រើសផ្សេងគ្នា';

  @override
  String get badgeInteractive => 'អន្តរកម្ម';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'សៀវភៅអូឌីយ៉ូ';

  @override
  String get likeLoginRequired => 'អ្នកត្រូវចូលដើម្បីចូលចិត្ត។';

  @override
  String get giftLoginRequired => 'អ្នក​ត្រូវ​ចូល​ដើម្បី​ផ្ញើ​អំណោយ។';

  @override
  String giftSentSuccess(int amount) {
    return '$amount កាក់ផ្ញើទៅអ្នកនិពន្ធ! សូមអរគុណ 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'បរាជ័យក្នុងការផ្ញើអំណោយ៖ $error';
  }

  @override
  String errorOccurred(String error) {
    return 'កំហុសបានកើតឡើង៖ $error';
  }

  @override
  String get targetNodeNotFound => 'រកមិនឃើញថ្នាំងគោលដៅទេ។';

  @override
  String get noDataFound => 'រកមិនឃើញទិន្នន័យទេ។';

  @override
  String get goBack => 'ត្រឡប់ទៅវិញ។';

  @override
  String welcomeUser(String name) {
    return 'សូមស្វាគមន៍ $name';
  }

  @override
  String get writeJourneyReady =>
      'តើ​អ្នក​អាច​ធ្វើ​អ្វី​បាន​នៅ​ថ្ងៃ​នេះ​ក្នុង​ដំណើរ​ការ​និពន្ធ​របស់​អ្នក?';

  @override
  String get coAuthors => 'សហអ្នកនិពន្ធ';

  @override
  String get addCoAuthor => 'បន្ថែម';

  @override
  String get noCoAuthorsYet => 'មិនទាន់មានសហអ្នកនិពន្ធនៅឡើយទេ។';

  @override
  String get searchUserHint => 'ស្វែងរកដោយប្រើឈ្មោះអ្នកប្រើប្រាស់...';

  @override
  String get coAuthorInviteTitle => 'ការអញ្ជើញសហអ្នកនិពន្ធ';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName បានបន្ថែមអ្នកជាសហអ្នកនិពន្ធទៅរឿង \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'រឿងគ្មានឈ្មោះ';

  @override
  String get anonymousWriter => 'អ្នកនិពន្ធ';

  @override
  String currentlyEditing(String name) {
    return 'ការកែសម្រួលបច្ចុប្បន្ន៖ $name';
  }

  @override
  String get unnamedCoAuthor => 'សហអ្នកនិពន្ធ';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'យើងសូមណែនាំឱ្យទុកយ៉ាងហោចណាស់ 3 ជំពូកដោយឥតគិតថ្លៃសម្រាប់ Codex Originals ។ ប្រសិនបើអ្នកអានចូលចិត្តជំពូកដំបូង ពួកគេនឹងចង់ទិញរឿងដែលនៅសល់។';

  @override
  String get swipeUpForNextCody => 'អូសឡើងសម្រាប់ Cody\'s បន្ទាប់';

  @override
  String get featuresSection => 'លក្ខណៈពិសេស';

  @override
  String get codexWrapped => 'Codex រុំ';

  @override
  String get codexWrappedDesc => 'សង្ខេបការអានប្រចាំឆ្នាំរបស់អ្នក។';

  @override
  String get readingChallenges => 'ការប្រកួតប្រជែងការអាន';

  @override
  String get readingChallengesDesc => 'កំណត់គោលដៅអានរបស់អ្នក។';

  @override
  String get writingStreak => 'ការសរសេរ Streak';

  @override
  String get writingStreakDesc => 'តាមដានទម្លាប់សរសេរប្រចាំថ្ងៃរបស់អ្នក។';

  @override
  String get bookClubs => 'ក្លឹបសៀវភៅ';

  @override
  String get bookClubsDesc => 'អាន និងពិភាក្សាជាមួយគ្នា';

  @override
  String get writingMarathon => 'សរសេរម៉ារ៉ាតុង';

  @override
  String get writingMarathonDesc => 'ព្រឹត្តិការណ៍រចនាប័ទ្ម NaNoWriMo';

  @override
  String get wrappedLoading => 'សង្ខេបឆ្នាំរបស់អ្នក...';

  @override
  String get wrappedNoData => 'មិនទាន់មានទិន្នន័យគ្រប់គ្រាន់នៅឡើយទេ';

  @override
  String get wrappedNoDataDesc =>
      'បន្តអាននិងសរសេរដើម្បីដោះសោ Codex រុំរបស់អ្នក!';

  @override
  String get wrappedSwipe => 'អូស';

  @override
  String wrappedYourYear(int year) {
    return '$year ជាឆ្នាំរបស់អ្នក!';
  }

  @override
  String get wrappedStoriesRead => 'រឿងដែលបានអាន';

  @override
  String get wrappedTopGenre => 'ប្រភេទកំពូល';

  @override
  String get wrappedTopGenreDesc => 'ប្រភេទដែលលួចបេះដូងអ្នក។';

  @override
  String get wrappedReadingTime => 'ពេលវេលាអានសរុប';

  @override
  String get wrappedReadingTimeDesc => 'ចំណាយពេលរាប់ម៉ោងចូលទៅក្នុងរឿង';

  @override
  String get wrappedWordsRead => 'ពាក្យម៉ារ៉ាតុង';

  @override
  String get wrappedWordsReadDesc => 'ពាក្យអាន';

  @override
  String get wrappedWriterSoul => 'ព្រលឹងអ្នកនិពន្ធ';

  @override
  String get wrappedWriterSoulDesc => 'ពាក្យដែលបានសរសេរ';

  @override
  String wrappedPercentile(int percentile) {
    return 'អ្នកស្ថិតនៅក្នុងកំពូល $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'ក្នុងចំណោមអ្នកអាន Codex';

  @override
  String get wrappedLongestStreak => 'ស្ទ្រីមវែងបំផុត។';

  @override
  String get wrappedLongestStreakDesc => 'ថ្ងៃសរសេរជាប់គ្នា - អស្ចារ្យណាស់!';

  @override
  String get quizTitle => 'តើអ្នកជាតួអង្គមួយណា?';

  @override
  String get quizDesc => 'យកកម្រងសំណួរអំពីបុគ្គលិកលក្ខណៈ!';

  @override
  String get quizYouAre => 'អ្នកគឺជា...';

  @override
  String quizShareText(String name) {
    return 'ខ្ញុំទទួលបាន $name! តើអ្នកជាតួអង្គមួយណា? #Codex';
  }

  @override
  String get quizChatBtn => 'ជជែក';

  @override
  String get quoteStudioTitle => 'កាតសម្រង់';

  @override
  String get quoteStudioShareBtn => 'ចែករំលែក';

  @override
  String get quoteCardTitle => 'កាតសម្រង់';

  @override
  String get quoteShare => 'ចែករំលែក';

  @override
  String get challengesTitle => 'ការប្រកួតប្រជែងការអាន';

  @override
  String get challengesEmpty => 'មិនទាន់មានគោលដៅកំណត់នៅឡើយទេ';

  @override
  String get challengesEmptyDesc =>
      'កំណត់គោលដៅអានដើម្បីបង្កើនការលើកទឹកចិត្តរបស់អ្នក!';

  @override
  String get challengesAddGoal => 'បន្ថែមគោលដៅ';

  @override
  String get challengesPickGoal => 'ជ្រើសរើសគោលដៅ';

  @override
  String get challengesSetTarget => 'កំណត់គោលដៅរបស់អ្នក។';

  @override
  String challengesGoalSet(int target) {
    return 'គោលដៅ៖ $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year គោលដៅនៃការអាន';
  }

  @override
  String get challengeGenreExplorer => 'ប្រភេទ Explorer';

  @override
  String get challengeNewAuthors => 'ការរកឃើញអ្នកនិពន្ធថ្មី។';

  @override
  String get challengeReadingMarathon => 'ការអានម៉ារ៉ាតុង';

  @override
  String get challengeChapterHunter => 'ជំពូកអ្នកប្រមាញ់';

  @override
  String get streakTitle => 'ការសរសេរ Streak';

  @override
  String get streakDaysInRow => 'ថ្ងៃជាប់ៗគ្នា។';

  @override
  String streakLongest(int days) {
    return 'វែងបំផុត៖ $days ថ្ងៃ។';
  }

  @override
  String get streakCalendar => 'ការសរសេរប្រតិទិន';

  @override
  String get streakDailyGoal => 'គោលដៅប្រចាំថ្ងៃ';

  @override
  String get streakRecordStreak => 'កំណត់ត្រាស្ទ្រីម';

  @override
  String get streakFreezing => 'ស្ទ្រីកកំពុងត្រជាក់!';

  @override
  String get streakFreezingDesc =>
      'អ្នកមិនបានសរសេរថ្ងៃនេះទេ។ ជួយសង្គ្រោះចរន្តរបស់អ្នកសម្រាប់ 10 កាក់!';

  @override
  String get streakRescue => 'ជួយសង្គ្រោះ';

  @override
  String get streakRescued => 'Streak ត្រូវបានជួយសង្គ្រោះ! 🔥';

  @override
  String get streakNotEnoughCoins => 'កាក់មិនគ្រប់គ្រាន់ទេ។';

  @override
  String get streakLessLabel => 'តិច';

  @override
  String get streakMoreLabel => 'ច្រើនទៀត';

  @override
  String get streakWords => 'ពាក្យ';

  @override
  String get bookClubTitle => 'ក្លឹបសៀវភៅ';

  @override
  String get bookClubDiscover => 'ស្វែងយល់';

  @override
  String get bookClubMine => 'ក្លឹបរបស់ខ្ញុំ';

  @override
  String get bookClubCreate => 'បង្កើតក្លឹប';

  @override
  String get bookClubJoin => 'ចូលរួម';

  @override
  String get bookClubJoined => 'បាន​ចូល​រួម​ក្លឹប! 🎉';

  @override
  String get bookClubCreated => 'បង្កើតក្លឹប! 🎉';

  @override
  String get bookClubNoClubs => 'មិនទាន់មានក្លឹបនៅឡើយទេ។ បង្កើតដំបូង!';

  @override
  String get bookClubNoJoined => 'អ្នកមិនទាន់បានចូលរួមក្លឹបណាមួយនៅឡើយទេ';

  @override
  String get bookClubName => 'ឈ្មោះក្លឹប';

  @override
  String get bookClubDescription => 'ការពិពណ៌នា';

  @override
  String get bookClubStoryId => 'លេខសម្គាល់រឿង (ជាជម្រើស)';

  @override
  String bookClubMembers(int count) {
    return '$count សមាជិក';
  }

  @override
  String get liveReadingTitle => 'ការអានបន្តផ្ទាល់';

  @override
  String get liveLabel => 'ផ្សាយផ្ទាល់';

  @override
  String get liveListeners => 'អ្នកស្តាប់';

  @override
  String get liveYouAreReading => 'អ្នកកំពុងអាន';

  @override
  String get liveYouAreListening => 'ការស្តាប់';

  @override
  String get liveReading => 'អ្នកកំពុងអាន';

  @override
  String get liveListening => 'ការស្តាប់';

  @override
  String get liveWriteMsg => 'សរសេរសារ...';

  @override
  String get liveChatHint => 'វាយ​សារ...';

  @override
  String get liveSessionEnded => 'វគ្គបានបញ្ចប់';

  @override
  String get betaReaderTitle => 'ជ្រើសរើសកម្មវិធីអានបេតា';

  @override
  String get betaReaderInfo =>
      'អ្នកអានដែលបានជ្រើសរើសអាចអាន និងផ្តល់យោបល់លើជំពូកនេះ មុនពេលវាត្រូវបានបោះពុម្ពផ្សាយ។ អ្នកអាចជ្រើសរើសបានរហូតដល់ 5 នាក់។';

  @override
  String betaReaderSend(int count) {
    return 'ផ្ញើ ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'ផ្ញើទៅ $count អ្នកអានបេតា! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'រកមិនឃើញអ្នកដើរតាមទេ។';

  @override
  String get betaInviteTitle => '📝 ការអញ្ជើញការអានបេតា';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'អ្នកត្រូវបានអញ្ជើញឱ្យអាន \"$storyTitle\" — $storyTitle មុនពេលវាត្រូវបានបោះពុម្ព!';
  }

  @override
  String get marathonTitle => 'សរសេរម៉ារ៉ាតុង';

  @override
  String get marathonStyle => 'រចនាប័ទ្ម NaNoWriMo';

  @override
  String get marathonActiveEvents => 'ព្រឹត្តិការណ៍សកម្ម';

  @override
  String get marathonLeaderboard => '🏆តារាងពិន្ទុ';

  @override
  String get marathonNoEvents => 'មិនមានព្រឹត្តិការណ៍សកម្មនៅពេលនេះទេ។';

  @override
  String get marathonComingSoon => 'ម៉ារ៉ាតុងដ៏ធំចាប់ផ្តើមនៅខែវិច្ឆិកា!';

  @override
  String get marathonJoin => 'ចូលរួម';

  @override
  String marathonTargetWords(int target) {
    return 'គោលដៅ៖ $target ពាក្យ';
  }

  @override
  String get marathonJoined => 'អ្នកបានចូលរួមរត់ម៉ារ៉ាតុង! ✍️';

  @override
  String get marathonWords => 'ពាក្យ';

  @override
  String marathonTarget(int count) {
    return 'គោលដៅ៖ $count ពាក្យ';
  }

  @override
  String marathonWordCount(int count) {
    return '$count ពាក្យ';
  }

  @override
  String get giftChapterTitle => '🎁 កាដូវគ្គ!';

  @override
  String get giftChapterPrice => 'សម្រាប់ 5 កាក់';

  @override
  String get giftSearchUser => 'ស្វែងរកអ្នកប្រើប្រាស់...';

  @override
  String get giftSendBtn => 'ផ្ញើ🎁';

  @override
  String get giftNotEnoughCoins => 'កាក់មិនគ្រប់គ្រាន់ទេ។';

  @override
  String get giftAlreadyOwned => 'អ្នកប្រើប្រាស់នេះជាម្ចាស់ជំពូកនេះរួចហើយ';

  @override
  String get giftNotifTitle => '🎁 អំណោយជំពូក!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender បានផ្តល់អំណោយដល់អ្នកជំពូក \"$sender\"!';
  }

  @override
  String get audioComments => 'មតិ​ជា​សំឡេង';

  @override
  String get audioCommentsRecord => 'កត់ត្រា';

  @override
  String get audioCommentsStop => 'ឈប់';

  @override
  String get audioCommentsEmpty =>
      'មិន​ទាន់​មាន​មតិ​ជា​សំឡេង​នៅ​ឡើយ​ទេ។ ក្លាយជាមនុស្សដំបូង! 🎙️';

  @override
  String get audioCommentAdded => 'បន្ថែម​មតិ​ជា​សំឡេង!';

  @override
  String get spoilerLabel => '⚠️ Spoiler - ប៉ះដើម្បីបង្ហាញ';

  @override
  String purchaseBuyAll(int price) {
    return 'ទិញទាំងអស់ ($priceកាក់)';
  }

  @override
  String get purchaseBuyAllDesc => 'ដោះសោជំពូកទាំងអស់ក្នុងពេលតែមួយ';

  @override
  String get purchaseBuyAllTitle => 'ទិញជំពូកទាំងអស់។';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'ដោះសោជំពូកទាំងអស់សម្រាប់កាក់ $price? (បញ្ចុះតម្លៃ 20%!)';
  }

  @override
  String get purchaseBuyBtn => 'ទិញ';

  @override
  String get purchaseSuccess => 'ជំពូកទាំងអស់ត្រូវបានដោះសោ! 🎉';

  @override
  String get pdfExportTitle => 'ទាញយកជា PDF';

  @override
  String get pdfExportDesc => 'អានរឿងក្រៅបណ្តាញ';

  @override
  String get pdfGenerating => 'កំពុងបង្កើត PDF...';

  @override
  String get pdfGenerateError => 'មិនអាចបង្កើត PDF បានទេ។';

  @override
  String get voiceMappingTitle => 'ផែនទីសំឡេង';

  @override
  String get voiceMappingSave => 'រក្សាទុក';

  @override
  String get voiceMappingInfo =>
      'ជ្រើសរើសសំឡេងផ្សេងគ្នាសម្រាប់តួអក្សរនីមួយៗ។ កំឡុងពេលអាន TTS ការសន្ទនានឹងត្រូវបានអានដោយប្រើសំឡេងដែលបានគូសផែនទី។';

  @override
  String get voiceMappingSaved =>
      'ការ​ធ្វើ​ផែនទី​ជា​សំឡេង​ត្រូវ​បាន​រក្សា​ទុក! 🎙️';

  @override
  String get voiceMappingNarrator => 'អ្នកនិទានរឿង';

  @override
  String get fanficLabel => 'ប្រឌិតរបស់អ្នកគាំទ្រ';

  @override
  String get fanficOriginalStory => 'រឿងដើម';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'តើនេះជារឿងប្រឌិតរបស់អ្នកគាំទ្រមែនទេ?';

  @override
  String get fanficSelectOriginal => 'ជ្រើសរើសរឿងដើម';

  @override
  String get storyViews => 'ទិដ្ឋភាព';

  @override
  String get storyLikes => 'ចូលចិត្ត';

  @override
  String get storyStatus => 'ស្ថានភាព';

  @override
  String get storyCompleted => 'បានបញ្ចប់';

  @override
  String get storyOngoing => 'កំពុងដំណើរការ';

  @override
  String get storyCopyright => 'រក្សាសិទ្ធិ';

  @override
  String get storyAllRightsReserved => 'រក្សាសិទ្ធិគ្រប់យ៉ាង';

  @override
  String get storyTargetAudience => 'ទស្សនិកជនគោលដៅ';

  @override
  String get storyGeneral => 'ទូទៅ';

  @override
  String storyChapter(int num) {
    return 'ជំពូក $num';
  }

  @override
  String get settingsLibrary => 'បណ្ណាល័យ';

  @override
  String get editorPicksManagement => 'ការគ្រប់គ្រងការជ្រើសរើសរបស់អ្នកនិពន្ធ';

  @override
  String get editorPicksAddList => 'បន្ថែមបញ្ជី';

  @override
  String get editorPicksCreateNew => 'បង្កើតថ្មី។';

  @override
  String get editorPicksShowOnHome => 'បង្ហាញនៅលើទំព័រដើម';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'នៅពេលដែលមុខងារនេះបិទ ការជ្រើសរើសនឹងមិនបង្ហាញនៅលើទំព័រដើមទេ។';

  @override
  String get editorPicksNoneYet =>
      'មិន​ទាន់​មាន​ការ​ជ្រើស​រើស​អ្នក​និពន្ធ​នៅ​ឡើយ​ទេ។';

  @override
  String get editorPicksGetStarted =>
      'ចាប់ផ្តើមជាមួយ \"បន្ថែមបញ្ជី\" ឬ \"បង្កើតថ្មី\"';

  @override
  String get editorPicksUntitled => 'គ្មានចំណងជើង';

  @override
  String get editorPicksUnknown => 'មិនស្គាល់';

  @override
  String editorPicksStoryCount(int count) {
    return '$count រឿង';
  }

  @override
  String get editorPicksDeactivate => 'អសកម្ម';

  @override
  String get editorPicksActivate => 'ធ្វើឱ្យសកម្ម';

  @override
  String get editorPicksChangePriority => 'ផ្លាស់ប្តូរអាទិភាព';

  @override
  String get editorPicksEdit => 'កែសម្រួល';

  @override
  String get editorPicksDeleteLabel => 'លុប';

  @override
  String get editorPicksPriorityHint => 'អាទិភាព (ខ្ពស់ជាង = កំពូល)';

  @override
  String get editorPicksCancel => 'បោះបង់';

  @override
  String get editorPicksSave => 'រក្សាទុក';

  @override
  String get editorPicksDeleteTitle => 'លុបការជ្រើសរើស';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" នឹងត្រូវបានលុប។ តើអ្នកប្រាកដទេ?';
  }

  @override
  String get editorPicksDeleteButton => 'លុប';

  @override
  String get editorPicksImportPublicLists => 'នាំចូលបញ្ជីសាធារណៈ';

  @override
  String get editorPicksNoPublicLists => 'រកមិនឃើញបញ្ជីអានសាធារណៈទេ។';

  @override
  String get editorPicksUnnamed => 'គ្មានឈ្មោះ';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator រឿង';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" បានបន្ថែមទៅការជ្រើសរើសរបស់អ្នកកែសម្រួល!';
  }

  @override
  String get editorPicksDefaultCurator => 'កម្មវិធីនិពន្ធ Codex';

  @override
  String get editorPicksNewPickTitle => 'ការជ្រើសរើសនិពន្ធថ្មី។';

  @override
  String get editorPicksTitleLabel => 'ចំណងជើង';

  @override
  String get editorPicksTitleHint => 'សម្រាប់ថ្ងៃវស្សា...';

  @override
  String get editorPicksCuratorLabel => 'ឈ្មោះកម្មវិធីនិពន្ធ';

  @override
  String get editorPicksCoverUrlLabel => 'URL គម្រប (ជាជម្រើស)';

  @override
  String get editorPicksTagsLabel => 'ស្លាក (បំបែកដោយសញ្ញាក្បៀស)';

  @override
  String get editorPicksTagsHint => 'មនោសញ្ចេតនា, ដំណើរផ្សងព្រេង';

  @override
  String get editorPicksCreateButton => 'បង្កើត';

  @override
  String get editorPicksCreatedSuccess => 'ការជ្រើសរើសថ្មីត្រូវបានបង្កើតឡើង!';

  @override
  String get editorPicksEditTitle => 'កែសម្រួលការជ្រើសរើស';

  @override
  String get editorPicksCoverUrlShort => 'គម្រប URL';

  @override
  String get editorPicksTagsShortLabel => 'ស្លាក (សញ្ញាក្បៀស)';

  @override
  String get editorPicksUpdateButton => 'ធ្វើបច្ចុប្បន្នភាព';

  @override
  String get editorPicksSectionTitle => 'ការជ្រើសរើសអ្នកនិពន្ធ';

  @override
  String get storyDnaTitle => 'រឿង DNA របស់អ្នក។';

  @override
  String get storyDnaSubtitle => 'ទម្លាប់អានរបស់អ្នក។';

  @override
  String get writerStories => 'រឿង';

  @override
  String get writerReads => 'អាន';

  @override
  String get writerFollowers => 'អ្នកដើរតាម';

  @override
  String get searchInStories => 'ស្វែងរកក្នុងរឿង...';

  @override
  String get collaboratorsTab => 'អ្នកសហការ';

  @override
  String get quickActions => 'សកម្មភាពរហ័ស';

  @override
  String get previewAction => 'មើលជាមុន';

  @override
  String get finishAction => 'បញ្ចប់';

  @override
  String get continueAction => 'បន្ត';

  @override
  String get mapTab => 'ផែនទី';

  @override
  String get relationsTab => 'ទំនាក់ទំនង';

  @override
  String get detailedAnalysis => 'ការវិភាគលម្អិត';

  @override
  String get analyticsSubtitle => 'ស្វែងយល់ពីដំណើរការរឿងរបស់អ្នក និងទស្សនិកជន។';

  @override
  String get editMetadata => 'កែសម្រួលទិន្នន័យមេតា';

  @override
  String get markAsCompleted => 'សម្គាល់ថាបានបញ្ចប់';

  @override
  String get markAsOngoing => 'សម្គាល់ថាកំពុងបន្ត';

  @override
  String get dangerZone => 'តំបន់គ្រោះថ្នាក់';

  @override
  String get deleteStoryPermanently => 'លុបរឿងជាអចិន្ត្រៃយ៍';

  @override
  String get globalRanking => 'ចំណាត់ថ្នាក់សកល';

  @override
  String get newAudioChapterTitle => 'ជំពូកអូឌីយ៉ូថ្មី។';

  @override
  String get untitledStory => 'គ្មានចំណងជើង';

  @override
  String get anAuthor => 'អ្នកនិពន្ធ';

  @override
  String get tapToContinue => 'ប៉ះដើម្បីបន្ត';

  @override
  String get deleteDraft => 'លុបសេចក្តីព្រាង';

  @override
  String get deleteDraftConfirm =>
      'តើអ្នកប្រាកដថាចង់លុបសេចក្តីព្រាងនេះជារៀងរហូតទេ?';

  @override
  String get deleteAction => 'លុប';

  @override
  String get analysisTab => 'ការវិភាគ';

  @override
  String get notEnoughChaptersForAnalysis =>
      'មិនមានជំពូកគ្រប់គ្រាន់សម្រាប់ការវិភាគទេ។';

  @override
  String get engagementScore => 'ពិន្ទុភ្ជាប់';

  @override
  String get readingConsistency => 'ភាពស៊ីសង្វាក់គ្នានៃការអាន';

  @override
  String get chapterTransitionRate => 'ជំពូក​អត្រា​ការ​ផ្លាស់​ប្តូ​រ (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'គ្រប់គ្រងការជាវ';

  @override
  String get mySubscribers => 'អ្នកជាវរបស់ខ្ញុំ';

  @override
  String get mySubscribersDesc => 'មើលអ្នកជាវរបស់អ្នក។';

  @override
  String get appearance => 'រូបរាង';

  @override
  String get mySubscriptionsTitle => 'ការជាវរបស់ខ្ញុំ';

  @override
  String get webVersionBeta => 'កំណែគេហទំព័រ (បែតា)';

  @override
  String get webServer => 'ម៉ាស៊ីនមេគេហទំព័រ';

  @override
  String webServerRunning(String url) {
    return 'កំពុងដំណើរការ៖ $url';
  }

  @override
  String get webServerDesc =>
      'សរសេររឿងរបស់អ្នកពីកម្មវិធីរុករកតាមអ៊ីនធឺណិតរបស់អ្នក។';

  @override
  String get addressCopied => 'អាសយដ្ឋានត្រូវបានចម្លងទៅក្ដារតម្បៀតខ្ទាស់!';

  @override
  String get webVersionTitle => 'កំណែគេហទំព័រ Codex';

  @override
  String get betaLabel => 'បេតា';

  @override
  String get webVersionDesc =>
      'កំណែគេហទំព័រ Codex បច្ចុប្បន្នស្ថិតក្នុងដំណាក់កាលបេតា និងស្ថិតក្រោមការអភិវឌ្ឍន៍សកម្ម។ មុខងារនេះមានសម្រាប់តែអ្នកនិពន្ធដែលប្រើប្រាស់កម្មវិធីប៉ុណ្ណោះ។';

  @override
  String get whyWebVersion => 'ហេតុអ្វី Web Version?';

  @override
  String get webFeature1 =>
      'សរសេរយ៉ាងស្រួលនៅលើអេក្រង់ធំ — ប្រើអេក្រង់ធំទូលាយ និងក្តារចុចពេញរបស់កុំព្យូទ័រដើម្បីសរសេររឿងរបស់អ្នកកាន់តែមានប្រសិទ្ធភាព។';

  @override
  String get webFeature2 =>
      'ការធ្វើសមកាលកម្មភ្លាមៗ — អ្វីគ្រប់យ៉ាងដែលអ្នកសរសេរនៅលើទូរសព្ទ ឬគេហទំព័ររបស់អ្នកនឹងបង្ហាញភ្លាមៗនៅលើវេទិកាផ្សេងទៀត។';

  @override
  String get webFeature3 =>
      'បទពិសោធន៍សរសេរប្រកបដោយវិជ្ជាជីវៈ — យកបទពិសោធន៍អ្នកនិពន្ធរបស់អ្នកទៅកម្រិតបន្ទាប់ជាមួយនឹងកម្មវិធីនិពន្ធធំទូលាយ របារឧបករណ៍កម្រិតខ្ពស់ និងចំណុចប្រទាក់ដែលតម្រូវតាមកុំព្យូទ័រ។';

  @override
  String get connectionInfo => 'ព័ត៌មាន​ការ​តភ្ជាប់';

  @override
  String get connectionDesc =>
      'បើកអាសយដ្ឋានខាងលើនៅក្នុងកម្មវិធីរុករកតាមអ៊ីនធឺណិតកុំព្យូទ័ររបស់អ្នក។ ទូរស័ព្ទ និងកុំព្យូទ័ររបស់អ្នកត្រូវតែនៅលើបណ្តាញ Wi-Fi តែមួយ។';

  @override
  String get betaWarning =>
      'មុខងារមួយចំនួនអាចត្រូវបានកំណត់កំឡុងពេលបេតា ឬកំហុសដែលមិនរំពឹងទុកអាចកើតឡើង។ វាគាំទ្រ 13 ភាសាផ្សេងគ្នា ប៉ុន្តែប្រហែលជាមានការបកប្រែបាត់។ មតិកែលម្អរបស់អ្នកមានតម្លៃណាស់សម្រាប់ពួកយើង។';

  @override
  String get okButton => 'យល់ព្រម';

  @override
  String get themeTitle => 'ប្រធានបទ';

  @override
  String get themeLight => 'ពន្លឺ';

  @override
  String get themeDark => 'ងងឹត';

  @override
  String get themeSystem => 'ប្រព័ន្ធ';

  @override
  String get chooseTheme => 'ជ្រើសរើសប្រធានបទ';

  @override
  String get followDeviceSetting => 'អនុវត្តតាមការកំណត់ឧបករណ៍';

  @override
  String get brightTheme => 'ប្រធានបទភ្លឺ';

  @override
  String get darkThemeDesc => 'ប្រធានបទងងឹត';

  @override
  String get wrappedTotalReadTime => 'ពេលវេលាអានសរុប';

  @override
  String get wrappedReadHoursDesc => 'ម៉ោងធ្លាក់ចូលទៅក្នុងរឿង';

  @override
  String get wrappedWordMarathon => 'ពាក្យម៉ារ៉ាតុង';

  @override
  String get wrappedAuthorSoul => 'អ្នកនិពន្ធ Soul';

  @override
  String get wrappedWordsWrittenDesc => 'ពាក្យដែលបានសរសេរ';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'កំពូល $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'ក្នុងចំណោមអ្នកអាន Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days ថ្ងៃ។';
  }

  @override
  String get wrappedStreakDesc => 'សរសេរជាប់គ្នា - អស្ចារ្យណាស់!';

  @override
  String get wrappedKeepExploring => 'បន្តរុករក!';

  @override
  String get challengeYearlyBooksDesc => 'តើអ្នកនឹងអានរឿងប៉ុន្មាននៅឆ្នាំនេះ?';

  @override
  String get challengeMonthlyGenres => 'ប្រភេទ Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'អានរឿងក្នុងប្រភេទផ្សេងៗគ្នាក្នុងខែនេះ។';

  @override
  String get challengeNewAuthorsDesc => 'ស្វែងរកអ្នកនិពន្ធថ្មីនៅឆ្នាំនេះ។';

  @override
  String get challengeReadingHours => 'ការអានម៉ារ៉ាតុង';

  @override
  String get challengeReadingHoursDesc => 'តើអ្នកនឹងអានប៉ុន្មានម៉ោងនៅឆ្នាំនេះ?';

  @override
  String get challengeChaptersRead => 'ជំពូកអ្នកប្រមាញ់';

  @override
  String get challengeChaptersReadDesc =>
      'តើអ្នកនឹងបញ្ចប់ប៉ុន្មានជំពូកនៅឆ្នាំនេះ?';

  @override
  String get challengeTypeTitle1 => 'គោលដៅនៃការអានប្រចាំឆ្នាំ';

  @override
  String get challengeTypeTitle2 => 'ប្រភេទ Explorer';

  @override
  String get challengeTypeTitle3 => 'ការរកឃើញអ្នកនិពន្ធថ្មី។';

  @override
  String get challengeTypeTitle4 => 'ការអានម៉ារ៉ាតុង';

  @override
  String get challengeTypeTitle5 => 'ជំពូកអ្នកប្រមាញ់';

  @override
  String get challengeTypeDesc1 => 'អានរឿង';

  @override
  String get challengeTypeDesc2 => 'រកឃើញប្រភេទផ្សេងគ្នា';

  @override
  String get challengeTypeDesc3 => 'ស្វែងរកអ្នកនិពន្ធថ្មី។';

  @override
  String get challengeTypeDesc4 => 'អានម៉ោង';

  @override
  String get challengeTypeDesc5 => 'បញ្ចប់ជំពូក';

  @override
  String get bookClubNotStarted => 'មិនទាន់បានចាប់ផ្តើមនៅឡើយទេ';

  @override
  String get bookClubDefaultName => 'ក្លឹបសៀវភៅ';

  @override
  String get bookClubWeek1 => 'សប្តាហ៍ទី 1';

  @override
  String get challengeDefault => 'ការប្រកួតប្រជែង';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'កំពុងវាយ...';

  @override
  String get startChatConversation => 'ផ្ញើសារដំបូងដើម្បីចាប់ផ្តើមការសន្ទនា។';

  @override
  String get chatBubblePost => 'ប្រកាស';

  @override
  String get chatBubblePostNotFound => 'រកមិនឃើញប្រកាស';

  @override
  String get chatBubbleAnonymous => 'អនាមិក';

  @override
  String get chatBubbleStory => 'រឿង';

  @override
  String get chatBubbleRead => 'អាន';

  @override
  String get errorLoadingContent => 'កំហុសក្នុងការផ្ទុកមាតិកា។';

  @override
  String get newLikeTitle => 'Like ថ្មី!';

  @override
  String chapterWithNumber(int number) {
    return 'ជំពូក $number';
  }

  @override
  String get nextChapter => 'ជំពូកបន្ទាប់';

  @override
  String get prevChapter => 'ជំពូកមុន។';

  @override
  String get shareSelectedText => 'ចែករំលែកអត្ថបទដែលបានជ្រើសរើស';

  @override
  String get selectTextFirst => 'ជ្រើសរើសអត្ថបទជាមុនសិន';

  @override
  String get shareAsDiscussionDescription =>
      'ចែករំលែកជាប្រកាសនៅក្នុងការពិភាក្សា';

  @override
  String get shareStoryToFriendDescription => 'ផ្ញើរឿងជាសារ';

  @override
  String get selectTextToShare => 'ជ្រើសរើសអត្ថបទដើម្បីចែករំលែក';

  @override
  String get autoArrange => 'រៀបចំដោយស្វ័យប្រវត្តិ';

  @override
  String get factionPowerInfluence => 'តម្លៃថាមពល និងឥទ្ធិពល';

  @override
  String get factionPower => 'ថាមពល';

  @override
  String get factionInfluence => 'ឥទ្ធិពល';

  @override
  String get factionLeader => 'មេដឹកនាំបក្ស';

  @override
  String get factionLeaderRole => 'អ្នកដឹកនាំ';

  @override
  String get factionNoLeaderSelected => 'គ្មានអ្នកដឹកនាំត្រូវបានជ្រើសរើស';

  @override
  String get factionNoLeader => 'គ្មានអ្នកដឹកនាំ';

  @override
  String get factionNoMembers =>
      'នៅ​មិន​ទាន់​មាន​សមាជិក​ក្នុង​បក្ស​នេះ​នៅ​ឡើយ​ទេ។';

  @override
  String factionPowerPercent(String value) {
    return 'កម្លាំងបក្ស៖ $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'ឥទ្ធិពល៖ $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'អ្នកដឹកនាំ៖ $name';
  }

  @override
  String get factionPowerLabel => 'ថាមពល';

  @override
  String get factionInfluenceLabel => 'ឥទ្ធិពល';

  @override
  String get timelineDateLabel => 'កាលបរិច្ឆេទ / ពេលវេលា';

  @override
  String get mapLoadError => 'ផែនទីមិនអាចផ្ទុកបានទេ (CORS / Network)';

  @override
  String get mapCartographyPanel => 'ផ្ទាំងគំនូរជីវចល។';

  @override
  String get mapAllLocations => 'ទីតាំងទាំងអស់។';

  @override
  String get mapNoLocationsFound => 'រកមិនឃើញទីតាំងទេ។';

  @override
  String get mapPinLocationType => 'ប្រភេទទីតាំង';

  @override
  String get mapPinDefault => 'ចំណុចស្តង់ដារ';

  @override
  String get mapPinCastle => 'ប្រាសាទ / បន្ទាយ';

  @override
  String get mapPinCity => 'ទីក្រុង / ការតាំងទីលំនៅ';

  @override
  String get mapPinForest => 'ព្រៃ / តំបន់';

  @override
  String get mapPinDungeon => 'គុកងងឹត / Cellar';

  @override
  String get mapPinTemple => 'ប្រាសាទ / តំបន់ពិសិដ្ឋ';

  @override
  String get relationTreeView => 'ដើមឈើគ្រួសារ';

  @override
  String get relationNetworkView => 'បណ្តាញទំនាក់ទំនង';

  @override
  String generationLevel(int level) {
    return 'ជំនាន់ $level';
  }

  @override
  String get spouse => 'ប្តីប្រពន្ធ';

  @override
  String get siblings => 'បងប្អូនបង្កើត';

  @override
  String get descendants => 'កូនចៅ';

  @override
  String get ancestors => 'ដូនតា';

  @override
  String get familyTreeTab => 'ដើមឈើគ្រួសារ';

  @override
  String get moreFamilyTrees => 'ច្រើនទៀត';

  @override
  String get createFamilyTree => 'បង្កើតមែកធាងគ្រួសារ';

  @override
  String get familyTreeName => 'ឈ្មោះគ្រួសារ';

  @override
  String get familyTreeNameHint => 'ឧ. គ្រួសារ Crawley';

  @override
  String get addFamilyMember => 'បន្ថែមសមាជិក';

  @override
  String get editFamilyMember => 'កែសម្រួលសមាជិក';

  @override
  String get memberName => 'ឈ្មោះ';

  @override
  String get memberNameHint => 'បញ្ចូលឈ្មោះរបស់មនុស្ស';

  @override
  String get relatedTo => 'ពាក់ព័ន្ធ';

  @override
  String get relationLabelTitle => 'ទំនាក់ទំនង';

  @override
  String get relationLabelHint => 'ឧ. កូនប្រុស កូនស្រី ប្រពន្ធ ចៅ...';

  @override
  String get familyFounder => 'ស្ថាបនិកគ្រួសារ';

  @override
  String get noFamilyTreesYet => 'មិន​ទាន់​បាន​បង្កើត​ដើមឈើ​គ្រួសារ​នៅ​ឡើយ​ទេ។';

  @override
  String get noMembersYet =>
      'មិនមានសមាជិកនៅក្នុងដើមឈើនេះនៅឡើយទេ។\nចាប់ផ្តើមដោយបន្ថែមស្ថាបនិក។';

  @override
  String get deleteFamilyTree => 'លុប Family Tree';

  @override
  String get deleteMember => 'លុបសមាជិក';

  @override
  String get familyTreeDeleteConfirm =>
      'តើអ្នកប្រាកដថាចង់លុបមែកធាងគ្រួសារនេះ និងសមាជិកទាំងអស់របស់វាទេ?';

  @override
  String get memberDeleteConfirm => 'តើអ្នកប្រាកដថាចង់លុបសមាជិកនេះទេ?';

  @override
  String get familyTreeCreated => 'មែកធាងគ្រួសារត្រូវបានបង្កើតឡើង។';

  @override
  String get selectNone => 'គ្មាន (ឫសដូនតា)';

  @override
  String get founderLabel => 'ស្ថាបនិក';

  @override
  String get swipeUpDiscover => 'អូសឡើងលើដើម្បីស្វែងរក';

  @override
  String get postSaved => 'រក្សាទុកសារបង្ហោះ!';

  @override
  String get postUnsaved => 'បានលុបសារបង្ហោះចេញពីការរក្សាទុក។';

  @override
  String dailySwipesRemaining(int count) {
    return 'ការអូសប្រចាំថ្ងៃទៅឆ្វេង៖ $count';
  }

  @override
  String get matchEveryone => 'គ្រប់គ្នា';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'ចំណាប់អារម្មណ៍ចែករំលែក៖ $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'ចែករំលែករសជាតិប្រឌិត ✍️';

  @override
  String get authorCompatibility => 'ភាពឆបគ្នារបស់អ្នកនិពន្ធ✨';

  @override
  String get itsAMatch => 'វា​ជា​ការ​ប្រកួត​មួយ! 🎉';

  @override
  String get icebreakerPrompt =>
      'អ្នកបំបែកទឹកកក៖ សួរពួកគេ៖\n“តើ​អ្វី​ដែល​ជំរុញ​ចិត្ត​អ្នក​ខ្លាំង​បំផុត​ពេល​សរសេរ?” ✍️';

  @override
  String get addBook => 'បន្ថែមសៀវភៅ';

  @override
  String get matchProfilePreviewReason => 'ការមើលប្រវត្តិរូបជាមុន✨';

  @override
  String get profileDefaultName => 'ឈ្មោះ';

  @override
  String get genrePsychology => 'ចិត្តវិទ្យា';

  @override
  String get genrePersonalGrowth => 'ការលូតលាស់ផ្ទាល់ខ្លួន';

  @override
  String get focusModeTitle => 'របៀបផ្តោតអារម្មណ៍ (Pomodoro)';

  @override
  String get focusModeTooltip => 'របៀបផ្តោតអារម្មណ៍ (Pomodoro)';

  @override
  String get focusModeDescription =>
      'កំណត់ពេលវេលាអានរបស់អ្នក ហើយបន្តផ្តោតអារម្មណ៍។ អ្នកនឹងទទួលបាន 25 XP នៅពេលដល់ម៉ោង!';

  @override
  String get focusModeComplete =>
      'អ្នកបានបញ្ចប់មុខងារ Focus ដោយជោគជ័យ! អ្នកទទួលបាន 25 XP ។';

  @override
  String get focusModeCongrats => 'អបអរសាទរ!';

  @override
  String get focusModeClose => 'បិទ';

  @override
  String get focusModePause => 'ផ្អាក';

  @override
  String get focusModeResume => 'បន្ត';

  @override
  String get focusModeStop => 'ឈប់';

  @override
  String get focusModeTestLabel => '10 វិនាទី (របៀបសាកល្បង)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes នាទី';
  }

  @override
  String get messagesTab => 'សារ';

  @override
  String get newDiscussion => 'ការពិភាក្សាថ្មី។';

  @override
  String get filters => 'តម្រង';

  @override
  String get allPosts => 'ប្រកាសទាំងអស់។';

  @override
  String get popularTopics => 'ប្រធានបទពេញនិយម';

  @override
  String get myPosts => 'ប្រកាសរបស់ខ្ញុំ';

  @override
  String get communityFeed => 'មតិព័ត៌មានសហគមន៍';

  @override
  String get searchDiscussionsHint => 'ស្វែងរកការពិភាក្សា...';

  @override
  String get popupAnnouncements => 'ប្រកាសលេចឡើង';

  @override
  String get popupAnnouncementsDesc =>
      'គ្រប់គ្រងការលេចឡើងនៃសេចក្តីប្រកាសផ្ទាល់ខ្លួនដែលបង្ហាញដល់អ្នកប្រើប្រាស់នៅលើកម្មវិធី និងការបើកដំណើរការគេហទំព័រ។';

  @override
  String get newPopupAnnouncement => 'សេចក្តីប្រកាសព័ត៌មានលេចឡើងថ្មី។';

  @override
  String get editPopupAnnouncement => 'កែសម្រួលសេចក្តីប្រកាស';

  @override
  String get popupTitle => 'ចំណងជើងប្រកាស';

  @override
  String get popupMessage => 'សារ​ប្រកាស';

  @override
  String get popupImageUrl => 'URL រូបភាពបដា (ជាជម្រើស)';

  @override
  String get popupButtonText => 'អត្ថបទប៊ូតុង';

  @override
  String get popupActionUrl => 'តំណសកម្មភាព (URL - ជាជម្រើស)';

  @override
  String get popupActiveDays => 'បង្ហាញរយៈពេល';

  @override
  String get popupPlatform => 'វេទិកាគោលដៅ';

  @override
  String get popupAllPlatforms => 'វេទិកាទាំងអស់។';

  @override
  String get popupOnlyMobile => 'ទូរស័ព្ទចល័តតែប៉ុណ្ណោះ';

  @override
  String get popupOnlyWeb => 'គេហទំព័រតែប៉ុណ្ណោះ';

  @override
  String get popupPublishNow => 'បោះផ្សាយឥឡូវនេះ';

  @override
  String get popupAutoTranslateAll => 'បកប្រែទៅគ្រប់ភាសា';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ បកប្រែដោយស្វ័យប្រវត្តិទៅជា 13 ភាសាដោយជោគជ័យ! ពិនិត្យផ្ទាំងដើម្បីពិនិត្យ។';

  @override
  String get popupPreview => 'មើលជាមុន';

  @override
  String get popupPreviewMode => 'របៀបមើលជាមុន (ការធ្វើតេស្តគ្រប់គ្រង)';

  @override
  String get popupStatistics => 'ស្ថិតិ';

  @override
  String get popupViews => 'ទិដ្ឋភាព';

  @override
  String get popupClicks => 'ចុច';

  @override
  String get popupCtr => 'អត្រាចុចឆ្លងកាត់ (CTR)';

  @override
  String get popupRemainingDays => 'រយៈពេលដែលនៅសល់';

  @override
  String get popupUnlimited => 'គ្មានដែនកំណត់ / មិនកំណត់';

  @override
  String get popupResetStats => 'កំណត់ស្ថិតិឡើងវិញ';

  @override
  String get popupDeleteConfirm => 'តើអ្នកប្រាកដថាចង់លុបការប្រកាសនេះទេ?';

  @override
  String get popupResetStatsConfirm =>
      'តើអ្នកប្រាកដថាចង់កំណត់សូចនាករស្ថិតិឡើងវិញទេ?';

  @override
  String get popupNoAnnouncements =>
      'មិន​ទាន់​មាន​ការ​ប្រកាស​លេចឡើង​នៅ​ឡើយ​ទេ។';

  @override
  String get popupInspectNow => 'ពិនិត្យឥឡូវនេះ';

  @override
  String get subscriptionMobileOnlyNotice =>
      'ដើម្បីជាវអ្នកនិពន្ធ និងចូលប្រើមាតិកាពិសេស សូមប្រើកម្មវិធីទូរស័ព្ទ Codex ។';

  @override
  String get subscriptionRequiredNotice =>
      'កម្មវិធីជាវមិនត្រូវបានអនុម័ត ឬសកម្មទេ។';

  @override
  String get directMessages => 'សារផ្ទាល់';

  @override
  String get selectChatToStart =>
      'ជ្រើសរើសការសន្ទនាពីបញ្ជីដើម្បីចាប់ផ្តើមជជែក។';

  @override
  String get searchChats => 'ស្វែងរកការជជែក ឬអ្នកប្រើប្រាស់...';

  @override
  String get typeYourMessage => 'វាយ​សារ...';

  @override
  String get onlineNow => 'អនឡាញ';

  @override
  String get adminPortal => 'វិបផតថលអ្នកគ្រប់គ្រង Codex';

  @override
  String get adminPortalSubtitle =>
      'ប្រព័ន្ធ មាតិកា និងមជ្ឈមណ្ឌលគ្រប់គ្រងអ្នកប្រើប្រាស់ពេញលេញ';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'លុបរឿង';

  @override
  String get kullanicilarinCihazDilineGore =>
      'វាផ្ញើការជូនដំណឹងអំពីផ្កា Emoji តាមភាសាឧបករណ៍របស់អ្នកប្រើប្រាស់។';

  @override
  String get profilBasariylaTamamlandi => 'Profile បានបញ្ចប់ដោយជោគជ័យ!';

  @override
  String get yetkisizErisim => '⛔ ការចូលប្រើដោយគ្មានការអនុញ្ញាត';

  @override
  String get yeniHikayeBaslat => 'ចាប់ផ្តើមរឿងថ្មី។';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'រូបភាពធំដែលនឹងបង្ហាញនៅផ្នែកខាងលើនៃកម្រងព័ត៌មានរបស់អ្នក។ បានណែនាំ៖ 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ ការជូនដំណឹងត្រូវបានផ្ញើដើម្បីរាប់អ្នកប្រើប្រាស់!';

  @override
  String get buHikayeYetiskinIcerik => 'រឿងនេះមានខ្លឹមសារសម្រាប់មនុស្សពេញវ័យ។';

  @override
  String get gider => 'ចំណាយ';

  @override
  String get dugumKaydedildi => 'ថ្នាំងត្រូវបានរក្សាទុក។';

  @override
  String get str1Bolum => '1 វគ្គ';

  @override
  String get yeniBolumYaz => 'សរសេរជំពូកថ្មី។';

  @override
  String get hikayeYayinlansinMi => 'បោះពុម្ពរឿង?';

  @override
  String get kanalBulunamadi => 'រកមិនឃើញឆានែលទេ។';

  @override
  String get str7Gun1Hafta => '7 ថ្ងៃ (1 សប្តាហ៍)';

  @override
  String get hataNexterror => 'កំហុស៖ next.error';

  @override
  String get paraKazanmaSatinAlma => 'ការរកលុយ ការទិញ និងទំនួលខុសត្រូវ';

  @override
  String get istatistiklerSifirlandi => 'ស្ថិតិត្រូវបានកំណត់ឡើងវិញ។';

  @override
  String get henuzYorumYoknilkYorumu =>
      'មិន​ទាន់​មាន​មតិ។\\nធ្វើ​ជា​អ្នក​ដំបូង​ដែល​បញ្ចេញ​មតិ!';

  @override
  String get ellerSerbestAkilliKaydirma => 'ការរមូរឆ្លាតវៃដោយដៃដោយឥតគិតថ្លៃ';

  @override
  String get bolumBasligiYazin => 'សរសេរចំណងជើងផ្នែក...';

  @override
  String get hikayeyiSil1 => 'លុបរឿង';

  @override
  String get bosBolumEkle => 'បន្ថែមផ្នែកទទេ';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'អ្នកមិនអាចផ្ញើអំណោយទៅរឿងផ្ទាល់ខ្លួនរបស់អ្នកបានទេ!';

  @override
  String get ortalamaOkumaSuresi => 'ម៉ោងអានជាមធ្យម';

  @override
  String get kapakFotografiGuncellendi => 'បានធ្វើបច្ចុប្បន្នភាពរូបថតគម្រប!';

  @override
  String get buHikayeIcinHediye => 'មុខងារផ្ញើអំណោយមិនសកម្មសម្រាប់រឿងនេះទេ។';

  @override
  String get henuzTartismaBulunmuyor => 'មិនទាន់មានការពិភាក្សានៅឡើយ។';

  @override
  String get girisYapmalisiniz => 'អ្នកត្រូវតែចូល។';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'អ្នកជំនួយបានរៀបចំដំណើរផ្សងព្រេងរបស់អ្នក!';

  @override
  String get magazaUrunIdSku => 'លេខសម្គាល់ផលិតផលហាង (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ផ្ញើការជូនដំណឹងទៅកាន់អ្នកប្រើប្រាស់ទាំងអស់។';

  @override
  String get bolumleriYonet => 'គ្រប់គ្រងផ្នែក';

  @override
  String get girisYapmanizGerekiyor => 'អ្នកត្រូវចូល';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'នៅពេលអ្នកបន្ថែមថ្នាំង ផែនទីផ្លូវនឹងត្រូវបានបង្កើតដោយស្វ័យប្រវត្តិ។';

  @override
  String get islemYapiliyor => 'ប្រតិបត្តិការកំពុងដំណើរការ...';

  @override
  String get ulkeDagilimi => '🌍 ការចែកចាយតាមប្រទេស';

  @override
  String get tarihformatdatedata => 'DATE៖ _formatDate(ទិន្នន័យ[';

  @override
  String get metinKopyalandi => 'អត្ថបទត្រូវបានចម្លង';

  @override
  String get secenekI1Orn => 'ជម្រើស i + 1 (ឧ៖ ផ្លាស់ទីទៅឆ្វេង)';

  @override
  String get profilFotografi => 'រូបថតព័ត៌មានផ្ទាល់ខ្លួន';

  @override
  String get sonGuncellenen => 'ធ្វើបច្ចុប្បន្នភាពចុងក្រោយ';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'ឯកសារអូឌីយ៉ូត្រូវបានផ្ទុកឡើងដោយជោគជ័យ។';

  @override
  String get buyut => 'ពង្រីក';

  @override
  String get hikayeBasariylaSilindi => 'រឿងត្រូវបានលុបដោយជោគជ័យ។';

  @override
  String get henuzKullaniciDilVerisi =>
      'មិនទាន់មានទិន្នន័យភាសាអ្នកប្រើប្រាស់នៅឡើយទេ។';

  @override
  String get codexYoneticiKonsolu => 'កុងសូលអ្នកគ្រប់គ្រង Codex';

  @override
  String get str30Gun1Ay => '30 ថ្ងៃ (1 ខែ)';

  @override
  String get sesEsleme => 'ការផ្គូផ្គងសំឡេង';

  @override
  String get pleaseSelectAChannel => 'សូមជ្រើសរើសរូបភាពឆានែល';

  @override
  String get coinMiktari => 'ប្រាក់កាក់';

  @override
  String get siralamayiGuncelle => 'ធ្វើបច្ចុប្បន្នភាពចំណាត់ថ្នាក់';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex ។ រក្សាសិទ្ធិគ្រប់យ៉ាង។';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'ការបោះឆ្នោតរបស់អ្នកត្រូវបានចុះឈ្មោះដោយជោគជ័យ! ជោគវាសនានៃរឿងកំពុងត្រូវបានកំណត់។';

  @override
  String get gelir => 'ប្រាក់ចំណូល';

  @override
  String get birMesajYazinGondermek =>
      'វាយបញ្ចូលសារ... (Enter to send, Shift+Enter for new line)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'គ្រប់គ្រងសុវត្ថិភាពគណនីរបស់អ្នក និងចំណូលចិត្តអ្នកប្រើប្រាស់។';

  @override
  String get profilFotografiGuncellendi =>
      'បានធ្វើបច្ចុប្បន្នភាពរូបថតព័ត៌មានផ្ទាល់ខ្លួន!';

  @override
  String get profiliGor => 'មើលប្រវត្តិរូប';

  @override
  String get gelismisOzellikler => 'លក្ខណៈពិសេសកម្រិតខ្ពស់';

  @override
  String get sekmeBulunamadi => 'រកមិនឃើញផ្ទាំង';

  @override
  String get appleGirisHatasiE => 'កំហុសក្នុងការចូល Apple៖ e';

  @override
  String get profiliGoruntule => 'មើលប្រវត្តិរូប';

  @override
  String get detayIcinTikla => 'សូមចុចសម្រាប់ព័ត៌មានលម្អិត';

  @override
  String get yapayZekaOzellikleriniTum =>
      'បើក/បិទមុខងារ AI សម្រាប់អ្នកប្រើប្រាស់ទាំងអស់។';

  @override
  String get str1BuradanBasla => '1. ចាប់ផ្តើមនៅទីនេះ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'តើអ្នកប្រាកដថាចង់ចេញពីគណនីរបស់អ្នកមែនទេ?';

  @override
  String get ornekAlintiEkle => '🎲 បន្ថែមសម្រង់គំរូ';

  @override
  String get str3Gun => '3 ថ្ងៃ។';

  @override
  String get hikayeDallanmaHaritasi => 'ផែនទីសាខារឿង';

  @override
  String get enCokOkunan10 => 'កំពូលរឿងទាំង 10 ដែលអានច្រើនជាងគេ';

  @override
  String get yazarVeyaKullaniciAra => 'ស្វែងរកអ្នកនិពន្ធ ឬអ្នកប្រើប្រាស់...';

  @override
  String get buyuMaceraOkulVe =>
      'វេទមន្ត ការផ្សងព្រេង សាលារៀន និងសកលលោកដ៏អស្ចារ្យ';

  @override
  String get ornCodex32Buyuk =>
      'ឧទាហរណ៍៖ Codex 3.2 ការធ្វើបច្ចុប្បន្នភាពសំខាន់ៗ!';

  @override
  String get yeniBolumOlusturVe => 'បង្កើត និងដំឡើងភាគថាសថ្មី។';

  @override
  String get otomatikTaslakOlusturur => 'បង្កើតសេចក្តីព្រាងដោយស្វ័យប្រវត្តិ';

  @override
  String get yorumunuzuYazin => 'សរសេរមតិរបស់អ្នក...';

  @override
  String get lutfenBirHikayeSecin => 'សូមជ្រើសរើសរឿងមួយ។';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'បោះផ្សាយជារឿងដែលត្រូវបង់';

  @override
  String get degistir => 'ផ្លាស់ប្តូរ';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ ការជូនដំណឹងត្រូវបានផ្ញើដើម្បីរាប់អ្នកប្រើប្រាស់ជាភាសា [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'រកមិនឃើញឯកសារដើម្បីលេងទេ។';

  @override
  String get yoneticiPaneliniAc => 'បើកផ្ទាំងគ្រប់គ្រង';

  @override
  String get siralama => 'ការរៀបចំ';

  @override
  String get henuzMesajinizYok => 'អ្នកមិនទាន់មានសារនៅឡើយទេ';

  @override
  String get str10801620Onerilir => '1080 × 1620 ត្រូវបានណែនាំ';

  @override
  String get okumaHizi => 'ល្បឿនអាន';

  @override
  String get lutfenEnAzBir =>
      'សូមបំពេញចំណងជើង និងអត្ថបទប្រកាសជាភាសាយ៉ាងហោចណាស់មួយ។';

  @override
  String get yonlendirmeLinkiUrlTum => 'តំណយោង (URL - ទូទៅសម្រាប់គ្រប់ភាសា)';

  @override
  String get str14Gun2Hafta => '14 ថ្ងៃ (2 សប្តាហ៍)';

  @override
  String get str10Bolum => '10 ភាគ';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'មិនទាន់មានទិន្នន័យយេនឌ័រនៅឡើយទេ។';

  @override
  String get platformKurallariKullanimKosullari =>
      'ច្បាប់នៃវេទិកា លក្ខខណ្ឌនៃការប្រើប្រាស់ និងគោលការណ៍ឯកជនភាព។';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'រូបតំណាងរាងជារង្វង់ដែលនឹងបង្ហាញនៅក្នុងរឿង និងមតិរបស់អ្នក។';

  @override
  String get sehirDagilimi => '🏙️ ការចែកចាយទីក្រុង';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'ផ្ញើការជូនដំណឹងទៅកាន់អ្នកប្រើប្រាស់ទាំងអស់។';

  @override
  String get tumHayaletVerileriSiler =>
      'លុបទិន្នន័យខ្មោចទាំងអស់ និងធ្វើសមកាលកម្មបញ្ជរទៅនឹងទិន្នន័យពិត។';

  @override
  String get altin => 'មាស';

  @override
  String get enCokBegenilen => 'ចូលចិត្តបំផុត។';

  @override
  String get magazaUrunId => 'រក្សាទុកលេខសម្គាល់ផលិតផល';

  @override
  String get enFazla2Secenek => 'ជម្រើសអតិបរមា 2';

  @override
  String get kisaBirAltNot => 'អ្នកអាចបន្ថែមលេខយោងខ្លីៗ ឬបរិបទ។';

  @override
  String get kapakResmiSec => 'ជ្រើសរើសរូបភាពគម្រប';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'អត្ថបទប្រកាសនឹងបង្ហាញដល់អ្នកប្រើប្រាស់...';

  @override
  String get buBolumuSilmekIstediginize =>
      'តើអ្នកប្រាកដថាចង់លុបផ្នែកនេះទេ? សកម្មភាពនេះមិនអាចត្រឡប់វិញបានទេ។';

  @override
  String get nasilYapilir => 'តើធ្វើដូចម្តេច?';

  @override
  String get dileOzelBildirim => 'ការជូនដំណឹងអំពីភាសាជាក់លាក់';

  @override
  String get fotografYuklenemediE => 'បរាជ័យក្នុងការផ្ទុករូបថត៖ e';

  @override
  String get yeniBolumOlusturulduVe =>
      'ផ្នែកថ្មីត្រូវបានបង្កើត និងភ្ជាប់៖ placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'មិន​ទាន់​មាន​សារ​ត្រូវ​បាន​ផ្ញើ​ទៅ​ឆានែល​នៅ​ឡើយ​ទេ។';

  @override
  String get ozelBirArkaPlan =>
      'បង្ហោះរូបថតផ្ទៃខាងក្រោយផ្ទាល់ខ្លួន ឬប្ដូរពណ៌ជម្រាលតាមបំណង។';

  @override
  String get yeniDuyuru => 'សេចក្តីប្រកាសថ្មី។';

  @override
  String get str90Gun3Ay => '90 ថ្ងៃ (3 ខែ)';

  @override
  String get duyuruSilindi => 'ការ​ប្រកាស​ត្រូវ​បាន​លុប។';

  @override
  String get hataSnapshoterror => 'កំហុស៖ snapshot.error';

  @override
  String get yorumGonderilemedi => 'មិន​អាច​ផ្ញើ​មតិ​បាន​ទេ។';

  @override
  String get duyuruyuSil => 'លុប​ការ​ប្រកាស';

  @override
  String get buHikayeyeIlkYorumu => 'ធ្វើជាអ្នកបញ្ចេញមតិមុនគេលើរឿងនេះ!';

  @override
  String get ilkBolumuYaz => 'សរសេរជំពូកទីមួយ';

  @override
  String get gelismisDuzenleyici => 'កម្មវិធីនិពន្ធកម្រិតខ្ពស់';

  @override
  String get bildirimIcerigi => 'ខ្លឹមសារនៃការជូនដំណឹង';

  @override
  String get bolumBasligi => 'ចំណងជើងផ្នែក...';

  @override
  String get buHikayeninTelifHaklari => 'ការរក្សាសិទ្ធិនៃរឿងនេះជារបស់ខ្ញុំ។';

  @override
  String get coinMiktari1 => 'បរិមាណកាក់';

  @override
  String get sesEslemeleriKaydedildi => 'សំឡេង​ត្រូវ​បាន​ថត!';

  @override
  String get str3YazarNotuAciklama =>
      '3. កំណត់ចំណាំ/ការពិពណ៌នារបស់អ្នកនិពន្ធ (ជាជម្រើស)';

  @override
  String get kirpBaslangic => 'ចាប់ផ្តើមកាត់';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'រកប្រាក់ពីស្នាដៃរបស់អ្នក បង្កើនឋានៈអ្នកនិពន្ធរបស់អ្នក និងចូលរួមក្នុងព្រឹត្តិការណ៍នានា។';

  @override
  String get enCokOkunan => 'អានច្រើនបំផុត';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ ប្រកាស​លេច​ឡើង​ច្រើន​ភាសា​បាន​បោះពុម្ព​ដោយ​ជោគជ័យ!';

  @override
  String get sesliOkumaTts => 'អានឱ្យខ្លាំង (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'មើលជាមុន (សាកល្បង)';

  @override
  String get ceviriHatasiE => 'កំហុសក្នុងការបកប្រែ៖ អ៊ី';

  @override
  String get hataE => 'កំហុស៖ អ៊ី';

  @override
  String get sesDosyasiSecilirkenHata =>
      'មាន​បញ្ហា​ក្នុង​ការ​ជ្រើសរើស​ឯកសារ​អូឌីយ៉ូ៖ e';

  @override
  String get konumAlinamadiE => 'បរាជ័យក្នុងការទទួលបានទីតាំង៖ e';

  @override
  String get kayitSirasiVerileriniOnarir => 'ជួសជុលរក្សាទុកទិន្នន័យលំដាប់។';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ ចែកចាយដោយជោគជ័យដល់អ្នកប្រើប្រាស់ទាំងអស់។';

  @override
  String get anaSayfayaDon => 'ត្រឡប់ទៅ ទំព័រដើម វិញ';

  @override
  String get yeniSohbetBaslat => 'ចាប់ផ្តើមការជជែកថ្មី។';

  @override
  String get satis => 'ការលក់';

  @override
  String get vazgec => 'បោះបង់';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'សរសេរប្រយោគ ឬសម្រង់ដែលទាក់ទាញចំណាប់អារម្មណ៍អ្នកអាន។';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'ដំឡើងកំណែសម្រាប់បទពិសោធន៍គ្មានពាណិជ្ជកម្ម វគ្គផ្តាច់មុខ និងច្រើនទៀត។';

  @override
  String get koleksiyonAdi => 'ឈ្មោះ​បណ្តុំ...';

  @override
  String get yeniYorum => 'មតិថ្មី។';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'រឿងរបស់អ្នកនឹងអាចមើលឃើញដល់អ្នកអាន។ តើអ្នកចង់បន្តទេ?';

  @override
  String get kucult => 'កាត់បន្ថយ';

  @override
  String get sistemOnarildiResult => '✅ ជួសជុលប្រព័ន្ធ៖ លទ្ធផល [';

  @override
  String get topluSistemMesaji => 'សារប្រព័ន្ធភាគច្រើន';

  @override
  String get str365Gun1Yil => '365 ថ្ងៃ (1 ឆ្នាំ)';

  @override
  String get burasiHenuzBaglanmadi => 'កន្លែងនេះមិនទាន់ភ្ជាប់ទេ!';

  @override
  String get dileOzelTopluBildirim => 'ការជូនដំណឹងជាកញ្ចប់ជាក់លាក់នៃភាសា';

  @override
  String get mesajIcerigi => 'ខ្លឹមសារនៃសារ';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'វគ្គ​ដែល​អ្នក​អាច​ស្តាប់​បាន​ពី​អ្នក​សម្តែង​សំឡេង​មេ';

  @override
  String get ayarlarYakindaEklenecek =>
      'ការកំណត់នឹងត្រូវបានបន្ថែមក្នុងពេលឆាប់ៗនេះ';

  @override
  String get simdiYukselt => 'ដំឡើងកំណែឥឡូវនេះ';

  @override
  String get yorumBegenisi => 'Comment ចូលចិត្ត';

  @override
  String get oynatmaHatasiE => 'កំហុសក្នុងការចាក់សារថ្មី៖ e';

  @override
  String get gorselAfisUrlIstege => 'រូបភាព / បដា URL (ជាជម្រើស - ទូទៅ)';

  @override
  String get hemenBaslayalim => 'តោះចាប់ផ្តើមឥឡូវនេះ!';

  @override
  String get gecersizGorselUrl => '⚠️ URL រូបភាពមិនត្រឹមត្រូវ';

  @override
  String get ileri => 'ទៅមុខ';

  @override
  String get gumus => 'ប្រាក់';

  @override
  String get yazarlar => 'អ្នកនិពន្ធ';

  @override
  String get siteyeDon => 'ត្រលប់ទៅគេហទំព័រ';

  @override
  String get destekYaniti => 'ការគាំទ្រការឆ្លើយតប';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'ចែករំលែក​សម្រង់​ក្នុង​ផ្ទាំង​ការ​រក​ឃើញ';

  @override
  String get str1HikayeBaglantisiIstege => '1. តំណរឿង (ស្រេចចិត្ត)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 streak day serial • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'បន្តដោយស្វ័យប្រវត្តិប្រចាំខែ';

  @override
  String get ornIncele => 'ឧទាហរណ៍៖ ពិនិត្យឡើងវិញ';

  @override
  String get yetiskinIcerik18 => 'មាតិកាសម្រាប់មនុស្សពេញវ័យ (18+)';

  @override
  String get yorumunuzGonderildi => 'មតិរបស់អ្នកត្រូវបានផ្ញើ!';

  @override
  String get baskaBirHikayedenIlham => 'បំផុសគំនិតដោយរឿងមួយទៀត';

  @override
  String get baslikVeIcerikBos => 'ចំណងជើង និងខ្លឹមសារមិនអាចទទេបានទេ!';

  @override
  String get lutfenOnceBirDilde =>
      'សូមសរសេរចំណងជើង និងសារជាភាសាមួយជាមុនសិន បន្ទាប់មកបកប្រែដោយស្វ័យប្រវត្តិ។';

  @override
  String get herkeseGonder => 'ផ្ញើទៅគ្រប់គ្នា';

  @override
  String get kapakFotografi => 'រូបថតគម្រប';

  @override
  String get cikar => 'ចំណាប់អារម្មណ៍';

  @override
  String get henuzYasVerisiBulunmuyor => 'មិនទាន់មានទិន្នន័យអាយុនៅឡើយទេ។';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'ចំណងជើង (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'សូមបញ្ចូលសម្រង់សម្រង់ ឬអត្ថបទខ្លីៗ។';

  @override
  String get mesajiniz => 'សាររបស់អ្នក...';

  @override
  String get hataOlustuE => 'កំហុសបានកើតឡើង៖ អ៊ី';

  @override
  String get bildirimlerGonderiliyor => '🚀ការជូនដំណឹងកំពុងត្រូវបានផ្ញើ...';

  @override
  String get yalnizcaCodex => 'Codex តែប៉ុណ្ណោះ';

  @override
  String get toplulugunEnCokOkudugu => 'រឿងដែលសហគមន៍អាន និងនិយាយច្រើនជាងគេ';

  @override
  String get ortakliktanCikar => 'ចាកចេញពីភាពជាដៃគូ';

  @override
  String get bolumKaydedildi => 'ភាគដែលបានថត';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'ចូលប្រើការគ្រប់គ្រងប្រព័ន្ធ ការសម្របសម្រួល ហិរញ្ញវត្ថុ និងឧបករណ៍បង្ហាញ។';

  @override
  String get alintilandi => 'ដកស្រង់';

  @override
  String get dahaFazlaGor => 'មើលច្រើនទៀត';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'ចាប់ផ្តើមជាមួយអ្នកជំនួយការ (ការណែនាំ + 2 ការបញ្ចប់)';

  @override
  String get str1Gun => '1 ថ្ងៃ។';

  @override
  String get gorselGonder => 'ផ្ញើរូបភាព';

  @override
  String get bekleyenAbonelikBasvurusuYok => 'មិនមានពាក្យសុំជាវដែលរង់ចាំទេ។';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ អូឌីយ៉ូរឿង និងនិទានរឿង';

  @override
  String get bolumSilindi => 'ផ្នែកត្រូវបានលុប';

  @override
  String get ornHarikaHaber => 'ឧទាហរណ៍៖ ដំណឹងដ៏អស្ចារ្យ! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'លម្អិតរឿងរបស់អ្នក ហើយចែករំលែកវាជាមួយពិភពលោក';

  @override
  String get hikayeleriniKesfetYazVe =>
      'ស្វែងយល់ សរសេរ និងចែករំលែករឿងរបស់អ្នក។';

  @override
  String get hikayeyiGoruntule => 'មើលរឿង';

  @override
  String get bildirimBasligi => 'ចំណងជើងសេចក្តីជូនដំណឹង';

  @override
  String get ornYeniBolumYayinlandi =>
      'ឧទាហរណ៍៖ វគ្គថ្មីបានចេញហើយ សូមអានឥឡូវនេះ! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'អ្នកនិពន្ធភ្លឺថ្មីនៃសហគមន៍';

  @override
  String get silinecek => 'នឹងត្រូវបានលុប';

  @override
  String get buPaneleErismekIcin => 'អ្នកត្រូវតែចូលដើម្បីចូលប្រើបន្ទះនេះ។';

  @override
  String get str2AlintiTeaserMetni => '2. សម្រង់ & អត្ថបទ Teaser';

  @override
  String get henuzAktifOkurVerisi => 'មិនមានទិន្នន័យអ្នកអានសកម្មនៅឡើយទេ។';

  @override
  String get tirnakIcineAl => '❝ បញ្ចូលវាទៅក្នុងសម្រង់';

  @override
  String get ornBolum4 => 'ឧទាហរណ៍៖ ជំពូកទី ៤';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ បានធ្វើបច្ចុប្បន្នភាពការប្រកាសពហុភាសា!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ រាប់អ្នកប្រើប្រាស់អាប់ដេត ជួសជុលប្រវត្តិរូបដែលបាត់!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'គុជដែលលាក់ដោយពិន្ទុខ្ពស់កំពុងរង់ចាំការរកឃើញ';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'កាត់ចុង (លុប)';

  @override
  String get kapsamliSistemOnarimi => 'ការជួសជុលប្រព័ន្ធទូលំទូលាយ';

  @override
  String get romanVeyaOykuKurgusu => 'បង្កើតរឿងប្រលោមលោក ឬរឿងខ្លី';

  @override
  String get str4GorselDegradeTasarimi => '4. ការរចនារូបភាព និងជម្រាល';

  @override
  String get henuzBolumEklenmemis =>
      'មិនទាន់មានជំពូកណាមួយត្រូវបានបន្ថែមនៅឡើយទេ។';

  @override
  String get lutfenBirAlintiVeya1 => 'សូម​សរសេរ​សម្រង់​ឬ​មិន​ច្បាស់។';

  @override
  String get teaserPaylas => 'ចែករំលែក Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'ការរកលុយ ការទិញ និងទំនួលខុសត្រូវ';

  @override
  String get voiceMappingsSaved => 'សំឡេង​ត្រូវ​បាន​ថត!';

  @override
  String get storyLinkOptional => '1. តំណរឿង (ស្រេចចិត្ត)';

  @override
  String get quoteTeaserTextTitle => '2. សម្រង់ & អត្ថបទ Teaser';

  @override
  String get writeCatchySentenceOrQuote =>
      'សរសេរប្រយោគ ឬសម្រង់ដែលទាក់ទាញចំណាប់អារម្មណ៍អ្នកអាន។';

  @override
  String get authorNoteOptional =>
      '3. កំណត់ចំណាំ/ការពិពណ៌នារបស់អ្នកនិពន្ធ (ជាជម្រើស)';

  @override
  String get addShortNoteOrContext => 'អ្នកអាចបន្ថែមលេខយោងខ្លីៗ ឬបរិបទ។';

  @override
  String get imageAndGradientDesign => '4. ការរចនារូបភាព និងជម្រាល';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'បង្ហោះរូបថតផ្ទៃខាងក្រោយផ្ទាល់ខ្លួន ឬប្ដូរពណ៌ជម្រាលតាមបំណង។';

  @override
  String get copyrightBelongsToMe => 'ការរក្សាសិទ្ធិនៃរឿងនេះជារបស់ខ្ញុំ។';

  @override
  String get matureContent18 => 'មាតិកាសម្រាប់មនុស្សពេញវ័យ (18+)';

  @override
  String get storyContainsMatureContent =>
      'រឿងនេះមានខ្លឹមសារសម្រាប់មនុស្សពេញវ័យ។';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'ស៊េរីផ្តាច់មុខដែលអ្នកអាចអានបានតែនៅលើ Codex ប៉ុណ្ណោះ។';

  @override
  String get mostReadAndDiscussedStories =>
      'រឿងដែលសហគមន៍អាន និងនិយាយច្រើនជាងគេ';

  @override
  String get top10ReadStories => 'កំពូលរឿងទាំង 10 ដែលអានច្រើនជាងគេ';

  @override
  String get audioStoriesAndNarrations => '🎙️ អូឌីយ៉ូរឿង និងនិទានរឿង';

  @override
  String get episodesNarratedByMasters =>
      'វគ្គ​ដែល​អ្នក​អាច​ស្តាប់​បាន​ពី​អ្នក​សម្តែង​សំឡេង​មេ';

  @override
  String get magicAdventureSchoolUniverses =>
      'វេទមន្ត ការផ្សងព្រេង សាលារៀន និងសកលលោកដ៏អស្ចារ្យ';

  @override
  String get newShiningAuthorsOfCommunity => 'អ្នកនិពន្ធភ្លឺថ្មីនៃសហគមន៍';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'គុជដែលលាក់ដោយពិន្ទុខ្ពស់កំពុងរង់ចាំការរកឃើញ';

  @override
  String get manageAccountSecurityPreferences =>
      'គ្រប់គ្រងសុវត្ថិភាពគណនីរបស់អ្នក និងចំណូលចិត្តអ្នកប្រើប្រាស់។';

  @override
  String get earnFromWorksAndJoinEvents =>
      'រកប្រាក់ពីស្នាដៃរបស់អ្នក បង្កើនឋានៈអ្នកនិពន្ធរបស់អ្នក និងចូលរួមក្នុងព្រឹត្តិការណ៍នានា។';

  @override
  String get platformRulesTermsPrivacy =>
      'ច្បាប់នៃវេទិកា លក្ខខណ្ឌនៃការប្រើប្រាស់ និងគោលការណ៍ឯកជនភាព។';

  @override
  String get accessAdminToolsAndFinance =>
      'ចូលប្រើការគ្រប់គ្រងប្រព័ន្ធ ការសម្របសម្រួល ហិរញ្ញវត្ថុ និងឧបករណ៍បង្ហាញ។';

  @override
  String get startNewStory => 'ចាប់ផ្តើមរឿងថ្មី។';

  @override
  String get createNovelOrStoryPlot => 'បង្កើតរឿងប្រលោមលោក ឬរឿងខ្លី';

  @override
  String get shareQuoteInExploreFeed =>
      'ចែករំលែក​សម្រង់​ក្នុង​ផ្ទាំង​ការ​រក​ឃើញ';

  @override
  String get supportReply => 'ការគាំទ្រការឆ្លើយតប';

  @override
  String get invalidImageUrlWarning => '⚠️ URL រូបភាពមិនត្រឹមត្រូវ';

  @override
  String get incomeHeader => 'ប្រាក់ចំណូល';

  @override
  String get expenseHeader => 'GOES';

  @override
  String get salesHeader => 'លក់';

  @override
  String get bulkSystemMessage => 'សារប្រព័ន្ធភាគច្រើន';

  @override
  String get sendsNotificationToAllUsers =>
      'ផ្ញើការជូនដំណឹងទៅកាន់អ្នកប្រើប្រាស់ទាំងអស់។';

  @override
  String get languageSpecificBulkNotification =>
      'ការជូនដំណឹងជាកញ្ចប់ជាក់លាក់នៃភាសា';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'វាផ្ញើការជូនដំណឹងអំពីផ្កា Emoji តាមភាសាឧបករណ៍របស់អ្នកប្រើប្រាស់។';

  @override
  String get updateRankings => 'ធ្វើបច្ចុប្បន្នភាពចំណាត់ថ្នាក់';

  @override
  String get repairsRecordOrderData => 'ជួសជុលរក្សាទុកទិន្នន័យលំដាប់។';

  @override
  String get comprehensiveSystemRepair => 'ការជួសជុលប្រព័ន្ធទូលំទូលាយ';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'លុបទិន្នន័យខ្មោចទាំងអស់ និងធ្វើសមកាលកម្មបញ្ជរទៅនឹងទិន្នន័យពិត។';

  @override
  String get coverPhotoLabel => 'រូបថតគម្រប';

  @override
  String get coverPhotoDesc =>
      'រូបភាពធំដែលនឹងបង្ហាញនៅផ្នែកខាងលើនៃកម្រងព័ត៌មានរបស់អ្នក។ បានណែនាំ៖ 1500x500px';

  @override
  String get profilePhotoLabel => 'រូបថតព័ត៌មានផ្ទាល់ខ្លួន';

  @override
  String get profilePhotoDesc =>
      'រូបតំណាងរាងជារង្វង់ដែលនឹងបង្ហាញនៅក្នុងរឿង និងមតិរបស់អ្នក។';

  @override
  String get silverTier => 'ប្រាក់';

  @override
  String get goldTier => 'មាស';

  @override
  String get payAction => 'បង់';

  @override
  String get deleteStoryPermanentlyDesc =>
      'សកម្មភាពនេះមិនអាចត្រឡប់វិញបានទេ។ រឿងរបស់អ្នក ជំពូក និងតួអង្គត្រូវបានលុបទាំងស្រុង។';

  @override
  String get sendAction => 'ផ្ញើ';

  @override
  String get quotedLabel => 'ដកស្រង់';

  @override
  String get likesLabel => 'ចូលចិត្ត';

  @override
  String get commentLikesLabel => 'Comment ចូលចិត្ត';

  @override
  String get newReplyLabel => 'ការឆ្លើយតបថ្មី។';

  @override
  String get chaptersHeader => 'ផ្នែក';

  @override
  String get appearanceHeader => 'មើល';

  @override
  String get libraryNav => 'បណ្ណាល័យ';

  @override
  String get evetOkumaEkraninda => 'បាទ! នៅលើអេក្រង់អាន';

  @override
  String get epikDunyalar => 'Epic Worlds';

  @override
  String get kaldiginYerdenDevamEt => 'បន្តកន្លែងដែលអ្នកចាកចេញ';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'ពេលវេលាគឺជាការបំភាន់; យើង​បាន​បាត់​ព្រលឹង​ពីរ​ក្នុង​ការ​បំភាន់​នោះ។';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'ដើម្បីកែសម្រួលការកំណត់តម្លៃ ដំបូងអ្នកត្រូវតែបោះផ្សាយការងារដើមដែលបានបង់ថ្លៃពីវិបផតថលអ្នកនិពន្ធ។';

  @override
  String get danAlmakGerekebilirVeya =>
      'អ្នកប្រហែលជាត្រូវយកវាពី ឬគ្រាន់តែ MainScreen';

  @override
  String get sifremiUnuttum => 'ភ្លេចពាក្យសម្ងាត់របស់ខ្ញុំ?';

  @override
  String get kalbimeDanisirim => 'ខ្ញុំ​ពិគ្រោះ​ជាមួយ​ចិត្ត​ខ្ញុំ';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World គឺជាផ្នែកពិសេសដែលអនុញ្ញាតឱ្យអ្នកលម្អិតអំពីសកលលោកនៃរឿងមួយ។ វាមានផ្ទាំងបី៖\\n\\n• តួអក្សរ៖ ប្រវត្តិរូប លក្ខណៈ និងទំនាក់ទំនងរបស់តួអង្គក្នុងរឿង។\\n• ពិភពលោក និងវចនានុក្រម៖ លក្ខខណ្ឌ ទីកន្លែង និងគោលគំនិតជាក់លាក់ចំពោះរឿង។\\n• បន្ទាត់ពេលវេលា៖ លំដាប់តាមកាលប្បវត្តិនៃព្រឹត្តិការណ៍នៅក្នុងរឿង។\\n\\nនៅលើទំព័រលម្អិតរឿង។';

  @override
  String get tartismaCodex => 'ការពិភាក្សា - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount ជំពូក';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'កំហុសផ្លាកសញ្ញាអ្នកនិពន្ធ៖ $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'មាត្រដ្ឋានការអនុវត្ត';

  @override
  String get hikayeDiliniSecin => 'ជ្រើសរើសភាសារឿង';

  @override
  String get maceraVeKesif => 'ដំណើរផ្សងព្រេង និងការរុករក';

  @override
  String get baglanmadi => 'មិនជាប់ទេ!';

  @override
  String get islemIptalEdildi => 'ប្រតិបត្តិការត្រូវបានលុបចោល។';

  @override
  String get googlePlayStoreGuvenli => 'ការទូទាត់សុវត្ថិភាព Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs អ្នកប្រើប្រាស់ដែលបានចុះឈ្មោះ';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'ពេលវេលាបញ្ចប់ត្រូវតែនៅមុនការចាប់ផ្តើម!';

  @override
  String get kuslar => 'បក្សី';

  @override
  String get ispanya => 'អេស្ប៉ាញ';

  @override
  String get ctrOrani => 'អត្រា CTR';

  @override
  String get premium => 'បុព្វលាភ\\';

  @override
  String get hizliGecildi => 'វាលឿនណាស់។';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'ដោះសោជាមួយ $coinCost កាក់';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'បានបន្ថែម៖ $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'កំហុសកម្មវិធីគ្រប់គ្រងសារផ្ទៃខាងក្រោយ៖ $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'ការបញ្ចុះតម្លៃលើការទិញច្រើន (សៀវភៅទាំងមូល)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'ការយល់ចិត្ត និងការអាណិតអាសូរ';

  @override
  String get yetersizBakiyeVeyaBir => 'ថវិកាមិនគ្រប់គ្រាន់ ឬមានកំហុសបានកើតឡើង។';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'បង្កើតផ្នែកនេះសម្រាប់តែអ្នកជាវរបស់អ្នកប៉ុណ្ណោះ។';

  @override
  String get codexCoinPackage => 'កញ្ចប់កាក់ Codex';

  @override
  String get muzikZatenCaliyor => 'តន្ត្រីកំពុងលេងរួចហើយ។';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug៖ uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'របាយការណ៍លក់';

  @override
  String get subscriptionpricecoins => 'ការជាវតម្លៃកាក់';

  @override
  String get goToProfileSettings =>
      'ចូលទៅកាន់ Profile > Settings > Language ដើម្បីប្តូររវាងភាសាទួរគី អង់គ្លេស និងភាសាដែលគាំទ្រផ្សេងទៀត។';

  @override
  String get hakkimizda => 'អំពីពួកយើង';

  @override
  String get kategori => 'ប្រភេទ';

  @override
  String get guvendigimInsanlaraSorarim => 'ខ្ញុំសួរមនុស្សដែលខ្ញុំទុកចិត្ត';

  @override
  String get kalpCarpintisi => 'ញ័របេះដូង';

  @override
  String get sistemTemaAyarlari => 'ការកំណត់ប្រព័ន្ធ និងប្រធានបទ';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x ល្បឿន';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee កាក់';
  }

  @override
  String get butonuylaErisebilirsiniz => 'អ្នកអាចចូលប្រើវាដោយប្រើប៊ូតុង។';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'ប្រសិនបើអ្នកមិនឃើញអ៊ីមែលនៅក្នុងប្រអប់សំបុត្ររបស់អ្នកទេ សូមពិនិត្យមើលថត **Spam** របស់អ្នក។';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg កន្លងទៅ';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'តើអ្នកនឹងជ្រើសរើសអាវុធមួយណាក្នុងសមរភូមិ?';

  @override
  String get insanSesiniOnPlana => 'នាំ​សំឡេង​មនុស្ស​ទៅ​ខាង​មុខ';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'ដើម្បីបង្កើតរឿងដំបូងរបស់អ្នក។';

  @override
  String get aylikAbonelik => 'ការជាវប្រចាំខែ';

  @override
  String get gonderiniYenidenPaylasti =>
      '] បាន​ចែករំលែក​ការ​បង្ហោះ​របស់​អ្នក​ឡើង​វិញ។';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'កំហុសស្ទ្រីមពេញនិយម៖ $e';
  }

  @override
  String get istatistiklerPerformans => 'ស្ថិតិ និងការអនុវត្ត';

  @override
  String get butonunuKullanin => 'ប្រើប៊ូតុង។';

  @override
  String get morRuya => 'សុបិន្តពណ៌ស្វាយ';

  @override
  String get ruyalarindaNeGorursun => 'តើអ្នកឃើញអ្វីនៅក្នុងសុបិនរបស់អ្នក?';

  @override
  String get liderBenYonetirim => 'អ្នកដឹកនាំ - ខ្ញុំដឹកនាំ';

  @override
  String get studyoYankisi => 'ស្ទូឌីយោអេកូ';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'ក្លាយជាអ្នកវិនិយោគទេវតារបស់អ្នកនិពន្ធ';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins ត្រូវបានបញ្ចូលទៅក្នុងគណនីរបស់អ្នកដោយស្វ័យប្រវត្តិរៀងរាល់ខែ។';

  @override
  String get ustCubuktakiZilIkonundan =>
      'អ្នកអាចចូលប្រើការជូនដំណឹងរបស់អ្នកពីរូបតំណាងកណ្ដឹងនៅក្នុងរបារខាងលើ។ អ្នក​នឹង​ទទួល​បាន​ការ​ជូន​ដំណឹង​អំពី​ព្រឹត្តិការណ៍​ដូច​ជា​អ្នក​តាម​ថ្មី ការ​ចូលចិត្ត​ភាគ មតិ និង​ការ​ប្រកួត។';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'ចាប់ផ្តើមសរសេរជំពូករបស់អ្នកដោយជ្រើសរើសទម្រង់ណាមួយ។ អ្នកអាចធ្វើទ្រង់ទ្រាយអត្ថបទរបស់អ្នកជាមួយនឹងកម្មវិធីនិពន្ធអត្ថបទសម្បូរបែបកម្រិតខ្ពស់។';

  @override
  String get baskalariniKorumayaCalisirim => 'ខ្ញុំព្យាយាមការពារអ្នកដទៃ';

  @override
  String get hikayeninBuKisminiHenuz => 'អ្នកមិនទាន់សរសេរផ្នែកនេះទេ...';

  @override
  String get digerBelirtilmemis => 'ផ្សេងទៀត / មិនបានបញ្ជាក់';

  @override
  String get hikayeTamamlandiMi => 'តើសាច់រឿងបានបញ្ចប់ហើយឬនៅ?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'កំហុសក្នុងការទៅយកកម្រងព័ត៌មាន៖ $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'អ្នកអាចលុបគណនីរបស់អ្នកជាអចិន្ត្រៃយ៍ពី ប្រវត្តិរូប > ការកំណត់ > ការគ្រប់គ្រងគណនី។ ការផ្ទៀងផ្ទាត់ពាក្យសម្ងាត់គឺចាំបាច់សម្រាប់ការលុប។ សកម្មភាពនេះមិនអាចត្រឡប់វិញបានទេ ហើយរឿងរ៉ាវ មតិ និងទិន្នន័យទាំងអស់របស់អ្នកនឹងត្រូវបានលុបជាអចិន្ត្រៃយ៍។';

  @override
  String get abonelikBasarili => 'ការជាវបានជោគជ័យ!';

  @override
  String get esi => 'ប្រពន្ធ';

  @override
  String get sirlar => 'អាថ៌កំបាំង';

  @override
  String get enKaliteliGorunumIcin =>
      'សម្រាប់ទិដ្ឋភាពដែលមានគុណភាពល្អបំផុត យើងសូមណែនាំឱ្យជ្រើសរើសរូបភាពដែលមានសមាមាត្រ 1: 1 (ការ៉េ) និងទំហំយ៉ាងហោចណាស់ 1080x1080px ។';

  @override
  String get rusca => '🇷🇺 រុស្ស៊ី (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'ការពិពណ៌នាសង្ខេប (សង្ខេប / ព្រិលៗ)';

  @override
  String get kalkisaSonOnSaniye =>
      'ដប់វិនាទីរហូតដល់ការហោះហើរ។ ខ្ញុំមិនមើលទៅក្រោយទេ រហូតដល់ពិភពលោកក្លាយជាចំណុចពណ៌ខៀវតូចមួយខាងក្រោម។ យើងជាមនុស្សចុងក្រោយដែលនៅរស់។';

  @override
  String get ogle => 'ថ្ងៃត្រង់';

  @override
  String get eserUcretlendirmesi => 'តម្លៃការងារ';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.ថ្ងៃដែលនៅសល់';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'មិនបានភ្ជាប់ទៅកន្លែងណាទេ (ប៉ះដើម្បីជ្រើសរើស)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'បន្ទះរដ្ឋបាល';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'អ៊ីមែលផ្ទៀងផ្ទាត់ត្រូវបានផ្ញើម្តងទៀត។ សូមពិនិត្យមើលប្រអប់សំបុត្ររបស់អ្នក។';

  @override
  String get yeniProfilCercevenAktif =>
      'ស៊ុមកម្រងព័ត៌មានថ្មីរបស់អ្នកដំណើរការហើយ!';

  @override
  String get karanlikOrmanaDogruKossun => 'ឱ្យគាត់រត់ទៅព្រៃងងឹត';

  @override
  String get yasSiniri => 'ដែនកំណត់អាយុ';

  @override
  String get kategori1 => 'ប្រភេទ *';

  @override
  String get seftali => '🍑ផ្លែ Peach';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'ជោគជ័យ';

  @override
  String get ispanyolcaEs => 'ភាសាអេស្ប៉ាញ (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'ការផ្សាយពាណិជ្ជកម្មទាំងអស់ត្រូវបានដកចេញ បទពិសោធន៍អានដោយមិនមានការរំខាន។';

  @override
  String get ortalamaOkunmaHikaye => 'ការអានជាមធ្យម / រឿង';

  @override
  String get derinSulardaGecenBir =>
      'ការតស៊ូដើម្បីការរស់រានមានជីវិតនៅក្នុងទឹកជ្រៅ។';

  @override
  String get cevrimici => ') • អនឡាញ';

  @override
  String get gecmistenSil => 'លុបចេញពីប្រវត្តិ';

  @override
  String get sosyalMedyaBaglantilar => 'ប្រព័ន្ធផ្សព្វផ្សាយសង្គម និងតំណភ្ជាប់';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle បានផ្សាយបន្តផ្ទាល់! ចាប់ផ្តើមអានឥឡូវនេះ។';
  }

  @override
  String get userProfileSynced => '👤 បានធ្វើសមកាលកម្មទម្រង់អ្នកប្រើប្រាស់';

  @override
  String get kapakResmi => 'រូបភាពគម្រប';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - ប្រវត្តិរូប - Codex';
  }

  @override
  String get yazili => 'សរសេរ';

  @override
  String get tartismaKonusu => 'ប្រធានបទនៃការពិភាក្សា';

  @override
  String get googlePlayUzerinden => 'តាមរយៈ Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'ស្តាប់ពី $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount បញ្ចុះតម្លៃច្រើន';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'កថាខណ្ឌ.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'ចំណងជើងរឿង';

  @override
  String get hizSpeed => 'ល្បឿន';

  @override
  String get yeniMesajYaz => 'សរសេរសារថ្មី។';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'ខ្ញុំសុំទោស អ្នកទាំងអស់គ្នាធ្វើខុស';

  @override
  String get topluBildirimGonder => 'ផ្ញើការជូនដំណឹងដ៏ធំ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'ប្រវត្តិរូប_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'កោះអាថ៌កំបាំង៖ ជំហានដំបូង';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'ទទួលបានការអនុញ្ញាតពីសេចក្តីជូនដំណឹង!';

  @override
  String get magarayaSaklan => 'លាក់ខ្លួននៅក្នុងរូងភ្នំ';

  @override
  String get arabic1 => 'ភាសាអារ៉ាប់';

  @override
  String get kitapOkurArastirmaYaparim => 'ខ្ញុំអានសៀវភៅ និងស្រាវជ្រាវ។';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice កាក់ / ជំពូក';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(មើល) ទិដ្ឋភាព';
  }

  @override
  String get earnedcoins => 'កាក់ដែលទទួលបាន';

  @override
  String get birHikayeninDetaySayfasinda => 'នៅលើទំព័រលម្អិតនៃរឿងមួយ។';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'ខ្ញុំចំណាយពេលជាមួយមិត្តភក្តិរបស់ខ្ញុំ';

  @override
  String get geriBildirimlerIletisim => 'មតិប្រតិកម្ម & ទំនាក់ទំនង';

  @override
  String get aylikAbonelikUcretiCodex => 'ថ្លៃជាវប្រចាំខែ (Codex Coin)៖';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'កំហុស​ក្នុង​ការ​លុប​ការ​ជូន​ដំណឹង​ជា​ដុំ (ខ្លះ​អាច​ត្រូវ​បាន​លុប​រួច​ហើយ)៖ \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'អ្នកអាចបង្កើតរឿងថ្មីដោយចុចប៊ូតុង។ បន្ថែមចំណងជើង រូបភាពគម្រប ប្រភេទ ស្លាក និងព័ត៌មានតួអក្សរទៅក្នុងរឿងរបស់អ្នក។ បន្ទាប់មក';

  @override
  String get satinAlmalarGeriYukleniyor => 'កំពុងស្តារការទិញ...';

  @override
  String get bolumlerHalinde => 'នៅក្នុងផ្នែក';

  @override
  String get okumaEkranininAltKismindaki =>
      'អ្នក​អាច​ផ្ដល់​មតិ​លើ​ភាគ​ដោយ​ចុច​លើ​រូប​តំណាង​មតិ​នៅ​ផ្នែក​ខាងក្រោម​នៃ​អេក្រង់​អាន។ អ្នកក៏អាចជ្រើសរើសកថាខណ្ឌក្នុងអត្ថបទ ហើយទុកមតិយោបល់ក្នុងបន្ទាត់ដោយផ្ទាល់ទៅផ្នែកនោះ។';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ កំហុសក្នុងការធ្វើសមកាលកម្មទម្រង់អ្នកប្រើប្រាស់៖ $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'កំហុសស្ថិតិធ្វើសមកាលកម្មស្ងាត់៖ $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'តារាងពិន្ទុប្រចាំសប្តាហ៍';

  @override
  String get toplamBegeni => 'ការចូលចិត្តសរុប';

  @override
  String get okuyucuSeviyeGruplariRpg => 'ក្រុមកម្រិតអ្នកអាន (RPG)';

  @override
  String get ingilizceEn => 'ភាសាអង់គ្លេស (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'ជាមួយនឹងការច្នៃប្រឌិតដែលបានផ្លាស់ប្តូរពិភពលោក';

  @override
  String get mutluDonus => 'រីករាយត្រឡប់មកវិញ';

  @override
  String get terkSayisi => 'ចំនួននៃការបោះបង់ការសិក្សា';

  @override
  String get karanlikSular => 'ទឹកងងឹត';

  @override
  String get studyoMikseri => 'ឧបករណ៍លាយស្ទូឌីយោ';

  @override
  String get golgeSehir => 'ទីក្រុងស្រមោល';

  @override
  String get hikayeBasariylaYayinlandi => 'ផ្សាយរឿងដោយជោគជ័យ!';

  @override
  String get zirveOdakClimax => 'ការផ្តោតសំខាន់លើកិច្ចប្រជុំកំពូល (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'តើអ្នកត្រៀមខ្លួនអានហើយឬនៅ?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'បន្ថែមសហអ្នកនិពន្ធជាមួយអ្នកដែលអ្នកអាចសរសេរ ឬកែសម្រួលរឿងរបស់អ្នក។';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'ការផ្លាស់ប្តូរឈ្មោះអ្នកប្រើប្រាស់ត្រូវបានដាក់កម្រិត។ បន្ទាប់ពី $days អ្នកអាចជ្រើសរើសឈ្មោះថ្មី។';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'ខ្ញុំបានក្លាយជា]! តើអ្នកជាតួអង្គមួយណា? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'នៅពេលដែលខ្ញុំឈរនៅលើគែមចុងក្រោយនៃសាកលលោក គ្មានអ្វីត្រូវមើលទៅក្រោយទៀតទេ។';

  @override
  String get kitaplar => 'សៀវភៅ';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 ប្រវត្តិរូបអ្នកប្រើប្រាស់ដែលបានរក្សាទុក៖ $cachedUser. ឈ្មោះអ្នកប្រើប្រាស់';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin គឺជារូបិយប័ណ្ណនិម្មិតនៅក្នុងកម្មវិធី។ អ្នកអាចរកប្រាក់បានតាមវិធីខាងក្រោម៖\\n\\n• ការចូលប្រចាំថ្ងៃ\\n• ការអានរឿង\\n• ការបញ្ចេញមតិ\\n• ផ្លាកសញ្ញានៃការរកប្រាក់ចំណូល\\n• ចំណាត់ថ្នាក់ខ្ពស់នៅលើតារាងពិន្ទុ\\n\\nផងដែរ Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'អ្នកអាចផ្ញើព័ត៌មានជំនួយកាក់ទៅអ្នកនិពន្ធដោយចុចលើរូបតំណាង។ វាជាវិធីដ៏ល្អមួយដើម្បីគាំទ្រអ្នកនិពន្ធ។';

  @override
  String get tumVerileriToplarim => 'ខ្ញុំប្រមូលទិន្នន័យទាំងអស់។';

  @override
  String get matchBenzerOkumaZevklerine =>
      'ការផ្គូផ្គងគឺជាមុខងារសង្គមដែលអនុញ្ញាតឱ្យអ្នកផ្គូផ្គងជាមួយអ្នកអានផ្សេងទៀតដែលមានរសជាតិនៃការអានស្រដៀងគ្នា។ អ្នកអាចចូលចិត្ត ឬឆ្លងកាត់អ្នកប្រើប្រាស់ផ្សេងទៀតដោយប្រើចំណុចប្រទាក់អូសដូច Tinder ។ ប្រសិនបើមានការចូលចិត្តគ្នាទៅវិញទៅមក អ្នកនឹងត្រូវបានផ្គូផ្គង ហើយអ្នកអាចចាប់ផ្តើមជជែកដោយផ្ទាល់។ អ្នកអាចបញ្ជាក់ប្រភេទ និងលក្ខណៈវិនិច្ឆ័យភាសាដែលអ្នកពេញចិត្តជាមួយនឹងការកំណត់តម្រង។';

  @override
  String get populer => 'ពេញនិយម';

  @override
  String get dunya => 'ពិភពលោក';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'អ្នកមិនទាន់បានបន្ថែមការសម្រេចចិត្តរបស់អ្នកអាននៅឡើយទេ។\\nអ្នកអាចបន្ថែមច្រើនបំផុត 2 វិធីផ្សេងគ្នា។';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'មិនអាចបង្កើត AudioPlayer៖ $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'ការជាវត្រូវបានគ្រប់គ្រងតាមរយៈ Google Play ។ វានឹងបន្តដោយស្វ័យប្រវត្តិ លុះត្រាតែលុបចោលយ៉ាងហោចណាស់ 24 ម៉ោងមុនថ្ងៃផុតកំណត់។';

  @override
  String get buyu => 'វេទមន្ត';

  @override
  String get yuksekOnemliBildirimler => 'ការជូនដំណឹងសំខាន់ខ្ពស់។';

  @override
  String get isimsiz => 'គ្មានចំណងជើង';

  @override
  String get belcika => 'បែលហ្សិក';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'បានធ្វើបច្ចុប្បន្នភាពតម្លៃដោយជោគជ័យ! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink អ៊ីមែល gesendet ។ Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link ។';

  @override
  String get degradeRengiSecin => 'ជ្រើសរើសពណ៌ជម្រាល';

  @override
  String get yazardanOzel => '📖 ពិសេសពីអ្នកនិពន្ធ';

  @override
  String get ozelLinkUrlHttps => 'តំណ URL ផ្ទាល់ខ្លួន (https://...)';

  @override
  String get etiketler => 'ស្លាក';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ ជួសជុលប្រព័ន្ធ៖ $result[';
  }

  @override
  String get hemenHareketeGecerim => 'ខ្ញុំនឹងចាត់វិធានការភ្លាមៗ';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'កំហុសក្នុងការស្វែងរករឿង៖ $e';
  }

  @override
  String get bildirim => 'ការជូនដំណឹង';

  @override
  String get hayattaEnOnemliDegerin =>
      'តើអ្វីជាតម្លៃសំខាន់បំផុតរបស់អ្នកក្នុងជីវិត?';

  @override
  String get buBolumSadeceYazarin =>
      'ផ្នែកនេះគឺផ្តាច់មុខសម្រាប់តែអតិថិជនរបស់អ្នកនិពន្ធប៉ុណ្ណោះ។ អ្នកត្រូវតែជាវអ្នកនិពន្ធដើម្បីអានវា។';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] បានឆ្លើយតបទៅនឹងមតិយោបល់៖ $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'រូបតំណាងនៅក្នុងអេក្រង់អាន ដើម្បីផ្ញើព័ត៌មានជំនួយកាក់ទៅអ្នកនិពន្ធ។ វា\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'អ៊ីមែល​មិន​ទាន់​ត្រូវ​បាន​ផ្ទៀងផ្ទាត់​នៅ​ឡើយ​ទេ។ សូមចុចលើតំណភ្ជាប់ក្នុងប្រអប់សំបុត្ររបស់អ្នក។';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'រាយបញ្ជី និងគ្រប់គ្រងអ្នកប្រើប្រាស់ដែលអ្នកបានទប់ស្កាត់។';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'ខ្ញុំ​មិន​អាច​ដក​ភ្នែក​ពី​គាត់​បាន​ទេ។ វាគ្រាន់តែជាពួកយើងទាំងពីរនៅក្នុងភ្លៀង ហើយវាដូចជាពេលវេលាបានឈប់។';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio គឺជាឧបករណ៍ដែលមានជំនាញវិជ្ជាជីវៈដែលអនុញ្ញាតឱ្យអ្នកកត់ត្រារឿងរបស់អ្នកជាមួយនឹងសំឡេង។ អ្នកអាចថតសំឡេង ផ្អាកវា បន្ថែមសញ្ញាសម្គាល់ លៃតម្រូវល្បឿន និងកែសម្រួលការថតរបស់អ្នក។ សំឡេង​ដែល​បាន​ថត​អាច​ត្រូវ​បាន​បន្ថែម​ទៅ​ផ្នែក​នៃ​រឿង​របស់​អ្នក​ជា​សំឡេង​រៀបរាប់។';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'បរាជ័យក្នុងការផ្ញើអ៊ីមែលកំណត់ឡើងវិញ៖';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'កំហុស៖ $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'រួចរាល់!';

  @override
  String get instagramKullaniciAdi => 'ឈ្មោះអ្នកប្រើ Instagram';

  @override
  String get reenviarEmailDeVerificaco =>
      'អ៊ីមែល Reenviar ក៏ verificação ផងដែរ។';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'សារបានទទួលក្នុងផ្ទៃខាងក្រោយ៖ $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'កំហុសក្នុងការបង្កើតការជជែក៖ រកមិនឃើញទិន្នន័យអ្នកប្រើប្រាស់ទេ។';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- ថ្ងៃខែឆ្នាំកំណើត=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'គ្រាន់តែរកមិនឃើញកម្មវិធីជំនួយអូឌីយ៉ូ៖ $e';
  }

  @override
  String get profildekiKanalAdi => 'ឈ្មោះឆានែលនៅក្នុងប្រវត្តិរូប';

  @override
  String get yonet => 'គ្រប់គ្រង';

  @override
  String get yazarAdiVeyaKullanici =>
      'បញ្ចូលឈ្មោះអ្នកនិពន្ធ ឬឈ្មោះអ្នកប្រើប្រាស់';

  @override
  String get hikayeAyarlariMetaVerileri => 'ការកំណត់រឿង និងទិន្នន័យមេតា';

  @override
  String get toplulukGundemi => 'របៀបវារៈសហគមន៍';

  @override
  String get userProfileSynced1 => '✅ធ្វើសមកាលកម្មទម្រង់អ្នកប្រើប្រាស់';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'កំហុសក្នុងការស្វែងរកអាគុយម៉ង់៖ $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'ប្រសិនបើរឿងរបស់អ្នកបានបញ្ចប់ សូមបើកជម្រើសនេះ។';

  @override
  String countKullanici(int count, String pct) {
    return '$count អ្នកប្រើប្រាស់ (%$count)';
  }

  @override
  String get caylak => 'ថ្មីថ្មោង';

  @override
  String get baslangicSecildiIlerletip => 'ចាប់ផ្តើមជ្រើសរើស។ ទៅមុខ';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'នៅពេលអ្នកបញ្ជាក់ ចំនួនទឹកប្រាក់ដែលបានបញ្ជាក់នឹងត្រូវបានកាត់ចេញពីកាបូបរបស់អ្នក។ ការគាំទ្ររបស់អ្នកទៅដល់អ្នកនិពន្ធដោយផ្ទាល់!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'សេវាកម្មតន្ត្រីមិនអាចប្រើបានទេ - រំលង។';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'រកមិនឃើញឯកសារបញ្ចូល៖ $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'អ្នកមានប៉ុស្តិ៍រួចហើយ។ អ្នកអាចបង្កើតឆានែលតែមួយប៉ុណ្ណោះ។';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ អ្នកប្រើប្រាស់សកម្មបំផុត និងម៉ោងអាន';

  @override
  String get toplamBolum => 'ផ្នែកសរុប';

  @override
  String get emailAdresineBirDogrulama =>
      'យើងបានផ្ញើតំណផ្ទៀងផ្ទាត់ទៅអ៊ីមែល។ សូមពិនិត្យមើលប្រអប់សំបុត្ររបស់អ្នក (និងសារឥតបានការ) ហើយចុចលើតំណ។';

  @override
  String get isiHaritasi => 'ផែនទីកំដៅ';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'នៅក្នុងរឿងអន្តរកម្ម អ្នកអានកំណត់ដំណើរនៃរឿងជាមួយនឹងជម្រើសដែលពួកគេធ្វើ។';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'អ្នកនិពន្ធអាចបំប្លែងប្រាក់ចំណូលកាក់មួយចំនួនពីផ្នែកដែលជាប់សោរបស់ពួកគេទៅជាលុយពិត។ អ្នកអាចឃើញប្រាក់ចំណូលសរុប ការកាត់ពន្ធ និងប្រាក់ចំណូលសុទ្ធរបស់អ្នកនៅលើអេក្រង់កាបូបរបស់អ្នក។ អ្នកអាចបង្កើតសំណើដកប្រាក់ នៅពេលអ្នកឈានដល់ចំនួនអប្បបរមា។';

  @override
  String get favoriRepligimOldu => 'វាបានក្លាយជាបន្ទាត់ដែលខ្ញុំចូលចិត្ត';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'អត្ថបទប្រកាស ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice កាក់';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'អានរឿងដើមរាប់ពាន់ សរសេរពិភពលោកផ្ទាល់ខ្លួនរបស់អ្នក និងទំនាក់ទំនងជាមួយសហគមន៍អ្នកអានដ៏ធំ។';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.in នាទីមុន';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'កម្រងព័ត៌មានអ្នកប្រើប្រាស់មានកំហុស៖ $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'តើអ្វីជាប្រតិកម្មដំបូងរបស់អ្នកនៅពេលអ្នកជួបគ្រោះថ្នាក់?';

  @override
  String get maincharacters => 'តួអក្សរសំខាន់';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ ការចែកចាយទីក្រុង និងប្រទេស';

  @override
  String get deniseFrancais => 'ដេនីស (បារាំង)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'ចូលប្រើឧបករណ៍រដ្ឋបាលទាំងអស់ រួមទាំងស្ថិតិ ការលក់ សំណើដកប្រាក់ ការបញ្ជាក់អ្នកនិពន្ធ មុខហាង និងការកំណត់ប្រព័ន្ធ។';

  @override
  String get kelimelerDiplomasiEnIyi => 'ពាក្យ - ការទូតគឺជាអាវុធដ៏ល្អបំផុត';

  @override
  String get barisGetirenBirLider => 'ជាអ្នកដឹកនាំដែលនាំមកនូវសន្តិភាព';

  @override
  String get abonelikBasvurulari => 'កម្មវិធីជាវ';

  @override
  String get icerikBos => 'មាតិកាគឺទទេ ...';

  @override
  String get silver => 'ប្រាក់';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'បំពង់នៃប្រាក់ចំណូលហិរញ្ញវត្ថុ';

  @override
  String get emojiEkleHizliDokun => 'បន្ថែម Emoji (ចុចរហ័ស)៖';

  @override
  String get ortalamaBegeniHikaye => 'ការចូលចិត្តជាមធ្យម / រឿង';

  @override
  String get murdum => '🌙 ផ្លែព្រូន';

  @override
  String get epostamiDogruladim => 'ខ្ញុំបានផ្ទៀងផ្ទាត់អ៊ីមែលរបស់ខ្ញុំ';

  @override
  String get buEserUcretsizdirGelir =>
      'ការងារនេះគឺឥតគិតថ្លៃ។ ដើម្បី​មើល​ស្ថិតិ​ចំណូល អ្នក​ត្រូវ​បង្កើត​បុព្វលាភ​ផលិតផល / បង់​ប្រាក់​ពី​ផ្ទាំង​ការ​កំណត់។';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'ដោះសោជំពូកទាំងអស់សម្រាប់កាក់ $price? (បញ្ចុះតម្លៃ 20%!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'មិន​អាច​ទៅ​យក​អ្នក​ប្រើ​ក្នុង​អេក្រង់ CompleteProfileScreen៖ $e';
  }

  @override
  String get inceleniyor => 'នៅក្រោមការវាយតម្លៃ';

  @override
  String get premiumUyeliginizAktif => 'សមាជិកភាពបុព្វលាភរបស់អ្នកគឺសកម្ម!';

  @override
  String get enPopuler => 'ពេញនិយមបំផុត។';

  @override
  String get ispremium => 'គឺបុព្វលាភ';

  @override
  String get bizeUlasin => 'ទាក់ទងមកយើងខ្ញុំ';

  @override
  String get sesiTakipEt => 'ធ្វើតាមសំឡេង';

  @override
  String get startingCharacterSession => '🤖 ចាប់ផ្តើមវគ្គតួអក្សរ...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'កំហុសក្នុងការផ្ទុកកម្រងព័ត៌មាន៖ $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'អ្នកអាចជជែកមួយទល់នឹងមួយជាមួយអ្នកប្រើប្រាស់ផ្សេងទៀតតាមរយៈការផ្ញើសារក្នុងកម្មវិធី។ អ្នកក៏អាចចូលរួមក្នុងការជជែកជាក្រុមដោយចូលរួមបណ្តាញសហគមន៍ផងដែរ។ ឆានែលត្រូវបានរៀបចំជុំវិញប្រធានបទជាក់លាក់។';

  @override
  String get yeniKesifler => '✨ ការរកឃើញថ្មី។';

  @override
  String get okumaAlaniGenisligi => 'ទទឹងតំបន់អាន';

  @override
  String kesfetHatasiE(Object e) {
    return 'រកឃើញកំហុស៖ $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'តារាងពិន្ទុចាត់ថ្នាក់អ្នកនិពន្ធដោយយោងតាមរង្វាស់ផ្សេងៗ៖\\n\\n• ចំនួនពាក្យ\\n• ចំនួននៃការងារ\\n• ចំនួននៃការអាន\\n• ចំនួនជំពូក\\n• ពិន្ទុពិនិត្យ\\n• ចំនួនមតិ\\n• ចំនួនអ្នកតាមដាន\\n\\nអ្នកអាចត្រងដោយជ្រើសរើសម៉ែត្រផ្សេងគ្នា។ អ្នកប្រើប្រាស់កំពូលទាំង 3 ត្រូវបានបង្ហាញយ៉ាងពិសេសនៅលើវេទិកា។';

  @override
  String get bolumBasinaUcret => 'តម្លៃក្នុងមួយភាគ';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.ក្នុងប៉ុន្មានថ្ងៃមុន។';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) ក្លាយជាអ្នកគាំទ្រជាមួយ Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'មតិយោបល់រចនាប័ទ្ម Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'ការព្រមាន៖ ការសរសេររឿងដែលបែកខ្ញែកត្រូវយកចិត្តទុកដាក់ និងរៀបចំផែនការយ៉ាងធ្ងន់ធ្ងរ។ វា​ជា​ប្រភេទ​សត្វ​ពិបាក​ខ្លាំង​ណាស់។ ត្រូវបានណែនាំសម្រាប់តែអ្នកនិពន្ធដែលមានបទពិសោធន៍ប៉ុណ្ណោះ។';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'អ្នកអាចបើកមុខងារ Reading Aloud ដោយចុចលើរូបតំណាងឧបករណ៍បំពងសំឡេងនៅក្នុងរបារឧបករណ៍នៅលើអេក្រង់អាន។ កម្មវិធីអានផ្នែកនេះឱ្យខ្លាំងៗដល់អ្នក។ អ្នកអាចលៃតម្រូវល្បឿនអាន និងកម្រិតសំឡេង។ វឌ្ឍនភាពរបស់អ្នកត្រូវបានរក្សាទុកដោយស្វ័យប្រវត្តិ។';

  @override
  String get kategoriOlustur => 'បង្កើតប្រភេទ';

  @override
  String get premiumexpirydate => 'កាលបរិច្ឆេទផុតកំណត់នៃបុព្វលាភ';

  @override
  String get premiumSubscriptionProductNot => 'រកមិនឃើញផលិតផលជាវពិសេសទេ។';

  @override
  String get buOzellikSuAn =>
      'បច្ចុប្បន្នមុខងារនេះត្រូវបានបិទដោយអ្នកគ្រប់គ្រង។';

  @override
  String get premiumBenefits => 'អត្ថប្រយោជន៍ពិសេស';

  @override
  String get katiliSimdiAnladim => 'ខ្ញុំយល់ពីឃាតករឥឡូវនេះ';

  @override
  String get gemiSeniFarkEtti =>
      'កប៉ាល់បានកត់សម្គាល់អ្នក! អ្នកបានជួបជុំគ្រួសារ និងផ្ទះរបស់អ្នកវិញដោយសុវត្ថិភាព។';

  @override
  String get onceki => 'មុន';

  @override
  String get satirAraligi => 'គម្លាតបន្ទាត់';

  @override
  String get str0Bolum => ']?? 0 ផ្នែក';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'អ្នកអាចធ្វើបច្ចុប្បន្នភាពឈ្មោះអ្នកប្រើប្រាស់ ជីវប្រវត្តិ ប្រវត្តិរូប និងរូបថតគម្របរបស់អ្នកដោយចុចប៊ូតុង។';

  @override
  String baslatmaHatasiE(Object e) {
    return 'កំហុសក្នុងការចាប់ផ្តើម៖ $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'ការទិញមិនអាចស្ដារឡើងវិញបានទេ៖ $e';
  }

  @override
  String get guncellendi => 'បានធ្វើបច្ចុប្បន្នភាព';

  @override
  String get ozetBlurb => 'សង្ខេប / ព្រិលៗ';

  @override
  String get henuzAktifVeyaKayitli =>
      'មិន​ទាន់​មាន​ការ​ប្រកាស​សកម្ម ឬ​ចុះ​ឈ្មោះ​នៅ​ឡើយ​ទេ។';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI អនុញ្ញាតឱ្យអ្នកមាន AI-powered chat ជាមួយតួអង្គរឿង។ ម៉ូដែល AI ដំណើរការដោយផ្ទាល់នៅលើឧបករណ៍របស់អ្នក (Codex AI 2B) មិនតម្រូវឱ្យមានអ៊ីនធឺណិត ហើយទិន្នន័យរបស់អ្នកមិនចាកចេញពីឧបករណ៍របស់អ្នកទេ។ អ្នកអាចចូលប្រើការជជែកតួអក្សរពីទំព័រលម្អិតរឿង។';

  @override
  String get gencKizEdebiyati => 'អក្សរសិល្ប៍ក្មេងស្រីវ័យក្មេង';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'ផ្នែកអូឌីយ៉ូ៖ $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'មើលទាំងអស់ >';

  @override
  String get bilgiler => 'ព័ត៌មាន';

  @override
  String get aksam => 'ល្ងាច';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'បញ្ចូលអាសយដ្ឋានអ៊ីមែលរបស់អ្នក ដើម្បីទទួលបានតំណកំណត់ពាក្យសម្ងាត់ឡើងវិញ។';

  @override
  String bolumlerChapterslength(int count) {
    return 'ជំពូក ($count. ប្រវែង)';
  }

  @override
  String get bilinmiyor => 'មិនស្គាល់';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'ពិនិត្យមើលអ្នកអានរបស់អ្នក អន្តរកម្ម និងតារាងកំណើននៃរឿងរបស់អ្នក។';

  @override
  String get kaydirarakHikayeKesfet => 'ស្វែងរករឿងដោយការអូស';

  @override
  String get dil => 'ភាសា *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'កំហុសក្នុងការដំឡើងសំឡេង៖ $e';
  }

  @override
  String get estetikOkumaTemalari => 'ប្រធានបទអានសោភ័ណភាព';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] បានបញ្ចេញមតិលើការបង្ហោះរបស់គាត់៖ $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'ពិភពឌីជីថលនៃអក្សរសិល្ប៍ និងការស្រមើលស្រមៃ';

  @override
  String get vitrinIcerik => 'ការបង្ហាញ និងខ្លឹមសារ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'វគ្គសំឡេង៖ $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'ម៉ឺនុយគ្រប់គ្រង';

  @override
  String get ozelKoleksiyonlar => 'ការប្រមូលពិសេស';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'វាយបញ្ចូលស្លាកហើយបញ្ចូល';

  @override
  String badgeResetHatasiE(Object e) {
    return 'កំហុសកំណត់ស្លាកសញ្ញាឡើងវិញ៖ $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - ជំពូកថ្មី!';
  }

  @override
  String get characterThoughts => 'ការគិតតួអក្សរ';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. ជំពូក';
  }

  @override
  String hataOlustu(String error) {
    return 'កំហុសបានកើតឡើង៖ $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName ការពិភាក្សា - Codex';
  }

  @override
  String get fiyatUsd => 'តម្លៃ (\$ USD)';

  @override
  String get gunBatimi => 'ថ្ងៃលិច';

  @override
  String get netKazanc => 'ប្រាក់ចំណូលសុទ្ធ';

  @override
  String get onceAnalizEderim => 'ខ្ញុំវិភាគដំបូង';

  @override
  String get kapiCalma => 'ការគោះទ្វារ';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'នៅពេលដែលទ្វារទាំងអស់ត្រូវបានបិទ ផ្កាយចាប់ផ្តើមរះតាមបង្អួច។';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet ។ Bitte überprüfen Sie Ihren Posteingang ។';

  @override
  String get str45Yas => 'អាយុ 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'តាមដានសមតុល្យរបស់អ្នក និងគ្រប់គ្រងសំណើទូទាត់របស់អ្នក។';

  @override
  String get kapagiDegistir => 'ជំនួសគម្រប';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'កំហុសក្នុងការចូល Apple៖ $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'កំហុសក្នុងការរក្សាទុកទម្រង់ពេញលេញ៖ $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> ត្រឡប់ AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'អត្ថប្រយោជន៍ពិសេសសម្រាប់អ្នកជាវ៖';

  @override
  String get cinsiyetDagilimi => 'ការចែកចាយ GENDER';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 ផ្លាកសញ្ញា Boss ពិសេសដែលភ្លឺនៅក្នុងមតិយោបល់និងប្រវត្តិរូប';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'អ្នកលេងបោះចោលកំហុស៖ $e';
  }

  @override
  String get youCanCreateReading =>
      'អ្នកអាចបង្កើតបញ្ជីអានពីប្រវត្តិរូបរបស់អ្នក ឬផ្នែករុករក។ បង្កើតបណ្តុំតាមប្រធានបទ ដើម្បីចែករំលែកជាមួយអ្នកប្រើប្រាស់ផ្សេងទៀត (ឧ.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'កំហុសក្នុងការផ្ទុកកម្មវិធីនិពន្ធ៖ $e';
  }

  @override
  String get yazarStudyosu => 'ស្ទូឌីយោអ្នកនិពន្ធ';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'ស្វែងយល់អំពីរបៀបដែលទិន្នន័យរបស់អ្នកត្រូវបានដំណើរការ។';

  @override
  String get yoneticiPaneliCodex => 'ផ្ទាំងគ្រប់គ្រង - Codex';

  @override
  String get aliciBulunamadi => 'រកមិនឃើញអ្នកទិញទេ។';

  @override
  String get buHikayeyiVeDiger =>
      'ដើម្បីអានរឿងនេះ និងជំពូកផ្សេងទៀត សូមចូលទៅកាន់គណនី Codex របស់អ្នក។';

  @override
  String get hikayeSayfasindaki => '👑 នៅលើទំព័ររឿង';

  @override
  String get epostaniziDogrulayin => 'ផ្ទៀងផ្ទាត់អ៊ីមែលរបស់អ្នក។';

  @override
  String get yanitAlinamadi => 'មិនបានទទួលការឆ្លើយតបទេ។';

  @override
  String paylasimHatasiE(Object e) {
    return 'កំហុសក្នុងការចែករំលែក៖ $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'គ្រប់គ្រងការកំណត់ការជាវ';

  @override
  String bolumI1(Object i) {
    return 'ផ្នែក $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'ម៉ាស៊ីនជជែកបានបរាជ័យក្នុងការចាប់ផ្តើម។ សូមព្យាយាមម្តងទៀតដោយបិទ និងបើកកម្មវិធី។';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug៖ providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium ផ្តល់អត្ថប្រយោជន៍ដូចខាងក្រោមជាមួយនឹងការជាវប្រចាំខែ៖\\n\\n• បទពិសោធន៍គ្មានការផ្សាយពាណិជ្ជកម្ម\\n• 45 Codex Coins ជារៀងរាល់ខែ\\n• ស្លាកសញ្ញាបុព្វលាភពិសេសនៅលើកម្រងព័ត៌មាន និងមតិរបស់អ្នក\\n\\nការជាវត្រូវបានគ្រប់គ្រងតាមរយៈ Google Play ។';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado អ៊ីមែល។ ផ្ទៀងផ្ទាត់ sua caixa de entrada ។';

  @override
  String get francais => 'បារាំង';

  @override
  String get yetersizCodexCoinBakiyesi => 'សមតុល្យ Codex Coin មិនគ្រប់គ្រាន់។';

  @override
  String get bolumdekiDigerOkurlar => 'អ្នកអានផ្សេងទៀតនៅក្នុងផ្នែក';

  @override
  String get kategorisiz => 'មិនបានចាត់ថ្នាក់';

  @override
  String get yasGruplari => 'ក្រុមអាយុ';

  @override
  String get monthlySubscriptionFeeCodex => 'ថ្លៃជាវប្រចាំខែ (Codex Coin)៖';

  @override
  String get isaret => 'សញ្ញា';

  @override
  String get parazitFiltresi => 'តម្រងសំលេងរំខាន';

  @override
  String paragrafIndex1(int index) {
    return 'កថាខណ្ឌ #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**។';

  @override
  String get dengeliAkis => '🟢 លំហូរតុល្យភាព';

  @override
  String get okumaEkranindaBirMetin =>
      'នៅលើអេក្រង់អាន សូមជ្រើសរើសអត្ថបទមួយដោយចុចវាឱ្យយូរ';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'អ្នកអាចរក្សាទុករឿងទៅក្នុងឧបករណ៍របស់អ្នកដោយចុចប៊ូតុងទាញយកនៅលើទំព័រលម្អិតរឿង។ រឿងដែលបានទាញយកអាចអានបានដោយមិនចាំបាច់ភ្ជាប់អ៊ីនធឺណិត។ អ្នកអាចចូលប្រើរឿងទាំងអស់ដែលអ្នកបានទាញយកពីបណ្ណាល័យ > ផ្ទាំងទាញយក។';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'ធ្វើតាមកំហុសស្ទ្រីម៖ $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'ខ្ញុំវិភាគស្ថានភាព ហើយព្យាយាមយល់ពីមូលហេតុ';

  @override
  String get ilkYorumuSenYaz => 'ធ្វើជាអ្នកបញ្ចេញមតិមុនគេ! ✨';

  @override
  String get erisimi => 'ការចូលប្រើ';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'កំហុសក្នុងការត្រួតពិនិត្យស្ថានភាពផ្ទៀងផ្ទាត់៖ $e';
  }

  @override
  String get eBasin => 'ចុច។';

  @override
  String get kaydetVeUygula => 'រក្សាទុក និងអនុវត្ត';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount មតិយោបល់';
  }

  @override
  String get biyografiHakkimda => 'ជីវប្រវត្តិ / អំពីខ្ញុំ';

  @override
  String get kararlilikVeGuc => 'ការប្តេជ្ញាចិត្តនិងកម្លាំង';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'គាំទ្ររឿងនៅដំណាក់កាលដំបូង និងទទួលបានសិទ្ធិពិសេស!';

  @override
  String get characteranalysis => 'ការវិភាគតួអក្សរ';

  @override
  String get edebiEstetikYaziTipleri => 'ពុម្ពអក្សរអក្សរសាស្ត្រ និងសោភ័ណភាព';

  @override
  String paragraphsidxviews(Object idx) {
    return 'កថាខណ្ឌ.$idx.មើល';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) នាទី / អ្នកប្រើប្រាស់';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 អេស្ប៉ាញ (Español)';

  @override
  String get pasif => 'អកម្ម';

  @override
  String get studyodanCik => 'ចាកចេញពីស្ទូឌីយោ?';

  @override
  String get hedefKitleyiSecin => 'ជ្រើសរើសទស្សនិកជនគោលដៅ';

  @override
  String get yuzlesirimDogrudanKonusurum => 'ខ្ញុំប្រឈមមុខខ្ញុំនិយាយដោយផ្ទាល់';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory. លទ្ធផលប្រវែង)';
  }

  @override
  String get takipEdiliyor => 'កំពុងតាមដាន';

  @override
  String get premiumAvantajlari => 'អត្ថប្រយោជន៍ពិសេស';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'អ្នកអាចចាប់ផ្តើមសរសេរភ្លាមៗដោយប៉ះកន្លែងដែលយើងសម្គាល់!';

  @override
  String get isminiSuAnGeri => 'អ្នកអាចយកឈ្មោះរបស់អ្នកមកវិញឥឡូវនេះ។';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(ចូលចិត្ត) ចូលចិត្ត';
  }

  @override
  String get henuzYeniBirAktivite => 'មិនទាន់មានសកម្មភាពថ្មីនៅឡើយទេ។';

  @override
  String get str3544Yas => '៣៥-៤៤ ឆ្នាំ។';

  @override
  String get francais1 => '🇫🇷បារាំង';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'ការបោះពុម្ពជំពូករបស់អ្នកជាទៀងទាត់ និងឆ្លើយតបទៅនឹងមតិរបស់អ្នកអានរបស់អ្នក បង្កើនអត្រាការរកឃើញរឿងរបស់អ្នក 60% ។';

  @override
  String get gecersizDugum => 'ថ្នាំងមិនត្រឹមត្រូវ!';

  @override
  String get okuyucuSayfasi => 'ទំព័រអ្នកអាន';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ ជម្រះឃ្លាំងសម្ងាត់កំហុសទាំងអស់៖ $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'ប្តូរឈ្មោះប្រភេទ';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'ផ្ញើអ៊ីមែលផ្ទៀងផ្ទាត់ឡើងវិញ';

  @override
  String get authorispremium => 'អ្នកនិពន្ធIsPremium';

  @override
  String get llBeDirectedTo => 'នឹងត្រូវបានបញ្ជូនទៅហាងកាក់។';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'បន្ទះគ្រប់គ្រងមានសម្រាប់តែអ្នកគ្រប់គ្រងប្រព័ន្ធប៉ុណ្ណោះ។ អ្នកមិនមានសិទ្ធិចូលប្រើទំព័រនេះទេ។';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'កំហុសក្នុងការទាញយកសារបង្ហោះរបស់អ្នកប្រើ៖ $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 ឆ្នាំមុន';
  }

  @override
  String get paragraphindex => 'សន្ទស្សន៍កថាខណ្ឌ';

  @override
  String get yeniPaketEkle => 'បន្ថែមកញ្ចប់ថ្មី។';

  @override
  String get coin => 'កាក់';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'មើល និងស្តាប់សម្រង់សម្រង់ដ៏ទាក់ទាញបំផុត និងឈុតខ្លីៗជាសំឡេងនៃរឿងជាទម្រង់ reels។';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName បោះពុម្ពរឿងថ្មី៖ $authorName';
  }

  @override
  String get buycoins => 'ទិញកាក់';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'ស្ថានីយ៍គ្រប់គ្រង និងគ្រប់គ្រងប្រព័ន្ធ';

  @override
  String get hikayeBulunamadi => 'រកមិនឃើញរឿងទេ។';

  @override
  String get italyancaIt => 'អ៊ីតាលី (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'ការណែនាំអំពីប្រាក់ចំណូល៖ អត្រាបំប្លែងរបស់អ្នកគឺ $conversionRate.toStringAsFixed(1)%! ពិចារណាកែសម្រួលតម្លៃជំពូកពី 5 ទៅ 8 កាក់ ដើម្បីបង្កើនប្រាក់ចំណូលសុទ្ធជិត 60% ។';
  }

  @override
  String get karakterAdiYazipEnter => 'វាយឈ្មោះតួអក្សរហើយបញ្ចូល';

  @override
  String get arapca => '🇸🇦 អារ៉ាប់ (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'តើអ្នកចង់ដោះសោជំពូកទាំងអស់ដោយប្រើកាក់ $price ទេ? (បញ្ចុះតម្លៃ 20%!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'ស្ទូឌីយោសរសេរ - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'មិនអាចបង្កើតពាក្យសម្ងាត់៖ $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice កាក់ / ជំពូក';
  }

  @override
  String get bildirimlerCodex => 'ការជូនដំណឹង - Codex';

  @override
  String get okumaModuTercihi => 'ចំណូលចិត្តរបៀបអាន';

  @override
  String get ilkBolumeTiklaVe =>
      'ចុចលើជំពូកទីមួយ ហើយចាប់ផ្តើមប្រាប់រឿងរបស់អ្នក។';

  @override
  String get istatistik => 'ស្ថិតិ';

  @override
  String get suresiDoldu => 'ផុតកំណត់';

  @override
  String get epostaGonder => 'ផ្ញើអ៊ីមែល';

  @override
  String get newProfileFrameUnlocked => 'ស៊ុមទម្រង់ថ្មីត្រូវបានដោះសោ!';

  @override
  String get coinMagazasiCodex => 'ហាងលក់កាក់ - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.ប្រវែងត្រូវបានបន្ថែមទៅបណ្តុំ';
  }

  @override
  String get sistemDuyurusu => 'សេចក្តីប្រកាសប្រព័ន្ធ';

  @override
  String get hikayeOzeti => 'សង្ខេបរឿង';

  @override
  String get spirituel => 'ខាងវិញ្ញាណ';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins ត្រូវបានបញ្ចូលដោយស្វ័យប្រវត្តិទៅក្នុងគណនីរបស់អ្នកជារៀងរាល់ខែ។';

  @override
  String get henuzCody => 'Cody នៅឡើយ';

  @override
  String get sagUstMenudekiCekmece => 'ពីម៉ឺនុយថតនៅក្នុងម៉ឺនុយខាងស្តាំខាងលើ';

  @override
  String get oGeceSokakLambalari =>
      'ភ្លើង​បំភ្លឺ​ផ្លូវ​មិន​ដែល​រលត់​នៅ​យប់​នោះ​ទេ។ ប៉ុន្តែ​ភាព​ងងឹត​កាន់​តែ​ខ្លាំង​ជាង​មុន​ទៅ​ទៀត។ ខ្ញុំមិនដឹងថាមានអ្វីកំពុងរង់ចាំខ្ញុំទេ ...';

  @override
  String get ingilizceEnglish => '🇬🇧 ភាសាអង់គ្លេស';

  @override
  String get goToProfileSettings1 =>
      'ចូលទៅកាន់ Profile > Settings > Account Management ដើម្បីលុបគណនីរបស់អ្នកជាអចិន្ត្រៃយ៍។ ការផ្ទៀងផ្ទាត់ពាក្យសម្ងាត់ត្រូវបានទាមទារ។ សកម្មភាពនេះមិនអាចត្រឡប់វិញបានទេ ហើយនឹងលុបរឿងរ៉ាវ មតិ និងទិន្នន័យរបស់អ្នកទាំងអស់ចេញជាអចិន្ត្រៃយ៍។';

  @override
  String get birDildeYazinTek =>
      'សរសេរជាភាសាមួយ ហើយវានឹងត្រូវបានបកប្រែដោយស្វ័យប្រវត្តិទៅជាភាសាទាំងអស់ដោយចុចតែម្តង។';

  @override
  String get yourPremiumMembershipIs => 'សមាជិកភាពបុព្វលាភរបស់អ្នកគឺសកម្ម!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'កំហុសក្នុងការជ្រើសរើសរូបភាពកម្រងព័ត៌មាន៖ $e';
  }

  @override
  String get editorunSeckileri => 'ការជ្រើសរើសអ្នកនិពន្ធ';

  @override
  String get begeniOrani => 'ចូលចិត្តអត្រា';

  @override
  String get someChaptersInOriginal =>
      'ជំពូកខ្លះនៅក្នុងរឿងភាគដើមអាចនឹងត្រូវបានចាក់សោ។ អ្នកអាចដោះសោពួកវាដោយចំណាយកាក់។ នៅពេលអ្នកចុចលើជំពូកជាប់សោ ចំនួនកាក់ដែលត្រូវការត្រូវបានបង្ហាញ។ ប្រសិនបើអ្នកមិនធ្វើ';

  @override
  String get kaderiniSec => 'ជ្រើសរើសវាសនារបស់អ្នក។';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'កំហុសក្នុងការរក្សាទុកការជូនដំណឹង៖ $e';
  }

  @override
  String get yazarBulunamadi => 'រកមិនឃើញអ្នកនិពន្ធទេ។';

  @override
  String get diplomatikBirSekildeCozum => 'ខ្ញុំនឹងស្វែងរកដំណោះស្រាយការទូត';

  @override
  String userProfileSyncError(Object e) {
    return '❌ កំហុសក្នុងការធ្វើសមកាលកម្មទម្រង់អ្នកប្រើប្រាស់៖ $e';
  }

  @override
  String get hizliEmojiEkle => 'បន្ថែម Emoji រហ័ស៖';

  @override
  String get latestversion => 'កំណែចុងក្រោយបំផុត។';

  @override
  String get buKanalUygulamaIci => 'ឆានែលនេះគឺសម្រាប់ការជូនដំណឹងក្នុងកម្មវិធី។';

  @override
  String get kilicDogrudanVeGuclu => 'ដាវ - ដោយផ្ទាល់និងខ្លាំង';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ កំហុសក្នុងការផ្ទុកទម្រង់អ្នកប្រើប្រាស់៖ $e';
  }

  @override
  String get suresiz => 'គ្មានកំណត់';

  @override
  String get duyurular => 'សេចក្តីប្រកាស';

  @override
  String get bilinmeyenYazar => 'អ្នកនិពន្ធមិនស្គាល់';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'អ្នកអាចបង្កើតបញ្ជីអានពីទំព័រប្រវត្តិរូបរបស់អ្នក ឬផ្នែករុករក។ អ្នកអាចរៀបចំបញ្ជីប្រធានបទ និងចែករំលែកពួកវាជាមួយអ្នកប្រើប្រាស់ផ្សេងទៀត (ឧ.';

  @override
  String get gizliSehir => 'ទីក្រុងសម្ងាត់';

  @override
  String get toUpdateYourUsername =>
      'ដើម្បីធ្វើបច្ចុប្បន្នភាពឈ្មោះអ្នកប្រើប្រាស់ ជីវប្រវត្តិ រូបថតកម្រងព័ត៌មាន និងរូបភាពគម្របរបស់អ្នក។';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~ $calculatedPricePerChapterWithDiscount កាក់';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'សំឡេងចម្លែកចេញពីដើមឈើធ្វើឱ្យអ្នកភ័យខ្លាច។ តើអ្នកនឹងធ្វើអ្វី?';

  @override
  String get kesfetCodex => 'ស្វែងយល់ - Codex';

  @override
  String get cevriliyor => 'កំពុងបកប្រែ...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned កាក់';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'តម្លៃ ($currencySym)';
  }

  @override
  String get grossCoins => 'កាក់សរុប';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. ផ្ទៀងផ្ទាត់ ឬសារឥតបានការ។';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'ជីវិតសន្តិភាពជាមួយមនុស្សជាទីស្រឡាញ់';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'ចែករំលែកវេទិកា (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.first រូបរាង៖ $l10n';
  }

  @override
  String get issizSahil => 'ឆ្នេរខ្សាច់';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'ប្រវត្តិរូប_$currentUserId';
  }

  @override
  String get kagit => '📄 ក្រដាស';

  @override
  String get ozetHizliAksiyon => 'សង្ខេប និងសកម្មភាពរហ័ស';

  @override
  String get profilEkraninizda => 'នៅលើអេក្រង់ប្រវត្តិរូបរបស់អ្នក។';

  @override
  String get enCokBegeniAlan => 'អ្នកនិពន្ធដែលចូលចិត្តបំផុត។';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'សារច្រើន';

  @override
  String get ask => '#ស្នេហា';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - គ្រប់គ្រង - Codex';
  }

  @override
  String get silindi => ']!) (លុបចោល)';

  @override
  String get etkilesim => 'អន្តរកម្ម';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - ស្វែងយល់ - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'អ្នកមិនមានរឿងដែលបានបោះពុម្ពទេ។ Cody ក៏ឯករាជ្យផងដែរ។';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'អ្នកអាចអញ្ជើញអ្នកនិពន្ធណាមួយដែលអ្នកចង់បានដោយប្រើប៊ូតុង។';

  @override
  String get platformOzeti => 'សេចក្តីសង្ខេបវេទិកា';

  @override
  String get sessizOkumaOdasiSilent => 'បន្ទប់អានស្ងាត់ (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'សួស្តី ខ្ញុំគឺ $characterName ។ នេះជាសំឡេងរបស់ខ្ញុំ។';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'អ្នកអាចផ្លាស់ប្តូរភាសាកម្មវិធីរវាងភាសាទួរគី អង់គ្លេស ឬភាសាដែលគាំទ្រផ្សេងទៀតនៅក្នុង ពត៌មាន > ការកំណត់ > ផ្នែកភាសា។';

  @override
  String get kesifAkisi => 'ស្ទ្រីម Discovery';

  @override
  String get str14GunlukOkumaGrafigi => 'តារាងអាន ១៤ ថ្ងៃ។';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'រុស្ស៊ី (RU)';

  @override
  String get str2534Yas => '២៥-៣៤ ឆ្នាំ។';

  @override
  String get sikSorulanSorular => 'សំណួរដែលសួរញឹកញាប់';

  @override
  String get sicakKumlarVeUcsuz =>
      'ខ្សាច់ក្តៅ និងសមុទ្រគ្មានទីបញ្ចប់... មានស្រមោលនៅលើផ្តេក។';

  @override
  String get toplamOkunma => 'ការអានសរុប';

  @override
  String genderprofiledata(Object profileData) {
    return '-ភេទ=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'ដើម្បីជាវអ្នកនិពន្ធ សូមចុះឈ្មោះតាមរយៈកម្មវិធីទូរស័ព្ទ Codex ។';

  @override
  String get tiktokKullaniciAdi => 'ឈ្មោះអ្នកប្រើប្រាស់ TikTok';

  @override
  String get kapali => 'បិទ';

  @override
  String get kapakResmiIcin169 =>
      'សម្រាប់រូបភាពគម្រប វាត្រូវបានណែនាំអោយអ្នកជ្រើសរើសរូបភាពដែលមានគុណភាពបង្ហាញខ្ពស់ជាមួយនឹងសមាមាត្រ 16:9 (Widescreen) (Ex: 1920x1080px)។';

  @override
  String get emelKadin => 'អេមែល (ស្រី)';

  @override
  String get esyazar => 'សហអ្នកនិពន្ធ';

  @override
  String get profilepic => 'រូបថតព័ត៌មានផ្ទាល់ខ្លួនរបស់';

  @override
  String failedToUpdateUser(Object e) {
    return 'បរាជ័យក្នុងការអាប់ដេតអ្នកប្រើប្រាស់ក្នុង CompleteProfileScreen៖ $e';
  }

  @override
  String get onYourProfileScreen => 'នៅលើអេក្រង់កម្រងព័ត៌មានរបស់អ្នក សូមប៉ះ';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'ការណែនាំអំពីការផ្សាយ៖ %$completionRate នៃអ្នកអានអានសៀវភៅដល់ចប់។ អ្នកអាចពង្រឹងអត្រា cliffhanger (ធាតុចង់ដឹងចង់ឃើញ) នៅក្នុងជំពូកដំបូង។';
  }

  @override
  String get yeniEklenenler => 'បាន​បន្ថែម​ថ្មី។';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição។';

  @override
  String get authorsCanConvertA =>
      'អ្នកនិពន្ធអាចបំប្លែងចំណែកនៃប្រាក់ចំណូលកាក់ពីជំពូកជាប់សោរបស់ពួកគេទៅជាលុយពិត។ នៅក្នុងអេក្រង់កាបូបរបស់អ្នក អ្នកអាចឃើញប្រាក់ចំណូលសរុប ការកាត់ពន្ធ និងប្រាក់ចំណូលសុទ្ធរបស់អ្នក។ នៅពេលដែលអ្នកឈានដល់កម្រិតអប្បបរមា អ្នកអាចដាក់សំណើដកប្រាក់បាន។';

  @override
  String get enCokYorumAlan => 'អ្នកនិពន្ធដែលមានមតិភាគច្រើន';

  @override
  String get abonelik => 'ការជាវ';

  @override
  String get tekrarGonderSecondss => 'ផ្ញើឡើងវិញ (វិនាទី)';

  @override
  String get appleAppStoreGuvenli =>
      'ការទូទាត់សុវត្ថិភាព Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 ចិន (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'អបអរសាទរ! អ្នកបានក្លាយជា Angel Investor ផ្លូវការរបស់ $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'ចូល​ដើម្បី​អាន';

  @override
  String get yayindanAl => 'ទៅយក';

  @override
  String get oglu => 'កូនប្រុស';

  @override
  String get stratejikOyunlarOynarim => 'ខ្ញុំលេងហ្គេមយុទ្ធសាស្ត្រ';

  @override
  String tokenHatasiE(Object e) {
    return 'កំហុសនិមិត្តសញ្ញា៖ $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'ជ្រើសរើសសំឡេងផ្សេងគ្នាសម្រាប់តួអក្សរនីមួយៗ។ កំឡុងពេលអាន TTS ការសន្ទនានឹងត្រូវបានអានដោយស្វ័យប្រវត្តិជាមួយនឹងសំឡេងដែលបានផ្គូផ្គង។';

  @override
  String get kizi => 'កូនស្រី';

  @override
  String get hazirDegradeTemalari => 'ស្បែកពណ៌ជម្រាលរួចរាល់';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.ប្រវែងកថាខណ្ឌ';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'កំហុសប្រតិបត្តិការបណ្ណាល័យ៖ $e';
  }

  @override
  String get ayarlarCodex => 'ការកំណត់ - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'បង្កើនប្រាក់ចំណូលសុទ្ធរបស់អ្នក 60% ដោយការកើនឡើង';

  @override
  String get telifSecin => 'ជ្រើសរើសសិទ្ធិអ្នកនិពន្ធ';

  @override
  String get anaKategori => 'ប្រភេទចម្បង';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'ឧទាហរណ៍៖ ចូលមើលវគ្គថ្មីមុន ១ សប្តាហ៍ សិទ្ធិដាក់ឈ្មោះតួអង្គ...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'កំហុសក្នុងការដកអត្រាប្តូរប្រាក់៖ $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'កំហុសវេទិកា (តន្ត្រី)៖ $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper៖ ការចាប់ផ្តើមបានអស់ពេលបន្ទាប់ពី 15 វិនាទី';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'ប្រើជម្រើស។ អ្នកប្រើប្រាស់ដែលអ្នកបានទប់ស្កាត់អាចត្រូវបានគ្រប់គ្រងនៅក្នុងការកំណត់ > អ្នកប្រើប្រាស់ដែលបានទប់ស្កាត់។';

  @override
  String get okunmaOrani => 'អត្រាអាន';

  @override
  String get brutKazanc => 'ប្រាក់ចំណូលសរុប';

  @override
  String get amerikaBirlesikDevletleri => 'សហរដ្ឋអាមេរិក';

  @override
  String get kullaniciAdinizi2Haftada =>
      'អ្នកអាចប្តូរឈ្មោះអ្នកប្រើរបស់អ្នករៀងរាល់ 2 សប្តាហ៍។ អ្នកអាចយកឈ្មោះចាស់របស់អ្នកមកវិញក្នុងរយៈពេល 2 សប្តាហ៍។';

  @override
  String get cormorantGaramond => 'Cormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'កំហុសសេវាជូនដំណឹង៖ $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'អ៊ីមែលបានផ្ទៀងផ្ទាត់ដោយជោគជ័យ!';

  @override
  String get kufur2 => 'ស្បថ ២';

  @override
  String get telifHakki => 'រក្សាសិទ្ធិ';

  @override
  String get konumSehir => 'ទីតាំង/ទីក្រុង';

  @override
  String get gorselYuklenemedi => 'រូបភាពបានបរាជ័យក្នុងការផ្ទុក';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'មិនទាន់មានភាគដែលបានចេញផ្សាយ ឬថតនៅឡើយទេ';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen៖ តម្រូវការត្រួតពិនិត្យបានបរាជ័យ ឬអស់ពេល៖ $e';
  }

  @override
  String get tartismalarCodex => 'ការពិភាក្សា - Codex';

  @override
  String get yazarlikAraclari => 'ឧបករណ៍សរសេរ';

  @override
  String get kapi => 'ទ្វារ';

  @override
  String get birArkadasinSeniHayal =>
      'មិត្តម្នាក់ធ្វើឱ្យអ្នកខកចិត្ត។ ធ្វើអ្វីក៏ដោយ?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'សរសេរការបញ្ចប់ 2 ផ្សេងគ្នាអាស្រ័យលើជម្រើសរបស់អ្នកអាន។';

  @override
  String get coinSales => 'កាក់ & ការលក់';

  @override
  String get ucretsizEser => 'ការងារឥតគិតថ្លៃ';

  @override
  String hataOlustuE1(Object e) {
    return 'កំហុសបានកើតឡើង៖ $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'ជួបគ្នាពេលក្រោយ! 👋';

  @override
  String get iletisim => 'ទំនាក់ទំនង';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'កំហុសក្នុងការបង្ហោះរូបថត៖ $e';
  }

  @override
  String get telifHakkiLisansi => 'អាជ្ញាប័ណ្ណរក្សាសិទ្ធិ';

  @override
  String get muzikBittiVeDurdu => 'តន្ត្រីបានបញ្ចប់ហើយឈប់។';

  @override
  String get altMenudeki => 'នៅក្នុងម៉ឺនុយរង';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'ភ្ជាប់ zum Zurücksetzen អ៊ីមែល gesendet ។ Bitte Spam-Ordner prüfen។';

  @override
  String get bilinmeyenKullanici => 'អ្នកប្រើប្រាស់មិនស្គាល់';

  @override
  String get seninleEtkilesimeGecti => 'បានធ្វើអន្តរកម្មជាមួយអ្នក';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'កាលបរិច្ឆេទ៖ $formatDate(ទិន្នន័យ[';
  }

  @override
  String get str1317Yas => '១៣-១៧ ឆ្នាំ។';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'អ្នកអាចបន្ថែមរឿងទៅបណ្ណាល័យរបស់អ្នកដោយចុចប៊ូតុង។ បណ្ណាល័យរបស់អ្នកមានពីរផ្នែក៖ បញ្ជីអាន (រឿងដែលអ្នកបានរក្សាទុក) និងការទាញយក (រឿងដែលអ្នកបានទាញយកសម្រាប់ការអានក្រៅបណ្តាញ)។';

  @override
  String get paraCekmeTalepleri => 'សំណើដកប្រាក់';

  @override
  String get silver1 => 'ប្រាក់';

  @override
  String get basliksiz => 'UNTITLED';

  @override
  String get enCokBegenilenler => 'ចូលចិត្តបំផុត។';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'កំហុសក្នុងហាង៖ $response.error';
  }

  @override
  String get tanitimlar => '🎬 ប្រូម៉ូសិន';

  @override
  String get ortakYazarAraEkle => 'ស្វែងរក និងបន្ថែមសហអ្នកនិពន្ធ';

  @override
  String get yazarlikStudyosu => 'ស្ទូឌីយោសរសេរ';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'ខ្ញុំនឹងព្យាយាមដោះស្រាយស្ថានភាពការទូត។';

  @override
  String get ozelLinkBasligi => 'ចំណងជើងតំណផ្ទាល់ខ្លួន';

  @override
  String get okuyucuReaksiyonlariDuygu => 'ប្រតិកម្មរបស់អ្នកអាន (អារម្មណ៍)';

  @override
  String profileInitErrorE(Object e) {
    return 'កំហុសក្នុងទម្រង់៖ $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'ដំណើរការឧបត្ថម្ភមិនអាចបញ្ចប់បានទេ។ ប្រហែលជាមានថវិកាមិនគ្រប់គ្រាន់។';

  @override
  String get hikayeyiYayinla => 'បោះពុម្ពរឿង';

  @override
  String durdurmaHatasiE(Object e) {
    return 'បញ្ឈប់កំហុស៖ $e';
  }

  @override
  String get yazarTavsiyesi => 'អនុសាសន៍របស់អ្នកនិពន្ធ';

  @override
  String get henuzBirOrtakYazar =>
      'មិន​ទាន់​មាន​សហ​អ្នក​និពន្ធ​ត្រូវ​បាន​បន្ថែម​នៅ​ឡើយ​ទេ។';

  @override
  String get abonelikAppStoreUzerinden =>
      'ការជាវត្រូវបានគ្រប់គ្រងតាមរយៈ App Store ។ វានឹងបន្តដោយស្វ័យប្រវត្តិ លុះត្រាតែលុបចោលយ៉ាងហោចណាស់ 24 ម៉ោងមុនថ្ងៃផុតកំណត់។';

  @override
  String get maraton => 'ម៉ារ៉ាតុង';

  @override
  String get characterdescription => 'ការពិពណ៌នាតួអក្សរ';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'តួអង្គ​គួរ​ចូល​ប្រាសាទ​ចាស់ ឬ​រត់​ចូល​ព្រៃ?';

  @override
  String get ilkMesajiGondererekSohbeti => 'ចាប់ផ្តើមការសន្ទនាដោយផ្ញើសារដំបូង!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'រឿងអាថ៍កំបាំង និងរន្ធត់មុនពេលចូលគេង';

  @override
  String get yayinlananHikayeler => 'រឿងដែលបានបោះពុម្ពផ្សាយ';

  @override
  String get newprofileimage => 'រូបភាពទម្រង់ថ្មី។';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'ជំហាន $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'ប្រើជម្រើស។ សម្រង់របស់អ្នកនឹងត្រូវបានបង្កើតជារូបភាពទាន់សម័យជាមួយនឹងគម្របរឿង ហើយអ្នកអាចចែករំលែកវានៅលើប្រព័ន្ធផ្សព្វផ្សាយសង្គម។';

  @override
  String get cokDilliDuyuruSistemi => 'ប្រព័ន្ធប្រកាសពហុភាសា';

  @override
  String get okumaDeneyiminiziBirUst => 'យកបទពិសោធន៍អានរបស់អ្នកទៅកម្រិតបន្ទាប់';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories រឿង • $stories(followers) Followers';
  }

  @override
  String get hizliAtlanan => '⚡ រំលងរហ័ស';

  @override
  String get profilCodex => 'ប្រវត្តិរូប - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'ស្បែក​អាន​សោភ័ណភាព និង​របៀប​ពណ៌​ pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- ឈ្មោះអ្នកប្រើប្រាស់=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'ការកំណត់តម្លៃការងារ';

  @override
  String get askinBinbirTonu => 'ស្រមោលស្នេហ៍មួយពាន់';

  @override
  String get fransizcaFr => 'បារាំង (FR)';

  @override
  String get kaldir => 'ដកចេញ';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] បទបង្ហាញ៖ $lang / ៥';
  }

  @override
  String get premiumprovider => 'អ្នកផ្តល់បុព្វលាភ';

  @override
  String get secenekA => 'ជម្រើស ក';

  @override
  String get incele => 'ពិនិត្យ';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link ។';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'ការពិភាក្សាគឺជាវេទិកាមួយដែលសមាជិកសហគមន៍អាចបង្ហោះអំពីរឿង ឬប្រធានបទទូទៅ។ អ្នកអាចបង្កើតការបង្ហោះ បញ្ចេញមតិ ចូលចិត្ត និងចូលរួមការបង្ហោះរបស់អ្នកដទៃ។';

  @override
  String get haftaninEnIyileri => 'ល្អបំផុតប្រចាំសប្តាហ៍';

  @override
  String get acikTema => 'បើកស្បែក';

  @override
  String get turkiye => 'តួកគី';

  @override
  String get sesli => 'ខ្លាំង';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'អ្នក​គិត​ថា​អ្នក​ត្រូវ​បាន​ជាប់ ប៉ុន្តែ​អ្នក​បាន​រក​ឃើញ​ខ្លួន​អ្នក​នៅ​ក្នុង​ទីក្រុង​ក្រោមដី​ដ៏​ជឿនលឿន​មួយ…';

  @override
  String get ispremiumonly => 'គឺPremiumOnly';

  @override
  String get enAktifAksam => 'សកម្មបំផុត៖ ពេលល្ងាច';

  @override
  String get gezinmekIcinYonTuslari => 'គ្រាប់ចុចព្រួញ / Spacebar ដើម្បីរុករក';

  @override
  String get narrationBasariylaYuklendi => 'បាន​បង្ហោះ​ការ​រៀបរាប់​ដោយ​ជោគជ័យ!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'កំហុសក្នុងការជ្រើសរើសរូបភាព៖ $e';
  }

  @override
  String get topluSistemMesaji1 => 'សារប្រព័ន្ធច្រើន';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'កថាខណ្ឌ.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'កំណត់រចនាសម្ព័ន្ធកំហុសក្នុងការស្តាប់៖ $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'សញ្ញាសម្គាល់បានបន្ថែម៖ $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> ត្រឡប់ការផ្ទុករន្ទា';

  @override
  String get kullaniciDilDagilimi => '🌐 ការចែកចាយភាសាអ្នកប្រើប្រាស់';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'តើមានអ្វីកើតឡើងបន្ទាប់នៅក្នុងរឿង?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'អ្នក​អាច​ចូលរួម​ជាមួយ​ប្រព័ន្ធ​ការ​ជាវ​អ្នកនិពន្ធ និង​ដាក់​ពាក្យ​សុំ​របស់​អ្នក​ដើម្បី​ទទួល​បាន​ការ​គាំទ្រ​ពី​អ្នក​អាន​របស់​អ្នក។ កម្មវិធីរបស់អ្នកនឹងត្រូវបានពិនិត្យដោយអ្នកគ្រប់គ្រង។';

  @override
  String get bagimsizCody => 'កូឌីឯករាជ្យ';

  @override
  String konumHatasiE(Object e) {
    return 'កំហុសទីតាំង៖ $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'មិន​ទាន់​មាន​ផ្នែក​ណា​មួយ​បាន​ចេញ​ផ្សាយ​សម្រាប់​ផែនទី​កម្ដៅ​នៅ​ឡើយ​ទេ។';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'តំណកំណត់ពាក្យសម្ងាត់ឡើងវិញត្រូវបានផ្ញើទៅអ៊ីមែល។ ពិនិត្យប្រអប់សំបុត្រ និងថតសារឥតបានការរបស់អ្នក។';

  @override
  String get yazmayaDevamEtmekIcin => 'ចុចដើម្បីបន្តសរសេរ';

  @override
  String get yorumunuBegendi => 'ចូលចិត្តមតិរបស់អ្នក។';

  @override
  String get studyoAraclari => 'ឧបករណ៍ស្ទូឌីយោ';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'ភាពងងឹតមកដល់ហើយ អ្នកត្រូវតែត្រៀមខ្លួន។';

  @override
  String get turkce => '🇹🇷 ទួរគី';

  @override
  String get yeniKoleksiyonOlustur => 'បង្កើតបណ្តុំថ្មី។';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'អបអរសាទរ! អ្នកបានរកឃើញកំណប់ទ្រព្យដែលបាត់នៅក្នុងព្រៃ ហើយក្លាយជាអ្នកមាន។';

  @override
  String get yazarAbonesi => 'អ្នកជាវ AUTHOR';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'ទៅកាន់ទំព័រប្រវត្តិរូបរបស់អ្នកប្រើដែលអ្នកចង់ទប់ស្កាត់ និងពីម៉ឺនុយ';

  @override
  String get ozelLinkUrl => 'URL តំណផ្ទាល់ខ្លួន';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'កំហុសក្នុងការត្រួតពិនិត្យបណ្ណាល័យ៖ $e';
  }

  @override
  String get str1Bolum1 => 'ផ្នែកទី 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'បរាជ័យក្នុងការចាប់ផ្តើម Firebase - រំលងការផ្ទៀងផ្ទាត់';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] ដកស្រង់ការបង្ហោះរបស់អ្នក៖ $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'អ្នក​សម្រុះសម្រួល - សូម​ឲ្យ​គ្រប់​គ្នា​មាន​សុភមង្គល';

  @override
  String get turkceAhmetemel => 'ទួរគី (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'លក្ខខណ្ឌនៃការប្រើប្រាស់ Codex និងគោលការណ៍ណែនាំសហគមន៍។';

  @override
  String get coinGelir => 'កាក់ និងចំណូល';

  @override
  String get devamEtmekIcinRecord => 'កត់ត្រា\\ដើម្បីបន្ត។';

  @override
  String get hazirlaniyor => 'ត្រៀម...';

  @override
  String get moderasyonBasvuru => 'ការកែប្រែ និងកម្មវិធី';

  @override
  String get codexAiLetsYou =>
      'Codex AI អនុញ្ញាតឱ្យអ្នកជជែកជាមួយតួអង្គរឿងដោយប្រើបញ្ញាសិប្បនិម្មិត។ ម៉ូដែល AI (Codex AI 2B) ដំណើរការទាំងស្រុងលើឧបករណ៍របស់អ្នក មិនត្រូវការអ៊ីនធឺណិត ហើយទិន្នន័យរបស់អ្នកមិនដែលចាកចេញពីទូរសព្ទរបស់អ្នកឡើយ។ ចូលប្រើការជជែកតួអក្សរពីទំព័រលម្អិតរឿង។';

  @override
  String get iniKesfet => 'ស្វែងយល់';

  @override
  String get platformIstatistikleri => 'ស្ថិតិវេទិកា';

  @override
  String get charactername => 'ឈ្មោះតួអក្សរ';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'លុបគណនីរបស់អ្នកជាអចិន្ត្រៃយ៍។ សកម្មភាពនេះមិនអាចត្រឡប់វិញបានទេ។';

  @override
  String get sadeceAbonelerIcin => 'សម្រាប់តែអ្នកជាវប៉ុណ្ណោះ។';

  @override
  String get buyuBilgiGuctur => 'វេទមន្ត - ចំណេះដឹងគឺជាថាមពល';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'ជំពូកខ្លះនៅក្នុងរឿងភាគដើមអាចនឹងត្រូវបានចាក់សោ។ អ្នកអាចបើកផ្នែកទាំងនេះដោយចំណាយកាក់។ នៅពេលអ្នកចុចលើផ្នែកដែលចាក់សោ ចំនួនកាក់ដែលត្រូវការត្រូវបានបង្ហាញ។ ប្រសិនបើអ្នកមិនមានថវិកាគ្រប់គ្រាន់ទេ សូមចូលទៅកាន់ Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'ចំណាប់អារម្មណ៍ & ប្រភេទ';

  @override
  String get ozelAbonelikSistemiIle =>
      'ចាប់ផ្តើមរកប្រាក់ចំណូលជាមួយប្រព័ន្ធជាវពិសេស។';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — បង្កើត​ជាមួយ Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'សរុប $sortedEntries.length ភាសាផ្សេងគ្នា';
  }

  @override
  String get firstappearance => 'រូបរាងដំបូង';

  @override
  String get kalabaliklaraIlhamVerdigini => 'បំផុសគំនិតហ្វូងមនុស្ស';

  @override
  String get toplamOkunma1 => 'អានសរុប';

  @override
  String get secenekEklenmemisYolKesik => 'គ្មានជម្រើសបន្ថែមទេ (Dead End)';

  @override
  String get oGeceSokakLambalari1 =>
      'ភ្លើង​បំភ្លឺ​ផ្លូវ​មិន​ដែល​រលត់​នៅ​យប់​នោះ​ទេ។ ប៉ុន្តែ​ភាព​ងងឹត​កាន់​តែ​ខ្លាំង​ជាង​មុន​ទៅ​ទៀត។';

  @override
  String get ask1 => 'ស្នេហា';

  @override
  String get hikayenizeCarpiciBirIsim => 'ដាក់ឈ្មោះរឿងរបស់អ្នកឱ្យមានភាពទាក់ទាញ';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'សារពិសេសសម្រាប់ $userName';
  }

  @override
  String get henuzBirBolumYok => 'មិនទាន់មានជំពូកនៅឡើយទេ';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.អារ៉ាប់';
  }

  @override
  String get mesajlarCodex => 'សារ - Codex';

  @override
  String get kullaniciAdiHandle => 'ឈ្មោះអ្នកប្រើប្រាស់ (@handle)';

  @override
  String get appStoreUzerinden => 'តាមរយៈ App Store';

  @override
  String get anaKarakterler => 'តួអក្សរសំខាន់';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.coin Coin';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'អ្នកនិពន្ធនឹងសរសេរជំពូកបន្ទាប់តាមជម្រើសដែលមានការបោះឆ្នោតច្រើនជាងគេ! ($poll.totalVotes votes បោះ)';
  }

  @override
  String get efektlerUygulaniyor => 'ផលប៉ះពាល់ត្រូវបានអនុវត្ត ...';

  @override
  String get muzikManuelOlarakDurduruldu => 'តន្ត្រីត្រូវបានបញ្ឈប់ដោយដៃ។';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'សរសេរការពិពណ៌នាខ្លីដែលនឹងទាក់ទាញអ្នកអាន។ នេះជាអត្ថបទបង្ហាញសម្រាប់រឿងរបស់អ្នក ...';

  @override
  String get hikayeTaslagaAlindi => 'រឿងដែលបានព្រាង';

  @override
  String hataEmessage(Object e) {
    return 'កំហុស៖ $e.message';
  }

  @override
  String get motorBaslatilamadi => '(ម៉ាស៊ីនមិនដំណើរការ)';

  @override
  String get icgudumeGuvenirim => 'ខ្ញុំជឿជាក់លើសភាវគតិរបស់ខ្ញុំ';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'ដោះសោជាមួយ $coinCost កាក់';
  }

  @override
  String get kahramaninZihninden => 'ពីចិត្តរបស់វីរបុរស';

  @override
  String get enCokOkunanlar => 'ភាគច្រើនអាន';

  @override
  String get birKullanici => 'អ្នកប្រើប្រាស់';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'បាទ! ក្នុងនាមជាអ្នកនិពន្ធ អ្នកអាចបន្ថែមកំណត់ចំណាំសំឡេងទៅជំពូករបស់អ្នក។ អ្នកអានអាចស្តាប់កំណត់ចំណាំសំឡេងរបស់អ្នកនិពន្ធ ពេលកំពុងអានជំពូក។ មុខងារនេះពង្រឹងទំនាក់ទំនងអ្នកអាន និងអ្នកនិពន្ធ។';

  @override
  String get fransizcaFrancais => '🇫🇷 បារាំង (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'កំហុសក្នុងការកំណត់រចនាសម្ព័ន្ធ៖ $e';
  }

  @override
  String get populerYazarlar => 'អ្នកនិពន្ធពេញនិយម';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'សរសេររឿងប្រឌិតថ្មី ដឹកនាំជំពូក និងបង្កើនអ្នកអានរបស់អ្នក។';

  @override
  String yorumHatasiE(Object e) {
    return 'កំហុសក្នុងការបញ្ចេញមតិ៖ $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'សេចក្តីស្រឡាញ់ដ៏ងប់ងល់ ការជួបគ្នាដែលមិនអាចបំភ្លេចបាន និងអារម្មណ៍ខ្លាំង';

  @override
  String get premiumOnly => 'ពិសេសតែប៉ុណ្ណោះ';

  @override
  String get seniEnIyiTanimlayan => 'តើលក្ខណៈពិសេសមួយណាកំណត់អ្នកបានល្អបំផុត?';

  @override
  String get uyeliginizAktif => 'សមាជិកភាពរបស់អ្នកគឺសកម្ម';

  @override
  String get cografiKonum => 'ទីតាំងភូមិសាស្ត្រ';

  @override
  String get kararNoktasi => 'ចំណុចសម្រេចចិត្ត';

  @override
  String get example1WeekEarly =>
      'ឧទាហរណ៍៖ ការចូលប្រើជំពូកដំបូង 1 សប្តាហ៍ សិទ្ធិដាក់ឈ្មោះតួអក្សរ...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'ប្រើបន្ទះខាងឆ្វេងដើម្បីចាប់ផ្តើមផ្ញើសារ ឬបើកការសន្ទនាថ្មី។';

  @override
  String get editorunVitrini => 'ការបង្ហាញរបស់កម្មវិធីនិពន្ធ';

  @override
  String get paylastiginBirSeyiBegendi => 'ចូលចិត្តអ្វីដែលអ្នកបានចែករំលែក';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'អ្នកមិនអាចធ្វើអន្តរកម្មជាមួយអ្នកប្រើប្រាស់នេះបានទេ។';

  @override
  String get str0Coin => ']?? 0 កាក់';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count អ្នកប្រើប្រាស់ (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'ហៅរកជំនួយ';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'នគរវេទមន្ត នាគ និងដំណើររឿងព្រេងនិទាន';

  @override
  String get bolumBitirmeOrani => 'អត្រាបញ្ចប់នាយកដ្ឋាន';

  @override
  String get yetersiz => 'មិនគ្រប់គ្រាន់';

  @override
  String get alintiBegeni => 'សម្រង់ / ចូលចិត្ត';

  @override
  String get sonAktiviteler => 'សកម្មភាពចុងក្រោយបំផុត។';

  @override
  String get codexOrijinal => 'CODEX ដើម';

  @override
  String get ingiltere => 'អង់គ្លេស';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'បង្កើនភាពជឿជាក់របស់អ្នកដោយទទួលបានផ្លាកសញ្ញាអ្នកនិពន្ធដែលបានផ្ទៀងផ្ទាត់។';

  @override
  String get gunlukOkuma => 'ការអានប្រចាំថ្ងៃ';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'ផ្ញើ​ការ​ជូន​ដំណឹង​ដែល​មាន​ការ​ចូល​រួម​ជា​មួយ​នឹង emojis ដើម្បី​ទាក់​ទាញ​អ្នក​ប្រើ​ឲ្យ​ចូល​ក្នុង​កម្មវិធី។';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'បន្ថែមការស្ទង់មតិនៅចុងបញ្ចប់នៃផ្នែកដែលអ្នកអានអាចបោះឆ្នោតបាន។';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'កំហុសក្នុងការទាញយកអត្ថបទ៖ $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'កំហុសលទ្ធផល៖ $e';
  }

  @override
  String get yasDagilimi => '🎂ការចែកចាយអាយុ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'ព័ត៌មានជំនួយប្រាក់ចំណូល៖ អត្រាការបំប្លែងរបស់អ្នកគឺនៅ $conversionRate.toStringAsFixed(1)%! តម្លៃកាក់ក្នុងមួយវគ្គ៖ ៥';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'ការត្រួតពិនិត្យស្ថានភាពបុព្វលាភបានបរាជ័យ៖ $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 ការចែកចាយ';

  @override
  String get birKullanici1 => 'អ្នកប្រើប្រាស់';

  @override
  String get henuzBirMesajlasmaGecmisi => 'មិនទាន់មានប្រវត្តិផ្ញើសារនៅឡើយទេ។';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'កំហុសអ្នកស្តាប់ FCM៖ $e';
  }

  @override
  String get normalBolumUcreti => 'ថ្លៃសេវាផ្នែកធម្មតា។';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'ការពិពណ៌នារឿងមិនទាន់ត្រូវបានបន្ថែមនៅឡើយទេ។';

  @override
  String get sesNetlestirme => 'ការបកស្រាយជាសំឡេង';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'កំហុសក្នុងការជ្រើសរើសរូបភាពគម្រប៖ $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length បន្ថែមទៅបណ្តុំ';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name ផ្ញើ!';
  }

  @override
  String get seviyeAtladin => 'អ្នក​បាន​កម្រិត​ឡើង​! 🎉';

  @override
  String get birGruptaHangiRolu => 'តើអ្នកមានតួនាទីអ្វីនៅក្នុងក្រុម?';

  @override
  String get finansMagaza => 'ហិរញ្ញវត្ថុ និងហាង';

  @override
  String get sagUstMenudekiCekmece1 =>
      'អ្នកអាចប្តូររវាងរបៀបពេលយប់ និងរបៀបពេលថ្ងៃ ដោយប្រើប៊ូតុងបិទបើករចនាប័ទ្មពីម៉ឺនុយថតនៅក្នុងម៉ឺនុយខាងស្តាំខាងលើ។';

  @override
  String get enCokTakipciliYazarlar => 'អ្នកនិពន្ធដែលបានតាមដានច្រើនបំផុត';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(បរិបទ)!.កថាខណ្ឌ $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'គាត់បានផ្តល់អំណោយរបស់គាត់!';

  @override
  String get firtinaHerSeyiYok =>
      'ព្យុះបានបំផ្លាញអ្វីៗទាំងអស់។ ឥឡូវនេះអ្នកគឺជាអ្នកគ្រប់គ្រងថ្មីនៃកោះនេះ ...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'អានរឿងអន្តរកម្មដ៏អស្ចារ្យនេះនៅក្នុងកម្មវិធី Codex៖ $storyTitle';
  }

  @override
  String get akisKayip => 'លំហូរ និងការបាត់បង់';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'កំហុសក្នុងការទាញយកនិន្នាការ៖ $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'មិន​ទាន់​មាន​ជីវប្រវត្តិ​ត្រូវ​បាន​បន្ថែម​នៅ​ឡើយ​ទេ។';

  @override
  String get coinprice => 'តម្លៃកាក់';

  @override
  String get sonYildizGemisi => 'ផ្កាយរណបចុងក្រោយ';

  @override
  String get iyiBirBaslikVe =>
      'ចំណងជើង និងសេចក្តីសង្ខេបដ៏ល្អទាក់ទាញអ្នកអានរបស់អ្នក 60% បន្ថែមទៀត។ សរសេរខ្លីៗ និងទាក់ទាញ។';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'សេរីភាព';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'ប្រសិនបើអ្នកចាកចេញ ការចុះឈ្មោះរបស់អ្នកនឹងត្រូវបានលុប។ តើអ្នកប្រាកដទេ?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'ផ្លាកសញ្ញាបុព្វលាភពិសេសបង្ហាញនៅលើកម្រងព័ត៌មាន និងមតិយោបល់របស់អ្នក។';

  @override
  String get isvicre => 'ស្វីស';

  @override
  String bolumDocid(Object doc) {
    return 'ផ្នែក $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'មតិភាគច្រើន';

  @override
  String get kizilGezegendeYasaminIlk => 'ជំហានដំបូងនៃជីវិតនៅលើភពក្រហម។';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'កំហុសក្នុងការបង្កើតការជជែក៖ $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'មិន​ទាន់​មាន​ប្រវត្តិ ឬ​ការ​ពន្យល់​លម្អិត​អំពី​តំបន់​នេះ​នៅ​ឡើយ​ទេ។';

  @override
  String get yukle => 'ផ្ទុកឡើង';

  @override
  String get efsaneOlarakHatirlananBir => 'ជាមួយនឹងវីរបុរសចងចាំជារឿងព្រេង';

  @override
  String get hataOlustu1 => 'កំហុសបានកើតឡើង៖';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'អ្នកអាចចាប់ផ្តើមពីដំបូង ឬរៀបចំរឿងរបស់អ្នកក្នុងរយៈពេលប៉ុន្មានវិនាទី ដោយប្រើគំរូដែលត្រៀមរួចជាស្រេចរបស់យើង។';

  @override
  String get girisYapKayitOl => 'ចូល / ចុះឈ្មោះ';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'សារបានទទួលនៅខាងមុខ៖ $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'ប្តូរឈ្មោះបន្ទប់';

  @override
  String get onemliBilgilendirme => '⚠️ ពត៌មានសំខាន់ៗ';

  @override
  String get isimsizDugum => 'ថ្នាំងគ្មានចំណងជើង';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 ខែមុន។';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'ធ្វើបច្ចុប្បន្នភាពពាក្យសម្ងាត់គណនីរបស់អ្នកដោយសុវត្ថិភាព។';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'អ្នកមិនទាន់មានប្រវត្តិអាននៅឡើយទេ។\\nចាប់ផ្តើមអានរឿងមួយ!';

  @override
  String bolumI11(Object i) {
    return 'ផ្នែក $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'ចំណុចបោះបង់ចោលហានិភ័យ';

  @override
  String get gizliGucSessizceHallederim =>
      'អំណាចលាក់ - ខ្ញុំដោះស្រាយវាដោយស្ងៀមស្ងាត់';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'នៅពេលអ្នកបើកភ្នែករបស់អ្នក អ្នកបានរកឃើញខ្លួនឯងនៅលើកោះដែលមិនធ្លាប់ស្គាល់។ មានផ្លូវពីរមុនអ្នក...';

  @override
  String hosGeldinUsername(String userName) {
    return 'សូមស្វាគមន៍ $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'កំហុសក្នុងការចូល Google៖ $e';
  }

  @override
  String get cikVeSil => 'ចេញ​ហើយ​លុប';

  @override
  String get codexIkiAnaHikaye =>
      'Codex ផ្តល់ទម្រង់រឿងសំខាន់ពីរ៖\\n\\n• រឿងធម្មតា៖ ការសរសេរជំពូកក្នុងរចនាប័ទ្មសៀវភៅបុរាណ។\\n• រឿងជជែក៖ ការនិទានរឿងក្នុងទម្រង់ផ្ញើសារ (ការសន្ទនាតាមបែប WhatsApp)។\\n\\nអ្នកអាចបន្ថែម កែសម្រួល និងបោះពុម្ពជំពូកក្នុងទម្រង់ទាំងពីរ។';

  @override
  String get codexPremiumMonthlySubscription =>
      'ការជាវប្រចាំខែ Codex Premium ផ្តល់ជូន៖\\n\\n• បទពិសោធន៍គ្មានការផ្សាយពាណិជ្ជកម្ម\\n• 45 Codex Coins ជារៀងរាល់ខែ\\n• ស្លាកសញ្ញាបុព្វលាភផ្តាច់មុខនៅលើកម្រងព័ត៌មាន និងមតិរបស់អ្នក\\n\\nការជាវត្រូវបានគ្រប់គ្រងតាមរយៈ Google Play ។';

  @override
  String get twitterXKullaniciAdi => 'ឈ្មោះអ្នកប្រើ Twitter/X';

  @override
  String get bolumSayisi => 'ចំនួនភាគ';

  @override
  String get kitaplikta => 'នៅក្នុងបណ្ណាល័យ';

  @override
  String get okurunYapabilecegi2Farkli =>
      'រាយការសម្រេចចិត្ត 2 ផ្សេងគ្នាដែលអ្នកអានអាចធ្វើបាន។';

  @override
  String get yazarOnaylariMaviTik => 'ការយល់ព្រមពីអ្នកនិពន្ធ (សញ្ញាពណ៌ខៀវ)';

  @override
  String get yayinlananHikaye => 'រឿងដែលបានបោះពុម្ពផ្សាយ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'ចុចខាងលើដើម្បីបង្ហាញការប្រកាសពិសេសដល់អ្នកប្រើប្រាស់ដែលបើកកម្មវិធី។';

  @override
  String get yayinlaniyor => 'កំពុងបោះពុម្ព...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price កាក់/ខែ';
  }

  @override
  String get farkliHesaplaGirisYap => 'ចូល / ចេញដោយប្រើគណនីផ្សេងគ្នា';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'សារនេះនឹងត្រូវបានផ្ញើទៅកាន់អ្នកប្រើប្រាស់ទាំងអស់នៅលើវេទិកាដោយគ្មានករណីលើកលែង។ សូមប្រើដោយប្រុងប្រយ័ត្ន។';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'ពេល​វេលា​អស់​ហើយ។ តើយើងនឹងរកឃើញការពិតទេ?';

  @override
  String get yazarStudyosu1 => 'ស្ទូឌីយោអ្នកនិពន្ធ';

  @override
  String get secki => 'ការជ្រើសរើស';

  @override
  String get danismanPlanYaparim => 'អ្នកប្រឹក្សា - ខ្ញុំរៀបចំផែនការ';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'នៅពេលដែលខ្ញុំឈរនៅលើគែមចុងក្រោយនៃសាកលលោក គ្មានអ្វីត្រូវមើលទៅក្រោយទៀតទេ។ គ្រាន់តែជាការខ្សឹបខ្សៀវ និងការចងចាំដ៏ភ្លឺស្វាង។';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'កំហុសក្នុងការបង្ហោះអនុស្សរណៈជាសំឡេង៖ $e';
  }

  @override
  String get herTurluSoruVe => 'សម្រាប់សំណួរ និងសំណូមពរណាមួយ។';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'ភ្លៀងតិចៗ & ចង្វាក់ lofi ស៊ីសង្វាក់គ្នាជាមួយអ្នកអាននៅក្នុងបន្ទប់ស្ងាត់';

  @override
  String get profilCodex1 => '- ប្រវត្តិរូប - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'កំហុសក្នុងការចាក់តន្ត្រី៖ $e';
  }

  @override
  String get tapTheCommentIcon =>
      'ប៉ះរូបតំណាងមតិយោបល់នៅផ្នែកខាងក្រោមនៃអេក្រង់អាន ដើម្បីសរសេរមតិយោបល់អំពីជំពូក។ អ្នកក៏អាចជ្រើសរើសកថាខណ្ឌដើម្បីទុកមតិយោបល់ក្នុងជួរដោយផ្ទាល់លើផ្នែកជាក់លាក់នោះ។';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'ម្សិលមិញ $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 សម្រាកភ្នែក (តម្រងពន្លឺពណ៌ខៀវ)';

  @override
  String get podcastTarzi => 'រចនាប័ទ្មផតឃែស្ថ';

  @override
  String get tumHikayeler => 'រឿងទាំងអស់។';

  @override
  String get baslangic => 'ចាប់ផ្តើម';

  @override
  String get kararAnketiEkle => 'បន្ថែមការស្ទង់មតិការសម្រេចចិត្ត';

  @override
  String get buttonInTheBottom =>
      'ប៊ូតុងនៅក្នុងម៉ឺនុយខាងក្រោមដើម្បីបង្កើតរឿងថ្មី។ បន្ថែមចំណងជើង រូបភាពគម្រប ប្រភេទ ស្លាក និងព័ត៌មានតួអក្សរ។ បន្ទាប់មកជ្រើសរើសរវាង';

  @override
  String get dileGoreBildirimGonder => 'ផ្ញើការជូនដំណឹងតាមភាសា';

  @override
  String get anaSayfadaVeyaKesfet =>
      'ចុចលើរឿងមួយនៅលើទំព័រដើម ឬនៅក្នុងផ្នែករុករក។ នៅលើទំព័រព័ត៌មានលំអិត';

  @override
  String get oGeceSokakLambalari2 =>
      'ភ្លើង​បំភ្លឺ​ផ្លូវ​មិន​ដែល​រលត់​នៅ​យប់​នោះ​ទេ។ ប៉ុន្តែ​ភាព​ងងឹត​កាន់​តែ​ខ្លាំង​ជាង​មុន...';

  @override
  String get interaktif => 'អន្តរកម្ម';

  @override
  String get codexYazari => 'អ្នកនិពន្ធ Codex';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService៖ កំហុសក្នុងការអានការអូស (ពិនិត្យច្បាប់)៖ $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'តាមរយៈការជាវអ្នកនិពន្ធនេះ អ្នកទទួលបានសិទ្ធិចូលមើលវគ្គផ្តាច់មុខ មាតិកានៅពីក្រោយឆាក និងសិទ្ធិសហគមន៍អ្នកនិពន្ធ។';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.ក្នុងប៉ុន្មានម៉ោងមុន។';
  }

  @override
  String get comez => 'ថ្មីថ្មោង';

  @override
  String get introduceTuCorreoPara =>
      'សូមណែនាំ tu correo para recibir un enlace de restablecimiento ។';

  @override
  String get dileGoreBildirim => 'ការជូនដំណឹងតាមភាសា';

  @override
  String get topluAlimdaBolumUcreti => 'ថ្លៃសេវាផ្នែកសម្រាប់ការទិញច្រើន។';

  @override
  String get fotograf => 'រូបថត';

  @override
  String get donusumOrani => 'អត្រាបំប្លែង';

  @override
  String get kategoriSecin => 'ជ្រើសរើសប្រភេទ';

  @override
  String get netGelirYazaraKalan => 'ប្រាក់ចំណូលសុទ្ធ (នៅសល់សម្រាប់អ្នកនិពន្ធ)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'នៅក្នុងជំពូកដែលមានការរៀបរាប់ជាសំឡេង អ្នកលេងអូឌីយ៉ូកម្រិតខ្ពស់នឹងបើក។ វាផ្តល់នូវលក្ខណៈពិសេសដូចជាការតាមដានអត្ថបទរចនាប័ទ្មខារ៉ាអូខេ ភាពស្មើគ្នា ការកំណត់ចំណាំ ការគ្រប់គ្រងល្បឿន កម្មវិធីកំណត់ម៉ោងគេង និងការទាញយក។';

  @override
  String get geceOkumalari => 'ការអានពេលយប់';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'ផ្លាកសញ្ញាផ្តាច់មុខបង្ហាញនៅលើកម្រងព័ត៌មាន និងមតិរបស់អ្នក។';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'រឿងនេះគឺឥតគិតថ្លៃ។ ផ្លាស់ប្តូរជម្រើសតម្លៃនៅក្នុងការកំណត់ ដើម្បីចាប់ផ្តើមរកប្រាក់កាក់។';

  @override
  String get kullaniciDuzeltildi => '] អ្នក​ប្រើ​បាន​កែ​តម្រូវ។';

  @override
  String get buradaHerSeyGorundugunden =>
      'អ្វីគ្រប់យ៉ាងនៅទីនេះគឺខុសពីវាមើលទៅ ...';

  @override
  String get genelBakis => 'ទិដ្ឋភាពទូទៅ';

  @override
  String countKisi(int count) {
    return '$count មនុស្ស';
  }

  @override
  String hataE1(Object e) {
    return 'កំហុស៖ $e';
  }

  @override
  String get secenekB => 'ជម្រើស ខ';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:បាននិយាយថា|គាត់បានសួរ|ស្រែក|ខ្សឹបប្រាប់|បាននិយាយថា)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] កាក់ CODEX';

  @override
  String get codexCoinsAreThe =>
      'កាក់ Codex គឺជារូបិយប័ណ្ណនិម្មិតនៅក្នុងកម្មវិធី។ អ្នកអាចរកប្រាក់បានដោយ៖\\n\\n• ការចូលប្រចាំថ្ងៃ\\n• ការអានរឿង\\n• ចាកចេញ\\n• ផ្លាកសញ្ញានៃការរកប្រាក់ចំណូល\\n• ចំណាត់ថ្នាក់ខ្ពស់នៅលើតារាងពិន្ទុ\\n\\nអ្នកក៏អាចទិញកាក់ពីហាង Coin តាមរយៈ Google Play ផងដែរ។';

  @override
  String get yonetDuzenle => 'គ្រប់គ្រង និងកែសម្រួល';

  @override
  String get sonSoruSeninHikyen =>
      'សំណួរចុងក្រោយ៖ តើរឿងរបស់អ្នកគួរបញ្ចប់ដោយរបៀបណា?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'អ្នកអាចចាប់ផ្តើមអានដោយចុចប៊ូតុង។ អ្នកអាចផ្លាស់ប្តូរទំហំអត្ថបទ ពុម្ពអក្សរ គម្លាតបន្ទាត់ និងការអានប្រធានបទ (ពន្លឺ ងងឹត ស៊ីភីយ៉ា ក្រដាស) នៅលើអេក្រង់អាន។';

  @override
  String get tamamlandi1 => 'បានបញ្ចប់';

  @override
  String get takipciler => 'អ្នកដើរតាម';

  @override
  String get dugum => 'ថ្នាំង';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'ចូលរួមជាមួយពួកយើងដើម្បីសរសេររឿងផ្ទាល់ខ្លួនរបស់អ្នក ពិភាក្សាជាមួយសហគមន៍ និងអ្វីៗជាច្រើនទៀត។';

  @override
  String get premiumEserinizBulunmuyor => 'អ្នកមិនមានការងារពិសេសទេ។';

  @override
  String get huzun => '#ទុក្ខ';

  @override
  String get buyukSavaslarVeZaferler => 'ការប្រយុទ្ធដ៏អស្ចារ្យនិងជ័យជំនះ';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> ត្រឡប់ CompleteProfileScreen';

  @override
  String get takipEt => 'តាមដាន';

  @override
  String get noPremiumStoriesYet => 'មិនទាន់មានរឿងពិសេសនៅឡើយទេ';

  @override
  String get turkceTr => 'ទួរគី (TR)';

  @override
  String get islemler => 'ប្រតិបត្តិការ';

  @override
  String get dengeliOkuma => 'ការអានដែលមានតុល្យភាព';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor => 'ស្រមោលអតីតកាលដើរតាមយើង...';

  @override
  String get ortKalmaSuresi => 'មធ្យម រយៈពេលស្នាក់នៅ';

  @override
  String get kufur1 => 'ស្បថ ១';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'ផ្នែក៖ $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'ជួយអ្នកនិពន្ធនេះបង្កើតរឿងល្អៗ និងបង្កើតពិភពលោកថ្មីដោយគាំទ្រគាត់! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'ភ្ជាប់​រឿង​របស់​អ្នក​ទៅ​នឹង​រឿង​ដែល​បាន​បោះពុម្ព​ផ្សាយ​របស់​អ្នក។';

  @override
  String get aktifKullanicilarGorecek => 'សកម្ម (អ្នកប្រើប្រាស់នឹងឃើញ)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders អាននៅក្នុងផ្នែកនេះ។';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - ស្វែងយល់ - Codex';
  }

  @override
  String get butonunaTiklayin => 'ចុចប៊ូតុង។';

  @override
  String get sanaAnlatmamGerekenBuyuk => '🤫មានអាថកំបាំងធំមួយចង់ប្រាប់...';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.reader បច្ចុប្បន្នមានមនុស្សកំពុងអានរឿងនេះជាមួយអ្នក';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - ការពិភាក្សា - Codex';
  }

  @override
  String get channelNameOnProfile => 'ឈ្មោះឆានែលនៅលើប្រវត្តិរូប';

  @override
  String initialMessageHatasiE(Object e) {
    return 'កំហុសសារដំបូង៖ $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ម៉ោងអានសកម្មប្រចាំថ្ងៃ';

  @override
  String get profilimCodex => 'ប្រវត្តិរូបរបស់ខ្ញុំ - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'ដោយចុច អ្នកអាចមើលឃើញរឿងទាំងអស់ដែលអ្នកបានអាន វគ្គចុងក្រោយដែលអ្នកបានចាកចេញ និងពេលវេលាអានរបស់អ្នក។';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> ត្រឡប់ MainScreen!';

  @override
  String get bunuOkuyanlarSunuDa => 'អ្នក​ដែល​អាន​នេះ​ក៏​អាន​នេះ​ដែរ។';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'គ្រប់គ្រងការប្រកាសដែលបង្ហាញនៅពេលអ្នកប្រើបើកកម្មវិធី ឬគេហទំព័រ រយៈពេល និងអត្រាមើល/ចុចនៅទីនេះ។';

  @override
  String get banaGercektenGuveniyorMusun => 'តើអ្នកពិតជាទុកចិត្តខ្ញុំទេ?';

  @override
  String get yazaski => 'ស្នេហារដូវក្តៅ';

  @override
  String get kagit1 => 'ក្រដាស';

  @override
  String get chaptersWithAudioNarration =>
      'ជំពូក​ដែល​មាន​ការ​រៀបរាប់​ជា​អូឌីយ៉ូ​បើក​កម្មវិធី​ចាក់​អូឌីយ៉ូ​លំដាប់​ខ្ពស់​ដែល​មាន​ការ​តាមដាន​អត្ថបទ​រចនាប័ទ្ម​ខារ៉ាអូខេ ការ​ស្មើ ការ​ចំណាំ ការ​គ្រប់គ្រង​ល្បឿន កម្មវិធី​កំណត់​ម៉ោង​គេង និង​ជម្រើស​ការ​ទាញ​យក។';

  @override
  String get isimsizEser => 'ការងារគ្មានចំណងជើង';

  @override
  String get henuzHikayeBulunamadi => 'រកមិនឃើញរឿងនៅឡើយទេ';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - រុករក - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'សំឡេងដែលអ្នកឮនៅពេលអ្នកបិទភ្នែក តាមពិតគឺជាសំឡេងស្រែកដ៏ស្ងប់ស្ងាត់ពីអតីតកាល។';

  @override
  String get kullaniciYok => 'គ្មានអ្នកប្រើប្រាស់!';

  @override
  String get str1824Yas => '18 - 24 ឆ្នាំ។';

  @override
  String get yorumOrani => 'អត្រាមតិ';

  @override
  String get isimsizKitap => 'សៀវភៅគ្មានចំណងជើង';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'តន្ត្រីបានចាប់ផ្តើមជាមួយ just_audio។';

  @override
  String get terkNoktasi => '🔴 ចំណុចបោះបង់';

  @override
  String get italya => 'ប្រទេសអ៊ីតាលី';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~ $calculatedPricePerChapterWithDiscount កាក់';
  }

  @override
  String get sistemYapilandirma => 'ប្រព័ន្ធ & ការកំណត់រចនាសម្ព័ន្ធ';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.in នាទីមុននេះ។';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'តើអ្នកធ្វើអ្វីនៅពេលទំនេររបស់អ្នក?';

  @override
  String get ara => 'ស្វែងរក...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.in ម៉ោងមុន';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned កាក់';
  }

  @override
  String get acilisPopupDuyurulari => 'ការបើកការប្រកាសលេចឡើង';

  @override
  String get zorBirKararVermek =>
      'អ្នកត្រូវតែធ្វើការសម្រេចចិត្តដ៏លំបាកមួយ។ ធ្វើអ្វីក៏ដោយ?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] ចូលចិត្តអ្វីដែលអ្នកបានចែករំលែក។';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'ឱ្យគាត់បើកទ្វារសម្ងាត់នៅក្នុងប្រាសាទ';

  @override
  String get sistemMesaji => 'សារប្រព័ន្ធ';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'ភាសាគោលដៅ';

  @override
  String get ozet => 'សង្ខេប';

  @override
  String get satislar => 'ការលក់';

  @override
  String get odemeler => 'ការទូទាត់';

  @override
  String get magaza => 'ហាង';

  @override
  String get belirtmekIstemiyorum => 'ចូលចិត្តមិននិយាយ';

  @override
  String get sohbetEt => 'ជជែក';

  @override
  String get begeni => 'ចូលចិត្ត';

  @override
  String get yeniYanit => 'ការឆ្លើយតបថ្មី។';

  @override
  String get konumIzniReddedildi => 'ការអនុញ្ញាតទីតាំងត្រូវបានបដិសេធ';

  @override
  String get harikaBirHikayeYaz => 'សរសេររឿងអស្ចារ្យ!';

  @override
  String get paylas => 'ចែករំលែក';

  @override
  String get yolunSonuBelirsiz => 'ទីបញ្ចប់នៃផ្លូវគឺមិនប្រាកដប្រជា...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'ប្រាក់ចំណូល ការទិញ និងទំនួលខុសត្រូវ';

  @override
  String get codexWrapped1 => 'Codex រុំ';

  @override
  String get memberAddedSuccessfully => 'បានបន្ថែមសមាជិកដោយជោគជ័យ!';

  @override
  String get addMember => 'បន្ថែមសមាជិក';

  @override
  String get searchByUsername => 'ស្វែងរកតាមឈ្មោះអ្នកប្រើប្រាស់...';

  @override
  String get shareChannel => 'ចែករំលែកឆានែល';

  @override
  String get addMembers1 => 'បន្ថែមសមាជិក';

  @override
  String get editChannel1 => 'កែសម្រួលឆានែល';

  @override
  String get deleteChannel => 'លុបឆានែល';

  @override
  String get thisActionCannotBeUndone => 'សកម្មភាពនេះមិនអាចត្រឡប់វិញបានទេ។';

  @override
  String get deleteChannel1 => 'លុបឆានែល?';

  @override
  String get leaveChannel => 'ចាកចេញពីឆានែល';

  @override
  String get youWillNoLongerReceiveMessages => 'អ្នកនឹងលែងទទួលបានសារទៀតហើយ';

  @override
  String get leaveChannel1 => 'ចាកចេញពីឆានែល?';

  @override
  String get inviteOthersToJoin => 'អញ្ជើញអ្នកផ្សេងទៀតឱ្យចូលរួម';

  @override
  String get channelId => 'លេខសម្គាល់ប៉ុស្តិ៍';

  @override
  String get channelIdCopiedToClipboard =>
      'លេខសម្គាល់ឆានែលត្រូវបានចម្លងទៅក្ដារតម្បៀតខ្ទាស់';

  @override
  String get channelOwner => 'ម្ចាស់ឆានែល';

  @override
  String get roomManagement => 'ការគ្រប់គ្រងបន្ទប់';

  @override
  String get changePassword1 => 'ផ្លាស់ប្តូរពាក្យសម្ងាត់';

  @override
  String get detayPaneli => 'បន្ទះលម្អិត';

  @override
  String get dilLanguage => 'ភាសា';

  @override
  String get hedefDil1 => 'Hedef Dil៖';

  @override
  String get sistemiOnar => 'ប្រព័ន្ធជួសជុល';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'សរសេរប្រយោគដ៏ទាក់ទាញ ឬសម្រង់ដើម្បីទាក់ទាញអ្នកអាន។';

  @override
  String get kisaBirAltNotVeyaBaglam => 'អ្នកអាចបន្ថែមចំណងជើងរងខ្លី ឬបរិបទ។';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'បង្ហោះរូបថតផ្ទៃខាងក្រោយផ្ទាល់ខ្លួន ឬប្ដូរពណ៌ជម្រាលតាមបំណង។';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'ដាក់ឈ្មោះរឿងរបស់អ្នកឱ្យមានភាពទាក់ទាញ';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'ខ្ញុំជាម្ចាស់កម្មសិទ្ធិនៃរឿងនេះ។';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'រឿងនេះមានខ្លឹមសារសម្រាប់មនុស្សពេញវ័យ។';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'រឿងដែលបានអាន និងពិភាក្សាភាគច្រើនដោយសហគមន៍';

  @override
  String get enCokOkunan10Hikaye => 'កំពូលរឿងទាំង 10 ដែលអានច្រើនជាងគេ';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'វេទមន្ត ការផ្សងព្រេង សាលារៀន និងសកលលោកដ៏អស្ចារ្យ';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'ត្បូង​ដែល​លាក់​ដោយ​ការ​វាយតម្លៃ​ខ្ពស់​កំពុង​រង់ចាំ​ការ​រក​ឃើញ';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'គ្រប់គ្រងសុវត្ថិភាពគណនីរបស់អ្នក និងចំណូលចិត្តអ្នកប្រើប្រាស់។';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'រកប្រាក់បានពីស្នាដៃរបស់អ្នក ដំឡើងឋានៈអ្នកនិពន្ធរបស់អ្នក និងចូលរួមព្រឹត្តិការណ៍នានា។';

  @override
  String get toplulukEtkinlikler => 'សហគមន៍ និងព្រឹត្តិការណ៍';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'ច្បាប់នៃវេទិកា លក្ខខណ្ឌនៃការប្រើប្រាស់ និងគោលការណ៍ឯកជនភាព។';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'ចូលប្រើការគ្រប់គ្រងប្រព័ន្ធ ការសម្របសម្រួល ហិរញ្ញវត្ថុ និងឧបករណ៍បង្ហាញ។';

  @override
  String get kutuphane => 'បណ្ណាល័យ';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'បង្កើតប្រលោមលោក ឬរឿងប្រឌិត';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'ឆានែលនេះគឺសម្រាប់ការជូនដំណឹងក្នុងកម្មវិធី។';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'ផ្ញើ​ការ​ជូន​ដំណឹង​រូប​អារម្មណ៍​ដោយ​ផ្អែក​លើ​ភាសា​ឧបករណ៍។';

  @override
  String get addPeopleToRoom => 'បន្ថែមមនុស្សទៅបន្ទប់';

  @override
  String get searchMembers1 => 'ស្វែងរកសមាជិក';

  @override
  String get noAccessibleMembersFound => 'រកមិនឃើញសមាជិកដែលអាចចូលប្រើបានទេ។';

  @override
  String get roomName => 'ឈ្មោះបន្ទប់';

  @override
  String get categoryName => 'ឈ្មោះប្រភេទ';

  @override
  String get voiceRoomFree => 'បន្ទប់សំឡេង (ឥតគិតថ្លៃ)';

  @override
  String get imageUrlOptional => 'URL រូបភាព (ជាជម្រើស)';

  @override
  String get perdePitch => 'ទីលាន';

  @override
  String get syncStats => 'សមកាលកម្មស្ថិតិ';

  @override
  String get shareToChannel => 'ចែករំលែកទៅឆានែល';

  @override
  String commentCountYorum(int count) {
    return '$count មតិយោបល់';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories រឿង • $stories អ្នកតាមដាន';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — បង្កើត​ជាមួយ Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price កាក់/ខែ';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes នាទី';
  }

  @override
  String wordCountKelime(int count) {
    return '$count ពាក្យ';
  }

  @override
  String durumStatus(String status) {
    return 'ស្ថានភាព៖ $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'ទំហំឡូហ្គោ៖ ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'កាលបរិច្ឆេទ៖ $date';
  }

  @override
  String get etiketYazipEnterBasin => 'វាយបញ្ចូលស្លាកហើយចុច Enter';

  @override
  String get karakterAdiYazipEnterBasin => 'វាយ​ឈ្មោះ​តួអក្សរ​ហើយ​ចុច Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'ស៊េរីផ្តាច់មុខដែលអ្នកអាចអានបានតែនៅលើ Codex ប៉ុណ្ណោះ។';

  @override
  String codexWrappedYear(String year) {
    return 'Codex រុំ $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex រុំ $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'សញ្ញាសម្គាល់ $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'ខ្ញុំ $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ ជួសជុលប្រព័ន្ធ៖ $result';
  }

  @override
  String get varsayilan => 'លំនាំដើម';

  @override
  String get ornBolum4tenDiyalog =>
      'ឧ. ការសន្ទនាដែលមិនអាចបំភ្លេចបានពីជំពូកទី ៤...';

  @override
  String get profilFotografiSubtitle =>
      'រូបតំណាងរាងជារង្វង់ដែលនឹងបង្ហាញនៅក្នុងរឿង និងមតិរបស់អ្នក។';

  @override
  String get kapakFotografiSubtitle =>
      'រូបភាពធំទូលាយ ដើម្បីបង្ហាញនៅផ្នែកខាងលើនៃកម្រងព័ត៌មានរបស់អ្នក។ បានណែនាំ៖ 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName បានផ្តល់អំណោយដល់អ្នកជំពូក \"$senderName\"!';
  }

  @override
  String get birOkur => 'អ្នកអាន';

  @override
  String get codysStudyo => 'ស្ទូឌីយោរបស់ខូឌី';

  @override
  String get yeniCodysTeaserOlustur => 'បង្កើត Teaser ថ្មីរបស់ Cody';

  @override
  String get codysYayinla => 'បោះផ្សាយ Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'បោះផ្សាយ Cody\'s Teaser នៅលើ Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. ការភ្ជាប់សាច់រឿង (ជាជម្រើស)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'ភ្ជាប់ឈុតខ្លីៗរបស់ Cody របស់អ្នកទៅនឹងរឿងដែលបានបោះពុម្ពផ្សាយរបស់អ្នក។';

  @override
  String get alintiTeaserMetni => '2. សម្រង់ & អត្ថបទ Teaser';

  @override
  String get yazarNotuAciklama =>
      '3. កំណត់ចំណាំ/ការពិពណ៌នារបស់អ្នកនិពន្ធ (ជាជម្រើស)';

  @override
  String get gorselDegradeTasarimi => '4. ការរចនារូបភាព និងជម្រាល';

  @override
  String get bagimsizCodys => 'កូឌីឯករាជ្យ';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'អ្នកមិនមានរឿងដែលបានបោះពុម្ពទេ។ អ្នកក៏អាចបោះផ្សាយ Cody\'s ដោយឯករាជ្យផងដែរ។';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'អ្នកត្រូវតែចូលដើម្បីចែករំលែក Cody\'s ។';

  @override
  String get codysBasariylaYayinlandi => 'កូឌី ចេញផ្សាយដោយជោគជ័យ! 🎉';

  @override
  String get codysOlusturCodex => 'បង្កើត Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'តើអ្នកប្រាកដថាចង់លុបថ្នាំង \"$title\" មែនទេ?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" ត្រូវបានលុប។';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'អានរឿងអន្តរកម្មដ៏អស្ចារ្យនេះនៅលើកម្មវិធី Codex៖ $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'សរសេរការពិពណ៌នាខ្លីៗ ដើម្បីទាក់ទាញអ្នកអាន។ នេះជាអត្ថបទបង្ហាញសម្រាប់រឿងរបស់អ្នក ...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'ពាក្យសម្ងាត់មិនអាចបង្កើតបានទេ៖ $error';
  }

  @override
  String get buradanBaslaUst => '1. ចាប់ផ្តើមនៅទីនេះ';

  @override
  String get hikayeSonuUst => 'រឿង ចប់';

  @override
  String get kararNoktasiUst => 'ចំណុចសម្រេចចិត្ត';

  @override
  String get son => 'ចប់';

  @override
  String get eksik => 'បាត់';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'ប្រភេទ *';

  @override
  String get dilZorunlu => 'ភាសា *';

  @override
  String get hedefKitle => 'ទស្សនិកជនគោលដៅ';

  @override
  String get kapakResmiUst => 'រូបភាពគម្រប';

  @override
  String get orijinal => 'ដើម';

  @override
  String get isimsizHikaye => 'រឿងគ្មានចំណងជើង';

  @override
  String get azOnce => 'ឥឡូវនេះ';

  @override
  String get begen => 'ចូលចិត្ត';

  @override
  String get yorum => 'មតិយោបល់';

  @override
  String get hediye => 'អំណោយ';

  @override
  String get geri => 'ត្រឡប់មកវិញ';

  @override
  String get yetiskin => 'ចាស់ទុំ';

  @override
  String get karakterler => 'តួអក្សរ';

  @override
  String get evet => 'បាទ';

  @override
  String get hayir => 'ទេ';

  @override
  String get genel => 'ទូទៅ';

  @override
  String get detaylar => 'ព័ត៌មានលម្អិត';

  @override
  String get ayarlar => 'ការកំណត់';

  @override
  String get yeniHikayeOlustur => 'បង្កើតរឿងថ្មី។';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'កំណត់ព័ត៌មានមូលដ្ឋាននៃរឿងរបស់អ្នក។';

  @override
  String get anonim => 'អនាមិក';

  @override
  String get bolumlerUpper => 'ជំពូក';

  @override
  String get yazarUpper => 'អ្នកនិពន្ធ';

  @override
  String get yorumlarUpper => 'មតិយោបល់';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'អន្តរកម្ម';

  @override
  String get goruntulenmeStat => 'ទិដ្ឋភាព';

  @override
  String get begeniStat => 'ចូលចិត្ត';

  @override
  String get yorumStat => 'មតិយោបល់';

  @override
  String get kelimeStat => 'ពាក្យ';

  @override
  String get okumaStat => 'អានម៉ោង';

  @override
  String get yayinTarihiLabel => 'កាលបរិច្ឆេទចេញផ្សាយ';

  @override
  String get durumLabel => 'ស្ថានភាព';

  @override
  String get dilLabel => 'ភាសា';

  @override
  String get telifLabel => 'រក្សាសិទ្ធិ';

  @override
  String get hedefKitleLabel => 'ទស្សនិកជនគោលដៅ';

  @override
  String get kelimeSuffix => 'ពាក្យ';

  @override
  String get dakikaSuffix => 'នាទី';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'ជំពូក $number';
  }

  @override
  String get badgeOriginal => 'ដើម';

  @override
  String get readsCountSuffix => 'អាន';

  @override
  String get likesCountSuffix => 'ចូលចិត្ត';

  @override
  String get collectionNightReadsTitle => 'ការអានពេលយប់';

  @override
  String get collectionNightReadsSubtitle =>
      'រឿងអាថ៍កំបាំង និងរន្ធត់មុនពេលចូលគេង';

  @override
  String get collectionEpicWorldsTitle => 'Epic Worlds';

  @override
  String get collectionEpicWorldsSubtitle =>
      'នគរវេទមន្ត នាគ និងដំណើររឿងព្រេងនិទាន';

  @override
  String get collectionHeartbeatTitle => 'ចង្វាក់បេះដូង';

  @override
  String get collectionHeartbeatSubtitle =>
      'មនោសញ្ចេតនា​ដ៏​ងប់ងល់ ការ​ជួប​គ្នា​ដែល​មិន​អាច​បំភ្លេច​បាន និង​មនោសញ្ចេតនា​ខ្លាំង';

  @override
  String get tagTrailers => '🎬 ឈុតខ្លីៗ';

  @override
  String get tagAudio => '🎙️ អូឌីយ៉ូ';

  @override
  String get tagNewDiscoveries => '✨ ការរកឃើញថ្មី។';

  @override
  String get startCodysFeed => 'ចាប់ផ្តើមចំណីរបស់ Cody';

  @override
  String get firstChapter => 'ជំពូកទី 1';

  @override
  String get untitledBook => 'សៀវភៅគ្មានចំណងជើង';

  @override
  String get tagGlobal => 'សកល';

  @override
  String get enYeni => 'ថ្មីបំផុត';

  @override
  String get sonuc => 'លទ្ធផល';

  @override
  String get aboutUs => 'អំពីពួកយើង';

  @override
  String get rules => 'ច្បាប់សហគមន៍';

  @override
  String get contact => 'ទំនាក់ទំនង និងជំនួយ';

  @override
  String get legalNotice => 'សេចក្តីជូនដំណឹងផ្លូវច្បាប់';

  @override
  String get aboutUsTitle => 'អំពី Codex';

  @override
  String get aboutUsContent =>
      'សូមស្វាគមន៍មកកាន់ CODEX - អនាគតនៃការនិទានរឿងឌីជីថល\n\n1. តើយើងជានរណា\nCodex គឺជាកម្មវិធីអានរឿងអន្តរកម្មជំនាន់ក្រោយ និងការសរសេរប្រកបដោយភាពច្នៃប្រឌិត ដែលត្រូវបានរចនាឡើងសម្រាប់អ្នកអាន និងអ្នកនិពន្ធទូទាំងពិភពលោក។ យើងរួមបញ្ចូលគ្នានូវការរចនាដែលមើលឃើញយ៉ាងស៊ីជម្រៅ យន្តការនៃជម្រើសនិទានកថាផ្អែកលើសាខា ការពិភាក្សាសហគមន៍ និងការរកប្រាក់ពីអ្នកបង្កើតទៅក្នុងបទពិសោធន៍ឆ្លងកាត់វេទិកាគ្មានថ្នេរដែលមាននៅលើបណ្តាញ iOS និង Android ។\n\n2. បទពិសោធន៍អានអន្តរកម្ម\n- ជម្រើសអ្នកអាន៖ បង្កើតសាច់រឿងនៅចំណុចប្រសព្វសំខាន់ៗ និងស្វែងរកការបញ្ចប់ជំនួស។\n- Cody Short Quotes៖ ស្វែងយល់ពីដំណើររឿងដ៏គួរឱ្យចាប់អារម្មណ៍ សម្រង់ និងឈុតខ្លីៗដែលបង្កើតដោយកាតពណ៌ជម្រាលផ្ទាល់ខ្លួន។\n- អូឌីយ៉ូ & និទានរឿង៖ ស្តាប់រឿងជាមួយអូឌីយ៉ូ narration សម្បូរបែប និងការចាក់បទភ្លេងដ៏អស្ចារ្យ។\n- ការពិភាក្សាបន្តផ្ទាល់ & មតិយោបល់ក្នុងបន្ទាត់៖ ភ្ជាប់ជាមួយមិត្តអ្នកអានខាងក្នុងកថាខណ្ឌជំពូក។\n\n3. សម្រាប់អ្នកនិពន្ធ និងអ្នកបង្កើត\n- ការរកប្រាក់ពីអ្នកបង្កើត៖ រកប្រាក់ចំណូលពីរឿងរបស់អ្នកតាមរយៈការចាក់សោជំពូកពិសេស ការផ្តល់ជំនួយដល់អ្នកអាន និងការជាវអ្នកនិពន្ធផ្តាច់មុខ។\n- Creator Studio៖ ពង្រាងរឿង គ្រប់គ្រងសន្លឹកតួអក្សរ កំណត់ថ្នាំងសាខា តាមដានការវិភាគ និងកំណត់តម្លៃដោះសោជំពូកតាមបំណង។\n- ផ្លាកសញ្ញាអ្នកនិពន្ធដែលបានផ្ទៀងផ្ទាត់៖ បង្កើតកេរ្តិ៍ឈ្មោះ ទទួលបានភាពអាចរកបាននៅលើផ្ទាំងប៉ាណូដែលកំពុងពេញនិយម និងដកប្រាក់ចំណូលដោយផ្ទាល់ទៅកាន់គណនីធនាគាររបស់អ្នក។\n\n4. លទ្ធភាពប្រើប្រាស់ជាសកល\nCodex ត្រូវបានធ្វើមូលដ្ឋានីយកម្មទៅជា 60 ភាសាសកលជាមួយនឹងការបកប្រែភ្លាមៗ និងការរចនាគេហទំព័រដែលឆ្លើយតប ផ្តល់សិទ្ធិអំណាចដល់អ្នកនិទានរឿង និងអ្នកអាននៅគ្រប់ទ្វីបទាំងអស់។\n\nបេសកកម្ម៖ ផ្តល់សិទ្ធិអំណាចដល់គ្រប់សំឡេងក្នុងការប្រាប់រឿងរបស់ពួកគេ និងផ្តល់ឱ្យអ្នកអាននូវពិភពដ៏អស្ចារ្យគ្មានព្រំដែន។';

  @override
  String get communityRulesTitle => 'គោលការណ៍ណែនាំសហគមន៍ និងច្បាប់ខ្លឹមសារ';

  @override
  String get communityRulesContent =>
      'គោលការណ៍ណែនាំ និងគោលការណ៍សហគមន៍ CODEX\nអាប់ដេតចុងក្រោយ៖ 2026\n\n1. ការគោរព និងសុវត្ថិភាព\nCodex គឺជាសហគមន៍ស្វាគមន៍សម្រាប់ការបញ្ចេញមតិប្រកបដោយការច្នៃប្រឌិត។ យើងរក្សាភាពអត់ធ្មត់សូន្យសម្រាប់៖\n- ការបៀតបៀន ការសម្លុត ការគំរាមកំហែង ឬពាក្យសំដីស្អប់ខ្ពើមសំដៅលើពូជសាសន៍ ជាតិសាសន៍ សាសនា ពិការភាព យេនឌ័រ ឬនិន្នាការផ្លូវភេទ។\n- Doxxing ចែករំលែកព័ត៌មានផ្ទាល់ខ្លួនឯកជន ឬក្លែងបន្លំបុគ្គល ឬអ្នកបង្កើតផ្សេងទៀត។\n\n2. កម្មសិទ្ធិបញ្ញា និងការងារដើម\n- អ្នករក្សាបាន 100% នៃកម្មសិទ្ធិបញ្ញារបស់អ្នកសម្រាប់រឿងដើមដែលបានបោះពុម្ពនៅលើ Codex ។\n- ការលួចចម្លង ការបកប្រែដោយគ្មានការអនុញ្ញាតច្បាស់លាស់ ឬការបង្ហោះស្នាដៃដែលត្រូវបានរក្សាសិទ្ធិត្រូវបានហាមឃាត់យ៉ាងតឹងរ៉ឹង។\n- ការរំលោភលើការរក្សាសិទ្ធិម្តងទៀតនាំឱ្យមានការផ្អាកគណនីអចិន្ត្រៃយ៍ និងការដកខ្លឹមសារចេញ។\n\n3. មាតិកាចាស់ទុំ & អារម្មណ៍\n- រឿងដែលមានប្រធានបទចាស់ទុំ (អំពើហិង្សា មនោសញ្ចេតនាច្បាស់លាស់ ភាពរំភើបចិត្តផ្លូវចិត្ត) ត្រូវតែដាក់ស្លាកឱ្យបានត្រឹមត្រូវជាមួយស្លាកសញ្ញាចាស់ទុំ 18+ នៅពេលបោះពុម្ពផ្សាយ។\n- ខ្លឹមសារមិនច្បាស់លាស់ ឬខ្លឹមសារដែលពាក់ព័ន្ធនឹងការបង្កគ្រោះថ្នាក់ដល់អនីតិជននឹងត្រូវបានលុបជាអចិន្ត្រៃយ៍ភ្លាមៗ។\n\n4. ការប្រើប្រាស់ដោយយុត្តិធម៌ និងការអនុវត្តសហគមន៍\n- កុំផ្ញើសារឥតបានការផ្នែកមតិយោបល់ ក្រុមប្រឹក្សាពិភាក្សា ឬបញ្ជីអានដែលមានតំណភ្ជាប់ផ្សព្វផ្សាយ ឬខ្លឹមសារមិនពាក់ព័ន្ធ។\n- ការរៀបចំនៃការអានម៉ែត្រ ការជំរុញការបោះឆ្នោតសិប្បនិម្មិត ឬគណនីបិតត្រូវបានហាមឃាត់យ៉ាងតឹងរ៉ឹង។';

  @override
  String get contactUsTitle => 'ទំនាក់ទំនង និងមជ្ឈមណ្ឌលជំនួយ';

  @override
  String get contactUsContent =>
      'ត្រូវការជំនួយ ឬមានសំណួរ? យើងនៅទីនេះសម្រាប់អ្នក\n\n1. អ៊ីមែលជំនួយផ្លូវការ\nសម្រាប់ជំនួយបច្ចេកទេស ការសាកសួរគណនី សំណួរការទូទាត់/កាបូប ឬមតិកែលម្អទូទៅ៖\n- អ៊ីមែល៖ hello@codexstories.com\n- ពេលវេលាឆ្លើយតបធម្មតា៖ ក្នុងរយៈពេល ២៤-៤៨ ម៉ោងធ្វើការ។\n\n2. ការគាំទ្រអ្នកនិពន្ធ និងផ្ទៀងផ្ទាត់\nប្រសិនបើអ្នកជាអ្នកនិពន្ធដែលដាក់ពាក្យស្នើសុំស្ថានភាពផ្លាកសញ្ញាដែលបានផ្ទៀងផ្ទាត់ ភាពជាដៃគូចំណូលពីការជាវ ឬការសាកសួរអំពីកិច្ចសន្យា៖\n- បុព្វបទបន្ទាត់ប្រធានបទ៖ [ជំនួយអ្នកនិពន្ធ] ឬ [សំណើផ្ទៀងផ្ទាត់]\n- ផ្ញើទៅ៖ hello@codexstories.com\n\n3. ការរក្សាសិទ្ធិ និង DMCA ការជូនដំណឹងដែលបានយក\nប្រសិនបើអ្នកជឿថាខ្លឹមសារនៅលើ Codex រំលោភលើការរក្សាសិទ្ធិរបស់អ្នក សូមផ្តល់៖\n- ការកំណត់អត្តសញ្ញាណការងាររក្សាសិទ្ធិ។\n- URL/តំណភ្ជាប់នៃសម្ភារៈដែលបំពាន។\n- ភស្តុតាងនៃភាពជាម្ចាស់ និងព័ត៌មានទំនាក់ទំនង។\n- ផ្ញើទៅកាន់៖ hello@codexstories.com ជាមួយនឹងប្រធានបទ [DMCA Notice]។\n\n4. សង្គម និងសហគមន៍\nតាមដានបណ្តាញផ្លូវការរបស់យើងសម្រាប់ការធ្វើបច្ចុប្បន្នភាពវេទិកា ការប្រកួតប្រជែងការសរសេរ និងបញ្ហាប្រឈមក្នុងការអាន។';

  @override
  String get legalDisclosureFullContent =>
      'ព័ត៌មានផ្លូវច្បាប់ គោលការណ៍រកប្រាក់ និងការមិនទទួលខុសត្រូវ\nអាប់ដេតចុងក្រោយ៖ 2026\n\n1. សេដ្ឋកិច្ចកាក់ឌីជីថល\n- កាក់ដែលបានទិញនៅក្នុង Codex គឺជាទំនិញក្នុងកម្មវិធីនិម្មិតដែលត្រូវបានប្រើប្រាស់ទាំងស្រុងដើម្បីដោះសោជំពូកបុព្វលាភ អ្នកនិពន្ធព័ត៌មានជំនួយ និងចូលប្រើខ្លឹមសារផ្តាច់មុខ។\n- កាក់និម្មិតមិនមានសមមូលសាច់ប្រាក់ទេ ហើយមិនអាចដកវិញ ឬផ្ទេរនៅខាងក្រៅវេទិកាបានទេ។\n\n2. ប្រាក់ចំណូលរបស់អ្នកនិពន្ធ & ការដកប្រាក់\n- អ្នកនិពន្ធដែលបានផ្ទៀងផ្ទាត់ដែលរកបានកាក់តាមរយៈជំពូកជាប់សោ សំបុត្ររបស់អ្នកជាវ និងព័ត៌មានជំនួយអាចស្នើសុំការសងប្រាក់តាម fiat តាមរយៈ Writer Wallet ។\n- សំណើទូទាត់គឺស្ថិតនៅក្រោមកម្រិតនៃការដកប្រាក់អប្បបរមា ការផ្ទៀងផ្ទាត់ដំណើរការស្តង់ដារ និងបទប្បញ្ញត្តិពន្ធក្នុងតំបន់។\n\n3. ថ្លៃសេវាវេទិកា & តម្លៃប្រតិបត្តិការ\n- Codex រក្សានូវថ្លៃសេវាស្តង់ដារសម្រាប់គ្របដណ្តប់លើហេដ្ឋារចនាសម្ព័ន្ធម៉ាស៊ីនមេ ការផ្ទុកទិន្នន័យលើពពក គណៈកម្មការដំណើរការទូទាត់ និងការថែរក្សាមុខងារជាបន្តបន្ទាប់។\n\n4. ការបដិសេធនៃការទទួលខុសត្រូវ\n- រាល់រឿងរ៉ាវ មតិយោបល់ និងការពិភាក្សាដែលបង្កើតដោយអ្នកប្រើប្រាស់ទាំងអស់តំណាងឱ្យទស្សនៈរបស់អ្នកនិពន្ធរៀងៗខ្លួន។\n- Codex មិនធានាថាសេវាកម្មនេះនឹងមិនមានការរំខាន ឬគ្មានកំហុសទេ ប៉ុន្តែខិតខំដើម្បីភាពជឿជាក់អតិបរមា និងភាពត្រឹមត្រូវនៃទិន្នន័យ។';

  @override
  String get webGuestBannerText => 'សូមចូលដើម្បីអានរឿង និងជំពូកនៅលើ Codex។';

  @override
  String get storyPricingSettings => 'ការកំណត់តម្លៃរឿង';

  @override
  String get manageStory => 'គ្រប់គ្រង';

  @override
  String get notificationsSeoDesc => 'មជ្ឈមណ្ឌលជូនដំណឹង និងមតិកែលម្អ Codex ។';

  @override
  String get notificationsSubtitle =>
      'សកម្មភាពលើរឿងរបស់អ្នក ការអានអន្តរកម្ម និងការប្រកាសសហគមន៍';

  @override
  String get markAllReadSuccess =>
      'ការជូនដំណឹងទាំងអស់ត្រូវបានសម្គាល់ថាបានអានហើយ។';

  @override
  String get supportAndFeedback => 'ការគាំទ្រ & មតិកែលម្អ';

  @override
  String get noNotificationsYet => 'មិនមានការជូនដំណឹងនៅឡើយទេ។';

  @override
  String get contactCodexTeam => 'ទាក់ទងក្រុម Codex';

  @override
  String get contactCodexTeamDesc =>
      'ចែករំលែកមតិរបស់អ្នក គំនិតលក្ខណៈពិសេស ឬបញ្ហាបច្ចេកទេសជាមួយយើង។';

  @override
  String get feedbackSentSuccess =>
      'មតិកែលម្អរបស់អ្នកត្រូវបានផ្ញើដោយជោគជ័យ។ សូមអរគុណ!';

  @override
  String get loginToViewNotifications => 'ចូលដើម្បីមើលការជូនដំណឹងរបស់អ្នក។';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard៖ អ្នកនិពន្ធលំដាប់កំពូល ការងារដែលកំពុងពេញនិយម និងអ្នកអានសកម្មបំផុត។';

  @override
  String get leaderboardSubtitle =>
      'អ្នកនិពន្ធលំដាប់កំពូល ស្នាដៃដែលកំពុងពេញនិយម និងអ្នកអានសកម្មបំផុតនៅលើ Codex';

  @override
  String get metricReads => 'អាន';

  @override
  String get liste => 'បញ្ជី';

  @override
  String get alinti => 'សម្រង់';

  @override
  String get kategorilerVeKanallar => 'ប្រភេទ និងប៉ុស្តិ៍';

  @override
  String get tartismaBaslatAciklama =>
      'ចែករំលែកគំនិតរបស់អ្នកជាមួយសហគមន៍ សួរសំណួរ ឬពិភាក្សាទ្រឹស្តី។';

  @override
  String get reklamKoduHtmlScript =>
      'កូដផ្សាយពាណិជ្ជកម្ម (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'ដើម្បី​ផ្សព្វផ្សាយ​យ៉ាង​ឆាប់​រហ័ស';

  @override
  String get gundemdekiKonular => 'ប្រធានបទពេញនិយម';

  @override
  String get ilkTartismayiSenBaslat =>
      'មិនទាន់មានប្រធានបទណាមួយត្រូវបានបើកនៅទីនេះនៅឡើយទេ។ ជាអ្នកដំបូងដែលចាប់ផ្តើមការពិភាក្សា!';

  @override
  String get etiketEkleHint => 'បន្ថែមស្លាក (ឧ. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'ខ្លឹមសារនៃការពិភាក្សា';

  @override
  String get hikayeBagla => 'ភ្ជាប់រឿង';

  @override
  String get reklamKoduHint =>
      'បិទភ្ជាប់ <script>...</script> ឬ <ins class=\'adsbygoogle\'>...</ins> របស់អ្នកនៅទីនេះ';

  @override
  String get inceleDetay => 'រុករក';

  @override
  String get sohbetlerdeAra => 'ស្វែងរកនៅក្នុងការជជែក...';

  @override
  String get bannerBaslik => 'ចំណងជើងបដា';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'បើកដំណើរការកន្លែងផ្សាយពាណិជ្ជកម្មដើម និងស្គ្រីបនៅទូទាំងគេហទំព័រ។';

  @override
  String get saatOnce => 'ម៉ោងមុន។';

  @override
  String get lutfenBirBaslikGirin => 'សូមបញ្ចូលចំណងជើង';

  @override
  String get sponsorlu => 'ឧបត្ថម្ភ';

  @override
  String get sponsorluIcerik => 'មាតិកាឧបត្ថម្ភ';

  @override
  String get gorsel => 'រូបភាព';

  @override
  String get kanallardaAra => 'ស្វែងរកក្នុងឆានែល...';

  @override
  String get sen => 'អ្នក';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'ការពិភាក្សាត្រូវបានផ្សព្វផ្សាយដោយជោគជ័យ!';

  @override
  String get oku => 'អាន';

  @override
  String get tartismaIcerikHint =>
      'តើ​អ្នក​មាន​គំនិត​យ៉ាង​ណា? សរសេរព័ត៌មានលម្អិតនៅទីនេះ...';

  @override
  String get hikayeSec => 'ជ្រើសរើសរឿងមួយ។';

  @override
  String get tartismaBasligiHint =>
      'សរសេរចំណងជើងគួរឱ្យទាក់ទាញ សង្ខេបប្រធានបទសំខាន់ ...';

  @override
  String get sponsorluIcerikAciklama =>
      'ការណែនាំដែលបានរៀបចំ និងការប្រកាសរបស់អ្នកបោះពុម្ពផ្សាយសម្រាប់សហគមន៍របស់យើង។';

  @override
  String get baglantiPanoyaKopyalandi => 'តំណត្រូវបានចម្លងទៅក្ដារតម្បៀតខ្ទាស់!';

  @override
  String get haftaninYazarlari => 'អ្នកនិពន្ធប្រចាំសប្តាហ៍';

  @override
  String get egik => 'ទ្រេត';

  @override
  String get birHataOlustu => 'កំហុសមួយបានកើតឡើង';

  @override
  String get teoriVeInceleme => 'ទ្រឹស្តី & ពិនិត្យឡើងវិញ';

  @override
  String get yenile => 'ធ្វើឱ្យស្រស់';

  @override
  String get gorselEkle => 'បន្ថែមរូបភាព';

  @override
  String get ayarlarBasariylaKaydedildi => 'ការកំណត់ត្រូវបានរក្សាទុកដោយជោគជ័យ!';

  @override
  String get lutfenBirIcerikGirin => 'សូមបញ្ចូលខ្លឹមសារពិភាក្សា';

  @override
  String get yazarlarYukleniyor => 'កំពុង​ផ្ទុក​អ្នក​និពន្ធ...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'ការ​កំណត់​បដា​ផ្សព្វផ្សាយ​អ្នក​ឧបត្ថម្ភ​ផ្ទាល់​ខ្លួន​';

  @override
  String get sonucBulunamadi => 'រកមិនឃើញលទ្ធផលទេ។';

  @override
  String get ornekBannerAciklama =>
      'ឧ.៖ ស្វែងយល់ពីស៊េរី Fantasy ថ្មីរបស់យើងឥឡូវនេះ!';

  @override
  String get yeniBirTartismaBaslat => 'ចាប់ផ្តើមការពិភាក្សាថ្មី។';

  @override
  String get iptal => 'បោះបង់';

  @override
  String get dakikaOnce => 'នាទីមុន។';

  @override
  String get mesajlar => 'សារ';

  @override
  String get toplulukKurallariKisa =>
      'ប្រើ​ភាសា​ដែល​គួរ​ឲ្យ​គោរព ព្រមាន​អំពី​អ្នក​បំភ្លៃ និង​គោរព​ការ​រក្សាសិទ្ធិ។';

  @override
  String get ornekBannerBaslik => 'ឧ.៖ សៀវភៅពិសេសប្រចាំសប្តាហ៍';

  @override
  String get birKanalSecin => 'ជ្រើសរើសឆានែលមួយ។';

  @override
  String get reklamAyarlariniKaydet => 'រក្សាទុកការកំណត់ការផ្សាយពាណិជ្ជកម្ម';

  @override
  String get bannerHedefBaglanti => 'តំណភ្ជាប់គោលដៅបដា (URL)';

  @override
  String get kanallar => 'ឆានែល';

  @override
  String get reklamlariEtkinlestir => 'បើកការផ្សាយពាណិជ្ជកម្ម';

  @override
  String get tartismaBasligi => 'ចំណងជើងការពិភាក្សា';

  @override
  String get kalin => 'ដិត';

  @override
  String get hikayeAraHint => 'ស្វែងរកចំណងជើងរឿង ឬអ្នកនិពន្ធ...';

  @override
  String get bagliHikaye => 'រឿងដែលភ្ជាប់មកជាមួយ';

  @override
  String get yeniBirSohbetBaslatin =>
      'ស្វែងរក ឬប្រើប៊ូតុងសារថ្មី ដើម្បីចាប់ផ្តើមជជែកជាមួយអ្នកអាន ឬអ្នកសរសេរ។';

  @override
  String get tartismayiYayinla => 'ផ្សព្វផ្សាយការពិភាក្សា';

  @override
  String get profil => 'ប្រវត្តិរូប';

  @override
  String get yazarlikTavsiyesi => 'ការសរសេរដំបូន្មាន';

  @override
  String get kod => 'កូដ';

  @override
  String get reklamYonetimi => 'ការគ្រប់គ្រងការផ្សាយពាណិជ្ជកម្ម';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'ចែករំលែកគំនិត ទ្រឹស្តី ឬសំណួររបស់អ្នកជាមួយសហគមន៍...';

  @override
  String get reklamYonetimiAciklama =>
      'កំណត់រចនាសម្ព័ន្ធកន្លែងផ្សាយពាណិជ្ជកម្ម និងឧបត្ថម្ភនៅទូទាំងគេហទំព័រ។';

  @override
  String get toplulukKurallari => 'គោលការណ៍ណែនាំសហគមន៍';

  @override
  String get hikayeHakkinda => 'អំពីរឿង';

  @override
  String get bannerAciklama => 'ការពិពណ៌នាបដា';

  @override
  String get bannerGorselUrl => 'URL រូបភាពបដា';

  @override
  String get direktMesajlar => 'សារផ្ទាល់';

  @override
  String get kesfet => 'រុករក';

  @override
  String get birSohbetSecin => 'ជ្រើសរើសការជជែក';

  @override
  String get pulseSixtyLanguagesLiterature => 'អក្សរសិល្ប៍ជា ៦០ ភាសា';

  @override
  String get pulseAudioStoriesAndNarration => 'រឿងជាសំឡេង និងការនិទាន';

  @override
  String get pulseInteractiveAndCoAuthored => 'អន្តរកម្ម និងអ្នកនិពន្ធច្រើនរូប';

  @override
  String get pulseWriterAndReaderClubs => 'ក្លឹបអ្នកនិពន្ធ និងអ្នកអាន';

  @override
  String get appleSignInAdminTitle => 'ចូលដោយប្រើ Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'បង្ហាញ ឬលាក់ជម្រើស ចូលដោយប្រើ Apple សម្រាប់អ្នកប្រើប្រាស់គេហទំព័រ និងទូរស័ព្ទ។';

  @override
  String get secureAuthNote =>
      'ការចូលប្រើប្រាស់ដែលមានសុវត្ថិភាព និងបានអ៊ិនគ្រីប • ភាពឯកជនរបស់អ្នកត្រូវបានការពារ';

  @override
  String get kitapKulubu => 'ក្លឹបសៀវភៅ';

  @override
  String get yazarlikTavsiyeleri => 'ដំបូន្មានសរសេរ';

  @override
  String get karakterAnalizi => 'ការវិភាគតួអង្គ';

  @override
  String get evrenTasarimi => 'ការកសាងពិភពលោក';

  @override
  String get sesliHikayeler => 'រឿងជាសំឡេង';

  @override
  String get codexUyesi => 'សមាជិក Codex';

  @override
  String get tartisma => 'ការពិភាក្សា';

  @override
  String get tumAkis => 'ព័ត៌មានទាំងអស់';

  @override
  String get populerVeTrend => 'ពេញនិយម & កំពុងពេញនិយម';

  @override
  String get benimBasliklarim => 'ប្រធានបទរបស់ខ្ញុំ';

  @override
  String get okur => 'អ្នកអាន';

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
  String get communityNewsHeadline => 'ចង្វាក់សហគមន៍';

  @override
  String get communityLiveBadge => 'ផ្សាយផ្ទាល់';

  @override
  String communityUserJoined(String name) {
    return '$name បានចូលរួមជាមួយ Codex! សូមស្វាគមន៍! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name បានបោះពុម្ពសៀវភៅដំបូងរបស់ខ្លួន៖ «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name បានចែករំលែករឿងថ្មី៖ «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» កំពុងពេញនិយមឥឡូវនេះ! 🔥';
  }

  @override
  String get communityJustNow => 'ទើបតែឥឡូវនេះ';

  @override
  String get communityViewAction => 'មើល';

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
  String get exploreSubtitle => 'ស្វែងរករឿង រកចក្រវាល និងអ្នកនិពន្ធ';

  @override
  String get popularGenres => 'ប្រភេទពេញនិយម';

  @override
  String get genresCountSuffix => 'ប្រភេទ';

  @override
  String get curatedBadge => 'បានជ្រើសរើស';

  @override
  String get topTenBadge => 'កំពូលទាំង ១០';

  @override
  String get trendingRankBadge => 'កំពុងពេញនិយម';

  @override
  String get storyCountUnit => 'ស្នាដៃ';

  @override
  String get codexOriginalBadge => 'CODEX ដើម';

  @override
  String get newReleases => 'ការចេញផ្សាយថ្មី';

  @override
  String get popularAuthors => 'អ្នកនិពន្ធពេញនិយម';

  @override
  String get anonymousUser => 'អនាមិក';

  @override
  String get newBadge => 'ថ្មី';

  @override
  String get chapterDecisionPoll => 'ការស្ទង់មតិការសម្រេចចិត្តចុងជំពូក';

  @override
  String get pollClosed => 'បានបិទ';

  @override
  String pollSubtitleDesc(int count) {
    return 'អ្នកនិពន្ធអាចកំណត់ជំពូកបន្ទាប់តាមការបោះឆ្នោតច្រើនជាងគេ • $count សំឡេង';
  }

  @override
  String pollVoteCount(int count) {
    return '$count សំឡេង';
  }

  @override
  String get endOfChapterPollTitle =>
      'ការស្ទង់មតិការសម្រេចចិត្ត / ការទស្សន៍ទាយចុងជំពូក';

  @override
  String get addEndOfChapterPoll => 'បន្ថែមការស្ទង់មតិនៅចុងជំពូក';

  @override
  String get endOfChapterPollDesc =>
      'អ្នកអានអាចបោះឆ្នោតលើជម្រើសរឿងនៅចុងបញ្ចប់នៃជំពូក។';

  @override
  String get updateChapterAndPollDesc =>
      'ធ្វើបច្ចុប្បន្នភាពការផ្លាស់ប្តូរ និងការកំណត់ស្ទង់មតិ។';

  @override
  String get pollBadge => 'ការស្ទង់មតិ';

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
