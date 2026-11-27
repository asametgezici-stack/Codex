// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get appName => 'კოდექსი';

  @override
  String get codyTitle => 'კოდის';

  @override
  String get codySubtitle => 'იპოვეთ ახალი ისტორიები გადაფურცლით';

  @override
  String get publish => 'გამოაქვეყნეთ';

  @override
  String get selectStoryOptional => '1. აირჩიეთ ამბავი (სურვილისამებრ)';

  @override
  String get noStoryNeeded => 'თქვენ არ გჭირდებათ თქვენი პოსტის მიბმა ამბავი.';

  @override
  String get independentPost => 'დამოუკიდებელი პოსტი';

  @override
  String get selectColor => 'აირჩიეთ ფერი';

  @override
  String get sendMessage => 'გაგზავნა როგორც შეტყობინება';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nმე აღმოვაჩინე ეს შესანიშნავი Cody Codex-ის აპლიკაციაში! ✨\nჩამოტვირთეთ ახლა: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'შექმენით Cody';

  @override
  String get livePreview => 'LIVE გადახედვა';

  @override
  String get quoteHint => 'დაწერე აქ გასაოცარი ციტატა...';

  @override
  String get gradientPresets => 'გრადიენტის წინასწარ დაყენება';

  @override
  String get codySuccess => 'Cody წარმატებით დაემატა! 🎉';

  @override
  String get codyEmpty => 'Codys ჯერ არ არის.';

  @override
  String get saved => 'შენახულია';

  @override
  String get savedTeasersSubtitle => 'თქვენი შენახული პოსტები';

  @override
  String get noSavedTeasers => 'თქვენ ჯერ არ გაქვთ შენახული პოსტები.';

  @override
  String get readingList => 'საკითხავი სია';

  @override
  String get premiumMembership => 'პრემიუმ წევრობა';

  @override
  String get premiumBenefit => 'შეუზღუდავი კითხვა და წერა';

  @override
  String get readingHistory => 'ისტორიის კითხვა';

  @override
  String get coinStore => 'მონეტების მაღაზია';

  @override
  String get dayMode => 'დღის რეჟიმი';

  @override
  String get nightMode => 'ღამის რეჟიმი';

  @override
  String get helpSupport => 'დახმარება და მხარდაჭერა';

  @override
  String get shareApp => 'აპის გაზიარება';

  @override
  String get viewProfile => 'პროფილის ნახვა';

  @override
  String get shareAppText =>
      'Codex - მოთხრობების კითხვისა და წერის პლატფორმა\n\nაღმოაჩინეთ ათასობით ამბავი, დაწერეთ საკუთარი!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'აღმოაჩინეთ';

  @override
  String get noDiscoverContent => 'კონტენტი ჯერ არ არის აღმოსაჩენი.';

  @override
  String sharedTeaser(String title) {
    return 'გააზიარა კოდი: $title';
  }

  @override
  String sentTo(String name) {
    return 'გაიგზავნა $name';
  }

  @override
  String get sendToFriend => 'გაუგზავნე მეგობარს';

  @override
  String get searchFriend => 'მეგობრების ძებნა...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'გაუქმება';

  @override
  String get delete => 'წაშლა';

  @override
  String error(String errorMessage) {
    return 'შეცდომა: $errorMessage';
  }

  @override
  String get loading => 'იტვირთება...';

  @override
  String get trendingStories => 'ტრენდული ისტორიები 🔥';

  @override
  String get bestOfWeek => 'კვირის საუკეთესო';

  @override
  String get bestOfWeekDesc => 'ყველაზე წაკითხული ამ კვირაში';

  @override
  String get hiddenGems => 'დამალული ძვირფასი ქვები';

  @override
  String get hiddenGemsDesc => 'ელოდება აღმოჩენას';

  @override
  String get shortAndSweet => 'მოკლე და ტკბილი';

  @override
  String get shortAndSweetDesc =>
      'ისტორიები, რომლებიც შეგიძლიათ დაასრულოთ ერთ სხდომაზე';

  @override
  String get featuredCollections => 'გამორჩეული კოლექციები';

  @override
  String get freshAuthors => 'ახალი ავტორები 🌟';

  @override
  String get waitingToBeDiscovered => 'ელოდება აღმოჩენას 💎';

  @override
  String get whatsYourMood => 'როგორი განწყობა გაქვთ?';

  @override
  String get moodSad => 'სევდიანი';

  @override
  String get moodExciting => 'ამაღელვებელი';

  @override
  String get moodRomantic => 'რომანტიული';

  @override
  String get moodScary => 'საშინელი';

  @override
  String get moodRelaxing => 'დასასვენებლად';

  @override
  String get moodMysterious => 'იდუმალი';

  @override
  String get moodFunny => 'სასაცილო';

  @override
  String get processing => 'დამუშავება...';

  @override
  String get save => 'შენახვა';

  @override
  String get update => 'განახლება';

  @override
  String get add => 'დამატება';

  @override
  String get close => 'დახურვა';

  @override
  String get send => 'გაგზავნა';

  @override
  String get share => 'გააზიარეთ';

  @override
  String get message => 'შეტყობინება';

  @override
  String get linkCopied => 'ბმული კოპირებულია ბუფერში';

  @override
  String get edit => 'რედაქტირება';

  @override
  String get remove => 'ამოღება';

  @override
  String get unknown => 'უცნობი';

  @override
  String get status => 'სტატუსი';

  @override
  String get reject => 'უარყოფა';

  @override
  String get pay => 'გადაიხადე';

  @override
  String get price => 'ფასი';

  @override
  String get yes => 'დიახ';

  @override
  String get no => 'არა';

  @override
  String get all => 'ყველა';

  @override
  String loginFailed(String error) {
    return 'შესვლა ვერ მოხერხდა: $error';
  }

  @override
  String generalError(String message) {
    return 'ზოგადი შეცდომა: $message';
  }

  @override
  String get googleUser => 'Google მომხმარებელი';

  @override
  String get defaultBioReader => 'გამარჯობა, მე ახალი მკითხველი ვარ!';

  @override
  String get defaultBioWriter => 'გამარჯობა, მე ახალი მწერალი ვარ!';

  @override
  String get fillAllFields => 'გთხოვთ შეავსოთ ყველა ველი.';

  @override
  String get ageRestrictionError =>
      'თქვენ უნდა იყოთ მინიმუმ 13 წლის ამ აპლიკაციის გამოსაყენებლად.';

  @override
  String get unknownError => 'მოხდა შეცდომა, გთხოვთ სცადოთ ხელახლა.';

  @override
  String get login => 'შესვლა';

  @override
  String get signup => 'დარეგისტრირდით';

  @override
  String get email => 'ელფოსტა';

  @override
  String get invalidEmail => 'თქვენ შეიყვანეთ არასწორი ელფოსტის მისამართი.';

  @override
  String get username => 'მომხმარებლის სახელი';

  @override
  String get usernameHint => 'მაგ: წიგნის ჭია';

  @override
  String get usernameLengthError => 'მინიმუმ 4 სიმბოლო.';

  @override
  String get usernameSpaceError => 'არ შეიძლება შეიცავდეს სივრცეებს.';

  @override
  String get password => 'პაროლი';

  @override
  String get passwordLengthError => 'მინიმუმ 6 სიმბოლო.';

  @override
  String get gender => 'სქესი';

  @override
  String get female => 'ქალი';

  @override
  String get male => 'მამრობითი';

  @override
  String get preferNotToSay => 'ურჩევნია არ თქვა';

  @override
  String get birthDate => 'დაბადების თარიღი';

  @override
  String get select => 'აირჩიეთ';

  @override
  String get or => 'ან';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'არ გაქვთ ანგარიში? დარეგისტრირდით';

  @override
  String get haveAccountLogin => 'უკვე გაქვთ ანგარიში? შესვლა';

  @override
  String get oneLastStep => 'ერთი ბოლო ნაბიჯი! 🎉';

  @override
  String get completeInfoToContinue =>
      'შეავსეთ თქვენი ინფორმაცია გასაგრძელებლად.';

  @override
  String get chooseUsername => 'აირჩიეთ მომხმარებლის სახელი';

  @override
  String get completeRegistration => 'სრული რეგისტრაცია';

  @override
  String get loginNeededTitle => 'შესვლა აუცილებელია';

  @override
  String get loginNeededSubtitle =>
      'ამ მოქმედების შესასრულებლად უნდა შეხვიდეთ სისტემაში.';

  @override
  String get signInWithGoogle => 'შედით Google-ით';

  @override
  String get signInWithApple => 'შედით Apple-ით';

  @override
  String get otherLoginOptions => 'შესვლის სხვა პარამეტრები';

  @override
  String get writerPortal => 'WRITER PORTAL';

  @override
  String get continuingStories => 'მიმდინარე';

  @override
  String get completedStories => 'დასრულებული';

  @override
  String get saving => 'შენახვა...';

  @override
  String get storyPublished => 'ამბავი გამოქვეყნდა!';

  @override
  String get draftCreated => 'პროექტი შეიქმნა!';

  @override
  String get writeNewStory => 'დაწერე ახალი ამბავი';

  @override
  String get noCompletedStories => 'ჯერ არ გაქვთ დასრულებული მოთხრობები.';

  @override
  String get noStoriesYet => 'ჯერ არ გაქვთ ისტორიები.';

  @override
  String get untitled => 'უსათაურო';

  @override
  String get draft => 'დრაფტი';

  @override
  String get createNewStory => 'შექმენით ახალი ამბავი';

  @override
  String get create => 'შექმნა';

  @override
  String get selectCover => 'აირჩიეთ საფარი';

  @override
  String get storyTitleLabel => 'მოთხრობის სათაური';

  @override
  String get categoriesLabel => 'კატეგორიები (აირჩიეთ მხოლოდ 1)';

  @override
  String get selectCategory => 'აირჩიეთ კატეგორია';

  @override
  String get selectCategorySingle => 'აირჩიეთ კატეგორია (მხოლოდ 1)';

  @override
  String get heroes => 'გმირები';

  @override
  String get addCharacterName => 'სიმბოლოს სახელის დამატება';

  @override
  String get targetAudience => 'სამიზნე აუდიტორია';

  @override
  String get adultLabel => 'ზრდასრული (18+)';

  @override
  String get descriptionIntro => 'აღწერა / შესავალი';

  @override
  String get writeIntroWithAI => 'დაწერეთ შესავალი AI-ით';

  @override
  String get summaryHint =>
      'დაწერეთ შესავალი ან რეზიუმე, რომელიც აინტერესებს მკითხველს...';

  @override
  String get addTagHint => 'ტეგის დამატება (დააჭირე Enter)';

  @override
  String get copyrights => 'საავტორო უფლებები';

  @override
  String get copyrightType => 'საავტორო უფლებების ტიპი';

  @override
  String get allRightsReserved => 'ყველა უფლება დაცულია';

  @override
  String get allRightsReservedDesc =>
      'ავტორი ფლობს ყველა უფლებას ამ ნაწარმოებზე. მისი არცერთი ნაწილის რეპროდუცირება დაუშვებელია ნებართვის გარეშე.';

  @override
  String get publicDomain => 'საჯარო დომენი';

  @override
  String get publicDomainDesc =>
      'ეს ნამუშევარი თავისუფალია საავტორო უფლებების შეზღუდვისგან. ნებისმიერს შეუძლია მისი გამოყენება, შეცვლა და გავრცელება.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (მიკუთვნება)';

  @override
  String get creativeCommonsAttributionDesc =>
      'სხვებს შეუძლიათ ამ ნაწარმოების გაზიარება და ადაპტირება მანამ, სანამ ისინი შესაბამის კრედიტს ანიჭებენ ავტორს.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (არაკომერციული)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'სხვებს შეუძლიათ ამ ნაწარმოების გაზიარება და ადაპტირება მხოლოდ არაკომერციული მიზნებისთვის, კრედიტით.';

  @override
  String get copyrightAccept =>
      'მე წავიკითხე საავტორო უფლებების წესები და ვეთანხმები, რომ ჩემი ისტორია ორიგინალია.';

  @override
  String get aiRequirementWarning =>
      'გთხოვთ, შეიყვანოთ სათაური, კატეგორია და მინიმუმ ერთი სიმბოლო AI-სთვის.';

  @override
  String get aiGenerating => 'AI წერს სიუჟეტის შესავალს... 🤖';

  @override
  String get introCreated => 'შესავალი შეიქმნა! ✨';

  @override
  String get aiNoResponse => 'AI-მ ვერ უპასუხა.';

  @override
  String get draftManagement => 'პროექტის მენეჯმენტი';

  @override
  String get published => 'გამოქვეყნებულია';

  @override
  String get completed => 'დასრულებული';

  @override
  String get storyCompletedMsg =>
      'ამბავი მოინიშნება როგორც დასრულებული.\nეს აჩვენებს, რომ ამბავი დასრულებულია და ახალი თავები არ მოვა.\n\nამბავი გადავა \"დასრულებულია\" ჩანართზე.';

  @override
  String get storyContinuingMsg =>
      'ამბავი მოინიშნება როგორც მიმდინარე და გადატანილი იქნება ჩანართზე „მიმდინარე“.';

  @override
  String get completeStoryQuestion => 'სრული ამბავი?';

  @override
  String get continueStoryQuestion => 'განაგრძო ამბავი?';

  @override
  String get storyCompletedSuccess => 'ამბავი დასრულდა! 🎉';

  @override
  String get storyReactivated => 'ამბავი ხელახლა გააქტიურდა.';

  @override
  String get editStoryDetails => 'მოთხრობის დეტალების რედაქტირება';

  @override
  String get isStoryPaidQuestion => 'გადაიხდება ეს ამბავი?';

  @override
  String get publishing => 'გამოქვეყნება...';

  @override
  String get storyPublishedSuccess => 'ამბავი გამოქვეყნდა!';

  @override
  String get chapterUpdated => 'თავი განახლებულია!';

  @override
  String get chapterAdded => 'თავი დამატებულია';

  @override
  String get wordCountBonus => '🌟 1000+ სიტყვა! მიღებული ქულები.';

  @override
  String get chapterDeleted => 'თავი წაშლილია.';

  @override
  String get deleteStoryQuestion => 'წაშალოთ ამბავი?';

  @override
  String get deleteStoryWarning =>
      'ამ მოქმედების გაუქმება შეუძლებელია.\n\n- ამბავი წაიშლება მონაცემთა ბაზიდან.\n- ყველა თავი წაიშლება.\n- წაიშლება მკითხველთა ბიბლიოთეკებიდან.\n\nდარწმუნებული ხარ?';

  @override
  String get yesDelete => 'დიახ, წაშლა';

  @override
  String get generalStats => 'ზოგადი სტატისტიკა';

  @override
  String get totalWords => 'სულ სიტყვები';

  @override
  String get totalComments => 'სულ კომენტარები';

  @override
  String get totalLikes => 'სულ მოწონებები';

  @override
  String get readDuration => 'კითხვის ხანგრძლივობა';

  @override
  String get chapterInteractionAnalysis => 'თავის ურთიერთქმედების ანალიზი';

  @override
  String get mostRatedChapter => 'ყველაზე რეიტინგული თავი';

  @override
  String get mostCommentedChapter => 'ყველაზე კომენტირებული თავი';

  @override
  String get scopeAnalysis => 'არეალის ანალიზი';

  @override
  String get longestChapter => 'ყველაზე გრძელი თავი';

  @override
  String get shortestChapter => 'უმოკლესი თავი';

  @override
  String get noData => 'მონაცემები არ არის';

  @override
  String get noChaptersAdded => 'ჯერ არ არის დამატებული თავები.';

  @override
  String get scheduled => 'დაგეგმილი';

  @override
  String get publishToAddChapters =>
      'თავების დასამატებლად ჯერ გამოაქვეყნეთ ამბავი.';

  @override
  String get writeNewChapter => 'დაწერე ახალი თავი';

  @override
  String get untitledChapter => 'უსათაურო თავი';

  @override
  String get editorLoadError => 'რედაქტორის ჩატვირთვის შეცდომა';

  @override
  String get chapterUpper => 'თავი';

  @override
  String get aiWriterAssistant => '✨ AI მწერლის ასისტენტი';

  @override
  String get continueStory => 'განაგრძეთ ამბავი';

  @override
  String get aiContinueDesc => 'აანალიზებს წინა თავებს და აგრძელებს.';

  @override
  String get createDraftScene => 'შექმენით პროექტი / სცენა';

  @override
  String get aiDraftDesc => 'მიეცით თემა და პერსონაჟები, შექმენით სცენა.';

  @override
  String get fixGrammar => 'შეასწორეთ გრამატიკა და ნაკადი';

  @override
  String get aiFixDesc => 'ასწორებს მიმდინარე ტექსტს.';

  @override
  String get sceneCreator => 'სცენის შემქმნელი';

  @override
  String get sceneTopic => 'სცენის თემა / ღონისძიება';

  @override
  String get sceneTopicHint => 'მაგ: აჰმედი იპოვის ძველ ზარდახშას...';

  @override
  String get sceneCharacters => 'პერსონაჟები სცენაზე';

  @override
  String get sceneCharactersHint => 'მაგ: აჰმედი, აისი...';

  @override
  String get aiReadingHistory => 'გასული თავების კითხვა და გაგრძელება... 📖';

  @override
  String get storyContinued => 'ამბავი გაგრძელდა! ✨';

  @override
  String get turkish => 'თურქული';

  @override
  String get english => 'ინგლისური';

  @override
  String get russian => 'რუსული';

  @override
  String get german => 'გერმანული';

  @override
  String get french => 'ფრანგული';

  @override
  String get spanish => 'ესპანური';

  @override
  String get italian => 'იტალიური';

  @override
  String get aiThinking => 'AI ფიქრობს... 🤖';

  @override
  String get added => 'დამატებულია';

  @override
  String get aiResults => 'AI შედეგები';

  @override
  String get publishingOptions => 'გამოქვეყნების პარამეტრები';

  @override
  String get publishNow => 'გამოაქვეყნეთ ახლა';

  @override
  String get publishNowDesc => 'თავი მაშინვე ხილული ხდება.';

  @override
  String get schedulePublish => 'განრიგი გამოქვეყნება';

  @override
  String get schedulePublishDesc => 'გადაახვიეთ თარიღისა და დროის ასარჩევად.';

  @override
  String get selectDate => 'აირჩიეთ თარიღი';

  @override
  String get deleteChapter => 'წაშალე თავი';

  @override
  String get deleteChapterConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ ამ თავის წაშლა?';

  @override
  String get draftSaved => 'მონახაზი შენახულია.';

  @override
  String get editChapter => 'რედაქტირება თავი';

  @override
  String get newChapter => 'ახალი თავი';

  @override
  String get chapterTitleLabel => 'თავის სათაური';

  @override
  String wordCount(int count) {
    return '$count სიტყვები';
  }

  @override
  String get attention => 'ყურადღება!';

  @override
  String get seederWarning =>
      'ეს დაამატებს 50 მომხმარებელს და ასობით ისტორიას მონაცემთა ბაზაში. გაგრძელება?';

  @override
  String get seederSuccess => 'ტესტის მონაცემები წარმატებით შეიქმნა!';

  @override
  String get fixingData =>
      'მიმდინარეობს მონაცემების შესწორება... გთხოვთ დაელოდოთ.';

  @override
  String get dataFixed =>
      'მონაცემები წარმატებით დაფიქსირდა! ახლა შეგიძლიათ მოძებნოთ.';

  @override
  String get logoUpdated => 'ლოგო განახლებულია!';

  @override
  String get logoReset => 'გადაყენება ნაგულისხმევ ლოგოზე.';

  @override
  String get paymentSuccess => 'გადახდა წარმატებით დასრულდა.';

  @override
  String get requestRejected => 'მოთხოვნა უარყოფილია';

  @override
  String get userVerified =>
      'მომხმარებლის დადასტურებული! ცისფერი ტკიპა მოცემულია.';

  @override
  String get featuredLimitError =>
      'გამოფენისთვის შეგიძლიათ მხოლოდ 5 წიგნის დამატება.';

  @override
  String get addedToFeatured => 'წიგნი დამატებულია ვიტრინაში!';

  @override
  String get removedFromFeatured => 'წიგნი ამოღებულია ვიტრინიდან!';

  @override
  String get addNewPackage => 'ახალი პაკეტის დამატება';

  @override
  String get editPackage => 'პაკეტის რედაქტირება';

  @override
  String get coinAmountHint => 'COIN AMOUNT (მაგ: 100)';

  @override
  String get priceHint => 'ფასი (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'დადასტურების წაშლა';

  @override
  String get packageDeleteWarning => 'ეს პაკეტი წაიშლება მაღაზიიდან.';

  @override
  String get adminPanel => 'ადმინ პანელი';

  @override
  String get dashboard => 'დაფა';

  @override
  String get sales => 'გაყიდვები';

  @override
  String get payments => 'გადახდები';

  @override
  String get approvals => 'დამტკიცებები';

  @override
  String get store => 'მაღაზია';

  @override
  String get showcase => 'ვიტრინა';

  @override
  String get settings => 'პარამეტრები';

  @override
  String get generalStatus => 'ზოგადი სტატუსი';

  @override
  String get totalRevenue => 'მთლიანი შემოსავალი';

  @override
  String get totalExpense => 'ჯამური ხარჯი';

  @override
  String get netProfit => 'წმინდა მოგება';

  @override
  String get totalSales => 'სულ გაყიდვები';

  @override
  String get paidRequests => 'გადახდილი მოთხოვნები';

  @override
  String get databaseTools => 'მონაცემთა ბაზის ინსტრუმენტები';

  @override
  String get createTestData => 'ტესტის მონაცემების შექმნა (50 მომხმარებელი)';

  @override
  String get fixData =>
      'არსებული მონაცემების შესწორება (საკვანძო სიტყვების დამატება)';

  @override
  String get searchNameOrEmail => 'მოძებნეთ სახელი ან ელფოსტა';

  @override
  String get noRecordFound => 'ჩანაწერი ვერ მოიძებნა.';

  @override
  String get noRequests => 'არანაირი მიმართვა.';

  @override
  String get noPendingRequests => 'არ არის მომლოდინე აპელაციები.';

  @override
  String get noEmail => 'ელფოსტა არ არის';

  @override
  String get noPackagesAdd => 'პაკეტების გარეშე. დამატება (+)';

  @override
  String get codexCoin => 'CODEX მონეტა';

  @override
  String get searchBookTitle => 'წიგნის სათაურის ძიება...';

  @override
  String get bookNotFound => 'წიგნი ვერ მოიძებნა.';

  @override
  String showcaseNumber(int number) {
    return 'გამოფენის ნომერი: $number';
  }

  @override
  String get addToShowcase => 'დამატება ვიტრინაში';

  @override
  String get full5of5 => 'სრული (5/5)';

  @override
  String get appearanceLogo => 'გარეგნობა და ლოგო';

  @override
  String get currentLogo => 'მიმდინარე ლოგო';

  @override
  String get uploadLogo => 'ლოგოს ატვირთვა';

  @override
  String get resetToDefault => 'ნაგულისხმევად გადაყენება';

  @override
  String logoSize(int size) {
    return 'ლოგოს ზომა: ${size}px';
  }

  @override
  String get themeColors => 'თემის ფერები';

  @override
  String get primaryColor => 'პირველადი ფერი';

  @override
  String get backgroundColor => 'ფონის ფერი';

  @override
  String get pickColor => 'აირჩიეთ ფერი';

  @override
  String get editorsChoice => 'რედაქტორის არჩევანი';

  @override
  String get readNow => 'წაიკითხეთ ახლა';

  @override
  String get storiesOfTheDay => 'დღის ისტორიები 📅';

  @override
  String get completedStoriesSection => 'დასრულებული ისტორიები ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'განსაცვიფრებელი ისტორიები 😲';

  @override
  String get codexOriginals => 'კოდის ორიგინალები';

  @override
  String get popularTrend => 'პოპულარული და ტრენდული';

  @override
  String get browseCategories => 'კატეგორიების დათვალიერება';

  @override
  String get homeTab => 'მთავარი';

  @override
  String get exploreTab => 'გამოიკვლიეთ';

  @override
  String get writeTab => 'დაწერე';

  @override
  String get libraryTab => 'ბიბლიოთეკა';

  @override
  String get profileTab => 'პროფილი';

  @override
  String get codexAiEnabled => 'CODEX AI ჩართულია';

  @override
  String get aiRequirementTitle => '💡 სისტემური მოთხოვნები';

  @override
  String get aiRequirementBody =>
      'Codex AI არის მაღალი ხარისხის ინტელექტი, რომელიც საშუალებას იძლევა რეალურ დროში ურთიერთქმედება მოთხრობის პერსონაჟებთან. საუკეთესო გამოცდილებისთვის, ჩვენ გირჩევთ შემდეგ მახასიათებლებს:';

  @override
  String get aiWarningRisk =>
      '⚠️ გაფრთხილება: მოთხოვნილებების ქვემოთ მოყვანილ მოწყობილობებმა შეიძლება განიცადოს დაგვიანება ან მოულოდნელი ავარია.';

  @override
  String get aiMinRam =>
      '• მინიმუმ 4 GB ოპერატიული მეხსიერება (რეკომენდებულია 6 გბ+)';

  @override
  String get aiGpuRequired => '• GPU OpenCL მხარდაჭერით';

  @override
  String get startAiChat => 'დაიწყეთ AI ჩატი';

  @override
  String get writersOfWeek => 'კვირის მწერლები';

  @override
  String get mostActive => 'ყველაზე აქტიური';

  @override
  String get continueReading => 'განაგრძეთ კითხვა';

  @override
  String get whereYouLeftOff => 'სადაც თქვენ დატოვეთ';

  @override
  String get noStories => 'ჯერ არ არის ისტორიები.';

  @override
  String get writersFlow => 'მწერლების ნაკადი';

  @override
  String get storyDownloading => 'ამბის ჩამოტვირთვა...';

  @override
  String get downloadComplete => 'ჩამოტვირთვა დასრულდა!';

  @override
  String get deleteConfirmationTitle => 'წაშლა?';

  @override
  String get deleteConfirmationBody =>
      'ეს ამბავი წაიშლება თქვენი მოწყობილობიდან.';

  @override
  String get downloadsDeleted => 'ჩამოტვირთვები წაშლილია.';

  @override
  String get addedToLibrary => 'დამატებულია ბიბლიოთეკაში!';

  @override
  String get removedFromLibrary => 'წაშლილია ბიბლიოთეკიდან.';

  @override
  String get offlineWarning =>
      'ინტერნეტი არ არის და ამბავი არ არის გადმოწერილი.';

  @override
  String get offlineSelectChapter => 'ოფლაინ რეჟიმი: გთხოვთ, აირჩიოთ თავი.';

  @override
  String get noChapters => 'ჯერ არ არის თავები.';

  @override
  String get chapter => 'თავი';

  @override
  String get chapters => 'თავები';

  @override
  String get chapterNotDownloaded => 'ეს თავი არ არის გადმოწერილი!';

  @override
  String get lockedChapter => 'ჩაკეტილი თავი';

  @override
  String get lockedContentWarning =>
      'ეს არის Codex Original შინაარსი. წასაკითხად უნდა განბლოკოთ.';

  @override
  String get unlock => 'განბლოკვა';

  @override
  String get unlockCost => 'ღირებულება: 5 მონეტა';

  @override
  String get chapterUnlockedEnjoy => 'თავი განბლოკილია! ისიამოვნეთ.';

  @override
  String get insufficientCoins => 'არასაკმარისი მონეტები';

  @override
  String get insufficientCoinsBody =>
      'თქვენ არ გაქვთ საკმარისი ბალანსი. მაღაზიაში წასვლა?';

  @override
  String get goToStore => 'გადადით მაღაზიაში';

  @override
  String get tipSent => 'რჩევა გაიგზავნა!';

  @override
  String get supportAuthor => 'მხარდაჭერის ავტორი';

  @override
  String get supportAuthorBody =>
      'თუ მოგეწონათ ეს ამბავი, შეგიძლიათ გაგზავნოთ მონეტები ავტორის მხარდასაჭერად.';

  @override
  String get likes => 'მოსწონს';

  @override
  String get comments => 'კომენტარები';

  @override
  String get views => 'ხედები';

  @override
  String get readingTime => 'წაკითხვის წთ';

  @override
  String get offlineMode => 'ხაზგარეშე რეჟიმი';

  @override
  String get storyDownloadedOfflineMsg =>
      'ეს ამბავი გადმოწერილია. შეგიძლიათ დაიწყოთ კითხვა.';

  @override
  String get deleteOfflineData => 'ამბის წაშლა (ხაზგარეშე მონაცემები)';

  @override
  String get noInternetOrStoryNotFound => 'ინტერნეტი ან ამბავი ვერ მოიძებნა.';

  @override
  String get author => 'ავტორი';

  @override
  String get noSummary => 'არანაირი შეჯამება.';

  @override
  String get summary => 'რეზიუმე';

  @override
  String get characters => 'გმირები';

  @override
  String get adultWarning => 'ზრდასრული (18+)';

  @override
  String get general => 'გენერალი';

  @override
  String get copyrightUnknown => 'საავტორო უფლება უცნობია';

  @override
  String get startReading => 'დაიწყეთ კითხვა';

  @override
  String get youMayAlsoLike => 'თქვენ ასევე შეიძლება მოგეწონოთ';

  @override
  String get cost5Coins => 'ღირებულება: 5 მონეტა';

  @override
  String get chapterUnlockedMsg => 'თავი განბლოკილია! ისიამოვნეთ.';

  @override
  String get tipSentMsg => 'რჩევა გაიგზავნა!';

  @override
  String get downloadCompleteMsg => 'ჩამოტვირთვა დასრულდა!';

  @override
  String get insufficientBalance => 'არასაკმარისი ბალანსი';

  @override
  String get tipSentSuccess => 'რჩევა გაიგზავნა! 🎉';

  @override
  String get chapterLockedTitle => 'თავი ჩაკეტილია';

  @override
  String get chapterLockedDesc =>
      'თქვენ უნდა განბლოკოთ ეს Codex Original თავი წასაკითხად.';

  @override
  String get unlockWith5Coins => 'განბლოკეთ 5 მონეტით';

  @override
  String get addInlineComment => 'დაამატეთ Inline კომენტარი';

  @override
  String get commentedText => 'კომენტარის ტექსტი:';

  @override
  String get yourComment => 'თქვენი კომენტარი:';

  @override
  String get writeYourOpinion => 'დაწერეთ თქვენი აზრი...';

  @override
  String get saveComment => 'შეინახეთ კომენტარი';

  @override
  String get inlineCommentSaved => 'ინლაინ კომენტარი შენახულია!';

  @override
  String get chapterComments => 'თავის კომენტარები';

  @override
  String get inlineComments => 'Inline კომენტარები';

  @override
  String get beFirstToComment => 'იყავი პირველი ვინც დააკომენტარებს!';

  @override
  String get noInlineComments =>
      'ჯერ არ არის შემოსული კომენტარები. აირჩიეთ ტექსტი დასამატებლად!';

  @override
  String get writeChapterComment => 'დაწერეთ თქვენი კომენტარი...';

  @override
  String get commentSent => 'კომენტარი გაიგზავნა!';

  @override
  String get appearanceSettings => 'გარეგნობის პარამეტრები';

  @override
  String get theme => 'თემა';

  @override
  String get dayTheme => 'დღე';

  @override
  String get sepiaTheme => 'სეფია';

  @override
  String get nightTheme => 'ღამე';

  @override
  String get fontSize => 'შრიფტის ზომა';

  @override
  String get fontType => 'შრიფტის ტიპი';

  @override
  String get defaultFont => 'ნაგულისხმევი';

  @override
  String get serifFont => 'სერიფ';

  @override
  String get monospaceFont => 'მონოკოსმოსი';

  @override
  String get supportWriterTitle => 'მხარი დაუჭირე მწერალს 🎁';

  @override
  String get supportWriterDesc =>
      'გაგზავნეთ მონეტები, რომ მადლობა გადაუხადოთ ავტორს.';

  @override
  String get editProfile => 'პროფილის რედაქტირება';

  @override
  String get setProfilePic => 'პროფილის სურათის დაყენება';

  @override
  String get setCoverPic => 'საფარის სურათის დაყენება';

  @override
  String get usernameError =>
      'მომხმარებლის სახელი უნდა შედგებოდეს მინიმუმ 4 სიმბოლოსგან და ინტერვალის გარეშე.';

  @override
  String get basicInfo => 'ძირითადი ინფორმაცია';

  @override
  String get displayName => 'სახელის ჩვენება';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'ბიო';

  @override
  String get details => 'დეტალები';

  @override
  String get location => 'მდებარეობა';

  @override
  String get birthDateLabel => 'დაბადების თარიღი (DD-MM-YYYY)';

  @override
  String get writingStyle => 'წერის სტილი';

  @override
  String get website => 'ვებსაიტი';

  @override
  String get favGenre => 'საყვარელი ჟანრი';

  @override
  String get updateFullStory => 'განაახლეთ სრული ამბავი';

  @override
  String get updated => 'განახლებულია!';

  @override
  String get writerWallet => 'მწერლის საფულე 💰';

  @override
  String get pleaseLogin => 'გთხოვთ შეხვიდეთ.';

  @override
  String get walletNotFound => 'საფულის მონაცემები ვერ მოიძებნა.';

  @override
  String get activateWallet => 'საფულის გააქტიურება';

  @override
  String get totalEarnings => 'მთლიანი მოგება';

  @override
  String get earned => 'გამომუშავებული';

  @override
  String get commission => 'კომისია';

  @override
  String get net => 'ბადე';

  @override
  String get withdrawMoney => 'თანხის ამოღება';

  @override
  String get lastTransactions => 'ბოლო ტრანზაქციები';

  @override
  String get noTransactions => 'ჯერ არ არის გარიგებები.';

  @override
  String get boughtChapter => 'იყიდა თავი';

  @override
  String get withdrawalRequest => 'გატანის მოთხოვნა';

  @override
  String withdrawableAmount(double amount) {
    return 'გასატანი: $amount ₺';
  }

  @override
  String get fullName => 'სრული სახელი';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'თანხა (TL)';

  @override
  String get submitRequest => 'გაგზავნეთ მოთხოვნა';

  @override
  String get requestReceived => 'მიღებულია გატანის მოთხოვნა!';

  @override
  String get newFollower => 'ახალი მიმდევარი 🎉';

  @override
  String get startedFollowingYou => 'დაიწყო შენს გაყოლა!';

  @override
  String get unfollow => 'UNFOLLOW';

  @override
  String get follow => 'მიჰყევით';

  @override
  String get weeklyRank => 'კვირეული რანგი';

  @override
  String youAreRanked(int rank) {
    return 'თქვენ ხართ რეიტინგში #$rank';
  }

  @override
  String get readingStats => 'კითხვის სტატისტიკა';

  @override
  String get words => 'სიტყვები';

  @override
  String get books => 'წიგნები';

  @override
  String get points => 'ქულები';

  @override
  String get streak => 'სტრიკი';

  @override
  String get badgeCollection => 'BADGE კოლექცია';

  @override
  String get favGenres => 'საყვარელი ჟანრები';

  @override
  String get viewTable => 'მაგიდის ნახვა';

  @override
  String get stories => 'ისტორიები';

  @override
  String get boards => 'დაფები';

  @override
  String get achievements => 'მიღწევები';

  @override
  String get about => 'შესახებ';

  @override
  String get addNewPhoto => 'ახალი ფოტოს დამატება';

  @override
  String get uploading => 'მიმდინარეობს ატვირთვა...';

  @override
  String get boardEmpty => 'დაფა ცარიელი';

  @override
  String get sharePhoto => 'გააზიარე ფოტო';

  @override
  String get writeDescription => 'დაწერე აღწერა...';

  @override
  String get fastUploadStarted => 'დაიწყო სწრაფი ატვირთვა...';

  @override
  String get success => 'წარმატებები!';

  @override
  String get deletePhotoWarning => 'ეს ფოტო სამუდამოდ წაიშლება თქვენი დაფიდან.';

  @override
  String get photoDeleted => 'ფოტო წაშლილია.';

  @override
  String get wordHunter => 'სიტყვების მონადირე';

  @override
  String get chapterBeast => 'თავი მხეცი';

  @override
  String get masterWriter => 'ოსტატი მწერალი';

  @override
  String get wordWizard => 'სიტყვის ოსტატი';

  @override
  String get commentator => 'კომენტატორი';

  @override
  String get critic => 'კრიტიკოსი';

  @override
  String get phenomenon => 'ფენომენი';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'სტრიქის დამჭერი';

  @override
  String get librarian => 'ბიბლიოთეკარი';

  @override
  String noStoriesInCat(String category) {
    return 'არ არის მოთხრობები \'$category\'-ში.';
  }

  @override
  String get messages => 'შეტყობინებები';

  @override
  String get noMessagesYet => 'ჯერ არ არის შეტყობინებები.';

  @override
  String get searchUser => 'მომხმარებლის ძიება...';

  @override
  String get userNotFound => 'მომხმარებელი ვერ მოიძებნა';

  @override
  String get noChatHistory => 'არავითარი ისტორია. გამარჯობა! 👋';

  @override
  String get photoMessage => '📷 ფოტო';

  @override
  String get writeMessage => 'დაწერეთ შეტყობინება...';

  @override
  String get rooms => 'ოთახები';

  @override
  String get pinnedMessages => 'ჩამაგრებული შეტყობინებები';

  @override
  String slowModeHint(int count) {
    return 'აქტიური ნელი რეჟიმი (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'შეტყობინება $roomName-ში...';
  }

  @override
  String get searchMessagesHint => 'შეტყობინებებში ძიება...';

  @override
  String get channelType => 'არხის ტიპი';

  @override
  String get generalChannel => 'ზოგადი (ყველას შეუძლია გამოქვეყნება)';

  @override
  String get announcementChannel => 'განცხადების არხი';

  @override
  String get onlyAdminsCanPost =>
      'მხოლოდ ადმინისტრატორებს შეუძლიათ გამოქვეყნება.';

  @override
  String get channelName => 'არხის სახელი';

  @override
  String get readingBuddy => 'ბადის კითხვა';

  @override
  String get matchModeClosed => 'მატჩის რეჟიმი დახურულია';

  @override
  String get matchModeDesc =>
      'ჩართეთ მატჩების სისტემა, რათა შეხვდეთ ადამიანებს, რომლებიც კითხულობენ იმავე წიგნებს, როგორც თქვენ.\n\nთქვენი ფოტოები და ინტერესები იქნება თქვენი ბარათი.';

  @override
  String get startMatching => 'დაწყება Matching';

  @override
  String get whoAreYouLookingFor => 'ვის ეძებთ?';

  @override
  String get everyone => 'ყველას';

  @override
  String get matchFound => '🔥 მატჩი ნაპოვნია!';

  @override
  String matchedWith(String name) {
    return 'თქვენ დაემთხვა $name!';
  }

  @override
  String get startChattingDesc =>
      'შეგიძლიათ დაიწყოთ საუბარი შეტყობინებების ეკრანზე.';

  @override
  String get keepSwiping => 'გააგრძელეთ გადაფურცვლა';

  @override
  String get writeMessageBtn => 'დაწერეთ შეტყობინება';

  @override
  String get noOneLeft => 'მატჩები ჯერ არ არის დარჩენილი.';

  @override
  String noOneInCat(String category) {
    return '$category-ში არავინ მოიძებნა.';
  }

  @override
  String get resetHistoryRetry => 'ისტორიის გადატვირთვა და ხელახლა სცადეთ';

  @override
  String get sameBookReason => 'იგივე წიგნის კითხვა 📖';

  @override
  String get commonInterestsReason => 'საერთო ინტერესები 🎭';

  @override
  String get discoverNewReason => 'აღმოაჩინეთ ვინმე ახალი 👋';

  @override
  String get myLibrary => 'ჩემი ბიბლიოთეკა';

  @override
  String get downloads => 'ჩამოტვირთვები';

  @override
  String get libraryEmpty =>
      'ბიბლიოთეკა ცარიელია.\nდაამატეთ ისტორიები Explore-დან!';

  @override
  String get downloadsEmpty =>
      'ჩამოტვირთვები არ არის.\nშეგიძლიათ ჩამოტვირთოთ სიუჟეტის დეტალებიდან.';

  @override
  String get deletingAllNotifications =>
      'მიმდინარეობს ყველა შეტყობინების წაშლა...';

  @override
  String get noNotificationsToDelete => 'წასაშლელი შეტყობინებები არ არის.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count შეტყობინებები წაიშალა.';
  }

  @override
  String deleteError(String error) {
    return 'შეცდომა წაშლისას: $error';
  }

  @override
  String get notifications => 'შეტყობინებები';

  @override
  String get deleteAllConfirm => 'წაშალე ყველა';

  @override
  String get deleteAllWarning =>
      'ყველა შეტყობინება წაიშლება. დარწმუნებული ხარ?';

  @override
  String get profileInfoMissing =>
      'პროფილის ინფორმაცია აკლია. შეტყობინებების რეგისტრაციის შეცდომა.';

  @override
  String get noNotifications => 'ჯერ არ არის შეტყობინებები.';

  @override
  String get newChapterPrefix => 'ახალი თავი:';

  @override
  String get newInlineCommentTitle => 'ახალი ინლაინ კომენტარი 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name დატოვა კომენტარი თქვენს არჩევანზე.';
  }

  @override
  String get deleteAccountWarning =>
      'თუ შეხვალთ 30 დღის განმავლობაში, შეგიძლიათ თქვენი ანგარიშის აღდგენა.\n30 დღის შემდეგ, ყველა მონაცემი სამუდამოდ წაიშლება.';

  @override
  String get continueBtn => 'გააგრძელე';

  @override
  String get securityCheck => 'უსაფრთხოების შემოწმება';

  @override
  String get enterPasswordConfirm =>
      'გთხოვთ, შეიყვანოთ პაროლი დასადასტურებლად.';

  @override
  String get verificationRequest => 'გადამოწმების მოთხოვნა';

  @override
  String get verificationRequestDesc =>
      'ადასტურებთ თუ არა თქვენი ანგარიში ორიგინალური და შესამჩნევი?\n\nმოთხოვნა შეიქმნება ადმინისტრაციულ პანელში.';

  @override
  String get submitApplication => 'განაცხადის გაგზავნა';

  @override
  String get applicationSent => 'განაცხადი წარმატებით გაიგზავნა!';

  @override
  String get verifiedAccount => 'დადასტურებული ანგარიში';

  @override
  String get applicationUnderReview => 'აპლიკაცია განხილვის პროცესშია';

  @override
  String get requestVerification => 'მოითხოვეთ ვერიფიკაცია';

  @override
  String get account => 'ანგარიში';

  @override
  String get logout => 'გამოსვლა';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'ვებ გადახდა არ არის მხარდაჭერილი';

  @override
  String get useMobileForCoins =>
      'გთხოვთ, გამოიყენოთ ჩვენი მობილური აპლიკაცია მონეტების შესაძენად ან რეკლამების საყურებლად.';

  @override
  String get paymentFailed => 'გადახდა ვერ მოხერხდა.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'წარმატებები! $amount მონეტები დატვირთულია.';
  }

  @override
  String get freeCoin => 'უფასო მონეტა';

  @override
  String get watchAdEarnCoin => 'უყურეთ რეკლამას, იშოვე 1 მონეტა!';

  @override
  String get watch => 'უყურე';

  @override
  String get googlePlayPackages => 'Google Play პაკეტები';

  @override
  String get appStorePackages => 'App Store პაკეტები';

  @override
  String get productNotFound => 'პროდუქტი ვერ მოიძებნა.';

  @override
  String get storeConnectionFailed => 'მაღაზიის კავშირი ვერ მოხერხდა.';

  @override
  String get leaderboard => 'ლიდერბორდი 🏆';

  @override
  String get metricWord => 'სიტყვა';

  @override
  String get metricRating => 'რეიტინგი';

  @override
  String get metricFollower => 'მიმდევარი';

  @override
  String shareImageText(String url) {
    return 'შეამოწმეთ ეს Codex აპლიკაციაში: $url';
  }

  @override
  String get ended => 'დასრულდა';

  @override
  String get continueReadingBtn => 'განაგრძეთ კითხვა';

  @override
  String get newMatchGreeting => 'ეს მატჩია! გამარჯობა 👋';

  @override
  String get ongoing => 'მიმდინარე';

  @override
  String get newStory => 'ახალი ამბავი';

  @override
  String get categorySelectLabel => 'კატეგორიის შერჩევა';

  @override
  String get youngAdult => 'ახალგაზრდა ზრდასრული';

  @override
  String get newAdult => 'ახალი ზრდასრული';

  @override
  String get adult => 'ზრდასრული';

  @override
  String get createStoryTitle => 'შექმენით ამბავი';

  @override
  String get createButton => 'შექმნა';

  @override
  String get coverSelect => 'აირჩიეთ საფარი';

  @override
  String get pickCategory => 'აირჩიეთ კატეგორია';

  @override
  String get addCharacterLabel => 'დაამატეთ პერსონაჟი';

  @override
  String get targetAudienceLabel => 'სამიზნე აუდიტორია';

  @override
  String get descriptionIntroLabel => 'შესავალი / აღწერა';

  @override
  String get aiIntroButton => 'დაწერეთ შესავალი AI-ით';

  @override
  String get introHint => 'მოკლედ გაგაცანი შენი ამბავი...';

  @override
  String get addTagLabel => 'ტეგის დამატება';

  @override
  String get copyrightsLabel => 'საავტორო უფლებები';

  @override
  String get copyrightTypeLabel => 'საავტორო უფლებების ტიპი';

  @override
  String get copyrightAcceptLabel => 'ვეთანხმები საავტორო უფლებებს და წესებს.';

  @override
  String get searchHint => 'მოძებნეთ წიგნი, თემა ან თეგი...';

  @override
  String categorySearchHint(String categoryName) {
    return 'ძიება $categoryName-ში...';
  }

  @override
  String get works => 'სამუშაოები';

  @override
  String get woman => 'ქალი';

  @override
  String get man => 'კაცი';

  @override
  String get startChatting => 'დაიწყეთ ჩატი';

  @override
  String get matchScreenTitle => 'მატჩის ეკრანი';

  @override
  String get filter => 'ფილტრი';

  @override
  String get noMatchesLeft => 'მატჩები არ დარჩა';

  @override
  String noMatchesFilter(String gender) {
    return 'არ არის შესატყვისი $gender-ში';
  }

  @override
  String get resetHistory => 'ისტორიის გადატვირთვა';

  @override
  String get notSpecified => 'არ არის მითითებული';

  @override
  String get catAction => 'მოქმედება';

  @override
  String get catSciFi => 'სამეცნიერო ფანტასტიკა';

  @override
  String get catDystopia => 'დისტოპიური';

  @override
  String get catFantasy => 'ფანტაზია';

  @override
  String get catTeen => 'თინეიჯერული მხატვრული ლიტერატურა';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'თრილერი';

  @override
  String get catMystery => 'საიდუმლო';

  @override
  String get catHorror => 'საშინელება';

  @override
  String get catWerewolf => 'მაქცია';

  @override
  String get catNonFiction => 'არამხატვრული ლიტერატურა';

  @override
  String get catHumor => 'იუმორი';

  @override
  String get catParanormal => 'პარანორმალური';

  @override
  String get catRomance => 'რომანტიკა';

  @override
  String get catSpiritual => 'სულიერი';

  @override
  String get catPoetry => 'პოეზია';

  @override
  String get catHistorical => 'ისტორიული ფანტასტიკა';

  @override
  String get catVampire => 'ვამპირი';

  @override
  String get catLiterary => 'ლიტერატურული მხატვრული ლიტერატურა';

  @override
  String get catFanfic => 'ფანფიკი';

  @override
  String get catDrama => 'დრამა';

  @override
  String get catFuturistic => 'ფუტურისტული';

  @override
  String get catClassics => 'კლასიკა';

  @override
  String get catBiography => 'ბიოგრაფია';

  @override
  String get catPhilosophy => 'ფილოსოფია';

  @override
  String get catNovella => 'ნოველა';

  @override
  String get cantStopReading => 'ვერ აჩერებ კითხვას';

  @override
  String get home => 'მთავარი';

  @override
  String get explore => 'გამოიკვლიეთ';

  @override
  String get write => 'დაწერე';

  @override
  String get library => 'ბიბლიოთეკა';

  @override
  String get profile => 'პროფილი';

  @override
  String get writersOfTheWeek => 'კვირის მწერლები';

  @override
  String get downloaded => 'ჩამოტვირთულია';

  @override
  String get emptyLibrary =>
      'ბიბლიოთეკა ცარიელია. დაამატეთ ახალი ამბები Explore-დან.';

  @override
  String get emptyDownloads => 'მოთხრობები ჯერ არ არის ჩამოტვირთული.';

  @override
  String get sendTip => 'რჩევის გაგზავნა';

  @override
  String get profileTitle => 'პროფილი';

  @override
  String get followers => 'მიმდევარი';

  @override
  String get following => 'მიჰყვება';

  @override
  String get readingLists => 'კოლექციები';

  @override
  String get aboutMe => 'ჩემს შესახებ';

  @override
  String get joined => 'შეუერთდა';

  @override
  String get logOut => 'გამოსვლა';

  @override
  String get deleteAccount => 'ანგარიშის წაშლა';

  @override
  String get noWorksYet => 'ჯერ არ არის გაზიარებული ნამუშევრები.';

  @override
  String get noReadingLists => 'ჯერ არ არის შექმნილი საკითხავი სიები.';

  @override
  String get editProfileTitle => 'პროფილის რედაქტირება';

  @override
  String get changeProfilePhoto => 'პროფილის ფოტოს შეცვლა';

  @override
  String get changeCoverPhoto => 'ყდის ფოტოს შეცვლა';

  @override
  String get enterUsername => 'შეიყვანეთ მომხმარებლის სახელი';

  @override
  String get bioHint => 'მოკლედ აღწერეთ საკუთარი თავი...';

  @override
  String get websiteHint => 'საიტის ან სოციალური მედიის ბმული';

  @override
  String get locationHint => 'ქალაქი, ქვეყანა';

  @override
  String get saveChanges => 'ცვლილებების შენახვა';

  @override
  String get profileUpdated => 'პროფილი წარმატებით განახლდა!';

  @override
  String get uploadingImage => 'სურათის ატვირთვა...';

  @override
  String get imageUploadError => 'შეცდომა სურათის ატვირთვისას.';

  @override
  String get enterValidUrl => 'გთხოვთ, შეიყვანოთ სწორი URL.';

  @override
  String get createdBoards => 'შეიქმნა დაფები';

  @override
  String get earnedBadges => 'მიღებული სამკერდე ნიშნები';

  @override
  String get totalPoints => 'სულ ქულები';

  @override
  String get userBio => 'მომხმარებლის ბიო';

  @override
  String get noBadgesYet => 'ბეიჯები ჯერ არ არის მიღებული.';

  @override
  String get supportButton => 'მხარდაჭერა';

  @override
  String get sendGift => 'საჩუქრის გაგზავნა';

  @override
  String get gift => 'საჩუქარი';

  @override
  String get supportConfirmTitle => 'მწერლის მხარდაჭერა';

  @override
  String get supportConfirmMsg =>
      'გსურთ გაგზავნოთ მონეტები ამ ამბის მხარდასაჭერად?';

  @override
  String get giftSentThanks => 'მადლობა მხარდაჭერისთვის! 🎁';

  @override
  String get onlineStatus => 'ონლაინ';

  @override
  String get offlineStatus => 'ხაზგარეშე';

  @override
  String get typingStatus => 'აკრეფა...';

  @override
  String lastSeen(String time) {
    return 'ბოლოს ნანახი: $time';
  }

  @override
  String get typeSomething => 'ჩაწერეთ რამე...';

  @override
  String get deleteChatTitle => 'ჩატის წაშლა';

  @override
  String get deleteChatConfirm =>
      'ეს ჩატი სამუდამოდ წაიშლება. დარწმუნებული ხარ?';

  @override
  String get blockUserTitle => 'მომხმარებლის დაბლოკვა';

  @override
  String get blockUserConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ ამ მომხმარებლის დაბლოკვა?';

  @override
  String get muteNotifications => 'შეტყობინებების დადუმება';

  @override
  String get unmuteNotifications => 'შეტყობინებების დადუმების მოხსნა';

  @override
  String get yesterday => 'გუშინ';

  @override
  String get audioMessage => 'აუდიო შეტყობინება';

  @override
  String get videoMessage => 'ვიდეო';

  @override
  String get fileMessage => 'ფაილი';

  @override
  String get markAllRead => 'მონიშნეთ ყველა წაკითხულად';

  @override
  String get clearAll => 'ყველას გასუფთავება';

  @override
  String get notificationSettings => 'შეტყობინებების პარამეტრები';

  @override
  String newFollowerNotif(String name) {
    return '$name დაიწყო შენს გაყოლა.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name მომეწონა თქვენი ამბავი: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name დატოვა კომენტარი თქვენს ამბავზე.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'ახალი თავი';
  }

  @override
  String get systemMessage => 'სისტემის შეტყობინება';

  @override
  String get earlier => 'ადრე';

  @override
  String get newNotif => 'ახალი';

  @override
  String get monthlyRank => 'ყოველთვიური რანგი';

  @override
  String get allTimeRank => 'ყველა დროის';

  @override
  String get topWriters => 'საუკეთესო მწერლები';

  @override
  String get topReaders => 'საუკეთესო მკითხველი';

  @override
  String get rankColumn => 'წოდება';

  @override
  String get scoreColumn => 'ქულა';

  @override
  String get userColumn => 'მომხმარებელი';

  @override
  String get retention => 'შეკავება';

  @override
  String get audience => 'აუდიტორია';

  @override
  String get avgReadingTime => 'საშ. კითხვის დრო';

  @override
  String get readerRetention => 'მკითხველის შეკავება';

  @override
  String get ageGroups => 'ასაკობრივი ჯგუფები';

  @override
  String get dailyReadsTitle => 'ყოველდღიური წაკითხვები (ბოლო 14 დღე)';

  @override
  String get noDailyData => 'ყოველდღიური მონაცემები ჯერ არ არის.';

  @override
  String get dailyDataDesc =>
      'თქვენ იხილავთ თარიღზე დაფუძნებულ გრაფიკს აქ წაკითხვის დაწყებისას.';

  @override
  String get noReadingData => 'წაკითხვის მონაცემები ჯერ არ არის.';

  @override
  String get readingDataDesc =>
      'გრაფიკი გამოჩნდება, როდესაც მკითხველი კითხულობს თავებს.';

  @override
  String get realReadingStats => 'რეალური კითხვის სტატისტიკა თავების მიხედვით';

  @override
  String get noAudienceData => 'არ არის საკმარისი აუდიტორიის მონაცემები.';

  @override
  String get audienceDataDesc =>
      'მონაცემები გამოჩნდება როგორც აუდიტორია იზრდება.';

  @override
  String get writerSubscription => 'მწერლის გამოწერა';

  @override
  String get subscribe => 'SUBSCRIBE';

  @override
  String get subscribed => 'გამოწერილი';

  @override
  String subscriptionInfo(int amount) {
    return 'გამოწერა: $amount მონეტები / თვე';
  }

  @override
  String get subscribeConfirm => 'გსურთ გამოწერა?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'მხარი დაუჭირეთ ავტორს $name ყოველთვიურად გამოწერით.\n\nღირებულება: $name მონეტები';
  }

  @override
  String get insufficientCoinsSub => 'არასაკმარისი ბალანსი. მაღაზიაში წასვლა?';

  @override
  String get subscriptionSuccess => 'გამოწერილი წარმატებით!';

  @override
  String get subscriptionRevenue => 'ისარგებლეთ შემოსავლის უპირატესობით';

  @override
  String get shareQuote => 'გააზიარე ციტატა';

  @override
  String get shareAsImage => 'გააზიარეთ როგორც სურათი';

  @override
  String get shareOnInstagram => 'გააზიარეთ';

  @override
  String quoteFromStory(String storyTitle) {
    return 'ციტატა $storyTitle-დან...';
  }

  @override
  String get codexOriginal => 'კოდის ორიგინალი';

  @override
  String get subscriptionApply => 'სააბონენტო ავტორის აპლიკაცია';

  @override
  String get subscriptionActive => 'გამოწერა აქტიურია';

  @override
  String get subscriptionPending => 'გამოწერის განაცხადი მომლოდინეა';

  @override
  String get subscriptionDialogTitle => 'სააბონენტო აპლიკაცია';

  @override
  String get subscriptionRequirementMsg =>
      'შემოსავლის მისაღებად და ხელმოწერების გასახსნელად თქვენ უნდა აკმაყოფილებდეთ:';

  @override
  String get subscriptionRequirement1 => 'გამოაქვეყნეთ მინიმუმ 1 წიგნი';

  @override
  String get subscriptionRequirement2 => 'სულ 10000 წაკითხული';

  @override
  String get verificationRequirement3 => '1000 მიმდევარი';

  @override
  String get verificationRequirementMsg =>
      'დადასტურებული ბეჯისთვის (ლურჯი ტიკი), თქვენ უნდა აკმაყოფილებდეთ:';

  @override
  String get verificationApply => 'ანგარიშის დადასტურების აპლიკაცია';

  @override
  String get verificationPending => 'ვერიფიკაციის განაცხადი მომლოდინეა';

  @override
  String get verificationActive => 'დადასტურებული ანგარიში';

  @override
  String get sendApplication => 'განაცხადის გაგზავნა';

  @override
  String get cleanupFeatured => 'არასწორი ჩანაწერების გასუფთავება';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'გაიწმინდა $count არასწორი ჩანაწერები.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'გამოიწერეთ $name!';
  }

  @override
  String get subscribeBenefit =>
      'წვდომა ექსკლუზიურ კონტენტზე და მხარი დაუჭირეთ თქვენს ავტორს.';

  @override
  String get startSubscription => 'გამოწერის დაწყება';

  @override
  String get searchPlaceholder => 'მოძებნეთ წიგნი ან ავტორი...';

  @override
  String get noResultsFound => 'შედეგი ვერ მოიძებნა';

  @override
  String get offlineSyncError =>
      'ხაზგარეშე მონაცემთა სინქრონიზაცია ვერ მოხერხდა.';

  @override
  String get minWithdrawLimit => 'გატანის მინიმალური ლიმიტი';

  @override
  String get minWithdrawLimitShort => 'მინ. გაყვანა';

  @override
  String get insufficientLimit => 'არასაკმარისი ლიმიტი';

  @override
  String get giftAndSales => 'საჩუქრები და თავების გაყიდვები';

  @override
  String get subscriptionEarnings => 'გამოწერის შემოსავალი';

  @override
  String get grossEarnings => 'მთლიანი მოგება:';

  @override
  String get deductionRate => 'გამოქვითვის მაჩვენებელი:';

  @override
  String get netEarnings => 'წმინდა მოგება:';

  @override
  String get subscriptionIncome => 'სააბონენტო შემოსავალი';

  @override
  String get chapterSaleIncome => 'თავი გაყიდვიდან შემოსავალი';

  @override
  String get unknownReader => 'უცნობი მკითხველი';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'დაფინანსებული რეკლამა';

  @override
  String get adDescription => 'წაშალეთ რეკლამები Premium-ის მიღებით!';

  @override
  String get lookNow => 'შეამოწმეთ ახლა';

  @override
  String crossedPathMsg(String roadName) {
    return 'თქვენ გადაკვეთეთ გზები $roadName-ზე';
  }

  @override
  String get reportUser => 'მომხმარებლის მოხსენება';

  @override
  String get reportReasonDesc => 'გთხოვთ მიუთითოთ თქვენი მიზეზი:';

  @override
  String get reason => 'მიზეზი...';

  @override
  String get userUnblocked => 'მომხმარებელი განბლოკილია.';

  @override
  String get youBlockedThisUser =>
      'თქვენ დაბლოკეთ ეს მომხმარებელი. შეტყობინების გაგზავნა შეუძლებელია.';

  @override
  String get editMessage => 'რედაქტირება';

  @override
  String get deleteMessage => 'შეტყობინების წაშლა';

  @override
  String get replyMessage => 'პასუხი';

  @override
  String get messageDeleted => 'ეს შეტყობინება წაიშალა';

  @override
  String get messageEdited => '(რედაქტირებულია)';

  @override
  String get you => 'შენ';

  @override
  String get privacyPolicyTitle => 'კონფიდენციალურობის პოლიტიკა';

  @override
  String get termsOfUseTitle => 'გამოყენების პირობები';

  @override
  String get privacyPolicyContent =>
      'კონფიდენციალურობის პოლიტიკა და მონაცემთა დაცვა\nბოლო განახლება: 2025 წლის 27 დეკემბერი\n\n1. შესავალი\nCodex (\"აპლიკაცია\", \"ჩვენ\"), მოწოდებულია დაიცვას ჩვენი მომხმარებლების კონფიდენციალურობა (\"მომხმარებელი\", \"თქვენ\"). ეს კონფიდენციალურობის პოლიტიკა დეტალურად განმარტავს, თუ როგორ ხდება თქვენი პერსონალური მონაცემების შეგროვება, დამუშავება, შენახვა და გაზიარება, როდესაც თქვენ იყენებთ ჩვენს მობილურ აპლიკაციას.\n\n2. შეგროვებული მონაცემები\nჩვენი სერვისების უზრუნველსაყოფად და გასაუმჯობესებლად, ჩვენ ვაგროვებთ შემდეგი ტიპის მონაცემებს:\n\nა. ინფორმაცია თქვენ მიერ მოწოდებული:\n• ანგარიშის ინფორმაცია: ელექტრონული ფოსტის მისამართი, მომხმარებლის სახელი, პაროლი (დაშიფრული) და პროფილის ფოტო, რომელიც მოწოდებულია რეგისტრაციის დროს.\n• მომხმარებლის კონტენტი (UGC): შექმნილი ისტორიები, წიგნები, თავების შინაარსი, კომენტარები, ჩაწერილი კომენტარები და საკითხავი სიები.\n• კომუნიკაცია: მიმოწერა ჩვენს დამხმარე გუნდთან.\n\nB. ავტომატურად შეგროვებული ინფორმაცია:\n• მოწყობილობის ინფორმაცია: მოწყობილობის მოდელი, ოპერაციული სისტემის ვერსია, მოწყობილობის უნიკალური იდენტიფიკატორები (Device ID), IP მისამართი.\n• გამოყენების მონაცემები: კითხვის ხანგრძლივობა, ნანახი გვერდები, დაწკაპუნებები, ურთიერთქმედება და აპს-შიდა ნავიგაციის ისტორია.\n• მდებარეობის მონაცემები: ზოგადი მდებარეობის მონაცემები (ქვეყნის/ქალაქის დონე) შეიძლება გამოყენებულ იქნას ანალიტიკისთვის (ზუსტი GPS თვალთვალის გარეშე).\n\n3. მონაცემთა გამოყენების მიზანი\nჩვენ ვიყენებთ შეგროვებულ მონაცემებს შემდეგი მიზნებისთვის:\n• სერვისის უზრუნველყოფა: ძირითადი ფუნქციების უზრუნველყოფა (მოთხრობების კითხვა/წერა).\n• პერსონალიზაცია: თქვენს ინტერესებზე მორგებული წიგნების რეკომენდაცია და შესაბამისი რეკლამის ჩვენება.\n• უსაფრთხოება: თაღლითობის თავიდან ასაცილებლად, დაბლოკეთ სპამის შინაარსი და დაიცავით ანგარიშზე წვდომა.\n• ანალიტიკა: აპლიკაციის მუშაობის გაზომვა და შეცდომების გამოსწორება.\n• სამართლებრივი ვალდებულებები: უპასუხოს იურიდიულ მოთხოვნებს.\n\n4. მესამე მხარის სერვისები და გაზიარება\nთქვენი მონაცემები შეიძლება გაზიარებული იყოს შემდეგი სანდო მესამე მხარის სერვისის პროვაიდერებთან აპლიკაციის მუშაობისთვის:\n\n• Google Firebase:\n  - ავთენტიფიკაცია: უსაფრთხო პირადობის ავთენტიფიკაციისთვის.\n  - Firestore & Storage: თქვენი მონაცემებისა და სურათების ღრუბელში შესანახად.\n  - ანალიტიკა: გამოყენების სტატისტიკის ანონიმურად გაანალიზება.\n  - Crashlytics: აპლიკაციის ავარიის ანგარიშების შესამოწმებლად.\n\n• Google AdMob:\n  - იყენებს მოწყობილობის იდენტიფიკატორებს (რეკლამის ID) აპში პერსონალიზებული რეკლამის მოსაწოდებლად.\n\n5. მონაცემთა უსაფრთხოება\nთქვენი მონაცემები დაცულია ინდუსტრიის სტანდარტული უსაფრთხოების პროტოკოლებით (SSL/TLS დაშიფვრა) და ინახება უსაფრთხო Firebase სერვერებზე. თუმცა, ინტერნეტის საშუალებით არცერთი გადაცემა არ შეიძლება იყოს გარანტირებული 100% უსაფრთხოდ.\n\n6. ბავშვების კონფიდენციალურობა\nჩვენი აპლიკაცია არ არის განკუთვნილი 13 წლამდე ბავშვებისთვის. თუ აღმოვაჩენთ, რომ შეგნებულად შევაგროვეთ 13 წლამდე ბავშვის პერსონალური მონაცემები, მაშინვე წავშლით მას.\n\n7. მონაცემთა წაშლა (ანგარიშის წაშლა)\nმომხმარებლებს შეუძლიათ სამუდამოდ წაშალონ თავიანთი ანგარიში და ყველა პერსონალური მონაცემი ნებისმიერ დროს პარამეტრებში \"ანგარიშის წაშლა\" პარამეტრის გამოყენებით. წაშლის პროცესი შეუქცევადია და მთელი შინაარსი (ისტორიები, კომენტარები) ამოღებულია მონაცემთა ბაზიდან ან ანონიმური.\n\n8. დაგვიკავშირდით\nთუ თქვენ გაქვთ შეკითხვები ამ პოლიტიკასთან დაკავშირებით, გთხოვთ დაგვიკავშირდეთ:\nფოსტა: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'გამოყენების პირობები (EULA)\nბოლო განახლება: 2025 წლის 27 დეკემბერი\n\n1. მხარეები და მიღება\nგამოყენების ეს პირობები არის სავალდებულო ხელშეკრულება ყველას შორის, ვინც ჩამოტვირთავს და იყენებს Codex-ის აპლიკაციას (\"მომხმარებელი\") და Codex-ს (\"კომპანია\"). აპლიკაციის გამოყენებით თქვენ ეთანხმებით ამ პირობებს.\n\n2. ანგარიშის უსაფრთხოება\n• მომხმარებლები პირადად არიან პასუხისმგებელი თავიანთი ანგარიშის უსაფრთხოებაზე.\n• პაროლის გაზიარება მკაცრად აკრძალულია.\n• სხვების სახელით ანგარიშების შექმნა ან იმიტირებული ანგარიშების შექმნა დაუშვებელია.\n\n3. კონტენტის პოლიტიკა და მომხმარებლის ქცევა (UGC)\nCodex მომხმარებლებს საშუალებას აძლევს შექმნან შინაარსი. შემდეგი ქმედებები მკაცრად აკრძალულია და გამოიწვევს ანგარიშის მუდმივ შეწყვეტას (აკრძალვას):\n\nა. აკრძალული შინაარსი:\n• სიძულვილის ენა: დისკრიმინაცია და შეურაცხყოფა რასის, რელიგიის, სქესის, სექსუალური ორიენტაციის ან ეთნიკური წარმომავლობის საფუძველზე.\n• ძალადობა და ბულინგი: მუქარა, შევიწროება, თვითმკვლელობის წახალისება ან ექსტრემალური ძალადობის შემცველი ტექსტები.\n• პორნოგრაფია: აშკარა სექსუალური მასალები და ნებისმიერი კონტენტი, რომელიც მოიცავს ბავშვზე ძალადობას.\n• უკანონო საქმიანობა: ნარკოტიკების ვაჭრობა, იარაღის გაყიდვა ან დანაშაულის წაქეზება.\n\nB. სპამი და მანიპულირება:\n• განმეორებადი კომენტარები, ყალბი წაკითხვის რაოდენობა ან სისტემის მანიპულირება.\n\n4. ინტელექტუალური საკუთრება და საავტორო უფლება\n• ავტორის უფლებები: კოდექსზე დაწერილი მოთხრობებისა და წიგნების საავტორო უფლებები 100%-ით თქვენ გეკუთვნით. Codex არ აცხადებს საკუთრებას თქვენს ნამუშევარზე.\n• ლიცენზიის გაცემა: აპში კონტენტის ატვირთვით თქვენ ანიჭებთ Codex-ს მსოფლიო მასშტაბით, ჰონორარის გარეშე ლიცენზიას ამ კონტენტის აპში ჩვენების, გამოქვეყნების, პოპულარიზაციისა და შესანახად.\n• საავტორო უფლებების დარღვევა: სხვა პირის ნამუშევრის კოპირება ნებართვის გარეშე (პლაგიატი) აკრძალულია. დამრღვევი კონტენტი წაიშლება და განმეორებითი დამნაშავეების ანგარიშები დაიხურება.\n\n5. გამოწერა და ვირტუალური პროდუქტები (მონეტა)\n• მონეტების სისტემა: აპლიკაციაში შეძენილი „მონეტები“ არის ვირტუალური პროდუქტები და არა რეალური ვალუტა.\n• თანხის დაბრუნების პოლიტიკა: ციფრული საქონლის ბუნებიდან გამომდინარე, მონეტების შესყიდვები არ არის დაბრუნებული.\n• მოგების მოდელი: ავტორებს შეუძლიათ მოითხოვონ სააბონენტო სისტემის მეშვეობით მიღებული ანაზღაურება Codex-ის მიერ დადგენილი წესებისა და ზღვრების ფარგლებში.\n\n6. პასუხისმგებლობის უარყოფა\nაპლიკაცია მოწოდებულია „როგორც არის“. Codex არ იძლევა გარანტიას უწყვეტი ან შეცდომების გარეშე მუშაობის ან მონაცემთა დაცვის ყველა დანაკარგისგან. Codex არ არის პასუხისმგებელი მომხმარებლის მიერ გაზიარებული შინაარსისთვის.\n\n7. ცვლილებები\nCodex იტოვებს უფლებას განაახლოს ეს პირობები ნებისმიერ დროს. ძირითადი ცვლილებები ეცნობება განაცხადის ფარგლებში.';

  @override
  String get genreTraveler => 'ჟანრი მოგზაური';

  @override
  String get marathonRunner => 'მარათონის მორბენალი';

  @override
  String get speedReader => 'სიჩქარის მკითხველი';

  @override
  String get libraryWorm => 'ბიბლიოთეკის ჭია';

  @override
  String get loyalReader => 'ერთგული მკითხველი';

  @override
  String get consistencyKing => 'თანმიმდევრულობა მეფე';

  @override
  String get bestSeller => 'ბესტსელერი';

  @override
  String get lordOfWords => 'სიტყვების მბრძანებელი';

  @override
  String get firstStep => 'პირველი ნაბიჯი';

  @override
  String get sharer => 'გამზიარებელი';

  @override
  String get patron => 'პატრონი';

  @override
  String get founder => 'დამფუძნებელი წევრი';

  @override
  String get level => 'დონე';

  @override
  String get locked => 'ჩაკეტილი';

  @override
  String get writersOfTheDay => 'დღის მწერლები';

  @override
  String get noCommentsYet => 'კომენტარი ჯერ არ არის.';

  @override
  String get storyWorld => 'მოთხრობის სამყარო';

  @override
  String get exploreStoryWorld => 'გამოიკვლიეთ Story World';

  @override
  String get worldAndGlossary => 'მსოფლიო და ლექსიკონი';

  @override
  String get timeline => 'ვადები';

  @override
  String get addCharacter => 'დაამატეთ პერსონაჟი';

  @override
  String get editCharacter => 'პერსონაჟის რედაქტირება';

  @override
  String get charNameLabel => 'სახელი';

  @override
  String get charRoleLabel => 'როლი (მაგ: გმირი)';

  @override
  String get charDescLabel => 'თვისებები/პიროვნება';

  @override
  String get noCharactersYet => 'სიმბოლოები ჯერ არ არის დამატებული.';

  @override
  String get unnamed => 'უსახელო';

  @override
  String get newEntry => 'ახალი შესვლა';

  @override
  String get termNameLabel => 'ტერმინის სახელი';

  @override
  String get descriptionLabel => 'აღწერა';

  @override
  String get typeLocation => 'მდებარეობა';

  @override
  String get typeTerm => 'ვადა';

  @override
  String get typeLocationLabel => 'მდებარეობა';

  @override
  String get typeTermLabel => 'ვადა';

  @override
  String get typeItem => 'ელემენტი';

  @override
  String get typeMagic => 'მაგია';

  @override
  String get noDescription => 'აღწერა არ არის.';

  @override
  String get addEvent => 'ღონისძიების დამატება';

  @override
  String get eventHint => 'ღონისძიების მინიშნება';

  @override
  String get addToPlaylist => 'სიაში დამატება';

  @override
  String get createPlaylist => 'შექმენით ახალი სია';

  @override
  String get playlistNameHint =>
      'სიის სახელი (მაგ.: საუკეთესო საშინელებათა ისტორიები)';

  @override
  String get noPlaylists => 'თქვენ არ გაქვთ სიები.';

  @override
  String get noPublicPlaylists => 'ამ მომხმარებლისთვის საჯარო სიები არ არის.';

  @override
  String get addedToPlaylist => 'სიაში დამატებულია';

  @override
  String get removedFromPlaylist => 'ამოღებულია სიიდან';

  @override
  String get deletePlaylistQuestion =>
      'დარწმუნებული ხართ, რომ გსურთ ამ სიის წაშლა?';

  @override
  String get discussionTitle => 'დისკუსიები';

  @override
  String get discussionPlaceholder => 'გაგვიზიარეთ თქვენი აზრები...';

  @override
  String get globalFeed => 'გლობალური';

  @override
  String get followingFeed => 'მიჰყვება';

  @override
  String get repost => 'ხელახლა გამოქვეყნება';

  @override
  String get reply => 'პასუხი';

  @override
  String get loadMore => 'მეტი ჩატვირთვა';

  @override
  String characterLimit(int count) {
    return 'დარჩენილი: $count';
  }

  @override
  String get reposted => 'ხელახლა გამოქვეყნდა';

  @override
  String get discussionDetailTitle => 'დისკუსიის დეტალი';

  @override
  String get discussionDeleted => 'ეს დისკუსია წაშლილია.';

  @override
  String get commentsTitle => 'კომენტარები';

  @override
  String get noComments => 'კომენტარი ჯერ არ არის.';

  @override
  String get writeComment => 'დაწერეთ კომენტარი...';

  @override
  String replyingTo(String userName) {
    return 'პასუხობს $userName';
  }

  @override
  String get hintReply => 'დაწერე პასუხი...';

  @override
  String get hintComment => 'დაწერეთ კომენტარი...';

  @override
  String get selectStory => 'აირჩიეთ ამბავი';

  @override
  String get searchBook => 'წიგნის ძიება...';

  @override
  String get noResults => 'არანაირი შედეგი.';

  @override
  String get anonymous => 'ანონიმური';

  @override
  String get emptyFollowing => 'შემდეგი არხი ცარიელია.';

  @override
  String get quoteShared => 'ციტატა გაზიარებულია!';

  @override
  String get quote => 'ციტატა';

  @override
  String get quoteSubtitle => 'გააზიარეთ კომენტარით';

  @override
  String get reportReason => 'მიზეზის შესახებ შეტყობინება...';

  @override
  String get writeSomething => 'დაწერე რამე...';

  @override
  String get authorLabel => 'ავტორი';

  @override
  String get readButton => 'წაიკითხეთ';

  @override
  String shareText(String content) {
    return '$content \n\nგაზიარებულია Codex აპლიკაციაში.';
  }

  @override
  String get timeJustNow => 'მხოლოდ ახლა';

  @override
  String timeMinutes(int count) {
    return '$count წუთის წინ';
  }

  @override
  String timeHours(int count) {
    return '$count საათის წინ';
  }

  @override
  String timeDays(int count) {
    return '$count დღის წინ';
  }

  @override
  String get popularSearches => 'პოპულარული ძიება';

  @override
  String get discussionsTab => 'დისკუსიები';

  @override
  String get booksTab => 'წიგნები';

  @override
  String get noDiscussionFound => 'შესატყვისი დისკუსია ვერ მოიძებნა.';

  @override
  String get incomeSection => 'შემოსავალი';

  @override
  String get blockUser => 'დაბლოკილი მომხმარებლები';

  @override
  String get noBlockedUsers => 'არ არის დაბლოკილი მომხმარებლები.';

  @override
  String get unblockSuccess => 'მომხმარებელი განბლოკილია.';

  @override
  String get userBlocked => 'მომხმარებელი დაბლოკილია';

  @override
  String get reportSent => 'ანგარიში გაგზავნილია.';

  @override
  String get userBlockedDescription =>
      'თქვენ არ შეგიძლიათ ამ პროფილის ნახვა, რადგან თქვენ დაბლოკეთ ეს მომხმარებელი.';

  @override
  String get unblockUserCapital => 'განბლოკვა';

  @override
  String get addToList => 'სიაში დამატება';

  @override
  String get createNewList => 'შექმენით ახალი სია';

  @override
  String get listNameHint => 'სიის სახელი (მაგ.: სევდიანი ისტორიები)';

  @override
  String get noListsYet => 'ჯერ არ გაქვთ სიები.';

  @override
  String get untitledList => 'უსათაურო სია';

  @override
  String get seeAll => 'იხილეთ ყველა';

  @override
  String get noTrendingTags => 'ტრენდული ტეგები ჯერ არ არის';

  @override
  String get quickSearch => 'სწრაფი ძებნა';

  @override
  String get trendingTitle => 'ტრენდული თქვენთვის';

  @override
  String get confirmPassword => 'დაადასტურეთ ახალი პაროლი';

  @override
  String get passwordsDoNotMatch => 'პაროლები არ ემთხვევა.';

  @override
  String get usernameAlreadyExists =>
      'მომხმარებლის სახელი უკვე აღებულია, გთხოვთ სცადოთ სხვა.';

  @override
  String get googleAccountRestored => 'ძველი ანგარიში წარმატებით აღდგა.';

  @override
  String get ageRequiredForGoogle =>
      'გთხოვთ, აირჩიოთ დაბადების თარიღი გასაგრძელებლად.';

  @override
  String get emailAlreadyInUse => 'ელფოსტა უკვე გამოიყენება.';

  @override
  String get weakPassword => 'პაროლი ძალიან სუსტია.';

  @override
  String get passwordWrong => 'არასწორი პაროლი';

  @override
  String get logoutConfirmation => 'დარწმუნებული ხართ, რომ გსურთ გამოსვლა?';

  @override
  String get pioneerBadge => 'პიონერი';

  @override
  String get pioneerBadgeDesc => 'Codex-ის ადრეული წევრი';

  @override
  String registrationRank(int rank) {
    return 'სარეგისტრაციო წოდება: $rank';
  }

  @override
  String get verifiedBadge => 'დამოწმებულია';

  @override
  String get verifiedBadgeDesc => 'დამოწმებული მწერალი';

  @override
  String get wordHunterDesc => 'ნაპოვნია 10000 სიტყვა';

  @override
  String get chapterBeastDesc => 'წაიკითხეთ 50 თავი';

  @override
  String get genreTravelerDesc => 'წაიკითხეთ 5 სხვადასხვა ჟანრში';

  @override
  String get marathonRunnerDesc =>
      'წაიკითხეთ 3 საათის განმავლობაში შეუჩერებლად';

  @override
  String get speedReaderDesc => 'ერთ დღეში დაასრულა წიგნი';

  @override
  String get libraryWormDesc => 'ბიბლიოთეკას დაემატა 20 წიგნი';

  @override
  String get loyalReaderDesc => 'შესული ხართ ზედიზედ 7 დღე';

  @override
  String get consistencyKingDesc => 'ერთი თვის განმავლობაში ყოველდღე წერდა';

  @override
  String get bestSellerDesc => 'მიაღწია 1000 მკითხველს';

  @override
  String get lordOfWordsDesc => 'დაწერა 100000-ზე მეტი სიტყვა';

  @override
  String get firstStepDesc => 'გამოქვეყნდა პირველი მოთხრობა';

  @override
  String get sharerDesc => 'გაუზიარა მეგობრებს 10 ამბავი';

  @override
  String get patronDesc => 'მხარი დაუჭირა ავტორს მონეტებით';

  @override
  String get founderDesc => 'პირველი 100 წევრიდან ერთ-ერთი';

  @override
  String get like => 'მოსწონს';

  @override
  String get nope => 'არა';

  @override
  String get superLike => 'სუპერ მოწონება';

  @override
  String get swipeLimitReached => 'მიაღწიეთ დარტყმის დღიურ ლიმიტს!';

  @override
  String get hour => 'საათი';

  @override
  String get minute => 'წთ';

  @override
  String get second => 'წმ';

  @override
  String get charImageLabel => 'პერსონაჟის გამოსახულება';

  @override
  String get editEntry => 'ჩანაწერის რედაქტირება';

  @override
  String get type => 'ტიპი';

  @override
  String get noEntriesYet => 'ჩანაწერები ჯერ არ არის.';

  @override
  String get editEvent => 'მოვლენის რედაქტირება';

  @override
  String get noEventsYet => 'მოვლენები ჯერ არ არის.';

  @override
  String get search => 'ძიება';

  @override
  String get matureContentInfo =>
      'შეიცავს ეს ამბავი ზრდასრულთა შინაარსს (ძალადობა, ჟარგონი ან სექსუალობა)?';

  @override
  String get freeChaptersCount => 'უფასო თავების რაოდენობა';

  @override
  String get storyTitleHint => 'მიეცით თქვენს ისტორიას სათაური...';

  @override
  String get freeChaptersCountLabel => 'უფასო თავების რაოდენობა';

  @override
  String get storySummaryHint => 'დაწერეთ მოკლე შინაარსი მკითხველებისთვის.';

  @override
  String get trending => 'ტრენდული';

  @override
  String get newLabel => 'ახალი';

  @override
  String get mostPopularWork => 'ყველაზე პოპულარული ნამუშევარი';

  @override
  String get joinedAt => 'შეუერთდა At';

  @override
  String get socialMedia => 'სოციალური მედია';

  @override
  String get months => 'თვეების';

  @override
  String get paymentMethodInfo => 'გადახდის მეთოდის ინფორმაცია';

  @override
  String get paymentMethodHint => 'აირჩიეთ ან დაამატეთ გადახდის მეთოდი';

  @override
  String get systemDeduction => 'სისტემის გამოქვითვა';

  @override
  String get popularFeed => 'პოპულარული არხი';

  @override
  String get discussionSearchHint => 'მოძებნეთ წიგნი, თემა ან თეგი...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ნახეთ $count პასუხი',
      one: 'ნახეთ 1 პასუხი',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ამბავი',
      one: '1 ამბავი',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'შეამოწმეთ \'$name\' სია! შეიცავს $name მოთხრობებს.';
  }

  @override
  String get sharePost => 'გააზიარეთ';

  @override
  String get noDiscussions => 'აქ სიჩუმე. დაარღვიე სიჩუმე!';

  @override
  String get social => 'სოციალური';

  @override
  String get system => 'სისტემა';

  @override
  String get notificationsTitle => 'შეტყობინებები';

  @override
  String get unblockUser => 'განბლოკვა';

  @override
  String get charactersLabel => 'პერსონაჟები';

  @override
  String get today => 'დღეს';

  @override
  String get startDiscussion => 'დისკუსიის დაწყება';

  @override
  String get reportPost => 'მოხსენება';

  @override
  String get legalSection => 'იურიდიული';

  @override
  String get noTrending => 'ჯერ არ არის ტენდენცია';

  @override
  String get amount => 'თანხა';

  @override
  String get invalidFeaturedCleared =>
      'არასწორი გამორჩეული შენატანები გაწმენდილია.';

  @override
  String get blockConfirmation =>
      'დარწმუნებული ხართ, რომ გსურთ ამ მომხმარებლის დაბლოკვა?';

  @override
  String get recommendationsForYou => 'რეკომენდაციები თქვენთვის';

  @override
  String get noRecommendations => 'ჯერ არ არის რეკომენდაციები.';

  @override
  String get noStoriesFound => 'მოთხრობები არ მოიძებნა.';

  @override
  String get users => 'მომხმარებლები';

  @override
  String get searchForUsers => 'ჩაწერეთ მომხმარებლების საძიებლად...';

  @override
  String get noUsersFound => 'მომხმარებელი ვერ მოიძებნა.';

  @override
  String get requests => 'ითხოვს';

  @override
  String get matches => 'მატჩები';

  @override
  String get noMatchesYet => 'ჯერ მატჩები არ არის.';

  @override
  String get selected => 'შერჩეული';

  @override
  String get mostLikedChapter => 'ყველაზე პოპულარული თავი';

  @override
  String get cantMessage => 'შეტყობინების გაგზავნა შეუძლებელია';

  @override
  String get copy => 'კოპირება';

  @override
  String get addSection => 'განყოფილების დამატება';

  @override
  String get popularTags => 'პოპულარული ტეგები';

  @override
  String get writerStats => 'მწერლის სტატისტიკა';

  @override
  String get mustLogin => 'თქვენ უნდა შეხვიდეთ';

  @override
  String get readyToExploreWorld => 'მზად ხართ ახალი სამყაროების შესასწავლად?';

  @override
  String get viewWorld => 'სამყაროს ნახვა';

  @override
  String get resume => 'რეზიუმე';

  @override
  String get finish => 'დასრულება';

  @override
  String get tags => 'ტეგები';

  @override
  String get adultContentWarning => 'ზრდასრულთა კონტენტის გაფრთხილება (18+)';

  @override
  String get freeChapters => 'უფასო თავები';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'პროფ';

  @override
  String get user => 'მომხმარებელი';

  @override
  String get photoSent => '📸 ფოტო გამოგზავნილია';

  @override
  String get photoMessage2 => '📸 ფოტო';

  @override
  String get contentLoadError => 'შეცდომა კონტენტის ჩატვირთვისას.';

  @override
  String get paymentError => 'გადახდის შეცდომა';

  @override
  String get errorGeneric => 'შეცდომა';

  @override
  String get storyLanguage => 'მოთხრობის ენა';

  @override
  String get contentLanguagePref => 'კონტენტის ენის უპირატესობა';

  @override
  String get contentLangDesc =>
      'რომელი ენის კონტენტის ნახვას ისურვებდით კვლევის გვერდზე?';

  @override
  String get contentSection => 'შინაარსი';

  @override
  String get chinese => 'ჩინური';

  @override
  String get hindi => 'ჰინდი';

  @override
  String get portuguese => 'პორტუგალიური';

  @override
  String get japanese => 'იაპონური';

  @override
  String get arabic => 'არაბული';

  @override
  String get korean => 'კორეული';

  @override
  String get sendFeedback => 'გამოხმაურების გაგზავნა';

  @override
  String get feedbackPlaceholder =>
      'დაწერეთ შეცდომა, წინადადება ან საჩივარი...';

  @override
  String get feedbackSent => 'შეტყობინება გაიგზავნა!';

  @override
  String get noFeedback => 'ჯერ არ არის შეტყობინებები.';

  @override
  String get writeReply => 'დაწერეთ თქვენი პასუხი...';

  @override
  String get replySent => 'პასუხი გაგზავნილია!';

  @override
  String get systemAndFeedback => 'სისტემა';

  @override
  String get signature => 'ხელმოწერა';

  @override
  String get codexTeam => 'CODEX გუნდი';

  @override
  String get feedbackTitle => 'კავშირი';

  @override
  String get feedbackSubtitle => 'ჩვენ გვსურს მოვისმინოთ თქვენგან!';

  @override
  String get feedbackHint => 'დაწერეთ თქვენი გამოხმაურება აქ...';

  @override
  String get feedbackError =>
      'გამოხმაურება ვერ გაიგზავნა. გთხოვთ, სცადოთ მოგვიანებით.';

  @override
  String get feedbackTypeLabel => 'უკუკავშირის ტიპი';

  @override
  String get bugReport => 'შეცდომის ანგარიში';

  @override
  String get featureRequest => 'ფუნქციის მოთხოვნა';

  @override
  String get generalFeedback => 'ზოგადი კავშირი';

  @override
  String get selectFeedbackType => 'აირჩიეთ გამოხმაურების ტიპი';

  @override
  String get feedbackTypeRequired => 'საჭიროა უკუკავშირის ტიპი.';

  @override
  String get yourMessage => 'თქვენი შეტყობინება';

  @override
  String get adminReply => 'ადმინისტრატორის პასუხი';

  @override
  String get waitingForReply => 'ველოდები პასუხს...';

  @override
  String get updateAvailableTitle => 'ახალი განახლება ხელმისაწვდომია!';

  @override
  String get updateAvailableDesc =>
      'ჩამოტვირთეთ განახლება უკეთესი გამოცდილებისა და ახალი ფუნქციებისთვის.';

  @override
  String get updateRequiredDesc =>
      'თქვენ უნდა დააინსტალიროთ ეს განახლება აპის გამოყენების გასაგრძელებლად.';

  @override
  String get updateNowButton => 'განაახლეთ ახლა';

  @override
  String get updateLaterButton => 'მოგვიანებით';

  @override
  String get updateRequiredWarning => 'ეს განახლება საჭიროა';

  @override
  String get tutorialHomeWalletTitle => 'საფულე და მაღაზია';

  @override
  String get tutorialHomeWalletDesc =>
      'იხილეთ თქვენი Codex Coin ბალანსი და შეიძინეთ ახალი მონეტები მაღაზიიდან.';

  @override
  String get tutorialHomeNotificationsTitle => 'შეტყობინებები';

  @override
  String get tutorialHomeNotificationsDesc =>
      'მიიღეთ მყისიერი შეტყობინებები თქვენი ისტორიებისა და ახალი მიმდევრების შესახებ.';

  @override
  String get tutorialHomeChatTitle => 'შეტყობინებები';

  @override
  String get tutorialHomeChatDesc =>
      'შეტყობინება სხვა მწერლებსა და მკითხველებს.';

  @override
  String get tutorialHomeForumTitle => 'ფორუმი და დისკუსია';

  @override
  String get tutorialHomeForumDesc =>
      'გამოიყენეთ აქ საზოგადოებასთან ურთიერთობისთვის და თემების განსახილველად.';

  @override
  String get tutorialHomeWriteTitle => 'დაწერეთ ამბავი';

  @override
  String get tutorialHomeWriteDesc =>
      'დააწკაპუნეთ ამ ღილაკზე, რათა შექმნათ თქვენი საკუთარი ამბავი და გამოაცხადოთ იგი მსოფლიოსათვის.';

  @override
  String get tutorialHomeProfileTitle => 'ჩემი პროფილი';

  @override
  String get tutorialHomeProfileDesc =>
      'გადადით აქ თქვენი ისტორიების და პროფილის პარამეტრების სამართავად.';

  @override
  String get tutorialHomeMatchTitle => 'მწერლის მატჩი';

  @override
  String get tutorialHomeMatchDesc =>
      'გამოიყენეთ ეს ღილაკი ახალი მწერლების აღმოსაჩენად და შესატყვისად! ვცადოთ.';

  @override
  String get tutorialChatNewMsgTitle => 'ახალი შეტყობინება';

  @override
  String get tutorialChatNewMsgDesc => 'დაიწყეთ ახალი ჩატი აქედან.';

  @override
  String get tutorialChatSearchTitle => 'ძიება';

  @override
  String get tutorialChatSearchDesc => 'მოძებნეთ თქვენს არსებულ ჩეთებში.';

  @override
  String get tutorialProfileEditTitle => 'პროფილის რედაქტირება';

  @override
  String get tutorialProfileEditDesc =>
      'განაახლეთ თქვენი ბიო, მომხმარებლის სახელი და პროფილის ფოტოები აქ.';

  @override
  String get tutorialProfileSettingsTitle => 'პარამეტრები';

  @override
  String get tutorialProfileSettingsDesc =>
      'აქ მართეთ აპის პარამეტრები, კონფიდენციალურობის პარამეტრები და თემა.';

  @override
  String get tutorialSearchTitle => 'ყოვლისმომცველი ძებნა';

  @override
  String get tutorialSearchDesc =>
      'მოძებნეთ სიუჟეტის სახელი, ავტორი ან საკვანძო სიტყვები.';

  @override
  String get tutorialSearchCategoriesTitle => 'კატეგორიები';

  @override
  String get tutorialSearchCategoriesDesc =>
      'გაფილტრეთ ისტორიები თქვენთვის საინტერესო ჟანრების არჩევით.';

  @override
  String get tutorialDiscussionTitle => 'დისკუსიის თემები';

  @override
  String get tutorialDiscussionDesc =>
      'იხილეთ მიმდინარე დისკუსიები, სადაც შეგიძლიათ საზოგადოებასთან ურთიერთობა.';

  @override
  String get tutorialDiscussionAddTitle => 'გახსენი ახალი თემა';

  @override
  String get tutorialDiscussionAddDesc =>
      'გამოიყენეთ ეს ღილაკი საკუთარი სადისკუსიო თემის დასაწყებად.';

  @override
  String get tutorialCoinPackagesTitle => 'კოდექსის მონეტების პაკეტები';

  @override
  String get tutorialCoinPackagesDesc =>
      'მიიღეთ მონეტები ორიგინალურ მოთხრობებზე წვდომისთვის და მწერლების მხარდასაჭერად.';

  @override
  String get tutorialCoinFreeTitle => 'უფასო მონეტა';

  @override
  String get tutorialCoinFreeDesc =>
      'იშოვე უფასო მონეტები რეკლამების ყურებით ან ყოველდღიური ბონუსებით.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'რანგის ფილტრები';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'იხილეთ ყოველკვირეული, ყოველთვიური ან ყველა დროის საუკეთესოები.';

  @override
  String get tutorialLeaderboardListTitle => 'პოდიუმი';

  @override
  String get tutorialLeaderboardListDesc =>
      'აღმოაჩინეთ აპის ყველაზე პოპულარული მწერლები და ისტორიები.';

  @override
  String get tutorialCreateStoryCoverTitle => 'მოთხრობის ყდა';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'ატვირთეთ გასაოცარი ყდის ფოტო, რომ შთაბეჭდილება მოახდინოს მკითხველზე.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'მოთხრობის დეტალები';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'განსაზღვრეთ თქვენი ამბავი სათაურის, რეზიუმესა და ჟანრების დაყენებით.';

  @override
  String get tutorialWriteStatsTitle => 'მწერლის სტატისტიკა';

  @override
  String get tutorialWriteStatsDesc =>
      'თვალყური ადევნეთ თქვენი ისტორიების წაკითხულებს, მოწონებებს და მიმდევრებს აქ.';

  @override
  String get tutorialWriteCreateTitle => 'შექმენით ახალი ამბავი';

  @override
  String get tutorialWriteCreateDesc =>
      'გაათავისუფლე შენი ფანტაზია! გამოიყენეთ ეს ღილაკი ახალი მოთხრობის დასაწყებად.';

  @override
  String get tutorialReadingSettingsTitle => 'გარეგნობის პარამეტრები';

  @override
  String get tutorialReadingSettingsDesc =>
      'დაარეგულირეთ შრიფტის ზომა, ტიპი და ფონის ფერი, როგორც გსურთ.';

  @override
  String get tutorialReadingTtsTitle => 'ხმის კითხვა';

  @override
  String get tutorialReadingTtsDesc =>
      'გსურთ მოისმინოთ ამბავი? დაიწყეთ ხმის კითხვა ამ ღილაკით.';

  @override
  String get tutorialReadingLikeTitle => 'მოიწონეთ და დააკომენტარეთ';

  @override
  String get tutorialReadingLikeDesc =>
      'მოიწონეთ სიუჟეტი ავტორის მხარდასაჭერად და გააზიარეთ აზრები კომენტარებში.';

  @override
  String get tutorialMatchCardTitle => 'მწერლის ბარათები';

  @override
  String get tutorialMatchCardDesc =>
      'იხილეთ მწერლების პროფილები და პოპულარული ისტორიები აქ.';

  @override
  String get tutorialMatchLikeTitle => 'მოსწონს';

  @override
  String get tutorialMatchLikeDesc =>
      'გადაფურცლეთ მარჯვნივ ან დააჭირეთ ამ ღილაკს მწერლის მოსაწონებლად.';

  @override
  String get tutorialMatchDislikeTitle => 'საშვი';

  @override
  String get tutorialMatchDislikeDesc =>
      'გადაფურცლეთ მარცხნივ ან დააჭირეთ ამ ღილაკს თუ არ გაინტერესებთ.';

  @override
  String get tutorialMatchSuperLikeTitle => 'სუპერ მოწონება';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'ბევრი მომეწონა? სუპერ მოწონება ყურადღების მიქცევისთვის!';

  @override
  String get tutorialSkip => 'გამოტოვება';

  @override
  String get tutorialContinueReadingTitle => 'განაგრძეთ კითხვა';

  @override
  String get tutorialContinueReadingDesc =>
      'განაგრძეთ თქვენი ისტორიები იქიდან, სადაც შეჩერდით.';

  @override
  String get tutorialStoryCardsTitle => 'მოთხრობის ბარათები';

  @override
  String get tutorialStoryCardsDesc =>
      'შეეხეთ წაკითხვის დასაწყებად ან დეტალების სანახავად.';

  @override
  String get tutorialLibraryTitle => 'შენი ბიბლიოთეკა';

  @override
  String get tutorialLibraryDesc =>
      'წვდომა იქონიეთ თქვენს შენახულ ისტორიებზე, ჩამოტვირთვებზე და საკითხავ სიებზე.';

  @override
  String get tutorialMenuSettingsTitle => 'მენიუ და პარამეტრები';

  @override
  String get tutorialMenuSettingsDesc =>
      'იპოვეთ პარამეტრები, თემის ვარიანტები, ლიდერბორდი და სხვა ამ მენიუში.';

  @override
  String get tutorialWelcomeTitle => 'კეთილი იყოს თქვენი მობრძანება Codex-ში!';

  @override
  String get tutorialWelcomeDesc =>
      'წარმოგიდგენთ აპლიკაციას. შეეხეთ ნებისმიერ ადგილას ტურის გასაგრძელებლად ან გამოტოვებისთვის.';

  @override
  String get totalLabel => 'სულ';

  @override
  String get reactionsLabel => 'რეაქციები';

  @override
  String get voiceNotesLabel => 'ხმოვანი შენიშვნები';

  @override
  String get recordLabel => 'ჩანაწერი';

  @override
  String get noVoiceNotes => 'ხმოვანი ჩანაწერები ჯერ არ არის';

  @override
  String get firstVoiceNotePrompt => 'დატოვე პირველი ხმოვანი შენიშვნა!';

  @override
  String get microphonePermissionRequired => 'საჭიროა მიკროფონის ნებართვა';

  @override
  String get saveVoiceNote => 'ხმოვანი შენიშვნის შენახვა';

  @override
  String paragraphRecordingLabel(int index) {
    return 'ხმის ჩაწერა აბზაცისთვის $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'მაქსიმალური $time';
  }

  @override
  String get startRecordingPrompt => 'შეეხეთ ღილაკს ჩაწერის დასაწყებად';

  @override
  String get voiceNoteUploadError => 'ხმოვანი შენიშვნის ატვირთვა ვერ მოხერხდა';

  @override
  String get report => 'მოხსენება';

  @override
  String get podcastStudio => 'პოდკასტის სტუდია';

  @override
  String get soundEffects => 'ხმის ეფექტები';

  @override
  String get startNarrationPrompt =>
      'შეეხეთ ჩაწერის ღილაკს, რათა დაიწყოთ თხრობა თავის';

  @override
  String get narrationUploading => 'მიმდინარეობს თხრობის ატვირთვა...';

  @override
  String get narrationUploadSuccess => 'წარმატებით აიტვირთა!';

  @override
  String get narrationUploadError => 'ატვირთვა ვერ მოხერხდა';

  @override
  String get selectNarration => 'აირჩიეთ თხრობა';

  @override
  String narratorLabel(String name) {
    return 'მთხრობელი: $name';
  }

  @override
  String get noNarrations => 'ჯერ არ არის გადმოცემები';

  @override
  String get firstNarrationPrompt => 'ჩაწერეთ პირველი აუდიო წიგნი!';

  @override
  String get pendingNarrationsEmpty => 'არ არის მომლოდინე თხრობები';

  @override
  String get approve => 'დამტკიცება';

  @override
  String get nowPlaying => 'ახლა თამაშობს';

  @override
  String get sleepTimer => 'ძილის ტაიმერი';

  @override
  String minutesLabel(int minutes) {
    return '$minutes წუთი';
  }

  @override
  String get endOfChapter => 'თავის დასასრული';

  @override
  String stopAfterMinutes(int minutes) {
    return 'გააჩერეთ $minutes წუთის შემდეგ';
  }

  @override
  String get newAudioChapter => 'ახალი აუდიო თავი';

  @override
  String get editAudioChapter => 'რედაქტირება თავი';

  @override
  String get recordingStatusLabel => 'ჩაწერა...';

  @override
  String get recordingCompleteLabel => 'ჩაწერა დასრულებულია';

  @override
  String get rerecordLabel => 'ხელახლა ჩაწერა';

  @override
  String get readyToRecordLabel => 'მზადაა ჩასაწერად';

  @override
  String get startRecordingActionLabel => 'შეეხეთ ღილაკს ჩაწერის დასაწყებად';

  @override
  String get storyFormat => 'მოთხრობის ფორმატი';

  @override
  String get writtenStory => 'დაწერილი ამბავი';

  @override
  String get writeText => 'დაწერეთ როგორც ტექსტი';

  @override
  String get audioStory => 'აუდიო ამბავი';

  @override
  String get recordAudio => 'ჩაწერა აუდიოს სახით';

  @override
  String get audioStoryInfo =>
      'თქვენ ჩაწერთ თქვენს ამბავს აუდიოს სახით. თქვენ შეგიძლიათ წაიკითხოთ თითოეული თავი მიკროფონით.';

  @override
  String get effectRain => 'წვიმა';

  @override
  String get effectThunder => 'ჭექა-ქუხილი';

  @override
  String get effectWind => 'ქარი';

  @override
  String get effectFire => 'ცეცხლი';

  @override
  String get effectOcean => 'ოკეანის ტალღები';

  @override
  String get effectBirds => 'ჩიტები';

  @override
  String get effectFootsteps => 'კვალდაკვალ';

  @override
  String get effectDoor => 'კარის გაღება';

  @override
  String get effectKnock => 'კარის კაკუნი';

  @override
  String get effectGlass => 'შუშის მსხვრევა';

  @override
  String get effectSuspense => 'შეჩერება';

  @override
  String get effectRomantic => 'რომანტიული';

  @override
  String get effectHappy => 'ბედნიერი';

  @override
  String get effectSad => 'სევდიანი';

  @override
  String get effectHorror => 'საშინელება';

  @override
  String get effectCrowd => 'ბრბო';

  @override
  String get effectCity => 'ქალაქი';

  @override
  String get effectForest => 'ტყე';

  @override
  String get anonymousLabel => 'ანონიმური';

  @override
  String get categoryNature => 'ბუნება';

  @override
  String get categoryAction => 'მოქმედება';

  @override
  String get categoryMusic => 'მუსიკა';

  @override
  String get categoryAmbience => 'ატმოსფერო';

  @override
  String get pleaseEnterChapterTitle => 'გთხოვთ, შეიყვანოთ თავის სათაური';

  @override
  String get pleaseRecordAudio => 'გთხოვთ ჩაწეროთ აუდიო';

  @override
  String get paragraph => 'პარაგრაფი';

  @override
  String get noPendingNarrations => 'არ არის მომლოდინე თხრობები';

  @override
  String effectsCount(int count) {
    return '$count ეფექტები';
  }

  @override
  String get studioGain => 'მოგება';

  @override
  String get studioReverb => 'რევერბ';

  @override
  String get studioNoiseReduction => 'ხმაურის შემცირება';

  @override
  String get micSettings => 'მიკროფონის პარამეტრები';

  @override
  String get waveform => 'ტალღის ფორმა';

  @override
  String get fromYourVoice => 'შენი ხმიდან';

  @override
  String get listenNow => 'მოუსმინე ახლა';

  @override
  String get minutes => 'წუთები';

  @override
  String get effectPiano => 'პიანინო';

  @override
  String get speed => 'სიჩქარე';

  @override
  String get likeVerb => 'მოსწონს';

  @override
  String get studioRecording => 'ჩაწერა';

  @override
  String get studioPaused => 'შეჩერდა';

  @override
  String get studioResume => 'რეზიუმე';

  @override
  String get studioStop => 'გაჩერდი';

  @override
  String get studioTrimStart => 'მორთვა დაწყება';

  @override
  String get studioTrimEnd => 'მორთვა დასასრული';

  @override
  String get studioDeleteSegment => 'სეგმენტის წაშლა';

  @override
  String get studioNoiseRemoval => 'ხმაურის მოცილება';

  @override
  String get studioAudioCleaning => 'აუდიო წმენდა';

  @override
  String get studioEffectsLibrary => 'ეფექტების ბიბლიოთეკა';

  @override
  String get authorNote => 'ავტორის შენიშვნა';

  @override
  String get listenAuthorNote => 'მოუსმინეთ ავტორის შენიშვნას';

  @override
  String get addToCollection => 'კოლექციაში დამატება';

  @override
  String get createCollection => 'შექმენით კოლექცია';

  @override
  String get collectionName => 'კოლექციის სახელი';

  @override
  String get myCollections => 'ჩემი კოლექციები';

  @override
  String get readyToRecord => 'მზადაა ჩასაწერად';

  @override
  String get script => 'სკრიპტი';

  @override
  String get autoScroll => 'ავტომატური გადახვევა';

  @override
  String get discardRecordingTitle => 'ჩაწერის გაუქმება';

  @override
  String get discardRecordingDesc => 'გაუქმება ჩანაწერის აღწერა';

  @override
  String get uploadSuccess => 'ატვირთვა წარმატებით დასრულდა';

  @override
  String uploadFailed(String error) {
    return 'ატვირთვა ვერ მოხერხდა';
  }

  @override
  String get narrationPublishedTitle => 'თხრობა გამოქვეყნდა';

  @override
  String get narrationPublishedDesc => 'თხრობა გამოქვეყნებულია აღწერა';

  @override
  String get micPermissionRequired => 'საჭიროა მიკროფონის ნებართვა';

  @override
  String get giftLabel => 'საჩუქრის ეტიკეტი';

  @override
  String get bookmark => 'სანიშნე';

  @override
  String get bookmarkAdded => 'სანიშნე დამატებულია';

  @override
  String get bookmarkRemoved => 'სანიშნე წაშლილია';

  @override
  String get selectGift => 'აირჩიეთ საჩუქარი';

  @override
  String giftSent(String name) {
    return 'საჩუქარი გაიგზავნა: $name';
  }

  @override
  String get premiumListening => 'პრემიუმ მოსმენა';

  @override
  String get noCollectionsYet => 'კოლექციები ჯერ არ არის.';

  @override
  String get createFirstCollection => 'შექმენი შენი პირველი კოლექცია!';

  @override
  String storiesCount(int count) {
    return '$count მოთხრობები';
  }

  @override
  String get addedToCollection => 'დაემატა კოლექციას';

  @override
  String get removedFromCollection => 'ამოღებულია კოლექციიდან';

  @override
  String get reviewRecording => 'განხილვის ჩანაწერი';

  @override
  String get rerecord => 'ხელახლა ჩაწერა';

  @override
  String get exitRecordingTitle => 'ჩაწერიდან გასვლა';

  @override
  String get exitRecordingMessage => 'ჩაწერის შეტყობინების გასვლა';

  @override
  String get effectAdded => 'დამატებულია ეფექტი';

  @override
  String get cutRegions => 'რეგიონების გაჭრა';

  @override
  String get recording => 'ჩაწერა';

  @override
  String get ready => 'მზადაა';

  @override
  String get voiceNote => 'ხმოვანი შენიშვნა';

  @override
  String get ecoCancellation => 'ეკო გაუქმება';

  @override
  String get audioCompression => 'აუდიო შეკუმშვა';

  @override
  String get scriptReading => 'კითხვა';

  @override
  String get scriptWriting => 'წერა';

  @override
  String get scriptWritingHint => 'სკრიპტის წერის მინიშნება';

  @override
  String get enterScriptHint => 'შეიყვანეთ სკრიპტის მინიშნება';

  @override
  String get audioEditor => 'აუდიო რედაქტორი';

  @override
  String get trimAudio => 'აუდიოს მორთვა';

  @override
  String get audioEffects => 'აუდიო ეფექტები';

  @override
  String get fadeEffects => 'გაქრობის ეფექტები';

  @override
  String get backgroundMusic => 'ფონის მუსიკა';

  @override
  String get noiseReduction => 'ხმაურის შემცირება';

  @override
  String get bassBoost => 'ბასის გაძლიერება';

  @override
  String get reverb => 'რევერბ';

  @override
  String get duration => 'ხანგრძლივობა';

  @override
  String get applyChanges => 'ცვლილებების გამოყენება';

  @override
  String get bgMusicRain => 'წვიმა';

  @override
  String get bgMusicForest => 'ტყე';

  @override
  String get bgMusicPiano => 'ფორტეპიანო';

  @override
  String get bgMusicLofi => 'ლოფი';

  @override
  String get bgMusicOcean => 'ოკეანე';

  @override
  String get bgMusicCafe => 'კაფე';

  @override
  String get equalizer => 'ექვალაიზერი';

  @override
  String get bass => 'ბასი';

  @override
  String get treble => 'ტრიბლი';

  @override
  String get reset => 'გადატვირთვა';

  @override
  String get addBookmark => 'დაამატეთ სანიშნე';

  @override
  String get bookmarks => 'სანიშნეები';

  @override
  String get noBookmarks => 'სანიშნეები ჯერ არ არის.';

  @override
  String get downloadForOffline => 'ჩამოტვირთეთ ხაზგარეშე';

  @override
  String get downloading => 'მიმდინარეობს ჩამოტვირთვა...';

  @override
  String get deleteDownload => 'ჩამოტვირთვის წაშლა';

  @override
  String get deleteDownloadConfirm => 'ჩამოტვირთვის წაშლა დაადასტურეთ';

  @override
  String get shareAtTime => 'გააზიარე დრო';

  @override
  String get searchWord => 'საძიებო სიტყვა';

  @override
  String get chapterTitle => 'თავის სათაური';

  @override
  String get apply => 'მიმართვა';

  @override
  String get maxDistance => 'მაქსიმალური მანძილი';

  @override
  String get defaultUserName => 'მომხმარებელი';

  @override
  String get insufficientCoinsForSuperLike =>
      'არასაკმარისი მონეტები რედაქტორის არჩევანისთვის!';

  @override
  String get km => 'კმ';

  @override
  String get storyNotFound => 'ამბავი ვერ მოიძებნა';

  @override
  String get continueListening => 'განაგრძეთ მოსმენა';

  @override
  String get continueReadingPrefix => 'სად დატოვეთ:';

  @override
  String get startListening => 'დაიწყეთ მოსმენა';

  @override
  String get minutesAbbr => 'წთ';

  @override
  String get audioNote => 'აუდიო შენიშვნა';

  @override
  String get commentAction => 'კომენტარი';

  @override
  String get commentNotificationTitle => 'ახალი კომენტარი თქვენს ისტორიაზე! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username დატოვა კომენტარი ციტატაზე: \"$username\"';
  }

  @override
  String get tokenError => 'ჟეტონის ინფორმაცია მიუწვდომელია.';

  @override
  String get socialLikeNotifTitle => 'ახალი Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name მოეწონა შენი პოსტი: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'ახალი პასუხი';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name უპასუხა თქვენს პოსტს: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'ციტირებული';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name ციტირებდა თქვენს პოსტს: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'ხელახლა გამოქვეყნდა';

  @override
  String socialRepostNotifBody(String name) {
    return '$name ხელახლა გამოაქვეყნა თქვენი პოსტი.';
  }

  @override
  String get codexCoinRateTR => '1 Codex მონეტა = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 კოდექსის მონეტა = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'თანხა CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'მენეჯმენტი და პარამეტრები';

  @override
  String get loginRequired => 'გთხოვთ შეხვიდეთ';

  @override
  String get noDrafts => 'მონახაზები ვერ მოიძებნა.';

  @override
  String get defaultShareText => 'ციტატა კოდექსის ისტორიებიდან...';

  @override
  String get requiredField => 'ეს ველი აუცილებელია';

  @override
  String get passwordMismatch => 'პაროლები არ ემთხვევა';

  @override
  String get other => 'სხვა';

  @override
  String get postUpdated => 'პოსტი განახლებულია!';

  @override
  String get commentDeleted => 'კომენტარი წაიშალა!';

  @override
  String get editComment => 'კომენტარის რედაქტირება';

  @override
  String get commentUpdated => 'კომენტარი განახლებულია!';

  @override
  String get userBlockedYou => 'ამ მომხმარებელმა დაგიბლოკათ';

  @override
  String get unblock => 'განბლოკვა';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'აქტიური';

  @override
  String get premiumFeatureNoAds => 'გამოცდილება რეკლამის გარეშე';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex მონეტა ყოველთვიურად';

  @override
  String get premiumFeatureBadge => 'ექსკლუზიური პრემიუმ ბეჯი';

  @override
  String premiumExpiryDate(String date) {
    return 'იწურება: $date';
  }

  @override
  String get purchaseButton => 'შეძენა';

  @override
  String get restorePurchases => 'შესყიდვების აღდგენა';

  @override
  String get coinPackageSubtitle => 'კოდექსის მონეტების პაკეტი';

  @override
  String get premiumActivated => 'პრემიუმ წევრობა გააქტიურებულია! 🎉';

  @override
  String get giftReceivedTitle => 'მიღებული საჩუქარი! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName-მა გამოგიგზავნა $senderName მონეტები \'$senderName\'-ისთვის!';
  }

  @override
  String get giftSentTitle => 'საჩუქრის გაგზავნა ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'თქვენ გაუგზავნეთ $amount მონეტები ავტორს $amount.';
  }

  @override
  String get premiumActiveTitle => 'პრემიუმ აქტიური! 🌟';

  @override
  String get premiumActiveBody =>
      'თქვენი Codex Premium წევრობა წარმატებით გააქტიურდა. მადლობა!';

  @override
  String get coinsLoadedTitle => 'მონეტები ჩაიტვირთა 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount მონეტები დაემატა თქვენს ანგარიშს. ბედნიერი კითხვა!';
  }

  @override
  String get editorsChoiceDesc => 'აუცილებლად წასაკითხი, აუცილებლად შეამოწმეთ';

  @override
  String get channels => 'არხები';

  @override
  String get createChannel => 'არხის შექმნა';

  @override
  String get channelDesc => 'აღწერა';

  @override
  String get channelNameHint => 'მაგ: წიგნის კლუბი';

  @override
  String get joinChannel => 'შეუერთდი არხს';

  @override
  String get channelMembers => 'წევრები';

  @override
  String get noChannels => 'არხები ჯერ არ არის. შექმენი ერთი!';

  @override
  String get createChannelTitle => 'არხის შექმნა';

  @override
  String get noPinnedMessages => 'არ არის ჩამაგრებული შეტყობინებები.';

  @override
  String pinnedBy(String senderName) {
    return 'ჩამაგრებულია $senderName-ის მიერ';
  }

  @override
  String slowModeActive(int seconds) {
    return 'ნელი რეჟიმი აქტიურია. გთხოვთ დაელოდოთ ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'მიმდინარეობს მედიის ატვირთვა...';

  @override
  String get shareImage => 'სურათის გაზიარება';

  @override
  String get shareVideo => 'გააზიარეთ ვიდეო';

  @override
  String get camera => 'კამერა';

  @override
  String get moderationSettings => 'მოდერაციის პარამეტრები';

  @override
  String get slowMode => 'ნელი რეჟიმი';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s ლოდინის დრო შეტყობინებებს შორის';
  }

  @override
  String get selectDuration => 'აირჩიეთ ხანგრძლივობა';

  @override
  String userMutedFor(String duration) {
    return 'მომხმარებელი დადუმებულია $duration-ისთვის';
  }

  @override
  String get myProfile => 'ჩემი პროფილი';

  @override
  String get promoteToAdmin => 'დაწინაურება ადმინისტრატორში';

  @override
  String get demoteAdmin => 'ადმინისტრატორის წაშლა';

  @override
  String get muteUser => 'დადუმება';

  @override
  String get kick => 'დარტყმა';

  @override
  String get ban => 'აკრძალვა';

  @override
  String get unpinMessage => 'შეტყობინების ჩამაგრების მოხსნა';

  @override
  String get pinMessage => 'დამაგრება შეტყობინება';

  @override
  String welcomeToRoom(String roomName) {
    return 'კეთილი იყოს თქვენი მობრძანება # $roomName ოთახში!';
  }

  @override
  String get startConversation => 'დაიწყეთ საუბარი.';

  @override
  String get typeToSearch => 'ჩაწერეთ საძიებლად';

  @override
  String noResultsFor(String query) {
    return 'შედეგი არ არის \"$query\"-ისთვის';
  }

  @override
  String get changePassword => 'პაროლის შეცვლა';

  @override
  String get oldPassword => 'ძველი პაროლი';

  @override
  String get newPassword => 'ახალი პაროლი';

  @override
  String get passwordRequired => 'საჭიროა პაროლი';

  @override
  String get incorrectPassword => 'არასწორი პაროლი';

  @override
  String get passwordUpdated => 'პაროლი წარმატებით განახლდა';

  @override
  String enterRoomPassword(String roomName) {
    return 'შეიყვანეთ პაროლი #$roomName-ისთვის';
  }

  @override
  String get textChannels => 'ტექსტური არხები';

  @override
  String get createTextChannel => 'შექმენით ტექსტური არხი';

  @override
  String get textChannel => 'ტექსტური არხი';

  @override
  String get lockedChannel => 'ჩაკეტილი არხი (დაშიფრული)';

  @override
  String get editChannel => 'არხის რედაქტირება';

  @override
  String get channelDescription => 'არხის აღწერა';

  @override
  String get members => 'წევრები';

  @override
  String get online => 'ონლაინ';

  @override
  String get offline => 'ხაზგარეშე';

  @override
  String get owner => 'მფლობელი';

  @override
  String get admin => 'ადმინ';

  @override
  String slowModeDesc(int seconds) {
    return 'წევრებს შეუძლიათ გაგზავნონ შეტყობინება ყოველ $seconds წამში.';
  }

  @override
  String get channelCreated => 'არხი წარმატებით შეიქმნა';

  @override
  String get channelDeleted => 'არხი წაიშალა';

  @override
  String get deleteChannelConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ ამ არხის წაშლა? გაუქმება შეუძლებელია.';

  @override
  String get leaveChannelConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ ამ არხის დატოვება?';

  @override
  String get messagePinned => 'შეტყობინება ჩამაგრებულია';

  @override
  String get messageUnpinned => 'შეტყობინება მოხსნილია';

  @override
  String get searchChannels => 'არხების ძიება';

  @override
  String get searchMembers => 'წევრების ძებნა';

  @override
  String get noMembers => 'წევრები ვერ მოიძებნა';

  @override
  String get gallery => 'გალერეა';

  @override
  String get copyText => 'ტექსტის კოპირება';

  @override
  String get readingListCreated => 'შეიქმნა საკითხავი სია';

  @override
  String get readingListDeleted => 'წაკითხვის სია წაშლილია';

  @override
  String get addToReadingList => 'წაკითხვის სიაში დამატება';

  @override
  String get createReadingList => 'შექმენით საკითხავი სია';

  @override
  String get publicList => 'საჯარო';

  @override
  String get privateList => 'პირადი სია';

  @override
  String get emptyReadingList => 'ეს საკითხავი სია ცარიელია';

  @override
  String get join => 'შეუერთდი';

  @override
  String get required => 'საჭირო';

  @override
  String get closeSearch => 'დახურეთ ძებნა';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'შეამოწმეთ საკითხავი სია \'$listName\' მე გავაკეთე Codex-ზე! შეიცავს $listName დიდ ისტორიებს.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'ჩემი კოდექსის საკითხავი სია: $listName';
  }

  @override
  String get noReadingListsCreated => 'თქვენ ჯერ არ შეგიქმნიათ სიები.';

  @override
  String get noPublicReadingLists =>
      'ამ მომხმარებლისთვის საჯარო სიები არ არის.';

  @override
  String get untitledCollection => 'უსათაურო კოლექცია';

  @override
  String get shareList => 'გაზიარების სია';

  @override
  String get addMembers => 'წევრების დამატება';

  @override
  String get broadcastChannel => 'სამაუწყებლო არხი';

  @override
  String get broadcastRoom => 'სამაუწყებლო ოთახი';

  @override
  String get onlyAdminsCanPostInRoom =>
      'ამ ოთახში გამოქვეყნება მხოლოდ ადმინისტრატორებს შეუძლიათ.';

  @override
  String get roomCapacity => 'ოთახის მოცულობა';

  @override
  String get unlimited => 'შეუზღუდავი';

  @override
  String usersCount(int count) {
    return '$count მომხმარებლები';
  }

  @override
  String get roomFull => 'სავსე ოთახი';

  @override
  String get joinRoom => 'შეუერთდი ოთახს';

  @override
  String chapterAge(String age) {
    return 'თავი $age';
  }

  @override
  String get synopsis => 'სინოფსისი';

  @override
  String get nextBook => 'შემდეგი წიგნი';

  @override
  String get currentlyReading => 'ამჟამად კითხულობს';

  @override
  String get editorsChoiceAction => 'რედაქტორის არჩევანი';

  @override
  String matchScore(int score) {
    return '%$score მატჩი';
  }

  @override
  String get nearby => 'ახლომახლო';

  @override
  String get editMatchProfile => 'მატჩის პროფილის რედაქტირება';

  @override
  String get photosMax5 => 'ფოტოები (მაქს. 6)';

  @override
  String get booksReadCount => 'წაკითხული წიგნები';

  @override
  String get favoriteBook => 'საყვარელი წიგნი';

  @override
  String get top10Books => 'საყვარელი წიგნები';

  @override
  String get bookLabel => 'წიგნი';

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
  String get publishedANewStory => 'გამოაქვეყნა ახალი ამბავი';

  @override
  String get publishedANewChapter => 'გამოაქვეყნა ახალი თავი';

  @override
  String get codexChatTitle => 'ჩატი Codex-თან';

  @override
  String get codexChatSubtitle => 'ჩატი პერსონაჟებთან';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'კოდექსის მომზადება...';

  @override
  String get codexActivate => 'გააქტიურეთ Codex';

  @override
  String get codexLoadingInfo =>
      'Codex ძრავის ჩამოტვირთვა (~2.5 GB). ეს არის ერთჯერადი პროცესი სრულად ოფლაინ გამოყენებისთვის.';

  @override
  String get codexFirstTimeInfo =>
      'ამ პერსონაჟთან სასაუბროდ, მე უნდა გადმოვწერო Codex-ის ძრავა თქვენს ტელეფონში (~2,5 GB). ჩამოტვირთვის შემდეგ, ის მუშაობს 100% ოფლაინში.';

  @override
  String get stopDownload => 'ჩამოტვირთვის შეჩერება';

  @override
  String get codexOfflineSupport =>
      'ჩამოტვირთვის შემდეგ ინტერნეტი არ არის საჭირო';

  @override
  String get poweredByCodex => 'Powered by Codex';

  @override
  String get aboutCodex => 'კოდექსის შესახებ';

  @override
  String get codexDescription =>
      'Codex არის საკუთრებაში არსებული AI ძრავა, რომელიც შეიქმნა სპეციალურად Codex Story-სთვის. ყველა დამუშავება ხდება პირდაპირ თქვენს მოწყობილობაზე.';

  @override
  String get codexLabelEngine => '🚀 ძრავი';

  @override
  String get codexLabelPrivacy => '🔒 კონფიდენციალურობა';

  @override
  String get codexLabelInternet => '🌐 ინტერნეტი';

  @override
  String get codexLabelChat => '💬 ჩატი';

  @override
  String get codexStatusUnlimitedChat => 'შეუზღუდავი შეტყობინებები';

  @override
  String get codexStatusPrivacyInfo =>
      'მონაცემები არასოდეს ტოვებს მოწყობილობას';

  @override
  String get codexStatusNoInternet => 'არ არის საჭირო (სრულიად ხაზგარეშე)';

  @override
  String get codexStatusCheckingDevice =>
      'მიმდინარეობს მოწყობილობის შემოწმება...';

  @override
  String get codexStatusCheckingModel => 'მოდელის ფაილის შემოწმება...';

  @override
  String get codexStatusLoadingContext =>
      'იტვირთება თავები და პერსონაჟების კონტექსტი...';

  @override
  String get codexStatusStartingSession => 'პერსონაჟების სესიის დაწყება...';

  @override
  String get codexToChatWith => 'სასაუბროდ';

  @override
  String codexChatHint(String characterName) {
    return 'ისაუბრეთ $characterName-თან...';
  }

  @override
  String get codexModelNotReady =>
      'მოდელის ფაილი ვერ მოიძებნა. გთხოვთ გადმოწეროთ ჯერ.';

  @override
  String get storyWorldTitle => 'მოთხრობის სამყარო';

  @override
  String get charactersTab => 'პერსონაჟები';

  @override
  String get glossaryTab => 'ლექსიკონი';

  @override
  String get timelineTab => 'ვადები';

  @override
  String get factionsTab => 'ფრაქციები';

  @override
  String get worldMapTab => 'მსოფლიო რუკა';

  @override
  String get relationMapTab => 'ურთიერთობის რუკა';

  @override
  String get factionName => 'ფრაქციის სახელი';

  @override
  String get factionMotto => 'დევიზი';

  @override
  String get factionMottoHint => 'მაგ: ერთიანობა ძალაა...';

  @override
  String get factionDescription => 'აღწერა';

  @override
  String get factionColor => 'ფერი';

  @override
  String get factionMembers => 'წევრები';

  @override
  String get addFaction => 'ფრაქციის დამატება';

  @override
  String get editFaction => 'ფრაქციის რედაქტირება';

  @override
  String get noFactionsYet => 'ჯერ არ არის დამატებული ფრაქციები.';

  @override
  String get selectMembers => 'აირჩიეთ წევრები';

  @override
  String memberCount(int count) {
    return '$count წევრები';
  }

  @override
  String get addRelation => 'კავშირის დამატება';

  @override
  String get editRelation => 'ურთიერთობის რედაქტირება';

  @override
  String get relationType => 'ტიპი';

  @override
  String get relationRomantic => '❤️ რომანტიული';

  @override
  String get relationEnemy => '⚔️ მტერი';

  @override
  String get relationFamily => '👨‍👩‍👧 ოჯახი';

  @override
  String get relationAlly => '🤝 მოკავშირე';

  @override
  String get relationRival => '🔥 მეტოქე';

  @override
  String get relationMentor => '🎓 მენტორი';

  @override
  String get relationBetrayal => '💔 ღალატი';

  @override
  String get relationServant => '🛡️ მოსამსახურე';

  @override
  String get relationPolitical => '🏛️ პოლიტიკური';

  @override
  String get relationMysterious => '❓ იდუმალი';

  @override
  String get relationDescription => 'აღწერა';

  @override
  String get relationStrength => 'ურთიერთობის სიძლიერე';

  @override
  String get relationDirection => 'მიმართულება';

  @override
  String get oneWay => 'ერთი გზა';

  @override
  String get twoWay => 'ორმხრივი';

  @override
  String get showAll => 'ყველა';

  @override
  String get connections => 'კავშირები';

  @override
  String get noRelationsYet =>
      'ჯერ არ არის დამატებული პერსონაჟების ურთიერთობა.';

  @override
  String get selectCharacter => 'აირჩიეთ პერსონაჟი';

  @override
  String get fromCharacter => 'დან';

  @override
  String get toCharacter => 'რომ';

  @override
  String get characterStatus => 'სტატუსი';

  @override
  String get statusAlive => 'ცოცხალი';

  @override
  String get statusDead => 'მკვდარი';

  @override
  String get statusMissing => 'დაკარგული';

  @override
  String get statusUnknown => 'უცნობი';

  @override
  String get firstAppearance => 'პირველი გამოჩენა';

  @override
  String get firstAppearanceHint => 'მაგ: თავი 3';

  @override
  String get personalityTraits => 'პიროვნების თვისებები';

  @override
  String get addTrait => 'დაამატეთ თვისება';

  @override
  String get traitName => 'თვისების სახელი';

  @override
  String get traitNameHint => 'მაგ: გამბედაობა';

  @override
  String get traitValue => 'მნიშვნელობა (1-10)';

  @override
  String get characterGallery => 'პერსონაჟების გალერეა';

  @override
  String get addImage => 'სურათის დამატება';

  @override
  String get characterProfile => 'პერსონაჟის პროფილი';

  @override
  String get worldMap => 'მსოფლიო რუკა';

  @override
  String get uploadMap => 'რუკის ატვირთვა';

  @override
  String get addPin => 'დაამატეთ პინი';

  @override
  String get editPin => 'პინის რედაქტირება';

  @override
  String get pinTitle => 'მდებარეობის სახელი';

  @override
  String get pinDescription => 'მდებარეობის აღწერა';

  @override
  String get noPinsYet => 'ქინძისთავები ჯერ არ არის დამატებული.';

  @override
  String get noMapYet => 'მსოფლიო რუკა ჯერ არ არის ატვირთული.';

  @override
  String get tapToAddPin => 'დააჭირეთ რუკას პინის დასამატებლად';

  @override
  String get authorControls => 'ავტორის კონტროლი';

  @override
  String get visibilitySettings => 'ხილვადობის პარამეტრები';

  @override
  String get hideItem => 'დამალვა';

  @override
  String get showItem => 'ჩვენება';

  @override
  String get spoilerProtection => 'სპოილერის დაცვა';

  @override
  String get visibleAfterChapter => 'ხილულია თავის შემდეგ';

  @override
  String get worldStats => 'მსოფლიო სტატისტიკა';

  @override
  String get hiddenItems => 'დამალული ნივთები';

  @override
  String get visibleItems => 'ხილული ნივთები';

  @override
  String get exploreWorld => 'გამოიკვლიეთ სამყარო';

  @override
  String get worldBuilding => 'მსოფლიო შენობა';

  @override
  String get noContentYet => 'კონტენტი ჯერ არ არის დამატებული.';

  @override
  String get writeToCreateStory => 'დაწერეთ მოთხრობის შესაქმნელად';

  @override
  String get recordToCreateStory => 'ჩაწერეთ სიუჟეტის შესაქმნელად';

  @override
  String get voiceNoteManagementDesc =>
      'თქვენს ამბავს თან ერთვის ხმოვანი ჩანაწერი. რის გაკეთებას ისურვებდით?';

  @override
  String get draftAutoLoaded => 'მონახაზი ავტომატურად ჩაიტვირთება';

  @override
  String get draftFound => 'ნაპოვნია მონახაზი';

  @override
  String get draftRestoreQuestion =>
      'თქვენ გაქვთ შენახული მონახაზი. გსურთ მისი ჩატვირთვა?';

  @override
  String get noDelete => 'არა, წაშალე';

  @override
  String get yesLoad => 'დიახ, ჩატვირთვა';

  @override
  String get selectHint => 'აირჩიეთ...';

  @override
  String get currentMembers => 'ამჟამინდელი წევრები';

  @override
  String get charactersCount => 'დაითვალეთ პერსონაჟები';

  @override
  String get wordCountLabel => 'სიტყვების დათვლა';

  @override
  String get overview => 'მიმოხილვა';

  @override
  String get analytics => 'ანალიტიკა';

  @override
  String get quickLook => 'სწრაფი ნახვა';

  @override
  String get likesNoun => 'მოსწონს';

  @override
  String get commentsNoun => 'კომენტარები';

  @override
  String get libraryNoun => 'ბიბლიოთეკა';

  @override
  String get authorNoteTab => 'ავტორის შენიშვნა';

  @override
  String get storyTip => 'მოთხრობის რჩევა';

  @override
  String get dashboardAuthorNoteDesc =>
      'დარწმუნდით, რომ თქვენი ყდის სურათი არის მაღალი ხარისხის. მკითხველი 40%-ით მეტს აჭერს მიმზიდველ გარეკანებს.';

  @override
  String get formatInteractive => 'ინტერაქტიული ამბავი';

  @override
  String get formatStandard => 'სტანდარტული';

  @override
  String get interactiveStoryDesc =>
      'შექმენით ინტერაქტიული მხატვრული ლიტერატურა განშტოებული ბილიკებით და სხვადასხვა დაბოლოებით, მკითხველის არჩევანის საფუძველზე.';

  @override
  String get standardStoryDesc =>
      'ტრადიციული ხაზოვანი კითხვის გამოცდილება დაწერილი თავ-თავი.';

  @override
  String get nodes => 'კვანძები';

  @override
  String get roadmap => 'საგზაო რუკა';

  @override
  String get howToWriteInteractive => 'როგორ დავწეროთ ინტერაქტიული ამბავი?';

  @override
  String get howToWriteStep1Title => 'შექმენით საწყისი კვანძი';

  @override
  String get howToWriteStep1Desc =>
      'პირველი კვანძი, რომელსაც დაამატებთ, ხდება სიუჟეტის შესვლის წერტილი.';

  @override
  String get howToWriteStep2Title => 'დაწერეთ მოთხრობის ტექსტი';

  @override
  String get howToWriteStep2Desc =>
      'დაწერეთ აბზაცები, რომლებსაც მკითხველი დაინახავს კვანძის შიგნით.';

  @override
  String get howToWriteStep3Title => 'დაამატეთ გადაწყვეტილების ვარიანტები';

  @override
  String get howToWriteStep3Desc =>
      'დაამატეთ ღილაკები, როგორიცაა \"გადადით მარცხნივ\", \"გადადით მარჯვნივ\" მკითხველისთვის.';

  @override
  String get howToWriteStep4Title => 'დააკავშირეთ კვანძები ერთად';

  @override
  String get howToWriteStep4Desc =>
      'აირჩიეთ რომელ კვანძში მივყავართ თითოეული გადაწყვეტილება.';

  @override
  String get howToWriteStep5Title => 'დააყენეთ ბოლო ქულები';

  @override
  String get howToWriteStep5Desc =>
      'მონიშნეთ კვანძები, სადაც ამბავი მთავრდება, როგორც \"ბოლო წერტილი\".';

  @override
  String get gotItClose => 'მივხვდი, დახურე';

  @override
  String get totalNodes => 'სულ კვანძები';

  @override
  String get endPoints => 'ბოლო ქულები';

  @override
  String get noChoiceNodes => 'არჩევანი არ არის';

  @override
  String get unlinkedOptions => 'გაუქმებულია';

  @override
  String get fullyLinked => 'სრულად დაკავშირებული';

  @override
  String get missingLink => 'დაკარგული ბმული';

  @override
  String get noOptions => 'არ არის პარამეტრები';

  @override
  String get endNode => 'ბოლო კვანძი';

  @override
  String get unlinked => 'გაუქმებულია';

  @override
  String get notSet => 'არ არის დაყენებული';

  @override
  String nodeOptions(int count) {
    return 'პარამეტრები: $count';
  }

  @override
  String get deleteNodeWarning =>
      'დარწმუნებული ხართ, რომ გსურთ წაშალოთ ეს კვანძი და მასთან დაკავშირებული პარამეტრები?';

  @override
  String get treeStartNode => 'დაწყება Node';

  @override
  String get treeNormalNode => 'რეგულარული კვანძი';

  @override
  String get treeEndNode => 'ბოლო კვანძი';

  @override
  String get treeWarning => 'აკლია/შეცდომა';

  @override
  String routeTo(String target) {
    return 'სამიზნე: $target';
  }

  @override
  String get nodeEditor => 'კვანძის რედაქტორი';

  @override
  String get addNode => 'დაამატეთ ახალი კვანძი';

  @override
  String get editNode => 'კვანძის რედაქტირება';

  @override
  String get nodeTitle => 'კვანძის სათაური';

  @override
  String get nodeContent => 'სიუჟეტის შინაარსი';

  @override
  String get nodeTitleHint => 'მაგ: ბნელი ტყე';

  @override
  String get nodeContentHint =>
      'რა ხდება ისტორიის ამ ნაწილში? აღწერეთ სცენა...';

  @override
  String get nodeIsEnd => 'არის ეს ბოლო წერტილი?';

  @override
  String get nodeIsEndDesc =>
      'თუ არჩეულია, არანაირი ვარიანტი არ არის მოცემული და ამბავი აქ მთავრდება.';

  @override
  String get options => 'ოფციები';

  @override
  String get addOption => 'ოფციის დამატება';

  @override
  String get optionTextHint => 'მაგ: უფრო ღრმად წადი ტყეში';

  @override
  String get targetNodeNotSet => 'სამიზნე კვანძი არ არის დაყენებული';

  @override
  String targetNodeSet(String target) {
    return 'სამიზნე: $target';
  }

  @override
  String get selectTargetNode => 'აირჩიეთ სამიზნე კვანძი';

  @override
  String get nodeStartStart => 'დაწყება თავიდან';

  @override
  String nodeTransitions(int count) {
    return 'ნაბიჯი $count';
  }

  @override
  String get decisionRequired => 'საჭირო გადაწყვეტილება:';

  @override
  String get noOptionForReader =>
      'მკითხველისთვის აქ არ არის დამატებული ვარიანტები.';

  @override
  String get optionNotLinked =>
      'ეს ვარიანტი ჯერ არ არის დაკავშირებული არცერთ კვანძთან!';

  @override
  String get storyEnd => 'დასასრული';

  @override
  String storyEndSteps(int count) {
    return 'თქვენ მიაღწიეთ ამ დასასრულს $count ნაბიჯებით!';
  }

  @override
  String get storyEndChoices => 'თქვენმა არჩევანმა მიგიყვანათ ამ დასასრულამდე.';

  @override
  String get playAgainDiff => 'კვლავ ითამაშეთ სხვადასხვა არჩევანით';

  @override
  String get badgeInteractive => 'ინტერაქტიული';

  @override
  String get badgeDuet => 'დუეტი';

  @override
  String get badgeAudioBook => 'აუდიოწიგნი';

  @override
  String get likeLoginRequired => 'მოსაწონებლად უნდა შეხვიდეთ სისტემაში.';

  @override
  String get giftLoginRequired =>
      'საჩუქრის გასაგზავნად უნდა შეხვიდეთ სისტემაში.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount ავტორს გაუგზავნეს მონეტები! მადლობა 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'საჩუქრის გაგზავნა ვერ მოხერხდა: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'მოხდა შეცდომა: $error';
  }

  @override
  String get targetNodeNotFound => 'სამიზნე კვანძი ვერ მოიძებნა.';

  @override
  String get noDataFound => 'მონაცემები ვერ მოიძებნა.';

  @override
  String get goBack => 'დაბრუნდი';

  @override
  String welcomeUser(String name) {
    return 'მოგესალმებით, $name';
  }

  @override
  String get writeJourneyReady =>
      'რა შეგიძლიათ გააკეთოთ დღეს თქვენს საავტორო მოგზაურობაში?';

  @override
  String get coAuthors => 'თანაავტორები';

  @override
  String get addCoAuthor => 'დამატება';

  @override
  String get noCoAuthorsYet => 'თანაავტორები ჯერ არ არის.';

  @override
  String get searchUserHint => 'მოძებნეთ მომხმარებლის სახელით...';

  @override
  String get coAuthorInviteTitle => 'თანაავტორის მოწვევა';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName-მა დაგამატა, როგორც თანაავტორი მოთხრობაში \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'უსახელო ამბავი';

  @override
  String get anonymousWriter => 'მწერალი';

  @override
  String currentlyEditing(String name) {
    return 'ამჟამად რედაქტირება: $name';
  }

  @override
  String get unnamedCoAuthor => 'თანაავტორი';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'ჩვენ გირჩევთ დატოვოთ მინიმუმ 3 თავი უფასო Codex Originals-ისთვის. თუ მკითხველს პირველი თავები სიამოვნებს, მათ მოუნდებათ დანარჩენი მოთხრობის შეძენა.';

  @override
  String get swipeUpForNextCody => 'გადაფურცლეთ ზემოთ შემდეგი Cody\'s-ისთვის';

  @override
  String get featuresSection => 'მახასიათებლები';

  @override
  String get codexWrapped => 'კოდექსი შეფუთული';

  @override
  String get codexWrappedDesc => 'თქვენი წლიური კითხვის შეჯამება';

  @override
  String get readingChallenges => 'კითხვის გამოწვევები';

  @override
  String get readingChallengesDesc => 'დაისახეთ თქვენი კითხვის მიზნები';

  @override
  String get writingStreak => 'წერის ზოლი';

  @override
  String get writingStreakDesc => 'აკონტროლეთ თქვენი ყოველდღიური წერის ჩვევა';

  @override
  String get bookClubs => 'წიგნის კლუბები';

  @override
  String get bookClubsDesc => 'წაიკითხეთ და ერთად განიხილეთ';

  @override
  String get writingMarathon => 'წერის მარათონი';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-ს სტილის ღონისძიებები';

  @override
  String get wrappedLoading => 'თქვენი წლის შეჯამება...';

  @override
  String get wrappedNoData => 'ჯერ არ არის საკმარისი მონაცემები';

  @override
  String get wrappedNoDataDesc =>
      'განაგრძეთ კითხვა და წერა, რომ განბლოკოთ თქვენი Codex Wrapped!';

  @override
  String get wrappedSwipe => 'გადაფურცლეთ';

  @override
  String wrappedYourYear(int year) {
    return '$year იყო შენი წელი!';
  }

  @override
  String get wrappedStoriesRead => 'წაკითხული ისტორიები';

  @override
  String get wrappedTopGenre => 'ტოპ ჟანრი';

  @override
  String get wrappedTopGenreDesc => 'ჟანრი, რომელმაც გული მოგპარა';

  @override
  String get wrappedReadingTime => 'სულ კითხვის დრო';

  @override
  String get wrappedReadingTimeDesc => 'ისტორიებში გატარებული საათები';

  @override
  String get wrappedWordsRead => 'სიტყვა მარათონი';

  @override
  String get wrappedWordsReadDesc => 'წაკითხული სიტყვები';

  @override
  String get wrappedWriterSoul => 'მწერლის სული';

  @override
  String get wrappedWriterSoulDesc => 'დაწერილი სიტყვები';

  @override
  String wrappedPercentile(int percentile) {
    return 'თქვენ ხართ ტოპში $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'კოდექსის მკითხველთა შორის';

  @override
  String get wrappedLongestStreak => 'ყველაზე გრძელი სერია';

  @override
  String get wrappedLongestStreakDesc => 'ზედიზედ წერის დღეები - გასაოცარია!';

  @override
  String get quizTitle => 'რომელი პერსონაჟი ხარ?';

  @override
  String get quizDesc => 'გაიარეთ პიროვნების ვიქტორინა!';

  @override
  String get quizYouAre => 'შენ ხარ...';

  @override
  String quizShareText(String name) {
    return 'მე მივიღე $name! რომელი პერსონაჟი ხარ? #კოდექსი';
  }

  @override
  String get quizChatBtn => 'ჩატი';

  @override
  String get quoteStudioTitle => 'ციტატის ბარათი';

  @override
  String get quoteStudioShareBtn => 'გააზიარეთ';

  @override
  String get quoteCardTitle => 'ციტატის ბარათი';

  @override
  String get quoteShare => 'გააზიარეთ';

  @override
  String get challengesTitle => 'კითხვის გამოწვევები';

  @override
  String get challengesEmpty => 'ჯერ არ არის დასახული მიზნები';

  @override
  String get challengesEmptyDesc =>
      'დაისახეთ კითხვის მიზნები თქვენი მოტივაციის ასამაღლებლად!';

  @override
  String get challengesAddGoal => 'დაამატეთ მიზანი';

  @override
  String get challengesPickGoal => 'აირჩიე მიზანი';

  @override
  String get challengesSetTarget => 'დააყენეთ თქვენი მიზანი';

  @override
  String challengesGoalSet(int target) {
    return 'მიზნების დასახვა: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year კითხვის მიზანი';
  }

  @override
  String get challengeGenreExplorer => 'ჟანრის მკვლევარი';

  @override
  String get challengeNewAuthors => 'ახალი ავტორის აღმოჩენა';

  @override
  String get challengeReadingMarathon => 'მარათონის კითხვა';

  @override
  String get challengeChapterHunter => 'თავი მონადირე';

  @override
  String get streakTitle => 'წერის ზოლი';

  @override
  String get streakDaysInRow => 'ზედიზედ დღეები';

  @override
  String streakLongest(int days) {
    return 'ყველაზე გრძელი: $days დღე';
  }

  @override
  String get streakCalendar => 'კალენდრის წერა';

  @override
  String get streakDailyGoal => 'ყოველდღიური მიზანი';

  @override
  String get streakRecordStreak => 'რეკორდული სერია';

  @override
  String get streakFreezing => 'სტრიქონი იყინება!';

  @override
  String get streakFreezingDesc =>
      'დღეს არ დაგიწერია. გადაარჩინე შენი ზოლი 10 მონეტისთვის!';

  @override
  String get streakRescue => 'გადარჩენა';

  @override
  String get streakRescued => 'სერია გადაარჩინა! 🔥';

  @override
  String get streakNotEnoughCoins => 'არ არის საკმარისი მონეტები';

  @override
  String get streakLessLabel => 'ნაკლები';

  @override
  String get streakMoreLabel => 'მეტი';

  @override
  String get streakWords => 'სიტყვები';

  @override
  String get bookClubTitle => 'წიგნის კლუბები';

  @override
  String get bookClubDiscover => 'აღმოაჩინეთ';

  @override
  String get bookClubMine => 'ჩემი კლუბები';

  @override
  String get bookClubCreate => 'კლუბის შექმნა';

  @override
  String get bookClubJoin => 'შეუერთდი';

  @override
  String get bookClubJoined => 'შეუერთდი კლუბს! 🎉';

  @override
  String get bookClubCreated => 'კლუბი შეიქმნა! 🎉';

  @override
  String get bookClubNoClubs => 'კლუბები ჯერ არ არის. შექმენით პირველი!';

  @override
  String get bookClubNoJoined => 'ჯერ არცერთ კლუბში არ გაწევრიანებულხარ';

  @override
  String get bookClubName => 'კლუბის სახელი';

  @override
  String get bookClubDescription => 'აღწერა';

  @override
  String get bookClubStoryId => 'მოთხრობის ID (არასავალდებულო)';

  @override
  String bookClubMembers(int count) {
    return '$count წევრები';
  }

  @override
  String get liveReadingTitle => 'ლაივ კითხვა';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'მსმენელები';

  @override
  String get liveYouAreReading => 'თქვენ კითხულობთ';

  @override
  String get liveYouAreListening => 'მოსმენა';

  @override
  String get liveReading => 'თქვენ კითხულობთ';

  @override
  String get liveListening => 'მოსმენა';

  @override
  String get liveWriteMsg => 'დაწერეთ მესიჯი...';

  @override
  String get liveChatHint => 'ჩაწერეთ შეტყობინება...';

  @override
  String get liveSessionEnded => 'სხდომა დასრულდა';

  @override
  String get betaReaderTitle => 'აირჩიეთ ბეტა მკითხველი';

  @override
  String get betaReaderInfo =>
      'შერჩეულ მკითხველებს შეუძლიათ წაიკითხონ და დააფიქსირონ თავი მის გამოქვეყნებამდე. შეგიძლიათ აირჩიოთ მაქსიმუმ 5 ადამიანი.';

  @override
  String betaReaderSend(int count) {
    return 'გაგზავნა ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'გაეგზავნა $count ბეტა მკითხველს! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'მიმდევრები ვერ მოიძებნა';

  @override
  String get betaInviteTitle => '📝 ბეტა კითხვის მოწვევა';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'თქვენ მიწვეული ხართ წასაკითხად \"$storyTitle\" — $storyTitle გამოქვეყნებამდე!';
  }

  @override
  String get marathonTitle => 'წერის მარათონი';

  @override
  String get marathonStyle => 'NaNoWriMo სტილი';

  @override
  String get marathonActiveEvents => 'აქტიური მოვლენები';

  @override
  String get marathonLeaderboard => '🏆 ლიდერბორდი';

  @override
  String get marathonNoEvents => 'აქტიური ღონისძიებები ამჟამად არ არის';

  @override
  String get marathonComingSoon => 'დიდი მარათონი ნოემბერში იწყება!';

  @override
  String get marathonJoin => 'შეუერთდი';

  @override
  String marathonTargetWords(int target) {
    return 'მიზანი: $target სიტყვა';
  }

  @override
  String get marathonJoined => 'თქვენ შეუერთდით მარათონს! ✍️';

  @override
  String get marathonWords => 'სიტყვები';

  @override
  String marathonTarget(int count) {
    return 'მიზანი: $count სიტყვა';
  }

  @override
  String marathonWordCount(int count) {
    return '$count სიტყვები';
  }

  @override
  String get giftChapterTitle => '🎁 ეპიზოდის საჩუქარი!';

  @override
  String get giftChapterPrice => '5 მონეტისთვის';

  @override
  String get giftSearchUser => 'მომხმარებლის ძიება...';

  @override
  String get giftSendBtn => 'გაგზავნეთ 🎁';

  @override
  String get giftNotEnoughCoins => 'არ არის საკმარისი მონეტები';

  @override
  String get giftAlreadyOwned => 'ეს მომხმარებელი უკვე ფლობს ამ თავს';

  @override
  String get giftNotifTitle => '🎁 თავი საჩუქარი!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender-მა გაჩუქა თავი \"$sender\"!';
  }

  @override
  String get audioComments => 'აუდიო კომენტარები';

  @override
  String get audioCommentsRecord => 'ჩანაწერი';

  @override
  String get audioCommentsStop => 'გაჩერდი';

  @override
  String get audioCommentsEmpty =>
      'აუდიო კომენტარები ჯერ არ არის. იყავი პირველი! 🎙️';

  @override
  String get audioCommentAdded => 'დამატებულია აუდიო კომენტარი!';

  @override
  String get spoilerLabel => '⚠️ სპოილერი — შეეხეთ გამოსავლენად';

  @override
  String purchaseBuyAll(int price) {
    return 'იყიდეთ ყველა ($price მონეტა)';
  }

  @override
  String get purchaseBuyAllDesc => 'განბლოკეთ ყველა თავი ერთდროულად';

  @override
  String get purchaseBuyAllTitle => 'შეიძინეთ ყველა თავი';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'განბლოკოთ ყველა თავი $price მონეტისთვის? (20% ფასდაკლება!)';
  }

  @override
  String get purchaseBuyBtn => 'ყიდვა';

  @override
  String get purchaseSuccess => 'ყველა თავი განბლოკილია! 🎉';

  @override
  String get pdfExportTitle => 'ჩამოტვირთეთ როგორც PDF';

  @override
  String get pdfExportDesc => 'წაიკითხეთ ამბავი ხაზგარეშე';

  @override
  String get pdfGenerating => 'PDF-ის გენერირება...';

  @override
  String get pdfGenerateError => 'PDF-ის გენერირება ვერ მოხერხდა';

  @override
  String get voiceMappingTitle => 'ხმის რუქა';

  @override
  String get voiceMappingSave => 'შენახვა';

  @override
  String get voiceMappingInfo =>
      'აირჩიეთ განსხვავებული ხმა თითოეული პერსონაჟისთვის. TTS კითხვის დროს, დიალოგები წაიკითხება შედგენილი ხმით.';

  @override
  String get voiceMappingSaved => 'ხმოვანი რუკები შენახულია! 🎙️';

  @override
  String get voiceMappingNarrator => 'მთხრობელი';

  @override
  String get fanficLabel => 'ფან ფიქცია';

  @override
  String get fanficOriginalStory => 'ორიგინალური ამბავი';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'ეს ფან ფიქციაა?';

  @override
  String get fanficSelectOriginal => 'აირჩიეთ ორიგინალური ამბავი';

  @override
  String get storyViews => 'ნახვები';

  @override
  String get storyLikes => 'მოსწონს';

  @override
  String get storyStatus => 'სტატუსი';

  @override
  String get storyCompleted => 'დასრულებული';

  @override
  String get storyOngoing => 'მიმდინარე';

  @override
  String get storyCopyright => 'საავტორო უფლება';

  @override
  String get storyAllRightsReserved => 'ყველა უფლება დაცულია';

  @override
  String get storyTargetAudience => 'სამიზნე აუდიტორია';

  @override
  String get storyGeneral => 'გენერალი';

  @override
  String storyChapter(int num) {
    return 'თავი $num';
  }

  @override
  String get settingsLibrary => 'ბიბლიოთეკა';

  @override
  String get editorPicksManagement => 'რედაქტორის არჩევანის მენეჯმენტი';

  @override
  String get editorPicksAddList => 'სიის დამატება';

  @override
  String get editorPicksCreateNew => 'შექმენით ახალი';

  @override
  String get editorPicksShowOnHome => 'ჩვენება სახლში';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'როდესაც ეს ფუნქცია გამორთულია, არჩევანი არ გამოჩნდება მთავარ გვერდზე.';

  @override
  String get editorPicksNoneYet => 'ჯერ არ არის რედაქტორის არჩევანი';

  @override
  String get editorPicksGetStarted =>
      'დაიწყეთ „სიის დამატება“ ან „ახლის შექმნა“';

  @override
  String get editorPicksUntitled => 'უსათაურო';

  @override
  String get editorPicksUnknown => 'უცნობი';

  @override
  String editorPicksStoryCount(int count) {
    return '$count მოთხრობები';
  }

  @override
  String get editorPicksDeactivate => 'დეაქტივაცია';

  @override
  String get editorPicksActivate => 'გააქტიურება';

  @override
  String get editorPicksChangePriority => 'პრიორიტეტის შეცვლა';

  @override
  String get editorPicksEdit => 'რედაქტირება';

  @override
  String get editorPicksDeleteLabel => 'წაშლა';

  @override
  String get editorPicksPriorityHint => 'პრიორიტეტი (უფრო მაღალი = ზედა)';

  @override
  String get editorPicksCancel => 'გაუქმება';

  @override
  String get editorPicksSave => 'შენახვა';

  @override
  String get editorPicksDeleteTitle => 'არჩევის წაშლა';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" წაიშლება. დარწმუნებული ხარ?';
  }

  @override
  String get editorPicksDeleteButton => 'წაშლა';

  @override
  String get editorPicksImportPublicLists => 'საჯარო სიების იმპორტი';

  @override
  String get editorPicksNoPublicLists => 'საჯარო საკითხავი სიები ვერ მოიძებნა';

  @override
  String get editorPicksUnnamed => 'უსახელო';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator მოთხრობები';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" დაემატა რედაქტორის არჩევანს!';
  }

  @override
  String get editorPicksDefaultCurator => 'კოდექსის რედაქტორები';

  @override
  String get editorPicksNewPickTitle => 'ახალი რედაქტორის არჩევანი';

  @override
  String get editorPicksTitleLabel => 'სათაური';

  @override
  String get editorPicksTitleHint => 'წვიმიანი დღეებისთვის...';

  @override
  String get editorPicksCuratorLabel => 'რედაქტორის სახელი';

  @override
  String get editorPicksCoverUrlLabel => 'საფარის URL (არასავალდებულო)';

  @override
  String get editorPicksTagsLabel => 'ტეგები (მძიმით გამოყოფილი)';

  @override
  String get editorPicksTagsHint => 'რომანტიული, სათავგადასავლო';

  @override
  String get editorPicksCreateButton => 'შექმნა';

  @override
  String get editorPicksCreatedSuccess => 'შეიქმნა ახალი არჩევანი!';

  @override
  String get editorPicksEditTitle => 'არჩევის რედაქტირება';

  @override
  String get editorPicksCoverUrlShort => 'საფარის URL';

  @override
  String get editorPicksTagsShortLabel => 'ტეგები (მძიმით)';

  @override
  String get editorPicksUpdateButton => 'განახლება';

  @override
  String get editorPicksSectionTitle => 'რედაქტორის არჩევანი';

  @override
  String get storyDnaTitle => 'შენი ისტორიის დნმ';

  @override
  String get storyDnaSubtitle => 'თქვენი კითხვის ჩვევები';

  @override
  String get writerStories => 'მოთხრობები';

  @override
  String get writerReads => 'კითხულობს';

  @override
  String get writerFollowers => 'მიმდევრები';

  @override
  String get searchInStories => 'მოძებნეთ ისტორიებში...';

  @override
  String get collaboratorsTab => 'თანამშრომლები';

  @override
  String get quickActions => 'სწრაფი მოქმედებები';

  @override
  String get previewAction => 'გადახედვა';

  @override
  String get finishAction => 'დასრულება';

  @override
  String get continueAction => 'განაგრძეთ';

  @override
  String get mapTab => 'რუკა';

  @override
  String get relationsTab => 'ურთიერთობები';

  @override
  String get detailedAnalysis => 'დეტალური ანალიზი';

  @override
  String get analyticsSubtitle =>
      'აღმოაჩინეთ თქვენი სიუჟეტის შესრულება და აუდიტორია.';

  @override
  String get editMetadata => 'მეტამონაცემების რედაქტირება';

  @override
  String get markAsCompleted => 'მონიშვნა დასრულებულად';

  @override
  String get markAsOngoing => 'მონიშნეთ როგორც მიმდინარე';

  @override
  String get dangerZone => 'საფრთხის ზონა';

  @override
  String get deleteStoryPermanently => 'სამუდამოდ წაშალეთ ამბავი';

  @override
  String get globalRanking => 'გლობალური რეიტინგი';

  @override
  String get newAudioChapterTitle => 'ახალი აუდიო თავი';

  @override
  String get untitledStory => 'უსათაურო';

  @override
  String get anAuthor => 'ავტორი';

  @override
  String get tapToContinue => 'შეეხეთ გასაგრძელებლად';

  @override
  String get deleteDraft => 'მონახაზის წაშლა';

  @override
  String get deleteDraftConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ სამუდამოდ წაშალოთ ეს მონახაზი?';

  @override
  String get deleteAction => 'წაშლა';

  @override
  String get analysisTab => 'ანალიზი';

  @override
  String get notEnoughChaptersForAnalysis =>
      'არ არის საკმარისი თავები ანალიზისთვის.';

  @override
  String get engagementScore => 'ჩართულობის ქულა';

  @override
  String get readingConsistency => 'კითხვის თანმიმდევრულობა';

  @override
  String get chapterTransitionRate => 'თავის გადასვლის მაჩვენებელი (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'ჩ$number';
  }

  @override
  String get manageSubscription => 'მართეთ გამოწერა';

  @override
  String get mySubscribers => 'ჩემი აბონენტები';

  @override
  String get mySubscribersDesc => 'თქვენი აბონენტების ნახვა';

  @override
  String get appearance => 'გარეგნობა';

  @override
  String get mySubscriptionsTitle => 'ჩემი გამოწერები';

  @override
  String get webVersionBeta => 'ვებ ვერსია (BETA)';

  @override
  String get webServer => 'ვებ სერვერი';

  @override
  String webServerRunning(String url) {
    return 'სირბილი: $url';
  }

  @override
  String get webServerDesc =>
      'დაწერეთ თქვენი ისტორიები თქვენი დესკტოპის ბრაუზერიდან';

  @override
  String get addressCopied => 'მისამართი კოპირებულია ბუფერში!';

  @override
  String get webVersionTitle => 'Codex ვებ ვერსია';

  @override
  String get betaLabel => 'ბეტა';

  @override
  String get webVersionDesc =>
      'Codex ვებ ვერსია ამჟამად ბეტა რეჟიმშია და აქტიური დამუშავების პროცესშია. ეს ფუნქცია ექსკლუზიურად ხელმისაწვდომია აპის გამოყენებით ავტორებისთვის.';

  @override
  String get whyWebVersion => 'რატომ ვებ ვერსია?';

  @override
  String get webFeature1 =>
      'დაწერეთ კომფორტულად დიდ ეკრანზე — გამოიყენეთ თქვენი დესკტოპის ფართო ეკრანი და სრული კლავიატურა თქვენი ისტორიების ბევრად უფრო ეფექტურად დასაწერად.';

  @override
  String get webFeature2 =>
      'მყისიერი სინქრონიზაცია — ყველაფერი, რასაც წერთ ტელეფონზე ან ინტერნეტში, მყისიერად გამოჩნდება სხვა პლატფორმაზე.';

  @override
  String get webFeature3 =>
      'წერის პროფესიონალური გამოცდილება — გადაიყვანეთ თქვენი ავტორის გამოცდილება შემდეგ დონეზე უფრო ფართო რედაქტორით, გაფართოებული ხელსაწყოთა ზოლით და დესკტოპზე მორგებული ინტერფეისით.';

  @override
  String get connectionInfo => 'კავშირის ინფორმაცია';

  @override
  String get connectionDesc =>
      'გახსენით ზემოთ მითითებული მისამართი თქვენი კომპიუტერის ბრაუზერში. თქვენი ტელეფონი და კომპიუტერი უნდა იყოს ერთსა და იმავე Wi-Fi ქსელში.';

  @override
  String get betaWarning =>
      'ზოგიერთი ფუნქცია შეიძლება შეზღუდული იყოს ბეტას დროს, ან შეიძლება მოხდეს მოულოდნელი შეცდომები. ის მხარს უჭერს 13 სხვადასხვა ენას, მაგრამ შესაძლოა თარგმანი აკლია. თქვენი გამოხმაურება ჩვენთვის ძალიან ღირებულია.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'თემა';

  @override
  String get themeLight => 'სინათლე';

  @override
  String get themeDark => 'ბნელი';

  @override
  String get themeSystem => 'სისტემა';

  @override
  String get chooseTheme => 'აირჩიეთ თემა';

  @override
  String get followDeviceSetting => 'მიჰყევით მოწყობილობის პარამეტრებს';

  @override
  String get brightTheme => 'ნათელი თემა';

  @override
  String get darkThemeDesc => 'მუქი თემა';

  @override
  String get wrappedTotalReadTime => 'სულ წაკითხვის დრო';

  @override
  String get wrappedReadHoursDesc => 'ისტორიებში ჩაძირული საათები';

  @override
  String get wrappedWordMarathon => 'სიტყვა მარათონი';

  @override
  String get wrappedAuthorSoul => 'ავტორი სული';

  @override
  String get wrappedWordsWrittenDesc => 'დაწერილი სიტყვები';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'საუკეთესო $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'კოდექსის მკითხველთა შორის';

  @override
  String wrappedStreakDays(int days) {
    return '$days დღე';
  }

  @override
  String get wrappedStreakDesc => 'თანმიმდევრულად წერდა - გასაოცარია!';

  @override
  String get wrappedKeepExploring => 'განაგრძეთ გამოკვლევა!';

  @override
  String get challengeYearlyBooksDesc => 'რამდენ მოთხრობას წაიკითხავთ წელს?';

  @override
  String get challengeMonthlyGenres => 'ჟანრის მკვლევარი';

  @override
  String get challengeMonthlyGenresDesc =>
      'წაიკითხეთ ისტორიები სხვადასხვა ჟანრში ამ თვეში';

  @override
  String get challengeNewAuthorsDesc => 'აღმოაჩინეთ ახალი ავტორები ამ წელს';

  @override
  String get challengeReadingHours => 'მარათონის კითხვა';

  @override
  String get challengeReadingHoursDesc => 'რამდენ საათს წაიკითხავთ წელს?';

  @override
  String get challengeChaptersRead => 'თავი მონადირე';

  @override
  String get challengeChaptersReadDesc => 'რამდენ თავს დაასრულებ წელს?';

  @override
  String get challengeTypeTitle1 => 'წლიური კითხვის მიზანი';

  @override
  String get challengeTypeTitle2 => 'ჟანრის მკვლევარი';

  @override
  String get challengeTypeTitle3 => 'ახალი ავტორის აღმოჩენა';

  @override
  String get challengeTypeTitle4 => 'მარათონის კითხვა';

  @override
  String get challengeTypeTitle5 => 'თავი მონადირე';

  @override
  String get challengeTypeDesc1 => 'წაიკითხეთ მოთხრობები';

  @override
  String get challengeTypeDesc2 => 'აღმოაჩინეთ სხვადასხვა ჟანრები';

  @override
  String get challengeTypeDesc3 => 'აღმოაჩინეთ ახალი ავტორები';

  @override
  String get challengeTypeDesc4 => 'საათების წაკითხვა';

  @override
  String get challengeTypeDesc5 => 'თავების დასრულება';

  @override
  String get bookClubNotStarted => 'ჯერ არ დაწყებულა';

  @override
  String get bookClubDefaultName => 'წიგნის კლუბი';

  @override
  String get bookClubWeek1 => 'კვირა 1';

  @override
  String get challengeDefault => 'გამოწვევა';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'აკრეფა...';

  @override
  String get startChatConversation =>
      'გაგზავნეთ პირველი შეტყობინება საუბრის დასაწყებად.';

  @override
  String get chatBubblePost => 'პოსტი';

  @override
  String get chatBubblePostNotFound => 'პოსტი ვერ მოიძებნა';

  @override
  String get chatBubbleAnonymous => 'ანონიმური';

  @override
  String get chatBubbleStory => 'ამბავი';

  @override
  String get chatBubbleRead => 'წაიკითხეთ';

  @override
  String get errorLoadingContent => 'შეცდომა კონტენტის ჩატვირთვისას.';

  @override
  String get newLikeTitle => 'ახალი Like!';

  @override
  String chapterWithNumber(int number) {
    return 'თავი $number';
  }

  @override
  String get nextChapter => 'შემდეგი თავი';

  @override
  String get prevChapter => 'წინა თავი';

  @override
  String get shareSelectedText => 'გააზიარეთ შერჩეული ტექსტი';

  @override
  String get selectTextFirst => 'ჯერ აირჩიეთ ტექსტი';

  @override
  String get shareAsDiscussionDescription =>
      'გააზიარეთ როგორც პოსტი დისკუსიებში';

  @override
  String get shareStoryToFriendDescription => 'გაგზავნეთ ამბავი მესიჯად';

  @override
  String get selectTextToShare => 'აირჩიეთ ტექსტი გასაზიარებლად';

  @override
  String get autoArrange => 'ავტომატური მოწყობა';

  @override
  String get factionPowerInfluence => 'ძალა და გავლენის ღირებულებები';

  @override
  String get factionPower => 'ძალაუფლება';

  @override
  String get factionInfluence => 'გავლენა';

  @override
  String get factionLeader => 'ფრაქციის ლიდერი';

  @override
  String get factionLeaderRole => 'ლიდერი';

  @override
  String get factionNoLeaderSelected => 'ლიდერი არ არის შერჩეული';

  @override
  String get factionNoLeader => 'არავითარი ლიდერი';

  @override
  String get factionNoMembers => 'ამ ფრაქციაში ჯერ არ არიან წევრები.';

  @override
  String factionPowerPercent(String value) {
    return 'ფრაქციის ძალა: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'გავლენა: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'ლიდერი: $name';
  }

  @override
  String get factionPowerLabel => 'ძალაუფლება';

  @override
  String get factionInfluenceLabel => 'გავლენა';

  @override
  String get timelineDateLabel => 'თარიღი / დრო';

  @override
  String get mapLoadError => 'რუკა ვერ ჩაიტვირთა (CORS / ქსელი)';

  @override
  String get mapCartographyPanel => 'კარტოგრაფიის პანელი';

  @override
  String get mapAllLocations => 'ყველა ადგილმდებარეობა';

  @override
  String get mapNoLocationsFound => 'მდებარეობები ვერ მოიძებნა.';

  @override
  String get mapPinLocationType => 'მდებარეობის ტიპი';

  @override
  String get mapPinDefault => 'სტანდარტული წერტილი';

  @override
  String get mapPinCastle => 'ციხე/სიმაგრე';

  @override
  String get mapPinCity => 'ქალაქი / დასახლება';

  @override
  String get mapPinForest => 'ტყე / რეგიონი';

  @override
  String get mapPinDungeon => 'დუნჯი / სარდაფი';

  @override
  String get mapPinTemple => 'ტაძარი / სასულიერო ტერიტორია';

  @override
  String get relationTreeView => 'ოჯახის ხე';

  @override
  String get relationNetworkView => 'ურთიერთობის ქსელი';

  @override
  String generationLevel(int level) {
    return 'თაობა $level';
  }

  @override
  String get spouse => 'მეუღლე';

  @override
  String get siblings => 'და-ძმები';

  @override
  String get descendants => 'შთამომავლები';

  @override
  String get ancestors => 'წინაპრები';

  @override
  String get familyTreeTab => 'ოჯახის ხე';

  @override
  String get moreFamilyTrees => 'მეტი';

  @override
  String get createFamilyTree => 'შექმენით ოჯახის ხე';

  @override
  String get familyTreeName => 'გვარი';

  @override
  String get familyTreeNameHint => 'მაგ. კროულის ოჯახი';

  @override
  String get addFamilyMember => 'წევრის დამატება';

  @override
  String get editFamilyMember => 'წევრის რედაქტირება';

  @override
  String get memberName => 'სახელი';

  @override
  String get memberNameHint => 'შეიყვანეთ პირის სახელი';

  @override
  String get relatedTo => 'დაკავშირებული';

  @override
  String get relationLabelTitle => 'ურთიერთობა';

  @override
  String get relationLabelHint => 'მაგ. ვაჟი, ქალიშვილი, მეუღლე, შვილიშვილი...';

  @override
  String get familyFounder => 'ოჯახის დამფუძნებელი';

  @override
  String get noFamilyTreesYet => 'ჯერ არ არის შექმნილი საგვარეულო ხეები.';

  @override
  String get noMembersYet =>
      'ამ ხეში წევრი ჯერ არ არის.\nდაიწყეთ დამფუძნებლის დამატებით.';

  @override
  String get deleteFamilyTree => 'წაშალეთ საგვარეულო ხე';

  @override
  String get deleteMember => 'წევრის წაშლა';

  @override
  String get familyTreeDeleteConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ წაშალოთ ეს ოჯახის ხე და მისი ყველა წევრი?';

  @override
  String get memberDeleteConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ ამ წევრის წაშლა?';

  @override
  String get familyTreeCreated => 'საგვარეულო ხე შეიქმნა.';

  @override
  String get selectNone => 'არცერთი (ძირეული წინაპარი)';

  @override
  String get founderLabel => 'დამფუძნებელი';

  @override
  String get swipeUpDiscover => 'გადაფურცლეთ ზემოთ აღმოსაჩენად';

  @override
  String get postSaved => 'პოსტი შენახულია!';

  @override
  String get postUnsaved => 'პოსტი წაშლილია შენახულიდან.';

  @override
  String dailySwipesRemaining(int count) {
    return 'ყოველდღიური გადაფურცლები მარცხნივ: $count';
  }

  @override
  String get matchEveryone => 'ყველას';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'საერთო ინტერესი: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'გაზიარებული მხატვრული გემო ✍️';

  @override
  String get authorCompatibility => 'ავტორის თავსებადობა ✨';

  @override
  String get itsAMatch => 'ეს მატჩია! 🎉';

  @override
  String get icebreakerPrompt =>
      'ყინულმჭრელი: ჰკითხეთ მათ:\n\"რა შთაგაგონებს ყველაზე მეტად წერისას?\" ✍️';

  @override
  String get addBook => 'წიგნის დამატება';

  @override
  String get matchProfilePreviewReason => 'პროფილის გადახედვა ✨';

  @override
  String get profileDefaultName => 'სახელი';

  @override
  String get genrePsychology => 'ფსიქოლოგია';

  @override
  String get genrePersonalGrowth => 'პიროვნული ზრდა';

  @override
  String get focusModeTitle => 'ფოკუსის რეჟიმი (პომოდორო)';

  @override
  String get focusModeTooltip => 'ფოკუსის რეჟიმი (პომოდორო)';

  @override
  String get focusModeDescription =>
      'დააყენეთ თქვენი კითხვის დრო და იყავით კონცენტრირებული. თქვენ მიიღებთ 25 XP-ს, როცა დრო ამოიწურება!';

  @override
  String get focusModeComplete =>
      'თქვენ წარმატებით დაასრულეთ ფოკუსის რეჟიმი! თქვენ გამოიმუშავეთ 25 XP.';

  @override
  String get focusModeCongrats => 'გილოცავ!';

  @override
  String get focusModeClose => 'დახურვა';

  @override
  String get focusModePause => 'პაუზა';

  @override
  String get focusModeResume => 'რეზიუმე';

  @override
  String get focusModeStop => 'გაჩერდი';

  @override
  String get focusModeTestLabel => '10 წამი (ტესტი რეჟიმი)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes მინ';
  }

  @override
  String get messagesTab => 'შეტყობინებები';

  @override
  String get newDiscussion => 'ახალი დისკუსია';

  @override
  String get filters => 'ფილტრები';

  @override
  String get allPosts => 'ყველა პოსტი';

  @override
  String get popularTopics => 'პოპულარული თემები';

  @override
  String get myPosts => 'ჩემი პოსტები';

  @override
  String get communityFeed => 'საზოგადოების არხი';

  @override
  String get searchDiscussionsHint => 'დისკუსიების ძიება...';

  @override
  String get popupAnnouncements => 'ამომხტარი განცხადებები';

  @override
  String get popupAnnouncementsDesc =>
      'მართეთ მორგებული განცხადების ამომხტარი ფანჯრები, რომლებიც ნაჩვენებია მომხმარებლებისთვის აპისა და ვებ გაშვებისას.';

  @override
  String get newPopupAnnouncement => 'ახალი ამომხტარი განცხადება';

  @override
  String get editPopupAnnouncement => 'განცხადების რედაქტირება';

  @override
  String get popupTitle => 'განცხადების სათაური';

  @override
  String get popupMessage => 'განცხადების შეტყობინება';

  @override
  String get popupImageUrl => 'ბანერის სურათის URL (არასავალდებულო)';

  @override
  String get popupButtonText => 'ღილაკის ტექსტი';

  @override
  String get popupActionUrl => 'ქმედების ბმული (URL - სურვილისამებრ)';

  @override
  String get popupActiveDays => 'ჩვენების ხანგრძლივობა';

  @override
  String get popupPlatform => 'სამიზნე პლატფორმა';

  @override
  String get popupAllPlatforms => 'ყველა პლატფორმა';

  @override
  String get popupOnlyMobile => 'მხოლოდ მობილური';

  @override
  String get popupOnlyWeb => 'მხოლოდ ვებ';

  @override
  String get popupPublishNow => 'გამოაქვეყნეთ ახლა';

  @override
  String get popupAutoTranslateAll => 'თარგმნეთ ყველა ენაზე';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ წარმატებით ითარგმნა ავტომატურად 13 ენაზე! გადახედეთ ჩანართებს.';

  @override
  String get popupPreview => 'გადახედვა';

  @override
  String get popupPreviewMode => 'გადახედვის რეჟიმი (ადმინისტრატორის ტესტი)';

  @override
  String get popupStatistics => 'სტატისტიკა';

  @override
  String get popupViews => 'ნახვები';

  @override
  String get popupClicks => 'დაწკაპუნებები';

  @override
  String get popupCtr => 'დაწკაპუნების სიხშირე (CTR)';

  @override
  String get popupRemainingDays => 'დარჩენილი ხანგრძლივობა';

  @override
  String get popupUnlimited => 'შეუზღუდავი / განუსაზღვრელი';

  @override
  String get popupResetStats => 'სტატისტიკის გადატვირთვა';

  @override
  String get popupDeleteConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ ამ განცხადების წაშლა?';

  @override
  String get popupResetStatsConfirm =>
      'დარწმუნებული ხართ, რომ გსურთ სტატისტიკური მრიცხველების გადატვირთვა?';

  @override
  String get popupNoAnnouncements =>
      'ამომხტარი განცხადებები ჯერ არ არის დამატებული.';

  @override
  String get popupInspectNow => 'შეამოწმეთ ახლავე';

  @override
  String get subscriptionMobileOnlyNotice =>
      'ავტორის გამოსაწერად და პრემიუმ კონტენტზე წვდომისთვის, გთხოვთ, გამოიყენოთ Codex მობილური აპლიკაცია.';

  @override
  String get subscriptionRequiredNotice =>
      'გამოწერის განაცხადი არ არის დამტკიცებული ან აქტიური.';

  @override
  String get directMessages => 'პირდაპირი შეტყობინებები';

  @override
  String get selectChatToStart => 'აირჩიეთ მიმოწერა სიიდან ჩეთის დასაწყებად.';

  @override
  String get searchChats => 'მოძებნეთ ჩეთები ან მომხმარებლები...';

  @override
  String get typeYourMessage => 'ჩაწერეთ შეტყობინება...';

  @override
  String get onlineNow => 'ონლაინ';

  @override
  String get adminPortal => 'Codex Admin პორტალი';

  @override
  String get adminPortalSubtitle =>
      'სრული სისტემა, შინაარსი და მომხმარებლის მართვის ცენტრი';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'ამბის წაშლა';

  @override
  String get kullanicilarinCihazDilineGore =>
      'ის აგზავნის emoji ყვავილების შეტყობინებებს მომხმარებლის მოწყობილობის ენის მიხედვით.';

  @override
  String get profilBasariylaTamamlandi => 'პროფილი წარმატებით დასრულდა!';

  @override
  String get yetkisizErisim => '⛔ არაავტორიზებული წვდომა';

  @override
  String get yeniHikayeBaslat => 'დაიწყე ახალი ამბავი';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'დიდი სურათი, რომელიც გამოჩნდება თქვენი პროფილის ზედა ნაწილში. რეკომენდირებულია: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ შეტყობინება გაიგზავნება მომხმარებლის დასათვლელად!';

  @override
  String get buHikayeYetiskinIcerik => 'ეს ამბავი შეიცავს ზრდასრულთა შინაარსს.';

  @override
  String get gider => 'ხარჯი';

  @override
  String get dugumKaydedildi => 'კვანძი შენახულია.';

  @override
  String get str1Bolum => '1 ეპიზოდი';

  @override
  String get yeniBolumYaz => 'დაწერეთ ახალი თავი';

  @override
  String get hikayeYayinlansinMi => 'გამოაქვეყნოთ ამბავი?';

  @override
  String get kanalBulunamadi => 'არხი ვერ მოიძებნა.';

  @override
  String get str7Gun1Hafta => '7 დღე (1 კვირა)';

  @override
  String get hataNexterror => 'შეცდომა: შემდეგი.შეცდომა';

  @override
  String get paraKazanmaSatinAlma =>
      'ფულის გამომუშავება, შესყიდვა და პასუხისმგებლობა';

  @override
  String get istatistiklerSifirlandi => 'სტატისტიკა გადატვირთულია.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'კომენტარი ჯერ არ არის.\\nიყავი პირველი, ვინც კომენტარს აკეთებს!';

  @override
  String get ellerSerbestAkilliKaydirma => 'სმარტ გადახვევა ხელების გარეშე';

  @override
  String get bolumBasligiYazin => 'დაწერეთ განყოფილების სათაური...';

  @override
  String get hikayeyiSil1 => 'ისტორიის წაშლა';

  @override
  String get bosBolumEkle => 'დაამატეთ ცარიელი განყოფილება';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'თქვენ არ შეგიძლიათ საჩუქრების გაგზავნა საკუთარ ისტორიაში!';

  @override
  String get ortalamaOkumaSuresi => 'კითხვის საშუალო დრო';

  @override
  String get kapakFotografiGuncellendi => 'ყდის ფოტო განახლდა!';

  @override
  String get buHikayeIcinHediye =>
      'საჩუქრის გაგზავნის ფუნქცია არ არის აქტიური ამ ამბისთვის.';

  @override
  String get henuzTartismaBulunmuyor => 'ჯერ არ არის დისკუსია.';

  @override
  String get girisYapmalisiniz => 'თქვენ უნდა შეხვიდეთ სისტემაში.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'ოსტატმა მოამზადა თქვენი თავგადასავალი!';

  @override
  String get magazaUrunIdSku => 'მაღაზიის პროდუქტის ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'შეტყობინების გაგზავნა ყველა მომხმარებლისთვის';

  @override
  String get bolumleriYonet => 'სექციების მართვა';

  @override
  String get girisYapmanizGerekiyor => 'თქვენ უნდა შეხვიდეთ სისტემაში';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'კვანძების დამატებისას, საგზაო რუკა ავტომატურად შეიქმნება.';

  @override
  String get islemYapiliyor => 'ტრანზაქცია მიმდინარეობს...';

  @override
  String get ulkeDagilimi => '🌍 დისტრიბუცია ქვეყანაში';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(მონაცემები[';

  @override
  String get metinKopyalandi => 'ტექსტი დაკოპირებულია';

  @override
  String get secenekI1Orn => 'ვარიანტი i + 1 (მაგ: გადაადგილება მარცხნივ)';

  @override
  String get profilFotografi => 'პროფილის ფოტო';

  @override
  String get sonGuncellenen => 'ბოლო განახლება';

  @override
  String get sesDosyasiBasariylaYuklendi => 'აუდიო ფაილი წარმატებით აიტვირთა.';

  @override
  String get buyut => 'გადიდება';

  @override
  String get hikayeBasariylaSilindi => 'ამბავი წარმატებით წაიშალა.';

  @override
  String get henuzKullaniciDilVerisi =>
      'მომხმარებლის ენის მონაცემები ჯერ არ არის.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 დღე (1 თვე)';

  @override
  String get sesEsleme => 'ხმის შესატყვისი';

  @override
  String get pleaseSelectAChannel => 'გთხოვთ, აირჩიოთ არხის სურათი';

  @override
  String get coinMiktari => 'მონეტა AMOUNT';

  @override
  String get siralamayiGuncelle => 'რეიტინგის განახლება';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. ყველა უფლება დაცულია.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'თქვენი ხმა წარმატებით დარეგისტრირდა! სიუჟეტის ბედი დგინდება.';

  @override
  String get gelir => 'შემოსავალი';

  @override
  String get birMesajYazinGondermek =>
      'აკრიფეთ შეტყობინება... (Enter გასაგზავნად, Shift+Enter ახალი ხაზისთვის)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'მართეთ თქვენი ანგარიშის უსაფრთხოება და მომხმარებლის პარამეტრები.';

  @override
  String get profilFotografiGuncellendi => 'პროფილის ფოტო განახლდა!';

  @override
  String get profiliGor => 'იხილეთ პროფილი';

  @override
  String get gelismisOzellikler => 'გაფართოებული მახასიათებლები';

  @override
  String get sekmeBulunamadi => 'ჩანართი ვერ მოიძებნა';

  @override
  String get appleGirisHatasiE => 'Apple შესვლის შეცდომა: ე';

  @override
  String get profiliGoruntule => 'პროფილის ნახვა';

  @override
  String get detayIcinTikla => 'დააწკაპუნეთ დეტალებისთვის';

  @override
  String get yapayZekaOzellikleriniTum =>
      'ჩართეთ/გამორთეთ AI ფუნქციები ყველა მომხმარებლისთვის.';

  @override
  String get str1BuradanBasla => '1. დაიწყეთ აქ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'დარწმუნებული ხართ, რომ გსურთ თქვენი ანგარიშიდან გამოსვლა?';

  @override
  String get ornekAlintiEkle => '🎲 დაამატეთ ნიმუშის შეთავაზება';

  @override
  String get str3Gun => '3 დღე';

  @override
  String get hikayeDallanmaHaritasi => 'სიუჟეტის განშტოების რუკა';

  @override
  String get enCokOkunan10 => 'ტოპ 10 ყველაზე წაკითხული ისტორია';

  @override
  String get yazarVeyaKullaniciAra => 'მოძებნეთ ავტორი ან მომხმარებელი...';

  @override
  String get buyuMaceraOkulVe =>
      'მაგია, სათავგადასავლო, სკოლა და ჩაძირული სამყაროები';

  @override
  String get ornCodex32Buyuk => 'მაგ: Codex 3.2 ძირითადი განახლება!';

  @override
  String get yeniBolumOlusturVe => 'შექმენით და დაამონტაჟეთ ახალი დანაყოფი';

  @override
  String get otomatikTaslakOlusturur => 'ავტომატურად ქმნის მონახაზებს';

  @override
  String get yorumunuzuYazin => 'დაწერეთ თქვენი კომენტარი...';

  @override
  String get lutfenBirHikayeSecin => 'გთხოვთ, აირჩიოთ ამბავი.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'გამოაქვეყნეთ ფასიანი ამბავი';

  @override
  String get degistir => 'შეცვლა';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ შეტყობინება გაიგზავნა მომხმარებლის ენებზე დასათვლელად [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'დასაკრავად ფაილი ვერ მოიძებნა';

  @override
  String get yoneticiPaneliniAc => 'გახსენით ადმინისტრატორის პანელი';

  @override
  String get siralama => 'მოწყობა';

  @override
  String get henuzMesajinizYok => 'თქვენ ჯერ არ გაქვთ შეტყობინებები';

  @override
  String get str10801620Onerilir => 'რეკომენდებულია 1080×1620';

  @override
  String get okumaHizi => 'კითხვის სიჩქარე';

  @override
  String get lutfenEnAzBir =>
      'გთხოვთ შეავსოთ სათაური და განცხადების ტექსტი მინიმუმ ერთ ენაზე.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'რეფერალური ბმული (URL - საერთო ყველა ენაზე)';

  @override
  String get str14Gun2Hafta => '14 დღე (2 კვირა)';

  @override
  String get str10Bolum => '10 ეპიზოდი';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'სქესის მონაცემები ჯერ არ არის.';

  @override
  String get platformKurallariKullanimKosullari =>
      'პლატფორმის წესები, გამოყენების პირობები და კონფიდენციალურობის პოლიტიკა.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'წრიული ავატარი, რომელიც გამოჩნდება თქვენს ისტორიებსა და კომენტარებში.';

  @override
  String get sehirDagilimi => '🏙️ ქალაქის დისტრიბუცია';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'აგზავნის შეტყობინებას ყველა მომხმარებლისთვის.';

  @override
  String get tumHayaletVerileriSiler =>
      'შლის ყველა ghost მონაცემს და სინქრონიზებს მრიცხველებს რეალურ მონაცემებთან.';

  @override
  String get altin => 'ოქრო';

  @override
  String get enCokBegenilen => 'ყველაზე მოწონებული';

  @override
  String get magazaUrunId => 'მაღაზიის პროდუქტის ID';

  @override
  String get enFazla2Secenek => 'მაქსიმუმ 2 ვარიანტი';

  @override
  String get kisaBirAltNot => 'შეგიძლიათ დაამატოთ მოკლე სქოლიო ან კონტექსტი.';

  @override
  String get kapakResmiSec => 'აირჩიეთ საფარის სურათი';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'განცხადების ტექსტი აჩვენეთ მომხმარებლებს...';

  @override
  String get buBolumuSilmekIstediginize =>
      'დარწმუნებული ხართ, რომ გსურთ ამ განყოფილების წაშლა? ამ მოქმედების გაუქმება შეუძლებელია.';

  @override
  String get nasilYapilir => 'როგორ?';

  @override
  String get dileOzelBildirim => 'ენის სპეციფიკური შეტყობინება';

  @override
  String get fotografYuklenemediE => 'ფოტო ვერ ჩაიტვირთა: ე';

  @override
  String get yeniBolumOlusturulduVe =>
      'შეიქმნა და მიბმული ახალი სექცია: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'არხზე შეტყობინება ჯერ არ გაგზავნილა.';

  @override
  String get ozelBirArkaPlan =>
      'ატვირთეთ მორგებული ფონის ფოტო ან შეცვალეთ ფერის გრადიენტები.';

  @override
  String get yeniDuyuru => 'ახალი ანონსი';

  @override
  String get str90Gun3Ay => '90 დღე (3 თვე)';

  @override
  String get duyuruSilindi => 'განცხადება წაშლილია.';

  @override
  String get hataSnapshoterror => 'შეცდომა: snapshot.error';

  @override
  String get yorumGonderilemedi => 'კომენტარის გაგზავნა ვერ მოხერხდა.';

  @override
  String get duyuruyuSil => 'წაშალეთ განცხადება';

  @override
  String get buHikayeyeIlkYorumu =>
      'იყავი პირველი ვინც დააკომენტარებს ამ ამბავს!';

  @override
  String get ilkBolumuYaz => 'დაწერეთ პირველი თავი';

  @override
  String get gelismisDuzenleyici => 'გაფართოებული რედაქტორი';

  @override
  String get bildirimIcerigi => 'შეტყობინების შინაარსი';

  @override
  String get bolumBasligi => 'განყოფილების სათაური...';

  @override
  String get buHikayeninTelifHaklari =>
      'ამ ისტორიის საავტორო უფლებები მე მეკუთვნის.';

  @override
  String get coinMiktari1 => 'მონეტების რაოდენობა';

  @override
  String get sesEslemeleriKaydedildi => 'ხმოვანი მატჩები ჩაწერილია!';

  @override
  String get str3YazarNotuAciklama =>
      '3. ავტორის შენიშვნა / აღწერა (სურვილისამებრ)';

  @override
  String get kirpBaslangic => 'მორთვა დაწყება';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'იშოვე ფული შენი ნამუშევრებიდან, გაზარდე ავტორის სტატუსი და მონაწილეობა მიიღო ღონისძიებებში.';

  @override
  String get enCokOkunan => 'ყველაზე წაკითხული';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ მრავალენოვანი ამომხტარი განცხადება წარმატებით გამოქვეყნდა!';

  @override
  String get sesliOkumaTts => 'ხმამაღლა წაკითხვა (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (ვალუტაSym)';

  @override
  String get onizleTest => 'გადახედვა (ტესტი)';

  @override
  String get ceviriHatasiE => 'თარგმანის შეცდომა: ე';

  @override
  String get hataE => 'შეცდომა: ე';

  @override
  String get sesDosyasiSecilirkenHata => 'შეცდომა აუდიო ფაილის არჩევისას: ე';

  @override
  String get konumAlinamadiE => 'მდებარეობის მიღება ვერ მოხერხდა: ე';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'რემონტი ინახავს თანმიმდევრობის მონაცემებს.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ წარმატებით მიეწოდება ყველა მომხმარებელს.';

  @override
  String get anaSayfayaDon => 'დაბრუნება მთავარ გვერდზე';

  @override
  String get yeniSohbetBaslat => 'ახალი ჩატის დაწყება';

  @override
  String get satis => 'გაყიდვები';

  @override
  String get vazgec => 'გაუქმება';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'დაწერეთ მკვეთრი წინადადება ან ციტატა, რომელიც მიიპყრობს მკითხველის ყურადღებას.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'განაახლეთ ურეკლამო გამოცდილებისთვის, ექსკლუზიური ეპიზოდებისთვის და სხვა.';

  @override
  String get koleksiyonAdi => 'კოლექციის სახელი...';

  @override
  String get yeniYorum => 'ახალი კომენტარი';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'თქვენი ამბავი ხილული გახდება მკითხველებისთვის. გსურთ გაგრძელება?';

  @override
  String get kucult => 'შემცირება';

  @override
  String get sistemOnarildiResult => '✅ სისტემის შეკეთება: შედეგი[';

  @override
  String get topluSistemMesaji => 'მასობრივი სისტემის შეტყობინება';

  @override
  String get str365Gun1Yil => '365 დღე (1 წელი)';

  @override
  String get burasiHenuzBaglanmadi => 'ეს ადგილი ჯერ არ არის დაკავშირებული!';

  @override
  String get dileOzelTopluBildirim => 'ენის სპეციფიკური მასობრივი შეტყობინება';

  @override
  String get mesajIcerigi => 'შეტყობინების შინაარსი';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'ეპიზოდები, რომელთა მოსმენა შეგიძლიათ ოსტატი ხმის მსახიობებისგან';

  @override
  String get ayarlarYakindaEklenecek => 'პარამეტრები მალე დაემატება';

  @override
  String get simdiYukselt => 'განაახლეთ ახლავე';

  @override
  String get yorumBegenisi => 'კომენტარის მოწონებები';

  @override
  String get oynatmaHatasiE => 'დაკვრის შეცდომა: ე';

  @override
  String get gorselAfisUrlIstege =>
      'სურათის / ბანერის URL (არასავალდებულო - საერთო)';

  @override
  String get hemenBaslayalim => 'დავიწყოთ ახლავე!';

  @override
  String get gecersizGorselUrl => '⚠️ სურათის URL არასწორია';

  @override
  String get ileri => 'წინ';

  @override
  String get gumus => 'ვერცხლი';

  @override
  String get yazarlar => 'ავტორები';

  @override
  String get siteyeDon => 'საიტზე დაბრუნება';

  @override
  String get destekYaniti => 'მხარდაჭერის პასუხი';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'გააზიარეთ ციტატები აღმოჩენის არხში';

  @override
  String get str1HikayeBaglantisiIstege => '1. ამბის ბმული (სურვილისამებრ)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 streak day serial • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'ავტომატურად განახლდება ყოველთვიურად';

  @override
  String get ornIncele => 'მაგ: მიმოხილვა';

  @override
  String get yetiskinIcerik18 => 'ზრდასრულთა კონტენტი (18+)';

  @override
  String get yorumunuzGonderildi => 'თქვენი კომენტარი გაიგზავნა!';

  @override
  String get baskaBirHikayedenIlham => 'სხვა ისტორიით შთაგონებული';

  @override
  String get baslikVeIcerikBos =>
      'სათაური და შინაარსი არ შეიძლება იყოს ცარიელი!';

  @override
  String get lutfenOnceBirDilde =>
      'გთხოვთ დაწეროთ სათაური და შეტყობინება ჯერ ერთ ენაზე, შემდეგ ავტომატური თარგმნა.';

  @override
  String get herkeseGonder => 'გაუგზავნე ყველას';

  @override
  String get kapakFotografi => 'ყდის ფოტო';

  @override
  String get cikar => 'ინტერესი';

  @override
  String get henuzYasVerisiBulunmuyor => 'ასაკობრივი მონაცემები ჯერ არ არის.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'სათაური (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'გთხოვთ შეიყვანოთ ციტატა ან თიზერის ტექსტი.';

  @override
  String get mesajiniz => 'შენი მესიჯი...';

  @override
  String get hataOlustuE => 'მოხდა შეცდომა: ე';

  @override
  String get bildirimlerGonderiliyor => '🚀 შეტყობინებები იგზავნება...';

  @override
  String get yalnizcaCodex => 'მხოლოდ კოდექსი';

  @override
  String get toplulugunEnCokOkudugu =>
      'ისტორიები, რომლებსაც საზოგადოება ყველაზე მეტად კითხულობს და საუბრობს';

  @override
  String get ortakliktanCikar => 'გასვლა პარტნიორობა';

  @override
  String get bolumKaydedildi => 'ეპიზოდი ჩაწერილია';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'წვდომა სისტემის ადმინისტრირებაზე, მოდერაციაზე, ფინანსებზე და გამოფენის ინსტრუმენტებზე.';

  @override
  String get alintilandi => 'ციტირებული';

  @override
  String get dahaFazlaGor => 'იხილეთ მეტი';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'დაწყება Wizard-ით (შესავალი + 2 დასრულება)';

  @override
  String get str1Gun => '1 დღე';

  @override
  String get gorselGonder => 'სურათის გაგზავნა';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'არ არის მომლოდინე სააბონენტო აპლიკაციები.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ აუდიო ისტორიები და ნარატივები';

  @override
  String get bolumSilindi => 'განყოფილება წაშლილია';

  @override
  String get ornHarikaHaber => 'მაგ: კარგი სიახლე! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'დეტალურად აღწერეთ თქვენი ამბავი და გაუზიარეთ იგი მსოფლიოს';

  @override
  String get hikayeleriniKesfetYazVe =>
      'აღმოაჩინეთ, დაწერეთ და გააზიარეთ თქვენი ისტორიები.';

  @override
  String get hikayeyiGoruntule => 'სიუჟეტის ნახვა';

  @override
  String get bildirimBasligi => 'შეტყობინების სათაური';

  @override
  String get ornYeniBolumYayinlandi =>
      'მაგ: ახალი ეპიზოდი გამოვიდა, წაიკითხეთ ახლავე! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'საზოგადოების ახალი ბრწყინვალე მწერლები';

  @override
  String get silinecek => 'წაიშლება';

  @override
  String get buPaneleErismekIcin => 'ამ პანელზე შესასვლელად უნდა შეხვიდეთ.';

  @override
  String get str2AlintiTeaserMetni => '2. ციტატა და ტიზერის ტექსტი';

  @override
  String get henuzAktifOkurVerisi =>
      'აქტიური მკითხველის მონაცემები ჯერ არ არის.';

  @override
  String get tirnakIcineAl => '❝ ჩადეთ ბრჭყალებში';

  @override
  String get ornBolum4 => 'მაგ: თავი 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ განახლებულია მრავალენოვანი განცხადება!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ მომხმარებლების რაოდენობა განახლებულია, გამოსწორებულია დაკარგული პროფილი!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'დამალული მარგალიტები მაღალი ქულებით, რომლებიც ელოდება აღმოჩენას';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'მორთვა ბოლოს (წაშლა)';

  @override
  String get kapsamliSistemOnarimi => 'სისტემის ყოვლისმომცველი შეკეთება';

  @override
  String get romanVeyaOykuKurgusu => 'შექმენით რომანი ან მოთხრობა';

  @override
  String get str4GorselDegradeTasarimi => '4. ვიზუალური და გრადიენტური დიზაინი';

  @override
  String get henuzBolumEklenmemis => 'ჯერ არ არის დამატებული თავები.';

  @override
  String get lutfenBirAlintiVeya1 => 'გთხოვთ დაწეროთ ციტატა ან ბუნდოვანი.';

  @override
  String get teaserPaylas => 'გააზიარე თიზერი';

  @override
  String get monetizationAndResponsibilities =>
      'ფულის გამომუშავება, შესყიდვა და პასუხისმგებლობა';

  @override
  String get voiceMappingsSaved => 'ხმოვანი მატჩები ჩაწერილია!';

  @override
  String get storyLinkOptional => '1. ამბის ბმული (სურვილისამებრ)';

  @override
  String get quoteTeaserTextTitle => '2. ციტატა და ტიზერის ტექსტი';

  @override
  String get writeCatchySentenceOrQuote =>
      'დაწერეთ მკვეთრი წინადადება ან ციტატა, რომელიც მიიპყრობს მკითხველის ყურადღებას.';

  @override
  String get authorNoteOptional =>
      '3. ავტორის შენიშვნა / აღწერა (სურვილისამებრ)';

  @override
  String get addShortNoteOrContext =>
      'შეგიძლიათ დაამატოთ მოკლე სქოლიო ან კონტექსტი.';

  @override
  String get imageAndGradientDesign => '4. ვიზუალური და გრადიენტური დიზაინი';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'ატვირთეთ მორგებული ფონის ფოტო ან შეცვალეთ ფერის გრადიენტები.';

  @override
  String get copyrightBelongsToMe =>
      'ამ ისტორიის საავტორო უფლებები მე მეკუთვნის.';

  @override
  String get matureContent18 => 'ზრდასრულთა კონტენტი (18+)';

  @override
  String get storyContainsMatureContent =>
      'ეს ამბავი შეიცავს ზრდასრულთა შინაარსს.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'ექსკლუზიური სერიები, რომლის წაკითხვა მხოლოდ Codex-ზე შეგიძლიათ';

  @override
  String get mostReadAndDiscussedStories =>
      'ისტორიები, რომლებსაც საზოგადოება ყველაზე მეტად კითხულობს და საუბრობს';

  @override
  String get top10ReadStories => 'ტოპ 10 ყველაზე წაკითხული ისტორია';

  @override
  String get audioStoriesAndNarrations => '🎙️ აუდიო ისტორიები და ნარატივები';

  @override
  String get episodesNarratedByMasters =>
      'ეპიზოდები, რომელთა მოსმენა შეგიძლიათ ოსტატი ხმის მსახიობებისგან';

  @override
  String get magicAdventureSchoolUniverses =>
      'მაგია, სათავგადასავლო, სკოლა და ჩაძირული სამყაროები';

  @override
  String get newShiningAuthorsOfCommunity =>
      'საზოგადოების ახალი ბრწყინვალე მწერლები';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'დამალული მარგალიტები მაღალი ქულებით, რომლებიც ელოდება აღმოჩენას';

  @override
  String get manageAccountSecurityPreferences =>
      'მართეთ თქვენი ანგარიშის უსაფრთხოება და მომხმარებლის პარამეტრები.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'იშოვე ფული შენი ნამუშევრებიდან, გაზარდე ავტორის სტატუსი და მონაწილეობა მიიღო ღონისძიებებში.';

  @override
  String get platformRulesTermsPrivacy =>
      'პლატფორმის წესები, გამოყენების პირობები და კონფიდენციალურობის პოლიტიკა.';

  @override
  String get accessAdminToolsAndFinance =>
      'წვდომა სისტემის ადმინისტრირებაზე, მოდერაციაზე, ფინანსებზე და გამოფენის ინსტრუმენტებზე.';

  @override
  String get startNewStory => 'დაიწყე ახალი ამბავი';

  @override
  String get createNovelOrStoryPlot => 'შექმენით რომანი ან მოთხრობა';

  @override
  String get shareQuoteInExploreFeed => 'გააზიარეთ ციტატები აღმოჩენის არხში';

  @override
  String get supportReply => 'მხარდაჭერის პასუხი';

  @override
  String get invalidImageUrlWarning => '⚠️ სურათის URL არასწორია';

  @override
  String get incomeHeader => 'შემოსავალი';

  @override
  String get expenseHeader => 'მიდის';

  @override
  String get salesHeader => 'გაყიდვა';

  @override
  String get bulkSystemMessage => 'მასობრივი სისტემის შეტყობინება';

  @override
  String get sendsNotificationToAllUsers =>
      'აგზავნის შეტყობინებას ყველა მომხმარებლისთვის.';

  @override
  String get languageSpecificBulkNotification =>
      'ენის სპეციფიკური მასობრივი შეტყობინება';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'ის აგზავნის emoji ყვავილების შეტყობინებებს მომხმარებლის მოწყობილობის ენის მიხედვით.';

  @override
  String get updateRankings => 'რეიტინგის განახლება';

  @override
  String get repairsRecordOrderData =>
      'რემონტი ინახავს თანმიმდევრობის მონაცემებს.';

  @override
  String get comprehensiveSystemRepair => 'სისტემის ყოვლისმომცველი შეკეთება';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'შლის ყველა ghost მონაცემს და სინქრონიზებს მრიცხველებს რეალურ მონაცემებთან.';

  @override
  String get coverPhotoLabel => 'ყდის ფოტო';

  @override
  String get coverPhotoDesc =>
      'დიდი სურათი, რომელიც გამოჩნდება თქვენი პროფილის ზედა ნაწილში. რეკომენდირებულია: 1500x500px';

  @override
  String get profilePhotoLabel => 'პროფილის ფოტო';

  @override
  String get profilePhotoDesc =>
      'წრიული ავატარი, რომელიც გამოჩნდება თქვენს ისტორიებსა და კომენტარებში.';

  @override
  String get silverTier => 'ვერცხლი';

  @override
  String get goldTier => 'ოქროს';

  @override
  String get payAction => 'გადახდა';

  @override
  String get deleteStoryPermanentlyDesc =>
      'ამ მოქმედების გაუქმება შეუძლებელია. თქვენი ამბავი, მისი თავები და პერსონაჟები მთლიანად წაშლილია.';

  @override
  String get sendAction => 'გაგზავნა';

  @override
  String get quotedLabel => 'ციტირებული';

  @override
  String get likesLabel => 'მოსწონს';

  @override
  String get commentLikesLabel => 'კომენტარის მოწონებები';

  @override
  String get newReplyLabel => 'ახალი პასუხი';

  @override
  String get chaptersHeader => 'სექციები';

  @override
  String get appearanceHeader => 'ხედვა';

  @override
  String get libraryNav => 'ბიბლიოთეკა';

  @override
  String get evetOkumaEkraninda => 'დიახ! კითხვის ეკრანზე';

  @override
  String get epikDunyalar => 'ეპიკური სამყაროები';

  @override
  String get kaldiginYerdenDevamEt => 'განაგრძეთ იქ, სადაც დატოვეთ';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'დრო იყო ილუზია; ამ ილუზიაში დაკარგული ორი სული ვიყავით.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'ფასების პარამეტრების შესაცვლელად, ჯერ უნდა გამოაქვეყნოთ ფასიანი ორიგინალური ნამუშევარი ავტორის პორტალიდან.';

  @override
  String get danAlmakGerekebilirVeya =>
      'შეიძლება დაგჭირდეთ მისი მიღება ან უბრალოდ MainScreen-დან';

  @override
  String get sifremiUnuttum => 'დაგავიწყდათ ჩემი პაროლი?';

  @override
  String get kalbimeDanisirim => 'ჩემს გულს ვეკითხები';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World არის სპეციალური განყოფილება, რომელიც საშუალებას გაძლევთ დეტალურად აღწეროთ ამბის სამყარო. მას აქვს სამი ჩანართი:\\n\\n• პერსონაჟები: ისტორიის პერსონაჟების პროფილები, მახასიათებლები და ურთიერთობები.\\n• სამყარო და ლექსიკონი: ისტორიისთვის სპეციფიკური ტერმინები, ადგილები და ცნებები.\\n• ქრონოლოგიური ხაზი: სიუჟეტის მოვლენების ქრონოლოგიური თანმიმდევრობა.\\n\\nამბის დეტალების გვერდზე.';

  @override
  String get tartismaCodex => 'დისკუსია - კოდექსი';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount თავი';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'ავტორის ბეჯის შეცდომა: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'შესრულების მეტრიკა';

  @override
  String get hikayeDiliniSecin => 'აირჩიეთ სიუჟეტის ენა';

  @override
  String get maceraVeKesif => 'თავგადასავალი და გამოკვლევა';

  @override
  String get baglanmadi => 'არ არის დაკავშირებული!';

  @override
  String get islemIptalEdildi => 'ტრანზაქცია გაუქმდა.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store უსაფრთხო გადახდა';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs რეგისტრირებული მომხმარებელი';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'დასასრულის დრო უნდა იყოს დაწყებამდე!';

  @override
  String get kuslar => 'ჩიტები';

  @override
  String get ispanya => 'ესპანეთი';

  @override
  String get ctrOrani => 'CTR მაჩვენებელი';

  @override
  String get premium => 'პრემიუმი\\';

  @override
  String get hizliGecildi => 'ეს იყო სწრაფი';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'განბლოკეთ $coinCost მონეტებით';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'დამატებულია: $widget.currentEffects!.სიგრძე';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'ფონური შეტყობინების დამმუშავებლის შეცდომა: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'ფასდაკლებით ყიდვისას (მთელი წიგნი)';

  @override
  String get aytugCan => 'აიტუგ ქანი';

  @override
  String get empatiVeSefkat => 'თანაგრძნობა და თანაგრძნობა';

  @override
  String get yetersizBakiyeVeyaBir => 'არასაკმარისი თანხები ან მოხდა შეცდომა.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'გააკეთეთ ეს განყოფილება მხოლოდ თქვენი აბონენტებისთვის.';

  @override
  String get codexCoinPackage => 'კოდექსის მონეტების პაკეტი';

  @override
  String get muzikZatenCaliyor => 'მუსიკა უკვე უკრავს.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper გამართვა: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'გაყიდვების ანგარიშები';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'გადადით პროფილზე > პარამეტრები > ენა თურქულ, ინგლისურ და სხვა მხარდაჭერილ ენებს შორის გადასართავად.';

  @override
  String get hakkimizda => 'ჩვენს შესახებ';

  @override
  String get kategori => 'კატეგორია';

  @override
  String get guvendigimInsanlaraSorarim =>
      'ვეკითხები იმ ადამიანებს, ვისაც ვენდობი';

  @override
  String get kalpCarpintisi => 'გულის პალპიტაციები';

  @override
  String get sistemTemaAyarlari => 'სისტემის და თემის პარამეტრები';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x სიჩქარე';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee მონეტები';
  }

  @override
  String get butonuylaErisebilirsiniz => 'მასზე წვდომა შეგიძლიათ ღილაკით.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'თუ თქვენ ვერ ხედავთ ელფოსტას თქვენს შემოსულებში, გთხოვთ, შეამოწმოთ თქვენი **Spam** საქაღალდე.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.დღის წინ';
  }

  @override
  String get savastaHangiSilahiSecersin => 'რომელ იარაღს აირჩევდით ბრძოლაში?';

  @override
  String get insanSesiniOnPlana => 'წინა პლანზე გამოაქვს ადამიანის ხმა';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'თქვენი პირველი მოთხრობის შესაქმნელად';

  @override
  String get aylikAbonelik => 'ყოველთვიური გამოწერა';

  @override
  String get gonderiniYenidenPaylasti => '] ხელახლა გააზიარა თქვენი პოსტი.';

  @override
  String get elaraYilmaz => 'ელარა ილმაზი';

  @override
  String populerAkisHatasiE(Object e) {
    return 'პოპულარული ნაკადის შეცდომა: $e';
  }

  @override
  String get istatistiklerPerformans => 'სტატისტიკა და შესრულება';

  @override
  String get butonunuKullanin => 'გამოიყენეთ ღილაკი.';

  @override
  String get morRuya => 'მეწამული სიზმარი';

  @override
  String get ruyalarindaNeGorursun => 'რას ხედავთ სიზმარში?';

  @override
  String get liderBenYonetirim => 'ლიდერი - მე მივყავარ';

  @override
  String get studyoYankisi => 'სტუდია ეხო';

  @override
  String get yazarinMelekYatirimcisiOl => 'გახდი ავტორის ანგელოზი ინვესტორი';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex მონეტა ავტომატურად ირიცხება თქვენს ანგარიშზე ყოველთვიურად.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'თქვენს შეტყობინებებზე წვდომა შეგიძლიათ ზედა ზოლში ზარის ხატიდან. თქვენ მიიღებთ შეტყობინებებს ისეთი მოვლენების შესახებ, როგორიცაა ახალი მიმდევრები, ეპიზოდების მოწონებები, კომენტარები და მატჩები.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'დაიწყეთ თქვენი თავების წერა რომელიმე ფორმატის არჩევით. თქვენ შეგიძლიათ თქვენი ტექსტის ფორმატირება მოწინავე მდიდარი ტექსტის რედაქტორით.';

  @override
  String get baskalariniKorumayaCalisirim => 'ვცდილობ დავიცვა სხვები';

  @override
  String get hikayeninBuKisminiHenuz =>
      'თქვენ ჯერ არ დაგიწერიათ ისტორიის ეს ნაწილი...';

  @override
  String get digerBelirtilmemis => 'სხვა / დაუზუსტებელი';

  @override
  String get hikayeTamamlandiMi => 'ისტორია დასრულებულია?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'შეცდომა პროფილის მიღებისას: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'შეგიძლიათ სამუდამოდ წაშალოთ თქვენი ანგარიში პროფილიდან > პარამეტრები > ანგარიშის მენეჯმენტი. წაშლისთვის საჭიროა პაროლის დადასტურება. ეს ქმედება შეუქცევადია და თქვენი ყველა ისტორია, კომენტარი და მონაცემი სამუდამოდ წაიშლება.';

  @override
  String get abonelikBasarili => 'გამოწერა წარმატებულია!';

  @override
  String get esi => 'ცოლი';

  @override
  String get sirlar => 'საიდუმლოებები';

  @override
  String get enKaliteliGorunumIcin =>
      'საუკეთესო ხარისხის ხედვისთვის, გირჩევთ აირჩიოთ სურათი 1:1 თანაფარდობით (კვადრატი) და მინიმუმ 1080x1080 პიქსელი ზომით.';

  @override
  String get rusca => '🇷🇺 რუსული (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'მოკლე აღწერა (Sinopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'აფრენამდე ათი წამი. უკან არ მომიხედავს, სანამ სამყარო ქვევით პატარა ცისფერი წერტილი გახდა. ჩვენ ბოლო ცოცხალი ხალხი ვიყავით.';

  @override
  String get ogle => 'შუადღე';

  @override
  String get eserUcretlendirmesi => 'სამუშაოს ფასი';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item. დარჩენილი დღეები დღეები';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'არ არის დაკავშირებული არსად (შეეხეთ ასარჩევად)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'ისტორიის ანგელოზი ინვესტორები (ბოს კედელი)';

  @override
  String get yonetimPaneli => 'ადმინისტრაციული პანელი';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'დამადასტურებელი ელფოსტა კვლავ გაიგზავნა. გთხოვთ, შეამოწმოთ თქვენი შემომავალი.';

  @override
  String get yeniProfilCercevenAktif => 'თქვენი ახალი პროფილის ჩარჩო აქტიურია!';

  @override
  String get karanlikOrmanaDogruKossun => 'დაე, გაიქცეს ბნელი ტყისკენ';

  @override
  String get yasSiniri => 'ასაკობრივი ლიმიტი';

  @override
  String get kategori1 => 'კატეგორია *';

  @override
  String get seftali => '🍑 ატამი';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'წარმატებული';

  @override
  String get ispanyolcaEs => 'ესპანური (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'ყველა რეკლამა ამოღებულია, კითხვის უწყვეტი გამოცდილება.';

  @override
  String get ortalamaOkunmaHikaye => 'საშუალო წაკითხული / ისტორიები';

  @override
  String get derinSulardaGecenBir => 'ბრძოლა გადარჩენისთვის ღრმა წყლებში.';

  @override
  String get cevrimici => ') • ონლაინ';

  @override
  String get gecmistenSil => 'წაშალეთ ისტორიიდან';

  @override
  String get sosyalMedyaBaglantilar => 'სოციალური მედია და ბმულები';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle პირდაპირ ეთერშია! ახლავე დაიწყე კითხვა.';
  }

  @override
  String get userProfileSynced => '👤 მომხმარებლის პროფილი სინქრონიზებულია';

  @override
  String get kapakResmi => 'საფარის სურათი';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - პროფილი - კოდექსი';
  }

  @override
  String get yazili => 'დაწერილი';

  @override
  String get tartismaKonusu => 'განხილვის თემა';

  @override
  String get googlePlayUzerinden => 'Google Play-ს მეშვეობით';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'მოუსმინეთ $widget-დან.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount ფასდაკლება';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'აბზაცები.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'მოთხრობის სათაური';

  @override
  String get hizSpeed => 'სიჩქარე';

  @override
  String get yeniMesajYaz => 'დაწერეთ ახალი შეტყობინება';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'ვწუხვარ, შეცდომებს ყველა უშვებს';

  @override
  String get topluBildirimGonder => 'მასობრივი შეტყობინების გაგზავნა';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'საიდუმლო კუნძული: პირველი ნაბიჯი';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'შეტყობინების ნებართვა გაცემულია!';

  @override
  String get magarayaSaklan => 'დაიმალე გამოქვაბულში';

  @override
  String get arabic1 => 'არაბული';

  @override
  String get kitapOkurArastirmaYaparim =>
      'ვკითხულობ წიგნებს და ვაკეთებ კვლევას.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice მონეტები / თავი';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(ნახვები) ნახვები';
  }

  @override
  String get earnedcoins => 'მიღებული მონეტები';

  @override
  String get birHikayeninDetaySayfasinda => 'სიუჟეტის დეტალურ გვერდზე';

  @override
  String get arkadaslarimlaVakitGeciririm => 'დროს მეგობრებთან ერთად ვატარებ';

  @override
  String get geriBildirimlerIletisim => 'კავშირი და კონტაქტი';

  @override
  String get aylikAbonelikUcretiCodex =>
      'ყოველთვიური სააბონენტო გადასახადი (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'შეტყობინებების ერთიანი წაშლის შეცდომა (ზოგიერთი შეიძლება უკვე წაშლილი იყოს): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'თქვენ შეგიძლიათ შექმნათ ახალი ამბავი ღილაკზე დაჭერით. დაამატეთ სათაური, საფარის სურათი, კატეგორია, ტეგები და პერსონაჟების ინფორმაცია თქვენს ისტორიას. მერე';

  @override
  String get satinAlmalarGeriYukleniyor =>
      'მიმდინარეობს შესყიდვების აღდგენა...';

  @override
  String get bolumlerHalinde => 'სექციებში';

  @override
  String get okumaEkranininAltKismindaki =>
      'შეგიძლიათ კომენტარი გააკეთოთ ეპიზოდზე კითხვის ეკრანის ბოლოში კომენტარის ხატულაზე დაწკაპუნებით. თქვენ ასევე შეგიძლიათ აირჩიოთ აბზაცი ტექსტში და დატოვოთ კომენტარი პირდაპირ ამ განყოფილებაში.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ შეცდომა მომხმარებლის პროფილის სინქრონიზაციისას: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'ჩუმი სინქრონიზაციის სტატისტიკის შეცდომა: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'ყოველკვირეული ლიდერბორდი';

  @override
  String get toplamBegeni => 'სულ მოწონებები';

  @override
  String get okuyucuSeviyeGruplariRpg => 'მკითხველის დონის ჯგუფები (RPG)';

  @override
  String get ingilizceEn => 'ინგლისური (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'გამოგონებით, რომელმაც შეცვალა სამყარო';

  @override
  String get mutluDonus => 'ბედნიერი დაბრუნება';

  @override
  String get terkSayisi => 'მიტოვებულთა რაოდენობა';

  @override
  String get karanlikSular => 'ბნელი წყლები';

  @override
  String get studyoMikseri => 'სტუდიის მიქსერი';

  @override
  String get golgeSehir => 'ჩრდილოვანი ქალაქი';

  @override
  String get hikayeBasariylaYayinlandi => 'ამბავი წარმატებით გამოქვეყნდა!';

  @override
  String get zirveOdakClimax => 'სამიტის ფოკუსი (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'მზად ხარ წასაკითხად?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'დაამატეთ თანაავტორები, რომლებთან ერთადაც შეგიძლიათ დაწეროთ ან შეცვალოთ თქვენი ამბავი.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'მომხმარებლის სახელის ცვლილებები შეზღუდულია. $days-ის შემდეგ შეგიძლიათ აირჩიოთ ახალი სახელი.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'გავხდი ]! რომელი პერსონაჟი ხარ? #კოდექსი';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'როდესაც სამყაროს ბოლო კიდეზე ვიდექი, უკან დასახევი არაფერი იყო.';

  @override
  String get kitaplar => 'წიგნები';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 მომხმარებლის პროფილი ქეშირებულია: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin არის აპსშიდა ვირტუალური ვალუტა. შეგიძლიათ მიიღოთ შემოსავალი შემდეგი გზებით:\\n\\n• ყოველდღიური შესვლა\\n• ისტორიების კითხვა\\n• კომენტარის გაკეთება\\n• მიღწევების სამკერდე ნიშნები\\n• ლიდერბორდის მაღალი რეიტინგი\\n\\nასევე მონეტების მაღაზია\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'თქვენ შეგიძლიათ გაუგზავნოთ მონეტის წვერი ავტორს ხატზე დაწკაპუნებით. ეს შესანიშნავი გზაა ავტორის მხარდასაჭერად.';

  @override
  String get tumVerileriToplarim => 'მე ვაგროვებ ყველა მონაცემს';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match არის სოციალური ფუნქცია, რომელიც საშუალებას გაძლევთ შეადაროთ სხვა მკითხველებს მსგავსი კითხვის გემოვნებით. შეგიძლიათ მოიწონოთ ან გადასცეთ სხვა მომხმარებლებს Tinder-ის მსგავსი დარტყმის ინტერფეისით. თუ არის ორმხრივი ლაიქები, თქვენ დაგემთხვევათ და პირდაპირ შეგიძლიათ დაიწყოთ ჩატი. თქვენ შეგიძლიათ მიუთითოთ სასურველი ჟანრი და ენის კრიტერიუმები ფილტრის პარამეტრებით.';

  @override
  String get populer => 'პოპულარული';

  @override
  String get dunya => 'მსოფლიო';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'თქვენ ჯერ არ დაგიმატებიათ მკითხველის გადაწყვეტილება.\\nშეგიძლიათ დაამატოთ მაქსიმუმ 2 განსხვავებული გზა.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'აუდიო დამკვრელის შექმნა ვერ მოხერხდა: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'გამოწერა იმართება Google Play-ს მეშვეობით. ის ავტომატურად განახლდება, თუ არ გაუქმდება ვადის გასვლამდე მინიმუმ 24 საათით ადრე.';

  @override
  String get buyu => 'მაგია';

  @override
  String get yuksekOnemliBildirimler => 'მაღალი მნიშვნელოვანი შეტყობინებები';

  @override
  String get isimsiz => 'უსათაურო';

  @override
  String get belcika => 'ბელგია';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'ფასი წარმატებით განახლდა! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungsბმული ელექტრონული ფოსტის gesendet. Bitte überprüfen Sie Ihren Posteingang (და Spam-Ordner) და დააწკაპუნეთ Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'აირჩიეთ გრადიენტური ფერი';

  @override
  String get yazardanOzel => '📖 სპეციალური ავტორისგან';

  @override
  String get ozelLinkUrlHttps => 'მორგებული ბმულის URL (https://...)';

  @override
  String get etiketler => 'ტეგები';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ სისტემა გარემონტებულია: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'სასწრაფოდ ვიღებ ზომებს';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'ამბავი ძიების შეცდომა: $e';
  }

  @override
  String get bildirim => 'შეტყობინება';

  @override
  String get hayattaEnOnemliDegerin =>
      'რა არის თქვენი ყველაზე მნიშვნელოვანი ღირებულება ცხოვრებაში?';

  @override
  String get buBolumSadeceYazarin =>
      'ეს განყოფილება ექსკლუზიურია მხოლოდ ავტორის აბონენტებისთვის. მის წასაკითხად უნდა გამოიწეროთ ავტორი.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] უპასუხა კომენტარს: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ხატულა კითხვის ეკრანზე, რათა გაუგზავნოთ მონეტის წვერი ავტორს. ეს\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ელფოსტა ჯერ არ არის დამოწმებული. გთხოვთ, დააწკაპუნოთ ბმულზე თქვენს შემოსულებში.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'ჩამოთვალეთ და მართეთ თქვენ მიერ დაბლოკილი მომხმარებლები.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'თვალს ვერ ვაშორებდი. ჩვენ ორნი ვიყავით წვიმაში და თითქოს დრო გაჩერდა.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio არის პროფესიონალური ინსტრუმენტი, რომელიც საშუალებას გაძლევთ ჩაწეროთ თქვენი ამბავი აუდიო საშუალებით. შეგიძლიათ ჩაწეროთ აუდიო, შეაჩეროთ ის, დაამატოთ მარკერები, დაარეგულიროთ სიჩქარე და დაარედაქტიროთ თქვენი ჩანაწერი. ჩაწერილი ხმები შეიძლება დაემატოს თქვენი ისტორიის ნაწილებს ხმოვანი თხრობის სახით.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'გადატვირთვის ელფოსტის გაგზავნა ვერ მოხერხდა:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'შეცდომა: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'შესრულებულია!';

  @override
  String get instagramKullaniciAdi => 'Instagram მომხმარებლის სახელი';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail ასევე გადაამოწმეთ';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'შეტყობინება მიღებულია ფონზე: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'ჩატის შექმნის შეცდომა: მომხმარებლის მონაცემები ვერ მოიძებნა';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- დაბადების თარიღი=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'უბრალოდ აუდიო დანამატი ვერ მოიძებნა: $e';
  }

  @override
  String get profildekiKanalAdi => 'არხის სახელი პროფილში';

  @override
  String get yonet => 'მართვა';

  @override
  String get yazarAdiVeyaKullanici =>
      'შეიყვანეთ ავტორის სახელი ან მომხმარებლის სახელი';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'სიუჟეტის პარამეტრები და მეტამონაცემები';

  @override
  String get toplulukGundemi => 'საზოგადოების დღის წესრიგი';

  @override
  String get userProfileSynced1 => '✅ მომხმარებლის პროფილი სინქრონიზებულია';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'არგუმენტის ძიების შეცდომა: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'თუ თქვენი ამბავი დასრულებულია, ჩართეთ ეს ვარიანტი.';

  @override
  String countKullanici(int count, String pct) {
    return '$count მომხმარებლები (%$count)';
  }

  @override
  String get caylak => 'ახალბედა';

  @override
  String get baslangicSecildiIlerletip => 'შერჩეული დაწყება. წინასწარ';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'დადასტურების შემდეგ, მითითებული თანხა ჩამოიჭრება თქვენი საფულედან. თქვენი მხარდაჭერა უშუალოდ ავტორს აღწევს!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'მუსიკალური სერვისი მიუწვდომელია - გამოტოვებულია.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'შეყვანის ფაილი ვერ მოიძებნა: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'თქვენ უკვე გაქვთ არხი. თქვენ შეგიძლიათ შექმნათ მხოლოდ ერთი არხი.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ ყველაზე აქტიური მომხმარებლები და კითხვის დრო';

  @override
  String get toplamBolum => 'სულ სექცია';

  @override
  String get emailAdresineBirDogrulama =>
      'ჩვენ გამოგიგზავნეთ დამადასტურებელი ბმული ელფოსტაზე. გთხოვთ, შეამოწმოთ თქვენი შემომავალი (და სპამი) და დააწკაპუნეთ ბმულზე.';

  @override
  String get isiHaritasi => 'სითბოს რუკა';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'ინტერაქტიულ სიუჟეტებში მკითხველი თავად განსაზღვრავს ისტორიის მიმდინარეობას მათ მიერ გაკეთებული არჩევანით.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'ავტორებს შეუძლიათ გადააქციონ მონეტის შემოსავალი მათი ჩაკეტილი განყოფილებებიდან რეალურ ფულში. თქვენ შეგიძლიათ ნახოთ თქვენი მთლიანი შემოსავალი, საგადასახადო გამოქვითვები და წმინდა მოგება თქვენი საფულის ეკრანზე. თქვენ შეგიძლიათ შექმნათ გატანის მოთხოვნა, როდესაც მიაღწევთ მინიმალურ თანხას.';

  @override
  String get favoriRepligimOldu => 'ჩემი საყვარელი ხაზი გახდა';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'განცხადების ტექსტი ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice მონეტები';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'წაიკითხეთ ათასობით ორიგინალური ისტორია, დაწერეთ თქვენი საკუთარი სამყარო და დაუკავშირდით მკითხველთა დიდ საზოგადოებას.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.წუთის წინ';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'შეცდომა მომხმარებლის პროფილი: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'როგორია თქვენი პირველი რეაქცია, როცა საფრთხეს წააწყდებით?';

  @override
  String get maincharacters => 'მთავარი პერსონაჟები';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ ქალაქსა და ქვეყანაში დისტრიბუცია';

  @override
  String get deniseFrancais => 'დენიზი (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'წვდომა ყველა ადმინისტრაციულ ინსტრუმენტზე, სტატისტიკის, გაყიდვების, გატანის მოთხოვნების, ავტორის დადასტურებების, მაღაზიის ვიტრინისა და სისტემის პარამეტრების ჩათვლით.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'სიტყვები - დიპლომატია საუკეთესო იარაღია';

  @override
  String get barisGetirenBirLider => 'როგორც ლიდერი, რომელსაც მოაქვს მშვიდობა';

  @override
  String get abonelikBasvurulari => 'სააბონენტო აპლიკაციები';

  @override
  String get icerikBos => 'შინაარსი ცარიელია...';

  @override
  String get silver => 'ვერცხლი';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'მომხმარებლის_პროფილი_$userId';
  }

  @override
  String get finansalGelirPipeline => 'ფინანსური შემოსავლის მილსადენი';

  @override
  String get emojiEkleHizliDokun => 'Emoji-ის დამატება (სწრაფი შეხება):';

  @override
  String get ortalamaBegeniHikaye => 'საშუალო მოწონებები / ისტორიები';

  @override
  String get murdum => '🌙 ქლიავი';

  @override
  String get epostamiDogruladim => 'მე შევამოწმე ჩემი ელფოსტა';

  @override
  String get buEserUcretsizdirGelir =>
      'ეს ნამუშევარი უფასოა. შემოსავლის სტატისტიკის სანახავად, თქვენ უნდა გახადოთ პროდუქტი პრემიუმ / გადახდილი პარამეტრების პანელიდან.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'განბლოკოთ ყველა თავი $price მონეტისთვის? (20% ფასდაკლება!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'მომხმარებლის მრიცხველის მოპოვება CompleteProfileScreen-ში ვერ მოხერხდა: $e';
  }

  @override
  String get inceleniyor => 'განხილვის პროცესშია';

  @override
  String get premiumUyeliginizAktif => 'თქვენი პრემიუმ წევრობა აქტიურია!';

  @override
  String get enPopuler => 'ყველაზე პოპულარული';

  @override
  String get ispremium => 'არის პრემიუმი';

  @override
  String get bizeUlasin => 'დაგვიკავშირდით';

  @override
  String get sesiTakipEt => 'მიჰყევი ხმას';

  @override
  String get startingCharacterSession => '🤖 პერსონაჟების სესიის დაწყება...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'პროფილის ჩატვირთვის შეცდომა: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'შეგიძლიათ სხვა მომხმარებლებთან ერთი-ერთზე ისაუბროთ აპს-შიდა შეტყობინებების საშუალებით. თქვენ ასევე შეგიძლიათ მონაწილეობა მიიღოთ ჯგუფურ ჩეთებში საზოგადოების არხებთან შეერთებით. არხები ორგანიზებულია კონკრეტული თემების ირგვლივ.';

  @override
  String get yeniKesifler => '✨ ახალი აღმოჩენები';

  @override
  String get okumaAlaniGenisligi => 'კითხვის არეალის სიგანე';

  @override
  String kesfetHatasiE(Object e) {
    return 'აღმოჩენის შეცდომა: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'ლიდერბორდი აფასებს ავტორებს სხვადასხვა მეტრიკის მიხედვით:\\n\\n• სიტყვების რაოდენობა\\n• ნამუშევრების რაოდენობა\\n• წაკითხვის რაოდენობა\\n• თავების რაოდენობა\\n• მიმოხილვის ქულა\\n• კომენტარების რაოდენობა\\n• მიმდევრების რაოდენობა\\n\\nშეგიძლიათ გაფილტროთ სხვადასხვა მეტრიკის არჩევით. ტოპ 3 მომხმარებელი სპეციალურად გამოსახულია პოდიუმზე.';

  @override
  String get bolumBasinaUcret => 'ფასი თითო ეპიზოდზე';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.დღის წინ';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) გახდი მხარდამჭერი Codex Coin-ით';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style კომენტარები';

  @override
  String get uyariDallananHikayelerYazmak =>
      'გაფრთხილება: განშტოებული ისტორიების წერა სერიოზულ ყურადღებას და დაგეგმვას მოითხოვს. ძალიან რთული სახეობაა. რეკომენდირებულია მხოლოდ გამოცდილი მწერლებისთვის.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'შეგიძლიათ ჩართოთ ხმამაღლა კითხვის რეჟიმი კითხვის ეკრანზე ინსტრუმენტთა პანელზე დინამიკის ხატულაზე დაწკაპუნებით. აპლიკაცია ხმამაღლა კითხულობს განყოფილებას თქვენთვის. შეგიძლიათ დაარეგულიროთ კითხვის სიჩქარე და ხმა. თქვენი პროგრესი ავტომატურად შეინახება.';

  @override
  String get kategoriOlustur => 'შექმენით კატეგორია';

  @override
  String get premiumexpirydate => 'პრემია ვადის გასვლის თარიღი';

  @override
  String get premiumSubscriptionProductNot =>
      'პრემიუმ სააბონენტო პროდუქტი ვერ მოიძებნა';

  @override
  String get buOzellikSuAn =>
      'ეს ფუნქცია ამჟამად გამორთულია ადმინისტრატორის მიერ.';

  @override
  String get premiumBenefits => 'პრემიუმ უპირატესობები';

  @override
  String get katiliSimdiAnladim => 'ახლა მესმის მკვლელის';

  @override
  String get gemiSeniFarkEtti =>
      'გემმა შეგამჩნია! თქვენ უსაფრთხოდ გაერთიანდით ოჯახთან და სახლთან.';

  @override
  String get onceki => 'წინა';

  @override
  String get satirAraligi => 'ხაზების ინტერვალი';

  @override
  String get str0Bolum => '] ?? 0 განყოფილება';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'თქვენ შეგიძლიათ განაახლოთ თქვენი მომხმარებლის სახელი, ბიოგრაფია, პროფილი და ყდის ფოტო ღილაკზე დაწკაპუნებით.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'ინიციალიზაციის შეცდომა: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'შესყიდვების აღდგენა ვერ მოხერხდა: $e';
  }

  @override
  String get guncellendi => 'განახლებულია';

  @override
  String get ozetBlurb => 'შეჯამება / ბუნდოვანი';

  @override
  String get henuzAktifVeyaKayitli =>
      'ჯერ არ არის აქტიური ან დარეგისტრირებული განცხადებები';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI საშუალებას გაძლევთ აწარმოოთ AI-ით აღჭურვილი ჩატი სიუჟეტის პერსონაჟებთან. AI მოდელი მუშაობს პირდაპირ თქვენს მოწყობილობაზე (Codex AI 2B), არ საჭიროებს ინტერნეტს და თქვენი მონაცემები არ ტოვებს თქვენს მოწყობილობას. პერსონაჟების ჩატში წვდომა შეგიძლიათ სიუჟეტის დეტალების გვერდიდან.';

  @override
  String get gencKizEdebiyati => 'ახალგაზრდა გოგონების ლიტერატურა';

  @override
  String get coinbalance => 'მონეტის ბალანსი';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'აუდიო განყოფილება: $titleController.ტექსტი ($titleController)';
  }

  @override
  String get tumunuGor => 'იხილეთ ყველა >';

  @override
  String get bilgiler => 'ინფორმაცია';

  @override
  String get aksam => 'საღამო';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'შეიყვანეთ თქვენი ელ.ფოსტის მისამართი, რომ მიიღოთ პაროლის აღდგენის ბმული.';

  @override
  String bolumlerChapterslength(int count) {
    return 'თავები ($count.სიგრძე)';
  }

  @override
  String get bilinmiyor => 'უცნობი';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'შეამოწმეთ თქვენი მკითხველი, ურთიერთქმედება და თქვენი ისტორიის ზრდის სქემა.';

  @override
  String get kaydirarakHikayeKesfet => 'აღმოაჩინეთ ისტორიები გადაფურცლით';

  @override
  String get dil => 'ენა *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'აუდიოს დაყენების შეცდომა: $e';
  }

  @override
  String get estetikOkumaTemalari => 'ესთეტიკური კითხვის თემები';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] კომენტარი გააკეთა თავის პოსტზე: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'ლიტერატურისა და წარმოსახვის ციფრული სამყარო';

  @override
  String get vitrinIcerik => 'ვიტრინა და შინაარსი';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'აუდიო ეპიზოდი: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'მენეჯმენტის მენიუ';

  @override
  String get ozelKoleksiyonlar => 'სპეციალური კოლექციები';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'ჩაწერეთ ტეგი და შეიყვანეთ';

  @override
  String badgeResetHatasiE(Object e) {
    return 'ბეჯის გადატვირთვის შეცდომა: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - ახალი თავი!';
  }

  @override
  String get characterThoughts => 'პერსონაჟების აზრები';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. თავი';
  }

  @override
  String hataOlustu(String error) {
    return 'მოხდა შეცდომა: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName დისკუსია - კოდექსი';
  }

  @override
  String get fiyatUsd => 'ფასი (\$ USD)';

  @override
  String get gunBatimi => 'მზის ჩასვლა';

  @override
  String get netKazanc => 'წმინდა მოგება';

  @override
  String get onceAnalizEderim => 'ჯერ ვაანალიზებ';

  @override
  String get kapiCalma => 'კარის კაკუნი';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'როდესაც ყველა კარი დაიხურა, ფანჯრებიდან ვარსკვლავებმა დაიწყეს ბრწყინვა.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'ასაკი 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'თვალყური ადევნეთ თქვენს ბალანსს და მართეთ თქვენი გადახდის მოთხოვნები.';

  @override
  String get kapagiDegistir => 'შეცვალეთ საფარი';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple შესვლის შეცდომა: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'შეცდომა სრული პროფილის შენახვისას: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> დაბრუნებული AuthScreen';

  @override
  String get abonelereOzelAvantajlar =>
      'სპეციალური უპირატესობები აბონენტებისთვის:';

  @override
  String get cinsiyetDagilimi => 'გენდერული განაწილება';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 სპეციალური Boss Badge, რომელიც ანათებს კომენტარებში და პროფილში';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'მოთამაშის განკარგვის შეცდომა: $e';
  }

  @override
  String get youCanCreateReading =>
      'თქვენ შეგიძლიათ შექმნათ კითხვის სიები თქვენი პროფილიდან ან შესწავლის განყოფილებიდან. შექმენით თემატური კოლექციები სხვა მომხმარებლებთან გასაზიარებლად (მაგ.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'რედაქტორის ჩატვირთვის შეცდომა: $e';
  }

  @override
  String get yazarStudyosu => 'მწერლის სტუდია';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'შეიტყვეთ, თუ როგორ მუშავდება თქვენი მონაცემები.';

  @override
  String get yoneticiPaneliCodex => 'ადმინისტრაციული პანელი - Codex';

  @override
  String get aliciBulunamadi => 'მყიდველი ვერ მოიძებნა';

  @override
  String get buHikayeyiVeDiger =>
      'ამ მოთხრობისა და სხვა თავების წასაკითხად გთხოვთ შეხვიდეთ თქვენს Codex-ის ანგარიშზე.';

  @override
  String get hikayeSayfasindaki => '👑 სიუჟეტის გვერდზე';

  @override
  String get epostaniziDogrulayin => 'გადაამოწმეთ თქვენი ელფოსტა';

  @override
  String get yanitAlinamadi => 'პასუხი არ მიუღია.';

  @override
  String paylasimHatasiE(Object e) {
    return 'გაზიარების შეცდომა: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'მართეთ გამოწერის პარამეტრები';

  @override
  String bolumI1(Object i) {
    return 'განყოფილება $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'ჩატის ძრავა ვერ ამოქმედდა. გთხოვთ, სცადოთ ხელახლა აპლიკაციის დახურვით და გახსნით.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper გამართვა: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium ყოველთვიური გამოწერით უზრუნველყოფს შემდეგ უპირატესობებს:\\n\\n• ურეკლამო გამოცდილება\\n• 45 Codex მონეტა ყოველთვიურად\\n• სპეციალური პრემიუმ ბეჯი თქვენს პროფილზე და კომენტარებზე\\n\\nგამოწერა იმართება Google Play-ს მეშვეობით.';

  @override
  String get emailDeVerificacoReenviado =>
      'ელ.ფოსტის გადამოწმება. Verifique sua caixa de entrada.';

  @override
  String get francais => 'ფრანგული';

  @override
  String get yetersizCodexCoinBakiyesi => 'Codex Coin-ის არასაკმარისი ბალანსი.';

  @override
  String get bolumdekiDigerOkurlar => 'სხვა მკითხველები განყოფილებაში';

  @override
  String get kategorisiz => 'არაკატეგორიზებული';

  @override
  String get yasGruplari => 'ასაკობრივი ჯგუფები';

  @override
  String get monthlySubscriptionFeeCodex =>
      'ყოველთვიური სააბონენტო გადასახადი (Codex Coin):';

  @override
  String get isaret => 'ნიშანი';

  @override
  String get parazitFiltresi => 'ხმაურის ფილტრი';

  @override
  String paragrafIndex1(int index) {
    return 'პუნქტი #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🢢 დაბალანსებული ნაკადი';

  @override
  String get okumaEkranindaBirMetin =>
      'წაკითხვის ეკრანზე აირჩიეთ ტექსტის ნაჭერი ხანგრძლივი დაჭერით, შემდეგ';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'თქვენ შეგიძლიათ შეინახოთ ამბავი თქვენს მოწყობილობაში, ამბის დეტალების გვერდზე ჩამოტვირთვის ღილაკზე დაწკაპუნებით. ჩამოტვირთული ისტორიების წაკითხვა შესაძლებელია ინტერნეტის გარეშე. თქვენ შეგიძლიათ წვდომა ყველა ისტორიაზე, რომელიც გადმოწერეთ ბიბლიოთეკა > ჩამოტვირთვების ჩანართიდან.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'მიჰყევით ნაკადის შეცდომას: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'ვაანალიზებ სიტუაციას და ვცდილობ გავიგო რატომ';

  @override
  String get ilkYorumuSenYaz => 'იყავი პირველი ვინც დააკომენტარებს! ✨';

  @override
  String get erisimi => 'წვდომა';

  @override
  String get codexcoins => 'კოდისმონეტები';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'ავტორიზაციის სტატუსის შემოწმების შეცდომა: $e';
  }

  @override
  String get eBasin => 'დააჭირეთ .';

  @override
  String get kaydetVeUygula => 'შეინახე და მიმართე';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount კომენტარი';
  }

  @override
  String get biyografiHakkimda => 'ბიოგრაფია / ჩემს შესახებ';

  @override
  String get kararlilikVeGuc => 'სიმტკიცე და სიმტკიცე';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'მხარი დაუჭირეთ სიუჟეტს ადრეულ ეტაპზე და მიიღეთ სპეციალური პრივილეგიები!';

  @override
  String get characteranalysis => 'ხასიათის ანალიზი';

  @override
  String get edebiEstetikYaziTipleri => 'ლიტერატურული და ესთეტიკური შრიფტები';

  @override
  String paragraphsidxviews(Object idx) {
    return 'აბზაცები.$idx.ნახვები';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) წუთი / მომხმარებელი';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 ესპანური (ესპანელი)';

  @override
  String get pasif => 'პასიური';

  @override
  String get studyodanCik => 'დატოვე სტუდია?';

  @override
  String get hedefKitleyiSecin => 'აირჩიეთ სამიზნე აუდიტორია';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'ვუპირისპირდები, პირდაპირ ვლაპარაკობ';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.სიგრძე შედეგი)';
  }

  @override
  String get takipEdiliyor => 'მოჰყვება';

  @override
  String get premiumAvantajlari => 'პრემიუმ უპირატესობები';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'თქვენ შეგიძლიათ დაუყოვნებლივ დაიწყოთ წერა ჩვენს მიერ მონიშნულ ადგილებზე შეხებით!';

  @override
  String get isminiSuAnGeri => 'შეგიძლიათ ახლავე დაიბრუნოთ თქვენი სახელი.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(მოწონს) მოწონება';
  }

  @override
  String get henuzYeniBirAktivite => 'ახალი აქტივობები ჯერ არ არის.';

  @override
  String get str3544Yas => '35-44 წელი';

  @override
  String get francais1 => '🇫🇷ფრანსეი';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'თქვენი თავების რეგულარულად გამოქვეყნება და თქვენი მკითხველის კომენტარებზე პასუხის გაცემა ზრდის თქვენი ამბის აღმოჩენის მაჩვენებელს 60%-ით.';

  @override
  String get gecersizDugum => 'არასწორი კვანძი!';

  @override
  String get okuyucuSayfasi => 'მკითხველის გვერდი';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll შეცდომა: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'გადარქმევა კატეგორია';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'გადამოწმების ელფოსტის ხელახლა გაგზავნა';

  @override
  String get authorispremium => 'autorIsPremium';

  @override
  String get llBeDirectedTo => 'მიმართული იქნება მონეტების მაღაზიაში.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'ადმინისტრატორის პანელი ხელმისაწვდომია მხოლოდ სისტემის ადმინისტრატორებისთვის. თქვენ არ გაქვთ ამ გვერდზე წვდომის უფლება.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'შეცდომა მომხმარებლის პოსტების მიღებისას: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.დღეებში ~/ 365 წლის წინ';
  }

  @override
  String get paragraphindex => 'აბზაცის ინდექსი';

  @override
  String get yeniPaketEkle => 'დაამატეთ ახალი პაკეტი';

  @override
  String get coin => 'მონეტა';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'უყურეთ და მოუსმინეთ მოთხრობების ყველაზე გასაოცარ ციტატებს და აუდიო თრეილერებს რგოლების ფორმატში.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName გამოაქვეყნა ახალი ამბავი: $authorName';
  }

  @override
  String get buycoins => 'ყიდვა მონეტები';

  @override
  String get henriFrancais => 'ანრი (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'სისტემის მართვის და კონტროლის სადგური';

  @override
  String get hikayeBulunamadi => 'ამბავი არ მოიძებნა.';

  @override
  String get italyancaIt => 'იტალიური (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'რჩევა შემოსავლის შესახებ: თქვენი კონვერტაციის მაჩვენებელია $conversionRate.toStringAsFixed(1)%! განიხილეთ თავების ფასების კორექტირება 5-დან 8 მონეტამდე, რათა გაზარდოთ წმინდა შემოსავალი თითქმის 60%-ით.';
  }

  @override
  String get karakterAdiYazipEnter => 'ჩაწერეთ სიმბოლოს სახელი და შეიყვანეთ';

  @override
  String get arapca => '🇸🇦 არაბული (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'გსურთ გახსნათ ყველა თავი $price მონეტებით? (20% ფასდაკლება!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'მწერლობის სტუდია - კოდექსი';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'პაროლის შექმნა ვერ მოხერხდა: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice მონეტა / თავი';
  }

  @override
  String get bildirimlerCodex => 'შეტყობინებები - Codex';

  @override
  String get okumaModuTercihi => 'კითხვის რეჟიმის უპირატესობა';

  @override
  String get ilkBolumeTiklaVe =>
      'დააწკაპუნეთ პირველ თავზე და დაიწყეთ თქვენი ისტორიის მოყოლა.';

  @override
  String get istatistik => 'სტატისტიკა';

  @override
  String get suresiDoldu => 'ვადა გაუვიდა';

  @override
  String get epostaGonder => 'ელ.ფოსტის გაგზავნა';

  @override
  String get newProfileFrameUnlocked => 'პროფილის ახალი ჩარჩო განბლოკილია!';

  @override
  String get coinMagazasiCodex => 'მონეტების მაღაზია - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.სიგრძე დაემატა კოლექციას';
  }

  @override
  String get sistemDuyurusu => 'სისტემის განცხადება';

  @override
  String get hikayeOzeti => 'ისტორიის შეჯამება';

  @override
  String get spirituel => 'სულიერი';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex მონეტა ავტომატურად ემატება თქვენს ანგარიშს ყოველთვიურად.';

  @override
  String get henuzCody => 'კოდი ჯერ კიდევ';

  @override
  String get sagUstMenudekiCekmece => 'ზედა მარჯვენა მენიუში უჯრის მენიუდან';

  @override
  String get oGeceSokakLambalari =>
      'იმ ღამეს ქუჩის განათება არასოდეს ჩაქრა. მაგრამ სიბნელე უფრო მკვეთრი იყო, ვიდრე ოდესმე. არ ვიცოდი რა მელოდა...';

  @override
  String get ingilizceEnglish => '🇬🇧 ინგლისური';

  @override
  String get goToProfileSettings1 =>
      'გადადით პროფილი > პარამეტრები > ანგარიშის მენეჯმენტი თქვენი ანგარიშის სამუდამოდ წასაშლელად. საჭიროა პაროლის დადასტურება. ამ მოქმედების გაუქმება შეუძლებელია და სამუდამოდ წაშლის თქვენს ყველა ისტორიას, კომენტარს და მონაცემს.';

  @override
  String get birDildeYazinTek =>
      'დაწერეთ ერთ ენაზე და ის ავტომატურად ითარგმნება ყველა ენაზე ერთი დაწკაპუნებით.';

  @override
  String get yourPremiumMembershipIs => 'თქვენი პრემიუმ წევრობა აქტიურია!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'პროფილის სურათის შერჩევის შეცდომა: $e';
  }

  @override
  String get editorunSeckileri => 'რედაქტორის არჩევანი';

  @override
  String get begeniOrani => 'მოწონება შეფასება';

  @override
  String get someChaptersInOriginal =>
      'ორიგინალური სერიების ისტორიების ზოგიერთი თავი შეიძლება დაბლოკილი იყოს. მათი განბლოკვა შეგიძლიათ მონეტების დახარჯვით. ჩაკეტილ თავზე შეხებისას გამოჩნდება მონეტის საჭირო თანხა. თუ არა';

  @override
  String get kaderiniSec => 'აირჩიე შენი ბედი';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'შეტყობინების შენახვის შეცდომა: $e';
  }

  @override
  String get yazarBulunamadi => 'ავტორი ვერ მოიძებნა.';

  @override
  String get diplomatikBirSekildeCozum => 'გამოსავალს დიპლომატიურად ვიპოვი';

  @override
  String userProfileSyncError(Object e) {
    return '❌ მომხმარებლის პროფილის სინქრონიზაციის შეცდომა: $e';
  }

  @override
  String get hizliEmojiEkle => 'დაამატეთ სწრაფი Emoji:';

  @override
  String get latestversion => 'უახლესი ვერსია';

  @override
  String get buKanalUygulamaIci =>
      'ეს არხი განკუთვნილია აპს-შიდა გაფრთხილებისთვის.';

  @override
  String get kilicDogrudanVeGuclu => 'ხმალი - პირდაპირი და ძლიერი';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ შეცდომა მომხმარებლის პროფილის ჩატვირთვისას: $e';
  }

  @override
  String get suresiz => 'განუსაზღვრელი ვადით';

  @override
  String get duyurular => 'განცხადებები';

  @override
  String get bilinmeyenYazar => 'უცნობი ავტორი';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'თქვენ შეგიძლიათ შექმნათ კითხვის სიები თქვენი პროფილის გვერდიდან ან კვლევის განყოფილებიდან. შეგიძლიათ მოამზადოთ თემატური სიები და გაუზიაროთ ისინი სხვა მომხმარებლებს (მაგ.';

  @override
  String get gizliSehir => 'საიდუმლო ქალაქი';

  @override
  String get toUpdateYourUsername =>
      'თქვენი მომხმარებლის სახელის, ბიოგრაფიის, პროფილის ფოტოს და ყდის სურათის გასაახლებლად.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount მონეტა';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'ხეებიდან გამოსული უცნაური ხმები გაშინებს. რას გააკეთებ?';

  @override
  String get kesfetCodex => 'აღმოაჩინეთ - კოდექსი';

  @override
  String get cevriliyor => 'თარგმნა...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned მონეტები';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'ფასი ($currencySym)';
  }

  @override
  String get grossCoins => 'მთლიანი მონეტები';

  @override
  String get linkDeRedefinicoEnviado =>
      'ელ.ფოსტის ბმულის ხელახალი განსაზღვრება. გადაამოწმეთ ან სპამი.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'მშვიდი ცხოვრება საყვარელ ადამიანებთან ერთად';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'პლატფორმის გაზიარება (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.პირველი გამოჩენა: $l10n';
  }

  @override
  String get issizSahil => 'მიტოვებული ნაპირი';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 ქაღალდი';

  @override
  String get ozetHizliAksiyon => 'შეჯამება და სწრაფი მოქმედება';

  @override
  String get profilEkraninizda => 'თქვენი პროფილის ეკრანზე';

  @override
  String get enCokBegeniAlan => 'ყველაზე პოპულარული ავტორები';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'მასობრივი შეტყობინება';

  @override
  String get ask => '#სიყვარული';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - მართვა - კოდექსი';
  }

  @override
  String get silindi => ']!) (წაშლილი)';

  @override
  String get etkilesim => 'ურთიერთქმედება';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'თქვენ არ გაქვთ გამოქვეყნებული ამბავი. კოდიც დამოუკიდებლად';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'თქვენ შეგიძლიათ მოიწვიოთ ნებისმიერი ავტორი, რომელიც გსურთ ღილაკის გამოყენებით.';

  @override
  String get platformOzeti => 'პლატფორმის შეჯამება';

  @override
  String get sessizOkumaOdasiSilent =>
      'მდუმარე სამკითხველო ოთახი (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'გამარჯობა, მე ვარ $characterName. ეს ჩემი ხმაა.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'შეგიძლიათ შეცვალოთ აპლიკაციის ენა თურქულ, ინგლისურ ან სხვა მხარდაჭერილ ენებს შორის პროფილის > პარამეტრები > ენა განყოფილებაში.';

  @override
  String get kesifAkisi => 'აღმოჩენის ნაკადი';

  @override
  String get str14GunlukOkumaGrafigi => '14 დღის კითხვის სქემა';

  @override
  String get marsGunlukleri => 'მარსის ქრონიკები';

  @override
  String get ruscaRu => 'რუსული (RU)';

  @override
  String get str2534Yas => '25-34 წელი';

  @override
  String get sikSorulanSorular => 'ხშირად დასმული კითხვები';

  @override
  String get sicakKumlarVeUcsuz =>
      'თბილი ქვიშა და გაუთავებელი ზღვა... ჰორიზონტზე სილუეტია.';

  @override
  String get toplamOkunma => 'სულ წაკითხული';

  @override
  String genderprofiledata(Object profileData) {
    return '- სქესი=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'ავტორის გამოსაწერად გთხოვთ გამოიწეროთ Codex მობილური აპლიკაციის საშუალებით.';

  @override
  String get tiktokKullaniciAdi => 'TikTok მომხმარებლის სახელი';

  @override
  String get kapali => 'დახურულია';

  @override
  String get kapakResmiIcin169 =>
      'ყდის სურათისთვის რეკომენდებულია აირჩიოთ მაღალი გარჩევადობის სურათი 16:9 თანაფარდობით (ფართო ეკრანი) (მაგ.: 1920x1080px).';

  @override
  String get emelKadin => 'ემელი (ქალი)';

  @override
  String get esyazar => 'თანაავტორი';

  @override
  String get profilepic => 'პროფილის სურათი';

  @override
  String failedToUpdateUser(Object e) {
    return 'მომხმარებლის მრიცხველის განახლება CompleteProfileScreen-ში ვერ მოხერხდა: $e';
  }

  @override
  String get onYourProfileScreen => 'თქვენი პროფილის ეკრანზე შეეხეთ';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'სტრიმინგის რეკომენდაცია: მკითხველთა %$completionRate წაიკითხა წიგნი ბოლომდე. თქვენ შეგიძლიათ გააძლიეროთ cliffhanger (ცნობისმოყვარეობის ელემენტი) განაკვეთები პირველ თავებში.';
  }

  @override
  String get yeniEklenenler => 'ახლად დამატებულია';

  @override
  String get insiraSeuEmailPara =>
      'შეიყვანეთ ელ. ფოსტა, რათა მიიღოთ ბმული ხელახალი განსაზღვრისთვის.';

  @override
  String get authorsCanConvertA =>
      'ავტორებს შეუძლიათ მონეტების შემოსავლის წილი გადააქციონ თავიანთი ჩაკეტილი თავებიდან რეალურ ფულში. თქვენი Wallet ეკრანზე შეგიძლიათ იხილოთ თქვენი მთლიანი შემოსავალი, გადასახადის გამოქვითვა და წმინდა მოგება. მას შემდეგ რაც მიაღწევთ მინიმალურ ზღვარს, შეგიძლიათ გამოაგზავნოთ მოთხოვნა.';

  @override
  String get enCokYorumAlan => 'ავტორები ყველაზე მეტი კომენტარით';

  @override
  String get abonelik => 'გამოწერა';

  @override
  String get tekrarGonderSecondss => 'ხელახლა გაგზავნა (წამში)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store-ის უსაფრთხო გადახდა (StoreKit)';

  @override
  String get cince => '🇨🇳 ჩინური (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'გილოცავ! თქვენ გახდით $widget.storyTitle-ის ოფიციალური ანგელოზი ინვესტორი!';
  }

  @override
  String get okumakIcinGirisYapin => 'შესვლა წასაკითხად';

  @override
  String get yayindanAl => 'ამოღება';

  @override
  String get oglu => 'შვილო';

  @override
  String get stratejikOyunlarOynarim => 'მე ვთამაშობ სტრატეგიულ თამაშებს';

  @override
  String tokenHatasiE(Object e) {
    return 'ჟეტონის შეცდომა: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'აირჩიეთ განსხვავებული ხმა თითოეული პერსონაჟისთვის. TTS კითხვის დროს, დიალოგები ავტომატურად წაიკითხება დაწყვილებული ხმით.';

  @override
  String get kizi => 'ქალიშვილი';

  @override
  String get hazirDegradeTemalari => 'მზა გრადიენტური თემები';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.სიგრძის აბზაცი';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'ბიბლიოთეკის მუშაობის შეცდომა: $e';
  }

  @override
  String get ayarlarCodex => 'პარამეტრები - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'გაზარდეთ თქვენი წმინდა შემოსავალი 60%-ით გაზრდით';

  @override
  String get telifSecin => 'აირჩიეთ საავტორო უფლებები';

  @override
  String get anaKategori => 'მთავარი კატეგორია';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'მაგალითი: 1 კვირით ადრე წვდომა ახალ ეპიზოდებზე, პერსონაჟის დასახელების უფლება...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'გაცვლითი კურსის გამოტანის შეცდომა: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'პლატფორმის შეცდომა (მუსიკა): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: ინიციალიზაციის დრო ამოიწურა 15 წამის შემდეგ';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'გამოიყენეთ ვარიანტი. თქვენ მიერ დაბლოკილი მომხმარებლების მართვა შესაძლებელია სექციაში: პარამეტრები > დაბლოკილი მომხმარებლები.';

  @override
  String get okunmaOrani => 'წაიკითხეთ შეფასება';

  @override
  String get brutKazanc => 'მთლიანი შემოსავალი';

  @override
  String get amerikaBirlesikDevletleri => 'შეერთებული შტატები';

  @override
  String get kullaniciAdinizi2Haftada =>
      'თქვენ შეგიძლიათ შეცვალოთ თქვენი მომხმარებლის სახელი ყოველ 2 კვირაში. თქვენ შეგიძლიათ დაიბრუნოთ თქვენი ძველი სახელი 2 კვირის განმავლობაში.';

  @override
  String get cormorantGaramond => 'კორმორანი გარამონდი';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'შეტყობინებების სერვისის შეცდომა: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ელფოსტა წარმატებით დადასტურდა!';

  @override
  String get kufur2 => 'გინება 2';

  @override
  String get telifHakki => 'საავტორო უფლება';

  @override
  String get konumSehir => 'მდებარეობა / ქალაქი';

  @override
  String get gorselYuklenemedi => 'სურათი ვერ ჩაიტვირთა';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'ჯერ არ არის გამოშვებული ან ჩაწერილი ეპიზოდები';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: შემოწმების მოთხოვნები ვერ მოხერხდა ან დრო ამოიწურა: $e';
  }

  @override
  String get tartismalarCodex => 'დისკუსიები - კოდექსი';

  @override
  String get yazarlikAraclari => 'წერის ხელსაწყოები';

  @override
  String get kapi => 'კარი';

  @override
  String get birArkadasinSeniHayal => 'მეგობარმა იმედი გაგიცრუა. რასაც აკეთებ?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'დაწერეთ 2 განსხვავებული დაბოლოება მკითხველის არჩევანის მიხედვით.';

  @override
  String get coinSales => 'მონეტა და გაყიდვები';

  @override
  String get ucretsizEser => 'უფასო სამუშაო';

  @override
  String hataOlustuE1(Object e) {
    return 'მოხდა შეცდომა: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'მოგვიანებით შევხვდებით! 👋';

  @override
  String get iletisim => 'კონტაქტი';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'ფოტო ატვირთვის შეცდომა: $e';
  }

  @override
  String get telifHakkiLisansi => 'საავტორო უფლებების ლიცენზია';

  @override
  String get muzikBittiVeDurdu => 'მუსიკა დასრულდა და გაჩერდა.';

  @override
  String get altMenudeki => 'ქვემენიუში';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'ბმული zum Zurückssetzen ელ.ფოსტის gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'უცნობი მომხმარებელი';

  @override
  String get seninleEtkilesimeGecti => 'თქვენთან ურთიერთობა';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'თარიღი: $formatDate(მონაცემები[';
  }

  @override
  String get str1317Yas => '13-17 წელი';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'თქვენ შეგიძლიათ დაამატოთ ამბავი თქვენს ბიბლიოთეკაში ღილაკზე დაჭერით. თქვენი ბიბლიოთეკა შედგება ორი ნაწილისგან: წაკითხვის სია (თქვენ მიერ შენახული ისტორიები) და ჩამოტვირთვები (მოთხრობები, რომლებიც ჩამოტვირთეთ ხაზგარეშე წასაკითხად).';

  @override
  String get paraCekmeTalepleri => 'გატანის მოთხოვნები';

  @override
  String get silver1 => 'ვერცხლი';

  @override
  String get basliksiz => 'უსათაურო';

  @override
  String get enCokBegenilenler => 'ყველაზე მეტად მოწონებული';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'შენახვის შეცდომა: $response. შეცდომა';
  }

  @override
  String get tanitimlar => '🎬 აქციები';

  @override
  String get ortakYazarAraEkle => 'მოძებნეთ და დაამატეთ თანაავტორები';

  @override
  String get yazarlikStudyosu => 'მწერლობის სტუდია';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'ვეცდები დიპლომატიური გზით მოვაგვარო სიტუაცია.';

  @override
  String get ozelLinkBasligi => 'მორგებული ბმულის სათაური';

  @override
  String get okuyucuReaksiyonlariDuygu => 'მკითხველის რეაქციები (ემოციები)';

  @override
  String profileInitErrorE(Object e) {
    return 'პროფილის დაწყების შეცდომა: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'სპონსორობის პროცესი ვერ დასრულდა. შესაძლოა არასაკმარისი თანხები იყოს.';

  @override
  String get hikayeyiYayinla => 'გამოაქვეყნეთ ამბავი';

  @override
  String durdurmaHatasiE(Object e) {
    return 'შეჩერების შეცდომა: $e';
  }

  @override
  String get yazarTavsiyesi => 'ავტორის რეკომენდაცია';

  @override
  String get henuzBirOrtakYazar => 'თანაავტორები ჯერ არ დამატებულა.';

  @override
  String get abonelikAppStoreUzerinden =>
      'გამოწერა იმართება App Store-ის მეშვეობით. ის ავტომატურად განახლდება, თუ არ გაუქმდება ვადის გასვლამდე მინიმუმ 24 საათით ადრე.';

  @override
  String get maraton => 'მარათონი';

  @override
  String get characterdescription => 'პერსონაჟის აღწერა';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'პერსონაჟი ძველ ციხესიმაგრეში უნდა შევიდეს თუ ტყეში გაქცევა?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'დაიწყეთ საუბარი პირველი შეტყობინების გაგზავნით!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'ჩაძირული საიდუმლო და თრილერი ისტორიები ძილის წინ';

  @override
  String get yayinlananHikayeler => 'გამოქვეყნებული ისტორიები';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'ნაბიჯი $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'გამოიყენეთ ვარიანტი. თქვენი ციტატა შეიქმნება, როგორც მოდური ვიზუალი სიუჟეტის საფარით და შეგიძლიათ გააზიაროთ იგი სოციალურ მედიაში.';

  @override
  String get cokDilliDuyuruSistemi => 'მრავალენოვანი განცხადებების სისტემა';

  @override
  String get okumaDeneyiminiziBirUst =>
      'გადაიტანეთ თქვენი კითხვის გამოცდილება შემდეგ დონეზე';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories ამბავი • $stories(მიმდევრები) მიმდევრები';
  }

  @override
  String get hizliAtlanan => '⚡ სწრაფი გამოტოვება';

  @override
  String get profilCodex => 'პროფილი - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'ესთეტიკური კითხვის თემები და პასტელი რეჟიმები';

  @override
  String usernameprofiledata(Object profileData) {
    return '- მომხმარებლის სახელი=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'სამუშაო ფასების პარამეტრები';

  @override
  String get askinBinbirTonu => 'სიყვარულის ათასი ჩრდილი';

  @override
  String get fransizcaFr => 'ფრანგული (FR)';

  @override
  String get kaldir => 'ამოღება';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] ვიტრინა: $lang / 5';
  }

  @override
  String get premiumprovider => 'პრემიუმ პროვაიდერი';

  @override
  String get secenekA => 'ვარიანტი A';

  @override
  String get incele => 'მიმოხილვა';

  @override
  String get enviamosUmLinkDe =>
      'ელ.ფოსტის გადამოწმების ლინკი. გადაამოწმეთ sua caixa de entrada (e pasta de spam) და დააკლიკეთ ბმული არ არის.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'დისკუსიები არის ფორუმის არეალი, სადაც საზოგადოების წევრებს შეუძლიათ გამოაქვეყნონ ისტორიები ან ზოგადი თემები. შეგიძლიათ შექმნათ პოსტები, დააკომენტაროთ, მოიწონოთ და შეუერთდეთ სხვების პოსტებს.';

  @override
  String get haftaninEnIyileri => 'კვირის საუკეთესო';

  @override
  String get acikTema => 'გახსენი თემა';

  @override
  String get turkiye => 'თურქეთი';

  @override
  String get sesli => 'ხმამაღლა';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'გეგონებოდათ, რომ ხაფანგში იყავით, მაგრამ აღმოჩნდით მოწინავე მიწისქვეშა ქალაქში...';

  @override
  String get ispremiumonly => 'არის PremiumOnly';

  @override
  String get enAktifAksam => 'ყველაზე აქტიური: საღამო';

  @override
  String get gezinmekIcinYonTuslari =>
      'ისრის ღილაკები / Spacebar ნავიგაციისთვის';

  @override
  String get narrationBasariylaYuklendi => 'თხრობა წარმატებით აიტვირთა!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'სურათის შერჩევის შეცდომა: $e';
  }

  @override
  String get topluSistemMesaji1 => 'მასობრივი სისტემის შეტყობინება';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'აბზაცები.$lastActiveParagraph.ჩავარდნები';
  }

  @override
  String get zamanyolculugu => 'დროში მოგზაურობა';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'კონფიგურაციის მოსმენის შეცდომა: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'მარკერი დამატებულია: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> დასაბრუნებელი ჩატვირთვის ხარაჩო';

  @override
  String get kullaniciDilDagilimi => '🌐 მომხმარებლის ენის დისტრიბუცია';

  @override
  String get hikayeninBirSonrakiBolumunde => 'რა ხდება შემდეგ ამბავში?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'თქვენ შეგიძლიათ შეუერთდეთ ავტორის სააბონენტო სისტემას და წარადგინოთ თქვენი განაცხადი, რომ მიიღოთ მხარდაჭერა თქვენი მკითხველებისგან. თქვენს განაცხადს განიხილავენ ადმინისტრატორები.';

  @override
  String get bagimsizCody => 'დამოუკიდებელი კოდი';

  @override
  String konumHatasiE(Object e) {
    return 'მდებარეობის შეცდომა: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'ჯერ არ არის გამოქვეყნებული განყოფილება სითბოს რუქისთვის.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'პაროლის აღდგენის ბმული გაიგზავნა მეილზე. შეამოწმეთ თქვენი შემომავალი და სპამის საქაღალდე.';

  @override
  String get yazmayaDevamEtmekIcin => 'დააწკაპუნეთ წერის გასაგრძელებლად';

  @override
  String get yorumunuBegendi => 'მომეწონა შენი კომენტარი.';

  @override
  String get studyoAraclari => 'სტუდიის ინსტრუმენტები';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'სიბნელე მოდის, მზად უნდა იყო.';

  @override
  String get turkce => '🇹🇷 თურქული';

  @override
  String get yeniKoleksiyonOlustur => 'შექმენით ახალი კოლექცია';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'გილოცავ! თქვენ იპოვეთ დაკარგული საგანძური ტყეში და გამდიდრდით.';

  @override
  String get yazarAbonesi => 'AUTHOR SUBSCRIBER';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'გადადით იმ მომხმარებლის პროფილის გვერდზე, რომლის დაბლოკვაც გსურთ და მენიუდან';

  @override
  String get ozelLinkUrl => 'მორგებული ბმული URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'ბიბლიოთეკის შემოწმების შეცდომა: $e';
  }

  @override
  String get str1Bolum1 => 'ნაწილი 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase-ის ინიციალიზაცია ვერ მოხერხდა - ავტორიზაციის გამოტოვება';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] ციტირებდა თქვენს პოსტს: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'შუამავალი - ყველა ბედნიერი იყოს';

  @override
  String get turkceAhmetemel => 'თურქული (აჰმეტი/ემელი)';

  @override
  String get codexKullanimKosullariVe =>
      'კოდექსის გამოყენების პირობები და საზოგადოების მითითებები.';

  @override
  String get coinGelir => 'მონეტა და შემოსავალი';

  @override
  String get devamEtmekIcinRecord => 'ჩაწერა\\ გასაგრძელებლად.';

  @override
  String get hazirlaniyor => 'ემზადება...';

  @override
  String get moderasyonBasvuru => 'მოდერაცია და გამოყენება';

  @override
  String get codexAiLetsYou =>
      'Codex AI საშუალებას გაძლევთ ესაუბროთ სიუჟეტის პერსონაჟებს ხელოვნური ინტელექტის გამოყენებით. AI მოდელი (Codex AI 2B) მუშაობს მთლიანად თქვენს მოწყობილობაზე, არ საჭიროებს ინტერნეტს და თქვენი მონაცემები არასოდეს ტოვებს თქვენს ტელეფონს. წვდომა პერსონაჟის ჩატში სიუჟეტის დეტალების გვერდიდან.';

  @override
  String get iniKesfet => 'აღმოაჩინეთ';

  @override
  String get platformIstatistikleri => 'პლატფორმის სტატისტიკა';

  @override
  String get charactername => 'პერსონაჟის სახელი';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'სამუდამოდ წაშალეთ თქვენი ანგარიში. ამ მოქმედების გაუქმება შეუძლებელია.';

  @override
  String get sadeceAbonelerIcin => 'მხოლოდ აბონენტებისთვის';

  @override
  String get buyuBilgiGuctur => 'მაგია - ცოდნა ძალაა';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'ორიგინალური სერიის მოთხრობების ზოგიერთი თავი შეიძლება დაბლოკილი იყოს. თქვენ შეგიძლიათ გახსნათ ეს სექციები მონეტების დახარჯვით. ჩაკეტილ მონაკვეთზე დაწკაპუნებისას ნაჩვენებია მონეტების საჭირო რაოდენობა. თუ არ გაქვთ საკმარისი სახსრები, ეწვიეთ Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'ინტერესები და ჟანრები';

  @override
  String get ozelAbonelikSistemiIle =>
      'დაიწყეთ შემოსავლის გამომუშავება სპეციალური სააბონენტო სისტემით.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — შექმნილია Codex-ით';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'სულ $sortedEntries.სიგრძე სხვადასხვა ენა';
  }

  @override
  String get firstappearance => 'პირველი გარეგნობა';

  @override
  String get kalabaliklaraIlhamVerdigini => 'ხალხის შთაგონება';

  @override
  String get toplamOkunma1 => 'სულ წაკითხული';

  @override
  String get secenekEklenmemisYolKesik =>
      'პარამეტრები დამატებული არ არის (ჩიხი)';

  @override
  String get oGeceSokakLambalari1 =>
      'იმ ღამეს ქუჩის განათება არასოდეს ჩაქრა. მაგრამ სიბნელე უფრო მკვეთრი იყო, ვიდრე ოდესმე.';

  @override
  String get ask1 => 'სიყვარული';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'მიეცით თქვენს ისტორიას გასაოცარი სახელი';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'სპეციალური შეტყობინება $userName-სთვის';
  }

  @override
  String get henuzBirBolumYok => 'ჯერ არ არის თავები';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.არაბული';
  }

  @override
  String get mesajlarCodex => 'შეტყობინებები - კოდექსი';

  @override
  String get kullaniciAdiHandle => 'მომხმარებლის სახელი (@handle)';

  @override
  String get appStoreUzerinden => 'App Store-ის საშუალებით';

  @override
  String get anaKarakterler => 'მთავარი პერსონაჟები';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.ღირებულება მონეტა';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'ავტორი დაწერს შემდეგ თავს ყველაზე მეტი ხმის მქონე ვარიანტის მიხედვით! ($poll. სულ მიცემული ხმები)';
  }

  @override
  String get efektlerUygulaniyor => 'ეფექტები გამოიყენება...';

  @override
  String get muzikManuelOlarakDurduruldu => 'მუსიკა ხელით შეწყდა.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'დაწერეთ მოკლე აღწერა, რომელიც მოიზიდავს მკითხველს. ეს არის გამოფენის ტექსტი თქვენი ისტორიისთვის...';

  @override
  String get hikayeTaslagaAlindi => 'მოთხრობა შედგენილია';

  @override
  String hataEmessage(Object e) {
    return 'შეცდომა: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(ძრავი ვერ გააქტიურდა)';

  @override
  String get icgudumeGuvenirim => 'მე ვენდობი ჩემს ინსტიქტს';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'განბლოკეთ $coinCost მონეტით';
  }

  @override
  String get kahramaninZihninden => 'გმირის გონებიდან';

  @override
  String get enCokOkunanlar => 'ყველაზე წაკითხული';

  @override
  String get birKullanici => 'მომხმარებელი';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'დიახ! როგორც ავტორს, შეგიძლიათ დაამატოთ ხმოვანი შენიშვნები თქვენს თავებში. მკითხველს შეუძლია მოუსმინოს ავტორის ხმოვან შენიშვნას თავის კითხვისას. ეს თვისება აძლიერებს მკითხველ-მწერლის კავშირს.';

  @override
  String get fransizcaFrancais => '🇫🇷 ფრანგული (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'კონფიგურაციის ჩატვირთვის შეცდომა: $e';
  }

  @override
  String get populerYazarlar => 'პოპულარული ავტორები';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'დაწერეთ ახალი მხატვრული ლიტერატურა, მიმართეთ თავებს და გაზარდეთ თქვენი მკითხველი.';

  @override
  String yorumHatasiE(Object e) {
    return 'კომენტარის შეცდომა: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'ვნებიანი სიყვარული, დაუვიწყარი შეხვედრები და მძაფრი ემოციები';

  @override
  String get premiumOnly => 'მხოლოდ პრემიუმ';

  @override
  String get seniEnIyiTanimlayan =>
      'რომელი თვისება განსაზღვრავს თქვენ საუკეთესოდ?';

  @override
  String get uyeliginizAktif => 'თქვენი წევრობა აქტიურია';

  @override
  String get cografiKonum => 'გეოგრაფიული მდებარეობა';

  @override
  String get kararNoktasi => 'გადაწყვეტილების წერტილი';

  @override
  String get example1WeekEarly =>
      'მაგალითი: თავებზე 1 კვირით ადრე წვდომა, პერსონაჟების დასახელების უფლებები...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'გამოიყენეთ მარცხენა პანელი შეტყობინებების დასაწყებად ან ახალი საუბრის გასახსნელად.';

  @override
  String get editorunVitrini => 'რედაქტორის ვიტრინა';

  @override
  String get paylastiginBirSeyiBegendi => 'მომეწონა რაღაც, რაც გააზიარეთ';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'თქვენ არ შეგიძლიათ ამ მომხმარებელთან ურთიერთობა.';

  @override
  String get str0Coin => '] ?? 0 მონეტა';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count მომხმარებლები (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'დარეკეთ დახმარებისთვის';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'ჯადოსნური სამეფოები, დრაკონები და ლეგენდარული მოგზაურობები';

  @override
  String get bolumBitirmeOrani => 'დეპარტამენტის დასრულების მაჩვენებელი';

  @override
  String get yetersiz => 'არასაკმარისი';

  @override
  String get alintiBegeni => 'ციტატა / მოწონება';

  @override
  String get sonAktiviteler => 'უახლესი აქტივობები';

  @override
  String get codexOrijinal => 'კოდის ორიგინალი';

  @override
  String get ingiltere => 'ინგლისი';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'გაზარდეთ თქვენი სანდოობა დადასტურებული ავტორის ბეჯის მიღებით.';

  @override
  String get gunlukOkuma => 'ყოველდღიური კითხვა';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'გააგზავნეთ საინტერესო შეტყობინებები emojis-ით, რათა მოიზიდოთ მომხმარებლები აპში.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'დაამატეთ გამოკითხვა განყოფილების ბოლოს, სადაც მკითხველს შეუძლია ხმის მიცემა.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'ტექსტის ამოღების შეცდომა: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'გამომავალი შეცდომა: $e';
  }

  @override
  String get yasDagilimi => '🎂 ასაკობრივი დისტრიბუცია';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'შემოსავლის რჩევა: თქვენი კონვერტაციის მაჩვენებელი არის $conversionRate.toStringAsFixed(1)%! მონეტის ღირებულება ეპიზოდზე: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'პრემიუმ სტატუსის შემოწმება ვერ მოხერხდა: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 გენდერული დისტრიბუცია';

  @override
  String get birKullanici1 => 'მომხმარებელი';

  @override
  String get henuzBirMesajlasmaGecmisi => 'შეტყობინებების ისტორია ჯერ არ არის.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM მსმენელის შეცდომა: $e';
  }

  @override
  String get normalBolumUcreti => 'განყოფილების ნორმალური საფასური';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'ამბის აღწერა ჯერ არ დამატებულა.';

  @override
  String get sesNetlestirme => 'ხმის დაზუსტება';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'ყდის სურათის შერჩევის შეცდომა: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.სიგრძე კოლექციაში დამატება';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name გაგზავნილია!';
  }

  @override
  String get seviyeAtladin => 'თქვენ აწიეთ დონე! 🎉';

  @override
  String get birGruptaHangiRolu => 'რა როლს თამაშობ ჯგუფში?';

  @override
  String get finansMagaza => 'ფინანსები და მაღაზია';

  @override
  String get sagUstMenudekiCekmece1 =>
      'შეგიძლიათ გადახვიდეთ ღამის რეჟიმებსა და დღის რეჟიმებს შორის თემის გადართვის გადამრთველის გამოყენებით უჯრის მენიუდან ზედა მარჯვენა მენიუში.';

  @override
  String get enCokTakipciliYazarlar =>
      'ყველაზე მეტად თვალყური ადევნეთ ავტორებს';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(კონტექსტი)!.აბზაცი $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'მან აჩუქა თავისი ნაწილი!';

  @override
  String get firtinaHerSeyiYok =>
      'ქარიშხალმა ყველაფერი გაანადგურა. ახლა შენ ხარ ამ კუნძულის ახალი მმართველი...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'წაიკითხეთ ეს შესანიშნავი ინტერაქტიული ამბავი Codex-ის აპლიკაციაში: $storyTitle';
  }

  @override
  String get akisKayip => 'ნაკადი და დაკარგვა';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trend Fetch შეცდომა: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'ბიოგრაფია ჯერ არ დამატებულა.';

  @override
  String get coinprice => 'მონეტა ფასი';

  @override
  String get sonYildizGemisi => 'ბოლო ვარსკვლავური ხომალდი';

  @override
  String get iyiBirBaslikVe =>
      'კარგი სათაური და რეზიუმე თქვენს მკითხველს 60%-ით მეტს იზიდავს. დაწერეთ მოკლედ და საინტერესოდ.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'თავისუფლება';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'წასვლის შემთხვევაში, თქვენი რეგისტრაცია წაიშლება. დარწმუნებული ხარ?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'სპეციალური პრემიუმ ბეჯი გამოჩნდება თქვენს პროფილზე და კომენტარებზე.';

  @override
  String get isvicre => 'შვეიცარია';

  @override
  String bolumDocid(Object doc) {
    return 'განყოფილება $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'ყველაზე კომენტირებული';

  @override
  String get kizilGezegendeYasaminIlk =>
      'სიცოცხლის პირველი ნაბიჯები წითელ პლანეტაზე.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'ჩატის შექმნის შეცდომა: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'ამ რეგიონის შესახებ დეტალური ქრონიკა და განმარტება ჯერ არ არსებობს.';

  @override
  String get yukle => 'ატვირთვა';

  @override
  String get efsaneOlarakHatirlananBir => 'ლეგენდად გახსენებულ გმირთან';

  @override
  String get hataOlustu1 => 'მოხდა შეცდომა:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'შეგიძლიათ დაიწყოთ ნულიდან ან დააყენოთ თქვენი ამბავი წამებში ჩვენი მზა შაბლონის გამოყენებით.';

  @override
  String get girisYapKayitOl => 'შესვლა / რეგისტრაცია';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'შეტყობინება მიღებულია წინა პლანზე: $message.შეტყობინება?.სათაური';
  }

  @override
  String get odayiYenidenAdlandir => 'გადარქმევა ოთახი';

  @override
  String get onemliBilgilendirme => '⚠️ მნიშვნელოვანი ინფორმაცია';

  @override
  String get isimsizDugum => 'უსათაურო კვანძი';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.დღეებში ~/ 30 თვის წინ';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'უსაფრთხოდ განაახლეთ თქვენი ანგარიშის პაროლი.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'თქვენ ჯერ არ გაქვთ კითხვის ისტორია.\\nდაიწყეთ მოთხრობის კითხვა!';

  @override
  String bolumI11(Object i) {
    return 'განყოფილება $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'სარისკო მიტოვების წერტილი';

  @override
  String get gizliGucSessizceHallederim => 'ფარული ძალა - ჩუმად ვატარებ მას';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'როცა თვალები გაახილე, აღმოჩნდი უცნობ კუნძულზე. შენს წინაშე ორი გზაა...';

  @override
  String hosGeldinUsername(String userName) {
    return 'მოგესალმებით, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google შესვლის შეცდომა: $e';
  }

  @override
  String get cikVeSil => 'გასვლა და წაშლა';

  @override
  String get codexIkiAnaHikaye =>
      'Codex გთავაზობთ ამბის ორ ძირითად ფორმატს:\\n\\n• Normal Story: თავების წერა ტრადიციული წიგნის სტილში.\\n• Chat Story: Storytelling შეტყობინებების ფორმატში (WhatsApp-ის სტილის დიალოგი).\\n\\nშეგიძლიათ დაამატოთ, დაარედაქტიროთ და გამოაქვეყნოთ თავები ორივე ფორმატში.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium-ის ყოველთვიური გამოწერა უზრუნველყოფს:\\n\\n• ურეკლამო გამოცდილებას\\n• 45 Codex მონეტა ყოველთვიურად\\n• ექსკლუზიური პრემიუმ ბეჯი თქვენს პროფილზე და კომენტარებზე\\n\\nგამოწერა იმართება Google Play-ს მეშვეობით.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X მომხმარებლის სახელი';

  @override
  String get bolumSayisi => 'ეპიზოდების რაოდენობა';

  @override
  String get kitaplikta => 'ბიბლიოთეკაში';

  @override
  String get okurunYapabilecegi2Farkli =>
      'ჩამოთვალეთ 2 განსხვავებული გადაწყვეტილება, რომლის მიღებაც მკითხველს შეუძლია.';

  @override
  String get yazarOnaylariMaviTik => 'ავტორის დამტკიცება (ლურჯი მონიშვნა)';

  @override
  String get yayinlananHikaye => 'გამოქვეყნებული ამბავი';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'დააწკაპუნეთ ზემოთ, რათა აჩვენოთ სპეციალური განცხადება მომხმარებლებისთვის, რომლებიც გახსნიან აპლიკაციას.';

  @override
  String get yayinlaniyor => 'გამოქვეყნება...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price მონეტა/თვეში';
  }

  @override
  String get farkliHesaplaGirisYap => 'შესვლა/გამოსვლა სხვადასხვა ანგარიშით';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'ეს შეტყობინება გამონაკლისის გარეშე გაეგზავნება პლატფორმის ყველა მომხმარებელს. გთხოვთ გამოიყენოთ ფრთხილად.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'დრო იწურება. ვიპოვით სიმართლეს?';

  @override
  String get yazarStudyosu1 => 'WRITER STUDIO';

  @override
  String get secki => 'შერჩევა';

  @override
  String get danismanPlanYaparim => 'კონსულტანტი — გეგმებს ვაწყობ';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'როდესაც სამყაროს ბოლო კიდეზე ვიდექი, უკან დასახევი არაფერი იყო. მხოლოდ ჩურჩული და ნათელი მოგონება.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'ხმოვანი შენიშვნის ატვირთვის შეცდომა: $e';
  }

  @override
  String get herTurluSoruVe => 'ნებისმიერი კითხვისა და შემოთავაზებისთვის';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'მსუბუქი წვიმა და ლოფის რიტმი სინქრონიზებულია მკითხველებთან წყნარ ოთახში';

  @override
  String get profilCodex1 => '- პროფილი - კოდექსი';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'მუსიკის დაკვრის შეცდომა: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'შეეხეთ კომენტარის ხატულას წაკითხვის ეკრანის ბოლოში, რომ დაწეროთ კომენტარი თავის შესახებ. თქვენ ასევე შეგიძლიათ აირჩიოთ აბზაცი, რომ დატოვოთ ჩართული კომენტარი პირდაპირ ამ კონკრეტულ განყოფილებაზე.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'გუშინ $DateFormat.Hm().format(თარიღი)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 თვალის დასვენება (ლურჯი სინათლის ფილტრი)';

  @override
  String get podcastTarzi => 'პოდკასტის სტილი';

  @override
  String get tumHikayeler => 'ყველა ისტორია';

  @override
  String get baslangic => 'დაწყება';

  @override
  String get kararAnketiEkle => 'დაამატეთ გადაწყვეტილების კვლევა';

  @override
  String get buttonInTheBottom =>
      'ღილაკი ქვედა მენიუში ახალი ამბის შესაქმნელად. დაამატეთ სათაური, საფარის სურათი, კატეგორია, ტეგები და პერსონაჟების ინფორმაცია. შემდეგ აირჩიეთ შორის';

  @override
  String get dileGoreBildirimGonder => 'შეტყობინების გაგზავნა ენის მიხედვით';

  @override
  String get anaSayfadaVeyaKesfet =>
      'დააწკაპუნეთ ამბავზე მთავარ გვერდზე ან შესწავლის განყოფილებაში. სიუჟეტის დეტალების გვერდზე';

  @override
  String get oGeceSokakLambalari2 =>
      'იმ ღამეს ქუჩის განათება არასოდეს ჩაქრა. მაგრამ სიბნელე უფრო მკვეთრი იყო, ვიდრე ოდესმე...';

  @override
  String get interaktif => 'ინტერაქტიული';

  @override
  String get codexYazari => 'კოდექსის ავტორი';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: შეცდომა დარტყმების წაკითხვისას (შეამოწმეთ წესები): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'ამ ავტორის გამოწერით თქვენ მიიღებთ წვდომას ექსკლუზიურ ეპიზოდებზე, კულისებს მიღმა კონტენტზე და ავტორის საზოგადოების პრივილეგიებზე.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.საათის წინ';
  }

  @override
  String get comez => 'ახალბედა';

  @override
  String get introduceTuCorreoPara =>
      'წარმოგიდგენთ tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'შეტყობინება ენის მიხედვით';

  @override
  String get topluAlimdaBolumUcreti =>
      'განყოფილების საფასური ნაყარი შესყიდვისთვის';

  @override
  String get fotograf => 'ფოტო';

  @override
  String get donusumOrani => 'კონვერტაციის კურსი';

  @override
  String get kategoriSecin => 'აირჩიეთ კატეგორია';

  @override
  String get netGelirYazaraKalan => 'წმინდა შემოსავალი (ნარჩენი ავტორს)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'აუდიო თხრობის თავებში იხსნება პრემიუმ აუდიო პლეერი. ის გთავაზობთ ფუნქციებს, როგორიცაა კარაოკე სტილის ტექსტის თვალყურის დევნება, ექვალაიზერი, სანიშნე, სიჩქარის კონტროლი, ძილის ტაიმერი და ჩამოტვირთვები.';

  @override
  String get geceOkumalari => 'ღამის კითხვა';

  @override
  String get ahmetYilmaz => 'აჰმედ ილმაზი';

  @override
  String get anExclusiveBadgeAppears =>
      'ექსკლუზიური ბეჯი გამოჩნდება თქვენს პროფილზე და კომენტარებზე.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'ეს ამბავი უფასოა. შეცვალეთ ფასების ვარიანტები პარამეტრებში, რათა დაიწყოთ მონეტების გამომუშავება.';

  @override
  String get kullaniciDuzeltildi => '] მომხმარებელი შესწორებულია.';

  @override
  String get buradaHerSeyGorundugunden =>
      'აქ ყველაფერი ბევრად განსხვავებულია, ვიდრე ჩანს...';

  @override
  String get genelBakis => 'მიმოხილვა';

  @override
  String countKisi(int count) {
    return '$count ადამიანი';
  }

  @override
  String hataE1(Object e) {
    return 'შეცდომა: $e';
  }

  @override
  String get secenekB => 'ვარიანტი B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:თქვა|იკითხა|იყვირა|ჩურჩულით|თქვა)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX მონეტა';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins არის აპსშიდა ვირტუალური ვალუტა. მათი გამომუშავება შეგიძლიათ შემდეგი გზით:\\n\\n• ყოველდღიური შესვლა\\n• ისტორიების წაკითხვა\\n• წასვლისას\\n• მიღწევების სამკერდე ნიშნები\\n• ლიდერთა დაფაზე მაღალი რეიტინგი\\n\\nშეგიძლიათ ასევე შეიძინოთ მონეტები მონეტების მაღაზიიდან Google Play-ით.';

  @override
  String get yonetDuzenle => 'მართვა და რედაქტირება';

  @override
  String get sonSoruSeninHikyen =>
      'ბოლო კითხვა: როგორ უნდა დასრულდეს თქვენი ამბავი?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'შეგიძლიათ დაიწყოთ კითხვა ღილაკზე დაჭერით. თქვენ შეგიძლიათ შეცვალოთ ტექსტის ზომა, შრიფტი, ინტერვალი და კითხვის თემა (ღია, მუქი, სეპია, ქაღალდი) კითხვის ეკრანზე.';

  @override
  String get tamamlandi1 => 'დასრულდა';

  @override
  String get takipciler => 'მიმდევრები';

  @override
  String get dugum => 'კვანძი';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'შემოგვიერთდით, რომ დაწეროთ თქვენი საკუთარი ისტორია, განიხილოთ საზოგადოებასთან და სხვა.';

  @override
  String get premiumEserinizBulunmuyor => 'თქვენ არ გაქვთ პრემიუმ სამუშაო';

  @override
  String get huzun => '#სევდა';

  @override
  String get buyukSavaslarVeZaferler => 'დიდი ბრძოლები და გამარჯვებები';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> დაბრუნებული სრულიპროფილის ეკრანი';

  @override
  String get takipEt => 'დაიცავით';

  @override
  String get noPremiumStoriesYet => 'პრემიუმ ისტორიები ჯერ არ არის';

  @override
  String get turkceTr => 'თურქული (TR)';

  @override
  String get islemler => 'გარიგებები';

  @override
  String get dengeliOkuma => 'დაბალანსებული კითხვა';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'წარსულის ჩრდილები მოგვყვება...';

  @override
  String get ortKalmaSuresi => 'საშ. ყოფნის ხანგრძლივობა';

  @override
  String get kufur1 => 'გინება 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'განყოფილება: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'დაეხმარეთ ამ ავტორს უკეთესი ისტორიების წარმოებაში და მის მხარდაჭერით შექმნას ახალი სამყაროები! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'დააკავშირეთ თქვენი გამოქვეყნებული ამბავი.';

  @override
  String get aktifKullanicilarGorecek => 'აქტიური (მომხმარებლები დაინახავენ)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders იკითხება ამ განყოფილებაში';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - აღმოაჩინეთ - კოდექსი';
  }

  @override
  String get butonunaTiklayin => 'დააჭირეთ ღილაკს.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'დიდი საიდუმლო მაქვს სათქმელი... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount ხალხი ამჟამად კითხულობს ამ ამბავს თქვენთან ერთად';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - დისკუსიები - კოდექსი';
  }

  @override
  String get channelNameOnProfile => 'არხის სახელი პროფილზე';

  @override
  String initialMessageHatasiE(Object e) {
    return 'საწყისი შეტყობინების შეცდომა: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'დღის აქტიური კითხვის საათები';

  @override
  String get profilimCodex => 'ჩემი პროფილი - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'დაწკაპუნებით შეგიძლიათ ნახოთ ყველა წაკითხული ამბავი, ბოლო ეპიზოდი, რომელიც შეწყვიტეთ და თქვენი კითხვის დრო.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> დაბრუნების მთავარი ეკრანი!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'ადამიანები, ვინც ამას კითხულობენ, ამასაც კითხულობენ';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'მართეთ განცხადებები, რომლებიც გამოჩნდება, როდესაც მომხმარებლები ხსნიან აპლიკაციას ან ვებსაიტს, მათი ხანგრძლივობა და აქ ნახვის/დაწკაპუნების ტარიფები.';

  @override
  String get banaGercektenGuveniyorMusun => 'მართლა მენდობი?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'ქაღალდი';

  @override
  String get chaptersWithAudioNarration =>
      'თავები აუდიო თხრობით ხსნის პრემიუმ აუდიო პლეერს კარაოკეს სტილის ტექსტის მიკვლევით, ექვალაიზერით, სანიშნეებით, სიჩქარის კონტროლით, ძილის ტაიმერით და ჩამოტვირთვის ვარიანტებით.';

  @override
  String get isimsizEser => 'უსათაურო ნამუშევარი';

  @override
  String get henuzHikayeBulunamadi => 'ჯერ არ არის ნაპოვნი ისტორიები';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - გამოიკვლიეთ - კოდექსი';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'ხმა, რომელსაც გესმით თვალების დახუჭვისას, სინამდვილეში წარსულის ჩუმი კივილია.';

  @override
  String get kullaniciYok => 'მომხმარებელი არ არის!';

  @override
  String get str1824Yas => '18-24 წელი';

  @override
  String get yorumOrani => 'კომენტარის შეფასება';

  @override
  String get isimsizKitap => 'უსათაურო წიგნი';

  @override
  String get muzikJustaudioIleBaslatildi => 'მუსიკა დაიწყო just_audio-ით.';

  @override
  String get terkNoktasi => '🔴 მიტოვების წერტილი';

  @override
  String get italya => 'იტალია';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount მონეტები';
  }

  @override
  String get sistemYapilandirma => 'სისტემა და კონფიგურაცია';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.წუთში წუთის წინ';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'რას აკეთებთ თავისუფალ დროს?';

  @override
  String get ara => 'ძიება...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.საათების წინ';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned მონეტები';
  }

  @override
  String get acilisPopupDuyurulari => 'ამომხტარი განცხადებების გახსნა';

  @override
  String get zorBirKararVermek =>
      'რთული გადაწყვეტილება უნდა მიიღოთ. რასაც აკეთებ?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] მოეწონა რაღაც, რაც გააზიარეთ.';

  @override
  String get profilepicurl => 'პროფილიPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'დაე, გააღოს ციხეში საიდუმლო კარი';

  @override
  String get sistemMesaji => 'სისტემის შეტყობინება';

  @override
  String get codex => 'კოდექსი ✨';

  @override
  String get hedefDil => 'სამიზნე ენა';

  @override
  String get ozet => 'შეჯამება';

  @override
  String get satislar => 'გაყიდვები';

  @override
  String get odemeler => 'გადახდები';

  @override
  String get magaza => 'მაღაზია';

  @override
  String get belirtmekIstemiyorum => 'ურჩევნია არ ვთქვა';

  @override
  String get sohbetEt => 'ჩატი';

  @override
  String get begeni => 'მოსწონს';

  @override
  String get yeniYanit => 'ახალი პასუხი';

  @override
  String get konumIzniReddedildi => 'მდებარეობის ნებართვა უარყოფილია';

  @override
  String get harikaBirHikayeYaz => 'დაწერე შესანიშნავი ამბავი!';

  @override
  String get paylas => 'გააზიარეთ';

  @override
  String get yolunSonuBelirsiz => 'ბილიკის დასასრული გაურკვეველია...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'შემოსავალი, შესყიდვა და პასუხისმგებლობა';

  @override
  String get codexWrapped1 => 'კოდექსი შეფუთული';

  @override
  String get memberAddedSuccessfully => 'წევრი წარმატებით დაემატა!';

  @override
  String get addMember => 'წევრის დამატება';

  @override
  String get searchByUsername => 'მომხმარებლის სახელით ძიება...';

  @override
  String get shareChannel => 'გააზიარე არხი';

  @override
  String get addMembers1 => 'წევრების დამატება';

  @override
  String get editChannel1 => 'არხის რედაქტირება';

  @override
  String get deleteChannel => 'არხის წაშლა';

  @override
  String get thisActionCannotBeUndone => 'ამ მოქმედების გაუქმება შეუძლებელია';

  @override
  String get deleteChannel1 => 'წაშალოთ არხი?';

  @override
  String get leaveChannel => 'დატოვე არხი';

  @override
  String get youWillNoLongerReceiveMessages =>
      'თქვენ აღარ მიიღებთ შეტყობინებებს';

  @override
  String get leaveChannel1 => 'დატოვე არხი?';

  @override
  String get inviteOthersToJoin => 'მოიწვიე სხვები შეუერთდნენ';

  @override
  String get channelId => 'არხის ID';

  @override
  String get channelIdCopiedToClipboard => 'არხის ID კოპირებულია ბუფერში';

  @override
  String get channelOwner => 'არხის მფლობელი';

  @override
  String get roomManagement => 'ოთახის მენეჯმენტი';

  @override
  String get changePassword1 => 'პაროლის შეცვლა';

  @override
  String get detayPaneli => 'დეტალური პანელი';

  @override
  String get dilLanguage => 'ენა';

  @override
  String get hedefDil1 => 'ჰედეფ დილი:';

  @override
  String get sistemiOnar => 'სარემონტო სისტემა';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'დაწერეთ გასაოცარი წინადადება ან ციტატა მკითხველის მოსაზიდად.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'შეგიძლიათ დაამატოთ მოკლე სუბტიტრები ან კონტექსტი.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'ატვირთეთ მორგებული ფონის ფოტო ან შეცვალეთ ფერის გრადიენტები.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'მიეცით თქვენს ისტორიას გასაოცარი სახელი';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'მე ვფლობ ამ ამბის საავტორო უფლებებს.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'ეს ამბავი შეიცავს ზრდასრულთა შინაარსს.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'ყველაზე წაკითხული და განხილული ისტორიები საზოგადოების მიერ';

  @override
  String get enCokOkunan10Hikaye => 'ტოპ 10 ყველაზე წაკითხული ისტორია';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'მაგია, სათავგადასავლო, სკოლა და ჩაძირული სამყაროები';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'მაღალი რეიტინგის მქონე, დამალული ძვირფასი ქვები, რომლებიც ელოდება აღმოჩენას';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'მართეთ თქვენი ანგარიშის უსაფრთხოება და მომხმარებლის პარამეტრები.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'გამოიმუშავეთ თქვენი ნამუშევრებიდან, განაახლეთ თქვენი ავტორის სტატუსი და შეუერთდით ღონისძიებებს.';

  @override
  String get toplulukEtkinlikler => 'საზოგადოება და მოვლენები';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'პლატფორმის წესები, გამოყენების პირობები და კონფიდენციალურობის პოლიტიკა.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'წვდომა სისტემის მენეჯმენტზე, მოდერაციაზე, ფინანსებზე და გამოფენის ინსტრუმენტებზე.';

  @override
  String get kutuphane => 'ბიბლიოთეკა';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'შექმენით რომანი ან მოთხრობა';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'ეს არხი განკუთვნილია აპს-შიდა გაფრთხილებისთვის.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'აგზავნის emoji შეტყობინებებს მოწყობილობის ენაზე დაყრდნობით.';

  @override
  String get addPeopleToRoom => 'დაამატეთ ხალხი ოთახში';

  @override
  String get searchMembers1 => 'წევრების ძებნა';

  @override
  String get noAccessibleMembersFound => 'ხელმისაწვდომი წევრები ვერ მოიძებნა.';

  @override
  String get roomName => 'ოთახის სახელი';

  @override
  String get categoryName => 'კატეგორიის სახელი';

  @override
  String get voiceRoomFree => 'ხმის ოთახი (უფასო)';

  @override
  String get imageUrlOptional => 'სურათის URL (არასავალდებულო)';

  @override
  String get perdePitch => 'მოედანი';

  @override
  String get syncStats => 'სტატისტიკის სინქრონიზაცია';

  @override
  String get shareToChannel => 'გააზიარე არხზე';

  @override
  String commentCountYorum(int count) {
    return '$count კომენტარები';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories ისტორიები • $stories მიმდევრები';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — შექმნილია Codex-ით';
  }

  @override
  String priceCoinAy(String price) {
    return '$price მონეტები/თვეში';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes წთ';
  }

  @override
  String wordCountKelime(int count) {
    return '$count სიტყვები';
  }

  @override
  String durumStatus(String status) {
    return 'სტატუსი: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'ლოგოს ზომა: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'თარიღი: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'ჩაწერეთ ტეგი და დააჭირეთ Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'ჩაწერეთ სიმბოლოს სახელი და დააჭირეთ Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'ექსკლუზიური სერიები შეგიძლიათ წაიკითხოთ მხოლოდ Codex-ზე';

  @override
  String codexWrappedYear(String year) {
    return 'კოდექსი შეფუთულია $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 კოდექსი შეფუთული $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'მარკერი $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'მე ვარ $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ სისტემა გარემონტებულია: $result';
  }

  @override
  String get varsayilan => 'ნაგულისხმევი';

  @override
  String get ornBolum4tenDiyalog => 'მაგ., დაუვიწყარი დიალოგი მე-4 თავიდან...';

  @override
  String get profilFotografiSubtitle =>
      'წრიული ავატარი, რომელიც გამოჩნდება თქვენს ისტორიებსა და კომენტარებში.';

  @override
  String get kapakFotografiSubtitle =>
      'ფართო ვიზუალი გამოჩნდება თქვენი პროფილის ზედა ნაწილში. რეკომენდირებულია: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName-მა გაჩუქა თავი \"$senderName\"!';
  }

  @override
  String get birOkur => 'მკითხველი';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'შექმენით ახალი Cody\'s Teaser';

  @override
  String get codysYayinla => 'გამოაქვეყნეთ Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'გამოაქვეყნეთ Cody\'s Teaser-ი Explore-ზე';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. ამბავი კავშირი (სურვილისამებრ)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'დააკავშირეთ თქვენი Cody\'s თიზერი თქვენს ერთ-ერთ გამოქვეყნებულ ისტორიასთან.';

  @override
  String get alintiTeaserMetni => '2. ციტატა და ტიზერის ტექსტი';

  @override
  String get yazarNotuAciklama =>
      '3. ავტორის შენიშვნა / აღწერა (სურვილისამებრ)';

  @override
  String get gorselDegradeTasarimi => '4. ვიზუალური და გრადიენტური დიზაინი';

  @override
  String get bagimsizCodys => 'დამოუკიდებელი Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'თქვენ არ გაქვთ გამოქვეყნებული ისტორიები. Cody\'s-ის დამოუკიდებლად გამოქვეყნებაც შეგიძლიათ.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Cody\'s-ის გასაზიარებლად უნდა შეხვიდეთ სისტემაში.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s გამოქვეყნდა წარმატებით! 🎉';

  @override
  String get codysOlusturCodex => 'შექმენით Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'დარწმუნებული ხართ, რომ გსურთ წაშალოთ კვანძი \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" წაიშალა.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'წაიკითხეთ ეს საოცარი ინტერაქტიული ამბავი Codex-ის აპლიკაციაში: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'დაწერეთ მოკლე აღწერა, რომ მოხიბლოთ მკითხველი. ეს არის გამოფენის ტექსტი თქვენი ისტორიისთვის...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'პაროლი ვერ შეიქმნა: $error';
  }

  @override
  String get buradanBaslaUst => '1. დაიწყეთ აქ';

  @override
  String get hikayeSonuUst => 'ისტორიის დასასრული';

  @override
  String get kararNoktasiUst => 'გადაწყვეტილების წერტილი';

  @override
  String get son => 'დასასრული';

  @override
  String get eksik => 'დაკარგული';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'კატეგორია *';

  @override
  String get dilZorunlu => 'ენა *';

  @override
  String get hedefKitle => 'სამიზნე აუდიტორია';

  @override
  String get kapakResmiUst => 'საფარის სურათი';

  @override
  String get orijinal => 'ორიგინალი';

  @override
  String get isimsizHikaye => 'უსათაურო ამბავი';

  @override
  String get azOnce => 'მხოლოდ ახლა';

  @override
  String get begen => 'მოსწონს';

  @override
  String get yorum => 'კომენტარი';

  @override
  String get hediye => 'საჩუქარი';

  @override
  String get geri => 'უკან';

  @override
  String get yetiskin => 'მოწიფული';

  @override
  String get karakterler => 'პერსონაჟები';

  @override
  String get evet => 'დიახ';

  @override
  String get hayir => 'არა';

  @override
  String get genel => 'გენერალი';

  @override
  String get detaylar => 'დეტალები';

  @override
  String get ayarlar => 'პარამეტრები';

  @override
  String get yeniHikayeOlustur => 'შექმენით ახალი ამბავი';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'განსაზღვრეთ თქვენი ისტორიის ძირითადი ინფორმაცია';

  @override
  String get anonim => 'ანონიმური';

  @override
  String get bolumlerUpper => 'თავები';

  @override
  String get yazarUpper => 'ავტორი';

  @override
  String get yorumlarUpper => 'კომენტარები';

  @override
  String get duetBadge => 'დუეტი';

  @override
  String get interaktifUpper => 'ინტერაქტიული';

  @override
  String get goruntulenmeStat => 'ნახვები';

  @override
  String get begeniStat => 'მოსწონს';

  @override
  String get yorumStat => 'კომენტარები';

  @override
  String get kelimeStat => 'სიტყვები';

  @override
  String get okumaStat => 'წაიკითხეთ დრო';

  @override
  String get yayinTarihiLabel => 'გამოქვეყნების თარიღი';

  @override
  String get durumLabel => 'სტატუსი';

  @override
  String get dilLabel => 'ენა';

  @override
  String get telifLabel => 'საავტორო უფლება';

  @override
  String get hedefKitleLabel => 'სამიზნე აუდიტორია';

  @override
  String get kelimeSuffix => 'სიტყვები';

  @override
  String get dakikaSuffix => 'წთ';

  @override
  String get saatSuffix => 'თ';

  @override
  String bolumParam(Object number) {
    return 'თავი $number';
  }

  @override
  String get badgeOriginal => 'ორიგინალი';

  @override
  String get readsCountSuffix => 'კითხულობს';

  @override
  String get likesCountSuffix => 'მოსწონს';

  @override
  String get collectionNightReadsTitle => 'ღამე კითხულობს';

  @override
  String get collectionNightReadsSubtitle =>
      'ჩაძირული საიდუმლო და თრილერი ისტორიები ძილის წინ';

  @override
  String get collectionEpicWorldsTitle => 'ეპიკური სამყაროები';

  @override
  String get collectionEpicWorldsSubtitle =>
      'ჯადოსნური სამეფოები, დრაკონები და ლეგენდარული მოგზაურობები';

  @override
  String get collectionHeartbeatTitle => 'გულისცემა';

  @override
  String get collectionHeartbeatSubtitle =>
      'ვნებიანი რომანები, დაუვიწყარი შეხვედრები და მძაფრი ემოციები';

  @override
  String get tagTrailers => '🎬 თრეილერი';

  @override
  String get tagAudio => '🎙️ აუდიო';

  @override
  String get tagNewDiscoveries => '✨ ახალი აღმოჩენები';

  @override
  String get startCodysFeed => 'დაიწყე Cody\'s Feed';

  @override
  String get firstChapter => 'თავი 1';

  @override
  String get untitledBook => 'უსათაურო წიგნი';

  @override
  String get tagGlobal => 'გლობალური';

  @override
  String get enYeni => 'უახლესი';

  @override
  String get sonuc => 'შედეგები';

  @override
  String get aboutUs => 'ჩვენს შესახებ';

  @override
  String get rules => 'საზოგადოების წესები';

  @override
  String get contact => 'კონტაქტი და მხარდაჭერა';

  @override
  String get legalNotice => 'იურიდიული ცნობა';

  @override
  String get aboutUsTitle => 'კოდექსის შესახებ';

  @override
  String get aboutUsContent =>
      'კეთილი იყოს თქვენი მობრძანება CODEX-ში - ციფრული თხრობის მომავალი\n\n1. ვინ ვართ ჩვენ\nCodex არის შემდეგი თაობის ინტერაქტიული მოთხრობების კითხვისა და კრეატიული წერის პლატფორმა, რომელიც შექმნილია მკითხველებისთვის და ავტორებისთვის მთელ მსოფლიოში. ჩვენ ვაერთიანებთ იმერსიულ ვიზუალურ დიზაინს, ფილიალებზე დაფუძნებულ ნარატიულ არჩევის მექანიკას, სათემო დისკუსიებს და შემქმნელთა მონეტიზაციას უპრობლემოდ მრავალპლატფორმულ გამოცდილებაში, რომელიც ხელმისაწვდომია ვებ-ზე, iOS-სა და Android-ზე.\n\n2. ინტერაქტიული კითხვის გამოცდილება\n- მკითხველის არჩევანი: ჩამოაყალიბეთ სიუჟეტი ძირითადი შეერთების წერტილებში და შეისწავლეთ ალტერნატიული დაბოლოებები.\n- კოდის მოკლე ციტატები: აღმოაჩინეთ მომხიბლავი სიუჟეტის მომენტები, ციტატები და ტიზერები, რომლებიც შექმნილია ინდივიდუალური გრადიენტური ბარათებით.\n- აუდიო და თხრობა: მოუსმინეთ ისტორიებს მდიდარი თხრობის აუდიო და ჩაძირული საუნდტრეკის დაკვრით.\n- ცოცხალი დისკუსიები და შიდა კომენტარები: დაუკავშირდით თანამემამულე მკითხველს უშუალოდ თავის აბზაცებში.\n\n3. მწერლებისთვის და შემქმნელებისთვის\n- შემქმნელთა მონეტიზაცია: მიიღეთ შემოსავალი თქვენი ისტორიებიდან პრემიუმ თავების ჩაკეტვის, მკითხველის რჩევისა და ავტორის ექსკლუზიური გამოწერის მეშვეობით.\n- Creator Studio: შეადგინეთ ისტორიები, მართეთ პერსონაჟების ფურცლები, დააყენეთ ფილიალების კვანძები, თვალყური ადევნეთ ანალიტიკას და დააკონფიგურირეთ თავების განბლოკვის ფასები.\n- ავტორის დადასტურებული სამკერდე ნიშნები: შექმენით რეპუტაცია, მოიპოვეთ ცნობადობა ტრენდულ ბილბორდებზე და ამოიღეთ შემოსავალი პირდაპირ თქვენს საბანკო ანგარიშზე.\n\n4. გლობალური ხელმისაწვდომობა\nCodex ლოკალიზებულია 60 გლობალურ ენაზე, მყისიერი თარგმანით და საპასუხო ვებ დიზაინით, რაც აძლიერებს მთხრობელებსა და მკითხველებს ყველა კონტინენტზე.\n\nმისია: მივცეთ ყველა ხმას, რომ თქვას თავისი ამბავი და მიაწოდოს მკითხველს უსაზღვრო ჩაძირული სამყაროები.';

  @override
  String get communityRulesTitle =>
      'საზოგადოების სახელმძღვანელო პრინციპები და კონტენტის წესები';

  @override
  String get communityRulesContent =>
      'CODEX COMMUNITY სახელმძღვანელოები და შინაარსის პოლიტიკა\nბოლო განახლება: 2026 წ\n\n1. პატივისცემა და უსაფრთხოება\nCodex არის მისასალმებელი საზოგადოება შემოქმედებითი გამოხატვისთვის. ჩვენ ვინარჩუნებთ ნულოვან ტოლერანტობას:\n- შევიწროება, ბულინგი, მუქარა ან სიძულვილის ენა, რომელიც მიმართულია რასის, ეროვნების, რელიგიის, ინვალიდობის, სქესის ან სექსუალური ორიენტაციის მიმართ.\n- დოქსინგი, პირადი პერსონალური დეტალების გაზიარება ან სხვა პიროვნებების ან შემქმნელების იმიტაცია.\n\n2. ინტელექტუალური საკუთრება და ორიგინალური ნამუშევარი\n- თქვენ ინარჩუნებთ თქვენი ინტელექტუალური საკუთრების უფლების 100%-ს Codex-ზე გამოქვეყნებულ ორიგინალურ მოთხრობებზე.\n- კატეგორიულად აკრძალულია პლაგიატი, კოპირება, თარგმნა აშკარა ნებართვის გარეშე, ან საავტორო უფლებებით დაცული ნამუშევრების ატვირთვა.\n- საავტორო უფლებების განმეორებითი დარღვევა იწვევს ანგარიშის მუდმივ შეჩერებას და კონტენტის წაშლას.\n\n3. ზრდასრული და მგრძნობიარე შინაარსი\n- სიუჟეტებს, რომლებიც შეიცავს სექსუალურ თემებს (ძალადობა, აშკარა რომანტიკა, ფსიქოლოგიური თრილერი) გამოქვეყნებისთანავე სათანადოდ უნდა იყოს მონიშნული 18+ Mature ეტიკეტით.\n- არალეიბლირებული გამოკვეთილი კონტენტი ან კონტენტი, რომელიც ზიანს აყენებს არასრულწლოვანებს, სამუდამოდ წაიშლება დაუყოვნებლივ.\n\n4. სამართლიანი გამოყენება და საზოგადოების ქცევა\n- ნუ დაწერთ კომენტარების სექციებს, სადისკუსიო დაფებს ან საკითხავ სიებს სარეკლამო ბმულებით ან შეუსაბამო შინაარსით.\n- მკაცრად აკრძალულია წაკითხვის მეტრიკის მანიპულირება, ხმის ხელოვნური გაძლიერება ან ანგარიშების ბოტირება.';

  @override
  String get contactUsTitle => 'საკონტაქტო & დახმარების ცენტრი';

  @override
  String get contactUsContent =>
      'გჭირდებათ დახმარება ან გაქვთ შეკითხვები? ჩვენ აქ ვართ თქვენთვის\n\n1. ოფიციალური მხარდაჭერის ელ.ფოსტა\nტექნიკური დახმარებისთვის, ანგარიშის მოთხოვნებისთვის, გადახდის/საფულის კითხვებისთვის ან ზოგადი გამოხმაურებისთვის:\n- ელფოსტა: hello@codexstories.com\n- ტიპიური რეაგირების დრო: 24-48 სამუშაო საათში.\n\n2. ავტორისა და ვერიფიკაციის მხარდაჭერა\nთუ თქვენ ხართ მწერალი, რომელიც მიმართავთ დადასტურებული ბეჯის სტატუსს, გამოწერის შემოსავლის პარტნიორობას ან კონტრაქტის მოთხოვნებს:\n- თემის ხაზის პრეფიქსი: [ავტორის მხარდაჭერა] ან [დადასტურების მოთხოვნა]\n- გაგზავნეთ მისამართზე: hello@codexstories.com\n\n3. საავტორო უფლებების და DMCA წაშლის შეტყობინებები\nთუ ფიქრობთ, რომ Codex-ის შინაარსი არღვევს თქვენს საავტორო უფლებებს, გთხოვთ, მიუთითოთ:\n- საავტორო უფლებებით დაცული ნაწარმოების იდენტიფიკაცია.\n- დამრღვევი მასალის URL/ბმული.\n- საკუთრების დამადასტურებელი დოკუმენტი და საკონტაქტო ინფორმაცია.\n- გაგზავნეთ მისამართზე: hello@codexstories.com სათაურით [DMCA Notice].\n\n4. SOCIAL & COMMUNITY\nმიჰყევით ჩვენს ოფიციალურ არხებს პლატფორმის განახლებისთვის, წერის კონკურსებისა და კითხვის გამოწვევებისთვის.';

  @override
  String get legalDisclosureFullContent =>
      'იურიდიული ინფორმაცია, მონეტიზაციის პოლიტიკა და პასუხისმგებლობის უარყოფა\nბოლო განახლება: 2026 წ\n\n1. ციფრული მონეტების ეკონომიკა\n- Codex-ში შეძენილი მონეტები არის ვირტუალური აპლიკაციის საქონელი, რომელიც გამოიყენება ექსკლუზიურად პრემიუმ თავების განბლოკვისთვის, რჩევების ავტორებისთვის და ექსკლუზიურ შინაარსზე წვდომისთვის.\n- ვირტუალურ მონეტებს არ აქვთ ფულის ექვივალენტი და არ შეიძლება დაბრუნდნენ ან გადაირიცხონ პლატფორმის გარეთ.\n\n2. მწერლის მოგება და ამოღება\n- დამოწმებულ მწერლებს, რომლებიც იღებენ მონეტებს ჩაკეტილი თავების, აბონენტის საშვის და რჩევების საშუალებით, შეუძლიათ მოითხოვონ ფიატის გადახდა Writer Wallet-ის მეშვეობით.\n- გადახდის მოთხოვნები ექვემდებარება თანხის მინიმალურ ზღვრებს, სტანდარტული დამუშავების შემოწმებას და რეგიონალურ საგადასახადო რეგულაციას.\n\n3. პლატფორმის საფასური და საოპერაციო ხარჯები\n- Codex ინარჩუნებს პლატფორმის სტანდარტულ საფასურს სერვერის ინფრასტრუქტურის, ღრუბლოვანი მონაცემთა შენახვის, გადახდის პროცესორის საკომისიოების და ფუნქციების უწყვეტი შენარჩუნების დასაფარად.\n\n4. პასუხისმგებლობის უარყოფა\n- მომხმარებლის მიერ გენერირებული ყველა ისტორია, კომენტარი და დისკუსია წარმოადგენს მხოლოდ მათი შესაბამისი ავტორების შეხედულებებს.\n- Codex არ იძლევა გარანტიას, რომ სერვისი იქნება უწყვეტი ან შეცდომების გარეშე, მაგრამ ისწრაფვის მაქსიმალური საიმედოობისა და მონაცემთა მთლიანობისკენ.';

  @override
  String get webGuestBannerText =>
      'გთხოვთ შეხვიდეთ, რომ წაიკითხოთ მოთხრობები და თავები Codex-ის შესახებ.';

  @override
  String get storyPricingSettings => 'ამბავი ფასების პარამეტრები';

  @override
  String get manageStory => 'მართვა';

  @override
  String get notificationsSeoDesc =>
      'Codex შეტყობინებებისა და გამოხმაურების ცენტრი.';

  @override
  String get notificationsSubtitle =>
      'აქტივობა თქვენს ისტორიებზე, კითხულობს ინტერაქციას და საზოგადოების განცხადებებს';

  @override
  String get markAllReadSuccess => 'ყველა შეტყობინება მონიშნულია წაკითხულად.';

  @override
  String get supportAndFeedback => 'მხარდაჭერა და გამოხმაურება';

  @override
  String get noNotificationsYet => 'ჯერ არ არის შეტყობინებები.';

  @override
  String get contactCodexTeam => 'დაუკავშირდით Codex-ის გუნდს';

  @override
  String get contactCodexTeamDesc =>
      'გაგვიზიარეთ თქვენი გამოხმაურება, მხატვრული იდეები ან ტექნიკური პრობლემები.';

  @override
  String get feedbackSentSuccess =>
      'თქვენი გამოხმაურება წარმატებით გაიგზავნა. გმადლობთ!';

  @override
  String get loginToViewNotifications =>
      'შედით თქვენი შეტყობინებების სანახავად';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: ყველაზე რეიტინგული მწერლები, ტრენდული ნაწარმოებები და ყველაზე აქტიური მკითხველები.';

  @override
  String get leaderboardSubtitle =>
      'ყველაზე რეიტინგული მწერლები, ტრენდული ნაწარმოებები და ყველაზე აქტიური მკითხველები Codex-ზე';

  @override
  String get metricReads => 'კითხულობს';

  @override
  String get liste => 'სია';

  @override
  String get alinti => 'ციტატა';

  @override
  String get kategorilerVeKanallar => 'კატეგორიები და არხები';

  @override
  String get tartismaBaslatAciklama =>
      'გაუზიარეთ თქვენი აზრები საზოგადოებას, დასვით კითხვები ან განიხილეთ თეორიები.';

  @override
  String get reklamKoduHtmlScript =>
      'სარეკლამო კოდი (HTML / სკრიპტი / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'სწრაფად გამოქვეყნება';

  @override
  String get gundemdekiKonular => 'ტრენდული თემები';

  @override
  String get ilkTartismayiSenBaslat =>
      'აქ თემა ჯერ არ არის გახსნილი. იყავი პირველი, ვინც დაიწყე დისკუსია!';

  @override
  String get etiketEkleHint =>
      'დაამატეთ ტეგები (მაგ. #ფანტაზია, #პერსონაჟები)...';

  @override
  String get tartismaIcerigi => 'დისკუსიის შინაარსი';

  @override
  String get hikayeBagla => 'მიამაგრეთ ამბავი';

  @override
  String get reklamKoduHint =>
      'ჩასვით თქვენი <script>...</script> ან <ins class=\'adsbygoogle\'>...</ins> კოდი აქ';

  @override
  String get inceleDetay => 'გამოიკვლიეთ';

  @override
  String get sohbetlerdeAra => 'ჩეთებში ძიება...';

  @override
  String get bannerBaslik => 'ბანერის სათაური';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'ჩართავს მშობლიურ და სკრიპტის რეკლამის განთავსებას ვებსაიტზე.';

  @override
  String get saatOnce => 'საათის წინ';

  @override
  String get lutfenBirBaslikGirin => 'გთხოვთ შეიყვანოთ სათაური';

  @override
  String get sponsorlu => 'დაფინანსებული';

  @override
  String get sponsorluIcerik => 'დაფინანსებული კონტენტი';

  @override
  String get gorsel => 'გამოსახულება';

  @override
  String get kanallardaAra => 'არხებში ძიება...';

  @override
  String get sen => 'შენ';

  @override
  String get tartismaBasariylaOlusturuldu => 'დისკუსია წარმატებით გამოქვეყნდა!';

  @override
  String get oku => 'წაიკითხეთ';

  @override
  String get tartismaIcerikHint => 'რა აზრები გაქვთ? დეტალები დაწერეთ აქ...';

  @override
  String get hikayeSec => 'აირჩიეთ ამბავი';

  @override
  String get tartismaBasligiHint =>
      'დაწერეთ დამაჯერებელი სათაური, რომელიც აჯამებს მთავარ თემას...';

  @override
  String get sponsorluIcerikAciklama =>
      'კურირებული რეკომენდაციები და გამომცემლების განცხადებები ჩვენი საზოგადოებისთვის.';

  @override
  String get baglantiPanoyaKopyalandi => 'ბმული კოპირებულია ბუფერში!';

  @override
  String get haftaninYazarlari => 'კვირის მწერლები';

  @override
  String get egik => 'დახრილი';

  @override
  String get birHataOlustu => 'მოხდა შეცდომა';

  @override
  String get teoriVeInceleme => 'თეორია და მიმოხილვა';

  @override
  String get yenile => 'განაახლეთ';

  @override
  String get gorselEkle => 'სურათის დამატება';

  @override
  String get ayarlarBasariylaKaydedildi => 'პარამეტრები წარმატებით შენახულია!';

  @override
  String get lutfenBirIcerikGirin => 'გთხოვთ შეიყვანოთ დისკუსიის შინაარსი';

  @override
  String get yazarlarYukleniyor => 'იტვირთება მწერლები...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'მორგებული სპონსორის / სარეკლამო ბანერის პარამეტრები';

  @override
  String get sonucBulunamadi => 'შედეგი ვერ მოიძებნა';

  @override
  String get ornekBannerAciklama =>
      'მაგ.: აღმოაჩინეთ ჩვენი ახალი ფანტასტიკური სერია ახლავე!';

  @override
  String get yeniBirTartismaBaslat => 'დაიწყეთ ახალი დისკუსია';

  @override
  String get iptal => 'გაუქმება';

  @override
  String get dakikaOnce => 'წუთის წინ';

  @override
  String get mesajlar => 'შეტყობინებები';

  @override
  String get toplulukKurallariKisa =>
      'გამოიყენეთ პატივისცემის ენა, გააფრთხილეთ სპოილერების შესახებ და პატივი ეცით საავტორო უფლებებს.';

  @override
  String get ornekBannerBaslik => 'მაგ.: კვირის გამორჩეული წიგნი';

  @override
  String get birKanalSecin => 'აირჩიეთ არხი';

  @override
  String get reklamAyarlariniKaydet => 'შეინახეთ რეკლამის პარამეტრები';

  @override
  String get bannerHedefBaglanti => 'ბანერის სამიზნე ბმული (URL)';

  @override
  String get kanallar => 'არხები';

  @override
  String get reklamlariEtkinlestir => 'ჩართეთ რეკლამები';

  @override
  String get tartismaBasligi => 'დისკუსიის სათაური';

  @override
  String get kalin => 'თამამი';

  @override
  String get hikayeAraHint => 'მოძებნეთ მოთხრობის სათაური ან ავტორი...';

  @override
  String get bagliHikaye => 'მიმაგრებული ამბავი';

  @override
  String get yeniBirSohbetBaslatin =>
      'მოძებნეთ ან გამოიყენეთ ახალი შეტყობინების ღილაკი მკითხველთან ან მწერალთან საუბრის დასაწყებად.';

  @override
  String get tartismayiYayinla => 'დისკუსიის გამოქვეყნება';

  @override
  String get profil => 'პროფილი';

  @override
  String get yazarlikTavsiyesi => 'წერილობითი რჩევა';

  @override
  String get kod => 'კოდი';

  @override
  String get reklamYonetimi => 'რეკლამის მენეჯმენტი';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'გაუზიარეთ თქვენი აზრები, თეორიები ან კითხვები საზოგადოებას...';

  @override
  String get reklamYonetimiAciklama =>
      'დააკონფიგურირეთ სარეკლამო და სპონსორი სივრცეები ვებსაიტზე.';

  @override
  String get toplulukKurallari => 'საზოგადოების სახელმძღვანელო პრინციპები';

  @override
  String get hikayeHakkinda => 'ისტორიის შესახებ';

  @override
  String get bannerAciklama => 'ბანერის აღწერა';

  @override
  String get bannerGorselUrl => 'ბანერის სურათის URL';

  @override
  String get direktMesajlar => 'პირდაპირი შეტყობინებები';

  @override
  String get kesfet => 'გამოიკვლიეთ';

  @override
  String get birSohbetSecin => 'აირჩიეთ ჩატი';

  @override
  String get pulseSixtyLanguagesLiterature => 'ლიტერატურა 60 ენაზე';

  @override
  String get pulseAudioStoriesAndNarration => 'აუდიო ისტორიები და თხრობა';

  @override
  String get pulseInteractiveAndCoAuthored => 'ინტერაქტიული და მრავალავტორიანი';

  @override
  String get pulseWriterAndReaderClubs => 'მწერალთა და მკითხველთა კლუბები';

  @override
  String get appleSignInAdminTitle => 'შესვლა Apple-ით';

  @override
  String get appleSignInAdminSubtitle =>
      'ვებ და მობილური მომხმარებლებისთვის Apple-ით შესვლის ვარიანტის ჩვენება ან დამალვა.';

  @override
  String get secureAuthNote =>
      'უსაფრთხო და დაშიფრული შესვლა • თქვენი კონფიდენციალურობა დაცულია';

  @override
  String get kitapKulubu => 'წიგნის კლუბი';

  @override
  String get yazarlikTavsiyeleri => 'რჩევები მწერლობისთვის';

  @override
  String get karakterAnalizi => 'პერსონაჟის ანალიზი';

  @override
  String get evrenTasarimi => 'სამყაროს შექმნა';

  @override
  String get sesliHikayeler => 'აუდიო ისტორიები';

  @override
  String get codexUyesi => 'Codex-ის წევრი';

  @override
  String get tartisma => 'დისკუსია';

  @override
  String get tumAkis => 'ყველა არხი';

  @override
  String get populerVeTrend => 'პოპულარული და ტრენდული';

  @override
  String get benimBasliklarim => 'ჩემი თემები';

  @override
  String get okur => 'მკითხველი';

  @override
  String get anladim => 'GAVIGE';

  @override
  String get baglantiyiKopyala => 'ბმულის კოპირება';

  @override
  String get tartisBaglantiKopyalandi => 'დისკუსიის ბმული დაკოპირდა ბუფერში!';

  @override
  String get buYorumuSilmekIstediginize =>
      'დარწმუნებული ხართ, რომ გსურთ ამ კომენტარის წაშლა?';

  @override
  String get yorumuSil => 'კომენტარის წაშლა';

  @override
  String get userProfileNotFoundDesc =>
      'მომხმარებლის პროფილი არ არსებობს ან წაშლილია.';

  @override
  String get accountDeleted => 'ანგარიში წაშლილია';

  @override
  String get accountDeletedDesc =>
      'ამ მომხმარებელმა წაშალა ანგარიში ან ის აღარ არის აქტიური.';

  @override
  String get yazaraAboneOl => 'ავტორის გამოწერა';

  @override
  String get jetonPaketleri => 'მონეტების პაკეტები';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s ბმული დაკოპირდა ბუფერში!';

  @override
  String get seckinIcerik => 'პრემიუმ კონტენტი';

  @override
  String get yazarProfilineGit => 'პროფილზე გადასვლა';

  @override
  String get kayitliKitaplar => 'შენახული ისტორიები';

  @override
  String get kutuphanemdeAraHint => 'ძებნა ბიბლიოთეკაში (სათაური, ავტორი)...';

  @override
  String get sonEklenenler => 'ახლახან დამატებული';

  @override
  String get sonOkunanlar => 'ახლახან წაკითხული';

  @override
  String get dilVeBolge => 'ენა და რეგიონი';

  @override
  String get gorselIipucu => 'სურათის რჩევა';

  @override
  String get galeriyiAc => 'გალერეის გახსნა';

  @override
  String get versiyon => 'ვერსია';

  @override
  String get bugunKatildin => 'დღეს შემოუერთდა';

  @override
  String get bugunKatildi => 'დღეს შემოუერთდა';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'ჯერ არ ხართ გამოწერილი არცერთ ავტორზე.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'შეგიძლიათ გამოიწეროთ თქვენი საყვარელი ავტორები მათ მხარდასაჭერად.';

  @override
  String get toplamAbonelik => 'სულ გამოწერები';

  @override
  String get sizeOzelAvantajlar => 'თქვენი ექსკლუზიური უპირატესობები:';

  @override
  String get bolumOkundu => 'თავი წაკითხულია';

  @override
  String get kararSorusu => 'გადაწყვეტილების კითხვა';

  @override
  String get kararSorusuOrnek => 'მაგ: უნდა გააღოს თუ არა სარამ კარი?';

  @override
  String get henuzAbonenizBulunmuyor => 'ჯერ არ გყავთ გამომწერები.';

  @override
  String get satinAlAction => 'ყიდვა';

  @override
  String get tumunuSatinAl => 'ყველა თავის ყიდვა';

  @override
  String get tumBolumleriTekSeferdeAc => 'ყველა თავის ერთდროულად განბლოკვა';

  @override
  String get tumBolumlerAcildi => 'ყველა თავი განბლოკილია! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'ფასები წარმატებით განახლდა! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'დააყენეთ თავების და ჯგუფური განბლოკვის ფასები';

  @override
  String get yetersizBakiyeHata => 'არასაკმარისი ბალანსი ან მოხდა შეცდომა.';

  @override
  String get readAction => 'წაკითხვა';

  @override
  String get inceleAction => 'ნახვა';

  @override
  String get yeniListeOlustur => 'ახალი სიის შექმნა';

  @override
  String get koleksiyonOlusturuldu => 'კოლექცია შეიქმნა!';

  @override
  String get listeyiSil => 'სიის წაშლა';

  @override
  String get listeSilindi => 'სია წაშლილია.';

  @override
  String get inLibrary => 'ბიბლიოთეკაში';

  @override
  String get addToLibrary => 'ბიბლიოთეკაში დამატება';

  @override
  String get harikaExclamation => 'შესანიშნავია!';

  @override
  String get abonelereSunulanAvantajlar => 'უპირატესობები გამომწერებისთვის:';

  @override
  String get toplamAbone => 'სულ გამომწერები';

  @override
  String get communityNewsHeadline => 'საზოგადოების მაჯისცემა';

  @override
  String get communityLiveBadge => 'პირდაპირი';

  @override
  String communityUserJoined(String name) {
    return '$name შემოუერთდა Codex-ს! კეთილი იყოს თქვენი მობრძანება! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name-მა გამოაქვეყნა თავისი პირველი წიგნი: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name-მა გააზიარა ახალი ისტორია: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» ახლა ტრენდებშია! 🔥';
  }

  @override
  String get communityJustNow => 'ახლახან';

  @override
  String get communityViewAction => 'ნახვა';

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
  String get exploreSubtitle => 'აღმოაჩინეთ ისტორიები, სამყაროები და ავტორები';

  @override
  String get popularGenres => 'პოპულარული ჟანრები';

  @override
  String get genresCountSuffix => 'ჟანრები';

  @override
  String get curatedBadge => 'რჩეული';

  @override
  String get topTenBadge => 'ტოპ 10';

  @override
  String get trendingRankBadge => 'ტრენდული';

  @override
  String get storyCountUnit => 'ნამუშევარი';

  @override
  String get codexOriginalBadge => 'CODEX ორიგინალი';

  @override
  String get newReleases => 'ახალი გამოშვებები';

  @override
  String get popularAuthors => 'პოპულარული ავტორები';

  @override
  String get anonymousUser => 'ანონიმი';

  @override
  String get newBadge => 'ახალი';

  @override
  String get chapterDecisionPoll => 'თავის ბოლოს გადაწყვეტილების გამოკითხვა';

  @override
  String get pollClosed => 'დასრულდა';

  @override
  String pollSubtitleDesc(int count) {
    return 'ავტორს შეუძლია შემდეგი თავი უმრავლესობის არჩევანზე დააფუძნოს • $count ხმა';
  }

  @override
  String pollVoteCount(int count) {
    return '$count ხმა';
  }

  @override
  String get endOfChapterPollTitle =>
      'თავის ბოლოს გადაწყვეტილების / პროგნოზის გამოკითხვა';

  @override
  String get addEndOfChapterPoll => 'თავის ბოლოს გამოკითხვის დამატება';

  @override
  String get endOfChapterPollDesc =>
      'მკითხველს შეუძლია თავის ბოლოს სიუჟეტის არჩევანს ხმა მისცეს.';

  @override
  String get updateChapterAndPollDesc =>
      'ცვლილებებისა და გამოკითხვის პარამეტრების განახლება.';

  @override
  String get pollBadge => 'გამოკითხვა';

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
