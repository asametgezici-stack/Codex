// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Find new stories by swiping';

  @override
  String get publish => 'Publish';

  @override
  String get selectStoryOptional => '1. Select Story (Optional)';

  @override
  String get noStoryNeeded => 'You don\'t have to link your post to a story.';

  @override
  String get independentPost => 'Independent Post';

  @override
  String get selectColor => 'Select Color';

  @override
  String get sendMessage => 'Send as Message';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nI discovered this great Cody on the Codex app! ✨\nDownload now: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Create Cody';

  @override
  String get livePreview => 'LIVE PREVIEW';

  @override
  String get quoteHint => 'Write a striking quote here...';

  @override
  String get gradientPresets => 'Gradient Presets';

  @override
  String get codySuccess => 'Cody added successfully! 🎉';

  @override
  String get codyEmpty => 'No Codys yet.';

  @override
  String get saved => 'Saved';

  @override
  String get savedTeasersSubtitle => 'Your saved posts';

  @override
  String get noSavedTeasers => 'You haven\'t saved any posts yet.';

  @override
  String get readingList => 'READING LIST';

  @override
  String get premiumMembership => 'Premium Membership';

  @override
  String get premiumBenefit => 'Unlimited reading & writing';

  @override
  String get readingHistory => 'Reading History';

  @override
  String get coinStore => 'Coin Store';

  @override
  String get dayMode => 'Day Mode';

  @override
  String get nightMode => 'Night Mode';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get shareApp => 'Share App';

  @override
  String get viewProfile => 'View Profile';

  @override
  String get shareAppText =>
      'Codex - Story Reading & Writing Platform\n\nDiscover thousands of stories, write your own!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Discover';

  @override
  String get noDiscoverContent => 'No content to discover yet.';

  @override
  String sharedTeaser(String title) {
    return 'Shared a Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Sent to $name';
  }

  @override
  String get sendToFriend => 'Send to Friend';

  @override
  String get searchFriend => 'Search for friends...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String error(String errorMessage) {
    return 'Error: $errorMessage';
  }

  @override
  String get loading => 'Loading...';

  @override
  String get trendingStories => 'Trending Stories 🔥';

  @override
  String get bestOfWeek => 'Best of the Week';

  @override
  String get bestOfWeekDesc => 'Most read this week';

  @override
  String get hiddenGems => 'Hidden Gems';

  @override
  String get hiddenGemsDesc => 'Waiting to be discovered';

  @override
  String get shortAndSweet => 'Short & Sweet';

  @override
  String get shortAndSweetDesc => 'Stories you can finish in one sitting';

  @override
  String get featuredCollections => 'Featured Collections';

  @override
  String get freshAuthors => 'FRESH AUTHORS 🌟';

  @override
  String get waitingToBeDiscovered => 'WAITING TO BE DISCOVERED 💎';

  @override
  String get whatsYourMood => 'What\'s your mood?';

  @override
  String get moodSad => 'Sad';

  @override
  String get moodExciting => 'Exciting';

  @override
  String get moodRomantic => 'Romantic';

  @override
  String get moodScary => 'Scary';

  @override
  String get moodRelaxing => 'Relaxing';

  @override
  String get moodMysterious => 'Mysterious';

  @override
  String get moodFunny => 'Funny';

  @override
  String get processing => 'Processing...';

  @override
  String get save => 'Save';

  @override
  String get update => 'Update';

  @override
  String get add => 'Add';

  @override
  String get close => 'Close';

  @override
  String get send => 'Send';

  @override
  String get share => 'Share';

  @override
  String get message => 'Message';

  @override
  String get linkCopied => 'Link copied to clipboard';

  @override
  String get edit => 'Edit';

  @override
  String get remove => 'Remove';

  @override
  String get unknown => 'Unknown';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Reject';

  @override
  String get pay => 'Pay';

  @override
  String get price => 'Price';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get all => 'All';

  @override
  String loginFailed(String error) {
    return 'Login failed: $error';
  }

  @override
  String generalError(String message) {
    return 'General Error: $message';
  }

  @override
  String get googleUser => 'Google User';

  @override
  String get defaultBioReader => 'Hello, I\'m a new reader!';

  @override
  String get defaultBioWriter => 'Hello, I\'m a new writer!';

  @override
  String get fillAllFields => 'Please fill in all fields.';

  @override
  String get ageRestrictionError =>
      'You must be at least 13 years old to use this app.';

  @override
  String get unknownError => 'An error occurred, please try again.';

  @override
  String get login => 'Login';

  @override
  String get signup => 'Sign Up';

  @override
  String get email => 'Email';

  @override
  String get invalidEmail => 'You entered an invalid email address.';

  @override
  String get username => 'Username';

  @override
  String get usernameHint => 'Ex: bookworm';

  @override
  String get usernameLengthError => 'At least 4 characters.';

  @override
  String get usernameSpaceError => 'Cannot contain spaces.';

  @override
  String get password => 'Password';

  @override
  String get passwordLengthError => 'At least 6 characters.';

  @override
  String get gender => 'Gender';

  @override
  String get female => 'Female';

  @override
  String get male => 'Male';

  @override
  String get preferNotToSay => 'Prefer not to say';

  @override
  String get birthDate => 'Birth Date';

  @override
  String get select => 'Select';

  @override
  String get or => 'or';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Don\'t have an account? Sign Up';

  @override
  String get haveAccountLogin => 'Already have an account? Login';

  @override
  String get oneLastStep => 'One last step! 🎉';

  @override
  String get completeInfoToContinue => 'Complete your info to continue.';

  @override
  String get chooseUsername => 'Choose Username';

  @override
  String get completeRegistration => 'Complete Registration';

  @override
  String get loginNeededTitle => 'Login Required';

  @override
  String get loginNeededSubtitle =>
      'You need to log in to perform this action.';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get signInWithApple => 'Sign in with Apple';

  @override
  String get otherLoginOptions => 'Other Login Options';

  @override
  String get writerPortal => 'WRITER PORTAL';

  @override
  String get continuingStories => 'ONGOING';

  @override
  String get completedStories => 'COMPLETED';

  @override
  String get saving => 'SAVING...';

  @override
  String get storyPublished => 'STORY PUBLISHED!';

  @override
  String get draftCreated => 'DRAFT CREATED!';

  @override
  String get writeNewStory => 'WRITE NEW STORY';

  @override
  String get noCompletedStories => 'You don\'t have any completed stories yet.';

  @override
  String get noStoriesYet => 'You don\'t have any stories yet.';

  @override
  String get untitled => 'UNTITLED';

  @override
  String get draft => 'DRAFT';

  @override
  String get createNewStory => 'CREATE NEW STORY';

  @override
  String get create => 'CREATE';

  @override
  String get selectCover => 'SELECT COVER';

  @override
  String get storyTitleLabel => 'STORY TITLE';

  @override
  String get categoriesLabel => 'CATEGORIES (SELECT ONLY 1)';

  @override
  String get selectCategory => 'SELECT CATEGORY';

  @override
  String get selectCategorySingle => 'SELECT CATEGORY (ONLY 1)';

  @override
  String get heroes => 'HEROES';

  @override
  String get addCharacterName => 'ADD CHARACTER NAME';

  @override
  String get targetAudience => 'TARGET AUDIENCE';

  @override
  String get adultLabel => 'ADULT (18+)';

  @override
  String get descriptionIntro => 'DESCRIPTION / INTRO';

  @override
  String get writeIntroWithAI => 'Write Intro with AI';

  @override
  String get summaryHint => 'Write an intro or summary that hooks readers...';

  @override
  String get addTagHint => 'Add Tag (Press Enter)';

  @override
  String get copyrights => 'COPYRIGHTS';

  @override
  String get copyrightType => 'COPYRIGHT TYPE';

  @override
  String get allRightsReserved => 'All Rights Reserved';

  @override
  String get allRightsReservedDesc =>
      'The author owns all rights to this work. No part of it may be reproduced without permission.';

  @override
  String get publicDomain => 'Public Domain';

  @override
  String get publicDomainDesc =>
      'This work is free of copyright restrictions. Anyone can use, modify, and distribute it.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Attribution)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Others can share and adapt this work as long as they give appropriate credit to the author.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (Non-Commercial)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Others can share and adapt this work for non-commercial purposes only, with credit.';

  @override
  String get copyrightAccept =>
      'I have read the copyright rules and I agree that my story is original.';

  @override
  String get aiRequirementWarning =>
      'Please enter Title, Category and at least one Character for AI.';

  @override
  String get aiGenerating => 'AI is writing the story intro... 🤖';

  @override
  String get introCreated => 'Intro created! ✨';

  @override
  String get aiNoResponse => 'AI could not respond.';

  @override
  String get draftManagement => 'DRAFT MANAGEMENT';

  @override
  String get published => 'PUBLISHED';

  @override
  String get completed => 'COMPLETED';

  @override
  String get storyCompletedMsg =>
      'Story will be marked as COMPLETED.\nThis shows the story is finished and no new chapters will come.\n\nThe story will move to \'Completed\' tab.';

  @override
  String get storyContinuingMsg =>
      'Story will be marked as ONGOING and moved to \'Ongoing\' tab.';

  @override
  String get completeStoryQuestion => 'Complete Story?';

  @override
  String get continueStoryQuestion => 'Continue Story?';

  @override
  String get storyCompletedSuccess => 'Story completed! 🎉';

  @override
  String get storyReactivated => 'Story reactivated.';

  @override
  String get editStoryDetails => 'Edit Story Details';

  @override
  String get isStoryPaidQuestion => 'Will this story be paid?';

  @override
  String get publishing => 'Publishing...';

  @override
  String get storyPublishedSuccess => 'Story Published!';

  @override
  String get chapterUpdated => 'Chapter updated!';

  @override
  String get chapterAdded => 'Chapter Added';

  @override
  String get wordCountBonus => '🌟 1000+ words! Points earned.';

  @override
  String get chapterDeleted => 'Chapter deleted.';

  @override
  String get deleteStoryQuestion => 'DELETE STORY?';

  @override
  String get deleteStoryWarning =>
      'This action cannot be undone.\n\n- Story will be deleted from database.\n- All chapters will be deleted.\n- It will be removed from readers\' libraries.\n\nAre you sure?';

  @override
  String get yesDelete => 'Yes, Delete';

  @override
  String get generalStats => 'GENERAL STATS';

  @override
  String get totalWords => 'TOTAL WORDS';

  @override
  String get totalComments => 'TOTAL COMMENTS';

  @override
  String get totalLikes => 'TOTAL LIKES';

  @override
  String get readDuration => 'READ DURATION';

  @override
  String get chapterInteractionAnalysis => 'CHAPTER INTERACTION ANALYSIS';

  @override
  String get mostRatedChapter => 'MOST RATED CHAPTER';

  @override
  String get mostCommentedChapter => 'MOST COMMENTED CHAPTER';

  @override
  String get scopeAnalysis => 'SCOPE ANALYSIS';

  @override
  String get longestChapter => 'LONGEST CHAPTER';

  @override
  String get shortestChapter => 'SHORTEST CHAPTER';

  @override
  String get noData => 'No Data';

  @override
  String get noChaptersAdded => 'NO CHAPTERS ADDED YET.';

  @override
  String get scheduled => 'SCHEDULED';

  @override
  String get publishToAddChapters => 'PUBLISH STORY FIRST TO ADD CHAPTERS.';

  @override
  String get writeNewChapter => 'WRITE NEW CHAPTER';

  @override
  String get untitledChapter => 'Untitled Chapter';

  @override
  String get editorLoadError => 'Editor load error';

  @override
  String get chapterUpper => 'CHAPTER';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Continue Story';

  @override
  String get aiContinueDesc => 'Analyzes previous chapters and continues.';

  @override
  String get createDraftScene => 'Create Draft / Scene';

  @override
  String get aiDraftDesc => 'Give topic and characters, generate scene.';

  @override
  String get fixGrammar => 'Fix Grammar & Flow';

  @override
  String get aiFixDesc => 'Edits the current text.';

  @override
  String get sceneCreator => 'Scene Creator';

  @override
  String get sceneTopic => 'Scene Topic / Event';

  @override
  String get sceneTopicHint => 'Ex: Ahmed finds an old chest...';

  @override
  String get sceneCharacters => 'Characters in Scene';

  @override
  String get sceneCharactersHint => 'Ex: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Reading past chapters and continuing... 📖';

  @override
  String get storyContinued => 'Story continued! ✨';

  @override
  String get turkish => 'Turkish';

  @override
  String get english => 'English';

  @override
  String get russian => 'Russian';

  @override
  String get german => 'German';

  @override
  String get french => 'French';

  @override
  String get spanish => 'Spanish';

  @override
  String get italian => 'Italian';

  @override
  String get aiThinking => 'AI is thinking... 🤖';

  @override
  String get added => 'Added';

  @override
  String get aiResults => 'AI Results';

  @override
  String get publishingOptions => 'Publishing Options';

  @override
  String get publishNow => 'Publish Now';

  @override
  String get publishNowDesc => 'Chapter becomes visible immediately.';

  @override
  String get schedulePublish => 'Schedule Publish';

  @override
  String get schedulePublishDesc => 'Scroll to select date and time.';

  @override
  String get selectDate => 'Select Date';

  @override
  String get deleteChapter => 'Delete Chapter';

  @override
  String get deleteChapterConfirm =>
      'Are you sure you want to delete this chapter?';

  @override
  String get draftSaved => 'Draft saved.';

  @override
  String get editChapter => 'Edit Chapter';

  @override
  String get newChapter => 'New Chapter';

  @override
  String get chapterTitleLabel => 'Chapter Title';

  @override
  String wordCount(int count) {
    return '$count Words';
  }

  @override
  String get attention => 'ATTENTION!';

  @override
  String get seederWarning =>
      'This will add 50 users and hundreds of stories to the database. Continue?';

  @override
  String get seederSuccess => 'Test data created successfully!';

  @override
  String get fixingData => 'Fixing data... Please wait.';

  @override
  String get dataFixed => 'Data fixed successfully! You can search now.';

  @override
  String get logoUpdated => 'LOGO UPDATED!';

  @override
  String get logoReset => 'RESET TO DEFAULT LOGO.';

  @override
  String get paymentSuccess => 'PAYMENT SUCCESSFUL.';

  @override
  String get requestRejected => 'REQUEST REJECTED';

  @override
  String get userVerified => 'USER VERIFIED! BLUE TICK GIVEN.';

  @override
  String get featuredLimitError => 'YOU CAN ONLY ADD 5 BOOKS TO SHOWCASE.';

  @override
  String get addedToFeatured => 'BOOK ADDED TO SHOWCASE!';

  @override
  String get removedFromFeatured => 'BOOK REMOVED FROM SHOWCASE!';

  @override
  String get addNewPackage => 'ADD NEW PACKAGE';

  @override
  String get editPackage => 'EDIT PACKAGE';

  @override
  String get coinAmountHint => 'COIN AMOUNT (EX: 100)';

  @override
  String get priceHint => 'PRICE (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'Delete Confirmation';

  @override
  String get packageDeleteWarning => 'THIS PACKAGE WILL BE REMOVED FROM STORE.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'DASHBOARD';

  @override
  String get sales => 'SALES';

  @override
  String get payments => 'PAYMENTS';

  @override
  String get approvals => 'APPROVALS';

  @override
  String get store => 'STORE';

  @override
  String get showcase => 'SHOWCASE';

  @override
  String get settings => 'SETTINGS';

  @override
  String get generalStatus => 'GENERAL STATUS';

  @override
  String get totalRevenue => 'TOTAL REVENUE';

  @override
  String get totalExpense => 'TOTAL EXPENSE';

  @override
  String get netProfit => 'NET PROFIT';

  @override
  String get totalSales => 'TOTAL SALES';

  @override
  String get paidRequests => 'PAID REQUESTS';

  @override
  String get databaseTools => 'DATABASE TOOLS';

  @override
  String get createTestData => 'CREATE TEST DATA (50 USERS)';

  @override
  String get fixData => 'FIX EXISTING DATA (Add Keywords)';

  @override
  String get searchNameOrEmail => 'SEARCH NAME OR EMAIL';

  @override
  String get noRecordFound => 'NO RECORD FOUND.';

  @override
  String get noRequests => 'NO APPEALS.';

  @override
  String get noPendingRequests => 'NO PENDING APPEALS.';

  @override
  String get noEmail => 'NO EMAIL';

  @override
  String get noPackagesAdd => 'NO PACKAGES. ADD (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'SEARCH BOOK TITLE...';

  @override
  String get bookNotFound => 'BOOK NOT FOUND.';

  @override
  String showcaseNumber(int number) {
    return 'Showcase Number: $number';
  }

  @override
  String get addToShowcase => 'ADD TO SHOWCASE';

  @override
  String get full5of5 => 'FULL (5/5)';

  @override
  String get appearanceLogo => 'APPEARANCE & LOGO';

  @override
  String get currentLogo => 'CURRENT LOGO';

  @override
  String get uploadLogo => 'UPLOAD LOGO';

  @override
  String get resetToDefault => 'RESET TO DEFAULT';

  @override
  String logoSize(int size) {
    return 'LOGO SIZE: ${size}px';
  }

  @override
  String get themeColors => 'THEME COLORS';

  @override
  String get primaryColor => 'Primary Color';

  @override
  String get backgroundColor => 'BACKGROUND COLOR';

  @override
  String get pickColor => 'Pick Color';

  @override
  String get editorsChoice => 'EDITOR\'S CHOICE';

  @override
  String get readNow => 'READ NOW';

  @override
  String get storiesOfTheDay => 'STORIES OF THE DAY 📅';

  @override
  String get completedStoriesSection => 'COMPLETED STORIES ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'IMMERSIVE STORIES 😲';

  @override
  String get codexOriginals => 'CODEX ORIGINALS';

  @override
  String get popularTrend => 'POPULAR & TRENDING';

  @override
  String get browseCategories => 'BROWSE CATEGORIES';

  @override
  String get homeTab => 'Home';

  @override
  String get exploreTab => 'EXPLORE';

  @override
  String get writeTab => 'Write';

  @override
  String get libraryTab => 'LIBRARY';

  @override
  String get profileTab => 'PROFILE';

  @override
  String get codexAiEnabled => 'CODEX AI ENABLED';

  @override
  String get aiRequirementTitle => '💡 System Requirements';

  @override
  String get aiRequirementBody =>
      'Codex AI is a high-performance intelligence that allows real-time interaction with story characters. For the best experience, we recommend following specs:';

  @override
  String get aiWarningRisk =>
      '⚠️ Warning: Devices below requirements may experience lag or unexpected crashes.';

  @override
  String get aiMinRam => '• Minimum 4GB RAM (6GB+ recommended)';

  @override
  String get aiGpuRequired => '• GPU with OpenCL support';

  @override
  String get startAiChat => 'Start AI Chat';

  @override
  String get writersOfWeek => 'WRITERS OF THE WEEK';

  @override
  String get mostActive => 'MOST ACTIVE';

  @override
  String get continueReading => 'CONTINUE READING';

  @override
  String get whereYouLeftOff => 'Where You Left Off';

  @override
  String get noStories => 'No stories yet.';

  @override
  String get writersFlow => 'Writers\' Flow';

  @override
  String get storyDownloading => 'Story Downloading...';

  @override
  String get downloadComplete => 'Download Complete!';

  @override
  String get deleteConfirmationTitle => 'Delete?';

  @override
  String get deleteConfirmationBody =>
      'This story will be deleted from your device.';

  @override
  String get downloadsDeleted => 'Downloads Deleted.';

  @override
  String get addedToLibrary => 'Added to Library!';

  @override
  String get removedFromLibrary => 'Removed from Library.';

  @override
  String get offlineWarning => 'No internet and story not downloaded.';

  @override
  String get offlineSelectChapter => 'Offline Mode: Please select a chapter.';

  @override
  String get noChapters => 'No chapters yet.';

  @override
  String get chapter => 'Chapter';

  @override
  String get chapters => 'Chapters';

  @override
  String get chapterNotDownloaded => 'This chapter is not downloaded!';

  @override
  String get lockedChapter => 'Locked Chapter';

  @override
  String get lockedContentWarning =>
      'This is a Codex Original content. You must unlock to read.';

  @override
  String get unlock => 'Unlock';

  @override
  String get unlockCost => 'Cost: 5 Coins';

  @override
  String get chapterUnlockedEnjoy => 'Chapter Unlocked! Enjoy.';

  @override
  String get insufficientCoins => 'Insufficient Coins';

  @override
  String get insufficientCoinsBody =>
      'You don\'t have enough balance. Go to store?';

  @override
  String get goToStore => 'Go to Store';

  @override
  String get tipSent => 'Tip Sent!';

  @override
  String get supportAuthor => 'Support Author';

  @override
  String get supportAuthorBody =>
      'If you liked this story, you can send Coins to support the author.';

  @override
  String get likes => 'Likes';

  @override
  String get comments => 'Comments';

  @override
  String get views => 'views';

  @override
  String get readingTime => 'min read';

  @override
  String get offlineMode => 'Offline Mode';

  @override
  String get storyDownloadedOfflineMsg =>
      'This story is downloaded. You can start reading.';

  @override
  String get deleteOfflineData => 'Delete Story (Offline Data)';

  @override
  String get noInternetOrStoryNotFound => 'No internet or story not found.';

  @override
  String get author => 'Author';

  @override
  String get noSummary => 'No summary.';

  @override
  String get summary => 'Summary';

  @override
  String get characters => 'Heroes';

  @override
  String get adultWarning => 'ADULT (18+)';

  @override
  String get general => 'General';

  @override
  String get copyrightUnknown => 'Copyright Unknown';

  @override
  String get startReading => 'Start Reading';

  @override
  String get youMayAlsoLike => 'You May Also Like';

  @override
  String get cost5Coins => 'Cost: 5 Coins';

  @override
  String get chapterUnlockedMsg => 'Chapter Unlocked! Enjoy.';

  @override
  String get tipSentMsg => 'Tip Sent!';

  @override
  String get downloadCompleteMsg => 'Download Complete!';

  @override
  String get insufficientBalance => 'INSUFFICIENT BALANCE';

  @override
  String get tipSentSuccess => 'TIP SENT! 🎉';

  @override
  String get chapterLockedTitle => 'Chapter Locked';

  @override
  String get chapterLockedDesc =>
      'You must unlock this Codex Original chapter to read.';

  @override
  String get unlockWith5Coins => 'Unlock with 5 Coins';

  @override
  String get addInlineComment => 'Add Inline Comment';

  @override
  String get commentedText => 'Commented Text:';

  @override
  String get yourComment => 'Your Comment:';

  @override
  String get writeYourOpinion => 'Write your opinion...';

  @override
  String get saveComment => 'Save Comment';

  @override
  String get inlineCommentSaved => 'Inline comment saved!';

  @override
  String get chapterComments => 'Chapter Comments';

  @override
  String get inlineComments => 'Inline Comments';

  @override
  String get beFirstToComment => 'Be the first to comment!';

  @override
  String get noInlineComments =>
      'No inline comments yet. Select text to add one!';

  @override
  String get writeChapterComment => 'Write your comment...';

  @override
  String get commentSent => 'Comment sent!';

  @override
  String get appearanceSettings => 'Appearance Settings';

  @override
  String get theme => 'Theme';

  @override
  String get dayTheme => 'Day';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Night';

  @override
  String get fontSize => 'Font Size';

  @override
  String get fontType => 'Font Type';

  @override
  String get defaultFont => 'Default';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'SUPPORT WRITER 🎁';

  @override
  String get supportWriterDesc => 'Send coins to thank the author.';

  @override
  String get editProfile => 'EDIT PROFILE';

  @override
  String get setProfilePic => 'Set Profile Picture';

  @override
  String get setCoverPic => 'Set Cover Picture';

  @override
  String get usernameError =>
      'Username must be at least 4 characters and no spaces.';

  @override
  String get basicInfo => 'BASIC INFO';

  @override
  String get displayName => 'DISPLAY NAME';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETAILS';

  @override
  String get location => 'LOCATION';

  @override
  String get birthDateLabel => 'BIRTH DATE (DD-MM-YYYY)';

  @override
  String get writingStyle => 'Writing Style';

  @override
  String get website => 'WEBSITE';

  @override
  String get favGenre => 'Favorite Genre';

  @override
  String get updateFullStory => 'Update Full Story';

  @override
  String get updated => 'Updated!';

  @override
  String get writerWallet => 'Writer Wallet 💰';

  @override
  String get pleaseLogin => 'Please login.';

  @override
  String get walletNotFound => 'Wallet data not found.';

  @override
  String get activateWallet => 'Activate Wallet';

  @override
  String get totalEarnings => 'Total Earnings';

  @override
  String get earned => 'Earned';

  @override
  String get commission => 'Commission';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Withdraw Money';

  @override
  String get lastTransactions => 'Last Transactions';

  @override
  String get noTransactions => 'No transactions yet.';

  @override
  String get boughtChapter => 'bought a chapter';

  @override
  String get withdrawalRequest => 'Withdrawal Request';

  @override
  String withdrawableAmount(double amount) {
    return 'Withdrawable: $amount ₺';
  }

  @override
  String get fullName => 'Full Name';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Amount (TL)';

  @override
  String get submitRequest => 'Submit Request';

  @override
  String get requestReceived => 'Withdrawal request received!';

  @override
  String get newFollower => 'New Follower 🎉';

  @override
  String get startedFollowingYou => 'started following you!';

  @override
  String get unfollow => 'UNFOLLOW';

  @override
  String get follow => 'Follow';

  @override
  String get weeklyRank => 'WEEKLY RANK';

  @override
  String youAreRanked(int rank) {
    return 'YOU ARE RANKED #$rank';
  }

  @override
  String get readingStats => 'READING STATS';

  @override
  String get words => 'WORDS';

  @override
  String get books => 'BOOKS';

  @override
  String get points => 'POINTS';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'BADGE COLLECTION';

  @override
  String get favGenres => 'FAVORITE GENRES';

  @override
  String get viewTable => 'VIEW TABLE';

  @override
  String get stories => 'STORIES';

  @override
  String get boards => 'BOARDS';

  @override
  String get achievements => 'ACHIEVEMENTS';

  @override
  String get about => 'ABOUT';

  @override
  String get addNewPhoto => 'ADD NEW PHOTO';

  @override
  String get uploading => 'Uploading...';

  @override
  String get boardEmpty => 'BOARD EMPTY';

  @override
  String get sharePhoto => 'SHARE PHOTO';

  @override
  String get writeDescription => 'Write description...';

  @override
  String get fastUploadStarted => 'Fast upload started...';

  @override
  String get success => 'SUCCESS!';

  @override
  String get deletePhotoWarning =>
      'This photo will be permanently deleted from your board.';

  @override
  String get photoDeleted => 'Photo deleted.';

  @override
  String get wordHunter => 'WORD HUNTER';

  @override
  String get chapterBeast => 'CHAPTER BEAST';

  @override
  String get masterWriter => 'MASTER WRITER';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'COMMENTATOR';

  @override
  String get critic => 'CRITIC';

  @override
  String get phenomenon => 'PHENOMENON';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'STREAK CATCHER';

  @override
  String get librarian => 'LIBRARIAN';

  @override
  String noStoriesInCat(String category) {
    return 'No stories in \'$category\'.';
  }

  @override
  String get messages => 'Messages';

  @override
  String get noMessagesYet => 'No messages yet.';

  @override
  String get searchUser => 'Search user...';

  @override
  String get userNotFound => 'User not found';

  @override
  String get noChatHistory => 'No history. Say hello! 👋';

  @override
  String get photoMessage => '📷 Photo';

  @override
  String get writeMessage => 'Write message...';

  @override
  String get rooms => 'Rooms';

  @override
  String get pinnedMessages => 'Pinned Messages';

  @override
  String slowModeHint(int count) {
    return 'Slow mode active (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Message in $roomName...';
  }

  @override
  String get searchMessagesHint => 'Search in messages...';

  @override
  String get channelType => 'Channel Type';

  @override
  String get generalChannel => 'General (Everyone can post)';

  @override
  String get announcementChannel => 'Announcement Channel';

  @override
  String get onlyAdminsCanPost => 'Only admins can post.';

  @override
  String get channelName => 'Channel Name';

  @override
  String get readingBuddy => 'Reading Buddy';

  @override
  String get matchModeClosed => 'Match Mode Closed';

  @override
  String get matchModeDesc =>
      'Enable match system to meet people reading same books as you.\n\nYour photos and interests will act as your card.';

  @override
  String get startMatching => 'Start Matching';

  @override
  String get whoAreYouLookingFor => 'Who are you looking for?';

  @override
  String get everyone => 'Everyone';

  @override
  String get matchFound => '🔥 MATCH FOUND!';

  @override
  String matchedWith(String name) {
    return 'You matched with $name!';
  }

  @override
  String get startChattingDesc => 'You can start chatting in Messages screen.';

  @override
  String get keepSwiping => 'Keep Swiping';

  @override
  String get writeMessageBtn => 'Write Message';

  @override
  String get noOneLeft => 'No matches left for now.';

  @override
  String noOneInCat(String category) {
    return 'No one found in $category.';
  }

  @override
  String get resetHistoryRetry => 'Reset History & Retry';

  @override
  String get sameBookReason => 'Reading Same Book 📖';

  @override
  String get commonInterestsReason => 'Common Interests 🎭';

  @override
  String get discoverNewReason => 'Discover Someone New 👋';

  @override
  String get myLibrary => 'MY LIBRARY';

  @override
  String get downloads => 'DOWNLOADS';

  @override
  String get libraryEmpty => 'Library is empty.\nAdd stories from Explore!';

  @override
  String get downloadsEmpty =>
      'No downloads.\nYou can download from story details.';

  @override
  String get deletingAllNotifications => 'Deleting all notifications...';

  @override
  String get noNotificationsToDelete => 'No notifications to delete.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count notifications deleted.';
  }

  @override
  String deleteError(String error) {
    return 'Error deleting: $error';
  }

  @override
  String get notifications => 'Notifications';

  @override
  String get deleteAllConfirm => 'Delete All';

  @override
  String get deleteAllWarning =>
      'All notifications will be deleted. Are you sure?';

  @override
  String get profileInfoMissing =>
      'Profile info missing. Notification registration error.';

  @override
  String get noNotifications => 'No notifications yet.';

  @override
  String get newChapterPrefix => 'New Chapter: ';

  @override
  String get newInlineCommentTitle => 'New Inline Comment 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name commented on your selection.';
  }

  @override
  String get deleteAccountWarning =>
      'If you login within 30 days, you can restore your account.\nAfter 30 days, all data will be PERMANENTLY DELETED.';

  @override
  String get continueBtn => 'CONTINUE';

  @override
  String get securityCheck => 'SECURITY CHECK';

  @override
  String get enterPasswordConfirm => 'Please enter password to confirm.';

  @override
  String get verificationRequest => 'VERIFICATION REQUEST';

  @override
  String get verificationRequestDesc =>
      'Do you confirm your account is original and notable?\n\nA request will be created in Admin Panel.';

  @override
  String get submitApplication => 'SUBMIT APPLICATION';

  @override
  String get applicationSent => 'Application sent successfully!';

  @override
  String get verifiedAccount => 'VERIFIED ACCOUNT';

  @override
  String get applicationUnderReview => 'APPLICATION UNDER REVIEW';

  @override
  String get requestVerification => 'REQUEST VERIFICATION';

  @override
  String get account => 'ACCOUNT';

  @override
  String get logout => 'LOGOUT';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Web Payment Not Supported';

  @override
  String get useMobileForCoins =>
      'Please use our mobile app to buy coins or watch ads.';

  @override
  String get paymentFailed => 'Payment failed.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Success! $amount Coins loaded.';
  }

  @override
  String get freeCoin => 'Free Coin';

  @override
  String get watchAdEarnCoin => 'Watch Ad, Earn 1 Coin!';

  @override
  String get watch => 'WATCH';

  @override
  String get googlePlayPackages => 'Google Play Packages';

  @override
  String get appStorePackages => 'App Store Packages';

  @override
  String get productNotFound => 'Product not found.';

  @override
  String get storeConnectionFailed => 'Store connection failed.';

  @override
  String get leaderboard => 'Leaderboard 🏆';

  @override
  String get metricWord => 'Word';

  @override
  String get metricRating => 'Rating';

  @override
  String get metricFollower => 'Follower';

  @override
  String shareImageText(String url) {
    return 'Check this out on Codex app: $url';
  }

  @override
  String get ended => 'ENDED';

  @override
  String get continueReadingBtn => 'Continue Reading';

  @override
  String get newMatchGreeting => 'It\'s a Match! Say Hello 👋';

  @override
  String get ongoing => 'Ongoing';

  @override
  String get newStory => 'New Story';

  @override
  String get categorySelectLabel => 'Category Selection';

  @override
  String get youngAdult => 'Young Adult';

  @override
  String get newAdult => 'New Adult';

  @override
  String get adult => 'Adult';

  @override
  String get createStoryTitle => 'Create Story';

  @override
  String get createButton => 'Create';

  @override
  String get coverSelect => 'Select Cover';

  @override
  String get pickCategory => 'Pick Category';

  @override
  String get addCharacterLabel => 'Add Character';

  @override
  String get targetAudienceLabel => 'Target Audience';

  @override
  String get descriptionIntroLabel => 'Intro / Description';

  @override
  String get aiIntroButton => 'Write Intro with AI';

  @override
  String get introHint => 'Introduce your story briefly...';

  @override
  String get addTagLabel => 'Add Tag';

  @override
  String get copyrightsLabel => 'Copyrights';

  @override
  String get copyrightTypeLabel => 'Copyright Type';

  @override
  String get copyrightAcceptLabel => 'I accept copyrights and rules.';

  @override
  String get searchHint => 'Search book, topic or tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Search in $categoryName...';
  }

  @override
  String get works => 'Works';

  @override
  String get woman => 'Woman';

  @override
  String get man => 'Man';

  @override
  String get startChatting => 'Start Chatting';

  @override
  String get matchScreenTitle => 'Match Screen';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'No Matches Left';

  @override
  String noMatchesFilter(String gender) {
    return 'No matches in $gender';
  }

  @override
  String get resetHistory => 'Reset History';

  @override
  String get notSpecified => 'Not Specified';

  @override
  String get catAction => 'Action';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Dystopian';

  @override
  String get catFantasy => 'Fantasy';

  @override
  String get catTeen => 'Teen Fiction';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Mystery';

  @override
  String get catHorror => 'Horror';

  @override
  String get catWerewolf => 'Werewolf';

  @override
  String get catNonFiction => 'Non-Fiction';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'Romance';

  @override
  String get catSpiritual => 'Spiritual';

  @override
  String get catPoetry => 'Poetry';

  @override
  String get catHistorical => 'Historical Fiction';

  @override
  String get catVampire => 'Vampire';

  @override
  String get catLiterary => 'Literary Fiction';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristic';

  @override
  String get catClassics => 'Classics';

  @override
  String get catBiography => 'Biography';

  @override
  String get catPhilosophy => 'Philosophy';

  @override
  String get catNovella => 'novella';

  @override
  String get cantStopReading => 'Can\'t Stop Reading';

  @override
  String get home => 'Home';

  @override
  String get explore => 'Explore';

  @override
  String get write => 'Write';

  @override
  String get library => 'Library';

  @override
  String get profile => 'Profile';

  @override
  String get writersOfTheWeek => 'Writers of the Week';

  @override
  String get downloaded => 'Downloaded';

  @override
  String get emptyLibrary => 'Library empty. Add new stories from Explore.';

  @override
  String get emptyDownloads => 'No stories downloaded yet.';

  @override
  String get sendTip => 'Send Tip';

  @override
  String get profileTitle => 'Profile';

  @override
  String get followers => 'ακόλουθοι';

  @override
  String get following => 'Following';

  @override
  String get readingLists => 'COLLECTIONS';

  @override
  String get aboutMe => 'About Me';

  @override
  String get joined => 'Joined';

  @override
  String get logOut => 'LOGOUT';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get noWorksYet => 'No works shared yet.';

  @override
  String get noReadingLists => 'No reading lists created yet.';

  @override
  String get editProfileTitle => 'Edit Profile';

  @override
  String get changeProfilePhoto => 'Change Profile Photo';

  @override
  String get changeCoverPhoto => 'Change Cover Photo';

  @override
  String get enterUsername => 'Enter username';

  @override
  String get bioHint => 'Briefly describe yourself...';

  @override
  String get websiteHint => 'Website or social media link';

  @override
  String get locationHint => 'City, Country';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get profileUpdated => 'Profile updated successfully!';

  @override
  String get uploadingImage => 'Uploading image...';

  @override
  String get imageUploadError => 'Error uploading image.';

  @override
  String get enterValidUrl => 'Please enter a valid URL.';

  @override
  String get createdBoards => 'Created Boards';

  @override
  String get earnedBadges => 'Earned Badges';

  @override
  String get totalPoints => 'Total Points';

  @override
  String get userBio => 'User Bio';

  @override
  String get noBadgesYet => 'No badges earned yet.';

  @override
  String get supportButton => 'Support';

  @override
  String get sendGift => 'Send Gift';

  @override
  String get gift => 'Gift';

  @override
  String get supportConfirmTitle => 'Support Writer';

  @override
  String get supportConfirmMsg =>
      'Would you like to send Coins to support this story?';

  @override
  String get giftSentThanks => 'Thanks for your support! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Typing...';

  @override
  String lastSeen(String time) {
    return 'Last seen: $time';
  }

  @override
  String get typeSomething => 'Type something...';

  @override
  String get deleteChatTitle => 'Delete Chat';

  @override
  String get deleteChatConfirm =>
      'This chat will be permanently deleted. Are you sure?';

  @override
  String get blockUserTitle => 'Block User';

  @override
  String get blockUserConfirm => 'Are you sure you want to block this user?';

  @override
  String get muteNotifications => 'Mute Notifications';

  @override
  String get unmuteNotifications => 'Unmute Notifications';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get audioMessage => 'Audio Message';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'File';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get clearAll => 'Clear All';

  @override
  String get notificationSettings => 'Notification Settings';

  @override
  String newFollowerNotif(String name) {
    return '$name started following you.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name liked your story: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name commented on your story.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'New Chapter';
  }

  @override
  String get systemMessage => 'System Message';

  @override
  String get earlier => 'Earlier';

  @override
  String get newNotif => 'New';

  @override
  String get monthlyRank => 'Monthly Rank';

  @override
  String get allTimeRank => 'All Time';

  @override
  String get topWriters => 'Top Writers';

  @override
  String get topReaders => 'Top Readers';

  @override
  String get rankColumn => 'Rank';

  @override
  String get scoreColumn => 'Score';

  @override
  String get userColumn => 'User';

  @override
  String get retention => 'Retention';

  @override
  String get audience => 'Audience';

  @override
  String get avgReadingTime => 'Avg. Reading Time';

  @override
  String get readerRetention => 'Reader Retention';

  @override
  String get ageGroups => 'Age Groups';

  @override
  String get dailyReadsTitle => 'Daily Reads (Last 14 Days)';

  @override
  String get noDailyData => 'No daily data yet.';

  @override
  String get dailyDataDesc =>
      'You will see date-based graph here as reads start.';

  @override
  String get noReadingData => 'No reading data yet.';

  @override
  String get readingDataDesc => 'Graph will appear as readers read chapters.';

  @override
  String get realReadingStats => 'Real reading stats by chapter';

  @override
  String get noAudienceData => 'Not enough audience data.';

  @override
  String get audienceDataDesc => 'Data will appear as audience grows.';

  @override
  String get writerSubscription => 'Writer Subscription';

  @override
  String get subscribe => 'SUBSCRIBE';

  @override
  String get subscribed => 'Subscribed';

  @override
  String subscriptionInfo(int amount) {
    return 'Subscription: $amount Coins / Month';
  }

  @override
  String get subscribeConfirm => 'Do you want to subscribe?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Support author $name by subscribing monthly.\n\nCost: $amount Coins';
  }

  @override
  String get insufficientCoinsSub => 'Insufficient Balance. Go to store?';

  @override
  String get subscriptionSuccess => 'Subscribed Successfully!';

  @override
  String get subscriptionRevenue => 'Benefiting from revenue advantage';

  @override
  String get shareQuote => 'Share Quote';

  @override
  String get shareAsImage => 'Share as Image';

  @override
  String get shareOnInstagram => 'Share';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Quote from $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Subscriber Author Application';

  @override
  String get subscriptionActive => 'Subscription Active';

  @override
  String get subscriptionPending => 'Subscription Application Pending';

  @override
  String get subscriptionDialogTitle => 'SUBSCRIPTION APPLICATION';

  @override
  String get subscriptionRequirementMsg =>
      'To earn revenue and open subscriptions, you must meet:';

  @override
  String get subscriptionRequirement1 => 'Publish at least 1 book';

  @override
  String get subscriptionRequirement2 => '10,000 total reads';

  @override
  String get verificationRequirement3 => '1,000 Followers';

  @override
  String get verificationRequirementMsg =>
      'For Verified Badge (Blue Tick), you must meet:';

  @override
  String get verificationApply => 'Account Verification Application';

  @override
  String get verificationPending => 'Verification Application Pending';

  @override
  String get verificationActive => 'Verified Account';

  @override
  String get sendApplication => 'SUBMIT APPLICATION';

  @override
  String get cleanupFeatured => 'CLEANUP INVALID ENTRIES';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Cleaned $count invalid entries.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Subscribe to $name!';
  }

  @override
  String get subscribeBenefit =>
      'Access exclusive content and support your author.';

  @override
  String get startSubscription => 'START SUBSCRIPTION';

  @override
  String get searchPlaceholder => 'Search book or author...';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get offlineSyncError => 'Offline data sync failed.';

  @override
  String get minWithdrawLimit => 'Minimum withdraw limit';

  @override
  String get minWithdrawLimitShort => 'Min. Withdraw';

  @override
  String get insufficientLimit => 'Insufficient Limit';

  @override
  String get giftAndSales => 'Gifts & Chapter Sales';

  @override
  String get subscriptionEarnings => 'Subscription Earnings';

  @override
  String get grossEarnings => 'Gross Earnings:';

  @override
  String get deductionRate => 'Deduction Rate:';

  @override
  String get netEarnings => 'Net Earnings:';

  @override
  String get subscriptionIncome => 'Subscription Income';

  @override
  String get chapterSaleIncome => 'Chapter Sale Income';

  @override
  String get unknownReader => 'Unknown Reader';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Sponsored Ad';

  @override
  String get adDescription => 'Remove ads by getting Premium!';

  @override
  String get lookNow => 'Check Now';

  @override
  String crossedPathMsg(String roadName) {
    return 'You crossed paths at $roadName';
  }

  @override
  String get reportUser => 'Report User';

  @override
  String get reportReasonDesc => 'Please state your reason:';

  @override
  String get reason => 'Reason...';

  @override
  String get userUnblocked => 'User unblocked.';

  @override
  String get youBlockedThisUser =>
      'You blocked this user. Cannot send message.';

  @override
  String get editMessage => 'Edit';

  @override
  String get deleteMessage => 'Delete Message';

  @override
  String get replyMessage => 'Reply';

  @override
  String get messageDeleted => 'This message was deleted';

  @override
  String get messageEdited => '(edited)';

  @override
  String get you => 'You';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get termsOfUseTitle => 'Terms of Use';

  @override
  String get privacyPolicyContent =>
      'PRIVACY POLICY & DATA PROTECTION\nLast Updated: December 27, 2025\n\n1. INTRODUCTION\nCodex (\"Application\", \"We\"), is committed to protecting the privacy of our users (\"User\", \"You\"). This Privacy Policy explains in detail how your personal data is collected, processed, stored, and shared when you use our mobile application.\n\n2. DATA COLLECTED\nTo provide and improve our services, we collect the following types of data:\n\nA. Information You Provide:\n• Account Information: Email address, Username, Password (encrypted), and Profile Photo provided during registration.\n• User Content (UGC): Stories written, books, chapter content, comments, inline comments, and reading lists created.\n• Communication: Correspondence with our support team.\n\nB. Automatically Collected Information:\n• Device Information: Device model, operating system version, unique device identifiers (Device ID), IP address.\n• Usage Data: Reading duration, pages viewed, clicks, interactions, and in-app navigation history.\n• Location Data: General location data (country/city level) may be used for analytics (no precise GPS tracking).\n\n3. PURPOSE OF DATA USE\nWe use the collected data for the following purposes:\n• Service Provision: To provide core features (reading/writing stories).\n• Personalization: To recommend books suited to your interests and display relevant ads.\n• Security: To prevent fraud, block spam content, and secure account access.\n• Analytics: To measure application performance and fix bugs.\n• Legal Obligations: To respond to legal requests.\n\n4. THIRD-PARTY SERVICES & SHARING\nYour data may be shared with the following trusted third-party service providers for application operation:\n\n• Google Firebase:\n  - Authentication: For secure identity authentication.\n  - Firestore & Storage: To store your data and images in the cloud.\n  - Analytics: To anonymously analyze usage statistics.\n  - Crashlytics: To examine application crash reports.\n\n• Google AdMob:\n  - Uses device identifiers (Advertising ID) to serve personalized ads in the app.\n\n5. DATA SECURITY\nYour data is protected by industry-standard security protocols (SSL/TLS encryption) and stored on secure Firebase servers. However, no transmission over the internet can be guaranteed 100% secure.\n\n6. CHILDREN\'S PRIVACY\nOur application is not intended for children under 13. If we discover that we have knowingly collected personal data from a child under 13, we will delete it immediately.\n\n7. DATA DELETION (ACCOUNT DELETION)\nUsers can permanently delete their account and all personal data at any time using the \"Delete Account\" option in Settings. The deletion process is irreversible, and all content (stories, comments) is removed from the database or anonymized.\n\n8. CONTACT US\nIf you have questions about this policy, please contact us:\nEmail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'TERMS OF USE (EULA)\nLast Updated: December 27, 2025\n\n1. PARTIES AND ACCEPTANCE\nThese Terms of Use are a binding contract between anyone who downloads and uses the Codex application (\"User\") and Codex (\"Company\"). By using the application, you agree to these terms.\n\n2. ACCOUNT SECURITY\n• Users are personally responsible for their account security.\n• Password sharing is strictly prohibited.\n• Creating accounts on behalf of others or impersonation accounts is not allowed.\n\n3. CONTENT POLICY & USER CONDUCT (UGC)\nCodex allows users to produce content. The following actions are STRICTLY PROHIBITED and will result in permanent account termination (ban):\n\nA. Prohibited Content:\n• Hate Speech: Discrimination and insult based on race, religion, gender, sexual orientation, or ethnic origin.\n• Violence & Bullying: Threats, harassment, suicide encouragement, or texts containing extreme violence.\n• Pornography: Explicit sexual materials and any content involving child abuse.\n• Illegal Activities: Drug trafficking, weapons sales, or incitement to crime.\n\nB. Spam & Manipulation:\n• Repetitive comments, fake read counts, or system manipulation.\n\n4. INTELLECTUAL PROPERTY & COPYRIGHT\n• Author Rights: The copyright of stories and books written on Codex BELONGS 100% TO YOU. Codex claims no ownership over your work.\n• License Grant: By uploading content to the app, you grant Codex a worldwide, royalty-free license to display, publish, promote, and store this content within the app.\n• Copyright Infringement: Copying another person\'s work without permission (plagiarism) is forbidden. Infringing content will be removed, and repeat offenders\' accounts will be closed.\n\n5. SUBSCRIPTION & VIRTUAL PRODUCTS (COIN)\n• Coin System: \"Coins\" purchased in the app are virtual products and not real currency.\n• Refund Policy: Due to the nature of digital goods, Coin purchases are non-refundable.\n• Earnings Model: Authors can request payouts earned through the subscription system within the rules and thresholds set by Codex.\n\n6. DISCLAIMER\nThe application is provided \"AS IS\". Codex does not guarantee uninterrupted or error-free operation or data protection against all losses. Codex is not liable for user-shared content.\n\n7. CHANGES\nCodex reserves the right to update these terms at any time. Major changes will be notified within the application.';

  @override
  String get genreTraveler => 'Genre Traveler';

  @override
  String get marathonRunner => 'Marathon Runner';

  @override
  String get speedReader => 'Speed Reader';

  @override
  String get libraryWorm => 'Library Worm';

  @override
  String get loyalReader => 'Loyal Reader';

  @override
  String get consistencyKing => 'Consistency King';

  @override
  String get bestSeller => 'Best Seller';

  @override
  String get lordOfWords => 'Lord of Words';

  @override
  String get firstStep => 'First Step';

  @override
  String get sharer => 'Sharer';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Founder Member';

  @override
  String get level => 'Level';

  @override
  String get locked => 'LOCKED';

  @override
  String get writersOfTheDay => 'Writers of the Day';

  @override
  String get noCommentsYet => 'No comments yet.';

  @override
  String get storyWorld => 'Story World';

  @override
  String get exploreStoryWorld => 'Explore Story World';

  @override
  String get worldAndGlossary => 'World & Glossary';

  @override
  String get timeline => 'Timeline';

  @override
  String get addCharacter => 'Add Character';

  @override
  String get editCharacter => 'Edit Character';

  @override
  String get charNameLabel => 'Name';

  @override
  String get charRoleLabel => 'Role (Ex: Protagonist)';

  @override
  String get charDescLabel => 'Traits/Personality';

  @override
  String get noCharactersYet => 'No characters added yet.';

  @override
  String get unnamed => 'Unnamed';

  @override
  String get newEntry => 'New Entry';

  @override
  String get termNameLabel => 'Term Name';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get typeLocation => 'Location';

  @override
  String get typeTerm => 'Term';

  @override
  String get typeLocationLabel => 'Location';

  @override
  String get typeTermLabel => 'Term';

  @override
  String get typeItem => 'Item';

  @override
  String get typeMagic => 'Magic';

  @override
  String get noDescription => 'No description.';

  @override
  String get addEvent => 'Add Event';

  @override
  String get eventHint => 'Event Hint';

  @override
  String get addToPlaylist => 'Add to List';

  @override
  String get createPlaylist => 'Create New List';

  @override
  String get playlistNameHint => 'List Name (Ex: Best Horror Stories)';

  @override
  String get noPlaylists => 'You have no lists.';

  @override
  String get noPublicPlaylists => 'No public lists for this user.';

  @override
  String get addedToPlaylist => 'Added to list';

  @override
  String get removedFromPlaylist => 'Removed from list';

  @override
  String get deletePlaylistQuestion =>
      'Are you sure you want to delete this list?';

  @override
  String get discussionTitle => 'Discussions';

  @override
  String get discussionPlaceholder => 'Share your thoughts...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Following';

  @override
  String get repost => 'Repost';

  @override
  String get reply => 'Reply';

  @override
  String get loadMore => 'Load More';

  @override
  String characterLimit(int count) {
    return 'Remaining: $count';
  }

  @override
  String get reposted => 'Reposted';

  @override
  String get discussionDetailTitle => 'Discussion Detail';

  @override
  String get discussionDeleted => 'This discussion is deleted.';

  @override
  String get commentsTitle => 'Comments';

  @override
  String get noComments => 'No comments yet.';

  @override
  String get writeComment => 'Write comment...';

  @override
  String replyingTo(String userName) {
    return 'Replying to $userName';
  }

  @override
  String get hintReply => 'Write reply...';

  @override
  String get hintComment => 'Write comment...';

  @override
  String get selectStory => 'Select Story';

  @override
  String get searchBook => 'Search book...';

  @override
  String get noResults => 'No results.';

  @override
  String get anonymous => 'Anonymous';

  @override
  String get emptyFollowing => 'Following feed is empty.';

  @override
  String get quoteShared => 'Quote shared!';

  @override
  String get quote => 'Quote';

  @override
  String get quoteSubtitle => 'Share with comment';

  @override
  String get reportReason => 'Report reason...';

  @override
  String get writeSomething => 'Write something...';

  @override
  String get authorLabel => 'Author';

  @override
  String get readButton => 'READ';

  @override
  String shareText(String content) {
    return '$content \n\nShared on Codex app.';
  }

  @override
  String get timeJustNow => 'Just now';

  @override
  String timeMinutes(int count) {
    return '$count minutes ago';
  }

  @override
  String timeHours(int count) {
    return '$count hours ago';
  }

  @override
  String timeDays(int count) {
    return '$count days ago';
  }

  @override
  String get popularSearches => 'Popular Searches';

  @override
  String get discussionsTab => 'Discussions';

  @override
  String get booksTab => 'Books';

  @override
  String get noDiscussionFound => 'No matching discussion found.';

  @override
  String get incomeSection => 'Income';

  @override
  String get blockUser => 'Blocked Users';

  @override
  String get noBlockedUsers => 'No blocked users.';

  @override
  String get unblockSuccess => 'User unblocked.';

  @override
  String get userBlocked => 'User Blocked';

  @override
  String get reportSent => 'Report sent.';

  @override
  String get userBlockedDescription =>
      'You cannot view this profile because you blocked this user.';

  @override
  String get unblockUserCapital => 'UNBLOCK';

  @override
  String get addToList => 'Add to List';

  @override
  String get createNewList => 'Create New List';

  @override
  String get listNameHint => 'List Name (Ex: Sad Stories)';

  @override
  String get noListsYet => 'You have no lists yet.';

  @override
  String get untitledList => 'Untitled List';

  @override
  String get seeAll => 'See All';

  @override
  String get noTrendingTags => 'No trending tags yet';

  @override
  String get quickSearch => 'Quick Search';

  @override
  String get trendingTitle => 'Trending for You';

  @override
  String get confirmPassword => 'Confirm New Password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get usernameAlreadyExists =>
      'Username already taken, please try another.';

  @override
  String get googleAccountRestored => 'Old account restored successfully.';

  @override
  String get ageRequiredForGoogle => 'Please select birth date to continue.';

  @override
  String get emailAlreadyInUse => 'Email already in use.';

  @override
  String get weakPassword => 'Password too weak.';

  @override
  String get passwordWrong => 'Incorrect password';

  @override
  String get logoutConfirmation => 'Are you sure you want to logout?';

  @override
  String get pioneerBadge => 'Pioneer';

  @override
  String get pioneerBadgeDesc => 'Early member of Codex';

  @override
  String registrationRank(int rank) {
    return 'Registration Rank: $rank';
  }

  @override
  String get verifiedBadge => 'Verified';

  @override
  String get verifiedBadgeDesc => 'Verified Writer';

  @override
  String get wordHunterDesc => 'Found 10,000 words';

  @override
  String get chapterBeastDesc => 'Read 50 chapters';

  @override
  String get genreTravelerDesc => 'Read in 5 different genres';

  @override
  String get marathonRunnerDesc => 'Read for 3 hours non-stop';

  @override
  String get speedReaderDesc => 'Finished a book in one day';

  @override
  String get libraryWormDesc => 'Added 20 books to library';

  @override
  String get loyalReaderDesc => 'Logged in for 7 days in a row';

  @override
  String get consistencyKingDesc => 'Wrote every day for a month';

  @override
  String get bestSellerDesc => 'Reached 1,000 readers';

  @override
  String get lordOfWordsDesc => 'Wrote over 100,000 words';

  @override
  String get firstStepDesc => 'Published first story';

  @override
  String get sharerDesc => 'Shared 10 stories with friends';

  @override
  String get patronDesc => 'Supported an author with coins';

  @override
  String get founderDesc => 'One of the first 100 members';

  @override
  String get like => 'Like';

  @override
  String get nope => 'Nope';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Reached daily swipe limit!';

  @override
  String get hour => 'hour';

  @override
  String get minute => 'min';

  @override
  String get second => 'sec';

  @override
  String get charImageLabel => 'Character Image';

  @override
  String get editEntry => 'Edit Entry';

  @override
  String get type => 'Type';

  @override
  String get noEntriesYet => 'No entries yet.';

  @override
  String get editEvent => 'Edit Event';

  @override
  String get noEventsYet => 'No events yet.';

  @override
  String get search => 'Search';

  @override
  String get matureContentInfo =>
      'Does this story contain mature content (violence, slang, or sexuality)?';

  @override
  String get freeChaptersCount => 'Free Chapters Count';

  @override
  String get storyTitleHint => 'Give your story a title...';

  @override
  String get freeChaptersCountLabel => 'Free Chapters Count';

  @override
  String get storySummaryHint => 'Write a short summary to hook readers.';

  @override
  String get trending => 'Trending';

  @override
  String get newLabel => 'NEW';

  @override
  String get mostPopularWork => 'Most Popular Work';

  @override
  String get joinedAt => 'Joined At';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get months => 'months';

  @override
  String get paymentMethodInfo => 'Payment Method Info';

  @override
  String get paymentMethodHint => 'Select or add payment method';

  @override
  String get systemDeduction => 'System Deduction';

  @override
  String get popularFeed => 'Popular Feed';

  @override
  String get discussionSearchHint => 'Search book, topic or tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Δείτε $count απαντήσεις',
      one: 'Δείτε 1 απάντηση',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ιστορίες',
      one: '1 Ιστορία',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Check out \'$name\' list! Contains $count stories.';
  }

  @override
  String get sharePost => 'Share';

  @override
  String get noDiscussions => 'Quiet here. Break the silence!';

  @override
  String get social => 'Social';

  @override
  String get system => 'System';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get unblockUser => 'Unblock';

  @override
  String get charactersLabel => 'Characters';

  @override
  String get today => 'Today';

  @override
  String get startDiscussion => 'Start Discussion';

  @override
  String get reportPost => 'Report';

  @override
  String get legalSection => 'Legal';

  @override
  String get noTrending => 'No trending yet';

  @override
  String get amount => 'Amount';

  @override
  String get invalidFeaturedCleared => 'Invalid featured entries cleaned.';

  @override
  String get blockConfirmation => 'Are you sure you want to block this user?';

  @override
  String get recommendationsForYou => 'Recommendations for You';

  @override
  String get noRecommendations => 'No recommendations yet.';

  @override
  String get noStoriesFound => 'No stories found.';

  @override
  String get users => 'Users';

  @override
  String get searchForUsers => 'Type to search users...';

  @override
  String get noUsersFound => 'No users found.';

  @override
  String get requests => 'Requests';

  @override
  String get matches => 'Matches';

  @override
  String get noMatchesYet => 'No matches yet.';

  @override
  String get selected => 'Selected';

  @override
  String get mostLikedChapter => 'Most Liked Chapter';

  @override
  String get cantMessage => 'Cannot send message';

  @override
  String get copy => 'Copy';

  @override
  String get addSection => 'Add Section';

  @override
  String get popularTags => 'Popular Tags';

  @override
  String get writerStats => 'Writer Stats';

  @override
  String get mustLogin => 'You Must Login';

  @override
  String get readyToExploreWorld => 'Ready to explore new worlds?';

  @override
  String get viewWorld => 'View World';

  @override
  String get resume => 'Resume';

  @override
  String get finish => 'Finish';

  @override
  String get tags => 'Tags';

  @override
  String get adultContentWarning => 'Mature Content Warning (18+)';

  @override
  String get freeChapters => 'Free Chapters';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'User';

  @override
  String get photoSent => '📸 Photo sent';

  @override
  String get photoMessage2 => '📸 Photo';

  @override
  String get contentLoadError => 'Error loading content.';

  @override
  String get paymentError => 'Payment error';

  @override
  String get errorGeneric => 'Error';

  @override
  String get storyLanguage => 'Story Language';

  @override
  String get contentLanguagePref => 'Content Language Preference';

  @override
  String get contentLangDesc =>
      'Which language content would you like to see on the Explore page?';

  @override
  String get contentSection => 'CONTENT';

  @override
  String get chinese => 'Chinese';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get japanese => 'Japanese';

  @override
  String get arabic => 'Arabic';

  @override
  String get korean => 'Korean';

  @override
  String get sendFeedback => 'Send Feedback';

  @override
  String get feedbackPlaceholder => 'Write error, suggestion or complaint...';

  @override
  String get feedbackSent => 'Message sent!';

  @override
  String get noFeedback => 'No messages yet.';

  @override
  String get writeReply => 'Write your reply...';

  @override
  String get replySent => 'Reply sent!';

  @override
  String get systemAndFeedback => 'System';

  @override
  String get signature => 'Signature';

  @override
  String get codexTeam => 'CODEX Team';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'We would like to hear from you!';

  @override
  String get feedbackHint => 'Write your feedback here...';

  @override
  String get feedbackError =>
      'Feedback could not be sent. Please try again later.';

  @override
  String get feedbackTypeLabel => 'Feedback Type';

  @override
  String get bugReport => 'Bug Report';

  @override
  String get featureRequest => 'Feature Request';

  @override
  String get generalFeedback => 'General Feedback';

  @override
  String get selectFeedbackType => 'Select feedback type';

  @override
  String get feedbackTypeRequired => 'Feedback type is required.';

  @override
  String get yourMessage => 'Your Message';

  @override
  String get adminReply => 'Admin Reply';

  @override
  String get waitingForReply => 'Waiting for reply...';

  @override
  String get updateAvailableTitle => 'New Update Available!';

  @override
  String get updateAvailableDesc =>
      'Download the update for better experience and new features.';

  @override
  String get updateRequiredDesc =>
      'You must install this update to continue using the app.';

  @override
  String get updateNowButton => 'Update Now';

  @override
  String get updateLaterButton => 'Later';

  @override
  String get updateRequiredWarning => 'This update is required';

  @override
  String get tutorialHomeWalletTitle => 'Wallet & Store';

  @override
  String get tutorialHomeWalletDesc =>
      'See your Codex Coin balance and buy new coins from store.';

  @override
  String get tutorialHomeNotificationsTitle => 'Notifications';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Get instant notifications about your stories and new followers.';

  @override
  String get tutorialHomeChatTitle => 'Messages';

  @override
  String get tutorialHomeChatDesc => 'Message with other writers and readers.';

  @override
  String get tutorialHomeForumTitle => 'Forum & Discussion';

  @override
  String get tutorialHomeForumDesc =>
      'Use here to interact with community and discuss topics.';

  @override
  String get tutorialHomeWriteTitle => 'Write Story';

  @override
  String get tutorialHomeWriteDesc =>
      'Click this button to create your own story and announce it to the world.';

  @override
  String get tutorialHomeProfileTitle => 'My Profile';

  @override
  String get tutorialHomeProfileDesc =>
      'Go here to manage your stories and profile settings.';

  @override
  String get tutorialHomeMatchTitle => 'Writer Match';

  @override
  String get tutorialHomeMatchDesc =>
      'Use this button to discover and match with new writers! Let\'s try.';

  @override
  String get tutorialChatNewMsgTitle => 'New Message';

  @override
  String get tutorialChatNewMsgDesc => 'Start a new chat from here.';

  @override
  String get tutorialChatSearchTitle => 'Search';

  @override
  String get tutorialChatSearchDesc => 'Search within your existing chats.';

  @override
  String get tutorialProfileEditTitle => 'Edit Profile';

  @override
  String get tutorialProfileEditDesc =>
      'Update your bio, username and profile photos here.';

  @override
  String get tutorialProfileSettingsTitle => 'Settings';

  @override
  String get tutorialProfileSettingsDesc =>
      'Manage app preferences, privacy settings and theme here.';

  @override
  String get tutorialSearchTitle => 'Comprehensive Search';

  @override
  String get tutorialSearchDesc => 'Search by story name, author or keywords.';

  @override
  String get tutorialSearchCategoriesTitle => 'Categories';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filter stories by selecting genres you are interested in.';

  @override
  String get tutorialDiscussionTitle => 'Discussion Topics';

  @override
  String get tutorialDiscussionDesc =>
      'See current discussions where you can interact with community.';

  @override
  String get tutorialDiscussionAddTitle => 'Open New Topic';

  @override
  String get tutorialDiscussionAddDesc =>
      'Use this button to start your own discussion topic.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex Coin Packages';

  @override
  String get tutorialCoinPackagesDesc =>
      'Get coins to access original stories and support writers.';

  @override
  String get tutorialCoinFreeTitle => 'Free Coin';

  @override
  String get tutorialCoinFreeDesc =>
      'Earn free coins by watching ads or daily bonuses.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Rank Filters';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'View weekly, monthly or all time bests.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Discover most popular writers and stories of the app.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Story Cover';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Upload a striking cover photo to impress readers.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Story Details';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Define your story by setting title, summary and genres.';

  @override
  String get tutorialWriteStatsTitle => 'Writer Stats';

  @override
  String get tutorialWriteStatsDesc =>
      'Track total reads, likes and followers of your stories here.';

  @override
  String get tutorialWriteCreateTitle => 'Create New Story';

  @override
  String get tutorialWriteCreateDesc =>
      'Unleash your imagination! Use this button to start writing a new story.';

  @override
  String get tutorialReadingSettingsTitle => 'Appearance Settings';

  @override
  String get tutorialReadingSettingsDesc =>
      'Adjust font size, type and background color as you like.';

  @override
  String get tutorialReadingTtsTitle => 'Voice Reading';

  @override
  String get tutorialReadingTtsDesc =>
      'Want to listen to the story? Start voice reading with this button.';

  @override
  String get tutorialReadingLikeTitle => 'Like and Comment';

  @override
  String get tutorialReadingLikeDesc =>
      'Like the story to support author and share thoughts in comments.';

  @override
  String get tutorialMatchCardTitle => 'Writer Cards';

  @override
  String get tutorialMatchCardDesc =>
      'See writer profiles and popular stories here.';

  @override
  String get tutorialMatchLikeTitle => 'Like';

  @override
  String get tutorialMatchLikeDesc =>
      'Swipe right or press this button to like the writer.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Swipe left or press this button if not interested.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Liked a lot? Super Like to get attention!';

  @override
  String get tutorialSkip => 'SKIP';

  @override
  String get tutorialContinueReadingTitle => 'Continue Reading';

  @override
  String get tutorialContinueReadingDesc =>
      'Continue your stories from where you left off.';

  @override
  String get tutorialStoryCardsTitle => 'Story Cards';

  @override
  String get tutorialStoryCardsDesc => 'Tap to start reading or see details.';

  @override
  String get tutorialLibraryTitle => 'Your Library';

  @override
  String get tutorialLibraryDesc =>
      'Access your saved stories, downloads and reading lists here.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu and Settings';

  @override
  String get tutorialMenuSettingsDesc =>
      'Find settings, theme options, leaderboard and more in this menu.';

  @override
  String get tutorialWelcomeTitle => 'Welcome to Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Let\'s introduce you the app. Tap anywhere to continue or skip tour.';

  @override
  String get totalLabel => 'total';

  @override
  String get reactionsLabel => 'Reactions';

  @override
  String get voiceNotesLabel => 'Voice Notes';

  @override
  String get recordLabel => 'Record';

  @override
  String get noVoiceNotes => 'No voice notes yet';

  @override
  String get firstVoiceNotePrompt => 'Leave the first voice note!';

  @override
  String get microphonePermissionRequired => 'Microphone permission required';

  @override
  String get saveVoiceNote => 'Save Voice Note';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Voice recording for paragraph $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt => 'Tap button to start recording';

  @override
  String get voiceNoteUploadError => 'Voice note upload failed';

  @override
  String get report => 'Report';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Sound Effects';

  @override
  String get startNarrationPrompt =>
      'Tap record button to start narrating chapter';

  @override
  String get narrationUploading => 'Narration uploading...';

  @override
  String get narrationUploadSuccess => 'Uploaded successfully!';

  @override
  String get narrationUploadError => 'Upload failed';

  @override
  String get selectNarration => 'Select Narration';

  @override
  String narratorLabel(String name) {
    return 'Narrator: $name';
  }

  @override
  String get noNarrations => 'No narrations yet';

  @override
  String get firstNarrationPrompt => 'Record the first audiobook!';

  @override
  String get pendingNarrationsEmpty => 'No pending narrations';

  @override
  String get approve => 'Approve';

  @override
  String get nowPlaying => 'NOW PLAYING';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get endOfChapter => 'End of chapter';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Stop after $minutes minutes';
  }

  @override
  String get newAudioChapter => 'New Audio Chapter';

  @override
  String get editAudioChapter => 'Edit Chapter';

  @override
  String get recordingStatusLabel => 'Recording...';

  @override
  String get recordingCompleteLabel => 'Recording Complete';

  @override
  String get rerecordLabel => 'Re-record';

  @override
  String get readyToRecordLabel => 'Ready to Record';

  @override
  String get startRecordingActionLabel => 'Tap button to start recording';

  @override
  String get storyFormat => 'Story Format';

  @override
  String get writtenStory => 'Written Story';

  @override
  String get writeText => 'Write as text';

  @override
  String get audioStory => 'Audio Story';

  @override
  String get recordAudio => 'Record as audio';

  @override
  String get audioStoryInfo =>
      'You will record your story as audio. You can read each chapter with microphone.';

  @override
  String get effectRain => 'Rain';

  @override
  String get effectThunder => 'Thunder';

  @override
  String get effectWind => 'Wind';

  @override
  String get effectFire => 'Fire';

  @override
  String get effectOcean => 'Ocean Waves';

  @override
  String get effectBirds => 'Birds';

  @override
  String get effectFootsteps => 'Footsteps';

  @override
  String get effectDoor => 'Door Opening';

  @override
  String get effectKnock => 'Door Knocking';

  @override
  String get effectGlass => 'Glass Breaking';

  @override
  String get effectSuspense => 'Suspense';

  @override
  String get effectRomantic => 'Romantic';

  @override
  String get effectHappy => 'Happy';

  @override
  String get effectSad => 'Sad';

  @override
  String get effectHorror => 'Horror';

  @override
  String get effectCrowd => 'Crowd';

  @override
  String get effectCity => 'City';

  @override
  String get effectForest => 'Forest';

  @override
  String get anonymousLabel => 'Anonymous';

  @override
  String get categoryNature => 'Nature';

  @override
  String get categoryAction => 'Action';

  @override
  String get categoryMusic => 'Music';

  @override
  String get categoryAmbience => 'Ambience';

  @override
  String get pleaseEnterChapterTitle => 'Please enter chapter title';

  @override
  String get pleaseRecordAudio => 'Please record audio';

  @override
  String get paragraph => 'Paragraph';

  @override
  String get noPendingNarrations => 'No pending narrations';

  @override
  String effectsCount(int count) {
    return '$count effects';
  }

  @override
  String get studioGain => 'Gain';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Noise Reduction';

  @override
  String get micSettings => 'Mic Settings';

  @override
  String get waveform => 'Waveform';

  @override
  String get fromYourVoice => 'From Your Voice';

  @override
  String get listenNow => 'Listen Now';

  @override
  String get minutes => 'Minutes';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Speed';

  @override
  String get likeVerb => 'Like';

  @override
  String get studioRecording => 'Recording';

  @override
  String get studioPaused => 'Paused';

  @override
  String get studioResume => 'Resume';

  @override
  String get studioStop => 'Stop';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Trim End';

  @override
  String get studioDeleteSegment => 'Delete Segment';

  @override
  String get studioNoiseRemoval => 'Noise Removal';

  @override
  String get studioAudioCleaning => 'Audio Cleaning';

  @override
  String get studioEffectsLibrary => 'Effects Library';

  @override
  String get authorNote => 'Author\'s Note';

  @override
  String get listenAuthorNote => 'Listen to Author Note';

  @override
  String get addToCollection => 'Add to Collection';

  @override
  String get createCollection => 'Create Collection';

  @override
  String get collectionName => 'Collection Name';

  @override
  String get myCollections => 'My Collections';

  @override
  String get readyToRecord => 'Ready to Record';

  @override
  String get script => 'Script';

  @override
  String get autoScroll => 'Auto Scroll';

  @override
  String get discardRecordingTitle => 'Discard Recording';

  @override
  String get discardRecordingDesc => 'Discard Recording Description';

  @override
  String get uploadSuccess => 'Upload Success';

  @override
  String uploadFailed(String error) {
    return 'Upload Failed';
  }

  @override
  String get narrationPublishedTitle => 'Narration Published';

  @override
  String get narrationPublishedDesc => 'Narration Published Description';

  @override
  String get micPermissionRequired => 'Microphone permission required';

  @override
  String get giftLabel => 'Gift Label';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get bookmarkAdded => 'Bookmark added';

  @override
  String get bookmarkRemoved => 'Bookmark removed';

  @override
  String get selectGift => 'Select Gift';

  @override
  String giftSent(String name) {
    return 'Gift sent to: $name';
  }

  @override
  String get premiumListening => 'Premium Listening';

  @override
  String get noCollectionsYet => 'No collections yet.';

  @override
  String get createFirstCollection => 'Create your first collection!';

  @override
  String storiesCount(int count) {
    return '$count stories';
  }

  @override
  String get addedToCollection => 'Added to collection';

  @override
  String get removedFromCollection => 'Removed from collection';

  @override
  String get reviewRecording => 'Review Recording';

  @override
  String get rerecord => 'Rerecord';

  @override
  String get exitRecordingTitle => 'Exit Recording';

  @override
  String get exitRecordingMessage => 'Exit Recording Message';

  @override
  String get effectAdded => 'Effect Added';

  @override
  String get cutRegions => 'Cut Regions';

  @override
  String get recording => 'Recording';

  @override
  String get ready => 'Ready';

  @override
  String get voiceNote => 'Voice Note';

  @override
  String get ecoCancellation => 'Eco Cancellation';

  @override
  String get audioCompression => 'Audio Compression';

  @override
  String get scriptReading => 'Reading';

  @override
  String get scriptWriting => 'Writing';

  @override
  String get scriptWritingHint => 'Script Writing Hint';

  @override
  String get enterScriptHint => 'Enter Script Hint';

  @override
  String get audioEditor => 'Audio Editor';

  @override
  String get trimAudio => 'Trim Audio';

  @override
  String get audioEffects => 'Audio Effects';

  @override
  String get fadeEffects => 'Fade Effects';

  @override
  String get backgroundMusic => 'Background Music';

  @override
  String get noiseReduction => 'Noise Reduction';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Duration';

  @override
  String get applyChanges => 'Apply Changes';

  @override
  String get bgMusicRain => 'Rain';

  @override
  String get bgMusicForest => 'Forest';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ocean';

  @override
  String get bgMusicCafe => 'Cafe';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Treble';

  @override
  String get reset => 'Reset';

  @override
  String get addBookmark => 'Add Bookmark';

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get noBookmarks => 'No bookmarks yet.';

  @override
  String get downloadForOffline => 'Download Offline';

  @override
  String get downloading => 'Downloading...';

  @override
  String get deleteDownload => 'Delete Download';

  @override
  String get deleteDownloadConfirm => 'Delete Download Confirm';

  @override
  String get shareAtTime => 'Share at Time';

  @override
  String get searchWord => 'Search Word';

  @override
  String get chapterTitle => 'Chapter Title';

  @override
  String get apply => 'Apply';

  @override
  String get maxDistance => 'Max Distance';

  @override
  String get defaultUserName => 'User';

  @override
  String get insufficientCoinsForSuperLike =>
      'Insufficient coins for Editor\'s Choice!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Story not found';

  @override
  String get continueListening => 'Continue Listening';

  @override
  String get continueReadingPrefix => 'Where you left: ';

  @override
  String get startListening => 'START LISTENING';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Audio Note';

  @override
  String get commentAction => 'Comment';

  @override
  String get commentNotificationTitle => 'New Comment on Your Story! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username commented on a quote: \"$comment\"';
  }

  @override
  String get tokenError => 'Token info unavailable.';

  @override
  String get socialLikeNotifTitle => 'New Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name liked your post: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'New Reply';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name replied to your post: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Quoted';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name quoted your post: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'Reposted';

  @override
  String socialRepostNotifBody(String name) {
    return '$name reposted your post.';
  }

  @override
  String get codexCoinRateTR => '1 Codex Coin = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'amount CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Management and settings';

  @override
  String get loginRequired => 'Please login';

  @override
  String get noDrafts => 'No drafts found.';

  @override
  String get defaultShareText => 'Quote from Codex stories...';

  @override
  String get requiredField => 'This field is required';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get other => 'Other';

  @override
  String get postUpdated => 'Post updated!';

  @override
  String get commentDeleted => 'Comment deleted!';

  @override
  String get editComment => 'Edit Comment';

  @override
  String get commentUpdated => 'Comment updated!';

  @override
  String get userBlockedYou => 'This user blocked you';

  @override
  String get unblock => 'Unblock';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'ACTIVE';

  @override
  String get premiumFeatureNoAds => 'Ad-free experience';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins every month';

  @override
  String get premiumFeatureBadge => 'Exclusive premium badge';

  @override
  String premiumExpiryDate(String date) {
    return 'Expires: $date';
  }

  @override
  String get purchaseButton => 'Purchase';

  @override
  String get restorePurchases => 'Restore Purchases';

  @override
  String get coinPackageSubtitle => 'Codex Coin Package';

  @override
  String get premiumActivated => 'Premium membership activated! 🎉';

  @override
  String get giftReceivedTitle => 'Gift Received! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName sent you $amount Coins for \'$storyTitle\'!';
  }

  @override
  String get giftSentTitle => 'Gift Sent ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'You sent $amount Coins to author $authorName.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Your Codex Premium membership is successfully activated. Thanks!';

  @override
  String get coinsLoadedTitle => 'Coins Loaded 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Coins added to your account. Happy reading!';
  }

  @override
  String get editorsChoiceDesc => 'Must-reads, definitely check out';

  @override
  String get channels => 'Channels';

  @override
  String get createChannel => 'Create Channel';

  @override
  String get channelDesc => 'Description';

  @override
  String get channelNameHint => 'Ex: Book Club';

  @override
  String get joinChannel => 'Join Channel';

  @override
  String get channelMembers => 'Members';

  @override
  String get noChannels => 'No channels yet. Create one!';

  @override
  String get createChannelTitle => 'Create Channel';

  @override
  String get noPinnedMessages => 'No pinned messages.';

  @override
  String pinnedBy(String senderName) {
    return 'Pinned by $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Slow mode active. Please wait ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Uploading media...';

  @override
  String get shareImage => 'Share Image';

  @override
  String get shareVideo => 'Share Video';

  @override
  String get camera => 'Camera';

  @override
  String get moderationSettings => 'Moderation Settings';

  @override
  String get slowMode => 'Slow Mode';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s wait time between messages';
  }

  @override
  String get selectDuration => 'Select duration';

  @override
  String userMutedFor(String duration) {
    return 'User muted for $duration';
  }

  @override
  String get myProfile => 'My Profile';

  @override
  String get promoteToAdmin => 'Promote to Admin';

  @override
  String get demoteAdmin => 'Remove Admin';

  @override
  String get muteUser => 'Mute';

  @override
  String get kick => 'Kick';

  @override
  String get ban => 'Ban';

  @override
  String get unpinMessage => 'Unpin Message';

  @override
  String get pinMessage => 'Pin Message';

  @override
  String welcomeToRoom(String roomName) {
    return 'Welcome to # $roomName room!';
  }

  @override
  String get startConversation => 'Start conversation.';

  @override
  String get typeToSearch => 'Type to search';

  @override
  String noResultsFor(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get changePassword => 'Change Password';

  @override
  String get oldPassword => 'Old Password';

  @override
  String get newPassword => 'New Password';

  @override
  String get passwordRequired => 'Password required';

  @override
  String get incorrectPassword => 'Incorrect Password';

  @override
  String get passwordUpdated => 'Password updated successfully';

  @override
  String enterRoomPassword(String roomName) {
    return 'Enter Password for #$roomName';
  }

  @override
  String get textChannels => 'TEXT CHANNELS';

  @override
  String get createTextChannel => 'Create Text Channel';

  @override
  String get textChannel => 'Text Channel';

  @override
  String get lockedChannel => 'Locked Channel (Encrypted)';

  @override
  String get editChannel => 'Edit Channel';

  @override
  String get channelDescription => 'Channel Description';

  @override
  String get members => 'MEMBERS';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'Owner';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Members can send message every $seconds seconds.';
  }

  @override
  String get channelCreated => 'Channel created successfully';

  @override
  String get channelDeleted => 'Channel deleted';

  @override
  String get deleteChannelConfirm =>
      'Are you sure you want to delete this channel? Cannot be undone.';

  @override
  String get leaveChannelConfirm =>
      'Are you sure you want to leave this channel?';

  @override
  String get messagePinned => 'Message pinned';

  @override
  String get messageUnpinned => 'Message unpinned';

  @override
  String get searchChannels => 'Search Channels';

  @override
  String get searchMembers => 'Search Members';

  @override
  String get noMembers => 'No members found';

  @override
  String get gallery => 'Gallery';

  @override
  String get copyText => 'Copy Text';

  @override
  String get readingListCreated => 'Reading list created';

  @override
  String get readingListDeleted => 'Reading list deleted';

  @override
  String get addToReadingList => 'Add to Reading List';

  @override
  String get createReadingList => 'Create Reading List';

  @override
  String get publicList => 'Public';

  @override
  String get privateList => 'Private List';

  @override
  String get emptyReadingList => 'This reading list is empty';

  @override
  String get join => 'Join';

  @override
  String get required => 'Required';

  @override
  String get closeSearch => 'Close Search';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Check out reading list \'$listName\' I made on Codex! Contains $count great stories.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'My Codex Reading List: $listName';
  }

  @override
  String get noReadingListsCreated => 'You haven\'t created any lists yet.';

  @override
  String get noPublicReadingLists => 'No public lists for this user.';

  @override
  String get untitledCollection => 'Untitled Collection';

  @override
  String get shareList => 'Share List';

  @override
  String get addMembers => 'Add Members';

  @override
  String get broadcastChannel => 'Broadcast Channel';

  @override
  String get broadcastRoom => 'Broadcast Room';

  @override
  String get onlyAdminsCanPostInRoom => 'Only admins can post in this room.';

  @override
  String get roomCapacity => 'Room Capacity';

  @override
  String get unlimited => 'Unlimited';

  @override
  String usersCount(int count) {
    return '$count Users';
  }

  @override
  String get roomFull => 'Room Full';

  @override
  String get joinRoom => 'Join Room';

  @override
  String chapterAge(String age) {
    return 'Chapter $age';
  }

  @override
  String get synopsis => 'Synopsis';

  @override
  String get nextBook => 'Next Book';

  @override
  String get currentlyReading => 'Currently Reading';

  @override
  String get editorsChoiceAction => 'Editor\'s Choice';

  @override
  String matchScore(int score) {
    return '%$score Match';
  }

  @override
  String get nearby => 'Nearby';

  @override
  String get editMatchProfile => 'Edit Match Profile';

  @override
  String get photosMax5 => 'Photos (Max 6)';

  @override
  String get booksReadCount => 'Books Read';

  @override
  String get favoriteBook => 'Favorite Book';

  @override
  String get top10Books => 'Favorite Books';

  @override
  String get bookLabel => 'Book';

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
  String get publishedANewStory => 'published a new story';

  @override
  String get publishedANewChapter => 'published a new chapter';

  @override
  String get codexChatTitle => 'Chat with Codex';

  @override
  String get codexChatSubtitle => 'Chat with characters';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Preparing Codex...';

  @override
  String get codexActivate => 'Activate Codex';

  @override
  String get codexLoadingInfo =>
      'Downloading Codex engine (~2.5 GB). This is a one-time process for fully offline use.';

  @override
  String get codexFirstTimeInfo =>
      'To chat with this character, I need to download the Codex engine to your phone (~2.5 GB). Once downloaded, it works 100% offline.';

  @override
  String get stopDownload => 'Stop Download';

  @override
  String get codexOfflineSupport => 'No internet required after download';

  @override
  String get poweredByCodex => 'Powered by Codex';

  @override
  String get aboutCodex => 'About Codex';

  @override
  String get codexDescription =>
      'Codex is a proprietary AI engine developed specifically for Codex Story. All processing happens directly on your device.';

  @override
  String get codexLabelEngine => '🚀 Engine';

  @override
  String get codexLabelPrivacy => '🔒 Privacy';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Chat';

  @override
  String get codexStatusUnlimitedChat => 'Unlimited messaging';

  @override
  String get codexStatusPrivacyInfo => 'Data never leaves device';

  @override
  String get codexStatusNoInternet => 'Not required (Fully offline)';

  @override
  String get codexStatusCheckingDevice => 'Checking device...';

  @override
  String get codexStatusCheckingModel => 'Checking model file...';

  @override
  String get codexStatusLoadingContext =>
      'Loading chapters and character context...';

  @override
  String get codexStatusStartingSession => 'Starting character session...';

  @override
  String get codexToChatWith => 'to chat with';

  @override
  String codexChatHint(String characterName) {
    return 'Talk with $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Model file not found. Please download first.';

  @override
  String get storyWorldTitle => 'Story World';

  @override
  String get charactersTab => 'Characters';

  @override
  String get glossaryTab => 'Glossary';

  @override
  String get timelineTab => 'Timeline';

  @override
  String get factionsTab => 'Factions';

  @override
  String get worldMapTab => 'World Map';

  @override
  String get relationMapTab => 'Relation Map';

  @override
  String get factionName => 'Faction Name';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Ex: Unity is strength...';

  @override
  String get factionDescription => 'Description';

  @override
  String get factionColor => 'Color';

  @override
  String get factionMembers => 'Members';

  @override
  String get addFaction => 'Add Faction';

  @override
  String get editFaction => 'Edit Faction';

  @override
  String get noFactionsYet => 'No factions added yet.';

  @override
  String get selectMembers => 'Select Members';

  @override
  String memberCount(int count) {
    return '$count Members';
  }

  @override
  String get addRelation => 'Add Relation';

  @override
  String get editRelation => 'Edit Relation';

  @override
  String get relationType => 'Type';

  @override
  String get relationRomantic => '❤️ Romantic';

  @override
  String get relationEnemy => '⚔️ Enemy';

  @override
  String get relationFamily => '👨‍👩‍👧 Family';

  @override
  String get relationAlly => '🤝 Ally';

  @override
  String get relationRival => '🔥 Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Betrayal';

  @override
  String get relationServant => '🛡️ Servant';

  @override
  String get relationPolitical => '🏛️ Political';

  @override
  String get relationMysterious => '❓ Mysterious';

  @override
  String get relationDescription => 'Description';

  @override
  String get relationStrength => 'Relation Strength';

  @override
  String get relationDirection => 'Direction';

  @override
  String get oneWay => 'One Way';

  @override
  String get twoWay => 'Two Way';

  @override
  String get showAll => 'All';

  @override
  String get connections => 'connections';

  @override
  String get noRelationsYet => 'No character relations added yet.';

  @override
  String get selectCharacter => 'Select Character';

  @override
  String get fromCharacter => 'From';

  @override
  String get toCharacter => 'To';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Alive';

  @override
  String get statusDead => 'Dead';

  @override
  String get statusMissing => 'Missing';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get firstAppearance => 'First Appearance';

  @override
  String get firstAppearanceHint => 'Ex: Chapter 3';

  @override
  String get personalityTraits => 'Personality Traits';

  @override
  String get addTrait => 'Add Trait';

  @override
  String get traitName => 'Trait Name';

  @override
  String get traitNameHint => 'Ex: Courage';

  @override
  String get traitValue => 'Value (1-10)';

  @override
  String get characterGallery => 'Character Gallery';

  @override
  String get addImage => 'Add Image';

  @override
  String get characterProfile => 'Character Profile';

  @override
  String get worldMap => 'World Map';

  @override
  String get uploadMap => 'Upload Map';

  @override
  String get addPin => 'Add Pin';

  @override
  String get editPin => 'Edit Pin';

  @override
  String get pinTitle => 'Location Name';

  @override
  String get pinDescription => 'Location Description';

  @override
  String get noPinsYet => 'No pins added yet.';

  @override
  String get noMapYet => 'No world map uploaded yet.';

  @override
  String get tapToAddPin => 'Tap on map to add a pin';

  @override
  String get authorControls => 'Author Controls';

  @override
  String get visibilitySettings => 'Visibility Settings';

  @override
  String get hideItem => 'Hide';

  @override
  String get showItem => 'Show';

  @override
  String get spoilerProtection => 'Spoiler Protection';

  @override
  String get visibleAfterChapter => 'Visible after chapter';

  @override
  String get worldStats => 'World Stats';

  @override
  String get hiddenItems => 'Hidden Items';

  @override
  String get visibleItems => 'Visible Items';

  @override
  String get exploreWorld => 'Explore World';

  @override
  String get worldBuilding => 'World Building';

  @override
  String get noContentYet => 'No content added yet.';

  @override
  String get writeToCreateStory => 'Write to create a story';

  @override
  String get recordToCreateStory => 'Record to create a story';

  @override
  String get voiceNoteManagementDesc =>
      'There is a voice note attached to your story. What would you like to do?';

  @override
  String get draftAutoLoaded => 'Draft auto-loaded';

  @override
  String get draftFound => 'Draft Found';

  @override
  String get draftRestoreQuestion =>
      'You have an unsaved draft. Would you like to load it?';

  @override
  String get noDelete => 'No, Delete';

  @override
  String get yesLoad => 'Yes, Load';

  @override
  String get selectHint => 'Select...';

  @override
  String get currentMembers => 'Current Members';

  @override
  String get charactersCount => 'count Characters';

  @override
  String get wordCountLabel => 'count Words';

  @override
  String get overview => 'Overview';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Quick Look';

  @override
  String get likesNoun => 'Likes';

  @override
  String get commentsNoun => 'Comments';

  @override
  String get libraryNoun => 'Library';

  @override
  String get authorNoteTab => 'Author\'s Note';

  @override
  String get storyTip => 'Story Tip';

  @override
  String get dashboardAuthorNoteDesc =>
      'Make sure your cover image is high quality. Readers click on attractive covers 40% more.';

  @override
  String get formatInteractive => 'Interactive Story';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Create an interactive fiction with branching paths and different endings based on reader choices.';

  @override
  String get standardStoryDesc =>
      'Traditional linear reading experience written chapter by chapter.';

  @override
  String get nodes => 'Nodes';

  @override
  String get roadmap => 'Roadmap';

  @override
  String get howToWriteInteractive => 'How to Write an Interactive Story?';

  @override
  String get howToWriteStep1Title => 'Create Start Node';

  @override
  String get howToWriteStep1Desc =>
      'The first node you add becomes the story\'s entry point.';

  @override
  String get howToWriteStep2Title => 'Write Story Text';

  @override
  String get howToWriteStep2Desc =>
      'Write the paragraphs the reader will see inside the node.';

  @override
  String get howToWriteStep3Title => 'Add Decision Options';

  @override
  String get howToWriteStep3Desc =>
      'Add buttons like \'Go left\', \'Go right\' for the reader.';

  @override
  String get howToWriteStep4Title => 'Link Nodes Together';

  @override
  String get howToWriteStep4Desc => 'Select which node each decision leads to.';

  @override
  String get howToWriteStep5Title => 'Set End Points';

  @override
  String get howToWriteStep5Desc =>
      'Mark nodes where the story ends as \'End Point\'.';

  @override
  String get gotItClose => 'Got it, close';

  @override
  String get totalNodes => 'Total Nodes';

  @override
  String get endPoints => 'End Points';

  @override
  String get noChoiceNodes => 'No Choices';

  @override
  String get unlinkedOptions => 'Unlinked';

  @override
  String get fullyLinked => 'Fully Linked';

  @override
  String get missingLink => 'Missing Link';

  @override
  String get noOptions => 'No Options';

  @override
  String get endNode => 'End Node';

  @override
  String get unlinked => 'Unlinked';

  @override
  String get notSet => 'Not Set';

  @override
  String nodeOptions(int count) {
    return 'Options: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Are you sure you want to delete this node and its linked options?';

  @override
  String get treeStartNode => 'Start Node';

  @override
  String get treeNormalNode => 'Regular Node';

  @override
  String get treeEndNode => 'End Node';

  @override
  String get treeWarning => 'Missing/Error';

  @override
  String routeTo(String target) {
    return 'Target: $target';
  }

  @override
  String get nodeEditor => 'Node Editor';

  @override
  String get addNode => 'Add New Node';

  @override
  String get editNode => 'Edit Node';

  @override
  String get nodeTitle => 'Node Title';

  @override
  String get nodeContent => 'Story Content';

  @override
  String get nodeTitleHint => 'Ex: The Dark Forest';

  @override
  String get nodeContentHint =>
      'What happens in this part of the story? Describe the scene...';

  @override
  String get nodeIsEnd => 'Is this an END point?';

  @override
  String get nodeIsEndDesc =>
      'If selected, no options are given and the story ends here.';

  @override
  String get options => 'Options';

  @override
  String get addOption => 'Add Option';

  @override
  String get optionTextHint => 'Ex: Go deeper into the forest';

  @override
  String get targetNodeNotSet => 'Target node not set';

  @override
  String targetNodeSet(String target) {
    return 'Target: $target';
  }

  @override
  String get selectTargetNode => 'Select Target Node';

  @override
  String get nodeStartStart => 'Start Over';

  @override
  String nodeTransitions(int count) {
    return 'Step $count';
  }

  @override
  String get decisionRequired => 'Decision Required:';

  @override
  String get noOptionForReader => 'No options added for the reader here.';

  @override
  String get optionNotLinked => 'This option is not linked to any node yet!';

  @override
  String get storyEnd => 'THE END';

  @override
  String storyEndSteps(int count) {
    return 'You reached this ending in $count steps!';
  }

  @override
  String get storyEndChoices => 'Your choices led you to this ending.';

  @override
  String get playAgainDiff => 'Play Again with Different Choices';

  @override
  String get badgeInteractive => 'INTERACTIVE';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOBOOK';

  @override
  String get likeLoginRequired => 'You need to log in to like.';

  @override
  String get giftLoginRequired => 'You need to log in to send a gift.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Coins sent to author! Thank you 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Failed to send gift: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'An error occurred: $error';
  }

  @override
  String get targetNodeNotFound => 'Target node not found.';

  @override
  String get noDataFound => 'No data found.';

  @override
  String get goBack => 'Go Back';

  @override
  String welcomeUser(String name) {
    return 'Welcome, $name';
  }

  @override
  String get writeJourneyReady =>
      'What can you do today on your authorship journey?';

  @override
  String get coAuthors => 'Co-Authors';

  @override
  String get addCoAuthor => 'Add';

  @override
  String get noCoAuthorsYet => 'No co-authors yet.';

  @override
  String get searchUserHint => 'Search with username...';

  @override
  String get coAuthorInviteTitle => 'Co-Author Invitation';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => 'Unnamed Story';

  @override
  String get anonymousWriter => 'A writer';

  @override
  String currentlyEditing(String name) {
    return 'Currently editing: $name';
  }

  @override
  String get unnamedCoAuthor => 'Co-Author';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'We recommend leaving at least 3 chapters free for Codex Originals. If readers enjoy the first chapters, they will want to purchase the rest of the story.';

  @override
  String get swipeUpForNextCody => 'Swipe up for next Cody\'s';

  @override
  String get featuresSection => 'FEATURES';

  @override
  String get codexWrapped => 'Codex Wrapped';

  @override
  String get codexWrappedDesc => 'Your yearly reading summary';

  @override
  String get readingChallenges => 'Reading Challenges';

  @override
  String get readingChallengesDesc => 'Set your reading goals';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc => 'Track your daily writing habit';

  @override
  String get bookClubs => 'Book Clubs';

  @override
  String get bookClubsDesc => 'Read and discuss together';

  @override
  String get writingMarathon => 'Writing Marathon';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-style events';

  @override
  String get wrappedLoading => 'Summarizing your year...';

  @override
  String get wrappedNoData => 'Not enough data yet';

  @override
  String get wrappedNoDataDesc =>
      'Keep reading and writing to unlock your Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Swipe';

  @override
  String wrappedYourYear(int year) {
    return '$year Was Your Year!';
  }

  @override
  String get wrappedStoriesRead => 'stories read';

  @override
  String get wrappedTopGenre => 'Top Genre';

  @override
  String get wrappedTopGenreDesc => 'The genre that stole your heart';

  @override
  String get wrappedReadingTime => 'Total Reading Time';

  @override
  String get wrappedReadingTimeDesc => 'hours spent diving into stories';

  @override
  String get wrappedWordsRead => 'Word Marathon';

  @override
  String get wrappedWordsReadDesc => 'words read';

  @override
  String get wrappedWriterSoul => 'Writer\'s Soul';

  @override
  String get wrappedWriterSoulDesc => 'words written';

  @override
  String wrappedPercentile(int percentile) {
    return 'You are in the top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Among Codex readers';

  @override
  String get wrappedLongestStreak => 'Longest Streak';

  @override
  String get wrappedLongestStreakDesc => 'consecutive writing days — awesome!';

  @override
  String get quizTitle => 'Which Character Are You?';

  @override
  String get quizDesc => 'Take the personality quiz!';

  @override
  String get quizYouAre => 'You are...';

  @override
  String quizShareText(String name) {
    return 'I got $name! Which character are you? #Codex';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Quote Card';

  @override
  String get quoteStudioShareBtn => 'Share';

  @override
  String get quoteCardTitle => 'Quote Card';

  @override
  String get quoteShare => 'Share';

  @override
  String get challengesTitle => 'Reading Challenges';

  @override
  String get challengesEmpty => 'No goals set yet';

  @override
  String get challengesEmptyDesc =>
      'Set reading goals to boost your motivation!';

  @override
  String get challengesAddGoal => 'Add Goal';

  @override
  String get challengesPickGoal => 'Pick a Goal';

  @override
  String get challengesSetTarget => 'Set Your Target';

  @override
  String challengesGoalSet(int target) {
    return 'Goal set: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Reading Goal';
  }

  @override
  String get challengeGenreExplorer => 'Genre Explorer';

  @override
  String get challengeNewAuthors => 'New Author Discovery';

  @override
  String get challengeReadingMarathon => 'Reading Marathon';

  @override
  String get challengeChapterHunter => 'Chapter Hunter';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'days in a row';

  @override
  String streakLongest(int days) {
    return 'Longest: $days days';
  }

  @override
  String get streakCalendar => 'Writing Calendar';

  @override
  String get streakDailyGoal => 'Daily Goal';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'Streak is freezing!';

  @override
  String get streakFreezingDesc =>
      'You haven\'t written today. Rescue your streak for 10 coins!';

  @override
  String get streakRescue => 'Rescue';

  @override
  String get streakRescued => 'Streak rescued! 🔥';

  @override
  String get streakNotEnoughCoins => 'Not enough coins';

  @override
  String get streakLessLabel => 'Less';

  @override
  String get streakMoreLabel => 'More';

  @override
  String get streakWords => 'Words';

  @override
  String get bookClubTitle => 'Book Clubs';

  @override
  String get bookClubDiscover => 'Discover';

  @override
  String get bookClubMine => 'My Clubs';

  @override
  String get bookClubCreate => 'Create Club';

  @override
  String get bookClubJoin => 'Join';

  @override
  String get bookClubJoined => 'Joined the club! 🎉';

  @override
  String get bookClubCreated => 'Club created! 🎉';

  @override
  String get bookClubNoClubs => 'No clubs yet. Create the first one!';

  @override
  String get bookClubNoJoined => 'You haven\'t joined any clubs yet';

  @override
  String get bookClubName => 'Club Name';

  @override
  String get bookClubDescription => 'Description';

  @override
  String get bookClubStoryId => 'Story ID (optional)';

  @override
  String bookClubMembers(int count) {
    return '$count members';
  }

  @override
  String get liveReadingTitle => 'Live Reading';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'listeners';

  @override
  String get liveYouAreReading => 'You are reading';

  @override
  String get liveYouAreListening => 'Listening';

  @override
  String get liveReading => 'You are reading';

  @override
  String get liveListening => 'Listening';

  @override
  String get liveWriteMsg => 'Write a message...';

  @override
  String get liveChatHint => 'Type a message...';

  @override
  String get liveSessionEnded => 'Session ended';

  @override
  String get betaReaderTitle => 'Select Beta Readers';

  @override
  String get betaReaderInfo =>
      'Selected readers can read and comment on the chapter before it\'s published. You can select up to 5 people.';

  @override
  String betaReaderSend(int count) {
    return 'Send ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Sent to $count beta readers! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'No followers found';

  @override
  String get betaInviteTitle => '📝 Beta Reading Invite';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => 'Writing Marathon';

  @override
  String get marathonStyle => 'NaNoWriMo Style';

  @override
  String get marathonActiveEvents => 'Active Events';

  @override
  String get marathonLeaderboard => '🏆 Leaderboard';

  @override
  String get marathonNoEvents => 'No active events right now';

  @override
  String get marathonComingSoon => 'Big marathon starts in November!';

  @override
  String get marathonJoin => 'Join';

  @override
  String marathonTargetWords(int target) {
    return 'Target: $target words';
  }

  @override
  String get marathonJoined => 'You joined the marathon! ✍️';

  @override
  String get marathonWords => 'words';

  @override
  String marathonTarget(int count) {
    return 'Target: $count words';
  }

  @override
  String marathonWordCount(int count) {
    return '$count words';
  }

  @override
  String get giftChapterTitle => '🎁 Episode Gift!';

  @override
  String get giftChapterPrice => 'For 5 coins';

  @override
  String get giftSearchUser => 'Search user...';

  @override
  String get giftSendBtn => 'Send 🎁';

  @override
  String get giftNotEnoughCoins => 'Not enough coins';

  @override
  String get giftAlreadyOwned => 'This user already owns this chapter';

  @override
  String get giftNotifTitle => '🎁 Chapter Gift!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => 'Audio Comments';

  @override
  String get audioCommentsRecord => 'Record';

  @override
  String get audioCommentsStop => 'Stop';

  @override
  String get audioCommentsEmpty => 'No audio comments yet. Be the first! 🎙️';

  @override
  String get audioCommentAdded => 'Audio comment added!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Tap to reveal';

  @override
  String purchaseBuyAll(int price) {
    return 'Buy All ($price coins)';
  }

  @override
  String get purchaseBuyAllDesc => 'Unlock all chapters at once';

  @override
  String get purchaseBuyAllTitle => 'Buy All Chapters';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Unlock all chapters for $price coins? (20% discount!)';
  }

  @override
  String get purchaseBuyBtn => 'BUY';

  @override
  String get purchaseSuccess => 'All chapters unlocked! 🎉';

  @override
  String get pdfExportTitle => 'Download as PDF';

  @override
  String get pdfExportDesc => 'Read the story offline';

  @override
  String get pdfGenerating => 'Generating PDF...';

  @override
  String get pdfGenerateError => 'Could not generate PDF';

  @override
  String get voiceMappingTitle => 'Voice Mapping';

  @override
  String get voiceMappingSave => 'Save';

  @override
  String get voiceMappingInfo =>
      'Select a different voice for each character. During TTS reading, dialogues will be read with the mapped voice.';

  @override
  String get voiceMappingSaved => 'Voice mappings saved! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narrator';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Original Story';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Is this a fan fiction?';

  @override
  String get fanficSelectOriginal => 'Select the original story';

  @override
  String get storyViews => 'Views';

  @override
  String get storyLikes => 'Likes';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Completed';

  @override
  String get storyOngoing => 'Ongoing';

  @override
  String get storyCopyright => 'Copyright';

  @override
  String get storyAllRightsReserved => 'All Rights Reserved';

  @override
  String get storyTargetAudience => 'Target Audience';

  @override
  String get storyGeneral => 'General';

  @override
  String storyChapter(int num) {
    return 'Chapter $num';
  }

  @override
  String get settingsLibrary => 'Library';

  @override
  String get editorPicksManagement => 'Editor\'s Picks Management';

  @override
  String get editorPicksAddList => 'Add List';

  @override
  String get editorPicksCreateNew => 'Create New';

  @override
  String get editorPicksShowOnHome => 'Show on Home';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'When this feature is off, picks won\'t appear on the home page.';

  @override
  String get editorPicksNoneYet => 'No editor\'s picks yet';

  @override
  String get editorPicksGetStarted =>
      'Get started with \"Add List\" or \"Create New\"';

  @override
  String get editorPicksUntitled => 'Untitled';

  @override
  String get editorPicksUnknown => 'Unknown';

  @override
  String editorPicksStoryCount(int count) {
    return '$count stories';
  }

  @override
  String get editorPicksDeactivate => 'Deactivate';

  @override
  String get editorPicksActivate => 'Activate';

  @override
  String get editorPicksChangePriority => 'Change Priority';

  @override
  String get editorPicksEdit => 'Edit';

  @override
  String get editorPicksDeleteLabel => 'Delete';

  @override
  String get editorPicksPriorityHint => 'Priority (higher = top)';

  @override
  String get editorPicksCancel => 'CANCEL';

  @override
  String get editorPicksSave => 'SAVE';

  @override
  String get editorPicksDeleteTitle => 'Delete Pick';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" will be deleted. Are you sure?';
  }

  @override
  String get editorPicksDeleteButton => 'DELETE';

  @override
  String get editorPicksImportPublicLists => 'Import Public Lists';

  @override
  String get editorPicksNoPublicLists => 'No public reading lists found';

  @override
  String get editorPicksUnnamed => 'Unnamed';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" added to editor\'s picks!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex Editors';

  @override
  String get editorPicksNewPickTitle => 'New Editor\'s Pick';

  @override
  String get editorPicksTitleLabel => 'Title';

  @override
  String get editorPicksTitleHint => 'For Rainy Days...';

  @override
  String get editorPicksCuratorLabel => 'Editor Name';

  @override
  String get editorPicksCoverUrlLabel => 'Cover URL (optional)';

  @override
  String get editorPicksTagsLabel => 'Tags (comma separated)';

  @override
  String get editorPicksTagsHint => 'romantic, adventure';

  @override
  String get editorPicksCreateButton => 'CREATE';

  @override
  String get editorPicksCreatedSuccess => 'New pick created!';

  @override
  String get editorPicksEditTitle => 'Edit Pick';

  @override
  String get editorPicksCoverUrlShort => 'Cover URL';

  @override
  String get editorPicksTagsShortLabel => 'Tags (comma)';

  @override
  String get editorPicksUpdateButton => 'UPDATE';

  @override
  String get editorPicksSectionTitle => 'Editor\'s Picks';

  @override
  String get storyDnaTitle => 'Your Story DNA';

  @override
  String get storyDnaSubtitle => 'Your reading habits';

  @override
  String get writerStories => 'Stories';

  @override
  String get writerReads => 'Reads';

  @override
  String get writerFollowers => 'Followers';

  @override
  String get searchInStories => 'Search in stories...';

  @override
  String get collaboratorsTab => 'Collaborators';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get previewAction => 'Preview';

  @override
  String get finishAction => 'Finish';

  @override
  String get continueAction => 'Continue';

  @override
  String get mapTab => 'Map';

  @override
  String get relationsTab => 'Relations';

  @override
  String get detailedAnalysis => 'Detailed Analysis';

  @override
  String get analyticsSubtitle =>
      'Discover your story performance and audience.';

  @override
  String get editMetadata => 'Edit Metadata';

  @override
  String get markAsCompleted => 'Mark as Completed';

  @override
  String get markAsOngoing => 'Mark as Ongoing';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get deleteStoryPermanently => 'Delete Story Permanently';

  @override
  String get globalRanking => 'GLOBAL RANKING';

  @override
  String get newAudioChapterTitle => 'New Audio Chapter';

  @override
  String get untitledStory => 'Χωρίς τίτλο';

  @override
  String get anAuthor => 'An Author';

  @override
  String get tapToContinue => 'Tap to continue';

  @override
  String get deleteDraft => 'Delete Draft';

  @override
  String get deleteDraftConfirm =>
      'Are you sure you want to permanently delete this draft?';

  @override
  String get deleteAction => 'Delete';

  @override
  String get analysisTab => 'Analysis';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Not enough chapters for analysis.';

  @override
  String get engagementScore => 'Engagement Score';

  @override
  String get readingConsistency => 'Reading Consistency';

  @override
  String get chapterTransitionRate => 'Chapter Transition Rate (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Manage Subscription';

  @override
  String get mySubscribers => 'My Subscribers';

  @override
  String get mySubscribersDesc => 'View your subscribers';

  @override
  String get appearance => 'Appearance';

  @override
  String get mySubscriptionsTitle => 'My Subscriptions';

  @override
  String get webVersionBeta => 'WEB VERSION (BETA)';

  @override
  String get webServer => 'Web Server';

  @override
  String webServerRunning(String url) {
    return 'Running: $url';
  }

  @override
  String get webServerDesc => 'Write your stories from your desktop browser';

  @override
  String get addressCopied => 'Address copied to clipboard!';

  @override
  String get webVersionTitle => 'Codex Web Version';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Codex web version is currently in beta and under active development. This feature is exclusively available to authors using the app.';

  @override
  String get whyWebVersion => 'Why Web Version?';

  @override
  String get webFeature1 =>
      'Write comfortably on a large screen — use your desktop\'s wide screen and full keyboard to write your stories much more efficiently.';

  @override
  String get webFeature2 =>
      'Instant synchronization — everything you write on your phone or web instantly appears on the other platform.';

  @override
  String get webFeature3 =>
      'Professional writing experience — take your author experience to the next level with a wider editor, advanced toolbar, and desktop-tailored interface.';

  @override
  String get connectionInfo => 'Connection Info';

  @override
  String get connectionDesc =>
      'Open the address above in your computer\'s browser. Your phone and computer must be on the same Wi-Fi network.';

  @override
  String get betaWarning =>
      'Some features may be limited during beta, or unexpected errors may occur. It supports 13 different languages but there may be missing translations. Your feedback is very valuable to us.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get chooseTheme => 'Choose theme';

  @override
  String get followDeviceSetting => 'Follow device setting';

  @override
  String get brightTheme => 'Bright theme';

  @override
  String get darkThemeDesc => 'Dark theme';

  @override
  String get wrappedTotalReadTime => 'Total Read Time';

  @override
  String get wrappedReadHoursDesc => 'hours dived into stories';

  @override
  String get wrappedWordMarathon => 'Word Marathon';

  @override
  String get wrappedAuthorSoul => 'Author Soul';

  @override
  String get wrappedWordsWrittenDesc => 'words written';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Top $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Among Codex readers';

  @override
  String wrappedStreakDays(int days) {
    return '$days days';
  }

  @override
  String get wrappedStreakDesc => 'wrote consecutively — amazing!';

  @override
  String get wrappedKeepExploring => 'Keep exploring!';

  @override
  String get challengeYearlyBooksDesc =>
      'How many stories will you read this year?';

  @override
  String get challengeMonthlyGenres => 'Genre Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Read stories in different genres this month';

  @override
  String get challengeNewAuthorsDesc => 'Discover new authors this year';

  @override
  String get challengeReadingHours => 'Reading Marathon';

  @override
  String get challengeReadingHoursDesc =>
      'How many hours will you read this year?';

  @override
  String get challengeChaptersRead => 'Chapter Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'How many chapters will you finish this year?';

  @override
  String get challengeTypeTitle1 => 'Yearly Reading Goal';

  @override
  String get challengeTypeTitle2 => 'Genre Explorer';

  @override
  String get challengeTypeTitle3 => 'New Author Discovery';

  @override
  String get challengeTypeTitle4 => 'Reading Marathon';

  @override
  String get challengeTypeTitle5 => 'Chapter Hunter';

  @override
  String get challengeTypeDesc1 => 'read stories';

  @override
  String get challengeTypeDesc2 => 'discover different genres';

  @override
  String get challengeTypeDesc3 => 'discover new authors';

  @override
  String get challengeTypeDesc4 => 'read hours';

  @override
  String get challengeTypeDesc5 => 'finish chapters';

  @override
  String get bookClubNotStarted => 'Not started yet';

  @override
  String get bookClubDefaultName => 'Book Club';

  @override
  String get bookClubWeek1 => 'Week 1';

  @override
  String get challengeDefault => 'challenge';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Typing...';

  @override
  String get startChatConversation =>
      'Send the first message to start the conversation.';

  @override
  String get chatBubblePost => 'Post';

  @override
  String get chatBubblePostNotFound => 'Post not found';

  @override
  String get chatBubbleAnonymous => 'Anonymous';

  @override
  String get chatBubbleStory => 'Story';

  @override
  String get chatBubbleRead => 'Read';

  @override
  String get errorLoadingContent => 'Error loading content.';

  @override
  String get newLikeTitle => 'New Like!';

  @override
  String chapterWithNumber(int number) {
    return 'Chapter $number';
  }

  @override
  String get nextChapter => 'NEXT CHAPTER';

  @override
  String get prevChapter => 'PREVIOUS CHAPTER';

  @override
  String get shareSelectedText => 'Share selected text';

  @override
  String get selectTextFirst => 'Select text first';

  @override
  String get shareAsDiscussionDescription => 'Share as a post in discussions';

  @override
  String get shareStoryToFriendDescription => 'Send the story as a message';

  @override
  String get selectTextToShare => 'Select text to share';

  @override
  String get autoArrange => 'Auto-Arrange';

  @override
  String get factionPowerInfluence => 'Power & Influence Values';

  @override
  String get factionPower => 'Power';

  @override
  String get factionInfluence => 'Influence';

  @override
  String get factionLeader => 'Faction Leader';

  @override
  String get factionLeaderRole => 'Leader';

  @override
  String get factionNoLeaderSelected => 'No Leader Selected';

  @override
  String get factionNoLeader => 'No Leader';

  @override
  String get factionNoMembers => 'There are no members in this faction yet.';

  @override
  String factionPowerPercent(String value) {
    return 'Faction Power: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Influence: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Leader: $name';
  }

  @override
  String get factionPowerLabel => 'Power';

  @override
  String get factionInfluenceLabel => 'Influence';

  @override
  String get timelineDateLabel => 'Date / Time';

  @override
  String get mapLoadError => 'Map could not be loaded (CORS / Network)';

  @override
  String get mapCartographyPanel => 'CARTOGRAPHY PANEL';

  @override
  String get mapAllLocations => 'All Locations';

  @override
  String get mapNoLocationsFound => 'No locations found.';

  @override
  String get mapPinLocationType => 'Location Type';

  @override
  String get mapPinDefault => 'Standard Point';

  @override
  String get mapPinCastle => 'Castle / Stronghold';

  @override
  String get mapPinCity => 'City / Settlement';

  @override
  String get mapPinForest => 'Forest / Region';

  @override
  String get mapPinDungeon => 'Dungeon / Cellar';

  @override
  String get mapPinTemple => 'Temple / Sacred Area';

  @override
  String get relationTreeView => 'Family Tree';

  @override
  String get relationNetworkView => 'Relation Network';

  @override
  String generationLevel(int level) {
    return 'Generation $level';
  }

  @override
  String get spouse => 'Spouse';

  @override
  String get siblings => 'Siblings';

  @override
  String get descendants => 'Descendants';

  @override
  String get ancestors => 'Ancestors';

  @override
  String get familyTreeTab => 'Family Tree';

  @override
  String get moreFamilyTrees => 'More';

  @override
  String get createFamilyTree => 'Create Family Tree';

  @override
  String get familyTreeName => 'Family Name';

  @override
  String get familyTreeNameHint => 'e.g. Crawley Family';

  @override
  String get addFamilyMember => 'Add Member';

  @override
  String get editFamilyMember => 'Edit Member';

  @override
  String get memberName => 'Name';

  @override
  String get memberNameHint => 'Enter person\'s name';

  @override
  String get relatedTo => 'Related To';

  @override
  String get relationLabelTitle => 'Relationship';

  @override
  String get relationLabelHint => 'e.g. Son, Daughter, Spouse, Grandchild...';

  @override
  String get familyFounder => 'Family Founder';

  @override
  String get noFamilyTreesYet => 'No family trees created yet.';

  @override
  String get noMembersYet =>
      'No members in this tree yet.\nStart by adding the founder.';

  @override
  String get deleteFamilyTree => 'Delete Family Tree';

  @override
  String get deleteMember => 'Delete Member';

  @override
  String get familyTreeDeleteConfirm =>
      'Are you sure you want to delete this family tree and all its members?';

  @override
  String get memberDeleteConfirm =>
      'Are you sure you want to delete this member?';

  @override
  String get familyTreeCreated => 'Family tree created.';

  @override
  String get selectNone => 'None (Root Ancestor)';

  @override
  String get founderLabel => 'Founder';

  @override
  String get swipeUpDiscover => 'Swipe up to discover';

  @override
  String get postSaved => 'Post saved!';

  @override
  String get postUnsaved => 'Post removed from saved.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Daily Swipes Left: $count';
  }

  @override
  String get matchEveryone => 'Everyone';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'Shared Fiction Taste ✍️';

  @override
  String get authorCompatibility => 'Author Compatibility ✨';

  @override
  String get itsAMatch => 'IT\'S A MATCH! 🎉';

  @override
  String get icebreakerPrompt =>
      'Icebreaker: Ask them:\n\"What inspires you the most when writing?\" ✍️';

  @override
  String get addBook => 'Add Book';

  @override
  String get matchProfilePreviewReason => 'Profile Preview ✨';

  @override
  String get profileDefaultName => 'Name';

  @override
  String get genrePsychology => 'Psychology';

  @override
  String get genrePersonalGrowth => 'Personal Growth';

  @override
  String get focusModeTitle => 'Focus Mode (Pomodoro)';

  @override
  String get focusModeTooltip => 'Focus Mode (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Set your reading time and stay focused. You\'ll earn 25 XP when time\'s up!';

  @override
  String get focusModeComplete =>
      'You\'ve successfully completed Focus Mode! You earned 25 XP.';

  @override
  String get focusModeCongrats => 'Congratulations!';

  @override
  String get focusModeClose => 'Close';

  @override
  String get focusModePause => 'Pause';

  @override
  String get focusModeResume => 'Resume';

  @override
  String get focusModeStop => 'Stop';

  @override
  String get focusModeTestLabel => '10 Sec (Test Mode)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Messages';

  @override
  String get newDiscussion => 'NEW DISCUSSION';

  @override
  String get filters => 'FILTERS';

  @override
  String get allPosts => 'All Posts';

  @override
  String get popularTopics => 'Popular Topics';

  @override
  String get myPosts => 'My Posts';

  @override
  String get communityFeed => 'Community Feed';

  @override
  String get searchDiscussionsHint => 'Search discussions...';

  @override
  String get popupAnnouncements => 'Popup Announcements';

  @override
  String get popupAnnouncementsDesc =>
      'Manage custom announcement popups displayed to users on app and web launch.';

  @override
  String get newPopupAnnouncement => 'New Popup Announcement';

  @override
  String get editPopupAnnouncement => 'Edit Announcement';

  @override
  String get popupTitle => 'Announcement Title';

  @override
  String get popupMessage => 'Announcement Message';

  @override
  String get popupImageUrl => 'Banner Image URL (Optional)';

  @override
  String get popupButtonText => 'Button Text';

  @override
  String get popupActionUrl => 'Action Link (URL - Optional)';

  @override
  String get popupActiveDays => 'Display Duration';

  @override
  String get popupPlatform => 'Target Platform';

  @override
  String get popupAllPlatforms => 'All Platforms';

  @override
  String get popupOnlyMobile => 'Only Mobile';

  @override
  String get popupOnlyWeb => 'Only Web';

  @override
  String get popupPublishNow => 'Publish Now';

  @override
  String get popupAutoTranslateAll => 'Translate to All Languages';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Successfully auto-translated into 13 languages! Check the tabs to review.';

  @override
  String get popupPreview => 'Preview';

  @override
  String get popupPreviewMode => 'Preview Mode (Admin Test)';

  @override
  String get popupStatistics => 'Statistics';

  @override
  String get popupViews => 'Views';

  @override
  String get popupClicks => 'Clicks';

  @override
  String get popupCtr => 'Click-Through Rate (CTR)';

  @override
  String get popupRemainingDays => 'Remaining Duration';

  @override
  String get popupUnlimited => 'Unlimited / Indefinite';

  @override
  String get popupResetStats => 'Reset Statistics';

  @override
  String get popupDeleteConfirm =>
      'Are you sure you want to delete this announcement?';

  @override
  String get popupResetStatsConfirm =>
      'Are you sure you want to reset statistical counters?';

  @override
  String get popupNoAnnouncements => 'No popup announcements added yet.';

  @override
  String get popupInspectNow => 'Inspect Now';

  @override
  String get subscriptionMobileOnlyNotice =>
      'To subscribe to the author and access premium content, please use the Codex mobile app.';

  @override
  String get subscriptionRequiredNotice =>
      'Subscription application is not approved or active.';

  @override
  String get directMessages => 'Direct Messages';

  @override
  String get selectChatToStart =>
      'Select a conversation from the list to start chatting.';

  @override
  String get searchChats => 'Search chats or users...';

  @override
  String get typeYourMessage => 'Type a message...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'Complete system, content, and user management center';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Delete Story';

  @override
  String get kullanicilarinCihazDilineGore =>
      'It sends emoji flower notifications according to the users\' device language.';

  @override
  String get profilBasariylaTamamlandi => 'Profile completed successfully!';

  @override
  String get yetkisizErisim => '⛔ UNAUTHORIZED ACCESS';

  @override
  String get yeniHikayeBaslat => 'Start New Story';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Large image that will appear at the top of your profile. Recommended: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Notification sent to count user!';

  @override
  String get buHikayeYetiskinIcerik => 'This story contains adult content.';

  @override
  String get gider => 'EXPENSE';

  @override
  String get dugumKaydedildi => 'The node is saved.';

  @override
  String get str1Bolum => '1 episode';

  @override
  String get yeniBolumYaz => 'Write a New Chapter';

  @override
  String get hikayeYayinlansinMi => 'Publish the Story?';

  @override
  String get kanalBulunamadi => 'Channel not found.';

  @override
  String get str7Gun1Hafta => '7 Days (1 Week)';

  @override
  String get hataNexterror => 'Error: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Earning money, purchasing and responsibilities';

  @override
  String get istatistiklerSifirlandi => 'Statistics have been reset.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'No comments yet.\\nBe the first to comment!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Hands-Free Smart Scrolling';

  @override
  String get bolumBasligiYazin => 'Write a Section Title...';

  @override
  String get hikayeyiSil1 => 'DELETE STORY';

  @override
  String get bosBolumEkle => 'Add Empty Section';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'You cannot send gifts to your own story!';

  @override
  String get ortalamaOkumaSuresi => 'AVERAGE READING TIME';

  @override
  String get kapakFotografiGuncellendi => 'Cover photo updated!';

  @override
  String get buHikayeIcinHediye =>
      'The gift sending feature is not active for this story.';

  @override
  String get henuzTartismaBulunmuyor => 'There are no discussions yet.';

  @override
  String get girisYapmalisiniz => 'You must log in.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'The wizard has prepared your adventure!';

  @override
  String get magazaUrunIdSku => 'Store Product ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => 'SEND NOTIFICATION TO ALL USERS';

  @override
  String get bolumleriYonet => 'Manage Sections';

  @override
  String get girisYapmanizGerekiyor => 'You need to log in';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'As you add nodes, the road map will be created automatically.';

  @override
  String get islemYapiliyor => 'Transaction in Progress...';

  @override
  String get ulkeDagilimi => '🌍 COUNTRY DISTRIBUTION';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Text copied';

  @override
  String get secenekI1Orn => 'Option i + 1 (Ex: Move left)';

  @override
  String get profilFotografi => 'Profile Photo';

  @override
  String get sonGuncellenen => 'Last Updated';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'The audio file has been uploaded successfully.';

  @override
  String get buyut => 'enlarge';

  @override
  String get hikayeBasariylaSilindi =>
      'The story has been successfully deleted.';

  @override
  String get henuzKullaniciDilVerisi => 'There is no user language data yet.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 Days (1 Month)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Please select a channel image';

  @override
  String get coinMiktari => 'COIN AMOUNT';

  @override
  String get siralamayiGuncelle => 'Update Ranking';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. All rights reserved.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Your vote has been successfully registered! The fate of the story is being determined.';

  @override
  String get gelir => 'INCOME';

  @override
  String get birMesajYazinGondermek =>
      'Type a message... (Enter to send, Shift+Enter for new line)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Manage your account security and user preferences.';

  @override
  String get profilFotografiGuncellendi => 'Profile photo updated!';

  @override
  String get profiliGor => 'See Profile';

  @override
  String get gelismisOzellikler => 'ADVANCED FEATURES';

  @override
  String get sekmeBulunamadi => 'Tab not found';

  @override
  String get appleGirisHatasiE => 'Apple Login Error: e';

  @override
  String get profiliGoruntule => 'View Profile';

  @override
  String get detayIcinTikla => 'Click for details';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Turn AI features on/off for all users.';

  @override
  String get str1BuradanBasla => '1. START HERE';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Are you sure you want to log out of your account?';

  @override
  String get ornekAlintiEkle => '🎲 Add Sample Quote';

  @override
  String get str3Gun => '3 Days';

  @override
  String get hikayeDallanmaHaritasi => 'Story Branching Map';

  @override
  String get enCokOkunan10 => 'Top 10 Most Read Stories';

  @override
  String get yazarVeyaKullaniciAra => 'Search for author or user...';

  @override
  String get buyuMaceraOkulVe =>
      'Magic, adventure, school and immersive universes';

  @override
  String get ornCodex32Buyuk => 'Ex: Codex 3.2 Major Update!';

  @override
  String get yeniBolumOlusturVe => 'Create and Mount New Partition';

  @override
  String get otomatikTaslakOlusturur => 'Automatically creates drafts';

  @override
  String get yorumunuzuYazin => 'Write your comment...';

  @override
  String get lutfenBirHikayeSecin => 'Please choose a story.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Publish as a paid story';

  @override
  String get degistir => 'Change';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Notification sent to count user in languages[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'No files found to play';

  @override
  String get yoneticiPaneliniAc => 'Open Admin Panel';

  @override
  String get siralama => 'Arrangement';

  @override
  String get henuzMesajinizYok => 'You have no messages yet';

  @override
  String get str10801620Onerilir => '1080×1620 recommended';

  @override
  String get okumaHizi => 'Reading Speed';

  @override
  String get lutfenEnAzBir =>
      'Please fill in the title and announcement text in at least one language.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Referral Link (URL - Common for All Languages)';

  @override
  String get str14Gun2Hafta => '14 Days (2 Weeks)';

  @override
  String get str10Bolum => '10 episodes';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'There is no gender data yet.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Platform rules, terms of use and privacy policies.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Circular avatar that will appear in your stories and comments.';

  @override
  String get sehirDagilimi => '🏙️ CITY DISTRIBUTION';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Sends notification to all users.';

  @override
  String get tumHayaletVerileriSiler =>
      'Deletes all ghost data and syncs the counters to real data.';

  @override
  String get altin => 'Gold';

  @override
  String get enCokBegenilen => 'Most Liked';

  @override
  String get magazaUrunId => 'STORE PRODUCT ID';

  @override
  String get enFazla2Secenek => 'Maximum 2 options';

  @override
  String get kisaBirAltNot => 'You can add a brief footnote or context.';

  @override
  String get kapakResmiSec => 'Select Cover Image';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Announcement text to be shown to users...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Are you sure you want to delete this section? This action cannot be undone.';

  @override
  String get nasilYapilir => 'How To?';

  @override
  String get dileOzelBildirim => 'LANGUAGE SPECIFIC NOTICE';

  @override
  String get fotografYuklenemediE => 'Failed to load photo: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'New section created and linked: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'No messages have been sent to the channel yet.';

  @override
  String get ozelBirArkaPlan =>
      'Upload a custom background photo or customize color gradients.';

  @override
  String get yeniDuyuru => 'NEW ANNOUNCEMENT';

  @override
  String get str90Gun3Ay => '90 Days (3 Months)';

  @override
  String get duyuruSilindi => 'The announcement has been deleted.';

  @override
  String get hataSnapshoterror => 'Error: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Comment could not be sent.';

  @override
  String get duyuruyuSil => 'Delete Announcement';

  @override
  String get buHikayeyeIlkYorumu => 'Be the first to comment on this story!';

  @override
  String get ilkBolumuYaz => 'Write the First Chapter';

  @override
  String get gelismisDuzenleyici => 'Advanced Editor';

  @override
  String get bildirimIcerigi => 'Notification Content';

  @override
  String get bolumBasligi => 'Section Title...';

  @override
  String get buHikayeninTelifHaklari =>
      'The copyrights of this story belong to me.';

  @override
  String get coinMiktari1 => 'Amount of Coins';

  @override
  String get sesEslemeleriKaydedildi => 'Voice matches recorded!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Author\'s Note / Description (Optional)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Earn money from your works, increase your author status and participate in events.';

  @override
  String get enCokOkunan => 'Most Read';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Multilingual pop-up announcement published successfully!';

  @override
  String get sesliOkumaTts => 'Read Aloud (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Preview (Test)';

  @override
  String get ceviriHatasiE => 'Translation error: e';

  @override
  String get hataE => 'Error: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Error selecting audio file: e';

  @override
  String get konumAlinamadiE => 'Failed to get location: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Repairs save sequence data.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Successfully delivered to all users.';

  @override
  String get anaSayfayaDon => 'Return to Home Page';

  @override
  String get yeniSohbetBaslat => 'Start New Chat';

  @override
  String get satis => 'SALES';

  @override
  String get vazgec => 'Cancel';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Write a punchy sentence or quote that will catch the readers\' attention.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Upgrade for an ad-free experience, exclusive episodes and more.';

  @override
  String get koleksiyonAdi => 'Collection name...';

  @override
  String get yeniYorum => 'New Comment';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Your story will become visible to readers. Do you want to continue?';

  @override
  String get kucult => 'reduce';

  @override
  String get sistemOnarildiResult => '✅ System Repaired: result[';

  @override
  String get topluSistemMesaji => 'Bulk System Message';

  @override
  String get str365Gun1Yil => '365 Days (1 Year)';

  @override
  String get burasiHenuzBaglanmadi => 'This Place is Not Connected Yet!';

  @override
  String get dileOzelTopluBildirim => 'Language-Specific Bulk Notification';

  @override
  String get mesajIcerigi => 'Message Content';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episodes you can listen to from master voice actors';

  @override
  String get ayarlarYakindaEklenecek => 'Settings will be added soon';

  @override
  String get simdiYukselt => 'UPGRADE NOW';

  @override
  String get yorumBegenisi => 'Comment Likes';

  @override
  String get oynatmaHatasiE => 'Playback error: e';

  @override
  String get gorselAfisUrlIstege => 'Image / Banner URL (Optional - Common)';

  @override
  String get hemenBaslayalim => 'Let\'s Get Started Now!';

  @override
  String get gecersizGorselUrl => '⚠️ Invalid Image URL';

  @override
  String get ileri => 'Forward';

  @override
  String get gumus => 'Silver';

  @override
  String get yazarlar => 'Authors';

  @override
  String get siteyeDon => 'Return to Site';

  @override
  String get destekYaniti => 'Support Response';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Share quotes in the discovery feed';

  @override
  String get str1HikayeBaglantisiIstege => '1. Story Link (Optional)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 streak day serial • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Automatically renewed monthly';

  @override
  String get ornIncele => 'Ex: Review';

  @override
  String get yetiskinIcerik18 => 'Adult Content (18+)';

  @override
  String get yorumunuzGonderildi => 'Your comment has been sent!';

  @override
  String get baskaBirHikayedenIlham => 'Inspired by another story';

  @override
  String get baslikVeIcerikBos => 'Title and content cannot be empty!';

  @override
  String get lutfenOnceBirDilde =>
      'Please write title and message in one language first, then auto-translate.';

  @override
  String get herkeseGonder => 'SEND TO EVERYONE';

  @override
  String get kapakFotografi => 'Cover Photo';

  @override
  String get cikar => 'INTEREST';

  @override
  String get henuzYasVerisiBulunmuyor => 'There is no age data yet.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Title (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Please enter a quote or teaser text.';

  @override
  String get mesajiniz => 'Your message...';

  @override
  String get hataOlustuE => 'Error occurred: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Notifications are being sent...';

  @override
  String get yalnizcaCodex => 'Codex only';

  @override
  String get toplulugunEnCokOkudugu =>
      'The stories the community reads and talks about the most';

  @override
  String get ortakliktanCikar => 'Exit Partnership';

  @override
  String get bolumKaydedildi => 'Episode recorded';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Access system administration, moderation, finance and showcase tools.';

  @override
  String get alintilandi => 'Quoted';

  @override
  String get dahaFazlaGor => 'See More';

  @override
  String get sihirbazlaBaslaGiris2 => 'Start with Wizard (Intro + 2 Endings)';

  @override
  String get str1Gun => '1 Day';

  @override
  String get gorselGonder => 'Send Image';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'THERE ARE NO PENDING SUBSCRIPTION APPLICATIONS.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Audio Stories & Narratives';

  @override
  String get bolumSilindi => 'Section deleted';

  @override
  String get ornHarikaHaber => 'Ex: Great News! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detail your story and share it with the world';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Discover, write and share your stories.';

  @override
  String get hikayeyiGoruntule => 'View Story';

  @override
  String get bildirimBasligi => 'Notification Title';

  @override
  String get ornYeniBolumYayinlandi =>
      'Ex: The new episode has been released, read it now! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'New shining writers of the community';

  @override
  String get silinecek => 'Will be deleted';

  @override
  String get buPaneleErismekIcin => 'You must log in to access this panel.';

  @override
  String get str2AlintiTeaserMetni => '2. Quote & Teaser Text';

  @override
  String get henuzAktifOkurVerisi => 'There is no active reader data yet.';

  @override
  String get tirnakIcineAl => '❝ Enclose it in quotes';

  @override
  String get ornBolum4 => 'Ex: Chapter 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Multilingual announcement updated!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ count user updated, repaired missing profile!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Hidden pearls with high scores waiting to be discovered';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'Trim End (Delete)';

  @override
  String get kapsamliSistemOnarimi => 'Comprehensive System Repair';

  @override
  String get romanVeyaOykuKurgusu => 'Create a novel or short story';

  @override
  String get str4GorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get henuzBolumEklenmemis => 'No chapters have been added yet.';

  @override
  String get lutfenBirAlintiVeya1 => 'Please write a quote or blurb.';

  @override
  String get teaserPaylas => 'Share Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Earning money, purchasing and responsibilities';

  @override
  String get voiceMappingsSaved => 'Voice matches recorded!';

  @override
  String get storyLinkOptional => '1. Story Link (Optional)';

  @override
  String get quoteTeaserTextTitle => '2. Quote & Teaser Text';

  @override
  String get writeCatchySentenceOrQuote =>
      'Write a punchy sentence or quote that will catch the readers\' attention.';

  @override
  String get authorNoteOptional => '3. Author\'s Note / Description (Optional)';

  @override
  String get addShortNoteOrContext =>
      'You can add a brief footnote or context.';

  @override
  String get imageAndGradientDesign => '4. Visual & Gradient Design';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Upload a custom background photo or customize color gradients.';

  @override
  String get copyrightBelongsToMe =>
      'The copyrights of this story belong to me.';

  @override
  String get matureContent18 => 'Adult Content (18+)';

  @override
  String get storyContainsMatureContent => 'This story contains adult content.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Exclusive series that you can only read on Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'The stories the community reads and talks about the most';

  @override
  String get top10ReadStories => 'Top 10 Most Read Stories';

  @override
  String get audioStoriesAndNarrations => '🎙️ Audio Stories & Narratives';

  @override
  String get episodesNarratedByMasters =>
      'Episodes you can listen to from master voice actors';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magic, adventure, school and immersive universes';

  @override
  String get newShiningAuthorsOfCommunity =>
      'New shining writers of the community';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Hidden pearls with high scores waiting to be discovered';

  @override
  String get manageAccountSecurityPreferences =>
      'Manage your account security and user preferences.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Earn money from your works, increase your author status and participate in events.';

  @override
  String get platformRulesTermsPrivacy =>
      'Platform rules, terms of use and privacy policies.';

  @override
  String get accessAdminToolsAndFinance =>
      'Access system administration, moderation, finance and showcase tools.';

  @override
  String get startNewStory => 'Start New Story';

  @override
  String get createNovelOrStoryPlot => 'Create a novel or short story';

  @override
  String get shareQuoteInExploreFeed => 'Share quotes in the discovery feed';

  @override
  String get supportReply => 'Support Response';

  @override
  String get invalidImageUrlWarning => '⚠️ Invalid Image URL';

  @override
  String get incomeHeader => 'INCOME';

  @override
  String get expenseHeader => 'GOES';

  @override
  String get salesHeader => 'SALE';

  @override
  String get bulkSystemMessage => 'Bulk System Message';

  @override
  String get sendsNotificationToAllUsers => 'Sends notification to all users.';

  @override
  String get languageSpecificBulkNotification =>
      'Language-Specific Bulk Notification';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'It sends emoji flower notifications according to the users\' device language.';

  @override
  String get updateRankings => 'Update Ranking';

  @override
  String get repairsRecordOrderData => 'Repairs save sequence data.';

  @override
  String get comprehensiveSystemRepair => 'Comprehensive System Repair';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Deletes all ghost data and syncs the counters to real data.';

  @override
  String get coverPhotoLabel => 'Cover Photo';

  @override
  String get coverPhotoDesc =>
      'Large image that will appear at the top of your profile. Recommended: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profile Photo';

  @override
  String get profilePhotoDesc =>
      'Circular avatar that will appear in your stories and comments.';

  @override
  String get silverTier => 'silver';

  @override
  String get goldTier => 'gold';

  @override
  String get payAction => 'PAY';

  @override
  String get deleteStoryPermanentlyDesc =>
      'This action cannot be undone. Your story, its chapters and characters are completely deleted.';

  @override
  String get sendAction => 'SEND';

  @override
  String get quotedLabel => 'Quoted';

  @override
  String get likesLabel => 'like';

  @override
  String get commentLikesLabel => 'Comment Likes';

  @override
  String get newReplyLabel => 'New Reply';

  @override
  String get chaptersHeader => 'SECTIONS';

  @override
  String get appearanceHeader => 'VIEW';

  @override
  String get libraryNav => 'library';

  @override
  String get evetOkumaEkraninda => 'Yes! On the reading screen';

  @override
  String get epikDunyalar => 'Epic Worlds';

  @override
  String get kaldiginYerdenDevamEt => 'Continue Where You Left Off';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Time was an illusion; We were two souls lost in that illusion.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'To edit pricing settings, you must first have published a paid original work from the author portal.';

  @override
  String get danAlmakGerekebilirVeya =>
      'You may need to get it from or simply MainScreen';

  @override
  String get sifremiUnuttum => 'Forgot my password?';

  @override
  String get kalbimeDanisirim => 'I consult my heart';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World is a special section that allows you to detail the universe of a story. It has three tabs:\\n\\n• Characters: Profiles, characteristics and relationships of the characters in the story.\\n• World & Dictionary: Terms, places and concepts specific to the story.\\n• Timeline: Chronological order of events in the story.\\n\\nOn the story detail page.';

  @override
  String get tartismaCodex => 'Discussion - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Chapter';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Authorship badge error: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'PERFORMANCE METRICS';

  @override
  String get hikayeDiliniSecin => 'Choose story language';

  @override
  String get maceraVeKesif => 'Adventure and exploration';

  @override
  String get baglanmadi => 'Not connected!';

  @override
  String get islemIptalEdildi => 'The transaction has been cancelled.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store Secure Payment';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registered User';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'The end time must be ahead of the start!';

  @override
  String get kuslar => 'birds';

  @override
  String get ispanya => 'Spain';

  @override
  String get ctrOrani => 'CTR Rate';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'IT WAS FAST';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Unlock with $coinCost Coins';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Added: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Background message handler error: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Bulk Purchase Discount (Entire Book)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empathy and compassion';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Insufficient funds or an error has occurred.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Make this section only for your subscribers.';

  @override
  String get codexCoinPackage => 'Codex Coin Package';

  @override
  String get muzikZatenCaliyor => 'The music is already playing.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Sales Reports';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'Go to Profile > Settings > Language to switch between Turkish, English, and other supported languages.';

  @override
  String get hakkimizda => 'About us';

  @override
  String get kategori => 'Category';

  @override
  String get guvendigimInsanlaraSorarim => 'I ask people I trust';

  @override
  String get kalpCarpintisi => 'Heart Palpitations';

  @override
  String get sistemTemaAyarlari => 'System & Theme Settings';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Speed';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Coins';
  }

  @override
  String get butonuylaErisebilirsiniz => 'You can access it with the button.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'If you do not see the email in your inbox, please check your **Spam** folder.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg ago';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Which weapon would you choose in battle?';

  @override
  String get insanSesiniOnPlana => 'Brings the human voice to the fore';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'To create your first story';

  @override
  String get aylikAbonelik => 'monthly subscription';

  @override
  String get gonderiniYenidenPaylasti => '] reshared your post.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Popular Stream Error: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistics & Performance';

  @override
  String get butonunuKullanin => 'Use the button.';

  @override
  String get morRuya => 'Purple Dream';

  @override
  String get ruyalarindaNeGorursun => 'What do you see in your dreams?';

  @override
  String get liderBenYonetirim => 'Leader — I lead';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Become the Author\'s Angel Investor';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins credited to your account automatically every month.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'You can access your notifications from the bell icon in the top bar. You will receive notifications of events such as new followers, episode likes, comments and matches.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Start writing your chapters by choosing one of the formats. You can format your text with the advanced rich text editor.';

  @override
  String get baskalariniKorumayaCalisirim => 'I try to protect others';

  @override
  String get hikayeninBuKisminiHenuz =>
      'You haven\'t written this part of the story yet...';

  @override
  String get digerBelirtilmemis => 'Other / Unspecified';

  @override
  String get hikayeTamamlandiMi => 'Is the Story Complete?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Error fetching profile: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'You can permanently delete your account from Profile > Settings > Account Management. Password verification is required for deletion. This action is irreversible and all your stories, comments and data will be permanently deleted.';

  @override
  String get abonelikBasarili => 'Subscription successful!';

  @override
  String get esi => 'wife';

  @override
  String get sirlar => 'secrets';

  @override
  String get enKaliteliGorunumIcin =>
      'For the best quality view, we recommend choosing an image with a 1:1 ratio (Square) and at least 1080x1080px in size.';

  @override
  String get rusca => '🇷🇺 Russian (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Brief Description (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Ten seconds until takeoff. I didn\'t look back until the world became a little blue dot below. We were the last people alive.';

  @override
  String get ogle => 'noon';

  @override
  String get eserUcretlendirmesi => 'Work Pricing';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays days';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NOT CONNECTED TO ANYWHERE (Tap to select)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administration Panel';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'The verification email has been sent again. Please check your inbox.';

  @override
  String get yeniProfilCercevenAktif => 'Your new profile frame is active!';

  @override
  String get karanlikOrmanaDogruKossun => 'Let him run towards the dark forest';

  @override
  String get yasSiniri => 'Age Limit';

  @override
  String get kategori1 => 'CATEGORY *';

  @override
  String get seftali => '🍑 Peach';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'successful';

  @override
  String get ispanyolcaEs => 'Spanish (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'All ads are removed, uninterrupted reading experience.';

  @override
  String get ortalamaOkunmaHikaye => 'AVERAGE READS / STORIES';

  @override
  String get derinSulardaGecenBir => 'A struggle for survival in deep waters.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Delete from History';

  @override
  String get sosyalMedyaBaglantilar => 'Social Media & Links';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle is live! Start reading now.';
  }

  @override
  String get userProfileSynced => '👤 User profile synced';

  @override
  String get kapakResmi => 'COVER IMAGE';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profile - Codex';
  }

  @override
  String get yazili => 'written';

  @override
  String get tartismaKonusu => 'Topic of Discussion';

  @override
  String get googlePlayUzerinden => 'via Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Listen from $widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Bulk Discount';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragraphs.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Story Title';

  @override
  String get hizSpeed => 'Speed';

  @override
  String get yeniMesajYaz => 'Write New Message';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'I\'m sorry, everyone makes mistakes';

  @override
  String get topluBildirimGonder => 'SEND MASS NOTIFICATION';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Mysterious Island: First Step';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Notification permission granted!';

  @override
  String get magarayaSaklan => 'hide in the cave';

  @override
  String get arabic1 => 'Arabic';

  @override
  String get kitapOkurArastirmaYaparim => 'I read books and do research.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Coins / Chapter';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) Views';
  }

  @override
  String get earnedcoins => 'earnedCoins';

  @override
  String get birHikayeninDetaySayfasinda => 'On the detail page of a story';

  @override
  String get arkadaslarimlaVakitGeciririm => 'I spend time with my friends';

  @override
  String get geriBildirimlerIletisim => 'Feedback & Contact';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Monthly Subscription Fee (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Bulk notification deletion error (some may have already been deleted): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'You can create a new story by clicking the button. Add title, cover image, category, tags and character information to your story. Then';

  @override
  String get satinAlmalarGeriYukleniyor => 'Restoring purchases...';

  @override
  String get bolumlerHalinde => 'in sections';

  @override
  String get okumaEkranininAltKismindaki =>
      'You can comment on the episode by clicking on the comment icon at the bottom of the reading screen. You can also select a paragraph in the text and leave an inline comment directly to that section.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Error syncing user profile: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Silent sync stats error: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Weekly Leaderboard';

  @override
  String get toplamBegeni => 'Total Likes';

  @override
  String get okuyucuSeviyeGruplariRpg => 'READER LEVEL GROUPS (RPG)';

  @override
  String get ingilizceEn => 'English (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'With an invention that changed the world';

  @override
  String get mutluDonus => 'Happy Return';

  @override
  String get terkSayisi => 'Number of Dropouts';

  @override
  String get karanlikSular => 'Dark Waters';

  @override
  String get studyoMikseri => 'Studio Mixer';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi => 'Story published successfully!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Are You Ready to Read?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Add co-authors with whom you can write or edit your story.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Username changes are restricted. After $days you can choose a new name.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'I became ]! Which character are you? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'When I stood on the last edge of the universe, there was nothing left to look back on.';

  @override
  String get kitaplar => 'BOOKS';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 User profile cached: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin is an in-app virtual currency. You can earn in the following ways:\\n\\n• Daily login\\n• Reading stories\\n• Commenting\\n• Earning achievement badges\\n• Ranking high on the leaderboard\\n\\nAlso Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'You can send a coin tip to the author by clicking the icon. It\'s a great way to support the author.';

  @override
  String get tumVerileriToplarim => 'I collect all data';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match is a social feature that lets you match with other readers with similar reading tastes. You can like or pass other users with the Tinder-like swipe interface. If there is a mutual like, you will be matched and you can start a chat directly. You can specify your preferred genre and language criteria with filter settings.';

  @override
  String get populer => 'POPULAR';

  @override
  String get dunya => 'world';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'You have not added a reader decision yet.\\nYou can add a maximum of 2 different ways.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Could not create AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Subscription is managed through Google Play. It will automatically renew unless canceled at least 24 hours before the expiration date.';

  @override
  String get buyu => 'magic';

  @override
  String get yuksekOnemliBildirimler => 'High Important Notifications';

  @override
  String get isimsiz => 'Untitled';

  @override
  String get belcika => 'Belgium';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Pricing updated successfully! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Choose Gradient Color';

  @override
  String get yazardanOzel => '📖 Special from the author';

  @override
  String get ozelLinkUrlHttps => 'Custom Link URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ System Repaired: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'I will take action immediately';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Story Search Error: $e';
  }

  @override
  String get bildirim => 'notification';

  @override
  String get hayattaEnOnemliDegerin =>
      'What is your most important value in life?';

  @override
  String get buBolumSadeceYazarin =>
      'This section is exclusive to the author\'s subscribers only. You must subscribe to the author to read it.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] replied to the comment: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'icon in the reading screen to send a coin tip to the author. It\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'The email has not been verified yet. Please click the link in your inbox.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'List and manage users you have blocked.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'I couldn\'t take my eyes off him. It was just the two of us in the rain and it was like time had stopped.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio is a professional tool that allows you to record your story with audio. You can record audio, pause it, add markers, adjust the speed and edit your recording. Recorded sounds can be added to parts of your story as voice narration.';

  @override
  String get sifirlamaMailiGonderilemedi => 'Failed to send reset email:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Error: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'Done!';

  @override
  String get instagramKullaniciAdi => 'Instagram Username';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail also verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Message received in background: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Chat creation error: No user data found';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- birthDate=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Just Audio plugin not found: $e';
  }

  @override
  String get profildekiKanalAdi => 'Channel Name in Profile';

  @override
  String get yonet => 'Manage';

  @override
  String get yazarAdiVeyaKullanici => 'Enter author name or username';

  @override
  String get hikayeAyarlariMetaVerileri => 'Story Settings & Metadata';

  @override
  String get toplulukGundemi => 'Community Agenda';

  @override
  String get userProfileSynced1 => '✅ User profile synced';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Argument Search Error: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'If your story is complete, turn this option on.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'rookie';

  @override
  String get baslangicSecildiIlerletip => 'Start selected. advance';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Once you confirm, the specified amount will be deducted from your wallet. Your support reaches the author directly!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Music service unavailable - skipped.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Input file not found: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'You already have a channel. You can only create one channel.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ MOST ACTIVE USERS & READING TIME';

  @override
  String get toplamBolum => 'TOTAL SECTION';

  @override
  String get emailAdresineBirDogrulama =>
      'We have sent a verification link to email. Please check your inbox (and spam) and click on the link.';

  @override
  String get isiHaritasi => 'Heatmap';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'In interactive stories, readers determine the course of the story with the choices they make.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Authors can convert some of the coin income from their locked sections into real money. You can see your gross earnings, tax deductions, and net earnings on your wallet screen. You can create a withdrawal request when you reach the minimum amount.';

  @override
  String get favoriRepligimOldu => 'It became my favorite line';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Announcement Text ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Coins';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Read thousands of original stories, write your own world, and interact with a large community of readers.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin ago';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Error user profile: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'What is your first reaction when you encounter a danger?';

  @override
  String get maincharacters => 'mainCharacters';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ CITY AND COUNTRY DISTRIBUTION';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Access all administrative tools including statistics, sales, withdrawal requests, author confirmations, storefront and system settings.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Words — diplomacy is the best weapon';

  @override
  String get barisGetirenBirLider => 'As a leader who brings peace';

  @override
  String get abonelikBasvurulari => 'Subscription Applications';

  @override
  String get icerikBos => 'Content is empty...';

  @override
  String get silver => 'SILVER';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'FINANCIAL INCOME PIPELINE';

  @override
  String get emojiEkleHizliDokun => 'Add Emoji (Quick Tap):';

  @override
  String get ortalamaBegeniHikaye => 'AVERAGE LIKES / STORIES';

  @override
  String get murdum => '🌙 Plum';

  @override
  String get epostamiDogruladim => 'I Verified My Email';

  @override
  String get buEserUcretsizdirGelir =>
      'This work is free. In order to see revenue statistics, you must make the product premium / paid from the settings panel.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Unlock all chapters for $price coins? (20% discount!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Failed to fetch user counter in CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'UNDER REVIEW';

  @override
  String get premiumUyeliginizAktif => 'Your premium membership is active!';

  @override
  String get enPopuler => 'Most Popular';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Contact Us';

  @override
  String get sesiTakipEt => 'follow the voice';

  @override
  String get startingCharacterSession => '🤖 Starting Character Session...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profile loading error: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'You can chat one-on-one with other users via in-app messaging. You can also participate in group chats by joining community channels. Channels are organized around specific topics.';

  @override
  String get yeniKesifler => '✨ New Discoveries';

  @override
  String get okumaAlaniGenisligi => 'Reading Area Width';

  @override
  String kesfetHatasiE(Object e) {
    return 'Discover Error: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'The Leaderboard ranks authors according to various metrics:\\n\\n• Word count\\n• Number of works\\n• Number of readings\\n• Number of chapters\\n• Review score\\n• Number of comments\\n• Number of followers\\n\\nYou can filter by selecting different metrics. The top 3 users are specially featured on the podium.';

  @override
  String get bolumBasinaUcret => 'Price per Episode';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays days ago';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Become a Supporter with Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style Comments';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Warning: Writing branching stories takes serious focus and planning. It is a very difficult species. Recommended only for experienced writers.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'You can turn on the Reading Aloud mode by clicking the speaker icon in the toolbar on the reading screen. The app reads the section out loud to you. You can adjust the reading speed and volume. Your progress is automatically saved.';

  @override
  String get kategoriOlustur => 'Create Category';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium subscription product not found';

  @override
  String get buOzellikSuAn =>
      'This feature is currently disabled by the administrator.';

  @override
  String get premiumBenefits => 'Premium Benefits';

  @override
  String get katiliSimdiAnladim => 'I understand the killer now';

  @override
  String get gemiSeniFarkEtti =>
      'The ship noticed you! You reunited with your family and home safely.';

  @override
  String get onceki => 'Previous';

  @override
  String get satirAraligi => 'Line Spacing';

  @override
  String get str0Bolum => '] ?? 0 Section';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'You can update your username, biography, profile and cover photo by clicking the button.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Initialization error: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Purchases could not be restored: $e';
  }

  @override
  String get guncellendi => 'Updated';

  @override
  String get ozetBlurb => 'SUMMARY / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'There are no active or registered announcements yet';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI allows you to have AI-powered chat with story characters. The AI ​​model works directly on your device (Codex AI 2B), does not require internet and your data does not leave your device. You can access the character chat from the story detail page.';

  @override
  String get gencKizEdebiyati => 'Young Girls Literature';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Audio Section: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'See All >';

  @override
  String get bilgiler => 'INFORMATION';

  @override
  String get aksam => 'evening';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Enter your email address to receive a password reset link.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Chapters ($count.length)';
  }

  @override
  String get bilinmiyor => 'UNKNOWN';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Examine your readership, interactions, and your story\'s growth chart.';

  @override
  String get kaydirarakHikayeKesfet => 'Discover Stories by Swiping';

  @override
  String get dil => 'LANGUAGE *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Audio setup error: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Aesthetic Reading Themes';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] commented on his post: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'The Digital World of Literature and Imagination';

  @override
  String get vitrinIcerik => 'SHOWCASE & CONTENT';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Audio Episode: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MANAGEMENT MENU';

  @override
  String get ozelKoleksiyonlar => 'Special Collections';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Type a tag and Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Badge reset error: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - New Chapter!';
  }

  @override
  String get characterThoughts => 'CHARACTER THOUGHTS';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. CHAPTER';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Discussion - Codex';
  }

  @override
  String get fiyatUsd => 'Price (\$ USD)';

  @override
  String get gunBatimi => 'sunset';

  @override
  String get netKazanc => 'Net Earnings';

  @override
  String get onceAnalizEderim => 'I analyze first';

  @override
  String get kapiCalma => 'Door Knocking';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'When all the doors were closed, stars began to shine through the windows.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Age 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Track your balance and manage your payment requests.';

  @override
  String get kapagiDegistir => 'Replace Cover';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple Login Error: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Error saving complete profile: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Special Advantages for Subscribers:';

  @override
  String get cinsiyetDagilimi => 'GENDER DISTRIBUTION';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Special Boss Badge that shines in comments and profile';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Player dispose error: $e';
  }

  @override
  String get youCanCreateReading =>
      'You can create reading lists from your profile or the Explore section. Build themed collections to share with other users (e.g.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Editor loading error: $e';
  }

  @override
  String get yazarStudyosu => 'Writer Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Learn about how your data is processed.';

  @override
  String get yoneticiPaneliCodex => 'Admin Panel - Codex';

  @override
  String get aliciBulunamadi => 'Buyer not found';

  @override
  String get buHikayeyiVeDiger =>
      'To read this story and other chapters, please log in to your Codex account.';

  @override
  String get hikayeSayfasindaki => '👑 On the story page';

  @override
  String get epostaniziDogrulayin => 'Verify Your Email';

  @override
  String get yanitAlinamadi => 'No response received.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Sharing error: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Manage Subscription Settings';

  @override
  String bolumI1(Object i) {
    return 'Section $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'The chat engine failed to start. Please try again by closing and opening the application.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium provides the following benefits with a monthly subscription:\\n\\n• Ad-free experience\\n• 45 Codex Coins every month\\n• Special premium badge on your profile and comments\\n\\nSubscription is managed through Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Insufficient Codex Coin balance.';

  @override
  String get bolumdekiDigerOkurlar => 'Other Readers in the Section';

  @override
  String get kategorisiz => 'Uncategorized';

  @override
  String get yasGruplari => 'AGE GROUPS';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Monthly Subscription Fee (Codex Coin):';

  @override
  String get isaret => 'sign';

  @override
  String get parazitFiltresi => 'Noise Filter';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraph #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Balanced Flow';

  @override
  String get okumaEkranindaBirMetin =>
      'On the reading screen, select a piece of text by long-pressing it, then';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'You can save the story to your device by clicking the download button on the story detail page. Downloaded stories can be read without an internet connection. You can access all the stories you have downloaded from the Library > Downloads tab.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Follow Stream Error: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'I analyze the situation and try to understand why';

  @override
  String get ilkYorumuSenYaz => 'Be the first to comment! ✨';

  @override
  String get erisimi => 'access';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Auth status check error: $e';
  }

  @override
  String get eBasin => 'Press .';

  @override
  String get kaydetVeUygula => 'SAVE AND APPLY';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Comment';
  }

  @override
  String get biyografiHakkimda => 'Biography / About Me';

  @override
  String get kararlilikVeGuc => 'Determination and strength';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Support the story at an early stage and get special privileges!';

  @override
  String get characteranalysis => 'characterAnalysis';

  @override
  String get edebiEstetikYaziTipleri => 'Literary & Aesthetic Fonts';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragraphs.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minutes / User';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spanish (Español)';

  @override
  String get pasif => 'PASSIVE';

  @override
  String get studyodanCik => 'Leave the Studio?';

  @override
  String get hedefKitleyiSecin => 'Choose target audience';

  @override
  String get yuzlesirimDogrudanKonusurum => 'I confront, I speak directly';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($stories.length Result)';
  }

  @override
  String get takipEdiliyor => 'BEING FOLLOWED';

  @override
  String get premiumAvantajlari => 'Premium Benefits';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'You can start writing immediately by touching the places we marked!';

  @override
  String get isminiSuAnGeri => 'You can get your name back right now.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) Likes';
  }

  @override
  String get henuzYeniBirAktivite => 'There are no new activities yet.';

  @override
  String get str3544Yas => '35 - 44 Years';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Publishing your chapters regularly and responding to your readers\' comments increases your story\'s discovery rate by 60%.';

  @override
  String get gecersizDugum => 'Invalid Node!';

  @override
  String get okuyucuSayfasi => 'Reader Page';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll error: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Rename Category';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Resend Verification Email';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'll be directed to the Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'The admin panel is only available to system administrators. You do not have permission to access this page.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Error Fetching User Posts: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 years ago';
  }

  @override
  String get paragraphindex => 'paragraphIndex';

  @override
  String get yeniPaketEkle => 'Add New Package';

  @override
  String get coin => 'Coin';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Watch & listen to the most striking quotes and audio trailers of the stories in reels format.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName published a new story: $storyTitle';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'System Management & Control Station';

  @override
  String get hikayeBulunamadi => 'No story found.';

  @override
  String get italyancaIt => 'Italian (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Revenue Tip: Your conversion rate is $conversionRate.toStringAsFixed(1)%! Consider adjusting chapter pricing from 5 to 8 Coins to boost net income by nearly 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Type character name and Enter';

  @override
  String get arapca => '🇸🇦 Arabic (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Do you want to unlock all chapters with $price coins? (20% off!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Writing Studio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Could not create password: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Coin / Chapter';
  }

  @override
  String get bildirimlerCodex => 'Notifications - Codex';

  @override
  String get okumaModuTercihi => 'READING MODE PREFERENCE';

  @override
  String get ilkBolumeTiklaVe =>
      'Click on the first chapter and start telling your story.';

  @override
  String get istatistik => 'STATISTICS';

  @override
  String get suresiDoldu => 'EXPIRED';

  @override
  String get epostaGonder => 'Send Email';

  @override
  String get newProfileFrameUnlocked => 'New profile frame unlocked!';

  @override
  String get coinMagazasiCodex => 'Coin Store - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length added to collection';
  }

  @override
  String get sistemDuyurusu => 'System Announcement';

  @override
  String get hikayeOzeti => 'STORY SUMMARY';

  @override
  String get spirituel => 'spiritual';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins are automatically added to your account every month.';

  @override
  String get henuzCody => 'Cody yet';

  @override
  String get sagUstMenudekiCekmece =>
      'From the drawer menu in the top right menu';

  @override
  String get oGeceSokakLambalari =>
      'The street lights never went out that night. But the darkness was sharper than ever. I didn\'t know what was waiting for me...';

  @override
  String get ingilizceEnglish => '🇬🇧 English';

  @override
  String get goToProfileSettings1 =>
      'Go to Profile > Settings > Account Management to permanently delete your account. Password verification is required. This action cannot be undone and will permanently remove all your stories, comments, and data.';

  @override
  String get birDildeYazinTek =>
      'Write in one language and it will be automatically translated into all languages with one click.';

  @override
  String get yourPremiumMembershipIs => 'Your premium membership is active!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Profile picture selection error: $e';
  }

  @override
  String get editorunSeckileri => 'Editor\'s Picks';

  @override
  String get begeniOrani => 'Like Rate';

  @override
  String get someChaptersInOriginal =>
      'Some chapters in Original series stories may be locked. You can unlock them by spending coins. When you tap a locked chapter, the required coin amount is displayed. If you don\\\'t';

  @override
  String get kaderiniSec => 'CHOOSE YOUR DESTINY';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Notification save error: $e';
  }

  @override
  String get yazarBulunamadi => 'Author not found.';

  @override
  String get diplomatikBirSekildeCozum =>
      'I will find a solution diplomatically';

  @override
  String userProfileSyncError(Object e) {
    return '❌ User profile sync error: $e';
  }

  @override
  String get hizliEmojiEkle => 'Add Quick Emoji:';

  @override
  String get latestversion => 'latestVersion';

  @override
  String get buKanalUygulamaIci => 'This channel is for in-app alerts.';

  @override
  String get kilicDogrudanVeGuclu => 'Sword — direct and powerful';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Error loading user profile: $e';
  }

  @override
  String get suresiz => 'Indefinitely';

  @override
  String get duyurular => 'ANNOUNCEMENTS';

  @override
  String get bilinmeyenYazar => 'Unknown Author';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'You can create reading lists from your profile page or the Explore section. You can prepare thematic lists and share them with other users (e.g.';

  @override
  String get gizliSehir => 'Secret City';

  @override
  String get toUpdateYourUsername =>
      'to update your username, bio, profile photo, and cover image.';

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
      'Strange sounds coming from the trees scare you. What will you do?';

  @override
  String get kesfetCodex => 'Discover - Codex';

  @override
  String get cevriliyor => 'Translating...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Coins';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Price ($currencySym)';
  }

  @override
  String get grossCoins => 'gross coins';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Verifique o spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'A peaceful life with loved ones';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'Platform Share (30%)';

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
  String get issizSahil => 'Deserted Shore';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Paper';

  @override
  String get ozetHizliAksiyon => 'Summary & Fast Action';

  @override
  String get profilEkraninizda => 'On your profile screen';

  @override
  String get enCokBegeniAlan => 'MOST LIKED AUTHORS';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'Bulk Message';

  @override
  String get ask => '#love';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Manage - Codex';
  }

  @override
  String get silindi => ']!) (Deleted)';

  @override
  String get etkilesim => 'INTERACTION';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'You do not have a published story. Cody also independently';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'You can invite any author you want by using the button.';

  @override
  String get platformOzeti => 'PLATFORM SUMMARY';

  @override
  String get sessizOkumaOdasiSilent => 'Silent Reading Room (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hello, I\'m $characterName. This is my voice.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'You can change the application language between Turkish, English or other supported languages in the Profile > Settings > Language section.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 Day Reading Chart';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'Russian (RU)';

  @override
  String get str2534Yas => '25 - 34 Years';

  @override
  String get sikSorulanSorular => 'Frequently Asked Questions';

  @override
  String get sicakKumlarVeUcsuz =>
      'Warm sands and endless sea... There is a silhouette on the horizon.';

  @override
  String get toplamOkunma => 'Total Reads';

  @override
  String genderprofiledata(Object profileData) {
    return '- gender=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'To subscribe to the author, please subscribe via the Codex mobile application.';

  @override
  String get tiktokKullaniciAdi => 'TikTok Username';

  @override
  String get kapali => 'Closed';

  @override
  String get kapakResmiIcin169 =>
      'For the cover image, it is recommended that you choose a high resolution image with a 16:9 ratio (Widescreen) (Ex: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Female)';

  @override
  String get esyazar => 'Co-Author';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Failed to update user counter in CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'On your profile screen, tap';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Streaming Recommendation: %$completionRate of readers read the book to the end. You can strengthen the cliffhanger (curiosity element) rates in the first chapters.';
  }

  @override
  String get yeniEklenenler => 'Newly Added';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Authors can convert a share of coin revenue from their locked chapters into real money. In your Wallet screen, you can see your gross earnings, tax deductions, and net earnings. Once you reach the minimum threshold, you can submit a withdrawal request.';

  @override
  String get enCokYorumAlan => 'AUTHORS WITH THE MOST COMMENTS';

  @override
  String get abonelik => 'SUBSCRIPTION';

  @override
  String get tekrarGonderSecondss => 'Resend (secondss)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Secure Payment (StoreKit)';

  @override
  String get cince => '🇨🇳 Chinese (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Congratulations! You have become the official Angel Investor of $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Login to Read';

  @override
  String get yayindanAl => 'Retrieve';

  @override
  String get oglu => 'son';

  @override
  String get stratejikOyunlarOynarim => 'I play strategic games';

  @override
  String tokenHatasiE(Object e) {
    return 'Token error: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Choose a different voice for each character. During TTS reading, dialogues will be automatically read with the paired voice.';

  @override
  String get kizi => 'daughter';

  @override
  String get hazirDegradeTemalari => 'Ready Gradient Themes';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length paragraph';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Library operation error: $e';
  }

  @override
  String get ayarlarCodex => 'Settings - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Increase your net income by 60% by increasing';

  @override
  String get telifSecin => 'Select copyright';

  @override
  String get anaKategori => 'Main Category';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Example: 1 week early access to new episodes, the right to name the character...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Exchange rate withdrawal error: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Platform error (music): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: initialization timed out after 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Use the option. The users you have blocked can be managed in Settings > Blocked Users.';

  @override
  String get okunmaOrani => 'Read Rate';

  @override
  String get brutKazanc => 'Gross Earnings';

  @override
  String get amerikaBirlesikDevletleri => 'United States';

  @override
  String get kullaniciAdinizi2Haftada =>
      'You can change your username every 2 weeks. You can get your old name back within 2 weeks.';

  @override
  String get cormorantGaramond => 'Cormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Notification service error: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Email verified successfully!';

  @override
  String get kufur2 => 'swearing2';

  @override
  String get telifHakki => 'COPYRIGHT';

  @override
  String get konumSehir => 'Location / City';

  @override
  String get gorselYuklenemedi => 'Image Failed to Load';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'No episodes released or recorded yet';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: check requirements failed or timed out: $e';
  }

  @override
  String get tartismalarCodex => 'Discussions - Codex';

  @override
  String get yazarlikAraclari => 'WRITING TOOLS';

  @override
  String get kapi => 'door';

  @override
  String get birArkadasinSeniHayal =>
      'A friend disappointed you. Whatever you do?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Write 2 different endings depending on the reader\'s choice.';

  @override
  String get coinSales => 'Coin & Sales';

  @override
  String get ucretsizEser => 'Free Work';

  @override
  String hataOlustuE1(Object e) {
    return 'Error occurred: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'See you again later! 👋';

  @override
  String get iletisim => 'Contact';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Photo upload error: $e';
  }

  @override
  String get telifHakkiLisansi => 'Copyright License';

  @override
  String get muzikBittiVeDurdu => 'The music ended and stopped.';

  @override
  String get altMenudeki => 'In the submenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Unknown User';

  @override
  String get seninleEtkilesimeGecti => 'interacted with you';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATE: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 Years';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'You can add the story to your library by clicking the button. Your library consists of two parts: Reading List (stories you\'ve saved) and Downloads (stories you\'ve downloaded for offline reading).';

  @override
  String get paraCekmeTalepleri => 'Withdrawal Requests';

  @override
  String get silver1 => 'Silver';

  @override
  String get basliksiz => 'UNTITLED';

  @override
  String get enCokBegenilenler => 'MOST LIKED';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Store error: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promotions';

  @override
  String get ortakYazarAraEkle => 'Search & Add Co-Authors';

  @override
  String get yazarlikStudyosu => 'Writing Studio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'I will try to resolve the situation diplomatically.';

  @override
  String get ozelLinkBasligi => 'Custom Link Title';

  @override
  String get okuyucuReaksiyonlariDuygu => 'READER REACTIONS (EMOTION)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profile init error: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'The sponsorship process could not be completed. There may be insufficient funds.';

  @override
  String get hikayeyiYayinla => 'Publish the Story';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stop error: $e';
  }

  @override
  String get yazarTavsiyesi => 'Author Recommendation';

  @override
  String get henuzBirOrtakYazar => 'No co-authors have been added yet.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Subscription is managed through the App Store. It will automatically renew unless canceled at least 24 hours before the expiration date.';

  @override
  String get maraton => 'marathon';

  @override
  String get characterdescription => 'characterDescription';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Should the character enter the old castle or escape into the forest?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Start the conversation by sending the first message!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Immersive mystery & thriller stories before sleep';

  @override
  String get yayinlananHikayeler => 'Published Stories';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Step $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Use the option. Your quote will be created as a stylish visual with the story cover and you can share it on social media.';

  @override
  String get cokDilliDuyuruSistemi => 'Multilingual Announcement System';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Take your reading experience to the next level';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Story • $fmt(followers) Followers';
  }

  @override
  String get hizliAtlanan => '⚡ Quick Skip';

  @override
  String get profilCodex => 'Profile - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Aesthetic Reading Themes & Pastel Modes';

  @override
  String usernameprofiledata(Object profileData) {
    return '- username=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Work Pricing Settings';

  @override
  String get askinBinbirTonu => 'A Thousand Shades of Love';

  @override
  String get fransizcaFr => 'French (FR)';

  @override
  String get kaldir => 'Remove';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Option A';

  @override
  String get incele => 'Review';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Discussions are a forum area where community members can post about stories or general topics. You can create posts, comment, like and join others\' posts.';

  @override
  String get haftaninEnIyileri => 'BEST OF THE WEEK';

  @override
  String get acikTema => 'Open Theme';

  @override
  String get turkiye => 'Turkey';

  @override
  String get sesli => 'LOUD';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'You thought you were trapped, but you found yourself in an advanced underground city...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Most Active: Evening';

  @override
  String get gezinmekIcinYonTuslari => 'Arrow Keys / Spacebar to Navigate';

  @override
  String get narrationBasariylaYuklendi => 'Narration successfully uploaded!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Image selection error: $e';
  }

  @override
  String get topluSistemMesaji1 => 'BULK SYSTEM MESSAGE';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragraphs.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Config listening error: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Marker added: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning Loading Scaffold';

  @override
  String get kullaniciDilDagilimi => '🌐 USER LANGUAGE DISTRIBUTION';

  @override
  String get hikayeninBirSonrakiBolumunde => 'What happens next in the story?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'You can join the author subscription system and submit your application to get support from your readers. Your application will be reviewed by administrators.';

  @override
  String get bagimsizCody => 'Independent Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Location error: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'There is no section published for the heat map yet.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'The password reset link has been sent to email. Check your inbox and spam folder.';

  @override
  String get yazmayaDevamEtmekIcin => 'Click to continue writing';

  @override
  String get yorumunuBegendi => ' liked your comment.';

  @override
  String get studyoAraclari => 'Studio Tools';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Darkness is coming, you must be prepared.';

  @override
  String get turkce => '🇹🇷 Turkish';

  @override
  String get yeniKoleksiyonOlustur => 'Create New Collection';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Congratulations! You found the lost treasure deep in the forest and became rich.';

  @override
  String get yazarAbonesi => 'AUTHOR SUBSCRIBER';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Go to the profile page of the user you want to block and from the menu';

  @override
  String get ozelLinkUrl => 'Custom Link URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Library check error: $e';
  }

  @override
  String get str1Bolum1 => 'Part 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Failed to initialize Firebase - Skipping Auth';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] quoted your post: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Mediator — may everyone be happy';

  @override
  String get turkceAhmetemel => 'Turkish (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex terms of use and community guidelines.';

  @override
  String get coinGelir => 'Coin & Income';

  @override
  String get devamEtmekIcinRecord => 'Record\\to continue.';

  @override
  String get hazirlaniyor => 'Getting ready...';

  @override
  String get moderasyonBasvuru => 'MODERATION & APPLICATION';

  @override
  String get codexAiLetsYou =>
      'Codex AI lets you chat with story characters using artificial intelligence. The AI ​​model (Codex AI 2B) runs entirely on your device, requires no internet, and your data never leaves your phone. Access character chat from the story detail page.';

  @override
  String get iniKesfet => 'Discover';

  @override
  String get platformIstatistikleri => 'Platform Statistics';

  @override
  String get charactername => 'characterName';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Permanently delete your account. This action cannot be undone.';

  @override
  String get sadeceAbonelerIcin => 'For Subscribers Only';

  @override
  String get buyuBilgiGuctur => 'Magic — knowledge is power';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Some chapters in the Original series stories may be locked. You can open these sections by spending coins. When you click on a locked section, the required amount of coins is shown. If you don\'t have enough funds, visit Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interests & Genres';

  @override
  String get ozelAbonelikSistemiIle =>
      'Start earning income with a special subscription system.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Created with Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Total $sortedEntries.length Different Language';
  }

  @override
  String get firstappearance => 'firstAppearance';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspiring the crowds';

  @override
  String get toplamOkunma1 => 'TOTAL READS';

  @override
  String get secenekEklenmemisYolKesik => 'No Options Added (Dead End)';

  @override
  String get oGeceSokakLambalari1 =>
      'The street lights never went out that night. But the darkness was sharper than ever.';

  @override
  String get ask1 => 'love';

  @override
  String get hikayenizeCarpiciBirIsim => 'Give your story a striking name';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'SPECIAL MESSAGE FOR $userName';
  }

  @override
  String get henuzBirBolumYok => 'There are no chapters yet';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Messages - Codex';

  @override
  String get kullaniciAdiHandle => 'Username (@handle)';

  @override
  String get appStoreUzerinden => 'via App Store';

  @override
  String get anaKarakterler => 'MAIN CHARACTERS';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'The author will write the next chapter according to the option with the most votes! ($poll.totalVotes votes cast)';
  }

  @override
  String get efektlerUygulaniyor => 'Effects are applied...';

  @override
  String get muzikManuelOlarakDurduruldu => 'The music was stopped manually.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Write a short description that will attract readers. This is the showcase text for your story...';

  @override
  String get hikayeTaslagaAlindi => 'Story drafted';

  @override
  String hataEmessage(Object e) {
    return 'Error: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Engine failed to start)';

  @override
  String get icgudumeGuvenirim => 'I trust my instinct';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Unlock with $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'FROM THE MIND OF THE HERO';

  @override
  String get enCokOkunanlar => 'MOST READ';

  @override
  String get birKullanici => 'a user';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Yes! As an author, you can add voice notes to your chapters. Readers can listen to the author\'s voice note while reading the chapter. This feature strengthens the reader-writer bond.';

  @override
  String get fransizcaFrancais => '🇫🇷 French (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Config load error: $e';
  }

  @override
  String get populerYazarlar => 'Popular Authors';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Write new fiction, direct chapters, and grow your readership.';

  @override
  String yorumHatasiE(Object e) {
    return 'Comment error: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Passionate loves, unforgettable encounters and intense emotions';

  @override
  String get premiumOnly => 'Premium Only';

  @override
  String get seniEnIyiTanimlayan => 'Which feature defines you best?';

  @override
  String get uyeliginizAktif => 'Your Membership is Active';

  @override
  String get cografiKonum => 'GEOGRAPHICAL LOCATION';

  @override
  String get kararNoktasi => 'DECISION POINT';

  @override
  String get example1WeekEarly =>
      'Example: 1 week early access to chapters, character naming rights...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Use the left panel to start messaging or open a new conversation.';

  @override
  String get editorunVitrini => 'EDITOR\'S SHOWCASE';

  @override
  String get paylastiginBirSeyiBegendi => 'liked something you shared';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'You cannot interact with this user.';

  @override
  String get str0Coin => '] ?? 0 COIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count users (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'call for help';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magical kingdoms, dragons and legendary journeys';

  @override
  String get bolumBitirmeOrani => 'Department Completion Rate';

  @override
  String get yetersiz => 'INSUFFICIENT';

  @override
  String get alintiBegeni => 'Quote / Like';

  @override
  String get sonAktiviteler => 'LATEST ACTIVITIES';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'england';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Increase your credibility by getting a verified author badge.';

  @override
  String get gunlukOkuma => 'Daily Reading';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Send engaging notifications with emojis to attract users to the app.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Add a poll at the end of the section where readers can vote.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Text extraction error: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Output error: $e';
  }

  @override
  String get yasDagilimi => '🎂 AGE DISTRIBUTION';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Income Tip: Your conversion rate is at $conversionRate.toStringAsFixed(1)%! Coin cost per episode: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premium status check failed: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 GENDER DISTRIBUTION';

  @override
  String get birKullanici1 => 'A User';

  @override
  String get henuzBirMesajlasmaGecmisi => 'There is no messaging history yet.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM listener error: $e';
  }

  @override
  String get normalBolumUcreti => 'Normal Section Fee';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Story description has not been added yet.';

  @override
  String get sesNetlestirme => 'Voice Clarification';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Cover image selection error: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Add to Collection';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Sent!';
  }

  @override
  String get seviyeAtladin => 'YOU LEVELED UP! 🎉';

  @override
  String get birGruptaHangiRolu => 'What role do you play in a group?';

  @override
  String get finansMagaza => 'FINANCE & STORE';

  @override
  String get sagUstMenudekiCekmece1 =>
      'You can switch between Night Mode and Day Mode using the theme toggle switch from the drawer menu in the top right menu.';

  @override
  String get enCokTakipciliYazarlar => 'MOST FOLLOWED AUTHORS';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'He gifted his part!';

  @override
  String get firtinaHerSeyiYok =>
      'The storm destroyed everything. You are now the new ruler of this island...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Read this great interactive story in the Codex app: $storyTitle';
  }

  @override
  String get akisKayip => 'Flow & Loss';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trend Fetch Error: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'No biography has been added yet.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'The Last Starship';

  @override
  String get iyiBirBaslikVe =>
      'A good title and summary attracts your reader 60% more. Write short and engaging.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'freedom';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'If you leave, your registration will be deleted. Are you sure?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Special premium badge appears on your profile and comments.';

  @override
  String get isvicre => 'Switzerland';

  @override
  String bolumDocid(Object doc) {
    return 'Section $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'MOST COMMENTED';

  @override
  String get kizilGezegendeYasaminIlk =>
      'The first steps of life on the red planet.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Chat creation error: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'There is no detailed chronicle or explanation about this region yet.';

  @override
  String get yukle => 'Upload';

  @override
  String get efsaneOlarakHatirlananBir => 'With a hero remembered as a legend';

  @override
  String get hataOlustu1 => 'Error occurred:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'You can start from scratch or set up your story in seconds using our ready-made template.';

  @override
  String get girisYapKayitOl => 'Login / Sign Up';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Message received in foreground: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Rename Room';

  @override
  String get onemliBilgilendirme => '⚠️ IMPORTANT INFORMATION';

  @override
  String get isimsizDugum => 'Untitled Node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 months ago';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Update your account password securely.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'You don\'t have any reading history yet.\\nStart reading a story!';

  @override
  String bolumI11(Object i) {
    return 'Section $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RISKY ABANDONMENT POINT';

  @override
  String get gizliGucSessizceHallederim => 'Hidden power - I handle it quietly';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'When you opened your eyes, you found yourself on an unfamiliar island. There are two paths before you...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Welcome, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google Login Error: $e';
  }

  @override
  String get cikVeSil => 'Quit and Delete';

  @override
  String get codexIkiAnaHikaye =>
      'Codex offers two main story formats:\\n\\n• Normal Story: Writing chapters in traditional book style.\\n• Chat Story: Storytelling in messaging format (WhatsApp-style dialogue).\\n\\nYou can add, edit and publish chapters in both formats.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium monthly subscription provides:\\n\\n• Ad-free experience\\n• 45 Codex Coins every month\\n• Exclusive premium badge on your profile and comments\\n\\nSubscription is managed through Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X Username';

  @override
  String get bolumSayisi => 'Number of Episodes';

  @override
  String get kitaplikta => 'in the library';

  @override
  String get okurunYapabilecegi2Farkli =>
      'List 2 different decisions the reader can make.';

  @override
  String get yazarOnaylariMaviTik => 'Author Approval (Blue Tick)';

  @override
  String get yayinlananHikaye => 'PUBLISHED STORY';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Click above to show a special announcement to users who open the application.';

  @override
  String get yayinlaniyor => 'Publishing...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Coin/month';
  }

  @override
  String get farkliHesaplaGirisYap => 'Log In/Log Out With Different Account';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'This message will be sent to all users on the platform without exception. Please use carefully.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Time is running out. Will we find the truth?';

  @override
  String get yazarStudyosu1 => 'WRITER STUDIO';

  @override
  String get secki => 'SELECTION';

  @override
  String get danismanPlanYaparim => 'Consultant — I make plans';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'When I stood on the last edge of the universe, there was nothing left to look back on. Just a whisper and a shining memory.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Voice memo upload error: $e';
  }

  @override
  String get herTurluSoruVe => 'For any questions and suggestions';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Light rain & lofi rhythm in sync with readers in quiet room';

  @override
  String get profilCodex1 => ' - Profile - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Music playback error: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tap the comment icon at the bottom of the reading screen to write a comment about the chapter. You can also select a paragraph to leave an inline comment directly on that specific section.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Yesterday $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Eye Rest (Blue Light Filter)';

  @override
  String get podcastTarzi => 'podcast style';

  @override
  String get tumHikayeler => 'All Stories';

  @override
  String get baslangic => 'Start';

  @override
  String get kararAnketiEkle => 'Add Decision Survey';

  @override
  String get buttonInTheBottom =>
      'button in the bottom menu to create a new story. Add a title, cover image, category, tags, and character info. Then choose between';

  @override
  String get dileGoreBildirimGonder => 'SEND NOTIFICATION BY LANGUAGE';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Click a story on the home page or in the Explore section. On the story detail page';

  @override
  String get oGeceSokakLambalari2 =>
      'The street lights never went out that night. But the darkness was sharper than ever...';

  @override
  String get interaktif => 'interactive';

  @override
  String get codexYazari => 'Codex Author';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Error reading Swipes (Check Rules): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'By subscribing to this author, you get access to exclusive episodes, behind-the-scenes content, and author community privileges.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss ago';
  }

  @override
  String get comez => 'novice';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Notification by Language';

  @override
  String get topluAlimdaBolumUcreti => 'Section Fee for Bulk Purchase';

  @override
  String get fotograf => 'photo';

  @override
  String get donusumOrani => 'Conversion Rate';

  @override
  String get kategoriSecin => 'Select category';

  @override
  String get netGelirYazaraKalan => 'Net Income (Remainder to Author)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'In chapters with audio narration, a premium audio player opens. It offers features such as karaoke-style text tracking, equalizer, bookmarking, speed control, sleep timer and downloads.';

  @override
  String get geceOkumalari => 'Night Readings';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'An exclusive badge appears on your profile and comments.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'This story is free. Change pricing options in settings to start earning coins.';

  @override
  String get kullaniciDuzeltildi => '] user corrected.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Everything here is much different than it seems...';

  @override
  String get genelBakis => 'OVERVIEW';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'Error: $e';
  }

  @override
  String get secenekB => 'Option B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:said|he asked|shouted|whispered|said)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins are the in-app virtual currency. You can earn them by:\\n\\n• Daily login\\n• Reading stories\\n• Leaving\\n• Earning achievement badges\\n• Ranking high on the Leaderboard\\n\\nYou can also purchase coins from the Coin Store via Google Play.';

  @override
  String get yonetDuzenle => 'Manage & Edit';

  @override
  String get sonSoruSeninHikyen => 'Last question: How should your story end?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'You can start reading by pressing the button. You can change the text size, font, line spacing and reading theme (Light, Dark, Sepia, Paper) on the reading screen.';

  @override
  String get tamamlandi1 => 'completed';

  @override
  String get takipciler => 'followers';

  @override
  String get dugum => 'Node';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Join us to write your own story, discuss with the community and more.';

  @override
  String get premiumEserinizBulunmuyor => 'You Don\'t Have a Premium Work';

  @override
  String get huzun => '#sadness';

  @override
  String get buyukSavaslarVeZaferler => 'Great battles and victories';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning CompleteProfileScreen';

  @override
  String get takipEt => 'FOLLOW';

  @override
  String get noPremiumStoriesYet => 'No Premium Stories Yet';

  @override
  String get turkceTr => 'Turkish (TR)';

  @override
  String get islemler => 'Transactions';

  @override
  String get dengeliOkuma => 'BALANCED READING';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'The shadows of the past follow us...';

  @override
  String get ortKalmaSuresi => 'Avg. Length of Stay';

  @override
  String get kufur1 => 'swearing1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Section: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Help this author produce better stories and create new worlds by supporting him! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Link yours to a published story of yours.';

  @override
  String get aktifKullanicilarGorecek => 'Active (Users will see)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders reads in this section';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'Click the button.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'I have a big secret to tell you... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount people are currently reading this story with you';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Discussions - Codex';
  }

  @override
  String get channelNameOnProfile => 'Channel Name on Profile';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Initial message error: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ACTIVE READING HOURS OF THE DAY';

  @override
  String get profilimCodex => 'My Profile - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'By clicking , you can see all the stories you have read, the last episode you left off and your reading time.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning MainScreen!';

  @override
  String get bunuOkuyanlarSunuDa => 'People Who Read This Also Read This';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Manage the announcements that appear when users open the application or website, their duration and view/click rates here.';

  @override
  String get banaGercektenGuveniyorMusun => 'Do you really trust me?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'paper';

  @override
  String get chaptersWithAudioNarration =>
      'Chapters with audio narration open a premium audio player featuring karaoke-style text tracking, an equalizer, bookmarking, speed control, sleep timer, and download options.';

  @override
  String get isimsizEser => 'Untitled Work';

  @override
  String get henuzHikayeBulunamadi => 'No stories found yet';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Explore - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'The sound you hear when you close your eyes is actually the silent scream of the past.';

  @override
  String get kullaniciYok => 'No users!';

  @override
  String get str1824Yas => '18 - 24 Years';

  @override
  String get yorumOrani => 'Comment Rate';

  @override
  String get isimsizKitap => 'Untitled Book';

  @override
  String get muzikJustaudioIleBaslatildi => 'Music started with just_audio.';

  @override
  String get terkNoktasi => '🔴 Abandonment Point';

  @override
  String get italya => 'Italy';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coins';
  }

  @override
  String get sistemYapilandirma => 'SYSTEM & CONFIGURATION';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes minutes ago';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'What do you do in your spare time?';

  @override
  String get ara => 'Search...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours hours ago';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Coins';
  }

  @override
  String get acilisPopupDuyurulari => 'Opening Pop-up Announcements';

  @override
  String get zorBirKararVermek =>
      'You have to make a difficult decision. Whatever you do?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] liked something you shared.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Let him open the secret door in the castle';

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
      'E.g., An unforgettable dialogue from Chapter 4...';

  @override
  String get profilFotografiSubtitle =>
      'Circular avatar that will appear in your stories and comments.';

  @override
  String get kapakFotografiSubtitle =>
      'Wide visual to appear at the top of your profile. Recommended: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName gifted you the chapter \"$chapterTitle\"!';
  }

  @override
  String get birOkur => 'A Reader';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Create New Cody\'s Teaser';

  @override
  String get codysYayinla => 'Publish Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publish Cody\'s Teaser on Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (Optional)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Link your Cody\'s teaser to one of your published stories.';

  @override
  String get alintiTeaserMetni => '2. Quote & Teaser Text';

  @override
  String get yazarNotuAciklama => '3. Author Note / Description (Optional)';

  @override
  String get gorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'You don\'t have any published stories. You can also publish Cody\'s independently.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'You must log in to share a Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s published successfully! 🎉';

  @override
  String get codysOlusturCodex => 'Create Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Are you sure you want to delete node \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" deleted.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Read this amazing interactive story on Codex app: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Write a short description to captivate readers. This is the showcase text for your story...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Password could not be created: $error';
  }

  @override
  String get buradanBaslaUst => '1. START HERE';

  @override
  String get hikayeSonuUst => 'STORY END';

  @override
  String get kararNoktasiUst => 'DECISION POINT';

  @override
  String get son => 'End';

  @override
  String get eksik => 'Missing';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'CATEGORY *';

  @override
  String get dilZorunlu => 'LANGUAGE *';

  @override
  String get hedefKitle => 'TARGET AUDIENCE';

  @override
  String get kapakResmiUst => 'COVER IMAGE';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Untitled Story';

  @override
  String get azOnce => 'Just now';

  @override
  String get begen => 'Like';

  @override
  String get yorum => 'Comment';

  @override
  String get hediye => 'Gift';

  @override
  String get geri => 'Back';

  @override
  String get yetiskin => 'Mature';

  @override
  String get karakterler => 'Characters';

  @override
  String get evet => 'Yes';

  @override
  String get hayir => 'No';

  @override
  String get genel => 'General';

  @override
  String get detaylar => 'Details';

  @override
  String get ayarlar => 'Settings';

  @override
  String get yeniHikayeOlustur => 'Create New Story';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Define the basic information of your story';

  @override
  String get anonim => 'Anonymous';

  @override
  String get bolumlerUpper => 'CHAPTERS';

  @override
  String get yazarUpper => 'AUTHOR';

  @override
  String get yorumlarUpper => 'COMMENTS';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERACTIVE';

  @override
  String get goruntulenmeStat => 'Views';

  @override
  String get begeniStat => 'Likes';

  @override
  String get yorumStat => 'Comments';

  @override
  String get kelimeStat => 'Words';

  @override
  String get okumaStat => 'Read Time';

  @override
  String get yayinTarihiLabel => 'Published Date';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Language';

  @override
  String get telifLabel => 'Copyright';

  @override
  String get hedefKitleLabel => 'Target Audience';

  @override
  String get kelimeSuffix => 'words';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Chapter $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'Reads';

  @override
  String get likesCountSuffix => 'Likes';

  @override
  String get collectionNightReadsTitle => 'Night Reads';

  @override
  String get collectionNightReadsSubtitle =>
      'Immersive mystery & thriller stories before sleep';

  @override
  String get collectionEpicWorldsTitle => 'Epic Worlds';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magical kingdoms, dragons, and legendary journeys';

  @override
  String get collectionHeartbeatTitle => 'Heartbeat';

  @override
  String get collectionHeartbeatSubtitle =>
      'Passionate romances, unforgettable encounters, and intense emotions';

  @override
  String get tagTrailers => '🎬 Trailers';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ New Discoveries';

  @override
  String get startCodysFeed => 'Start Cody\'s Feed';

  @override
  String get firstChapter => 'Chapter 1';

  @override
  String get untitledBook => 'Untitled Book';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Newest';

  @override
  String get sonuc => 'Results';

  @override
  String get aboutUs => 'About Us';

  @override
  String get rules => 'Community Rules';

  @override
  String get contact => 'Contact & Support';

  @override
  String get legalNotice => 'Legal Notice';

  @override
  String get aboutUsTitle => 'About Codex';

  @override
  String get aboutUsContent =>
      'WELCOME TO CODEX - THE FUTURE OF DIGITAL STORYTELLING\n\n1. WHO WE ARE\nCodex is a next-generation interactive story reading and creative writing platform designed for readers and authors worldwide. We blend immersive visual design, branch-based narrative choice mechanics, community discussions, and creator monetization into a seamless cross-platform experience available on Web, iOS, and Android.\n\n2. INTERACTIVE READING EXPERIENCE\n- Reader Choices: Shape the storyline at key junction points and explore alternate endings.\n- Cody Short Quotes: Discover captivating story moments, quotes, and teasers crafted with custom gradient cards.\n- Audio & Narration: Listen to stories with rich narration audio and immersive soundtrack playback.\n- Live Discussions & In-Line Comments: Connect with fellow readers right inside chapter paragraphs.\n\n3. FOR WRITERS & CREATORS\n- Creator Monetization: Earn income from your stories through premium chapter locks, reader tipping, and exclusive author subscriptions.\n- Creator Studio: Draft stories, manage character sheets, set branch nodes, track analytics, and customize chapter unlock pricing.\n- Verified Author Badges: Build reputation, gain discoverability on trending billboards, and withdraw earnings directly to your bank account.\n\n4. GLOBAL ACCESSIBILITY\nCodex is localized into 60 global languages with instantaneous translation and responsive web design, empowering storytellers and readers across every continent.\n\nMission: To empower every voice to tell their story and provide readers with boundless immersive worlds.';

  @override
  String get communityRulesTitle => 'Community Guidelines & Content Rules';

  @override
  String get communityRulesContent =>
      'CODEX COMMUNITY GUIDELINES & CONTENT POLICIES\nLast Updated: 2026\n\n1. RESPECT AND SAFETY\nCodex is a welcoming community for creative expression. We maintain zero tolerance for:\n- Harassment, bullying, threats, or hate speech targeting race, ethnicity, religion, disability, gender, or sexual orientation.\n- Doxxing, sharing private personal details, or impersonating other individuals or creators.\n\n2. INTELLECTUAL PROPERTY & ORIGINAL WORK\n- You retain 100% of your intellectual property rights for original stories published on Codex.\n- Plagiarism, copying, translating without explicit permission, or uploading copyrighted works is strictly prohibited.\n- Repeat copyright infringement results in permanent account suspension and content removal.\n\n3. MATURE & SENSITIVE CONTENT\n- Stories containing mature themes (violence, explicit romance, psychological thrillers) must be properly tagged with the 18+ Mature label upon publication.\n- Unlabeled explicit content or content involving harm to minors will be permanently deleted immediately.\n\n4. FAIR USE & COMMUNITY CONDUCT\n- Do not spam comment sections, discussion boards, or reading lists with promotional links or irrelevant content.\n- Manipulation of reading metrics, artificial vote boosting, or botting accounts is strictly banned.';

  @override
  String get contactUsTitle => 'Contact & Help Center';

  @override
  String get contactUsContent =>
      'NEED HELP OR HAVE QUESTIONS? WE ARE HERE FOR YOU\n\n1. OFFICIAL SUPPORT EMAIL\nFor technical assistance, account inquiries, payment/wallet questions, or general feedback:\n- Email: hello@codexstories.com\n- Typical Response Time: Within 24-48 business hours.\n\n2. AUTHOR & VERIFICATION SUPPORT\nIf you are a writer applying for verified badge status, subscription revenue partnership, or contract inquiries:\n- Subject line prefix: [Author Support] or [Verification Request]\n- Send to: hello@codexstories.com\n\n3. COPYRIGHT & DMCA TAKEDOWN NOTICES\nIf you believe content on Codex infringes your copyright, please provide:\n- Identification of the copyrighted work.\n- URL/Link of the infringing material.\n- Proof of ownership and contact information.\n- Send to: hello@codexstories.com with subject [DMCA Notice].\n\n4. SOCIAL & COMMUNITY\nFollow our official channels for platform updates, writing competitions, and reading challenges.';

  @override
  String get legalDisclosureFullContent =>
      'LEGAL INFORMATION, MONETIZATION POLICY & DISCLAIMER\nLast Updated: 2026\n\n1. DIGITAL COIN ECONOMY\n- Coins purchased within Codex are virtual in-app goods used exclusively to unlock premium chapters, tip authors, and access exclusive content.\n- Virtual coins hold no cash equivalent and cannot be refunded or transferred outside of the platform.\n\n2. WRITER EARNINGS & WITHDRAWALS\n- Verified writers who earn coins through locked chapters, subscriber passes, and tips can request fiat payouts via the Writer Wallet.\n- Payout requests are subject to minimum withdrawal thresholds, standard processing verification, and regional tax regulations.\n\n3. PLATFORM FEE & OPERATING COSTS\n- Codex retains a standard platform fee to cover server infrastructure, cloud data storage, payment processor commissions, and continuous feature maintenance.\n\n4. DISCLAIMER OF LIABILITY\n- All user-generated stories, comments, and discussions represent solely the views of their respective authors.\n- Codex does not warrant that the service will be uninterrupted or error-free, but strives for maximum reliability and data integrity.';

  @override
  String get webGuestBannerText =>
      'Παρακαλούμε συνδεθείτε για να διαβάσετε ιστορίες και κεφάλαια για τον Codex.';

  @override
  String get storyPricingSettings => 'Ρυθμίσεις τιμολόγησης ιστορίας';

  @override
  String get manageStory => 'Διαχειρίζομαι';

  @override
  String get notificationsSeoDesc => 'Κέντρο ειδοποιήσεων και σχολίων Codex.';

  @override
  String get notificationsSubtitle =>
      'Δραστηριότητα στις ιστορίες σας, αλληλεπιδράσεις ανάγνωσης και ανακοινώσεις της κοινότητας';

  @override
  String get markAllReadSuccess =>
      'Όλες οι ειδοποιήσεις επισημάνθηκαν ως αναγνωσμένες.';

  @override
  String get supportAndFeedback => 'Υποστήριξη & Σχόλια';

  @override
  String get noNotificationsYet => 'Δεν υπάρχουν ακόμη ειδοποιήσεις.';

  @override
  String get contactCodexTeam => 'Επικοινωνήστε με την ομάδα του Codex';

  @override
  String get contactCodexTeamDesc =>
      'Μοιραστείτε τα σχόλιά σας, τις ιδέες σας για λειτουργίες ή τεχνικά ζητήματα μαζί μας.';

  @override
  String get feedbackSentSuccess =>
      'Τα σχόλιά σας στάλθηκαν με επιτυχία. Σας ευχαριστώ!';

  @override
  String get loginToViewNotifications =>
      'Συνδεθείτε για να δείτε τις ειδοποιήσεις σας';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Κορυφαίοι συγγραφείς, μοντέρνα έργα και πιο ενεργοί αναγνώστες.';

  @override
  String get leaderboardSubtitle =>
      'Κορυφαίοι συγγραφείς, μοντέρνα έργα και πιο ενεργοί αναγνώστες στο Codex';

  @override
  String get metricReads => 'Διαβάζει';

  @override
  String get liste => 'Λίστα';

  @override
  String get alinti => 'Παράθεση';

  @override
  String get kategorilerVeKanallar => 'Κατηγορίες και κανάλια';

  @override
  String get tartismaBaslatAciklama =>
      'Μοιραστείτε τις σκέψεις σας με την κοινότητα, κάντε ερωτήσεις ή συζητήστε θεωρίες.';

  @override
  String get reklamKoduHtmlScript =>
      'Κώδικας διαφήμισης (HTML / Σενάριο / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'για γρήγορη δημοσίευση';

  @override
  String get gundemdekiKonular => 'Τάσεις θεμάτων';

  @override
  String get ilkTartismayiSenBaslat =>
      'Δεν έχουν ανοίξει ακόμα θέματα εδώ. Γίνε ο πρώτος που θα ξεκινήσει μια συζήτηση!';

  @override
  String get etiketEkleHint =>
      'Προσθήκη ετικετών (π.χ. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Περιεχόμενο συζήτησης';

  @override
  String get hikayeBagla => 'Επισύναψη ιστορίας';

  @override
  String get reklamKoduHint =>
      'Επικολλήστε τον κωδικό σας <script>...</script> ή <ins class=\'adsbygoogle\'>...</ins> εδώ';

  @override
  String get inceleDetay => 'Εξερευνήστε';

  @override
  String get sohbetlerdeAra => 'Αναζήτηση σε συνομιλίες...';

  @override
  String get bannerBaslik => 'Τίτλος banner';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Ενεργοποιεί τις τοποθετήσεις εγγενών διαφημίσεων και διαφημίσεων σενάριο σε ολόκληρο τον ιστότοπο.';

  @override
  String get saatOnce => 'πριν από ώρες';

  @override
  String get lutfenBirBaslikGirin => 'Εισαγάγετε έναν τίτλο';

  @override
  String get sponsorlu => 'Χορηγός';

  @override
  String get sponsorluIcerik => 'Χορηγούμενο περιεχόμενο';

  @override
  String get gorsel => 'Εικόνα';

  @override
  String get kanallardaAra => 'Αναζήτηση σε κανάλια...';

  @override
  String get sen => 'Εσύ';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Η συζήτηση δημοσιεύτηκε με επιτυχία!';

  @override
  String get oku => 'Διαβάστε';

  @override
  String get tartismaIcerikHint =>
      'Ποιες είναι οι σκέψεις σας; Γράψε λεπτομέρειες εδώ...';

  @override
  String get hikayeSec => 'Επιλέξτε μια ιστορία';

  @override
  String get tartismaBasligiHint =>
      'Γράψτε έναν συναρπαστικό τίτλο που να συνοψίζει το κύριο θέμα...';

  @override
  String get sponsorluIcerikAciklama =>
      'Επιμελημένες προτάσεις και ανακοινώσεις εκδοτών για την κοινότητά μας.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'Ο σύνδεσμος αντιγράφηκε στο πρόχειρο!';

  @override
  String get haftaninYazarlari => 'Συγγραφείς της Εβδομάδας';

  @override
  String get egik => 'Πλάγια γραφή';

  @override
  String get birHataOlustu => 'Παρουσιάστηκε σφάλμα';

  @override
  String get teoriVeInceleme => 'Θεωρία & Κριτική';

  @override
  String get yenile => 'Ανανέωση';

  @override
  String get gorselEkle => 'Προσθήκη εικόνας';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'Οι ρυθμίσεις αποθηκεύτηκαν με επιτυχία!';

  @override
  String get lutfenBirIcerikGirin => 'Εισαγάγετε περιεχόμενο συζήτησης';

  @override
  String get yazarlarYukleniyor => 'Φόρτωση συγγραφέων...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Προσαρμοσμένες ρυθμίσεις banner χορηγού/προώθησης';

  @override
  String get sonucBulunamadi => 'Δεν βρέθηκαν αποτελέσματα';

  @override
  String get ornekBannerAciklama =>
      'π.χ.: Ανακαλύψτε τη νέα μας σειρά φαντασίας τώρα!';

  @override
  String get yeniBirTartismaBaslat => 'Ξεκινήστε μια νέα συζήτηση';

  @override
  String get iptal => 'Ακύρωση';

  @override
  String get dakikaOnce => 'πριν από λεπτά';

  @override
  String get mesajlar => 'Μηνύματα';

  @override
  String get toplulukKurallariKisa =>
      'Χρησιμοποιήστε γλώσσα σεβασμού, προειδοποιήστε για spoilers και σεβαστείτε τα πνευματικά δικαιώματα.';

  @override
  String get ornekBannerBaslik => 'π.χ.: Επιλεγμένο βιβλίο της εβδομάδας';

  @override
  String get birKanalSecin => 'Επιλέξτε ένα κανάλι';

  @override
  String get reklamAyarlariniKaydet => 'Αποθήκευση ρυθμίσεων διαφημίσεων';

  @override
  String get bannerHedefBaglanti => 'Σύνδεσμος στόχου banner (URL)';

  @override
  String get kanallar => 'Κανάλια';

  @override
  String get reklamlariEtkinlestir => 'Ενεργοποίηση διαφημίσεων';

  @override
  String get tartismaBasligi => 'Τίτλος συζήτησης';

  @override
  String get kalin => 'Τολμηρή';

  @override
  String get hikayeAraHint => 'Αναζήτηση τίτλου ιστορίας ή συγγραφέα...';

  @override
  String get bagliHikaye => 'Συνημμένη ιστορία';

  @override
  String get yeniBirSohbetBaslatin =>
      'Αναζητήστε ή χρησιμοποιήστε το κουμπί νέου μηνύματος για να ξεκινήσετε τη συνομιλία με έναν αναγνώστη ή έναν συγγραφέα.';

  @override
  String get tartismayiYayinla => 'Δημοσίευση συζήτησης';

  @override
  String get profil => 'Προφίλ';

  @override
  String get yazarlikTavsiyesi => 'Γραπτή Συμβουλή';

  @override
  String get kod => 'Κωδικός';

  @override
  String get reklamYonetimi => 'Διαχείριση διαφημίσεων';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Μοιραστείτε τις σκέψεις, τις θεωρίες ή τις ερωτήσεις σας με την κοινότητα...';

  @override
  String get reklamYonetimiAciklama =>
      'Διαμορφώστε τους χώρους διαφημίσεων και χορηγών στον ιστότοπο.';

  @override
  String get toplulukKurallari => 'Οδηγίες κοινότητας';

  @override
  String get hikayeHakkinda => 'Σχετικά με την ιστορία';

  @override
  String get bannerAciklama => 'Περιγραφή banner';

  @override
  String get bannerGorselUrl => 'Διεύθυνση URL εικόνας banner';

  @override
  String get direktMesajlar => 'Άμεσα μηνύματα';

  @override
  String get kesfet => 'Εξερευνήστε';

  @override
  String get birSohbetSecin => 'Επιλέξτε μια συνομιλία';

  @override
  String get pulseSixtyLanguagesLiterature => 'Λογοτεχνία σε 60 γλώσσες';

  @override
  String get pulseAudioStoriesAndNarration => 'Ηχητικές ιστορίες και αφήγηση';

  @override
  String get pulseInteractiveAndCoAuthored => 'Διαδραστικό και πολυσυγγραφικό';

  @override
  String get pulseWriterAndReaderClubs => 'Λέσχες συγγραφέων και αναγνωστών';

  @override
  String get appleSignInAdminTitle => 'Σύνδεση μέσω Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Εμφάνιση ή απόκρυψη της επιλογής Σύνδεση μέσω Apple για χρήστες ιστού και κινητών.';

  @override
  String get secureAuthNote =>
      'Ασφαλής & κρυπτογραφημένη σύνδεση • Το απόρρητό σας προστατεύεται';

  @override
  String get kitapKulubu => 'Λέσχη βιβλίου';

  @override
  String get yazarlikTavsiyeleri => 'Συμβουλές γραφής';

  @override
  String get karakterAnalizi => 'Ανάλυση χαρακτήρων';

  @override
  String get evrenTasarimi => 'Δημιουργία κόσμου';

  @override
  String get sesliHikayeler => 'Ηχητικές ιστορίες';

  @override
  String get codexUyesi => 'Μέλος Codex';

  @override
  String get tartisma => 'Συζήτηση';

  @override
  String get tumAkis => 'Όλες οι ροές';

  @override
  String get populerVeTrend => 'Δημοφιλή & Τάσεις';

  @override
  String get benimBasliklarim => 'Τα θέματά μου';

  @override
  String get okur => 'Αναγνώστης';

  @override
  String get anladim => 'ΚΑΤΑΛΑΒΑ';

  @override
  String get baglantiyiKopyala => 'Αντιγραφή συνδέσμου';

  @override
  String get tartisBaglantiKopyalandi =>
      'Ο σύνδεσμος συζήτησης αντιγράφηκε στο πρόχειρο!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Είστε βέβαιοι ότι θέλετε να διαγράψετε αυτό το σχόλιο;';

  @override
  String get yorumuSil => 'Διαγραφή σχολίου';

  @override
  String get userProfileNotFoundDesc =>
      'Το προφίλ χρήστη που αναζητάτε δεν υπάρχει ή έχει διαγραφεί.';

  @override
  String get accountDeleted => 'Ο λογαριασμός διαγράφηκε';

  @override
  String get accountDeletedDesc =>
      'Αυτός ο χρήστης διέγραψε τον λογαριασμό του ή ο λογαριασμός δεν είναι πλέον ενεργός.';

  @override
  String get yazaraAboneOl => 'Εγγραφή στον συγγραφέα';

  @override
  String get jetonPaketleri => 'Πακέτα νομισμάτων';

  @override
  String get codyBaglantisiKopyalandi =>
      'Ο σύνδεσμος του Cody\'s αντιγράφηκε στο πρόχειρο!';

  @override
  String get seckinIcerik => 'Περιεχόμενο Premium';

  @override
  String get yazarProfilineGit => 'ΜΕΤΑΒΑΣΗ ΣΤΟ ΠΡΟΦΙΛ';

  @override
  String get kayitliKitaplar => 'Αποθηκευμένες ιστορίες';

  @override
  String get kutuphanemdeAraHint =>
      'Αναζήτηση στη βιβλιοθήκη (τίτλος, συγγραφέας)...';

  @override
  String get sonEklenenler => 'Προστέθηκαν πρόσφατα';

  @override
  String get sonOkunanlar => 'Διαβάστηκαν πρόσφατα';

  @override
  String get dilVeBolge => 'Γλώσσα & Περιοχή';

  @override
  String get gorselIipucu => 'Συμβουλή εικόνας';

  @override
  String get galeriyiAc => 'Άνοιγμα συλλογής';

  @override
  String get versiyon => 'Έκδοση';

  @override
  String get bugunKatildin => 'Έγινες μέλος σήμερα';

  @override
  String get bugunKatildi => 'Έγινε μέλος σήμερα';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Δεν έχετε εγγραφεί σε κανέναν συγγραφέα ακόμα.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Μπορείτε να εγγραφείτε στους αγαπημένους σας συγγραφείς για να τους υποστηρίξετε.';

  @override
  String get toplamAbonelik => 'Σύνολο συνδρομών';

  @override
  String get sizeOzelAvantajlar => 'Τα αποκλειστικά σας προνόμια:';

  @override
  String get bolumOkundu => 'κεφ. διαβάστηκαν';

  @override
  String get kararSorusu => 'Ερώτηση απόφασης';

  @override
  String get kararSorusuOrnek => 'π.χ. Πρέπει η Σάρα να ανοίξει την πόρτα;';

  @override
  String get henuzAbonenizBulunmuyor => 'Δεν έχετε συνδρομητές ακόμα.';

  @override
  String get satinAlAction => 'ΑΓΟΡΑ';

  @override
  String get tumunuSatinAl => 'Αγορά όλων των κεφαλαίων';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Ξεκλειδώστε όλα τα κεφάλαια ταυτόχρονα';

  @override
  String get tumBolumlerAcildi => 'Όλα τα κεφάλαια ξεκλειδώθηκαν! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'Η τιμολόγηση ενημερώθηκε επιτυχώς! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Ορίστε προσαρμοσμένες τιμές κεφαλαίων και μαζικού ξεκλειδώματος';

  @override
  String get yetersizBakiyeHata => 'Ανεπαρκές υπόλοιπο ή παρουσιάστηκε σφάλμα.';

  @override
  String get readAction => 'Διάβασε';

  @override
  String get inceleAction => 'Προβολή';

  @override
  String get yeniListeOlustur => 'Δημιουργία νέας λίστας';

  @override
  String get koleksiyonOlusturuldu => 'Η συλλογή δημιουργήθηκε!';

  @override
  String get listeyiSil => 'Διαγραφή λίστας';

  @override
  String get listeSilindi => 'Η λίστα διαγράφηκε.';

  @override
  String get inLibrary => 'Στη βιβλιοθήκη';

  @override
  String get addToLibrary => 'Προσθήκη στη βιβλιοθήκη';

  @override
  String get harikaExclamation => 'Υπέροχα!';

  @override
  String get abonelereSunulanAvantajlar => 'Πλεονεκτήματα για συνδρομητές:';

  @override
  String get toplamAbone => 'Σύνολο συνδρομητών';

  @override
  String get communityNewsHeadline => 'Παλμός κοινότητας';

  @override
  String get communityLiveBadge => 'ΖΩΝΤΑΝΑ';

  @override
  String communityUserJoined(String name) {
    return 'Ο/Η $name μπήκε στο Codex! Καλώς ήρθατε! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return 'Ο/Η $name δημοσίευσε το πρώτο του/της βιβλίο: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return 'Ο/Η $name μοιράστηκε μια νέα ιστορία: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return 'Το «$title» είναι πλέον στις τάσεις! 🔥';
  }

  @override
  String get communityJustNow => 'Μόλις τώρα';

  @override
  String get communityViewAction => 'Προβολή';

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
  String get exploreSubtitle => 'Ανακαλύψτε ιστορίες, σύμπαντα και συγγραφείς';

  @override
  String get popularGenres => 'Δημοφιλή Είδη';

  @override
  String get genresCountSuffix => 'Είδη';

  @override
  String get curatedBadge => 'Επιλεγμένα';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'ΔΗΜΟΦΙΛΗ';

  @override
  String get storyCountUnit => 'έργα';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Νέες Κυκλοφορίες';

  @override
  String get popularAuthors => 'Δημοφιλείς Συγγραφείς';

  @override
  String get anonymousUser => 'Ανώνυμος';

  @override
  String get newBadge => 'ΝΕΟ';

  @override
  String get chapterDecisionPoll => 'ΔΗΜΟΣΚΟΠΗΣΗ ΑΠΟΦΑΣΗΣ ΤΕΛΟΥΣ ΚΕΦΑΛΑΙΟΥ';

  @override
  String get pollClosed => 'Έληξε';

  @override
  String pollSubtitleDesc(int count) {
    return 'Ο συγγραφέας μπορεί να διαμορφώσει το επόμενο κεφάλαιο βάσει των ψήφων • $count ψήφοι';
  }

  @override
  String pollVoteCount(int count) {
    return '$count ψήφοι';
  }

  @override
  String get endOfChapterPollTitle =>
      'Δημοσκόπηση απόφασης / πρόβλεψης τέλους κεφαλαίου';

  @override
  String get addEndOfChapterPoll => 'Προσθήκη δημοσκόπησης τέλους κεφαλαίου';

  @override
  String get endOfChapterPollDesc =>
      'Οι αναγνώστες μπορούν να ψηφίσουν για τις επιλογές της ιστορίας στο τέλος του κεφαλαίου.';

  @override
  String get updateChapterAndPollDesc =>
      'Ενημέρωση αλλαγών και ρυθμίσεων δημοσκόπησης.';

  @override
  String get pollBadge => 'Δημοσκόπηση';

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
