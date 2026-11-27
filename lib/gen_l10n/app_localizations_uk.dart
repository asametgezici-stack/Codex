// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Кодекс';

  @override
  String get codyTitle => 'Коді';

  @override
  String get codySubtitle => 'Знаходьте нові історії, проводячи пальцем';

  @override
  String get publish => 'Опублікувати';

  @override
  String get selectStoryOptional => '1. Виберіть «Історія» (необов’язково)';

  @override
  String get noStoryNeeded =>
      'Вам не обов’язково пов’язувати свою публікацію з історією.';

  @override
  String get independentPost => 'Незалежна пошта';

  @override
  String get selectColor => 'Виберіть Колір';

  @override
  String get sendMessage => 'Надіслати як повідомлення';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nЯ знайшов цього чудового Коді в додатку Codex! ✨\nЗавантажити зараз: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Створити Коді';

  @override
  String get livePreview => 'ПОПЕРЕДНІЙ ПЕРЕГЛЯД';

  @override
  String get quoteHint => 'Напишіть тут вражаючу цитату...';

  @override
  String get gradientPresets => 'Попередні налаштування градієнта';

  @override
  String get codySuccess => 'Коді успішно додано! 🎉';

  @override
  String get codyEmpty => 'Коді ще немає.';

  @override
  String get saved => 'Збережено';

  @override
  String get savedTeasersSubtitle => 'Ваші збережені публікації';

  @override
  String get noSavedTeasers => 'Ви ще не зберегли жодної публікації.';

  @override
  String get readingList => 'СПИСОК ПРОЧИТАННЯ';

  @override
  String get premiumMembership => 'Преміум членство';

  @override
  String get premiumBenefit => 'Необмежене читання та запис';

  @override
  String get readingHistory => 'Історія читання';

  @override
  String get coinStore => 'Магазин монет';

  @override
  String get dayMode => 'Режим дня';

  @override
  String get nightMode => 'Нічний режим';

  @override
  String get helpSupport => 'Допомога та підтримка';

  @override
  String get shareApp => 'Поділитися додатком';

  @override
  String get viewProfile => 'Переглянути профіль';

  @override
  String get shareAppText =>
      'Codex - Платформа для читання та написання оповідань\n\nВідкривайте тисячі історій, пишіть власні!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Відкрийте для себе';

  @override
  String get noDiscoverContent => 'Ще немає вмісту для пошуку.';

  @override
  String sharedTeaser(String title) {
    return 'Поділився Коді: $title';
  }

  @override
  String sentTo(String name) {
    return 'Надіслано до $name';
  }

  @override
  String get sendToFriend => 'Надіслати другу';

  @override
  String get searchFriend => 'Пошук друзів...';

  @override
  String get ok => 'добре';

  @override
  String get cancel => 'Скасувати';

  @override
  String get delete => 'Видалити';

  @override
  String error(String errorMessage) {
    return 'Помилка: $errorMessage';
  }

  @override
  String get loading => 'Завантаження...';

  @override
  String get trendingStories => 'Популярні історії 🔥';

  @override
  String get bestOfWeek => 'Найкраще за тиждень';

  @override
  String get bestOfWeekDesc => 'Найчитаніші цього тижня';

  @override
  String get hiddenGems => 'Приховані дорогоцінні камені';

  @override
  String get hiddenGemsDesc => 'Чекає на відкриття';

  @override
  String get shortAndSweet => 'Коротко та солодко';

  @override
  String get shortAndSweetDesc => 'Історії, які можна завершити за один раз';

  @override
  String get featuredCollections => 'Рекомендовані колекції';

  @override
  String get freshAuthors => 'СВІЖІ АВТОРИ🌟';

  @override
  String get waitingToBeDiscovered => 'ЧЕКАЄМО, ЩОБ НАС ВІДКРИТІ 💎';

  @override
  String get whatsYourMood => 'який у вас настрій';

  @override
  String get moodSad => 'Сумно';

  @override
  String get moodExciting => 'Захоплюючий';

  @override
  String get moodRomantic => 'Романтичний';

  @override
  String get moodScary => 'Страшно';

  @override
  String get moodRelaxing => 'розслаблюючий';

  @override
  String get moodMysterious => 'Загадковий';

  @override
  String get moodFunny => 'Смішно';

  @override
  String get processing => 'Обробка...';

  @override
  String get save => 'зберегти';

  @override
  String get update => 'оновлення';

  @override
  String get add => 'додати';

  @override
  String get close => 'Закрити';

  @override
  String get send => 'Надіслати';

  @override
  String get share => 'Поділіться';

  @override
  String get message => 'повідомлення';

  @override
  String get linkCopied => 'Посилання скопійовано в буфер обміну';

  @override
  String get edit => 'Редагувати';

  @override
  String get remove => 'видалити';

  @override
  String get unknown => 'Невідомий';

  @override
  String get status => 'Статус';

  @override
  String get reject => 'Відхиляти';

  @override
  String get pay => 'платити';

  @override
  String get price => 'Ціна';

  @override
  String get yes => 'так';

  @override
  String get no => 'немає';

  @override
  String get all => 'всі';

  @override
  String loginFailed(String error) {
    return 'Помилка входу: $error';
  }

  @override
  String generalError(String message) {
    return 'Загальна помилка: $message';
  }

  @override
  String get googleUser => 'Користувач Google';

  @override
  String get defaultBioReader => 'Привіт, я новий читач!';

  @override
  String get defaultBioWriter => 'Привіт, я новачок!';

  @override
  String get fillAllFields => 'Будь ласка, заповніть усі поля.';

  @override
  String get ageRestrictionError =>
      'Вам має бути не менше 13 років, щоб користуватися цією програмою.';

  @override
  String get unknownError => 'Сталася помилка, спробуйте ще раз.';

  @override
  String get login => 'Логін';

  @override
  String get signup => 'Зареєструватися';

  @override
  String get email => 'Електронна пошта';

  @override
  String get invalidEmail => 'Ви ввели недійсну адресу електронної пошти.';

  @override
  String get username => 'Ім\'я користувача';

  @override
  String get usernameHint => 'Наприклад: книжковий хробак';

  @override
  String get usernameLengthError => 'Мінімум 4 символи.';

  @override
  String get usernameSpaceError => 'Не може містити пробіли.';

  @override
  String get password => 'Пароль';

  @override
  String get passwordLengthError => 'Мінімум 6 символів.';

  @override
  String get gender => 'Стать';

  @override
  String get female => 'Жінка';

  @override
  String get male => 'Чоловік';

  @override
  String get preferNotToSay => 'Краще не говорити';

  @override
  String get birthDate => 'Дата народження';

  @override
  String get select => 'Виберіть';

  @override
  String get or => 'або';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Немає облікового запису? Зареєструватися';

  @override
  String get haveAccountLogin => 'Вже маєте акаунт? Логін';

  @override
  String get oneLastStep => 'Останній крок! 🎉';

  @override
  String get completeInfoToContinue =>
      'Заповніть свою інформацію, щоб продовжити.';

  @override
  String get chooseUsername => 'Виберіть ім\'я користувача';

  @override
  String get completeRegistration => 'Повна реєстрація';

  @override
  String get loginNeededTitle => 'Потрібен вхід';

  @override
  String get loginNeededSubtitle => 'Щоб виконати цю дію, вам потрібно увійти.';

  @override
  String get signInWithGoogle => 'Увійдіть за допомогою Google';

  @override
  String get signInWithApple => 'Увійдіть за допомогою Apple';

  @override
  String get otherLoginOptions => 'Інші параметри входу';

  @override
  String get writerPortal => 'ПИСЬМЕННИКИЙ ПОРТАЛ';

  @override
  String get continuingStories => 'ТРИВАЄ';

  @override
  String get completedStories => 'ЗАВЕРШЕНО';

  @override
  String get saving => 'ЗБЕРЕЖЕННЯ...';

  @override
  String get storyPublished => 'ІСТОРІЯ ПУБЛІКУВАНА!';

  @override
  String get draftCreated => 'ЧЕРНЕТКУ СТВОРЕНО!';

  @override
  String get writeNewStory => 'НАПИШИ НОВУ ІСТОРІЮ';

  @override
  String get noCompletedStories => 'У вас ще немає завершених історій.';

  @override
  String get noStoriesYet => 'У вас ще немає історій.';

  @override
  String get untitled => 'БЕЗ НАЗВИ';

  @override
  String get draft => 'ПРОЕКТ';

  @override
  String get createNewStory => 'СТВОРИТИ НОВУ ІСТОРІЮ';

  @override
  String get create => 'СТВОРИТИ';

  @override
  String get selectCover => 'ВИБРАТИ ОБКЛАДКУ';

  @override
  String get storyTitleLabel => 'НАЗВА ОПОВІДАННЯ';

  @override
  String get categoriesLabel => 'КАТЕГОРІЇ (ВИБЕРІТЬ ЛИШЕ 1)';

  @override
  String get selectCategory => 'ВИБЕРІТЬ КАТЕГОРІЮ';

  @override
  String get selectCategorySingle => 'ОБЕРІТЬ КАТЕГОРІЮ (ЛИШЕ 1)';

  @override
  String get heroes => 'ГЕРОЇ';

  @override
  String get addCharacterName => 'ДОДАТИ ІМ\'Я ПЕРСОНАЖА';

  @override
  String get targetAudience => 'ЦІЛЬОВА АУДИТОРІЯ';

  @override
  String get adultLabel => 'ДОРОСЛИЙ (18+)';

  @override
  String get descriptionIntro => 'ОПИС / ВСТУП';

  @override
  String get writeIntroWithAI => 'Напишіть вступ за допомогою ШІ';

  @override
  String get summaryHint =>
      'Напишіть вступ або короткий виклад, який захопить читачів...';

  @override
  String get addTagHint => 'Додати тег (натисніть Enter)';

  @override
  String get copyrights => 'АВТОРСЬКІ ПРАВА';

  @override
  String get copyrightType => 'ТИП АВТОРСЬКОГО ПРАВА';

  @override
  String get allRightsReserved => 'Всі права захищено';

  @override
  String get allRightsReservedDesc =>
      'Усі права на цей твір належать автору. Жодна його частина не може бути відтворена без дозволу.';

  @override
  String get publicDomain => 'Громадське надбання';

  @override
  String get publicDomainDesc =>
      'Ця робота вільна від обмежень авторського права. Будь-хто може використовувати, змінювати та поширювати його.';

  @override
  String get creativeCommonsAttribution =>
      'Creative Commons (посилання на авторство)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Інші можуть ділитися цією роботою та адаптувати її за умови, що вони вкажуть належне ім’я автора.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (некомерційний)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Інші можуть ділитися цією роботою та адаптувати її лише для некомерційних цілей із кредитом.';

  @override
  String get copyrightAccept =>
      'Я прочитав правила авторського права та погоджуюся, що моя історія є оригінальною.';

  @override
  String get aiRequirementWarning =>
      'Будь ласка, введіть назву, категорію та принаймні один символ для ШІ.';

  @override
  String get aiGenerating => 'ШІ пише вступ до історії... 🤖';

  @override
  String get introCreated => 'Інтро створено! ✨';

  @override
  String get aiNoResponse => 'AI не міг відповісти.';

  @override
  String get draftManagement => 'УПРАВЛІННЯ ПРОЕКТОМ';

  @override
  String get published => 'ОПУБЛІКОВАНО';

  @override
  String get completed => 'ЗАВЕРШЕНО';

  @override
  String get storyCompletedMsg =>
      'Історія буде позначена як ЗАВЕРШЕНА.\nЦе вказує на те, що історія закінчена, і нових розділів не буде.\n\nІсторія переміститься на вкладку «Завершено».';

  @override
  String get storyContinuingMsg =>
      'Історія буде позначена як ТРИВАЮЧА та переміщена на вкладку «Поточні».';

  @override
  String get completeStoryQuestion => 'Повна історія?';

  @override
  String get continueStoryQuestion => 'Продовжити історію?';

  @override
  String get storyCompletedSuccess => 'Історія завершена! 🎉';

  @override
  String get storyReactivated => 'Історія знову активована.';

  @override
  String get editStoryDetails => 'Редагувати подробиці історії';

  @override
  String get isStoryPaidQuestion => 'Чи буде ця історія оплачена?';

  @override
  String get publishing => 'Публікація...';

  @override
  String get storyPublishedSuccess => 'Історія опублікована!';

  @override
  String get chapterUpdated => 'Розділ оновлено!';

  @override
  String get chapterAdded => 'Розділ додано';

  @override
  String get wordCountBonus => '🌟 1000+ слів! Зароблені бали.';

  @override
  String get chapterDeleted => 'Розділ видалено.';

  @override
  String get deleteStoryQuestion => 'ВИДАЛИТИ ІСТОРІЮ?';

  @override
  String get deleteStoryWarning =>
      'Цю дію не можна скасувати.\n\n- Історія буде видалена з бази даних.\n- Усі розділи будуть видалені.\n– З читацьких бібліотек буде вилучено.\n\nВи впевнені?';

  @override
  String get yesDelete => 'Так, видалити';

  @override
  String get generalStats => 'ЗАГАЛЬНА СТАТИСТИКА';

  @override
  String get totalWords => 'ВСЬОГО СЛІВ';

  @override
  String get totalComments => 'ВСЬОГО КОМЕНТАРІВ';

  @override
  String get totalLikes => 'ВСЬОГО ЛАЙКІВ';

  @override
  String get readDuration => 'ЧИТАТИ ТРИВАЛІСТЬ';

  @override
  String get chapterInteractionAnalysis => 'РОЗДІЛ АНАЛІЗ ВЗАЄМОДІЇ';

  @override
  String get mostRatedChapter => 'НАЙБІЛЬШ РЕЙТИНГОВИЙ РОЗДІЛ';

  @override
  String get mostCommentedChapter => 'НАЙБІЛЬШ КОМЕНТОВАНИЙ РОЗДІЛ';

  @override
  String get scopeAnalysis => 'АНАЛІЗ ОБСЯГІВ';

  @override
  String get longestChapter => 'НАЙДОВШИЙ РОЗДІЛ';

  @override
  String get shortestChapter => 'НАЙКОРОТШИЙ РОЗДІЛ';

  @override
  String get noData => 'Немає даних';

  @override
  String get noChaptersAdded => 'ГЛАВ ЩЕ НЕ ДОДАНО.';

  @override
  String get scheduled => 'ЗАПЛАНОВАНО';

  @override
  String get publishToAddChapters =>
      'ПЕРШИМ ПУБЛІКУЙТЕ ІСТОРІЮ, ЩОБ ДОДАТИ РОЗДІЛИ.';

  @override
  String get writeNewChapter => 'НАПИШІТЬ НОВИЙ РОЗДІЛ';

  @override
  String get untitledChapter => 'Розділ без назви';

  @override
  String get editorLoadError => 'Помилка завантаження редактора';

  @override
  String get chapterUpper => 'ГЛАВА';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Продовжити історію';

  @override
  String get aiContinueDesc => 'Аналізує попередні розділи та продовжує.';

  @override
  String get createDraftScene => 'Створити чернетку/сцену';

  @override
  String get aiDraftDesc => 'Дайте тему та героїв, створіть сцену.';

  @override
  String get fixGrammar => 'Виправити граматику та порядок';

  @override
  String get aiFixDesc => 'Редагує поточний текст.';

  @override
  String get sceneCreator => 'Творець сцени';

  @override
  String get sceneTopic => 'Сцена Тема / Подія';

  @override
  String get sceneTopicHint => 'Приклад: Ахмед знаходить стару скриню...';

  @override
  String get sceneCharacters => 'Персонажі сцени';

  @override
  String get sceneCharactersHint => 'Наприклад: Ахмед, Айше...';

  @override
  String get aiReadingHistory => 'Читання минулих розділів і продовження... 📖';

  @override
  String get storyContinued => 'Історія має продовження! ✨';

  @override
  String get turkish => 'турецька';

  @override
  String get english => 'англійська';

  @override
  String get russian => 'російська';

  @override
  String get german => 'Німецький';

  @override
  String get french => 'французька';

  @override
  String get spanish => 'Іспанська';

  @override
  String get italian => 'італійська';

  @override
  String get aiThinking => 'ШІ думає... 🤖';

  @override
  String get added => 'Додано';

  @override
  String get aiResults => 'Результати AI';

  @override
  String get publishingOptions => 'Параметри публікації';

  @override
  String get publishNow => 'Опублікувати зараз';

  @override
  String get publishNowDesc => 'Розділ стає видимим одразу.';

  @override
  String get schedulePublish => 'Публікація розкладу';

  @override
  String get schedulePublishDesc => 'Прокрутіть, щоб вибрати дату та час.';

  @override
  String get selectDate => 'Виберіть Дата';

  @override
  String get deleteChapter => 'Видалити розділ';

  @override
  String get deleteChapterConfirm =>
      'Ви впевнені, що хочете видалити цю главу?';

  @override
  String get draftSaved => 'Чернетку збережено.';

  @override
  String get editChapter => 'Редагувати розділ';

  @override
  String get newChapter => 'Нова глава';

  @override
  String get chapterTitleLabel => 'Назва глави';

  @override
  String wordCount(int count) {
    return '$count Слова';
  }

  @override
  String get attention => 'УВАГА!';

  @override
  String get seederWarning =>
      'Це додасть до бази даних 50 користувачів і сотні історій. Продовжити?';

  @override
  String get seederSuccess => 'Тестові дані успішно створено!';

  @override
  String get fixingData => 'Виправлення даних... Зачекайте.';

  @override
  String get dataFixed => 'Дані успішно виправлено! Ви можете шукати зараз.';

  @override
  String get logoUpdated => 'ЛОГОТИП ОНОВЛЕНО!';

  @override
  String get logoReset => 'СКИНУТИ ДО ЛОГОТИПУ ЗА ПРОМОВЧАННЯМ.';

  @override
  String get paymentSuccess => 'ОПЛАТА ПРОЙДЕНА.';

  @override
  String get requestRejected => 'ЗАПИТ ВІДХИЛЕНО';

  @override
  String get userVerified => 'КОРИСТУВАЧ ПЕРЕВІРЕНО! ДАНО СИНЮ ГАЛОЧКУ.';

  @override
  String get featuredLimitError => 'ДО ВІТРИНИ МОЖНА ДОДАТИ ЛИШЕ 5 КНИГ.';

  @override
  String get addedToFeatured => 'КНИГУ ДОДАНО ДО ВІТРИНИ!';

  @override
  String get removedFromFeatured => 'КНИГУ ЗНЯТО З ВІТРИНИ!';

  @override
  String get addNewPackage => 'ДОДАТИ НОВИЙ ПАКЕТ';

  @override
  String get editPackage => 'РЕДАГУВАТИ ПАКЕТ';

  @override
  String get coinAmountHint => 'КІЛЬКІСТЬ МОНЕТ (НАПРИКЛАД: 100)';

  @override
  String get priceHint => 'ЦІНА (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Підтвердження видалення';

  @override
  String get packageDeleteWarning => 'ЦЕЙ ПАКУНОК БУДЕ ВИДАЛЕНО З МАГАЗИНУ.';

  @override
  String get adminPanel => 'АДМІНІСТРАЦІЙНА ПАНЕЛЬ';

  @override
  String get dashboard => 'ПРИЛАДОВА ПАНЕЛЬ';

  @override
  String get sales => 'ПРОДАЖ';

  @override
  String get payments => 'ОПЛАТИ';

  @override
  String get approvals => 'СХВАЛЕННЯ';

  @override
  String get store => 'МАГАЗИН';

  @override
  String get showcase => 'ВІТРИНА';

  @override
  String get settings => 'НАЛАШТУВАННЯ';

  @override
  String get generalStatus => 'ЗАГАЛЬНИЙ СТАН';

  @override
  String get totalRevenue => 'ЗАГАЛЬНИЙ ДОХОД';

  @override
  String get totalExpense => 'ЗАГАЛЬНА ВИТРАТКА';

  @override
  String get netProfit => 'ЧИСТИЙ ПРИБУТОК';

  @override
  String get totalSales => 'Загальний обсяг продажів';

  @override
  String get paidRequests => 'ПЛАТНІ ЗАЯВКИ';

  @override
  String get databaseTools => 'ІНСТРУМЕНТИ БАЗИ ДАНИХ';

  @override
  String get createTestData => 'СТВОРИТИ ТЕСТОВІ ДАНІ (50 КОРИСТУВАЧІВ)';

  @override
  String get fixData => 'ВИПРАВИТИ ІСНУЮЧІ ДАНІ (додати ключові слова)';

  @override
  String get searchNameOrEmail => 'ШУКАЙТЕ ІМ\'Я АБО ЕЛЕКТРОННУ ПОШТУ';

  @override
  String get noRecordFound => 'ЗАПИС НЕ ЗНАЙДЕНО.';

  @override
  String get noRequests => 'БЕЗ АПЕЛЯЦІЙ.';

  @override
  String get noPendingRequests => 'НЕМАЄ РОЗГЛЯНУТИХ АПЕЛЯЦІЙ.';

  @override
  String get noEmail => 'НЕМАЄ ЕЛЕКТРОННОЇ ПОШТИ';

  @override
  String get noPackagesAdd => 'БЕЗ ПАКЕТІВ. ДОДАТИ (+)';

  @override
  String get codexCoin => 'МОНЕТА CODEX';

  @override
  String get searchBookTitle => 'ШУКАТИ НАЗВУ КНИГИ...';

  @override
  String get bookNotFound => 'КНИГА НЕ ЗНАЙДЕНА.';

  @override
  String showcaseNumber(int number) {
    return 'Номер вітрини: $number';
  }

  @override
  String get addToShowcase => 'ДОДАТИ ДО ВІТРИНИ';

  @override
  String get full5of5 => 'ПОВНИЙ (5/5)';

  @override
  String get appearanceLogo => 'ЗОВНІШНИЙ ВИД І ЛОГОТИП';

  @override
  String get currentLogo => 'ПОТОЧНИЙ ЛОГОТИП';

  @override
  String get uploadLogo => 'ЗАВАНТАЖИТИ ЛОГОТИП';

  @override
  String get resetToDefault => 'СКИНУТИ ДО ЗАМОВЧУВАННЯ';

  @override
  String logoSize(int size) {
    return 'РОЗМІР ЛОГОТИПА: ${size}px';
  }

  @override
  String get themeColors => 'ТЕМАТИЧНІ КОЛЬОРИ';

  @override
  String get primaryColor => 'Основний колір';

  @override
  String get backgroundColor => 'КОЛІР ФОНУ';

  @override
  String get pickColor => 'Виберіть колір';

  @override
  String get editorsChoice => 'ВИБІР РЕДАКТОРА';

  @override
  String get readNow => 'ПРОЧИТАЙТЕ ЗАРАЗ';

  @override
  String get storiesOfTheDay => 'ІСТОРІЇ ДНЯ 📅';

  @override
  String get completedStoriesSection => 'ЗАВЕРШЕНІ ІСТОРІЇ ✅';

  @override
  String get codexPicks => 'ВИБІР КОДЕКС ✨';

  @override
  String get immersiveStories => 'ІММЕРСІЙНІ ІСТОРІЇ 😲';

  @override
  String get codexOriginals => 'ОРИГІНАЛИ КОДЕКСУ';

  @override
  String get popularTrend => 'ПОПУЛЯРНЕ І ТРЕНДОВЕ';

  @override
  String get browseCategories => 'ПЕРЕГЛЯНУТИ КАТЕГОРІЇ';

  @override
  String get homeTab => 'додому';

  @override
  String get exploreTab => 'ДОСЛІДЖУЙТЕ';

  @override
  String get writeTab => 'Напишіть';

  @override
  String get libraryTab => 'БІБЛІОТЕКА';

  @override
  String get profileTab => 'ПРОФІЛЬ';

  @override
  String get codexAiEnabled => 'CODEX AI УВІМКНЕНО';

  @override
  String get aiRequirementTitle => '💡 Системні вимоги';

  @override
  String get aiRequirementBody =>
      'Codex AI — це високопродуктивний інтелект, який дозволяє взаємодіяти з героями історії в реальному часі. Для найкращого досвіду ми рекомендуємо такі характеристики:';

  @override
  String get aiWarningRisk =>
      '⚠️ Попередження: пристрої, які не відповідають вимогам, можуть мати затримку або несподівані збої.';

  @override
  String get aiMinRam =>
      '• Мінімум 4 ГБ оперативної пам’яті (рекомендується 6 ГБ+)';

  @override
  String get aiGpuRequired => '• GPU з підтримкою OpenCL';

  @override
  String get startAiChat => 'Запустіть AI Chat';

  @override
  String get writersOfWeek => 'ПИСЬМЕННИКИ ТИЖНЯ';

  @override
  String get mostActive => 'НАЙАКТИВНІШИЙ';

  @override
  String get continueReading => 'ПРОДОВЖИТИ ЧИТАТИ';

  @override
  String get whereYouLeftOff => 'Де ви зупинилися';

  @override
  String get noStories => 'Історій ще немає.';

  @override
  String get writersFlow => 'Письменницький потік';

  @override
  String get storyDownloading => 'Завантаження історії...';

  @override
  String get downloadComplete => 'Завантаження завершено!';

  @override
  String get deleteConfirmationTitle => 'Видалити?';

  @override
  String get deleteConfirmationBody =>
      'Ця історія буде видалена з вашого пристрою.';

  @override
  String get downloadsDeleted => 'Завантаження видалено.';

  @override
  String get addedToLibrary => 'Додано до бібліотеки!';

  @override
  String get removedFromLibrary => 'Вилучено з бібліотеки.';

  @override
  String get offlineWarning => 'Немає Інтернету, історія не завантажена.';

  @override
  String get offlineSelectChapter =>
      'Режим офлайн: будь ласка, виберіть розділ.';

  @override
  String get noChapters => 'Ще немає розділів.';

  @override
  String get chapter => 'Розділ';

  @override
  String get chapters => 'Розділи';

  @override
  String get chapterNotDownloaded => 'Цей розділ не завантажується!';

  @override
  String get lockedChapter => 'Заблокований розділ';

  @override
  String get lockedContentWarning =>
      'Це оригінальний вміст Codex. Ви повинні розблокувати, щоб читати.';

  @override
  String get unlock => 'Розблокувати';

  @override
  String get unlockCost => 'Вартість: 5 монет';

  @override
  String get chapterUnlockedEnjoy => 'Розділ розблоковано! Насолоджуйтесь.';

  @override
  String get insufficientCoins => 'Недостатня кількість монет';

  @override
  String get insufficientCoinsBody =>
      'Вам не вистачає балансу. Піти в магазин?';

  @override
  String get goToStore => 'Перейдіть до магазину';

  @override
  String get tipSent => 'Пораду надіслано!';

  @override
  String get supportAuthor => 'Автор підтримки';

  @override
  String get supportAuthorBody =>
      'Якщо вам сподобалася ця історія, ви можете надіслати монети, щоб підтримати автора.';

  @override
  String get likes => 'Лайки';

  @override
  String get comments => 'Коментарі';

  @override
  String get views => 'погляди';

  @override
  String get readingTime => 'хв. читання';

  @override
  String get offlineMode => 'Автономний режим';

  @override
  String get storyDownloadedOfflineMsg =>
      'Ця історія завантажена. Можна починати читати.';

  @override
  String get deleteOfflineData => 'Видалити історію (дані офлайн)';

  @override
  String get noInternetOrStoryNotFound =>
      'Немає Інтернету чи історії не знайдено.';

  @override
  String get author => 'Автор';

  @override
  String get noSummary => 'Немає резюме.';

  @override
  String get summary => 'Резюме';

  @override
  String get characters => 'Герої';

  @override
  String get adultWarning => 'ДОРОСЛИЙ (18+)';

  @override
  String get general => 'Загальний';

  @override
  String get copyrightUnknown => 'Авторські права невідомі';

  @override
  String get startReading => 'Почніть читати';

  @override
  String get youMayAlsoLike => 'Вам також може сподобатися';

  @override
  String get cost5Coins => 'Вартість: 5 монет';

  @override
  String get chapterUnlockedMsg => 'Розділ розблоковано! Насолоджуйтесь.';

  @override
  String get tipSentMsg => 'Пораду надіслано!';

  @override
  String get downloadCompleteMsg => 'Завантаження завершено!';

  @override
  String get insufficientBalance => 'НЕДОСТАТНИЙ БАЛАНС';

  @override
  String get tipSentSuccess => 'ПОРАДУ НАДІСЛАНО! 🎉';

  @override
  String get chapterLockedTitle => 'Розділ заблоковано';

  @override
  String get chapterLockedDesc =>
      'Ви повинні розблокувати цей розділ Codex Original, щоб прочитати.';

  @override
  String get unlockWith5Coins => 'Розблокуйте за 5 монет';

  @override
  String get addInlineComment => 'Додати вбудований коментар';

  @override
  String get commentedText => 'Прокоментований текст:';

  @override
  String get yourComment => 'Ваш коментар:';

  @override
  String get writeYourOpinion => 'Напишіть свою думку...';

  @override
  String get saveComment => 'Зберегти коментар';

  @override
  String get inlineCommentSaved => 'Вбудований коментар збережено!';

  @override
  String get chapterComments => 'Коментарі до розділу';

  @override
  String get inlineComments => 'Вбудовані коментарі';

  @override
  String get beFirstToComment => 'Залиште перший коментар!';

  @override
  String get noInlineComments =>
      'Ще немає внутрішніх коментарів. Виберіть текст, щоб додати його!';

  @override
  String get writeChapterComment => 'Напишіть свій коментар...';

  @override
  String get commentSent => 'Коментар надіслано!';

  @override
  String get appearanceSettings => 'Налаштування зовнішнього вигляду';

  @override
  String get theme => 'Тема';

  @override
  String get dayTheme => 'День';

  @override
  String get sepiaTheme => 'сепія';

  @override
  String get nightTheme => 'ніч';

  @override
  String get fontSize => 'Розмір шрифту';

  @override
  String get fontType => 'Тип шрифту';

  @override
  String get defaultFont => 'За замовчуванням';

  @override
  String get serifFont => 'Засічки';

  @override
  String get monospaceFont => 'Моноширинні';

  @override
  String get supportWriterTitle => 'АВТОР ПІДТРИМКИ 🎁';

  @override
  String get supportWriterDesc => 'Надішліть монети, щоб подякувати автору.';

  @override
  String get editProfile => 'РЕДАГУВАТИ ПРОФІЛЬ';

  @override
  String get setProfilePic => 'Установити зображення профілю';

  @override
  String get setCoverPic => 'Встановити обкладинку';

  @override
  String get usernameError =>
      'Ім\'я користувача має містити принаймні 4 символи без пробілів.';

  @override
  String get basicInfo => 'ОСНОВНА ІНФОРМАЦІЯ';

  @override
  String get displayName => 'ВІДОБРАЖЕНЕ ІМ\'Я';

  @override
  String get usernameLabel => 'ІМ\'Я КОРИСТУВАЧА';

  @override
  String get bioLabel => 'БІО';

  @override
  String get details => 'ДЕТАЛІ';

  @override
  String get location => 'МІСЦЕ';

  @override
  String get birthDateLabel => 'ДАТА НАРОДЖЕННЯ (ДД-ММ-РРРР)';

  @override
  String get writingStyle => 'Стиль письма';

  @override
  String get website => 'ВЕБ-САЙТ';

  @override
  String get favGenre => 'Улюблений жанр';

  @override
  String get updateFullStory => 'Оновити повну історію';

  @override
  String get updated => 'Оновлено!';

  @override
  String get writerWallet => 'Гаманець письменника 💰';

  @override
  String get pleaseLogin => 'Будь ласка, увійдіть.';

  @override
  String get walletNotFound => 'Дані гаманця не знайдено.';

  @override
  String get activateWallet => 'Активуйте Wallet';

  @override
  String get totalEarnings => 'Загальний прибуток';

  @override
  String get earned => 'Зароблено';

  @override
  String get commission => 'Комісія';

  @override
  String get net => 'чистий';

  @override
  String get withdrawMoney => 'Зняти гроші';

  @override
  String get lastTransactions => 'Останні транзакції';

  @override
  String get noTransactions => 'Угод ще немає.';

  @override
  String get boughtChapter => 'купив главу';

  @override
  String get withdrawalRequest => 'Запит на зняття коштів';

  @override
  String withdrawableAmount(double amount) {
    return 'Можливість зняття: $amount ₺';
  }

  @override
  String get fullName => 'ПІБ';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Сума (TL)';

  @override
  String get submitRequest => 'Надіслати запит';

  @override
  String get requestReceived => 'Отримано запит на зняття!';

  @override
  String get newFollower => 'Новий підписник 🎉';

  @override
  String get startedFollowingYou => 'почав стежити за вами!';

  @override
  String get unfollow => 'Скасувати підписку';

  @override
  String get follow => 'Слідуйте';

  @override
  String get weeklyRank => 'ТИЖНЕВИЙ РАНГ';

  @override
  String youAreRanked(int rank) {
    return 'ВИ В РЕЙТИНГУ #$rank';
  }

  @override
  String get readingStats => 'СТАТИСТИКА ЧИТАННЯ';

  @override
  String get words => 'СЛОВА';

  @override
  String get books => 'КНИГИ';

  @override
  String get points => 'ОЧКИ';

  @override
  String get streak => 'СМУЖКА';

  @override
  String get badgeCollection => 'ЗБІР БЕЙДЖІВ';

  @override
  String get favGenres => 'УЛЮБЛЕНІ ЖАНРИ';

  @override
  String get viewTable => 'ПЕРЕГЛЯНУТИ ТАБЛИЦЮ';

  @override
  String get stories => 'ІСТОРІЇ';

  @override
  String get boards => 'ДОШКИ';

  @override
  String get achievements => 'ДОСЯГНЕННЯ';

  @override
  String get about => 'ПРО';

  @override
  String get addNewPhoto => 'ДОДАТИ НОВЕ ФОТО';

  @override
  String get uploading => 'Завантаження...';

  @override
  String get boardEmpty => 'ДОШКА ПОРОЖНЯ';

  @override
  String get sharePhoto => 'ПОДІЛИТИСЯ ФОТО';

  @override
  String get writeDescription => 'Напишіть опис...';

  @override
  String get fastUploadStarted => 'Розпочато швидке завантаження...';

  @override
  String get success => 'УСПІХУ!';

  @override
  String get deletePhotoWarning =>
      'Це фото буде остаточно видалено з вашої дошки.';

  @override
  String get photoDeleted => 'Фото видалено.';

  @override
  String get wordHunter => 'МИСЛИВЦЬ ЗА СЛОВАМИ';

  @override
  String get chapterBeast => 'ГЛАВА ЗВІР';

  @override
  String get masterWriter => 'МАЙСТЕР ПИСЬМЕННИК';

  @override
  String get wordWizard => 'ЧАРІВНИК СЛОВА';

  @override
  String get commentator => 'КОМЕНТАТОР';

  @override
  String get critic => 'КРИТИК';

  @override
  String get phenomenon => 'ФЕНОМЕН';

  @override
  String get explorer => 'ДОСЛІДНИК';

  @override
  String get streakCatcher => 'ЛОВЦЯ СМУГ';

  @override
  String get librarian => 'БІБЛІОТЕКАР';

  @override
  String noStoriesInCat(String category) {
    return 'Немає історій у \"$category\".';
  }

  @override
  String get messages => 'Повідомлення';

  @override
  String get noMessagesYet => 'Поки немає повідомлень.';

  @override
  String get searchUser => 'Пошук користувача...';

  @override
  String get userNotFound => 'Користувача не знайдено';

  @override
  String get noChatHistory => 'Без історії. передай привіт! 👋';

  @override
  String get photoMessage => '📷 Фото';

  @override
  String get writeMessage => 'Написати повідомлення...';

  @override
  String get rooms => 'Кімнати';

  @override
  String get pinnedMessages => 'Закріплені повідомлення';

  @override
  String slowModeHint(int count) {
    return 'Активний повільний режим (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Повідомлення в $roomName...';
  }

  @override
  String get searchMessagesHint => 'Шукати в повідомленнях...';

  @override
  String get channelType => 'Тип каналу';

  @override
  String get generalChannel => 'Загальні (кожен може публікувати)';

  @override
  String get announcementChannel => 'Канал анонсів';

  @override
  String get onlyAdminsCanPost => 'Тільки адміністратори можуть публікувати.';

  @override
  String get channelName => 'Назва каналу';

  @override
  String get readingBuddy => 'Читаючий приятель';

  @override
  String get matchModeClosed => 'Режим матчу закрито';

  @override
  String get matchModeDesc =>
      'Увімкніть систему підбору, щоб зустріти людей, які читають ті самі книги, що й ви.\n\nВаші фотографії та інтереси діятимуть як ваша картка.';

  @override
  String get startMatching => 'Почати зіставлення';

  @override
  String get whoAreYouLookingFor => 'Кого ви шукаєте?';

  @override
  String get everyone => 'Всі';

  @override
  String get matchFound => '🔥 ЗПАД ЗНАЙДЕНО!';

  @override
  String matchedWith(String name) {
    return 'Ви збіглися з $name!';
  }

  @override
  String get startChattingDesc =>
      'Ви можете почати спілкуватися на екрані повідомлень.';

  @override
  String get keepSwiping => 'Продовжуйте гортати';

  @override
  String get writeMessageBtn => 'Написати повідомлення';

  @override
  String get noOneLeft => 'На даний момент збігів не залишилося.';

  @override
  String noOneInCat(String category) {
    return 'Нікого не знайдено в $category.';
  }

  @override
  String get resetHistoryRetry => 'Скинути історію та повторити спробу';

  @override
  String get sameBookReason => 'Читання однієї книги 📖';

  @override
  String get commonInterestsReason => 'Спільні інтереси 🎭';

  @override
  String get discoverNewReason => 'Відкрийте для себе когось нового 👋';

  @override
  String get myLibrary => 'МОЯ БІБЛІОТЕКА';

  @override
  String get downloads => 'ЗАВАНТАЖЕННЯ';

  @override
  String get libraryEmpty => 'Бібліотека порожня.\nДодайте історії з Explore!';

  @override
  String get downloadsEmpty =>
      'Немає завантажень.\nВи можете завантажити з деталей історії.';

  @override
  String get deletingAllNotifications => 'Видалення всіх сповіщень...';

  @override
  String get noNotificationsToDelete => 'Немає сповіщень для видалення.';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'Сповіщення $count видалено.';
  }

  @override
  String deleteError(String error) {
    return 'Помилка видалення: $error';
  }

  @override
  String get notifications => 'Сповіщення';

  @override
  String get deleteAllConfirm => 'Видалити все';

  @override
  String get deleteAllWarning => 'Усі сповіщення буде видалено. Ви впевнені?';

  @override
  String get profileInfoMissing =>
      'Інформація про профіль відсутня. Помилка реєстрації сповіщення.';

  @override
  String get noNotifications => 'Ще немає сповіщень.';

  @override
  String get newChapterPrefix => 'Нова глава:';

  @override
  String get newInlineCommentTitle => 'Новий вбудований коментар 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name прокоментував ваш вибір.';
  }

  @override
  String get deleteAccountWarning =>
      'Якщо ви ввійдете протягом 30 днів, ви зможете відновити свій обліковий запис.\nЧерез 30 днів усі дані буде ВИДАЛЕНО НАЗАВЖДИ.';

  @override
  String get continueBtn => 'ПРОДОВЖУЙТЕ';

  @override
  String get securityCheck => 'ПЕРЕВІРКА БЕЗПЕКИ';

  @override
  String get enterPasswordConfirm => 'Введіть пароль для підтвердження.';

  @override
  String get verificationRequest => 'ЗАПИТ НА ПЕРЕВІРКУ';

  @override
  String get verificationRequestDesc =>
      'Чи підтверджуєте ви, що ваш обліковий запис оригінальний і помітний?\n\nЗапит буде створено в панелі адміністратора.';

  @override
  String get submitApplication => 'ПОДАТИ ЗАЯВКУ';

  @override
  String get applicationSent => 'Заявка успішно надіслана!';

  @override
  String get verifiedAccount => 'ПІДТВЕРДЖЕНИЙ АККАУНТ';

  @override
  String get applicationUnderReview => 'ЗАЯВКА РОЗГЛЯДАЄТЬСЯ';

  @override
  String get requestVerification => 'ЗАПИТАТИ ПЕРЕВІРКУ';

  @override
  String get account => 'ОБЛІКОВИЙ ЗАПИС';

  @override
  String get logout => 'ВИЙТИ';

  @override
  String get codexStore => 'Магазин Codex 💎';

  @override
  String get webPaymentNotSupported => 'Веб-оплата не підтримується';

  @override
  String get useMobileForCoins =>
      'Використовуйте наш мобільний додаток, щоб купувати монети або переглядати рекламу.';

  @override
  String get paymentFailed => 'Платіж не вдалося.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Успіх! $amount Монети завантажено.';
  }

  @override
  String get freeCoin => 'Безкоштовна монета';

  @override
  String get watchAdEarnCoin => 'Дивіться рекламу, заробляйте 1 монету!';

  @override
  String get watch => 'ДИВИТИСЯ';

  @override
  String get googlePlayPackages => 'Пакети Google Play';

  @override
  String get appStorePackages => 'Пакети App Store';

  @override
  String get productNotFound => 'Товар не знайдено.';

  @override
  String get storeConnectionFailed => 'Помилка підключення до магазину.';

  @override
  String get leaderboard => 'Таблиця лідерів 🏆';

  @override
  String get metricWord => 'Слово';

  @override
  String get metricRating => 'Рейтинг';

  @override
  String get metricFollower => 'Послідовник';

  @override
  String shareImageText(String url) {
    return 'Перегляньте це в додатку Codex: $url';
  }

  @override
  String get ended => 'ЗАВЕРШЕНО';

  @override
  String get continueReadingBtn => 'Продовжити читання';

  @override
  String get newMatchGreeting => 'Це збіг! Передай привіт 👋';

  @override
  String get ongoing => 'Триває';

  @override
  String get newStory => 'Нова історія';

  @override
  String get categorySelectLabel => 'Вибір категорії';

  @override
  String get youngAdult => 'Молодий дорослий';

  @override
  String get newAdult => 'Новий дорослий';

  @override
  String get adult => 'Дорослий';

  @override
  String get createStoryTitle => 'Створити історію';

  @override
  String get createButton => 'Створити';

  @override
  String get coverSelect => 'Виберіть Обкладинка';

  @override
  String get pickCategory => 'Виберіть категорію';

  @override
  String get addCharacterLabel => 'Додати персонажа';

  @override
  String get targetAudienceLabel => 'Цільова аудиторія';

  @override
  String get descriptionIntroLabel => 'Введення / Опис';

  @override
  String get aiIntroButton => 'Напишіть вступ за допомогою ШІ';

  @override
  String get introHint => 'Коротко представте свою історію...';

  @override
  String get addTagLabel => 'Додати тег';

  @override
  String get copyrightsLabel => 'Авторські права';

  @override
  String get copyrightTypeLabel => 'Тип авторського права';

  @override
  String get copyrightAcceptLabel => 'Я приймаю авторські права та правила.';

  @override
  String get searchHint => 'Шукати книгу, тему чи тег...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Шукати в $categoryName...';
  }

  @override
  String get works => 'Працює';

  @override
  String get woman => 'жінка';

  @override
  String get man => 'людина';

  @override
  String get startChatting => 'Розпочати спілкування';

  @override
  String get matchScreenTitle => 'Екран відповідності';

  @override
  String get filter => 'фільтр';

  @override
  String get noMatchesLeft => 'Збігів не залишилося';

  @override
  String noMatchesFilter(String gender) {
    return 'Немає збігів у $gender';
  }

  @override
  String get resetHistory => 'Скинути історію';

  @override
  String get notSpecified => 'Не вказано';

  @override
  String get catAction => 'Дія';

  @override
  String get catSciFi => 'Наукова фантастика';

  @override
  String get catDystopia => 'Антиутопія';

  @override
  String get catFantasy => 'Фантазія';

  @override
  String get catTeen => 'Художня література для підлітків';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Трилер';

  @override
  String get catMystery => 'Таємниця';

  @override
  String get catHorror => 'Жах';

  @override
  String get catWerewolf => 'Перевертень';

  @override
  String get catNonFiction => 'Нон-фікшн';

  @override
  String get catHumor => 'Гумор';

  @override
  String get catParanormal => 'паранормальні';

  @override
  String get catRomance => 'Романтика';

  @override
  String get catSpiritual => 'Духовний';

  @override
  String get catPoetry => 'Поезія';

  @override
  String get catHistorical => 'Історична художня література';

  @override
  String get catVampire => 'Вампір';

  @override
  String get catLiterary => 'Літературна фантастика';

  @override
  String get catFanfic => 'Фанфік';

  @override
  String get catDrama => 'драма';

  @override
  String get catFuturistic => 'Футуристичний';

  @override
  String get catClassics => 'Класика';

  @override
  String get catBiography => 'біографія';

  @override
  String get catPhilosophy => 'Філософія';

  @override
  String get catNovella => 'новела';

  @override
  String get cantStopReading => 'Не можу перестати читати';

  @override
  String get home => 'додому';

  @override
  String get explore => 'Досліджуйте';

  @override
  String get write => 'Напишіть';

  @override
  String get library => 'Бібліотека';

  @override
  String get profile => 'Профіль';

  @override
  String get writersOfTheWeek => 'Письменники тижня';

  @override
  String get downloaded => 'Завантажено';

  @override
  String get emptyLibrary =>
      'Бібліотека порожня. Додайте нові історії з Explore.';

  @override
  String get emptyDownloads => 'Історій ще не завантажено.';

  @override
  String get sendTip => 'Надіслати підказку';

  @override
  String get profileTitle => 'Профіль';

  @override
  String get followers => 'підписників';

  @override
  String get following => 'Слідую';

  @override
  String get readingLists => 'КОЛЕКЦІЇ';

  @override
  String get aboutMe => 'Про мене';

  @override
  String get joined => 'Приєднався';

  @override
  String get logOut => 'ВИЙТИ';

  @override
  String get deleteAccount => 'Видалити акаунт';

  @override
  String get noWorksYet => 'Роботи ще не поділилися.';

  @override
  String get noReadingLists => 'Списків читання ще не створено.';

  @override
  String get editProfileTitle => 'Редагувати профіль';

  @override
  String get changeProfilePhoto => 'Змінити фото профілю';

  @override
  String get changeCoverPhoto => 'Змінити обкладинку';

  @override
  String get enterUsername => 'Введіть ім\'я користувача';

  @override
  String get bioHint => 'Коротко опишіть себе...';

  @override
  String get websiteHint => 'Посилання на веб-сайт або соціальні мережі';

  @override
  String get locationHint => 'Місто, Країна';

  @override
  String get saveChanges => 'Зберегти зміни';

  @override
  String get profileUpdated => 'Профіль успішно оновлено!';

  @override
  String get uploadingImage => 'Завантаження зображення...';

  @override
  String get imageUploadError => 'Помилка завантаження зображення.';

  @override
  String get enterValidUrl => 'Введіть дійсну URL-адресу.';

  @override
  String get createdBoards => 'Створені дошки';

  @override
  String get earnedBadges => 'Зароблені значки';

  @override
  String get totalPoints => 'Загальна кількість балів';

  @override
  String get userBio => 'Біографія користувача';

  @override
  String get noBadgesYet => 'Ще немає значків.';

  @override
  String get supportButton => 'Підтримка';

  @override
  String get sendGift => 'Надіслати подарунок';

  @override
  String get gift => 'Подарунок';

  @override
  String get supportConfirmTitle => 'Письменник підтримки';

  @override
  String get supportConfirmMsg =>
      'Хочете надіслати монети, щоб підтримати цю історію?';

  @override
  String get giftSentThanks => 'Дякуємо за підтримку! 🎁';

  @override
  String get onlineStatus => 'Онлайн';

  @override
  String get offlineStatus => 'Офлайн';

  @override
  String get typingStatus => 'Введення...';

  @override
  String lastSeen(String time) {
    return 'Востаннє в мережі: $time';
  }

  @override
  String get typeSomething => 'Введіть щось...';

  @override
  String get deleteChatTitle => 'Видалити чат';

  @override
  String get deleteChatConfirm =>
      'Цей чат буде видалено назавжди. Ви впевнені?';

  @override
  String get blockUserTitle => 'Заблокувати користувача';

  @override
  String get blockUserConfirm =>
      'Ви впевнені, що бажаєте заблокувати цього користувача?';

  @override
  String get muteNotifications => 'Вимкнути сповіщення';

  @override
  String get unmuteNotifications => 'Увімкнути сповіщення';

  @override
  String get yesterday => 'вчора';

  @override
  String get audioMessage => 'Звукове повідомлення';

  @override
  String get videoMessage => 'відео';

  @override
  String get fileMessage => 'Файл';

  @override
  String get markAllRead => 'Позначити все як прочитане';

  @override
  String get clearAll => 'Очистити все';

  @override
  String get notificationSettings => 'Налаштування сповіщень';

  @override
  String newFollowerNotif(String name) {
    return '$name підписався на вас.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name сподобалася ваша історія: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name прокоментував вашу історію.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Нова глава';
  }

  @override
  String get systemMessage => 'Системне повідомлення';

  @override
  String get earlier => 'Раніше';

  @override
  String get newNotif => 'новий';

  @override
  String get monthlyRank => 'Щомісячний рейтинг';

  @override
  String get allTimeRank => 'Весь час';

  @override
  String get topWriters => 'Кращі письменники';

  @override
  String get topReaders => 'Найкращі читачі';

  @override
  String get rankColumn => 'ранг';

  @override
  String get scoreColumn => 'Оцінка';

  @override
  String get userColumn => 'Користувач';

  @override
  String get retention => 'Збереження';

  @override
  String get audience => 'Аудиторія';

  @override
  String get avgReadingTime => 'Середнє Час читання';

  @override
  String get readerRetention => 'Утримання читачів';

  @override
  String get ageGroups => 'Вікові групи';

  @override
  String get dailyReadsTitle => 'Читання за день (останні 14 днів)';

  @override
  String get noDailyData => 'Щоденних даних ще немає.';

  @override
  String get dailyDataDesc =>
      'Ви побачите тут графік на основі дати, коли почнеться читання.';

  @override
  String get noReadingData => 'Даних про читання ще немає.';

  @override
  String get readingDataDesc =>
      'Графік з’являтиметься, коли читачі будуть читати розділи.';

  @override
  String get realReadingStats => 'Реальна статистика читання за розділами';

  @override
  String get noAudienceData => 'Недостатньо даних про аудиторію.';

  @override
  String get audienceDataDesc =>
      'Дані з’являтимуться в міру зростання аудиторії.';

  @override
  String get writerSubscription => 'Підписка Writer';

  @override
  String get subscribe => 'ПІДПИСАТИСЯ';

  @override
  String get subscribed => 'Підписався';

  @override
  String subscriptionInfo(int amount) {
    return 'Підписка: $amount монет / місяць';
  }

  @override
  String get subscribeConfirm => 'Ви хочете підписатися?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Підтримайте автора $name, підписавшись щомісяця.\n\nВартість: $name монет';
  }

  @override
  String get insufficientCoinsSub => 'Недостатній баланс. Піти в магазин?';

  @override
  String get subscriptionSuccess => 'Успішно підписалися!';

  @override
  String get subscriptionRevenue => 'Benefiting from revenue advantage';

  @override
  String get shareQuote => 'Поділитися цитатою';

  @override
  String get shareAsImage => 'Поділитися як зображення';

  @override
  String get shareOnInstagram => 'Поділіться';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Цитата з $storyTitle...';
  }

  @override
  String get codexOriginal => 'КОДЕКС ОРИГІНАЛ';

  @override
  String get subscriptionApply => 'Subscriber Author Application';

  @override
  String get subscriptionActive => 'Підписка активна';

  @override
  String get subscriptionPending => 'Заявка на підписку очікує на розгляд';

  @override
  String get subscriptionDialogTitle => 'ЗАЯВКА НА ПІДПИСКУ';

  @override
  String get subscriptionRequirementMsg =>
      'Щоб отримувати дохід і відкривати підписки, ви повинні відповідати:';

  @override
  String get subscriptionRequirement1 => 'Опублікувати хоча б 1 книгу';

  @override
  String get subscriptionRequirement2 => 'Всього 10 000 прочитань';

  @override
  String get verificationRequirement3 => '1000 підписників';

  @override
  String get verificationRequirementMsg =>
      'Щоб отримати значок перевірки (блакитна галочка), ви повинні відповідати:';

  @override
  String get verificationApply => 'Заявка на підтвердження рахунку';

  @override
  String get verificationPending => 'Заявка на підтвердження очікує на розгляд';

  @override
  String get verificationActive => 'Підтверджений обліковий запис';

  @override
  String get sendApplication => 'ПОДАТИ ЗАЯВКУ';

  @override
  String get cleanupFeatured => 'ОЧИСТИТИ НЕПРАВИЛЬНІ ЗАПИСИ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Очищено $count недійсні записи.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Підпишіться на $name!';
  }

  @override
  String get subscribeBenefit =>
      'Отримайте доступ до ексклюзивного вмісту та підтримайте свого автора.';

  @override
  String get startSubscription => 'ПОЧАТИ ПІДПИСКУ';

  @override
  String get searchPlaceholder => 'Пошук книги чи автора...';

  @override
  String get noResultsFound => 'Результатів не знайдено';

  @override
  String get offlineSyncError => 'Помилка офлайн-синхронізації даних.';

  @override
  String get minWithdrawLimit => 'Мінімальний ліміт зняття';

  @override
  String get minWithdrawLimitShort => 'Мін. Вилучити';

  @override
  String get insufficientLimit => 'Недостатній ліміт';

  @override
  String get giftAndSales => 'Розпродаж подарунків і розділів';

  @override
  String get subscriptionEarnings => 'Заробіток від підписки';

  @override
  String get grossEarnings => 'Валовий прибуток:';

  @override
  String get deductionRate => 'Ставка відрахувань:';

  @override
  String get netEarnings => 'Чистий прибуток:';

  @override
  String get subscriptionIncome => 'Дохід від підписки';

  @override
  String get chapterSaleIncome => 'Розділ Доходи від продажу';

  @override
  String get unknownReader => 'Невідомий читач';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Спонсорована реклама';

  @override
  String get adDescription => 'Видаліть рекламу, придбавши Premium!';

  @override
  String get lookNow => 'Перевір зараз';

  @override
  String crossedPathMsg(String roadName) {
    return 'Ваші шляхи перетнулися в $roadName';
  }

  @override
  String get reportUser => 'Повідомити про користувача';

  @override
  String get reportReasonDesc => 'Вкажіть свою причину:';

  @override
  String get reason => 'Причина...';

  @override
  String get userUnblocked => 'Користувача розблоковано.';

  @override
  String get youBlockedThisUser =>
      'Ви заблокували цього користувача. Неможливо надіслати повідомлення.';

  @override
  String get editMessage => 'Редагувати';

  @override
  String get deleteMessage => 'Видалити повідомлення';

  @override
  String get replyMessage => 'Відповісти';

  @override
  String get messageDeleted => 'Це повідомлення було видалено';

  @override
  String get messageEdited => '(відредаговано)';

  @override
  String get you => 'Ви';

  @override
  String get privacyPolicyTitle => 'Політика конфіденційності';

  @override
  String get termsOfUseTitle => 'Умови використання';

  @override
  String get privacyPolicyContent =>
      'ПОЛІТИКА КОНФІДЕНЦІЙНОСТІ ТА ЗАХИСТ ДАНИХ\nОстаннє оновлення: 27 грудня 2025 р\n\n1. ВСТУП\nCodex (\"Додаток\", \"Ми\") зобов\'язується захищати конфіденційність наших користувачів (\"Користувач\", \"Ви\"). У цій Політиці конфіденційності детально пояснюється, як збираються, обробляються, зберігаються та надаються ваші особисті дані, коли ви використовуєте наш мобільний додаток.\n\n2. ЗІБРАНІ ДАНІ\nЩоб надавати та покращувати наші послуги, ми збираємо такі типи даних:\n\nA. Інформація, яку ви надаєте:\n• Інформація про обліковий запис: адреса електронної пошти, ім’я користувача, пароль (зашифрований) і фотографія профілю, надані під час реєстрації.\n• Вміст користувача (UGC): написані історії, книги, вміст розділів, коментарі, вбудовані коментарі та створені списки для читання.\n• Зв\'язок: листування з нашою командою підтримки.\n\nB. Автоматично зібрана інформація:\n• Інформація про пристрій: модель пристрою, версія операційної системи, унікальні ідентифікатори пристрою (ID пристрою), IP-адреса.\n• Дані про використання: тривалість читання, переглянуті сторінки, кліки, взаємодії та історія навігації в програмі.\n• Дані про місцезнаходження: загальні дані про місцезнаходження (на рівні країни/міста) можна використовувати для аналітики (немає точного відстеження GPS).\n\n3. МЕТА ВИКОРИСТАННЯ ДАНИХ\nМи використовуємо зібрані дані для таких цілей:\n• Надання послуг: надання основних функцій (читання/написання історій).\n• Персоналізація: рекомендувати книги, які відповідають вашим інтересам, і показувати релевантні оголошення.\n• Безпека: щоб запобігти шахрайству, заблокувати вміст спаму та захистити доступ до облікового запису.\n• Аналітика: для вимірювання продуктивності програми та виправлення помилок.\n• Юридичні зобов\'язання: відповідати на юридичні запити.\n\n4. ПОСЛУГИ ТРЕТІХ СТОРІН ТА ОБМІН\nВаші дані можуть бути передані таким довіреним стороннім постачальникам послуг для роботи програми:\n\n• Google Firebase:\n  - Автентифікація: для безпечної автентифікації.\n  - Firestore & Storage: для зберігання ваших даних і зображень у хмарі.\n  - Аналітика: для анонімного аналізу статистики використання.\n  - Crashlytics: перевірка звітів про збої програм.\n\n• Google AdMob:\n  - Використовує ідентифікатори пристроїв (рекламний ідентифікатор) для показу персоналізованих оголошень у програмі.\n\n5. БЕЗПЕКА ДАНИХ\nВаші дані захищені галузевими стандартними протоколами безпеки (шифрування SSL/TLS) і зберігаються на захищених серверах Firebase. Однак жодна передача через Інтернет не може бути гарантовано на 100% безпечною.\n\n6. КОНФІДЕНЦІЙНІСТЬ ДІТЕЙ\nНаша програма не призначена для дітей віком до 13 років. Якщо ми виявимо, що свідомо збирали персональні дані дитини віком до 13 років, ми негайно видалимо їх.\n\n7. ВИДАЛЕННЯ ДАНИХ (ВИДАЛЕННЯ ОБЛІКОВОГО ЗАПИСУ)\nКористувачі можуть назавжди видалити свій обліковий запис і всі особисті дані в будь-який час за допомогою опції «Видалити обліковий запис» у налаштуваннях. Процес видалення є незворотнім, і весь вміст (розповіді, коментарі) видаляється з бази даних або стає анонімним.\n\n8. ЗВ\'ЯЖІТЬСЯ З НАМИ\nЯкщо у вас є запитання щодо цієї політики, зв’яжіться з нами:\nЕлектронна адреса: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'УМОВИ КОРИСТУВАННЯ (EULA)\nОстаннє оновлення: 27 грудня 2025 р\n\n1. СТОРОНИ ТА ПРИЙНЯТТЯ\nЦі Умови використання є зобов’язуючою угодою між усіма, хто завантажує та використовує програму Codex («Користувач»), і Codex («Компанія»). Користуючись програмою, ви погоджуєтеся з цими умовами.\n\n2. БЕЗПЕКА ОБЛІКОВОГО ЗАПИСУ\n• Користувачі несуть особисту відповідальність за безпеку своїх акаунтів.\n• Спільне використання пароля суворо заборонено.\n• Створення облікових записів від імені інших або видавання себе за іншу особу заборонено.\n\n3. ПОЛІТИКА ВМІСТУ ТА ПОВЕДІНКА КОРИСТУВАЧІВ (UGC)\nCodex дозволяє користувачам створювати вміст. Наступні дії СУВОРО ЗАБОРОНЕНІ та призведуть до остаточного припинення (бану) облікового запису:\n\nA. Заборонений вміст:\n• Ворожі висловлювання: дискримінація та образа на основі раси, релігії, статі, сексуальної орієнтації чи етнічного походження.\n• Насильство та залякування: погрози, переслідування, заохочення до самогубства або тексти, що містять вкрай насильство.\n• Порнографія: відверті матеріали сексуального характеру та будь-який вміст, що стосується жорстокого поводження з дітьми.\n• Незаконна діяльність: торгівля наркотиками, продаж зброї або підбурювання до злочинів.\n\nB. Спам і маніпуляції:\n• Повторювані коментарі, фальшиві підрахунки читань або системні маніпуляції.\n\n4. ІНТЕЛЕКТУАЛЬНА ВЛАСНІСТЬ ТА АВТОРСЬКЕ ПРАВО\n• Авторські права: авторські права на оповідання та книги, написані на Codex, НАЛЕЖАТЬ НА 100% ВАМ. Codex не претендує на право власності на вашу роботу.\n• Надання ліцензії: завантажуючи вміст у програму, ви надаєте Codex всесвітню безоплатну ліцензію на відображення, публікацію, просування та зберігання цього вмісту в програмі.\n• Порушення авторських прав: копіювання чужої роботи без дозволу (плагіат) заборонено. Контент, який порушує авторські права, буде видалено, а облікові записи повторних порушників закрито.\n\n5. ПІДПИСКА ТА ВІРТУАЛЬНІ ПРОДУКТИ (МОНЕТИ)\n• Система монет: «Монети», придбані в додатку, є віртуальними продуктами, а не реальною валютою.\n• Політика відшкодування: через природу цифрових товарів повернення монет за покупки не підлягає.\n• Модель прибутку: автори можуть запитувати виплати, зароблені через систему підписки, відповідно до правил і порогів, встановлених Кодексом.\n\n6. ВІДМОВА ВІД ВІДПОВІДАЛЬНОСТІ\nДодаток надається «ЯК Є». Codex не гарантує безперебійну чи безпомилкову роботу чи захист даних від усіх втрат. Codex не несе відповідальності за вміст, наданий користувачами.\n\n7. ЗМІНИ\nCodex залишає за собою право оновлювати ці умови в будь-який час. Про основні зміни буде повідомлено в додатку.';

  @override
  String get genreTraveler => 'Жанр Мандрівник';

  @override
  String get marathonRunner => 'Марафонець';

  @override
  String get speedReader => 'Speed Reader';

  @override
  String get libraryWorm => 'Бібліотечний хробак';

  @override
  String get loyalReader => 'Вірний читач';

  @override
  String get consistencyKing => 'Король консистенції';

  @override
  String get bestSeller => 'Найкращий продавець';

  @override
  String get lordOfWords => 'Володар слів';

  @override
  String get firstStep => 'Перший крок';

  @override
  String get sharer => 'Подільник';

  @override
  String get patron => 'Меценат';

  @override
  String get founder => 'Член-засновник';

  @override
  String get level => 'Рівень';

  @override
  String get locked => 'ЗАБЛОКУВАНО';

  @override
  String get writersOfTheDay => 'Письменники дня';

  @override
  String get noCommentsYet => 'Поки немає коментарів.';

  @override
  String get storyWorld => 'Світ історії';

  @override
  String get exploreStoryWorld => 'Досліджуйте світ історії';

  @override
  String get worldAndGlossary => 'Світ і глосарій';

  @override
  String get timeline => 'Хронологія';

  @override
  String get addCharacter => 'Додати персонажа';

  @override
  String get editCharacter => 'Редагувати символ';

  @override
  String get charNameLabel => 'Ім\'я';

  @override
  String get charRoleLabel => 'Роль (наприклад: головний герой)';

  @override
  String get charDescLabel => 'Риси/Особистість';

  @override
  String get noCharactersYet => 'Ще жодного персонажа не додано.';

  @override
  String get unnamed => 'Без назви';

  @override
  String get newEntry => 'Новий запис';

  @override
  String get termNameLabel => 'Назва терміну';

  @override
  String get descriptionLabel => 'опис';

  @override
  String get typeLocation => 'Розташування';

  @override
  String get typeTerm => 'термін';

  @override
  String get typeLocationLabel => 'Розташування';

  @override
  String get typeTermLabel => 'термін';

  @override
  String get typeItem => 'Пункт';

  @override
  String get typeMagic => 'Магія';

  @override
  String get noDescription => 'Без опису.';

  @override
  String get addEvent => 'Додати подію';

  @override
  String get eventHint => 'Підказка про подію';

  @override
  String get addToPlaylist => 'Додати до списку';

  @override
  String get createPlaylist => 'Створити новий список';

  @override
  String get playlistNameHint =>
      'Назва списку (Наприклад: Найкращі історії жахів)';

  @override
  String get noPlaylists => 'У вас немає списків.';

  @override
  String get noPublicPlaylists =>
      'Немає публічних списків для цього користувача.';

  @override
  String get addedToPlaylist => 'Додано до списку';

  @override
  String get removedFromPlaylist => 'Вилучено зі списку';

  @override
  String get deletePlaylistQuestion =>
      'Ви впевнені, що хочете видалити цей список?';

  @override
  String get discussionTitle => 'дискусії';

  @override
  String get discussionPlaceholder => 'Поділіться своїми думками...';

  @override
  String get globalFeed => 'Глобальний';

  @override
  String get followingFeed => 'Слідую';

  @override
  String get repost => 'Репост';

  @override
  String get reply => 'Відповісти';

  @override
  String get loadMore => 'Завантажити більше';

  @override
  String characterLimit(int count) {
    return 'Залишилося: $count';
  }

  @override
  String get reposted => 'Перепостив';

  @override
  String get discussionDetailTitle => 'Деталі обговорення';

  @override
  String get discussionDeleted => 'Це обговорення видалено.';

  @override
  String get commentsTitle => 'Коментарі';

  @override
  String get noComments => 'Поки немає коментарів.';

  @override
  String get writeComment => 'Напишіть коментар...';

  @override
  String replyingTo(String userName) {
    return 'Відповідаючи на $userName';
  }

  @override
  String get hintReply => 'Написати відповідь...';

  @override
  String get hintComment => 'Напишіть коментар...';

  @override
  String get selectStory => 'Виберіть Історія';

  @override
  String get searchBook => 'Пошук книги...';

  @override
  String get noResults => 'Результатів немає.';

  @override
  String get anonymous => 'Анонім';

  @override
  String get emptyFollowing => 'Наступний канал порожній.';

  @override
  String get quoteShared => 'Цитата поділена!';

  @override
  String get quote => 'Цитата';

  @override
  String get quoteSubtitle => 'Поділіться з коментарем';

  @override
  String get reportReason => 'Повідомити про причину...';

  @override
  String get writeSomething => 'Напиши щось...';

  @override
  String get authorLabel => 'Автор';

  @override
  String get readButton => 'ПРОЧИТАЙТЕ';

  @override
  String shareText(String content) {
    return '$content \n\nОпубліковано в додатку Codex.';
  }

  @override
  String get timeJustNow => 'Просто зараз';

  @override
  String timeMinutes(int count) {
    return '$count хвилин тому';
  }

  @override
  String timeHours(int count) {
    return '$count годин тому';
  }

  @override
  String timeDays(int count) {
    return '$count днів тому';
  }

  @override
  String get popularSearches => 'Популярні пошукові запити';

  @override
  String get discussionsTab => 'дискусії';

  @override
  String get booksTab => 'Книги';

  @override
  String get noDiscussionFound => 'Відповідне обговорення не знайдено.';

  @override
  String get incomeSection => 'Дохід';

  @override
  String get blockUser => 'Заблоковані користувачі';

  @override
  String get noBlockedUsers => 'Немає заблокованих користувачів.';

  @override
  String get unblockSuccess => 'Користувача розблоковано.';

  @override
  String get userBlocked => 'Користувача заблоковано';

  @override
  String get reportSent => 'Звіт надіслано.';

  @override
  String get userBlockedDescription =>
      'Ви не можете переглянути цей профіль, оскільки ви заблокували цього користувача.';

  @override
  String get unblockUserCapital => 'РОЗБЛОКУВАТИ';

  @override
  String get addToList => 'Додати до списку';

  @override
  String get createNewList => 'Створити новий список';

  @override
  String get listNameHint => 'Назва списку (Наприклад: Сумні історії)';

  @override
  String get noListsYet => 'У вас ще немає списків.';

  @override
  String get untitledList => 'Список без назви';

  @override
  String get seeAll => 'Переглянути всі';

  @override
  String get noTrendingTags => 'Поки немає популярних тегів';

  @override
  String get quickSearch => 'Швидкий пошук';

  @override
  String get trendingTitle => 'У тренді для вас';

  @override
  String get confirmPassword => 'Підтвердьте новий пароль';

  @override
  String get passwordsDoNotMatch => 'Паролі не збігаються.';

  @override
  String get usernameAlreadyExists =>
      'Ім\'я користувача вже використано, спробуйте інше.';

  @override
  String get googleAccountRestored =>
      'Старий обліковий запис успішно відновлено.';

  @override
  String get ageRequiredForGoogle =>
      'Виберіть дату народження, щоб продовжити.';

  @override
  String get emailAlreadyInUse => 'Електронна пошта вже використовується.';

  @override
  String get weakPassword => 'Надто слабкий пароль.';

  @override
  String get passwordWrong => 'Невірний пароль';

  @override
  String get logoutConfirmation => 'Ви впевнені, що бажаєте вийти?';

  @override
  String get pioneerBadge => 'Піонерська';

  @override
  String get pioneerBadgeDesc => 'Ранній член Кодексу';

  @override
  String registrationRank(int rank) {
    return 'Реєстраційний рейтинг: $rank';
  }

  @override
  String get verifiedBadge => 'Перевірено';

  @override
  String get verifiedBadgeDesc => 'Перевірений письменник';

  @override
  String get wordHunterDesc => 'Знайдено 10 000 слів';

  @override
  String get chapterBeastDesc => 'Прочитати 50 розділів';

  @override
  String get genreTravelerDesc => 'Читайте в 5 різних жанрах';

  @override
  String get marathonRunnerDesc => 'Читайте 3 години без перерви';

  @override
  String get speedReaderDesc => 'Закінчив книгу за один день';

  @override
  String get libraryWormDesc => 'До бібліотеки додано 20 книг';

  @override
  String get loyalReaderDesc => 'Заходив 7 днів поспіль';

  @override
  String get consistencyKingDesc => 'Писав кожен день протягом місяця';

  @override
  String get bestSellerDesc => 'Отримала 1000 читачів';

  @override
  String get lordOfWordsDesc => 'Написав понад 100 000 слів';

  @override
  String get firstStepDesc => 'Опубліковано перше оповідання';

  @override
  String get sharerDesc => 'Поділився 10 історіями з друзями';

  @override
  String get patronDesc => 'Підтримав автора монетами';

  @override
  String get founderDesc => 'Один із перших 100 учасників';

  @override
  String get like => 'Подобається';

  @override
  String get nope => 'ні';

  @override
  String get superLike => 'Супер лайк';

  @override
  String get swipeLimitReached => 'Досягнуто денного ліміту гортань!';

  @override
  String get hour => 'година';

  @override
  String get minute => 'хв';

  @override
  String get second => 'сек';

  @override
  String get charImageLabel => 'Зображення персонажа';

  @override
  String get editEntry => 'Редагувати запис';

  @override
  String get type => 'Тип';

  @override
  String get noEntriesYet => 'Записів ще немає.';

  @override
  String get editEvent => 'Редагувати подію';

  @override
  String get noEventsYet => 'Подій ще немає.';

  @override
  String get search => 'Пошук';

  @override
  String get matureContentInfo =>
      'Чи містить ця історія вміст для дорослих (насильство, сленг або сексуальність)?';

  @override
  String get freeChaptersCount => 'Безкоштовна кількість розділів';

  @override
  String get storyTitleHint => 'Дайте назву своїй історії...';

  @override
  String get freeChaptersCountLabel => 'Безкоштовна кількість розділів';

  @override
  String get storySummaryHint => 'Напишіть коротке резюме для читачів.';

  @override
  String get trending => 'В тренді';

  @override
  String get newLabel => 'НОВИЙ';

  @override
  String get mostPopularWork => 'Найпопулярніша робота';

  @override
  String get joinedAt => 'Приєднався до Ат';

  @override
  String get socialMedia => 'Соціальні медіа';

  @override
  String get months => 'місяців';

  @override
  String get paymentMethodInfo => 'Інформація про спосіб оплати';

  @override
  String get paymentMethodHint => 'Виберіть або додайте спосіб оплати';

  @override
  String get systemDeduction => 'Системне відрахування';

  @override
  String get popularFeed => 'Популярний канал';

  @override
  String get discussionSearchHint => 'Шукати книгу, тему чи тег...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переглянути $count відповідей',
      one: 'Переглянути 1 відповідь',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Історій',
      one: '1 Історія',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Перегляньте список \'$name\'! Містить $name оповідань.';
  }

  @override
  String get sharePost => 'Поділіться';

  @override
  String get noDiscussions => 'Тихо тут. Поруши тишу!';

  @override
  String get social => 'Соціальний';

  @override
  String get system => 'система';

  @override
  String get notificationsTitle => 'Сповіщення';

  @override
  String get unblockUser => 'Розблокувати';

  @override
  String get charactersLabel => 'Персонажі';

  @override
  String get today => 'Сьогодні';

  @override
  String get startDiscussion => 'Розпочати обговорення';

  @override
  String get reportPost => 'звіт';

  @override
  String get legalSection => 'юридичний';

  @override
  String get noTrending => 'Поки що немає трендів';

  @override
  String get amount => 'Сума';

  @override
  String get invalidFeaturedCleared =>
      'Недійсні рекомендовані записи видалено.';

  @override
  String get blockConfirmation =>
      'Ви впевнені, що бажаєте заблокувати цього користувача?';

  @override
  String get recommendationsForYou => 'Рекомендації для вас';

  @override
  String get noRecommendations => 'Рекомендацій ще немає.';

  @override
  String get noStoriesFound => 'Історій не знайдено.';

  @override
  String get users => 'Користувачі';

  @override
  String get searchForUsers => 'Введіть для пошуку користувачів...';

  @override
  String get noUsersFound => 'Користувачів не знайдено.';

  @override
  String get requests => 'Запити';

  @override
  String get matches => 'Сірники';

  @override
  String get noMatchesYet => 'Збігів ще немає.';

  @override
  String get selected => 'Вибране';

  @override
  String get mostLikedChapter => 'Розділ, який найбільше подобається';

  @override
  String get cantMessage => 'Неможливо надіслати повідомлення';

  @override
  String get copy => 'Копія';

  @override
  String get addSection => 'Додати розділ';

  @override
  String get popularTags => 'Популярні теги';

  @override
  String get writerStats => 'Статистика письменника';

  @override
  String get mustLogin => 'Ви повинні увійти';

  @override
  String get readyToExploreWorld => 'Готові досліджувати нові світи?';

  @override
  String get viewWorld => 'Переглянути світ';

  @override
  String get resume => 'Резюме';

  @override
  String get finish => 'Закінчити';

  @override
  String get tags => 'Теги';

  @override
  String get adultContentWarning => 'Попередження про вміст для дорослих (18+)';

  @override
  String get freeChapters => 'Безкоштовні глави';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Користувач';

  @override
  String get photoSent => '📸 Фото надіслано';

  @override
  String get photoMessage2 => '📸 Фото';

  @override
  String get contentLoadError => 'Помилка завантаження вмісту.';

  @override
  String get paymentError => 'Помилка платежу';

  @override
  String get errorGeneric => 'Помилка';

  @override
  String get storyLanguage => 'Мова історії';

  @override
  String get contentLanguagePref => 'Налаштування мови вмісту';

  @override
  String get contentLangDesc =>
      'Вміст якої мови ви хотіли б бачити на сторінці огляду?';

  @override
  String get contentSection => 'ЗМІСТ';

  @override
  String get chinese => 'китайський';

  @override
  String get hindi => 'Хінді';

  @override
  String get portuguese => 'португальська';

  @override
  String get japanese => 'Японський';

  @override
  String get arabic => 'арабська';

  @override
  String get korean => 'корейська';

  @override
  String get sendFeedback => 'Надіслати відгук';

  @override
  String get feedbackPlaceholder => 'Напишіть помилку, пропозицію чи скаргу...';

  @override
  String get feedbackSent => 'Повідомлення надіслано!';

  @override
  String get noFeedback => 'Поки немає повідомлень.';

  @override
  String get writeReply => 'Напишіть свою відповідь...';

  @override
  String get replySent => 'Відповідь надіслано!';

  @override
  String get systemAndFeedback => 'система';

  @override
  String get signature => 'Підпис';

  @override
  String get codexTeam => 'Команда CODEX';

  @override
  String get feedbackTitle => 'Зворотній зв\'язок';

  @override
  String get feedbackSubtitle => 'Ми хотіли б почути від вас!';

  @override
  String get feedbackHint => 'Напишіть свій відгук тут...';

  @override
  String get feedbackError => 'Не вдалося надіслати відгук. Спробуйте пізніше.';

  @override
  String get feedbackTypeLabel => 'Тип зворотного зв\'язку';

  @override
  String get bugReport => 'Звіт про помилку';

  @override
  String get featureRequest => 'Запит функції';

  @override
  String get generalFeedback => 'Загальні відгуки';

  @override
  String get selectFeedbackType => 'Виберіть тип відгуку';

  @override
  String get feedbackTypeRequired => 'Необхідно вказати тип відгуку.';

  @override
  String get yourMessage => 'Ваше повідомлення';

  @override
  String get adminReply => 'Відповідь адміністратора';

  @override
  String get waitingForReply => 'Чекаю на відповідь...';

  @override
  String get updateAvailableTitle => 'Доступне нове оновлення!';

  @override
  String get updateAvailableDesc =>
      'Завантажте оновлення для покращення роботи та нових функцій.';

  @override
  String get updateRequiredDesc =>
      'Ви повинні встановити це оновлення, щоб продовжити користуватися програмою.';

  @override
  String get updateNowButton => 'Оновити зараз';

  @override
  String get updateLaterButton => 'Пізніше';

  @override
  String get updateRequiredWarning => 'Це оновлення потрібне';

  @override
  String get tutorialHomeWalletTitle => 'Гаманець і магазин';

  @override
  String get tutorialHomeWalletDesc =>
      'Перегляньте свій баланс Codex Coin і купіть нові монети в магазині.';

  @override
  String get tutorialHomeNotificationsTitle => 'Сповіщення';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Отримуйте миттєві сповіщення про свої історії та нових підписників.';

  @override
  String get tutorialHomeChatTitle => 'Повідомлення';

  @override
  String get tutorialHomeChatDesc =>
      'Повідомлення з іншими письменниками та читачами.';

  @override
  String get tutorialHomeForumTitle => 'Форум і обговорення';

  @override
  String get tutorialHomeForumDesc =>
      'Використовуйте тут, щоб спілкуватися зі спільнотою та обговорювати теми.';

  @override
  String get tutorialHomeWriteTitle => 'Напишіть історію';

  @override
  String get tutorialHomeWriteDesc =>
      'Натисніть цю кнопку, щоб створити власну історію та оголосити її світові.';

  @override
  String get tutorialHomeProfileTitle => 'Мій профіль';

  @override
  String get tutorialHomeProfileDesc =>
      'Перейдіть сюди, щоб керувати своїми історіями та налаштуваннями профілю.';

  @override
  String get tutorialHomeMatchTitle => 'Матч письменника';

  @override
  String get tutorialHomeMatchDesc =>
      'Скористайтеся цією кнопкою, щоб знайти нових авторів і знайти нових авторів! Давайте спробуємо.';

  @override
  String get tutorialChatNewMsgTitle => 'Нове повідомлення';

  @override
  String get tutorialChatNewMsgDesc => 'Почніть новий чат тут.';

  @override
  String get tutorialChatSearchTitle => 'Пошук';

  @override
  String get tutorialChatSearchDesc => 'Шукайте в наявних чатах.';

  @override
  String get tutorialProfileEditTitle => 'Редагувати профіль';

  @override
  String get tutorialProfileEditDesc =>
      'Оновіть свою біографію, ім’я користувача та фотографії профілю тут.';

  @override
  String get tutorialProfileSettingsTitle => 'Налаштування';

  @override
  String get tutorialProfileSettingsDesc =>
      'Тут можна керувати параметрами додатка, конфіденційністю та темою.';

  @override
  String get tutorialSearchTitle => 'Комплексний пошук';

  @override
  String get tutorialSearchDesc =>
      'Шукайте за назвою історії, автором або ключовими словами.';

  @override
  String get tutorialSearchCategoriesTitle => 'Категорії';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Фільтруйте історії, вибираючи жанри, які вас цікавлять.';

  @override
  String get tutorialDiscussionTitle => 'Теми для обговорення';

  @override
  String get tutorialDiscussionDesc =>
      'Перегляньте поточні обговорення, де ви можете взаємодіяти з спільнотою.';

  @override
  String get tutorialDiscussionAddTitle => 'Відкрити нову тему';

  @override
  String get tutorialDiscussionAddDesc =>
      'Використовуйте цю кнопку, щоб розпочати власну тему для обговорення.';

  @override
  String get tutorialCoinPackagesTitle => 'Пакети монет Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Отримуйте монети, щоб отримати доступ до оригінальних історій і підтримати авторів.';

  @override
  String get tutorialCoinFreeTitle => 'Безкоштовна монета';

  @override
  String get tutorialCoinFreeDesc =>
      'Заробляйте безкоштовні монети, переглядаючи рекламу або щоденні бонуси.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Фільтри рейтингу';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Перегляд найкращих результатів за тиждень, місяць або за весь час.';

  @override
  String get tutorialLeaderboardListTitle => 'Подіум';

  @override
  String get tutorialLeaderboardListDesc =>
      'Відкрийте для себе найпопулярніших письменників і історії програми.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Обкладинка історії';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Завантажте вражаючу фотографію для обкладинки, щоб вразити читачів.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Деталі історії';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Визначте свою історію, вказавши назву, короткий зміст і жанри.';

  @override
  String get tutorialWriteStatsTitle => 'Статистика письменника';

  @override
  String get tutorialWriteStatsDesc =>
      'Відстежуйте загальну кількість читань, лайків і підписників на ваші історії тут.';

  @override
  String get tutorialWriteCreateTitle => 'Створити нову історію';

  @override
  String get tutorialWriteCreateDesc =>
      'Дайте волю своїй уяві! Використовуйте цю кнопку, щоб почати писати нову історію.';

  @override
  String get tutorialReadingSettingsTitle => 'Налаштування зовнішнього вигляду';

  @override
  String get tutorialReadingSettingsDesc =>
      'Налаштуйте розмір шрифту, тип і колір фону на свій смак.';

  @override
  String get tutorialReadingTtsTitle => 'Читання голосом';

  @override
  String get tutorialReadingTtsDesc =>
      'Хочете послухати історію? Почніть голосове читання за допомогою цієї кнопки.';

  @override
  String get tutorialReadingLikeTitle => 'Ставте лайк і коментуйте';

  @override
  String get tutorialReadingLikeDesc =>
      'Поставте лайк історії, щоб підтримати автора та поділитися думками в коментарях.';

  @override
  String get tutorialMatchCardTitle => 'Картки письменника';

  @override
  String get tutorialMatchCardDesc =>
      'Перегляньте профілі письменників і популярні історії тут.';

  @override
  String get tutorialMatchLikeTitle => 'Подобається';

  @override
  String get tutorialMatchLikeDesc =>
      'Проведіть пальцем праворуч або натисніть цю кнопку, щоб сподобатися письменнику.';

  @override
  String get tutorialMatchDislikeTitle => 'Пас';

  @override
  String get tutorialMatchDislikeDesc =>
      'Проведіть ліворуч або натисніть цю кнопку, якщо це не цікаво.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Супер лайк';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Дуже сподобалось? Супер лайк, щоб привернути увагу!';

  @override
  String get tutorialSkip => 'ПРОПУСТИТИ';

  @override
  String get tutorialContinueReadingTitle => 'Продовжити читання';

  @override
  String get tutorialContinueReadingDesc =>
      'Продовжте свої історії з того місця, де ви зупинилися.';

  @override
  String get tutorialStoryCardsTitle => 'Історійні картки';

  @override
  String get tutorialStoryCardsDesc =>
      'Торкніться, щоб почати читати або переглянути деталі.';

  @override
  String get tutorialLibraryTitle => 'Ваша бібліотека';

  @override
  String get tutorialLibraryDesc =>
      'Отримайте доступ до збережених історій, завантажень і списків для читання тут.';

  @override
  String get tutorialMenuSettingsTitle => 'Меню та налаштування';

  @override
  String get tutorialMenuSettingsDesc =>
      'У цьому меню знайдіть налаштування, параметри теми, таблицю лідерів тощо.';

  @override
  String get tutorialWelcomeTitle => 'Ласкаво просимо до Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Давайте представимо вам додаток. Торкніться будь-де, щоб продовжити або пропустити огляд.';

  @override
  String get totalLabel => 'всього';

  @override
  String get reactionsLabel => 'реакції';

  @override
  String get voiceNotesLabel => 'Голосові нотатки';

  @override
  String get recordLabel => 'запис';

  @override
  String get noVoiceNotes => 'Голосових нотаток ще немає';

  @override
  String get firstVoiceNotePrompt => 'Залиште першу голосову замітку!';

  @override
  String get microphonePermissionRequired =>
      'Потрібен дозвіл на використання мікрофона';

  @override
  String get saveVoiceNote => 'Зберегти голосову нотатку';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Запис голосу для абзацу $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Макс $time';
  }

  @override
  String get startRecordingPrompt => 'Натисніть кнопку, щоб почати запис';

  @override
  String get voiceNoteUploadError => 'Помилка завантаження голосової нотатки';

  @override
  String get report => 'звіт';

  @override
  String get podcastStudio => 'Студія подкастів';

  @override
  String get soundEffects => 'звукові ефекти';

  @override
  String get startNarrationPrompt =>
      'Торкніться кнопки запису, щоб розпочати оповідання розділу';

  @override
  String get narrationUploading => 'Завантаження оповідання...';

  @override
  String get narrationUploadSuccess => 'Завантажено успішно!';

  @override
  String get narrationUploadError => 'Помилка завантаження';

  @override
  String get selectNarration => 'Виберіть Розповідь';

  @override
  String narratorLabel(String name) {
    return 'Оповідач: $name';
  }

  @override
  String get noNarrations => 'Розповідей ще немає';

  @override
  String get firstNarrationPrompt => 'Запишіть першу аудіокнигу!';

  @override
  String get pendingNarrationsEmpty => 'Немає незавершених оповідань';

  @override
  String get approve => 'Затвердити';

  @override
  String get nowPlaying => 'ЗАРАЗ ГРАЄТЬСЯ';

  @override
  String get sleepTimer => 'Таймер сну';

  @override
  String minutesLabel(int minutes) {
    return '$minutes хвилин';
  }

  @override
  String get endOfChapter => 'Кінець глави';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Зупиніть через $minutes хвилин';
  }

  @override
  String get newAudioChapter => 'Новий аудіорозділ';

  @override
  String get editAudioChapter => 'Редагувати розділ';

  @override
  String get recordingStatusLabel => 'Запис...';

  @override
  String get recordingCompleteLabel => 'Запис завершено';

  @override
  String get rerecordLabel => 'Повторний запис';

  @override
  String get readyToRecordLabel => 'Готовий до запису';

  @override
  String get startRecordingActionLabel => 'Натисніть кнопку, щоб почати запис';

  @override
  String get storyFormat => 'Формат історії';

  @override
  String get writtenStory => 'Написана історія';

  @override
  String get writeText => 'Напишіть як текст';

  @override
  String get audioStory => 'Аудіорозповідь';

  @override
  String get recordAudio => 'Записати як аудіо';

  @override
  String get audioStoryInfo =>
      'Ви запишете свою історію як аудіо. Ви можете читати кожен розділ з мікрофоном.';

  @override
  String get effectRain => 'Дощ';

  @override
  String get effectThunder => 'Грім';

  @override
  String get effectWind => 'Вітер';

  @override
  String get effectFire => 'вогонь';

  @override
  String get effectOcean => 'Океанські хвилі';

  @override
  String get effectBirds => 'Птахи';

  @override
  String get effectFootsteps => 'Сліди';

  @override
  String get effectDoor => 'Відкриття дверей';

  @override
  String get effectKnock => 'Стук у двері';

  @override
  String get effectGlass => 'Розбиття скла';

  @override
  String get effectSuspense => 'Саспенс';

  @override
  String get effectRomantic => 'Романтичний';

  @override
  String get effectHappy => 'Щаслива';

  @override
  String get effectSad => 'Сумно';

  @override
  String get effectHorror => 'Жах';

  @override
  String get effectCrowd => 'Натовп';

  @override
  String get effectCity => 'Місто';

  @override
  String get effectForest => 'Ліс';

  @override
  String get anonymousLabel => 'Анонім';

  @override
  String get categoryNature => 'природа';

  @override
  String get categoryAction => 'Дія';

  @override
  String get categoryMusic => 'музика';

  @override
  String get categoryAmbience => 'Атмосфера';

  @override
  String get pleaseEnterChapterTitle => 'Будь ласка, введіть назву розділу';

  @override
  String get pleaseRecordAudio => 'Запишіть аудіо';

  @override
  String get paragraph => 'Абзац';

  @override
  String get noPendingNarrations => 'Немає незавершених оповідань';

  @override
  String effectsCount(int count) {
    return '$count ефекти';
  }

  @override
  String get studioGain => 'посилення';

  @override
  String get studioReverb => 'Реверберація';

  @override
  String get studioNoiseReduction => 'Зменшення шуму';

  @override
  String get micSettings => 'Налаштування мікрофона';

  @override
  String get waveform => 'Форма хвилі';

  @override
  String get fromYourVoice => 'З вашого голосу';

  @override
  String get listenNow => 'Слухай зараз';

  @override
  String get minutes => 'хвилин';

  @override
  String get effectPiano => 'фортепіано';

  @override
  String get speed => 'швидкість';

  @override
  String get likeVerb => 'Подобається';

  @override
  String get studioRecording => 'Запис';

  @override
  String get studioPaused => 'Призупинено';

  @override
  String get studioResume => 'Резюме';

  @override
  String get studioStop => 'Стоп';

  @override
  String get studioTrimStart => 'Початок обрізки';

  @override
  String get studioTrimEnd => 'Обрізати кінець';

  @override
  String get studioDeleteSegment => 'Видалити сегмент';

  @override
  String get studioNoiseRemoval => 'Видалення шуму';

  @override
  String get studioAudioCleaning => 'Очищення звуку';

  @override
  String get studioEffectsLibrary => 'Бібліотека ефектів';

  @override
  String get authorNote => 'Примітка автора';

  @override
  String get listenAuthorNote => 'Послухайте примітку автора';

  @override
  String get addToCollection => 'Додати до колекції';

  @override
  String get createCollection => 'Створити колекцію';

  @override
  String get collectionName => 'Назва колекції';

  @override
  String get myCollections => 'Мої колекції';

  @override
  String get readyToRecord => 'Готовий до запису';

  @override
  String get script => 'Сценарій';

  @override
  String get autoScroll => 'Автоматичне прокручування';

  @override
  String get discardRecordingTitle => 'Скасувати запис';

  @override
  String get discardRecordingDesc => 'Скасувати опис запису';

  @override
  String get uploadSuccess => 'Успішне завантаження';

  @override
  String uploadFailed(String error) {
    return 'Помилка завантаження';
  }

  @override
  String get narrationPublishedTitle => 'Розповідь опубліковано';

  @override
  String get narrationPublishedDesc => 'Розповідь Опубліковано Опис';

  @override
  String get micPermissionRequired =>
      'Потрібен дозвіл на використання мікрофона';

  @override
  String get giftLabel => 'Подарункова етикетка';

  @override
  String get bookmark => 'Закладка';

  @override
  String get bookmarkAdded => 'Закладку додано';

  @override
  String get bookmarkRemoved => 'Закладку видалено';

  @override
  String get selectGift => 'Виберіть Подарунок';

  @override
  String giftSent(String name) {
    return 'Подарунок надіслано: $name';
  }

  @override
  String get premiumListening => 'Premium Listening';

  @override
  String get noCollectionsYet => 'Ще немає колекцій.';

  @override
  String get createFirstCollection => 'Створіть свою першу колекцію!';

  @override
  String storiesCount(int count) {
    return '$count історії';
  }

  @override
  String get addedToCollection => 'Додано до колекції';

  @override
  String get removedFromCollection => 'Вилучено з колекції';

  @override
  String get reviewRecording => 'Огляд запису';

  @override
  String get rerecord => 'Перезаписати';

  @override
  String get exitRecordingTitle => 'Вийти із запису';

  @override
  String get exitRecordingMessage => 'Вихід із запису повідомлення';

  @override
  String get effectAdded => 'Ефект додано';

  @override
  String get cutRegions => 'Вирізати регіони';

  @override
  String get recording => 'Запис';

  @override
  String get ready => 'Готовий';

  @override
  String get voiceNote => 'Голосова нотатка';

  @override
  String get ecoCancellation => 'Еко-скасування';

  @override
  String get audioCompression => 'Стиснення аудіо';

  @override
  String get scriptReading => 'Читання';

  @override
  String get scriptWriting => 'Написання';

  @override
  String get scriptWritingHint => 'Підказка щодо написання сценарію';

  @override
  String get enterScriptHint => 'Введіть підказку сценарію';

  @override
  String get audioEditor => 'Аудіоредактор';

  @override
  String get trimAudio => 'Обрізати аудіо';

  @override
  String get audioEffects => 'Аудіо ефекти';

  @override
  String get fadeEffects => 'Ефекти згасання';

  @override
  String get backgroundMusic => 'Фонова музика';

  @override
  String get noiseReduction => 'Зменшення шуму';

  @override
  String get bassBoost => 'Підсилення басів';

  @override
  String get reverb => 'Реверберація';

  @override
  String get duration => 'Тривалість';

  @override
  String get applyChanges => 'Застосувати зміни';

  @override
  String get bgMusicRain => 'Дощ';

  @override
  String get bgMusicForest => 'Ліс';

  @override
  String get bgMusicPiano => 'піаніно';

  @override
  String get bgMusicLofi => 'Лофі';

  @override
  String get bgMusicOcean => 'океан';

  @override
  String get bgMusicCafe => 'кафе';

  @override
  String get equalizer => 'Еквалайзер';

  @override
  String get bass => 'Бас';

  @override
  String get treble => 'Високі частоти';

  @override
  String get reset => 'Скинути';

  @override
  String get addBookmark => 'Додати закладку';

  @override
  String get bookmarks => 'Закладки';

  @override
  String get noBookmarks => 'Закладок ще немає.';

  @override
  String get downloadForOffline => 'Завантажити офлайн';

  @override
  String get downloading => 'Завантаження...';

  @override
  String get deleteDownload => 'Видалити завантаження';

  @override
  String get deleteDownloadConfirm => 'Видалити підтвердження завантаження';

  @override
  String get shareAtTime => 'Поділіться вчасно';

  @override
  String get searchWord => 'Слово пошуку';

  @override
  String get chapterTitle => 'Назва глави';

  @override
  String get apply => 'Застосувати';

  @override
  String get maxDistance => 'Максимальна відстань';

  @override
  String get defaultUserName => 'Користувач';

  @override
  String get insufficientCoinsForSuperLike =>
      'Недостатньо монет для вибору редактора!';

  @override
  String get km => 'км';

  @override
  String get storyNotFound => 'Історія не знайдена';

  @override
  String get continueListening => 'Продовжуйте слухати';

  @override
  String get continueReadingPrefix => 'Де ви залишили:';

  @override
  String get startListening => 'ПОЧНІТЬ СЛУХАТИ';

  @override
  String get minutesAbbr => 'хв';

  @override
  String get audioNote => 'Аудіозаписка';

  @override
  String get commentAction => 'коментар';

  @override
  String get commentNotificationTitle => 'Новий коментар до вашої історії! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username прокоментував цитату: \"$username\"';
  }

  @override
  String get tokenError => 'Інформація про маркер недоступна.';

  @override
  String get socialLikeNotifTitle => 'Новий лайк';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name сподобався ваш допис: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Нова відповідь';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name відповів на ваш допис: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Процитований';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name процитував ваш допис: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Перепостив';

  @override
  String socialRepostNotifBody(String name) {
    return '$name повторив ваш допис.';
  }

  @override
  String get codexCoinRateTR => '1 монета Codex = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 монета Кодексу = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'кількість CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Управління та налаштування';

  @override
  String get loginRequired => 'Будь ласка, увійдіть';

  @override
  String get noDrafts => 'Чернетки не знайдено.';

  @override
  String get defaultShareText => 'Цитата з історій Кодексу...';

  @override
  String get requiredField => 'Це поле є обов\'язковим для заповнення';

  @override
  String get passwordMismatch => 'Паролі не збігаються';

  @override
  String get other => 'інше';

  @override
  String get postUpdated => 'Публікацію оновлено!';

  @override
  String get commentDeleted => 'Коментар видалено!';

  @override
  String get editComment => 'Редагувати коментар';

  @override
  String get commentUpdated => 'Коментар оновлено!';

  @override
  String get userBlockedYou => 'Цей користувач заблокував вас';

  @override
  String get unblock => 'Розблокувати';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'АКТИВНИЙ';

  @override
  String get premiumFeatureNoAds => 'Досвід без реклами';

  @override
  String get premiumFeatureMonthlyCoins => '45 монет Codex кожного місяця';

  @override
  String get premiumFeatureBadge => 'Ексклюзивний значок преміум-класу';

  @override
  String premiumExpiryDate(String date) {
    return 'Термін дії: $date';
  }

  @override
  String get purchaseButton => 'Купівля';

  @override
  String get restorePurchases => 'Відновити покупки';

  @override
  String get coinPackageSubtitle => 'Пакет монет Codex';

  @override
  String get premiumActivated => 'Преміум членство активовано! 🎉';

  @override
  String get giftReceivedTitle => 'Подарунок отримано! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName надіслав вам $senderName монет за \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Подарунок надіслано ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Ви надіслали $amount монет автору $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Ваше членство Codex Premium успішно активовано. дякую';

  @override
  String get coinsLoadedTitle => 'Монети завантажено 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Монети додано до вашого облікового запису. Приємного читання!';
  }

  @override
  String get editorsChoiceDesc => 'Варто прочитати, обов’язково подивіться';

  @override
  String get channels => 'Канали';

  @override
  String get createChannel => 'Створити канал';

  @override
  String get channelDesc => 'опис';

  @override
  String get channelNameHint => 'Наприклад: Книжковий клуб';

  @override
  String get joinChannel => 'Приєднатися до каналу';

  @override
  String get channelMembers => 'Члени';

  @override
  String get noChannels => 'Ще немає каналів. Створіть один!';

  @override
  String get createChannelTitle => 'Створити канал';

  @override
  String get noPinnedMessages => 'Немає закріплених повідомлень.';

  @override
  String pinnedBy(String senderName) {
    return 'Прикріплений $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Активний повільний режим. Будь ласка, зачекайте ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Завантаження медіа...';

  @override
  String get shareImage => 'Поділитися зображенням';

  @override
  String get shareVideo => 'Поділіться відео';

  @override
  String get camera => 'Камера';

  @override
  String get moderationSettings => 'Налаштування модерації';

  @override
  String get slowMode => 'Повільний режим';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s час очікування між повідомленнями';
  }

  @override
  String get selectDuration => 'Виберіть тривалість';

  @override
  String userMutedFor(String duration) {
    return 'Користувач вимкнений для $duration';
  }

  @override
  String get myProfile => 'Мій профіль';

  @override
  String get promoteToAdmin => 'Підвищити до адміністратора';

  @override
  String get demoteAdmin => 'Видалити адміністратора';

  @override
  String get muteUser => 'Вимкнути звук';

  @override
  String get kick => 'удар ногою';

  @override
  String get ban => 'Забанити';

  @override
  String get unpinMessage => 'Відкріпити повідомлення';

  @override
  String get pinMessage => 'Закріпити повідомлення';

  @override
  String welcomeToRoom(String roomName) {
    return 'Ласкаво просимо до кімнати # $roomName!';
  }

  @override
  String get startConversation => 'Почати розмову.';

  @override
  String get typeToSearch => 'Введіть для пошуку';

  @override
  String noResultsFor(String query) {
    return 'Немає результатів для \"$query\"';
  }

  @override
  String get changePassword => 'Змінити пароль';

  @override
  String get oldPassword => 'Старий пароль';

  @override
  String get newPassword => 'Новий пароль';

  @override
  String get passwordRequired => 'Потрібен пароль';

  @override
  String get incorrectPassword => 'Невірний пароль';

  @override
  String get passwordUpdated => 'Пароль успішно оновлено';

  @override
  String enterRoomPassword(String roomName) {
    return 'Введіть пароль для #$roomName';
  }

  @override
  String get textChannels => 'ТЕКСТОВІ КАНАЛИ';

  @override
  String get createTextChannel => 'Створити текстовий канал';

  @override
  String get textChannel => 'Текстовий канал';

  @override
  String get lockedChannel => 'Заблокований канал (зашифрований)';

  @override
  String get editChannel => 'Редагувати канал';

  @override
  String get channelDescription => 'Опис каналу';

  @override
  String get members => 'УЧАСНИКИ';

  @override
  String get online => 'ОНЛАЙН';

  @override
  String get offline => 'Офлайн';

  @override
  String get owner => 'Власник';

  @override
  String get admin => 'адмін';

  @override
  String slowModeDesc(int seconds) {
    return 'Учасники можуть надсилати повідомлення кожні $seconds секунд.';
  }

  @override
  String get channelCreated => 'Канал успішно створено';

  @override
  String get channelDeleted => 'Канал видалено';

  @override
  String get deleteChannelConfirm =>
      'Ви впевнені, що хочете видалити цей канал? Не можна скасувати.';

  @override
  String get leaveChannelConfirm =>
      'Ви впевнені, що бажаєте залишити цей канал?';

  @override
  String get messagePinned => 'Повідомлення закріплено';

  @override
  String get messageUnpinned => 'Повідомлення відкріплено';

  @override
  String get searchChannels => 'Пошук каналів';

  @override
  String get searchMembers => 'Пошук членів';

  @override
  String get noMembers => 'Учасників не знайдено';

  @override
  String get gallery => 'Галерея';

  @override
  String get copyText => 'Копіювати текст';

  @override
  String get readingListCreated => 'Створено список для читання';

  @override
  String get readingListDeleted => 'Список для читання видалено';

  @override
  String get addToReadingList => 'Додати до списку читання';

  @override
  String get createReadingList => 'Створіть список для читання';

  @override
  String get publicList => 'Громадський';

  @override
  String get privateList => 'Приватний список';

  @override
  String get emptyReadingList => 'Цей список для читання порожній';

  @override
  String get join => 'Приєднуйтесь';

  @override
  String get required => 'Обов\'язковий';

  @override
  String get closeSearch => 'Закрити пошук';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Перегляньте список для читання \"$listName\", який я створив на Codex! Містить $listName чудових історій.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Мій список читання Codex: $listName';
  }

  @override
  String get noReadingListsCreated => 'Ви ще не створили жодного списку.';

  @override
  String get noPublicReadingLists =>
      'Немає публічних списків для цього користувача.';

  @override
  String get untitledCollection => 'Колекція без назви';

  @override
  String get shareList => 'Спільний список';

  @override
  String get addMembers => 'Додати учасників';

  @override
  String get broadcastChannel => 'Трансляційний канал';

  @override
  String get broadcastRoom => 'Кімната трансляції';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Тільки адміністратори можуть публікувати повідомлення в цій кімнаті.';

  @override
  String get roomCapacity => 'Місткість кімнати';

  @override
  String get unlimited => 'Необмежений';

  @override
  String usersCount(int count) {
    return '$count Користувачі';
  }

  @override
  String get roomFull => 'Номер повний';

  @override
  String get joinRoom => 'Приєднатися до кімнати';

  @override
  String chapterAge(String age) {
    return 'Розділ $age';
  }

  @override
  String get synopsis => 'Конспект';

  @override
  String get nextBook => 'Наступна книга';

  @override
  String get currentlyReading => 'Зараз читаю';

  @override
  String get editorsChoiceAction => 'Вибір редакції';

  @override
  String matchScore(int score) {
    return '%$score Збіг';
  }

  @override
  String get nearby => 'Поруч';

  @override
  String get editMatchProfile => 'Редагувати профіль матчу';

  @override
  String get photosMax5 => 'Фотографії (макс. 6)';

  @override
  String get booksReadCount => 'Книги прочитані';

  @override
  String get favoriteBook => 'Улюблена книга';

  @override
  String get top10Books => 'Улюблені книги';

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
  String get publishedANewStory => 'опублікував нову історію';

  @override
  String get publishedANewChapter => 'опублікував нову главу';

  @override
  String get codexChatTitle => 'Спілкуйтеся з Codex';

  @override
  String get codexChatSubtitle => 'Спілкуйтеся з персонажами';

  @override
  String get codexChatBadge => 'ШІ';

  @override
  String get codexPreparing => 'Підготовка Codex...';

  @override
  String get codexActivate => 'Активуйте Codex';

  @override
  String get codexLoadingInfo =>
      'Завантаження механізму Codex (~2,5 ГБ). Це одноразовий процес для використання в автономному режимі.';

  @override
  String get codexFirstTimeInfo =>
      'Щоб поспілкуватися з цим персонажем, мені потрібно завантажити движок Codex на ваш телефон (~2,5 ГБ). Після завантаження він працює 100% офлайн.';

  @override
  String get stopDownload => 'Зупинити завантаження';

  @override
  String get codexOfflineSupport =>
      'Після завантаження не потрібен доступ до Інтернету';

  @override
  String get poweredByCodex => 'На основі Codex';

  @override
  String get aboutCodex => 'Про Кодекс';

  @override
  String get codexDescription =>
      'Codex — це власний механізм ШІ, розроблений спеціально для Codex Story. Уся обробка відбувається безпосередньо на вашому пристрої.';

  @override
  String get codexLabelEngine => '🚀 Двигун';

  @override
  String get codexLabelPrivacy => '🔒 Конфіденційність';

  @override
  String get codexLabelInternet => '🌐 Інтернет';

  @override
  String get codexLabelChat => '💬 Чат';

  @override
  String get codexStatusUnlimitedChat => 'Необмежений обмін повідомленнями';

  @override
  String get codexStatusPrivacyInfo => 'Дані ніколи не залишають пристрій';

  @override
  String get codexStatusNoInternet => 'Не потрібно (Повністю офлайн)';

  @override
  String get codexStatusCheckingDevice => 'Перевірка пристрою...';

  @override
  String get codexStatusCheckingModel => 'Перевірка файлу моделі...';

  @override
  String get codexStatusLoadingContext =>
      'Завантаження розділів і контексту персонажів...';

  @override
  String get codexStatusStartingSession => 'Початок сеансу персонажа...';

  @override
  String get codexToChatWith => 'спілкуватися з';

  @override
  String codexChatHint(String characterName) {
    return 'Поговори з $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Файл моделі не знайдено. Спочатку завантажте.';

  @override
  String get storyWorldTitle => 'Світ історії';

  @override
  String get charactersTab => 'Персонажі';

  @override
  String get glossaryTab => 'Глосарій';

  @override
  String get timelineTab => 'Хронологія';

  @override
  String get factionsTab => 'Фракції';

  @override
  String get worldMapTab => 'Карта світу';

  @override
  String get relationMapTab => 'Карта відносин';

  @override
  String get factionName => 'Назва фракції';

  @override
  String get factionMotto => 'Девіз';

  @override
  String get factionMottoHint => 'Приклад: В єдності сила...';

  @override
  String get factionDescription => 'опис';

  @override
  String get factionColor => 'колір';

  @override
  String get factionMembers => 'Члени';

  @override
  String get addFaction => 'Додати фракцію';

  @override
  String get editFaction => 'Редагувати фракцію';

  @override
  String get noFactionsYet => 'Фракцій ще не додано.';

  @override
  String get selectMembers => 'Виберіть Учасники';

  @override
  String memberCount(int count) {
    return '$count Учасники';
  }

  @override
  String get addRelation => 'Додати відношення';

  @override
  String get editRelation => 'Редагувати відношення';

  @override
  String get relationType => 'Тип';

  @override
  String get relationRomantic => '❤️ Романтично';

  @override
  String get relationEnemy => '⚔️ Ворог';

  @override
  String get relationFamily => '👨‍👩‍👧 Сім\'я';

  @override
  String get relationAlly => '🤝 Союзник';

  @override
  String get relationRival => '🔥 Суперник';

  @override
  String get relationMentor => '🎓 Наставник';

  @override
  String get relationBetrayal => '💔 Зрада';

  @override
  String get relationServant => '🛡️ Слуга';

  @override
  String get relationPolitical => '🏛️ Політичний';

  @override
  String get relationMysterious => '❓ Загадковий';

  @override
  String get relationDescription => 'опис';

  @override
  String get relationStrength => 'Сила зв\'язку';

  @override
  String get relationDirection => 'Напрямок';

  @override
  String get oneWay => 'Один шлях';

  @override
  String get twoWay => 'Двосторонній';

  @override
  String get showAll => 'всі';

  @override
  String get connections => 'з\'єднання';

  @override
  String get noRelationsYet => 'Ще не додано стосунків персонажів.';

  @override
  String get selectCharacter => 'Виберіть Символ';

  @override
  String get fromCharacter => 'Від';

  @override
  String get toCharacter => 'до';

  @override
  String get characterStatus => 'Статус';

  @override
  String get statusAlive => 'Живий';

  @override
  String get statusDead => 'Мертвий';

  @override
  String get statusMissing => 'Відсутня';

  @override
  String get statusUnknown => 'Невідомий';

  @override
  String get firstAppearance => 'Перша поява';

  @override
  String get firstAppearanceHint => 'Приклад: Розділ 3';

  @override
  String get personalityTraits => 'Риси особистості';

  @override
  String get addTrait => 'Додати рису';

  @override
  String get traitName => 'Назва риси';

  @override
  String get traitNameHint => 'Наприклад: мужність';

  @override
  String get traitValue => 'Значення (1-10)';

  @override
  String get characterGallery => 'Галерея персонажів';

  @override
  String get addImage => 'Додати зображення';

  @override
  String get characterProfile => 'Профіль персонажа';

  @override
  String get worldMap => 'Карта світу';

  @override
  String get uploadMap => 'Завантажити карту';

  @override
  String get addPin => 'Додати PIN-код';

  @override
  String get editPin => 'Редагувати PIN-код';

  @override
  String get pinTitle => 'Назва розташування';

  @override
  String get pinDescription => 'Опис розташування';

  @override
  String get noPinsYet => 'Пінів ще не додано.';

  @override
  String get noMapYet => 'Карту світу ще не завантажено.';

  @override
  String get tapToAddPin => 'Торкніться карти, щоб додати шпильку';

  @override
  String get authorControls => 'Авторський контроль';

  @override
  String get visibilitySettings => 'Налаштування видимості';

  @override
  String get hideItem => 'Сховати';

  @override
  String get showItem => 'Показати';

  @override
  String get spoilerProtection => 'Захист спойлера';

  @override
  String get visibleAfterChapter => 'Видно після розділу';

  @override
  String get worldStats => 'Світова статистика';

  @override
  String get hiddenItems => 'Приховані предмети';

  @override
  String get visibleItems => 'Видимі елементи';

  @override
  String get exploreWorld => 'Досліджуйте світ';

  @override
  String get worldBuilding => 'Будівництво світу';

  @override
  String get noContentYet => 'Вміст ще не додано.';

  @override
  String get writeToCreateStory => 'Напишіть, щоб створити історію';

  @override
  String get recordToCreateStory => 'Записуйте, щоб створити історію';

  @override
  String get voiceNoteManagementDesc =>
      'До вашої історії додається голосова нотатка. Що б ти хотіла зробити?';

  @override
  String get draftAutoLoaded => 'Чернетка автоматично завантажується';

  @override
  String get draftFound => 'Чернетку знайдено';

  @override
  String get draftRestoreQuestion =>
      'У вас є незбережена чернетка. Бажаєте завантажити?';

  @override
  String get noDelete => 'Ні, видалити';

  @override
  String get yesLoad => 'Так, навантаження';

  @override
  String get selectHint => 'Виберіть...';

  @override
  String get currentMembers => 'Поточні члени';

  @override
  String get charactersCount => 'кількість символів';

  @override
  String get wordCountLabel => 'лічити слова';

  @override
  String get overview => 'Огляд';

  @override
  String get analytics => 'Аналітика';

  @override
  String get quickLook => 'Швидкий погляд';

  @override
  String get likesNoun => 'Лайки';

  @override
  String get commentsNoun => 'Коментарі';

  @override
  String get libraryNoun => 'Бібліотека';

  @override
  String get authorNoteTab => 'Примітка автора';

  @override
  String get storyTip => 'Підказка до історії';

  @override
  String get dashboardAuthorNoteDesc =>
      'Переконайтеся, що зображення обкладинки має високу якість. Читачі натискають на привабливі обкладинки на 40% більше.';

  @override
  String get formatInteractive => 'Інтерактивна історія';

  @override
  String get formatStandard => 'Стандартний';

  @override
  String get interactiveStoryDesc =>
      'Створіть інтерактивну художню літературу з розгалуженими шляхами та різними закінченнями на основі вибору читача.';

  @override
  String get standardStoryDesc =>
      'Традиційний досвід лінійного читання, написаний розділ за розділом.';

  @override
  String get nodes => 'Вузли';

  @override
  String get roadmap => 'Дорожня карта';

  @override
  String get howToWriteInteractive => 'Як написати інтерактивну історію?';

  @override
  String get howToWriteStep1Title => 'Створити початковий вузол';

  @override
  String get howToWriteStep1Desc =>
      'Перший вузол, який ви додаєте, стає точкою входу в історію.';

  @override
  String get howToWriteStep2Title => 'Напишіть текст історії';

  @override
  String get howToWriteStep2Desc =>
      'Напишіть абзаци, які читач побачить у вузлі.';

  @override
  String get howToWriteStep3Title => 'Додайте варіанти рішення';

  @override
  String get howToWriteStep3Desc =>
      'Додайте такі кнопки, як «Іди ліворуч», «Іди праворуч» для читача.';

  @override
  String get howToWriteStep4Title => 'З’єднайте вузли разом';

  @override
  String get howToWriteStep4Desc =>
      'Виберіть, до якого вузла веде кожне рішення.';

  @override
  String get howToWriteStep5Title => 'Встановіть кінцеві точки';

  @override
  String get howToWriteStep5Desc =>
      'Позначте вузли, де закінчується історія, як «Кінцеву точку».';

  @override
  String get gotItClose => 'Зрозуміло, близько';

  @override
  String get totalNodes => 'Загальна кількість вузлів';

  @override
  String get endPoints => 'Кінцеві точки';

  @override
  String get noChoiceNodes => 'Немає вибору';

  @override
  String get unlinkedOptions => 'Від’єднано';

  @override
  String get fullyLinked => 'Повністю пов\'язаний';

  @override
  String get missingLink => 'Відсутнє посилання';

  @override
  String get noOptions => 'Немає варіантів';

  @override
  String get endNode => 'Кінцевий вузол';

  @override
  String get unlinked => 'Від’єднано';

  @override
  String get notSet => 'Не встановлено';

  @override
  String nodeOptions(int count) {
    return 'Опції: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Ви впевнені, що хочете видалити цей вузол і пов’язані з ним параметри?';

  @override
  String get treeStartNode => 'Почати вузол';

  @override
  String get treeNormalNode => 'Звичайний вузол';

  @override
  String get treeEndNode => 'Кінцевий вузол';

  @override
  String get treeWarning => 'Відсутній/Помилка';

  @override
  String routeTo(String target) {
    return 'Ціль: $target';
  }

  @override
  String get nodeEditor => 'Редактор вузлів';

  @override
  String get addNode => 'Додати новий вузол';

  @override
  String get editNode => 'Редагувати вузол';

  @override
  String get nodeTitle => 'Назва вузла';

  @override
  String get nodeContent => 'Зміст історії';

  @override
  String get nodeTitleHint => 'Наприклад: Темний ліс';

  @override
  String get nodeContentHint =>
      'What happens in this part of the story? Опишіть сцену...';

  @override
  String get nodeIsEnd => 'Це КІНЦЕВА точка?';

  @override
  String get nodeIsEndDesc =>
      'Якщо вибрано, варіанти не надаються, і історія закінчується на цьому.';

  @override
  String get options => 'Опції';

  @override
  String get addOption => 'Додати варіант';

  @override
  String get optionTextHint => 'Ex: Go deeper into the forest';

  @override
  String get targetNodeNotSet => 'Цільовий вузол не встановлено';

  @override
  String targetNodeSet(String target) {
    return 'Ціль: $target';
  }

  @override
  String get selectTargetNode => 'Виберіть цільовий вузол';

  @override
  String get nodeStartStart => 'Почніть спочатку';

  @override
  String nodeTransitions(int count) {
    return 'Крок $count';
  }

  @override
  String get decisionRequired => 'Необхідне рішення:';

  @override
  String get noOptionForReader => 'Тут не додано параметрів для читача.';

  @override
  String get optionNotLinked => 'Ця опція ще не пов’язана з жодним вузлом!';

  @override
  String get storyEnd => 'КІНЕЦЬ';

  @override
  String storyEndSteps(int count) {
    return 'Ви досягли цього кінця за $count кроків!';
  }

  @override
  String get storyEndChoices => 'Ваш вибір привів вас до цього кінця.';

  @override
  String get playAgainDiff => 'Play Again with Different Choices';

  @override
  String get badgeInteractive => 'ІНТЕРАКТИВНА';

  @override
  String get badgeDuet => 'ДУЕТ';

  @override
  String get badgeAudioBook => 'АУДІОКНИГА';

  @override
  String get likeLoginRequired =>
      'Вам потрібно авторизуватися, щоб поставити лайк.';

  @override
  String get giftLoginRequired =>
      'Вам потрібно авторизуватися, щоб відправити подарунок.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Монети надіслано автору! Дякуємо 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Не вдалося надіслати подарунок: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Сталася помилка: $error';
  }

  @override
  String get targetNodeNotFound => 'Цільовий вузол не знайдено.';

  @override
  String get noDataFound => 'Дані не знайдено.';

  @override
  String get goBack => 'Повернутися назад';

  @override
  String welcomeUser(String name) {
    return 'Ласкаво просимо, $name';
  }

  @override
  String get writeJourneyReady =>
      'Що ви можете зробити сьогодні на своєму авторському шляху?';

  @override
  String get coAuthors => 'Співавтори';

  @override
  String get addCoAuthor => 'додати';

  @override
  String get noCoAuthorsYet => 'Співавторів ще немає.';

  @override
  String get searchUserHint => 'Пошук за іменем користувача...';

  @override
  String get coAuthorInviteTitle => 'Запрошення співавтора';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName додав вас як співавтора історії \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Безіменна історія';

  @override
  String get anonymousWriter => 'Письменник';

  @override
  String currentlyEditing(String name) {
    return 'Зараз редагується: $name';
  }

  @override
  String get unnamedCoAuthor => 'Співавтор';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Ми рекомендуємо залишити принаймні 3 глави вільними для Codex Originals. Якщо читачам сподобаються перші розділи, вони захочуть придбати решту історії.';

  @override
  String get swipeUpForNextCody =>
      'Проведіть пальцем угору, щоб побачити наступний Cody\'s';

  @override
  String get featuresSection => 'ОСОБЛИВОСТІ';

  @override
  String get codexWrapped => 'Кодекс загорнутий';

  @override
  String get codexWrappedDesc => 'Ваш річний підсумок читання';

  @override
  String get readingChallenges => 'Виклики читання';

  @override
  String get readingChallengesDesc => 'Ставте свої цілі читання';

  @override
  String get writingStreak => 'Написання Стрік';

  @override
  String get writingStreakDesc => 'Відстежуйте свою щоденну звичку писати';

  @override
  String get bookClubs => 'Книжкові клуби';

  @override
  String get bookClubsDesc => 'Прочитайте та обговоріть разом';

  @override
  String get writingMarathon => 'Письменницький марафон';

  @override
  String get writingMarathonDesc => 'Події в стилі NaNoWriMo';

  @override
  String get wrappedLoading => 'Підбиваємо підсумки року...';

  @override
  String get wrappedNoData => 'Ще недостатньо даних';

  @override
  String get wrappedNoDataDesc =>
      'Продовжуйте читати та писати, щоб розблокувати свій Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Проведіть пальцем';

  @override
  String wrappedYourYear(int year) {
    return '$year був вашим роком!';
  }

  @override
  String get wrappedStoriesRead => 'прочитані оповідання';

  @override
  String get wrappedTopGenre => 'Найкращий жанр';

  @override
  String get wrappedTopGenreDesc => 'Жанр, який вкрав твоє серце';

  @override
  String get wrappedReadingTime => 'Загальний час читання';

  @override
  String get wrappedReadingTimeDesc =>
      'години, витрачені на занурення в історії';

  @override
  String get wrappedWordsRead => 'Словесний марафон';

  @override
  String get wrappedWordsReadDesc => 'прочитані слова';

  @override
  String get wrappedWriterSoul => 'Письменницька душа';

  @override
  String get wrappedWriterSoulDesc => 'написані слова';

  @override
  String wrappedPercentile(int percentile) {
    return 'Ви в топі $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Серед читачів Кодексу';

  @override
  String get wrappedLongestStreak => 'Найдовша серія';

  @override
  String get wrappedLongestStreakDesc => 'послідовні дні написання — чудово!';

  @override
  String get quizTitle => 'Який ти персонаж?';

  @override
  String get quizDesc => 'Пройдіть особистий тест!';

  @override
  String get quizYouAre => 'ти...';

  @override
  String quizShareText(String name) {
    return 'Я отримав $name! Який ти персонаж? #Кодекс';
  }

  @override
  String get quizChatBtn => 'Чат';

  @override
  String get quoteStudioTitle => 'Цитата картки';

  @override
  String get quoteStudioShareBtn => 'Поділіться';

  @override
  String get quoteCardTitle => 'Цитата картки';

  @override
  String get quoteShare => 'Поділіться';

  @override
  String get challengesTitle => 'Виклики читання';

  @override
  String get challengesEmpty => 'Цілей ще немає';

  @override
  String get challengesEmptyDesc =>
      'Ставте цілі читання, щоб підвищити свою мотивацію!';

  @override
  String get challengesAddGoal => 'Додати ціль';

  @override
  String get challengesPickGoal => 'Виберіть ціль';

  @override
  String get challengesSetTarget => 'Встановіть свою ціль';

  @override
  String challengesGoalSet(int target) {
    return 'Поставлена ціль: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Ціль читання';
  }

  @override
  String get challengeGenreExplorer => 'Дослідник жанру';

  @override
  String get challengeNewAuthors => 'Відкриття нового автора';

  @override
  String get challengeReadingMarathon => 'Марафон читання';

  @override
  String get challengeChapterHunter => 'Глава Хантер';

  @override
  String get streakTitle => 'Написання Стрік';

  @override
  String get streakDaysInRow => 'днів поспіль';

  @override
  String streakLongest(int days) {
    return 'Найдовше: $days днів';
  }

  @override
  String get streakCalendar => 'Написання календаря';

  @override
  String get streakDailyGoal => 'Щоденна ціль';

  @override
  String get streakRecordStreak => 'Рекордна серія';

  @override
  String get streakFreezing => 'Смуга замерзає!';

  @override
  String get streakFreezingDesc =>
      'Ви сьогодні не написали. Врятуйте свою серію за 10 монет!';

  @override
  String get streakRescue => 'Порятунок';

  @override
  String get streakRescued => 'Стрік врятований! 🔥';

  @override
  String get streakNotEnoughCoins => 'Недостатньо монет';

  @override
  String get streakLessLabel => 'менше';

  @override
  String get streakMoreLabel => 'більше';

  @override
  String get streakWords => 'Слова';

  @override
  String get bookClubTitle => 'Книжкові клуби';

  @override
  String get bookClubDiscover => 'Відкрийте для себе';

  @override
  String get bookClubMine => 'Мої клуби';

  @override
  String get bookClubCreate => 'Створити клуб';

  @override
  String get bookClubJoin => 'Приєднуйтесь';

  @override
  String get bookClubJoined => 'Приєднався до клубу! 🎉';

  @override
  String get bookClubCreated => 'Клуб створено! 🎉';

  @override
  String get bookClubNoClubs => 'Клубів ще немає. Створіть перший!';

  @override
  String get bookClubNoJoined => 'Ви ще не приєдналися до жодного клубу';

  @override
  String get bookClubName => 'Назва клубу';

  @override
  String get bookClubDescription => 'опис';

  @override
  String get bookClubStoryId => 'Ідентифікатор історії (необов\'язково)';

  @override
  String bookClubMembers(int count) {
    return '$count членів';
  }

  @override
  String get liveReadingTitle => 'Живе читання';

  @override
  String get liveLabel => 'НАЖИВО';

  @override
  String get liveListeners => 'слухачі';

  @override
  String get liveYouAreReading => 'Ви читаєте';

  @override
  String get liveYouAreListening => 'Слухання';

  @override
  String get liveReading => 'Ви читаєте';

  @override
  String get liveListening => 'Слухання';

  @override
  String get liveWriteMsg => 'Написати повідомлення...';

  @override
  String get liveChatHint => 'Введіть повідомлення...';

  @override
  String get liveSessionEnded => 'Сеанс закінчився';

  @override
  String get betaReaderTitle => 'Виберіть Beta Readers';

  @override
  String get betaReaderInfo =>
      'Вибрані читачі можуть читати та коментувати розділ до його публікації. Ви можете вибрати до 5 осіб.';

  @override
  String betaReaderSend(int count) {
    return 'Надіслати ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Надіслано бета-читачам $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Підписників не знайдено';

  @override
  String get betaInviteTitle => '📝 Запрошення до читання бета-версії';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Вас запросили прочитати \"$storyTitle\" — $storyTitle до публікації!';
  }

  @override
  String get marathonTitle => 'Письменницький марафон';

  @override
  String get marathonStyle => 'Стиль NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Активні події';

  @override
  String get marathonLeaderboard => '🏆 Таблиця лідерів';

  @override
  String get marathonNoEvents => 'Зараз немає активних подій';

  @override
  String get marathonComingSoon => 'Великий марафон стартує в листопаді!';

  @override
  String get marathonJoin => 'Приєднуйтесь';

  @override
  String marathonTargetWords(int target) {
    return 'Мета: $target слів';
  }

  @override
  String get marathonJoined => 'Ви приєдналися до марафону! ✍️';

  @override
  String get marathonWords => 'слова';

  @override
  String marathonTarget(int count) {
    return 'Мета: $count слів';
  }

  @override
  String marathonWordCount(int count) {
    return '$count слів';
  }

  @override
  String get giftChapterTitle => '🎁 Серія в подарунок!';

  @override
  String get giftChapterPrice => 'За 5 монет';

  @override
  String get giftSearchUser => 'Пошук користувача...';

  @override
  String get giftSendBtn => 'Відправити 🎁';

  @override
  String get giftNotEnoughCoins => 'Недостатньо монет';

  @override
  String get giftAlreadyOwned => 'Цей користувач уже є власником цього розділу';

  @override
  String get giftNotifTitle => '🎁 Подарунок розділу!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender подарував вам розділ \"$sender\"!';
  }

  @override
  String get audioComments => 'Аудіо коментарі';

  @override
  String get audioCommentsRecord => 'запис';

  @override
  String get audioCommentsStop => 'Стоп';

  @override
  String get audioCommentsEmpty => 'Аудіокоментарів ще немає. Будь першим! 🎙️';

  @override
  String get audioCommentAdded => 'Додано звуковий коментар!';

  @override
  String get spoilerLabel => '⚠️ Спойлер — торкніться, щоб відкрити';

  @override
  String purchaseBuyAll(int price) {
    return 'Купити все ($price монет)';
  }

  @override
  String get purchaseBuyAllDesc => 'Розблокуйте всі розділи одночасно';

  @override
  String get purchaseBuyAllTitle => 'Купити всі розділи';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Розблокувати всі розділи для монет $price? (20% знижка!)';
  }

  @override
  String get purchaseBuyBtn => 'КУПИТИ';

  @override
  String get purchaseSuccess => 'Усі розділи розблоковано! 🎉';

  @override
  String get pdfExportTitle => 'Завантажити як PDF';

  @override
  String get pdfExportDesc => 'Прочитайте історію офлайн';

  @override
  String get pdfGenerating => 'Створення PDF...';

  @override
  String get pdfGenerateError => 'Не вдалося створити PDF';

  @override
  String get voiceMappingTitle => 'Голосове відображення';

  @override
  String get voiceMappingSave => 'зберегти';

  @override
  String get voiceMappingInfo =>
      'Виберіть інший голос для кожного персонажа. Під час читання TTS діалоги читатимуться за допомогою нанесеного голосу.';

  @override
  String get voiceMappingSaved => 'Голосові карти збережено! 🎙️';

  @override
  String get voiceMappingNarrator => 'Оповідач';

  @override
  String get fanficLabel => 'Фан-фікшн';

  @override
  String get fanficOriginalStory => 'Оригінальна історія';

  @override
  String get fanficBadge => 'ФАН ФІКШ';

  @override
  String get fanficCreateLabel => 'Це фанфік?';

  @override
  String get fanficSelectOriginal => 'Виберіть оригінальну історію';

  @override
  String get storyViews => 'Перегляди';

  @override
  String get storyLikes => 'Лайки';

  @override
  String get storyStatus => 'Статус';

  @override
  String get storyCompleted => 'Виконано';

  @override
  String get storyOngoing => 'Триває';

  @override
  String get storyCopyright => 'Авторське право';

  @override
  String get storyAllRightsReserved => 'Всі права захищено';

  @override
  String get storyTargetAudience => 'Цільова аудиторія';

  @override
  String get storyGeneral => 'Загальний';

  @override
  String storyChapter(int num) {
    return 'Розділ $num';
  }

  @override
  String get settingsLibrary => 'Бібліотека';

  @override
  String get editorPicksManagement => 'Керування вибором редактора';

  @override
  String get editorPicksAddList => 'Додати список';

  @override
  String get editorPicksCreateNew => 'Створити новий';

  @override
  String get editorPicksShowOnHome => 'Показати на головній сторінці';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Якщо цю функцію вимкнено, вибір не відображатиметься на головній сторінці.';

  @override
  String get editorPicksNoneYet => 'Ще немає вибору редактора';

  @override
  String get editorPicksGetStarted =>
      'Почніть із «Додати список» або «Створити новий»';

  @override
  String get editorPicksUntitled => 'Без назви';

  @override
  String get editorPicksUnknown => 'Невідомий';

  @override
  String editorPicksStoryCount(int count) {
    return '$count історії';
  }

  @override
  String get editorPicksDeactivate => 'Дезактивувати';

  @override
  String get editorPicksActivate => 'активувати';

  @override
  String get editorPicksChangePriority => 'Змінити пріоритет';

  @override
  String get editorPicksEdit => 'Редагувати';

  @override
  String get editorPicksDeleteLabel => 'Видалити';

  @override
  String get editorPicksPriorityHint => 'Пріоритет (вищий = верхній)';

  @override
  String get editorPicksCancel => 'СКАСУВАТИ';

  @override
  String get editorPicksSave => 'ЗБЕРЕГТИ';

  @override
  String get editorPicksDeleteTitle => 'Видалити вибір';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" буде видалено. Ви впевнені?';
  }

  @override
  String get editorPicksDeleteButton => 'ВИДАЛИТИ';

  @override
  String get editorPicksImportPublicLists => 'Імпорт відкритих списків';

  @override
  String get editorPicksNoPublicLists =>
      'Не знайдено загальнодоступних списків читання';

  @override
  String get editorPicksUnnamed => 'Без назви';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator оповідань';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" додано до вибору редактора!';
  }

  @override
  String get editorPicksDefaultCurator => 'Редактори Кодексу';

  @override
  String get editorPicksNewPickTitle => 'Новий вибір редактора';

  @override
  String get editorPicksTitleLabel => 'Назва';

  @override
  String get editorPicksTitleHint => 'Для дощових днів...';

  @override
  String get editorPicksCuratorLabel => 'Ім\'я редактора';

  @override
  String get editorPicksCoverUrlLabel =>
      'URL-адреса обкладинки (необов’язково)';

  @override
  String get editorPicksTagsLabel => 'Теги (розділені комами)';

  @override
  String get editorPicksTagsHint => 'романтичний, пригодницький';

  @override
  String get editorPicksCreateButton => 'СТВОРИТИ';

  @override
  String get editorPicksCreatedSuccess => 'Створено новий вибір!';

  @override
  String get editorPicksEditTitle => 'Редагувати вибір';

  @override
  String get editorPicksCoverUrlShort => 'URL-адреса обкладинки';

  @override
  String get editorPicksTagsShortLabel => 'Теги (кома)';

  @override
  String get editorPicksUpdateButton => 'ОНОВЛЕННЯ';

  @override
  String get editorPicksSectionTitle => 'Вибір редактора';

  @override
  String get storyDnaTitle => 'Ваша історія ДНК';

  @override
  String get storyDnaSubtitle => 'Ваші читацькі звички';

  @override
  String get writerStories => 'оповідання';

  @override
  String get writerReads => 'Читає';

  @override
  String get writerFollowers => 'Послідовники';

  @override
  String get searchInStories => 'Шукайте в історіях...';

  @override
  String get collaboratorsTab => 'Співробітники';

  @override
  String get quickActions => 'Швидкі дії';

  @override
  String get previewAction => 'Попередній перегляд';

  @override
  String get finishAction => 'Закінчити';

  @override
  String get continueAction => 'Продовжити';

  @override
  String get mapTab => 'Карта';

  @override
  String get relationsTab => 'Відносини';

  @override
  String get detailedAnalysis => 'Детальний аналіз';

  @override
  String get analyticsSubtitle =>
      'Дізнайтеся про ефективність вашої історії та аудиторію.';

  @override
  String get editMetadata => 'Редагувати метадані';

  @override
  String get markAsCompleted => 'Позначити як виконане';

  @override
  String get markAsOngoing => 'Позначити як Триває';

  @override
  String get dangerZone => 'Небезпечна зона';

  @override
  String get deleteStoryPermanently => 'Видалити історію назавжди';

  @override
  String get globalRanking => 'ГЛОБАЛЬНИЙ РЕЙТИНГ';

  @override
  String get newAudioChapterTitle => 'Новий аудіорозділ';

  @override
  String get untitledStory => 'Без назви';

  @override
  String get anAuthor => 'Автор';

  @override
  String get tapToContinue => 'Натисніть, щоб продовжити';

  @override
  String get deleteDraft => 'Видалити чернетку';

  @override
  String get deleteDraftConfirm =>
      'Ви впевнені, що бажаєте остаточно видалити цю чернетку?';

  @override
  String get deleteAction => 'Видалити';

  @override
  String get analysisTab => 'Аналіз';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Недостатньо розділів для аналізу.';

  @override
  String get engagementScore => 'Оцінка залучення';

  @override
  String get readingConsistency => 'Послідовність читання';

  @override
  String get chapterTransitionRate => 'Коефіцієнт переходу на розділ (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Керувати підпискою';

  @override
  String get mySubscribers => 'Мої підписники';

  @override
  String get mySubscribersDesc => 'Перегляньте своїх підписників';

  @override
  String get appearance => 'Зовнішній вигляд';

  @override
  String get mySubscriptionsTitle => 'Мої підписки';

  @override
  String get webVersionBeta => 'ВЕБ-ВЕРСІЯ (БЕТА)';

  @override
  String get webServer => 'Веб-сервер';

  @override
  String webServerRunning(String url) {
    return 'Запущено: $url';
  }

  @override
  String get webServerDesc => 'Напишіть свої історії в браузері комп’ютера';

  @override
  String get addressCopied => 'Адресу скопійовано в буфер обміну!';

  @override
  String get webVersionTitle => 'Веб-версія Codex';

  @override
  String get betaLabel => 'БЕТА';

  @override
  String get webVersionDesc =>
      'Веб-версія Codex наразі знаходиться в бета-версії та активно розробляється. Ця функція доступна виключно для авторів, які використовують додаток.';

  @override
  String get whyWebVersion => 'Чому веб-версія?';

  @override
  String get webFeature1 =>
      'Пишіть зручно на великому екрані — використовуйте широкий екран робочого столу та повну клавіатуру, щоб писати історії набагато ефективніше.';

  @override
  String get webFeature2 =>
      'Миттєва синхронізація — усе, що ви пишете на своєму телефоні чи в Інтернеті, миттєво з’являється на іншій платформі.';

  @override
  String get webFeature3 =>
      'Професійний досвід написання — виведіть свій досвід авторства на наступний рівень за допомогою ширшого редактора, розширеної панелі інструментів і інтерфейсу, адаптованого до робочого столу.';

  @override
  String get connectionInfo => 'Інформація про підключення';

  @override
  String get connectionDesc =>
      'Відкрийте вказану вище адресу в браузері свого комп’ютера. Ваш телефон і комп’ютер мають бути в одній мережі Wi-Fi.';

  @override
  String get betaWarning =>
      'Під час бета-тестування деякі функції можуть бути обмежені або можуть виникнути несподівані помилки. Він підтримує 13 різних мов, але можуть бути відсутні переклади. Ваш відгук дуже цінний для нас.';

  @override
  String get okButton => 'добре';

  @override
  String get themeTitle => 'Тема';

  @override
  String get themeLight => 'світло';

  @override
  String get themeDark => 'Темний';

  @override
  String get themeSystem => 'система';

  @override
  String get chooseTheme => 'Виберіть тему';

  @override
  String get followDeviceSetting => 'Дотримуйтеся налаштувань пристрою';

  @override
  String get brightTheme => 'Яскрава тема';

  @override
  String get darkThemeDesc => 'Темна тема';

  @override
  String get wrappedTotalReadTime => 'Загальний час читання';

  @override
  String get wrappedReadHoursDesc => 'години пірнули в історії';

  @override
  String get wrappedWordMarathon => 'Словесний марафон';

  @override
  String get wrappedAuthorSoul => 'Душа автора';

  @override
  String get wrappedWordsWrittenDesc => 'написані слова';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Топ $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Серед читачів Кодексу';

  @override
  String wrappedStreakDays(int days) {
    return '$days днів';
  }

  @override
  String get wrappedStreakDesc => 'написав підряд — дивовижно!';

  @override
  String get wrappedKeepExploring => 'Продовжуйте досліджувати!';

  @override
  String get challengeYearlyBooksDesc =>
      'Скільки оповідань ти прочитаєш цього року?';

  @override
  String get challengeMonthlyGenres => 'Дослідник жанру';

  @override
  String get challengeMonthlyGenresDesc =>
      'Цього місяця читайте історії в різних жанрах';

  @override
  String get challengeNewAuthorsDesc =>
      'Відкрийте для себе нових авторів цього року';

  @override
  String get challengeReadingHours => 'Марафон читання';

  @override
  String get challengeReadingHoursDesc =>
      'Скільки годин ти будеш читати цього року?';

  @override
  String get challengeChaptersRead => 'Глава Хантер';

  @override
  String get challengeChaptersReadDesc =>
      'Скільки розділів ви закінчите цього року?';

  @override
  String get challengeTypeTitle1 => 'Щорічна мета читання';

  @override
  String get challengeTypeTitle2 => 'Дослідник жанру';

  @override
  String get challengeTypeTitle3 => 'Відкриття нового автора';

  @override
  String get challengeTypeTitle4 => 'Марафон читання';

  @override
  String get challengeTypeTitle5 => 'Глава Хантер';

  @override
  String get challengeTypeDesc1 => 'читати історії';

  @override
  String get challengeTypeDesc2 => 'відкривати різні жанри';

  @override
  String get challengeTypeDesc3 => 'відкривати нових авторів';

  @override
  String get challengeTypeDesc4 => 'години читання';

  @override
  String get challengeTypeDesc5 => 'закінчити глави';

  @override
  String get bookClubNotStarted => 'Ще не розпочато';

  @override
  String get bookClubDefaultName => 'Книжковий клуб';

  @override
  String get bookClubWeek1 => 'тиждень 1';

  @override
  String get challengeDefault => 'виклик';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Введення...';

  @override
  String get startChatConversation =>
      'Надішліть перше повідомлення, щоб почати розмову.';

  @override
  String get chatBubblePost => 'Опублікувати';

  @override
  String get chatBubblePostNotFound => 'Повідомлення не знайдено';

  @override
  String get chatBubbleAnonymous => 'Анонім';

  @override
  String get chatBubbleStory => 'Історія';

  @override
  String get chatBubbleRead => 'Прочитайте';

  @override
  String get errorLoadingContent => 'Помилка завантаження вмісту.';

  @override
  String get newLikeTitle => 'Новий лайк!';

  @override
  String chapterWithNumber(int number) {
    return 'Розділ $number';
  }

  @override
  String get nextChapter => 'НАСТУПНА РОЗДІЛА';

  @override
  String get prevChapter => 'ПОПЕРЕДНЯ РОЗДІЛА';

  @override
  String get shareSelectedText => 'Поділитися виділеним текстом';

  @override
  String get selectTextFirst => 'Спочатку виділіть текст';

  @override
  String get shareAsDiscussionDescription =>
      'Поділіться публікацією в обговореннях';

  @override
  String get shareStoryToFriendDescription =>
      'Надішліть історію як повідомлення';

  @override
  String get selectTextToShare => 'Виберіть текст для спільного використання';

  @override
  String get autoArrange => 'Автоматичне впорядкування';

  @override
  String get factionPowerInfluence => 'Цінності влади та впливу';

  @override
  String get factionPower => 'потужність';

  @override
  String get factionInfluence => 'Вплив';

  @override
  String get factionLeader => 'Лідер фракції';

  @override
  String get factionLeaderRole => 'Лідер';

  @override
  String get factionNoLeaderSelected => 'Лідера не вибрано';

  @override
  String get factionNoLeader => 'Без Лідера';

  @override
  String get factionNoMembers => 'У цій фракції ще немає членів.';

  @override
  String factionPowerPercent(String value) {
    return 'Сила фракції: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Вплив: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Лідер: $name';
  }

  @override
  String get factionPowerLabel => 'потужність';

  @override
  String get factionInfluenceLabel => 'Вплив';

  @override
  String get timelineDateLabel => 'Дата / час';

  @override
  String get mapLoadError => 'Не вдалося завантажити карту (CORS / мережа)';

  @override
  String get mapCartographyPanel => 'ПАНЕЛЬ КАРТОГРАФІЯ';

  @override
  String get mapAllLocations => 'Усі локації';

  @override
  String get mapNoLocationsFound => 'Місця не знайдено.';

  @override
  String get mapPinLocationType => 'Тип розташування';

  @override
  String get mapPinDefault => 'Стандартна точка';

  @override
  String get mapPinCastle => 'Замок / Фортеця';

  @override
  String get mapPinCity => 'Місто / Селище';

  @override
  String get mapPinForest => 'Ліс / Обл';

  @override
  String get mapPinDungeon => 'Підземелля / Льох';

  @override
  String get mapPinTemple => 'Храм / Священна територія';

  @override
  String get relationTreeView => 'Сімейне дерево';

  @override
  String get relationNetworkView => 'Мережа відносин';

  @override
  String generationLevel(int level) {
    return 'Покоління $level';
  }

  @override
  String get spouse => 'подружжя';

  @override
  String get siblings => 'Брати і сестри';

  @override
  String get descendants => 'Нащадки';

  @override
  String get ancestors => 'Предки';

  @override
  String get familyTreeTab => 'Сімейне дерево';

  @override
  String get moreFamilyTrees => 'більше';

  @override
  String get createFamilyTree => 'Створення сімейного дерева';

  @override
  String get familyTreeName => 'Прізвище';

  @override
  String get familyTreeNameHint => 'напр. Сім\'я Кроулі';

  @override
  String get addFamilyMember => 'Додати учасника';

  @override
  String get editFamilyMember => 'Редагувати учасника';

  @override
  String get memberName => 'Ім\'я';

  @override
  String get memberNameHint => 'Введіть ім\'я особи';

  @override
  String get relatedTo => 'Пов\'язані з';

  @override
  String get relationLabelTitle => 'стосунки';

  @override
  String get relationLabelHint => 'напр. Син, дочка, дружина, онук...';

  @override
  String get familyFounder => 'Засновник сім\'ї';

  @override
  String get noFamilyTreesYet => 'Генеалогічне дерево ще не створено.';

  @override
  String get noMembersYet =>
      'У цьому дереві ще немає учасників.\nПочніть із додавання засновника.';

  @override
  String get deleteFamilyTree => 'Видалити сімейне дерево';

  @override
  String get deleteMember => 'Видалити учасника';

  @override
  String get familyTreeDeleteConfirm =>
      'Ви впевнені, що хочете видалити це сімейне дерево та всіх його членів?';

  @override
  String get memberDeleteConfirm =>
      'Ви впевнені, що хочете видалити цього учасника?';

  @override
  String get familyTreeCreated => 'Генеалогічне дерево створено.';

  @override
  String get selectNone => 'Немає (кореневий предок)';

  @override
  String get founderLabel => 'Засновник';

  @override
  String get swipeUpDiscover => 'Проведіть пальцем угору, щоб відкрити';

  @override
  String get postSaved => 'Публікацію збережено!';

  @override
  String get postUnsaved => 'Публікацію видалено зі збережених.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Щоденні переміщення ліворуч: $count';
  }

  @override
  String get matchEveryone => 'Всі';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Спільний інтерес: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Спільний смак фантастики ✍️';

  @override
  String get authorCompatibility => 'Сумісність авторів ✨';

  @override
  String get itsAMatch => 'ЦЕ МАТЧ! 🎉';

  @override
  String get icebreakerPrompt =>
      'Криголам: Запитайте їх:\n\"Що вас найбільше надихає під час написання?\" ✍️';

  @override
  String get addBook => 'Додати книгу';

  @override
  String get matchProfilePreviewReason => 'Попередній перегляд профілю ✨';

  @override
  String get profileDefaultName => 'Ім\'я';

  @override
  String get genrePsychology => 'Психологія';

  @override
  String get genrePersonalGrowth => 'Особистісний ріст';

  @override
  String get focusModeTitle => 'Режим фокусування (Pomodoro)';

  @override
  String get focusModeTooltip => 'Режим фокусування (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Встановіть час читання та зосереджуйтеся. Коли час закінчиться, ви отримаєте 25 XP!';

  @override
  String get focusModeComplete =>
      'Ви успішно пройшли режим фокусування! Ви заробили 25 XP.';

  @override
  String get focusModeCongrats => 'Щиро вітаю!';

  @override
  String get focusModeClose => 'Закрити';

  @override
  String get focusModePause => 'Пауза';

  @override
  String get focusModeResume => 'Резюме';

  @override
  String get focusModeStop => 'Стоп';

  @override
  String get focusModeTestLabel => '10 секунд (тестовий режим)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Мін';
  }

  @override
  String get messagesTab => 'Повідомлення';

  @override
  String get newDiscussion => 'НОВА ДИСКУСІЯ';

  @override
  String get filters => 'ФІЛЬТРИ';

  @override
  String get allPosts => 'Усі дописи';

  @override
  String get popularTopics => 'Популярні теми';

  @override
  String get myPosts => 'Мої дописи';

  @override
  String get communityFeed => 'Канал спільноти';

  @override
  String get searchDiscussionsHint => 'Пошук обговорень...';

  @override
  String get popupAnnouncements => 'Спливаючі повідомлення';

  @override
  String get popupAnnouncementsDesc =>
      'Керуйте спеціальними спливаючими вікнами оголошень, які відображаються користувачам під час запуску програми та веб-сайту.';

  @override
  String get newPopupAnnouncement => 'Нове спливаюче оголошення';

  @override
  String get editPopupAnnouncement => 'Редагувати оголошення';

  @override
  String get popupTitle => 'Заголовок оголошення';

  @override
  String get popupMessage => 'Повідомлення оголошення';

  @override
  String get popupImageUrl => 'URL-адреса зображення банера (необов’язково)';

  @override
  String get popupButtonText => 'Текст кнопки';

  @override
  String get popupActionUrl => 'Посилання на дію (URL - необов\'язково)';

  @override
  String get popupActiveDays => 'Тривалість відображення';

  @override
  String get popupPlatform => 'Цільова платформа';

  @override
  String get popupAllPlatforms => 'Усі платформи';

  @override
  String get popupOnlyMobile => 'Тільки мобільний';

  @override
  String get popupOnlyWeb => 'Тільки Інтернет';

  @override
  String get popupPublishNow => 'Опублікувати зараз';

  @override
  String get popupAutoTranslateAll => 'Перекласти на всі мови';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Успішний автоматичний переклад на 13 мов! Перевірте вкладки для перегляду.';

  @override
  String get popupPreview => 'Попередній перегляд';

  @override
  String get popupPreviewMode =>
      'Режим попереднього перегляду (тест адміністратора)';

  @override
  String get popupStatistics => 'Статистика';

  @override
  String get popupViews => 'Перегляди';

  @override
  String get popupClicks => 'кліки';

  @override
  String get popupCtr => 'Показник переходів (CTR)';

  @override
  String get popupRemainingDays => 'Тривалість, що залишилася';

  @override
  String get popupUnlimited => 'Необмежений / Невизначений';

  @override
  String get popupResetStats => 'Скинути статистику';

  @override
  String get popupDeleteConfirm =>
      'Ви впевнені, що хочете видалити це оголошення?';

  @override
  String get popupResetStatsConfirm =>
      'Ви впевнені, що бажаєте скинути статистичні лічильники?';

  @override
  String get popupNoAnnouncements => 'Спливаючі повідомлення ще не додано.';

  @override
  String get popupInspectNow => 'Огляньте зараз';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Щоб підписатися на автора та отримати доступ до преміум-контенту, скористайтеся мобільним додатком Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Заявка на підписку не затверджена або не активна.';

  @override
  String get directMessages => 'Прямі повідомлення';

  @override
  String get selectChatToStart =>
      'Виберіть розмову зі списку, щоб розпочати спілкування.';

  @override
  String get searchChats => 'Пошук чатів або користувачів...';

  @override
  String get typeYourMessage => 'Введіть повідомлення...';

  @override
  String get onlineNow => 'Онлайн';

  @override
  String get adminPortal => 'Портал адміністратора Codex';

  @override
  String get adminPortalSubtitle =>
      'Повний центр керування системою, вмістом і користувачами';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Видалити історію';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Він надсилає сповіщення про квіти емодзі відповідно до мови пристрою користувачів.';

  @override
  String get profilBasariylaTamamlandi => 'Профіль успішно завершено!';

  @override
  String get yetkisizErisim => '⛔ НЕСАНКЦІОНОВАНИЙ ДОСТУП';

  @override
  String get yeniHikayeBaslat => 'Розпочати нову історію';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Велике зображення, яке з’явиться у верхній частині вашого профілю. Рекомендовано: 1500x500 пікселів';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Сповіщення надіслано для підрахунку користувачів!';

  @override
  String get buHikayeYetiskinIcerik => 'Ця історія містить вміст для дорослих.';

  @override
  String get gider => 'ВИТРАТ';

  @override
  String get dugumKaydedildi => 'Вузол збережено.';

  @override
  String get str1Bolum => '1 епізод';

  @override
  String get yeniBolumYaz => 'Напишіть новий розділ';

  @override
  String get hikayeYayinlansinMi => 'Опублікувати історію?';

  @override
  String get kanalBulunamadi => 'Канал не знайдено.';

  @override
  String get str7Gun1Hafta => '7 днів (1 тиждень)';

  @override
  String get hataNexterror => 'Помилка: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Заробіток, покупки та обов\'язки';

  @override
  String get istatistiklerSifirlandi => 'Статистику скинуто.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Коментарів ще немає.\\nПрокоментуйте першим!';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'Розумне прокручування без використання рук';

  @override
  String get bolumBasligiYazin => 'Напишіть назву розділу...';

  @override
  String get hikayeyiSil1 => 'ВИДАЛИТИ ІСТОРІЮ';

  @override
  String get bosBolumEkle => 'Додати порожній розділ';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Ви не можете надсилати подарунки своїй історії!';

  @override
  String get ortalamaOkumaSuresi => 'СЕРЕДНІЙ ЧАС ЧИТАННЯ';

  @override
  String get kapakFotografiGuncellendi => 'Фото обкладинки оновлено!';

  @override
  String get buHikayeIcinHediye =>
      'Функція надсилання подарунків не активна для цієї історії.';

  @override
  String get henuzTartismaBulunmuyor => 'Обговорень ще немає.';

  @override
  String get girisYapmalisiniz => 'Ви повинні увійти.';

  @override
  String get sihirbazMaceraniziHazirladi => 'Майстер підготував вашу пригоду!';

  @override
  String get magazaUrunIdSku => 'Ідентифікатор продукту магазину (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'НАДІСЛАТИ ПОВІДОМЛЕННЯ ВСІМ КОРИСТУВАЧАМ';

  @override
  String get bolumleriYonet => 'Керування розділами';

  @override
  String get girisYapmanizGerekiyor => 'Вам потрібно авторизуватися';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Коли ви додаєте вузли, дорожня карта буде створюватися автоматично.';

  @override
  String get islemYapiliyor => 'Транзакція виконується...';

  @override
  String get ulkeDagilimi => '🌍 ПОШИРЕННЯ ЗА КРАЇНАМИ';

  @override
  String get tarihformatdatedata => 'ДАТА: _formatDate(дані[';

  @override
  String get metinKopyalandi => 'Текст скопійовано';

  @override
  String get secenekI1Orn => 'Варіант i + 1 (Наприклад: переміщення вліво)';

  @override
  String get profilFotografi => 'Фото профілю';

  @override
  String get sonGuncellenen => 'Останнє оновлення';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Аудіофайл успішно завантажено.';

  @override
  String get buyut => 'збільшити';

  @override
  String get hikayeBasariylaSilindi => 'Історія була успішно видалена.';

  @override
  String get henuzKullaniciDilVerisi => 'Ще немає даних про мову користувача.';

  @override
  String get codexYoneticiKonsolu => 'Консоль адміністратора Codex';

  @override
  String get str30Gun1Ay => '30 днів (1 місяць)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Виберіть зображення каналу';

  @override
  String get coinMiktari => 'СУМА МОНЕТИ';

  @override
  String get siralamayiGuncelle => 'Оновити рейтинг';

  @override
  String get str2026CodexTumHaklari => '© 2026 Кодекс. Всі права захищені.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Ваш голос успішно зареєстровано! Доля повісті з\'ясовується.';

  @override
  String get gelir => 'ДОХОДИ';

  @override
  String get birMesajYazinGondermek =>
      'Введіть повідомлення... (Enter для надсилання, Shift+Enter для нового рядка)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Керуйте безпекою свого облікового запису та налаштуваннями користувача.';

  @override
  String get profilFotografiGuncellendi => 'Фото профілю оновлено!';

  @override
  String get profiliGor => 'Перегляньте профіль';

  @override
  String get gelismisOzellikler => 'РОЗШИРЕНІ ФУНКЦІЇ';

  @override
  String get sekmeBulunamadi => 'Вкладка не знайдена';

  @override
  String get appleGirisHatasiE => 'Помилка входу в Apple: e';

  @override
  String get profiliGoruntule => 'Переглянути профіль';

  @override
  String get detayIcinTikla => 'Натисніть, щоб дізнатися більше';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Увімкніть/вимкніть функції ШІ для всіх користувачів.';

  @override
  String get str1BuradanBasla => '1. ПОЧНІТЬ ТУТ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Ви впевнені, що бажаєте вийти зі свого облікового запису?';

  @override
  String get ornekAlintiEkle => '🎲 Додайте зразок пропозиції';

  @override
  String get str3Gun => '3 дні';

  @override
  String get hikayeDallanmaHaritasi => 'Карта розгалуження історії';

  @override
  String get enCokOkunan10 => '10 найпопулярніших історій';

  @override
  String get yazarVeyaKullaniciAra => 'Пошук автора чи користувача...';

  @override
  String get buyuMaceraOkulVe => 'Магія, пригоди, школа та захоплюючий всесвіт';

  @override
  String get ornCodex32Buyuk => 'Наприклад: Основне оновлення Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Створення та монтування нового розділу';

  @override
  String get otomatikTaslakOlusturur => 'Автоматично створює чернетки';

  @override
  String get yorumunuzuYazin => 'Напишіть свій коментар...';

  @override
  String get lutfenBirHikayeSecin => 'Виберіть історію.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Опублікуйте як платну історію';

  @override
  String get degistir => 'Зміна';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Сповіщення надіслано для підрахунку користувачів мовами [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Не знайдено файлів для відтворення';

  @override
  String get yoneticiPaneliniAc => 'Відкрийте панель адміністратора';

  @override
  String get siralama => 'Аранжування';

  @override
  String get henuzMesajinizYok => 'У вас ще немає повідомлень';

  @override
  String get str10801620Onerilir => 'Рекомендовано 1080×1620';

  @override
  String get okumaHizi => 'Швидкість читання';

  @override
  String get lutfenEnAzBir =>
      'Будь ласка, заповніть назву та текст оголошення принаймні однією мовою.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Реферальне посилання (URL - загальний для всіх мов)';

  @override
  String get str14Gun2Hafta => '14 днів (2 тижні)';

  @override
  String get str10Bolum => '10 серій';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Даних про стать ще немає.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Правила платформи, умови використання та політика конфіденційності.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Круглий аватар, який з’являтиметься у ваших історіях і коментарях.';

  @override
  String get sehirDagilimi => '🏙️ МІСЬКИЙ РОЗПОД';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Надсилає сповіщення всім користувачам.';

  @override
  String get tumHayaletVerileriSiler =>
      'Видаляє всі дані-привиди та синхронізує лічильники з реальними даними.';

  @override
  String get altin => 'золото';

  @override
  String get enCokBegenilen => 'Найбільше подобається';

  @override
  String get magazaUrunId => 'ID ПРОДУКЦІЇ МАГАЗИНУ';

  @override
  String get enFazla2Secenek => 'Максимум 2 варіанти';

  @override
  String get kisaBirAltNot => 'Ви можете додати коротку виноску або контекст.';

  @override
  String get kapakResmiSec => 'Виберіть зображення обкладинки';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Текст оголошення, який буде показано користувачам...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Ви впевнені, що хочете видалити цей розділ? Цю дію не можна скасувати.';

  @override
  String get nasilYapilir => 'Як?';

  @override
  String get dileOzelBildirim => 'ПРИМІТКА ДЛЯ СПЕЦІАЛЬНОЇ МОВИ';

  @override
  String get fotografYuklenemediE => 'Не вдалося завантажити фото: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Створено та пов’язано новий розділ: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'На канал ще не надіслано жодного повідомлення.';

  @override
  String get ozelBirArkaPlan =>
      'Завантажте власну фонову фотографію або налаштуйте градієнти кольорів.';

  @override
  String get yeniDuyuru => 'НОВЕ ОГОЛОШЕННЯ';

  @override
  String get str90Gun3Ay => '90 днів (3 місяці)';

  @override
  String get duyuruSilindi => 'Оголошення видалено.';

  @override
  String get hataSnapshoterror => 'Помилка: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Не вдалося надіслати коментар.';

  @override
  String get duyuruyuSil => 'Видалити оголошення';

  @override
  String get buHikayeyeIlkYorumu => 'Прокоментуйте цю історію першим!';

  @override
  String get ilkBolumuYaz => 'Напишіть перший розділ';

  @override
  String get gelismisDuzenleyici => 'Розширений редактор';

  @override
  String get bildirimIcerigi => 'Вміст сповіщення';

  @override
  String get bolumBasligi => 'Назва розділу...';

  @override
  String get buHikayeninTelifHaklari =>
      'Авторські права на цю історію належать мені.';

  @override
  String get coinMiktari1 => 'Кількість монет';

  @override
  String get sesEslemeleriKaydedildi => 'Голосові збіги записані!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Примітка автора / опис (необов\'язково)';

  @override
  String get kirpBaslangic => 'Початок обрізки';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Заробляйте на своїх роботах, підвищуйте статус автора та беріть участь у заходах.';

  @override
  String get enCokOkunan => 'Найбільш читані';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Багатомовне спливаюче оголошення успішно опубліковано!';

  @override
  String get sesliOkumaTts => 'Читання вголос (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Попередній перегляд (тест)';

  @override
  String get ceviriHatasiE => 'Помилка перекладу: e';

  @override
  String get hataE => 'Помилка: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Помилка вибору аудіофайлу: e';

  @override
  String get konumAlinamadiE => 'Не вдалося отримати місцезнаходження: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Ремонт зберігає дані послідовності.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Успішно доставлено всім користувачам.';

  @override
  String get anaSayfayaDon => 'Повернення на головну сторінку';

  @override
  String get yeniSohbetBaslat => 'Розпочати новий чат';

  @override
  String get satis => 'ПРОДАЖ';

  @override
  String get vazgec => 'Скасувати';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Напишіть яскраве речення чи цитату, яка приверне увагу читачів.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Оновіть, щоб отримати можливість переглядати ексклюзивні епізоди без реклами та багато іншого.';

  @override
  String get koleksiyonAdi => 'Назва колекції...';

  @override
  String get yeniYorum => 'Новий коментар';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Ваша історія стане видимою для читачів. Ви хочете продовжити?';

  @override
  String get kucult => 'зменшити';

  @override
  String get sistemOnarildiResult => '✅ Система відремонтована: результат[';

  @override
  String get topluSistemMesaji => 'Масове системне повідомлення';

  @override
  String get str365Gun1Yil => '365 днів (1 рік)';

  @override
  String get burasiHenuzBaglanmadi => 'Це місце ще не підключено!';

  @override
  String get dileOzelTopluBildirim => 'Масове сповіщення певною мовою';

  @override
  String get mesajIcerigi => 'Вміст повідомлення';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Епізоди, які ви можете слухати від майстерних акторів голосу';

  @override
  String get ayarlarYakindaEklenecek =>
      'Налаштування будуть додані найближчим часом';

  @override
  String get simdiYukselt => 'ОНОВИТИ ЗАРАЗ';

  @override
  String get yorumBegenisi => 'Подобається для коментарів';

  @override
  String get oynatmaHatasiE => 'Помилка відтворення: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL-адреса зображення/банера (необов’язково – поширене)';

  @override
  String get hemenBaslayalim => 'Давайте почнемо зараз!';

  @override
  String get gecersizGorselUrl => '⚠️ Недійсна URL-адреса зображення';

  @override
  String get ileri => 'вперед';

  @override
  String get gumus => 'Срібло';

  @override
  String get yazarlar => 'Автори';

  @override
  String get siteyeDon => 'Повернутися на сайт';

  @override
  String get destekYaniti => 'Відповідь підтримки';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Поділіться цитатами в стрічці відкриття';

  @override
  String get str1HikayeBaglantisiIstege =>
      '1. Посилання на історію (необов’язково)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 серія денних серій • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Щомісяця автоматично поновлюється';

  @override
  String get ornIncele => 'Наприклад: огляд';

  @override
  String get yetiskinIcerik18 => 'Вміст для дорослих (18+)';

  @override
  String get yorumunuzGonderildi => 'Ваш коментар надіслано!';

  @override
  String get baskaBirHikayedenIlham => 'Натхненний іншою історією';

  @override
  String get baslikVeIcerikBos => 'Назва та зміст не можуть бути порожніми!';

  @override
  String get lutfenOnceBirDilde =>
      'Спочатку напишіть заголовок і повідомлення однією мовою, а потім виконайте автоматичний переклад.';

  @override
  String get herkeseGonder => 'НАДІСЛАТИ ВСІМ';

  @override
  String get kapakFotografi => 'Фото обкладинки';

  @override
  String get cikar => 'ІНТЕРЕС';

  @override
  String get henuzYasVerisiBulunmuyor => 'Даних про вік поки немає.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Назва (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Будь ласка, введіть цитату або тизерний текст.';

  @override
  String get mesajiniz => 'Ваше повідомлення...';

  @override
  String get hataOlustuE => 'Сталася помилка: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Повідомлення надсилаються...';

  @override
  String get yalnizcaCodex => 'Тільки Кодекс';

  @override
  String get toplulugunEnCokOkudugu =>
      'Історії, які спільнота читає та про які найбільше говорить';

  @override
  String get ortakliktanCikar => 'Вийти з партнерства';

  @override
  String get bolumKaydedildi => 'Епізод записаний';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Доступ до системного адміністрування, модерації, фінансів і інструментів демонстрації.';

  @override
  String get alintilandi => 'Процитований';

  @override
  String get dahaFazlaGor => 'Переглянути більше';

  @override
  String get sihirbazlaBaslaGiris2 => 'Почати з майстром (вступ + 2 кінцівки)';

  @override
  String get str1Gun => '1 день';

  @override
  String get gorselGonder => 'Надіслати зображення';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'НЕМАЄ ЗАЯВОК НА ПІДПИСКУ, ЩО ОЧІКУЮТЬ НА РОЗГЛЯД.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Аудіоісторії та розповіді';

  @override
  String get bolumSilindi => 'Розділ видалено';

  @override
  String get ornHarikaHaber => 'Наприклад: чудові новини! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Деталізуйте свою історію та поділіться нею зі світом';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Відкривайте, пишіть і діліться своїми історіями.';

  @override
  String get hikayeyiGoruntule => 'Переглянути історію';

  @override
  String get bildirimBasligi => 'Заголовок сповіщення';

  @override
  String get ornYeniBolumYayinlandi =>
      'Наприклад: Вийшла нова серія, прочитайте її зараз! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Нові яскраві письменники спільноти';

  @override
  String get silinecek => 'Буде видалено';

  @override
  String get buPaneleErismekIcin =>
      'Ви повинні увійти, щоб отримати доступ до цієї панелі.';

  @override
  String get str2AlintiTeaserMetni => '2. Текст цитати та тизера';

  @override
  String get henuzAktifOkurVerisi => 'Даних про активних читачів ще немає.';

  @override
  String get tirnakIcineAl => '❝ Взяти його в лапки';

  @override
  String get ornBolum4 => 'Приклад: Розділ 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Багатомовне оголошення оновлено!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ кількість користувачів оновлено, відремонтовано відсутній профіль!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Приховані перлини з високими балами чекають свого відкриття';

  @override
  String get fiyat => 'ЦІНА (\\)';

  @override
  String get kirpBitisSil => 'Обрізати кінець (видалити)';

  @override
  String get kapsamliSistemOnarimi => 'Комплексний ремонт системи';

  @override
  String get romanVeyaOykuKurgusu => 'Створіть роман чи оповідання';

  @override
  String get str4GorselDegradeTasarimi => '4. Візуальний та градієнтний дизайн';

  @override
  String get henuzBolumEklenmemis => 'Ще не додано жодного розділу.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Будь ласка, напишіть цитату або анотацію.';

  @override
  String get teaserPaylas => 'Поділитися тизером';

  @override
  String get monetizationAndResponsibilities =>
      'Заробіток, покупки та обов\'язки';

  @override
  String get voiceMappingsSaved => 'Голосові збіги записані!';

  @override
  String get storyLinkOptional => '1. Посилання на історію (необов’язково)';

  @override
  String get quoteTeaserTextTitle => '2. Текст цитати та тизера';

  @override
  String get writeCatchySentenceOrQuote =>
      'Напишіть яскраве речення чи цитату, яка приверне увагу читачів.';

  @override
  String get authorNoteOptional => '3. Примітка автора / опис (необов\'язково)';

  @override
  String get addShortNoteOrContext =>
      'Ви можете додати коротку виноску або контекст.';

  @override
  String get imageAndGradientDesign => '4. Візуальний та градієнтний дизайн';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Завантажте власну фонову фотографію або налаштуйте градієнти кольорів.';

  @override
  String get copyrightBelongsToMe =>
      'Авторські права на цю історію належать мені.';

  @override
  String get matureContent18 => 'Вміст для дорослих (18+)';

  @override
  String get storyContainsMatureContent =>
      'Ця історія містить вміст для дорослих.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Ексклюзивні серії, які ви можете прочитати лише на Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Історії, які спільнота читає та про які найбільше говорить';

  @override
  String get top10ReadStories => '10 найпопулярніших історій';

  @override
  String get audioStoriesAndNarrations => '🎙️ Аудіоісторії та розповіді';

  @override
  String get episodesNarratedByMasters =>
      'Епізоди, які ви можете слухати від майстерних акторів голосу';

  @override
  String get magicAdventureSchoolUniverses =>
      'Магія, пригоди, школа та захоплюючий всесвіт';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Нові яскраві письменники спільноти';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Приховані перлини з високими балами чекають свого відкриття';

  @override
  String get manageAccountSecurityPreferences =>
      'Керуйте безпекою свого облікового запису та налаштуваннями користувача.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Заробляйте на своїх роботах, підвищуйте статус автора та беріть участь у заходах.';

  @override
  String get platformRulesTermsPrivacy =>
      'Правила платформи, умови використання та політика конфіденційності.';

  @override
  String get accessAdminToolsAndFinance =>
      'Доступ до системного адміністрування, модерації, фінансів і інструментів демонстрації.';

  @override
  String get startNewStory => 'Розпочати нову історію';

  @override
  String get createNovelOrStoryPlot => 'Створіть роман чи оповідання';

  @override
  String get shareQuoteInExploreFeed =>
      'Поділіться цитатами в стрічці відкриття';

  @override
  String get supportReply => 'Відповідь підтримки';

  @override
  String get invalidImageUrlWarning => '⚠️ Недійсна URL-адреса зображення';

  @override
  String get incomeHeader => 'ДОХОДИ';

  @override
  String get expenseHeader => 'ЙДЕ';

  @override
  String get salesHeader => 'ПРОДАЖ';

  @override
  String get bulkSystemMessage => 'Масове системне повідомлення';

  @override
  String get sendsNotificationToAllUsers =>
      'Надсилає сповіщення всім користувачам.';

  @override
  String get languageSpecificBulkNotification =>
      'Масове сповіщення певною мовою';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Він надсилає сповіщення про квіти емодзі відповідно до мови пристрою користувачів.';

  @override
  String get updateRankings => 'Оновити рейтинг';

  @override
  String get repairsRecordOrderData => 'Ремонт зберігає дані послідовності.';

  @override
  String get comprehensiveSystemRepair => 'Комплексний ремонт системи';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Видаляє всі дані-привиди та синхронізує лічильники з реальними даними.';

  @override
  String get coverPhotoLabel => 'Фото обкладинки';

  @override
  String get coverPhotoDesc =>
      'Велике зображення, яке з’явиться у верхній частині вашого профілю. Рекомендовано: 1500x500 пікселів';

  @override
  String get profilePhotoLabel => 'Фото профілю';

  @override
  String get profilePhotoDesc =>
      'Круглий аватар, який з’являтиметься у ваших історіях і коментарях.';

  @override
  String get silverTier => 'срібло';

  @override
  String get goldTier => 'золото';

  @override
  String get payAction => 'ЗАПЛАТИТИ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Цю дію не можна скасувати. Вашу історію, її розділи та персонажів буде повністю видалено.';

  @override
  String get sendAction => 'НАДІСЛАТИ';

  @override
  String get quotedLabel => 'Процитований';

  @override
  String get likesLabel => 'подобається';

  @override
  String get commentLikesLabel => 'Подобається для коментарів';

  @override
  String get newReplyLabel => 'Нова відповідь';

  @override
  String get chaptersHeader => 'РОЗДІЛИ';

  @override
  String get appearanceHeader => 'ПЕРЕГЛЯД';

  @override
  String get libraryNav => 'бібліотека';

  @override
  String get evetOkumaEkraninda => 'так! На екрані читання';

  @override
  String get epikDunyalar => 'Епічні світи';

  @override
  String get kaldiginYerdenDevamEt => 'Продовжте там, де ви зупинилися';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Час був ілюзією; Ми були двома душами, загубленими в цій ілюзії.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Щоб змінити параметри ціноутворення, ви повинні спочатку опублікувати оплачену оригінальну роботу з авторського порталу.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Можливо, вам знадобиться отримати його з MainScreen або просто з MainScreen';

  @override
  String get sifremiUnuttum => 'Забув пароль?';

  @override
  String get kalbimeDanisirim => 'Я раджу своє серце';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World — це спеціальний розділ, який дозволяє деталізувати всесвіт історії. Він має три вкладки:\\n\\n• Персонажі: профілі, характеристики та стосунки персонажів в історії.\\n• Світ і словник: терміни, місця та поняття, характерні для історії.\\n• Хронологічна шкала: хронологічний порядок подій в історії.\\n\\nНа сторінці подій історії.';

  @override
  String get tartismaCodex => 'Обговорення - Кодекс';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Розділ';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Помилка значка авторства: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'ПОКАЗНИКИ ЕФЕКТИВНОСТІ';

  @override
  String get hikayeDiliniSecin => 'Виберіть мову розповіді';

  @override
  String get maceraVeKesif => 'Пригоди та дослідження';

  @override
  String get baglanmadi => 'Не підключено!';

  @override
  String get islemIptalEdildi => 'Трансакцію скасовано.';

  @override
  String get googlePlayStoreGuvenli => 'Безпечна оплата Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Зареєстрований користувач';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Час закінчення повинен бути раніше початку!';

  @override
  String get kuslar => 'птахів';

  @override
  String get ispanya => 'Іспанія';

  @override
  String get ctrOrani => 'Рейтинг CTR';

  @override
  String get premium => 'Преміум\\';

  @override
  String get hizliGecildi => 'ЦЕ БУЛО ШВИДКО';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Розблокуйте за допомогою монет $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Додано: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Помилка фонового обробника повідомлень: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Знижка на оптову покупку (уся книга)';

  @override
  String get aytugCan => 'Айтуг Кан';

  @override
  String get empatiVeSefkat => 'Емпатія і співчуття';

  @override
  String get yetersizBakiyeVeyaBir => 'Недостатньо коштів або сталася помилка.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Зробіть цей розділ тільки для своїх передплатників.';

  @override
  String get codexCoinPackage => 'Пакет монет Codex';

  @override
  String get muzikZatenCaliyor => 'Музика вже грає.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Налагодження ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Звіти про продажі';

  @override
  String get subscriptionpricecoins => 'підпискаPriceCoins';

  @override
  String get goToProfileSettings =>
      'Перейдіть у Профіль > Налаштування > Мова, щоб переключитися між турецькою, англійською та іншими підтримуваними мовами.';

  @override
  String get hakkimizda => 'Про нас';

  @override
  String get kategori => 'Категорія';

  @override
  String get guvendigimInsanlaraSorarim => 'Я питаю людей, яким довіряю';

  @override
  String get kalpCarpintisi => 'Серцебиття';

  @override
  String get sistemTemaAyarlari => 'Налаштування системи та теми';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return 'Швидкість $scrollSpeed.toStringAsFixed(1)x';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Монети';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Ви можете отримати доступ до нього за допомогою кнопки.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Якщо ви не бачите листа у вхідних, перевірте папку **Спам**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg тому';
  }

  @override
  String get savastaHangiSilahiSecersin => 'Яку зброю ви б вибрали для бою?';

  @override
  String get insanSesiniOnPlana => 'Виводить людський голос на перший план';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Щоб створити свою першу історію';

  @override
  String get aylikAbonelik => 'місячна підписка';

  @override
  String get gonderiniYenidenPaylasti =>
      '] повторно опублікував вашу публікацію.';

  @override
  String get elaraYilmaz => 'Елара Їлмаз';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Помилка популярного потоку: $e';
  }

  @override
  String get istatistiklerPerformans => 'Статистика та продуктивність';

  @override
  String get butonunuKullanin => 'Використовуйте кнопку.';

  @override
  String get morRuya => 'Фіолетовий сон';

  @override
  String get ruyalarindaNeGorursun => 'Що ти бачиш уві сні?';

  @override
  String get liderBenYonetirim => 'Лідер — я веду';

  @override
  String get studyoYankisi => 'Студія Ехо';

  @override
  String get yazarinMelekYatirimcisiOl => 'Станьте ангелом-інвестором автора';

  @override
  String get str45CodexCoinsCredited =>
      '45 монет Codex автоматично зараховуються на ваш рахунок щомісяця.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Ви можете отримати доступ до сповіщень за допомогою піктограми дзвіночка на верхній панелі. Ви отримуватимете сповіщення про такі події, як нові підписники, вподобання епізодів, коментарі та збіги.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Почніть писати свої розділи, вибравши один із форматів. Ви можете форматувати свій текст за допомогою розширеного редактора форматованого тексту.';

  @override
  String get baskalariniKorumayaCalisirim => 'Я намагаюся захищати інших';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Ви ще не написали цю частину історії...';

  @override
  String get digerBelirtilmemis => 'Інше / Не визначено';

  @override
  String get hikayeTamamlandiMi => 'Чи повна історія?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Помилка отримання профілю: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Ви можете назавжди видалити свій обліковий запис у меню Профіль > Налаштування > Керування обліковим записом. Для видалення потрібна перевірка пароля. Цю дію неможливо скасувати, і всі ваші історії, коментарі та дані буде видалено назавжди.';

  @override
  String get abonelikBasarili => 'Підписка успішна!';

  @override
  String get esi => 'дружина';

  @override
  String get sirlar => 'таємниці';

  @override
  String get enKaliteliGorunumIcin =>
      'Для найкращої якості перегляду рекомендуємо вибрати зображення із співвідношенням сторін 1:1 (квадрат) і розміром принаймні 1080x1080 пікселів.';

  @override
  String get rusca => '🇷🇺 російська (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Короткий опис (синопсис / анотація)';

  @override
  String get kalkisaSonOnSaniye =>
      'Десять секунд до зльоту. Я не озирався, поки світ не став маленькою блакитною крапкою внизу. Ми були останніми живими.';

  @override
  String get ogle => 'полудень';

  @override
  String get eserUcretlendirmesi => 'Ціни на роботу';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays днів';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'НЕ ПІДКЛЮЧЕНО НІЗУДИ (Торкніться, щоб вибрати)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Ангели-інвестори історії (Стіна боса)';

  @override
  String get yonetimPaneli => 'Панель адміністрування';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Електронний лист для підтвердження надіслано знову. Будь ласка, перевірте свою поштову скриньку.';

  @override
  String get yeniProfilCercevenAktif => 'Ваша нова рамка профілю активна!';

  @override
  String get karanlikOrmanaDogruKossun => 'Нехай біжить до темного лісу';

  @override
  String get yasSiniri => 'Вікове обмеження';

  @override
  String get kategori1 => 'КАТЕГОРІЯ *';

  @override
  String get seftali => '🍑 Персик';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'успішний';

  @override
  String get ispanyolcaEs => 'іспанська (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Уся реклама видалена, безперервне читання.';

  @override
  String get ortalamaOkunmaHikaye => 'СЕРЕДНЄ ПРОЧИТАННЯ / ІСТОРІЇ';

  @override
  String get derinSulardaGecenBir => 'Боротьба за виживання в глибоких водах.';

  @override
  String get cevrimici => ') • Онлайн';

  @override
  String get gecmistenSil => 'Видалити з історії';

  @override
  String get sosyalMedyaBaglantilar => 'Соціальні мережі та посилання';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle живе! Почніть читати зараз.';
  }

  @override
  String get userProfileSynced => '👤 Профіль користувача синхронізовано';

  @override
  String get kapakResmi => 'ЗОБРАЖЕННЯ ОБКЛАДИНКИ';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Профіль - Codex';
  }

  @override
  String get yazili => 'написаний';

  @override
  String get tartismaKonusu => 'Тема обговорення';

  @override
  String get googlePlayUzerinden => 'через Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Слухати з $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Оптова знижка';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'параграфи.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Назва оповідання';

  @override
  String get hizSpeed => 'швидкість';

  @override
  String get yeniMesajYaz => 'Написати нове повідомлення';

  @override
  String get yildizTozuGunlukleri => 'Хроніки зоряного пилу';

  @override
  String get affederimHerkesHataYapar => 'Вибачте, всі роблять помилки';

  @override
  String get topluBildirimGonder => 'НАДІСЛАТИ МАСОВЕ ПОВІДОМЛЕННЯ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Таємничий острів: перший крок';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Дозвіл на сповіщення надано!';

  @override
  String get magarayaSaklan => 'сховатися в печері';

  @override
  String get arabic1 => 'арабська';

  @override
  String get kitapOkurArastirmaYaparim =>
      'Я читаю книги і займаюся дослідженнями.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монети / Розд';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(перегляди) Перегляди';
  }

  @override
  String get earnedcoins => 'зароблені монети';

  @override
  String get birHikayeninDetaySayfasinda => 'На сторінці історії';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Я проводжу час з друзями';

  @override
  String get geriBildirimlerIletisim => 'Зворотній зв\'язок і контакт';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Щомісячна абонентська плата (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Помилка масового видалення сповіщень (деякі, можливо, уже видалено): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Ви можете створити нову історію, натиснувши кнопку. Додайте назву, зображення обкладинки, категорію, теги та інформацію про персонажа до вашої історії. Потім';

  @override
  String get satinAlmalarGeriYukleniyor => 'Відновлення покупок...';

  @override
  String get bolumlerHalinde => 'в розділах';

  @override
  String get okumaEkranininAltKismindaki =>
      'Ви можете прокоментувати епізод, натиснувши значок коментаря внизу екрана читання. Ви також можете вибрати абзац у тексті та залишити вбудований коментар безпосередньо до цього розділу.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Помилка синхронізації профілю користувача: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Помилка статистики тихої синхронізації: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Щотижнева таблиця лідерів';

  @override
  String get toplamBegeni => 'Всього лайків';

  @override
  String get okuyucuSeviyeGruplariRpg => 'ГРУПИ РІВНЯ ЧИТАЧА (RPG)';

  @override
  String get ingilizceEn => 'англійська (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'З винаходом, який змінив світ';

  @override
  String get mutluDonus => 'Щасливого повернення';

  @override
  String get terkSayisi => 'Кількість вибулих';

  @override
  String get karanlikSular => 'Темні води';

  @override
  String get studyoMikseri => 'Студійний мікшер';

  @override
  String get golgeSehir => 'Тіньове місто';

  @override
  String get hikayeBasariylaYayinlandi => 'Історія успішно опублікована!';

  @override
  String get zirveOdakClimax => 'САМІТ ФОКУС (КЛІМАКС)';

  @override
  String get okumayaHazirMisin => 'Чи готові ви читати?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Додайте співавторів, з якими ви зможете писати або редагувати свою історію.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Зміна імені користувача обмежена. Після $days ви можете вибрати нову назву.';
  }

  @override
  String get oldumSenHangiKaraktersin => 'Я став ]! Який ти персонаж? #Кодекс';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Коли я стояв на останньому краю всесвіту, не було на що озирнутися.';

  @override
  String get kitaplar => 'КНИГИ';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Профіль користувача кешується: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin — це віртуальна валюта в додатку. Ви можете заробляти такими способами:\\n\\n• Щоденний вхід\\n• Читання історій\\n• Коментування\\n• Отримання значків досягнень\\n• Високе місце в таблиці лідерів\\n\\nТакож Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Ви можете надіслати чайові автору, натиснувши на іконку. Це чудовий спосіб підтримати автора.';

  @override
  String get tumVerileriToplarim => 'Я збираю всі дані';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Збіг — це соціальна функція, яка дає змогу знайти інших читачів зі схожими читацькими смаками. Ви можете ставити лайки або пропускати інших користувачів за допомогою інтерфейсу пальця, схожого на Tinder. Якщо є взаємний лайк, вас буде підібрано, і ви зможете безпосередньо розпочати чат. Ви можете вказати бажаний жанр і мовні критерії за допомогою налаштувань фільтра.';

  @override
  String get populer => 'ПОПУЛЯРНИЙ';

  @override
  String get dunya => 'світ';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Ви ще не додали рішення читача.\\nВи можете додати максимум 2 різні способи.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Не вдалося створити AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Керування підпискою здійснюється через Google Play. Його буде автоматично продовжено, якщо його не буде скасовано принаймні за 24 години до закінчення терміну дії.';

  @override
  String get buyu => 'магія';

  @override
  String get yuksekOnemliBildirimler => 'Високий важливі сповіщення';

  @override
  String get isimsiz => 'Без назви';

  @override
  String get belcika => 'Бельгія';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'Ціни успішно оновлено! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Виберіть колір градієнта';

  @override
  String get yazardanOzel => '📖 Особливе від автора';

  @override
  String get ozelLinkUrlHttps =>
      'URL-адреса спеціального посилання (https://...)';

  @override
  String get etiketler => 'МІТКИ';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Систему відремонтовано: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Я негайно вживу заходів';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Помилка пошуку історії: $e';
  }

  @override
  String get bildirim => 'повідомлення';

  @override
  String get hayattaEnOnemliDegerin =>
      'Яка твоя найважливіша цінність у житті?';

  @override
  String get buBolumSadeceYazarin =>
      'Цей розділ призначений лише для підписників автора. Щоб читати, потрібно підписатися на автора.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] відповів на коментар: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'на екрані читання, щоб надіслати чайові монети автору. це\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Електронна адреса ще не підтверджена. Будь ласка, клацніть посилання в папці \"Вхідні\".';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Список користувачів, яких ви заблокували, і керування ними.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Я не могла відвести від нього очей. Ми були лише вдвох під дощем, і здавалося, що час зупинився.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio — це професійний інструмент, який дозволяє записувати історію зі звуком. Ви можете записувати аудіо, призупиняти його, додавати маркери, регулювати швидкість і редагувати запис. Записані звуки можна додавати до частин вашої історії як голосову розповідь.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Не вдалося надіслати скинутий електронний лист:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Помилка: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Готово!';

  @override
  String get instagramKullaniciAdi => 'Ім\'я користувача Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail також verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Повідомлення, отримане у фоновому режимі: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Помилка створення чату: дані користувача не знайдено';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- Дата народження=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Плагін Just Audio не знайдено: $e';
  }

  @override
  String get profildekiKanalAdi => 'Назва каналу в профілі';

  @override
  String get yonet => 'Керувати';

  @override
  String get yazarAdiVeyaKullanici =>
      'Введіть ім\'я автора або ім\'я користувача';

  @override
  String get hikayeAyarlariMetaVerileri => 'Налаштування історії та метадані';

  @override
  String get toplulukGundemi => 'Порядок денний громади';

  @override
  String get userProfileSynced1 => '✅ Профіль користувача синхронізовано';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Помилка пошуку аргументу: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Якщо ваша історія завершена, увімкніть цю опцію.';

  @override
  String countKullanici(int count, String pct) {
    return '$count користувачів (%$count)';
  }

  @override
  String get caylak => 'новобранець';

  @override
  String get baslangicSecildiIlerletip => 'Вибрано початок. заздалегідь';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Після підтвердження вказану суму буде списано з вашого гаманця. Ваша підтримка приходить безпосередньо до автора!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Музичний сервіс недоступний – пропущено.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Вхідний файл не знайдено: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'У вас вже є канал. Ви можете створити лише один канал.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ НАЙАКТИВНІШІ КОРИСТУВАЧІ ТА ЧАС ЧИТАННЯ';

  @override
  String get toplamBolum => 'ЗАГАЛЬНИЙ РОЗДІЛ';

  @override
  String get emailAdresineBirDogrulama =>
      'Ми надіслали посилання для підтвердження на електронну адресу. Будь ласка, перевірте свою папку \"Вхідні\" (і спам) і натисніть на посилання.';

  @override
  String get isiHaritasi => 'Теплова карта';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'В інтерактивних історіях читачі визначають хід історії за допомогою вибору, який вони роблять.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Автори можуть конвертувати частину прибутку монет із своїх заблокованих розділів у реальні гроші. Ви можете побачити свій валовий заробіток, податкові відрахування та чистий заробіток на екрані свого гаманця. Ви можете створити запит на зняття, коли досягнете мінімальної суми.';

  @override
  String get favoriRepligimOldu => 'Це стало моїм улюбленим рядком';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Текст оголошення ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Монети';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Читайте тисячі оригінальних історій, створюйте власний світ і спілкуйтеся з великою спільнотою читачів.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutes хв тому';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Помилка профілю користувача: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Яка ваша перша реакція, коли ви стикаєтеся з небезпекою?';

  @override
  String get maincharacters => 'основні персонажі';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ РОЗПОЗИЦІЯ МІСТОМ ТА СІЛОЮ';

  @override
  String get deniseFrancais => 'Деніз (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Отримайте доступ до всіх адміністративних інструментів, включаючи статистику, продажі, запити на зняття коштів, підтвердження авторів, вітрину та налаштування системи.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Слова — дипломатія — найкраща зброя';

  @override
  String get barisGetirenBirLider => 'Як лідер, який несе мир';

  @override
  String get abonelikBasvurulari => 'Заявки на підписку';

  @override
  String get icerikBos => 'Вміст порожній...';

  @override
  String get silver => 'СРІБЛО';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'профіль_користувача_$userId';
  }

  @override
  String get finansalGelirPipeline => 'ТРУБОПРОВОД ФІНАНСОВИХ ДОХОДІВ';

  @override
  String get emojiEkleHizliDokun => 'Додати Emoji (швидке натискання):';

  @override
  String get ortalamaBegeniHikaye => 'СЕРЕДНЄ ПОДОБАЄТЬСЯ / ІСТОРІЇ';

  @override
  String get murdum => '🌙 Слива';

  @override
  String get epostamiDogruladim => 'Я підтвердив свою електронну адресу';

  @override
  String get buEserUcretsizdirGelir =>
      'Ця робота безкоштовна. Щоб побачити статистику доходів, ви повинні зробити продукт преміальним / платним на панелі налаштувань.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Розблокувати всі розділи для монет $price? (20% знижка!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Не вдалося отримати лічильник користувачів у CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'НА ПЕРЕГЛЯДІ';

  @override
  String get premiumUyeliginizAktif => 'Ваше преміум-членство активне!';

  @override
  String get enPopuler => 'Найпопулярніший';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Зв\'яжіться з нами';

  @override
  String get sesiTakipEt => 'стежити за голосом';

  @override
  String get startingCharacterSession => '🤖 Початок сеансу персонажа...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Помилка завантаження профілю: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Ви можете спілкуватися один на один з іншими користувачами за допомогою обміну повідомленнями в програмі. Ви також можете брати участь у групових чатах, приєднавшись до каналів спільноти. Канали організовані навколо певних тем.';

  @override
  String get yeniKesifler => '✨ Нові відкриття';

  @override
  String get okumaAlaniGenisligi => 'Ширина області читання';

  @override
  String kesfetHatasiE(Object e) {
    return 'Виявлення помилки: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Таблиця лідерів ранжує авторів за різними показниками:\\n\\n• Кількість слів\\n• Кількість робіт\\n• Кількість читань\\n• Кількість розділів\\n• Оцінка рецензій\\n• Кількість коментарів\\n• Кількість підписників\\n\\nВи можете фільтрувати, вибираючи різні показники. 3 найкращі користувачі спеціально представлені на подіумі.';

  @override
  String get bolumBasinaUcret => 'Ціна за епізод';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays днів тому';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Станьте прихильником Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Коментарі стилю Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Попередження: написання розгалужених історій вимагає серйозної уваги та планування. Це дуже складний вид. Рекомендовано лише для досвідчених авторів.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Ви можете ввімкнути режим читання вголос, клацнувши піктограму динаміка на панелі інструментів на екрані читання. Додаток читає розділ вам вголос. Ви можете регулювати швидкість і гучність читання. Ваш прогрес зберігається автоматично.';

  @override
  String get kategoriOlustur => 'Створити категорію';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Продукт із преміум-підпискою не знайдено';

  @override
  String get buOzellikSuAn => 'Ця функція наразі вимкнена адміністратором.';

  @override
  String get premiumBenefits => 'Преміум переваги';

  @override
  String get katiliSimdiAnladim => 'Тепер я розумію вбивцю';

  @override
  String get gemiSeniFarkEtti =>
      'Тебе корабель помітив! Ви безпечно возз’єдналися зі своєю родиною та домом.';

  @override
  String get onceki => 'Попередній';

  @override
  String get satirAraligi => 'Міжрядковий інтервал';

  @override
  String get str0Bolum => '] ?? 0 Розділ';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Ви можете оновити своє ім’я користувача, біографію, профіль і фото обкладинки, натиснувши кнопку.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Помилка ініціалізації: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Покупки не вдалося відновити: $e';
  }

  @override
  String get guncellendi => 'Оновлено';

  @override
  String get ozetBlurb => 'РЕЗЮМЕ / ВЛОГ';

  @override
  String get henuzAktifVeyaKayitli =>
      'Ще немає активних або зареєстрованих оголошень';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI дозволяє вам спілкуватися з персонажами історії на основі штучного інтелекту. Модель AI працює безпосередньо на вашому пристрої (Codex AI 2B), не вимагає підключення до Інтернету, і ваші дані не залишають ваш пристрій. Ви можете отримати доступ до чату персонажів зі сторінки з інформацією про історію.';

  @override
  String get gencKizEdebiyati => 'Література для молодих дівчат';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Аудіорозділ: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Переглянути всі >';

  @override
  String get bilgiler => 'ІНФОРМАЦІЯ';

  @override
  String get aksam => 'вечір';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Введіть адресу електронної пошти, щоб отримати посилання для зміни пароля.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Розділи ($count.length)';
  }

  @override
  String get bilinmiyor => 'НЕВІДОМО';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Перегляньте свою читацьку аудиторію, взаємодію та діаграму зростання вашої історії.';

  @override
  String get kaydirarakHikayeKesfet => 'Відкривайте історії, проводячи пальцем';

  @override
  String get dil => 'МОВА *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Помилка налаштування звуку: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Теми естетичного читання';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] прокоментував свій пост: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'Цифровий світ літератури та уяви';

  @override
  String get vitrinIcerik => 'ВІТРИНА ТА ЗМІСТ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Аудіо епізод: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'МЕНЮ КЕРУВАННЯ';

  @override
  String get ozelKoleksiyonlar => 'Спеціальні колекції';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Введіть тег і натисніть Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Помилка скидання значка: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Новий розділ!';
  }

  @override
  String get characterThoughts => 'ХАРАКТЕР ДУМКИ';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. ГЛАВА';
  }

  @override
  String hataOlustu(String error) {
    return 'Сталася помилка: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Обговорення - Кодекс';
  }

  @override
  String get fiyatUsd => 'Ціна (\$ USD)';

  @override
  String get gunBatimi => 'захід сонця';

  @override
  String get netKazanc => 'Чистий прибуток';

  @override
  String get onceAnalizEderim => 'Я спочатку аналізую';

  @override
  String get kapiCalma => 'Стук у двері';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Коли всі двері зачинилися, у вікнах почали світитися зірки.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Вік 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Відстежуйте свій баланс і керуйте своїми платіжними запитами.';

  @override
  String get kapagiDegistir => 'Замініть кришку';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Помилка входу в Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Помилка збереження повного профілю: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ДІАГНОСТИКА] ProfileCheckWrapper -> Повернення AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Особливі переваги для абонентів:';

  @override
  String get cinsiyetDagilimi => 'ГЕНДЕРНИЙ РОЗПОДІЛ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Спеціальний значок боса, який світиться в коментарях і профілі';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Помилка видалення гравця: $e';
  }

  @override
  String get youCanCreateReading =>
      'Ви можете створювати списки для читання у своєму профілі або розділі «Дослідження». Створюйте тематичні колекції, щоб ділитися ними з іншими користувачами (наприклад,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Помилка завантаження редактора: $e';
  }

  @override
  String get yazarStudyosu => 'Письменницька студія';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Дізнайтеся, як обробляються ваші дані.';

  @override
  String get yoneticiPaneliCodex => 'Панель адміністратора - Codex';

  @override
  String get aliciBulunamadi => 'Покупець не знайдено';

  @override
  String get buHikayeyiVeDiger =>
      'Щоб прочитати цю історію та інші розділи, увійдіть у свій обліковий запис Codex.';

  @override
  String get hikayeSayfasindaki => '👑 На сторінці історії';

  @override
  String get epostaniziDogrulayin => 'Підтвердьте свою електронну адресу';

  @override
  String get yanitAlinamadi => 'Відповіді не отримано.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Помилка спільного доступу: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Керувати налаштуваннями підписки';

  @override
  String bolumI1(Object i) {
    return 'Розділ $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Не вдалося запустити механізм чату. Спробуйте ще раз, закривши та відкривши програму.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Налагодження ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Щомісячна підписка Codex Premium надає такі переваги:\\n\\n• Без реклами\\n• 45 монет Codex щомісяця\\n• Спеціальний значок преміум-класу у вашому профілі та коментарях\\n\\nПідпискою керують через Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'французький';

  @override
  String get yetersizCodexCoinBakiyesi => 'Недостатній баланс Codex Coin.';

  @override
  String get bolumdekiDigerOkurlar => 'Інші читачі розділу';

  @override
  String get kategorisiz => 'Без категорії';

  @override
  String get yasGruplari => 'ВІКОВІ ГРУПИ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Щомісячна абонентська плата (Codex Coin):';

  @override
  String get isaret => 'знак';

  @override
  String get parazitFiltresi => 'Фільтр шуму';

  @override
  String paragrafIndex1(int index) {
    return 'Параграф #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Якщо електронну пошту не видно в Ihrem Posteingang, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Збалансований потік';

  @override
  String get okumaEkranindaBirMetin =>
      'На екрані читання виберіть фрагмент тексту, утримуючи його, а потім';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Ви можете зберегти історію на свій пристрій, натиснувши кнопку завантаження на сторінці інформації про історію. Завантажені історії можна читати без підключення до Інтернету. Ви можете отримати доступ до всіх історій, які ви завантажили, на вкладці «Бібліотека» > «Завантаження».';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Помилка стежити за потоком: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Я аналізую ситуацію і намагаюся зрозуміти чому';

  @override
  String get ilkYorumuSenYaz => 'Залиште перший коментар! ✨';

  @override
  String get erisimi => 'доступу';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Помилка перевірки статусу авторизації: $e';
  }

  @override
  String get eBasin => 'Натисніть .';

  @override
  String get kaydetVeUygula => 'ЗБЕРЕГТИ ТА ЗАСТОСУВАТИ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Коментар';
  }

  @override
  String get biyografiHakkimda => 'Біографія / Про мене';

  @override
  String get kararlilikVeGuc => 'Рішучість і сила';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Підтримайте історію на ранній стадії та отримайте особливі привілеї!';

  @override
  String get characteranalysis => 'Аналіз характеру';

  @override
  String get edebiEstetikYaziTipleri => 'Літературні та естетичні шрифти';

  @override
  String paragraphsidxviews(Object idx) {
    return 'параграфи.$idx.види';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) хвилин на користувача';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Іспанська (Español)';

  @override
  String get pasif => 'ПАСИВНИЙ';

  @override
  String get studyodanCik => 'Вийти зі студії?';

  @override
  String get hedefKitleyiSecin => 'Виберіть цільову аудиторію';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Я конфронтую, я говорю прямо';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length Result)';
  }

  @override
  String get takipEdiliyor => 'ЗА СПІЛЬКУВАННЯМ';

  @override
  String get premiumAvantajlari => 'Преміум переваги';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Ви можете негайно почати писати, торкнувшись позначених нами місць!';

  @override
  String get isminiSuAnGeri => 'Ви можете повернути своє ім\'я прямо зараз.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(подобається) Подобається';
  }

  @override
  String get henuzYeniBirAktivite => 'Нових заходів ще немає.';

  @override
  String get str3544Yas => '35 - 44 роки';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Регулярна публікація ваших розділів і відповіді на коментарі читачів збільшують відсоток відкриття вашої історії на 60%.';

  @override
  String get gecersizDugum => 'Недійсний вузол!';

  @override
  String get okuyucuSayfasi => 'Сторінка читача';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Помилка Cache clearAll: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Перейменувати категорію';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Повторно надіслати електронний лист для підтвердження';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'буде направлено до магазину монет.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Панель адміністратора доступна лише системним адміністраторам. Ви не маєте дозволу на доступ до цієї сторінки.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Помилка отримання дописів користувача: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 років тому';
  }

  @override
  String get paragraphindex => 'абзацІндекс';

  @override
  String get yeniPaketEkle => 'Додати новий пакет';

  @override
  String get coin => 'Монета';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Дивіться та слухайте найяскравіші цитати та аудіотрейлери історій у форматі роликів.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName опублікував нову історію: $authorName';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Анрі (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Станція керування та керування системою';

  @override
  String get hikayeBulunamadi => 'Історія не знайдена.';

  @override
  String get italyancaIt => 'італійська (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Порада щодо доходу: ваш коефіцієнт конверсії становить $conversionRate.toStringAsFixed(1)%! Розгляньте можливість зміни ціни розділу з 5 до 8 монет, щоб збільшити чистий прибуток майже на 60%.';
  }

  @override
  String get karakterAdiYazipEnter =>
      'Введіть назву символу та натисніть Enter';

  @override
  String get arapca => '🇸🇦 арабська (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Хочете розблокувати всі розділи за допомогою $price монет? (20% знижка!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Письменницька студія - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Не вдалося створити пароль: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монета / Глава';
  }

  @override
  String get bildirimlerCodex => 'Сповіщення - Codex';

  @override
  String get okumaModuTercihi => 'НАЛАШТУВАННЯ РЕЖИМУ ЧИТАННЯ';

  @override
  String get ilkBolumeTiklaVe =>
      'Натисніть на перший розділ і почніть розповідати свою історію.';

  @override
  String get istatistik => 'СТАТИСТИКА';

  @override
  String get suresiDoldu => 'ПРОСТРАНЕНИЙ';

  @override
  String get epostaGonder => 'Надіслати електронний лист';

  @override
  String get newProfileFrameUnlocked => 'Нову рамку профілю розблоковано!';

  @override
  String get coinMagazasiCodex => 'Магазин монет - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length додано до колекції';
  }

  @override
  String get sistemDuyurusu => 'Системне оголошення';

  @override
  String get hikayeOzeti => 'РЕЗЮМЕ ОПОВІДАННЯ';

  @override
  String get spirituel => 'духовний';

  @override
  String get herAyHesabinizaOtomatik =>
      'Щомісяця до вашого облікового запису автоматично додається 45 монет Codex.';

  @override
  String get henuzCody => 'Коді ще';

  @override
  String get sagUstMenudekiCekmece =>
      'З меню висувної панелі у верхньому правому меню';

  @override
  String get oGeceSokakLambalari =>
      'Тієї ночі вуличні ліхтарі так і не згасли. Але темрява була різкішою, ніж будь-коли. Я не знав, що мене чекає...';

  @override
  String get ingilizceEnglish => '🇬🇧 Англійська';

  @override
  String get goToProfileSettings1 =>
      'Перейдіть до «Профіль» > «Налаштування» > «Керування обліковим записом», щоб остаточно видалити свій обліковий запис. Потрібна перевірка пароля. Цю дію неможливо скасувати. Усі ваші історії, коментарі та дані буде видалено назавжди.';

  @override
  String get birDildeYazinTek =>
      'Пишіть однією мовою, і це буде автоматично перекладено на всі мови одним клацанням миші.';

  @override
  String get yourPremiumMembershipIs => 'Ваше преміум-членство активне!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [ДІАГНОСТИКА] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Помилка вибору зображення профілю: $e';
  }

  @override
  String get editorunSeckileri => 'Вибір редактора';

  @override
  String get begeniOrani => 'Подобається Оцінити';

  @override
  String get someChaptersInOriginal =>
      'Деякі розділи в оповіданнях оригінальної серії можуть бути заблоковані. Ви можете розблокувати їх, витративши монети. Коли ви торкаєтеся заблокованої глави, відображається необхідна кількість монет. Якщо ви ні';

  @override
  String get kaderiniSec => 'ОБЕРІТЬ СВОЮ ДОЛЮ';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Помилка збереження сповіщення: $e';
  }

  @override
  String get yazarBulunamadi => 'Автора не знайдено.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Я знайду рішення дипломатичним шляхом';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Помилка синхронізації профілю користувача: $e';
  }

  @override
  String get hizliEmojiEkle => 'Додайте швидкі емодзі:';

  @override
  String get latestversion => 'остання версія';

  @override
  String get buKanalUygulamaIci =>
      'Цей канал призначений для сповіщень у програмі.';

  @override
  String get kilicDogrudanVeGuclu => 'Меч — прямий і потужний';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Помилка завантаження профілю користувача: $e';
  }

  @override
  String get suresiz => 'на невизначений термін';

  @override
  String get duyurular => 'ОГОЛОШЕННЯ';

  @override
  String get bilinmeyenYazar => 'Невідомий автор';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Ви можете створювати списки читання на сторінці свого профілю або в розділі «Дослідження». Ви можете підготувати тематичні списки та поділитися ними з іншими користувачами (напр.';

  @override
  String get gizliSehir => 'Таємне місто';

  @override
  String get toUpdateYourUsername =>
      'щоб оновити своє ім’я користувача, біографію, фотографію профілю та зображення обкладинки.';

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
      'Дивні звуки, що доносяться з дерев, лякають вас. що ти будеш робити';

  @override
  String get kesfetCodex => 'Відкрийте - Кодекс';

  @override
  String get cevriliyor => 'Переклад...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Монети';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Ціна ($currencySym)';
  }

  @override
  String get grossCoins => 'валові монети';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Перевірте спам.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Спокійне життя з близькими';

  @override
  String get immersifKaydirma => 'Імерсивний Shift';

  @override
  String get platformPayi30 => 'Частка платформи (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.перша поява: $l10n';
  }

  @override
  String get issizSahil => 'Безлюдний берег';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Папір';

  @override
  String get ozetHizliAksiyon => 'Підсумок і швидкі дії';

  @override
  String get profilEkraninizda => 'На екрані вашого профілю';

  @override
  String get enCokBegeniAlan => 'НАЙБІЛЬШ СПОДОБАНІ АВТОРИ';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Масове повідомлення';

  @override
  String get ask => '#кохання';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Керувати - Codex';
  }

  @override
  String get silindi => ']!) (Вилучено)';

  @override
  String get etkilesim => 'ВЗАЄМОДІЯ';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'У вас немає опублікованої історії. Коді теж самостійно';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Ви можете запросити будь-якого автора за допомогою кнопки.';

  @override
  String get platformOzeti => 'РЕЗЮМЕ ПРО ПЛАТФОРМУ';

  @override
  String get sessizOkumaOdasiSilent => 'Тихий читальний зал (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Привіт, я $characterName. Це мій голос.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Ви можете змінити мову програми між турецькою, англійською чи іншими підтримуваними мовами в розділі Профіль > Налаштування > Мова.';

  @override
  String get kesifAkisi => 'Потік відкриття';

  @override
  String get str14GunlukOkumaGrafigi => 'Таблиця читання за 14 днів';

  @override
  String get marsGunlukleri => 'Марсіанські хроніки';

  @override
  String get ruscaRu => 'російська (RU)';

  @override
  String get str2534Yas => '25 - 34 роки';

  @override
  String get sikSorulanSorular => 'Часті запитання';

  @override
  String get sicakKumlarVeUcsuz =>
      'Теплий пісок і безкрайнє море... На обрії вимальовується силует.';

  @override
  String get toplamOkunma => 'Загальна кількість читань';

  @override
  String genderprofiledata(Object profileData) {
    return '- стать=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Щоб підписатися на автора, підпишіться через мобільний додаток Codex.';

  @override
  String get tiktokKullaniciAdi => 'Ім\'я користувача TikTok';

  @override
  String get kapali => 'Закрито';

  @override
  String get kapakResmiIcin169 =>
      'Для зображення обкладинки рекомендовано вибрати зображення високої роздільної здатності зі співвідношенням сторін 16:9 (широкоекранний) (наприклад, 1920x1080 пікселів).';

  @override
  String get emelKadin => 'Емель (жінка)';

  @override
  String get esyazar => 'Співавтор';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Не вдалося оновити лічильник користувачів у CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'На екрані профілю торкніться';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Рекомендація щодо трансляції: %$completionRate читачів дочитали книгу до кінця. У перших розділах ви можете підсилити ставки кліфхенгера (елемента цікавості).';
  }

  @override
  String get yeniEklenenler => 'Щойно доданий';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Автори можуть конвертувати частку доходу монет від своїх заблокованих розділів у реальні гроші. На екрані Wallet ви можете побачити свій валовий заробіток, податкові відрахування та чистий заробіток. Коли ви досягнете мінімального порогу, ви можете подати запит на зняття коштів.';

  @override
  String get enCokYorumAlan => 'АВТОРИ З НАЙБІЛЬШОЮ КОМЕНТАРИЯМИ';

  @override
  String get abonelik => 'ПЕРЕДПЛАТА';

  @override
  String get tekrarGonderSecondss => 'Повторно надіслати (секунди)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Secure Payment (StoreKit)';

  @override
  String get cince => '🇨🇳 Китайська (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Щиро вітаю! Ви стали офіційним ангелом-інвестором $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Увійдіть, щоб читати';

  @override
  String get yayindanAl => 'Отримати';

  @override
  String get oglu => 'син';

  @override
  String get stratejikOyunlarOynarim => 'Я граю в стратегічні ігри';

  @override
  String tokenHatasiE(Object e) {
    return 'Помилка маркера: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Виберіть інший голос для кожного персонажа. Під час читання TTS діалоги автоматично читатимуться парним голосом.';

  @override
  String get kizi => 'дочка';

  @override
  String get hazirDegradeTemalari => 'Готові градієнтні теми';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.довжина абзацу';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Помилка роботи бібліотеки: $e';
  }

  @override
  String get ayarlarCodex => 'Налаштування - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Збільште свій чистий дохід на 60%, збільшивши';

  @override
  String get telifSecin => 'Виберіть авторське право';

  @override
  String get anaKategori => 'Основна категорія';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Приклад: 1 тиждень ранній доступ до нових епізодів, право назвати персонажа...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Помилка виведення валютного курсу: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Помилка платформи (музика): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: час очікування ініціалізації минув через 15 секунд';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Використовуйте опцію. Користувачами, яких ви заблокували, можна керувати в меню «Налаштування» > «Заблоковані користувачі».';

  @override
  String get okunmaOrani => 'Оцінка читання';

  @override
  String get brutKazanc => 'Валовий заробіток';

  @override
  String get amerikaBirlesikDevletleri => 'США';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Ви можете змінювати своє ім\'я користувача кожні 2 тижні. Ви можете повернути старе ім\'я протягом 2 тижнів.';

  @override
  String get cormorantGaramond => 'Баклан Гарамонд';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Помилка служби сповіщень: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'Електронну пошту успішно перевірено!';

  @override
  String get kufur2 => 'лайка2';

  @override
  String get telifHakki => 'АВТОРСЬКЕ ПРАВО';

  @override
  String get konumSehir => 'Розташування / Місто';

  @override
  String get gorselYuklenemedi => 'Не вдалося завантажити зображення';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Ще немає випущених або записаних епізодів';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: перевірити вимоги не вдалося або минув час очікування: $e';
  }

  @override
  String get tartismalarCodex => 'Дискусії - Кодекс';

  @override
  String get yazarlikAraclari => 'ІНСТРУМЕНТИ ПИСЬМА';

  @override
  String get kapi => 'двері';

  @override
  String get birArkadasinSeniHayal => 'Друг вас розчарував. Що б ви не робили?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Напишіть 2 різні кінцівки залежно від вибору читача.';

  @override
  String get coinSales => 'Монети та продажі';

  @override
  String get ucretsizEser => 'Безкоштовна робота';

  @override
  String hataOlustuE1(Object e) {
    return 'Сталася помилка: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'До зустрічі пізніше! 👋';

  @override
  String get iletisim => 'контакт';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Помилка завантаження фото: $e';
  }

  @override
  String get telifHakkiLisansi => 'Ліцензія на авторське право';

  @override
  String get muzikBittiVeDurdu => 'Музика скінчилася і стихла.';

  @override
  String get altMenudeki => 'У підменю';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Невідомий користувач';

  @override
  String get seninleEtkilesimeGecti => 'спілкувався з вами';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'ДАТА: $formatDate(дані[';
  }

  @override
  String get str1317Yas => '13 - 17 років';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Ви можете додати історію до своєї бібліотеки, натиснувши кнопку. Ваша бібліотека складається з двох частин: Список читання (історії, які ви зберегли) і Завантаження (історії, які ви завантажили для читання офлайн).';

  @override
  String get paraCekmeTalepleri => 'Запити на зняття коштів';

  @override
  String get silver1 => 'Срібло';

  @override
  String get basliksiz => 'БЕЗ НАЗВИ';

  @override
  String get enCokBegenilenler => 'НАЙБІЛЬШ СПОДОБАЄТЬСЯ';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Помилка магазину: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Акції';

  @override
  String get ortakYazarAraEkle => 'Пошук і додавання співавторів';

  @override
  String get yazarlikStudyosu => 'Письменницька студія';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Спробую вирішити ситуацію дипломатичним шляхом.';

  @override
  String get ozelLinkBasligi => 'Користувацька назва посилання';

  @override
  String get okuyucuReaksiyonlariDuygu => 'РЕАКЦІЯ ЧИТАЧІВ (ЕМОЦІЇ)';

  @override
  String profileInitErrorE(Object e) {
    return 'Помилка запуску профілю: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Не вдалося завершити процес спонсорства. Можливо, не вистачить коштів.';

  @override
  String get hikayeyiYayinla => 'Опублікуйте історію';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stop-помилка: $e';
  }

  @override
  String get yazarTavsiyesi => 'Рекомендація автора';

  @override
  String get henuzBirOrtakYazar => 'Співавторів ще не додано.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Керування підпискою здійснюється через App Store. Його буде автоматично продовжено, якщо його не буде скасовано принаймні за 24 години до закінчення терміну дії.';

  @override
  String get maraton => 'марафон';

  @override
  String get characterdescription => 'символОпис';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Увійти персонажу в старий замок чи втекти в ліс?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Почніть розмову, відправивши перше повідомлення!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Захоплюючі таємничі та трилерні історії перед сном';

  @override
  String get yayinlananHikayeler => 'Опубліковані історії';

  @override
  String get newprofileimage => 'нове зображення профілю';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Крок $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Використовуйте опцію. Ваша цитата буде створена як стильне зображення з обкладинкою історії, і ви зможете поділитися нею в соціальних мережах.';

  @override
  String get cokDilliDuyuruSistemi => 'Багатомовна система сповіщень';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Виведіть свій досвід читання на новий рівень';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Історія • $stories(підписники) Підписники';
  }

  @override
  String get hizliAtlanan => '⚡ Швидкий пропуск';

  @override
  String get profilCodex => 'Профіль - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Естетичні теми читання та пастельні режими';

  @override
  String usernameprofiledata(Object profileData) {
    return '- ім\'я користувача=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Налаштування ціни роботи';

  @override
  String get askinBinbirTonu => 'Тисяча відтінків кохання';

  @override
  String get fransizcaFr => 'Французька (Франція)';

  @override
  String get kaldir => 'видалити';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Вітрина: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Варіант А';

  @override
  String get incele => 'огляд';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Обговорення – це зона форуму, де учасники спільноти можуть публікувати історії чи загальні теми. Ви можете створювати публікації, коментувати, лайкати та приєднуватися до публікацій інших.';

  @override
  String get haftaninEnIyileri => 'НАЙКРАЩЕ ЗА ТИЖДЕНЬ';

  @override
  String get acikTema => 'Відкрити тему';

  @override
  String get turkiye => 'Туреччина';

  @override
  String get sesli => 'ГУЧНО';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Ви думали, що потрапили в пастку, але опинилися в розвиненому підземному місті...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Найактивніший: вечір';

  @override
  String get gezinmekIcinYonTuslari =>
      'Клавіші зі стрілками / пробіл для навігації';

  @override
  String get narrationBasariylaYuklendi => 'Розповідь успішно завантажено!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Помилка вибору зображення: $e';
  }

  @override
  String get topluSistemMesaji1 => 'МАСОВЕ СИСТЕМНЕ ПОВІДОМЛЕННЯ';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'параграфи.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Помилка прослуховування конфігурації: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Додано маркер: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [ДІАГНОСТИКА] ProfileCheckWrapper -> Повернення завантажувального каркасу';

  @override
  String get kullaniciDilDagilimi => '🌐 РОЗПОДІЛ МОВОЮ КОРИСТУВАЧА';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Що відбувається далі в оповіданні?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Ви можете приєднатися до системи авторської підписки та подати заявку, щоб отримати підтримку від читачів. Ваша заявка буде розглянута адміністраторами.';

  @override
  String get bagimsizCody => 'Незалежний Коді';

  @override
  String konumHatasiE(Object e) {
    return 'Помилка розташування: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Для теплової карти ще не опубліковано жодного розділу.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Посилання для зміни пароля надіслано на електронну адресу. Перевірте папку \"Вхідні\" та спам.';

  @override
  String get yazmayaDevamEtmekIcin => 'Натисніть, щоб продовжити запис';

  @override
  String get yorumunuBegendi => 'сподобався ваш коментар.';

  @override
  String get studyoAraclari => 'Інструменти студії';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Наближається темрява, ви повинні бути готові.';

  @override
  String get turkce => '🇹🇷 Турецька';

  @override
  String get yeniKoleksiyonOlustur => 'Створити нову колекцію';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Щиро вітаю! Ти знайшов загублений скарб глибоко в лісі і став багатим.';

  @override
  String get yazarAbonesi => 'АВТОР ПЕРЕДПЛАТАЧ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Перейдіть на сторінку профілю користувача, якого ви хочете заблокувати, і в меню';

  @override
  String get ozelLinkUrl => 'Користувацька URL-адреса посилання';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Помилка перевірки бібліотеки: $e';
  }

  @override
  String get str1Bolum1 => 'Частина 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Не вдалося ініціалізувати Firebase – пропуск авторизації';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] процитував ваш допис: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Посередник — нехай усі будуть щасливі';

  @override
  String get turkceAhmetemel => 'турецька (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Умови використання та правила спільноти Codex.';

  @override
  String get coinGelir => 'Монети та дохід';

  @override
  String get devamEtmekIcinRecord => 'Запис\\для продовження.';

  @override
  String get hazirlaniyor => 'Готуємось...';

  @override
  String get moderasyonBasvuru => 'МОДЕРАЦІЯ ТА ЗАСТОСУВАННЯ';

  @override
  String get codexAiLetsYou =>
      'Codex AI дозволяє спілкуватися з героями історії за допомогою штучного інтелекту. Модель штучного інтелекту (Codex AI 2B) повністю працює на вашому пристрої, не потребує Інтернету, і ваші дані ніколи не залишають ваш телефон. Отримайте доступ до чату персонажів зі сторінки з інформацією про історію.';

  @override
  String get iniKesfet => 'Відкрийте для себе';

  @override
  String get platformIstatistikleri => 'Статистика платформи';

  @override
  String get charactername => 'ім\'я символу';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Видалити обліковий запис назавжди. Цю дію не можна скасувати.';

  @override
  String get sadeceAbonelerIcin => 'Тільки для передплатників';

  @override
  String get buyuBilgiGuctur => 'Магія — знання це сила';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Деякі розділи в оповіданнях оригінальної серії можуть бути заблоковані. Ви можете відкрити ці розділи, витративши монети. Коли ви натискаєте на заблокований розділ, відображається необхідна кількість монет. Якщо у вас недостатньо коштів, відвідайте Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Інтереси та жанри';

  @override
  String get ozelAbonelikSistemiIle =>
      'Почніть заробляти за допомогою спеціальної системи підписки.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Створено за допомогою Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Загальна $sortedEntries.length Інша мова';
  }

  @override
  String get firstappearance => 'перша поява';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Надихаючи натовпи';

  @override
  String get toplamOkunma1 => 'ВСЬОГО ПРОЧИТАНЬ';

  @override
  String get secenekEklenmemisYolKesik => 'Опції не додано (тупик)';

  @override
  String get oGeceSokakLambalari1 =>
      'Тієї ночі вуличні ліхтарі так і не згасли. Але темрява була різкішою, ніж будь-коли.';

  @override
  String get ask1 => 'любов';

  @override
  String get hikayenizeCarpiciBirIsim => 'Дайте своїй історії яскраву назву';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'СПЕЦІАЛЬНЕ ПОВІДОМЛЕННЯ ДЛЯ $userName';
  }

  @override
  String get henuzBirBolumYok => 'Розділів ще немає';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.арабська';
  }

  @override
  String get mesajlarCodex => 'Повідомлення - Кодекс';

  @override
  String get kullaniciAdiHandle => 'Ім\'я користувача (@handle)';

  @override
  String get appStoreUzerinden => 'через App Store';

  @override
  String get anaKarakterler => 'ГОЛОВНІ ГЕРОЇ';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'НАЗВА *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'За варіантом, який набере найбільшу кількість голосів, автор напише наступний розділ! ($poll.totalVotes поданих голосів)';
  }

  @override
  String get efektlerUygulaniyor => 'Ефекти застосовуються...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Музику було зупинено вручну.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Напишіть короткий опис, який привабить читачів. Це демонстраційний текст для вашої історії...';

  @override
  String get hikayeTaslagaAlindi => 'Історія написана';

  @override
  String hataEmessage(Object e) {
    return 'Помилка: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Двигун не запустився)';

  @override
  String get icgudumeGuvenirim => 'Я довіряю своєму інстинкту';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Розблокуйте за допомогою монети $coinCost';
  }

  @override
  String get kahramaninZihninden => 'З ГОЛОВКИ ГЕРОЯ';

  @override
  String get enCokOkunanlar => 'НАЙЧИТАНІШІ';

  @override
  String get birKullanici => 'користувач';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'так! Як автор ви можете додавати голосові нотатки до своїх розділів. Під час читання розділу читачі можуть слухати голосову ноту автора. Ця функція зміцнює зв’язок між читачем і письменником.';

  @override
  String get fransizcaFrancais => '🇫🇷 Французька (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Помилка завантаження конфігурації: $e';
  }

  @override
  String get populerYazarlar => 'Популярні автори';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Пишіть нову художню літературу, створюйте розділи та збільшуйте свою читацьку аудиторію.';

  @override
  String yorumHatasiE(Object e) {
    return 'Помилка коментаря: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Пристрасне кохання, незабутні зустрічі та яскраві емоції';

  @override
  String get premiumOnly => 'Тільки преміум';

  @override
  String get seniEnIyiTanimlayan => 'Яка риса визначає вас найкраще?';

  @override
  String get uyeliginizAktif => 'Ваше членство активне';

  @override
  String get cografiKonum => 'ГЕОГРАФІЧНЕ ПОЛОЖЕННЯ';

  @override
  String get kararNoktasi => 'ТОЧКА РІШЕННЯ';

  @override
  String get example1WeekEarly =>
      'Приклад: 1 тиждень раннього доступу до розділів, права на імена персонажів...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Використовуйте ліву панель, щоб почати обмін повідомленнями або відкрити нову розмову.';

  @override
  String get editorunVitrini => 'ВІТРИНА РЕДАКЦІЇ';

  @override
  String get paylastiginBirSeyiBegendi => 'сподобалося те, чим ви поділилися';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Ви не можете взаємодіяти з цим користувачем.';

  @override
  String get str0Coin => '] ?? 0 МОНЕТ';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count користувачів (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'кликати на допомогу';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Чарівні королівства, дракони та легендарні подорожі';

  @override
  String get bolumBitirmeOrani => 'Відсоток завершення відділу';

  @override
  String get yetersiz => 'НЕДОСТАТНІЙ';

  @override
  String get alintiBegeni => 'Цитата / Подобається';

  @override
  String get sonAktiviteler => 'ОСТАННІ ЗАХОДИ';

  @override
  String get codexOrijinal => 'КОДЕКС ОРИГІНАЛ';

  @override
  String get ingiltere => 'Англія';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Підвищте свій авторитет, отримавши значок перевіреного автора.';

  @override
  String get gunlukOkuma => 'Щоденне читання';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Надсилайте цікаві сповіщення з емодзі, щоб залучити користувачів до програми.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Додайте опитування в кінці розділу, де читачі можуть голосувати.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Помилка вилучення тексту: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Помилка виведення: $e';
  }

  @override
  String get yasDagilimi => '🎂 РОЗПОДІЛ ЗА ВІКОМ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Порада щодо прибутку: ваш коефіцієнт конверсії становить $conversionRate.toStringAsFixed(1)%! Вартість монети за епізод: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Не вдалося перевірити преміум-статус: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 ГЕНДЕРНИЙ РОЗПОДІЛ';

  @override
  String get birKullanici1 => 'Користувач';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Історії повідомлень ще немає.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Помилка слухача FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Звичайна плата за розділ';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'Опис історії ще не додано.';

  @override
  String get sesNetlestirme => 'Уточнення голосу';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Помилка вибору зображення обкладинки: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Додати до колекції';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Надіслано!';
  }

  @override
  String get seviyeAtladin => 'ВИ ПІДНЯЛИ РІВЕНЬ! 🎉';

  @override
  String get birGruptaHangiRolu => 'Яку роль ви граєте в групі?';

  @override
  String get finansMagaza => 'ФІНАНСИ ТА МАГАЗИН';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Ви можете переключатися між нічним режимом і денним режимом за допомогою перемикача теми в меню висувної панелі у верхньому правому меню.';

  @override
  String get enCokTakipciliYazarlar => 'АВТОРИ, ЯКІ НАЙБІЛЬШЕ ПІДПИСУЮТЬСЯ';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Він подарував свою роль!';

  @override
  String get firtinaHerSeyiYok =>
      'Буря знищила все. Тепер ти новий правитель цього острова...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Прочитайте цю чудову інтерактивну історію в додатку Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Потік і втрати';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Помилка вибірки тренду: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Біографії ще не додано.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Останній зореліт';

  @override
  String get iyiBirBaslikVe =>
      'Гарний заголовок і короткий зміст приваблюють читача на 60% більше. Пишіть коротко та захоплююче.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'свобода';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Якщо ви підете, ваша реєстрація буде видалена. Ви впевнені?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'У вашому профілі та коментарях з’являється спеціальний значок преміум-класу.';

  @override
  String get isvicre => 'Швейцарія';

  @override
  String bolumDocid(Object doc) {
    return 'Розділ $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'НАЙБІЛЬШ КОМЕНТОВАНІ';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Перші кроки життя на червоній планеті.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Помилка створення чату: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Детальної хроніки чи пояснення цього регіону ще немає.';

  @override
  String get yukle => 'Завантажити';

  @override
  String get efsaneOlarakHatirlananBir =>
      'З героєм, який згадується як легенда';

  @override
  String get hataOlustu1 => 'Сталася помилка:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Ви можете почати з нуля або налаштувати свою історію за лічені секунди за допомогою нашого готового шаблону.';

  @override
  String get girisYapKayitOl => 'Вхід / Зареєструватися';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Повідомлення, отримане на передньому плані: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Перейменувати кімнату';

  @override
  String get onemliBilgilendirme => '⚠️ ВАЖЛИВА ІНФОРМАЦІЯ';

  @override
  String get isimsizDugum => 'Вузол без назви';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 місяців тому';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Безпечно оновіть пароль свого облікового запису.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'У вас ще немає історії читання.\\nПочніть читати історію!';

  @override
  String bolumI11(Object i) {
    return 'Розділ $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'РИЗИКОВАНА ТОЧКА ЗАЛИШЕННЯ';

  @override
  String get gizliGucSessizceHallederim =>
      'Прихована сила - я спокійно справляюся з нею';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Відкривши очі, ви опинилися на незнайомому острові. Перед вами два шляхи...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Ласкаво просимо, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Помилка входу в Google: $e';
  }

  @override
  String get cikVeSil => 'Вийти та видалити';

  @override
  String get codexIkiAnaHikaye =>
      'Codex пропонує два основні формати історій:\\n\\n• Звичайна історія: написання розділів у традиційному книжковому стилі.\\n• Історія в чаті: оповідання у форматі повідомлень (діалог у стилі WhatsApp).\\n\\nВи можете додавати, редагувати та публікувати розділи в обох форматах.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Щомісячна підписка Codex Premium забезпечує:\\n\\n• можливість перегляду без реклами\\n• 45 монет Codex щомісяця\\n• ексклюзивний значок преміум-класу у вашому профілі та коментарях\\n\\nПідпискою керують через Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Ім\'я користувача Twitter/X';

  @override
  String get bolumSayisi => 'Кількість епізодів';

  @override
  String get kitaplikta => 'в бібліотеці';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Перелічіть 2 різні рішення, які читач може прийняти.';

  @override
  String get yazarOnaylariMaviTik => 'Схвалення автора (блакитна галочка)';

  @override
  String get yayinlananHikaye => 'ПУБЛІКОВАНА ІСТЬ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Натисніть вище, щоб показати спеціальне оголошення користувачам, які відкривають програму.';

  @override
  String get yayinlaniyor => 'Публікація...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price монет/місяць';
  }

  @override
  String get farkliHesaplaGirisYap => 'Увійти/вийти з іншого облікового запису';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Це повідомлення буде надіслано всім без винятку користувачам платформи. Будь ласка, використовуйте обережно.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Час йде. Чи знайдемо ми правду?';

  @override
  String get yazarStudyosu1 => 'СТУДІЯ ПИСЬМЕННИКІВ';

  @override
  String get secki => 'ВИБІР';

  @override
  String get danismanPlanYaparim => 'Консультант — будую плани';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Коли я стояв на останньому краю всесвіту, не було на що озирнутися. Лише шепіт і світлий спогад.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Помилка завантаження голосового нагадування: $e';
  }

  @override
  String get herTurluSoruVe => 'Для будь-яких питань та пропозицій';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Легкий дощ і ритм лофі синхронізуються з читачами в тихій кімнаті';

  @override
  String get profilCodex1 => '- Профіль - Кодекс';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Помилка відтворення музики: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Торкніться значка коментаря внизу екрана читання, щоб написати коментар до розділу. Ви також можете вибрати абзац, щоб залишити вбудований коментар безпосередньо до цього конкретного розділу.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Вчора $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Відпочинок для очей (фільтр синього світла)';

  @override
  String get podcastTarzi => 'стиль подкастів';

  @override
  String get tumHikayeler => 'Усі історії';

  @override
  String get baslangic => 'Почніть';

  @override
  String get kararAnketiEkle => 'Додайте опитування щодо прийняття рішень';

  @override
  String get buttonInTheBottom =>
      'у нижньому меню, щоб створити нову історію. Додайте назву, зображення обкладинки, категорію, теги та інформацію про персонажа. Тоді вибирайте між';

  @override
  String get dileGoreBildirimGonder => 'НАДІСЛАТИ ПОВІДОМЛЕННЯ ЗА МОВОЮ';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Натисніть історію на домашній сторінці або в розділі «Дослідження». На сторінці історії';

  @override
  String get oGeceSokakLambalari2 =>
      'Тієї ночі вуличні ліхтарі так і не згасли. Але темрява була різкішою, ніж будь-коли...';

  @override
  String get interaktif => 'інтерактивний';

  @override
  String get codexYazari => 'Автор кодексу';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: помилка читання свайпів (перевірка правил): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Підписавшись на цього автора, ви отримуєте доступ до ексклюзивних епізодів, закулісного вмісту та привілеї спільноти авторів.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHours тому';
  }

  @override
  String get comez => 'новачок';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Сповіщення за мовою';

  @override
  String get topluAlimdaBolumUcreti => 'Секція комісії за масову покупку';

  @override
  String get fotograf => 'фото';

  @override
  String get donusumOrani => 'Коефіцієнт конверсії';

  @override
  String get kategoriSecin => 'Виберіть категорію';

  @override
  String get netGelirYazaraKalan => 'Чистий дохід (залишок автору)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'У розділах із звуковою оповіддю відкривається аудіопрогравач преміум-класу. Він пропонує такі функції, як відстеження тексту в стилі караоке, еквалайзер, закладки, контроль швидкості, таймер сну та завантаження.';

  @override
  String get geceOkumalari => 'Нічні читання';

  @override
  String get ahmetYilmaz => 'Ахмет Йилмаз';

  @override
  String get anExclusiveBadgeAppears =>
      'У вашому профілі та коментарях з’являється ексклюзивний значок.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Ця історія безкоштовна. Змініть параметри ціноутворення в налаштуваннях, щоб почати заробляти монети.';

  @override
  String get kullaniciDuzeltildi => '] виправлено користувачем.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Тут все набагато інакше, ніж здається...';

  @override
  String get genelBakis => 'ОГЛЯД';

  @override
  String countKisi(int count) {
    return '$count людей';
  }

  @override
  String hataE1(Object e) {
    return 'Помилка: $e';
  }

  @override
  String get secenekB => 'Варіант Б';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:сказав|він запитав|кричав|шепотів|сказав)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] МОНЕТА CODEX';

  @override
  String get codexCoinsAreThe =>
      'Монети Codex є віртуальною валютою в додатку. Ви можете заробити їх:\\n\\n• Щоденним входом\\n• Читанням історій\\n• Виходом\\n• Отриманням значків досягнень\\n• Посіданням високих позицій у таблиці лідерів\\n\\nВи також можете придбати монети в Coin Store через Google Play.';

  @override
  String get yonetDuzenle => 'Керувати та редагувати';

  @override
  String get sonSoruSeninHikyen =>
      'Останнє запитання: як має закінчитися ваша історія?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Ви можете почати читати, натиснувши кнопку. Ви можете змінити розмір тексту, шрифт, міжрядковий інтервал і тему читання (світлий, темний, сепія, папір) на екрані для читання.';

  @override
  String get tamamlandi1 => 'завершено';

  @override
  String get takipciler => 'послідовників';

  @override
  String get dugum => 'Вузол';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Приєднуйтесь до нас, щоб написати власну історію, обговорити зі спільнотою тощо.';

  @override
  String get premiumEserinizBulunmuyor => 'У вас немає преміум-роботи';

  @override
  String get huzun => '#сум';

  @override
  String get buyukSavaslarVeZaferler => 'Великі битви і перемоги';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ДІАГНОСТИКА] ProfileCheckWrapper -> Повернення CompleteProfileScreen';

  @override
  String get takipEt => 'СЛЕДУЙТЕ';

  @override
  String get noPremiumStoriesYet => 'Преміум-історій ще немає';

  @override
  String get turkceTr => 'Турецька (TR)';

  @override
  String get islemler => 'транзакції';

  @override
  String get dengeliOkuma => 'ЗВІРНОВАЖЕНЕ ЧИТАННЯ';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Тіні минулого йдуть за нами...';

  @override
  String get ortKalmaSuresi => 'Середнє Тривалість перебування';

  @override
  String get kufur1 => 'лайка1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Розділ: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Допоможіть цьому автору створювати кращі історії та створювати нові світи, підтримуючи його! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Посилайте свою на опубліковану історію.';

  @override
  String get aktifKullanicilarGorecek => 'Активний (користувачі побачать)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders читає в цьому розділі';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'Натисніть кнопку.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Я маю тобі розповісти великий секрет... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount людей зараз читають цю історію разом з вами';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Обговорення - Кодекс';
  }

  @override
  String get channelNameOnProfile => 'Назва каналу в профілі';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Помилка початкового повідомлення: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ГОДИНИ АКТИВНОГО ЧИТАННЯ ДНЯ';

  @override
  String get profilimCodex => 'Мій профіль - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Натиснувши , ви побачите всі історії, які ви прочитали, останній епізод, який ви зупинили, і час, який ви прочитали.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ДІАГНОСТИКА] ProfileCheckWrapper -> Повернення головного екрана!';

  @override
  String get bunuOkuyanlarSunuDa => 'Люди, які читають це, також читають це';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Тут можна керувати оголошеннями, які з’являються, коли користувачі відкривають програму чи веб-сайт, їх тривалістю та коефіцієнтом перегляду/кліку.';

  @override
  String get banaGercektenGuveniyorMusun => 'Ти справді мені довіряєш?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'папір';

  @override
  String get chaptersWithAudioNarration =>
      'Розділи з аудіорозповіддю відкривають аудіопрогравач преміум-класу з відстеженням тексту в стилі караоке, еквалайзером, закладками, керуванням швидкістю, таймером сну та параметрами завантаження.';

  @override
  String get isimsizEser => 'Робота без назви';

  @override
  String get henuzHikayeBulunamadi => 'Історій ще не знайдено';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Дослідити - Кодекс';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Звук, який ви чуєте, коли заплющуєте очі, насправді є тихим криком минулого.';

  @override
  String get kullaniciYok => 'Немає користувачів!';

  @override
  String get str1824Yas => '18 - 24 роки';

  @override
  String get yorumOrani => 'Рейтинг коментарів';

  @override
  String get isimsizKitap => 'Книга без назви';

  @override
  String get muzikJustaudioIleBaslatildi => 'Музика почалася з just_audio.';

  @override
  String get terkNoktasi => '🔴 Точка відмови';

  @override
  String get italya => 'Італія';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Монети';
  }

  @override
  String get sistemYapilandirma => 'СИСТЕМА ТА КОНФІГУРАЦІЯ';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes хвилин тому';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'чим ти займаєшся у вільний час?';

  @override
  String get ara => 'пошук...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours годин тому';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Монети';
  }

  @override
  String get acilisPopupDuyurulari => 'Відкриття спливаючих повідомлень';

  @override
  String get zorBirKararVermek =>
      'Вам доведеться прийняти важке рішення. Що б ви не робили?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] сподобався те, чим ви поділилися.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Нехай він відкриє таємні двері в замку';

  @override
  String get sistemMesaji => 'Системне повідомлення';

  @override
  String get codex => 'Кодекс ✨';

  @override
  String get hedefDil => 'Цільова мова';

  @override
  String get ozet => 'РЕЗЮМЕ';

  @override
  String get satislar => 'ПРОДАЖ';

  @override
  String get odemeler => 'ОПЛАТИ';

  @override
  String get magaza => 'МАГАЗИН';

  @override
  String get belirtmekIstemiyorum => 'Бажаю не говорити';

  @override
  String get sohbetEt => 'Чат';

  @override
  String get begeni => 'Подобається';

  @override
  String get yeniYanit => 'Нова відповідь';

  @override
  String get konumIzniReddedildi => 'Дозвіл на місцезнаходження відмовлено';

  @override
  String get harikaBirHikayeYaz => 'Напишіть чудову історію!';

  @override
  String get paylas => 'Поділіться';

  @override
  String get yolunSonuBelirsiz => 'Кінець шляху непевний...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Заробіток, покупки та обов\'язки';

  @override
  String get codexWrapped1 => 'Кодекс загорнутий';

  @override
  String get memberAddedSuccessfully => 'Учасника успішно додано!';

  @override
  String get addMember => 'Додати учасника';

  @override
  String get searchByUsername => 'Пошук за іменем користувача...';

  @override
  String get shareChannel => 'Поділитися каналом';

  @override
  String get addMembers1 => 'Додати учасників';

  @override
  String get editChannel1 => 'Редагувати канал';

  @override
  String get deleteChannel => 'Видалити канал';

  @override
  String get thisActionCannotBeUndone => 'Цю дію не можна скасувати';

  @override
  String get deleteChannel1 => 'Видалити канал?';

  @override
  String get leaveChannel => 'Залишити канал';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Ви більше не отримуватимете повідомлень';

  @override
  String get leaveChannel1 => 'Вийти з каналу?';

  @override
  String get inviteOthersToJoin => 'Запросіть інших приєднатися';

  @override
  String get channelId => 'ID каналу';

  @override
  String get channelIdCopiedToClipboard =>
      'Ідентифікатор каналу скопійовано в буфер обміну';

  @override
  String get channelOwner => 'ВЛАСНИК КАНАЛУ';

  @override
  String get roomManagement => 'УПРАВЛІННЯ КІМНАТАМИ';

  @override
  String get changePassword1 => 'Змінити пароль';

  @override
  String get detayPaneli => 'Панель деталей';

  @override
  String get dilLanguage => 'Мова';

  @override
  String get hedefDil1 => 'Хедеф Діл:';

  @override
  String get sistemiOnar => 'Система ремонту';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Напишіть яскраве речення або цитату, щоб залучити читачів.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Ви можете додати короткий підзаголовок або контекст.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Завантажте власну фонову фотографію або налаштуйте градієнти кольорів.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Дайте своїй історії яскраву назву';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Я володію авторським правом на цю історію.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Ця історія містить вміст для дорослих.';

  @override
  String get codexOriginals1 => 'Оригінали Кодексу';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Найбільш читані та обговорювані історії спільнотою';

  @override
  String get enCokOkunan10Hikaye => '10 найпопулярніших історій';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Магія, пригоди, школа та захоплюючий всесвіт';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Приховані дорогоцінні камені з високим рейтингом, які чекають на відкриття';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Керуйте безпекою свого облікового запису та налаштуваннями користувача.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Заробляйте на своїх роботах, покращуйте свій статус автора та приєднуйтеся до подій.';

  @override
  String get toplulukEtkinlikler => 'Спільнота та події';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Правила платформи, умови використання та політика конфіденційності.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Доступ до інструментів управління системою, модерації, фінансів і демонстрації.';

  @override
  String get kutuphane => 'Бібліотека';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Створіть роман чи оповідання';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Цей канал призначений для сповіщень у програмі.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Надсилає сповіщення емодзі на основі мови пристрою.';

  @override
  String get addPeopleToRoom => 'Додайте людей до кімнати';

  @override
  String get searchMembers1 => 'Пошук учасників';

  @override
  String get noAccessibleMembersFound => 'Доступних учасників не знайдено.';

  @override
  String get roomName => 'Назва кімнати';

  @override
  String get categoryName => 'Назва категорії';

  @override
  String get voiceRoomFree => 'Голосова кімната (безкоштовно)';

  @override
  String get imageUrlOptional => 'URL-адреса зображення (необов’язково)';

  @override
  String get perdePitch => 'крок';

  @override
  String get syncStats => 'Синхронізація статистики';

  @override
  String get shareToChannel => 'Поділитися на каналі';

  @override
  String commentCountYorum(int count) {
    return '$count Коментарі';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Історії • $stories Підписники';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Створено за допомогою Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price монет/місяць';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes хв';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Слова';
  }

  @override
  String durumStatus(String status) {
    return 'СТАТУС: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'РОЗМІР ЛОГОТИПА: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'ДАТА: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Введіть тег і натисніть Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Введіть назву символу та натисніть Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Ексклюзивні серії, які можна прочитати лише на Codex';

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
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Маркер $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Я $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Систему відремонтовано: $result';
  }

  @override
  String get varsayilan => 'ЗА ПРОМОВЧАННЯМ';

  @override
  String get ornBolum4tenDiyalog =>
      'Наприклад, незабутній діалог із розділу 4...';

  @override
  String get profilFotografiSubtitle =>
      'Круглий аватар, який з’являтиметься у ваших історіях і коментарях.';

  @override
  String get kapakFotografiSubtitle =>
      'Широке зображення, яке відображатиметься у верхній частині вашого профілю. Рекомендовано: 1500x500 пікселів';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName подарував вам розділ \"$senderName\"!';
  }

  @override
  String get birOkur => 'Читач';

  @override
  String get codysStudyo => 'СТУДІЯ КОДИ';

  @override
  String get yeniCodysTeaserOlustur => 'Створіть новий тизер Коді';

  @override
  String get codysYayinla => 'Опублікувати Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Опублікуйте тизер Коді на Explore';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. Підключення історії (необов’язково)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Пов’яжіть тизер Коді з одним із ваших опублікованих історій.';

  @override
  String get alintiTeaserMetni => '2. Текст цитати та тизера';

  @override
  String get yazarNotuAciklama => '3. Примітка автора / опис (необов\'язково)';

  @override
  String get gorselDegradeTasarimi => '4. Візуальний та градієнтний дизайн';

  @override
  String get bagimsizCodys => 'Незалежні Коді';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'У вас немає опублікованих історій. Ви також можете опублікувати Cody\'s самостійно.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Ви повинні увійти, щоб поділитися Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Коді успішно опубліковано! 🎉';

  @override
  String get codysOlusturCodex => 'Створіть код Коді';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Ви впевнені, що хочете видалити вузол \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" видалено.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Прочитайте цю дивовижну інтерактивну історію в додатку Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Напишіть короткий опис, щоб захопити читачів. Це демонстраційний текст для вашої історії...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Не вдалося створити пароль: $error';
  }

  @override
  String get buradanBaslaUst => '1. ПОЧНІТЬ ТУТ';

  @override
  String get hikayeSonuUst => 'КІНЕЦЬ ІСТОРІЇ';

  @override
  String get kararNoktasiUst => 'ТОЧКА РІШЕННЯ';

  @override
  String get son => 'Кінець';

  @override
  String get eksik => 'Відсутня';

  @override
  String get baslikZorunlu => 'НАЗВА *';

  @override
  String get kategoriZorunlu => 'КАТЕГОРІЯ *';

  @override
  String get dilZorunlu => 'МОВА *';

  @override
  String get hedefKitle => 'ЦІЛЬОВА АУДИТОРІЯ';

  @override
  String get kapakResmiUst => 'ЗОБРАЖЕННЯ ОБКЛАДИНКИ';

  @override
  String get orijinal => 'Оригінал';

  @override
  String get isimsizHikaye => 'Історія без назви';

  @override
  String get azOnce => 'Просто зараз';

  @override
  String get begen => 'Подобається';

  @override
  String get yorum => 'коментар';

  @override
  String get hediye => 'Подарунок';

  @override
  String get geri => 'Назад';

  @override
  String get yetiskin => 'зрілий';

  @override
  String get karakterler => 'Персонажі';

  @override
  String get evet => 'так';

  @override
  String get hayir => 'немає';

  @override
  String get genel => 'Загальний';

  @override
  String get detaylar => 'Подробиці';

  @override
  String get ayarlar => 'Налаштування';

  @override
  String get yeniHikayeOlustur => 'Створити нову історію';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Визначте основну інформацію вашої історії';

  @override
  String get anonim => 'Анонім';

  @override
  String get bolumlerUpper => 'РОЗДІЛИ';

  @override
  String get yazarUpper => 'АВТОР';

  @override
  String get yorumlarUpper => 'КОМЕНТАРІ';

  @override
  String get duetBadge => 'ДУЕТ';

  @override
  String get interaktifUpper => 'ІНТЕРАКТИВНА';

  @override
  String get goruntulenmeStat => 'Перегляди';

  @override
  String get begeniStat => 'Лайки';

  @override
  String get yorumStat => 'Коментарі';

  @override
  String get kelimeStat => 'Слова';

  @override
  String get okumaStat => 'Час читання';

  @override
  String get yayinTarihiLabel => 'Дата публікації';

  @override
  String get durumLabel => 'Статус';

  @override
  String get dilLabel => 'Мова';

  @override
  String get telifLabel => 'Авторське право';

  @override
  String get hedefKitleLabel => 'Цільова аудиторія';

  @override
  String get kelimeSuffix => 'слова';

  @override
  String get dakikaSuffix => 'хв';

  @override
  String get saatSuffix => 'ч';

  @override
  String bolumParam(Object number) {
    return 'Розділ $number';
  }

  @override
  String get badgeOriginal => 'ОРИГІНАЛ';

  @override
  String get readsCountSuffix => 'Читає';

  @override
  String get likesCountSuffix => 'Лайки';

  @override
  String get collectionNightReadsTitle => 'Нічні читання';

  @override
  String get collectionNightReadsSubtitle =>
      'Захоплюючі таємничі та трилерні історії перед сном';

  @override
  String get collectionEpicWorldsTitle => 'Епічні світи';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Чарівні королівства, дракони та легендарні подорожі';

  @override
  String get collectionHeartbeatTitle => 'Серцебиття';

  @override
  String get collectionHeartbeatSubtitle =>
      'Пристрасні романи, незабутні зустрічі та бурхливі емоції';

  @override
  String get tagTrailers => '🎬 Трейлери';

  @override
  String get tagAudio => '🎙️ Аудіо';

  @override
  String get tagNewDiscoveries => '✨ Нові відкриття';

  @override
  String get startCodysFeed => 'Запустіть стрічку Коді';

  @override
  String get firstChapter => 'Глава 1';

  @override
  String get untitledBook => 'Книга без назви';

  @override
  String get tagGlobal => 'Глобальний';

  @override
  String get enYeni => 'Найновіший';

  @override
  String get sonuc => 'Результати';

  @override
  String get aboutUs => 'Про нас';

  @override
  String get rules => 'Правила спільноти';

  @override
  String get contact => 'Контакти та підтримка';

  @override
  String get legalNotice => 'Юридична інформація';

  @override
  String get aboutUsTitle => 'Про Кодекс';

  @override
  String get aboutUsContent =>
      'ЛАСКАВО ПРОСИМО В CODEX - МАЙБУТНЄ ЦИФРОВОГО РОЗПОВІДУВАННЯ\n\n1. ХТО МИ\nCodex — це інтерактивна платформа нового покоління для читання оповідань і творчого написання, розроблена для читачів і авторів у всьому світі. Ми поєднуємо захоплюючий візуальний дизайн, механізми вибору розповіді на основі гілок, дискусії спільноти та монетизацію творців у безперебійний міжплатформний досвід, доступний в Інтернеті, iOS та Android.\n\n2. ІНТЕРАКТИВНЕ ЧИТАННЯ\n- Вибір читача: формуйте сюжетну лінію в ключових точках перехрестя та досліджуйте альтернативні закінчення.\n- Короткі цитати Коді: відкрийте для себе захоплюючі сюжетні моменти, цитати та тизери, створені за допомогою власних градієнтних карток.\n- Аудіо та оповідання: слухайте історії з насиченим оповіданням і захоплюючим відтворенням звукової доріжки.\n- Живі обговорення та внутрішні коментарі: спілкуйтеся з іншими читачами безпосередньо в абзацах розділу.\n\n3. ДЛЯ ПИСЬМЕННИКІВ ТА ТВОРЦІВ\n- Монетизація творців: отримуйте дохід від своїх історій за допомогою преміальних блокувань розділів, чайових читачів і ексклюзивних авторських підписок.\n- Creator Studio: створюйте чернетки історій, керуйте таблицями персонажів, установлюйте вузли гілок, відстежуйте аналітику та налаштовуйте ціни на розблокування розділів.\n- Значки перевірених авторів: створюйте репутацію, ставайте помітними на популярних рекламних щитах і виводьте прибутки безпосередньо на свій банківський рахунок.\n\n4. ГЛОБАЛЬНА ДОСТУПНІСТЬ\nCodex локалізовано на 60 мов світу з миттєвим перекладом і адаптивним веб-дизайном, що дає змогу оповідачам і читачам на всіх континентах.\n\nМісія: надати кожному голосу можливість розповісти свою історію та надати читачам безмежні захоплюючі світи.';

  @override
  String get communityRulesTitle => 'Правила спільноти та правила вмісту';

  @override
  String get communityRulesContent =>
      'ПРАВИЛА СПІЛЬНОТИ CODEX ТА ПОЛІТИКА ЩОДО ЗМІСТУ\nОстаннє оновлення: 2026\n\n1. ПОВАГА ТА БЕЗПЕКА\nCodex — це гостинне співтовариство для творчого самовираження. Ми зберігаємо нульову терпимість до:\n- Переслідування, знущання, погрози чи ворожі висловлювання щодо раси, етнічного походження, релігії, інвалідності, статі чи сексуальної орієнтації.\n- Doxxing, розголошення особистих даних або видавання себе за інших осіб чи творців.\n\n2. ІНТЕЛЕКТУАЛЬНА ВЛАСНІСТЬ ТА ОРИГІНАЛЬНА РОБОТА\n- Ви зберігаєте 100% своїх прав інтелектуальної власності на оригінальні історії, опубліковані на Codex.\n- Суворо заборонено плагіат, копіювання, переклад без явного дозволу або завантаження захищених авторським правом робіт.\n- Повторне порушення авторських прав призводить до остаточного призупинення облікового запису та видалення вмісту.\n\n3. ВМІСТ ДЛЯ ДОЛІЛІХ ТА ДІЛЬКИЙ\n- Історії, що містять теми для дорослих (насильство, відвертий роман, психологічні трилери), повинні бути належним чином позначені міткою 18+ для дорослих після публікації.\n- Відвертий вміст без міток або вміст, який завдає шкоди неповнолітнім, буде негайно видалено назавжди.\n\n4. СПРАВЕДЛИВЕ ВИКОРИСТАННЯ ТА ПОВЕДІНКА В СПІЛЬНОТІ\n- Не розсилайте спамом розділи коментарів, дошки обговорень або списки для читання рекламними посиланнями чи нерелевантним вмістом.\n- Маніпулювання показниками читання, штучне підвищення голосів або ботинг облікових записів суворо заборонено.';

  @override
  String get contactUsTitle => 'Контактний і довідковий центр';

  @override
  String get contactUsContent =>
      'ПОТРІБНА ДОПОМОГА АБО МАЄТЕ ЗАПИТАННЯ? МИ ТУТ ДЛЯ ВАС\n\n1. ЕЛЕКТРОННА ПОШТА ОФІЦІЙНОЇ ПІДТРИМКИ\nЩоб отримати технічну допомогу, запити щодо облікового запису, запитання щодо оплати/гаманця чи загальний відгук:\n- Електронна адреса: hello@codexstories.com\n- Типовий час відповіді: протягом 24-48 робочих годин.\n\n2. ПІДТРИМКА АВТОРА ТА ПЕРЕВІРКИ\nЯкщо ви письменник, який подає заявку на отримання статусу підтвердженого значка, партнерства з доходами від підписки або запити щодо контракту:\n- Префікс рядка теми: [Підтримка авторів] або [Запит на перевірку]\n- Надіслати на адресу: hello@codexstories.com\n\n3. ПОВІДОМЛЕННЯ ПРО ВИДАЛЕННЯ АВТОРСЬКИХ ПРАВ ТА DMCA\nЯкщо ви вважаєте, що вміст Codex порушує ваші авторські права, надайте:\n- Ідентифікація твору, захищеного авторським правом.\n- URL/посилання на правопорушний матеріал.\n- Підтвердження права власності та контактна інформація.\n- Надішліть на адресу: hello@codexstories.com із темою [Повідомлення про захист авторських прав у цифрову епоху].\n\n4. СОЦІАЛЬНЕ ТА СПІЛЬНОТА\nСлідкуйте за нашими офіційними каналами, щоб дізнаватися про оновлення платформи, письменницькі конкурси та завдання з читання.';

  @override
  String get legalDisclosureFullContent =>
      'ЮРИДИЧНА ІНФОРМАЦІЯ, ПОЛІТИКА МОНЕТИЗАЦІЇ ТА ВІДМОВА ВІД ВІДПОВІДАЛЬНОСТІ\nОстаннє оновлення: 2026\n\n1. ЕКОНОМІКА ЦИФРОВИХ МОНЕТ\n- Монети, придбані в Codex, є віртуальними товарами в програмі, які використовуються виключно для розблокування преміум-розділів, підказок авторам і доступу до ексклюзивного вмісту.\n- Віртуальні монети не мають грошового еквівалента і не можуть бути відшкодовані або передані за межі платформи.\n\n2. ПРИХОДИ ТА ВИВЕДЕННЯ КОШТІВ\n- Перевірені письменники, які заробляють монети за допомогою заблокованих розділів, абонементів для передплати та підказок, можуть вимагати виплати за допомогою гаманця Writer Wallet.\n- Запити на виплати підпадають під дію мінімальних порогів зняття, стандартної перевірки обробки та регіональних податкових норм.\n\n3. КОМІСІЯ ЗА ПЛАТФОРМУ ТА ОПЕРАЦІЙНІ ВИТРАТИ\n- Codex зберігає стандартну плату за платформу для покриття серверної інфраструктури, зберігання даних у хмарі, комісійних платіжного процесора та постійного обслуговування функцій.\n\n4. ВІДМОВА ВІД ВІДПОВІДАЛЬНОСТІ\n- Усі історії, коментарі та обговорення, створені користувачами, представляють виключно погляди відповідних авторів.\n- Codex не гарантує, що служба буде безперебійною або без помилок, але прагне до максимальної надійності та цілісності даних.';

  @override
  String get webGuestBannerText =>
      'Будь ласка, увійдіть, щоб читати історії та розділи на Codex.';

  @override
  String get storyPricingSettings => 'Налаштування ціни історії';

  @override
  String get manageStory => 'Керувати';

  @override
  String get notificationsSeoDesc => 'Центр сповіщень та відгуків Codex.';

  @override
  String get notificationsSubtitle =>
      'Діяльність із вашими історіями, спілкуванням із читанням і оголошеннями спільноти';

  @override
  String get markAllReadSuccess => 'Усі сповіщення позначено як прочитані.';

  @override
  String get supportAndFeedback => 'Підтримка та відгук';

  @override
  String get noNotificationsYet => 'Ще немає сповіщень.';

  @override
  String get contactCodexTeam => 'Зверніться до команди Codex';

  @override
  String get contactCodexTeamDesc =>
      'Поділіться з нами своїми відгуками, ідеями щодо функцій або технічними проблемами.';

  @override
  String get feedbackSentSuccess => 'Ваш відгук успішно надіслано. дякую!';

  @override
  String get loginToViewNotifications => 'Увійдіть, щоб переглянути сповіщення';

  @override
  String get leaderboardSeoDesc =>
      'Таблиця лідерів Codex: найпопулярніші письменники, популярні твори та найактивніші читачі.';

  @override
  String get leaderboardSubtitle =>
      'Найпопулярніші письменники, популярні твори та найактивніші читачі Codex';

  @override
  String get metricReads => 'Читає';

  @override
  String get liste => 'Список';

  @override
  String get alinti => 'Цитата';

  @override
  String get kategorilerVeKanallar => 'Категорії та канали';

  @override
  String get tartismaBaslatAciklama =>
      'Поділіться своїми думками зі спільнотою, задайте запитання або обговоріть теорії.';

  @override
  String get reklamKoduHtmlScript =>
      'Рекламний код (HTML / сценарій / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'швидко опублікувати';

  @override
  String get gundemdekiKonular => 'Популярні теми';

  @override
  String get ilkTartismayiSenBaslat =>
      'Тут ще не відкрито жодної теми. Будь першим, хто почне обговорення!';

  @override
  String get etiketEkleHint =>
      'Додайте теги (наприклад, #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Зміст обговорення';

  @override
  String get hikayeBagla => 'Прикріпіть історію';

  @override
  String get reklamKoduHint =>
      'Вставте тут свій код <script>...</script> або <ins class=\'adsbygoogle\'>...</ins>';

  @override
  String get inceleDetay => 'Досліджуйте';

  @override
  String get sohbetlerdeAra => 'Пошук в чатах...';

  @override
  String get bannerBaslik => 'Заголовок банера';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Дозволяє розміщувати нативну та сценарійну рекламу на веб-сайті.';

  @override
  String get saatOnce => 'годин тому';

  @override
  String get lutfenBirBaslikGirin => 'Будь ласка, введіть назву';

  @override
  String get sponsorlu => 'Спонсорована';

  @override
  String get sponsorluIcerik => 'Спонсорований вміст';

  @override
  String get gorsel => 'Зображення';

  @override
  String get kanallardaAra => 'Шукати в каналах...';

  @override
  String get sen => 'Ви';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Обговорення успішно опубліковано!';

  @override
  String get oku => 'Прочитайте';

  @override
  String get tartismaIcerikHint => 'які ваші думки Пишіть подробиці тут...';

  @override
  String get hikayeSec => 'Виберіть історію';

  @override
  String get tartismaBasligiHint =>
      'Напишіть переконливий заголовок, який підсумовує основну тему...';

  @override
  String get sponsorluIcerikAciklama =>
      'Підібрані рекомендації та оголошення видавців для нашої спільноти.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'Посилання скопійовано в буфер обміну!';

  @override
  String get haftaninYazarlari => 'Письменники тижня';

  @override
  String get egik => 'Курсив';

  @override
  String get birHataOlustu => 'Сталася помилка';

  @override
  String get teoriVeInceleme => 'Теорія та огляд';

  @override
  String get yenile => 'Оновити';

  @override
  String get gorselEkle => 'Додати зображення';

  @override
  String get ayarlarBasariylaKaydedildi => 'Налаштування успішно збережено!';

  @override
  String get lutfenBirIcerikGirin => 'Будь ласка, введіть вміст обговорення';

  @override
  String get yazarlarYukleniyor => 'Завантаження авторів...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Спеціальні налаштування банера спонсора/реклами';

  @override
  String get sonucBulunamadi => 'Результатів не знайдено';

  @override
  String get ornekBannerAciklama =>
      'наприклад: Відкрийте для себе наш новий фентезі-серіал зараз!';

  @override
  String get yeniBirTartismaBaslat => 'Розпочати нове обговорення';

  @override
  String get iptal => 'Скасувати';

  @override
  String get dakikaOnce => 'хвилин тому';

  @override
  String get mesajlar => 'Повідомлення';

  @override
  String get toplulukKurallariKisa =>
      'Використовуйте шанобливу мову, попереджайте про спойлери та поважайте авторські права.';

  @override
  String get ornekBannerBaslik => 'наприклад: Рекомендована книга тижня';

  @override
  String get birKanalSecin => 'Виберіть канал';

  @override
  String get reklamAyarlariniKaydet => 'Зберегти налаштування реклами';

  @override
  String get bannerHedefBaglanti => 'Цільове посилання на банер (URL)';

  @override
  String get kanallar => 'Канали';

  @override
  String get reklamlariEtkinlestir => 'Увімкнути рекламу';

  @override
  String get tartismaBasligi => 'Назва дискусії';

  @override
  String get kalin => 'жирний';

  @override
  String get hikayeAraHint => 'Шукати назву або автора історії...';

  @override
  String get bagliHikaye => 'Прикріплена історія';

  @override
  String get yeniBirSohbetBaslatin =>
      'Знайдіть або скористайтеся кнопкою нового повідомлення, щоб почати спілкуватися з читачем або письменником.';

  @override
  String get tartismayiYayinla => 'Опублікувати обговорення';

  @override
  String get profil => 'Профіль';

  @override
  String get yazarlikTavsiyesi => 'Написання консультацій';

  @override
  String get kod => 'Код';

  @override
  String get reklamYonetimi => 'Управління рекламою';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Поділіться своїми думками, теоріями чи запитаннями зі спільнотою...';

  @override
  String get reklamYonetimiAciklama =>
      'Налаштуйте рекламні та спонсорські місця на веб-сайті.';

  @override
  String get toplulukKurallari => 'Правила спільноти';

  @override
  String get hikayeHakkinda => 'Про історію';

  @override
  String get bannerAciklama => 'Опис банера';

  @override
  String get bannerGorselUrl => 'URL-адреса зображення банера';

  @override
  String get direktMesajlar => 'Прямі повідомлення';

  @override
  String get kesfet => 'Досліджуйте';

  @override
  String get birSohbetSecin => 'Виберіть чат';

  @override
  String get pulseSixtyLanguagesLiterature => 'Література 60 мовами';

  @override
  String get pulseAudioStoriesAndNarration => 'Аудіоісторії та оповідання';

  @override
  String get pulseInteractiveAndCoAuthored => 'Інтерактивні та співавторські';

  @override
  String get pulseWriterAndReaderClubs => 'Клуби авторів та читачів';

  @override
  String get appleSignInAdminTitle => 'Вхід через Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Показати або приховати параметр Вхід через Apple для користувачів веб-сайту та мобільних пристроїв.';

  @override
  String get secureAuthNote =>
      'Безпечний та зашифрований вхід • Ваша конфіденційність захищена';

  @override
  String get kitapKulubu => 'Книжковий клуб';

  @override
  String get yazarlikTavsiyeleri => 'Поради письменникам';

  @override
  String get karakterAnalizi => 'Аналіз персонажів';

  @override
  String get evrenTasarimi => 'Створення світів';

  @override
  String get sesliHikayeler => 'Аудіоісторії';

  @override
  String get codexUyesi => 'Учасник Codex';

  @override
  String get tartisma => 'Обговорення';

  @override
  String get tumAkis => 'Уся стрічка';

  @override
  String get populerVeTrend => 'Популярне та тренди';

  @override
  String get benimBasliklarim => 'Мої теми';

  @override
  String get okur => 'Читач';

  @override
  String get anladim => 'ЗРОЗУМIЛО';

  @override
  String get baglantiyiKopyala => 'Скопіювати посилання';

  @override
  String get tartisBaglantiKopyalandi =>
      'Посилання на обговорення скопійовано в буфер обміну!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Ви впевнені, що хочете видалити цей коментар?';

  @override
  String get yorumuSil => 'Видалити коментар';

  @override
  String get userProfileNotFoundDesc =>
      'Профіль користувача не існує або був видалений.';

  @override
  String get accountDeleted => 'Акаунт видалено';

  @override
  String get accountDeletedDesc =>
      'Цей користувач видалив свій обліковий запис або він більше не активний.';

  @override
  String get yazaraAboneOl => 'Підписатися на автора';

  @override
  String get jetonPaketleri => 'Пакети монет';

  @override
  String get codyBaglantisiKopyalandi =>
      'Посилання Cody\'s скопійовано в буфер обміну!';

  @override
  String get seckinIcerik => 'Преміум-контент';

  @override
  String get yazarProfilineGit => 'ПЕРЕЙТИ ДО ПРОФІЛЮ';

  @override
  String get kayitliKitaplar => 'Збережені історії';

  @override
  String get kutuphanemdeAraHint => 'Пошук у бібліотеці (назва, автор)...';

  @override
  String get sonEklenenler => 'Нещодавно додані';

  @override
  String get sonOkunanlar => 'Нещодавно прочитані';

  @override
  String get dilVeBolge => 'Мова та регіон';

  @override
  String get gorselIipucu => 'Порада щодо зображення';

  @override
  String get galeriyiAc => 'Відкрити галерею';

  @override
  String get versiyon => 'Версія';

  @override
  String get bugunKatildin => 'Приєднався сьогодні';

  @override
  String get bugunKatildi => 'Приєднався сьогодні';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'У вас ще немає підписок на авторів.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Ви можете підписатися на улюблених авторів, щоб підтримати їх.';

  @override
  String get toplamAbonelik => 'Всього підписок';

  @override
  String get sizeOzelAvantajlar => 'Ваші ексклюзивні переваги:';

  @override
  String get bolumOkundu => 'розд. прочитано';

  @override
  String get kararSorusu => 'Питання для рішення';

  @override
  String get kararSorusuOrnek => 'напр., Чи повинна Сара відкрити двері?';

  @override
  String get henuzAbonenizBulunmuyor => 'У вас ще немає підписників.';

  @override
  String get satinAlAction => 'КУПИТИ';

  @override
  String get tumunuSatinAl => 'Купити всі розділи';

  @override
  String get tumBolumleriTekSeferdeAc => 'Розблокувати всі розділи за один раз';

  @override
  String get tumBolumlerAcildi => 'Всі розділи розблоковано! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Ціни успішно оновлено! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Налаштуйте ціни на розділи та пакетне розблокування';

  @override
  String get yetersizBakiyeHata => 'Недостатньо коштів або сталася помилка.';

  @override
  String get readAction => 'Читати';

  @override
  String get inceleAction => 'Переглянути';

  @override
  String get yeniListeOlustur => 'Створити новий список';

  @override
  String get koleksiyonOlusturuldu => 'Колекцію створено!';

  @override
  String get listeyiSil => 'Видалити список';

  @override
  String get listeSilindi => 'Список видалено.';

  @override
  String get inLibrary => 'У бібліотеці';

  @override
  String get addToLibrary => 'Додати до бібліотеки';

  @override
  String get harikaExclamation => 'Чудово!';

  @override
  String get abonelereSunulanAvantajlar => 'Переваги для підписників:';

  @override
  String get toplamAbone => 'Всього підписників';

  @override
  String get communityNewsHeadline => 'Пульс спільноти';

  @override
  String get communityLiveBadge => 'НАЖИВО';

  @override
  String communityUserJoined(String name) {
    return '$name приєднався(лась) до Codex! Ласкаво просимо! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name опублікував(ла) свою першу книгу: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name поділився(лась) новою історією: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» зараз у тренді! 🔥';
  }

  @override
  String get communityJustNow => 'Щойно';

  @override
  String get communityViewAction => 'Переглянути';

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
  String get exploreSubtitle => 'Відкрийте для себе історії, світи та авторів';

  @override
  String get popularGenres => 'Популярні жанри';

  @override
  String get genresCountSuffix => 'Жанри';

  @override
  String get curatedBadge => 'Добірка';

  @override
  String get topTenBadge => 'ТОП 10';

  @override
  String get trendingRankBadge => 'В ТРЕНДІ';

  @override
  String get storyCountUnit => 'творів';

  @override
  String get codexOriginalBadge => 'CODEX ОРИГІНАЛ';

  @override
  String get newReleases => 'Новинки';

  @override
  String get popularAuthors => 'Популярні автори';

  @override
  String get anonymousUser => 'Анонім';

  @override
  String get newBadge => 'НОВЕ';

  @override
  String get chapterDecisionPoll => 'ОПИТУВАННЯ РІШЕННЯ В КІНЦІ РОЗДІЛУ';

  @override
  String get pollClosed => 'Завершено';

  @override
  String pollSubtitleDesc(int count) {
    return 'Автор може створити наступний розділ за результатами голосування • $count голосів';
  }

  @override
  String pollVoteCount(int count) {
    return '$count голосів';
  }

  @override
  String get endOfChapterPollTitle =>
      'Опитування рішення / передбачення в кінці розділу';

  @override
  String get addEndOfChapterPoll => 'Додати опитування в кінці розділу';

  @override
  String get endOfChapterPollDesc =>
      'Читачі можуть голосувати за розвиток сюжету наприкінці розділу.';

  @override
  String get updateChapterAndPollDesc =>
      'Оновити зміни та налаштування опитування.';

  @override
  String get pollBadge => 'Опитування';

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
