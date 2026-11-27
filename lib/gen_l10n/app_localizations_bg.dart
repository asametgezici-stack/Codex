// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appName => 'Кодекс';

  @override
  String get codyTitle => 'на Коди';

  @override
  String get codySubtitle => 'Намерете нови истории чрез плъзгане';

  @override
  String get publish => 'Публикувай';

  @override
  String get selectStoryOptional => '1. Изберете История (по избор)';

  @override
  String get noStoryNeeded =>
      'Не е нужно да свързвате публикацията си с история.';

  @override
  String get independentPost => 'Независим пост';

  @override
  String get selectColor => 'Изберете цвят';

  @override
  String get sendMessage => 'Изпрати като съобщение';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nОткрих този страхотен Коди в приложението Codex! ✨\nИзтеглете сега: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Създай Коди';

  @override
  String get livePreview => 'ПРЕГЛЕД НА ЖИВО';

  @override
  String get quoteHint => 'Напишете поразителен цитат тук...';

  @override
  String get gradientPresets => 'Предварително зададени градиенти';

  @override
  String get codySuccess => 'Коуди добави успешно! 🎉';

  @override
  String get codyEmpty => 'Все още няма Коди.';

  @override
  String get saved => 'Запазено';

  @override
  String get savedTeasersSubtitle => 'Вашите запазени публикации';

  @override
  String get noSavedTeasers => 'Все още не сте запазили публикации.';

  @override
  String get readingList => 'СПИСЪК ЗА ЧЕТЕНЕ';

  @override
  String get premiumMembership => 'Премиум членство';

  @override
  String get premiumBenefit => 'Неограничено четене и писане';

  @override
  String get readingHistory => 'История на четенето';

  @override
  String get coinStore => 'Магазин за монети';

  @override
  String get dayMode => 'Дневен режим';

  @override
  String get nightMode => 'Нощен режим';

  @override
  String get helpSupport => 'Помощ и поддръжка';

  @override
  String get shareApp => 'Приложение за споделяне';

  @override
  String get viewProfile => 'Преглед на профил';

  @override
  String get shareAppText =>
      'Codex - Платформа за четене и писане на истории\n\nОткрийте хиляди истории, напишете своя собствена!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Открийте';

  @override
  String get noDiscoverContent => 'Все още няма съдържание за откриване.';

  @override
  String sharedTeaser(String title) {
    return 'Сподели Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Изпратено до $name';
  }

  @override
  String get sendToFriend => 'Изпрати на приятел';

  @override
  String get searchFriend => 'Търсене на приятели...';

  @override
  String get ok => 'добре';

  @override
  String get cancel => 'Отказ';

  @override
  String get delete => 'Изтриване';

  @override
  String error(String errorMessage) {
    return 'Грешка: $errorMessage';
  }

  @override
  String get loading => 'Зареждане...';

  @override
  String get trendingStories => 'Популярни истории 🔥';

  @override
  String get bestOfWeek => 'Най-доброто от седмицата';

  @override
  String get bestOfWeekDesc => 'Най-четени тази седмица';

  @override
  String get hiddenGems => 'Скрити скъпоценни камъни';

  @override
  String get hiddenGemsDesc => 'В очакване да бъде открит';

  @override
  String get shortAndSweet => 'Кратко и сладко';

  @override
  String get shortAndSweetDesc =>
      'Истории, които можете да завършите на едно дъх';

  @override
  String get featuredCollections => 'Представени колекции';

  @override
  String get freshAuthors => 'СВЕЖИ АВТОРИ 🌟';

  @override
  String get waitingToBeDiscovered => 'ЧАКА ДА БЪДЕ ОТКРИТ 💎';

  @override
  String get whatsYourMood => 'какво ти е настроението';

  @override
  String get moodSad => 'тъжно';

  @override
  String get moodExciting => 'Вълнуващо';

  @override
  String get moodRomantic => 'романтично';

  @override
  String get moodScary => 'Страшно';

  @override
  String get moodRelaxing => 'Релаксиращо';

  @override
  String get moodMysterious => 'Мистериозен';

  @override
  String get moodFunny => 'смешно';

  @override
  String get processing => 'Обработва се...';

  @override
  String get save => 'Запазване';

  @override
  String get update => 'Актуализация';

  @override
  String get add => 'Добавете';

  @override
  String get close => 'затвори';

  @override
  String get send => 'Изпратете';

  @override
  String get share => 'Споделете';

  @override
  String get message => 'Съобщение';

  @override
  String get linkCopied => 'Връзката е копирана в клипборда';

  @override
  String get edit => 'Редактиране';

  @override
  String get remove => 'Премахнете';

  @override
  String get unknown => 'неизвестен';

  @override
  String get status => 'Статус';

  @override
  String get reject => 'Отхвърляне';

  @override
  String get pay => 'Плащане';

  @override
  String get price => 'Цена';

  @override
  String get yes => 'да';

  @override
  String get no => 'не';

  @override
  String get all => 'Всички';

  @override
  String loginFailed(String error) {
    return 'Неуспешно влизане: $error';
  }

  @override
  String generalError(String message) {
    return 'Обща грешка: $message';
  }

  @override
  String get googleUser => 'Потребител на Google';

  @override
  String get defaultBioReader => 'Здравейте, аз съм нов читател!';

  @override
  String get defaultBioWriter => 'Здравейте, аз съм нов писател!';

  @override
  String get fillAllFields => 'Моля, попълнете всички полета.';

  @override
  String get ageRestrictionError =>
      'Трябва да сте навършили 13 години, за да използвате това приложение.';

  @override
  String get unknownError => 'Възникна грешка, моля опитайте отново.';

  @override
  String get login => 'Вход';

  @override
  String get signup => 'Регистрирайте се';

  @override
  String get email => 'Имейл';

  @override
  String get invalidEmail => 'Въведохте невалиден имейл адрес.';

  @override
  String get username => 'Потребителско име';

  @override
  String get usernameHint => 'Пример: книжен червей';

  @override
  String get usernameLengthError => 'Най-малко 4 знака.';

  @override
  String get usernameSpaceError => 'Не може да съдържа интервали.';

  @override
  String get password => 'Парола';

  @override
  String get passwordLengthError => 'Най-малко 6 знака.';

  @override
  String get gender => 'Пол';

  @override
  String get female => 'женски';

  @override
  String get male => 'мъжки';

  @override
  String get preferNotToSay => 'Предпочитам да не казвам';

  @override
  String get birthDate => 'Рождена дата';

  @override
  String get select => 'Изберете';

  @override
  String get or => 'или';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Нямате акаунт? Регистрирайте се';

  @override
  String get haveAccountLogin => 'Вече имате акаунт? Вход';

  @override
  String get oneLastStep => 'Една последна стъпка! 🎉';

  @override
  String get completeInfoToContinue =>
      'Попълнете информацията си, за да продължите.';

  @override
  String get chooseUsername => 'Изберете потребителско име';

  @override
  String get completeRegistration => 'Пълна регистрация';

  @override
  String get loginNeededTitle => 'Изисква се влизане';

  @override
  String get loginNeededSubtitle =>
      'Трябва да влезете, за да извършите това действие.';

  @override
  String get signInWithGoogle => 'Влезте с Google';

  @override
  String get signInWithApple => 'Влезте с Apple';

  @override
  String get otherLoginOptions => 'Други опции за влизане';

  @override
  String get writerPortal => 'ПИСАТЕЛСКИ ПОРТАЛ';

  @override
  String get continuingStories => 'В ПРОЦЕДУРА';

  @override
  String get completedStories => 'ЗАВЪРШЕНА';

  @override
  String get saving => 'ЗАПАЗВАНЕ...';

  @override
  String get storyPublished => 'ИСТОРИЯТА ПУБЛИКУВАНА!';

  @override
  String get draftCreated => 'ЧЕРНОВАТА Е СЪЗДАДЕНА!';

  @override
  String get writeNewStory => 'НАПИШЕТЕ НОВА ИСТОРИЯ';

  @override
  String get noCompletedStories => 'Все още нямате завършени истории.';

  @override
  String get noStoriesYet => 'Все още нямате истории.';

  @override
  String get untitled => 'НЕЗАГЛАВЛЕН';

  @override
  String get draft => 'ЧЕРНОВА';

  @override
  String get createNewStory => 'СЪЗДАВАЙТЕ НОВА ИСТОРИЯ';

  @override
  String get create => 'СЪЗДАВАЙТЕ';

  @override
  String get selectCover => 'ИЗБЕРЕТЕ КОРИЦА';

  @override
  String get storyTitleLabel => 'ЗАГЛАВИЕ НА ИСТОРИЯТА';

  @override
  String get categoriesLabel => 'КАТЕГОРИИ (ИЗБЕРЕТЕ САМО 1)';

  @override
  String get selectCategory => 'ИЗБЕРЕТЕ КАТЕГОРИЯ';

  @override
  String get selectCategorySingle => 'ИЗБЕРЕТЕ КАТЕГОРИЯ (САМО 1)';

  @override
  String get heroes => 'ГЕРОИ';

  @override
  String get addCharacterName => 'ДОБАВЕТЕ ИМЕ НА ХАРАКТЕРА';

  @override
  String get targetAudience => 'ЦЕЛЕВА АУДИТОРИЯ';

  @override
  String get adultLabel => 'ВЪЗРАСТЕН (18+)';

  @override
  String get descriptionIntro => 'ОПИСАНИЕ / ВЪВЕДЕНИЕ';

  @override
  String get writeIntroWithAI => 'Напишете интро с AI';

  @override
  String get summaryHint =>
      'Напишете въведение или резюме, което да закачи читателите...';

  @override
  String get addTagHint => 'Добавяне на маркер (натиснете Enter)';

  @override
  String get copyrights => 'АВТОРСКИ ПРАВА';

  @override
  String get copyrightType => 'ТИП АВТОРСКО ПРАВО';

  @override
  String get allRightsReserved => 'Всички права запазени';

  @override
  String get allRightsReservedDesc =>
      'Авторът притежава всички права върху това произведение. Нито една част от него не може да бъде възпроизвеждана без разрешение.';

  @override
  String get publicDomain => 'Обществено достояние';

  @override
  String get publicDomainDesc =>
      'Това произведение е без ограничения на авторските права. Всеки може да го използва, променя и разпространява.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Признание)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Други могат да споделят и адаптират това произведение, стига да отдадат подходящо признание на автора.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (нетърговски)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Други могат да споделят и адаптират тази работа само за некомерсиални цели, с кредит.';

  @override
  String get copyrightAccept =>
      'Прочетох правилата за авторското право и съм съгласен, че моята история е оригинална.';

  @override
  String get aiRequirementWarning =>
      'Моля, въведете заглавие, категория и поне един знак за AI.';

  @override
  String get aiGenerating => 'AI пише въведението на историята... 🤖';

  @override
  String get introCreated => 'Интрото е създадено! ✨';

  @override
  String get aiNoResponse => 'AI не можа да отговори.';

  @override
  String get draftManagement => 'УПРАВЛЕНИЕ НА ЧЕРНОВЕ';

  @override
  String get published => 'ПУБЛИКУВАНО';

  @override
  String get completed => 'ЗАВЪРШЕНА';

  @override
  String get storyCompletedMsg =>
      'Историята ще бъде маркирана като ЗАВЪРШЕНА.\nТова показва, че историята е завършена и няма да има нови глави.\n\nИсторията ще се премести в раздела „Завършени“.';

  @override
  String get storyContinuingMsg =>
      'Историята ще бъде маркирана като ТЕКУЩА и преместена в раздела „Текуща“.';

  @override
  String get completeStoryQuestion => 'Пълна история?';

  @override
  String get continueStoryQuestion => 'Продължаване на историята?';

  @override
  String get storyCompletedSuccess => 'Историята е завършена! 🎉';

  @override
  String get storyReactivated => 'Историята е активирана отново.';

  @override
  String get editStoryDetails => 'Редактиране на подробностите за историята';

  @override
  String get isStoryPaidQuestion => 'Тази история ще бъде ли платена?';

  @override
  String get publishing => 'Публикуване...';

  @override
  String get storyPublishedSuccess => 'Историята е публикувана!';

  @override
  String get chapterUpdated => 'Главата е актуализирана!';

  @override
  String get chapterAdded => 'Добавена глава';

  @override
  String get wordCountBonus => '🌟 1000+ думи! Спечелени точки.';

  @override
  String get chapterDeleted => 'Главата е изтрита.';

  @override
  String get deleteStoryQuestion => 'ИЗТРИВАНЕ НА ИСТОРИЯТА?';

  @override
  String get deleteStoryWarning =>
      'Това действие не може да бъде отменено.\n\n- Историята ще бъде изтрита от базата данни.\n- Всички глави ще бъдат изтрити.\n- Ще бъде премахнат от читателските библиотеки.\n\nсигурен ли си';

  @override
  String get yesDelete => 'Да, Изтриване';

  @override
  String get generalStats => 'ОБЩА СТАТИСТИКА';

  @override
  String get totalWords => 'ОБЩО ДУМИ';

  @override
  String get totalComments => 'ОБЩО КОМЕНТАРИ';

  @override
  String get totalLikes => 'ОБЩО ХАРЕСВАНИЯ';

  @override
  String get readDuration => 'ПРОЧЕТЕТЕ ПРОДЪЛЖИТЕЛНОСТ';

  @override
  String get chapterInteractionAnalysis => 'ГЛАВА АНАЛИЗ НА ВЗАИМОДЕЙСТВИЕТО';

  @override
  String get mostRatedChapter => 'НАЙ-ОЦЕНЯВАНА ГЛАВА';

  @override
  String get mostCommentedChapter => 'НАЙ-КОМЕНТИРАНА ГЛАВА';

  @override
  String get scopeAnalysis => 'АНАЛИЗ НА ОБХВАТА';

  @override
  String get longestChapter => 'НАЙ-ДЪЛГАТА ГЛАВА';

  @override
  String get shortestChapter => 'НАЙ-КРАТКАТА ГЛАВА';

  @override
  String get noData => 'Няма данни';

  @override
  String get noChaptersAdded => 'ВСЕ ОЩЕ НЯМА ДОБАВЕНИ ГЛАВИ.';

  @override
  String get scheduled => 'ПЛАНИРАНО';

  @override
  String get publishToAddChapters =>
      'ПЪРВО ПУБЛИКУВАЙТЕ ИСТОРИЯТА, ЗА ДА ДОБАВИТЕ ГЛАВИ.';

  @override
  String get writeNewChapter => 'НАПИШЕТЕ НОВА ГЛАВА';

  @override
  String get untitledChapter => 'Неозаглавена глава';

  @override
  String get editorLoadError => 'Грешка при зареждане на редактора';

  @override
  String get chapterUpper => 'ГЛАВА';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Продължете историята';

  @override
  String get aiContinueDesc => 'Анализира предишни глави и продължава.';

  @override
  String get createDraftScene => 'Създаване на чернова / сцена';

  @override
  String get aiDraftDesc => 'Дайте тема и герои, генерирайте сцена.';

  @override
  String get fixGrammar => 'Коригирайте граматиката и потока';

  @override
  String get aiFixDesc => 'Редактира текущия текст.';

  @override
  String get sceneCreator => 'Създател на сцена';

  @override
  String get sceneTopic => 'Сцена Тема / Събитие';

  @override
  String get sceneTopicHint => 'Пример: Ахмед намира стар сандък...';

  @override
  String get sceneCharacters => 'Герои в сцена';

  @override
  String get sceneCharactersHint => 'Пример: Ахмед, Айше...';

  @override
  String get aiReadingHistory =>
      'Четене на предишни глави и продължаване... 📖';

  @override
  String get storyContinued => 'Историята продължава! ✨';

  @override
  String get turkish => 'турски';

  @override
  String get english => 'английски';

  @override
  String get russian => 'руски';

  @override
  String get german => 'немски';

  @override
  String get french => 'френски';

  @override
  String get spanish => 'испански';

  @override
  String get italian => 'италиански';

  @override
  String get aiThinking => 'AI мисли... 🤖';

  @override
  String get added => 'Добавено';

  @override
  String get aiResults => 'Резултати от AI';

  @override
  String get publishingOptions => 'Опции за публикуване';

  @override
  String get publishNow => 'Публикувай сега';

  @override
  String get publishNowDesc => 'Главата става видима веднага.';

  @override
  String get schedulePublish => 'Публикуване на график';

  @override
  String get schedulePublishDesc => 'Превъртете, за да изберете дата и час.';

  @override
  String get selectDate => 'Изберете Дата';

  @override
  String get deleteChapter => 'Изтриване на глава';

  @override
  String get deleteChapterConfirm =>
      'Сигурни ли сте, че искате да изтриете тази глава?';

  @override
  String get draftSaved => 'Черновата е запазена.';

  @override
  String get editChapter => 'Редактиране на глава';

  @override
  String get newChapter => 'Нова глава';

  @override
  String get chapterTitleLabel => 'Заглавие на глава';

  @override
  String wordCount(int count) {
    return '$count Думи';
  }

  @override
  String get attention => 'ВНИМАНИЕ!';

  @override
  String get seederWarning =>
      'Това ще добави 50 потребители и стотици истории към базата данни. Продължаване?';

  @override
  String get seederSuccess => 'Тестовите данни са създадени успешно!';

  @override
  String get fixingData => 'Данните се коригират... Моля, изчакайте.';

  @override
  String get dataFixed =>
      'Данните са коригирани успешно! Можете да търсите сега.';

  @override
  String get logoUpdated => 'ЛОГОТО АКТУАЛИЗИРАНО!';

  @override
  String get logoReset => 'ВЪЗСТАНОВЯВАНЕ КЪМ ЛОГОТО ПО ПОДРАЗБИРАНЕ.';

  @override
  String get paymentSuccess => 'ПЛАЩАНЕТО Е УСПЕШНО.';

  @override
  String get requestRejected => 'ЗАЯВКАТА Е ОТХВЪРЛЕНА';

  @override
  String get userVerified => 'ПОТРЕБИТЕЛ ПРОВЕРЕН! ДАДЕНА СИНЯ ОТМЕТКА.';

  @override
  String get featuredLimitError =>
      'МОЖЕТЕ ДА ДОБАВИТЕ САМО 5 КНИГИ ЗА ВИТРИНА.';

  @override
  String get addedToFeatured => 'КНИГАТА Е ДОБАВЕНА КЪМ ВИТРИНАТА!';

  @override
  String get removedFromFeatured => 'КНИГАТА СВАЛЕНА ОТ ВИТРИНАТА!';

  @override
  String get addNewPackage => 'ДОБАВЯНЕ НА НОВ ПАКЕТ';

  @override
  String get editPackage => 'РЕДАКТИРАНЕ НА ПАКЕТ';

  @override
  String get coinAmountHint => 'СУМА НА МОНЕТИ (ПР.: 100)';

  @override
  String get priceHint => 'ЦЕНА (TL) (ПР.: 39,99)';

  @override
  String get deleteConfirmation => 'Потвърждение за изтриване';

  @override
  String get packageDeleteWarning =>
      'ТОЗИ ПАКЕТ ЩЕ БЪДЕ ПРЕМАХНАТ ОТ МАГАЗИНА.';

  @override
  String get adminPanel => 'АДМИНИСТРАТИВЕН ПАНЕЛ';

  @override
  String get dashboard => 'ТАБЛО';

  @override
  String get sales => 'ПРОДАЖБИ';

  @override
  String get payments => 'ПЛАЩАНИЯ';

  @override
  String get approvals => 'ОДОБРЕНИЯ';

  @override
  String get store => 'МАГАЗИН';

  @override
  String get showcase => 'ВИТРИНА';

  @override
  String get settings => 'НАСТРОЙКИ';

  @override
  String get generalStatus => 'ОБЩ СТАТУТ';

  @override
  String get totalRevenue => 'ОБЩ ПРИХОД';

  @override
  String get totalExpense => 'ОБЩ РАЗХОД';

  @override
  String get netProfit => 'НЕТНА ПЕЧАЛБА';

  @override
  String get totalSales => 'ОБЩИ ПРОДАЖБИ';

  @override
  String get paidRequests => 'ПЛАТЕНИ ЗАЯВКИ';

  @override
  String get databaseTools => 'ИНСТРУМЕНТИ ЗА БАЗА ДАННИ';

  @override
  String get createTestData => 'СЪЗДАВАНЕ НА ДАННИ ЗА ТЕСТ (50 ПОТРЕБИТЕЛЯ)';

  @override
  String get fixData =>
      'КОРЕКЦИЯ НА СЪЩЕСТВУВАЩИ ДАННИ (Добавяне на ключови думи)';

  @override
  String get searchNameOrEmail => 'ТЪРСЕТЕ ИМЕ ИЛИ ИМЕЙЛ';

  @override
  String get noRecordFound => 'НЯМА НАМЕРЕН ЗАПИС.';

  @override
  String get noRequests => 'БЕЗ ОБЖАЛВАНЕ.';

  @override
  String get noPendingRequests => 'НЯМА ВИДАЩИ ОБЖАЛВАНИЯ.';

  @override
  String get noEmail => 'БЕЗ ИМЕЙЛ';

  @override
  String get noPackagesAdd => 'БЕЗ ПАКЕТИ. ДОБАВЯНЕ (+)';

  @override
  String get codexCoin => 'МОНЕТА CODEX';

  @override
  String get searchBookTitle => 'ТЪРСЕНЕ НА ЗАГЛАВИЕ НА КНИГА...';

  @override
  String get bookNotFound => 'КНИГАТА НЕ Е НАМЕРЕНА.';

  @override
  String showcaseNumber(int number) {
    return 'Номер на витрина: $number';
  }

  @override
  String get addToShowcase => 'ДОБАВЯНЕ КЪМ ВИТРИНА';

  @override
  String get full5of5 => 'ПЪЛЕН (5/5)';

  @override
  String get appearanceLogo => 'ВЪНШЕН ВИД И ЛОГО';

  @override
  String get currentLogo => 'ТЕКУЩО ЛОГО';

  @override
  String get uploadLogo => 'КАЧВАНЕ НА ЛОГО';

  @override
  String get resetToDefault => 'ВЪЗСТАНОВЯВАНЕ КЪМ ПО ПОДРАЗБИРАНЕ';

  @override
  String logoSize(int size) {
    return 'РАЗМЕР НА ЛОГОТО: ${size}px';
  }

  @override
  String get themeColors => 'ТЕМАТИЧНИ ЦВЕТОВЕ';

  @override
  String get primaryColor => 'Основен цвят';

  @override
  String get backgroundColor => 'ЦВЯТ НА ФОНА';

  @override
  String get pickColor => 'Изберете цвят';

  @override
  String get editorsChoice => 'ИЗБОР НА РЕДАКТОРА';

  @override
  String get readNow => 'ПРОЧЕТЕТЕ СЕГА';

  @override
  String get storiesOfTheDay => 'ИСТОРИИ НА ДЕНЯ 📅';

  @override
  String get completedStoriesSection => 'ЗАВЪРШЕНИ ИСТОРИИ ✅';

  @override
  String get codexPicks => 'CODEX ИЗБОР ✨';

  @override
  String get immersiveStories => 'ПОТАПЯЩИ ИСТОРИИ 😲';

  @override
  String get codexOriginals => 'ОРИГИНАЛИТЕ НА CODEX';

  @override
  String get popularTrend => 'ПОПУЛЯРНИ И ТЕНДЕНЦИИ';

  @override
  String get browseCategories => 'РАЗГЛЕДАЙТЕ КАТЕГОРИИ';

  @override
  String get homeTab => 'Начало';

  @override
  String get exploreTab => 'ИЗСЛЕДВАЙТЕ';

  @override
  String get writeTab => 'Пишете';

  @override
  String get libraryTab => 'БИБЛИОТЕКА';

  @override
  String get profileTab => 'ПРОФИЛ';

  @override
  String get codexAiEnabled => 'CODEX AI АКТИВИРАН';

  @override
  String get aiRequirementTitle => '💡 Системни изисквания';

  @override
  String get aiRequirementBody =>
      'Codex AI е високоефективна интелигентност, която позволява взаимодействие в реално време с героите от историята. За най-добро изживяване препоръчваме следните спецификации:';

  @override
  String get aiWarningRisk =>
      '⚠️ Предупреждение: Устройствата под изискванията може да получат забавяне или неочаквани сривове.';

  @override
  String get aiMinRam => '• Минимум 4GB RAM (6GB+ препоръчително)';

  @override
  String get aiGpuRequired => '• GPU с поддръжка на OpenCL';

  @override
  String get startAiChat => 'Стартирайте AI Chat';

  @override
  String get writersOfWeek => 'ПИСАТЕЛИ НА СЕДМИЦАТА';

  @override
  String get mostActive => 'НАЙ-АКТИВЕН';

  @override
  String get continueReading => 'ПРОДЪЛЖЕТЕ ДА ЧЕТЕТЕ';

  @override
  String get whereYouLeftOff => 'Където спряхте';

  @override
  String get noStories => 'Все още няма истории.';

  @override
  String get writersFlow => 'Писателски поток';

  @override
  String get storyDownloading => 'Историята се изтегля...';

  @override
  String get downloadComplete => 'Изтеглянето е завършено!';

  @override
  String get deleteConfirmationTitle => 'Изтриване?';

  @override
  String get deleteConfirmationBody =>
      'Тази история ще бъде изтрита от вашето устройство.';

  @override
  String get downloadsDeleted => 'Изтеглянията са изтрити.';

  @override
  String get addedToLibrary => 'Добавено към библиотеката!';

  @override
  String get removedFromLibrary => 'Премахнато от библиотеката.';

  @override
  String get offlineWarning => 'Няма интернет и историята не е изтеглена.';

  @override
  String get offlineSelectChapter => 'Офлайн режим: Моля, изберете глава.';

  @override
  String get noChapters => 'Все още няма глави.';

  @override
  String get chapter => 'Глава';

  @override
  String get chapters => 'глави';

  @override
  String get chapterNotDownloaded => 'Тази глава не е изтеглена!';

  @override
  String get lockedChapter => 'Заключена глава';

  @override
  String get lockedContentWarning =>
      'Това е оригинално съдържание на Codex. Трябва да отключите, за да прочетете.';

  @override
  String get unlock => 'Отключи';

  @override
  String get unlockCost => 'Цена: 5 монети';

  @override
  String get chapterUnlockedEnjoy => 'Главата е отключена! Насладете се.';

  @override
  String get insufficientCoins => 'Недостатъчно монети';

  @override
  String get insufficientCoinsBody =>
      'Нямате достатъчно баланс. Отивам до магазина?';

  @override
  String get goToStore => 'Отидете на Магазин';

  @override
  String get tipSent => 'Съветът е изпратен!';

  @override
  String get supportAuthor => 'Автор на поддръжката';

  @override
  String get supportAuthorBody =>
      'Ако сте харесали тази история, можете да изпратите монети, за да подкрепите автора.';

  @override
  String get likes => 'Харесвания';

  @override
  String get comments => 'Коментари';

  @override
  String get views => 'изгледи';

  @override
  String get readingTime => 'мин. прочетено';

  @override
  String get offlineMode => 'Офлайн режим';

  @override
  String get storyDownloadedOfflineMsg =>
      'Тази история е изтеглена. Можете да започнете да четете.';

  @override
  String get deleteOfflineData => 'Изтриване на история (офлайн данни)';

  @override
  String get noInternetOrStoryNotFound =>
      'Няма интернет или не е намерена история.';

  @override
  String get author => 'Автор';

  @override
  String get noSummary => 'Няма резюме.';

  @override
  String get summary => 'Резюме';

  @override
  String get characters => 'герои';

  @override
  String get adultWarning => 'ВЪЗРАСТЕН (18+)';

  @override
  String get general => 'генерал';

  @override
  String get copyrightUnknown => 'Авторско право Неизвестно';

  @override
  String get startReading => 'Започнете да четете';

  @override
  String get youMayAlsoLike => 'Може също да харесате';

  @override
  String get cost5Coins => 'Цена: 5 монети';

  @override
  String get chapterUnlockedMsg => 'Главата е отключена! Насладете се.';

  @override
  String get tipSentMsg => 'Съветът е изпратен!';

  @override
  String get downloadCompleteMsg => 'Изтеглянето е завършено!';

  @override
  String get insufficientBalance => 'НЕДОСТАТЪЧЕН БАЛАНС';

  @override
  String get tipSentSuccess => 'СЪВЕТ ИЗПРАТЕН! 🎉';

  @override
  String get chapterLockedTitle => 'Главата е заключена';

  @override
  String get chapterLockedDesc =>
      'Трябва да отключите тази оригинална глава на Codex, за да я прочетете.';

  @override
  String get unlockWith5Coins => 'Отключете с 5 монети';

  @override
  String get addInlineComment => 'Добавяне на вграден коментар';

  @override
  String get commentedText => 'Коментиран текст:';

  @override
  String get yourComment => 'Вашият коментар:';

  @override
  String get writeYourOpinion => 'Напишете вашето мнение...';

  @override
  String get saveComment => 'Запазване на коментара';

  @override
  String get inlineCommentSaved => 'Вграденият коментар е запазен!';

  @override
  String get chapterComments => 'Коментари към глава';

  @override
  String get inlineComments => 'Вградени коментари';

  @override
  String get beFirstToComment => 'Коментирайте първи!';

  @override
  String get noInlineComments =>
      'Все още няма вградени коментари. Изберете текст, за да добавите такъв!';

  @override
  String get writeChapterComment => 'Напишете своя коментар...';

  @override
  String get commentSent => 'Коментарът е изпратен!';

  @override
  String get appearanceSettings => 'Настройки на външния вид';

  @override
  String get theme => 'Тема';

  @override
  String get dayTheme => 'ден';

  @override
  String get sepiaTheme => 'Сепия';

  @override
  String get nightTheme => 'нощ';

  @override
  String get fontSize => 'Размер на шрифта';

  @override
  String get fontType => 'Тип на шрифта';

  @override
  String get defaultFont => 'По подразбиране';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Монопространство';

  @override
  String get supportWriterTitle => 'ПИСАТЕЛ ЗА ПОДКРЕПА 🎁';

  @override
  String get supportWriterDesc =>
      'Изпратете монети, за да благодарите на автора.';

  @override
  String get editProfile => 'РЕДАКТИРАНЕ НА ПРОФИЛА';

  @override
  String get setProfilePic => 'Задаване на профилна снимка';

  @override
  String get setCoverPic => 'Задайте снимка на корицата';

  @override
  String get usernameError =>
      'Потребителското име трябва да съдържа поне 4 знака и без интервали.';

  @override
  String get basicInfo => 'ОСНОВНА ИНФОРМАЦИЯ';

  @override
  String get displayName => 'ПОКАЗВАНО ИМЕ';

  @override
  String get usernameLabel => 'ПОТРЕБИТЕЛСКО ИМЕ';

  @override
  String get bioLabel => 'БИО';

  @override
  String get details => 'ПОДРОБНОСТИ';

  @override
  String get location => 'МЕСТОПОЛОЖЕНИЕ';

  @override
  String get birthDateLabel => 'ДАТА НА РАЖДАНЕ (ДД-ММ-ГГГГ)';

  @override
  String get writingStyle => 'Стил на писане';

  @override
  String get website => 'УЕБСАЙТ';

  @override
  String get favGenre => 'Любим жанр';

  @override
  String get updateFullStory => 'Актуализиране на пълната история';

  @override
  String get updated => 'Актуализиран!';

  @override
  String get writerWallet => 'Writer Wallet 💰';

  @override
  String get pleaseLogin => 'моля влезте';

  @override
  String get walletNotFound => 'Данните за портфейла не са намерени.';

  @override
  String get activateWallet => 'Активирайте Wallet';

  @override
  String get totalEarnings => 'Обща печалба';

  @override
  String get earned => 'Спечелени';

  @override
  String get commission => 'комисия';

  @override
  String get net => 'нето';

  @override
  String get withdrawMoney => 'Теглене на пари';

  @override
  String get lastTransactions => 'Последни транзакции';

  @override
  String get noTransactions => 'Все още няма транзакции.';

  @override
  String get boughtChapter => 'купи глава';

  @override
  String get withdrawalRequest => 'Заявка за теглене';

  @override
  String withdrawableAmount(double amount) {
    return 'Възможност за теглене: $amount ₺';
  }

  @override
  String get fullName => 'Пълно име';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Сума (TL)';

  @override
  String get submitRequest => 'Изпратете заявка';

  @override
  String get requestReceived => 'Заявката за теглене е получена!';

  @override
  String get newFollower => 'Нов последовател 🎉';

  @override
  String get startedFollowingYou => 'започна да те следва!';

  @override
  String get unfollow => 'ПРЕЗ СЛЕДВАНЕ';

  @override
  String get follow => 'Следвайте';

  @override
  String get weeklyRank => 'СЕДМИЧЕН РАНГ';

  @override
  String youAreRanked(int rank) {
    return 'ВИЕ СТЕ КЛАСИРАНИ #$rank';
  }

  @override
  String get readingStats => 'СТАТИСТИКА ЗА ЧЕТЕНЕ';

  @override
  String get words => 'ДУМИ';

  @override
  String get books => 'КНИГИ';

  @override
  String get points => 'ТОЧКИ';

  @override
  String get streak => 'СЕРИЦА';

  @override
  String get badgeCollection => 'КОЛЕКЦИЯ НА ЗНАЧКИ';

  @override
  String get favGenres => 'ЛЮБИМИ ЖАНРОВЕ';

  @override
  String get viewTable => 'ВИЖТЕ ТАБЛИЦАТА';

  @override
  String get stories => 'ИСТОРИИ';

  @override
  String get boards => 'ДЪСКИ';

  @override
  String get achievements => 'ПОСТИЖЕНИЯ';

  @override
  String get about => 'ЗА';

  @override
  String get addNewPhoto => 'ДОБАВИ НОВА СНИМКА';

  @override
  String get uploading => 'Качване...';

  @override
  String get boardEmpty => 'ТАБЛА ПРАЗНА';

  @override
  String get sharePhoto => 'СПОДЕЛЕТЕ СНИМКА';

  @override
  String get writeDescription => 'Напиши описание...';

  @override
  String get fastUploadStarted => 'Започна бързото качване...';

  @override
  String get success => 'УСПЕХ!';

  @override
  String get deletePhotoWarning =>
      'Тази снимка ще бъде изтрита за постоянно от таблото ви.';

  @override
  String get photoDeleted => 'Снимката е изтрита.';

  @override
  String get wordHunter => 'ЛОВЦ НА ДУМИ';

  @override
  String get chapterBeast => 'ГЛАВА ЗВЯР';

  @override
  String get masterWriter => 'МАЙСТОР ПИСАТЕЛ';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'КОМЕНТАТОР';

  @override
  String get critic => 'КРИТИК';

  @override
  String get phenomenon => 'ФЕНОМЕН';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'УЛОВАТЕЛ НА ИВИЦИ';

  @override
  String get librarian => 'БИБЛИОТЕКАР';

  @override
  String noStoriesInCat(String category) {
    return 'Няма истории в „$category“.';
  }

  @override
  String get messages => 'Съобщения';

  @override
  String get noMessagesYet => 'Все още няма съобщения.';

  @override
  String get searchUser => 'Търсене на потребител...';

  @override
  String get userNotFound => 'Потребителят не е намерен';

  @override
  String get noChatHistory => 'Няма история. кажи здравей! 👋';

  @override
  String get photoMessage => '📷 Снимка';

  @override
  String get writeMessage => 'Напиши съобщение...';

  @override
  String get rooms => 'Стаи';

  @override
  String get pinnedMessages => 'Фиксирани съобщения';

  @override
  String slowModeHint(int count) {
    return 'Активен бавен режим (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Съобщение в $roomName...';
  }

  @override
  String get searchMessagesHint => 'Търсене в съобщения...';

  @override
  String get channelType => 'Тип канал';

  @override
  String get generalChannel => 'Общи (Всеки може да публикува)';

  @override
  String get announcementChannel => 'Канал за съобщения';

  @override
  String get onlyAdminsCanPost => 'Само администратори могат да публикуват.';

  @override
  String get channelName => 'Име на канала';

  @override
  String get readingBuddy => 'Четещ приятел';

  @override
  String get matchModeClosed => 'Режимът на съвпадение е затворен';

  @override
  String get matchModeDesc =>
      'Активирайте системата за съвпадение, за да се срещате с хора, които четат същите книги като вас.\n\nВашите снимки и интереси ще действат като ваша карта.';

  @override
  String get startMatching => 'Започнете да съпоставяте';

  @override
  String get whoAreYouLookingFor => 'кого търсиш';

  @override
  String get everyone => 'всички';

  @override
  String get matchFound => '🔥 НАМЕРЕНО СЪОТВЕТСТВИЕ!';

  @override
  String matchedWith(String name) {
    return 'Съпоставихте с $name!';
  }

  @override
  String get startChattingDesc => 'Можете да започнете чат в екрана Съобщения.';

  @override
  String get keepSwiping => 'Продължете да плъзгате';

  @override
  String get writeMessageBtn => 'Напишете съобщение';

  @override
  String get noOneLeft => 'Засега няма останали съвпадения.';

  @override
  String noOneInCat(String category) {
    return 'Никой не е намерен в $category.';
  }

  @override
  String get resetHistoryRetry => 'Нулирайте хронологията и опитайте отново';

  @override
  String get sameBookReason => 'Четене на същата книга 📖';

  @override
  String get commonInterestsReason => 'Общи интереси 🎭';

  @override
  String get discoverNewReason => 'Открийте някой нов 👋';

  @override
  String get myLibrary => 'МОЯТА БИБЛИОТЕКА';

  @override
  String get downloads => 'ИЗТЕГЛЯНИ';

  @override
  String get libraryEmpty =>
      'Библиотеката е празна.\nДобавете истории от Explore!';

  @override
  String get downloadsEmpty =>
      'Няма изтегляния.\nМожете да изтеглите от подробности за историята.';

  @override
  String get deletingAllNotifications => 'Изтриват се всички известия...';

  @override
  String get noNotificationsToDelete => 'Няма известия за изтриване.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count известията са изтрити.';
  }

  @override
  String deleteError(String error) {
    return 'Грешка при изтриване: $error';
  }

  @override
  String get notifications => 'Известия';

  @override
  String get deleteAllConfirm => 'Изтриване на всички';

  @override
  String get deleteAllWarning =>
      'Всички известия ще бъдат изтрити. сигурен ли си';

  @override
  String get profileInfoMissing =>
      'Липсва информация за профила. Грешка при регистрация на известие.';

  @override
  String get noNotifications => 'Все още няма известия.';

  @override
  String get newChapterPrefix => 'Нова глава:';

  @override
  String get newInlineCommentTitle => 'Нов вграден коментар 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name коментира вашия избор.';
  }

  @override
  String get deleteAccountWarning =>
      'Ако влезете в рамките на 30 дни, можете да възстановите акаунта си.\nСлед 30 дни всички данни ще бъдат ИЗТРИТИ ЗА ПЕРЕНАЛИ.';

  @override
  String get continueBtn => 'ПРОДЪЛЖИ';

  @override
  String get securityCheck => 'ПРОВЕРКА ЗА СИГУРНОСТ';

  @override
  String get enterPasswordConfirm => 'Моля, въведете парола за потвърждение.';

  @override
  String get verificationRequest => 'ЗАЯВКА ЗА ПРОВЕРКА';

  @override
  String get verificationRequestDesc =>
      'Потвърждавате ли, че вашият акаунт е оригинален и забележителен?\n\nЩе бъде създадена заявка в административния панел.';

  @override
  String get submitApplication => 'ПОДАДЕТЕ ЗАЯВКА';

  @override
  String get applicationSent => 'Приложението е изпратено успешно!';

  @override
  String get verifiedAccount => 'ПРОВЕРЕН АКАУНТ';

  @override
  String get applicationUnderReview => 'ЗАЯВКАТА СЕ РАЗГЛЕЖДА';

  @override
  String get requestVerification => 'ЗАЯВКА ЗА ПРОВЕРКА';

  @override
  String get account => 'СМЕТКА';

  @override
  String get logout => 'ИЗХОД';

  @override
  String get codexStore => 'Магазин Codex 💎';

  @override
  String get webPaymentNotSupported => 'Уеб плащането не се поддържа';

  @override
  String get useMobileForCoins =>
      'Моля, използвайте нашето мобилно приложение, за да купувате монети или да гледате реклами.';

  @override
  String get paymentFailed => 'Неуспешно плащане.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Успех! $amount Заредени монети.';
  }

  @override
  String get freeCoin => 'Безплатна монета';

  @override
  String get watchAdEarnCoin => 'Гледайте реклама, спечелете 1 монета!';

  @override
  String get watch => 'ГЛЕДАЙТЕ';

  @override
  String get googlePlayPackages => 'Пакети на Google Play';

  @override
  String get appStorePackages => 'Пакети на App Store';

  @override
  String get productNotFound => 'Продуктът не е намерен.';

  @override
  String get storeConnectionFailed => 'Неуспешна връзка с магазина.';

  @override
  String get leaderboard => 'Класация 🏆';

  @override
  String get metricWord => 'Слово';

  @override
  String get metricRating => 'Рейтинг';

  @override
  String get metricFollower => 'Последовател';

  @override
  String shareImageText(String url) {
    return 'Вижте това в приложението Codex: $url';
  }

  @override
  String get ended => 'ПРИКЛЮЧИЛО';

  @override
  String get continueReadingBtn => 'Продължете да четете';

  @override
  String get newMatchGreeting => 'Съвпадение е! Кажете здравей 👋';

  @override
  String get ongoing => 'Продължава';

  @override
  String get newStory => 'Нова история';

  @override
  String get categorySelectLabel => 'Избор на категория';

  @override
  String get youngAdult => 'Млад възрастен';

  @override
  String get newAdult => 'Нов възрастен';

  @override
  String get adult => 'Възрастен';

  @override
  String get createStoryTitle => 'Създаване на история';

  @override
  String get createButton => 'Създавайте';

  @override
  String get coverSelect => 'Изберете Cover';

  @override
  String get pickCategory => 'Изберете категория';

  @override
  String get addCharacterLabel => 'Добавяне на символ';

  @override
  String get targetAudienceLabel => 'Целева аудитория';

  @override
  String get descriptionIntroLabel => 'Въведение / Описание';

  @override
  String get aiIntroButton => 'Напишете интро с AI';

  @override
  String get introHint => 'Представете накратко своята история...';

  @override
  String get addTagLabel => 'Добавяне на етикет';

  @override
  String get copyrightsLabel => 'Авторски права';

  @override
  String get copyrightTypeLabel => 'Тип авторско право';

  @override
  String get copyrightAcceptLabel => 'Приемам авторските права и правилата.';

  @override
  String get searchHint => 'Търсете книга, тема или етикет...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Търсене в $categoryName...';
  }

  @override
  String get works => 'Работи';

  @override
  String get woman => 'жена';

  @override
  String get man => 'човек';

  @override
  String get startChatting => 'Започнете да чатите';

  @override
  String get matchScreenTitle => 'Екран за съответствие';

  @override
  String get filter => 'Филтър';

  @override
  String get noMatchesLeft => 'Няма останали съвпадения';

  @override
  String noMatchesFilter(String gender) {
    return 'Няма съвпадения в $gender';
  }

  @override
  String get resetHistory => 'Нулиране на хронологията';

  @override
  String get notSpecified => 'Не е посочено';

  @override
  String get catAction => 'Действие';

  @override
  String get catSciFi => 'Научна фантастика';

  @override
  String get catDystopia => 'антиутопичен';

  @override
  String get catFantasy => 'Фантазия';

  @override
  String get catTeen => 'Тийнейджърска фантастика';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Трилър';

  @override
  String get catMystery => 'мистерия';

  @override
  String get catHorror => 'Ужас';

  @override
  String get catWerewolf => 'Върколак';

  @override
  String get catNonFiction => 'Нехудожествена литература';

  @override
  String get catHumor => 'хумор';

  @override
  String get catParanormal => 'паранормално';

  @override
  String get catRomance => 'Романтика';

  @override
  String get catSpiritual => 'Духовен';

  @override
  String get catPoetry => 'Поезия';

  @override
  String get catHistorical => 'Историческа художествена литература';

  @override
  String get catVampire => 'Вампир';

  @override
  String get catLiterary => 'Литературна фантастика';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'драма';

  @override
  String get catFuturistic => 'Футуристичен';

  @override
  String get catClassics => 'Класика';

  @override
  String get catBiography => 'Биография';

  @override
  String get catPhilosophy => 'Философия';

  @override
  String get catNovella => 'новела';

  @override
  String get cantStopReading => 'Не мога да спра да чета';

  @override
  String get home => 'Начало';

  @override
  String get explore => 'Разгледайте';

  @override
  String get write => 'Пишете';

  @override
  String get library => 'Библиотека';

  @override
  String get profile => 'Профил';

  @override
  String get writersOfTheWeek => 'Писатели на седмицата';

  @override
  String get downloaded => 'Изтеглено';

  @override
  String get emptyLibrary =>
      'Библиотеката е празна. Добавете нови истории от Explore.';

  @override
  String get emptyDownloads => 'Все още няма изтеглени истории.';

  @override
  String get sendTip => 'Изпратете съвет';

  @override
  String get profileTitle => 'Профил';

  @override
  String get followers => 'последователи';

  @override
  String get following => 'Следване';

  @override
  String get readingLists => 'КОЛЕКЦИИ';

  @override
  String get aboutMe => 'За мен';

  @override
  String get joined => 'Присъедини се';

  @override
  String get logOut => 'ИЗХОД';

  @override
  String get deleteAccount => 'Изтриване на акаунт';

  @override
  String get noWorksYet => 'Все още няма споделени творби.';

  @override
  String get noReadingLists => 'Все още няма създадени списъци за четене.';

  @override
  String get editProfileTitle => 'Редактиране на профил';

  @override
  String get changeProfilePhoto => 'Промяна на профилна снимка';

  @override
  String get changeCoverPhoto => 'Промяна на снимката на корицата';

  @override
  String get enterUsername => 'Въведете потребителско име';

  @override
  String get bioHint => 'Опишете се накратко...';

  @override
  String get websiteHint => 'Връзка към уебсайт или социална медия';

  @override
  String get locationHint => 'Град, държава';

  @override
  String get saveChanges => 'Запазване на промените';

  @override
  String get profileUpdated => 'Профилът е актуализиран успешно!';

  @override
  String get uploadingImage => 'Изображението се качва...';

  @override
  String get imageUploadError => 'Грешка при качване на изображение.';

  @override
  String get enterValidUrl => 'Моля, въведете валиден URL.';

  @override
  String get createdBoards => 'Създадени табла';

  @override
  String get earnedBadges => 'Спечелени значки';

  @override
  String get totalPoints => 'Общо точки';

  @override
  String get userBio => 'Биография на потребителя';

  @override
  String get noBadgesYet => 'Все още няма спечелени значки.';

  @override
  String get supportButton => 'поддръжка';

  @override
  String get sendGift => 'Изпратете подарък';

  @override
  String get gift => 'Подарък';

  @override
  String get supportConfirmTitle => 'Писател на поддръжката';

  @override
  String get supportConfirmMsg =>
      'Искате ли да изпратите монети в подкрепа на тази история?';

  @override
  String get giftSentThanks => 'Благодаря за подкрепата! 🎁';

  @override
  String get onlineStatus => 'Онлайн';

  @override
  String get offlineStatus => 'Офлайн';

  @override
  String get typingStatus => 'Пиша...';

  @override
  String lastSeen(String time) {
    return 'Последно виждан: $time';
  }

  @override
  String get typeSomething => 'Напиши нещо...';

  @override
  String get deleteChatTitle => 'Изтриване на чат';

  @override
  String get deleteChatConfirm =>
      'Този чат ще бъде изтрит за постоянно. сигурен ли си';

  @override
  String get blockUserTitle => 'Блокиране на потребител';

  @override
  String get blockUserConfirm =>
      'Сигурни ли сте, че искате да блокирате този потребител?';

  @override
  String get muteNotifications => 'Заглушаване на известията';

  @override
  String get unmuteNotifications => 'Включване на известията';

  @override
  String get yesterday => 'Вчера';

  @override
  String get audioMessage => 'Аудио съобщение';

  @override
  String get videoMessage => 'видео';

  @override
  String get fileMessage => 'Файл';

  @override
  String get markAllRead => 'Маркирайте всички като прочетени';

  @override
  String get clearAll => 'Изчистване на всички';

  @override
  String get notificationSettings => 'Настройки за уведомяване';

  @override
  String newFollowerNotif(String name) {
    return '$name започна да те следва.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name хареса историята ви: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name коментира вашата история.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Нова глава';
  }

  @override
  String get systemMessage => 'Системно съобщение';

  @override
  String get earlier => 'По-рано';

  @override
  String get newNotif => 'Нов';

  @override
  String get monthlyRank => 'Месечен ранг';

  @override
  String get allTimeRank => 'Всички времена';

  @override
  String get topWriters => 'Топ писатели';

  @override
  String get topReaders => 'Топ читатели';

  @override
  String get rankColumn => 'Ранг';

  @override
  String get scoreColumn => 'резултат';

  @override
  String get userColumn => 'Потребител';

  @override
  String get retention => 'Задържане';

  @override
  String get audience => 'Публика';

  @override
  String get avgReadingTime => 'ср. Време за четене';

  @override
  String get readerRetention => 'Задържане на читателя';

  @override
  String get ageGroups => 'Възрастови групи';

  @override
  String get dailyReadsTitle => 'Ежедневни четения (последните 14 дни)';

  @override
  String get noDailyData => 'Все още няма дневни данни.';

  @override
  String get dailyDataDesc =>
      'Тук ще видите графика, базирана на дата, когато четенето започне.';

  @override
  String get noReadingData => 'Все още няма данни за четене.';

  @override
  String get readingDataDesc =>
      'Графиката ще се появи, докато читателите четат глави.';

  @override
  String get realReadingStats => 'Реални статистики за четене по глави';

  @override
  String get noAudienceData => 'Няма достатъчно данни за аудиторията.';

  @override
  String get audienceDataDesc =>
      'Данните ще се появят, когато аудиторията расте.';

  @override
  String get writerSubscription => 'Абонамент за писател';

  @override
  String get subscribe => 'АБОНИРАЙТЕ СЕ';

  @override
  String get subscribed => 'Абониран';

  @override
  String subscriptionInfo(int amount) {
    return 'Абонамент: $amount монети / месец';
  }

  @override
  String get subscribeConfirm => 'Искате ли да се абонирате?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Подкрепете автора $name, като се абонирате всеки месец.\n\nЦена: $name монети';
  }

  @override
  String get insufficientCoinsSub => 'Недостатъчен баланс. Отивам до магазина?';

  @override
  String get subscriptionSuccess => 'Абонирахте се успешно!';

  @override
  String get subscriptionRevenue =>
      'Възползвайки се от предимството на приходите';

  @override
  String get shareQuote => 'Споделете цитат';

  @override
  String get shareAsImage => 'Споделяне като изображение';

  @override
  String get shareOnInstagram => 'Споделете';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Цитат от $storyTitle...';
  }

  @override
  String get codexOriginal => 'КОДЕКС ОРИГИНАЛ';

  @override
  String get subscriptionApply => 'Заявление за автор на абонат';

  @override
  String get subscriptionActive => 'Абонаментът е активен';

  @override
  String get subscriptionPending => 'Чакащо заявление за абонамент';

  @override
  String get subscriptionDialogTitle => 'ЗАЯВКА ЗА АБОНАМЕНТ';

  @override
  String get subscriptionRequirementMsg =>
      'За да печелите приходи и да отваряте абонаменти, трябва да отговаряте на:';

  @override
  String get subscriptionRequirement1 => 'Издайте поне 1 книга';

  @override
  String get subscriptionRequirement2 => 'Общо 10 000 прочитания';

  @override
  String get verificationRequirement3 => '1000 последователи';

  @override
  String get verificationRequirementMsg =>
      'За потвърдена значка (синя отметка) трябва да отговаряте на:';

  @override
  String get verificationApply => 'Приложение за проверка на акаунт';

  @override
  String get verificationPending => 'Чакащо заявление за проверка';

  @override
  String get verificationActive => 'Проверен акаунт';

  @override
  String get sendApplication => 'ПОДАДЕТЕ ЗАЯВКА';

  @override
  String get cleanupFeatured => 'ПОЧИСТВАНЕ НА НЕВАЛИДНИ ВЪВОДИ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Почистени $count невалидни записи.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Абонирайте се за $name!';
  }

  @override
  String get subscribeBenefit =>
      'Достъп до ексклузивно съдържание и подкрепете своя автор.';

  @override
  String get startSubscription => 'ЗАПОЧНЕТЕ АБОНАМЕНТА';

  @override
  String get searchPlaceholder => 'Търсете книга или автор...';

  @override
  String get noResultsFound => 'Няма намерени резултати';

  @override
  String get offlineSyncError =>
      'Офлайн синхронизирането на данни не бе успешно.';

  @override
  String get minWithdrawLimit => 'Минимален лимит за теглене';

  @override
  String get minWithdrawLimitShort => 'Мин. Оттегляне';

  @override
  String get insufficientLimit => 'Недостатъчен лимит';

  @override
  String get giftAndSales => 'Подаръци и продажби на глави';

  @override
  String get subscriptionEarnings => 'Печалби от абонамент';

  @override
  String get grossEarnings => 'Брутни печалби:';

  @override
  String get deductionRate => 'Процент на приспадане:';

  @override
  String get netEarnings => 'Нетни печалби:';

  @override
  String get subscriptionIncome => 'Приход от абонамент';

  @override
  String get chapterSaleIncome => 'Глава Приходи от продажба';

  @override
  String get unknownReader => 'Неизвестен читател';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Спонсорирана реклама';

  @override
  String get adDescription => 'Премахнете рекламите, като получите Premium!';

  @override
  String get lookNow => 'Проверете сега';

  @override
  String crossedPathMsg(String roadName) {
    return 'Пресякохте пътищата си на $roadName';
  }

  @override
  String get reportUser => 'Докладване на потребител';

  @override
  String get reportReasonDesc => 'Моля, посочете причината си:';

  @override
  String get reason => 'Причина...';

  @override
  String get userUnblocked => 'Потребителят е деблокиран.';

  @override
  String get youBlockedThisUser =>
      'Вие блокирахте този потребител. Не може да се изпрати съобщение.';

  @override
  String get editMessage => 'Редактиране';

  @override
  String get deleteMessage => 'Изтриване на съобщение';

  @override
  String get replyMessage => 'Отговорете';

  @override
  String get messageDeleted => 'Това съобщение беше изтрито';

  @override
  String get messageEdited => '(редактиран)';

  @override
  String get you => 'Вие';

  @override
  String get privacyPolicyTitle => 'Политика за поверителност';

  @override
  String get termsOfUseTitle => 'Условия за ползване';

  @override
  String get privacyPolicyContent =>
      'ПОЛИТИКА ЗА ПОВЕРИТЕЛНОСТ И ЗАЩИТА НА ДАННИТЕ\nПоследна актуализация: 27 декември 2025 г\n\n1. INTRODUCTION\nCodex („Приложение“, „Ние“) се ангажира да защитава поверителността на нашите потребители („Потребител“, „Вие“). Тази Политика за поверителност обяснява подробно как вашите лични данни се събират, обработват, съхраняват и споделят, когато използвате нашето мобилно приложение.\n\n2. DATA COLLECTED\nЗа да предоставяме и подобряваме нашите услуги, ние събираме следните видове данни:\n\nA. Информация, която предоставяте:\n• Информация за акаунта: имейл адрес, потребителско име, парола (шифрована) и снимка на профила, предоставени по време на регистрацията.\n• Потребителско съдържание (UGC): Написани истории, книги, съдържание на глави, коментари, вградени коментари и създадени списъци за четене.\n• Комуникация: Кореспонденция с нашия екип за поддръжка.\n\nB. Автоматично събрана информация:\n• Информация за устройството: Модел на устройството, версия на операционната система, уникални идентификатори на устройството (ID на устройството), IP адрес.\n• Данни за използване: Продължителност на четене, прегледани страници, кликвания, взаимодействия и хронология на навигация в приложението.\n• Данни за местоположение: Общите данни за местоположението (ниво държава/град) могат да се използват за анализ (няма прецизно GPS проследяване).\n\n3. PURPOSE OF DATA USE\nНие използваме събраните данни за следните цели:\n• Предоставяне на услуги: За предоставяне на основни функции (четене/писане на истории).\n• Персонализиране: За препоръчване на книги, подходящи за вашите интереси, и показване на подходящи реклами.\n• Сигурност: За предотвратяване на измами, блокиране на спам съдържание и защитен достъп до акаунта.\n• Анализ: За измерване на ефективността на приложението и отстраняване на грешки.\n• Законови задължения: Да отговаря на правни искания.\n\n4. УСЛУГИ И СПОДЕЛЯНЕ НА ТРЕТИ СТРАНИ\nВашите данни може да бъдат споделени със следните доверени доставчици на услуги трети страни за работа с приложения:\n\n• Google Firebase:\n  - Удостоверяване: За сигурно удостоверяване на самоличността.\n  - Firestore & Storage: За съхраняване на вашите данни и изображения в облака.\n  - Анализ: За анонимно анализиране на статистиката за употреба.\n  - Crashlytics: За да прегледате докладите за срив на приложението.\n\n• Google AdMob:\n  - Използва идентификатори на устройства (ID за рекламиране), за да показва персонализирани реклами в приложението.\n\n5. DATA SECURITY\nВашите данни са защитени от стандартни за индустрията протоколи за сигурност (SSL/TLS криптиране) и се съхраняват на защитени сървъри на Firebase. Никое предаване по интернет обаче не може да бъде гарантирано на 100% сигурно.\n\n6. CHILDREN\'S PRIVACY\nНашето приложение не е предназначено за деца под 13 години. Ако открием, че съзнателно сме събрали лични данни от дете под 13 години, ще ги изтрием незабавно.\n\n7. ИЗТРИВАНЕ НА ДАННИ (ИЗТРИВАНЕ НА АКАУНТ)\nПотребителите могат да изтрият за постоянно своя акаунт и всички лични данни по всяко време чрез опцията „Изтриване на акаунт“ в Настройки. Процесът на изтриване е необратим и цялото съдържание (истории, коментари) се премахва от базата данни или се анонимизира.\n\n8. CONTACT US\nАко имате въпроси относно тази политика, моля свържете се с нас:\nИмейл: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'TERMS OF USE (EULA)\nПоследна актуализация: 27 декември 2025 г\n\n1. СТРАНИ И ПРИЕМАНЕ\nТези Условия за ползване са обвързващ договор между всеки, който изтегля и използва приложението Codex („Потребител“) и Codex („Компанията“). Използвайки приложението, вие се съгласявате с тези условия.\n\n2. ACCOUNT SECURITY\n• Потребителите носят лична отговорност за сигурността на своите акаунти.\n• Споделянето на парола е строго забранено.\n• Създаването на акаунти от чуждо име или акаунти с имитация не е разрешено.\n\n3. ПОЛИТИКА ЗА СЪДЪРЖАНИЕТО И ПОВЕДЕНИЕ НА ПОТРЕБИТЕЛИТЕ (UGC)\nCodex позволява на потребителите да създават съдържание. Следните действия са СТРОГО ЗАБРАНЕНИ и ще доведат до окончателно прекратяване на акаунта (бан):\n\nA. Prohibited Content:\n• Реч на омразата: Дискриминация и обида въз основа на раса, религия, пол, сексуална ориентация или етнически произход.\n• Насилие и тормоз: Заплахи, тормоз, насърчаване на самоубийство или текстове, съдържащи крайно насилие.\n• Порнография: Явни сексуални материали и всяко съдържание, включващо малтретиране на деца.\n• Незаконни дейности: трафик на наркотици, продажба на оръжия или подбуждане към престъпления.\n\nB. Spam & Manipulation:\n• Повтарящи се коментари, фалшиви отчети за четене или манипулиране на системата.\n\n4. ИНТЕЛЕКТУАЛНА СОБСТВЕНОСТ И АВТОРСКИ ПРАВА\n• Авторски права: Авторските права върху разкази и книги, написани на Codex, ПРИНАДЛЕЖАТ 100% НА ВАС. Codex не претендира за собственост върху вашата работа.\n• Предоставяне на лиценз: Като качвате съдържание в приложението, вие предоставяте на Codex световен лиценз без възнаграждение за показване, публикуване, популяризиране и съхраняване на това съдържание в приложението.\n• Нарушаване на авторски права: Копирането на работа на друго лице без разрешение (плагиатство) е забранено. Съдържанието в нарушение ще бъде премахнато, а акаунтите на повторните нарушители ще бъдат затворени.\n\n5. АБОНАМЕНТ И ВИРТУАЛНИ ПРОДУКТИ (МОНЕТИ)\n• Система за монети: „Монетите“, закупени в приложението, са виртуални продукти, а не реална валута.\n• Политика за възстановяване на средства: Поради естеството на цифровите стоки, покупките на монети не подлежат на възстановяване.\n• Модел на печалби: Авторите могат да поискат изплащания, спечелени чрез системата за абонамент, в рамките на правилата и праговете, определени от Codex.\n\n6. DISCLAIMER\nПриложението се предоставя „КАКТО Е“. Codex не гарантира непрекъсната или безгрешна работа или защита на данните срещу всякакви загуби. Codex не носи отговорност за споделено от потребителите съдържание.\n\n7. CHANGES\nCodex си запазва правото да актуализира тези условия по всяко време. Основните промени ще бъдат уведомени в приложението.';

  @override
  String get genreTraveler => 'Genre Traveler';

  @override
  String get marathonRunner => 'Маратонец';

  @override
  String get speedReader => 'Бърз четец';

  @override
  String get libraryWorm => 'Библиотечен червей';

  @override
  String get loyalReader => 'Лоялен читател';

  @override
  String get consistencyKing => 'Consistency King';

  @override
  String get bestSeller => 'Бестселър';

  @override
  String get lordOfWords => 'Господар на думите';

  @override
  String get firstStep => 'Първа стъпка';

  @override
  String get sharer => 'Споделящ';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Член-основател';

  @override
  String get level => 'Ниво';

  @override
  String get locked => 'ЗАКЛЮЧЕНО';

  @override
  String get writersOfTheDay => 'Писатели на деня';

  @override
  String get noCommentsYet => 'Все още няма коментари.';

  @override
  String get storyWorld => 'Story World';

  @override
  String get exploreStoryWorld => 'Изследвайте света на историите';

  @override
  String get worldAndGlossary => 'Свят и речник';

  @override
  String get timeline => 'Хронология';

  @override
  String get addCharacter => 'Добавяне на символ';

  @override
  String get editCharacter => 'Редактиране на символ';

  @override
  String get charNameLabel => 'Име';

  @override
  String get charRoleLabel => 'Роля (напр.: главен герой)';

  @override
  String get charDescLabel => 'Черти/Личност';

  @override
  String get noCharactersYet => 'Все още няма добавени знаци.';

  @override
  String get unnamed => 'Без име';

  @override
  String get newEntry => 'Нов запис';

  @override
  String get termNameLabel => 'Име на термина';

  @override
  String get descriptionLabel => 'Описание';

  @override
  String get typeLocation => 'Местоположение';

  @override
  String get typeTerm => 'Срок';

  @override
  String get typeLocationLabel => 'Местоположение';

  @override
  String get typeTermLabel => 'Срок';

  @override
  String get typeItem => 'Артикул';

  @override
  String get typeMagic => 'Магия';

  @override
  String get noDescription => 'Без описание.';

  @override
  String get addEvent => 'Добавяне на събитие';

  @override
  String get eventHint => 'Съвет за събитие';

  @override
  String get addToPlaylist => 'Добавяне към списъка';

  @override
  String get createPlaylist => 'Създаване на нов списък';

  @override
  String get playlistNameHint =>
      'Име на списък (Напр.: Най-добри истории на ужасите)';

  @override
  String get noPlaylists => 'Нямате списъци.';

  @override
  String get noPublicPlaylists => 'Няма публични списъци за този потребител.';

  @override
  String get addedToPlaylist => 'Добавен към списъка';

  @override
  String get removedFromPlaylist => 'Премахнато от списъка';

  @override
  String get deletePlaylistQuestion =>
      'Сигурни ли сте, че искате да изтриете този списък?';

  @override
  String get discussionTitle => 'дискусии';

  @override
  String get discussionPlaceholder => 'Споделете вашите мисли...';

  @override
  String get globalFeed => 'Глобален';

  @override
  String get followingFeed => 'Следване';

  @override
  String get repost => 'Повторно публикуване';

  @override
  String get reply => 'Отговорете';

  @override
  String get loadMore => 'Зареди още';

  @override
  String characterLimit(int count) {
    return 'Остава: $count';
  }

  @override
  String get reposted => 'Повторно публикувано';

  @override
  String get discussionDetailTitle => 'Подробности за дискусията';

  @override
  String get discussionDeleted => 'Тази дискусия е изтрита.';

  @override
  String get commentsTitle => 'Коментари';

  @override
  String get noComments => 'Все още няма коментари.';

  @override
  String get writeComment => 'Напишете коментар...';

  @override
  String replyingTo(String userName) {
    return 'Отговарям на $userName';
  }

  @override
  String get hintReply => 'Напиши отговор...';

  @override
  String get hintComment => 'Напишете коментар...';

  @override
  String get selectStory => 'Изберете История';

  @override
  String get searchBook => 'Търсене на книга...';

  @override
  String get noResults => 'Няма резултати.';

  @override
  String get anonymous => 'Анонимен';

  @override
  String get emptyFollowing => 'Следната емисия е празна.';

  @override
  String get quoteShared => 'Цитат споделен!';

  @override
  String get quote => 'цитат';

  @override
  String get quoteSubtitle => 'Сподели с коментар';

  @override
  String get reportReason => 'Докладвайте причината...';

  @override
  String get writeSomething => 'Напиши нещо...';

  @override
  String get authorLabel => 'Автор';

  @override
  String get readButton => 'ПРОЧЕТЕТЕ';

  @override
  String shareText(String content) {
    return '$content \n\nСподелено в приложението Codex.';
  }

  @override
  String get timeJustNow => 'Току-що';

  @override
  String timeMinutes(int count) {
    return 'преди $count минути';
  }

  @override
  String timeHours(int count) {
    return 'преди $count часа';
  }

  @override
  String timeDays(int count) {
    return 'преди $count дни';
  }

  @override
  String get popularSearches => 'Популярни търсения';

  @override
  String get discussionsTab => 'дискусии';

  @override
  String get booksTab => 'Книги';

  @override
  String get noDiscussionFound => 'Не е намерена съответстваща дискусия.';

  @override
  String get incomeSection => 'доходи';

  @override
  String get blockUser => 'Блокирани потребители';

  @override
  String get noBlockedUsers => 'Няма блокирани потребители.';

  @override
  String get unblockSuccess => 'Потребителят е деблокиран.';

  @override
  String get userBlocked => 'Потребителят е блокиран';

  @override
  String get reportSent => 'Докладът е изпратен.';

  @override
  String get userBlockedDescription =>
      'Не можете да видите този профил, защото сте блокирали този потребител.';

  @override
  String get unblockUserCapital => 'ОТБЛОКИРАНЕ';

  @override
  String get addToList => 'Добавяне към списъка';

  @override
  String get createNewList => 'Създаване на нов списък';

  @override
  String get listNameHint => 'Име на списък (Напр.: тъжни истории)';

  @override
  String get noListsYet => 'Все още нямате списъци.';

  @override
  String get untitledList => 'Неозаглавен списък';

  @override
  String get seeAll => 'Вижте всички';

  @override
  String get noTrendingTags => 'Все още няма популярни маркери';

  @override
  String get quickSearch => 'Бързо търсене';

  @override
  String get trendingTitle => 'Тенденции за вас';

  @override
  String get confirmPassword => 'Потвърдете новата парола';

  @override
  String get passwordsDoNotMatch => 'Паролите не съвпадат.';

  @override
  String get usernameAlreadyExists =>
      'Потребителското име вече е заето, моля, опитайте с друго.';

  @override
  String get googleAccountRestored => 'Старият акаунт е възстановен успешно.';

  @override
  String get ageRequiredForGoogle =>
      'Моля, изберете дата на раждане, за да продължите.';

  @override
  String get emailAlreadyInUse => 'Вече се използва имейл.';

  @override
  String get weakPassword => 'Паролата е твърде слаба.';

  @override
  String get passwordWrong => 'Неправилна парола';

  @override
  String get logoutConfirmation => 'Сигурни ли сте, че искате да излезете?';

  @override
  String get pioneerBadge => 'Пионер';

  @override
  String get pioneerBadgeDesc => 'Ранен член на Codex';

  @override
  String registrationRank(int rank) {
    return 'Регистрационен ранг: $rank';
  }

  @override
  String get verifiedBadge => 'Проверен';

  @override
  String get verifiedBadgeDesc => 'Проверен писател';

  @override
  String get wordHunterDesc => 'Намерени са 10 000 думи';

  @override
  String get chapterBeastDesc => 'Прочетете 50 глави';

  @override
  String get genreTravelerDesc => 'Четете в 5 различни жанра';

  @override
  String get marathonRunnerDesc => 'Четете 3 часа без прекъсване';

  @override
  String get speedReaderDesc => 'Завърших книга за един ден';

  @override
  String get libraryWormDesc => 'Добавени са 20 книги към библиотеката';

  @override
  String get loyalReaderDesc => 'Влязъл 7 поредни дни';

  @override
  String get consistencyKingDesc => 'Пише всеки ден в продължение на месец';

  @override
  String get bestSellerDesc => 'Достигна 1000 читатели';

  @override
  String get lordOfWordsDesc => 'Написа над 100 000 думи';

  @override
  String get firstStepDesc => 'Публикуван първи разказ';

  @override
  String get sharerDesc => 'Сподели 10 истории с приятели';

  @override
  String get patronDesc => 'Поддържа автор с монети';

  @override
  String get founderDesc => 'Един от първите 100 членове';

  @override
  String get like => 'като';

  @override
  String get nope => 'не';

  @override
  String get superLike => 'Супер харесвам';

  @override
  String get swipeLimitReached =>
      'Достигнато е дневното ограничение за плъзгане!';

  @override
  String get hour => 'час';

  @override
  String get minute => 'мин';

  @override
  String get second => 'сек';

  @override
  String get charImageLabel => 'Изображение на герой';

  @override
  String get editEntry => 'Редактиране на запис';

  @override
  String get type => 'Тип';

  @override
  String get noEntriesYet => 'Все още няма записи.';

  @override
  String get editEvent => 'Редактиране на събитие';

  @override
  String get noEventsYet => 'Все още няма събития.';

  @override
  String get search => 'Търсене';

  @override
  String get matureContentInfo =>
      'Тази история съдържа ли съдържание за възрастни (насилие, жаргон или сексуалност)?';

  @override
  String get freeChaptersCount => 'Безплатен брой глави';

  @override
  String get storyTitleHint => 'Дайте заглавие на историята си...';

  @override
  String get freeChaptersCountLabel => 'Безплатен брой глави';

  @override
  String get storySummaryHint => 'Напишете кратко резюме за читателите.';

  @override
  String get trending => 'Тенденция';

  @override
  String get newLabel => 'НОВО';

  @override
  String get mostPopularWork => 'Най-популярна работа';

  @override
  String get joinedAt => 'Присъединява се към Ат';

  @override
  String get socialMedia => 'Социални медии';

  @override
  String get months => 'месеца';

  @override
  String get paymentMethodInfo => 'Информация за начина на плащане';

  @override
  String get paymentMethodHint => 'Изберете или добавете метод на плащане';

  @override
  String get systemDeduction => 'Системно приспадане';

  @override
  String get popularFeed => 'Популярна емисия';

  @override
  String get discussionSearchHint => 'Търсете книга, тема или етикет...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вижте $count отговора',
      one: 'Вижте 1 отговор',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Истории',
      one: '1 История',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Вижте списъка „$name“! Съдържа $name истории.';
  }

  @override
  String get sharePost => 'Споделете';

  @override
  String get noDiscussions => 'Тихо тук. Наруши мълчанието!';

  @override
  String get social => 'Социални';

  @override
  String get system => 'система';

  @override
  String get notificationsTitle => 'Известия';

  @override
  String get unblockUser => 'Разблокирай';

  @override
  String get charactersLabel => 'герои';

  @override
  String get today => 'Днес';

  @override
  String get startDiscussion => 'Започнете дискусия';

  @override
  String get reportPost => 'Докладвай';

  @override
  String get legalSection => 'Законни';

  @override
  String get noTrending => 'Все още няма тенденция';

  @override
  String get amount => 'Сума';

  @override
  String get invalidFeaturedCleared =>
      'Невалидните представени записи са изчистени.';

  @override
  String get blockConfirmation =>
      'Сигурни ли сте, че искате да блокирате този потребител?';

  @override
  String get recommendationsForYou => 'Препоръки за Вас';

  @override
  String get noRecommendations => 'Все още няма препоръки.';

  @override
  String get noStoriesFound => 'Няма намерени истории.';

  @override
  String get users => 'Потребители';

  @override
  String get searchForUsers => 'Въведете за търсене на потребители...';

  @override
  String get noUsersFound => 'Няма намерени потребители.';

  @override
  String get requests => 'Заявки';

  @override
  String get matches => 'Съвпадения';

  @override
  String get noMatchesYet => 'Все още няма съвпадения.';

  @override
  String get selected => 'Избрано';

  @override
  String get mostLikedChapter => 'Най-харесвана глава';

  @override
  String get cantMessage => 'Не може да се изпрати съобщение';

  @override
  String get copy => 'копие';

  @override
  String get addSection => 'Добавяне на раздел';

  @override
  String get popularTags => 'Популярни етикети';

  @override
  String get writerStats => 'Статистика на писателя';

  @override
  String get mustLogin => 'Трябва да влезете';

  @override
  String get readyToExploreWorld => 'Готови ли сте да изследвате нови светове?';

  @override
  String get viewWorld => 'Вижте Свят';

  @override
  String get resume => 'Резюме';

  @override
  String get finish => 'Завършете';

  @override
  String get tags => 'Тагове';

  @override
  String get adultContentWarning =>
      'Предупреждение за съдържание за възрастни (18+)';

  @override
  String get freeChapters => 'Безплатни глави';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Потребител';

  @override
  String get photoSent => '📸 Снимката е изпратена';

  @override
  String get photoMessage2 => '📸 Снимка';

  @override
  String get contentLoadError => 'Грешка при зареждане на съдържание.';

  @override
  String get paymentError => 'Грешка при плащането';

  @override
  String get errorGeneric => 'Грешка';

  @override
  String get storyLanguage => 'Език на историята';

  @override
  String get contentLanguagePref => 'Предпочитание за език на съдържанието';

  @override
  String get contentLangDesc =>
      'Съдържание на кой език бихте искали да видите на страницата за изследване?';

  @override
  String get contentSection => 'СЪДЪРЖАНИЕ';

  @override
  String get chinese => 'китайски';

  @override
  String get hindi => 'хинди';

  @override
  String get portuguese => 'португалски';

  @override
  String get japanese => 'японски';

  @override
  String get arabic => 'арабски';

  @override
  String get korean => 'корейски';

  @override
  String get sendFeedback => 'Изпратете обратна връзка';

  @override
  String get feedbackPlaceholder =>
      'Напишете грешка, предложение или оплакване...';

  @override
  String get feedbackSent => 'Съобщението е изпратено!';

  @override
  String get noFeedback => 'Все още няма съобщения.';

  @override
  String get writeReply => 'Напишете вашия отговор...';

  @override
  String get replySent => 'Отговорът е изпратен!';

  @override
  String get systemAndFeedback => 'система';

  @override
  String get signature => 'Подпис';

  @override
  String get codexTeam => 'Екип на CODEX';

  @override
  String get feedbackTitle => 'Обратна връзка';

  @override
  String get feedbackSubtitle => 'Бихме искали да чуем от вас!';

  @override
  String get feedbackHint => 'Напишете вашето мнение тук...';

  @override
  String get feedbackError =>
      'Обратната връзка не можа да бъде изпратена. Моля, опитайте отново по-късно.';

  @override
  String get feedbackTypeLabel => 'Тип обратна връзка';

  @override
  String get bugReport => 'Доклад за грешка';

  @override
  String get featureRequest => 'Заявка за функция';

  @override
  String get generalFeedback => 'Обща обратна връзка';

  @override
  String get selectFeedbackType => 'Изберете тип обратна връзка';

  @override
  String get feedbackTypeRequired => 'Изисква се тип обратна връзка.';

  @override
  String get yourMessage => 'Вашето съобщение';

  @override
  String get adminReply => 'Администраторски отговор';

  @override
  String get waitingForReply => 'В очакване на отговор...';

  @override
  String get updateAvailableTitle => 'Налична е нова актуализация!';

  @override
  String get updateAvailableDesc =>
      'Изтеглете актуализацията за по-добро изживяване и нови функции.';

  @override
  String get updateRequiredDesc =>
      'Трябва да инсталирате тази актуализация, за да продължите да използвате приложението.';

  @override
  String get updateNowButton => 'Актуализирайте сега';

  @override
  String get updateLaterButton => 'по-късно';

  @override
  String get updateRequiredWarning => 'Тази актуализация е задължителна';

  @override
  String get tutorialHomeWalletTitle => 'Портфейл и магазин';

  @override
  String get tutorialHomeWalletDesc =>
      'Вижте своя баланс на Codex Coin и купете нови монети от магазина.';

  @override
  String get tutorialHomeNotificationsTitle => 'Известия';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Получавайте незабавни известия за вашите истории и нови последователи.';

  @override
  String get tutorialHomeChatTitle => 'Съобщения';

  @override
  String get tutorialHomeChatDesc => 'Съобщение с други писатели и читатели.';

  @override
  String get tutorialHomeForumTitle => 'Форум и дискусия';

  @override
  String get tutorialHomeForumDesc =>
      'Използвайте тук, за да взаимодействате с общността и да обсъждате теми.';

  @override
  String get tutorialHomeWriteTitle => 'Напиши история';

  @override
  String get tutorialHomeWriteDesc =>
      'Щракнете върху този бутон, за да създадете своя собствена история и да я обявите на света.';

  @override
  String get tutorialHomeProfileTitle => 'Моят профил';

  @override
  String get tutorialHomeProfileDesc =>
      'Отидете тук, за да управлявате вашите истории и настройки на профила.';

  @override
  String get tutorialHomeMatchTitle => 'Съвпадение на писателя';

  @override
  String get tutorialHomeMatchDesc =>
      'Използвайте този бутон, за да откриете нови писатели и да ги намерите! нека опитаме';

  @override
  String get tutorialChatNewMsgTitle => 'Ново съобщение';

  @override
  String get tutorialChatNewMsgDesc => 'Започнете нов чат от тук.';

  @override
  String get tutorialChatSearchTitle => 'Търсене';

  @override
  String get tutorialChatSearchDesc =>
      'Търсете във вашите съществуващи чатове.';

  @override
  String get tutorialProfileEditTitle => 'Редактиране на профил';

  @override
  String get tutorialProfileEditDesc =>
      'Актуализирайте вашата биография, потребителско име и профилни снимки тук.';

  @override
  String get tutorialProfileSettingsTitle => 'Настройки';

  @override
  String get tutorialProfileSettingsDesc =>
      'Управлявайте предпочитанията на приложението, настройките за поверителност и темата тук.';

  @override
  String get tutorialSearchTitle => 'Цялостно търсене';

  @override
  String get tutorialSearchDesc =>
      'Търсете по име на история, автор или ключови думи.';

  @override
  String get tutorialSearchCategoriesTitle => 'Категории';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Филтрирайте истории, като изберете жанрове, които ви интересуват.';

  @override
  String get tutorialDiscussionTitle => 'Дискусионни теми';

  @override
  String get tutorialDiscussionDesc =>
      'Вижте текущите дискусии, където можете да взаимодействате с общността.';

  @override
  String get tutorialDiscussionAddTitle => 'Отворете нова тема';

  @override
  String get tutorialDiscussionAddDesc =>
      'Използвайте този бутон, за да започнете своя собствена дискусионна тема.';

  @override
  String get tutorialCoinPackagesTitle => 'Пакети монети Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Вземете монети за достъп до оригинални истории и подкрепете писатели.';

  @override
  String get tutorialCoinFreeTitle => 'Безплатна монета';

  @override
  String get tutorialCoinFreeDesc =>
      'Печелете безплатни монети, като гледате реклами или ежедневни бонуси.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Филтри за ранг';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Вижте най-добрите седмични, месечни или всички времена.';

  @override
  String get tutorialLeaderboardListTitle => 'Подиум';

  @override
  String get tutorialLeaderboardListDesc =>
      'Открийте най-популярните писатели и истории на приложението.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Корица на историята';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Качете впечатляваща снимка на корицата, за да впечатлите читателите.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Подробности за историята';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Определете историята си, като зададете заглавие, резюме и жанрове.';

  @override
  String get tutorialWriteStatsTitle => 'Статистика на писателя';

  @override
  String get tutorialWriteStatsDesc =>
      'Проследявайте общите четения, харесвания и последователи на вашите истории тук.';

  @override
  String get tutorialWriteCreateTitle => 'Създайте нова история';

  @override
  String get tutorialWriteCreateDesc =>
      'Развихрете въображението си! Използвайте този бутон, за да започнете да пишете нова история.';

  @override
  String get tutorialReadingSettingsTitle => 'Настройки на външния вид';

  @override
  String get tutorialReadingSettingsDesc =>
      'Регулирайте размера на шрифта, вида и цвета на фона, както желаете.';

  @override
  String get tutorialReadingTtsTitle => 'Гласово четене';

  @override
  String get tutorialReadingTtsDesc =>
      'Искате ли да чуете историята? Започнете гласово четене с този бутон.';

  @override
  String get tutorialReadingLikeTitle => 'Харесайте и коментирайте';

  @override
  String get tutorialReadingLikeDesc =>
      'Харесайте историята, за да подкрепите автора и да споделите мисли в коментари.';

  @override
  String get tutorialMatchCardTitle => 'Писателски карти';

  @override
  String get tutorialMatchCardDesc =>
      'Вижте профили на писатели и популярни истории тук.';

  @override
  String get tutorialMatchLikeTitle => 'като';

  @override
  String get tutorialMatchLikeDesc =>
      'Плъзнете надясно или натиснете този бутон, за да харесате писателя.';

  @override
  String get tutorialMatchDislikeTitle => 'Пас';

  @override
  String get tutorialMatchDislikeDesc =>
      'Плъзнете наляво или натиснете този бутон, ако не се интересувате.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Супер харесвам';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Хареса много? Супер лайк за привличане на внимание!';

  @override
  String get tutorialSkip => 'ПРОПУСКАНЕ';

  @override
  String get tutorialContinueReadingTitle => 'Продължете да четете';

  @override
  String get tutorialContinueReadingDesc =>
      'Продължете историите си от там, където сте спрели.';

  @override
  String get tutorialStoryCardsTitle => 'Карти с истории';

  @override
  String get tutorialStoryCardsDesc =>
      'Докоснете, за да започнете да четете или да видите подробности.';

  @override
  String get tutorialLibraryTitle => 'Вашата библиотека';

  @override
  String get tutorialLibraryDesc =>
      'Достъп до вашите запазени истории, изтегляния и списъци за четене тук.';

  @override
  String get tutorialMenuSettingsTitle => 'Меню и настройки';

  @override
  String get tutorialMenuSettingsDesc =>
      'Намерете настройки, опции за тема, класация и други в това меню.';

  @override
  String get tutorialWelcomeTitle => 'Добре дошли в Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Нека ви представим приложението. Докоснете където и да е, за да продължите или да пропуснете обиколката.';

  @override
  String get totalLabel => 'общо';

  @override
  String get reactionsLabel => 'Реакции';

  @override
  String get voiceNotesLabel => 'Гласови бележки';

  @override
  String get recordLabel => 'Записвайте';

  @override
  String get noVoiceNotes => 'Все още няма гласови бележки';

  @override
  String get firstVoiceNotePrompt => 'Оставете първата гласова бележка!';

  @override
  String get microphonePermissionRequired =>
      'Изисква се разрешение за микрофон';

  @override
  String get saveVoiceNote => 'Запазване на гласова бележка';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Гласов запис за параграф $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Макс $time';
  }

  @override
  String get startRecordingPrompt => 'Докоснете бутона, за да започнете записа';

  @override
  String get voiceNoteUploadError =>
      'Качването на гласова бележка не бе успешно';

  @override
  String get report => 'Докладвай';

  @override
  String get podcastStudio => 'Подкаст студио';

  @override
  String get soundEffects => 'Звукови ефекти';

  @override
  String get startNarrationPrompt =>
      'Докоснете бутона за запис, за да започнете да разказвате глава';

  @override
  String get narrationUploading => 'Разказът се качва...';

  @override
  String get narrationUploadSuccess => 'Качен успешно!';

  @override
  String get narrationUploadError => 'Качването не бе успешно';

  @override
  String get selectNarration => 'Изберете Разказ';

  @override
  String narratorLabel(String name) {
    return 'Разказвач: $name';
  }

  @override
  String get noNarrations => 'Все още няма разкази';

  @override
  String get firstNarrationPrompt => 'Запишете първата аудиокнига!';

  @override
  String get pendingNarrationsEmpty => 'Няма чакащи разкази';

  @override
  String get approve => 'Одобряване';

  @override
  String get nowPlaying => 'СЕГА СЕ ИГРАЕ';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes минути';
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
  String get editAudioChapter => 'Редактиране на глава';

  @override
  String get recordingStatusLabel => 'Запис...';

  @override
  String get recordingCompleteLabel => 'Recording Complete';

  @override
  String get rerecordLabel => 'Повторен запис';

  @override
  String get readyToRecordLabel => 'Готов за запис';

  @override
  String get startRecordingActionLabel =>
      'Докоснете бутона, за да започнете записа';

  @override
  String get storyFormat => 'Формат на историята';

  @override
  String get writtenStory => 'Написана история';

  @override
  String get writeText => 'Write as text';

  @override
  String get audioStory => 'Аудио история';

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
  String get effectWind => 'Вятър';

  @override
  String get effectFire => 'огън';

  @override
  String get effectOcean => 'Ocean Waves';

  @override
  String get effectBirds => 'Birds';

  @override
  String get effectFootsteps => 'Footsteps';

  @override
  String get effectDoor => 'Отваряне на врата';

  @override
  String get effectKnock => 'Чукане на врата';

  @override
  String get effectGlass => 'Чупене на стъкла';

  @override
  String get effectSuspense => 'Съспенс';

  @override
  String get effectRomantic => 'романтично';

  @override
  String get effectHappy => 'Щастлив';

  @override
  String get effectSad => 'тъжно';

  @override
  String get effectHorror => 'Ужас';

  @override
  String get effectCrowd => 'Crowd';

  @override
  String get effectCity => 'град';

  @override
  String get effectForest => 'Forest';

  @override
  String get anonymousLabel => 'Анонимен';

  @override
  String get categoryNature => 'Природата';

  @override
  String get categoryAction => 'Действие';

  @override
  String get categoryMusic => 'Музика';

  @override
  String get categoryAmbience => 'Атмосфера';

  @override
  String get pleaseEnterChapterTitle => 'Please enter chapter title';

  @override
  String get pleaseRecordAudio => 'Моля, запишете аудио';

  @override
  String get paragraph => 'Параграф';

  @override
  String get noPendingNarrations => 'No pending narrations';

  @override
  String effectsCount(int count) {
    return '$count effects';
  }

  @override
  String get studioGain => 'печалба';

  @override
  String get studioReverb => 'Реверберация';

  @override
  String get studioNoiseReduction => 'Намаляване на шума';

  @override
  String get micSettings => 'Настройки на микрофона';

  @override
  String get waveform => 'Форма на вълната';

  @override
  String get fromYourVoice => 'От твоя глас';

  @override
  String get listenNow => 'Слушай сега';

  @override
  String get minutes => 'минути';

  @override
  String get effectPiano => 'Пиано';

  @override
  String get speed => 'Скорост';

  @override
  String get likeVerb => 'като';

  @override
  String get studioRecording => 'Записване';

  @override
  String get studioPaused => 'На пауза';

  @override
  String get studioResume => 'Резюме';

  @override
  String get studioStop => 'Спрете';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Подрязване на края';

  @override
  String get studioDeleteSegment => 'Изтриване на сегмент';

  @override
  String get studioNoiseRemoval => 'Отстраняване на шума';

  @override
  String get studioAudioCleaning => 'Почистване на звука';

  @override
  String get studioEffectsLibrary => 'Библиотека с ефекти';

  @override
  String get authorNote => 'Бележка на автора';

  @override
  String get listenAuthorNote => 'Слушайте бележката на автора';

  @override
  String get addToCollection => 'Добавяне към колекция';

  @override
  String get createCollection => 'Създаване на колекция';

  @override
  String get collectionName => 'Име на колекцията';

  @override
  String get myCollections => 'Моите колекции';

  @override
  String get readyToRecord => 'Готов за запис';

  @override
  String get script => 'Скрипт';

  @override
  String get autoScroll => 'Автоматично превъртане';

  @override
  String get discardRecordingTitle => 'Отхвърляне на записа';

  @override
  String get discardRecordingDesc => 'Отхвърляне на описанието на записа';

  @override
  String get uploadSuccess => 'Качването е успешно';

  @override
  String uploadFailed(String error) {
    return 'Неуспешно качване';
  }

  @override
  String get narrationPublishedTitle => 'Разказът е публикуван';

  @override
  String get narrationPublishedDesc => 'Разказ Публикувано описание';

  @override
  String get micPermissionRequired => 'Изисква се разрешение за микрофон';

  @override
  String get giftLabel => 'Етикет за подарък';

  @override
  String get bookmark => 'Отметка';

  @override
  String get bookmarkAdded => 'Отметката е добавена';

  @override
  String get bookmarkRemoved => 'Отметката е премахната';

  @override
  String get selectGift => 'Изберете Подарък';

  @override
  String giftSent(String name) {
    return 'Подаръкът е изпратен до: $name';
  }

  @override
  String get premiumListening => 'Първокласно слушане';

  @override
  String get noCollectionsYet => 'Все още няма колекции.';

  @override
  String get createFirstCollection => 'Създайте своята първа колекция!';

  @override
  String storiesCount(int count) {
    return '$count истории';
  }

  @override
  String get addedToCollection => 'Добавен към колекцията';

  @override
  String get removedFromCollection => 'Премахнато от колекцията';

  @override
  String get reviewRecording => 'Преглед на записа';

  @override
  String get rerecord => 'Повторен запис';

  @override
  String get exitRecordingTitle => 'Излезте от записа';

  @override
  String get exitRecordingMessage => 'Изход от записа на съобщение';

  @override
  String get effectAdded => 'Добавен ефект';

  @override
  String get cutRegions => 'Изрязани региони';

  @override
  String get recording => 'Записване';

  @override
  String get ready => 'Готови';

  @override
  String get voiceNote => 'Гласова бележка';

  @override
  String get ecoCancellation => 'Еко анулиране';

  @override
  String get audioCompression => 'Аудио компресия';

  @override
  String get scriptReading => 'Четене';

  @override
  String get scriptWriting => 'Писане';

  @override
  String get scriptWritingHint => 'Съвет за писане на скрипт';

  @override
  String get enterScriptHint => 'Въведете подсказка за скрипт';

  @override
  String get audioEditor => 'Аудио редактор';

  @override
  String get trimAudio => 'Изрязване на аудио';

  @override
  String get audioEffects => 'Аудио ефекти';

  @override
  String get fadeEffects => 'Ефекти на избледняване';

  @override
  String get backgroundMusic => 'Фонова музика';

  @override
  String get noiseReduction => 'Намаляване на шума';

  @override
  String get bassBoost => 'Усилване на басите';

  @override
  String get reverb => 'Реверберация';

  @override
  String get duration => 'Продължителност';

  @override
  String get applyChanges => 'Прилагане на промените';

  @override
  String get bgMusicRain => 'дъжд';

  @override
  String get bgMusicForest => 'гора';

  @override
  String get bgMusicPiano => 'пиано';

  @override
  String get bgMusicLofi => 'Лофи';

  @override
  String get bgMusicOcean => 'океан';

  @override
  String get bgMusicCafe => 'кафене';

  @override
  String get equalizer => 'Еквалайзер';

  @override
  String get bass => 'бас';

  @override
  String get treble => 'Високи честоти';

  @override
  String get reset => 'Нулиране';

  @override
  String get addBookmark => 'Добавяне на отметка';

  @override
  String get bookmarks => 'Отметки';

  @override
  String get noBookmarks => 'Все още няма отметки.';

  @override
  String get downloadForOffline => 'Изтегляне офлайн';

  @override
  String get downloading => 'Изтегля се...';

  @override
  String get deleteDownload => 'Изтриване на изтеглянето';

  @override
  String get deleteDownloadConfirm => 'Изтриване на изтегляне Потвърждение';

  @override
  String get shareAtTime => 'Споделете навреме';

  @override
  String get searchWord => 'Дума за търсене';

  @override
  String get chapterTitle => 'Заглавие на глава';

  @override
  String get apply => 'Кандидатствайте';

  @override
  String get maxDistance => 'Максимално разстояние';

  @override
  String get defaultUserName => 'Потребител';

  @override
  String get insufficientCoinsForSuperLike =>
      'Недостатъчно монети за избора на редактора!';

  @override
  String get km => 'км';

  @override
  String get storyNotFound => 'Историята не е намерена';

  @override
  String get continueListening => 'Продължете да слушате';

  @override
  String get continueReadingPrefix => 'Къде си тръгна:';

  @override
  String get startListening => 'ЗАПОЧНЕТЕ ДА СЛУШАТЕ';

  @override
  String get minutesAbbr => 'мин';

  @override
  String get audioNote => 'Аудио бележка';

  @override
  String get commentAction => 'Коментирайте';

  @override
  String get commentNotificationTitle => 'Нов коментар за вашата история! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username коментира цитат: \"$username\"';
  }

  @override
  String get tokenError => 'Няма налична информация за токена.';

  @override
  String get socialLikeNotifTitle => 'Ново харесване';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name хареса публикацията ви: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Нов отговор';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name отговори на публикацията ви: „$name“';
  }

  @override
  String get socialQuoteNotifTitle => 'Цитирано';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name цитира публикацията ви: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Повторно публикувано';

  @override
  String socialRepostNotifBody(String name) {
    return '$name публикува отново вашата публикация.';
  }

  @override
  String get codexCoinRateTR => '1 монета Codex = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 монета Codex = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'сума CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Управление и настройки';

  @override
  String get loginRequired => 'моля влезте';

  @override
  String get noDrafts => 'Няма намерени чернови.';

  @override
  String get defaultShareText => 'Цитат от разкази от Codex...';

  @override
  String get requiredField => 'Това поле е задължително';

  @override
  String get passwordMismatch => 'Паролите не съвпадат';

  @override
  String get other => 'други';

  @override
  String get postUpdated => 'Публикацията е актуализирана!';

  @override
  String get commentDeleted => 'Коментарът е изтрит!';

  @override
  String get editComment => 'Редактиране на коментар';

  @override
  String get commentUpdated => 'Коментарът е актуализиран!';

  @override
  String get userBlockedYou => 'Този потребител ви блокира';

  @override
  String get unblock => 'Разблокирай';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'АКТИВЕН';

  @override
  String get premiumFeatureNoAds => 'Изживяване без реклами';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins всеки месец';

  @override
  String get premiumFeatureBadge => 'Изключителна премиум значка';

  @override
  String premiumExpiryDate(String date) {
    return 'Изтича: $date';
  }

  @override
  String get purchaseButton => 'Покупка';

  @override
  String get restorePurchases => 'Възстановяване на покупките';

  @override
  String get coinPackageSubtitle => 'Пакет монети Codex';

  @override
  String get premiumActivated => 'Премиум членството е активирано! 🎉';

  @override
  String get giftReceivedTitle => 'Подаръкът е получен! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName ви изпрати $senderName монети за \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Изпратен подарък ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Изпратихте $amount монети на автора $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Вашето членство в Codex Premium е успешно активирано. благодаря';

  @override
  String get coinsLoadedTitle => 'Заредени монети 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Монети, добавени към вашия акаунт. Приятно четене!';
  }

  @override
  String get editorsChoiceDesc => 'Задължително за четене, определено вижте';

  @override
  String get channels => 'Канали';

  @override
  String get createChannel => 'Създаване на канал';

  @override
  String get channelDesc => 'Описание';

  @override
  String get channelNameHint => 'Пример: Книжен клуб';

  @override
  String get joinChannel => 'Присъединете се към канала';

  @override
  String get channelMembers => 'Членове';

  @override
  String get noChannels => 'Все още няма канали. Създайте такъв!';

  @override
  String get createChannelTitle => 'Създаване на канал';

  @override
  String get noPinnedMessages => 'Няма фиксирани съобщения.';

  @override
  String pinnedBy(String senderName) {
    return 'Закрепено от $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Активен бавен режим. Моля, изчакайте ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Качване на мултимедия...';

  @override
  String get shareImage => 'Споделете изображение';

  @override
  String get shareVideo => 'Споделяне на видео';

  @override
  String get camera => 'Камера';

  @override
  String get moderationSettings => 'Настройки за модериране';

  @override
  String get slowMode => 'Бавен режим';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s време на изчакване между съобщенията';
  }

  @override
  String get selectDuration => 'Изберете продължителност';

  @override
  String userMutedFor(String duration) {
    return 'Потребителят е заглушен за $duration';
  }

  @override
  String get myProfile => 'Моят профил';

  @override
  String get promoteToAdmin => 'Повишаване до администратор';

  @override
  String get demoteAdmin => 'Премахване на администратора';

  @override
  String get muteUser => 'Без звук';

  @override
  String get kick => 'Ритник';

  @override
  String get ban => 'забрана';

  @override
  String get unpinMessage => 'Откачване на съобщение';

  @override
  String get pinMessage => 'Pin Съобщение';

  @override
  String welcomeToRoom(String roomName) {
    return 'Добре дошли в стая # $roomName!';
  }

  @override
  String get startConversation => 'Започнете разговор.';

  @override
  String get typeToSearch => 'Въведете за търсене';

  @override
  String noResultsFor(String query) {
    return 'Няма резултати за \"$query\"';
  }

  @override
  String get changePassword => 'Промяна на паролата';

  @override
  String get oldPassword => 'Стара парола';

  @override
  String get newPassword => 'Нова парола';

  @override
  String get passwordRequired => 'Изисква се парола';

  @override
  String get incorrectPassword => 'Неправилна парола';

  @override
  String get passwordUpdated => 'Паролата е актуализирана успешно';

  @override
  String enterRoomPassword(String roomName) {
    return 'Въведете парола за #$roomName';
  }

  @override
  String get textChannels => 'ТЕКСТОВИ КАНАЛИ';

  @override
  String get createTextChannel => 'Създайте текстов канал';

  @override
  String get textChannel => 'Текстов канал';

  @override
  String get lockedChannel => 'Заключен канал (криптиран)';

  @override
  String get editChannel => 'Редактиране на канал';

  @override
  String get channelDescription => 'Описание на канала';

  @override
  String get members => 'ЧЛЕНОВЕ';

  @override
  String get online => 'ОНЛАЙН';

  @override
  String get offline => 'Офлайн';

  @override
  String get owner => 'Собственик';

  @override
  String get admin => 'Админ';

  @override
  String slowModeDesc(int seconds) {
    return 'Членовете могат да изпращат съобщение на всеки $seconds секунди.';
  }

  @override
  String get channelCreated => 'Каналът е създаден успешно';

  @override
  String get channelDeleted => 'Каналът е изтрит';

  @override
  String get deleteChannelConfirm =>
      'Сигурни ли сте, че искате да изтриете този канал? Не може да се отмени.';

  @override
  String get leaveChannelConfirm =>
      'Сигурни ли сте, че искате да напуснете този канал?';

  @override
  String get messagePinned => 'Съобщението е фиксирано';

  @override
  String get messageUnpinned => 'Съобщението е откачено';

  @override
  String get searchChannels => 'Търсене на канали';

  @override
  String get searchMembers => 'Търсене на членове';

  @override
  String get noMembers => 'Няма намерени членове';

  @override
  String get gallery => 'Галерия';

  @override
  String get copyText => 'Копиране на текст';

  @override
  String get readingListCreated => 'Списъкът за четене е създаден';

  @override
  String get readingListDeleted => 'Списъкът за четене е изтрит';

  @override
  String get addToReadingList => 'Добавяне към списъка за четене';

  @override
  String get createReadingList => 'Създайте списък за четене';

  @override
  String get publicList => 'Обществен';

  @override
  String get privateList => 'Частен списък';

  @override
  String get emptyReadingList => 'Този списък за четене е празен';

  @override
  String get join => 'Присъединете се';

  @override
  String get required => 'Задължително';

  @override
  String get closeSearch => 'Затваряне на Търсене';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Вижте списъка за четене „$listName“, който направих в Codex! Съдържа $listName страхотни истории.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Моят списък за четене на Codex: $listName';
  }

  @override
  String get noReadingListsCreated => 'Все още не сте създали никакви списъци.';

  @override
  String get noPublicReadingLists =>
      'Няма публични списъци за този потребител.';

  @override
  String get untitledCollection => 'Колекция без заглавие';

  @override
  String get shareList => 'Списък за споделяне';

  @override
  String get addMembers => 'Добавяне на членове';

  @override
  String get broadcastChannel => 'Канал за излъчване';

  @override
  String get broadcastRoom => 'Стая за излъчване';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Само администратори могат да публикуват в тази стая.';

  @override
  String get roomCapacity => 'Капацитет на стаята';

  @override
  String get unlimited => 'Неограничен';

  @override
  String usersCount(int count) {
    return '$count Потребители';
  }

  @override
  String get roomFull => 'Пълна стая';

  @override
  String get joinRoom => 'Присъединете се към стаята';

  @override
  String chapterAge(String age) {
    return 'Глава $age';
  }

  @override
  String get synopsis => 'Синопсис';

  @override
  String get nextBook => 'Следваща книга';

  @override
  String get currentlyReading => 'В момента чета';

  @override
  String get editorsChoiceAction => 'Изборът на редактора';

  @override
  String matchScore(int score) {
    return '%$score Съвпадение';
  }

  @override
  String get nearby => 'Наблизо';

  @override
  String get editMatchProfile => 'Редактиране на профил на мача';

  @override
  String get photosMax5 => 'Снимки (макс. 6)';

  @override
  String get booksReadCount => 'Прочетени книги';

  @override
  String get favoriteBook => 'Любима книга';

  @override
  String get top10Books => 'Любими книги';

  @override
  String get bookLabel => 'книга';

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
  String get publishedANewStory => 'публикува нова история';

  @override
  String get publishedANewChapter => 'публикува нова глава';

  @override
  String get codexChatTitle => 'Чат с Codex';

  @override
  String get codexChatSubtitle => 'Чат с герои';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Codex се подготвя...';

  @override
  String get codexActivate => 'Активирайте Codex';

  @override
  String get codexLoadingInfo =>
      'Изтегля се Codex engine (~2,5 GB). Това е еднократен процес за напълно офлайн използване.';

  @override
  String get codexFirstTimeInfo =>
      'За да разговарям с този герой, трябва да изтегля програмата Codex на телефона ви (~2,5 GB). Веднъж изтеглен, той работи 100% офлайн.';

  @override
  String get stopDownload => 'Спрете изтеглянето';

  @override
  String get codexOfflineSupport => 'Не е необходим интернет след изтегляне';

  @override
  String get poweredByCodex => 'Осъществено от Codex';

  @override
  String get aboutCodex => 'Относно Codex';

  @override
  String get codexDescription =>
      'Codex е собствен AI двигател, разработен специално за Codex Story. Цялата обработка се извършва директно на вашето устройство.';

  @override
  String get codexLabelEngine => '🚀 Двигател';

  @override
  String get codexLabelPrivacy => '🔒 Поверителност';

  @override
  String get codexLabelInternet => '🌐 Интернет';

  @override
  String get codexLabelChat => '💬 Чат';

  @override
  String get codexStatusUnlimitedChat => 'Неограничени съобщения';

  @override
  String get codexStatusPrivacyInfo =>
      'Данните никога не напускат устройството';

  @override
  String get codexStatusNoInternet => 'Не е необходимо (Напълно офлайн)';

  @override
  String get codexStatusCheckingDevice => 'Устройството се проверява...';

  @override
  String get codexStatusCheckingModel => 'Файлът на модела се проверява...';

  @override
  String get codexStatusLoadingContext =>
      'Зареждат се глави и контекст на героите...';

  @override
  String get codexStatusStartingSession => 'Стартиране на сесия с герои...';

  @override
  String get codexToChatWith => 'за чат с';

  @override
  String codexChatHint(String characterName) {
    return 'Говорете с $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Файлът на модела не е намерен. Моля, изтеглете първо.';

  @override
  String get storyWorldTitle => 'Приказен свят';

  @override
  String get charactersTab => 'герои';

  @override
  String get glossaryTab => 'Речник';

  @override
  String get timelineTab => 'Хронология';

  @override
  String get factionsTab => 'Фракции';

  @override
  String get worldMapTab => 'Карта на света';

  @override
  String get relationMapTab => 'Карта на отношенията';

  @override
  String get factionName => 'Име на фракцията';

  @override
  String get factionMotto => 'Мото';

  @override
  String get factionMottoHint => 'Пример: Единството е сила...';

  @override
  String get factionDescription => 'Описание';

  @override
  String get factionColor => 'Цвят';

  @override
  String get factionMembers => 'Членове';

  @override
  String get addFaction => 'Добавете фракция';

  @override
  String get editFaction => 'Редактиране на фракция';

  @override
  String get noFactionsYet => 'Все още няма добавени фракции.';

  @override
  String get selectMembers => 'Изберете Членове';

  @override
  String memberCount(int count) {
    return '$count Членове';
  }

  @override
  String get addRelation => 'Добавяне на връзка';

  @override
  String get editRelation => 'Редактиране на връзка';

  @override
  String get relationType => 'Тип';

  @override
  String get relationRomantic => '❤️ Романтично';

  @override
  String get relationEnemy => '⚔️ Враг';

  @override
  String get relationFamily => '👨‍👩‍👧 Семейство';

  @override
  String get relationAlly => '🤝 Съюзник';

  @override
  String get relationRival => '🔥 Съперник';

  @override
  String get relationMentor => '🎓 Ментор';

  @override
  String get relationBetrayal => '💔 Предателство';

  @override
  String get relationServant => '🛡️ Слуга';

  @override
  String get relationPolitical => '🏛️ Политически';

  @override
  String get relationMysterious => '❓ Мистериозно';

  @override
  String get relationDescription => 'Описание';

  @override
  String get relationStrength => 'Сила на връзката';

  @override
  String get relationDirection => 'Посока';

  @override
  String get oneWay => 'Еднопосочен';

  @override
  String get twoWay => 'Двупосочен';

  @override
  String get showAll => 'Всички';

  @override
  String get connections => 'връзки';

  @override
  String get noRelationsYet => 'Все още няма добавени отношения между героите.';

  @override
  String get selectCharacter => 'Изберете Символ';

  @override
  String get fromCharacter => 'от';

  @override
  String get toCharacter => 'до';

  @override
  String get characterStatus => 'Статус';

  @override
  String get statusAlive => 'жив';

  @override
  String get statusDead => 'Мъртъв';

  @override
  String get statusMissing => 'Липсва';

  @override
  String get statusUnknown => 'неизвестен';

  @override
  String get firstAppearance => 'Първа поява';

  @override
  String get firstAppearanceHint => 'Пример: Глава 3';

  @override
  String get personalityTraits => 'Личностни черти';

  @override
  String get addTrait => 'Добавете черта';

  @override
  String get traitName => 'Име на чертата';

  @override
  String get traitNameHint => 'Пример: Смелост';

  @override
  String get traitValue => 'Стойност (1-10)';

  @override
  String get characterGallery => 'Галерия с герои';

  @override
  String get addImage => 'Добавете изображение';

  @override
  String get characterProfile => 'Профил на персонажа';

  @override
  String get worldMap => 'Карта на света';

  @override
  String get uploadMap => 'Качване на карта';

  @override
  String get addPin => 'Добавете ПИН';

  @override
  String get editPin => 'Редактиране на ПИН';

  @override
  String get pinTitle => 'Име на местоположението';

  @override
  String get pinDescription => 'Описание на местоположението';

  @override
  String get noPinsYet => 'Все още няма добавени кабърчета.';

  @override
  String get noMapYet => 'Все още няма качена карта на света.';

  @override
  String get tapToAddPin => 'Докоснете картата, за да добавите кабърче';

  @override
  String get authorControls => 'Авторски контроли';

  @override
  String get visibilitySettings => 'Настройки за видимост';

  @override
  String get hideItem => 'Скрий се';

  @override
  String get showItem => 'Покажи';

  @override
  String get spoilerProtection => 'Защита на спойлера';

  @override
  String get visibleAfterChapter => 'Вижда се след глава';

  @override
  String get worldStats => 'Световна статистика';

  @override
  String get hiddenItems => 'Скрити предмети';

  @override
  String get visibleItems => 'Видими елементи';

  @override
  String get exploreWorld => 'Изследвайте света';

  @override
  String get worldBuilding => 'Изграждане на света';

  @override
  String get noContentYet => 'Все още няма добавено съдържание.';

  @override
  String get writeToCreateStory => 'Пишете, за да създадете история';

  @override
  String get recordToCreateStory => 'Запишете, за да създадете история';

  @override
  String get voiceNoteManagementDesc =>
      'Към вашата история има прикачена гласова бележка. Какво бихте искали да правите?';

  @override
  String get draftAutoLoaded => 'Черновата се зарежда автоматично';

  @override
  String get draftFound => 'Намерена чернова';

  @override
  String get draftRestoreQuestion =>
      'Имате незаписана чернова. Искате ли да го заредите?';

  @override
  String get noDelete => 'Не, Изтрий';

  @override
  String get yesLoad => 'Да, Заредете';

  @override
  String get selectHint => 'Изберете...';

  @override
  String get currentMembers => 'Настоящи членове';

  @override
  String get charactersCount => 'брой символи';

  @override
  String get wordCountLabel => 'брои Думи';

  @override
  String get overview => 'Преглед';

  @override
  String get analytics => 'Анализ';

  @override
  String get quickLook => 'Бърз поглед';

  @override
  String get likesNoun => 'Харесвания';

  @override
  String get commentsNoun => 'Коментари';

  @override
  String get libraryNoun => 'Библиотека';

  @override
  String get authorNoteTab => 'Бележка на автора';

  @override
  String get storyTip => 'Съвет за историята';

  @override
  String get dashboardAuthorNoteDesc =>
      'Уверете се, че корицата ви е с високо качество. Читателите кликват върху атрактивни корици с 40% повече.';

  @override
  String get formatInteractive => 'Интерактивна история';

  @override
  String get formatStandard => 'Стандартен';

  @override
  String get interactiveStoryDesc =>
      'Създайте интерактивна фикция с разклонени пътеки и различни окончания въз основа на избора на читателя.';

  @override
  String get standardStoryDesc =>
      'Традиционно линейно четене, написано глава по глава.';

  @override
  String get nodes => 'Възли';

  @override
  String get roadmap => 'Пътна карта';

  @override
  String get howToWriteInteractive => 'Как да напишем интерактивна история?';

  @override
  String get howToWriteStep1Title => 'Създайте начален възел';

  @override
  String get howToWriteStep1Desc =>
      'Първият възел, който добавите, става входна точка на историята.';

  @override
  String get howToWriteStep2Title => 'Напишете текст на историята';

  @override
  String get howToWriteStep2Desc =>
      'Напишете абзаците, които читателят ще види вътре във възела.';

  @override
  String get howToWriteStep3Title => 'Добавете опции за решение';

  @override
  String get howToWriteStep3Desc =>
      'Добавете бутони като „Отиди наляво“, „Отиди надясно“ за четеца.';

  @override
  String get howToWriteStep4Title => 'Свържете възлите заедно';

  @override
  String get howToWriteStep4Desc => 'Изберете до кой възел води всяко решение.';

  @override
  String get howToWriteStep5Title => 'Задайте крайни точки';

  @override
  String get howToWriteStep5Desc =>
      'Маркирайте възлите, където историята завършва като „Крайна точка“.';

  @override
  String get gotItClose => 'Разбрах, затвори';

  @override
  String get totalNodes => 'Общо възли';

  @override
  String get endPoints => 'Крайни точки';

  @override
  String get noChoiceNodes => 'Без избор';

  @override
  String get unlinkedOptions => 'Без връзка';

  @override
  String get fullyLinked => 'Напълно свързан';

  @override
  String get missingLink => 'Липсваща връзка';

  @override
  String get noOptions => 'Няма опции';

  @override
  String get endNode => 'Краен възел';

  @override
  String get unlinked => 'Без връзка';

  @override
  String get notSet => 'Не е зададено';

  @override
  String nodeOptions(int count) {
    return 'Опции: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Сигурни ли сте, че искате да изтриете този възел и свързаните с него опции?';

  @override
  String get treeStartNode => 'Стартирайте възела';

  @override
  String get treeNormalNode => 'Редовен възел';

  @override
  String get treeEndNode => 'Краен възел';

  @override
  String get treeWarning => 'Липсва/Грешка';

  @override
  String routeTo(String target) {
    return 'Цел: $target';
  }

  @override
  String get nodeEditor => 'Редактор на възли';

  @override
  String get addNode => 'Добавете нов възел';

  @override
  String get editNode => 'Редактиране на възел';

  @override
  String get nodeTitle => 'Заглавие на възел';

  @override
  String get nodeContent => 'Съдържание на историята';

  @override
  String get nodeTitleHint => 'Пример: Тъмната гора';

  @override
  String get nodeContentHint =>
      'Какво се случва в тази част от историята? Опишете сцената...';

  @override
  String get nodeIsEnd => 'Това КРАЙНА точка ли е?';

  @override
  String get nodeIsEndDesc =>
      'Ако е избрано, не се дават опции и историята свършва тук.';

  @override
  String get options => 'Опции';

  @override
  String get addOption => 'Добавяне на опция';

  @override
  String get optionTextHint => 'Пример: Отидете по-навътре в гората';

  @override
  String get targetNodeNotSet => 'Целевият възел не е зададен';

  @override
  String targetNodeSet(String target) {
    return 'Цел: $target';
  }

  @override
  String get selectTargetNode => 'Изберете Целеви възел';

  @override
  String get nodeStartStart => 'Започнете отначало';

  @override
  String nodeTransitions(int count) {
    return 'Стъпка $count';
  }

  @override
  String get decisionRequired => 'Изисква се решение:';

  @override
  String get noOptionForReader => 'Тук няма добавени опции за четеца.';

  @override
  String get optionNotLinked =>
      'Тази опция все още не е свързана с нито един възел!';

  @override
  String get storyEnd => 'КРАЯТ';

  @override
  String storyEndSteps(int count) {
    return 'Стигнахте до този край за $count стъпки!';
  }

  @override
  String get storyEndChoices => 'Вашият избор ви доведе до този край.';

  @override
  String get playAgainDiff => 'Играйте отново с различни възможности за избор';

  @override
  String get badgeInteractive => 'ИНТЕРАКТИВЕН';

  @override
  String get badgeDuet => 'ДУЕТ';

  @override
  String get badgeAudioBook => 'АУДИОКНИГА';

  @override
  String get likeLoginRequired => 'Трябва да влезете, за да харесате.';

  @override
  String get giftLoginRequired => 'Трябва да влезете, за да изпратите подарък.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Монети, изпратени до автора! Благодаря ви 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Неуспешно изпращане на подарък: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Възникна грешка: $error';
  }

  @override
  String get targetNodeNotFound => 'Целевият възел не е намерен.';

  @override
  String get noDataFound => 'Няма намерени данни.';

  @override
  String get goBack => 'Върни се назад';

  @override
  String welcomeUser(String name) {
    return 'Добре дошла, $name';
  }

  @override
  String get writeJourneyReady =>
      'Какво можете да направите днес по пътя си на авторство?';

  @override
  String get coAuthors => 'Съавтори';

  @override
  String get addCoAuthor => 'Добавете';

  @override
  String get noCoAuthorsYet => 'Все още няма съавтори.';

  @override
  String get searchUserHint => 'Търсене с потребителско име...';

  @override
  String get coAuthorInviteTitle => 'Покана за съавтор';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName ви добави като съавтор на историята \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Неназована история';

  @override
  String get anonymousWriter => 'Писател';

  @override
  String currentlyEditing(String name) {
    return 'В момента се редактира: $name';
  }

  @override
  String get unnamedCoAuthor => 'Съавтор';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Препоръчваме да оставите поне 3 безплатни глави за Codex Originals. Ако читателите харесат първите глави, те ще искат да купят останалата част от историята.';

  @override
  String get swipeUpForNextCody => 'Плъзнете нагоре за следващия Cody\'s';

  @override
  String get featuresSection => 'ХАРАКТЕРИСТИКИ';

  @override
  String get codexWrapped => 'Опакован кодекс';

  @override
  String get codexWrappedDesc => 'Вашето годишно резюме на четенето';

  @override
  String get readingChallenges => 'Предизвикателства при четене';

  @override
  String get readingChallengesDesc => 'Поставете си цели за четене';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc => 'Проследявайте ежедневния си навик за писане';

  @override
  String get bookClubs => 'Книжни клубове';

  @override
  String get bookClubsDesc => 'Прочетете и обсъдете заедно';

  @override
  String get writingMarathon => 'Писателски маратон';

  @override
  String get writingMarathonDesc => 'Събития в стил NaNoWriMo';

  @override
  String get wrappedLoading => 'Обобщавайки вашата година...';

  @override
  String get wrappedNoData => 'Все още няма достатъчно данни';

  @override
  String get wrappedNoDataDesc =>
      'Продължете да четете и пишете, за да отключите вашия Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Плъзнете';

  @override
  String wrappedYourYear(int year) {
    return '$year Беше вашата година!';
  }

  @override
  String get wrappedStoriesRead => 'прочетени истории';

  @override
  String get wrappedTopGenre => 'Топ жанр';

  @override
  String get wrappedTopGenreDesc => 'Жанрът, който открадна сърцето ви';

  @override
  String get wrappedReadingTime => 'Общо време за четене';

  @override
  String get wrappedReadingTimeDesc => 'часове, прекарани в гмуркане в истории';

  @override
  String get wrappedWordsRead => 'Маратон на думите';

  @override
  String get wrappedWordsReadDesc => 'прочетени думи';

  @override
  String get wrappedWriterSoul => 'Душата на писателя';

  @override
  String get wrappedWriterSoulDesc => 'написани думи';

  @override
  String wrappedPercentile(int percentile) {
    return 'Вие сте в топ $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Сред читателите на Codex';

  @override
  String get wrappedLongestStreak => 'Най-дългата серия';

  @override
  String get wrappedLongestStreakDesc =>
      'последователни дни за писане — страхотно!';

  @override
  String get quizTitle => 'Кой герой си ти?';

  @override
  String get quizDesc => 'Направете теста за личността!';

  @override
  String get quizYouAre => 'ти си...';

  @override
  String quizShareText(String name) {
    return 'Имам $name! Кой герой си ти? #Кодекс';
  }

  @override
  String get quizChatBtn => 'Чат';

  @override
  String get quoteStudioTitle => 'Картичка с цитат';

  @override
  String get quoteStudioShareBtn => 'Споделете';

  @override
  String get quoteCardTitle => 'Картичка с цитат';

  @override
  String get quoteShare => 'Споделете';

  @override
  String get challengesTitle => 'Предизвикателства при четене';

  @override
  String get challengesEmpty => 'Все още няма поставени цели';

  @override
  String get challengesEmptyDesc =>
      'Поставете цели за четене, за да повишите мотивацията си!';

  @override
  String get challengesAddGoal => 'Добавяне на цел';

  @override
  String get challengesPickGoal => 'Изберете цел';

  @override
  String get challengesSetTarget => 'Задайте целта си';

  @override
  String challengesGoalSet(int target) {
    return 'Поставена цел: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Цел за четене';
  }

  @override
  String get challengeGenreExplorer => 'Изследовател на жанрове';

  @override
  String get challengeNewAuthors => 'Ново авторско откритие';

  @override
  String get challengeReadingMarathon => 'Маратон на четенето';

  @override
  String get challengeChapterHunter => 'Ловец на глави';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'дни подред';

  @override
  String streakLongest(int days) {
    return 'Най-дълъг: $days дни';
  }

  @override
  String get streakCalendar => 'Календар за писане';

  @override
  String get streakDailyGoal => 'Дневна цел';

  @override
  String get streakRecordStreak => 'Рекордна серия';

  @override
  String get streakFreezing => 'Стрейк замръзва!';

  @override
  String get streakFreezingDesc =>
      'Не сте писали днес. Спасете своята серия за 10 монети!';

  @override
  String get streakRescue => 'спасяване';

  @override
  String get streakRescued => 'Стрийк спасен! 🔥';

  @override
  String get streakNotEnoughCoins => 'Няма достатъчно монети';

  @override
  String get streakLessLabel => 'По-малко';

  @override
  String get streakMoreLabel => 'повече';

  @override
  String get streakWords => 'Думи';

  @override
  String get bookClubTitle => 'Книжни клубове';

  @override
  String get bookClubDiscover => 'Открийте';

  @override
  String get bookClubMine => 'Моите клубове';

  @override
  String get bookClubCreate => 'Създайте клуб';

  @override
  String get bookClubJoin => 'Присъединете се';

  @override
  String get bookClubJoined => 'Присъедини се към клуба! 🎉';

  @override
  String get bookClubCreated => 'Клубът е създаден! 🎉';

  @override
  String get bookClubNoClubs => 'Все още няма клубове. Създайте първия!';

  @override
  String get bookClubNoJoined =>
      'Все още не сте се присъединили към нито един клуб';

  @override
  String get bookClubName => 'Име на клуба';

  @override
  String get bookClubDescription => 'Описание';

  @override
  String get bookClubStoryId => 'ID на историята (по избор)';

  @override
  String bookClubMembers(int count) {
    return '$count членове';
  }

  @override
  String get liveReadingTitle => 'Четене на живо';

  @override
  String get liveLabel => 'НА ЖИВО';

  @override
  String get liveListeners => 'слушатели';

  @override
  String get liveYouAreReading => 'Вие четете';

  @override
  String get liveYouAreListening => 'Слушане';

  @override
  String get liveReading => 'Вие четете';

  @override
  String get liveListening => 'Слушане';

  @override
  String get liveWriteMsg => 'Напиши съобщение...';

  @override
  String get liveChatHint => 'Въведете съобщение...';

  @override
  String get liveSessionEnded => 'Сесията приключи';

  @override
  String get betaReaderTitle => 'Изберете бета четци';

  @override
  String get betaReaderInfo =>
      'Избрани читатели могат да четат и коментират главата, преди да бъде публикувана. Можете да изберете до 5 души.';

  @override
  String betaReaderSend(int count) {
    return 'Изпрати ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Изпратено до $count бета читатели! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Няма намерени последователи';

  @override
  String get betaInviteTitle => '📝 Покана за четене на бета версия';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Поканени сте да прочетете „$storyTitle“ — $storyTitle преди да бъде публикувано!';
  }

  @override
  String get marathonTitle => 'Писателски маратон';

  @override
  String get marathonStyle => 'Стил NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Активни събития';

  @override
  String get marathonLeaderboard => '🏆 Класация';

  @override
  String get marathonNoEvents => 'В момента няма активни събития';

  @override
  String get marathonComingSoon => 'Големият маратон започва през ноември!';

  @override
  String get marathonJoin => 'Присъединете се';

  @override
  String marathonTargetWords(int target) {
    return 'Цел: $target думи';
  }

  @override
  String get marathonJoined => 'Вие се присъединихте към маратона! ✍️';

  @override
  String get marathonWords => 'думи';

  @override
  String marathonTarget(int count) {
    return 'Цел: $count думи';
  }

  @override
  String marathonWordCount(int count) {
    return '$count думи';
  }

  @override
  String get giftChapterTitle => '🎁 Подарък за епизод!';

  @override
  String get giftChapterPrice => 'За 5 монети';

  @override
  String get giftSearchUser => 'Търсене на потребител...';

  @override
  String get giftSendBtn => 'Изпратете 🎁';

  @override
  String get giftNotEnoughCoins => 'Няма достатъчно монети';

  @override
  String get giftAlreadyOwned => 'Този потребител вече притежава тази глава';

  @override
  String get giftNotifTitle => '🎁 Подарък за глава!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender ви подари главата \"$sender\"!';
  }

  @override
  String get audioComments => 'Аудио коментари';

  @override
  String get audioCommentsRecord => 'Записвайте';

  @override
  String get audioCommentsStop => 'Спрете';

  @override
  String get audioCommentsEmpty =>
      'Все още няма аудио коментари. Бъдете първи! 🎙️';

  @override
  String get audioCommentAdded => 'Добавен е аудио коментар!';

  @override
  String get spoilerLabel => '⚠️ Спойлер — Докоснете, за да разкриете';

  @override
  String purchaseBuyAll(int price) {
    return 'Купете всички ($price монети)';
  }

  @override
  String get purchaseBuyAllDesc => 'Отключете всички глави наведнъж';

  @override
  String get purchaseBuyAllTitle => 'Купете всички глави';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Да отключите всички глави за $price монети? (20% отстъпка!)';
  }

  @override
  String get purchaseBuyBtn => 'КУПЕТЕ';

  @override
  String get purchaseSuccess => 'Всички глави са отключени! 🎉';

  @override
  String get pdfExportTitle => 'Изтеглете като PDF';

  @override
  String get pdfExportDesc => 'Прочетете историята офлайн';

  @override
  String get pdfGenerating => 'Генериране на PDF...';

  @override
  String get pdfGenerateError => 'Не може да се генерира PDF';

  @override
  String get voiceMappingTitle => 'Гласово картографиране';

  @override
  String get voiceMappingSave => 'Запазване';

  @override
  String get voiceMappingInfo =>
      'Изберете различен глас за всеки знак. По време на четене на TTS диалозите ще се четат с картирания глас.';

  @override
  String get voiceMappingSaved => 'Гласовите съпоставки са запазени! 🎙️';

  @override
  String get voiceMappingNarrator => 'Разказвач';

  @override
  String get fanficLabel => 'Фен фантастика';

  @override
  String get fanficOriginalStory => 'Оригинална история';

  @override
  String get fanficBadge => 'ФЕН ФИКШЪН';

  @override
  String get fanficCreateLabel => 'Това фен фикшън ли е?';

  @override
  String get fanficSelectOriginal => 'Изберете оригиналната история';

  @override
  String get storyViews => 'Изгледи';

  @override
  String get storyLikes => 'Харесвания';

  @override
  String get storyStatus => 'Статус';

  @override
  String get storyCompleted => 'Завършено';

  @override
  String get storyOngoing => 'Продължава';

  @override
  String get storyCopyright => 'Авторско право';

  @override
  String get storyAllRightsReserved => 'Всички права запазени';

  @override
  String get storyTargetAudience => 'Целева аудитория';

  @override
  String get storyGeneral => 'генерал';

  @override
  String storyChapter(int num) {
    return 'Глава $num';
  }

  @override
  String get settingsLibrary => 'Библиотека';

  @override
  String get editorPicksManagement => 'Управление на избора на редактора';

  @override
  String get editorPicksAddList => 'Добавяне на списък';

  @override
  String get editorPicksCreateNew => 'Създаване на нов';

  @override
  String get editorPicksShowOnHome => 'Показване на началната страница';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Когато тази функция е изключена, изборите няма да се показват на началната страница.';

  @override
  String get editorPicksNoneYet => 'Все още няма избор на редактора';

  @override
  String get editorPicksGetStarted =>
      'Започнете с „Добавяне на списък“ или „Създаване на нов“';

  @override
  String get editorPicksUntitled => 'Без заглавие';

  @override
  String get editorPicksUnknown => 'неизвестен';

  @override
  String editorPicksStoryCount(int count) {
    return '$count истории';
  }

  @override
  String get editorPicksDeactivate => 'Деактивирайте';

  @override
  String get editorPicksActivate => 'Активирайте';

  @override
  String get editorPicksChangePriority => 'Промяна на приоритета';

  @override
  String get editorPicksEdit => 'Редактиране';

  @override
  String get editorPicksDeleteLabel => 'Изтриване';

  @override
  String get editorPicksPriorityHint => 'Приоритет (по-висок = най-висок)';

  @override
  String get editorPicksCancel => 'ОТМЕНЯНЕ';

  @override
  String get editorPicksSave => 'ЗАПАЗЕТЕ';

  @override
  String get editorPicksDeleteTitle => 'Изтриване на избор';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '„$title“ ще бъде изтрит. сигурен ли си';
  }

  @override
  String get editorPicksDeleteButton => 'ИЗТРИВАНЕ';

  @override
  String get editorPicksImportPublicLists => 'Импортиране на публични списъци';

  @override
  String get editorPicksNoPublicLists =>
      'Няма намерени публични списъци за четене';

  @override
  String get editorPicksUnnamed => 'Без име';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator истории';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '„$title“ е добавен към избора на редактора!';
  }

  @override
  String get editorPicksDefaultCurator => 'Редактори на Codex';

  @override
  String get editorPicksNewPickTitle => 'Нов избор на редактора';

  @override
  String get editorPicksTitleLabel => 'Заглавие';

  @override
  String get editorPicksTitleHint => 'За черни дни...';

  @override
  String get editorPicksCuratorLabel => 'Име на редактора';

  @override
  String get editorPicksCoverUrlLabel => 'Основен URL адрес (по избор)';

  @override
  String get editorPicksTagsLabel => 'Етикети (разделени със запетая)';

  @override
  String get editorPicksTagsHint => 'романтичен, приключенски';

  @override
  String get editorPicksCreateButton => 'СЪЗДАВАЙТЕ';

  @override
  String get editorPicksCreatedSuccess => 'Създаден е нов избор!';

  @override
  String get editorPicksEditTitle => 'Редактиране на избор';

  @override
  String get editorPicksCoverUrlShort => 'URL на корицата';

  @override
  String get editorPicksTagsShortLabel => 'Тагове (запетая)';

  @override
  String get editorPicksUpdateButton => 'АКТУАЛИЗИРАНЕ';

  @override
  String get editorPicksSectionTitle => 'Избор на редактора';

  @override
  String get storyDnaTitle => 'Вашата история ДНК';

  @override
  String get storyDnaSubtitle => 'Вашите навици за четене';

  @override
  String get writerStories => 'Истории';

  @override
  String get writerReads => 'Чете';

  @override
  String get writerFollowers => 'Последователи';

  @override
  String get searchInStories => 'Търсене в истории...';

  @override
  String get collaboratorsTab => 'Сътрудници';

  @override
  String get quickActions => 'Бързи действия';

  @override
  String get previewAction => 'Преглед';

  @override
  String get finishAction => 'Завършете';

  @override
  String get continueAction => 'Продължи';

  @override
  String get mapTab => 'Карта';

  @override
  String get relationsTab => 'Връзки';

  @override
  String get detailedAnalysis => 'Подробен анализ';

  @override
  String get analyticsSubtitle =>
      'Открийте представянето и публиката на вашата история.';

  @override
  String get editMetadata => 'Редактиране на метаданни';

  @override
  String get markAsCompleted => 'Маркирайте като завършено';

  @override
  String get markAsOngoing => 'Маркирайте като текущо';

  @override
  String get dangerZone => 'Опасна зона';

  @override
  String get deleteStoryPermanently => 'Изтриване на историята за постоянно';

  @override
  String get globalRanking => 'ГЛОБАЛНО КЛАСИРАНЕ';

  @override
  String get newAudioChapterTitle => 'Нова аудио глава';

  @override
  String get untitledStory => 'Без заглавие';

  @override
  String get anAuthor => 'Автор';

  @override
  String get tapToContinue => 'Докоснете, за да продължите';

  @override
  String get deleteDraft => 'Изтриване на чернова';

  @override
  String get deleteDraftConfirm =>
      'Сигурни ли сте, че искате да изтриете за постоянно тази чернова?';

  @override
  String get deleteAction => 'Изтриване';

  @override
  String get analysisTab => 'Анализ';

  @override
  String get notEnoughChaptersForAnalysis => 'Няма достатъчно глави за анализ.';

  @override
  String get engagementScore => 'Резултат за ангажираност';

  @override
  String get readingConsistency => 'Последователност при четене';

  @override
  String get chapterTransitionRate => 'Процент на преминаване към глава (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Управление на абонамента';

  @override
  String get mySubscribers => 'Моите абонати';

  @override
  String get mySubscribersDesc => 'Вижте вашите абонати';

  @override
  String get appearance => 'Външен вид';

  @override
  String get mySubscriptionsTitle => 'Моите абонаменти';

  @override
  String get webVersionBeta => 'УЕБ ВЕРСИЯ (БЕТА)';

  @override
  String get webServer => 'Уеб сървър';

  @override
  String webServerRunning(String url) {
    return 'Работи: $url';
  }

  @override
  String get webServerDesc =>
      'Напишете историите си от браузъра на работния плот';

  @override
  String get addressCopied => 'Адресът е копиран в клипборда!';

  @override
  String get webVersionTitle => 'Уеб версия на Codex';

  @override
  String get betaLabel => 'БЕТА';

  @override
  String get webVersionDesc =>
      'Уеб версията на Codex в момента е в бета версия и се разработва активно. Тази функция е достъпна изключително за автори, използващи приложението.';

  @override
  String get whyWebVersion => 'Защо уеб версия?';

  @override
  String get webFeature1 =>
      'Пишете удобно на голям екран — използвайте широкия екран на вашия работен плот и пълната клавиатура, за да пишете историите си много по-ефективно.';

  @override
  String get webFeature2 =>
      'Незабавна синхронизация — всичко, което пишете на телефона или в мрежата, моментално се появява на другата платформа.';

  @override
  String get webFeature3 =>
      'Професионално писане — издигнете вашето авторско изживяване на следващото ниво с по-широк редактор, усъвършенствана лента с инструменти и персонализиран за работния плот интерфейс.';

  @override
  String get connectionInfo => 'Информация за връзката';

  @override
  String get connectionDesc =>
      'Отворете адреса по-горе в браузъра на вашия компютър. Вашият телефон и компютър трябва да са в една и съща Wi-Fi мрежа.';

  @override
  String get betaWarning =>
      'Някои функции може да са ограничени по време на бета версия или може да възникнат неочаквани грешки. Поддържа 13 различни езика, но може да има липсващи преводи. Вашата обратна връзка е много ценна за нас.';

  @override
  String get okButton => 'добре';

  @override
  String get themeTitle => 'Тема';

  @override
  String get themeLight => 'светлина';

  @override
  String get themeDark => 'Тъмно';

  @override
  String get themeSystem => 'система';

  @override
  String get chooseTheme => 'Изберете тема';

  @override
  String get followDeviceSetting => 'Следвайте настройките на устройството';

  @override
  String get brightTheme => 'Ярка тема';

  @override
  String get darkThemeDesc => 'Тъмна тема';

  @override
  String get wrappedTotalReadTime => 'Общо време за четене';

  @override
  String get wrappedReadHoursDesc => 'часове, потопени в истории';

  @override
  String get wrappedWordMarathon => 'Маратон на думите';

  @override
  String get wrappedAuthorSoul => 'Авторска душа';

  @override
  String get wrappedWordsWrittenDesc => 'написани думи';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Топ $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Сред читателите на Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days дни';
  }

  @override
  String get wrappedStreakDesc => 'написа последователно — невероятно!';

  @override
  String get wrappedKeepExploring => 'Продължавайте да изследвате!';

  @override
  String get challengeYearlyBooksDesc =>
      'Колко истории ще прочетете тази година?';

  @override
  String get challengeMonthlyGenres => 'Изследовател на жанрове';

  @override
  String get challengeMonthlyGenresDesc =>
      'Прочетете истории в различни жанрове този месец';

  @override
  String get challengeNewAuthorsDesc => 'Открийте нови автори тази година';

  @override
  String get challengeReadingHours => 'Маратон на четенето';

  @override
  String get challengeReadingHoursDesc => 'Колко часа ще четете тази година?';

  @override
  String get challengeChaptersRead => 'Ловец на глави';

  @override
  String get challengeChaptersReadDesc =>
      'Колко глави ще завършите тази година?';

  @override
  String get challengeTypeTitle1 => 'Годишна цел за четене';

  @override
  String get challengeTypeTitle2 => 'Изследовател на жанрове';

  @override
  String get challengeTypeTitle3 => 'Ново авторско откритие';

  @override
  String get challengeTypeTitle4 => 'Маратон на четенето';

  @override
  String get challengeTypeTitle5 => 'Ловец на глави';

  @override
  String get challengeTypeDesc1 => 'четете истории';

  @override
  String get challengeTypeDesc2 => 'открийте различни жанрове';

  @override
  String get challengeTypeDesc3 => 'открийте нови автори';

  @override
  String get challengeTypeDesc4 => 'часове за четене';

  @override
  String get challengeTypeDesc5 => 'завърши глави';

  @override
  String get bookClubNotStarted => 'Още не е започнало';

  @override
  String get bookClubDefaultName => 'Книжен клуб';

  @override
  String get bookClubWeek1 => 'Седмица 1';

  @override
  String get challengeDefault => 'предизвикателство';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Пиша...';

  @override
  String get startChatConversation =>
      'Изпратете първото съобщение, за да започнете разговора.';

  @override
  String get chatBubblePost => 'Публикувай';

  @override
  String get chatBubblePostNotFound => 'Публикацията не е намерена';

  @override
  String get chatBubbleAnonymous => 'Анонимен';

  @override
  String get chatBubbleStory => 'История';

  @override
  String get chatBubbleRead => 'Прочетете';

  @override
  String get errorLoadingContent => 'Грешка при зареждане на съдържание.';

  @override
  String get newLikeTitle => 'Ново харесване!';

  @override
  String chapterWithNumber(int number) {
    return 'Глава $number';
  }

  @override
  String get nextChapter => 'СЛЕДВАЩА ГЛАВА';

  @override
  String get prevChapter => 'ПРЕДИШНА ГЛАВА';

  @override
  String get shareSelectedText => 'Споделете избрания текст';

  @override
  String get selectTextFirst => 'Първо изберете текст';

  @override
  String get shareAsDiscussionDescription =>
      'Споделете като публикация в дискусии';

  @override
  String get shareStoryToFriendDescription =>
      'Изпратете историята като съобщение';

  @override
  String get selectTextToShare => 'Изберете текст за споделяне';

  @override
  String get autoArrange => 'Автоматично подреждане';

  @override
  String get factionPowerInfluence => 'Стойности за сила и влияние';

  @override
  String get factionPower => 'Мощност';

  @override
  String get factionInfluence => 'Влияние';

  @override
  String get factionLeader => 'Лидер на фракция';

  @override
  String get factionLeaderRole => 'лидер';

  @override
  String get factionNoLeaderSelected => 'Няма избран лидер';

  @override
  String get factionNoLeader => 'Без лидер';

  @override
  String get factionNoMembers => 'Все още няма членове в тази фракция.';

  @override
  String factionPowerPercent(String value) {
    return 'Сила на фракцията: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Влияние: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Водач: $name';
  }

  @override
  String get factionPowerLabel => 'Мощност';

  @override
  String get factionInfluenceLabel => 'Влияние';

  @override
  String get timelineDateLabel => 'Дата / час';

  @override
  String get mapLoadError => 'Картата не можа да бъде заредена (CORS / мрежа)';

  @override
  String get mapCartographyPanel => 'КАРТОГРАФСКИ ПАНЕЛ';

  @override
  String get mapAllLocations => 'Всички местоположения';

  @override
  String get mapNoLocationsFound => 'Няма намерени местоположения.';

  @override
  String get mapPinLocationType => 'Тип местоположение';

  @override
  String get mapPinDefault => 'Стандартна точка';

  @override
  String get mapPinCastle => 'Замък / крепост';

  @override
  String get mapPinCity => 'Град/Населено място';

  @override
  String get mapPinForest => 'Гора / Регион';

  @override
  String get mapPinDungeon => 'Подземие / Изба';

  @override
  String get mapPinTemple => 'Храм / Свещена зона';

  @override
  String get relationTreeView => 'Родословно дърво';

  @override
  String get relationNetworkView => 'Релационна мрежа';

  @override
  String generationLevel(int level) {
    return 'Поколение $level';
  }

  @override
  String get spouse => 'съпруг';

  @override
  String get siblings => 'Братя и сестри';

  @override
  String get descendants => 'Потомци';

  @override
  String get ancestors => 'Предци';

  @override
  String get familyTreeTab => 'Родословно дърво';

  @override
  String get moreFamilyTrees => 'повече';

  @override
  String get createFamilyTree => 'Създайте родословно дърво';

  @override
  String get familyTreeName => 'Фамилия';

  @override
  String get familyTreeNameHint => 'напр. Семейство Кроули';

  @override
  String get addFamilyMember => 'Добавяне на член';

  @override
  String get editFamilyMember => 'Редактиране на член';

  @override
  String get memberName => 'Име';

  @override
  String get memberNameHint => 'Въведете името на лицето';

  @override
  String get relatedTo => 'Свързани с';

  @override
  String get relationLabelTitle => 'Връзка';

  @override
  String get relationLabelHint => 'напр. Син, дъщеря, съпруг, внук...';

  @override
  String get familyFounder => 'Основател на семейството';

  @override
  String get noFamilyTreesYet => 'Все още няма създадени родословни дървета.';

  @override
  String get noMembersYet =>
      'Все още няма членове в това дърво.\nЗапочнете с добавяне на основателя.';

  @override
  String get deleteFamilyTree => 'Изтриване на родословно дърво';

  @override
  String get deleteMember => 'Изтриване на член';

  @override
  String get familyTreeDeleteConfirm =>
      'Сигурни ли сте, че искате да изтриете това родословно дърво и всички негови членове?';

  @override
  String get memberDeleteConfirm =>
      'Сигурни ли сте, че искате да изтриете този член?';

  @override
  String get familyTreeCreated => 'Създадено родословно дърво.';

  @override
  String get selectNone => 'Няма (корен предшественик)';

  @override
  String get founderLabel => 'Основател';

  @override
  String get swipeUpDiscover => 'Плъзнете нагоре, за да откриете';

  @override
  String get postSaved => 'Публикацията е запазена!';

  @override
  String get postUnsaved => 'Публикацията е премахната от запазена.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Ежедневни плъзгания наляво: $count';
  }

  @override
  String get matchEveryone => 'всички';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Споделен интерес: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Споделен художествен вкус ✍️';

  @override
  String get authorCompatibility => 'Съвместимост на автора ✨';

  @override
  String get itsAMatch => 'ТОВА Е МАЧ! 🎉';

  @override
  String get icebreakerPrompt =>
      'Ледоразбивач: Попитайте ги:\n\"Какво те вдъхновява най-много, когато пишеш?\" ✍️';

  @override
  String get addBook => 'Добавяне на книга';

  @override
  String get matchProfilePreviewReason => 'Визуализация на профил ✨';

  @override
  String get profileDefaultName => 'Име';

  @override
  String get genrePsychology => 'Психология';

  @override
  String get genrePersonalGrowth => 'Личностно израстване';

  @override
  String get focusModeTitle => 'Режим на фокусиране (Pomodoro)';

  @override
  String get focusModeTooltip => 'Режим на фокусиране (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Определете времето си за четене и останете фокусирани. Ще спечелите 25 XP, когато времето изтече!';

  @override
  String get focusModeComplete =>
      'Успешно завършихте режима на фокус! Спечелихте 25 XP.';

  @override
  String get focusModeCongrats => 'честито!';

  @override
  String get focusModeClose => 'затвори';

  @override
  String get focusModePause => 'Пауза';

  @override
  String get focusModeResume => 'Резюме';

  @override
  String get focusModeStop => 'Спрете';

  @override
  String get focusModeTestLabel => '10 секунди (тестов режим)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Мин';
  }

  @override
  String get messagesTab => 'Съобщения';

  @override
  String get newDiscussion => 'НОВА ДИСКУСИЯ';

  @override
  String get filters => 'ФИЛТРИ';

  @override
  String get allPosts => 'Всички публикации';

  @override
  String get popularTopics => 'Популярни теми';

  @override
  String get myPosts => 'Моите публикации';

  @override
  String get communityFeed => 'Емисия на общността';

  @override
  String get searchDiscussionsHint => 'Търсете дискусии...';

  @override
  String get popupAnnouncements => 'Изскачащи съобщения';

  @override
  String get popupAnnouncementsDesc =>
      'Управлявайте персонализирани изскачащи прозорци за съобщения, показвани на потребителите при стартиране на приложение и уеб.';

  @override
  String get newPopupAnnouncement => 'Ново изскачащо съобщение';

  @override
  String get editPopupAnnouncement => 'Редактиране на съобщение';

  @override
  String get popupTitle => 'Заглавие на съобщението';

  @override
  String get popupMessage => 'Съобщение за съобщение';

  @override
  String get popupImageUrl => 'URL адрес на банерно изображение (по избор)';

  @override
  String get popupButtonText => 'Текст на бутона';

  @override
  String get popupActionUrl => 'Връзка към действие (URL - по избор)';

  @override
  String get popupActiveDays => 'Продължителност на дисплея';

  @override
  String get popupPlatform => 'Целева платформа';

  @override
  String get popupAllPlatforms => 'Всички платформи';

  @override
  String get popupOnlyMobile => 'Само мобилно';

  @override
  String get popupOnlyWeb => 'Само уеб';

  @override
  String get popupPublishNow => 'Публикувай сега';

  @override
  String get popupAutoTranslateAll => 'Превод на всички езици';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Успешно автоматично преведено на 13 езика! Проверете разделите за преглед.';

  @override
  String get popupPreview => 'Преглед';

  @override
  String get popupPreviewMode =>
      'Режим на визуализация (тест на администратора)';

  @override
  String get popupStatistics => 'Статистика';

  @override
  String get popupViews => 'Изгледи';

  @override
  String get popupClicks => 'Щраквания';

  @override
  String get popupCtr => 'Честота на кликване (CTR)';

  @override
  String get popupRemainingDays => 'Оставаща продължителност';

  @override
  String get popupUnlimited => 'Неограничен / Неопределен';

  @override
  String get popupResetStats => 'Нулиране на статистиката';

  @override
  String get popupDeleteConfirm =>
      'Сигурни ли сте, че искате да изтриете това съобщение?';

  @override
  String get popupResetStatsConfirm =>
      'Сигурни ли сте, че искате да нулирате статистическите броячи?';

  @override
  String get popupNoAnnouncements =>
      'Все още няма добавени изскачащи съобщения.';

  @override
  String get popupInspectNow => 'Проверете сега';

  @override
  String get subscriptionMobileOnlyNotice =>
      'За да се абонирате за автора и да получите достъп до първокласно съдържание, моля, използвайте мобилното приложение на Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Заявлението за абонамент не е одобрено или активно.';

  @override
  String get directMessages => 'Директни съобщения';

  @override
  String get selectChatToStart =>
      'Изберете разговор от списъка, за да започнете чат.';

  @override
  String get searchChats => 'Търсене в чатове или потребители...';

  @override
  String get typeYourMessage => 'Въведете съобщение...';

  @override
  String get onlineNow => 'Онлайн';

  @override
  String get adminPortal => 'Портал за администриране на Codex';

  @override
  String get adminPortalSubtitle =>
      'Цялостен център за управление на системата, съдържанието и потребителите';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Изтриване на историята';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Изпраща известия за емоджи цветя според езика на устройството на потребителите.';

  @override
  String get profilBasariylaTamamlandi => 'Профилът е завършен успешно!';

  @override
  String get yetkisizErisim => '⛔ НЕОТОРИЗИРАН ДОСТЪП';

  @override
  String get yeniHikayeBaslat => 'Започнете нова история';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Голямо изображение, което ще се появи в горната част на вашия профил. Препоръчително: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Изпратено известие за преброяване на потребители!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Тази история съдържа съдържание за възрастни.';

  @override
  String get gider => 'РАЗХОД';

  @override
  String get dugumKaydedildi => 'Възелът е запазен.';

  @override
  String get str1Bolum => '1 епизод';

  @override
  String get yeniBolumYaz => 'Напишете нова глава';

  @override
  String get hikayeYayinlansinMi => 'Да се публикува ли историята?';

  @override
  String get kanalBulunamadi => 'Каналът не е намерен.';

  @override
  String get str7Gun1Hafta => '7 дни (1 седмица)';

  @override
  String get hataNexterror => 'Грешка: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Печелене на пари, покупки и отговорности';

  @override
  String get istatistiklerSifirlandi => 'Статистиката е нулирана.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Все още няма коментари.\\nБъдете първият, който коментира!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Интелигентно превъртане без ръце';

  @override
  String get bolumBasligiYazin => 'Напишете заглавие на раздел...';

  @override
  String get hikayeyiSil1 => 'ИЗТРИВАНЕ НА ИСТОРИЯТА';

  @override
  String get bosBolumEkle => 'Добавяне на празна секция';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Не можете да изпращате подаръци на собствената си история!';

  @override
  String get ortalamaOkumaSuresi => 'СРЕДНО ВРЕМЕ ЗА ЧЕТЕНЕ';

  @override
  String get kapakFotografiGuncellendi =>
      'Снимката на корицата е актуализирана!';

  @override
  String get buHikayeIcinHediye =>
      'Функцията за изпращане на подаръци не е активна за тази история.';

  @override
  String get henuzTartismaBulunmuyor => 'Все още няма дискусии.';

  @override
  String get girisYapmalisiniz => 'Трябва да влезете.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Магьосникът е подготвил вашето приключение!';

  @override
  String get magazaUrunIdSku => 'ID на продукта в магазина (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ИЗПРАТЕТЕ ИЗВЕСТИЕ ДО ВСИЧКИ ПОТРЕБИТЕЛИ';

  @override
  String get bolumleriYonet => 'Управление на секции';

  @override
  String get girisYapmanizGerekiyor => 'Трябва да влезете';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Докато добавяте възли, пътната карта ще бъде създадена автоматично.';

  @override
  String get islemYapiliyor => 'Транзакцията се извършва...';

  @override
  String get ulkeDagilimi => '🌍 РАЗПРОСТРАНЕНИЕ В ДЪРЖАВАТА';

  @override
  String get tarihformatdatedata => 'ДАТА: _formatDate(данни[';

  @override
  String get metinKopyalandi => 'Текстът е копиран';

  @override
  String get secenekI1Orn => 'Опция i + 1 (Напр.: Преместване наляво)';

  @override
  String get profilFotografi => 'Профилна снимка';

  @override
  String get sonGuncellenen => 'Последна актуализация';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Аудио файлът е качен успешно.';

  @override
  String get buyut => 'уголемяване';

  @override
  String get hikayeBasariylaSilindi => 'Историята е изтрита успешно.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Все още няма потребителски езикови данни.';

  @override
  String get codexYoneticiKonsolu => 'Административна конзола на Codex';

  @override
  String get str30Gun1Ay => '30 дни (1 месец)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Моля, изберете изображение на канал';

  @override
  String get coinMiktari => 'СУМА МОНЕТА';

  @override
  String get siralamayiGuncelle => 'Актуализиране на класирането';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Всички права запазени.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Вашият глас е регистриран успешно! Съдбата на историята се определя.';

  @override
  String get gelir => 'ДОХОДИ';

  @override
  String get birMesajYazinGondermek =>
      'Въведете съобщение... (Enter за изпращане, Shift+Enter за нов ред)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Управлявайте сигурността на вашия акаунт и потребителските предпочитания.';

  @override
  String get profilFotografiGuncellendi =>
      'Снимката на профила е актуализирана!';

  @override
  String get profiliGor => 'Вижте Профил';

  @override
  String get gelismisOzellikler => 'РАЗШИРЕНИ ХАРАКТЕРИСТИКИ';

  @override
  String get sekmeBulunamadi => 'Разделът не е намерен';

  @override
  String get appleGirisHatasiE => 'Грешка при влизане в Apple: д';

  @override
  String get profiliGoruntule => 'Преглед на профил';

  @override
  String get detayIcinTikla => 'Кликнете за подробности';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Включете/изключете AI функциите за всички потребители.';

  @override
  String get str1BuradanBasla => '1. ЗАПОЧНЕТЕ ТУК';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Сигурни ли сте, че искате да излезете от акаунта си?';

  @override
  String get ornekAlintiEkle => '🎲 Добавете примерна оферта';

  @override
  String get str3Gun => '3 дни';

  @override
  String get hikayeDallanmaHaritasi => 'Карта за разклоняване на историята';

  @override
  String get enCokOkunan10 => 'Топ 10 на най-четените истории';

  @override
  String get yazarVeyaKullaniciAra => 'Търсене на автор или потребител...';

  @override
  String get buyuMaceraOkulVe =>
      'Магия, приключения, училище и потапящи вселени';

  @override
  String get ornCodex32Buyuk => 'Пример: Основна актуализация на Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Създайте и монтирайте нов дял';

  @override
  String get otomatikTaslakOlusturur => 'Автоматично създава чернови';

  @override
  String get yorumunuzuYazin => 'Напишете своя коментар...';

  @override
  String get lutfenBirHikayeSecin => 'Моля, изберете история.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Публикувайте като платена история';

  @override
  String get degistir => 'промяна';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Изпратено известие за преброяване на потребители на езици [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Няма намерени файлове за възпроизвеждане';

  @override
  String get yoneticiPaneliniAc => 'Отворете административния панел';

  @override
  String get siralama => 'Аранжировка';

  @override
  String get henuzMesajinizYok => 'Все още нямате съобщения';

  @override
  String get str10801620Onerilir => 'Препоръчва се 1080×1620';

  @override
  String get okumaHizi => 'Скорост на четене';

  @override
  String get lutfenEnAzBir =>
      'Моля, попълнете заглавието и текста на съобщението на поне един език.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Реферална връзка (URL - общ за всички езици)';

  @override
  String get str14Gun2Hafta => '14 дни (2 седмици)';

  @override
  String get str10Bolum => '10 епизода';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Все още няма данни за пола.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Правила на платформата, условия за ползване и политики за поверителност.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Кръгъл аватар, който ще се показва във вашите истории и коментари.';

  @override
  String get sehirDagilimi => '🏙️ ГРАДСКО РАЗПРОСТРАНЕНИЕ';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Изпраща известие до всички потребители.';

  @override
  String get tumHayaletVerileriSiler =>
      'Изтрива всички призрачни данни и синхронизира броячите с реални данни.';

  @override
  String get altin => 'злато';

  @override
  String get enCokBegenilen => 'Най-харесвани';

  @override
  String get magazaUrunId => 'ID НА ПРОДУКТА НА МАГАЗИНА';

  @override
  String get enFazla2Secenek => 'Максимум 2 варианта';

  @override
  String get kisaBirAltNot =>
      'Можете да добавите кратка бележка под линия или контекст.';

  @override
  String get kapakResmiSec => 'Изберете изображение на корицата';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Текст на съобщението, който ще се показва на потребителите...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Сигурни ли сте, че искате да изтриете този раздел? Това действие не може да бъде отменено.';

  @override
  String get nasilYapilir => 'Как да?';

  @override
  String get dileOzelBildirim => 'СЪОБЩЕНИЕ ЗА КОНКРЕТЕН ЕЗИК';

  @override
  String get fotografYuklenemediE => 'Неуспешно зареждане на снимка: д';

  @override
  String get yeniBolumOlusturulduVe =>
      'Създаден и свързан нов раздел: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Все още няма изпратени съобщения до канала.';

  @override
  String get ozelBirArkaPlan =>
      'Качете персонализирана фонова снимка или персонализирайте цветови градиенти.';

  @override
  String get yeniDuyuru => 'НОВА ОБЯВА';

  @override
  String get str90Gun3Ay => '90 дни (3 месеца)';

  @override
  String get duyuruSilindi => 'Обявата е изтрита.';

  @override
  String get hataSnapshoterror => 'Грешка: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Коментарът не можа да бъде изпратен.';

  @override
  String get duyuruyuSil => 'Изтриване на обявата';

  @override
  String get buHikayeyeIlkYorumu =>
      'Бъдете първият, който коментира тази история!';

  @override
  String get ilkBolumuYaz => 'Напишете първата глава';

  @override
  String get gelismisDuzenleyici => 'Разширен редактор';

  @override
  String get bildirimIcerigi => 'Съдържание на известието';

  @override
  String get bolumBasligi => 'Заглавие на раздел...';

  @override
  String get buHikayeninTelifHaklari =>
      'Авторските права върху тази история принадлежат на мен.';

  @override
  String get coinMiktari1 => 'Количество монети';

  @override
  String get sesEslemeleriKaydedildi => 'Записани са гласови съвпадения!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Бележка на автора / описание (по избор)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Печелете пари от творбите си, увеличете статута си на автор и участвайте в събития.';

  @override
  String get enCokOkunan => 'Най-четени';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Многоезично изскачащо съобщение, публикувано успешно!';

  @override
  String get sesliOkumaTts => 'Четене на глас (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Преглед (тест)';

  @override
  String get ceviriHatasiE => 'Грешка в превода: д';

  @override
  String get hataE => 'Грешка: д';

  @override
  String get sesDosyasiSecilirkenHata => 'Грешка при избора на аудио файл: д';

  @override
  String get konumAlinamadiE => 'Неуспешно получаване на местоположение: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Ремонтите запазват данни за последователност.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Успешно доставено на всички потребители.';

  @override
  String get anaSayfayaDon => 'Върнете се към началната страница';

  @override
  String get yeniSohbetBaslat => 'Започнете нов чат';

  @override
  String get satis => 'ПРОДАЖБИ';

  @override
  String get vazgec => 'Отказ';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Напишете пронизително изречение или цитат, които ще привлекат вниманието на читателите.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Надстройте за изживяване без реклами, ексклузивни епизоди и още.';

  @override
  String get koleksiyonAdi => 'Име на колекцията...';

  @override
  String get yeniYorum => 'Нов коментар';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Вашата история ще стане видима за читателите. Искате ли да продължите?';

  @override
  String get kucult => 'намалявам';

  @override
  String get sistemOnarildiResult => '✅ Системата е поправена: резултат [';

  @override
  String get topluSistemMesaji => 'Групово системно съобщение';

  @override
  String get str365Gun1Yil => '365 дни (1 година)';

  @override
  String get burasiHenuzBaglanmadi => 'Това място все още не е свързано!';

  @override
  String get dileOzelTopluBildirim => 'Групово известие, специфично за езика';

  @override
  String get mesajIcerigi => 'Съдържание на съобщението';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Епизоди, които можете да слушате от майстори на гласови актьори';

  @override
  String get ayarlarYakindaEklenecek => 'Настройките ще бъдат добавени скоро';

  @override
  String get simdiYukselt => 'НАДГРЕЙДАЙ СЕГА';

  @override
  String get yorumBegenisi => 'Харесвания на коментари';

  @override
  String get oynatmaHatasiE => 'Грешка при възпроизвеждане: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL адрес на изображение/банер (по избор – често)';

  @override
  String get hemenBaslayalim => 'Нека да започнем сега!';

  @override
  String get gecersizGorselUrl => '⚠️ Невалиден URL адрес на изображението';

  @override
  String get ileri => 'Напред';

  @override
  String get gumus => 'Сребро';

  @override
  String get yazarlar => 'автори';

  @override
  String get siteyeDon => 'Връщане към сайта';

  @override
  String get destekYaniti => 'Отговор на поддръжката';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Споделете цитати в емисията за откриване';

  @override
  String get str1HikayeBaglantisiIstege => '1. Връзка към историята (по избор)';

  @override
  String get usernameStreakGunSeri =>
      '@потребителско име • 🔥 сериен ден • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Подновява се автоматично всеки месец';

  @override
  String get ornIncele => 'Пример: преглед';

  @override
  String get yetiskinIcerik18 => 'Съдържание за възрастни (18+)';

  @override
  String get yorumunuzGonderildi => 'Вашият коментар е изпратен!';

  @override
  String get baskaBirHikayedenIlham => 'Вдъхновен от друга история';

  @override
  String get baslikVeIcerikBos =>
      'Заглавието и съдържанието не могат да бъдат празни!';

  @override
  String get lutfenOnceBirDilde =>
      'Моля, първо напишете заглавието и съобщението на един език, след това автоматично преведете.';

  @override
  String get herkeseGonder => 'ИЗПРАТИ ДО ВСИЧКИ';

  @override
  String get kapakFotografi => 'Снимка на корицата';

  @override
  String get cikar => 'ЛИХВИ';

  @override
  String get henuzYasVerisiBulunmuyor => 'Все още няма данни за възрастта.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Заглавие (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Моля, въведете цитат или текст на закачка.';

  @override
  String get mesajiniz => 'Вашето съобщение...';

  @override
  String get hataOlustuE => 'Възникна грешка: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Известията се изпращат...';

  @override
  String get yalnizcaCodex => 'Само Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Историите, за които общността чете и говори най-много';

  @override
  String get ortakliktanCikar => 'Изход от партньорството';

  @override
  String get bolumKaydedildi => 'Епизодът е записан';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Достъп до системно администриране, модериране, финанси и инструменти за представяне.';

  @override
  String get alintilandi => 'Цитирано';

  @override
  String get dahaFazlaGor => 'Вижте повече';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Започнете със съветника (въведение + 2 края)';

  @override
  String get str1Gun => '1 ден';

  @override
  String get gorselGonder => 'Изпратете изображение';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'НЯМА ИЗЧАКВАЩИ ЗАЯВКИ ЗА АБОНАМЕНТ.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Аудио истории и разкази';

  @override
  String get bolumSilindi => 'Секцията е изтрита';

  @override
  String get ornHarikaHaber => 'Пример: Страхотни новини! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Опишете подробно историята си и я споделете със света';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Откривайте, пишете и споделяйте своите истории.';

  @override
  String get hikayeyiGoruntule => 'Вижте историята';

  @override
  String get bildirimBasligi => 'Заглавие на известието';

  @override
  String get ornYeniBolumYayinlandi =>
      'Пример: Новият епизод е пуснат, прочетете го сега! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Нови блестящи писатели на общността';

  @override
  String get silinecek => 'Ще бъдат изтрити';

  @override
  String get buPaneleErismekIcin =>
      'Трябва да влезете за достъп до този панел.';

  @override
  String get str2AlintiTeaserMetni => '2. Текст за цитат и закачка';

  @override
  String get henuzAktifOkurVerisi => 'Все още няма активни данни за читатели.';

  @override
  String get tirnakIcineAl => '❝ Оградете го в кавички';

  @override
  String get ornBolum4 => 'Пример: Глава 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Актуализирано многоезично съобщение!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ брой актуализирани потребители, поправен липсващ профил!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Скрити перли с високи резултати, чакащи да бъдат открити';

  @override
  String get fiyat => 'ЦЕНА (\\)';

  @override
  String get kirpBitisSil => 'Край на изрязване (Изтриване)';

  @override
  String get kapsamliSistemOnarimi => 'Цялостен ремонт на системата';

  @override
  String get romanVeyaOykuKurgusu => 'Създайте роман или разказ';

  @override
  String get str4GorselDegradeTasarimi => '4. Визуален и градиентен дизайн';

  @override
  String get henuzBolumEklenmemis => 'Все още няма добавени глави.';

  @override
  String get lutfenBirAlintiVeya1 => 'Моля, напишете цитат или резюме.';

  @override
  String get teaserPaylas => 'Споделете тийзър';

  @override
  String get monetizationAndResponsibilities =>
      'Печелене на пари, покупки и отговорности';

  @override
  String get voiceMappingsSaved => 'Записани са гласови съвпадения!';

  @override
  String get storyLinkOptional => '1. Връзка към историята (по избор)';

  @override
  String get quoteTeaserTextTitle => '2. Текст за цитат и закачка';

  @override
  String get writeCatchySentenceOrQuote =>
      'Напишете пронизително изречение или цитат, които ще привлекат вниманието на читателите.';

  @override
  String get authorNoteOptional => '3. Бележка на автора / описание (по избор)';

  @override
  String get addShortNoteOrContext =>
      'Можете да добавите кратка бележка под линия или контекст.';

  @override
  String get imageAndGradientDesign => '4. Визуален и градиентен дизайн';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Качете персонализирана фонова снимка или персонализирайте цветови градиенти.';

  @override
  String get copyrightBelongsToMe =>
      'Авторските права върху тази история принадлежат на мен.';

  @override
  String get matureContent18 => 'Съдържание за възрастни (18+)';

  @override
  String get storyContainsMatureContent =>
      'Тази история съдържа съдържание за възрастни.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Ексклузивни серии, които можете да прочетете само в Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Историите, за които общността чете и говори най-много';

  @override
  String get top10ReadStories => 'Топ 10 на най-четените истории';

  @override
  String get audioStoriesAndNarrations => '🎙️ Аудио истории и разкази';

  @override
  String get episodesNarratedByMasters =>
      'Епизоди, които можете да слушате от майстори на гласови актьори';

  @override
  String get magicAdventureSchoolUniverses =>
      'Магия, приключения, училище и потапящи вселени';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Нови блестящи писатели на общността';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Скрити перли с високи резултати, чакащи да бъдат открити';

  @override
  String get manageAccountSecurityPreferences =>
      'Управлявайте сигурността на вашия акаунт и потребителските предпочитания.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Печелете пари от творбите си, увеличете статута си на автор и участвайте в събития.';

  @override
  String get platformRulesTermsPrivacy =>
      'Правила на платформата, условия за ползване и политики за поверителност.';

  @override
  String get accessAdminToolsAndFinance =>
      'Достъп до системно администриране, модериране, финанси и инструменти за представяне.';

  @override
  String get startNewStory => 'Започнете нова история';

  @override
  String get createNovelOrStoryPlot => 'Създайте роман или разказ';

  @override
  String get shareQuoteInExploreFeed =>
      'Споделете цитати в емисията за откриване';

  @override
  String get supportReply => 'Отговор на поддръжката';

  @override
  String get invalidImageUrlWarning =>
      '⚠️ Невалиден URL адрес на изображението';

  @override
  String get incomeHeader => 'ДОХОДИ';

  @override
  String get expenseHeader => 'ВЪРВИ';

  @override
  String get salesHeader => 'РАЗПРОДАЖБА';

  @override
  String get bulkSystemMessage => 'Групово системно съобщение';

  @override
  String get sendsNotificationToAllUsers =>
      'Изпраща известие до всички потребители.';

  @override
  String get languageSpecificBulkNotification =>
      'Групово известие, специфично за езика';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Изпраща известия за емоджи цветя според езика на устройството на потребителите.';

  @override
  String get updateRankings => 'Актуализиране на класирането';

  @override
  String get repairsRecordOrderData =>
      'Ремонтите запазват данни за последователност.';

  @override
  String get comprehensiveSystemRepair => 'Цялостен ремонт на системата';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Изтрива всички призрачни данни и синхронизира броячите с реални данни.';

  @override
  String get coverPhotoLabel => 'Снимка на корицата';

  @override
  String get coverPhotoDesc =>
      'Голямо изображение, което ще се появи в горната част на вашия профил. Препоръчително: 1500x500px';

  @override
  String get profilePhotoLabel => 'Профилна снимка';

  @override
  String get profilePhotoDesc =>
      'Кръгъл аватар, който ще се показва във вашите истории и коментари.';

  @override
  String get silverTier => 'сребро';

  @override
  String get goldTier => 'злато';

  @override
  String get payAction => 'ПЛАЩАНЕ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Това действие не може да бъде отменено. Вашата история, нейните глави и герои са напълно изтрити.';

  @override
  String get sendAction => 'ИЗПРАТИ';

  @override
  String get quotedLabel => 'Цитирано';

  @override
  String get likesLabel => 'като';

  @override
  String get commentLikesLabel => 'Харесвания на коментари';

  @override
  String get newReplyLabel => 'Нов отговор';

  @override
  String get chaptersHeader => 'РАЗДЕЛИ';

  @override
  String get appearanceHeader => 'ПРЕГЛЕД';

  @override
  String get libraryNav => 'библиотека';

  @override
  String get evetOkumaEkraninda => 'да На екрана за четене';

  @override
  String get epikDunyalar => 'Епични светове';

  @override
  String get kaldiginYerdenDevamEt => 'Продължете откъдето сте спрели';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Времето беше илюзия; Бяхме две души, изгубени в тази илюзия.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'За да редактирате настройките за ценообразуване, първо трябва да сте публикували платена оригинална творба от авторския портал.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Може да се наложи да го получите от или просто от MainScreen';

  @override
  String get sifremiUnuttum => 'Забравена парола?';

  @override
  String get kalbimeDanisirim => 'Допитвам се до сърцето си';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World е специален раздел, който ви позволява да описвате подробно вселената на дадена история. Има три раздела:\\n\\n• Герои: Профили, характеристики и взаимоотношения на героите в историята.\\n• Свят и речник: Термини, места и понятия, специфични за историята.\\n• Времева линия: Хронологичен ред на събитията в историята.\\n\\nНа страницата с подробности за историята.';

  @override
  String get tartismaCodex => 'Дискусия – Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Глава';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Грешка в значката за авторство: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'ПОКАЗАТЕЛИ ЗА ЕФЕКТИВНОСТ';

  @override
  String get hikayeDiliniSecin => 'Изберете език на историята';

  @override
  String get maceraVeKesif => 'Приключение и изследване';

  @override
  String get baglanmadi => 'Не е свързан!';

  @override
  String get islemIptalEdildi => 'Транзакцията е анулирана.';

  @override
  String get googlePlayStoreGuvenli => 'Сигурно плащане в Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Регистриран потребител';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Крайният час трябва да е преди началото!';

  @override
  String get kuslar => 'птици';

  @override
  String get ispanya => 'Испания';

  @override
  String get ctrOrani => 'Коефициент на CTR';

  @override
  String get premium => 'Премиум\\';

  @override
  String get hizliGecildi => 'БЕ БЪРЗО';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Отключете с $coinCost монети';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Добавено: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Грешка в манипулатора на фонови съобщения: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Отстъпка при групова покупка (цялата книга)';

  @override
  String get aytugCan => 'Айтуг Кан';

  @override
  String get empatiVeSefkat => 'Емпатия и състрадание';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Няма достатъчно средства или е възникнала грешка.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Направете този раздел само за вашите абонати.';

  @override
  String get codexCoinPackage => 'Пакет монети Codex';

  @override
  String get muzikZatenCaliyor => 'Музиката вече свири.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Отстраняване на грешки в ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Отчети за продажбите';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'Отидете на Профил > Настройки > Език, за да превключвате между турски, английски и други поддържани езици.';

  @override
  String get hakkimizda => 'За нас';

  @override
  String get kategori => 'Категория';

  @override
  String get guvendigimInsanlaraSorarim => 'Питам хора, на които имам доверие';

  @override
  String get kalpCarpintisi => 'Сърцебиене';

  @override
  String get sistemTemaAyarlari => 'Настройки на системата и темата';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Скорост';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Монети';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Можете да получите достъп до него с бутона.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Ако не виждате имейла във входящата си кутия, моля, проверете папката си **Спам**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.преди дниg';
  }

  @override
  String get savastaHangiSilahiSecersin => 'Кое оръжие бихте избрали в битка?';

  @override
  String get insanSesiniOnPlana => 'Извежда човешкия глас на преден план';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'За да създадете първата си история';

  @override
  String get aylikAbonelik => 'месечен абонамент';

  @override
  String get gonderiniYenidenPaylasti =>
      '] сподели повторно вашата публикация.';

  @override
  String get elaraYilmaz => 'Елара Йълмаз';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Популярна грешка в потока: $e';
  }

  @override
  String get istatistiklerPerformans => 'Статистика и производителност';

  @override
  String get butonunuKullanin => 'Използвайте бутона.';

  @override
  String get morRuya => 'Лилав сън';

  @override
  String get ruyalarindaNeGorursun => 'Какво виждаш в сънищата си?';

  @override
  String get liderBenYonetirim => 'Лидер - аз водя';

  @override
  String get studyoYankisi => 'Студио Ехо';

  @override
  String get yazarinMelekYatirimcisiOl => 'Станете ангел инвеститор на автора';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins се кредитират автоматично във вашия акаунт всеки месец.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Можете да получите достъп до вашите известия от иконата на камбанка в горната лента. Ще получавате известия за събития като нови последователи, харесвания на епизоди, коментари и съвпадения.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Започнете да пишете своите глави, като изберете един от форматите. Можете да форматирате текста си с разширения редактор на богат текст.';

  @override
  String get baskalariniKorumayaCalisirim => 'Опитвам се да защитя другите';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Все още не сте написали тази част от историята...';

  @override
  String get digerBelirtilmemis => 'Друго / Неопределено';

  @override
  String get hikayeTamamlandiMi => 'Пълна ли е историята?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Грешка при извличане на профил: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Можете да изтриете акаунта си за постоянно от Профил > Настройки > Управление на акаунт. Изисква се проверка на паролата за изтриване. Това действие е необратимо и всички ваши истории, коментари и данни ще бъдат изтрити за постоянно.';

  @override
  String get abonelikBasarili => 'Абонаментът е успешен!';

  @override
  String get esi => 'съпруга';

  @override
  String get sirlar => 'тайни';

  @override
  String get enKaliteliGorunumIcin =>
      'За най-добро качество на изгледа препоръчваме да изберете изображение със съотношение 1:1 (квадрат) и размер най-малко 1080x1080px.';

  @override
  String get rusca => '🇷🇺 Руски (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Кратко описание (синопсис / аннотация)';

  @override
  String get kalkisaSonOnSaniye =>
      'Десет секунди до излитане. Не погледнах назад, докато светът не се превърна в малка синя точка отдолу. Ние бяхме последните живи хора.';

  @override
  String get ogle => 'обяд';

  @override
  String get eserUcretlendirmesi => 'Работно ценообразуване';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays дни';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'НЕ Е СВЪРЗАН КЪМ НИКЪДЕ (Докоснете, за да изберете)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Ангел инвеститори на историята (Boss Wall)';

  @override
  String get yonetimPaneli => 'Административен панел';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Имейлът за потвърждение е изпратен отново. Моля, проверете входящата си кутия.';

  @override
  String get yeniProfilCercevenAktif => 'Вашата нова профилна рамка е активна!';

  @override
  String get karanlikOrmanaDogruKossun => 'Нека тича към тъмната гора';

  @override
  String get yasSiniri => 'Възрастова граница';

  @override
  String get kategori1 => 'КАТЕГОРИЯ *';

  @override
  String get seftali => '🍑 Праскова';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'успешен';

  @override
  String get ispanyolcaEs => 'испански (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Всички реклами са премахнати, изживяване при четене без прекъсване.';

  @override
  String get ortalamaOkunmaHikaye => 'СРЕДЕН БРОЙ ПРОЧЕТЕНИ / ИСТОРИИ';

  @override
  String get derinSulardaGecenBir => 'Борба за оцеляване в дълбоки води.';

  @override
  String get cevrimici => ') • Онлайн';

  @override
  String get gecmistenSil => 'Изтриване от историята';

  @override
  String get sosyalMedyaBaglantilar => 'Социални медии и връзки';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle е на живо! Започнете да четете сега.';
  }

  @override
  String get userProfileSynced => '👤 Потребителският профил е синхронизиран';

  @override
  String get kapakResmi => 'ИЗОБРАЖЕНИЕ НА КОРИЦАТА';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Профил - Codex';
  }

  @override
  String get yazili => 'написана';

  @override
  String get tartismaKonusu => 'Тема на дискусия';

  @override
  String get googlePlayUzerinden => 'чрез Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Слушайте от $widget.storyTitle - $widget.chapterTitle\\n$widget(_позиция):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Масова отстъпка';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'параграфи.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Заглавие на историята';

  @override
  String get hizSpeed => 'Скорост';

  @override
  String get yeniMesajYaz => 'Напишете ново съобщение';

  @override
  String get yildizTozuGunlukleri => 'Хроники на звездния прах';

  @override
  String get affederimHerkesHataYapar => 'Съжалявам, всеки прави грешки';

  @override
  String get topluBildirimGonder => 'ИЗПРАТЕТЕ МАСОВА ИНФОРМАЦИЯ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Мистериозен остров: Първа стъпка';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi =>
      'Разрешението за известяване е предоставено!';

  @override
  String get magarayaSaklan => 'скрий се в пещерата';

  @override
  String get arabic1 => 'арабски';

  @override
  String get kitapOkurArastirmaYaparim => 'Чета книги и правя проучвания.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монети / глава';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(прегледи) Прегледи';
  }

  @override
  String get earnedcoins => 'спечелени монети';

  @override
  String get birHikayeninDetaySayfasinda =>
      'На страницата с подробности на история';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Прекарвам време с приятелите си';

  @override
  String get geriBildirimlerIletisim => 'Обратна връзка и контакт';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Месечна абонаментна такса (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Грешка при изтриване на групово известие (някои може вече да са изтрити): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Можете да създадете нова история, като щракнете върху бутона. Добавете заглавие, изображение на корицата, категория, тагове и информация за героите към вашата история. Тогава';

  @override
  String get satinAlmalarGeriYukleniyor => 'Покупките се възстановяват...';

  @override
  String get bolumlerHalinde => 'в секции';

  @override
  String get okumaEkranininAltKismindaki =>
      'Можете да коментирате епизода, като щракнете върху иконата за коментар в долната част на екрана за четене. Можете също да изберете абзац в текста и да оставите вграден коментар директно към този раздел.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Грешка при синхронизиране на потребителския профил: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Грешка в статистиката на тихото синхронизиране: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Седмична класация';

  @override
  String get toplamBegeni => 'Общо харесвания';

  @override
  String get okuyucuSeviyeGruplariRpg => 'ГРУПИ НА НИВО НА ЧИТАТЕЛ (RPG)';

  @override
  String get ingilizceEn => 'английски (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'С изобретение, което промени света';

  @override
  String get mutluDonus => 'Честито завръщане';

  @override
  String get terkSayisi => 'Брой на отпадналите';

  @override
  String get karanlikSular => 'Тъмни води';

  @override
  String get studyoMikseri => 'Студиен миксер';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi => 'Историята е публикувана успешно!';

  @override
  String get zirveOdakClimax => 'ФОКУС НА ВЪРХА (КЛИМАКС)';

  @override
  String get okumayaHazirMisin => 'Готови ли сте за четене?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Добавете съавтори, с които можете да пишете или редактирате своята история.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Промените на потребителското име са ограничени. След $days можете да изберете ново име.';
  }

  @override
  String get oldumSenHangiKaraktersin => 'станах ]! Кой герой си ти? #Кодекс';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Когато стоях на последния ръб на вселената, нямаше какво да погледна назад.';

  @override
  String get kitaplar => 'КНИГИ';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Кеширан потребителски профил: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin е виртуална валута в приложението. Можете да печелите по следните начини:\\n\\n• Ежедневно влизане\\n• Четене на истории\\n• Коментиране\\n• Печелене на значки за постижения\\n• Високо класиране в класацията\\n\\nСъщо Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Можете да изпратите бакшиш за монети на автора, като щракнете върху иконата. Това е чудесен начин да подкрепите автора.';

  @override
  String get tumVerileriToplarim => 'Събирам всички данни';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match е социална функция, която ви позволява да се сравнявате с други читатели с подобни вкусове за четене. Можете да харесвате или да пропускате други потребители с подобен на Tinder интерфейс за плъзгане. Ако има взаимно харесване, ще бъдете съпоставени и можете да започнете чат директно. Можете да посочите предпочитаните от вас критерии за жанр и език с настройките на филтъра.';

  @override
  String get populer => 'ПОПУЛЯРНО';

  @override
  String get dunya => 'свят';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Все още не сте добавили решение за читател.\\nМожете да добавите максимум 2 различни начина.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Не може да се създаде AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Абонаментът се управлява чрез Google Play. Той ще се поднови автоматично, освен ако не бъде анулиран поне 24 часа преди датата на изтичане.';

  @override
  String get buyu => 'магия';

  @override
  String get yuksekOnemliBildirimler => 'Високи важни известия';

  @override
  String get isimsiz => 'Без заглавие';

  @override
  String get belcika => 'Белгия';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Цените са актуализирани успешно! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Изберете градиентен цвят';

  @override
  String get yazardanOzel => '📖 Специално от автора';

  @override
  String get ozelLinkUrlHttps =>
      'Персонализиран URL адрес на връзката (https://...)';

  @override
  String get etiketler => 'ЕТИКЕТИ';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Системата е поправена: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Веднага ще взема мерки';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Грешка при търсене на история: $e';
  }

  @override
  String get bildirim => 'уведомяване';

  @override
  String get hayattaEnOnemliDegerin => 'Коя е най-важната ви ценност в живота?';

  @override
  String get buBolumSadeceYazarin =>
      'Този раздел е ексклузивен само за абонатите на автора. Трябва да се абонирате за автора, за да го прочетете.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] отговори на коментара: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'икона в екрана за четене, за да изпратите бакшиш за монета на автора. то\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Имейлът все още не е потвърден. Моля, щракнете върху връзката във входящата си кутия.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Избройте и управлявайте потребителите, които сте блокирали.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Не можех да откъсна очи от него. Бяхме само двамата под дъжда и сякаш времето беше спряло.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio е професионален инструмент, който ви позволява да записвате вашата история с аудио. Можете да записвате аудио, да го поставяте на пауза, да добавяте маркери, да регулирате скоростта и да редактирате записа си. Записаните звуци могат да се добавят към части от вашата история като гласово разказване.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Неуспешно изпращане на имейл за нулиране:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Грешка: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Готово!';

  @override
  String get instagramKullaniciAdi => 'Потребителско име в Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar имейл също verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Съобщение, получено във фонов режим: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Грешка при създаването на чат: Няма намерени потребителски данни';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- Дата на раждане=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Просто аудио плъгинът не е намерен: $e';
  }

  @override
  String get profildekiKanalAdi => 'Име на канала в профила';

  @override
  String get yonet => 'Управлявайте';

  @override
  String get yazarAdiVeyaKullanici =>
      'Въведете име на автор или потребителско име';

  @override
  String get hikayeAyarlariMetaVerileri => 'Настройки на историята и метаданни';

  @override
  String get toplulukGundemi => 'Дневен ред на общността';

  @override
  String get userProfileSynced1 => '✅ Потребителският профил е синхронизиран';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Грешка при търсене на аргумент: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Ако историята ви е завършена, включете тази опция.';

  @override
  String countKullanici(int count, String pct) {
    return '$count потребители (%$count)';
  }

  @override
  String get caylak => 'новобранец';

  @override
  String get baslangicSecildiIlerletip => 'Старт избран. аванс';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'След като потвърдите, посочената сума ще бъде удържана от портфейла ви. Вашата подкрепа достига директно до автора!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Музикалната услуга е недостъпна - пропуснато.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Входният файл не е намерен: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Вече имате канал. Можете да създадете само един канал.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ НАЙ-АКТИВНИТЕ ПОТРЕБИТЕЛИ И ВРЕМЕ ЗА ЧЕТЕНЕ';

  @override
  String get toplamBolum => 'ОБЩ РАЗДЕЛ';

  @override
  String get emailAdresineBirDogrulama =>
      'Изпратихме връзка за потвърждение на имейл. Моля, проверете входящата си кутия (и спама) и щракнете върху връзката.';

  @override
  String get isiHaritasi => 'Топлинна карта';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'В интерактивните истории читателите определят хода на историята с изборите, които правят.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Авторите могат да конвертират част от приходите от монети от своите заключени секции в реални пари. Можете да видите своите брутни приходи, данъчни удръжки и нетни печалби на екрана на портфейла си. Можете да създадете заявка за теглене, когато достигнете минималната сума.';

  @override
  String get favoriRepligimOldu => 'Стана любимата ми линия';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Текст на съобщението ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Монети';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Прочетете хиляди оригинални истории, напишете свой собствен свят и взаимодействайте с голяма общност от читатели.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.преди минути мин';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Грешка в потребителския профил: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Каква е първата ви реакция, когато се сблъскате с опасност?';

  @override
  String get maincharacters => 'основни герои';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ РАЗПРОСТРАНЕНИЕ В ГРАДА И ДЪРЖАВАТА';

  @override
  String get deniseFrancais => 'Дениз (френски)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Достъп до всички административни инструменти, включително статистика, продажби, заявки за теглене, потвърждения на автори, витрина и системни настройки.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Думи - дипломацията е най-доброто оръжие';

  @override
  String get barisGetirenBirLider => 'Като лидер, който носи мир';

  @override
  String get abonelikBasvurulari => 'Приложения за абонамент';

  @override
  String get icerikBos => 'Съдържанието е празно...';

  @override
  String get silver => 'СРЕБРО';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'потребителски_профил_$userId';
  }

  @override
  String get finansalGelirPipeline => 'Тръбопровод за финансови приходи';

  @override
  String get emojiEkleHizliDokun => 'Добавяне на емоджи (бързо докосване):';

  @override
  String get ortalamaBegeniHikaye => 'СРЕДЕН ХАРЕСВАНИЯ / ИСТОРИИ';

  @override
  String get murdum => '🌙 Слива';

  @override
  String get epostamiDogruladim => 'Потвърдих имейла си';

  @override
  String get buEserUcretsizdirGelir =>
      'Тази работа е безплатна. За да видите статистика за приходите, трябва да направите продукта премиум / платен от панела с настройки.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Да отключите всички глави за $price монети? (20% отстъпка!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Неуспешно извличане на потребителски брояч в CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'В ПРОЦЕС НА ПРЕГЛЕД';

  @override
  String get premiumUyeliginizAktif => 'Вашето премиум членство е активно!';

  @override
  String get enPopuler => 'Най-популярни';

  @override
  String get ispremium => 'е Премиум';

  @override
  String get bizeUlasin => 'Свържете се с нас';

  @override
  String get sesiTakipEt => 'следвайте гласа';

  @override
  String get startingCharacterSession => '🤖 Стартиране на сесия с герои...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Грешка при зареждане на профил: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Можете да чатите един на един с други потребители чрез съобщения в приложението. Можете също да участвате в групови чатове, като се присъедините към канали на общността. Каналите са организирани около конкретни теми.';

  @override
  String get yeniKesifler => '✨ Нови открития';

  @override
  String get okumaAlaniGenisligi => 'Ширина на областта за четене';

  @override
  String kesfetHatasiE(Object e) {
    return 'Открийте грешка: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Таблото класира авторите според различни показатели:\\n\\n• Брой думи\\n• Брой произведения\\n• Брой четения\\n• Брой глави\\n• Резултат от рецензия\\n• Брой коментари\\n• Брой последователи\\n\\nМожете да филтрирате, като изберете различни показатели. Първите 3 потребители са специално представени на подиума.';

  @override
  String get bolumBasinaUcret => 'Цена за епизод';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays преди дни';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Станете поддръжник с Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Коментари в стил Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Предупреждение: Писането на разклонени истории изисква сериозен фокус и планиране. Това е много труден вид. Препоръчва се само за опитни писатели.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Можете да включите режима за четене на глас, като щракнете върху иконата на високоговорител в лентата с инструменти на екрана за четене. Приложението ви чете секцията на глас. Можете да регулирате скоростта и силата на звука на четене. Вашият напредък се запазва автоматично.';

  @override
  String get kategoriOlustur => 'Създаване на категория';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Премиум абонаментният продукт не е намерен';

  @override
  String get buOzellikSuAn =>
      'В момента тази функция е деактивирана от администратора.';

  @override
  String get premiumBenefits => 'Премиум ползи';

  @override
  String get katiliSimdiAnladim => 'Сега разбирам убиеца';

  @override
  String get gemiSeniFarkEtti =>
      'Корабът те забеляза! Събрахте се със семейството и дома си безопасно.';

  @override
  String get onceki => 'Предишен';

  @override
  String get satirAraligi => 'Разстояние между редовете';

  @override
  String get str0Bolum => '] ?? 0 Раздел';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Можете да актуализирате вашето потребителско име, биография, профил и снимка на корицата, като щракнете върху бутона.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Грешка при инициализация: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Покупките не можаха да бъдат възстановени: $e';
  }

  @override
  String get guncellendi => 'Актуализиран';

  @override
  String get ozetBlurb => 'РЕЗЮМЕ / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Все още няма активни или регистрирани обяви';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI ви позволява да водите базиран на AI чат с герои от историята. AI ​​моделът работи директно на вашето устройство (Codex AI 2B), не изисква интернет и вашите данни не напускат вашето устройство. Можете да получите достъп до чата с героите от страницата с подробности за историята.';

  @override
  String get gencKizEdebiyati => 'Литература за млади момичета';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Аудио раздел: $titleController.текст ($titleController)';
  }

  @override
  String get tumunuGor => 'Вижте всички >';

  @override
  String get bilgiler => 'ИНФОРМАЦИЯ';

  @override
  String get aksam => 'вечер';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Въведете вашия имейл адрес, за да получите връзка за повторно задаване на парола.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Глави ($count.дължина)';
  }

  @override
  String get bilinmiyor => 'НЕИЗВЕСТЕН';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Проучете вашата читателска аудитория, взаимодействия и диаграмата за растеж на вашата история.';

  @override
  String get kaydirarakHikayeKesfet => 'Открийте истории чрез плъзгане';

  @override
  String get dil => 'ЕЗИК *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Грешка при настройка на звука: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Теми за естетическо четене';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] коментира публикацията си: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Дигиталният свят на литературата и въображението';

  @override
  String get vitrinIcerik => 'ВИТРИНА И СЪДЪРЖАНИЕ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Аудио епизод: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'МЕНЮ ЗА УПРАВЛЕНИЕ';

  @override
  String get ozelKoleksiyonlar => 'Специални колекции';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Въведете етикет и Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Грешка при нулиране на значката: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Нова глава!';
  }

  @override
  String get characterThoughts => 'ХАРАКТЕРНИ МИСЛИ';

  @override
  String get userprofilepic => 'UserProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. ГЛАВА';
  }

  @override
  String hataOlustu(String error) {
    return 'Възникна грешка: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Дискусия - Кодекс';
  }

  @override
  String get fiyatUsd => 'Цена (\$ USD)';

  @override
  String get gunBatimi => 'залез';

  @override
  String get netKazanc => 'Нетни печалби';

  @override
  String get onceAnalizEderim => 'Първо анализирам';

  @override
  String get kapiCalma => 'Чукане на врата';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Когато всички врати бяха затворени, звездите започнаха да блестят през прозорците.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Възраст 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Проследявайте баланса си и управлявайте заявките си за плащане.';

  @override
  String get kapagiDegistir => 'Сменете капака';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Грешка при влизане в Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Грешка при запазване на целия профил: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Връщане на AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Специални предимства за абонати:';

  @override
  String get cinsiyetDagilimi => 'ПОЛОВО РАЗПРЕДЕЛЕНИЕ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Специална значка на шефа, която свети в коментарите и профила';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Грешка при отстраняване на играча: $e';
  }

  @override
  String get youCanCreateReading =>
      'Можете да създавате списъци за четене от вашия профил или секцията за изследване. Създайте тематични колекции, които да споделяте с други потребители (напр.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Грешка при зареждане на редактора: $e';
  }

  @override
  String get yazarStudyosu => 'Писателско студио';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Научете как се обработват вашите данни.';

  @override
  String get yoneticiPaneliCodex => 'Административен панел - Codex';

  @override
  String get aliciBulunamadi => 'Купувачът не е намерен';

  @override
  String get buHikayeyiVeDiger =>
      'За да прочетете тази история и други глави, моля, влезте във вашия акаунт в Codex.';

  @override
  String get hikayeSayfasindaki => '👑 На страницата с истории';

  @override
  String get epostaniziDogrulayin => 'Потвърдете своя имейл';

  @override
  String get yanitAlinamadi => 'Не е получен отговор.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Грешка при споделяне: $e';
  }

  @override
  String get abonelikAyarlariniYonet =>
      'Управление на настройките за абонамент';

  @override
  String bolumI1(Object i) {
    return 'Раздел $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Механизмът за чат не успя да стартира. Моля, опитайте отново, като затворите и отворите приложението.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Отстраняване на грешки в ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium предоставя следните предимства с месечен абонамент:\\n\\n• Изживяване без реклами\\n• 45 монети Codex всеки месец\\n• Специална премиум значка във вашия профил и коментари\\n\\nАбонаментът се управлява чрез Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'френски';

  @override
  String get yetersizCodexCoinBakiyesi => 'Недостатъчен баланс на Codex Coin.';

  @override
  String get bolumdekiDigerOkurlar => 'Други читатели в раздела';

  @override
  String get kategorisiz => 'Некатегоризиран';

  @override
  String get yasGruplari => 'ВЪЗРАСТОВИ ГРУПИ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Месечна абонаментна такса (Codex Coin):';

  @override
  String get isaret => 'знак';

  @override
  String get parazitFiltresi => 'Филтър за шум';

  @override
  String paragrafIndex1(int index) {
    return 'Параграф #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Ако имейлът ви не е изпратен в Ihrem Posteingang, вие ще го направите **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Балансиран поток';

  @override
  String get okumaEkranindaBirMetin =>
      'На екрана за четене изберете част от текст, като го натиснете продължително, след това';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Можете да запазите историята на вашето устройство, като щракнете върху бутона за изтегляне на страницата с подробности за историята. Изтеглените истории могат да се четат без интернет връзка. Можете да получите достъп до всички истории, които сте изтеглили от раздела Библиотека > Изтегляния.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Грешка при следене на потока: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Анализирам ситуацията и се опитвам да разбера защо';

  @override
  String get ilkYorumuSenYaz => 'Коментирайте първи! ✨';

  @override
  String get erisimi => 'достъп';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Грешка при проверка на статуса на удостоверяване: $e';
  }

  @override
  String get eBasin => 'Натиснете .';

  @override
  String get kaydetVeUygula => 'ЗАПАЗЕТЕ И ПРИЛАГАЙТЕ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Коментар';
  }

  @override
  String get biyografiHakkimda => 'Биография / За мен';

  @override
  String get kararlilikVeGuc => 'Решителност и сила';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Подкрепете историята на ранен етап и получете специални привилегии!';

  @override
  String get characteranalysis => 'характерен анализ';

  @override
  String get edebiEstetikYaziTipleri => 'Литературни и естетически шрифтове';

  @override
  String paragraphsidxviews(Object idx) {
    return 'параграфи.$idx.изгледи';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) минути/потребител';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 испански (Español)';

  @override
  String get pasif => 'ПАСИВЕН';

  @override
  String get studyodanCik => 'Да напуснете студиото?';

  @override
  String get hedefKitleyiSecin => 'Изберете целева аудитория';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Конфронтирам се, говоря директно';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.дължина Резултат)';
  }

  @override
  String get takipEdiliyor => 'СЕ СЛЕДВА';

  @override
  String get premiumAvantajlari => 'Премиум ползи';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Можете да започнете да пишете веднага, като докоснете местата, които сме маркирали!';

  @override
  String get isminiSuAnGeri => 'Можете да си върнете името веднага.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(харесвания) Харесвания';
  }

  @override
  String get henuzYeniBirAktivite => 'Все още няма нови дейности.';

  @override
  String get str3544Yas => '35 - 44 години';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Редовното публикуване на вашите глави и отговарянето на коментарите на вашите читатели увеличава степента на откриване на вашата история с 60%.';

  @override
  String get gecersizDugum => 'Невалиден възел!';

  @override
  String get okuyucuSayfasi => 'Страница за четене';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Грешка при изчистване на кеша: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Преименуване на категория';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Повторно изпращане на имейл за потвърждение';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'ще бъде насочен към магазина за монети.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Административният панел е достъпен само за системни администратори. Нямате разрешение за достъп до тази страница.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Грешка при извличане на потребителски публикации: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ преди 365 години';
  }

  @override
  String get paragraphindex => 'параграфИндекс';

  @override
  String get yeniPaketEkle => 'Добавете нов пакет';

  @override
  String get coin => 'Монета';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Гледайте и слушайте най-впечатляващите цитати и аудио трейлъри на историите във формат на ролки.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName публикува нова история: $authorName';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Анри (Франс)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Система за управление и контролна станция';

  @override
  String get hikayeBulunamadi => 'Няма намерена история.';

  @override
  String get italyancaIt => 'италиански (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Съвет за приходи: Вашият процент на реализация е $conversionRate.toStringAsFixed(1)%! Помислете за коригиране на ценообразуването на глава от 5 на 8 монети, за да увеличите нетния доход с близо 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Въведете име на знак и Enter';

  @override
  String get arapca => '🇸🇦 арабски (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Искате ли да отключите всички глави с $price монети? (20% отстъпка!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Студио за писане - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Не може да се създаде парола: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монета / Глава';
  }

  @override
  String get bildirimlerCodex => 'Известия - Codex';

  @override
  String get okumaModuTercihi => 'ПРЕДПОЧИТАНЕ НА РЕЖИМ ЗА ЧЕТЕНЕ';

  @override
  String get ilkBolumeTiklaVe =>
      'Кликнете върху първата глава и започнете да разказвате историята си.';

  @override
  String get istatistik => 'СТАТИСТИКА';

  @override
  String get suresiDoldu => 'ИЗТЕКЛО';

  @override
  String get epostaGonder => 'Изпратете имейл';

  @override
  String get newProfileFrameUnlocked => 'Нова рамка на профила е отключена!';

  @override
  String get coinMagazasiCodex => 'Магазин за монети - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length добавен към колекцията';
  }

  @override
  String get sistemDuyurusu => 'Системно съобщение';

  @override
  String get hikayeOzeti => 'РЕЗЮМЕ НА ИСТОРИЯТА';

  @override
  String get spirituel => 'духовен';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins се добавят автоматично към вашия акаунт всеки месец.';

  @override
  String get henuzCody => 'Коуди още';

  @override
  String get sagUstMenudekiCekmece =>
      'От менюто на чекмеджето в горното дясно меню';

  @override
  String get oGeceSokakLambalari =>
      'Тази нощ уличните лампи така и не изгаснаха. Но мракът беше по-остър от всякога. Не знаех какво ме чака...';

  @override
  String get ingilizceEnglish => '🇬🇧 английски';

  @override
  String get goToProfileSettings1 =>
      'Отидете на Профил > Настройки > Управление на акаунта, за да изтриете завинаги своя акаунт. Изисква се проверка на паролата. Това действие не може да бъде отменено и ще премахне завинаги всичките ви истории, коментари и данни.';

  @override
  String get birDildeYazinTek =>
      'Пишете на един език и той автоматично ще бъде преведен на всички езици с едно кликване.';

  @override
  String get yourPremiumMembershipIs => 'Вашето премиум членство е активно!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Грешка при избора на профилна снимка: $e';
  }

  @override
  String get editorunSeckileri => 'Избор на редактора';

  @override
  String get begeniOrani => 'Харесайте Оценете';

  @override
  String get someChaptersInOriginal =>
      'Някои глави в оригиналните истории от поредица може да са заключени. Можете да ги отключите, като харчите монети. Когато докоснете заключена глава, се показва необходимата сума монети. Ако не го направите';

  @override
  String get kaderiniSec => 'ИЗБЕРЕТЕ СЪДБАТА СИ';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Грешка при запазване на известие: $e';
  }

  @override
  String get yazarBulunamadi => 'Авторът не е намерен.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Ще намеря решение по дипломатически път';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Грешка при синхронизиране на потребителския профил: $e';
  }

  @override
  String get hizliEmojiEkle => 'Добавяне на бързи емотикони:';

  @override
  String get latestversion => 'най-новата версия';

  @override
  String get buKanalUygulamaIci =>
      'Този канал е за предупреждения в приложението.';

  @override
  String get kilicDogrudanVeGuclu => 'Меч — директен и мощен';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Грешка при зареждането на потребителския профил: $e';
  }

  @override
  String get suresiz => 'за неопределено време';

  @override
  String get duyurular => 'ОБЯВИ';

  @override
  String get bilinmeyenYazar => 'Неизвестен автор';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Можете да създавате списъци за четене от страницата на вашия профил или секцията за изследване. Можете да подготвите тематични списъци и да ги споделите с други потребители (напр.';

  @override
  String get gizliSehir => 'Тайният град';

  @override
  String get toUpdateYourUsername =>
      'за да актуализирате вашето потребителско име, биография, профилна снимка и корично изображение.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Монета';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Странните звуци, идващи от дърветата, ви плашат. какво ще правиш';

  @override
  String get kesfetCodex => 'Открийте - Codex';

  @override
  String get cevriliyor => 'Превежда се...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Монети';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Цена ($currencySym)';
  }

  @override
  String get grossCoins => 'бруто монети';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Проверка за спам.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Спокоен живот с любимите хора';

  @override
  String get immersifKaydirma => 'Потапяща смяна';

  @override
  String get platformPayi30 => 'Дял на платформата (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.първа поява: $l10n';
  }

  @override
  String get issizSahil => 'Безлюден бряг';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Хартия';

  @override
  String get ozetHizliAksiyon => 'Обобщение и бързо действие';

  @override
  String get profilEkraninizda => 'На екрана на вашия профил';

  @override
  String get enCokBegeniAlan => 'НАЙ-ХАРЕСВАНИ АВТОРИ';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Групово съобщение';

  @override
  String get ask => '#любов';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Управление - Codex';
  }

  @override
  String get silindi => ']!) (Изтрито)';

  @override
  String get etkilesim => 'ВЗАИМОДЕЙСТВИЕ';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Открийте - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Нямате публикувана история. Коди също независимо';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Можете да поканите всеки автор, който желаете, като използвате бутона.';

  @override
  String get platformOzeti => 'РЕЗЮМЕ НА ПЛАТФОРМАТА';

  @override
  String get sessizOkumaOdasiSilent => 'Тиха читалня (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Здравейте, аз съм $characterName. Това е моят глас.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Можете да промените езика на приложението между турски, английски или други поддържани езици в секцията Профил > Настройки > Език.';

  @override
  String get kesifAkisi => 'Поток за откриване';

  @override
  String get str14GunlukOkumaGrafigi => '14-дневна таблица за четене';

  @override
  String get marsGunlukleri => 'Марсиански хроники';

  @override
  String get ruscaRu => 'руски (RU)';

  @override
  String get str2534Yas => '25 - 34 години';

  @override
  String get sikSorulanSorular => 'Често задавани въпроси';

  @override
  String get sicakKumlarVeUcsuz =>
      'Топли пясъци и безкрайно море... Има силует на хоризонта.';

  @override
  String get toplamOkunma => 'Общо четения';

  @override
  String genderprofiledata(Object profileData) {
    return '- пол=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'За да се абонирате за автора, моля, абонирайте се чрез мобилното приложение на Codex.';

  @override
  String get tiktokKullaniciAdi => 'Потребителско име в TikTok';

  @override
  String get kapali => 'Затворено';

  @override
  String get kapakResmiIcin169 =>
      'За изображение на корицата се препоръчва да изберете изображение с висока разделителна способност със съотношение 16:9 (широк екран) (Напр.: 1920x1080px).';

  @override
  String get emelKadin => 'Емел (жена)';

  @override
  String get esyazar => 'Съавтор';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Неуспешно актуализиране на потребителския брояч в CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'На екрана на вашия профил докоснете';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Препоръка за стрийминг: %$completionRate от читателите са прочели книгата до края. Можете да засилите нивата на cliffhanger (елемент на любопитство) в първите глави.';
  }

  @override
  String get yeniEklenenler => 'Ново добавено';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Авторите могат да конвертират част от приходите от монети от своите заключени глави в реални пари. На екрана на Wallet можете да видите вашите брутни приходи, данъчни удръжки и нетни приходи. След като достигнете минималния праг, можете да подадете заявка за теглене.';

  @override
  String get enCokYorumAlan => 'АВТОРИ С НАЙ-МНОГО КОМЕНТАРИ';

  @override
  String get abonelik => 'АБОНАМЕНТ';

  @override
  String get tekrarGonderSecondss => 'Повторно изпращане (секунди)';

  @override
  String get appleAppStoreGuvenli =>
      'Сигурно плащане в Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 китайски (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'честито! Вие станахте официален ангел инвеститор на $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Влезте, за да прочетете';

  @override
  String get yayindanAl => 'Извличане';

  @override
  String get oglu => 'син';

  @override
  String get stratejikOyunlarOynarim => 'Играя стратегически игри';

  @override
  String tokenHatasiE(Object e) {
    return 'Грешка в токена: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Изберете различен глас за всеки герой. По време на четене на TTS диалозите ще се четат автоматично със сдвоения глас.';

  @override
  String get kizi => 'дъщеря';

  @override
  String get hazirDegradeTemalari => 'Готови градиентни теми';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.дължина абзац';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Грешка в операцията на библиотеката: $e';
  }

  @override
  String get ayarlarCodex => 'Настройки - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Увеличете нетния си доход с 60%, като увеличите';

  @override
  String get telifSecin => 'Изберете авторско право';

  @override
  String get anaKategori => 'Основна категория';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Пример: 1 седмица ранен достъп до нови епизоди, право на име на героя...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Грешка при теглене на валутния курс: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Грешка в платформата (музика): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: инициализацията изтече след 15 секунди';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Използвайте опцията. Потребителите, които сте блокирали, могат да се управляват в Настройки > Блокирани потребители.';

  @override
  String get okunmaOrani => 'Скорост на четене';

  @override
  String get brutKazanc => 'Брутни печалби';

  @override
  String get amerikaBirlesikDevletleri => 'САЩ';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Можете да променяте потребителското си име на всеки 2 седмици. Можете да си върнете старото име в рамките на 2 седмици.';

  @override
  String get cormorantGaramond => 'Корморан Гарамонд';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Грешка в услугата за уведомяване: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Имейлът е потвърден успешно!';

  @override
  String get kufur2 => 'псувня2';

  @override
  String get telifHakki => 'АВТОРСКИ ПРАВА';

  @override
  String get konumSehir => 'Местоположение / град';

  @override
  String get gorselYuklenemedi => 'Неуспешно зареждане на изображението';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Все още няма издадени или записани епизоди';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: проверката на изискванията е неуспешна или времето за изчакване е изтекло: $e';
  }

  @override
  String get tartismalarCodex => 'Дискусии – Codex';

  @override
  String get yazarlikAraclari => 'ИНСТРУМЕНТИ ЗА ПИСАНЕ';

  @override
  String get kapi => 'врата';

  @override
  String get birArkadasinSeniHayal =>
      'Един приятел ви разочарова. Каквото и да правиш?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Напишете 2 различни края в зависимост от избора на читателя.';

  @override
  String get coinSales => 'Монети и продажби';

  @override
  String get ucretsizEser => 'Безплатна работа';

  @override
  String hataOlustuE1(Object e) {
    return 'Възникна грешка: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Ще се видим отново по-късно! 👋';

  @override
  String get iletisim => 'Контакт';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Грешка при качване на снимка: $e';
  }

  @override
  String get telifHakkiLisansi => 'Лиценз за авторско право';

  @override
  String get muzikBittiVeDurdu => 'Музиката свърши и спря.';

  @override
  String get altMenudeki => 'В подменюто';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Неизвестен потребител';

  @override
  String get seninleEtkilesimeGecti => 'взаимодейства с вас';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'ДАТА: $formatDate(данни[';
  }

  @override
  String get str1317Yas => '13 - 17 години';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Можете да добавите историята към вашата библиотека, като щракнете върху бутона. Вашата библиотека се състои от две части: Списък за четене (истории, които сте запазили) и Изтегляния (истории, които сте изтеглили за четене офлайн).';

  @override
  String get paraCekmeTalepleri => 'Заявки за теглене';

  @override
  String get silver1 => 'Сребро';

  @override
  String get basliksiz => 'НЕЗАГЛАВЛЕН';

  @override
  String get enCokBegenilenler => 'НАЙ-ХАРЕСВАНИ';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Грешка в магазина: $response.грешка';
  }

  @override
  String get tanitimlar => '🎬 Промоции';

  @override
  String get ortakYazarAraEkle => 'Търсене и добавяне на съавтори';

  @override
  String get yazarlikStudyosu => 'Студио за писане';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Ще се опитам да разреша ситуацията по дипломатичен път.';

  @override
  String get ozelLinkBasligi => 'Персонализирано заглавие на връзката';

  @override
  String get okuyucuReaksiyonlariDuygu => 'РЕАКЦИИ НА ЧИТАТЕЛИТЕ (ЕМОЦИИ)';

  @override
  String profileInitErrorE(Object e) {
    return 'Грешка при стартиране на профил: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Процесът на спонсориране не можа да бъде завършен. Възможно е да няма достатъчно средства.';

  @override
  String get hikayeyiYayinla => 'Публикувайте историята';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Стоп грешка: $e';
  }

  @override
  String get yazarTavsiyesi => 'Препоръка на автора';

  @override
  String get henuzBirOrtakYazar => 'Все още няма добавени съавтори.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Абонаментът се управлява през App Store. Той ще се поднови автоматично, освен ако не бъде анулиран поне 24 часа преди датата на изтичане.';

  @override
  String get maraton => 'маратон';

  @override
  String get characterdescription => 'ХарактерОписание';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Трябва ли героят да влезе в стария замък или да избяга в гората?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Започнете разговора, като изпратите първото съобщение!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Потапящи мистерии и трилър истории преди сън';

  @override
  String get yayinlananHikayeler => 'Публикувани истории';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Стъпка $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Използвайте опцията. Вашият цитат ще бъде създаден като стилна визуализация с корицата на историята и можете да го споделите в социалните медии.';

  @override
  String get cokDilliDuyuruSistemi => 'Многоезична система за оповестяване';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Пренесете изживяването си при четене на следващото ниво';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories История • $stories(последователи) Последователи';
  }

  @override
  String get hizliAtlanan => '⚡ Бързо пропускане';

  @override
  String get profilCodex => 'Профил - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Естетични теми за четене и пастелни режими';

  @override
  String usernameprofiledata(Object profileData) {
    return '- потребителско име=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Настройки за работно ценообразуване';

  @override
  String get askinBinbirTonu => 'Хиляда нюанса любов';

  @override
  String get fransizcaFr => 'френски (FR)';

  @override
  String get kaldir => 'Премахнете';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Витрина: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Вариант А';

  @override
  String get incele => 'Преглед';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Дискусиите са област във форума, където членовете на общността могат да публикуват истории или общи теми. Можете да създавате публикации, да коментирате, да харесвате и да се присъединявате към публикации на други хора.';

  @override
  String get haftaninEnIyileri => 'НАЙ-ДОБРОТО ОТ СЕДМИЦАТА';

  @override
  String get acikTema => 'Отворете темата';

  @override
  String get turkiye => 'Турция';

  @override
  String get sesli => 'ШУМНО';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Мислехте, че сте в капан, но се озовахте в напреднал подземен град...';

  @override
  String get ispremiumonly => 'е само Premium';

  @override
  String get enAktifAksam => 'Най-активен: Вечер';

  @override
  String get gezinmekIcinYonTuslari =>
      'Клавиши със стрелки / интервал за навигация';

  @override
  String get narrationBasariylaYuklendi => 'Разказът е качен успешно!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Грешка при избора на изображение: $e';
  }

  @override
  String get topluSistemMesaji1 => 'ГРУПОВО СИСТЕМНО СЪОБЩЕНИЕ';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'параграфи.$lastActiveParagraph.отпадания';
  }

  @override
  String get zamanyolculugu => 'Пътуване във времето';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Грешка при слушане на конфигурацията: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Добавен маркер: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Връщане на скелето за зареждане';

  @override
  String get kullaniciDilDagilimi => '🌐 РАЗПРОСТРАНЕНИЕ НА ПОТРЕБИТЕЛСКИ ЕЗИК';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Какво се случва след това в историята?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Можете да се присъедините към системата за абонамент за автори и да подадете своята кандидатура, за да получите подкрепа от вашите читатели. Вашата кандидатура ще бъде прегледана от администратори.';

  @override
  String get bagimsizCody => 'Независим Коди';

  @override
  String konumHatasiE(Object e) {
    return 'Грешка в местоположението: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Все още няма публикуван раздел за топлинната карта.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Връзката за нулиране на паролата е изпратена на имейл. Проверете входящата си поща и папката за спам.';

  @override
  String get yazmayaDevamEtmekIcin => 'Кликнете, за да продължите да пишете';

  @override
  String get yorumunuBegendi => 'хареса коментара ти.';

  @override
  String get studyoAraclari => 'Студийни инструменти';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Тъмнината идва, трябва да сте подготвени.';

  @override
  String get turkce => '🇹🇷 Турски';

  @override
  String get yeniKoleksiyonOlustur => 'Създаване на нова колекция';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'честито! Намерихте изгубеното съкровище дълбоко в гората и станахте богати.';

  @override
  String get yazarAbonesi => 'АВТОР АБОНАТ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Отидете на страницата на потребителския профил на потребителя, когото искате да блокирате, и от менюто';

  @override
  String get ozelLinkUrl => 'Персонализиран URL адрес на връзката';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Грешка при проверка на библиотека: $e';
  }

  @override
  String get str1Bolum1 => 'част 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Неуспешно инициализиране на Firebase - пропускане на удостоверяването';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] цитира публикацията ви: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Посредник - нека всички са щастливи';

  @override
  String get turkceAhmetemel => 'турски (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Условия за използване на Codex и насоки на общността.';

  @override
  String get coinGelir => 'Монети и приходи';

  @override
  String get devamEtmekIcinRecord => 'Запишете\\за да продължите.';

  @override
  String get hazirlaniyor => 'Подготвям се...';

  @override
  String get moderasyonBasvuru => 'МОДЕРАЦИЯ И ПРИЛОЖЕНИЕ';

  @override
  String get codexAiLetsYou =>
      'Codex AI ви позволява да разговаряте с герои от историята с помощта на изкуствен интелект. AI ​​моделът (Codex AI 2B) работи изцяло на вашето устройство, не изисква интернет и вашите данни никога не напускат телефона ви. Достъп до чата с герои от страницата с подробности за историята.';

  @override
  String get iniKesfet => 'Открийте';

  @override
  String get platformIstatistikleri => 'Статистика на платформата';

  @override
  String get charactername => 'име на символ';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Изтрийте завинаги акаунта си. Това действие не може да бъде отменено.';

  @override
  String get sadeceAbonelerIcin => 'Само за абонати';

  @override
  String get buyuBilgiGuctur => 'Магия - знанието е сила';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Някои глави в историите от оригиналната поредица може да са заключени. Можете да отворите тези секции, като харчите монети. Когато щракнете върху заключена секция, се показва необходимото количество монети. Ако нямате достатъчно средства, посетете Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Интереси и жанрове';

  @override
  String get ozelAbonelikSistemiIle =>
      'Започнете да печелите приходи със специална абонаментна система.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Създаден с Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Общо $sortedEntries.length Различен език';
  }

  @override
  String get firstappearance => 'първа поява';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Вдъхновяване на тълпите';

  @override
  String get toplamOkunma1 => 'ОБЩО ПРОЧИТАНИ';

  @override
  String get secenekEklenmemisYolKesik =>
      'Няма добавени опции (задънена улица)';

  @override
  String get oGeceSokakLambalari1 =>
      'Тази нощ уличните лампи така и не изгаснаха. Но мракът беше по-остър от всякога.';

  @override
  String get ask1 => 'любов';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Дайте на историята си поразително име';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'СПЕЦИАЛНО СЪОБЩЕНИЕ ЗА $userName';
  }

  @override
  String get henuzBirBolumYok => 'Все още няма глави';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.арабски';
  }

  @override
  String get mesajlarCodex => 'Съобщения - Codex';

  @override
  String get kullaniciAdiHandle => 'Потребителско име (@handle)';

  @override
  String get appStoreUzerinden => 'чрез App Store';

  @override
  String get anaKarakterler => 'ОСНОВНИ ГЕРОИ';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost монета';
  }

  @override
  String get baslik => 'ЗАГЛАВИЕ *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Авторът ще напише следващата глава според опцията с най-много гласове! ($poll.totalVotes подадени гласове)';
  }

  @override
  String get efektlerUygulaniyor => 'Прилагат се ефекти...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Музиката беше спряна ръчно.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Напишете кратко описание, което ще привлече читателите. Това е примерният текст за вашата история...';

  @override
  String get hikayeTaslagaAlindi => 'Разказът е съставен';

  @override
  String hataEmessage(Object e) {
    return 'Грешка: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Двигателят не успя да стартира)';

  @override
  String get icgudumeGuvenirim => 'Вярвам на инстинкта си';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Отключете с $coinCost монета';
  }

  @override
  String get kahramaninZihninden => 'ОТ УМА НА ГЕРОЯ';

  @override
  String get enCokOkunanlar => 'НАЙ-ЧЕТЕНИ';

  @override
  String get birKullanici => 'потребител';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'да Като автор можете да добавяте гласови бележки към вашите глави. Читателите могат да слушат гласовата бележка на автора, докато четат главата. Тази функция укрепва връзката читател-писател.';

  @override
  String get fransizcaFrancais => '🇫🇷 френски (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Грешка при зареждане на конфигурацията: $e';
  }

  @override
  String get populerYazarlar => 'Популярни автори';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Пишете нова фантастика, режисирайте глави и увеличете читателската си аудитория.';

  @override
  String yorumHatasiE(Object e) {
    return 'Грешка в коментара: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Страстни любови, незабравими срещи и силни емоции';

  @override
  String get premiumOnly => 'Само премиум';

  @override
  String get seniEnIyiTanimlayan => 'Коя характеристика ви определя най-добре?';

  @override
  String get uyeliginizAktif => 'Вашето членство е активно';

  @override
  String get cografiKonum => 'ГЕОГРАФСКО ПОЛОЖЕНИЕ';

  @override
  String get kararNoktasi => 'ТОЧКА НА РЕШЕНИЕ';

  @override
  String get example1WeekEarly =>
      'Пример: 1 седмица ранен достъп до глави, права за именуване на герои...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Използвайте левия панел, за да започнете съобщения или да отворите нов разговор.';

  @override
  String get editorunVitrini => 'РЕДАКТОРСКА ВИТРИНА';

  @override
  String get paylastiginBirSeyiBegendi => 'хареса нещо, което споделихте';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Не можете да взаимодействате с този потребител.';

  @override
  String get str0Coin => '] ?? 0 МОНЕТИ';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count потребители (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'викайте за помощ';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Магически кралства, дракони и легендарни пътешествия';

  @override
  String get bolumBitirmeOrani => 'Степен на завършване на отдел';

  @override
  String get yetersiz => 'НЕДОСТАТЪЧНО';

  @override
  String get alintiBegeni => 'Цитат / Харесване';

  @override
  String get sonAktiviteler => 'ПОСЛЕДНИ ДЕЙНОСТИ';

  @override
  String get codexOrijinal => 'КОДЕКС ОРИГИНАЛ';

  @override
  String get ingiltere => 'англия';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Увеличете доверието си, като получите значка за потвърден автор.';

  @override
  String get gunlukOkuma => 'Ежедневно четене';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Изпращайте ангажиращи известия с емотикони, за да привлечете потребителите към приложението.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Добавете анкета в края на секцията, където читателите могат да гласуват.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Грешка при извличане на текст: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Изходна грешка: $e';
  }

  @override
  String get yasDagilimi => '🎂 РАЗПРЕДЕЛЕНИЕ ПО ВЪЗРАСТ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Съвет за доходи: Вашият процент на реализация е $conversionRate.toStringAsFixed(1)%! Цена на монети за епизод: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Проверката на премиум статуса е неуспешна: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 РАЗПРЕДЕЛЕНИЕ ПО ПОЛ';

  @override
  String get birKullanici1 => 'Потребител';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Все още няма хронология на съобщенията.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Грешка при слушателя на FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Нормална такса за раздел';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Описанието на историята все още не е добавено.';

  @override
  String get sesNetlestirme => 'Изясняване на гласа';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Грешка при избора на изображение на корицата: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Добавяне към колекцията';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Изпратено!';
  }

  @override
  String get seviyeAtladin => 'ПОВИШИХТЕ НИВОТО! 🎉';

  @override
  String get birGruptaHangiRolu => 'What role do you play in a group?';

  @override
  String get finansMagaza => 'ФИНАНСИ И МАГАЗИН';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Можете да превключвате между нощен режим и дневен режим, като използвате превключвателя за тема от менюто на чекмеджето в горното дясно меню.';

  @override
  String get enCokTakipciliYazarlar => 'НАЙ-СЛЕДВАНИ АВТОРИ';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Той подари своята част!';

  @override
  String get firtinaHerSeyiYok =>
      'The storm destroyed everything. Вече си новият владетел на този остров...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Прочетете тази страхотна интерактивна история в приложението Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Поток и загуба';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Грешка при извличане на тенденция: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Все още няма добавена биография.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Последният звезден кораб';

  @override
  String get iyiBirBaslikVe =>
      'Доброто заглавие и резюме привличат вашия читател с 60% повече. Пишете кратко и увлекателно.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'свобода';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'If you leave, your registration will be deleted. сигурен ли си';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Специална премиум значка се появява във вашия профил и коментари.';

  @override
  String get isvicre => 'Швейцария';

  @override
  String bolumDocid(Object doc) {
    return 'Раздел $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'НАЙ-КОМЕНТИРАН';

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
      'Все още няма подробна хроника или обяснение за този район.';

  @override
  String get yukle => 'Качване';

  @override
  String get efsaneOlarakHatirlananBir => 'С герой, запомнен като легенда';

  @override
  String get hataOlustu1 => 'Възникна грешка:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Можете да започнете от нулата или да настроите историята си за секунди, като използвате нашия готов шаблон.';

  @override
  String get girisYapKayitOl => 'Вход / Регистрация';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Съобщение, получено на преден план: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Преименуване на стая';

  @override
  String get onemliBilgilendirme => '⚠️ ВАЖНА ИНФОРМАЦИЯ';

  @override
  String get isimsizDugum => 'Неозаглавен възел';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ преди 30 месеца';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Актуализирайте сигурно паролата за акаунта си.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Все още нямате история на четене.\\nЗапочнете да четете история!';

  @override
  String bolumI11(Object i) {
    return 'Раздел $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'РИСКОВА ТОЧКА НА ИЗОСТАВЯНЕ';

  @override
  String get gizliGucSessizceHallederim =>
      'Скрита сила - с нея се справям тихо';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Когато отворихте очи, се озовахте на непознат остров. Пред вас има два пътя...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Добре дошла, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Грешка при влизане в Google: $e';
  }

  @override
  String get cikVeSil => 'Излезте и изтрийте';

  @override
  String get codexIkiAnaHikaye =>
      'Codex предлага два основни формата на истории:\\n\\n• Нормална история: Писане на глави в традиционен книжен стил.\\n• История в чат: Разказване на истории във формат за съобщения (диалог в стил WhatsApp).\\n\\nМожете да добавяте, редактирате и публикувате глави и в двата формата.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Месечният абонамент Codex Premium осигурява:\\n\\n• Изживяване без реклами\\n• 45 монети Codex всеки месец\\n• Изключителна премиум значка във вашия профил и коментари\\n\\nАбонаментът се управлява чрез Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X потребителско име';

  @override
  String get bolumSayisi => 'Брой епизоди';

  @override
  String get kitaplikta => 'в библиотеката';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Избройте 2 различни решения, които читателят може да вземе.';

  @override
  String get yazarOnaylariMaviTik => 'Одобрение на автора (синя отметка)';

  @override
  String get yayinlananHikaye => 'ПУБЛИКУВАНА ИСТОРИЯ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Щракнете по-горе, за да покажете специално съобщение на потребителите, които отварят приложението.';

  @override
  String get yayinlaniyor => 'Публикуване...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price монети/месец';
  }

  @override
  String get farkliHesaplaGirisYap => 'Влезте/излезте с друг акаунт';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Това съобщение ще бъде изпратено до всички потребители на платформата без изключение. Моля, използвайте внимателно.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Времето изтича. Ще открием ли истината?';

  @override
  String get yazarStudyosu1 => 'ПИСАТЕЛСКО СТУДИО';

  @override
  String get secki => 'СЕЛЕКЦИЯ';

  @override
  String get danismanPlanYaparim => 'Консултант — правя планове';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Когато стоях на последния ръб на вселената, нямаше какво да погледна назад. Само шепот и светъл спомен.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Грешка при качване на гласова бележка: $e';
  }

  @override
  String get herTurluSoruVe => 'За всякакви въпроси и предложения';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Лек дъжд и лофи ритъм в синхрон с читатели в тиха стая';

  @override
  String get profilCodex1 => '- Профил - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Грешка при възпроизвеждане на музика: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Докоснете иконата за коментар в долната част на екрана за четене, за да напишете коментар за главата. Можете също да изберете абзац, за да оставите вграден коментар директно в този конкретен раздел.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Вчера $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Почивка за очите (филтър за синя светлина)';

  @override
  String get podcastTarzi => 'подкаст стил';

  @override
  String get tumHikayeler => 'Всички истории';

  @override
  String get baslangic => 'Започнете';

  @override
  String get kararAnketiEkle => 'Добавяне на анкета за вземане на решения';

  @override
  String get buttonInTheBottom =>
      'бутон в долното меню, за да създадете нова история. Добавете заглавие, изображение на корицата, категория, тагове и информация за знаци. След това изберете между';

  @override
  String get dileGoreBildirimGonder => 'ИЗПРАЩАНЕ НА ИЗВЕСТИЕ ПО ЕЗИК';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Щракнете върху история на началната страница или в секцията Изследване. На страницата с подробности за историята';

  @override
  String get oGeceSokakLambalari2 =>
      'Тази нощ уличните лампи така и не изгаснаха. But the darkness was sharper than ever...';

  @override
  String get interaktif => 'интерактивен';

  @override
  String get codexYazari => 'Автор на кодекса';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Грешка при четене на Swipes (Проверете правилата): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Като се абонирате за този автор, вие получавате достъп до ексклузивни епизоди, съдържание зад кулисите и привилегии на авторската общност.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.преди час';
  }

  @override
  String get comez => 'новак';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Уведомяване по език';

  @override
  String get topluAlimdaBolumUcreti => 'Такса за раздел за групова покупка';

  @override
  String get fotograf => 'снимка';

  @override
  String get donusumOrani => 'Коефициент на реализация';

  @override
  String get kategoriSecin => 'Изберете категория';

  @override
  String get netGelirYazaraKalan => 'Нетни приходи (остатък към автора)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'В глави с аудиоразказ се отваря премиум аудиоплейър. Той предлага функции като проследяване на текст в стил караоке, еквалайзер, отметки, контрол на скоростта, таймер за заспиване и изтегляния.';

  @override
  String get geceOkumalari => 'Нощни четения';

  @override
  String get ahmetYilmaz => 'Ахмет Йълмаз';

  @override
  String get anExclusiveBadgeAppears =>
      'Ексклузивна значка се появява на вашия профил и коментари.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Тази история е безплатна. Променете опциите за ценообразуване в настройките, за да започнете да печелите монети.';

  @override
  String get kullaniciDuzeltildi => '] потребителят коригира.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Тук всичко е много по-различно, отколкото изглежда...';

  @override
  String get genelBakis => 'ПРЕГЛЕД';

  @override
  String countKisi(int count) {
    return '$count души';
  }

  @override
  String hataE1(Object e) {
    return 'Грешка: $e';
  }

  @override
  String get secenekB => 'Вариант Б';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:каза|той попита|извика|прошепна|каза)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] МОНЕТА CODEX';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins are the in-app virtual currency. You can earn them by:\\n\\n• Daily login\\n• Reading stories\\n• Leaving\\n• Earning achievement badges\\n• Ranking high on the Leaderboard\\n\\nYou can also purchase coins from the Coin Store via Google Play.';

  @override
  String get yonetDuzenle => 'Управление и редактиране';

  @override
  String get sonSoruSeninHikyen => 'Last question: How should your story end?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'You can start reading by pressing the button. Можете да промените размера на текста, шрифта, разстоянието между редовете и темата за четене (светло, тъмно, сепия, хартия) на екрана за четене.';

  @override
  String get tamamlandi1 => 'завършен';

  @override
  String get takipciler => 'последователи';

  @override
  String get dugum => 'Възел';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Присъединете се към нас, за да напишете своя собствена история, да обсъдите с общността и много повече.';

  @override
  String get premiumEserinizBulunmuyor => 'Нямате първокласна работа';

  @override
  String get huzun => '#тъга';

  @override
  String get buyukSavaslarVeZaferler => 'Great battles and victories';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Връщане на CompleteProfileScreen';

  @override
  String get takipEt => 'СЛЕДВАЙТЕ';

  @override
  String get noPremiumStoriesYet => 'Все още няма първокласни истории';

  @override
  String get turkceTr => 'турски (TR)';

  @override
  String get islemler => 'Транзакции';

  @override
  String get dengeliOkuma => 'БАЛАНСИРАНО ЧЕТЕНЕ';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Сенките на миналото ни следват...';

  @override
  String get ortKalmaSuresi => 'ср. Продължителност на престоя';

  @override
  String get kufur1 => 'псувня1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Раздел: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Помогнете на този автор да създаде по-добри истории и да създаде нови светове, като го подкрепите! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Свържете своя с публикувана ваша история.';

  @override
  String get aktifKullanicilarGorecek => 'Активен (потребителите ще видят)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders reads in this section';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'Щракнете върху бутона.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'I have a big secret to tell you... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount души в момента четат тази история с вас';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Дискусии - Codex';
  }

  @override
  String get channelNameOnProfile => 'Име на канала в профила';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Грешка в първоначалното съобщение: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ACTIVE READING HOURS OF THE DAY';

  @override
  String get profilimCodex => 'Моят профил - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Щраквайки върху , можете да видите всички истории, които сте прочели, последния епизод, който сте прекъснали, и времето за четене.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Връщане на главния екран!';

  @override
  String get bunuOkuyanlarSunuDa => 'Хората, които четат това, също четат това';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Управлявайте съобщенията, които се появяват, когато потребителите отворят приложението или уебсайта, тяхната продължителност и процентите на гледане/кликване тук.';

  @override
  String get banaGercektenGuveniyorMusun => 'наистина ли ми вярваш';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'хартия';

  @override
  String get chaptersWithAudioNarration =>
      'Глави с аудиоразказ отварят първокласен аудио плейър, включващ проследяване на текст в стил караоке, еквалайзер, отметки, контрол на скоростта, таймер за заспиване и опции за изтегляне.';

  @override
  String get isimsizEser => 'Неозаглавена работа';

  @override
  String get henuzHikayeBulunamadi => 'Все още няма намерени истории';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Разгледайте - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Звукът, който чувате, когато затворите очи, всъщност е тихият писък от миналото.';

  @override
  String get kullaniciYok => 'Няма потребители!';

  @override
  String get str1824Yas => '18 - 24 години';

  @override
  String get yorumOrani => 'Оценка на коментарите';

  @override
  String get isimsizKitap => 'Книга без заглавие';

  @override
  String get muzikJustaudioIleBaslatildi => 'Музиката започна с just_audio.';

  @override
  String get terkNoktasi => '🔴 Точка на изоставяне';

  @override
  String get italya => 'Италия';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Монети';
  }

  @override
  String get sistemYapilandirma => 'СИСТЕМА И КОНФИГУРАЦИЯ';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes преди минути';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Какво правиш в свободното си време?';

  @override
  String get ara => 'Търсене...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours преди часове';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Монети';
  }

  @override
  String get acilisPopupDuyurulari => 'Отваряне на изскачащи съобщения';

  @override
  String get zorBirKararVermek =>
      'Трябва да вземете трудно решение. Каквото и да правиш?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] хареса нещо, което сте споделили.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Нека отвори тайната врата в замъка';

  @override
  String get sistemMesaji => 'Системно съобщение';

  @override
  String get codex => 'Кодекс ✨';

  @override
  String get hedefDil => 'Целеви език';

  @override
  String get ozet => 'РЕЗЮМЕ';

  @override
  String get satislar => 'ПРОДАЖБИ';

  @override
  String get odemeler => 'ПЛАЩАНИЯ';

  @override
  String get magaza => 'МАГАЗИН';

  @override
  String get belirtmekIstemiyorum => 'Предпочитам да не казвам';

  @override
  String get sohbetEt => 'Чат';

  @override
  String get begeni => 'като';

  @override
  String get yeniYanit => 'Нов отговор';

  @override
  String get konumIzniReddedildi => 'Разрешението за местоположение е отказано';

  @override
  String get harikaBirHikayeYaz => 'Напишете страхотна история!';

  @override
  String get paylas => 'Споделете';

  @override
  String get yolunSonuBelirsiz => 'Краят на пътя е несигурен...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Печелене, закупуване и отговорности';

  @override
  String get codexWrapped1 => 'Опакован кодекс';

  @override
  String get memberAddedSuccessfully => 'Членът е добавен успешно!';

  @override
  String get addMember => 'Добавяне на член';

  @override
  String get searchByUsername => 'Търсене по потребителско име...';

  @override
  String get shareChannel => 'Споделяне на канал';

  @override
  String get addMembers1 => 'Добавяне на членове';

  @override
  String get editChannel1 => 'Редактиране на канал';

  @override
  String get deleteChannel => 'Изтриване на канал';

  @override
  String get thisActionCannotBeUndone =>
      'Това действие не може да бъде отменено';

  @override
  String get deleteChannel1 => 'Изтриване на канала?';

  @override
  String get leaveChannel => 'Напускане на канала';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Вече няма да получавате съобщения';

  @override
  String get leaveChannel1 => 'Напускане на канала?';

  @override
  String get inviteOthersToJoin => 'Поканете други да се присъединят';

  @override
  String get channelId => 'ID на канала';

  @override
  String get channelIdCopiedToClipboard => 'ID на канала е копиран в клипборда';

  @override
  String get channelOwner => 'СОБСТВЕНИК НА КАНАЛА';

  @override
  String get roomManagement => 'УПРАВЛЕНИЕ НА СТАИ';

  @override
  String get changePassword1 => 'Промяна на паролата';

  @override
  String get detayPaneli => 'Панел с детайли';

  @override
  String get dilLanguage => 'език';

  @override
  String get hedefDil1 => 'Хедеф Дил:';

  @override
  String get sistemiOnar => 'Система за ремонт';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Напишете поразително изречение или цитат, за да привлечете читатели.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Можете да добавите кратък подзаглавие или контекст.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Качете персонализирана фонова снимка или персонализирайте цветови градиенти.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Дайте на историята си поразително име';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Притежавам авторските права върху тази история.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Тази история съдържа съдържание за възрастни.';

  @override
  String get codexOriginals1 => 'Оригинали на Codex';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Най-четените и обсъждани истории от общността';

  @override
  String get enCokOkunan10Hikaye => 'Топ 10 на най-четените истории';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Магия, приключения, училище и потапящи вселени';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Скрити скъпоценни камъни с висок рейтинг, чакащи да бъдат открити';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Управлявайте сигурността на вашия акаунт и потребителските предпочитания.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Печелете от творбите си, надстройте статуса си на автор и се присъединете към събития.';

  @override
  String get toplulukEtkinlikler => 'Общност и събития';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Правила на платформата, условия за ползване и политики за поверителност.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Достъп до системи за управление, модериране, финанси и инструменти за представяне.';

  @override
  String get kutuphane => 'Библиотека';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Създайте роман или разказ';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Този канал е за предупреждения в приложението.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Изпраща известия за емотикони въз основа на езика на устройството.';

  @override
  String get addPeopleToRoom => 'Добавете хора към стаята';

  @override
  String get searchMembers1 => 'Търсене на членове';

  @override
  String get noAccessibleMembersFound => 'Няма намерени достъпни членове.';

  @override
  String get roomName => 'Име на стаята';

  @override
  String get categoryName => 'Име на категория';

  @override
  String get voiceRoomFree => 'Гласова стая (безплатно)';

  @override
  String get imageUrlOptional => 'URL адрес на изображение (по избор)';

  @override
  String get perdePitch => 'Стъпка';

  @override
  String get syncStats => 'Синхронизиране на статистики';

  @override
  String get shareToChannel => 'Споделяне в канала';

  @override
  String commentCountYorum(int count) {
    return '$count Коментари';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Истории • $stories Последователи';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Създаден с Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price монети/месец';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes мин';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Думи';
  }

  @override
  String durumStatus(String status) {
    return 'СТАТУС: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'РАЗМЕР НА ЛОГОТО: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'ДАТА: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Въведете етикет и натиснете Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Въведете име на символ и натиснете Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Ексклузивни серии, които можете да прочетете само в Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Codex Опаковано $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Опакован Codex $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Маркер $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Аз съм $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Поправена система: $result';
  }

  @override
  String get varsayilan => 'ПО ПОДРАЗБИРАНЕ';

  @override
  String get ornBolum4tenDiyalog =>
      'Например един незабравим диалог от глава 4...';

  @override
  String get profilFotografiSubtitle =>
      'Кръгъл аватар, който ще се показва във вашите истории и коментари.';

  @override
  String get kapakFotografiSubtitle =>
      'Широко визуално изображение, което да се показва в горната част на вашия профил. Препоръчително: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ви подари главата \"$senderName\"!';
  }

  @override
  String get birOkur => 'Читател';

  @override
  String get codysStudyo => 'СТУДИО НА КОДИ';

  @override
  String get yeniCodysTeaserOlustur => 'Създайте нов тийзър на Коди';

  @override
  String get codysYayinla => 'Публикувайте Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Публикувайте тийзъра на Коди в Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Връзка с история (по избор)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Свържете тийзъра на Коуди с една от вашите публикувани истории.';

  @override
  String get alintiTeaserMetni => '2. Текст за цитат и закачка';

  @override
  String get yazarNotuAciklama => '3. Бележка за автора / описание (по избор)';

  @override
  String get gorselDegradeTasarimi => '4. Визуален и градиентен дизайн';

  @override
  String get bagimsizCodys => 'Независим Коди';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Нямате публикувани истории. Можете също да публикувате Cody\'s независимо.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Трябва да влезете, за да споделите Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody е публикуван успешно! 🎉';

  @override
  String get codysOlusturCodex => 'Създайте Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Сигурни ли сте, че искате да изтриете възел „$title“?';
  }

  @override
  String dugumSilindi(String title) {
    return '„$title“ изтрит.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Прочетете тази невероятна интерактивна история в приложението Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Напишете кратко описание, за да завладеете читателите. Това е примерният текст за вашата история...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Паролата не може да бъде създадена: $error';
  }

  @override
  String get buradanBaslaUst => '1. ЗАПОЧНЕТЕ ТУК';

  @override
  String get hikayeSonuUst => 'КРАЙ НА ИСТОРИЯТА';

  @override
  String get kararNoktasiUst => 'ТОЧКА НА РЕШЕНИЕ';

  @override
  String get son => 'Край';

  @override
  String get eksik => 'Липсва';

  @override
  String get baslikZorunlu => 'ЗАГЛАВИЕ *';

  @override
  String get kategoriZorunlu => 'КАТЕГОРИЯ *';

  @override
  String get dilZorunlu => 'ЕЗИК *';

  @override
  String get hedefKitle => 'ЦЕЛЕВА АУДИТОРИЯ';

  @override
  String get kapakResmiUst => 'ИЗОБРАЖЕНИЕ НА КОРИЦАТА';

  @override
  String get orijinal => 'Оригинален';

  @override
  String get isimsizHikaye => 'Неозаглавена история';

  @override
  String get azOnce => 'Току-що';

  @override
  String get begen => 'като';

  @override
  String get yorum => 'Коментирайте';

  @override
  String get hediye => 'Подарък';

  @override
  String get geri => 'Назад';

  @override
  String get yetiskin => 'зрял';

  @override
  String get karakterler => 'герои';

  @override
  String get evet => 'да';

  @override
  String get hayir => 'не';

  @override
  String get genel => 'генерал';

  @override
  String get detaylar => 'Подробности';

  @override
  String get ayarlar => 'Настройки';

  @override
  String get yeniHikayeOlustur => 'Създайте нова история';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Определете основната информация за вашата история';

  @override
  String get anonim => 'Анонимен';

  @override
  String get bolumlerUpper => 'ГЛАВИ';

  @override
  String get yazarUpper => 'АВТОР';

  @override
  String get yorumlarUpper => 'КОМЕНТАРИ';

  @override
  String get duetBadge => 'ДУЕТ';

  @override
  String get interaktifUpper => 'ИНТЕРАКТИВЕН';

  @override
  String get goruntulenmeStat => 'Изгледи';

  @override
  String get begeniStat => 'Харесвания';

  @override
  String get yorumStat => 'Коментари';

  @override
  String get kelimeStat => 'Думи';

  @override
  String get okumaStat => 'Време за четене';

  @override
  String get yayinTarihiLabel => 'Дата на публикуване';

  @override
  String get durumLabel => 'Статус';

  @override
  String get dilLabel => 'език';

  @override
  String get telifLabel => 'Авторско право';

  @override
  String get hedefKitleLabel => 'Целева аудитория';

  @override
  String get kelimeSuffix => 'думи';

  @override
  String get dakikaSuffix => 'мин';

  @override
  String get saatSuffix => 'ч';

  @override
  String bolumParam(Object number) {
    return 'Глава $number';
  }

  @override
  String get badgeOriginal => 'ОРИГИНАЛНИ';

  @override
  String get readsCountSuffix => 'Чете';

  @override
  String get likesCountSuffix => 'Харесвания';

  @override
  String get collectionNightReadsTitle => 'Нощни четения';

  @override
  String get collectionNightReadsSubtitle =>
      'Потапящи мистерии и трилър истории преди сън';

  @override
  String get collectionEpicWorldsTitle => 'Епични светове';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Магически кралства, дракони и легендарни пътешествия';

  @override
  String get collectionHeartbeatTitle => 'Сърцебиене';

  @override
  String get collectionHeartbeatSubtitle =>
      'Страстни романси, незабравими срещи и силни емоции';

  @override
  String get tagTrailers => '🎬 Трейлъри';

  @override
  String get tagAudio => '🎙️ Аудио';

  @override
  String get tagNewDiscoveries => '✨ Нови открития';

  @override
  String get startCodysFeed => 'Стартирайте емисията на Cody';

  @override
  String get firstChapter => 'Глава 1';

  @override
  String get untitledBook => 'Книга без заглавие';

  @override
  String get tagGlobal => 'Глобален';

  @override
  String get enYeni => 'Най-новите';

  @override
  String get sonuc => 'Резултати';

  @override
  String get aboutUs => 'За нас';

  @override
  String get rules => 'Правила на общността';

  @override
  String get contact => 'Контакт и поддръжка';

  @override
  String get legalNotice => 'Правна информация';

  @override
  String get aboutUsTitle => 'Относно Codex';

  @override
  String get aboutUsContent =>
      'ДОБРЕ ДОШЛИ В CODEX – БЪДЕЩЕТО НА ДИГИТАЛНОТО РАЗКАЗВАНЕ\n\n1. КОИ СМЕ\nCodex е интерактивна платформа за четене на истории и творческо писане от следващо поколение, предназначена за читатели и автори по целия свят. Ние съчетаваме завладяващ визуален дизайн, базирана на клонове механика за избор на разказ, дискусии в общността и осигуряване на приходи от създатели в безпроблемно междуплатформено изживяване, достъпно в мрежата, iOS и Android.\n\n2. ИНТЕРАКТИВНО ИЗЖИВЯВАНЕ ПРИ ЧЕТЕНЕ\n- Избор на читателя: Оформете сюжетната линия в ключови кръстовища и изследвайте алтернативни краища.\n- Кратки цитати на Cody: Открийте завладяващи моменти от историята, цитати и закачки, създадени с персонализирани градиентни карти.\n- Аудио и разказ: Слушайте истории с богат звук на разказ и завладяващо възпроизвеждане на саундтрак.\n- Дискусии на живо и коментари на линия: Свържете се с други читатели точно в параграфите на главите.\n\n3. ЗА ПИСАТЕЛИ И СЪЗДАТЕЛИ\n- Осигуряване на приходи от създател: Печелете доходи от историите си чрез първокласно заключване на глави, бакшиши на читатели и ексклузивни абонаменти за автори.\n- Студио за създатели: Изготвяне на истории, управление на таблици със знаци, задаване на възли на разклонения, проследяване на анализи и персонализиране на цените за отключване на глави.\n- Значки за потвърдени автори: Изградете репутация, спечелете откриваемост на популярни билбордове и изтеглете печалбите директно в банковата си сметка.\n\n4. ГЛОБАЛНА ДОСТЪПНОСТ\nCodex е локализиран на 60 глобални езика с незабавен превод и адаптивен уеб дизайн, което дава възможност на разказвачи и читатели на всеки континент.\n\nМисия: Да даде възможност на всеки глас да разкаже своята история и да предостави на читателите безгранични завладяващи светове.';

  @override
  String get communityRulesTitle =>
      'Насоки на общността и правила за съдържание';

  @override
  String get communityRulesContent =>
      'НАСОКИ НА ОБЩНОСТТА И ПОЛИТИКИ ЗА СЪДЪРЖАНИЕ НА CODEX\nПоследна актуализация: 2026 г\n\n1. УВАЖЕНИЕ И БЕЗОПАСНОСТ\nCodex е гостоприемна общност за творческо изразяване. Поддържаме нулева толерантност към:\n- Тормоз, малтретиране, заплахи или реч на омраза, насочени към раса, етническа принадлежност, религия, увреждане, пол или сексуална ориентация.\n- Doxxing, споделяне на лични лични данни или представяне за други лица или творци.\n\n2. ИНТЕЛЕКТУАЛНА СОБСТВЕНОСТ И ОРИГИНАЛНО ПРОИЗВЕДЕНИЕ\n- Вие запазвате 100% от вашите права на интелектуална собственост за оригинални истории, публикувани в Codex.\n- Плагиатството, копирането, преводът без изрично разрешение или качването на произведения, защитени с авторски права, са строго забранени.\n- Повторното нарушаване на авторски права води до постоянно спиране на акаунта и премахване на съдържание.\n\n3. СЪДЪРЖАНИЕ ЗА ЗРЕЛИ И ЧУВСТВИТЕЛНО\n- Историите, съдържащи теми за възрастни (насилие, явна романтика, психологически трилъри), трябва да бъдат надлежно маркирани с етикет 18+ за възрастни при публикуване.\n- Изрично съдържание без етикет или съдържание, включващо нараняване на непълнолетни, ще бъде изтрито за постоянно незабавно.\n\n4. ЧЕСТНА УПОТРЕБА И ПОВЕДЕНИЕ В ОБЩНОСТТА\n- Не изпращайте спам в секции за коментари, дискусионни табла или списъци за четене с промоционални връзки или неподходящо съдържание.\n- Манипулирането на показателите за четене, изкуственото повишаване на вота или ботинг акаунти е строго забранено.';

  @override
  String get contactUsTitle => 'Център за контакт и помощ';

  @override
  String get contactUsContent =>
      'НУЖДАЕТЕ СЕ ОТ ПОМОЩ ИЛИ ИМАТЕ ВЪПРОСИ? НИЕ СМЕ ТУК ЗА ВАС\n\n1. ОФИЦИАЛЕН ИМЕЙЛ ЗА ПОДДРЪЖКА\nЗа техническа помощ, запитвания за акаунти, въпроси за плащане/портфейл или обща обратна връзка:\n- Имейл: hello@codexstories.com\n- Типично време за реакция: В рамките на 24-48 работни часа.\n\n2. ПОДДРЪЖКА ЗА АВТОР И ПРОВЕРКА\nАко сте писател, кандидатстващ за статус на потвърдена значка, партньорство за приходи от абонамент или запитвания по договор:\n- Префикс на реда за тема: [Поддръжка на автор] или [Искане за проверка]\n- Изпратете до: hello@codexstories.com\n\n3. ИЗВЕСТИЯ ЗА СВАЛЯНЕ ЗА АВТОРСКИ ПРАВА И DMCA\nАко смятате, че съдържанието на Codex нарушава вашите авторски права, моля, предоставете:\n- Идентификация на защитеното с авторски права произведение.\n- URL адрес/връзка на материала в нарушение.\n- Доказателство за собственост и информация за контакт.\n- Изпратете до: hello@codexstories.com с тема [DMCA Notice].\n\n4. СОЦИАЛНИ И ОБЩНОСТНИ\nСледвайте нашите официални канали за актуализации на платформата, състезания по писане и предизвикателства за четене.';

  @override
  String get legalDisclosureFullContent =>
      'ПРАВНА ИНФОРМАЦИЯ, ПОЛИТИКА ЗА МОНЕТИЗАЦИЯ И ОТКАЗ ОТ ОТГОВОРНОСТ\nПоследна актуализация: 2026 г\n\n1. ИКОНОМИКА НА ЦИФРОВИ МОНЕТИ\n- Монетите, закупени в Codex, са виртуални стоки в приложението, използвани изключително за отключване на премиум глави, съвети на автори и достъп до ексклузивно съдържание.\n- Виртуалните монети не съдържат паричен еквивалент и не могат да бъдат възстановени или прехвърлени извън платформата.\n\n2. ПЕЧАЛБИ И ТЕГЛЕНИЯ НА ПИСАТЕЛ\n- Проверени писатели, които печелят монети чрез заключени глави, абонатни пропуски и съвети, могат да поискат фиатни изплащания чрез Writer Wallet.\n- Заявките за изплащане подлежат на минимални прагове за теглене, стандартна проверка за обработка и регионални данъчни разпоредби.\n\n3. ТАКСА ЗА ПЛАТФОРМА И ОПЕРАТИВНИ РАЗХОДИ\n- Codex запазва стандартна такса за платформа за покриване на сървърна инфраструктура, съхранение на данни в облака, комисионни за обработка на плащанията и непрекъсната поддръжка на функции.\n\n4. ОТКАЗ ОТ ОТГОВОРНОСТ\n- Всички генерирани от потребителите истории, коментари и дискусии представляват единствено възгледите на съответните им автори.\n- Codex не гарантира, че услугата ще бъде непрекъсната или без грешки, но се стреми към максимална надеждност и цялост на данните.';

  @override
  String get webGuestBannerText =>
      'Моля, влезте, за да четете истории и глави в Codex.';

  @override
  String get storyPricingSettings => 'Настройки за ценообразуване на историята';

  @override
  String get manageStory => 'Управлявайте';

  @override
  String get notificationsSeoDesc =>
      'Център за известия и обратна връзка на Codex.';

  @override
  String get notificationsSubtitle =>
      'Дейност по вашите истории, взаимодействия при четене и съобщения в общността';

  @override
  String get markAllReadSuccess =>
      'Всички известия са маркирани като прочетени.';

  @override
  String get supportAndFeedback => 'Поддръжка и обратна връзка';

  @override
  String get noNotificationsYet => 'Все още няма известия.';

  @override
  String get contactCodexTeam => 'Свържете се с екипа на Codex';

  @override
  String get contactCodexTeamDesc =>
      'Споделете вашите отзиви, идеи за функции или технически проблеми с нас.';

  @override
  String get feedbackSentSuccess =>
      'Вашата обратна връзка е изпратена успешно. благодаря ви';

  @override
  String get loginToViewNotifications => 'Влезте, за да видите вашите известия';

  @override
  String get leaderboardSeoDesc =>
      'Класация на Codex: най-високо класирани писатели, популярни произведения и най-активни читатели.';

  @override
  String get leaderboardSubtitle =>
      'Най-високо класирани писатели, популярни творби и най-активните читатели на Codex';

  @override
  String get metricReads => 'Чете';

  @override
  String get liste => 'списък';

  @override
  String get alinti => 'цитат';

  @override
  String get kategorilerVeKanallar => 'Категории и канали';

  @override
  String get tartismaBaslatAciklama =>
      'Споделете вашите мисли с общността, задавайте въпроси или обсъждайте теории.';

  @override
  String get reklamKoduHtmlScript =>
      'Рекламен код (HTML / скрипт / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'за бързо публикуване';

  @override
  String get gundemdekiKonular => 'Набиращи популярност теми';

  @override
  String get ilkTartismayiSenBaslat =>
      'Все още няма отворени теми тук. Бъдете първият, който започва дискусия!';

  @override
  String get etiketEkleHint =>
      'Добавяне на тагове (напр. #фантазия, #герои)...';

  @override
  String get tartismaIcerigi => 'Съдържание на дискусията';

  @override
  String get hikayeBagla => 'Прикачете история';

  @override
  String get reklamKoduHint =>
      'Поставете своя код <script>...</script> или <ins class=\'adsbygoogle\'>...</ins> тук';

  @override
  String get inceleDetay => 'Разгледайте';

  @override
  String get sohbetlerdeAra => 'Търсене в чатове...';

  @override
  String get bannerBaslik => 'Заглавие на банер';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Позволява естествени и скриптови рекламни разположения в уебсайта.';

  @override
  String get saatOnce => 'преди часове';

  @override
  String get lutfenBirBaslikGirin => 'Моля, въведете заглавие';

  @override
  String get sponsorlu => 'Спонсориран';

  @override
  String get sponsorluIcerik => 'Спонсорирано съдържание';

  @override
  String get gorsel => 'Изображение';

  @override
  String get kanallardaAra => 'Търсене в канали...';

  @override
  String get sen => 'Вие';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Дискусията е публикувана успешно!';

  @override
  String get oku => 'Прочетете';

  @override
  String get tartismaIcerikHint =>
      'какви са вашите мисли Пишете подробности тук...';

  @override
  String get hikayeSec => 'Изберете история';

  @override
  String get tartismaBasligiHint =>
      'Напишете убедително заглавие, обобщаващо основната тема...';

  @override
  String get sponsorluIcerikAciklama =>
      'Подбрани препоръки и съобщения на издатели за нашата общност.';

  @override
  String get baglantiPanoyaKopyalandi => 'Връзката е копирана в клипборда!';

  @override
  String get haftaninYazarlari => 'Писатели на седмицата';

  @override
  String get egik => 'Курсив';

  @override
  String get birHataOlustu => 'Възникна грешка';

  @override
  String get teoriVeInceleme => 'Теория и преглед';

  @override
  String get yenile => 'Опресняване';

  @override
  String get gorselEkle => 'Добавете изображение';

  @override
  String get ayarlarBasariylaKaydedildi => 'Настройките са запазени успешно!';

  @override
  String get lutfenBirIcerikGirin =>
      'Моля, въведете съдържанието на дискусията';

  @override
  String get yazarlarYukleniyor => 'Авторите се зареждат...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Персонализирани настройки за банер за спонсор/промоция';

  @override
  String get sonucBulunamadi => 'Няма намерени резултати';

  @override
  String get ornekBannerAciklama =>
      'напр.: Открийте новата ни фентъзи поредица сега!';

  @override
  String get yeniBirTartismaBaslat => 'Започнете нова дискусия';

  @override
  String get iptal => 'Отказ';

  @override
  String get dakikaOnce => 'преди минути';

  @override
  String get mesajlar => 'Съобщения';

  @override
  String get toplulukKurallariKisa =>
      'Използвайте уважителен език, предупреждавайте за спойлери и зачитайте авторските права.';

  @override
  String get ornekBannerBaslik => 'напр.: Избрана книга на седмицата';

  @override
  String get birKanalSecin => 'Изберете канал';

  @override
  String get reklamAyarlariniKaydet => 'Запазване на настройките за реклами';

  @override
  String get bannerHedefBaglanti => 'Целева връзка за банер (URL)';

  @override
  String get kanallar => 'Канали';

  @override
  String get reklamlariEtkinlestir => 'Активиране на реклами';

  @override
  String get tartismaBasligi => 'Заглавие на дискусията';

  @override
  String get kalin => 'Удебелен';

  @override
  String get hikayeAraHint => 'Търсете заглавие или автор на историята...';

  @override
  String get bagliHikaye => 'Приложена история';

  @override
  String get yeniBirSohbetBaslatin =>
      'Търсете или използвайте бутона за ново съобщение, за да започнете чат с читател или писател.';

  @override
  String get tartismayiYayinla => 'Публикуване на дискусия';

  @override
  String get profil => 'Профил';

  @override
  String get yazarlikTavsiyesi => 'Съвети за писане';

  @override
  String get kod => 'Код';

  @override
  String get reklamYonetimi => 'Управление на реклами';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Споделете своите мисли, теории или въпроси с общността...';

  @override
  String get reklamYonetimiAciklama =>
      'Конфигурирайте рекламни и спонсорски пространства в уебсайта.';

  @override
  String get toplulukKurallari => 'Насоки на общността';

  @override
  String get hikayeHakkinda => 'Относно Story';

  @override
  String get bannerAciklama => 'Описание на банера';

  @override
  String get bannerGorselUrl => 'URL адрес на банерно изображение';

  @override
  String get direktMesajlar => 'Директни съобщения';

  @override
  String get kesfet => 'Разгледайте';

  @override
  String get birSohbetSecin => 'Изберете чат';

  @override
  String get pulseSixtyLanguagesLiterature => 'Литература на 60 езика';

  @override
  String get pulseAudioStoriesAndNarration => 'Аудио истории и разкази';

  @override
  String get pulseInteractiveAndCoAuthored => 'Интерактивно и многоавторско';

  @override
  String get pulseWriterAndReaderClubs => 'Клубове за писатели и читатели';

  @override
  String get appleSignInAdminTitle => 'Вход с Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Показване или скриване на опцията Вход с Apple за уеб и мобилни потребители.';

  @override
  String get secureAuthNote =>
      'Сигурен и криптиран вход • Вашата поверителност е защитена';

  @override
  String get kitapKulubu => 'Книжен клуб';

  @override
  String get yazarlikTavsiyeleri => 'Съвети за писане';

  @override
  String get karakterAnalizi => 'Анализ на героите';

  @override
  String get evrenTasarimi => 'Създаване на светове';

  @override
  String get sesliHikayeler => 'Аудио истории';

  @override
  String get codexUyesi => 'Член на Codex';

  @override
  String get tartisma => 'Дискусия';

  @override
  String get tumAkis => 'Всички емисии';

  @override
  String get populerVeTrend => 'Популярни & Трендове';

  @override
  String get benimBasliklarim => 'Моите теми';

  @override
  String get okur => 'Читател';

  @override
  String get anladim => 'РАЗБРАХ';

  @override
  String get baglantiyiKopyala => 'Копиране на връзката';

  @override
  String get tartisBaglantiKopyalandi =>
      'Връзката към дискусията е копирана в клипборда!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Сигурни ли сте, че искате да изтриете този коментар?';

  @override
  String get yorumuSil => 'Изтриване на коментара';

  @override
  String get userProfileNotFoundDesc =>
      'Търсеният потребителски профил не съществува или е изтрит.';

  @override
  String get accountDeleted => 'Профилът е изтрит';

  @override
  String get accountDeletedDesc =>
      'Този потребител е изтрил профила си или той вече не е активен.';

  @override
  String get yazaraAboneOl => 'Абониране за автора';

  @override
  String get jetonPaketleri => 'Пакети с монети';

  @override
  String get codyBaglantisiKopyalandi =>
      'Връзката на Cody\'s е копирана в клипборда!';

  @override
  String get seckinIcerik => 'Премиум съдържание';

  @override
  String get yazarProfilineGit => 'КЪМ ПРОФИЛА';

  @override
  String get kayitliKitaplar => 'Запазени истории';

  @override
  String get kutuphanemdeAraHint =>
      'Търсене в библиотеката (заглавие, автор)...';

  @override
  String get sonEklenenler => 'Последно добавени';

  @override
  String get sonOkunanlar => 'Последно прочетени';

  @override
  String get dilVeBolge => 'Език и регион';

  @override
  String get gorselIipucu => 'Съвет за изображението';

  @override
  String get galeriyiAc => 'Отваряне на галерията';

  @override
  String get versiyon => 'Версия';

  @override
  String get bugunKatildin => 'Присъедини се днес';

  @override
  String get bugunKatildi => 'Присъедини се днес';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Все още не сте се абонирали за автори.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Можете да се абонирате за любимите си автори, за да ги подкрепите.';

  @override
  String get toplamAbonelik => 'Общо абонаменти';

  @override
  String get sizeOzelAvantajlar => 'Вашите ексклузивни предимства:';

  @override
  String get bolumOkundu => 'глави прочетени';

  @override
  String get kararSorusu => 'Въпрос за решение';

  @override
  String get kararSorusuOrnek => 'напр. Трябва ли Сара да отвори вратата?';

  @override
  String get henuzAbonenizBulunmuyor => 'Все още нямате абонати.';

  @override
  String get satinAlAction => 'КУПИ';

  @override
  String get tumunuSatinAl => 'Купете всички глави';

  @override
  String get tumBolumleriTekSeferdeAc => 'Отключете всички глави наведнъж';

  @override
  String get tumBolumlerAcildi => 'Всички глави са отключени! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Цените са обновени успешно! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Задайте цени за глави и масово отключване';

  @override
  String get yetersizBakiyeHata => 'Недостатъчен баланс или възникна грешка.';

  @override
  String get readAction => 'Четене';

  @override
  String get inceleAction => 'Преглед';

  @override
  String get yeniListeOlustur => 'Създаване на нов списък';

  @override
  String get koleksiyonOlusturuldu => 'Колекцията е създадена!';

  @override
  String get listeyiSil => 'Изтриване на списъка';

  @override
  String get listeSilindi => 'Списъкът е изтрит.';

  @override
  String get inLibrary => 'В библиотеката';

  @override
  String get addToLibrary => 'Добавяне към библиотеката';

  @override
  String get harikaExclamation => 'Страхотно!';

  @override
  String get abonelereSunulanAvantajlar => 'Предимства за абонатите:';

  @override
  String get toplamAbone => 'Общо абонати';

  @override
  String get communityNewsHeadline => 'Пулс на общността';

  @override
  String get communityLiveBadge => 'НА ЖИВО';

  @override
  String communityUserJoined(String name) {
    return '$name се присъедини към Codex! Добре дошли! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name публикува първата си книга: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name сподели нова история: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» набира популярност! 🔥';
  }

  @override
  String get communityJustNow => 'Току-що';

  @override
  String get communityViewAction => 'Вижте';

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
  String get exploreSubtitle => 'Открийте истории, вселени и автори';

  @override
  String get popularGenres => 'Популярни жанрове';

  @override
  String get genresCountSuffix => 'Жанрове';

  @override
  String get curatedBadge => 'Избрани';

  @override
  String get topTenBadge => 'ТОП 10';

  @override
  String get trendingRankBadge => 'НАБИРАЩИ ПОПУЛЯРНОСТ';

  @override
  String get storyCountUnit => 'творби';

  @override
  String get codexOriginalBadge => 'CODEX ОРИГИНАЛ';

  @override
  String get newReleases => 'Нови заглавия';

  @override
  String get popularAuthors => 'Популярни автори';

  @override
  String get anonymousUser => 'Анонимен';

  @override
  String get newBadge => 'НОВО';

  @override
  String get chapterDecisionPoll => 'АНКЕТА ЗА РЕШЕНИЕ В КРАЯ НА ГЛАВАТА';

  @override
  String get pollClosed => 'Приключила';

  @override
  String pollSubtitleDesc(int count) {
    return 'Авторът може да оформи следващата глава според резултатите • $count гласа';
  }

  @override
  String pollVoteCount(int count) {
    return '$count гласа';
  }

  @override
  String get endOfChapterPollTitle =>
      'Анкета за решение / прогноза в края на главата';

  @override
  String get addEndOfChapterPoll => 'Добави анкета в края на главата';

  @override
  String get endOfChapterPollDesc =>
      'Читателите могат да гласуват за изборите в историята в края на главата.';

  @override
  String get updateChapterAndPollDesc =>
      'Актуализиране на промените и настройките на анкетата.';

  @override
  String get pollBadge => 'Анкета';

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
