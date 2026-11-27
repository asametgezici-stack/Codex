// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appName => 'קודקס';

  @override
  String get codyTitle => 'של קודי';

  @override
  String get codySubtitle => 'מצא סיפורים חדשים על ידי החלקה';

  @override
  String get publish => 'פרסם';

  @override
  String get selectStoryOptional => '1. בחר סיפור (אופציונלי)';

  @override
  String get noStoryNeeded => 'אתה לא חייב לקשר את הפוסט שלך לסטורי.';

  @override
  String get independentPost => 'פוסט עצמאי';

  @override
  String get selectColor => 'בחר צבע';

  @override
  String get sendMessage => 'שלח כהודעה';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nגיליתי את הקודי הנהדר הזה באפליקציית Codex! ✨\nהורד עכשיו: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'צור את קודי';

  @override
  String get livePreview => 'תצוגה מקדימה בשידור חי';

  @override
  String get quoteHint => 'כתבו כאן ציטוט מרשים...';

  @override
  String get gradientPresets => 'הגדרות קבועות מראש של הדרגתיות';

  @override
  String get codySuccess => 'קודי הוסיף בהצלחה! 🎉';

  @override
  String get codyEmpty => 'עדיין אין קודיס.';

  @override
  String get saved => 'נשמר';

  @override
  String get savedTeasersSubtitle => 'הפוסטים השמורים שלך';

  @override
  String get noSavedTeasers => 'עדיין לא שמרת אף פוסט.';

  @override
  String get readingList => 'רשימת קריאה';

  @override
  String get premiumMembership => 'חברות פרימיום';

  @override
  String get premiumBenefit => 'קריאה וכתיבה ללא הגבלה';

  @override
  String get readingHistory => 'קריאת היסטוריה';

  @override
  String get coinStore => 'חנות מטבעות';

  @override
  String get dayMode => 'מצב יום';

  @override
  String get nightMode => 'מצב לילה';

  @override
  String get helpSupport => 'עזרה ותמיכה';

  @override
  String get shareApp => 'שתף אפליקציה';

  @override
  String get viewProfile => 'צפה בפרופיל';

  @override
  String get shareAppText =>
      'קודקס - פלטפורמת קריאה וכתיבה של סיפורים\n\nגלה אלפי סיפורים, כתוב משלך!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'גלה';

  @override
  String get noDiscoverContent => 'עדיין אין תוכן לגלות.';

  @override
  String sharedTeaser(String title) {
    return 'שיתף קודי: $title';
  }

  @override
  String sentTo(String name) {
    return 'נשלח אל $name';
  }

  @override
  String get sendToFriend => 'שלח לחבר';

  @override
  String get searchFriend => 'חפש חברים...';

  @override
  String get ok => 'בסדר';

  @override
  String get cancel => 'בטל';

  @override
  String get delete => 'מחק';

  @override
  String error(String errorMessage) {
    return 'שגיאה: $errorMessage';
  }

  @override
  String get loading => 'טוען...';

  @override
  String get trendingStories => 'סיפורים טרנדיים 🔥';

  @override
  String get bestOfWeek => 'הטוב של השבוע';

  @override
  String get bestOfWeekDesc => 'הכי נקרא השבוע';

  @override
  String get hiddenGems => 'אבני חן נסתרות';

  @override
  String get hiddenGemsDesc => 'מחכה להתגלות';

  @override
  String get shortAndSweet => 'קצר ומתוק';

  @override
  String get shortAndSweetDesc => 'סיפורים שתוכלו לסיים במפגש אחד';

  @override
  String get featuredCollections => 'אוספים מומלצים';

  @override
  String get freshAuthors => 'מחברים טריים 🌟';

  @override
  String get waitingToBeDiscovered => 'מחכה להתגלות 💎';

  @override
  String get whatsYourMood => 'מה מצב הרוח שלך?';

  @override
  String get moodSad => 'עצוב';

  @override
  String get moodExciting => 'מרגש';

  @override
  String get moodRomantic => 'רומנטי';

  @override
  String get moodScary => 'מפחיד';

  @override
  String get moodRelaxing => 'מרגיע';

  @override
  String get moodMysterious => 'מסתורי';

  @override
  String get moodFunny => 'מצחיק';

  @override
  String get processing => 'מעבד...';

  @override
  String get save => 'שמור';

  @override
  String get update => 'עדכון';

  @override
  String get add => 'הוסף';

  @override
  String get close => 'סגור';

  @override
  String get send => 'שלח';

  @override
  String get share => 'שתף';

  @override
  String get message => 'הודעה';

  @override
  String get linkCopied => 'הקישור הועתק ללוח';

  @override
  String get edit => 'ערוך';

  @override
  String get remove => 'הסר';

  @override
  String get unknown => 'לא ידוע';

  @override
  String get status => 'סטטוס';

  @override
  String get reject => 'דחה';

  @override
  String get pay => 'שלם';

  @override
  String get price => 'מחיר';

  @override
  String get yes => 'כן';

  @override
  String get no => 'לא';

  @override
  String get all => 'הכל';

  @override
  String loginFailed(String error) {
    return 'הכניסה נכשלה: $error';
  }

  @override
  String generalError(String message) {
    return 'שגיאה כללית: $message';
  }

  @override
  String get googleUser => 'משתמש גוגל';

  @override
  String get defaultBioReader => 'שלום, אני קורא חדש!';

  @override
  String get defaultBioWriter => 'שלום, אני כותב חדש!';

  @override
  String get fillAllFields => 'נא למלא את כל השדות.';

  @override
  String get ageRestrictionError =>
      'עליך להיות בן 13 לפחות כדי להשתמש באפליקציה זו.';

  @override
  String get unknownError => 'אירעה שגיאה, אנא נסה שוב.';

  @override
  String get login => 'התחבר';

  @override
  String get signup => 'הירשם';

  @override
  String get email => 'דוא\"ל';

  @override
  String get invalidEmail => 'הזנת כתובת אימייל לא חוקית.';

  @override
  String get username => 'שם משתמש';

  @override
  String get usernameHint => 'לדוגמה: תולעת ספרים';

  @override
  String get usernameLengthError => 'לפחות 4 תווים.';

  @override
  String get usernameSpaceError => 'לא יכול להכיל רווחים.';

  @override
  String get password => 'סיסמה';

  @override
  String get passwordLengthError => 'לפחות 6 תווים.';

  @override
  String get gender => 'מגדר';

  @override
  String get female => 'נקבה';

  @override
  String get male => 'זכר';

  @override
  String get preferNotToSay => 'מעדיפה לא להגיד';

  @override
  String get birthDate => 'תאריך לידה';

  @override
  String get select => 'בחר';

  @override
  String get or => 'או';

  @override
  String get google => 'גוגל';

  @override
  String get noAccountSignup => 'אין לך חשבון? הירשם';

  @override
  String get haveAccountLogin => 'כבר יש לך חשבון? התחבר';

  @override
  String get oneLastStep => 'שלב אחרון! 🎉';

  @override
  String get completeInfoToContinue => 'השלם את המידע שלך כדי להמשיך.';

  @override
  String get chooseUsername => 'בחר שם משתמש';

  @override
  String get completeRegistration => 'השלם רישום';

  @override
  String get loginNeededTitle => 'נדרשת התחברות';

  @override
  String get loginNeededSubtitle => 'עליך להתחבר כדי לבצע פעולה זו.';

  @override
  String get signInWithGoogle => 'היכנס באמצעות גוגל';

  @override
  String get signInWithApple => 'היכנס באמצעות אפל';

  @override
  String get otherLoginOptions => 'אפשרויות כניסה אחרות';

  @override
  String get writerPortal => 'פורטל סופרים';

  @override
  String get continuingStories => 'מתמשך';

  @override
  String get completedStories => 'הושלם';

  @override
  String get saving => 'שומר...';

  @override
  String get storyPublished => 'הסיפור פורסם!';

  @override
  String get draftCreated => 'הטיוטה נוצרה!';

  @override
  String get writeNewStory => 'כתוב סיפור חדש';

  @override
  String get noCompletedStories => 'עדיין אין לך סיפורים שהושלמו.';

  @override
  String get noStoriesYet => 'עדיין אין לך סיפורים.';

  @override
  String get untitled => 'ללא שם';

  @override
  String get draft => 'טיוטה';

  @override
  String get createNewStory => 'צור סיפור חדש';

  @override
  String get create => 'צור';

  @override
  String get selectCover => 'בחר כיסוי';

  @override
  String get storyTitleLabel => 'כותרת הסיפור';

  @override
  String get categoriesLabel => 'קטגוריות (בחר רק 1)';

  @override
  String get selectCategory => 'בחר קטגוריה';

  @override
  String get selectCategorySingle => 'בחר קטגוריה (רק 1)';

  @override
  String get heroes => 'גיבורים';

  @override
  String get addCharacterName => 'הוסף שם דמות';

  @override
  String get targetAudience => 'קהל יעד';

  @override
  String get adultLabel => 'מבוגר (18+)';

  @override
  String get descriptionIntro => 'תיאור / מבוא';

  @override
  String get writeIntroWithAI => 'כתוב מבוא עם AI';

  @override
  String get summaryHint => 'כתוב מבוא או תקציר שמושכים את הקוראים...';

  @override
  String get addTagHint => 'הוסף תג (הקש Enter)';

  @override
  String get copyrights => 'זכויות יוצרים';

  @override
  String get copyrightType => 'סוג זכויות יוצרים';

  @override
  String get allRightsReserved => 'כל הזכויות שמורות';

  @override
  String get allRightsReservedDesc =>
      'הכותב הוא הבעלים של כל הזכויות על יצירה זו. אין לשכפל שום חלק ממנו ללא רשות.';

  @override
  String get publicDomain => 'תחום ציבורי';

  @override
  String get publicDomainDesc =>
      'יצירה זו ללא הגבלות זכויות יוצרים. כל אחד יכול להשתמש בו, לשנות ולהפיץ אותו.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (ייחוס)';

  @override
  String get creativeCommonsAttributionDesc =>
      'אחרים יכולים לשתף ולהתאים עבודה זו כל עוד הם נותנים קרדיט מתאים למחבר.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (לא מסחרי)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'אחרים יכולים לשתף ולהתאים עבודה זו למטרות לא מסחריות בלבד, עם קרדיט.';

  @override
  String get copyrightAccept =>
      'קראתי את כללי זכויות היוצרים ואני מסכים שהסיפור שלי מקורי.';

  @override
  String get aiRequirementWarning =>
      'נא להזין כותרת, קטגוריה ולפחות תו אחד עבור AI.';

  @override
  String get aiGenerating => 'AI כותבת את מבוא הסיפור... 🤖';

  @override
  String get introCreated => 'נוצר הקדמה! ✨';

  @override
  String get aiNoResponse => 'AI לא הצליח להגיב.';

  @override
  String get draftManagement => 'טיוטת ניהול';

  @override
  String get published => 'פורסם';

  @override
  String get completed => 'הושלם';

  @override
  String get storyCompletedMsg =>
      'הסיפור יסומן כהושלם.\nזה מראה שהסיפור הסתיים ולא יבואו פרקים חדשים.\n\nהסיפור יעבור ללשונית \'הושלם\'.';

  @override
  String get storyContinuingMsg =>
      'הסיפור יסומן כ-ONGOING ויועבר לכרטיסייה \'מתמשך\'.';

  @override
  String get completeStoryQuestion => 'סיפור שלם?';

  @override
  String get continueStoryQuestion => 'להמשיך את הסיפור?';

  @override
  String get storyCompletedSuccess => 'הסיפור הושלם! 🎉';

  @override
  String get storyReactivated => 'הסיפור הופעל מחדש.';

  @override
  String get editStoryDetails => 'ערוך את פרטי הסיפור';

  @override
  String get isStoryPaidQuestion => 'האם הסיפור הזה ישולם?';

  @override
  String get publishing => 'מפרסם...';

  @override
  String get storyPublishedSuccess => 'פורסם סיפור!';

  @override
  String get chapterUpdated => 'הפרק עודכן!';

  @override
  String get chapterAdded => 'פרק נוסף';

  @override
  String get wordCountBonus => '🌟 1000+ מילים! נקודות שנצברו.';

  @override
  String get chapterDeleted => 'הפרק נמחק.';

  @override
  String get deleteStoryQuestion => 'למחוק סיפור?';

  @override
  String get deleteStoryWarning =>
      'לא ניתן לבטל פעולה זו.\n\n- הסיפור יימחק ממסד הנתונים.\n- כל הפרקים יימחקו.\n- הוא יוסר מספריות הקוראים.\n\nאתה בטוח?';

  @override
  String get yesDelete => 'כן, מחק';

  @override
  String get generalStats => 'סטטיסטיקה כללית';

  @override
  String get totalWords => 'סה\"כ מילים';

  @override
  String get totalComments => 'סה\"כ תגובות';

  @override
  String get totalLikes => 'סך הכל לייקים';

  @override
  String get readDuration => 'משך קריאה';

  @override
  String get chapterInteractionAnalysis => 'ניתוח אינטראקציות של פרק';

  @override
  String get mostRatedChapter => 'הפרק המדורג ביותר';

  @override
  String get mostCommentedChapter => 'פרק המוער ביותר';

  @override
  String get scopeAnalysis => 'ניתוח היקף';

  @override
  String get longestChapter => 'הפרק הארוך ביותר';

  @override
  String get shortestChapter => 'הפרק הקצר ביותר';

  @override
  String get noData => 'אין נתונים';

  @override
  String get noChaptersAdded => 'עדיין לא נוספו פרקים.';

  @override
  String get scheduled => 'מתוזמן';

  @override
  String get publishToAddChapters => 'תחילה פרסם סיפור כדי להוסיף פרקים.';

  @override
  String get writeNewChapter => 'כתוב פרק חדש';

  @override
  String get untitledChapter => 'פרק ללא כותרת';

  @override
  String get editorLoadError => 'שגיאת טעינת עורך';

  @override
  String get chapterUpper => 'פרק';

  @override
  String get aiWriterAssistant => '✨ עוזר כותב בינה מלאכותית';

  @override
  String get continueStory => 'המשך סיפור';

  @override
  String get aiContinueDesc => 'מנתח פרקים קודמים וממשיך.';

  @override
  String get createDraftScene => 'צור טיוטה / סצנה';

  @override
  String get aiDraftDesc => 'תן נושא ודמויות, צור סצנה.';

  @override
  String get fixGrammar => 'תקן דקדוק וזרימה';

  @override
  String get aiFixDesc => 'עורך את הטקסט הנוכחי.';

  @override
  String get sceneCreator => 'יוצר סצנה';

  @override
  String get sceneTopic => 'נושא/אירוע סצנה';

  @override
  String get sceneTopicHint => 'לדוגמה: אחמד מוצא חזה ישן...';

  @override
  String get sceneCharacters => 'דמויות בסצנה';

  @override
  String get sceneCharactersHint => 'לדוגמא: אחמד, אייסי...';

  @override
  String get aiReadingHistory => 'קורא פרקים קודמים וממשיכים... 📖';

  @override
  String get storyContinued => 'הסיפור המשך! ✨';

  @override
  String get turkish => 'טורקית';

  @override
  String get english => 'אנגלית';

  @override
  String get russian => 'רוסית';

  @override
  String get german => 'גרמנית';

  @override
  String get french => 'צרפתית';

  @override
  String get spanish => 'ספרדית';

  @override
  String get italian => 'איטלקי';

  @override
  String get aiThinking => 'AI חושב... 🤖';

  @override
  String get added => 'נוסף';

  @override
  String get aiResults => 'תוצאות בינה מלאכותית';

  @override
  String get publishingOptions => 'אפשרויות פרסום';

  @override
  String get publishNow => 'פרסם עכשיו';

  @override
  String get publishNowDesc => 'הפרק הופך לגלוי מיד.';

  @override
  String get schedulePublish => 'לוח זמנים לפרסום';

  @override
  String get schedulePublishDesc => 'גלול לבחירת תאריך ושעה.';

  @override
  String get selectDate => 'בחר תאריך';

  @override
  String get deleteChapter => 'מחק פרק';

  @override
  String get deleteChapterConfirm => 'האם אתה בטוח שברצונך למחוק את הפרק הזה?';

  @override
  String get draftSaved => 'הטיוטה נשמרה.';

  @override
  String get editChapter => 'ערוך פרק';

  @override
  String get newChapter => 'פרק חדש';

  @override
  String get chapterTitleLabel => 'כותרת הפרק';

  @override
  String wordCount(int count) {
    return '$count מילים';
  }

  @override
  String get attention => 'שימו לב!';

  @override
  String get seederWarning =>
      'זה יוסיף 50 משתמשים ומאות סיפורים למסד הנתונים. לְהַמשִׁיך?';

  @override
  String get seederSuccess => 'נתוני הבדיקה נוצרו בהצלחה!';

  @override
  String get fixingData => 'מתקן נתונים... אנא המתן.';

  @override
  String get dataFixed => 'הנתונים תוקנו בהצלחה! אתה יכול לחפש עכשיו.';

  @override
  String get logoUpdated => 'הלוגו עודכן!';

  @override
  String get logoReset => 'איפוס ללוגו ברירת המחדל.';

  @override
  String get paymentSuccess => 'התשלום הצליח.';

  @override
  String get requestRejected => 'הבקשה נדחתה';

  @override
  String get userVerified => 'משתמש אומת! כרטיס כחול נתון.';

  @override
  String get featuredLimitError => 'אתה יכול להוסיף רק 5 ספרים לתצוגה.';

  @override
  String get addedToFeatured => 'ספר נוסף ל-SHOWCASE!';

  @override
  String get removedFromFeatured => 'הספר הוסר מ-SHOWCASE!';

  @override
  String get addNewPackage => 'הוסף חבילה חדשה';

  @override
  String get editPackage => 'ערוך חבילה';

  @override
  String get coinAmountHint => 'סכום מטבע (לדוגמה: 100)';

  @override
  String get priceHint => 'PRICE (TL) (לדוגמה: 39.99)';

  @override
  String get deleteConfirmation => 'מחיקת אישור';

  @override
  String get packageDeleteWarning => 'חבילה זו תוסר מהחנות.';

  @override
  String get adminPanel => 'פאנל אדמין';

  @override
  String get dashboard => 'לוח מחוונים';

  @override
  String get sales => 'מכירות';

  @override
  String get payments => 'תשלומים';

  @override
  String get approvals => 'אישורים';

  @override
  String get store => 'חנות';

  @override
  String get showcase => 'חלון ראווה';

  @override
  String get settings => 'הגדרות';

  @override
  String get generalStatus => 'סטטוס כללי';

  @override
  String get totalRevenue => 'סך ההכנסות';

  @override
  String get totalExpense => 'סה\"כ הוצאה';

  @override
  String get netProfit => 'רווח נקי';

  @override
  String get totalSales => 'סך המכירות';

  @override
  String get paidRequests => 'בקשות בתשלום';

  @override
  String get databaseTools => 'כלי מסד נתונים';

  @override
  String get createTestData => 'צור נתוני בדיקה (50 משתמשים)';

  @override
  String get fixData => 'תקן נתונים קיימים (הוסף מילות מפתח)';

  @override
  String get searchNameOrEmail => 'חפש שם או דוא\"ל';

  @override
  String get noRecordFound => 'לא נמצא רישום.';

  @override
  String get noRequests => 'אין ערעורים.';

  @override
  String get noPendingRequests => 'אין ערעורים תלויים ועומדים.';

  @override
  String get noEmail => 'אין דוא\"ל';

  @override
  String get noPackagesAdd => 'ללא חבילות. הוסף (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'חפש את שם הספר...';

  @override
  String get bookNotFound => 'הספר לא נמצא.';

  @override
  String showcaseNumber(int number) {
    return 'מספר חלון ראווה: $number';
  }

  @override
  String get addToShowcase => 'הוסף ל-SHOWCASE';

  @override
  String get full5of5 => 'מלא (5/5)';

  @override
  String get appearanceLogo => 'מראה ולוגו';

  @override
  String get currentLogo => 'לוגו נוכחי';

  @override
  String get uploadLogo => 'העלה לוגו';

  @override
  String get resetToDefault => 'איפוס לברירת המחדל';

  @override
  String logoSize(int size) {
    return 'גודל לוגו: ${size}px';
  }

  @override
  String get themeColors => 'צבעי נושא';

  @override
  String get primaryColor => 'צבע ראשי';

  @override
  String get backgroundColor => 'צבע רקע';

  @override
  String get pickColor => 'בחר צבע';

  @override
  String get editorsChoice => 'בחירת העורך';

  @override
  String get readNow => 'קרא עכשיו';

  @override
  String get storiesOfTheDay => 'סיפורי היום 📅';

  @override
  String get completedStoriesSection => 'סיפורים שהושלמו ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'סיפורים מרתקים 😲';

  @override
  String get codexOriginals => 'קודקס מקוריים';

  @override
  String get popularTrend => 'פופולארי וטרנדי';

  @override
  String get browseCategories => 'עיין בקטגוריות';

  @override
  String get homeTab => 'בית';

  @override
  String get exploreTab => 'חקור';

  @override
  String get writeTab => 'כתוב';

  @override
  String get libraryTab => 'ספריה';

  @override
  String get profileTab => 'פרופיל';

  @override
  String get codexAiEnabled => 'CODEX AI מופעל';

  @override
  String get aiRequirementTitle => '💡 דרישות מערכת';

  @override
  String get aiRequirementBody =>
      'Codex AI היא אינטליגנציה בעלת ביצועים גבוהים המאפשרת אינטראקציה בזמן אמת עם דמויות סיפור. לקבלת החוויה הטובה ביותר, אנו ממליצים על המפרט הבא:';

  @override
  String get aiWarningRisk =>
      '⚠️ אזהרה: מכשירים מתחת לדרישות עלולים להיתקל בפיגור או קריסות בלתי צפויות.';

  @override
  String get aiMinRam => '• מינימום 4GB RAM (מומלץ 6GB+)';

  @override
  String get aiGpuRequired => '• GPU עם תמיכה ב-OpenCL';

  @override
  String get startAiChat => 'התחל צ\'אט בינה מלאכותית';

  @override
  String get writersOfWeek => 'כותבי השבוע';

  @override
  String get mostActive => 'הכי פעיל';

  @override
  String get continueReading => 'המשך לקרוא';

  @override
  String get whereYouLeftOff => 'איפה הפסקת';

  @override
  String get noStories => 'עדיין אין סיפורים.';

  @override
  String get writersFlow => 'זרימת סופרים';

  @override
  String get storyDownloading => 'הורדת סיפור...';

  @override
  String get downloadComplete => 'ההורדה הושלמה!';

  @override
  String get deleteConfirmationTitle => 'למחוק?';

  @override
  String get deleteConfirmationBody => 'הסיפור הזה יימחק מהמכשיר שלך.';

  @override
  String get downloadsDeleted => 'הורדות נמחקו.';

  @override
  String get addedToLibrary => 'נוסף לספרייה!';

  @override
  String get removedFromLibrary => 'הוסר מהספרייה.';

  @override
  String get offlineWarning => 'אין אינטרנט וסטורי לא הורדו.';

  @override
  String get offlineSelectChapter => 'מצב לא מקוון: אנא בחר פרק.';

  @override
  String get noChapters => 'עדיין אין פרקים.';

  @override
  String get chapter => 'פרק';

  @override
  String get chapters => 'פרקים';

  @override
  String get chapterNotDownloaded => 'הפרק הזה לא הורד!';

  @override
  String get lockedChapter => 'פרק נעול';

  @override
  String get lockedContentWarning =>
      'זהו תוכן Codex Original. עליך לפתוח את הנעילה כדי לקרוא.';

  @override
  String get unlock => 'פתח את הנעילה';

  @override
  String get unlockCost => 'עלות: 5 מטבעות';

  @override
  String get chapterUnlockedEnjoy => 'פרק לא נעול! תהנה.';

  @override
  String get insufficientCoins => 'אין מספיק מטבעות';

  @override
  String get insufficientCoinsBody => 'אין לך מספיק איזון. ללכת לחנות?';

  @override
  String get goToStore => 'עבור לחנות';

  @override
  String get tipSent => 'טיפ נשלח!';

  @override
  String get supportAuthor => 'מחבר תמיכה';

  @override
  String get supportAuthorBody =>
      'אם אהבת את הסיפור הזה, אתה יכול לשלוח מטבעות כדי לתמוך במחבר.';

  @override
  String get likes => 'אוהב';

  @override
  String get comments => 'הערות';

  @override
  String get views => 'צפיות';

  @override
  String get readingTime => 'דקות קריאה';

  @override
  String get offlineMode => 'מצב לא מקוון';

  @override
  String get storyDownloadedOfflineMsg =>
      'הסיפור הזה הורד. אתה יכול להתחיל לקרוא.';

  @override
  String get deleteOfflineData => 'מחק סיפור (נתונים לא מקוונים)';

  @override
  String get noInternetOrStoryNotFound => 'לא נמצאו אינטרנט או סיפור.';

  @override
  String get author => 'מחבר';

  @override
  String get noSummary => 'אין סיכום.';

  @override
  String get summary => 'סיכום';

  @override
  String get characters => 'גיבורים';

  @override
  String get adultWarning => 'מבוגר (18+)';

  @override
  String get general => 'כללי';

  @override
  String get copyrightUnknown => 'זכויות יוצרים לא ידוע';

  @override
  String get startReading => 'התחל לקרוא';

  @override
  String get youMayAlsoLike => 'אולי תאהב גם';

  @override
  String get cost5Coins => 'עלות: 5 מטבעות';

  @override
  String get chapterUnlockedMsg => 'פרק לא נעול! תהנה.';

  @override
  String get tipSentMsg => 'טיפ נשלח!';

  @override
  String get downloadCompleteMsg => 'ההורדה הושלמה!';

  @override
  String get insufficientBalance => 'איזון לא מספיק';

  @override
  String get tipSentSuccess => 'טיפ נשלח! 🎉';

  @override
  String get chapterLockedTitle => 'פרק נעול';

  @override
  String get chapterLockedDesc =>
      'עליך לפתוח את הפרק המקורי של Codex כדי לקרוא אותו.';

  @override
  String get unlockWith5Coins => 'פתח את הנעילה עם 5 מטבעות';

  @override
  String get addInlineComment => 'הוסף תגובה מוטבעת';

  @override
  String get commentedText => 'טקסט עם הערות:';

  @override
  String get yourComment => 'תגובתך:';

  @override
  String get writeYourOpinion => 'כתבו את דעתכם...';

  @override
  String get saveComment => 'שמור תגובה';

  @override
  String get inlineCommentSaved => 'תגובה מוטבעת נשמרה!';

  @override
  String get chapterComments => 'הערות לפרק';

  @override
  String get inlineComments => 'הערות מוטבעות';

  @override
  String get beFirstToComment => 'היה הראשון להגיב!';

  @override
  String get noInlineComments =>
      'אין עדיין הערות מוטבעות. בחר טקסט כדי להוסיף אחד!';

  @override
  String get writeChapterComment => 'כתוב את התגובה שלך...';

  @override
  String get commentSent => 'תגובה נשלחה!';

  @override
  String get appearanceSettings => 'הגדרות מראה';

  @override
  String get theme => 'נושא';

  @override
  String get dayTheme => 'יום';

  @override
  String get sepiaTheme => 'ספיה';

  @override
  String get nightTheme => 'לילה';

  @override
  String get fontSize => 'גודל גופן';

  @override
  String get fontType => 'סוג גופן';

  @override
  String get defaultFont => 'ברירת מחדל';

  @override
  String get serifFont => 'סריף';

  @override
  String get monospaceFont => 'מונוספייס';

  @override
  String get supportWriterTitle => 'תמיכה בסופר 🎁';

  @override
  String get supportWriterDesc => 'שלח מטבעות כדי להודות למחבר.';

  @override
  String get editProfile => 'ערוך פרופיל';

  @override
  String get setProfilePic => 'הגדר תמונת פרופיל';

  @override
  String get setCoverPic => 'סט תמונת שער';

  @override
  String get usernameError =>
      'שם המשתמש חייב להיות בן 4 תווים לפחות וללא רווחים.';

  @override
  String get basicInfo => 'מידע בסיסי';

  @override
  String get displayName => 'שם התצוגה';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'פרטים';

  @override
  String get location => 'LOCATION';

  @override
  String get birthDateLabel => 'תאריך לידה (DD-MM-YYYY)';

  @override
  String get writingStyle => 'סגנון כתיבה';

  @override
  String get website => 'אתר אינטרנט';

  @override
  String get favGenre => 'ז\'אנר אהוב';

  @override
  String get updateFullStory => 'עדכן את הסיפור המלא';

  @override
  String get updated => 'עודכן!';

  @override
  String get writerWallet => 'ארנק סופרים 💰';

  @override
  String get pleaseLogin => 'אנא התחבר.';

  @override
  String get walletNotFound => 'נתוני הארנק לא נמצאו.';

  @override
  String get activateWallet => 'הפעל את הארנק';

  @override
  String get totalEarnings => 'סך הרווחים';

  @override
  String get earned => 'הרווח';

  @override
  String get commission => 'ועדה';

  @override
  String get net => 'נטו';

  @override
  String get withdrawMoney => 'למשוך כסף';

  @override
  String get lastTransactions => 'עסקאות אחרונות';

  @override
  String get noTransactions => 'עדיין אין עסקאות.';

  @override
  String get boughtChapter => 'קנה פרק';

  @override
  String get withdrawalRequest => 'בקשת משיכה';

  @override
  String withdrawableAmount(double amount) {
    return 'ניתן למשיכה: $amount ₺';
  }

  @override
  String get fullName => 'שם מלא';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'כמות (TL)';

  @override
  String get submitRequest => 'שלח בקשה';

  @override
  String get requestReceived => 'בקשת משיכה התקבלה!';

  @override
  String get newFollower => 'עוקב חדש 🎉';

  @override
  String get startedFollowingYou => 'התחילו לעקוב אחריכם!';

  @override
  String get unfollow => 'בטל מעקב';

  @override
  String get follow => 'עקוב';

  @override
  String get weeklyRank => 'דירוג שבועי';

  @override
  String youAreRanked(int rank) {
    return 'אתה מדורג #$rank';
  }

  @override
  String get readingStats => 'קריאת סטטיסטיקות';

  @override
  String get words => 'מילים';

  @override
  String get books => 'ספרים';

  @override
  String get points => 'נקודות';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'איסוף תגים';

  @override
  String get favGenres => 'ז\'אנרים מועדפים';

  @override
  String get viewTable => 'צפה בטבלה';

  @override
  String get stories => 'סיפורים';

  @override
  String get boards => 'לוחות';

  @override
  String get achievements => 'הישגים';

  @override
  String get about => 'אודות';

  @override
  String get addNewPhoto => 'הוסף תמונה חדשה';

  @override
  String get uploading => 'מעלה...';

  @override
  String get boardEmpty => 'הלוח ריק';

  @override
  String get sharePhoto => 'שתף תמונה';

  @override
  String get writeDescription => 'כתוב תיאור...';

  @override
  String get fastUploadStarted => 'החלה העלאה מהירה...';

  @override
  String get success => 'הצלחה!';

  @override
  String get deletePhotoWarning => 'תמונה זו תימחק לצמיתות מהלוח שלך.';

  @override
  String get photoDeleted => 'התמונה נמחקה.';

  @override
  String get wordHunter => 'צייד מילים';

  @override
  String get chapterBeast => 'פרק חיה';

  @override
  String get masterWriter => 'סופר מאסטר';

  @override
  String get wordWizard => 'אשף מילים';

  @override
  String get commentator => 'פרשן';

  @override
  String get critic => 'מבקר';

  @override
  String get phenomenon => 'תופעה';

  @override
  String get explorer => 'חוקר';

  @override
  String get streakCatcher => 'לוכד פסים';

  @override
  String get librarian => 'ספרן';

  @override
  String noStoriesInCat(String category) {
    return 'אין סיפורים ב-\'$category\'.';
  }

  @override
  String get messages => 'הודעות';

  @override
  String get noMessagesYet => 'עדיין אין הודעות.';

  @override
  String get searchUser => 'חפש משתמש...';

  @override
  String get userNotFound => 'המשתמש לא נמצא';

  @override
  String get noChatHistory => 'אין היסטוריה. תגיד שלום! 👋';

  @override
  String get photoMessage => '📷 תמונה';

  @override
  String get writeMessage => 'כתוב הודעה...';

  @override
  String get rooms => 'חדרים';

  @override
  String get pinnedMessages => 'הודעות מוצמדות';

  @override
  String slowModeHint(int count) {
    return 'מצב איטי פעיל (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'הודעה ב-$roomName...';
  }

  @override
  String get searchMessagesHint => 'חפש בהודעות...';

  @override
  String get channelType => 'סוג ערוץ';

  @override
  String get generalChannel => 'כללי (כולם יכולים לפרסם)';

  @override
  String get announcementChannel => 'ערוץ הכרזות';

  @override
  String get onlyAdminsCanPost => 'רק מנהלים יכולים לפרסם.';

  @override
  String get channelName => 'שם הערוץ';

  @override
  String get readingBuddy => 'קורא באדי';

  @override
  String get matchModeClosed => 'מצב התאמה סגור';

  @override
  String get matchModeDesc =>
      'אפשר מערכת התאמה לפגוש אנשים שקוראים את אותם ספרים כמוך.\n\nהתמונות ותחומי העניין שלך ישמשו ככרטיס שלך.';

  @override
  String get startMatching => 'התחל להתאים';

  @override
  String get whoAreYouLookingFor => 'את מי אתה מחפש?';

  @override
  String get everyone => 'כולם';

  @override
  String get matchFound => '🔥 נמצא המשחק!';

  @override
  String matchedWith(String name) {
    return 'התאמת עם $name!';
  }

  @override
  String get startChattingDesc => 'אתה יכול להתחיל לשוחח בצ\'אט במסך ההודעות.';

  @override
  String get keepSwiping => 'המשך להחליק';

  @override
  String get writeMessageBtn => 'כתוב הודעה';

  @override
  String get noOneLeft => 'לא נותרו התאמות לעת עתה.';

  @override
  String noOneInCat(String category) {
    return 'אף אחד לא נמצא ב-$category.';
  }

  @override
  String get resetHistoryRetry => 'אפס את ההיסטוריה ונסה שוב';

  @override
  String get sameBookReason => 'קורא את אותו ספר 📖';

  @override
  String get commonInterestsReason => 'תחומי עניין משותפים 🎭';

  @override
  String get discoverNewReason => 'גלה מישהו חדש 👋';

  @override
  String get myLibrary => 'הספרייה שלי';

  @override
  String get downloads => 'הורדות';

  @override
  String get libraryEmpty => 'הספרייה ריקה.\nהוסף סיפורים מ-Explore!';

  @override
  String get downloadsEmpty => 'אין הורדות.\nאתה יכול להוריד מפרטי הסיפור.';

  @override
  String get deletingAllNotifications => 'מוחק את כל ההתראות...';

  @override
  String get noNotificationsToDelete => 'אין הודעות למחיקה.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count התראות נמחקו.';
  }

  @override
  String deleteError(String error) {
    return 'שגיאה במחיקת: $error';
  }

  @override
  String get notifications => 'התראות';

  @override
  String get deleteAllConfirm => 'מחק הכל';

  @override
  String get deleteAllWarning => 'כל ההתראות יימחקו. אתה בטוח?';

  @override
  String get profileInfoMissing => 'פרטי הפרופיל חסרים. שגיאה ברישום הודעה.';

  @override
  String get noNotifications => 'עדיין אין התראות.';

  @override
  String get newChapterPrefix => 'פרק חדש:';

  @override
  String get newInlineCommentTitle => 'תגובה מוטבעת חדשה 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name הגיב על הבחירה שלך.';
  }

  @override
  String get deleteAccountWarning =>
      'אם תיכנס תוך 30 יום, תוכל לשחזר את חשבונך.\nלאחר 30 יום, כל הנתונים יימחקו לצמיתות.';

  @override
  String get continueBtn => 'המשך';

  @override
  String get securityCheck => 'בדיקת אבטחה';

  @override
  String get enterPasswordConfirm => 'נא להזין סיסמה כדי לאשר.';

  @override
  String get verificationRequest => 'בקשת אימות';

  @override
  String get verificationRequestDesc =>
      'האם אתה מאשר שהחשבון שלך מקורי ובולט?\n\nבקשה תיווצר בלוח הניהול.';

  @override
  String get submitApplication => 'הגש בקשה';

  @override
  String get applicationSent => 'הבקשה נשלחה בהצלחה!';

  @override
  String get verifiedAccount => 'חשבון מאומת';

  @override
  String get applicationUnderReview => 'הבקשה בבדיקה';

  @override
  String get requestVerification => 'בקש אימות';

  @override
  String get account => 'חשבון';

  @override
  String get logout => 'התנתק';

  @override
  String get codexStore => 'חנות קודקס 💎';

  @override
  String get webPaymentNotSupported => 'תשלום אינטרנט אינו נתמך';

  @override
  String get useMobileForCoins =>
      'אנא השתמש באפליקציה שלנו לנייד כדי לקנות מטבעות או לצפות במודעות.';

  @override
  String get paymentFailed => 'התשלום נכשל.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'הצלחה! $amount מטבעות נטענו.';
  }

  @override
  String get freeCoin => 'מטבע חינם';

  @override
  String get watchAdEarnCoin => 'צפה במודעה, הרוויח מטבע אחד!';

  @override
  String get watch => 'צפו';

  @override
  String get googlePlayPackages => 'חבילות Google Play';

  @override
  String get appStorePackages => 'חבילות App Store';

  @override
  String get productNotFound => 'המוצר לא נמצא.';

  @override
  String get storeConnectionFailed => 'חיבור החנות נכשל.';

  @override
  String get leaderboard => 'Leaderboard 🏆';

  @override
  String get metricWord => 'מילה';

  @override
  String get metricRating => 'דירוג';

  @override
  String get metricFollower => 'עוקב';

  @override
  String shareImageText(String url) {
    return 'בדוק את זה באפליקציית Codex: $url';
  }

  @override
  String get ended => 'הסתיים';

  @override
  String get continueReadingBtn => 'המשך קריאה';

  @override
  String get newMatchGreeting => 'זה התאמה! אמור שלום 👋';

  @override
  String get ongoing => 'מתמשך';

  @override
  String get newStory => 'סיפור חדש';

  @override
  String get categorySelectLabel => 'בחירת קטגוריה';

  @override
  String get youngAdult => 'צעיר מבוגר';

  @override
  String get newAdult => 'מבוגר חדש';

  @override
  String get adult => 'מבוגר';

  @override
  String get createStoryTitle => 'צור סיפור';

  @override
  String get createButton => 'צור';

  @override
  String get coverSelect => 'בחר כריכה';

  @override
  String get pickCategory => 'בחר קטגוריה';

  @override
  String get addCharacterLabel => 'הוסף דמות';

  @override
  String get targetAudienceLabel => 'קהל יעד';

  @override
  String get descriptionIntroLabel => 'מבוא / תיאור';

  @override
  String get aiIntroButton => 'כתוב מבוא עם AI';

  @override
  String get introHint => 'הצג את הסיפור שלך בקצרה...';

  @override
  String get addTagLabel => 'הוסף תג';

  @override
  String get copyrightsLabel => 'זכויות יוצרים';

  @override
  String get copyrightTypeLabel => 'סוג זכויות יוצרים';

  @override
  String get copyrightAcceptLabel => 'אני מקבל זכויות יוצרים וכללים.';

  @override
  String get searchHint => 'חפש ספר, נושא או תג...';

  @override
  String categorySearchHint(String categoryName) {
    return 'חפש ב$categoryName...';
  }

  @override
  String get works => 'עובד';

  @override
  String get woman => 'אישה';

  @override
  String get man => 'איש';

  @override
  String get startChatting => 'התחל בצ\'אט';

  @override
  String get matchScreenTitle => 'התאמה למסך';

  @override
  String get filter => 'מסנן';

  @override
  String get noMatchesLeft => 'לא נותרו התאמות';

  @override
  String noMatchesFilter(String gender) {
    return 'אין התאמות ב-$gender';
  }

  @override
  String get resetHistory => 'אפס את ההיסטוריה';

  @override
  String get notSpecified => 'לא צוין';

  @override
  String get catAction => 'פעולה';

  @override
  String get catSciFi => 'מדע בדיוני';

  @override
  String get catDystopia => 'דיסטופי';

  @override
  String get catFantasy => 'פנטזיה';

  @override
  String get catTeen => 'ספרות נוער';

  @override
  String get catChickLit => 'צ\'יקליט';

  @override
  String get catThriller => 'מותחן';

  @override
  String get catMystery => 'מסתורין';

  @override
  String get catHorror => 'אימה';

  @override
  String get catWerewolf => 'איש זאב';

  @override
  String get catNonFiction => 'ספרי עיון';

  @override
  String get catHumor => 'הומור';

  @override
  String get catParanormal => 'פאראנורמלי';

  @override
  String get catRomance => 'רומנטיקה';

  @override
  String get catSpiritual => 'רוחני';

  @override
  String get catPoetry => 'שירה';

  @override
  String get catHistorical => 'סיפורת היסטורית';

  @override
  String get catVampire => 'ערפד';

  @override
  String get catLiterary => 'סיפורת ספרותית';

  @override
  String get catFanfic => 'פאנפיק';

  @override
  String get catDrama => 'דרמה';

  @override
  String get catFuturistic => 'עתידני';

  @override
  String get catClassics => 'קלאסיקות';

  @override
  String get catBiography => 'ביוגרפיה';

  @override
  String get catPhilosophy => 'פילוסופיה';

  @override
  String get catNovella => 'נובלה';

  @override
  String get cantStopReading => 'לא יכול להפסיק לקרוא';

  @override
  String get home => 'בית';

  @override
  String get explore => 'חקור';

  @override
  String get write => 'כתוב';

  @override
  String get library => 'ספריה';

  @override
  String get profile => 'פרופיל';

  @override
  String get writersOfTheWeek => 'סופרי השבוע';

  @override
  String get downloaded => 'הורד';

  @override
  String get emptyLibrary => 'הספרייה ריקה. הוסף סיפורים חדשים מ-Explore.';

  @override
  String get emptyDownloads => 'עדיין לא הורדו סיפורים.';

  @override
  String get sendTip => 'שלח טיפ';

  @override
  String get profileTitle => 'פרופיל';

  @override
  String get followers => 'עוקבים';

  @override
  String get following => 'עוקב';

  @override
  String get readingLists => 'אוספים';

  @override
  String get aboutMe => 'עליי';

  @override
  String get joined => 'הצטרף';

  @override
  String get logOut => 'התנתק';

  @override
  String get deleteAccount => 'מחק חשבון';

  @override
  String get noWorksYet => 'עדיין לא שותפו יצירות.';

  @override
  String get noReadingLists => 'עדיין לא נוצרו רשימות קריאה.';

  @override
  String get editProfileTitle => 'ערוך פרופיל';

  @override
  String get changeProfilePhoto => 'שנה תמונת פרופיל';

  @override
  String get changeCoverPhoto => 'שנה תמונת שער';

  @override
  String get enterUsername => 'הזן שם משתמש';

  @override
  String get bioHint => 'תאר את עצמך בקצרה...';

  @override
  String get websiteHint => 'קישור לאתר או מדיה חברתית';

  @override
  String get locationHint => 'עיר, מדינה';

  @override
  String get saveChanges => 'שמור שינויים';

  @override
  String get profileUpdated => 'הפרופיל עודכן בהצלחה!';

  @override
  String get uploadingImage => 'מעלה תמונה...';

  @override
  String get imageUploadError => 'שגיאה בהעלאת תמונה.';

  @override
  String get enterValidUrl => 'אנא הזן כתובת אתר חוקית.';

  @override
  String get createdBoards => 'יצרו לוחות';

  @override
  String get earnedBadges => 'תגים שנצברו';

  @override
  String get totalPoints => 'סך נקודות';

  @override
  String get userBio => 'ביוגרפיה של משתמש';

  @override
  String get noBadgesYet => 'עדיין לא הושגו תגים.';

  @override
  String get supportButton => 'תמיכה';

  @override
  String get sendGift => 'שלח מתנה';

  @override
  String get gift => 'מתנה';

  @override
  String get supportConfirmTitle => 'סופר תמיכה';

  @override
  String get supportConfirmMsg => 'האם תרצה לשלוח מטבעות כדי לתמוך בסיפור הזה?';

  @override
  String get giftSentThanks => 'תודה על תמיכתך! 🎁';

  @override
  String get onlineStatus => 'באינטרנט';

  @override
  String get offlineStatus => 'לא מקוון';

  @override
  String get typingStatus => 'מקליד...';

  @override
  String lastSeen(String time) {
    return 'נראה לאחרונה: $time';
  }

  @override
  String get typeSomething => 'הקלידו משהו...';

  @override
  String get deleteChatTitle => 'מחק את הצ\'אט';

  @override
  String get deleteChatConfirm => 'הצ\'אט הזה יימחק לצמיתות. אתה בטוח?';

  @override
  String get blockUserTitle => 'חסום משתמש';

  @override
  String get blockUserConfirm => 'האם אתה בטוח שברצונך לחסום משתמש זה?';

  @override
  String get muteNotifications => 'השתק הודעות';

  @override
  String get unmuteNotifications => 'בטל השתקת הודעות';

  @override
  String get yesterday => 'אתמול';

  @override
  String get audioMessage => 'הודעת שמע';

  @override
  String get videoMessage => 'וידאו';

  @override
  String get fileMessage => 'קובץ';

  @override
  String get markAllRead => 'סמן הכל כנקראו';

  @override
  String get clearAll => 'נקה הכל';

  @override
  String get notificationSettings => 'הגדרות התראות';

  @override
  String newFollowerNotif(String name) {
    return '$name התחיל לעקוב אחריך.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name אהב את הסיפור שלך: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name הגיב על הסיפור שלך.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'פרק חדש';
  }

  @override
  String get systemMessage => 'הודעת מערכת';

  @override
  String get earlier => 'מוקדם יותר';

  @override
  String get newNotif => 'חדש';

  @override
  String get monthlyRank => 'דירוג חודשי';

  @override
  String get allTimeRank => 'כל הזמן';

  @override
  String get topWriters => 'סופרים מובילים';

  @override
  String get topReaders => 'הקוראים המובילים';

  @override
  String get rankColumn => 'דרגה';

  @override
  String get scoreColumn => 'ציון';

  @override
  String get userColumn => 'משתמש';

  @override
  String get retention => 'שימור';

  @override
  String get audience => 'קהל';

  @override
  String get avgReadingTime => 'ממוצע זמן קריאה';

  @override
  String get readerRetention => 'שימור קורא';

  @override
  String get ageGroups => 'קבוצות גיל';

  @override
  String get dailyReadsTitle => 'קריאות יומיות (14 הימים האחרונים)';

  @override
  String get noDailyData => 'עדיין אין נתונים יומיים.';

  @override
  String get dailyDataDesc => 'תראה כאן גרף מבוסס תאריך עם תחילת הקריאה.';

  @override
  String get noReadingData => 'עדיין אין קריאת נתונים.';

  @override
  String get readingDataDesc => 'הגרף יופיע כאשר הקוראים יקראו פרקים.';

  @override
  String get realReadingStats => 'סטטיסטיקות קריאה אמיתיות לפי פרק';

  @override
  String get noAudienceData => 'אין מספיק נתוני קהל.';

  @override
  String get audienceDataDesc => 'הנתונים יופיעו ככל שהקהל יגדל.';

  @override
  String get writerSubscription => 'מנוי סופר';

  @override
  String get subscribe => 'הירשם';

  @override
  String get subscribed => 'נרשם';

  @override
  String subscriptionInfo(int amount) {
    return 'מנוי: $amount מטבעות / חודש';
  }

  @override
  String get subscribeConfirm => 'האם אתה רוצה להירשם?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'תמכו במחבר $name על ידי הרשמה חודשית.\n\nעלות: $name מטבעות';
  }

  @override
  String get insufficientCoinsSub => 'איזון לא מספיק. ללכת לחנות?';

  @override
  String get subscriptionSuccess => 'נרשם בהצלחה!';

  @override
  String get subscriptionRevenue => 'נהנים מיתרון הכנסות';

  @override
  String get shareQuote => 'שתף ציטוט';

  @override
  String get shareAsImage => 'שתף כתמונה';

  @override
  String get shareOnInstagram => 'שתף';

  @override
  String quoteFromStory(String storyTitle) {
    return 'ציטוט מאת $storyTitle...';
  }

  @override
  String get codexOriginal => 'קודקס מקורי';

  @override
  String get subscriptionApply => 'יישום מחבר מנוי';

  @override
  String get subscriptionActive => 'מנוי פעיל';

  @override
  String get subscriptionPending => 'בקשת מנוי בהמתנה';

  @override
  String get subscriptionDialogTitle => 'בקשת מנוי';

  @override
  String get subscriptionRequirementMsg =>
      'כדי להרוויח הכנסות ולפתוח מנויים, עליך לעמוד ב:';

  @override
  String get subscriptionRequirement1 => 'פרסם לפחות ספר אחד';

  @override
  String get subscriptionRequirement2 => '10,000 קריאות בסך הכל';

  @override
  String get verificationRequirement3 => '1,000 עוקבים';

  @override
  String get verificationRequirementMsg =>
      'עבור תג מאומת (טיק כחול), עליך לעמוד ב:';

  @override
  String get verificationApply => 'בקשה לאימות חשבון';

  @override
  String get verificationPending => 'בקשת אימות בהמתנה';

  @override
  String get verificationActive => 'חשבון מאומת';

  @override
  String get sendApplication => 'הגש בקשה';

  @override
  String get cleanupFeatured => 'ערכים לא חוקיים לניקוי';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'ניקה $count ערכים לא חוקיים.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'הירשם ל-$name!';
  }

  @override
  String get subscribeBenefit => 'גש לתוכן בלעדי ותמך במחבר שלך.';

  @override
  String get startSubscription => 'התחל לעשות מנוי';

  @override
  String get searchPlaceholder => 'חפש ספר או מחבר...';

  @override
  String get noResultsFound => 'לא נמצאו תוצאות';

  @override
  String get offlineSyncError => 'סנכרון נתונים לא מקוון נכשל.';

  @override
  String get minWithdrawLimit => 'מגבלת משיכה מינימלית';

  @override
  String get minWithdrawLimitShort => 'מינימום לסגת';

  @override
  String get insufficientLimit => 'מגבלה לא מספקת';

  @override
  String get giftAndSales => 'מתנות ומכירות פרקים';

  @override
  String get subscriptionEarnings => 'רווחי מנוי';

  @override
  String get grossEarnings => 'רווחים ברוטו:';

  @override
  String get deductionRate => 'שיעור ניכוי:';

  @override
  String get netEarnings => 'רווחים נטו:';

  @override
  String get subscriptionIncome => 'הכנסה מנוי';

  @override
  String get chapterSaleIncome => 'פרק מכירה הכנסה';

  @override
  String get unknownReader => 'קורא לא ידוע';

  @override
  String get globalPaymentInfo => 'מזהה Swift / Payoneer / ארנק';

  @override
  String get sponsoredAd => 'מודעה ממומנת';

  @override
  String get adDescription => 'הסר מודעות על ידי קבלת פרימיום!';

  @override
  String get lookNow => 'בדוק עכשיו';

  @override
  String crossedPathMsg(String roadName) {
    return 'הצטלבת שבילים ב-$roadName';
  }

  @override
  String get reportUser => 'דווח על משתמש';

  @override
  String get reportReasonDesc => 'נא לציין את הסיבה:';

  @override
  String get reason => 'סיבה...';

  @override
  String get userUnblocked => 'חסימת המשתמש בוטלה.';

  @override
  String get youBlockedThisUser => 'חסמת את המשתמש הזה. לא ניתן לשלוח הודעה.';

  @override
  String get editMessage => 'ערוך';

  @override
  String get deleteMessage => 'מחק הודעה';

  @override
  String get replyMessage => 'השב';

  @override
  String get messageDeleted => 'הודעה זו נמחקה';

  @override
  String get messageEdited => '(ערוך)';

  @override
  String get you => 'אתה';

  @override
  String get privacyPolicyTitle => 'מדיניות פרטיות';

  @override
  String get termsOfUseTitle => 'תנאי שימוש';

  @override
  String get privacyPolicyContent =>
      'מדיניות פרטיות והגנה על נתונים\nעדכון אחרון: 27 בדצמבר 2025\n\n1. מבוא\nCodex (\"אפליקציה\", \"אנחנו\"), מחויבת להגן על פרטיות המשתמשים שלנו (\"משתמש\", \"אתה\"). מדיניות פרטיות זו מסבירה בפירוט כיצד הנתונים האישיים שלך נאספים, מעובדים, מאוחסנים ומשותפים כאשר אתה משתמש באפליקציה שלנו לנייד.\n\n2. נתונים שנאספו\nכדי לספק ולשפר את השירותים שלנו, אנו אוספים את סוגי הנתונים הבאים:\n\nא. מידע שאתה מספק:\n• פרטי חשבון: כתובת דואר אלקטרוני, שם משתמש, סיסמה (מוצפנת) ותמונת פרופיל שסופקו במהלך ההרשמה.\n• תוכן משתמש (UGC): סיפורים שנכתבו, ספרים, תוכן פרקים, הערות, הערות מוטבעות ורשימות קריאה שנוצרו.\n• תקשורת: התכתבות עם צוות התמיכה שלנו.\n\nב. מידע שנאסף באופן אוטומטי:\n• מידע מכשיר: דגם מכשיר, גרסת מערכת הפעלה, מזהי מכשיר ייחודיים (זיהוי מכשיר), כתובת IP.\n• נתוני שימוש: משך קריאה, דפים שנצפו, קליקים, אינטראקציות והיסטוריית ניווט בתוך האפליקציה.\n• נתוני מיקום: ניתן להשתמש בנתוני מיקום כלליים (רמת מדינה/עיר) לצורך ניתוח (ללא מעקב GPS מדויק).\n\n3. מטרת השימוש בנתונים\nאנו משתמשים בנתונים שנאספו למטרות הבאות:\n• מתן שירות: לספק תכונות ליבה (קריאה/כתיבה של סיפורים).\n• התאמה אישית: להמליץ ​​על ספרים המתאימים לתחומי העניין שלך ולהציג מודעות רלוונטיות.\n• אבטחה: כדי למנוע הונאה, חסום תוכן דואר זבל ואבטחת גישה לחשבון.\n• אנליטיקה: למדידת ביצועי אפליקציה ותיקון באגים.\n• חובות משפטיות: להיענות לבקשות משפטיות.\n\n4. שירותים ושיתוף של צד שלישי\nהנתונים שלך עשויים להיות משותפים עם ספקי השירות המהימנים הבאים של צד שלישי לצורך תפעול האפליקציה:\n\n• Google Firebase:\n  - אימות: לאימות זהות מאובטח.\n  - Firestore ואחסון: כדי לאחסן את הנתונים והתמונות שלך בענן.\n  - אנליטיקה: לנתח באופן אנונימי סטטיסטיקות שימוש.\n  - Crashlytics: לבחינת דוחות קריסת אפליקציה.\n\n• Google AdMob:\n  - משתמש במזהי מכשירים (מזהה פרסום) כדי להציג מודעות מותאמות אישית באפליקציה.\n\n5. אבטחת נתונים\nהנתונים שלך מוגנים על ידי פרוטוקולי אבטחה סטנדרטיים בתעשייה (הצפנת SSL/TLS) ומאוחסנים בשרתי Firebase מאובטחים. עם זאת, לא ניתן להבטיח שידור דרך האינטרנט מאובטח ב-100%.\n\n6. פרטיות ילדים\nהאפליקציה שלנו אינה מיועדת לילדים מתחת לגיל 13. אם נגלה שאספנו ביודעין נתונים אישיים מילד מתחת לגיל 13, נמחק אותם באופן מיידי.\n\n7. מחיקת נתונים (מחיקת חשבון)\nמשתמשים יכולים למחוק לצמיתות את חשבונם ואת כל הנתונים האישיים בכל עת באמצעות האפשרות \"מחק חשבון\" בהגדרות. תהליך המחיקה הוא בלתי הפיך, וכל התוכן (סיפורים, הערות) מוסר מהמסד או אנונימי.\n\n8. צור קשר\nאם יש לך שאלות לגבי מדיניות זו, אנא צור איתנו קשר:\nדוא\"ל: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'תנאי שימוש (EULA)\nעדכון אחרון: 27 בדצמבר 2025\n\n1. מסיבות וקבלה\nתנאי שימוש אלה הם חוזה מחייב בין כל מי שמוריד ומשתמש באפליקציית Codex (\"המשתמש\") לבין Codex (\"החברה\"). על ידי שימוש באפליקציה, אתה מסכים לתנאים אלה.\n\n2. אבטחת חשבון\n• המשתמשים אחראים באופן אישי לאבטחת החשבון שלהם.\n• שיתוף סיסמאות אסור בהחלט.\n• יצירת חשבונות בשם אחרים או חשבונות התחזות אסורים.\n\n3. מדיניות תוכן והתנהלות משתמשים (UGC)\nCodex מאפשר למשתמשים לייצר תוכן. הפעולות הבאות אסורות בהחלט ויגררו לסגירת חשבון לצמיתות (איסור):\n\nא. תוכן אסור:\n• דברי שטנה: אפליה ועלבון על בסיס גזע, דת, מין, נטייה מינית או מוצא אתני.\n• אלימות ובריונות: איומים, הטרדה, עידוד התאבדות או טקסטים המכילים אלימות קיצונית.\n• פורנוגרפיה: חומרים מיניים מפורשים וכל תוכן הכרוך בהתעללות בילדים.\n• פעילויות לא חוקיות: סחר בסמים, מכירת נשק או הסתה לפשע.\n\nב. ספאם ומניפולציה:\n• הערות שחוזרות על עצמן, ספירות קריאה מזויפות או מניפולציה של המערכת.\n\n4. קניין רוחני וזכויות יוצרים\n• זכויות המחבר: זכויות היוצרים של סיפורים וספרים שנכתבו בקודקס שייכים לך ב-100%. Codex אינו טוען לבעלות על העבודה שלך.\n• הענקת רישיון: על ידי העלאת תוכן לאפליקציה, אתה מעניק ל-Codex רישיון עולמי ללא תמלוגים להציג, לפרסם, לקדם ולאחסן תוכן זה בתוך האפליקציה.\n• הפרת זכויות יוצרים: העתקת יצירה של אדם אחר ללא רשות (פלגיאט) אסורה. תוכן המפר יוסר, וחשבונות של עבריינים חוזרים ייסגרו.\n\n5. מנוי ומוצרים וירטואליים (מטבע)\n• מערכת מטבעות: \"מטבעות\" הנרכשים באפליקציה הם מוצרים וירטואליים ולא מטבע אמיתי.\n• מדיניות החזר כספי: בשל אופי המוצרים הדיגיטליים, רכישות מטבעות אינן ניתנות להחזר.\n• מודל רווחים: מחברים יכולים לבקש תשלומים שנצברו באמצעות מערכת המנויים במסגרת הכללים והסף שנקבעו על ידי Codex.\n\n6. כתב ויתור\nהאפליקציה מסופקת \"כמות שהיא\". Codex אינו מבטיח פעולה רציפה או נטולת שגיאות או הגנה על נתונים מפני כל הפסדים. Codex אינה אחראית לתוכן משותף על ידי משתמשים.\n\n7. שינויים\nCodex שומרת לעצמה את הזכות לעדכן תנאים אלה בכל עת. שינויים גדולים יקבלו הודעה בתוך האפליקציה.';

  @override
  String get genreTraveler => 'ז\'אנר נוסע';

  @override
  String get marathonRunner => 'רץ מרתון';

  @override
  String get speedReader => 'קורא מהיר';

  @override
  String get libraryWorm => 'תולעת הספרייה';

  @override
  String get loyalReader => 'קורא נאמן';

  @override
  String get consistencyKing => 'מלך עקביות';

  @override
  String get bestSeller => 'רב מכר';

  @override
  String get lordOfWords => 'אדון המילים';

  @override
  String get firstStep => 'שלב ראשון';

  @override
  String get sharer => 'משתף';

  @override
  String get patron => 'פטרון';

  @override
  String get founder => 'חבר מייסד';

  @override
  String get level => 'רמה';

  @override
  String get locked => 'נעול';

  @override
  String get writersOfTheDay => 'כותבי היום';

  @override
  String get noCommentsYet => 'אין תגובות עדיין.';

  @override
  String get storyWorld => 'עולם הסיפור';

  @override
  String get exploreStoryWorld => 'חקור את עולם הסיפור';

  @override
  String get worldAndGlossary => 'עולם ומילון מונחים';

  @override
  String get timeline => 'ציר זמן';

  @override
  String get addCharacter => 'הוסף דמות';

  @override
  String get editCharacter => 'ערוך דמות';

  @override
  String get charNameLabel => 'שם';

  @override
  String get charRoleLabel => 'תפקיד (לדוגמה: גיבור)';

  @override
  String get charDescLabel => 'תכונות/אישיות';

  @override
  String get noCharactersYet => 'עדיין לא נוספו תווים.';

  @override
  String get unnamed => 'ללא שם';

  @override
  String get newEntry => 'כניסה חדשה';

  @override
  String get termNameLabel => 'שם מונח';

  @override
  String get descriptionLabel => 'תיאור';

  @override
  String get typeLocation => 'מיקום';

  @override
  String get typeTerm => 'טווח';

  @override
  String get typeLocationLabel => 'מיקום';

  @override
  String get typeTermLabel => 'טווח';

  @override
  String get typeItem => 'פריט';

  @override
  String get typeMagic => 'קסם';

  @override
  String get noDescription => 'אין תיאור.';

  @override
  String get addEvent => 'הוסף אירוע';

  @override
  String get eventHint => 'רמז לאירוע';

  @override
  String get addToPlaylist => 'הוסף לרשימה';

  @override
  String get createPlaylist => 'צור רשימה חדשה';

  @override
  String get playlistNameHint =>
      'שם הרשימה (לדוגמה: סיפורי האימה הטובים ביותר)';

  @override
  String get noPlaylists => 'אין לך רשימות.';

  @override
  String get noPublicPlaylists => 'אין רשימות ציבוריות עבור משתמש זה.';

  @override
  String get addedToPlaylist => 'נוסף לרשימה';

  @override
  String get removedFromPlaylist => 'הוסר מהרשימה';

  @override
  String get deletePlaylistQuestion => 'האם אתה בטוח שברצונך למחוק רשימה זו?';

  @override
  String get discussionTitle => 'דיונים';

  @override
  String get discussionPlaceholder => 'שתף את המחשבות שלך...';

  @override
  String get globalFeed => 'גלובלי';

  @override
  String get followingFeed => 'עוקב';

  @override
  String get repost => 'פרסם מחדש';

  @override
  String get reply => 'השב';

  @override
  String get loadMore => 'טען עוד';

  @override
  String characterLimit(int count) {
    return 'נותרו: $count';
  }

  @override
  String get reposted => 'פורסם מחדש';

  @override
  String get discussionDetailTitle => 'פירוט הדיון';

  @override
  String get discussionDeleted => 'הדיון הזה נמחק.';

  @override
  String get commentsTitle => 'הערות';

  @override
  String get noComments => 'אין תגובות עדיין.';

  @override
  String get writeComment => 'כתוב תגובה...';

  @override
  String replyingTo(String userName) {
    return 'משיב ל-$userName';
  }

  @override
  String get hintReply => 'כתוב תגובה...';

  @override
  String get hintComment => 'כתוב תגובה...';

  @override
  String get selectStory => 'בחר סיפור';

  @override
  String get searchBook => 'חפש בספר...';

  @override
  String get noResults => 'אין תוצאות.';

  @override
  String get anonymous => 'אנונימי';

  @override
  String get emptyFollowing => 'הפיד הבא ריק.';

  @override
  String get quoteShared => 'ציטוט משותף!';

  @override
  String get quote => 'ציטוט';

  @override
  String get quoteSubtitle => 'שתף עם תגובה';

  @override
  String get reportReason => 'דווח על סיבה...';

  @override
  String get writeSomething => 'תכתוב משהו...';

  @override
  String get authorLabel => 'מחבר';

  @override
  String get readButton => 'קרא';

  @override
  String shareText(String content) {
    return '$content \n\nמשותף באפליקציית Codex.';
  }

  @override
  String get timeJustNow => 'רק עכשיו';

  @override
  String timeMinutes(int count) {
    return 'לפני $count דקות';
  }

  @override
  String timeHours(int count) {
    return 'לפני $count שעות';
  }

  @override
  String timeDays(int count) {
    return 'לפני $count ימים';
  }

  @override
  String get popularSearches => 'חיפושים פופולריים';

  @override
  String get discussionsTab => 'דיונים';

  @override
  String get booksTab => 'ספרים';

  @override
  String get noDiscussionFound => 'לא נמצא דיון תואם.';

  @override
  String get incomeSection => 'הכנסה';

  @override
  String get blockUser => 'משתמשים חסומים';

  @override
  String get noBlockedUsers => 'אין משתמשים חסומים.';

  @override
  String get unblockSuccess => 'חסימת המשתמש בוטלה.';

  @override
  String get userBlocked => 'משתמש חסום';

  @override
  String get reportSent => 'הדוח נשלח.';

  @override
  String get userBlockedDescription =>
      'אינך יכול להציג את הפרופיל הזה מכיוון שחסמת משתמש זה.';

  @override
  String get unblockUserCapital => 'בטל את החסימה';

  @override
  String get addToList => 'הוסף לרשימה';

  @override
  String get createNewList => 'צור רשימה חדשה';

  @override
  String get listNameHint => 'שם רשימה (לדוגמה: סיפורים עצובים)';

  @override
  String get noListsYet => 'אין לך עדיין רשימות.';

  @override
  String get untitledList => 'רשימה ללא כותרת';

  @override
  String get seeAll => 'ראה הכל';

  @override
  String get noTrendingTags => 'עדיין אין תגים פופולריים';

  @override
  String get quickSearch => 'חיפוש מהיר';

  @override
  String get trendingTitle => 'טרנד בשבילך';

  @override
  String get confirmPassword => 'אשר סיסמה חדשה';

  @override
  String get passwordsDoNotMatch => 'הסיסמאות אינן תואמות.';

  @override
  String get usernameAlreadyExists => 'שם משתמש כבר תפוס, אנא נסה אחר.';

  @override
  String get googleAccountRestored => 'החשבון הישן שוחזר בהצלחה.';

  @override
  String get ageRequiredForGoogle => 'אנא בחר תאריך לידה כדי להמשיך.';

  @override
  String get emailAlreadyInUse => 'דוא\"ל כבר בשימוש.';

  @override
  String get weakPassword => 'הסיסמה חלשה מדי.';

  @override
  String get passwordWrong => 'סיסמה שגויה';

  @override
  String get logoutConfirmation => 'האם אתה בטוח שברצונך להתנתק?';

  @override
  String get pioneerBadge => 'חלוץ';

  @override
  String get pioneerBadgeDesc => 'חבר מוקדם בקודקס';

  @override
  String registrationRank(int rank) {
    return 'דירוג רישום: $rank';
  }

  @override
  String get verifiedBadge => 'מאומת';

  @override
  String get verifiedBadgeDesc => 'סופר מאומת';

  @override
  String get wordHunterDesc => 'נמצאו 10,000 מילים';

  @override
  String get chapterBeastDesc => 'קרא 50 פרקים';

  @override
  String get genreTravelerDesc => 'קריאה ב-5 ז\'אנרים שונים';

  @override
  String get marathonRunnerDesc => 'קרא 3 שעות ללא הפסקה';

  @override
  String get speedReaderDesc => 'סיימתי ספר ביום אחד';

  @override
  String get libraryWormDesc => 'הוסיפו 20 ספרים לספרייה';

  @override
  String get loyalReaderDesc => 'מחובר במשך 7 ימים ברציפות';

  @override
  String get consistencyKingDesc => 'כתב כל יום במשך חודש';

  @override
  String get bestSellerDesc => 'הגיע ל-1,000 קוראים';

  @override
  String get lordOfWordsDesc => 'כתב מעל 100,000 מילים';

  @override
  String get firstStepDesc => 'פורסם סיפור ראשון';

  @override
  String get sharerDesc => 'שיתף 10 סיפורים עם חברים';

  @override
  String get patronDesc => 'תמך בסופר במטבעות';

  @override
  String get founderDesc => 'אחד מ-100 החברים הראשונים';

  @override
  String get like => 'כאילו';

  @override
  String get nope => 'לא';

  @override
  String get superLike => 'סופר לייק';

  @override
  String get swipeLimitReached => 'הגעת למגבלת ההחלקה היומית!';

  @override
  String get hour => 'שעה';

  @override
  String get minute => 'דקה';

  @override
  String get second => 'שניות';

  @override
  String get charImageLabel => 'תמונת דמות';

  @override
  String get editEntry => 'ערוך ערך';

  @override
  String get type => 'הקלד';

  @override
  String get noEntriesYet => 'עדיין אין ערכים.';

  @override
  String get editEvent => 'ערוך אירוע';

  @override
  String get noEventsYet => 'עדיין אין אירועים.';

  @override
  String get search => 'חפש';

  @override
  String get matureContentInfo =>
      'האם הסיפור הזה מכיל תוכן בוגר (אלימות, סלנג או מיניות)?';

  @override
  String get freeChaptersCount => 'ספירת פרקים בחינם';

  @override
  String get storyTitleHint => 'תן לסיפור שלך כותרת...';

  @override
  String get freeChaptersCountLabel => 'ספירת פרקים בחינם';

  @override
  String get storySummaryHint => 'כתבו תקציר קצר כדי לפנק את הקוראים.';

  @override
  String get trending => 'מגמות';

  @override
  String get newLabel => 'חדש';

  @override
  String get mostPopularWork => 'העבודה הפופולרית ביותר';

  @override
  String get joinedAt => 'הצטרף ל- At';

  @override
  String get socialMedia => 'מדיה חברתית';

  @override
  String get months => 'חודשים';

  @override
  String get paymentMethodInfo => 'מידע על אמצעי תשלום';

  @override
  String get paymentMethodHint => 'בחר או הוסף אמצעי תשלום';

  @override
  String get systemDeduction => 'ניכוי מערכת';

  @override
  String get popularFeed => 'עדכון פופולרי';

  @override
  String get discussionSearchHint => 'חפש ספר, נושא או תג...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הצג $count תגובות',
      one: 'הצג תגובה 1',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סיפורים',
      one: 'סיפור 1',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'בדוק את רשימת \'$name\'! מכיל $name סיפורים.';
  }

  @override
  String get sharePost => 'שתף';

  @override
  String get noDiscussions => 'שקט כאן. שוברים את השתיקה!';

  @override
  String get social => 'חברתי';

  @override
  String get system => 'מערכת';

  @override
  String get notificationsTitle => 'התראות';

  @override
  String get unblockUser => 'בטל את החסימה';

  @override
  String get charactersLabel => 'דמויות';

  @override
  String get today => 'היום';

  @override
  String get startDiscussion => 'התחל דיון';

  @override
  String get reportPost => 'דווח';

  @override
  String get legalSection => 'חוקי';

  @override
  String get noTrending => 'עדיין אין מגמה';

  @override
  String get amount => 'כמות';

  @override
  String get invalidFeaturedCleared => 'ערכים מוצגים לא חוקיים נוקו.';

  @override
  String get blockConfirmation => 'האם אתה בטוח שברצונך לחסום משתמש זה?';

  @override
  String get recommendationsForYou => 'המלצות עבורך';

  @override
  String get noRecommendations => 'עדיין אין המלצות.';

  @override
  String get noStoriesFound => 'לא נמצאו סיפורים.';

  @override
  String get users => 'משתמשים';

  @override
  String get searchForUsers => 'הקלד כדי לחפש משתמשים...';

  @override
  String get noUsersFound => 'לא נמצאו משתמשים.';

  @override
  String get requests => 'בקשות';

  @override
  String get matches => 'גפרורים';

  @override
  String get noMatchesYet => 'עדיין אין התאמות.';

  @override
  String get selected => 'נבחר';

  @override
  String get mostLikedChapter => 'הפרק הכי אהב';

  @override
  String get cantMessage => 'לא ניתן לשלוח הודעה';

  @override
  String get copy => 'העתק';

  @override
  String get addSection => 'הוסף סעיף';

  @override
  String get popularTags => 'תגים פופולריים';

  @override
  String get writerStats => 'סטטיסטיקות סופרים';

  @override
  String get mustLogin => 'אתה חייב להתחבר';

  @override
  String get readyToExploreWorld => 'מוכנים לחקור עולמות חדשים?';

  @override
  String get viewWorld => 'צפה בעולם';

  @override
  String get resume => 'קורות חיים';

  @override
  String get finish => 'סיים';

  @override
  String get tags => 'תגים';

  @override
  String get adultContentWarning => 'אזהרת תוכן למבוגרים (18+)';

  @override
  String get freeChapters => 'פרקים בחינם';

  @override
  String get codexPremium => 'קודקס פרימיום';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'משתמש';

  @override
  String get photoSent => '📸 תמונה נשלחה';

  @override
  String get photoMessage2 => '📸 תמונה';

  @override
  String get contentLoadError => 'שגיאה בטעינת תוכן.';

  @override
  String get paymentError => 'טעות בתשלום';

  @override
  String get errorGeneric => 'שגיאה';

  @override
  String get storyLanguage => 'שפת סיפור';

  @override
  String get contentLanguagePref => 'העדפת שפת תוכן';

  @override
  String get contentLangDesc => 'איזה תוכן בשפה תרצה לראות בדף חקור?';

  @override
  String get contentSection => 'תוכן';

  @override
  String get chinese => 'סינית';

  @override
  String get hindi => 'הינדי';

  @override
  String get portuguese => 'פורטוגזית';

  @override
  String get japanese => 'יפני';

  @override
  String get arabic => 'ערבית';

  @override
  String get korean => 'קוריאנית';

  @override
  String get sendFeedback => 'שלח משוב';

  @override
  String get feedbackPlaceholder => 'כתוב שגיאה, הצעה או תלונה...';

  @override
  String get feedbackSent => 'הודעה נשלחה!';

  @override
  String get noFeedback => 'עדיין אין הודעות.';

  @override
  String get writeReply => 'כתוב את תשובתך...';

  @override
  String get replySent => 'תשובה נשלחה!';

  @override
  String get systemAndFeedback => 'מערכת';

  @override
  String get signature => 'חתימה';

  @override
  String get codexTeam => 'צוות קודקס';

  @override
  String get feedbackTitle => 'משוב';

  @override
  String get feedbackSubtitle => 'נשמח לשמוע ממך!';

  @override
  String get feedbackHint => 'כתוב את המשוב שלך כאן...';

  @override
  String get feedbackError => 'לא ניתן לשלוח משוב. אנא נסה שוב מאוחר יותר.';

  @override
  String get feedbackTypeLabel => 'סוג משוב';

  @override
  String get bugReport => 'דוח באגים';

  @override
  String get featureRequest => 'בקשת תכונה';

  @override
  String get generalFeedback => 'משוב כללי';

  @override
  String get selectFeedbackType => 'בחר סוג משוב';

  @override
  String get feedbackTypeRequired => 'נדרש סוג משוב.';

  @override
  String get yourMessage => 'ההודעה שלך';

  @override
  String get adminReply => 'תשובת מנהל';

  @override
  String get waitingForReply => 'מחכה לתשובה...';

  @override
  String get updateAvailableTitle => 'עדכון חדש זמין!';

  @override
  String get updateAvailableDesc =>
      'הורד את העדכון לחוויה טובה יותר ותכונות חדשות.';

  @override
  String get updateRequiredDesc =>
      'עליך להתקין עדכון זה כדי להמשיך להשתמש באפליקציה.';

  @override
  String get updateNowButton => 'עדכן עכשיו';

  @override
  String get updateLaterButton => 'מאוחר יותר';

  @override
  String get updateRequiredWarning => 'עדכון זה נדרש';

  @override
  String get tutorialHomeWalletTitle => 'ארנק וחנות';

  @override
  String get tutorialHomeWalletDesc =>
      'ראה את יתרת ה-Codex Coin שלך וקנה מטבעות חדשים מהחנות.';

  @override
  String get tutorialHomeNotificationsTitle => 'התראות';

  @override
  String get tutorialHomeNotificationsDesc =>
      'קבל התראות מיידיות על הסיפורים שלך ועוקבים חדשים.';

  @override
  String get tutorialHomeChatTitle => 'הודעות';

  @override
  String get tutorialHomeChatDesc => 'הודעה עם כותבים וקוראים אחרים.';

  @override
  String get tutorialHomeForumTitle => 'פורום ודיון';

  @override
  String get tutorialHomeForumDesc =>
      'השתמש כאן כדי ליצור אינטראקציה עם הקהילה ולדון בנושאים.';

  @override
  String get tutorialHomeWriteTitle => 'כתוב סיפור';

  @override
  String get tutorialHomeWriteDesc =>
      'לחץ על כפתור זה כדי ליצור סיפור משלך ולהכריז עליו לעולם.';

  @override
  String get tutorialHomeProfileTitle => 'הפרופיל שלי';

  @override
  String get tutorialHomeProfileDesc =>
      'עבור לכאן כדי לנהל את הסיפורים והגדרות הפרופיל שלך.';

  @override
  String get tutorialHomeMatchTitle => 'סופר התאמה';

  @override
  String get tutorialHomeMatchDesc =>
      'השתמש בכפתור זה כדי לגלות ולהתאים עם כותבים חדשים! בואו ננסה.';

  @override
  String get tutorialChatNewMsgTitle => 'הודעה חדשה';

  @override
  String get tutorialChatNewMsgDesc => 'התחל צ\'אט חדש מכאן.';

  @override
  String get tutorialChatSearchTitle => 'חפש';

  @override
  String get tutorialChatSearchDesc => 'חפש בתוך הצ\'אטים הקיימים שלך.';

  @override
  String get tutorialProfileEditTitle => 'ערוך פרופיל';

  @override
  String get tutorialProfileEditDesc =>
      'עדכן את הביוגרפיה, שם המשתמש ותמונות הפרופיל שלך כאן.';

  @override
  String get tutorialProfileSettingsTitle => 'הגדרות';

  @override
  String get tutorialProfileSettingsDesc =>
      'נהל כאן העדפות אפליקציה, הגדרות פרטיות ועיצוב.';

  @override
  String get tutorialSearchTitle => 'חיפוש מקיף';

  @override
  String get tutorialSearchDesc => 'חפש לפי שם סיפור, מחבר או מילות מפתח.';

  @override
  String get tutorialSearchCategoriesTitle => 'קטגוריות';

  @override
  String get tutorialSearchCategoriesDesc =>
      'סנן סיפורים על ידי בחירת ז\'אנרים שבהם אתה מעוניין.';

  @override
  String get tutorialDiscussionTitle => 'נושאי דיון';

  @override
  String get tutorialDiscussionDesc =>
      'ראה דיונים עדכניים שבהם אתה יכול ליצור אינטראקציה עם הקהילה.';

  @override
  String get tutorialDiscussionAddTitle => 'פתח נושא חדש';

  @override
  String get tutorialDiscussionAddDesc =>
      'השתמש בכפתור זה כדי להתחיל נושא דיון משלך.';

  @override
  String get tutorialCoinPackagesTitle => 'חבילות מטבעות של קודקס';

  @override
  String get tutorialCoinPackagesDesc =>
      'קבל מטבעות כדי לגשת לסיפורים מקוריים ולתמיכה בכותבים.';

  @override
  String get tutorialCoinFreeTitle => 'מטבע חינם';

  @override
  String get tutorialCoinFreeDesc =>
      'הרווח מטבעות בחינם על ידי צפייה במודעות או בונוסים יומיים.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'מסנני דירוג';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'צפה במיטב שבוע, חודש או כל הזמנים.';

  @override
  String get tutorialLeaderboardListTitle => 'פודיום';

  @override
  String get tutorialLeaderboardListDesc =>
      'גלה את הסופרים והסיפורים הפופולריים ביותר של האפליקציה.';

  @override
  String get tutorialCreateStoryCoverTitle => 'עטיפת סיפור';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'העלה תמונת שער בולטת כדי להרשים את הקוראים.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'פרטי סיפור';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'הגדר את הסיפור שלך על ידי הגדרת כותרת, סיכום וז\'אנרים.';

  @override
  String get tutorialWriteStatsTitle => 'סטטיסטיקות סופרים';

  @override
  String get tutorialWriteStatsDesc =>
      'עקוב אחר סך כל הקריאות, הלייקים והעוקבים של הסיפורים שלך כאן.';

  @override
  String get tutorialWriteCreateTitle => 'צור סיפור חדש';

  @override
  String get tutorialWriteCreateDesc =>
      'שחרר את הדמיון שלך! השתמש בכפתור זה כדי להתחיל לכתוב סיפור חדש.';

  @override
  String get tutorialReadingSettingsTitle => 'הגדרות מראה';

  @override
  String get tutorialReadingSettingsDesc =>
      'התאם את גודל הגופן, הסוג וצבע הרקע כרצונך.';

  @override
  String get tutorialReadingTtsTitle => 'קריאה קולית';

  @override
  String get tutorialReadingTtsDesc =>
      'רוצים לשמוע את הסיפור? התחל קריאת קול עם כפתור זה.';

  @override
  String get tutorialReadingLikeTitle => 'לייק והגיב';

  @override
  String get tutorialReadingLikeDesc =>
      'עשו לייק לסיפור כדי לתמוך בכותב ולשתף מחשבות בתגובות.';

  @override
  String get tutorialMatchCardTitle => 'כרטיסי סופר';

  @override
  String get tutorialMatchCardDesc =>
      'ראה פרופילים של כותבים וסיפורים פופולריים כאן.';

  @override
  String get tutorialMatchLikeTitle => 'כאילו';

  @override
  String get tutorialMatchLikeDesc =>
      'החלק ימינה או לחץ על כפתור זה כדי לאהוב את הכותב.';

  @override
  String get tutorialMatchDislikeTitle => 'עוברים';

  @override
  String get tutorialMatchDislikeDesc =>
      'החלק שמאלה או לחץ על כפתור זה אם אינך מעוניין.';

  @override
  String get tutorialMatchSuperLikeTitle => 'סופר לייק';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'אהב הרבה? סופר אוהב למשוך תשומת לב!';

  @override
  String get tutorialSkip => 'דלג';

  @override
  String get tutorialContinueReadingTitle => 'המשך קריאה';

  @override
  String get tutorialContinueReadingDesc =>
      'המשך את הסיפורים שלך מהמקום שבו הפסקת.';

  @override
  String get tutorialStoryCardsTitle => 'קלפי סיפור';

  @override
  String get tutorialStoryCardsDesc => 'הקש כדי להתחיל לקרוא או לראות פרטים.';

  @override
  String get tutorialLibraryTitle => 'הספרייה שלך';

  @override
  String get tutorialLibraryDesc =>
      'גש לסיפורים השמורים, להורדות ולרשימות הקריאה שלך כאן.';

  @override
  String get tutorialMenuSettingsTitle => 'תפריט והגדרות';

  @override
  String get tutorialMenuSettingsDesc =>
      'מצא הגדרות, אפשרויות ערכת נושא, Leaderboard ועוד בתפריט זה.';

  @override
  String get tutorialWelcomeTitle => 'ברוכים הבאים לקודקס!';

  @override
  String get tutorialWelcomeDesc =>
      'בואו נכיר לכם את האפליקציה. הקש בכל מקום כדי להמשיך או לדלג על הסיור.';

  @override
  String get totalLabel => 'סך הכל';

  @override
  String get reactionsLabel => 'תגובות';

  @override
  String get voiceNotesLabel => 'הערות קוליות';

  @override
  String get recordLabel => 'הקלט';

  @override
  String get noVoiceNotes => 'עדיין אין הערות קוליות';

  @override
  String get firstVoiceNotePrompt => 'השאר את הפתק הקולי הראשון!';

  @override
  String get microphonePermissionRequired => 'נדרשת הרשאת מיקרופון';

  @override
  String get saveVoiceNote => 'שמור הערה קולית';

  @override
  String paragraphRecordingLabel(int index) {
    return 'הקלטת קול עבור פסקה $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'מקסימום $time';
  }

  @override
  String get startRecordingPrompt => 'הקש על הלחצן כדי להתחיל בהקלטה';

  @override
  String get voiceNoteUploadError => 'העלאת הערה קולית נכשלה';

  @override
  String get report => 'דווח';

  @override
  String get podcastStudio => 'אולפן פודקאסט';

  @override
  String get soundEffects => 'אפקטים קוליים';

  @override
  String get startNarrationPrompt =>
      'הקש על לחצן ההקלטה כדי להתחיל לקרוא את הפרק';

  @override
  String get narrationUploading => 'העלאת קריינות...';

  @override
  String get narrationUploadSuccess => 'הועלה בהצלחה!';

  @override
  String get narrationUploadError => 'ההעלאה נכשלה';

  @override
  String get selectNarration => 'בחר קריינות';

  @override
  String narratorLabel(String name) {
    return 'קריין: $name';
  }

  @override
  String get noNarrations => 'עדיין אין קריינות';

  @override
  String get firstNarrationPrompt => 'הקלט את ספר האודיו הראשון!';

  @override
  String get pendingNarrationsEmpty => 'אין קריינות ממתינות';

  @override
  String get approve => 'לאשר';

  @override
  String get nowPlaying => 'משחק עכשיו';

  @override
  String get sleepTimer => 'טיימר שינה';

  @override
  String minutesLabel(int minutes) {
    return '$minutes דקות';
  }

  @override
  String get endOfChapter => 'סוף פרק';

  @override
  String stopAfterMinutes(int minutes) {
    return 'עצור לאחר $minutes דקות';
  }

  @override
  String get newAudioChapter => 'פרק אודיו חדש';

  @override
  String get editAudioChapter => 'ערוך פרק';

  @override
  String get recordingStatusLabel => 'מקליט...';

  @override
  String get recordingCompleteLabel => 'ההקלטה הושלמה';

  @override
  String get rerecordLabel => 'הקלט מחדש';

  @override
  String get readyToRecordLabel => 'מוכן להקלטה';

  @override
  String get startRecordingActionLabel => 'הקש על הלחצן כדי להתחיל בהקלטה';

  @override
  String get storyFormat => 'פורמט סיפור';

  @override
  String get writtenStory => 'סיפור כתוב';

  @override
  String get writeText => 'כתוב כטקסט';

  @override
  String get audioStory => 'סיפור אודיו';

  @override
  String get recordAudio => 'הקלט כשמע';

  @override
  String get audioStoryInfo =>
      'אתה תקליט את הסיפור שלך כשמע. אתה יכול לקרוא כל פרק עם מיקרופון.';

  @override
  String get effectRain => 'גשם';

  @override
  String get effectThunder => 'רעם';

  @override
  String get effectWind => 'רוח';

  @override
  String get effectFire => 'אש';

  @override
  String get effectOcean => 'גלי האוקיינוס';

  @override
  String get effectBirds => 'ציפורים';

  @override
  String get effectFootsteps => 'צעדים';

  @override
  String get effectDoor => 'פתיחת דלת';

  @override
  String get effectKnock => 'דפיקת דלת';

  @override
  String get effectGlass => 'שבירת זכוכית';

  @override
  String get effectSuspense => 'מתח';

  @override
  String get effectRomantic => 'רומנטי';

  @override
  String get effectHappy => 'שמח';

  @override
  String get effectSad => 'עצוב';

  @override
  String get effectHorror => 'אימה';

  @override
  String get effectCrowd => 'קהל';

  @override
  String get effectCity => 'עיר';

  @override
  String get effectForest => 'יער';

  @override
  String get anonymousLabel => 'אנונימי';

  @override
  String get categoryNature => 'הטבע';

  @override
  String get categoryAction => 'פעולה';

  @override
  String get categoryMusic => 'מוזיקה';

  @override
  String get categoryAmbience => 'אווירה';

  @override
  String get pleaseEnterChapterTitle => 'נא להזין את כותרת הפרק';

  @override
  String get pleaseRecordAudio => 'נא להקליט אודיו';

  @override
  String get paragraph => 'פסקה';

  @override
  String get noPendingNarrations => 'אין קריינות ממתינות';

  @override
  String effectsCount(int count) {
    return '$count אפקטים';
  }

  @override
  String get studioGain => 'רווח';

  @override
  String get studioReverb => 'הדהוד';

  @override
  String get studioNoiseReduction => 'הפחתת רעש';

  @override
  String get micSettings => 'הגדרות מיקרופון';

  @override
  String get waveform => 'צורת גל';

  @override
  String get fromYourVoice => 'מהקול שלך';

  @override
  String get listenNow => 'תקשיב עכשיו';

  @override
  String get minutes => 'דקות';

  @override
  String get effectPiano => 'פסנתר';

  @override
  String get speed => 'מהירות';

  @override
  String get likeVerb => 'כאילו';

  @override
  String get studioRecording => 'הקלטה';

  @override
  String get studioPaused => 'מושהה';

  @override
  String get studioResume => 'קורות חיים';

  @override
  String get studioStop => 'עצור';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'קצץ סוף';

  @override
  String get studioDeleteSegment => 'מחק פלח';

  @override
  String get studioNoiseRemoval => 'הסרת רעשים';

  @override
  String get studioAudioCleaning => 'ניקוי אודיו';

  @override
  String get studioEffectsLibrary => 'ספריית אפקטים';

  @override
  String get authorNote => 'הערת המחבר';

  @override
  String get listenAuthorNote => 'האזינו להערת מחבר';

  @override
  String get addToCollection => 'הוסף לאוסף';

  @override
  String get createCollection => 'צור אוסף';

  @override
  String get collectionName => 'שם האוסף';

  @override
  String get myCollections => 'האוספים שלי';

  @override
  String get readyToRecord => 'מוכן להקלטה';

  @override
  String get script => 'תסריט';

  @override
  String get autoScroll => 'גלילה אוטומטית';

  @override
  String get discardRecordingTitle => 'בטל את ההקלטה';

  @override
  String get discardRecordingDesc => 'מחק את תיאור ההקלטה';

  @override
  String get uploadSuccess => 'העלאה הצליחה';

  @override
  String uploadFailed(String error) {
    return 'ההעלאה נכשלה';
  }

  @override
  String get narrationPublishedTitle => 'קריינות פורסם';

  @override
  String get narrationPublishedDesc => 'קריינות פורסם תיאור';

  @override
  String get micPermissionRequired => 'נדרשת הרשאת מיקרופון';

  @override
  String get giftLabel => 'תווית מתנה';

  @override
  String get bookmark => 'סימניה';

  @override
  String get bookmarkAdded => 'סימניה נוספה';

  @override
  String get bookmarkRemoved => 'הסימניה הוסרה';

  @override
  String get selectGift => 'בחר מתנה';

  @override
  String giftSent(String name) {
    return 'מתנה נשלחה אל: $name';
  }

  @override
  String get premiumListening => 'האזנה פרימיום';

  @override
  String get noCollectionsYet => 'עדיין אין אוספים.';

  @override
  String get createFirstCollection => 'צור את האוסף הראשון שלך!';

  @override
  String storiesCount(int count) {
    return '$count סיפורים';
  }

  @override
  String get addedToCollection => 'נוסף לאוסף';

  @override
  String get removedFromCollection => 'הוסר מהאוסף';

  @override
  String get reviewRecording => 'סקירת ההקלטה';

  @override
  String get rerecord => 'הקלט מחדש';

  @override
  String get exitRecordingTitle => 'צא מהקלטה';

  @override
  String get exitRecordingMessage => 'צא מהקלטת הודעת';

  @override
  String get effectAdded => 'האפקט נוסף';

  @override
  String get cutRegions => 'חתוך אזורים';

  @override
  String get recording => 'הקלטה';

  @override
  String get ready => 'מוכן';

  @override
  String get voiceNote => 'הערה קולית';

  @override
  String get ecoCancellation => 'ביטול אקולוגי';

  @override
  String get audioCompression => 'דחיסת אודיו';

  @override
  String get scriptReading => 'קריאה';

  @override
  String get scriptWriting => 'כתיבה';

  @override
  String get scriptWritingHint => 'רמז לכתיבת תסריט';

  @override
  String get enterScriptHint => 'הזן רמז לסקריפט';

  @override
  String get audioEditor => 'עורך אודיו';

  @override
  String get trimAudio => 'חתוך אודיו';

  @override
  String get audioEffects => 'אפקטי אודיו';

  @override
  String get fadeEffects => 'אפקטי דעיכה';

  @override
  String get backgroundMusic => 'מוזיקת רקע';

  @override
  String get noiseReduction => 'הפחתת רעש';

  @override
  String get bassBoost => 'חיזוק בס';

  @override
  String get reverb => 'הדהוד';

  @override
  String get duration => 'משך זמן';

  @override
  String get applyChanges => 'החל שינויים';

  @override
  String get bgMusicRain => 'גשם';

  @override
  String get bgMusicForest => 'יער';

  @override
  String get bgMusicPiano => 'פסנתר';

  @override
  String get bgMusicLofi => 'לופי';

  @override
  String get bgMusicOcean => 'אוקיינוס';

  @override
  String get bgMusicCafe => 'בית קפה';

  @override
  String get equalizer => 'אקולייזר';

  @override
  String get bass => 'בס';

  @override
  String get treble => 'טרבל';

  @override
  String get reset => 'אפס';

  @override
  String get addBookmark => 'הוסף סימניה';

  @override
  String get bookmarks => 'סימניות';

  @override
  String get noBookmarks => 'עדיין אין סימניות.';

  @override
  String get downloadForOffline => 'הורד במצב לא מקוון';

  @override
  String get downloading => 'מוריד...';

  @override
  String get deleteDownload => 'מחק הורדה';

  @override
  String get deleteDownloadConfirm => 'מחק הורדה אשר';

  @override
  String get shareAtTime => 'שתף בזמן';

  @override
  String get searchWord => 'חפש ב-Word';

  @override
  String get chapterTitle => 'כותרת הפרק';

  @override
  String get apply => 'החל';

  @override
  String get maxDistance => 'מרחק מקסימלי';

  @override
  String get defaultUserName => 'משתמש';

  @override
  String get insufficientCoinsForSuperLike => 'אין מספיק מטבעות לבחירת העורך!';

  @override
  String get km => 'ק\"מ';

  @override
  String get storyNotFound => 'הסיפור לא נמצא';

  @override
  String get continueListening => 'המשך להקשיב';

  @override
  String get continueReadingPrefix => 'איפה עזבת:';

  @override
  String get startListening => 'תתחיל להקשיב';

  @override
  String get minutesAbbr => 'דקה';

  @override
  String get audioNote => 'הערת אודיו';

  @override
  String get commentAction => 'הערה';

  @override
  String get commentNotificationTitle => 'תגובה חדשה לסיפור שלך! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username הגיב על ציטוט: \"$username\"';
  }

  @override
  String get tokenError => 'מידע אסימון אינו זמין.';

  @override
  String get socialLikeNotifTitle => 'לייק חדש';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name אהב את הפוסט שלך: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'תגובה חדשה';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name השיב לפוסט שלך: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'מצוטט';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name ציטט את הפוסט שלך: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'פורסם מחדש';

  @override
  String socialRepostNotifBody(String name) {
    return '$name פרסם מחדש את הפוסט שלך.';
  }

  @override
  String get codexCoinRateTR => 'מטבע קודקס אחד = 3.00 TL';

  @override
  String get codexCoinRateUSD => 'מטבע קודקס אחד = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'סכום CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'ניהול והגדרות';

  @override
  String get loginRequired => 'אנא התחבר';

  @override
  String get noDrafts => 'לא נמצאו טיוטות.';

  @override
  String get defaultShareText => 'ציטוט מסיפורי קודקס...';

  @override
  String get requiredField => 'שדה זה חובה';

  @override
  String get passwordMismatch => 'הסיסמאות אינן תואמות';

  @override
  String get other => 'אחר';

  @override
  String get postUpdated => 'הפוסט עודכן!';

  @override
  String get commentDeleted => 'התגובה נמחקה!';

  @override
  String get editComment => 'ערוך תגובה';

  @override
  String get commentUpdated => 'התגובה עודכנה!';

  @override
  String get userBlockedYou => 'המשתמש הזה חסם אותך';

  @override
  String get unblock => 'בטל את החסימה';

  @override
  String get premiumSubscription => 'קודקס פרימיום';

  @override
  String get premiumActive => 'פעיל';

  @override
  String get premiumFeatureNoAds => 'חוויה ללא פרסומות';

  @override
  String get premiumFeatureMonthlyCoins => '45 מטבעות קודקס בכל חודש';

  @override
  String get premiumFeatureBadge => 'תג פרימיום בלעדי';

  @override
  String premiumExpiryDate(String date) {
    return 'פג תוקף: $date';
  }

  @override
  String get purchaseButton => 'רכישה';

  @override
  String get restorePurchases => 'שחזור רכישות';

  @override
  String get coinPackageSubtitle => 'חבילת מטבעות קודקס';

  @override
  String get premiumActivated => 'מנוי פרימיום הופעלה! 🎉';

  @override
  String get giftReceivedTitle => 'מתנה התקבלה! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName שלח לך $senderName מטבעות עבור \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'מתנה נשלחה ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'שלחת $amount מטבעות למחבר $amount.';
  }

  @override
  String get premiumActiveTitle => 'פרימיום אקטיבי! 🌟';

  @override
  String get premiumActiveBody =>
      'החברות שלך ב-Codex Premium הופעלה בהצלחה. תוֹדָה!';

  @override
  String get coinsLoadedTitle => 'מטבעות טעונים 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount מטבעות נוספו לחשבון שלך. קריאה מהנה!';
  }

  @override
  String get editorsChoiceDesc => 'חובה לקרוא, בהחלט לבדוק';

  @override
  String get channels => 'ערוצים';

  @override
  String get createChannel => 'צור ערוץ';

  @override
  String get channelDesc => 'תיאור';

  @override
  String get channelNameHint => 'לדוגמה: מועדון ספרים';

  @override
  String get joinChannel => 'הצטרף לערוץ';

  @override
  String get channelMembers => 'חברים';

  @override
  String get noChannels => 'עדיין אין ערוצים. צור אחד!';

  @override
  String get createChannelTitle => 'צור ערוץ';

  @override
  String get noPinnedMessages => 'אין הודעות מוצמדות.';

  @override
  String pinnedBy(String senderName) {
    return 'הוצמד על ידי $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'מצב איטי פעיל. אנא המתן ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'מעלה מדיה...';

  @override
  String get shareImage => 'שתף תמונה';

  @override
  String get shareVideo => 'שתף סרטון';

  @override
  String get camera => 'מצלמה';

  @override
  String get moderationSettings => 'הגדרות ניהול';

  @override
  String get slowMode => 'מצב איטי';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'זמן המתנה של $seconds בין הודעות';
  }

  @override
  String get selectDuration => 'בחר משך';

  @override
  String userMutedFor(String duration) {
    return 'המשתמש מושתק עבור $duration';
  }

  @override
  String get myProfile => 'הפרופיל שלי';

  @override
  String get promoteToAdmin => 'קדם למנהל';

  @override
  String get demoteAdmin => 'הסר מנהל מערכת';

  @override
  String get muteUser => 'השתק';

  @override
  String get kick => 'בעיטה';

  @override
  String get ban => 'איסור';

  @override
  String get unpinMessage => 'בטל הצמדת הודעה';

  @override
  String get pinMessage => 'הצמד הודעה';

  @override
  String welcomeToRoom(String roomName) {
    return 'ברוכים הבאים לחדר # $roomName!';
  }

  @override
  String get startConversation => 'התחל שיחה.';

  @override
  String get typeToSearch => 'הקלד לחיפוש';

  @override
  String noResultsFor(String query) {
    return 'אין תוצאות עבור \"$query\"';
  }

  @override
  String get changePassword => 'שנה סיסמה';

  @override
  String get oldPassword => 'סיסמה ישנה';

  @override
  String get newPassword => 'סיסמה חדשה';

  @override
  String get passwordRequired => 'נדרשת סיסמה';

  @override
  String get incorrectPassword => 'סיסמה שגויה';

  @override
  String get passwordUpdated => 'הסיסמה עודכנה בהצלחה';

  @override
  String enterRoomPassword(String roomName) {
    return 'הזן סיסמה עבור #$roomName';
  }

  @override
  String get textChannels => 'ערוצי טקסט';

  @override
  String get createTextChannel => 'צור ערוץ טקסט';

  @override
  String get textChannel => 'ערוץ טקסט';

  @override
  String get lockedChannel => 'ערוץ נעול (מוצפן)';

  @override
  String get editChannel => 'ערוך ערוץ';

  @override
  String get channelDescription => 'תיאור הערוץ';

  @override
  String get members => 'חברים';

  @override
  String get online => 'אונליין';

  @override
  String get offline => 'לא מקוון';

  @override
  String get owner => 'בעלים';

  @override
  String get admin => 'מנהל מערכת';

  @override
  String slowModeDesc(int seconds) {
    return 'חברים יכולים לשלוח הודעה כל $seconds שניות.';
  }

  @override
  String get channelCreated => 'הערוץ נוצר בהצלחה';

  @override
  String get channelDeleted => 'הערוץ נמחק';

  @override
  String get deleteChannelConfirm =>
      'האם אתה בטוח שברצונך למחוק את הערוץ הזה? לא ניתן לבטל.';

  @override
  String get leaveChannelConfirm =>
      'האם אתה בטוח שאתה רוצה לעזוב את הערוץ הזה?';

  @override
  String get messagePinned => 'ההודעה הוצמדה';

  @override
  String get messageUnpinned => 'ההודעה בוטלה';

  @override
  String get searchChannels => 'חפש ערוצים';

  @override
  String get searchMembers => 'חפש חברים';

  @override
  String get noMembers => 'לא נמצאו חברים';

  @override
  String get gallery => 'גלריה';

  @override
  String get copyText => 'העתק טקסט';

  @override
  String get readingListCreated => 'נוצרה רשימת קריאה';

  @override
  String get readingListDeleted => 'רשימת קריאה נמחקה';

  @override
  String get addToReadingList => 'הוסף לרשימת קריאה';

  @override
  String get createReadingList => 'צור רשימת קריאה';

  @override
  String get publicList => 'ציבורי';

  @override
  String get privateList => 'רשימה פרטית';

  @override
  String get emptyReadingList => 'רשימת קריאה זו ריקה';

  @override
  String get join => 'הצטרף';

  @override
  String get required => 'חובה';

  @override
  String get closeSearch => 'סגור את החיפוש';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'בדוק את רשימת הקריאה \'$listName\' שהכנתי ב- Codex! מכיל $listName סיפורים נהדרים.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'רשימת הקריאה שלי בקודקס: $listName';
  }

  @override
  String get noReadingListsCreated => 'עדיין לא יצרת רשימות.';

  @override
  String get noPublicReadingLists => 'אין רשימות ציבוריות עבור משתמש זה.';

  @override
  String get untitledCollection => 'אוסף ללא כותרת';

  @override
  String get shareList => 'רשימת שיתוף';

  @override
  String get addMembers => 'הוסף חברים';

  @override
  String get broadcastChannel => 'ערוץ שידור';

  @override
  String get broadcastRoom => 'חדר שידור';

  @override
  String get onlyAdminsCanPostInRoom => 'רק מנהלים יכולים לפרסם בחדר הזה.';

  @override
  String get roomCapacity => 'קיבולת חדר';

  @override
  String get unlimited => 'ללא הגבלה';

  @override
  String usersCount(int count) {
    return '$count משתמשים';
  }

  @override
  String get roomFull => 'חדר מלא';

  @override
  String get joinRoom => 'הצטרף לחדר';

  @override
  String chapterAge(String age) {
    return 'פרק $age';
  }

  @override
  String get synopsis => 'תקציר';

  @override
  String get nextBook => 'הספר הבא';

  @override
  String get currentlyReading => 'כרגע קורא';

  @override
  String get editorsChoiceAction => 'בחירת העורך';

  @override
  String matchScore(int score) {
    return '%$score התאמה';
  }

  @override
  String get nearby => 'בקרבת מקום';

  @override
  String get editMatchProfile => 'ערוך פרופיל התאמה';

  @override
  String get photosMax5 => 'תמונות (מקסימום 6)';

  @override
  String get booksReadCount => 'ספרים לקרוא';

  @override
  String get favoriteBook => 'ספר אהוב';

  @override
  String get top10Books => 'ספרים אהובים';

  @override
  String get bookLabel => 'ספר';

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
  String get publishedANewStory => 'פרסם סיפור חדש';

  @override
  String get publishedANewChapter => 'פרסם פרק חדש';

  @override
  String get codexChatTitle => 'צ\'אט עם Codex';

  @override
  String get codexChatSubtitle => 'צ\'אט עם דמויות';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'מכין קודקס...';

  @override
  String get codexActivate => 'הפעל את Codex';

  @override
  String get codexLoadingInfo =>
      'הורדת מנוע Codex (~2.5 GB). זהו תהליך חד פעמי לשימוש לא מקוון לחלוטין.';

  @override
  String get codexFirstTimeInfo =>
      'כדי לשוחח עם הדמות הזו, אני צריך להוריד את מנוע ה-Codex לטלפון שלך (~2.5 GB). לאחר ההורדה, זה עובד 100% במצב לא מקוון.';

  @override
  String get stopDownload => 'עצור הורדה';

  @override
  String get codexOfflineSupport => 'אין צורך באינטרנט לאחר ההורדה';

  @override
  String get poweredByCodex => 'מופעל על ידי Codex';

  @override
  String get aboutCodex => 'לגבי קודקס';

  @override
  String get codexDescription =>
      'Codex הוא מנוע AI קנייני שפותח במיוחד עבור Codex Story. כל העיבוד מתרחש ישירות במכשיר שלך.';

  @override
  String get codexLabelEngine => '🚀 מנוע';

  @override
  String get codexLabelPrivacy => '🔒 פרטיות';

  @override
  String get codexLabelInternet => '🌐 אינטרנט';

  @override
  String get codexLabelChat => '💬 צ\'אט';

  @override
  String get codexStatusUnlimitedChat => 'העברת הודעות ללא הגבלה';

  @override
  String get codexStatusPrivacyInfo => 'נתונים לעולם לא עוזבים את המכשיר';

  @override
  String get codexStatusNoInternet => 'לא חובה (לא מקוון לחלוטין)';

  @override
  String get codexStatusCheckingDevice => 'בודק מכשיר...';

  @override
  String get codexStatusCheckingModel => 'בודק קובץ דגם...';

  @override
  String get codexStatusLoadingContext => 'טוען פרקים והקשר של דמות...';

  @override
  String get codexStatusStartingSession => 'מתחיל הפעלת דמות...';

  @override
  String get codexToChatWith => 'לשוחח איתו';

  @override
  String codexChatHint(String characterName) {
    return 'דבר עם $characterName...';
  }

  @override
  String get codexModelNotReady => 'קובץ הדגם לא נמצא. נא להוריד קודם.';

  @override
  String get storyWorldTitle => 'עולם הסיפור';

  @override
  String get charactersTab => 'דמויות';

  @override
  String get glossaryTab => 'מילון מונחים';

  @override
  String get timelineTab => 'ציר זמן';

  @override
  String get factionsTab => 'סיעות';

  @override
  String get worldMapTab => 'מפת העולם';

  @override
  String get relationMapTab => 'מפת יחסים';

  @override
  String get factionName => 'שם הסיעה';

  @override
  String get factionMotto => 'מוטו';

  @override
  String get factionMottoHint => 'לדוגמא: אחדות היא כוח...';

  @override
  String get factionDescription => 'תיאור';

  @override
  String get factionColor => 'צבע';

  @override
  String get factionMembers => 'חברים';

  @override
  String get addFaction => 'הוסף סיעה';

  @override
  String get editFaction => 'ערוך סיעה';

  @override
  String get noFactionsYet => 'עדיין לא נוספו סיעות.';

  @override
  String get selectMembers => 'בחר חברים';

  @override
  String memberCount(int count) {
    return '$count חברים';
  }

  @override
  String get addRelation => 'הוסף קשר';

  @override
  String get editRelation => 'ערוך קשר';

  @override
  String get relationType => 'הקלד';

  @override
  String get relationRomantic => '❤️ רומנטי';

  @override
  String get relationEnemy => '⚔️ אויב';

  @override
  String get relationFamily => '👨‍👩‍👧 משפחה';

  @override
  String get relationAlly => '🤝 ברית';

  @override
  String get relationRival => '🔥 מתחרה';

  @override
  String get relationMentor => '🎓 מנטור';

  @override
  String get relationBetrayal => '💔 בגידה';

  @override
  String get relationServant => '🛡️ משרת';

  @override
  String get relationPolitical => '🏛️ פוליטי';

  @override
  String get relationMysterious => '❓ מסתורי';

  @override
  String get relationDescription => 'תיאור';

  @override
  String get relationStrength => 'חוזק הקשר';

  @override
  String get relationDirection => 'כיוון';

  @override
  String get oneWay => 'דרך אחת';

  @override
  String get twoWay => 'דו כיווני';

  @override
  String get showAll => 'הכל';

  @override
  String get connections => 'קשרים';

  @override
  String get noRelationsYet => 'עדיין לא נוספו קשרי אופי.';

  @override
  String get selectCharacter => 'בחר דמות';

  @override
  String get fromCharacter => 'מ';

  @override
  String get toCharacter => 'ל';

  @override
  String get characterStatus => 'סטטוס';

  @override
  String get statusAlive => 'חי';

  @override
  String get statusDead => 'מת';

  @override
  String get statusMissing => 'חסר';

  @override
  String get statusUnknown => 'לא ידוע';

  @override
  String get firstAppearance => 'הופעה ראשונה';

  @override
  String get firstAppearanceHint => 'לדוגמה: פרק 3';

  @override
  String get personalityTraits => 'תכונות אישיות';

  @override
  String get addTrait => 'הוסף תכונה';

  @override
  String get traitName => 'שם תכונה';

  @override
  String get traitNameHint => 'לדוגמא: אומץ';

  @override
  String get traitValue => 'ערך (1-10)';

  @override
  String get characterGallery => 'גלריית דמויות';

  @override
  String get addImage => 'הוסף תמונה';

  @override
  String get characterProfile => 'פרופיל דמות';

  @override
  String get worldMap => 'מפת העולם';

  @override
  String get uploadMap => 'העלה מפה';

  @override
  String get addPin => 'הוסף סיכה';

  @override
  String get editPin => 'ערוך סיכה';

  @override
  String get pinTitle => 'שם מיקום';

  @override
  String get pinDescription => 'תיאור מיקום';

  @override
  String get noPinsYet => 'עדיין לא נוספו סיכות.';

  @override
  String get noMapYet => 'עדיין לא הועלתה מפת עולם.';

  @override
  String get tapToAddPin => 'הקש על המפה כדי להוסיף סיכה';

  @override
  String get authorControls => 'מחבר בקרות';

  @override
  String get visibilitySettings => 'הגדרות נראות';

  @override
  String get hideItem => 'הסתר';

  @override
  String get showItem => 'הצג';

  @override
  String get spoilerProtection => 'הגנת ספוילר';

  @override
  String get visibleAfterChapter => 'נראה לאחר פרק';

  @override
  String get worldStats => 'סטטיסטיקות עולמיות';

  @override
  String get hiddenItems => 'פריטים מוסתרים';

  @override
  String get visibleItems => 'פריטים גלויים';

  @override
  String get exploreWorld => 'חקור עולם';

  @override
  String get worldBuilding => 'בניין עולם';

  @override
  String get noContentYet => 'עדיין לא התווסף תוכן.';

  @override
  String get writeToCreateStory => 'כתוב כדי ליצור סיפור';

  @override
  String get recordToCreateStory => 'הקלט כדי ליצור סיפור';

  @override
  String get voiceNoteManagementDesc =>
      'לסיפור שלך מצורפת פתק קולי. מה היית רוצה לעשות?';

  @override
  String get draftAutoLoaded => 'הטיוטה נטענה אוטומטית';

  @override
  String get draftFound => 'נמצאה טיוטה';

  @override
  String get draftRestoreQuestion =>
      'יש לך טיוטה שלא נשמרה. האם תרצה לטעון אותו?';

  @override
  String get noDelete => 'לא, מחק';

  @override
  String get yesLoad => 'כן, טען';

  @override
  String get selectHint => 'בחר...';

  @override
  String get currentMembers => 'חברים נוכחיים';

  @override
  String get charactersCount => 'לספור תווים';

  @override
  String get wordCountLabel => 'לספור מילים';

  @override
  String get overview => 'סקירה כללית';

  @override
  String get analytics => 'אנליטיקס';

  @override
  String get quickLook => 'מבט מהיר';

  @override
  String get likesNoun => 'אוהב';

  @override
  String get commentsNoun => 'הערות';

  @override
  String get libraryNoun => 'ספריה';

  @override
  String get authorNoteTab => 'הערת המחבר';

  @override
  String get storyTip => 'טיפ לסיפור';

  @override
  String get dashboardAuthorNoteDesc =>
      'ודא שתמונת הכריכה שלך היא באיכות גבוהה. הקוראים לוחצים על כריכות אטרקטיביות 40% יותר.';

  @override
  String get formatInteractive => 'סיפור אינטראקטיבי';

  @override
  String get formatStandard => 'סטנדרטי';

  @override
  String get interactiveStoryDesc =>
      'צור פיקציה אינטראקטיבית עם שבילים מסועפים וסופים שונים המבוססים על בחירת הקורא.';

  @override
  String get standardStoryDesc =>
      'חווית קריאה לינארית מסורתית כתובה פרק אחר פרק.';

  @override
  String get nodes => 'צמתים';

  @override
  String get roadmap => 'מפת דרכים';

  @override
  String get howToWriteInteractive => 'איך לכתוב סיפור אינטראקטיבי?';

  @override
  String get howToWriteStep1Title => 'צור צומת התחלה';

  @override
  String get howToWriteStep1Desc =>
      'הצומת הראשון שאתה מוסיף הופך לנקודת הכניסה של הסיפור.';

  @override
  String get howToWriteStep2Title => 'כתוב טקסט סיפור';

  @override
  String get howToWriteStep2Desc => 'כתוב את הפסקאות שהקורא יראה בתוך הצומת.';

  @override
  String get howToWriteStep3Title => 'הוסף אפשרויות החלטה';

  @override
  String get howToWriteStep3Desc =>
      'הוסף כפתורים כמו \'לך שמאלה\', \'עבור ימינה\' עבור הקורא.';

  @override
  String get howToWriteStep4Title => 'קישור צמתים יחד';

  @override
  String get howToWriteStep4Desc => 'בחר לאיזה צומת כל החלטה מובילה.';

  @override
  String get howToWriteStep5Title => 'הגדר נקודות סיום';

  @override
  String get howToWriteStep5Desc =>
      'סמן צמתים היכן שהסיפור מסתיים כ\'נקודת סיום\'.';

  @override
  String get gotItClose => 'הבנתי, קרוב';

  @override
  String get totalNodes => 'סך צמתים';

  @override
  String get endPoints => 'נקודות סיום';

  @override
  String get noChoiceNodes => 'אין בחירות';

  @override
  String get unlinkedOptions => 'לא מקושר';

  @override
  String get fullyLinked => 'מקושר לחלוטין';

  @override
  String get missingLink => 'קישור חסר';

  @override
  String get noOptions => 'אין אפשרויות';

  @override
  String get endNode => 'סוף צומת';

  @override
  String get unlinked => 'לא מקושר';

  @override
  String get notSet => 'לא מוגדר';

  @override
  String nodeOptions(int count) {
    return 'אפשרויות: $count';
  }

  @override
  String get deleteNodeWarning =>
      'האם אתה בטוח שברצונך למחוק את הצומת הזה ואת האפשרויות המקושרות שלו?';

  @override
  String get treeStartNode => 'התחל צומת';

  @override
  String get treeNormalNode => 'צומת רגיל';

  @override
  String get treeEndNode => 'סוף צומת';

  @override
  String get treeWarning => 'חסר/שגיאה';

  @override
  String routeTo(String target) {
    return 'יעד: $target';
  }

  @override
  String get nodeEditor => 'עורך צומת';

  @override
  String get addNode => 'הוסף צומת חדש';

  @override
  String get editNode => 'ערוך צומת';

  @override
  String get nodeTitle => 'כותרת הצומת';

  @override
  String get nodeContent => 'תוכן סיפור';

  @override
  String get nodeTitleHint => 'לדוגמה: היער האפל';

  @override
  String get nodeContentHint => 'מה קורה בחלק הזה של הסיפור? תאר את הסצנה...';

  @override
  String get nodeIsEnd => 'האם זו נקודת סיום?';

  @override
  String get nodeIsEndDesc => 'אם נבחר, לא ניתנות אפשרויות והסיפור מסתיים כאן.';

  @override
  String get options => 'אפשרויות';

  @override
  String get addOption => 'הוסף אפשרות';

  @override
  String get optionTextHint => 'לדוגמה: ללכת עמוק יותר לתוך היער';

  @override
  String get targetNodeNotSet => 'צומת יעד לא הוגדר';

  @override
  String targetNodeSet(String target) {
    return 'יעד: $target';
  }

  @override
  String get selectTargetNode => 'בחר צומת יעד';

  @override
  String get nodeStartStart => 'התחל מחדש';

  @override
  String nodeTransitions(int count) {
    return 'שלב $count';
  }

  @override
  String get decisionRequired => 'נדרשת החלטה:';

  @override
  String get noOptionForReader => 'לא נוספו אפשרויות לקורא כאן.';

  @override
  String get optionNotLinked => 'אפשרות זו עדיין לא מקושרת לשום צומת!';

  @override
  String get storyEnd => 'הסוף';

  @override
  String storyEndSteps(int count) {
    return 'הגעת לסוף הזה בצעדים $count!';
  }

  @override
  String get storyEndChoices => 'הבחירות שלך הובילו אותך לסוף הזה.';

  @override
  String get playAgainDiff => 'שחק שוב עם אפשרויות שונות';

  @override
  String get badgeInteractive => 'אינטראקטיבי';

  @override
  String get badgeDuet => 'דואט';

  @override
  String get badgeAudioBook => 'ספר אודיו';

  @override
  String get likeLoginRequired => 'אתה צריך להיכנס כדי לעשות לייק.';

  @override
  String get giftLoginRequired => 'עליך להתחבר כדי לשלוח מתנה.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount מטבעות נשלחו למחבר! תודה לך 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'שליחת המתנה נכשלה: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'אירעה שגיאה: $error';
  }

  @override
  String get targetNodeNotFound => 'צומת היעד לא נמצא.';

  @override
  String get noDataFound => 'לא נמצאו נתונים.';

  @override
  String get goBack => 'חזור אחורה';

  @override
  String welcomeUser(String name) {
    return 'ברוך הבא, $name';
  }

  @override
  String get writeJourneyReady => 'מה אתה יכול לעשות היום במסע הסופר שלך?';

  @override
  String get coAuthors => 'מחברים שותפים';

  @override
  String get addCoAuthor => 'הוסף';

  @override
  String get noCoAuthorsYet => 'עדיין אין מחברים משותפים.';

  @override
  String get searchUserHint => 'חפש עם שם משתמש...';

  @override
  String get coAuthorInviteTitle => 'הזמנה של מחבר שותף';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName הוסיף אותך כמחבר שותף לסיפור \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'סיפור ללא שם';

  @override
  String get anonymousWriter => 'סופר';

  @override
  String currentlyEditing(String name) {
    return 'עריכה כרגע: $name';
  }

  @override
  String get unnamedCoAuthor => 'מחבר שותף';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'אנו ממליצים להשאיר לפחות 3 פרקים פנויים עבור Codex Originals. אם הקוראים יהנו מהפרקים הראשונים, הם ירצו לרכוש את שאר הסיפור.';

  @override
  String get swipeUpForNextCody => 'החלק למעלה ל-Cody\'s הבא';

  @override
  String get featuresSection => 'תכונות';

  @override
  String get codexWrapped => 'קודקס עטוף';

  @override
  String get codexWrappedDesc => 'סיכום הקריאה השנתי שלך';

  @override
  String get readingChallenges => 'אתגרי קריאה';

  @override
  String get readingChallengesDesc => 'הגדר את יעדי הקריאה שלך';

  @override
  String get writingStreak => 'רצף כתיבה';

  @override
  String get writingStreakDesc => 'עקוב אחר הרגלי הכתיבה היומי שלך';

  @override
  String get bookClubs => 'מועדוני ספרים';

  @override
  String get bookClubsDesc => 'קראו ודנו יחד';

  @override
  String get writingMarathon => 'מרתון כתיבה';

  @override
  String get writingMarathonDesc => 'אירועים בסגנון NaNoWriMo';

  @override
  String get wrappedLoading => 'מסכם את השנה שלך...';

  @override
  String get wrappedNoData => 'עדיין אין מספיק נתונים';

  @override
  String get wrappedNoDataDesc =>
      'המשך לקרוא ולכתוב כדי לפתוח את ה-Codex Wrapped שלך!';

  @override
  String get wrappedSwipe => 'החלק';

  @override
  String wrappedYourYear(int year) {
    return '$year הייתה השנה שלך!';
  }

  @override
  String get wrappedStoriesRead => 'לקרוא סיפורים';

  @override
  String get wrappedTopGenre => 'ז\'אנר מוביל';

  @override
  String get wrappedTopGenreDesc => 'הז\'אנר שגנב לך את הלב';

  @override
  String get wrappedReadingTime => 'זמן קריאה כולל';

  @override
  String get wrappedReadingTimeDesc => 'שעות של צלילה לתוך סיפורים';

  @override
  String get wrappedWordsRead => 'מרתון מילים';

  @override
  String get wrappedWordsReadDesc => 'מילים לקרוא';

  @override
  String get wrappedWriterSoul => 'נשמת הסופר';

  @override
  String get wrappedWriterSoulDesc => 'מילים שנכתבו';

  @override
  String wrappedPercentile(int percentile) {
    return 'אתה ב-$percentile% העליון!';
  }

  @override
  String get wrappedPercentileDesc => 'בין קוראי הקודקס';

  @override
  String get wrappedLongestStreak => 'הרצף הארוך ביותר';

  @override
  String get wrappedLongestStreakDesc => 'ימי כתיבה רצופים - מדהים!';

  @override
  String get quizTitle => 'איזו דמות אתה?';

  @override
  String get quizDesc => 'קח את חידון האישיות!';

  @override
  String get quizYouAre => 'אתה...';

  @override
  String quizShareText(String name) {
    return 'יש לי $name! איזו דמות אתה? #קודקס';
  }

  @override
  String get quizChatBtn => 'צ\'אט';

  @override
  String get quoteStudioTitle => 'כרטיס ציטוט';

  @override
  String get quoteStudioShareBtn => 'שתף';

  @override
  String get quoteCardTitle => 'כרטיס ציטוט';

  @override
  String get quoteShare => 'שתף';

  @override
  String get challengesTitle => 'אתגרי קריאה';

  @override
  String get challengesEmpty => 'עדיין לא נקבעו יעדים';

  @override
  String get challengesEmptyDesc =>
      'הגדר יעדי קריאה כדי להגביר את המוטיבציה שלך!';

  @override
  String get challengesAddGoal => 'הוסף יעד';

  @override
  String get challengesPickGoal => 'בחר יעד';

  @override
  String get challengesSetTarget => 'הגדר את היעד שלך';

  @override
  String challengesGoalSet(int target) {
    return 'היעד שנקבע: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year מטרת הקריאה';
  }

  @override
  String get challengeGenreExplorer => 'סייר הז\'אנרים';

  @override
  String get challengeNewAuthors => 'גילוי מחבר חדש';

  @override
  String get challengeReadingMarathon => 'מרתון קריאה';

  @override
  String get challengeChapterHunter => 'צייד פרק';

  @override
  String get streakTitle => 'רצף כתיבה';

  @override
  String get streakDaysInRow => 'ימים ברציפות';

  @override
  String streakLongest(int days) {
    return 'הארוך ביותר: $days ימים';
  }

  @override
  String get streakCalendar => 'כתיבת לוח שנה';

  @override
  String get streakDailyGoal => 'יעד יומי';

  @override
  String get streakRecordStreak => 'רצף שיא';

  @override
  String get streakFreezing => 'הפס קופא!';

  @override
  String get streakFreezingDesc =>
      'לא כתבת היום. הצל את הרצף שלך עבור 10 מטבעות!';

  @override
  String get streakRescue => 'הצלה';

  @override
  String get streakRescued => 'הפס ניצל! 🔥';

  @override
  String get streakNotEnoughCoins => 'אין מספיק מטבעות';

  @override
  String get streakLessLabel => 'פחות';

  @override
  String get streakMoreLabel => 'עוד';

  @override
  String get streakWords => 'מילים';

  @override
  String get bookClubTitle => 'מועדוני ספרים';

  @override
  String get bookClubDiscover => 'גלה';

  @override
  String get bookClubMine => 'המועדונים שלי';

  @override
  String get bookClubCreate => 'צור מועדון';

  @override
  String get bookClubJoin => 'הצטרף';

  @override
  String get bookClubJoined => 'הצטרפת למועדון! 🎉';

  @override
  String get bookClubCreated => 'מועדון נוצר! 🎉';

  @override
  String get bookClubNoClubs => 'עדיין אין מועדונים. צור את הראשון!';

  @override
  String get bookClubNoJoined => 'עדיין לא הצטרפת לאף מועדונים';

  @override
  String get bookClubName => 'שם המועדון';

  @override
  String get bookClubDescription => 'תיאור';

  @override
  String get bookClubStoryId => 'מזהה סיפור (אופציונלי)';

  @override
  String bookClubMembers(int count) {
    return 'חברי $count';
  }

  @override
  String get liveReadingTitle => 'קריאה חיה';

  @override
  String get liveLabel => 'בשידור חי';

  @override
  String get liveListeners => 'מאזינים';

  @override
  String get liveYouAreReading => 'אתה קורא';

  @override
  String get liveYouAreListening => 'מקשיבה';

  @override
  String get liveReading => 'אתה קורא';

  @override
  String get liveListening => 'מקשיבה';

  @override
  String get liveWriteMsg => 'כתוב הודעה...';

  @override
  String get liveChatHint => 'הקלד הודעה...';

  @override
  String get liveSessionEnded => 'הסשן הסתיים';

  @override
  String get betaReaderTitle => 'בחר ביטא קוראי';

  @override
  String get betaReaderInfo =>
      'קוראים נבחרים יכולים לקרוא ולהגיב על הפרק לפני פרסומו. ניתן לבחור עד 5 אנשים.';

  @override
  String betaReaderSend(int count) {
    return 'שלח ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'נשלח לקוראי בטא $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'לא נמצאו עוקבים';

  @override
  String get betaInviteTitle => '📝 הזמנה לקריאה בטא';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'הוזמנת לקרוא את \"$storyTitle\" - $storyTitle לפני פרסום!';
  }

  @override
  String get marathonTitle => 'מרתון כתיבה';

  @override
  String get marathonStyle => 'סגנון NaNoWriMo';

  @override
  String get marathonActiveEvents => 'אירועים פעילים';

  @override
  String get marathonLeaderboard => '🏆 Leaderboard';

  @override
  String get marathonNoEvents => 'אין אירועים פעילים כרגע';

  @override
  String get marathonComingSoon => 'המרתון הגדול מתחיל בנובמבר!';

  @override
  String get marathonJoin => 'הצטרף';

  @override
  String marathonTargetWords(int target) {
    return 'יעד: $target מילים';
  }

  @override
  String get marathonJoined => 'הצטרפת למרתון! ✍️';

  @override
  String get marathonWords => 'מילים';

  @override
  String marathonTarget(int count) {
    return 'יעד: $count מילים';
  }

  @override
  String marathonWordCount(int count) {
    return '$count מילים';
  }

  @override
  String get giftChapterTitle => '🎁 מתנת פרק!';

  @override
  String get giftChapterPrice => 'עבור 5 מטבעות';

  @override
  String get giftSearchUser => 'חפש משתמש...';

  @override
  String get giftSendBtn => 'שלח 🎁';

  @override
  String get giftNotEnoughCoins => 'אין מספיק מטבעות';

  @override
  String get giftAlreadyOwned => 'משתמש זה כבר הבעלים של הפרק הזה';

  @override
  String get giftNotifTitle => '🎁 מתנת פרק!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender העניק לך במתנה את הפרק \"$sender\"!';
  }

  @override
  String get audioComments => 'הערות אודיו';

  @override
  String get audioCommentsRecord => 'הקלט';

  @override
  String get audioCommentsStop => 'עצור';

  @override
  String get audioCommentsEmpty => 'עדיין אין הערות אודיו. תהיה הראשון! 🎙️';

  @override
  String get audioCommentAdded => 'נוספה הערת אודיו!';

  @override
  String get spoilerLabel => '⚠️ ספוילר - הקש כדי לחשוף';

  @override
  String purchaseBuyAll(int price) {
    return 'קנה הכל ($price מטבעות)';
  }

  @override
  String get purchaseBuyAllDesc => 'בטל את הנעילה של כל הפרקים בבת אחת';

  @override
  String get purchaseBuyAllTitle => 'קנה את כל הפרקים';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'לפתוח את כל הפרקים עבור מטבעות $price? (20% הנחה!)';
  }

  @override
  String get purchaseBuyBtn => 'קנה';

  @override
  String get purchaseSuccess => 'כל הפרקים לא נעולים! 🎉';

  @override
  String get pdfExportTitle => 'הורד כ-PDF';

  @override
  String get pdfExportDesc => 'קרא את הסיפור במצב לא מקוון';

  @override
  String get pdfGenerating => 'יוצר PDF...';

  @override
  String get pdfGenerateError => 'לא ניתן היה ליצור PDF';

  @override
  String get voiceMappingTitle => 'מיפוי קולי';

  @override
  String get voiceMappingSave => 'שמור';

  @override
  String get voiceMappingInfo =>
      'בחר קול אחר עבור כל דמות. במהלך קריאת TTS, דיאלוגים יקראו עם הקול המופה.';

  @override
  String get voiceMappingSaved => 'מיפוי קול נשמר! 🎙️';

  @override
  String get voiceMappingNarrator => 'קריין';

  @override
  String get fanficLabel => 'ספרות מעריצים';

  @override
  String get fanficOriginalStory => 'סיפור מקורי';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'האם זו ספרת מעריצים?';

  @override
  String get fanficSelectOriginal => 'בחר את הסיפור המקורי';

  @override
  String get storyViews => 'צפיות';

  @override
  String get storyLikes => 'אוהב';

  @override
  String get storyStatus => 'סטטוס';

  @override
  String get storyCompleted => 'הושלם';

  @override
  String get storyOngoing => 'מתמשך';

  @override
  String get storyCopyright => 'זכויות יוצרים';

  @override
  String get storyAllRightsReserved => 'כל הזכויות שמורות';

  @override
  String get storyTargetAudience => 'קהל יעד';

  @override
  String get storyGeneral => 'כללי';

  @override
  String storyChapter(int num) {
    return 'פרק $num';
  }

  @override
  String get settingsLibrary => 'ספריה';

  @override
  String get editorPicksManagement => 'ניהול בחירות העורך';

  @override
  String get editorPicksAddList => 'הוסף רשימה';

  @override
  String get editorPicksCreateNew => 'צור חדש';

  @override
  String get editorPicksShowOnHome => 'הצג בדף הבית';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'כאשר תכונה זו כבויה, בחירות לא יופיעו בדף הבית.';

  @override
  String get editorPicksNoneYet => 'אין עדיין בחירות של העורך';

  @override
  String get editorPicksGetStarted => 'התחל עם \"הוסף רשימה\" או \"צור חדש\"';

  @override
  String get editorPicksUntitled => 'ללא כותרת';

  @override
  String get editorPicksUnknown => 'לא ידוע';

  @override
  String editorPicksStoryCount(int count) {
    return '$count סיפורים';
  }

  @override
  String get editorPicksDeactivate => 'השבת';

  @override
  String get editorPicksActivate => 'הפעל';

  @override
  String get editorPicksChangePriority => 'שנה עדיפות';

  @override
  String get editorPicksEdit => 'ערוך';

  @override
  String get editorPicksDeleteLabel => 'מחק';

  @override
  String get editorPicksPriorityHint => 'עדיפות (גבוהה = למעלה)';

  @override
  String get editorPicksCancel => 'ביטול';

  @override
  String get editorPicksSave => 'שמור';

  @override
  String get editorPicksDeleteTitle => 'מחק בחירה';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" יימחק. אתה בטוח?';
  }

  @override
  String get editorPicksDeleteButton => 'מחק';

  @override
  String get editorPicksImportPublicLists => 'ייבוא רשימות ציבוריות';

  @override
  String get editorPicksNoPublicLists => 'לא נמצאו רשימות קריאה ציבוריות';

  @override
  String get editorPicksUnnamed => 'ללא שם';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator סיפורים';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" נוסף לבחירות העורך!';
  }

  @override
  String get editorPicksDefaultCurator => 'עורכי קודקס';

  @override
  String get editorPicksNewPickTitle => 'בחירת העורך החדשה';

  @override
  String get editorPicksTitleLabel => 'כותרת';

  @override
  String get editorPicksTitleHint => 'לימים גשומים...';

  @override
  String get editorPicksCuratorLabel => 'שם העורך';

  @override
  String get editorPicksCoverUrlLabel => 'כתובת אתר כיסוי (אופציונלי)';

  @override
  String get editorPicksTagsLabel => 'תגים (מופרדים בפסיק)';

  @override
  String get editorPicksTagsHint => 'רומנטי, הרפתקאות';

  @override
  String get editorPicksCreateButton => 'צור';

  @override
  String get editorPicksCreatedSuccess => 'נוצרה בחירה חדשה!';

  @override
  String get editorPicksEditTitle => 'ערוך בחירה';

  @override
  String get editorPicksCoverUrlShort => 'כתובת אתר כיסוי';

  @override
  String get editorPicksTagsShortLabel => 'תגיות (פסיק)';

  @override
  String get editorPicksUpdateButton => 'עדכון';

  @override
  String get editorPicksSectionTitle => 'בחירות העורך';

  @override
  String get storyDnaTitle => 'ה-DNA של הסיפור שלך';

  @override
  String get storyDnaSubtitle => 'הרגלי הקריאה שלך';

  @override
  String get writerStories => 'סיפורים';

  @override
  String get writerReads => 'קורא';

  @override
  String get writerFollowers => 'עוקבים';

  @override
  String get searchInStories => 'חפש בסיפורים...';

  @override
  String get collaboratorsTab => 'משתפי פעולה';

  @override
  String get quickActions => 'פעולות מהירות';

  @override
  String get previewAction => 'תצוגה מקדימה';

  @override
  String get finishAction => 'סיים';

  @override
  String get continueAction => 'המשך';

  @override
  String get mapTab => 'מפה';

  @override
  String get relationsTab => 'יחסים';

  @override
  String get detailedAnalysis => 'ניתוח מפורט';

  @override
  String get analyticsSubtitle => 'גלה את ביצועי הסיפור והקהל שלך.';

  @override
  String get editMetadata => 'ערוך מטא נתונים';

  @override
  String get markAsCompleted => 'סמן כהושלם';

  @override
  String get markAsOngoing => 'סמן כמתמשך';

  @override
  String get dangerZone => 'אזור הסכנה';

  @override
  String get deleteStoryPermanently => 'מחק את הסיפור לצמיתות';

  @override
  String get globalRanking => 'דירוג גלובלי';

  @override
  String get newAudioChapterTitle => 'פרק אודיו חדש';

  @override
  String get untitledStory => 'ללא כותרת';

  @override
  String get anAuthor => 'מחבר';

  @override
  String get tapToContinue => 'הקש כדי להמשיך';

  @override
  String get deleteDraft => 'מחק טיוטה';

  @override
  String get deleteDraftConfirm =>
      'האם אתה בטוח שברצונך למחוק לצמיתות את הטיוטה הזו?';

  @override
  String get deleteAction => 'מחק';

  @override
  String get analysisTab => 'ניתוח';

  @override
  String get notEnoughChaptersForAnalysis => 'אין מספיק פרקים לניתוח.';

  @override
  String get engagementScore => 'ציון מעורבות';

  @override
  String get readingConsistency => 'עקביות בקריאה';

  @override
  String get chapterTransitionRate => 'שיעור מעבר פרק (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'ניהול מנוי';

  @override
  String get mySubscribers => 'המנויים שלי';

  @override
  String get mySubscribersDesc => 'הצג את המנויים שלך';

  @override
  String get appearance => 'מראה';

  @override
  String get mySubscriptionsTitle => 'המנויים שלי';

  @override
  String get webVersionBeta => 'גרסת אינטרנט (ביטא)';

  @override
  String get webServer => 'שרת אינטרנט';

  @override
  String webServerRunning(String url) {
    return 'פועל: $url';
  }

  @override
  String get webServerDesc => 'כתוב את הסיפורים שלך מדפדפן שולחן העבודה שלך';

  @override
  String get addressCopied => 'הכתובת הועתקה ללוח!';

  @override
  String get webVersionTitle => 'גרסת קודקס אינטרנט';

  @override
  String get betaLabel => 'בטא';

  @override
  String get webVersionDesc =>
      'גרסת האינטרנט של Codex נמצאת כעת בגרסת בטא ובפיתוח פעיל. תכונה זו זמינה בלעדית למחברים המשתמשים באפליקציה.';

  @override
  String get whyWebVersion => 'למה גרסת אינטרנט?';

  @override
  String get webFeature1 =>
      'כתוב בנוחות על מסך גדול - השתמש במסך הרחב של שולחן העבודה ובמקלדת המלאה כדי לכתוב את הסיפורים שלך ביעילות רבה יותר.';

  @override
  String get webFeature2 =>
      'סנכרון מיידי - כל מה שאתה כותב בטלפון או באינטרנט מופיע באופן מיידי בפלטפורמה השנייה.';

  @override
  String get webFeature3 =>
      'חווית כתיבה מקצועית - קח את חווית המחבר שלך לשלב הבא עם עורך רחב יותר, סרגל כלים מתקדם וממשק מותאם לשולחן העבודה.';

  @override
  String get connectionInfo => 'מידע על חיבור';

  @override
  String get connectionDesc =>
      'פתח את הכתובת למעלה בדפדפן של המחשב שלך. הטלפון והמחשב שלך חייבים להיות באותה רשת Wi-Fi.';

  @override
  String get betaWarning =>
      'תכונות מסוימות עשויות להיות מוגבלות במהלך בטא, או שגיאות בלתי צפויות עשויות להתרחש. הוא תומך ב-13 שפות שונות אך ייתכן שחסרים תרגומים. המשוב שלך מאוד חשוב לנו.';

  @override
  String get okButton => 'בסדר';

  @override
  String get themeTitle => 'נושא';

  @override
  String get themeLight => 'אור';

  @override
  String get themeDark => 'כהה';

  @override
  String get themeSystem => 'מערכת';

  @override
  String get chooseTheme => 'בחר נושא';

  @override
  String get followDeviceSetting => 'עקוב אחר הגדרות המכשיר';

  @override
  String get brightTheme => 'נושא מואר';

  @override
  String get darkThemeDesc => 'נושא אפל';

  @override
  String get wrappedTotalReadTime => 'זמן קריאה כולל';

  @override
  String get wrappedReadHoursDesc => 'שעות צללו לתוך סיפורים';

  @override
  String get wrappedWordMarathon => 'מרתון מילים';

  @override
  String get wrappedAuthorSoul => 'סופר נשמה';

  @override
  String get wrappedWordsWrittenDesc => 'מילים שנכתבו';

  @override
  String wrappedTopPercentile(int percentile) {
    return '$percentile% מובילים';
  }

  @override
  String get wrappedAmongReaders => 'בין קוראי הקודקס';

  @override
  String wrappedStreakDays(int days) {
    return '$days ימים';
  }

  @override
  String get wrappedStreakDesc => 'כתב ברציפות - מדהים!';

  @override
  String get wrappedKeepExploring => 'המשך לחקור!';

  @override
  String get challengeYearlyBooksDesc => 'כמה סיפורים תקרא השנה?';

  @override
  String get challengeMonthlyGenres => 'סייר הז\'אנרים';

  @override
  String get challengeMonthlyGenresDesc => 'קרא סיפורים בז\'אנרים שונים החודש';

  @override
  String get challengeNewAuthorsDesc => 'גלה מחברים חדשים השנה';

  @override
  String get challengeReadingHours => 'מרתון קריאה';

  @override
  String get challengeReadingHoursDesc => 'כמה שעות תקרא השנה?';

  @override
  String get challengeChaptersRead => 'צייד פרק';

  @override
  String get challengeChaptersReadDesc => 'כמה פרקים תסיים השנה?';

  @override
  String get challengeTypeTitle1 => 'יעד קריאה שנתי';

  @override
  String get challengeTypeTitle2 => 'סייר הז\'אנרים';

  @override
  String get challengeTypeTitle3 => 'גילוי מחבר חדש';

  @override
  String get challengeTypeTitle4 => 'מרתון קריאה';

  @override
  String get challengeTypeTitle5 => 'צייד פרק';

  @override
  String get challengeTypeDesc1 => 'לקרוא סיפורים';

  @override
  String get challengeTypeDesc2 => 'לגלות ז\'אנרים שונים';

  @override
  String get challengeTypeDesc3 => 'לגלות מחברים חדשים';

  @override
  String get challengeTypeDesc4 => 'לקרוא שעות';

  @override
  String get challengeTypeDesc5 => 'לסיים פרקים';

  @override
  String get bookClubNotStarted => 'עוד לא התחיל';

  @override
  String get bookClubDefaultName => 'מועדון ספרים';

  @override
  String get bookClubWeek1 => 'שבוע 1';

  @override
  String get challengeDefault => 'אתגר';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'מקליד...';

  @override
  String get startChatConversation =>
      'שלח את ההודעה הראשונה כדי להתחיל את השיחה.';

  @override
  String get chatBubblePost => 'פוסט';

  @override
  String get chatBubblePostNotFound => 'הפוסט לא נמצא';

  @override
  String get chatBubbleAnonymous => 'אנונימי';

  @override
  String get chatBubbleStory => 'סיפור';

  @override
  String get chatBubbleRead => 'קרא';

  @override
  String get errorLoadingContent => 'שגיאה בטעינת תוכן.';

  @override
  String get newLikeTitle => 'לייק חדש!';

  @override
  String chapterWithNumber(int number) {
    return 'פרק $number';
  }

  @override
  String get nextChapter => 'הפרק הבא';

  @override
  String get prevChapter => 'הפרק הקודם';

  @override
  String get shareSelectedText => 'שתף טקסט נבחר';

  @override
  String get selectTextFirst => 'תחילה בחר טקסט';

  @override
  String get shareAsDiscussionDescription => 'שתף כפוסט בדיונים';

  @override
  String get shareStoryToFriendDescription => 'שלח את הסיפור כמסר';

  @override
  String get selectTextToShare => 'בחר טקסט לשיתוף';

  @override
  String get autoArrange => 'סידור אוטומטי';

  @override
  String get factionPowerInfluence => 'ערכי כוח והשפעה';

  @override
  String get factionPower => 'כוח';

  @override
  String get factionInfluence => 'השפעה';

  @override
  String get factionLeader => 'ראש סיעה';

  @override
  String get factionLeaderRole => 'מנהיג';

  @override
  String get factionNoLeaderSelected => 'לא נבחר מנהיג';

  @override
  String get factionNoLeader => 'אין מנהיג';

  @override
  String get factionNoMembers => 'אין עדיין חברים בסיעה הזו.';

  @override
  String factionPowerPercent(String value) {
    return 'כוח סיעה: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'השפעה: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'מנהיג: $name';
  }

  @override
  String get factionPowerLabel => 'כוח';

  @override
  String get factionInfluenceLabel => 'השפעה';

  @override
  String get timelineDateLabel => 'תאריך / שעה';

  @override
  String get mapLoadError => 'לא ניתן היה לטעון את המפה (CORS / רשת)';

  @override
  String get mapCartographyPanel => 'פאנל קרטוגרפיה';

  @override
  String get mapAllLocations => 'כל המיקומים';

  @override
  String get mapNoLocationsFound => 'לא נמצאו מיקומים.';

  @override
  String get mapPinLocationType => 'סוג מיקום';

  @override
  String get mapPinDefault => 'נקודת סטנדרט';

  @override
  String get mapPinCastle => 'טירה / מעוז';

  @override
  String get mapPinCity => 'עיר / התנחלות';

  @override
  String get mapPinForest => 'יער / אזור';

  @override
  String get mapPinDungeon => 'צינוק / מרתף';

  @override
  String get mapPinTemple => 'מקדש / אזור קדוש';

  @override
  String get relationTreeView => 'אילן יוחסין';

  @override
  String get relationNetworkView => 'רשת קשרים';

  @override
  String generationLevel(int level) {
    return 'דור $level';
  }

  @override
  String get spouse => 'בן זוג';

  @override
  String get siblings => 'אחים';

  @override
  String get descendants => 'צאצאים';

  @override
  String get ancestors => 'אבות';

  @override
  String get familyTreeTab => 'אילן יוחסין';

  @override
  String get moreFamilyTrees => 'עוד';

  @override
  String get createFamilyTree => 'צור אילן יוחסין';

  @override
  String get familyTreeName => 'שם משפחה';

  @override
  String get familyTreeNameHint => 'למשל משפחת קרולי';

  @override
  String get addFamilyMember => 'הוסף חבר';

  @override
  String get editFamilyMember => 'ערוך חבר';

  @override
  String get memberName => 'שם';

  @override
  String get memberNameHint => 'הזן את שם האדם';

  @override
  String get relatedTo => 'קשור ל';

  @override
  String get relationLabelTitle => 'מערכת יחסים';

  @override
  String get relationLabelHint => 'למשל בן, בת, בן זוג, נכד...';

  @override
  String get familyFounder => 'מייסד המשפחה';

  @override
  String get noFamilyTreesYet => 'עדיין לא נוצרו עצי משפחה.';

  @override
  String get noMembersYet => 'עדיין אין חברים בעץ זה.\nהתחל בהוספת המייסד.';

  @override
  String get deleteFamilyTree => 'מחק אילן יוחסין';

  @override
  String get deleteMember => 'מחק חבר';

  @override
  String get familyTreeDeleteConfirm =>
      'האם אתה בטוח שברצונך למחוק את עץ המשפחה הזה ואת כל חבריו?';

  @override
  String get memberDeleteConfirm => 'האם אתה בטוח שברצונך למחוק חבר זה?';

  @override
  String get familyTreeCreated => 'נוצר אילן יוחסין.';

  @override
  String get selectNone => 'אין (אב שורש)';

  @override
  String get founderLabel => 'מייסד';

  @override
  String get swipeUpDiscover => 'החלק למעלה כדי לגלות';

  @override
  String get postSaved => 'הפוסט נשמר!';

  @override
  String get postUnsaved => 'הפוסט הוסר מהשמור.';

  @override
  String dailySwipesRemaining(int count) {
    return 'החלקות יומי שמאלה: $count';
  }

  @override
  String get matchEveryone => 'כולם';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'עניין משותף: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'טעם בדיוני משותף ✍️';

  @override
  String get authorCompatibility => 'תאימות מחבר ✨';

  @override
  String get itsAMatch => 'זה משחק! 🎉';

  @override
  String get icebreakerPrompt =>
      'שובר קרח: שאל אותם:\n\"מה הכי נותן לך השראה כשאתה כותב?\" ✍️';

  @override
  String get addBook => 'הוסף ספר';

  @override
  String get matchProfilePreviewReason => 'תצוגה מקדימה של פרופיל ✨';

  @override
  String get profileDefaultName => 'שם';

  @override
  String get genrePsychology => 'פסיכולוגיה';

  @override
  String get genrePersonalGrowth => 'צמיחה אישית';

  @override
  String get focusModeTitle => 'מצב פוקוס (פומודורו)';

  @override
  String get focusModeTooltip => 'מצב פוקוס (פומודורו)';

  @override
  String get focusModeDescription =>
      'הגדר את זמן הקריאה שלך והשאר ממוקד. תרוויח 25 XP כשיגמר הזמן!';

  @override
  String get focusModeComplete => 'השלמת בהצלחה מצב פוקוס! הרווחת 25 XP.';

  @override
  String get focusModeCongrats => 'מזל טוב!';

  @override
  String get focusModeClose => 'סגור';

  @override
  String get focusModePause => 'השהה';

  @override
  String get focusModeResume => 'קורות חיים';

  @override
  String get focusModeStop => 'עצור';

  @override
  String get focusModeTestLabel => '10 שניות (מצב בדיקה)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes דקות';
  }

  @override
  String get messagesTab => 'הודעות';

  @override
  String get newDiscussion => 'דיון חדש';

  @override
  String get filters => 'מסננים';

  @override
  String get allPosts => 'כל הפוסטים';

  @override
  String get popularTopics => 'נושאים פופולריים';

  @override
  String get myPosts => 'הפוסטים שלי';

  @override
  String get communityFeed => 'עדכון קהילתי';

  @override
  String get searchDiscussionsHint => 'חפש דיונים...';

  @override
  String get popupAnnouncements => 'הודעות קופצות';

  @override
  String get popupAnnouncementsDesc =>
      'נהל חלונות קופצים של הודעות מותאמות אישית המוצגות למשתמשים בעת השקת האפליקציה והאינטרנט.';

  @override
  String get newPopupAnnouncement => 'הכרזה קופצת חדשה';

  @override
  String get editPopupAnnouncement => 'ערוך הודעה';

  @override
  String get popupTitle => 'כותרת ההודעה';

  @override
  String get popupMessage => 'הודעת הכרזה';

  @override
  String get popupImageUrl => 'כתובת אתר של תמונת באנר (אופציונלי)';

  @override
  String get popupButtonText => 'טקסט לחצן';

  @override
  String get popupActionUrl => 'קישור פעולה (כתובת אתר - אופציונלי)';

  @override
  String get popupActiveDays => 'משך תצוגה';

  @override
  String get popupPlatform => 'פלטפורמת יעד';

  @override
  String get popupAllPlatforms => 'כל הפלטפורמות';

  @override
  String get popupOnlyMobile => 'רק נייד';

  @override
  String get popupOnlyWeb => 'רק אינטרנט';

  @override
  String get popupPublishNow => 'פרסם עכשיו';

  @override
  String get popupAutoTranslateAll => 'תרגם לכל השפות';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ תורגם אוטומטית בהצלחה ל-13 שפות! בדוק את הכרטיסיות כדי לסקור.';

  @override
  String get popupPreview => 'תצוגה מקדימה';

  @override
  String get popupPreviewMode => 'מצב תצוגה מקדימה (בדיקת מנהל מערכת)';

  @override
  String get popupStatistics => 'סטטיסטיקה';

  @override
  String get popupViews => 'צפיות';

  @override
  String get popupClicks => 'קליקים';

  @override
  String get popupCtr => 'שיעור קליקים (CTR)';

  @override
  String get popupRemainingDays => 'משך הזמן הנותר';

  @override
  String get popupUnlimited => 'ללא הגבלה / בלתי מוגבל';

  @override
  String get popupResetStats => 'אפס סטטיסטיקה';

  @override
  String get popupDeleteConfirm => 'האם אתה בטוח שברצונך למחוק הודעה זו?';

  @override
  String get popupResetStatsConfirm =>
      'האם אתה בטוח שברצונך לאפס מונים סטטיסטיים?';

  @override
  String get popupNoAnnouncements => 'עדיין לא נוספו הודעות קופצות.';

  @override
  String get popupInspectNow => 'בדוק עכשיו';

  @override
  String get subscriptionMobileOnlyNotice =>
      'כדי להירשם למחבר ולגשת לתוכן פרימיום, אנא השתמש באפליקציית Codex לנייד.';

  @override
  String get subscriptionRequiredNotice => 'בקשת המנוי אינה מאושרת או פעילה.';

  @override
  String get directMessages => 'הודעות ישירות';

  @override
  String get selectChatToStart => 'בחר שיחה מהרשימה כדי להתחיל בצ\'אט.';

  @override
  String get searchChats => 'חפש בצ\'אטים או משתמשים...';

  @override
  String get typeYourMessage => 'הקלד הודעה...';

  @override
  String get onlineNow => 'באינטרנט';

  @override
  String get adminPortal => 'פורטל ניהול Codex';

  @override
  String get adminPortalSubtitle => 'מרכז ניהול מערכת, תוכן ומשתמשים מלא';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'מחק את הסיפור';

  @override
  String get kullanicilarinCihazDilineGore =>
      'הוא שולח התראות פרחי אימוג\'י בהתאם לשפת המכשיר של המשתמשים.';

  @override
  String get profilBasariylaTamamlandi => 'הפרופיל הושלם בהצלחה!';

  @override
  String get yetkisizErisim => '⛔ גישה לא מורשית';

  @override
  String get yeniHikayeBaslat => 'התחל סיפור חדש';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'תמונה גדולה שתופיע בראש הפרופיל שלך. מומלץ: 1500x500 פיקסלים';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ הודעה נשלחה לספירת משתמש!';

  @override
  String get buHikayeYetiskinIcerik => 'הסיפור הזה מכיל תוכן למבוגרים.';

  @override
  String get gider => 'הוצאה';

  @override
  String get dugumKaydedildi => 'הצומת נשמר.';

  @override
  String get str1Bolum => 'פרק 1';

  @override
  String get yeniBolumYaz => 'כתוב פרק חדש';

  @override
  String get hikayeYayinlansinMi => 'לפרסם את הסיפור?';

  @override
  String get kanalBulunamadi => 'הערוץ לא נמצא.';

  @override
  String get str7Gun1Hafta => '7 ימים (שבוע אחד)';

  @override
  String get hataNexterror => 'שגיאה: next.error';

  @override
  String get paraKazanmaSatinAlma => 'להרוויח כסף, רכישה ואחריות';

  @override
  String get istatistiklerSifirlandi => 'הסטטיסטיקה אופסה.';

  @override
  String get henuzYorumYoknilkYorumu => 'אין תגובות עדיין.\\nהיה הראשון להגיב!';

  @override
  String get ellerSerbestAkilliKaydirma => 'גלילה חכמה ללא ידיים';

  @override
  String get bolumBasligiYazin => 'כתוב כותרת מדור...';

  @override
  String get hikayeyiSil1 => 'מחק סיפור';

  @override
  String get bosBolumEkle => 'הוסף מדור ריק';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'אתה לא יכול לשלוח מתנות לסיפור שלך!';

  @override
  String get ortalamaOkumaSuresi => 'זמן קריאה ממוצע';

  @override
  String get kapakFotografiGuncellendi => 'תמונת השער עודכנה!';

  @override
  String get buHikayeIcinHediye =>
      'תכונת שליחת המתנות אינה פעילה עבור הסיפור הזה.';

  @override
  String get henuzTartismaBulunmuyor => 'אין דיונים עדיין.';

  @override
  String get girisYapmalisiniz => 'עליך להיכנס.';

  @override
  String get sihirbazMaceraniziHazirladi => 'הקוסם הכין את ההרפתקה שלך!';

  @override
  String get magazaUrunIdSku => 'מזהה מוצר בחנות (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => 'שלח הודעה לכל המשתמשים';

  @override
  String get bolumleriYonet => 'נהל מדורים';

  @override
  String get girisYapmanizGerekiyor => 'אתה צריך להתחבר';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'כאשר אתה מוסיף צמתים, מפת הדרכים תיווצר באופן אוטומטי.';

  @override
  String get islemYapiliyor => 'עסקה בעיצומה...';

  @override
  String get ulkeDagilimi => '🌍 הפצה למדינה';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(נתונים[';

  @override
  String get metinKopyalandi => 'הטקסט הועתק';

  @override
  String get secenekI1Orn => 'אפשרות i + 1 (לדוגמה: הזז שמאלה)';

  @override
  String get profilFotografi => 'תמונת פרופיל';

  @override
  String get sonGuncellenen => 'עודכן לאחרונה';

  @override
  String get sesDosyasiBasariylaYuklendi => 'קובץ האודיו הועלה בהצלחה.';

  @override
  String get buyut => 'להגדיל';

  @override
  String get hikayeBasariylaSilindi => 'הסיפור נמחק בהצלחה.';

  @override
  String get henuzKullaniciDilVerisi => 'עדיין אין נתוני שפת משתמש.';

  @override
  String get codexYoneticiKonsolu => 'מסוף הניהול של Codex';

  @override
  String get str30Gun1Ay => '30 ימים (חודש אחד)';

  @override
  String get sesEsleme => 'התאמת קול';

  @override
  String get pleaseSelectAChannel => 'אנא בחר תמונת ערוץ';

  @override
  String get coinMiktari => 'סכום מטבע';

  @override
  String get siralamayiGuncelle => 'עדכן דירוג';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. כל הזכויות שמורות.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'ההצבעה שלך נרשמה בהצלחה! גורלו של הסיפור נקבע.';

  @override
  String get gelir => 'הכנסה';

  @override
  String get birMesajYazinGondermek =>
      'הקלד הודעה... (Enter כדי לשלוח, Shift+Enter לשורה חדשה)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'נהל את אבטחת החשבון והעדפות המשתמש שלך.';

  @override
  String get profilFotografiGuncellendi => 'תמונת הפרופיל עודכנה!';

  @override
  String get profiliGor => 'ראה פרופיל';

  @override
  String get gelismisOzellikler => 'תכונות מתקדמות';

  @override
  String get sekmeBulunamadi => 'הכרטיסייה לא נמצאה';

  @override
  String get appleGirisHatasiE => 'שגיאת התחברות של אפל: ה';

  @override
  String get profiliGoruntule => 'צפה בפרופיל';

  @override
  String get detayIcinTikla => 'לחץ לפרטים';

  @override
  String get yapayZekaOzellikleriniTum =>
      'הפעל/כיבוי תכונות AI עבור כל המשתמשים.';

  @override
  String get str1BuradanBasla => '1. התחל כאן';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'האם אתה בטוח שברצונך להתנתק מהחשבון שלך?';

  @override
  String get ornekAlintiEkle => '🎲 הוסף הצעת מחיר לדוגמה';

  @override
  String get str3Gun => '3 ימים';

  @override
  String get hikayeDallanmaHaritasi => 'מפת הסתעפות סיפור';

  @override
  String get enCokOkunan10 => '10 הסיפורים הנקראים ביותר';

  @override
  String get yazarVeyaKullaniciAra => 'חפש מחבר או משתמש...';

  @override
  String get buyuMaceraOkulVe => 'קסמים, הרפתקאות, בית ספר ויקומים סוחפים';

  @override
  String get ornCodex32Buyuk => 'לדוגמה: עדכון מרכזי של Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'צור והעלה מחיצה חדשה';

  @override
  String get otomatikTaslakOlusturur => 'יוצר טיוטות באופן אוטומטי';

  @override
  String get yorumunuzuYazin => 'כתוב את התגובה שלך...';

  @override
  String get lutfenBirHikayeSecin => 'אנא בחר סיפור.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'פרסם כסיפור בתשלום';

  @override
  String get degistir => 'שנה';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ הודעה נשלחה לספירת משתמש בשפות[שפת נבחרה]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'לא נמצאו קבצים להפעלה';

  @override
  String get yoneticiPaneliniAc => 'פתח את לוח הניהול';

  @override
  String get siralama => 'הסדר';

  @override
  String get henuzMesajinizYok => 'אין לך עדיין הודעות';

  @override
  String get str10801620Onerilir => 'מומלץ 1080×1620';

  @override
  String get okumaHizi => 'מהירות קריאה';

  @override
  String get lutfenEnAzBir => 'נא למלא את הכותרת וטקסט ההודעה בשפה אחת לפחות.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'קישור הפניה (כתובת אתר - משותף לכל השפות)';

  @override
  String get str14Gun2Hafta => '14 ימים (שבועיים)';

  @override
  String get str10Bolum => '10 פרקים';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'אין עדיין נתוני מגדר.';

  @override
  String get platformKurallariKullanimKosullari =>
      'כללי הפלטפורמה, תנאי השימוש ומדיניות הפרטיות.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'אווטאר מעגלי שיופיע בסיפורים ובתגובות שלך.';

  @override
  String get sehirDagilimi => '🏙️ הפצת עיר';

  @override
  String get tumKullanicilaraBildirimGonderir => 'שולח התראה לכל המשתמשים.';

  @override
  String get tumHayaletVerileriSiler =>
      'מוחק את כל נתוני הרפאים ומסנכרן את המונים לנתונים אמיתיים.';

  @override
  String get altin => 'זהב';

  @override
  String get enCokBegenilen => 'הכי אהבתי';

  @override
  String get magazaUrunId => 'מזהה מוצר בחנות';

  @override
  String get enFazla2Secenek => 'מקסימום 2 אפשרויות';

  @override
  String get kisaBirAltNot => 'אתה יכול להוסיף הערת שוליים קצרה או הקשר.';

  @override
  String get kapakResmiSec => 'בחר תמונת שער';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'טקסט הודעה שיוצג למשתמשים...';

  @override
  String get buBolumuSilmekIstediginize =>
      'האם אתה בטוח שברצונך למחוק את הקטע הזה? לא ניתן לבטל פעולה זו.';

  @override
  String get nasilYapilir => 'איך?';

  @override
  String get dileOzelBildirim => 'הודעה ספציפית לשפה';

  @override
  String get fotografYuklenemediE => 'טעינת התמונה נכשלה: ה';

  @override
  String get yeniBolumOlusturulduVe => 'קטע חדש נוצר וקישר: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis => 'עדיין לא נשלחו הודעות לערוץ.';

  @override
  String get ozelBirArkaPlan =>
      'העלה תמונת רקע מותאמת אישית או התאם אישית מעברי צבע.';

  @override
  String get yeniDuyuru => 'הודעה חדשה';

  @override
  String get str90Gun3Ay => '90 ימים (3 חודשים)';

  @override
  String get duyuruSilindi => 'ההודעה נמחקה.';

  @override
  String get hataSnapshoterror => 'שגיאה: snapshot.error';

  @override
  String get yorumGonderilemedi => 'לא ניתן לשלוח תגובה.';

  @override
  String get duyuruyuSil => 'מחק הודעה';

  @override
  String get buHikayeyeIlkYorumu => 'היה הראשון להגיב על הסיפור הזה!';

  @override
  String get ilkBolumuYaz => 'כתוב את הפרק הראשון';

  @override
  String get gelismisDuzenleyici => 'עורך מתקדם';

  @override
  String get bildirimIcerigi => 'תוכן הודעה';

  @override
  String get bolumBasligi => 'כותרת המדור...';

  @override
  String get buHikayeninTelifHaklari =>
      'זכויות היוצרים של הסיפור הזה שייכות לי.';

  @override
  String get coinMiktari1 => 'כמות המטבעות';

  @override
  String get sesEslemeleriKaydedildi => 'התאמות קוליות הוקלטו!';

  @override
  String get str3YazarNotuAciklama => '3. הערת המחבר/תיאור (אופציונלי)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'הרווח כסף מיצירותיך, הגדל את מעמד המחבר שלך והשתתף באירועים.';

  @override
  String get enCokOkunan => 'הכי נקרא';

  @override
  String get cokDilliPopupDuyuru => '✅ הודעה מוקפצת רב לשונית פורסמה בהצלחה!';

  @override
  String get sesliOkumaTts => 'קרא בקול (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'תצוגה מקדימה (בדיקה)';

  @override
  String get ceviriHatasiE => 'שגיאת תרגום: ה';

  @override
  String get hataE => 'שגיאה: ה';

  @override
  String get sesDosyasiSecilirkenHata => 'שגיאה בבחירת קובץ השמע: ה';

  @override
  String get konumAlinamadiE => 'נכשלה קבלת מיקום: ה';

  @override
  String get kayitSirasiVerileriniOnarir => 'תיקונים חוסכים נתוני רצף.';

  @override
  String get tumKullanicilaraBasariylaIletildi => '✅ נמסר בהצלחה לכל המשתמשים.';

  @override
  String get anaSayfayaDon => 'חזור לדף הבית';

  @override
  String get yeniSohbetBaslat => 'התחל צ\'אט חדש';

  @override
  String get satis => 'מכירות';

  @override
  String get vazgec => 'בטל';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'כתוב משפט או ציטוט נוקב שימשוך את תשומת לב הקוראים.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'שדרג לחוויה ללא פרסומות, פרקים בלעדיים ועוד.';

  @override
  String get koleksiyonAdi => 'שם האוסף...';

  @override
  String get yeniYorum => 'תגובה חדשה';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'הסיפור שלך יהפוך לגלוי לקוראים. האם אתה רוצה להמשיך?';

  @override
  String get kucult => 'להפחית';

  @override
  String get sistemOnarildiResult => '✅ תיקון מערכת: תוצאה[';

  @override
  String get topluSistemMesaji => 'הודעת מערכת בתפזורת';

  @override
  String get str365Gun1Yil => '365 ימים (שנה)';

  @override
  String get burasiHenuzBaglanmadi => 'המקום הזה עדיין לא מחובר!';

  @override
  String get dileOzelTopluBildirim => 'הודעה בתפזורת ספציפית לשפה';

  @override
  String get mesajIcerigi => 'תוכן הודעה';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'פרקים שתוכלו להאזין להם משחקנים קוליים מאסטר';

  @override
  String get ayarlarYakindaEklenecek => 'הגדרות יתווספו בקרוב';

  @override
  String get simdiYukselt => 'שדרג עכשיו';

  @override
  String get yorumBegenisi => 'הערות לייקים';

  @override
  String get oynatmaHatasiE => 'שגיאת השמעה: ה';

  @override
  String get gorselAfisUrlIstege =>
      'כתובת אתר של תמונה/באנר (אופציונלי - נפוץ)';

  @override
  String get hemenBaslayalim => 'בואו נתחיל עכשיו!';

  @override
  String get gecersizGorselUrl => '⚠️ כתובת אתר לא חוקית של תמונה';

  @override
  String get ileri => 'קדימה';

  @override
  String get gumus => 'כסף';

  @override
  String get yazarlar => 'מחברים';

  @override
  String get siteyeDon => 'חזרה לאתר';

  @override
  String get destekYaniti => 'תגובת תמיכה';

  @override
  String get kesifAkisindaAlintiPaylasin => 'שתף ציטוטים בפיד הגילוי';

  @override
  String get str1HikayeBaglantisiIstege => '1. קישור לסיפור (אופציונלי)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 סדרת יום רצף • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'מתחדש אוטומטית מדי חודש';

  @override
  String get ornIncele => 'לדוגמה: ביקורת';

  @override
  String get yetiskinIcerik18 => 'תוכן למבוגרים (18+)';

  @override
  String get yorumunuzGonderildi => 'התגובה שלך נשלחה!';

  @override
  String get baskaBirHikayedenIlham => 'בהשראת סיפור אחר';

  @override
  String get baslikVeIcerikBos => 'כותרת ותוכן לא יכולים להיות ריקים!';

  @override
  String get lutfenOnceBirDilde =>
      'אנא כתוב תחילה כותרת והודעה בשפה אחת, ולאחר מכן תרגם אוטומטית.';

  @override
  String get herkeseGonder => 'שלח לכולם';

  @override
  String get kapakFotografi => 'תמונת שער';

  @override
  String get cikar => 'עניין';

  @override
  String get henuzYasVerisiBulunmuyor => 'עדיין אין נתוני גיל.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'כותרת (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'נא להזין ציטוט או טקסט טיזר.';

  @override
  String get mesajiniz => 'ההודעה שלך...';

  @override
  String get hataOlustuE => 'אירעה שגיאה: ה';

  @override
  String get bildirimlerGonderiliyor => '🚀 נשלחות התראות...';

  @override
  String get yalnizcaCodex => 'קודקס בלבד';

  @override
  String get toplulugunEnCokOkudugu =>
      'הסיפורים שהקהילה קוראת ומדברת עליהם הכי הרבה';

  @override
  String get ortakliktanCikar => 'יציאה משותפות';

  @override
  String get bolumKaydedildi => 'הפרק הוקלט';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'גישה לכלי ניהול מערכת, ניהול, כספים ותצוגה.';

  @override
  String get alintilandi => 'מצוטט';

  @override
  String get dahaFazlaGor => 'ראה עוד';

  @override
  String get sihirbazlaBaslaGiris2 => 'התחל עם אשף (מבוא + 2 סיומות)';

  @override
  String get str1Gun => '1 יום';

  @override
  String get gorselGonder => 'שלח תמונה';

  @override
  String get bekleyenAbonelikBasvurusuYok => 'אין בקשות ממתינות להרשמה.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ סיפורי אודיו ונרטיבים';

  @override
  String get bolumSilindi => 'הקטע נמחק';

  @override
  String get ornHarikaHaber => 'לדוגמא: חדשות נהדרות! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'פרט את הסיפור שלך ושתף אותו עם העולם';

  @override
  String get hikayeleriniKesfetYazVe => 'גלה, כתוב ושתף את הסיפורים שלך.';

  @override
  String get hikayeyiGoruntule => 'צפה בסיפור';

  @override
  String get bildirimBasligi => 'כותרת ההודעה';

  @override
  String get ornYeniBolumYayinlandi =>
      'לדוגמה: הפרק החדש שוחרר, קרא אותו עכשיו! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'כותבים מבריקים חדשים של הקהילה';

  @override
  String get silinecek => 'יימחק';

  @override
  String get buPaneleErismekIcin => 'עליך להתחבר כדי לגשת ללוח זה.';

  @override
  String get str2AlintiTeaserMetni => '2. טקסט ציטוט וטיזר';

  @override
  String get henuzAktifOkurVerisi => 'עדיין אין נתוני קורא פעילים.';

  @override
  String get tirnakIcineAl => '❝ צירוף אותו במרכאות';

  @override
  String get ornBolum4 => 'לדוגמה: פרק 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ הודעה רב לשונית עודכנה!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ ספור פרופיל חסר מעודכן, תוקן של משתמשים!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'פנינים נסתרות עם ציונים גבוהים שמחכות להתגלות';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'קצץ סוף (מחק)';

  @override
  String get kapsamliSistemOnarimi => 'תיקון מערכות מקיף';

  @override
  String get romanVeyaOykuKurgusu => 'צור רומן או סיפור קצר';

  @override
  String get str4GorselDegradeTasarimi => '4. עיצוב חזותי ושיפוע';

  @override
  String get henuzBolumEklenmemis => 'עדיין לא נוספו פרקים.';

  @override
  String get lutfenBirAlintiVeya1 => 'אנא כתוב הצעת מחיר או פרסומת.';

  @override
  String get teaserPaylas => 'שתף טיזר';

  @override
  String get monetizationAndResponsibilities => 'להרוויח כסף, רכישה ואחריות';

  @override
  String get voiceMappingsSaved => 'התאמות קוליות הוקלטו!';

  @override
  String get storyLinkOptional => '1. קישור לסיפור (אופציונלי)';

  @override
  String get quoteTeaserTextTitle => '2. טקסט ציטוט וטיזר';

  @override
  String get writeCatchySentenceOrQuote =>
      'כתוב משפט או ציטוט נוקב שימשוך את תשומת לב הקוראים.';

  @override
  String get authorNoteOptional => '3. הערת המחבר/תיאור (אופציונלי)';

  @override
  String get addShortNoteOrContext =>
      'אתה יכול להוסיף הערת שוליים קצרה או הקשר.';

  @override
  String get imageAndGradientDesign => '4. עיצוב חזותי ושיפוע';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'העלה תמונת רקע מותאמת אישית או התאם אישית מעברי צבע.';

  @override
  String get copyrightBelongsToMe => 'זכויות היוצרים של הסיפור הזה שייכות לי.';

  @override
  String get matureContent18 => 'תוכן למבוגרים (18+)';

  @override
  String get storyContainsMatureContent => 'הסיפור הזה מכיל תוכן למבוגרים.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'סדרות בלעדיות שתוכלו לקרוא רק בקודקס';

  @override
  String get mostReadAndDiscussedStories =>
      'הסיפורים שהקהילה קוראת ומדברת עליהם הכי הרבה';

  @override
  String get top10ReadStories => '10 הסיפורים הנקראים ביותר';

  @override
  String get audioStoriesAndNarrations => '🎙️ סיפורי אודיו ונרטיבים';

  @override
  String get episodesNarratedByMasters =>
      'פרקים שתוכלו להאזין להם משחקנים קוליים מאסטר';

  @override
  String get magicAdventureSchoolUniverses =>
      'קסמים, הרפתקאות, בית ספר ויקומים סוחפים';

  @override
  String get newShiningAuthorsOfCommunity => 'כותבים מבריקים חדשים של הקהילה';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'פנינים נסתרות עם ציונים גבוהים שמחכות להתגלות';

  @override
  String get manageAccountSecurityPreferences =>
      'נהל את אבטחת החשבון והעדפות המשתמש שלך.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'הרווח כסף מיצירותיך, הגדל את מעמד המחבר שלך והשתתף באירועים.';

  @override
  String get platformRulesTermsPrivacy =>
      'כללי הפלטפורמה, תנאי השימוש ומדיניות הפרטיות.';

  @override
  String get accessAdminToolsAndFinance =>
      'גישה לכלי ניהול מערכת, ניהול, כספים ותצוגה.';

  @override
  String get startNewStory => 'התחל סיפור חדש';

  @override
  String get createNovelOrStoryPlot => 'צור רומן או סיפור קצר';

  @override
  String get shareQuoteInExploreFeed => 'שתף ציטוטים בפיד הגילוי';

  @override
  String get supportReply => 'תגובת תמיכה';

  @override
  String get invalidImageUrlWarning => '⚠️ כתובת אתר לא חוקית של תמונה';

  @override
  String get incomeHeader => 'הכנסה';

  @override
  String get expenseHeader => 'הולך';

  @override
  String get salesHeader => 'מכירה';

  @override
  String get bulkSystemMessage => 'הודעת מערכת בתפזורת';

  @override
  String get sendsNotificationToAllUsers => 'שולח התראה לכל המשתמשים.';

  @override
  String get languageSpecificBulkNotification => 'הודעה בתפזורת ספציפית לשפה';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'הוא שולח התראות פרחי אימוג\'י בהתאם לשפת המכשיר של המשתמשים.';

  @override
  String get updateRankings => 'עדכן דירוג';

  @override
  String get repairsRecordOrderData => 'תיקונים חוסכים נתוני רצף.';

  @override
  String get comprehensiveSystemRepair => 'תיקון מערכות מקיף';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'מוחק את כל נתוני הרפאים ומסנכרן את המונים לנתונים אמיתיים.';

  @override
  String get coverPhotoLabel => 'תמונת שער';

  @override
  String get coverPhotoDesc =>
      'תמונה גדולה שתופיע בראש הפרופיל שלך. מומלץ: 1500x500 פיקסלים';

  @override
  String get profilePhotoLabel => 'תמונת פרופיל';

  @override
  String get profilePhotoDesc => 'אווטאר מעגלי שיופיע בסיפורים ובתגובות שלך.';

  @override
  String get silverTier => 'כסף';

  @override
  String get goldTier => 'זהב';

  @override
  String get payAction => 'שלם';

  @override
  String get deleteStoryPermanentlyDesc =>
      'לא ניתן לבטל פעולה זו. הסיפור שלך, הפרקים והדמויות שלו נמחקים לחלוטין.';

  @override
  String get sendAction => 'שלח';

  @override
  String get quotedLabel => 'מצוטט';

  @override
  String get likesLabel => 'כמו';

  @override
  String get commentLikesLabel => 'הערות לייקים';

  @override
  String get newReplyLabel => 'תגובה חדשה';

  @override
  String get chaptersHeader => 'סעיפים';

  @override
  String get appearanceHeader => 'הצג';

  @override
  String get libraryNav => 'ספריה';

  @override
  String get evetOkumaEkraninda => 'כן! במסך הקריאה';

  @override
  String get epikDunyalar => 'עולמות אפיים';

  @override
  String get kaldiginYerdenDevamEt => 'המשך מאיפה שהפסקת';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'הזמן היה אשליה; היינו שתי נשמות שאבדו באשליה הזו.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'כדי לערוך את הגדרות התמחור, תחילה עליך לפרסם יצירה מקורית בתשלום מפורטל המחבר.';

  @override
  String get danAlmakGerekebilirVeya =>
      'ייתכן שתצטרך להשיג אותו מ-MainScreen או פשוט';

  @override
  String get sifremiUnuttum => 'שכחת את הסיסמה שלי?';

  @override
  String get kalbimeDanisirim => 'אני מתייעץ עם ליבי';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'עולם הסיפור הוא קטע מיוחד המאפשר לך לפרט את היקום של סיפור. יש לו שלוש כרטיסיות:\\n\\n• דמויות: פרופילים, מאפיינים ויחסים של הדמויות בסיפור.\\n• עולם ומילון: מונחים, מקומות ומושגים ספציפיים לסיפור.\\n• ציר זמן: סדר כרונולוגי של האירועים בסיפור.\\n\\nבדף הפרטים של הסיפור.';

  @override
  String get tartismaCodex => 'דיון - קודקס';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount פרק';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'שגיאת תג מחבר: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'מדדי ביצועים';

  @override
  String get hikayeDiliniSecin => 'בחר שפת סיפור';

  @override
  String get maceraVeKesif => 'הרפתקאות וחקר';

  @override
  String get baglanmadi => 'לא מחובר!';

  @override
  String get islemIptalEdildi => 'העסקה בוטלה.';

  @override
  String get googlePlayStoreGuvenli => 'תשלום מאובטח בחנות Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs משתמש רשום';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'שעת הסיום חייבת להיות לפני ההתחלה!';

  @override
  String get kuslar => 'ציפורים';

  @override
  String get ispanya => 'ספרד';

  @override
  String get ctrOrani => 'שיעור הקליקים';

  @override
  String get premium => 'פרימיום\\';

  @override
  String get hizliGecildi => 'זה היה מהיר';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'פתח את הנעילה עם מטבעות $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'נוסף: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'שגיאת מטפל בהודעות רקע: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'הנחה ברכישה בכמות גדולה (כל הספר)';

  @override
  String get aytugCan => 'אייג יכול';

  @override
  String get empatiVeSefkat => 'אמפתיה וחמלה';

  @override
  String get yetersizBakiyeVeyaBir => 'אין מספיק כספים או אירעה שגיאה.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'צור את הקטע הזה רק עבור המנויים שלך.';

  @override
  String get codexCoinPackage => 'חבילת מטבעות קודקס';

  @override
  String get muzikZatenCaliyor => 'המוזיקה כבר מתנגנת.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'דוחות מכירות';

  @override
  String get subscriptionpricecoins => 'מנויPriceCoins';

  @override
  String get goToProfileSettings =>
      'עבור אל פרופיל > הגדרות > שפה כדי לעבור בין טורקית, אנגלית ושפות נתמכות אחרות.';

  @override
  String get hakkimizda => 'עלינו';

  @override
  String get kategori => 'קטגוריה';

  @override
  String get guvendigimInsanlaraSorarim => 'אני שואל אנשים שאני סומך עליהם';

  @override
  String get kalpCarpintisi => 'דפיקות לב';

  @override
  String get sistemTemaAyarlari => 'הגדרות מערכת ועיצוב';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Speed';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee מטבעות';
  }

  @override
  String get butonuylaErisebilirsiniz => 'אתה יכול לגשת אליו באמצעות הכפתור.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'אם אינך רואה את האימייל בתיבת הדואר הנכנס שלך, אנא בדוק בתיקיית **דואר זבל** שלך.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg לפני';
  }

  @override
  String get savastaHangiSilahiSecersin => 'איזה נשק היית בוחר בקרב?';

  @override
  String get insanSesiniOnPlana => 'מעלה את הקול האנושי לידי ביטוי';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'כדי ליצור את הסיפור הראשון שלך';

  @override
  String get aylikAbonelik => 'מנוי חודשי';

  @override
  String get gonderiniYenidenPaylasti => '] שיתף מחדש את הפוסט שלך.';

  @override
  String get elaraYilmaz => 'אלרה אילמז';

  @override
  String populerAkisHatasiE(Object e) {
    return 'שגיאת זרם פופולרית: $e';
  }

  @override
  String get istatistiklerPerformans => 'סטטיסטיקה וביצועים';

  @override
  String get butonunuKullanin => 'השתמש בכפתור.';

  @override
  String get morRuya => 'חלום סגול';

  @override
  String get ruyalarindaNeGorursun => 'מה אתה רואה בחלומות שלך?';

  @override
  String get liderBenYonetirim => 'מנהיג - אני מוביל';

  @override
  String get studyoYankisi => 'סטודיו אקו';

  @override
  String get yazarinMelekYatirimcisiOl => 'הפוך למשקיע המלאך של המחבר';

  @override
  String get str45CodexCoinsCredited =>
      '45 מטבעות Codex מזוכים לחשבונך באופן אוטומטי מדי חודש.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'אתה יכול לגשת להתראות שלך מסמל הפעמון בסרגל העליון. תקבל הודעות על אירועים כגון עוקבים חדשים, לייקים לפרקים, תגובות והתאמות.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'התחל לכתוב את הפרקים שלך על ידי בחירת אחד מהפורמטים. אתה יכול לעצב את הטקסט שלך עם עורך הטקסט העשיר המתקדם.';

  @override
  String get baskalariniKorumayaCalisirim => 'אני מנסה להגן על אחרים';

  @override
  String get hikayeninBuKisminiHenuz => 'עוד לא כתבת את החלק הזה בסיפור...';

  @override
  String get digerBelirtilmemis => 'אחר / לא מוגדר';

  @override
  String get hikayeTamamlandiMi => 'האם הסיפור הושלם?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'שגיאה בהבאת פרופיל: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'אתה יכול למחוק לצמיתות את החשבון שלך מפרופיל > הגדרות > ניהול חשבון. נדרש אימות סיסמה למחיקה. פעולה זו היא בלתי הפיכה וכל הסיפורים, ההערות והנתונים שלך יימחקו לצמיתות.';

  @override
  String get abonelikBasarili => 'המנוי הצליח!';

  @override
  String get esi => 'אישה';

  @override
  String get sirlar => 'סודות';

  @override
  String get enKaliteliGorunumIcin =>
      'לקבלת התצוגה האיכותית ביותר, אנו ממליצים לבחור תמונה ביחס של 1:1 (מרובע) ובגודל של לפחות 1080x1080 פיקסלים.';

  @override
  String get rusca => '🇷🇺 רוסית (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'תיאור קצר (תקציר/עריכה)';

  @override
  String get kalkisaSonOnSaniye =>
      'עשר שניות עד להמראה. לא הסתכלתי אחורה עד שהעולם הפך לנקודה כחולה קטנה למטה. היינו האנשים האחרונים בחיים.';

  @override
  String get ogle => 'בצהריים';

  @override
  String get eserUcretlendirmesi => 'תמחור עבודה';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item. restingDays ימים';
  }

  @override
  String get birYereBaglanmadiSecmek => 'לא מחובר לשום מקום (הקש כדי לבחור)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'משקיעים מלאכים של הסיפור (בוס וול)';

  @override
  String get yonetimPaneli => 'פאנל ניהול';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'דוא\"ל האימות נשלח שוב. אנא בדוק את תיבת הדואר הנכנס שלך.';

  @override
  String get yeniProfilCercevenAktif => 'מסגרת הפרופיל החדשה שלך פעילה!';

  @override
  String get karanlikOrmanaDogruKossun => 'תן לו לרוץ לעבר היער החשוך';

  @override
  String get yasSiniri => 'הגבלת גיל';

  @override
  String get kategori1 => 'CATEGORY *';

  @override
  String get seftali => '🍑 אפרסק';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'מוצלח';

  @override
  String get ispanyolcaEs => 'ספרדית (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'כל המודעות מוסרות, חווית קריאה ללא הפרעה.';

  @override
  String get ortalamaOkunmaHikaye => 'קריאות / סיפורים ממוצעים';

  @override
  String get derinSulardaGecenBir => 'מאבק הישרדות במים עמוקים.';

  @override
  String get cevrimici => ') • אונליין';

  @override
  String get gecmistenSil => 'מחק מההיסטוריה';

  @override
  String get sosyalMedyaBaglantilar => 'מדיה חברתית וקישורים';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle בשידור חי! התחל לקרוא עכשיו.';
  }

  @override
  String get userProfileSynced => '👤 פרופיל משתמש מסונכרן';

  @override
  String get kapakResmi => 'תמונת שער';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - פרופיל - Codex';
  }

  @override
  String get yazili => 'כתוב';

  @override
  String get tartismaKonusu => 'נושא הדיון';

  @override
  String get googlePlayUzerinden => 'דרך Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'האזן מתוך $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount הנחה בכמות גדולה';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'פסקאות.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'כותרת הסיפור';

  @override
  String get hizSpeed => 'מהירות';

  @override
  String get yeniMesajYaz => 'כתוב הודעה חדשה';

  @override
  String get yildizTozuGunlukleri => 'כרוניקות אבק כוכבים';

  @override
  String get affederimHerkesHataYapar => 'אני מצטער, כולם עושים טעויות';

  @override
  String get topluBildirimGonder => 'שלח הודעה המוני';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'אי מסתורי: צעד ראשון';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'ניתנה הרשאת הודעה!';

  @override
  String get magarayaSaklan => 'להתחבא במערה';

  @override
  String get arabic1 => 'ערבית';

  @override
  String get kitapOkurArastirmaYaparim => 'אני קורא ספרים ועושה מחקר.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice מטבעות / פרק';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(צפיות) צפיות';
  }

  @override
  String get earnedcoins => 'רווחים מטבעות';

  @override
  String get birHikayeninDetaySayfasinda => 'בדף הפרטים של סיפור';

  @override
  String get arkadaslarimlaVakitGeciririm => 'אני מבלה עם החברים שלי';

  @override
  String get geriBildirimlerIletisim => 'משוב ויצירת קשר';

  @override
  String get aylikAbonelikUcretiCodex => 'דמי מנוי חודשיים (מטבע קודקס):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'שגיאת מחיקת הודעות בכמות גדולה (ייתכן שחלקן כבר נמחקו): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'אתה יכול ליצור סיפור חדש על ידי לחיצה על הכפתור. הוסף כותרת, תמונת שער, קטגוריה, תגים ומידע על דמות לסיפור שלך. ואז';

  @override
  String get satinAlmalarGeriYukleniyor => 'משחזר רכישות...';

  @override
  String get bolumlerHalinde => 'בקטעים';

  @override
  String get okumaEkranininAltKismindaki =>
      'ניתן להגיב על הפרק על ידי לחיצה על סמל התגובה בתחתית מסך הקריאה. אתה יכול גם לבחור פסקה בטקסט ולהשאיר הערה מוטבעת ישירות לאותו קטע.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ שגיאה בסנכרון פרופיל משתמש: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'שגיאת סטטיסטיקת סנכרון שקטה: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Leaderboard שבועי';

  @override
  String get toplamBegeni => 'סך הכל לייקים';

  @override
  String get okuyucuSeviyeGruplariRpg => 'קבוצות ברמת הקוראים (RPG)';

  @override
  String get ingilizceEn => 'אנגלית (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'עם המצאה ששינתה את העולם';

  @override
  String get mutluDonus => 'חזרה שמחה';

  @override
  String get terkSayisi => 'מספר הנשירה';

  @override
  String get karanlikSular => 'מים אפלים';

  @override
  String get studyoMikseri => 'סטודיו מיקסר';

  @override
  String get golgeSehir => 'עיר צללים';

  @override
  String get hikayeBasariylaYayinlandi => 'הסיפור פורסם בהצלחה!';

  @override
  String get zirveOdakClimax => 'מוקד פסגה (קלימקס)';

  @override
  String get okumayaHazirMisin => 'האם אתה מוכן לקרוא?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'הוסף מחברים שותפים שאיתם תוכל לכתוב או לערוך את הסיפור שלך.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'שינויים בשמות המשתמש מוגבלים. אחרי $days אתה יכול לבחור שם חדש.';
  }

  @override
  String get oldumSenHangiKaraktersin => 'הפכתי ל]! איזו דמות אתה? #קודקס';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'כשעמדתי בקצה האחרון של היקום, לא נשאר על מה להסתכל אחורה.';

  @override
  String get kitaplar => 'ספרים';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 פרופיל משתמש שמור במטמון: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin הוא מטבע וירטואלי בתוך האפליקציה. אתה יכול להרוויח בדרכים הבאות:\\n\\n• התחברות יומית\\n• קריאת סיפורים\\n• הערות\\n• הרווחת תגי הישג\\n• דירוג גבוה ב-Leaderboard\\n\\nגם חנות מטבעות\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'אתה יכול לשלוח טיפ מטבע למחבר על ידי לחיצה על הסמל. זו דרך מצוינת לתמוך בכותב.';

  @override
  String get tumVerileriToplarim => 'אני אוסף את כל הנתונים';

  @override
  String get matchBenzerOkumaZevklerine =>
      'התאמה היא תכונה חברתית המאפשרת לך להתאים עם קוראים אחרים בעלי טעם קריאה דומה. אתה יכול לאהוב או להעביר משתמשים אחרים עם ממשק ההחלקה דמוי טינדר. אם יש לייק הדדי, תותאמו ותוכלו להתחיל צ\'אט ישירות. אתה יכול לציין את קריטריוני הז\'אנר והשפה המועדפים עליך באמצעות הגדרות סינון.';

  @override
  String get populer => 'פופולארי';

  @override
  String get dunya => 'עולם';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'עדיין לא הוספת החלטת קורא.\\nתוכל להוסיף לכל היותר 2 דרכים שונות.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'לא ניתן ליצור נגן אודיו: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'המנוי מנוהל באמצעות Google Play. זה יתחדש אוטומטית אלא אם יבוטל לפחות 24 שעות לפני תאריך התפוגה.';

  @override
  String get buyu => 'קסם';

  @override
  String get yuksekOnemliBildirimler => 'הודעות חשובות גבוהות';

  @override
  String get isimsiz => 'ללא כותרת';

  @override
  String get belcika => 'בלגיה';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'התמחור עודכן בהצלחה! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haveben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'בחר צבע צבע';

  @override
  String get yazardanOzel => '📖 מיוחד מהסופר';

  @override
  String get ozelLinkUrlHttps => 'כתובת אתר של קישור מותאם אישית (https://...)';

  @override
  String get etiketler => 'תגים';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ תיקון מערכת: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'אפעל מיד';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'שגיאת חיפוש סיפור: $e';
  }

  @override
  String get bildirim => 'הודעה';

  @override
  String get hayattaEnOnemliDegerin => 'מה הערך הכי חשוב שלך בחיים?';

  @override
  String get buBolumSadeceYazarin =>
      'סעיף זה בלעדי למנויי המחבר בלבד. עליך להירשם למחבר כדי לקרוא אותו.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] השיב לתגובה: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'סמל במסך הקריאה כדי לשלוח טיפ מטבע למחבר. זה\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'האימייל עדיין לא אומת. אנא לחץ על הקישור בתיבת הדואר הנכנס שלך.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'רשום ונהל משתמשים שחסמת.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'לא יכולתי להוריד ממנו את העיניים. היינו רק שנינו בגשם וזה היה כאילו הזמן עצר.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio הוא כלי מקצועי המאפשר לך להקליט את הסיפור שלך עם אודיו. אתה יכול להקליט אודיו, להשהות אותו, להוסיף סמנים, להתאים את המהירות ולערוך את ההקלטה שלך. ניתן להוסיף צלילים מוקלטים לחלקים מהסיפור שלך כקריינות קולית.';

  @override
  String get sifirlamaMailiGonderilemedi => 'נכשל שליחת דוא\"ל איפוס:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'שגיאה: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'בוצע!';

  @override
  String get instagramKullaniciAdi => 'שם משתמש באינסטגרם';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar דואר אלקטרוני גם verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'הודעה שהתקבלה ברקע: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'שגיאה ביצירת צ\'אט: לא נמצאו נתוני משתמש';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- תאריך לידה=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'רק תוסף אודיו לא נמצא: $e';
  }

  @override
  String get profildekiKanalAdi => 'שם הערוץ בפרופיל';

  @override
  String get yonet => 'נהל';

  @override
  String get yazarAdiVeyaKullanici => 'הזן שם מחבר או שם משתמש';

  @override
  String get hikayeAyarlariMetaVerileri => 'הגדרות סיפור ומטא נתונים';

  @override
  String get toplulukGundemi => 'סדר יום קהילתי';

  @override
  String get userProfileSynced1 => '✅ פרופיל משתמש מסונכרן';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'שגיאת חיפוש ארגומנטים: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'אם הסיפור שלך הושלם, הפעל את האפשרות הזו.';

  @override
  String countKullanici(int count, String pct) {
    return '$count משתמשים (%$count)';
  }

  @override
  String get caylak => 'טירון';

  @override
  String get baslangicSecildiIlerletip => 'התחל נבחר. מראש';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'לאחר שתאשר, הסכום שצוין ינוכה מהארנק שלך. תמיכתך מגיעה ישירות למחבר!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'שירות מוזיקה לא זמין - דילג.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'קובץ קלט לא נמצא: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'כבר יש לך ערוץ. אתה יכול ליצור רק ערוץ אחד.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ המשתמשים הפעילים ביותר וזמן קריאה';

  @override
  String get toplamBolum => 'סה\"כ מקטע';

  @override
  String get emailAdresineBirDogrulama =>
      'שלחנו קישור לאימות למייל. אנא בדוק את תיבת הדואר הנכנס שלך (וספאם) ולחץ על הקישור.';

  @override
  String get isiHaritasi => 'מפת חום';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'בסיפורים אינטראקטיביים, הקוראים קובעים את מהלך הסיפור עם הבחירות שהם עושים.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'מחברים יכולים להמיר חלק מהכנסות המטבעות מהחלקים הנעולים שלהם לכסף אמיתי. אתה יכול לראות את הרווחים ברוטו, ניכויי המס והרווחים נטו שלך על מסך הארנק שלך. תוכל ליצור בקשת משיכה כאשר תגיע לסכום המינימלי.';

  @override
  String get favoriRepligimOldu => 'זה הפך לשורה האהובה עליי';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'טקסט הודעה ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice מטבעות';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'קרא אלפי סיפורים מקוריים, כתוב את העולם שלך, וצור אינטראקציה עם קהילה גדולה של קוראים.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutes דקה לפני';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'פרופיל משתמש שגיאה: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'מהי התגובה הראשונה שלך כאשר אתה נתקל בסכנה?';

  @override
  String get maincharacters => 'דמויות ראשיות';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ תפוצת עיר ומדינה';

  @override
  String get deniseFrancais => 'דניס (פרנסז)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'גש לכל הכלים הניהוליים כולל סטטיסטיקות, מכירות, בקשות משיכה, אישורי מחבר, חלון ראווה והגדרות מערכת.';

  @override
  String get kelimelerDiplomasiEnIyi => 'מילים - דיפלומטיה היא הנשק הטוב ביותר';

  @override
  String get barisGetirenBirLider => 'כמנהיג שמביא שלום';

  @override
  String get abonelikBasvurulari => 'יישומי מנוי';

  @override
  String get icerikBos => 'התוכן ריק...';

  @override
  String get silver => 'כסף';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile$userId';
  }

  @override
  String get finansalGelirPipeline => 'צינור הכנסה פיננסית';

  @override
  String get emojiEkleHizliDokun => 'הוסף אימוג\'י (הקשה מהירה):';

  @override
  String get ortalamaBegeniHikaye => 'ממוצע לייקים/סיפורים';

  @override
  String get murdum => '🌙 שזיף';

  @override
  String get epostamiDogruladim => 'אימתתי את האימייל שלי';

  @override
  String get buEserUcretsizdirGelir =>
      'עבודה זו היא בחינם. על מנת לראות סטטיסטיקות הכנסות, עליך לבצע את המוצר פרימיום / בתשלום מלוח ההגדרות.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'לפתוח את כל הפרקים עבור מטבעות $price? (20% הנחה!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'אחזור מונה המשתמשים ב-ComleteProfileScreen נכשל: $e';
  }

  @override
  String get inceleniyor => 'תחת סקירה';

  @override
  String get premiumUyeliginizAktif => 'מנוי הפרימיום שלך פעיל!';

  @override
  String get enPopuler => 'הכי פופולרי';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'צור קשר';

  @override
  String get sesiTakipEt => 'ללכת בעקבות הקול';

  @override
  String get startingCharacterSession => '🤖 סשן דמות מתחיל...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'שגיאת טעינת פרופיל: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'אתה יכול לשוחח בצ\'אט אחד על אחד עם משתמשים אחרים באמצעות הודעות בתוך האפליקציה. אתה יכול גם להשתתף בצ\'אטים קבוצתיים על ידי הצטרפות לערוצים קהילתיים. הערוצים מאורגנים סביב נושאים ספציפיים.';

  @override
  String get yeniKesifler => '✨ תגליות חדשות';

  @override
  String get okumaAlaniGenisligi => 'רוחב אזור הקריאה';

  @override
  String kesfetHatasiE(Object e) {
    return 'גילוי שגיאה: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'ה-Leaderboard מדרג מחברים לפי מדדים שונים:\\n\\n• ספירת מילים\\n• מספר יצירות\\n• מספר קריאות\\n• מספר פרקים\\n• ציון סקירה\\n• מספר תגובות\\n• מספר עוקבים\\n\\nתוכל לסנן על ידי בחירת מדדים שונים. 3 המשתמשים המובילים מוצגים במיוחד על הפודיום.';

  @override
  String get bolumBasinaUcret => 'מחיר לפרק';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays לפני ימים';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) הפוך לתומך עם מטבע קודקס';
  }

  @override
  String get codexTarziYorumlar => 'הערות בסגנון קודקס';

  @override
  String get uyariDallananHikayelerYazmak =>
      'אזהרה: כתיבת סיפורים מסועפים דורשת מיקוד ותכנון רציניים. זה מין קשה מאוד. מומלץ רק לכותבים מנוסים.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'אתה יכול להפעיל את מצב קריאה בקול על ידי לחיצה על סמל הרמקול בסרגל הכלים במסך הקריאה. האפליקציה קוראת לך את הקטע בקול רם. ניתן להתאים את מהירות הקריאה ועוצמת הקול. ההתקדמות שלך נשמרת אוטומטית.';

  @override
  String get kategoriOlustur => 'צור קטגוריה';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot => 'מוצר מנוי פרימיום לא נמצא';

  @override
  String get buOzellikSuAn => 'תכונה זו מושבתת כעת על ידי מנהל המערכת.';

  @override
  String get premiumBenefits => 'הטבות פרימיום';

  @override
  String get katiliSimdiAnladim => 'אני מבין את הרוצח עכשיו';

  @override
  String get gemiSeniFarkEtti =>
      'הספינה הבחינה בך! התאחדת עם המשפחה והבית שלך בשלום.';

  @override
  String get onceki => 'הקודם';

  @override
  String get satirAraligi => 'מרווח בין שורות';

  @override
  String get str0Bolum => '] ?? 0 סעיף';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'אתה יכול לעדכן את שם המשתמש, הביוגרפיה, הפרופיל ותמונת השער שלך על ידי לחיצה על הכפתור.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'שגיאת אתחול: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'לא ניתן היה לשחזר רכישות: $e';
  }

  @override
  String get guncellendi => 'עודכן';

  @override
  String get ozetBlurb => 'תקציר / טשטוש';

  @override
  String get henuzAktifVeyaKayitli => 'אין עדיין הודעות פעילות או רשומות';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI מאפשר לך לנהל צ\'אט מבוסס בינה מלאכותית עם דמויות סיפור. דגם ה-AI פועל ישירות על המכשיר שלך (Codex AI 2B), אינו דורש אינטרנט והנתונים שלך לא עוזבים את המכשיר שלך. אתה יכול לגשת לצ\'אט הדמויות מדף הפרטים של הסיפור.';

  @override
  String get gencKizEdebiyati => 'ספרות בנות צעירות';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'מדור אודיו: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'ראה הכל >';

  @override
  String get bilgiler => 'מידע';

  @override
  String get aksam => 'ערב';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'הזן את כתובת הדוא\"ל שלך כדי לקבל קישור לאיפוס סיסמה.';

  @override
  String bolumlerChapterslength(int count) {
    return 'פרקים ($count.length)';
  }

  @override
  String get bilinmiyor => 'לא ידוע';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'בחן את קהל הקוראים שלך, את האינטראקציות ואת טבלת הצמיחה של הסיפור שלך.';

  @override
  String get kaydirarakHikayeKesfet => 'גלה סיפורים על ידי החלקה';

  @override
  String get dil => 'שפה *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'שגיאת הגדרת אודיו: $e';
  }

  @override
  String get estetikOkumaTemalari => 'נושאי קריאה אסתטיים';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] הגיב על הפוסט שלו: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'העולם הדיגיטלי של ספרות ודמיון';

  @override
  String get vitrinIcerik => 'תצוגה ותוכן';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'פרק שמע: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'תפריט ניהול';

  @override
  String get ozelKoleksiyonlar => 'אוספים מיוחדים';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'הקלד תג ו-Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'שגיאת איפוס תג: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - פרק חדש!';
  }

  @override
  String get characterThoughts => 'מחשבות אופי';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. פרק';
  }

  @override
  String hataOlustu(String error) {
    return 'אירעה שגיאה: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName דיון - קודקס';
  }

  @override
  String get fiyatUsd => 'מחיר (\$ USD)';

  @override
  String get gunBatimi => 'שקיעה';

  @override
  String get netKazanc => 'רווחים נטו';

  @override
  String get onceAnalizEderim => 'אני מנתח קודם';

  @override
  String get kapiCalma => 'דפיקת דלת';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'כשכל הדלתות היו סגורות, החלו כוכבים לזרוח מבעד לחלונות.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'גיל 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'עקוב אחר היתרה שלך ונהל את בקשות התשלום שלך.';

  @override
  String get kapagiDegistir => 'החלף את הכיסוי';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'שגיאת התחברות של אפל: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'שגיאה בשמירת הפרופיל המלא: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [אבחון] ProfileCheckWrapper -> החזרת AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'יתרונות מיוחדים למנויים:';

  @override
  String get cinsiyetDagilimi => 'הפצה מגדרית';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 תג בוס מיוחד שזורח בתגובות ובפרופיל';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'שגיאת סילוק נגן: $e';
  }

  @override
  String get youCanCreateReading =>
      'אתה יכול ליצור רשימות קריאה מהפרופיל שלך או מקטע חקור. בנו אוספים נושאים לשיתוף עם משתמשים אחרים (למשל,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'שגיאת טעינת עורך: $e';
  }

  @override
  String get yazarStudyosu => 'סטודיו לסופרים';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'למד כיצד הנתונים שלך מעובדים.';

  @override
  String get yoneticiPaneliCodex => 'פאנל ניהול - Codex';

  @override
  String get aliciBulunamadi => 'הקונה לא נמצא';

  @override
  String get buHikayeyiVeDiger =>
      'כדי לקרוא את הסיפור הזה ופרקים אחרים, אנא היכנס לחשבון Codex שלך.';

  @override
  String get hikayeSayfasindaki => '👑 בעמוד הסיפור';

  @override
  String get epostaniziDogrulayin => 'אמת את האימייל שלך';

  @override
  String get yanitAlinamadi => 'לא התקבלה תגובה.';

  @override
  String paylasimHatasiE(Object e) {
    return 'שגיאת שיתוף: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'נהל הגדרות מנוי';

  @override
  String bolumI1(Object i) {
    return 'סעיף $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'מנוע הצ\'אט לא הצליח להתניע. אנא נסה שוב על ידי סגירה ופתיחת האפליקציה.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium מספק את ההטבות הבאות עם מנוי חודשי:\\n\\n• חוויה ללא פרסומות\\n• 45 מטבעות Codex בכל חודש\\n• תג פרימיום מיוחד בפרופיל שלך ובתגובות\\n\\nההרשמה מנוהלת דרך Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'אימות דואר אלקטרוני. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'יתרת Codex Coin לא מספקת.';

  @override
  String get bolumdekiDigerOkurlar => 'קוראים אחרים במדור';

  @override
  String get kategorisiz => 'לא מסווג';

  @override
  String get yasGruplari => 'קבוצות גיל';

  @override
  String get monthlySubscriptionFeeCodex => 'דמי מנוי חודשיים (מטבע קודקס):';

  @override
  String get isaret => 'לחתום';

  @override
  String get parazitFiltresi => 'מסנן רעש';

  @override
  String paragrafIndex1(int index) {
    return 'פסקה #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 זרימה מאוזנת';

  @override
  String get okumaEkranindaBirMetin =>
      'במסך הקריאה, בחר קטע טקסט על ידי לחיצה ארוכה עליו ולאחר מכן';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'אתה יכול לשמור את הסיפור במכשיר שלך על ידי לחיצה על כפתור ההורדה בדף פירוט הסיפור. ניתן לקרוא סיפורים שהורדו ללא חיבור לאינטרנט. אתה יכול לגשת לכל הסיפורים שהורדת מהכרטיסייה ספרייה > הורדות.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'שגיאת מעקב אחר זרם: $e';
  }

  @override
  String get durumuAnalizEdipNeden => 'אני מנתח את המצב ומנסה להבין למה';

  @override
  String get ilkYorumuSenYaz => 'היה הראשון להגיב! ✨';

  @override
  String get erisimi => 'גישה';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'שגיאת בדיקת סטטוס אימות: $e';
  }

  @override
  String get eBasin => 'הקש .';

  @override
  String get kaydetVeUygula => 'שמור והחל';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount תגובה';
  }

  @override
  String get biyografiHakkimda => 'ביוגרפיה / עליי';

  @override
  String get kararlilikVeGuc => 'נחישות וחוזק';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'תמכו בסיפור בשלב מוקדם וקבלו הרשאות מיוחדות!';

  @override
  String get characteranalysis => 'ניתוח דמויות';

  @override
  String get edebiEstetikYaziTipleri => 'גופנים ספרותיים ואסתטיים';

  @override
  String paragraphsidxviews(Object idx) {
    return 'פסקאות.$idx.צפיות';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) דקות / משתמש';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 ספרדית (אספניול)';

  @override
  String get pasif => 'פסיבי';

  @override
  String get studyodanCik => 'לעזוב את הסטודיו?';

  @override
  String get hedefKitleyiSecin => 'בחר קהל יעד';

  @override
  String get yuzlesirimDogrudanKonusurum => 'אני מתעמת, אני מדבר ישירות';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length Result)';
  }

  @override
  String get takipEdiliyor => 'עוקבים אחריו';

  @override
  String get premiumAvantajlari => 'הטבות פרימיום';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'ניתן להתחיל לכתוב מיד על ידי נגיעה במקומות שסימנו!';

  @override
  String get isminiSuAnGeri => 'אתה יכול להחזיר את שמך עכשיו.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(אהבתי) לייקים';
  }

  @override
  String get henuzYeniBirAktivite => 'אין עדיין פעילויות חדשות.';

  @override
  String get str3544Yas => '35 - 44 שנים';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'פרסום הפרקים שלך באופן קבוע ותגובה להערות הקוראים שלך מגדיל את שיעור הגילוי של הסיפור שלך ב-60%.';

  @override
  String get gecersizDugum => 'צומת לא חוקי!';

  @override
  String get okuyucuSayfasi => 'עמוד הקורא';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ שגיאת Cache clearAll: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'שנה את שם הקטגוריה';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'שלח שוב דוא\"ל אימות';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'יופנה לחנות המטבעות.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'פאנל הניהול זמין רק למנהלי מערכת. אין לך הרשאה לגשת לדף זה.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'שגיאה באחזור פוסטים של משתמשים: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ לפני 365 שנים';
  }

  @override
  String get paragraphindex => 'פסקהאינדקס';

  @override
  String get yeniPaketEkle => 'הוסף חבילה חדשה';

  @override
  String get coin => 'מטבע';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'צפו והאזינו לציטוטים ולקדימונים המרשימים ביותר של הסיפורים בפורמט סלילים.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName פרסם סיפור חדש: $authorName';
  }

  @override
  String get buycoins => 'לקנות מטבעות';

  @override
  String get henriFrancais => 'אנרי (פרנסז)';

  @override
  String get sistemYonetimDenetlemeIstasyonu => 'תחנת ניהול ובקרה של מערכות';

  @override
  String get hikayeBulunamadi => 'לא נמצא סיפור.';

  @override
  String get italyancaIt => 'איטלקית (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'טיפ להכנסות: שיעור ההמרה שלך הוא $conversionRate.toStringAsFixed(1)%! שקול לשנות את תמחור הפרקים מ-5 ל-8 מטבעות כדי להגדיל את הרווח הנקי בכמעט 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'הקלד שם תו ו-Enter';

  @override
  String get arapca => '🇸🇦 Arabic (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'האם אתה רוצה לפתוח את כל הפרקים עם מטבעות $price? (20% הנחה!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'סטודיו לכתיבה - קודקס';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'לא ניתן ליצור סיסמה: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice מטבע / פרק';
  }

  @override
  String get bildirimlerCodex => 'הודעות - קודקס';

  @override
  String get okumaModuTercihi => 'העדפת מצב קריאה';

  @override
  String get ilkBolumeTiklaVe =>
      'לחץ על הפרק הראשון והתחיל לספר את הסיפור שלך.';

  @override
  String get istatistik => 'סטטיסטיקה';

  @override
  String get suresiDoldu => 'פג תוקף';

  @override
  String get epostaGonder => 'שלח אימייל';

  @override
  String get newProfileFrameUnlocked => 'מסגרת פרופיל חדשה נפתחה!';

  @override
  String get coinMagazasiCodex => 'חנות מטבעות - קודקס';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length נוסף לאוסף';
  }

  @override
  String get sistemDuyurusu => 'הודעת מערכת';

  @override
  String get hikayeOzeti => 'תקציר הסיפור';

  @override
  String get spirituel => 'רוחנית';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 מטבעות Codex מתווספים אוטומטית לחשבון שלך מדי חודש.';

  @override
  String get henuzCody => 'קודי עדיין';

  @override
  String get sagUstMenudekiCekmece => 'מתפריט המגירה בתפריט העליון הימני';

  @override
  String get oGeceSokakLambalari =>
      'אורות הרחוב מעולם לא כבו באותו לילה. אבל החושך היה חד מתמיד. לא ידעתי מה מחכה לי...';

  @override
  String get ingilizceEnglish => '🇬🇧 אנגלית';

  @override
  String get goToProfileSettings1 =>
      'עבור אל פרופיל > הגדרות > ניהול חשבון כדי למחוק לצמיתות את חשבונך. נדרש אימות סיסמה. לא ניתן לבטל פעולה זו והיא תסיר לצמיתות את כל הסיפורים, התגובות והנתונים שלך.';

  @override
  String get birDildeYazinTek =>
      'כתוב בשפה אחת וזה יתורגם אוטומטית לכל השפות בלחיצה אחת.';

  @override
  String get yourPremiumMembershipIs => 'מנוי הפרימיום שלך פעיל!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [דיאגנוסטי] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'שגיאה בבחירת תמונת פרופיל: $e';
  }

  @override
  String get editorunSeckileri => 'בחירות העורך';

  @override
  String get begeniOrani => 'Like Rate';

  @override
  String get someChaptersInOriginal =>
      'חלק מהפרקים בסיפורי הסדרה המקורית עשויים להיות נעולים. אתה יכול לפתוח אותם על ידי הוצאת מטבעות. כאשר אתה מקיש על פרק נעול, כמות המטבע הנדרשת מוצגת. אם אתה לא';

  @override
  String get kaderiniSec => 'בחר את הגורל שלך';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'שגיאת שמירת הודעה: $e';
  }

  @override
  String get yazarBulunamadi => 'המחבר לא נמצא.';

  @override
  String get diplomatikBirSekildeCozum => 'אני אמצא פתרון מבחינה דיפלומטית';

  @override
  String userProfileSyncError(Object e) {
    return '❌ שגיאת סנכרון פרופיל משתמש: $e';
  }

  @override
  String get hizliEmojiEkle => 'הוסף אמוג\'י מהיר:';

  @override
  String get latestversion => 'הגרסה האחרונה';

  @override
  String get buKanalUygulamaIci => 'הערוץ הזה מיועד להתראות בתוך האפליקציה.';

  @override
  String get kilicDogrudanVeGuclu => 'חרב - ישיר ועוצמתי';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ שגיאה בטעינת פרופיל משתמש: $e';
  }

  @override
  String get suresiz => 'ללא הגבלת זמן';

  @override
  String get duyurular => 'הודעות';

  @override
  String get bilinmeyenYazar => 'מחבר לא ידוע';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'אתה יכול ליצור רשימות קריאה מדף הפרופיל שלך או מקטע חקור. אתה יכול להכין רשימות נושאיות ולשתף אותן עם משתמשים אחרים (למשל.';

  @override
  String get gizliSehir => 'עיר סודית';

  @override
  String get toUpdateYourUsername =>
      'כדי לעדכן את שם המשתמש, הביוגרפיה, תמונת הפרופיל ותמונת השער שלך.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount מטבע';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'קולות מוזרים המגיעים מהעצים מפחידים אותך. מה תעשה?';

  @override
  String get kesfetCodex => 'גלה - קודקס';

  @override
  String get cevriliyor => 'מתרגם...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned מטבעות';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'מחיר ($currencySym)';
  }

  @override
  String get grossCoins => 'מטבעות ברוטו';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado עבור דוא\"ל. אימות דואר זבל.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'חיים שלווים עם אנשים אהובים';

  @override
  String get immersifKaydirma => 'Shift Immersive';

  @override
  String get platformPayi30 => 'נתח פלטפורמה (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstAppearance: $l10n';
  }

  @override
  String get issizSahil => 'חוף נטוש';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic$currentUserId';
  }

  @override
  String get kagit => '📄 נייר';

  @override
  String get ozetHizliAksiyon => 'סיכום ופעולה מהירה';

  @override
  String get profilEkraninizda => 'במסך הפרופיל שלך';

  @override
  String get enCokBegeniAlan => 'המחברים הכי אהבו';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'הודעה בתפזורת';

  @override
  String get ask => '#אהבה';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - ניהול - קודקס';
  }

  @override
  String get silindi => ']!) (נמחק)';

  @override
  String get etkilesim => 'אינטראקציה';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'אין לך סיפור שפורסם. קודי גם באופן עצמאי';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'אתה יכול להזמין כל מחבר שתרצה באמצעות הכפתור.';

  @override
  String get platformOzeti => 'תקציר הפלטפורמה';

  @override
  String get sessizOkumaOdasiSilent => 'חדר קריאה שקט (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'שלום, אני $characterName. זה הקול שלי.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'אתה יכול לשנות את שפת היישום בין טורקית, אנגלית או שפות נתמכות אחרות בקטע פרופיל > הגדרות > שפה.';

  @override
  String get kesifAkisi => 'דיסקברי זרם';

  @override
  String get str14GunlukOkumaGrafigi => 'טבלת קריאה של 14 יום';

  @override
  String get marsGunlukleri => 'מרס כרוניקה';

  @override
  String get ruscaRu => 'רוסית (RU)';

  @override
  String get str2534Yas => '25 - 34 שנים';

  @override
  String get sikSorulanSorular => 'שאלות נפוצות';

  @override
  String get sicakKumlarVeUcsuz => 'חולות חמים וים אינסופי... יש צללית באופק.';

  @override
  String get toplamOkunma => 'סך כל קריאות';

  @override
  String genderprofiledata(Object profileData) {
    return '- מגדר=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'כדי להירשם למחבר, נא להירשם דרך אפליקציית Codex לנייד.';

  @override
  String get tiktokKullaniciAdi => 'שם משתמש של TikTok';

  @override
  String get kapali => 'סגור';

  @override
  String get kapakResmiIcin169 =>
      'לתמונת הכריכה, מומלץ לבחור תמונה ברזולוציה גבוהה ביחס של 16:9 (מסך רחב) (לדוגמה: 1920x1080px).';

  @override
  String get emelKadin => 'אמל (נקבה)';

  @override
  String get esyazar => 'מחבר שותף';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'נכשל עדכון מונה המשתמשים ב-ComleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'במסך הפרופיל שלך, הקש';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'המלצת סטרימינג: %$completionRate מהקוראים קראו את הספר עד הסוף. אתה יכול לחזק את שיעורי cliffhanger (אלמנט סקרנות) בפרקים הראשונים.';
  }

  @override
  String get yeniEklenenler => 'נוסף לאחרונה';

  @override
  String get insiraSeuEmailPara => 'ראה דואר אלקטרוני עבור קבלת קישור מחדש.';

  @override
  String get authorsCanConvertA =>
      'מחברים יכולים להמיר חלק מהכנסות המטבעות מהפרקים הנעולים שלהם לכסף אמיתי. במסך הארנק שלך, תוכל לראות את הרווחים ברוטו, ניכויי המס והרווחים הנקיים שלך. ברגע שתגיע לסף המינימלי, תוכל להגיש בקשת משיכה.';

  @override
  String get enCokYorumAlan => 'מחברים עם הכי הרבה תגובות';

  @override
  String get abonelik => 'מנוי';

  @override
  String get tekrarGonderSecondss => 'שלח שוב (שניות)';

  @override
  String get appleAppStoreGuvenli => 'Apple App Store תשלום מאובטח (StoreKit)';

  @override
  String get cince => '🇨🇳 סינית (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'מזל טוב! הפכת למשקיע המלאך הרשמי של $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'התחבר כדי לקרוא';

  @override
  String get yayindanAl => 'אחזר';

  @override
  String get oglu => 'בן';

  @override
  String get stratejikOyunlarOynarim => 'אני משחק במשחקים אסטרטגיים';

  @override
  String tokenHatasiE(Object e) {
    return 'שגיאת אסימון: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'בחר קול שונה לכל דמות. במהלך קריאת TTS, דיאלוגים יקראו אוטומטית עם הקול המזווג.';

  @override
  String get kizi => 'בת';

  @override
  String get hazirDegradeTemalari => 'ערכות נושא הדרגתיות מוכנות';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.פסקה באורך';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'שגיאת פעולת ספרייה: $e';
  }

  @override
  String get ayarlarCodex => 'הגדרות - קודקס';

  @override
  String get eYukselterekNetGelirinizi =>
      'הגדל את ההכנסה נטו שלך ב-60% על ידי הגדלת';

  @override
  String get telifSecin => 'בחר זכויות יוצרים';

  @override
  String get anaKategori => 'קטגוריה ראשית';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'דוגמה: גישה מוקדמת של שבוע לפרקים חדשים, הזכות לתת שם לדמות...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'שגיאת משיכה של שער חליפין: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'שגיאת פלטפורמה (מוזיקה): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: הזמן הקצוב לאתחול פג לאחר 15 שניות';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'השתמש באפשרות. את המשתמשים שחסמת ניתן לנהל בהגדרות > משתמשים חסומים.';

  @override
  String get okunmaOrani => 'קצב קריאה';

  @override
  String get brutKazanc => 'רווחים ברוטו';

  @override
  String get amerikaBirlesikDevletleri => 'ארצות הברית';

  @override
  String get kullaniciAdinizi2Haftada =>
      'אתה יכול לשנות את שם המשתמש שלך כל שבועיים. אתה יכול להחזיר את שמך הישן תוך שבועיים.';

  @override
  String get cormorantGaramond => 'קורמורן גרמונד';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'שגיאת שירות התראות: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'האימייל אומת בהצלחה!';

  @override
  String get kufur2 => 'קללות 2';

  @override
  String get telifHakki => 'זכויות יוצרים';

  @override
  String get konumSehir => 'מיקום / עיר';

  @override
  String get gorselYuklenemedi => 'טעינת התמונה נכשלה';

  @override
  String get henuzYayinlanmisVeyaKayitli => 'עדיין לא שוחררו או הוקלטו פרקים';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: דרישות הבדיקה נכשלו או פג הזמן הקצוב: $e';
  }

  @override
  String get tartismalarCodex => 'דיונים - קודקס';

  @override
  String get yazarlikAraclari => 'כלי כתיבה';

  @override
  String get kapi => 'דלת';

  @override
  String get birArkadasinSeniHayal => 'חבר אכזב אותך. מה שלא תעשה?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'כתבו 2 סופים שונים בהתאם לבחירת הקורא.';

  @override
  String get coinSales => 'מטבעות ומכירות';

  @override
  String get ucretsizEser => 'עבודה חינם';

  @override
  String hataOlustuE1(Object e) {
    return 'אירעה שגיאה: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'נתראה שוב מאוחר יותר! 👋';

  @override
  String get iletisim => 'צור קשר';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'שגיאה בהעלאת תמונה: $e';
  }

  @override
  String get telifHakkiLisansi => 'רישיון זכויות יוצרים';

  @override
  String get muzikBittiVeDurdu => 'המוזיקה הסתיימה ונפסקה.';

  @override
  String get altMenudeki => 'בתפריט המשנה';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'קישור zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'משתמש לא ידוע';

  @override
  String get seninleEtkilesimeGecti => 'קיים אינטראקציה איתך';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATE: $formatDate(נתונים[';
  }

  @override
  String get str1317Yas => '13 - 17 שנים';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'אתה יכול להוסיף את הסיפור לספרייה שלך על ידי לחיצה על הכפתור. הספרייה שלך מורכבת משני חלקים: רשימת קריאה (סיפורים ששמרת) והורדות (סיפורים שהורדת לקריאה לא מקוונת).';

  @override
  String get paraCekmeTalepleri => 'בקשות משיכה';

  @override
  String get silver1 => 'כסף';

  @override
  String get basliksiz => 'ללא שם';

  @override
  String get enCokBegenilenler => 'הכי אהבתי';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'שגיאת חנות: $response.error';
  }

  @override
  String get tanitimlar => '🎬 מבצעים';

  @override
  String get ortakYazarAraEkle => 'חפש והוסף מחברים משותפים';

  @override
  String get yazarlikStudyosu => 'סטודיו לכתיבה';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'אנסה לפתור את המצב באופן דיפלומטי.';

  @override
  String get ozelLinkBasligi => 'כותרת קישור מותאם אישית';

  @override
  String get okuyucuReaksiyonlariDuygu => 'תגובות הקוראים (רגש)';

  @override
  String profileInitErrorE(Object e) {
    return 'שגיאת פתיחה של פרופיל: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'לא ניתן היה להשלים את תהליך החסות. ייתכן שאין מספיק כספים.';

  @override
  String get hikayeyiYayinla => 'פרסם את הסיפור';

  @override
  String durdurmaHatasiE(Object e) {
    return 'שגיאת עצירה: $e';
  }

  @override
  String get yazarTavsiyesi => 'המלצת מחבר';

  @override
  String get henuzBirOrtakYazar => 'עדיין לא נוספו מחברים משותפים.';

  @override
  String get abonelikAppStoreUzerinden =>
      'המנוי מנוהל דרך ה-App Store. זה יתחדש אוטומטית אלא אם יבוטל לפחות 24 שעות לפני תאריך התפוגה.';

  @override
  String get maraton => 'מרתון';

  @override
  String get characterdescription => 'תיאור תו';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'האם הדמות צריכה להיכנס לטירה הישנה או לברוח ליער?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'התחל את השיחה על ידי שליחת ההודעה הראשונה!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'סיפורי מסתורין ומותחנים סוחפים לפני השינה';

  @override
  String get yayinlananHikayeler => 'פרסמו סיפורים';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'שלב $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'השתמש באפשרות. הציטוט שלך ייווצר כוויז\'ואל מסוגנן עם עטיפת הסיפור ותוכל לשתף אותו במדיה החברתית.';

  @override
  String get cokDilliDuyuruSistemi => 'מערכת הכרזות רב לשונית';

  @override
  String get okumaDeneyiminiziBirUst => 'קח את חווית הקריאה שלך לשלב הבא';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories סיפור • $stories (עוקבים) עוקבים';
  }

  @override
  String get hizliAtlanan => '⚡ דילוג מהיר';

  @override
  String get profilCodex => 'פרופיל - קודקס';

  @override
  String get estetikOkumaTemalariPastel => 'נושאי קריאה אסתטיים ומצבי פסטל';

  @override
  String usernameprofiledata(Object profileData) {
    return '- שם משתמש=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'הגדרות תמחור עבודה';

  @override
  String get askinBinbirTonu => 'אלף גוונים של אהבה';

  @override
  String get fransizcaFr => 'צרפתית (FR)';

  @override
  String get kaldir => 'הסר';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] חלון ראווה: $lang / 5';
  }

  @override
  String get premiumprovider => 'PremiumProvider';

  @override
  String get secenekA => 'אפשרות א\'';

  @override
  String get incele => 'סקירה';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação לדוא\"ל. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'דיונים הם אזור בפורום שבו חברי הקהילה יכולים לכתוב על סיפורים או נושאים כלליים. אתה יכול ליצור פוסטים, להגיב, לעשות לייק ולהצטרף לפוסטים של אחרים.';

  @override
  String get haftaninEnIyileri => 'הטוב ביותר של השבוע';

  @override
  String get acikTema => 'פתח את ערכת הנושא';

  @override
  String get turkiye => 'טורקיה';

  @override
  String get sesli => 'רם';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'חשבת שאתה לכוד, אבל מצאת את עצמך בעיר תת קרקעית מתקדמת...';

  @override
  String get ispremiumonly => 'הוא פרימיום בלבד';

  @override
  String get enAktifAksam => 'הכי פעיל: ערב';

  @override
  String get gezinmekIcinYonTuslari => 'מקשי החצים / מקש רווח לנווט';

  @override
  String get narrationBasariylaYuklendi => 'הקריינות הועלתה בהצלחה!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'שגיאת בחירת תמונה: $e';
  }

  @override
  String get topluSistemMesaji1 => 'הודעת מערכת בתפזורת';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'פסקאות.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'מסע בזמן';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'שגיאת האזנה בתצורה: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'סמן נוסף: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [אבחון] ProfileCheckWrapper -> פיגום טעינה חוזר';

  @override
  String get kullaniciDilDagilimi => '🌐 הפצת שפות משתמש';

  @override
  String get hikayeninBirSonrakiBolumunde => 'מה קורה אחר כך בסיפור?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'אתה יכול להצטרף למערכת המנויים של המחבר ולהגיש את הבקשה שלך כדי לקבל תמיכה מהקוראים שלך. הבקשה שלך תיבדק על ידי מנהלי מערכת.';

  @override
  String get bagimsizCody => 'קודי עצמאי';

  @override
  String konumHatasiE(Object e) {
    return 'שגיאת מיקום: $e';
  }

  @override
  String get isiHaritasiIcinHenuz => 'עדיין לא פורסם סעיף עבור מפת החום.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'הקישור לאיפוס הסיסמה נשלח למייל. בדוק בתיבת הדואר הנכנס ובתיקיית הספאם שלך.';

  @override
  String get yazmayaDevamEtmekIcin => 'לחץ כדי להמשיך לכתוב';

  @override
  String get yorumunuBegendi => 'אהב את התגובה שלך.';

  @override
  String get studyoAraclari => 'סטודיו כלים';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'החושך מגיע, אתה חייב להיות מוכן.';

  @override
  String get turkce => '🇹🇷 טורקית';

  @override
  String get yeniKoleksiyonOlustur => 'צור אוסף חדש';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'מזל טוב! מצאת את האוצר האבוד עמוק ביער והתעשרת.';

  @override
  String get yazarAbonesi => 'מנוי מחבר';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'עבור אל דף הפרופיל של המשתמש שברצונך לחסום ומהתפריט';

  @override
  String get ozelLinkUrl => 'כתובת אתר של קישור מותאם אישית';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'שגיאת בדיקת ספריה: $e';
  }

  @override
  String get str1Bolum1 => 'חלק 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'אתחול Firebase נכשל - דילוג על אישור';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] ציטט את הפוסט שלך: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'מתווך - שכולם יהיו מרוצים';

  @override
  String get turkceAhmetemel => 'טורקית (אחמט/אמל)';

  @override
  String get codexKullanimKosullariVe => 'תנאי השימוש של Codex והנחיות הקהילה.';

  @override
  String get coinGelir => 'מטבע והכנסה';

  @override
  String get devamEtmekIcinRecord => 'הקלט\\כדי להמשיך.';

  @override
  String get hazirlaniyor => 'מתכוננים...';

  @override
  String get moderasyonBasvuru => 'מתינות ויישום';

  @override
  String get codexAiLetsYou =>
      'Codex AI מאפשר לך לשוחח עם דמויות סיפור באמצעות בינה מלאכותית. דגם הבינה המלאכותית (Codex AI 2B) פועל כולו על המכשיר שלך, אינו דורש אינטרנט, והנתונים שלך לעולם לא עוזבים את הטלפון שלך. גישה לצ\'אט דמויות מדף הפרטים של הסיפור.';

  @override
  String get iniKesfet => 'גלה';

  @override
  String get platformIstatistikleri => 'סטטיסטיקת פלטפורמה';

  @override
  String get charactername => 'שם דמות';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'מחק את חשבונך לצמיתות. לא ניתן לבטל פעולה זו.';

  @override
  String get sadeceAbonelerIcin => 'למנויים בלבד';

  @override
  String get buyuBilgiGuctur => 'קסם - ידע הוא כוח';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'חלק מהפרקים בסיפורי הסדרה המקורית עשויים להיות נעולים. אתה יכול לפתוח את החלקים האלה על ידי הוצאת מטבעות. כאשר אתה לוחץ על קטע נעול, כמות המטבעות הנדרשת מוצגת. אם אין לך מספיק כסף, בקר בחנות מטבעות\\';

  @override
  String get ilgiAlanlariTurler => 'תחומי עניין וז\'אנרים';

  @override
  String get ozelAbonelikSistemiIle =>
      'התחל להרוויח הכנסה עם מערכת מנויים מיוחדת.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle - נוצר עם Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'סך הכל $sortedEntries.length שפה שונה';
  }

  @override
  String get firstappearance => 'הופעה ראשונה';

  @override
  String get kalabaliklaraIlhamVerdigini => 'מעורר השראה בהמונים';

  @override
  String get toplamOkunma1 => 'סה\"כ קריאות';

  @override
  String get secenekEklenmemisYolKesik => 'לא נוספו אפשרויות (מבוי סתום)';

  @override
  String get oGeceSokakLambalari1 =>
      'אורות הרחוב מעולם לא כבו באותו לילה. אבל החושך היה חד מתמיד.';

  @override
  String get ask1 => 'אהבה';

  @override
  String get hikayenizeCarpiciBirIsim => 'תן לסיפור שלך שם מדהים';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'הודעה מיוחדת עבור $userName';
  }

  @override
  String get henuzBirBolumYok => 'עדיין אין פרקים';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.ערבית';
  }

  @override
  String get mesajlarCodex => 'הודעות - קודקס';

  @override
  String get kullaniciAdiHandle => 'שם משתמש (@handle)';

  @override
  String get appStoreUzerinden => 'דרך App Store';

  @override
  String get anaKarakterler => 'דמויות עיקריות';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost מטבע';
  }

  @override
  String get baslik => 'כותרת *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'הכותב יכתוב את הפרק הבא לפי האפשרות עם הכי הרבה הצבעות! ($poll.totalVotes הצבעות שהתקבלו)';
  }

  @override
  String get efektlerUygulaniyor => 'אפקטים מוחלים...';

  @override
  String get muzikManuelOlarakDurduruldu => 'המוזיקה הופסקה ידנית.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'כתבו תיאור קצר שימשוך את הקוראים. זה טקסט הראווה לסיפור שלך...';

  @override
  String get hikayeTaslagaAlindi => 'סיפור נוסח';

  @override
  String hataEmessage(Object e) {
    return 'שגיאה: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(המנוע לא הצליח להתניע)';

  @override
  String get icgudumeGuvenirim => 'אני סומך על האינסטינקט שלי';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'פתח את הנעילה עם מטבע $coinCost';
  }

  @override
  String get kahramaninZihninden => 'ממוחו של הגיבור';

  @override
  String get enCokOkunanlar => 'הכי נקרא';

  @override
  String get birKullanici => 'משתמש';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'כן! ככותב, אתה יכול להוסיף הערות קוליות לפרקים שלך. הקוראים יכולים להאזין להערה הקולית של המחבר בזמן קריאת הפרק. תכונה זו מחזקת את הקשר קורא-סופר.';

  @override
  String get fransizcaFrancais => '🇫🇷 צרפתית (פרנסית)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'שגיאת טעינת תצורה: $e';
  }

  @override
  String get populerYazarlar => 'מחברים פופולריים';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'כתוב סיפורת חדשה, ביים פרקים והגדל את קהל הקוראים שלך.';

  @override
  String yorumHatasiE(Object e) {
    return 'שגיאת הערה: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'אהבות נלהבות, מפגשים בלתי נשכחים ורגשות עזים';

  @override
  String get premiumOnly => 'פרימיום בלבד';

  @override
  String get seniEnIyiTanimlayan => 'איזו תכונה מגדירה אותך בצורה הטובה ביותר?';

  @override
  String get uyeliginizAktif => 'החברות שלך פעילה';

  @override
  String get cografiKonum => 'מיקום גיאוגרפי';

  @override
  String get kararNoktasi => 'נקודת החלטה';

  @override
  String get example1WeekEarly =>
      'דוגמה: גישה מוקדמת של שבוע לפרקים, זכויות שמות דמויות...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'השתמש בחלונית השמאלית כדי להתחיל לשלוח הודעות או לפתוח שיחה חדשה.';

  @override
  String get editorunVitrini => 'חלון הראווה של העורך';

  @override
  String get paylastiginBirSeyiBegendi => 'אהב משהו ששיתפת';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'אינך יכול ליצור אינטראקציה עם משתמש זה.';

  @override
  String get str0Coin => '] ?? 0 מטבע';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count משתמשים (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'לקרוא לעזרה';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'ממלכות קסומות, דרקונים ומסעות אגדיים';

  @override
  String get bolumBitirmeOrani => 'שיעור השלמת מחלקה';

  @override
  String get yetersiz => 'לא מספיק';

  @override
  String get alintiBegeni => 'ציטוט / לייק';

  @override
  String get sonAktiviteler => 'הפעילויות האחרונות';

  @override
  String get codexOrijinal => 'קודקס מקורי';

  @override
  String get ingiltere => 'אנגליה';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'הגדל את האמינות שלך על ידי קבלת תג מחבר מאומת.';

  @override
  String get gunlukOkuma => 'קריאה יומית';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'שלח התראות מרתקות עם אימוג\'י כדי למשוך משתמשים לאפליקציה.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'הוסף סקר בסוף המדור שבו הקוראים יכולים להצביע.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'שגיאת חילוץ טקסט: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'שגיאת פלט: $e';
  }

  @override
  String get yasDagilimi => '🎂 חלוקת גיל';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'טיפ להכנסה: שיעור ההמרה שלך הוא $conversionRate.toStringAsFixed(1)%! עלות מטבע לפרק: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'בדיקת סטטוס פרימיום נכשלה: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥הפצה מגדרית';

  @override
  String get birKullanici1 => 'משתמש';

  @override
  String get henuzBirMesajlasmaGecmisi => 'אין עדיין היסטוריית הודעות.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'שגיאת מאזין FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'עמלת מדור רגילה';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'תיאור הסיפור לא נוסף עדיין.';

  @override
  String get sesNetlestirme => 'הבהרה קולית';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'שגיאת בחירת תמונת כריכה: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length הוסף לאוסף';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name נשלח!';
  }

  @override
  String get seviyeAtladin => 'עלית רמה! 🎉';

  @override
  String get birGruptaHangiRolu => 'איזה תפקיד אתה ממלא בקבוצה?';

  @override
  String get finansMagaza => 'פיננסים וחנות';

  @override
  String get sagUstMenudekiCekmece1 =>
      'אתה יכול לעבור בין מצב לילה למצב יום באמצעות מתג החלפת ערכות נושא מתפריט המגירה בתפריט הימני העליון.';

  @override
  String get enCokTakipciliYazarlar => 'הסופרים המעקבים ביותר';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'הוא נתן את חלקו במתנה!';

  @override
  String get firtinaHerSeyiYok =>
      'הסערה הרסה הכל. עכשיו אתה השליט החדש של האי הזה...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'קרא את הסיפור האינטראקטיבי הנהדר הזה באפליקציית Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'זרימה והפסד';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'שגיאת אחזור מגמה: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'עדיין לא נוספה ביוגרפיה.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'ספינת הכוכבים האחרונה';

  @override
  String get iyiBirBaslikVe =>
      'כותרת וסיכום טובים מושכים את הקורא שלך 60% יותר. כתוב קצר ומרתק.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'חופש';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'אם תעזוב, הרישום שלך יימחק. אתה בטוח?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'תג פרימיום מיוחד מופיע בפרופיל ובתגובות שלך.';

  @override
  String get isvicre => 'שוויץ';

  @override
  String bolumDocid(Object doc) {
    return 'סעיף $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'הכי תגובות';

  @override
  String get kizilGezegendeYasaminIlk =>
      'הצעדים הראשונים של החיים על הכוכב האדום.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'שגיאה ביצירת צ\'אט: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'אין עדיין כרוניקה מפורטת או הסבר על האזור הזה.';

  @override
  String get yukle => 'העלה';

  @override
  String get efsaneOlarakHatirlananBir => 'עם גיבור שזכור כאגדה';

  @override
  String get hataOlustu1 => 'אירעה שגיאה:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'אתה יכול להתחיל מאפס או להגדיר את הסיפור שלך תוך שניות באמצעות התבנית המוכנה שלנו.';

  @override
  String get girisYapKayitOl => 'התחבר / הרשמה';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'הודעה שהתקבלה בחזית: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'שנה את שם החדר';

  @override
  String get onemliBilgilendirme => '⚠️ מידע חשוב';

  @override
  String get isimsizDugum => 'Node ללא כותרת';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ לפני 30 חודשים';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'עדכן את סיסמת החשבון שלך בצורה מאובטחת.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'עדיין אין לך היסטוריית קריאה.\\nהתחל לקרוא סיפור!';

  @override
  String bolumI11(Object i) {
    return 'סעיף $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'נקודת נטישה מסוכנת';

  @override
  String get gizliGucSessizceHallederim => 'כוח נסתר - אני מטפל בזה בשקט';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'כשפקחת את עיניך, מצאת את עצמך על אי לא מוכר. יש שתי דרכים לפניך...';

  @override
  String hosGeldinUsername(String userName) {
    return 'ברוך הבא, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'שגיאת התחברות של Google: $e';
  }

  @override
  String get cikVeSil => 'צא ומחק';

  @override
  String get codexIkiAnaHikaye =>
      'Codex מציע שני פורמטים של סיפורים עיקריים:\\n\\n• סיפור רגיל: כתיבת פרקים בסגנון ספר מסורתי.\\n• סיפור צ\'אט: סיפור בפורמט הודעות (דיאלוג בסגנון וואטסאפ).\\n\\nניתן להוסיף, לערוך ולפרסם פרקים בשני הפורמטים.';

  @override
  String get codexPremiumMonthlySubscription =>
      'המנוי החודשי של Codex Premium מספק:\\n\\n• חוויה ללא פרסומות\\n• 45 מטבעות Codex בכל חודש\\n• תג פרימיום בלעדי בפרופיל שלך ובתגובות\\n\\nההרשמה מנוהלת דרך Google Play.';

  @override
  String get twitterXKullaniciAdi => 'שם משתמש טוויטר/X';

  @override
  String get bolumSayisi => 'מספר פרקים';

  @override
  String get kitaplikta => 'בספרייה';

  @override
  String get okurunYapabilecegi2Farkli =>
      'רשום 2 החלטות שונות שהקורא יכול לקבל.';

  @override
  String get yazarOnaylariMaviTik => 'אישור מחבר (תיק כחול)';

  @override
  String get yayinlananHikaye => 'סיפור שפורסם';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'לחץ למעלה כדי להציג הודעה מיוחדת למשתמשים שפותחים את האפליקציה.';

  @override
  String get yayinlaniyor => 'מפרסם...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price מטבע/חודש';
  }

  @override
  String get farkliHesaplaGirisYap => 'התחבר/צא עם חשבון אחר';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'הודעה זו תישלח לכל המשתמשים בפלטפורמה ללא יוצא מן הכלל. אנא השתמש בזהירות.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'הזמן הולך ואוזל. האם נמצא את האמת?';

  @override
  String get yazarStudyosu1 => 'סטודיו לסופרים';

  @override
  String get secki => 'בחירה';

  @override
  String get danismanPlanYaparim => 'יועץ - אני עושה תוכניות';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'כשעמדתי בקצה האחרון של היקום, לא נשאר על מה להסתכל אחורה. רק לחישה וזיכרון נוצץ.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'שגיאת העלאת תזכיר קולי: $e';
  }

  @override
  String get herTurluSoruVe => 'לכל שאלה והצעה';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'גשם קל וקצב לופי מסונכרנים עם הקוראים בחדר שקט';

  @override
  String get profilCodex1 => '- פרופיל - קודקס';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'שגיאת השמעת מוזיקה: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'הקש על סמל ההערה בתחתית מסך הקריאה כדי לכתוב הערה על הפרק. אתה יכול גם לבחור פסקה כדי להשאיר הערה מוטבעת ישירות על הקטע הספציפי הזה.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'אתמול $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 משענת עיניים (מסנן אור כחול)';

  @override
  String get podcastTarzi => 'סגנון פודקאסט';

  @override
  String get tumHikayeler => 'כל הסיפורים';

  @override
  String get baslangic => 'התחל';

  @override
  String get kararAnketiEkle => 'הוסף סקר החלטות';

  @override
  String get buttonInTheBottom =>
      'לחצן בתפריט התחתון כדי ליצור סיפור חדש. הוסף כותרת, תמונת שער, קטגוריה, תגים ופרטי דמות. לאחר מכן בחר בין';

  @override
  String get dileGoreBildirimGonder => 'שלח הודעה לפי שפה';

  @override
  String get anaSayfadaVeyaKesfet =>
      'לחץ על סיפור בדף הבית או בקטע \'חקר\'. בדף פירוט הסיפור';

  @override
  String get oGeceSokakLambalari2 =>
      'אורות הרחוב מעולם לא כבו באותו לילה. אבל החושך היה חד מתמיד...';

  @override
  String get interaktif => 'אינטראקטיבי';

  @override
  String get codexYazari => 'מחבר קודקס';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: שגיאה בקריאת החלקות (בדוק כללים): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'על ידי הרשמה למחבר זה, אתה מקבל גישה לפרקים בלעדיים, תוכן מאחורי הקלעים והרשאות קהילת מחבר.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss לפני';
  }

  @override
  String get comez => 'טירון';

  @override
  String get introduceTuCorreoPara =>
      'הצג את tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'הודעה לפי שפה';

  @override
  String get topluAlimdaBolumUcreti => 'עמלת מדור עבור רכישה בכמות גדולה';

  @override
  String get fotograf => 'תמונה';

  @override
  String get donusumOrani => 'שיעור המרה';

  @override
  String get kategoriSecin => 'בחר קטגוריה';

  @override
  String get netGelirYazaraKalan => 'הכנסה נטו (השאר למחבר)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'בפרקים עם קריינות אודיו נפתח נגן אודיו מובחר. הוא מציע תכונות כמו מעקב אחר טקסט בסגנון קריוקי, אקולייזר, סימניות, בקרת מהירות, טיימר שינה והורדות.';

  @override
  String get geceOkumalari => 'קריאות לילה';

  @override
  String get ahmetYilmaz => 'אחמט אילמז';

  @override
  String get anExclusiveBadgeAppears => 'תג בלעדי מופיע בפרופיל ובתגובות שלך.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'הסיפור הזה בחינם. שנה את אפשרויות התמחור בהגדרות כדי להתחיל להרוויח מטבעות.';

  @override
  String get kullaniciDuzeltildi => '] המשתמש תוקן.';

  @override
  String get buradaHerSeyGorundugunden => 'הכל כאן שונה בהרבה ממה שזה נראה...';

  @override
  String get genelBakis => 'סקירה כללית';

  @override
  String countKisi(int count) {
    return '$count אנשים';
  }

  @override
  String hataE1(Object e) {
    return 'שגיאה: $e';
  }

  @override
  String get secenekB => 'אפשרות ב\'';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:אמר|הוא שאל|צעק|לחש|אמר)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'מטבעות Codex הם המטבע הוירטואלי בתוך האפליקציה. אתה יכול להרוויח אותם על ידי:\\n\\n• התחברות יומית\\n• קריאת סיפורים\\n• עזיבה\\n• השגת תגי הישג\\n• דירוג גבוה ב-Leaderboard\\n\\nתוכל גם לרכוש מטבעות מחנות המטבעות דרך Google Play.';

  @override
  String get yonetDuzenle => 'נהל וערוך';

  @override
  String get sonSoruSeninHikyen => 'שאלה אחרונה: איך הסיפור שלך אמור להסתיים?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'אתה יכול להתחיל לקרוא על ידי לחיצה על הכפתור. ניתן לשנות את גודל הטקסט, הגופן, מרווח השורות ונושא הקריאה (בהיר, כהה, ספיה, נייר) במסך הקריאה.';

  @override
  String get tamamlandi1 => 'הושלם';

  @override
  String get takipciler => 'עוקבים';

  @override
  String get dugum => 'צומת';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'הצטרפו אלינו כדי לכתוב סיפור משלכם, לדון עם הקהילה ועוד.';

  @override
  String get premiumEserinizBulunmuyor => 'אין לך עבודת פרימיום';

  @override
  String get huzun => '#עצב';

  @override
  String get buyukSavaslarVeZaferler => 'קרבות וניצחונות גדולים';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [אבחון] ProfileCheckWrapper -> מחזיר מסך פרופיל מלא';

  @override
  String get takipEt => 'עקוב';

  @override
  String get noPremiumStoriesYet => 'אין עדיין סיפורי פרימיום';

  @override
  String get turkceTr => 'טורקית (TR)';

  @override
  String get islemler => 'עסקאות';

  @override
  String get dengeliOkuma => 'קריאה מאוזנת';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'צללי העבר עוקבים אחרינו...';

  @override
  String get ortKalmaSuresi => 'ממוצע משך השהות';

  @override
  String get kufur1 => 'קללות 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'קטע: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'עזור למחבר הזה לייצר סיפורים טובים יותר וליצור עולמות חדשים על ידי תמיכה בו! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle => 'קשר את שלך לסיפור שלך שפורסם.';

  @override
  String get aktifKullanicilarGorecek => 'פעיל (המשתמשים יראו)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders קורא בסעיף זה';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'לחץ על הכפתור.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'יש לי סוד גדול לספר לכם... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return 'אנשים $widget.readerCount קוראים איתך כעת את הסיפור הזה';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - דיונים - קודקס';
  }

  @override
  String get channelNameOnProfile => 'שם הערוץ בפרופיל';

  @override
  String initialMessageHatasiE(Object e) {
    return 'שגיאת הודעה ראשונית: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'שעות קריאה אקטיביות של היום';

  @override
  String get profilimCodex => 'הפרופיל שלי - קודקס';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'בלחיצה על , תוכל לראות את כל הסיפורים שקראת, את הפרק האחרון שהפסקת ואת זמן הקריאה שלך.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [אבחון] ProfileCheckWrapper -> מסך ראשי חוזר!';

  @override
  String get bunuOkuyanlarSunuDa => 'אנשים שקוראים את זה קוראים גם את זה';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'נהל כאן את ההודעות המופיעות כאשר משתמשים פותחים את האפליקציה או האתר, משך הזמן ושיעורי הצפייה/קליקים שלהם.';

  @override
  String get banaGercektenGuveniyorMusun => 'אתה באמת סומך עליי?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'נייר';

  @override
  String get chaptersWithAudioNarration =>
      'פרקים עם קריינות שמע פותחים נגן אודיו מובחר הכולל מעקב אחר טקסט בסגנון קריוקי, אקולייזר, סימניות, בקרת מהירות, טיימר שינה ואפשרויות הורדה.';

  @override
  String get isimsizEser => 'עבודה ללא כותרת';

  @override
  String get henuzHikayeBulunamadi => 'עדיין לא נמצאו סיפורים';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - חקור - קודקס';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'הצליל שאתה שומע כשאתה עוצם עיניים הוא למעשה הצרחה השקטה של העבר.';

  @override
  String get kullaniciYok => 'אין משתמשים!';

  @override
  String get str1824Yas => '18 - 24 שנים';

  @override
  String get yorumOrani => 'שיעור הערות';

  @override
  String get isimsizKitap => 'ספר ללא שם';

  @override
  String get muzikJustaudioIleBaslatildi => 'המוזיקה התחילה עם just_audio.';

  @override
  String get terkNoktasi => '🔴 נקודת נטישה';

  @override
  String get italya => 'איטליה';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount מטבעות';
  }

  @override
  String get sistemYapilandirma => 'מערכת וקונפיגורציה';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes לפני דקות';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'מה אתה עושה בזמנך הפנוי?';

  @override
  String get ara => 'חפש...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours שעות לפני';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned מטבעות';
  }

  @override
  String get acilisPopupDuyurulari => 'פתיחת הודעות קופצות';

  @override
  String get zorBirKararVermek => 'אתה צריך לקבל החלטה קשה. מה שלא תעשה?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] אהב משהו ששיתפת.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'תן לו לפתוח את הדלת הסודית בטירה';

  @override
  String get sistemMesaji => 'הודעת מערכת';

  @override
  String get codex => 'קודקס ✨';

  @override
  String get hedefDil => 'שפת היעד';

  @override
  String get ozet => 'תקציר';

  @override
  String get satislar => 'מכירות';

  @override
  String get odemeler => 'תשלומים';

  @override
  String get magaza => 'חנות';

  @override
  String get belirtmekIstemiyorum => 'מעדיף לא להגיד';

  @override
  String get sohbetEt => 'צ\'אט';

  @override
  String get begeni => 'כאילו';

  @override
  String get yeniYanit => 'תגובה חדשה';

  @override
  String get konumIzniReddedildi => 'הרשאת המיקום נדחתה';

  @override
  String get harikaBirHikayeYaz => 'כתבו סיפור נהדר!';

  @override
  String get paylas => 'שתף';

  @override
  String get yolunSonuBelirsiz => 'סוף הדרך לא ברור...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar => 'השתכרות, רכישה ואחריות';

  @override
  String get codexWrapped1 => 'קודקס עטוף';

  @override
  String get memberAddedSuccessfully => 'חבר נוסף בהצלחה!';

  @override
  String get addMember => 'הוסף חבר';

  @override
  String get searchByUsername => 'חפש לפי שם משתמש...';

  @override
  String get shareChannel => 'שתף ערוץ';

  @override
  String get addMembers1 => 'הוסף חברים';

  @override
  String get editChannel1 => 'ערוך ערוץ';

  @override
  String get deleteChannel => 'מחק ערוץ';

  @override
  String get thisActionCannotBeUndone => 'לא ניתן לבטל פעולה זו';

  @override
  String get deleteChannel1 => 'למחוק ערוץ?';

  @override
  String get leaveChannel => 'עזוב את הערוץ';

  @override
  String get youWillNoLongerReceiveMessages => 'לא תקבל יותר הודעות';

  @override
  String get leaveChannel1 => 'לעזוב את הערוץ?';

  @override
  String get inviteOthersToJoin => 'הזמן אחרים להצטרף';

  @override
  String get channelId => 'מזהה ערוץ';

  @override
  String get channelIdCopiedToClipboard => 'מזהה הערוץ הועתק ללוח';

  @override
  String get channelOwner => 'בעל ערוץ';

  @override
  String get roomManagement => 'ניהול חדרים';

  @override
  String get changePassword1 => 'שנה סיסמה';

  @override
  String get detayPaneli => 'לוח פרטים';

  @override
  String get dilLanguage => 'שפה';

  @override
  String get hedefDil1 => 'הדף דיל:';

  @override
  String get sistemiOnar => 'מערכת תיקון';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'כתוב משפט או ציטוט מרשים כדי למשוך קוראים.';

  @override
  String get kisaBirAltNotVeyaBaglam => 'אתה יכול להוסיף כתובית קצרה או הקשר.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'העלה תמונת רקע מותאמת אישית או התאם אישית מעברי צבע.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'תן לסיפור שלך שם מדהים';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'אני הבעלים של זכויות היוצרים של הסיפור הזה.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'הסיפור הזה מכיל תוכן למבוגרים.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'הסיפורים הנקראים והנדונים ביותר על ידי הקהילה';

  @override
  String get enCokOkunan10Hikaye => '10 הסיפורים הנקראים ביותר';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'קסמים, הרפתקאות, בית ספר ויקומים סוחפים';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'אבני חן נסתרות בדירוג גבוה שמחכות להתגלות';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'נהל את אבטחת החשבון והעדפות המשתמש שלך.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'הרווח מיצירותיך, שדרג את סטטוס המחבר שלך והצטרף לאירועים.';

  @override
  String get toplulukEtkinlikler => 'קהילה ואירועים';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'כללי הפלטפורמה, תנאי השימוש ומדיניות הפרטיות.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'גישה לכלי ניהול מערכות, ניהול, כספים ותצוגה.';

  @override
  String get kutuphane => 'ספריה';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'צור רומן או סיפור בדיוני';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'הערוץ הזה מיועד להתראות בתוך האפליקציה.';

  @override
  String get codexPremium1 => 'קודקס פרימיום';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'שולח התראות אמוג\'י על סמך שפת המכשיר.';

  @override
  String get addPeopleToRoom => 'הוסף אנשים לחדר';

  @override
  String get searchMembers1 => 'חפש חברים';

  @override
  String get noAccessibleMembersFound => 'לא נמצאו חברים נגישים.';

  @override
  String get roomName => 'שם החדר';

  @override
  String get categoryName => 'שם הקטגוריה';

  @override
  String get voiceRoomFree => 'חדר קול (חינם)';

  @override
  String get imageUrlOptional => 'כתובת אתר של תמונה (אופציונלי)';

  @override
  String get perdePitch => 'מגרש';

  @override
  String get syncStats => 'סנכרון סטטיסטיקות';

  @override
  String get shareToChannel => 'שתף לערוץ';

  @override
  String commentCountYorum(int count) {
    return '$count הערות';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories סיפורים • $stories עוקבים';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle - נוצר עם Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price מטבעות/חודש';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes דקות';
  }

  @override
  String wordCountKelime(int count) {
    return '$count מילים';
  }

  @override
  String durumStatus(String status) {
    return 'סטטוס: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'גודל לוגו: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'תאריך: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'הקלד תג והקש Enter';

  @override
  String get karakterAdiYazipEnterBasin => 'הקלד שם תו והקש Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'סדרות בלעדיות שתוכלו לקרוא רק בקודקס';

  @override
  String codexWrappedYear(String year) {
    return 'קודקס עטוף $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 קודקס עטוף $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'סמן $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'אני $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ תיקון מערכת: $result';
  }

  @override
  String get varsayilan => 'ברירת מחדל';

  @override
  String get ornBolum4tenDiyalog => 'למשל, דיאלוג בלתי נשכח מפרק 4...';

  @override
  String get profilFotografiSubtitle =>
      'אווטאר מעגלי שיופיע בסיפורים ובתגובות שלך.';

  @override
  String get kapakFotografiSubtitle =>
      'חזותית רחבה שתופיע בראש הפרופיל שלך. מומלץ: 1500x500 פיקסלים';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName העניק לך במתנה את הפרק \"$senderName\"!';
  }

  @override
  String get birOkur => 'קורא';

  @override
  String get codysStudyo => 'הסטודיו של CODY';

  @override
  String get yeniCodysTeaserOlustur => 'צור טיזר חדש של קודי';

  @override
  String get codysYayinla => 'פרסם את Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla => 'פרסם את הטיזר של קודי ב-Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. חיבור סיפור (אופציונלי)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'קשר את הטיזר של קודי שלך לאחד מהסיפורים שפורסמו.';

  @override
  String get alintiTeaserMetni => '2. טקסט ציטוט וטיזר';

  @override
  String get yazarNotuAciklama => '3. הערת מחבר/תיאור (אופציונלי)';

  @override
  String get gorselDegradeTasarimi => '4. עיצוב חזותי ושיפוע';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'אין לך סיפורים שפורסמו. אתה יכול גם לפרסם את Cody\'s באופן עצמאי.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'עליך להתחבר כדי לשתף קודי.';

  @override
  String get codysBasariylaYayinlandi => 'קודי פורסם בהצלחה! 🎉';

  @override
  String get codysOlusturCodex => 'צור Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'האם אתה בטוח שברצונך למחוק את הצומת \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" נמחק.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'קרא את הסיפור האינטראקטיבי המדהים הזה באפליקציית Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'כתוב תיאור קצר כדי לרתק את הקוראים. זה טקסט הראווה לסיפור שלך...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'לא ניתן ליצור סיסמה: $error';
  }

  @override
  String get buradanBaslaUst => '1. התחל כאן';

  @override
  String get hikayeSonuUst => 'סוף הסיפור';

  @override
  String get kararNoktasiUst => 'נקודת החלטה';

  @override
  String get son => 'סוף';

  @override
  String get eksik => 'חסר';

  @override
  String get baslikZorunlu => 'כותרת *';

  @override
  String get kategoriZorunlu => 'CATEGORY *';

  @override
  String get dilZorunlu => 'שפה *';

  @override
  String get hedefKitle => 'קהל יעד';

  @override
  String get kapakResmiUst => 'תמונת שער';

  @override
  String get orijinal => 'מקורי';

  @override
  String get isimsizHikaye => 'סיפור ללא שם';

  @override
  String get azOnce => 'רק עכשיו';

  @override
  String get begen => 'כאילו';

  @override
  String get yorum => 'הערה';

  @override
  String get hediye => 'מתנה';

  @override
  String get geri => 'חזרה';

  @override
  String get yetiskin => 'בוגר';

  @override
  String get karakterler => 'דמויות';

  @override
  String get evet => 'כן';

  @override
  String get hayir => 'לא';

  @override
  String get genel => 'כללי';

  @override
  String get detaylar => 'פרטים';

  @override
  String get ayarlar => 'הגדרות';

  @override
  String get yeniHikayeOlustur => 'צור סיפור חדש';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'הגדר את המידע הבסיסי של הסיפור שלך';

  @override
  String get anonim => 'אנונימי';

  @override
  String get bolumlerUpper => 'פרקים';

  @override
  String get yazarUpper => 'מחבר';

  @override
  String get yorumlarUpper => 'הערות';

  @override
  String get duetBadge => 'דואט';

  @override
  String get interaktifUpper => 'אינטראקטיבי';

  @override
  String get goruntulenmeStat => 'צפיות';

  @override
  String get begeniStat => 'אוהב';

  @override
  String get yorumStat => 'הערות';

  @override
  String get kelimeStat => 'מילים';

  @override
  String get okumaStat => 'זמן קריאה';

  @override
  String get yayinTarihiLabel => 'תאריך פרסום';

  @override
  String get durumLabel => 'סטטוס';

  @override
  String get dilLabel => 'שפה';

  @override
  String get telifLabel => 'זכויות יוצרים';

  @override
  String get hedefKitleLabel => 'קהל יעד';

  @override
  String get kelimeSuffix => 'מילים';

  @override
  String get dakikaSuffix => 'דקה';

  @override
  String get saatSuffix => 'ח';

  @override
  String bolumParam(Object number) {
    return 'פרק $number';
  }

  @override
  String get badgeOriginal => 'מקורי';

  @override
  String get readsCountSuffix => 'קורא';

  @override
  String get likesCountSuffix => 'אוהב';

  @override
  String get collectionNightReadsTitle => 'קריאת לילה';

  @override
  String get collectionNightReadsSubtitle =>
      'סיפורי מסתורין ומותחנים סוחפים לפני השינה';

  @override
  String get collectionEpicWorldsTitle => 'עולמות אפיים';

  @override
  String get collectionEpicWorldsSubtitle =>
      'ממלכות קסומות, דרקונים ומסעות אגדיים';

  @override
  String get collectionHeartbeatTitle => 'פעימות לב';

  @override
  String get collectionHeartbeatSubtitle =>
      'רומנים נלהבים, מפגשים בלתי נשכחים ורגשות עזים';

  @override
  String get tagTrailers => '🎬 טריילרים';

  @override
  String get tagAudio => '🎙️ אודיו';

  @override
  String get tagNewDiscoveries => '✨ תגליות חדשות';

  @override
  String get startCodysFeed => 'התחל את הפיד של קודי';

  @override
  String get firstChapter => 'פרק 1';

  @override
  String get untitledBook => 'ספר ללא שם';

  @override
  String get tagGlobal => 'גלובלי';

  @override
  String get enYeni => 'הכי חדש';

  @override
  String get sonuc => 'תוצאות';

  @override
  String get aboutUs => 'אודותינו';

  @override
  String get rules => 'חוקי הקהילה';

  @override
  String get contact => 'צור קשר ותמיכה';

  @override
  String get legalNotice => 'הודעה משפטית';

  @override
  String get aboutUsTitle => 'לגבי קודקס';

  @override
  String get aboutUsContent =>
      'ברוכים הבאים ל-CODEX - העתיד של סיפור דיגיטלי\n\n1. מי אנחנו\nCodex היא הדור הבא של פלטפורמת קריאת סיפורים אינטראקטיבית וכתיבה יצירתית המיועדת לקוראים ולסופרים ברחבי העולם. אנו משלבים עיצוב ויזואלי סוחף, מכניקת בחירה נרטיבית מבוססת ענפים, דיונים בקהילה ומונטיזציה של יוצרים לחוויה חוצת פלטפורמות חלקה הזמינה באינטרנט, iOS ואנדרואיד.\n\n2. חווית קריאה אינטראקטיבית\n- אפשרויות הקורא: עצב את קו העלילה בנקודות צומת מרכזיות וחקור סופים חלופיים.\n- ציטוטים קצרים של קודי: גלה רגעי סיפור שובי לב, ציטוטים וטיזרים שנוצרו עם כרטיסי שיפוע מותאמים אישית.\n- אודיו וקריינות: האזן לסיפורים עם אודיו קריינות עשיר והשמעת פסקול סוחפת.\n- דיונים חיים והערות בשורה: התחבר לקוראים אחרים ממש בתוך פסקאות הפרקים.\n\n3. לכותבים וליוצרים\n- מונטיזציה ליוצרים: הרווח הכנסה מהסיפורים שלך באמצעות נעילות פרקים מובחרות, טיפים לקוראים ומינויי מחבר בלעדיים.\n- סטודיו ליוצרים: נסחו סיפורים, נהל גיליונות דמויות, הגדר צמתים סניפים, עקוב אחר ניתוח נתונים והתאם אישית את תמחור פתיחת הפרקים.\n- תגי מחבר מאומת: בנה מוניטין, השג יכולת גילוי בשלטי חוצות פופולריים ומשוך רווחים ישירות לחשבון הבנק שלך.\n\n4. נגישות גלובלית\nCodex ממוקמת ל-60 שפות גלובליות עם תרגום מיידי ועיצוב אתרים רספונסיבי, מה שמעצים מספרי סיפורים וקוראים בכל יבשת.\n\nהמשימה: להעצים כל קול לספר את הסיפור שלו ולספק לקוראים עולמות סוחפים ללא גבול.';

  @override
  String get communityRulesTitle => 'הנחיות קהילה וכללי תוכן';

  @override
  String get communityRulesContent =>
      'הנחיות קהילת CODEX ומדיניות תוכן\nעדכון אחרון: 2026\n\n1. כבוד ובטיחות\nCodex היא קהילה מסבירת פנים לביטוי יצירתי. אנו שומרים על אפס סובלנות עבור:\n- הטרדה, בריונות, איומים או דברי שטנה המכוונים לגזע, מוצא אתני, דת, מוגבלות, מגדר או נטייה מינית.\n- Doxxing, שיתוף פרטים אישיים פרטיים או התחזות לאנשים או יוצרים אחרים.\n\n2. קניין רוחני ועבודה מקורית\n- אתה שומר על 100% מזכויות הקניין הרוחני שלך עבור סיפורים מקוריים שפורסמו ב- Codex.\n- גניבת דעת, העתקה, תרגום ללא רשות מפורשת או העלאת יצירות המוגנות בזכויות יוצרים אסורים בהחלט.\n- הפרת זכויות יוצרים חוזרת גורמת להשעיית חשבון לצמיתות ולהסרת תוכן.\n\n3. תוכן בוגר ורגיש\n- סיפורים המכילים נושאים בוגרים (אלימות, רומנטיקה מפורשת, מותחנים פסיכולוגיים) חייבים להיות מתויגים כראוי עם התווית 18+ למבוגרים עם הפרסום.\n- תוכן מפורש ללא תווית או תוכן הכרוך בפגיעה בקטינים יימחק לצמיתות באופן מיידי.\n\n4. שימוש הוגן והתנהלות קהילתית\n- אין לשלוח ספאם במדורי הערות, לוחות דיונים או רשימות קריאה עם קישורים לקידום מכירות או תוכן לא רלוונטי.\n- מניפולציה של מדדי קריאה, הגברת הצבעה מלאכותית או חשבונות בוטינג אסורה בהחלט.';

  @override
  String get contactUsTitle => 'מרכז יצירת קשר ועזרה';

  @override
  String get contactUsContent =>
      'זקוק לעזרה או יש לך שאלות? אנחנו כאן בשבילך\n\n1. דוא\"ל תמיכה רשמי\nלסיוע טכני, פניות בחשבון, שאלות לגבי תשלום/ארנק או משוב כללי:\n- דוא\"ל: hello@codexstories.com\n- זמן תגובה טיפוסי: בתוך 24-48 שעות עבודה.\n\n2. תמיכת מחבר ואימות\nאם אתה כותב המבקש סטטוס תג מאומת, שותפות בהכנסות ממנויים או פניות לגבי חוזה:\n- קידומת שורת הנושא: [תמיכה במחבר] או [בקשת אימות]\n- שלח אל: hello@codexstories.com\n\n3. הודעות על הסרת זכויות יוצרים ו-DMCA\nאם אתה סבור שתוכן ב-Codex מפר את זכויות היוצרים שלך, אנא ספק:\n- זיהוי היצירה המוגנת בזכויות יוצרים.\n- כתובת אתר/קישור של החומר המפר.\n- הוכחת בעלות ופרטי התקשרות.\n- שלח אל: hello@codexstories.com עם הנושא [הודעת DMCA].\n\n4. חברתית וקהילה\nעקוב אחר הערוצים הרשמיים שלנו לעדכוני פלטפורמה, תחרויות כתיבה ואתגרי קריאה.';

  @override
  String get legalDisclosureFullContent =>
      'מידע משפטי, מדיניות מונטיזציה וכתב ויתור\nעדכון אחרון: 2026\n\n1. כלכלת מטבעות דיגיטליים\n- מטבעות שנרכשו בתוך Codex הם מוצרים וירטואליים בתוך האפליקציה המשמשים באופן בלעדי לפתיחת פרקי פרימיום, מחברי עצות וגישה לתוכן בלעדי.\n- מטבעות וירטואליים אינם מכילים שווה ערך במזומן ואינם ניתנים להחזר או העברה מחוץ לפלטפורמה.\n\n2. רווחי סופר ומשיכות\n- סופרים מאומתים שמרוויחים מטבעות דרך פרקים נעולים, אישורי מנויים וטיפים יכולים לבקש תשלומי פיאט דרך ארנק הסופר.\n- בקשות תשלום כפופות לספי משיכה מינימליים, אימות עיבוד סטנדרטי ותקנות מס אזוריות.\n\n3. עמלת פלטפורמה ועלויות תפעול\n- Codex שומר על עמלת פלטפורמה סטנדרטית לכיסוי תשתית שרתים, אחסון נתונים בענן, עמלות מעבד תשלומים ותחזוקה רציפה של תכונות.\n\n4. ויתור מאחריות\n- כל הסיפורים, ההערות והדיונים שנוצרו על ידי משתמשים מייצגים אך ורק את דעותיהם של מחבריהם.\n- Codex אינה מתחייבת שהשירות יהיה ללא הפרעות או נקי מטעויות, אלא שואפת לאמינות מרבית ושלמות הנתונים.';

  @override
  String get webGuestBannerText =>
      'אנא היכנס כדי לקרוא סיפורים ופרקים על Codex.';

  @override
  String get storyPricingSettings => 'הגדרות תמחור סיפור';

  @override
  String get manageStory => 'לְנַהֵל';

  @override
  String get notificationsSeoDesc => 'מרכז הודעות ומשוב של קודקס.';

  @override
  String get notificationsSubtitle =>
      'פעילות על הסיפורים שלך, קריאת אינטראקציות והודעות קהילתיות';

  @override
  String get markAllReadSuccess => 'כל ההתראות מסומנות כנקראו.';

  @override
  String get supportAndFeedback => 'תמיכה ומשוב';

  @override
  String get noNotificationsYet => 'עדיין אין התראות.';

  @override
  String get contactCodexTeam => 'צור קשר עם צוות Codex';

  @override
  String get contactCodexTeamDesc =>
      'שתף איתנו את המשוב שלך, רעיונות לתכונה או בעיות טכניות שלך.';

  @override
  String get feedbackSentSuccess => 'המשוב שלך נשלח בהצלחה. תודה לך!';

  @override
  String get loginToViewNotifications => 'היכנס כדי להציג את ההתראות שלך';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: כותבים בדירוג העליון, יצירות מגמתיות והקוראים הפעילים ביותר.';

  @override
  String get leaderboardSubtitle =>
      'כותבים בדירוג העליון, יצירות טרנדיות והקוראים הפעילים ביותר ב- Codex';

  @override
  String get metricReads => 'קורא';

  @override
  String get liste => 'רשימה';

  @override
  String get alinti => 'ציטוט';

  @override
  String get kategorilerVeKanallar => 'קטגוריות וערוצים';

  @override
  String get tartismaBaslatAciklama =>
      'שתף את המחשבות שלך עם הקהילה, שאל שאלות או דנה בתיאוריות.';

  @override
  String get reklamKoduHtmlScript =>
      'קוד מודעה (HTML / סקריפט / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'לפרסום מהיר';

  @override
  String get gundemdekiKonular => 'נושאים פופולריים';

  @override
  String get ilkTartismayiSenBaslat =>
      'עדיין לא נפתחו כאן נושאים. היה הראשון להתחיל דיון!';

  @override
  String get etiketEkleHint => 'הוסף תגים (למשל #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'תוכן דיון';

  @override
  String get hikayeBagla => 'צרף סיפור';

  @override
  String get reklamKoduHint =>
      'הדבק את הקוד <script>...</script> או <ins class=\'adsbygoogle\'>...</ins> כאן';

  @override
  String get inceleDetay => 'חקור';

  @override
  String get sohbetlerdeAra => 'חפש בצ\'אטים...';

  @override
  String get bannerBaslik => 'כותרת באנר';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'מאפשר מיקומי מודעות מקוריים וסקריפט ברחבי האתר.';

  @override
  String get saatOnce => 'לפני שעות';

  @override
  String get lutfenBirBaslikGirin => 'נא להזין כותרת';

  @override
  String get sponsorlu => 'ממומן';

  @override
  String get sponsorluIcerik => 'תוכן ממומן';

  @override
  String get gorsel => 'תמונה';

  @override
  String get kanallardaAra => 'חפש בערוצים...';

  @override
  String get sen => 'אתה';

  @override
  String get tartismaBasariylaOlusturuldu => 'הדיון פורסם בהצלחה!';

  @override
  String get oku => 'קרא';

  @override
  String get tartismaIcerikHint => 'מה המחשבות שלך? כתוב כאן פרטים...';

  @override
  String get hikayeSec => 'בחר סיפור';

  @override
  String get tartismaBasligiHint =>
      'כתוב כותרת משכנעת המסכמת את הנושא המרכזי...';

  @override
  String get sponsorluIcerikAciklama =>
      'המלצות שנאספו והכרזות של בעלי אתרים עבור הקהילה שלנו.';

  @override
  String get baglantiPanoyaKopyalandi => 'הקישור הועתק ללוח!';

  @override
  String get haftaninYazarlari => 'סופרי השבוע';

  @override
  String get egik => 'נטוי';

  @override
  String get birHataOlustu => 'אירעה שגיאה';

  @override
  String get teoriVeInceleme => 'תיאוריה וסקירה';

  @override
  String get yenile => 'רענן';

  @override
  String get gorselEkle => 'הוסף תמונה';

  @override
  String get ayarlarBasariylaKaydedildi => 'ההגדרות נשמרו בהצלחה!';

  @override
  String get lutfenBirIcerikGirin => 'נא להזין תוכן דיון';

  @override
  String get yazarlarYukleniyor => 'טוען כותבים...';

  @override
  String get ozelSponsorBannerAyarlari => 'הגדרות חסות/קידום מותאמות אישית';

  @override
  String get sonucBulunamadi => 'לא נמצאו תוצאות';

  @override
  String get ornekBannerAciklama =>
      'למשל: גלה את סדרת הפנטזיה החדשה שלנו עכשיו!';

  @override
  String get yeniBirTartismaBaslat => 'התחל דיון חדש';

  @override
  String get iptal => 'בטל';

  @override
  String get dakikaOnce => 'לפני דקות';

  @override
  String get mesajlar => 'הודעות';

  @override
  String get toplulukKurallariKisa =>
      'השתמש בשפה מכבדת, הזהיר מפני ספוילרים וכבד את זכויות היוצרים.';

  @override
  String get ornekBannerBaslik => 'למשל: ספר השבוע המומלץ';

  @override
  String get birKanalSecin => 'בחר ערוץ';

  @override
  String get reklamAyarlariniKaydet => 'שמור את הגדרות המודעה';

  @override
  String get bannerHedefBaglanti => 'קישור יעד באנר (כתובת אתר)';

  @override
  String get kanallar => 'ערוצים';

  @override
  String get reklamlariEtkinlestir => 'הפעל מודעות';

  @override
  String get tartismaBasligi => 'כותרת הדיון';

  @override
  String get kalin => 'נועז';

  @override
  String get hikayeAraHint => 'חפש את כותרת הסיפור או המחבר...';

  @override
  String get bagliHikaye => 'סיפור מצורף';

  @override
  String get yeniBirSohbetBaslatin =>
      'חפש או השתמש בכפתור ההודעה החדשה כדי להתחיל בצ\'אט עם קורא או כותב.';

  @override
  String get tartismayiYayinla => 'פרסם דיון';

  @override
  String get profil => 'פרופיל';

  @override
  String get yazarlikTavsiyesi => 'עצות לכתיבה';

  @override
  String get kod => 'קוד';

  @override
  String get reklamYonetimi => 'ניהול מודעות';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'שתף את המחשבות, התיאוריות או השאלות שלך עם הקהילה...';

  @override
  String get reklamYonetimiAciklama => 'הגדר שטחי מודעות וספונסרים ברחבי האתר.';

  @override
  String get toplulukKurallari => 'הנחיות הקהילה';

  @override
  String get hikayeHakkinda => 'על סטורי';

  @override
  String get bannerAciklama => 'תיאור באנר';

  @override
  String get bannerGorselUrl => 'כתובת אתר של תמונת באנר';

  @override
  String get direktMesajlar => 'הודעות ישירות';

  @override
  String get kesfet => 'חקור';

  @override
  String get birSohbetSecin => 'בחר צ\'אט';

  @override
  String get pulseSixtyLanguagesLiterature => 'ספרות ב-60 שפות';

  @override
  String get pulseAudioStoriesAndNarration => 'סיפורי שמע וקריינות';

  @override
  String get pulseInteractiveAndCoAuthored => 'אינטראקטיבי ומרובה מחברים';

  @override
  String get pulseWriterAndReaderClubs => 'מועדוני סופרים וקוראים';

  @override
  String get appleSignInAdminTitle => 'התחבר עם Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'הצג או הסתר את אפשרות ההתחברות עם Apple עבור משתמשי אינטרנט ומובייל.';

  @override
  String get secureAuthNote => 'התחברות מאובטחת ומוצפנת • הפרטיות שלך מוגנת';

  @override
  String get kitapKulubu => 'מועדון קריאה';

  @override
  String get yazarlikTavsiyeleri => 'עצות כתיבה';

  @override
  String get karakterAnalizi => 'ניתוח דמויות';

  @override
  String get evrenTasarimi => 'בניית עולם';

  @override
  String get sesliHikayeler => 'סיפורי שמע';

  @override
  String get codexUyesi => 'חבר Codex';

  @override
  String get tartisma => 'דיון';

  @override
  String get tumAkis => 'כל הפידים';

  @override
  String get populerVeTrend => 'פופולרי ובטרנד';

  @override
  String get benimBasliklarim => 'הנושאים שלי';

  @override
  String get okur => 'קורא';

  @override
  String get anladim => 'הבנתי';

  @override
  String get baglantiyiKopyala => 'העתק קישור';

  @override
  String get tartisBaglantiKopyalandi => 'קישור הדיון הועתק ללוח!';

  @override
  String get buYorumuSilmekIstediginize =>
      'האם אתה בטוח שברצונך למחוק תגובה זו?';

  @override
  String get yorumuSil => 'מחק תגובה';

  @override
  String get userProfileNotFoundDesc =>
      'פרופיל המשתמש שאתה מחפש אינו קיים או נמחק.';

  @override
  String get accountDeleted => 'החשבון נמחק';

  @override
  String get accountDeletedDesc =>
      'משתמש זה מחק את החשבון שלו או שהחשבון אינו פעיל עוד.';

  @override
  String get yazaraAboneOl => 'הירשם למחבר';

  @override
  String get jetonPaketleri => 'חבילות מטבעות';

  @override
  String get codyBaglantisiKopyalandi => 'קישור Cody\'s הועתק ללוח!';

  @override
  String get seckinIcerik => 'תוכן פרימיום';

  @override
  String get yazarProfilineGit => 'עבור לפרופיל';

  @override
  String get kayitliKitaplar => 'סיפורים שמורים';

  @override
  String get kutuphanemdeAraHint => 'חפש בספרייה (כותרת, מחבר)...';

  @override
  String get sonEklenenler => 'נוספו לאחרונה';

  @override
  String get sonOkunanlar => 'נקראו לאחרונה';

  @override
  String get dilVeBolge => 'שפה ואזור';

  @override
  String get gorselIipucu => 'טיפ לתמונה';

  @override
  String get galeriyiAc => 'פתח גלריה';

  @override
  String get versiyon => 'גרסה';

  @override
  String get bugunKatildin => 'הצטרף היום';

  @override
  String get bugunKatildi => 'הצטרף היום';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz => 'אין לך מנויים עדיין.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'אתה יכול להירשם לסופרים האהובين עליך כדי לתמוך בהם.';

  @override
  String get toplamAbonelik => 'סך המנויים';

  @override
  String get sizeOzelAvantajlar => 'ההטבות הבלעדיות שלך:';

  @override
  String get bolumOkundu => 'פרקים נקראו';

  @override
  String get kararSorusu => 'שאלת החלטה';

  @override
  String get kararSorusuOrnek => 'לדוגמה: האם שרה צריכה לפתוח את הדלת?';

  @override
  String get henuzAbonenizBulunmuyor => 'אין לך מנויים עדיין.';

  @override
  String get satinAlAction => 'קנה';

  @override
  String get tumunuSatinAl => 'קנה את כל הפרקים';

  @override
  String get tumBolumleriTekSeferdeAc => 'בטל את נעילת כל הפרקים בבת אחת';

  @override
  String get tumBolumlerAcildi => 'כל הפרקים נפתחו! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'התמחור עודכן בהצלחה! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle => 'הגדר תמחור פרקים ופתיחה קבוצתית';

  @override
  String get yetersizBakiyeHata => 'יתרה לא מספקת או אירעה שגיאה.';

  @override
  String get readAction => 'קרא';

  @override
  String get inceleAction => 'צפה';

  @override
  String get yeniListeOlustur => 'צור רשימה חדשה';

  @override
  String get koleksiyonOlusturuldu => 'האוסף נוצר!';

  @override
  String get listeyiSil => 'מחק רשימה';

  @override
  String get listeSilindi => 'הרשימה נמחקה.';

  @override
  String get inLibrary => 'בספרייה';

  @override
  String get addToLibrary => 'הוסף לספרייה';

  @override
  String get harikaExclamation => 'מעולה!';

  @override
  String get abonelereSunulanAvantajlar => 'הטבות למנויים:';

  @override
  String get toplamAbone => 'סך המנויים';

  @override
  String get communityNewsHeadline => 'דופק הקהילה';

  @override
  String get communityLiveBadge => 'בשידור חי';

  @override
  String communityUserJoined(String name) {
    return '$name הצטרף/ה ל-Codex! ברוכים הבאים! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name פרסם/ה את הספר הראשון: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name שיתף/ה סיפור חדש: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» פופולרי עכשיו! 🔥';
  }

  @override
  String get communityJustNow => 'הרגע';

  @override
  String get communityViewAction => 'הצג';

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
  String get exploreSubtitle => 'גלה סיפורים, יקומים ומחברים';

  @override
  String get popularGenres => 'ז\'אנרים פופולריים';

  @override
  String get genresCountSuffix => 'ז\'אנרים';

  @override
  String get curatedBadge => 'נבחרים';

  @override
  String get topTenBadge => '10 המובילים';

  @override
  String get trendingRankBadge => 'בטרנד';

  @override
  String get storyCountUnit => 'יצירות';

  @override
  String get codexOriginalBadge => 'CODEX מקורי';

  @override
  String get newReleases => 'מהדורות חדשות';

  @override
  String get popularAuthors => 'סופרים פופולריים';

  @override
  String get anonymousUser => 'אנונימי';

  @override
  String get newBadge => 'חדש';

  @override
  String get chapterDecisionPoll => 'סקר החלטה בסוף הפרק';

  @override
  String get pollClosed => 'הסתיים';

  @override
  String pollSubtitleDesc(int count) {
    return 'המחבר עשוי לעצב את הפרק הבא לפי הבחירה המובילה • $count קולות';
  }

  @override
  String pollVoteCount(int count) {
    return '$count קולות';
  }

  @override
  String get endOfChapterPollTitle => 'סקר החלטה / תחזית בסוף הפרק';

  @override
  String get addEndOfChapterPoll => 'הוסף סקר בסוף הפרק';

  @override
  String get endOfChapterPollDesc =>
      'הקוראים יכולים להצביע על כיוון העלילה בסוף הפרק.';

  @override
  String get updateChapterAndPollDesc => 'עדכן שינויים והגדרות סקר.';

  @override
  String get pollBadge => 'סקר';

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
