// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Кодекс';

  @override
  String get codyTitle => 'Коди';

  @override
  String get codySubtitle =>
      'Находите новые истории, проводя пальцем по экрану';

  @override
  String get publish => 'Опубликовать';

  @override
  String get selectStoryOptional => '1. Выберите «История» (необязательно).';

  @override
  String get noStoryNeeded =>
      'Вам не обязательно связывать свой пост с историей.';

  @override
  String get independentPost => 'Независимая почта';

  @override
  String get selectColor => 'Выберите цвет';

  @override
  String get sendMessage => 'Отправить как сообщение';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nЯ обнаружил этого замечательного Коди в приложении Кодекс! ✨\nЗагрузите сейчас: play.google.com/store/apps/details?id=com.codex.story.official.';
  }

  @override
  String get createCody => 'Создать Коди';

  @override
  String get livePreview => 'ПРЯМОЙ ПРОСМОТР';

  @override
  String get quoteHint => 'Напишите здесь яркую цитату...';

  @override
  String get gradientPresets => 'Пресеты градиента';

  @override
  String get codySuccess => 'Коди успешно добавил! 🎉';

  @override
  String get codyEmpty => 'Коди пока нет.';

  @override
  String get saved => 'Сохранено';

  @override
  String get savedTeasersSubtitle => 'Ваши сохраненные сообщения';

  @override
  String get noSavedTeasers => 'Вы еще не сохранили ни одной публикации.';

  @override
  String get readingList => 'СПИСОК ЧТЕНИЯ';

  @override
  String get premiumMembership => 'Премиум-членство';

  @override
  String get premiumBenefit => 'Неограниченное чтение и запись';

  @override
  String get readingHistory => 'Чтение истории';

  @override
  String get coinStore => 'Магазин монет';

  @override
  String get dayMode => 'Дневной режим';

  @override
  String get nightMode => 'Ночной режим';

  @override
  String get helpSupport => 'Помощь и поддержка';

  @override
  String get shareApp => 'Поделиться приложением';

  @override
  String get viewProfile => 'Посмотреть профиль';

  @override
  String get shareAppText =>
      'Codex — платформа для чтения и написания рассказов\n\nОткройте для себя тысячи историй, напишите свою собственную!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Найти';

  @override
  String get noDiscoverContent =>
      'Пока нет контента, который можно было бы обнаружить.';

  @override
  String sharedTeaser(String title) {
    return 'Поделился кодом: $title';
  }

  @override
  String sentTo(String name) {
    return 'Отправлено на $name';
  }

  @override
  String get sendToFriend => 'Отправить другу';

  @override
  String get searchFriend => 'Ищите друзей...';

  @override
  String get ok => 'ОК';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String error(String errorMessage) {
    return 'Ошибка: $errorMessage';
  }

  @override
  String get loading => 'Загрузка...';

  @override
  String get trendingStories => 'Популярные истории 🔥';

  @override
  String get bestOfWeek => 'Лучшее за неделю';

  @override
  String get bestOfWeekDesc => 'Самые читаемые на этой неделе';

  @override
  String get hiddenGems => 'Скрытые сокровища';

  @override
  String get hiddenGemsDesc => 'Ожидание открытия';

  @override
  String get shortAndSweet => 'Короткий и сладкий';

  @override
  String get shortAndSweetDesc =>
      'Истории, которые можно закончить за один присест';

  @override
  String get featuredCollections => 'Избранные коллекции';

  @override
  String get freshAuthors => 'СВЕЖИЕ АВТОРЫ 🌟';

  @override
  String get waitingToBeDiscovered => 'ЖДЕМ, ЧТОБЫ ОТКРЫТЬ 💎';

  @override
  String get whatsYourMood => 'Какое у тебя настроение?';

  @override
  String get moodSad => 'Грустно';

  @override
  String get moodExciting => 'Захватывающий';

  @override
  String get moodRomantic => 'Романтический';

  @override
  String get moodScary => 'Страшный';

  @override
  String get moodRelaxing => 'Расслабляющий';

  @override
  String get moodMysterious => 'Таинственный';

  @override
  String get moodFunny => 'Забавный';

  @override
  String get processing => 'Обработка...';

  @override
  String get save => 'Сохранить';

  @override
  String get update => 'Обновить';

  @override
  String get add => 'Добавить';

  @override
  String get close => 'Закрыть';

  @override
  String get send => 'Отправить';

  @override
  String get share => 'Поделиться';

  @override
  String get message => 'Сообщение';

  @override
  String get linkCopied => 'Ссылка скопирована в буфер обмена';

  @override
  String get edit => 'Редактировать';

  @override
  String get remove => 'Убрать';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get status => 'Статус';

  @override
  String get reject => 'Отклонить';

  @override
  String get pay => 'Оплатить';

  @override
  String get price => 'Цена';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get all => 'Все';

  @override
  String loginFailed(String error) {
    return 'Ошибка входа: $error';
  }

  @override
  String generalError(String message) {
    return 'Общая ошибка: $message';
  }

  @override
  String get googleUser => 'Пользователь Google';

  @override
  String get defaultBioReader => 'Привет, я новый читатель!';

  @override
  String get defaultBioWriter => 'Привет, я новый писатель!';

  @override
  String get fillAllFields => 'Пожалуйста, заполните все поля.';

  @override
  String get ageRestrictionError =>
      'Вам должно быть не менее 13 лет, чтобы использовать приложение.';

  @override
  String get unknownError => 'Произошла ошибка, попробуйте еще раз.';

  @override
  String get login => 'Войти';

  @override
  String get signup => 'Регистрация';

  @override
  String get email => 'Эл. почта';

  @override
  String get invalidEmail => 'Введите корректный адрес эл. почты.';

  @override
  String get username => 'Имя пользователя';

  @override
  String get usernameHint => 'Напр: книжный_червь';

  @override
  String get usernameLengthError => 'Минимум 4 символа.';

  @override
  String get usernameSpaceError => 'Не может содержать пробелы.';

  @override
  String get password => 'Пароль';

  @override
  String get passwordLengthError => 'Минимум 6 символов.';

  @override
  String get gender => 'Пол';

  @override
  String get female => 'Женский';

  @override
  String get male => 'Мужской';

  @override
  String get preferNotToSay => 'Не указывать';

  @override
  String get birthDate => 'Дата рождения';

  @override
  String get select => 'Выбрать';

  @override
  String get or => 'или';

  @override
  String get google => 'Гугл';

  @override
  String get noAccountSignup => 'Нет аккаунта? Регистрация';

  @override
  String get haveAccountLogin => 'Уже есть аккаунт? Войти';

  @override
  String get oneLastStep => 'Последний шаг! 🎉';

  @override
  String get completeInfoToContinue =>
      'Заполните информацию, чтобы продолжить.';

  @override
  String get chooseUsername => 'Выберите имя пользователя';

  @override
  String get completeRegistration => 'Завершить регистрацию';

  @override
  String get loginNeededTitle => 'Требуется вход';

  @override
  String get loginNeededSubtitle =>
      'Вам необходимо войти в систему, чтобы выполнить это действие.';

  @override
  String get signInWithGoogle => 'Войти через Google';

  @override
  String get signInWithApple => 'Войти через Apple';

  @override
  String get otherLoginOptions => 'Другие варианты входа';

  @override
  String get writerPortal => 'Портал автора';

  @override
  String get continuingStories => 'В ПРОЦЕССЕ';

  @override
  String get completedStories => 'ЗАВЕРШЕНО';

  @override
  String get saving => 'СОХРАНЕНИЕ...';

  @override
  String get storyPublished => 'ИСТОРИЯ ОПУБЛИКОВАНА!';

  @override
  String get draftCreated => 'ЧЕРНОВИК СОЗДАН!';

  @override
  String get writeNewStory => 'НАПИСАТЬ НОВУЮ ИСТОРИЮ';

  @override
  String get noCompletedStories => 'Нет завершенных историй.';

  @override
  String get noStoriesYet => 'Нет историй.';

  @override
  String get untitled => 'Без названия';

  @override
  String get draft => 'Черновик';

  @override
  String get createNewStory => 'Создать историю';

  @override
  String get create => 'СОЗДАТЬ';

  @override
  String get selectCover => 'ВЫБРАТЬ ОБЛОЖКУ';

  @override
  String get storyTitleLabel => 'НАЗВАНИЕ ИСТОРИИ (ТЕМА)';

  @override
  String get categoriesLabel => 'КАТЕГОРИИ (ВЫБЕРИТЕ 1)';

  @override
  String get selectCategory => 'ВЫБРАТЬ КАТЕГОРИЮ';

  @override
  String get selectCategorySingle => 'ВЫБРАТЬ КАТЕГОРИЮ (ТОЛЬКО 1)';

  @override
  String get heroes => 'ГЕРОИ';

  @override
  String get addCharacterName => 'ДОБАВИТЬ ИМЯ ПЕРСОНАЖА';

  @override
  String get targetAudience => 'ЦЕЛЕВАЯ АУДИТОРИЯ';

  @override
  String get adultLabel => 'ДЛЯ ВЗРОСЛЫХ (+18)';

  @override
  String get descriptionIntro => 'ОПИСАНИЕ / ВСТУПЛЕНИЕ';

  @override
  String get writeIntroWithAI => 'Написать вступление с ИИ';

  @override
  String get summaryHint =>
      'Напишите вступление или краткое содержание, чтобы зацепить читателей...';

  @override
  String get addTagHint => 'Добавьте тег (Enter)';

  @override
  String get copyrights => 'АВТОРСКИЕ ПРАВА';

  @override
  String get copyrightType => 'ТИП АВТОРСКОГО ПРАВА';

  @override
  String get allRightsReserved => 'Все права защищены';

  @override
  String get allRightsReservedDesc =>
      'Автору принадлежат все права на данное произведение. Никакая его часть не может быть воспроизведена без разрешения.';

  @override
  String get publicDomain => 'Общественное достояние';

  @override
  String get publicDomainDesc =>
      'Эта работа свободна от ограничений авторских прав. Любой может использовать, изменять и распространять его.';

  @override
  String get creativeCommonsAttribution =>
      'Creative Commons (с указанием авторства)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Другие могут делиться и адаптировать эту работу, если они отдают должное автору.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (некоммерческий)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Другие могут делиться и адаптировать эту работу только для некоммерческих целей, с указанием авторства.';

  @override
  String get copyrightAccept =>
      'Я прочитал правила авторского права и подтверждаю, что моя история оригинальна.';

  @override
  String get aiRequirementWarning =>
      'Введите название, категорию и хотя бы одного персонажа для ИИ.';

  @override
  String get aiGenerating => 'ИИ пишет вступление к истории... 🤖';

  @override
  String get introCreated => 'Вступление создано! ✨';

  @override
  String get aiNoResponse => 'ИИ не смог ответить.';

  @override
  String get draftManagement => 'УПРАВЛЕНИЕ ЧЕРНОВИКАМИ';

  @override
  String get published => 'ОПУБЛИКОВАНО';

  @override
  String get completed => 'ЗАВЕРШЕНО';

  @override
  String get storyCompletedMsg =>
      'История будет отмечена как ЗАВЕРШЕННАЯ.\nЭто означает, что история закончена и новых глав не будет.';

  @override
  String get storyContinuingMsg =>
      'История снова будет отмечена как В ПРОЦЕССЕ.';

  @override
  String get completeStoryQuestion => 'Завершить историю?';

  @override
  String get continueStoryQuestion => 'Продолжить историю?';

  @override
  String get storyCompletedSuccess => 'История завершена! 🎉';

  @override
  String get storyReactivated => 'История возобновлена.';

  @override
  String get editStoryDetails => 'РЕДАКТИРОВАТЬ ДЕТАЛИ ИСТОРИИ';

  @override
  String get isStoryPaidQuestion => 'Будет ли эта история платной?';

  @override
  String get publishing => 'Публикация...';

  @override
  String get storyPublishedSuccess => 'История опубликована!';

  @override
  String get chapterUpdated => 'Глава обновлена!';

  @override
  String get chapterAdded => 'Глава добавлена';

  @override
  String get wordCountBonus => '🌟 1000+ слов! Очки заработаны.';

  @override
  String get chapterDeleted => 'Глава удалена.';

  @override
  String get deleteStoryQuestion => 'УДАЛИТЬ ИСТОРИЮ?';

  @override
  String get deleteStoryWarning => 'Это действие нельзя отменить.';

  @override
  String get yesDelete => 'ДА, УДАЛИТЬ';

  @override
  String get generalStats => 'ОБЩАЯ СТАТИСТИКА';

  @override
  String get totalWords => 'ВСЕГО СЛОВ';

  @override
  String get totalComments => 'ВСЕГО КОММЕНТАРИЕВ';

  @override
  String get totalLikes => 'ВСЕГО ЛАЙКОВ';

  @override
  String get readDuration => 'ВРЕМЯ ЧТЕНИЯ';

  @override
  String get chapterInteractionAnalysis => 'АНАЛИЗ ВЗАИМОДЕЙСТВИЯ С ГЛАВАМИ';

  @override
  String get mostRatedChapter => 'ГЛАВА С ВЫСШИМ РЕЙТИНГОМ';

  @override
  String get mostCommentedChapter => 'САМАЯ ОБСУЖДАЕМАЯ ГЛАВА';

  @override
  String get scopeAnalysis => 'АНАЛИЗ ОБЪЕМА';

  @override
  String get longestChapter => 'САМАЯ ДЛИННАЯ ГЛАВА';

  @override
  String get shortestChapter => 'САМАЯ КОРОТКАЯ ГЛАВА';

  @override
  String get noData => 'Нет данных';

  @override
  String get noChaptersAdded => 'ГЛАВЫ ЕЩЕ НЕ ДОБАВЛЕНЫ.';

  @override
  String get scheduled => 'ЗАПЛАНИРОВАНО';

  @override
  String get publishToAddChapters =>
      'ОПУБЛИКУЙТЕ ИСТОРИЮ, ЧТОБЫ ДОБАВЛЯТЬ ГЛАВЫ.';

  @override
  String get writeNewChapter => 'НАПИСАТЬ НОВУЮ ГЛАВУ';

  @override
  String get untitledChapter => 'Глава без названия';

  @override
  String get editorLoadError => 'Ошибка загрузки редактора';

  @override
  String get chapterUpper => 'ГЛАВА';

  @override
  String get aiWriterAssistant => '✨ ИИ-помощник писателя';

  @override
  String get continueStory => 'Продолжить историю';

  @override
  String get aiContinueDesc => 'Пишет на основе анализа предыдущих глав.';

  @override
  String get createDraftScene => 'Создать черновик / сцену';

  @override
  String get aiDraftDesc => 'Создать сцену, указав тему и персонажей.';

  @override
  String get fixGrammar => 'Исправить грамматику и стиль';

  @override
  String get aiFixDesc => 'Редактирует текущий текст.';

  @override
  String get sceneCreator => 'Создатель сцен';

  @override
  String get sceneTopic => 'Тема / Событие сцены';

  @override
  String get sceneTopicHint => 'Напр: Ахмет находит старый сундук...';

  @override
  String get sceneCharacters => 'Персонажи в сцене';

  @override
  String get sceneCharactersHint => 'Напр: Ахмет, Айше...';

  @override
  String get aiReadingHistory => 'Читаю предыдущие главы и продолжаю... 📖';

  @override
  String get storyContinued => 'История продолжена! ✨';

  @override
  String get turkish => 'Турецкий';

  @override
  String get english => 'Английский';

  @override
  String get russian => 'Русский';

  @override
  String get german => 'немецкий';

  @override
  String get french => 'Французский';

  @override
  String get spanish => 'испанский';

  @override
  String get italian => 'итальянский';

  @override
  String get aiThinking => 'ИИ думает... 🤖';

  @override
  String get added => 'Добавлено';

  @override
  String get aiResults => 'Результаты ИИ';

  @override
  String get publishingOptions => 'Варианты публикации';

  @override
  String get publishNow => 'Опубликовать сейчас';

  @override
  String get publishNowDesc => 'Глава мгновенно станет доступна читателям.';

  @override
  String get schedulePublish => 'Запланировать публикацию';

  @override
  String get schedulePublishDesc => 'Выберите дату и время.';

  @override
  String get selectDate => 'Выбрать дату';

  @override
  String get deleteChapter => 'Удалить главу';

  @override
  String get deleteChapterConfirm =>
      'Эта глава будет удалена безвозвратно. Вы уверены?';

  @override
  String get draftSaved => 'Черновик сохранен.';

  @override
  String get editChapter => 'Редактировать главу';

  @override
  String get newChapter => 'Новая глава';

  @override
  String get chapterTitleLabel => 'Название главы';

  @override
  String wordCount(int count) {
    return 'Количество слов: $count';
  }

  @override
  String get attention => 'ВНИМАНИЕ!';

  @override
  String get seederWarning =>
      'Этот процесс добавит тестовые данные. Продолжить?';

  @override
  String get seederSuccess => 'Тестовые данные успешно созданы!';

  @override
  String get fixingData => 'Исправление данных... Пожалуйста, подождите.';

  @override
  String get dataFixed => 'Данные успешно исправлены!';

  @override
  String get logoUpdated => 'ЛОГОТИП ОБНОВЛЕН!';

  @override
  String get logoReset => 'ЛОГОТИП СБРОШЕН ПО УМОЛЧАНИЮ.';

  @override
  String get paymentSuccess => 'ОПЛАТА ПРОШЛА УСПЕШНО.';

  @override
  String get requestRejected => 'ЗАПРОС ОТКЛОНЕН';

  @override
  String get userVerified => 'ПОЛЬЗОВАТЕЛЬ ПОДТВЕРЖДЕН!';

  @override
  String get featuredLimitError => 'МАКСИМУМ 5 КНИГ ДЛЯ ВИТРИНЫ.';

  @override
  String get addedToFeatured => 'КНИГА ДОБАВЛЕНА НА ВИТРИНУ!';

  @override
  String get removedFromFeatured => 'КНИГА УДАЛЕНА С ВИТРИНЫ!';

  @override
  String get addNewPackage => 'ДОБАВИТЬ НОВЫЙ ПАКЕТ';

  @override
  String get editPackage => 'РЕДАКТИРОВАТЬ ПАКЕТ';

  @override
  String get coinAmountHint => 'КОЛИЧЕСТВО МОНЕТ (НАПР: 100)';

  @override
  String get priceHint => 'ЦЕНА (TL) (НАПР: 39.99)';

  @override
  String get deleteConfirmation => 'УДАЛИТЬ?';

  @override
  String get packageDeleteWarning => 'ЭТОТ ПАКЕТ БУДЕТ УДАЛЕН.';

  @override
  String get adminPanel => 'ПАНЕЛЬ АДМИНИСТРАТОРА';

  @override
  String get dashboard => 'ПАНЕЛЬ УПРАВЛЕНИЯ';

  @override
  String get sales => 'ПРОДАЖИ';

  @override
  String get payments => 'ПЛАТЕЖИ';

  @override
  String get approvals => 'ПОДТВЕРЖДЕНИЯ';

  @override
  String get store => 'МАГАЗИН';

  @override
  String get showcase => 'ВИТРИНА';

  @override
  String get settings => 'НАСТРОЙКИ';

  @override
  String get generalStatus => 'ОБЩИЙ СТАТУС';

  @override
  String get totalRevenue => 'ОБЩИЙ ДОХОД';

  @override
  String get totalExpense => 'ОБЩИЕ РАСХОДЫ';

  @override
  String get netProfit => 'ЧИСТАЯ ПРИБЫЛЬ';

  @override
  String get totalSales => 'ВСЕГО ПРОДАЖ';

  @override
  String get paidRequests => 'ОПЛАЧЕННЫЕ ЗАПРОСЫ';

  @override
  String get databaseTools => 'ИНСТРУМЕНТЫ БД';

  @override
  String get createTestData => 'СОЗДАТЬ ТЕСТОВЫЕ ДАННЫЕ';

  @override
  String get fixData => 'ИСПРАВИТЬ СУЩЕСТВУЮЩИЕ ДАННЫЕ';

  @override
  String get searchNameOrEmail => 'ПОИСК ПО ИМЕНИ ИЛИ EMAIL';

  @override
  String get noRecordFound => 'ЗАПИСЕЙ НЕ НАЙДЕНО.';

  @override
  String get noRequests => 'НЕТ ЗАПРОСОВ.';

  @override
  String get noPendingRequests => 'НЕТ ОЖИДАЮЩИХ ЗАПРОСОВ.';

  @override
  String get noEmail => 'НЕТ EMAIL';

  @override
  String get noPackagesAdd => 'НЕТ ПАКЕТОВ.';

  @override
  String get codexCoin => 'КОДЕКС МОНЕТЫ';

  @override
  String get searchBookTitle => 'ПОИСК ПО НАЗВАНИЮ КНИГИ...';

  @override
  String get bookNotFound => 'КНИГА НЕ НАЙДЕНА.';

  @override
  String showcaseNumber(int number) {
    return 'Номер на витрине: $number';
  }

  @override
  String get addToShowcase => 'ДОБАВИТЬ НА ВИТРИНУ';

  @override
  String get full5of5 => 'ЗАПОЛНЕНО (5/5)';

  @override
  String get appearanceLogo => 'ВНЕШНИЙ ВИД И ЛОГОТИП';

  @override
  String get currentLogo => 'ТЕКУЩИЙ ЛОГОТИП';

  @override
  String get uploadLogo => 'ЗАГРУЗИТЬ ЛОГОТИП';

  @override
  String get resetToDefault => 'СБРОСИТЬ';

  @override
  String logoSize(int size) {
    return 'РАЗМЕР ЛОГОТИПА: ${size}px';
  }

  @override
  String get themeColors => 'ЦВЕТА ТЕМЫ';

  @override
  String get primaryColor => 'ОСНОВНОЙ ЦВЕТ';

  @override
  String get backgroundColor => 'ЦВЕТ ФОНА';

  @override
  String get pickColor => 'ВЫБРАТЬ ЦВЕТ';

  @override
  String get editorsChoice => 'ВЫБОР РЕДАКЦИИ';

  @override
  String get readNow => 'ЧИТАТЬ СЕЙЧАС';

  @override
  String get storiesOfTheDay => 'ИСТОРИИ ДНЯ 📅';

  @override
  String get completedStoriesSection => 'ЗАВЕРШЕННЫЕ ИСТОРИИ ✅';

  @override
  String get codexPicks => 'ВЫБОР CODEX ✨';

  @override
  String get immersiveStories => 'ЗАХВАТЫВАЮЩИЕ ИСТОРИИ 😲';

  @override
  String get codexOriginals => 'ОРИГИНАЛЫ КОДЕКСА';

  @override
  String get popularTrend => 'ПОПУЛЯРНОЕ И ТРЕНДЫ';

  @override
  String get browseCategories => 'КАТЕГОРИИ';

  @override
  String get homeTab => 'ГЛАВНАЯ';

  @override
  String get exploreTab => 'ОБЗОР';

  @override
  String get writeTab => 'ПИСАТЬ';

  @override
  String get libraryTab => 'БИБЛИОТЕКА';

  @override
  String get profileTab => 'ПРОФИЛЬ';

  @override
  String get codexAiEnabled => 'CODEX AI ВКЛЮЧЕН';

  @override
  String get aiRequirementTitle => '💡 Системные требования';

  @override
  String get aiRequirementBody =>
      'Codex AI — это высокопроизводительный интеллект, позволяющий общаться с персонажами историй в реальном времени. Для лучшего опыта рекомендуются следующие характеристики:';

  @override
  String get aiWarningRisk =>
      '⚠️ Предупреждение: На устройствах ниже требований могут наблюдаться задержки или неожиданные сбои.';

  @override
  String get aiMinRam => '• Минимум 4 ГБ ОЗУ (рекомендуется 6 ГБ+)';

  @override
  String get aiGpuRequired =>
      '• Графический процессор (GPU) с поддержкой OpenCL';

  @override
  String get startAiChat => 'Начать ИИ-чат';

  @override
  String get writersOfWeek => 'ПИСАТЕЛИ НЕДЕЛИ';

  @override
  String get mostActive => 'САМЫЕ АКТИВНЫЕ';

  @override
  String get continueReading => 'ПРОДОЛЖИТЬ ЧТЕНИЕ';

  @override
  String get whereYouLeftOff => 'Там, где вы остановились';

  @override
  String get noStories => 'Пока нет историй.';

  @override
  String get writersFlow => 'Лента писателей недели';

  @override
  String get storyDownloading => 'Загрузка истории...';

  @override
  String get downloadComplete => 'Загрузка завершена!';

  @override
  String get deleteConfirmationTitle => 'Удалить?';

  @override
  String get deleteConfirmationBody =>
      'Эта история будет удалена с вашего устройства.';

  @override
  String get downloadsDeleted => 'Загрузки удалены.';

  @override
  String get addedToLibrary => 'Добавлено в библиотеку!';

  @override
  String get removedFromLibrary => 'Удалено из библиотеки.';

  @override
  String get offlineWarning => 'Нет интернета и история не загружена.';

  @override
  String get offlineSelectChapter => 'Офлайн-режим: Выберите главу.';

  @override
  String get noChapters => 'Пока нет глав.';

  @override
  String get chapter => 'Глава';

  @override
  String get chapters => 'Главы';

  @override
  String get chapterNotDownloaded => 'Глава не загружена!';

  @override
  String get lockedChapter => 'Закрытая глава';

  @override
  String get lockedContentWarning => 'Это контент Codex Original.';

  @override
  String get unlock => 'Разблокировать';

  @override
  String get unlockCost => 'Цена: 5 монет';

  @override
  String get chapterUnlockedEnjoy => 'Разблокировано! Приятного чтения.';

  @override
  String get insufficientCoins => 'Недостаточно монет';

  @override
  String get insufficientCoinsBody => 'Недостаточно монет Codex.';

  @override
  String get goToStore => 'В магазин';

  @override
  String get tipSent => 'Чаевые отправлены!';

  @override
  String get supportAuthor => 'Поддержать автора';

  @override
  String get supportAuthorBody =>
      'Вы можете поблагодарить автора, отправив монеты.';

  @override
  String get likes => 'Лайки';

  @override
  String get comments => 'Комментарии';

  @override
  String get views => 'Просмотры';

  @override
  String get readingTime => 'Время чтения';

  @override
  String get offlineMode => 'Офлайн-режим';

  @override
  String get storyDownloadedOfflineMsg => 'Эта история загружена.';

  @override
  String get deleteOfflineData => 'Удалить офлайн-данные';

  @override
  String get noInternetOrStoryNotFound =>
      'Нет интернета или история не найдена.';

  @override
  String get author => 'Автор';

  @override
  String get noSummary => 'Описание отсутствует.';

  @override
  String get summary => 'Описание';

  @override
  String get characters => 'Персонажи';

  @override
  String get adultWarning => 'ДЛЯ ВЗРОСЛЫХ (+18)';

  @override
  String get general => 'Общее';

  @override
  String get copyrightUnknown => 'Авторское право неизвестно';

  @override
  String get startReading => 'Начать чтение';

  @override
  String get youMayAlsoLike => 'Вам также может понравиться';

  @override
  String get cost5Coins => 'Стоимость: 5 монет';

  @override
  String get chapterUnlockedMsg => 'Разблокировано! Приятного чтения.';

  @override
  String get tipSentMsg => 'Чаевые отправлены!';

  @override
  String get downloadCompleteMsg => 'Загрузка завершена!';

  @override
  String get insufficientBalance => 'Недостаточно средств!';

  @override
  String get tipSentSuccess => 'ЧАЕВЫЕ ОТПРАВЛЕНЫ! 🎉';

  @override
  String get chapterLockedTitle => 'Эта глава заблокирована';

  @override
  String get chapterLockedDesc => 'Это контент Codex Original.';

  @override
  String get unlockWith5Coins => 'Разблокировать за 5 монет';

  @override
  String get addInlineComment => 'Добавить комментарий к тексту';

  @override
  String get commentedText => 'Прокомментированный текст:';

  @override
  String get yourComment => 'Ваш комментарий:';

  @override
  String get writeYourOpinion => 'Напишите ваше мнение...';

  @override
  String get saveComment => 'Сохранить комментарий';

  @override
  String get inlineCommentSaved => 'Ваш комментарий к тексту сохранен!';

  @override
  String get chapterComments => 'Комментарии к главе';

  @override
  String get inlineComments => 'Комментарии к тексту';

  @override
  String get beFirstToComment => 'Будьте первым, кто прокомментирует!';

  @override
  String get noInlineComments => 'Пока нет комментариев к тексту.';

  @override
  String get writeChapterComment => 'Напишите ваш комментарий к главе...';

  @override
  String get commentSent => 'Комментарий отправлен!';

  @override
  String get appearanceSettings => 'Настройки внешнего вида';

  @override
  String get theme => 'Тема';

  @override
  String get dayTheme => 'День';

  @override
  String get sepiaTheme => 'Сепия';

  @override
  String get nightTheme => 'Ночь';

  @override
  String get fontSize => 'Размер шрифта';

  @override
  String get fontType => 'Тип шрифта';

  @override
  String get defaultFont => 'По умолчанию';

  @override
  String get serifFont => 'с засечками';

  @override
  String get monospaceFont => 'Моноширинный';

  @override
  String get supportWriterTitle => 'ПОДДЕРЖАТЬ АВТОРА 🎁';

  @override
  String get supportWriterDesc => 'Поблагодарите автора монетами.';

  @override
  String get editProfile => 'РЕДАКТИРОВАТЬ ПРОФИЛЬ';

  @override
  String get setProfilePic => 'Установить фото профиля';

  @override
  String get setCoverPic => 'Установить обложку';

  @override
  String get usernameError => 'Неверное имя пользователя (мин 4 симв.).';

  @override
  String get basicInfo => 'Осн. информация';

  @override
  String get displayName => 'Имя';

  @override
  String get usernameLabel => 'Логин';

  @override
  String get bioLabel => 'Биография';

  @override
  String get details => 'Детали';

  @override
  String get location => 'Местоположение';

  @override
  String get birthDateLabel => 'Дата рождения';

  @override
  String get writingStyle => 'Стиль письма';

  @override
  String get website => 'Сайт';

  @override
  String get favGenre => 'Любимые жанры';

  @override
  String get updateFullStory => 'ОБНОВИТЬ ВСЮ ИСТОРИЮ';

  @override
  String get updated => 'Обновлено!';

  @override
  String get writerWallet => 'Кошелек автора 💰';

  @override
  String get pleaseLogin => 'Пожалуйста, войдите.';

  @override
  String get walletNotFound => 'Данные кошелька не найдены.';

  @override
  String get activateWallet => 'Активировать кошелек';

  @override
  String get totalEarnings => 'Общий заработок';

  @override
  String get earned => 'Заработано';

  @override
  String get commission => 'Комиссия';

  @override
  String get net => 'Чистая прибыль';

  @override
  String get withdrawMoney => 'Вывести деньги';

  @override
  String get lastTransactions => 'Последние транзакции';

  @override
  String get noTransactions => 'Транзакций пока нет.';

  @override
  String get boughtChapter => 'купил главу';

  @override
  String get withdrawalRequest => 'Запрос на вывод';

  @override
  String withdrawableAmount(double amount) {
    return 'Доступно к выводу';
  }

  @override
  String get fullName => 'ФИО';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Сумма (TL)';

  @override
  String get submitRequest => 'Отправить запрос';

  @override
  String get requestReceived => 'Запрос на вывод получен!';

  @override
  String get newFollower => 'Новый подписчик 🎉';

  @override
  String get startedFollowingYou => 'подписался на вас!';

  @override
  String get unfollow => 'ОТПИСАТЬСЯ';

  @override
  String get follow => 'ПОДПИСАТЬСЯ';

  @override
  String get weeklyRank => 'РЕЙТИНГ ЗА НЕДЕЛЮ';

  @override
  String youAreRanked(int rank) {
    return 'Вы на $rank месте';
  }

  @override
  String get readingStats => 'СТАТИСТИКА ЧТЕНИЯ';

  @override
  String get words => 'СЛОВА';

  @override
  String get books => 'КНИГИ';

  @override
  String get points => 'ОЧКИ';

  @override
  String get streak => 'СЕРИЯ ДНЕЙ';

  @override
  String get badgeCollection => 'КОЛЛЕКЦИЯ ЗНАЧКОВ';

  @override
  String get favGenres => 'ЛЮБИМЫЕ ЖАНРЫ';

  @override
  String get viewTable => 'СМОТРЕТЬ ТАБЛИЦУ';

  @override
  String get stories => 'Истории';

  @override
  String get boards => 'Доски';

  @override
  String get achievements => 'Достижения';

  @override
  String get about => 'О себе';

  @override
  String get addNewPhoto => 'ДОБАВИТЬ ФОТО';

  @override
  String get uploading => 'Загрузка...';

  @override
  String get boardEmpty => 'ДОСКА ПУСТА';

  @override
  String get sharePhoto => 'ПОДЕЛИТЬСЯ ФОТО';

  @override
  String get writeDescription => 'Напишите описание...';

  @override
  String get fastUploadStarted => 'Быстрая загрузка началась...';

  @override
  String get success => 'УСПЕХ!';

  @override
  String get deletePhotoWarning => 'Это фото будет удалено безвозвратно.';

  @override
  String get photoDeleted => 'Фото удалено.';

  @override
  String get wordHunter => 'ОХОТНИК ЗА СЛОВАМИ';

  @override
  String get chapterBeast => 'ГЛАВНЫЙ ЗВЕРЬ';

  @override
  String get masterWriter => 'МАСТЕР ПИСЬМА';

  @override
  String get wordWizard => 'МАГ СЛОВ';

  @override
  String get commentator => 'КОММЕНТАТОР';

  @override
  String get critic => 'КРИТИК';

  @override
  String get phenomenon => 'ФЕНОМЕН';

  @override
  String get explorer => 'ИССЛЕДОВАТЕЛЬ';

  @override
  String get streakCatcher => 'ЛОВЕЦ СЕРИЙ';

  @override
  String get librarian => 'БИБЛИОТЕКАРЬ';

  @override
  String noStoriesInCat(String category) {
    return 'В категории \'$category\' нет историй.';
  }

  @override
  String get messages => 'Сообщения';

  @override
  String get noMessagesYet => 'Сообщений пока нет.';

  @override
  String get searchUser => 'Поиск пользователя...';

  @override
  String get userNotFound => 'Пользователь не найден';

  @override
  String get noChatHistory => 'Скажите Привет! 👋';

  @override
  String get photoMessage => '📷 Фото';

  @override
  String get writeMessage => 'Отправить сообщение';

  @override
  String get rooms => 'Номера';

  @override
  String get pinnedMessages => 'Закрепленные сообщения';

  @override
  String slowModeHint(int count) {
    return 'Медленный режим активен (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Сообщение в $roomName...';
  }

  @override
  String get searchMessagesHint => 'Искать в сообщениях...';

  @override
  String get channelType => 'Тип канала';

  @override
  String get generalChannel => 'Общие (каждый может публиковать сообщения)';

  @override
  String get announcementChannel => 'Канал объявлений';

  @override
  String get onlyAdminsCanPost =>
      'Публиковать сообщения могут только администраторы.';

  @override
  String get channelName => 'Название канала';

  @override
  String get readingBuddy => 'Напарник по чтению';

  @override
  String get matchModeClosed => 'Режим поиска закрыт';

  @override
  String get matchModeDesc => 'Включить систему поиска пар.';

  @override
  String get startMatching => 'Начать поиск';

  @override
  String get whoAreYouLookingFor => 'Кого вы ищете?';

  @override
  String get everyone => 'Всех';

  @override
  String get matchFound => '🔥 ПАРА НАЙДЕНА!';

  @override
  String matchedWith(String name) {
    return 'Вы нашли пару: $name!';
  }

  @override
  String get startChattingDesc => 'Начните чат прямо сейчас.';

  @override
  String get keepSwiping => 'Искать дальше';

  @override
  String get writeMessageBtn => 'Написать сообщение';

  @override
  String get noOneLeft => 'Больше некого искать.';

  @override
  String noOneInCat(String category) {
    return 'В категории $category никого не найдено.';
  }

  @override
  String get resetHistoryRetry => 'Сбросить и повторить';

  @override
  String get sameBookReason => 'Читаем одну книгу 📖';

  @override
  String get commonInterestsReason => 'Общие интересы 🎭';

  @override
  String get discoverNewReason => 'Найти кого-то нового 👋';

  @override
  String get myLibrary => 'МОЯ БИБЛИОТЕКА';

  @override
  String get downloads => 'ЗАГРУЗКИ';

  @override
  String get libraryEmpty => 'Ваша библиотека пуста.';

  @override
  String get downloadsEmpty => 'Нет загруженных историй.';

  @override
  String get deletingAllNotifications => 'Удаление всех уведомлений...';

  @override
  String get noNotificationsToDelete => 'Уведомлений не найдено.';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'Удалено уведомлений: $count.';
  }

  @override
  String deleteError(String error) {
    return 'Ошибка удаления: $error';
  }

  @override
  String get notifications => 'Уведомления';

  @override
  String get deleteAllConfirm => 'Удалить все';

  @override
  String get deleteAllWarning => 'Удалить все уведомления?';

  @override
  String get profileInfoMissing => 'Информация профиля отсутствует.';

  @override
  String get noNotifications => 'Уведомлений пока нет.';

  @override
  String get newChapterPrefix => 'Новая глава: ';

  @override
  String get newInlineCommentTitle => 'Новый комментарий к тексту 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name прокомментировал ваш фрагмент.';
  }

  @override
  String get deleteAccountWarning =>
      'Аккаунт будет удален безвозвратно через 30 дней.';

  @override
  String get continueBtn => 'ПРОДОЛЖИТЬ';

  @override
  String get securityCheck => 'ПРОВЕРКА БЕЗОПАСНОСТИ';

  @override
  String get enterPasswordConfirm => 'Введите ваш пароль.';

  @override
  String get verificationRequest => 'ЗАПРОС ВЕРИФИКАЦИИ';

  @override
  String get verificationRequestDesc => 'Запросить значок подтверждения.';

  @override
  String get submitApplication => 'ОТПРАВИТЬ ЗАЯВКУ';

  @override
  String get applicationSent => 'Заявка отправлена!';

  @override
  String get verifiedAccount => 'ПОДТВЕРЖДЕННЫЙ АККАУНТ';

  @override
  String get applicationUnderReview => 'НА РАССМОТРЕНИИ';

  @override
  String get requestVerification => 'ЗАПРОСИТЬ ВЕРИФИКАЦИЮ';

  @override
  String get account => 'АККАУНТ';

  @override
  String get logout => 'ВЫЙТИ';

  @override
  String get codexStore => 'Магазин Codex 💎';

  @override
  String get webPaymentNotSupported => 'Оплата через веб не поддерживается';

  @override
  String get useMobileForCoins =>
      'Используйте мобильное приложение для покупки монет.';

  @override
  String get paymentFailed => 'Платеж не удался.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Успех! Загружено монет: $amount.';
  }

  @override
  String get freeCoin => 'Бесплатная монета';

  @override
  String get watchAdEarnCoin => 'Посмотри рекламу, получи 1 монету!';

  @override
  String get watch => 'СМОТРЕТЬ';

  @override
  String get googlePlayPackages => 'Пакеты Google Play';

  @override
  String get appStorePackages => 'Пакеты App Store';

  @override
  String get productNotFound => 'Товар не найден.';

  @override
  String get storeConnectionFailed => 'Сбой подключения к магазину.';

  @override
  String get leaderboard => 'Таблица лидеров 🏆';

  @override
  String get metricWord => 'Слова';

  @override
  String get metricRating => 'Рейтинг';

  @override
  String get metricFollower => 'Подписчики';

  @override
  String shareImageText(String url) {
    return 'Посмотри это на Codex: $url';
  }

  @override
  String get ended => 'ЗАВЕРШЕНО';

  @override
  String get continueReadingBtn => 'Продолжить чтение';

  @override
  String get newMatchGreeting => 'Скажите Привет 👋';

  @override
  String get ongoing => 'В процессе';

  @override
  String get newStory => 'Новая история';

  @override
  String get categorySelectLabel => 'Выбор категории';

  @override
  String get youngAdult => 'Для подростков';

  @override
  String get newAdult => 'Новый взрослый';

  @override
  String get adult => 'Для взрослых';

  @override
  String get createStoryTitle => 'Создать историю';

  @override
  String get createButton => 'Создать';

  @override
  String get coverSelect => 'Выбрать обложку';

  @override
  String get pickCategory => 'Выбрать категорию';

  @override
  String get addCharacterLabel => 'Добавить персонажа';

  @override
  String get targetAudienceLabel => 'Целевая аудитория';

  @override
  String get descriptionIntroLabel => 'Синопсис';

  @override
  String get aiIntroButton => 'Написать с ИИ';

  @override
  String get introHint => 'Кратко опишите вашу историю...';

  @override
  String get addTagLabel => 'Добавить тег';

  @override
  String get copyrightsLabel => 'Авторские права';

  @override
  String get copyrightTypeLabel => 'Тип авторского права';

  @override
  String get copyrightAcceptLabel => 'Я принимаю правила.';

  @override
  String get searchHint => 'Поиск книг, тем или тегов...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Поиск в $categoryName...';
  }

  @override
  String get works => 'Работы';

  @override
  String get woman => 'Женщина';

  @override
  String get man => 'Мужчина';

  @override
  String get startChatting => 'Начать чат';

  @override
  String get matchScreenTitle => 'Поиск';

  @override
  String get filter => 'Фильтр';

  @override
  String get noMatchesLeft => 'Пар больше нет';

  @override
  String noMatchesFilter(String gender) {
    return 'Нет подходящих в категории $gender';
  }

  @override
  String get resetHistory => 'Сбросить историю';

  @override
  String get notSpecified => 'Не указано';

  @override
  String get catAction => 'Экшн';

  @override
  String get catSciFi => 'Научная фантастика';

  @override
  String get catDystopia => 'Дистопия';

  @override
  String get catFantasy => 'Фэнтези';

  @override
  String get catTeen => 'Для подростков';

  @override
  String get catChickLit => 'Чиклит';

  @override
  String get catThriller => 'Триллер';

  @override
  String get catMystery => 'Мистика';

  @override
  String get catHorror => 'Ужасы';

  @override
  String get catWerewolf => 'Оборотни';

  @override
  String get catNonFiction => 'Нон-фикшн';

  @override
  String get catHumor => 'Юмор';

  @override
  String get catParanormal => 'Паранормальное';

  @override
  String get catRomance => 'Романтика';

  @override
  String get catSpiritual => 'Духовное';

  @override
  String get catPoetry => 'Поэзия';

  @override
  String get catHistorical => 'Исторический роман';

  @override
  String get catVampire => 'Вампиры';

  @override
  String get catLiterary => 'Литературный роман';

  @override
  String get catFanfic => 'Фанфикшн';

  @override
  String get catDrama => 'Драма';

  @override
  String get catFuturistic => 'Футуристический';

  @override
  String get catClassics => 'Классика';

  @override
  String get catBiography => 'Биография';

  @override
  String get catPhilosophy => 'Философия';

  @override
  String get catNovella => 'Новелла';

  @override
  String get cantStopReading => 'Не могу оторваться';

  @override
  String get home => 'Главная';

  @override
  String get explore => 'Обзор';

  @override
  String get write => 'Писать';

  @override
  String get library => 'Библиотека';

  @override
  String get profile => 'Профиль';

  @override
  String get writersOfTheWeek => 'Писатели недели';

  @override
  String get downloaded => 'Загружено';

  @override
  String get emptyLibrary => 'Ваша библиотека пуста.';

  @override
  String get emptyDownloads => 'Нет загруженных историй.';

  @override
  String get sendTip => 'Отправить чаевые';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get followers => 'подписчиков';

  @override
  String get following => 'Подписки';

  @override
  String get readingLists => 'КОЛЛЕКЦИИ';

  @override
  String get aboutMe => 'Обо мне';

  @override
  String get joined => 'С нами с';

  @override
  String get logOut => 'ВЫЙТИ';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get noWorksYet => 'Работы еще не опубликованы.';

  @override
  String get noReadingLists => 'Списки для чтения еще не созданы.';

  @override
  String get editProfileTitle => 'Редактировать профиль';

  @override
  String get changeProfilePhoto => 'Изменить фото профиля';

  @override
  String get changeCoverPhoto => 'Изменить фото обложки';

  @override
  String get enterUsername => 'Введите имя пользователя';

  @override
  String get bioHint => 'Расскажите о себе...';

  @override
  String get websiteHint => 'Ссылка на сайт';

  @override
  String get locationHint => 'Город, Страна';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get profileUpdated => 'Профиль успешно обновлен!';

  @override
  String get uploadingImage => 'Загрузка изображения...';

  @override
  String get imageUploadError => 'Ошибка при загрузке изображения.';

  @override
  String get enterValidUrl => 'Пожалуйста, введите корректный URL.';

  @override
  String get createdBoards => 'Созданные доски';

  @override
  String get earnedBadges => 'Полученные значки';

  @override
  String get totalPoints => 'Всего очков';

  @override
  String get userBio => 'Биография';

  @override
  String get noBadgesYet => 'Значки еще не получены.';

  @override
  String get supportButton => 'Поддержать';

  @override
  String get sendGift => 'Отправить подарок';

  @override
  String get gift => 'Подарок';

  @override
  String get supportConfirmTitle => 'Поддержать автора';

  @override
  String get supportConfirmMsg => 'Поддержать эту историю монетами?';

  @override
  String get giftSentThanks => 'Спасибо за поддержку! 🎁';

  @override
  String get onlineStatus => 'В сети';

  @override
  String get offlineStatus => 'Не в сети';

  @override
  String get typingStatus => 'Печатает...';

  @override
  String lastSeen(String time) {
    return 'В сети: $time';
  }

  @override
  String get typeSomething => 'Введите текст...';

  @override
  String get deleteChatTitle => 'Удалить чат';

  @override
  String get deleteChatConfirm => 'Этот чат будет удален безвозвратно.';

  @override
  String get blockUserTitle => 'Заблокировать';

  @override
  String get blockUserConfirm => 'Вы уверены?';

  @override
  String get muteNotifications => 'Выключить уведомления';

  @override
  String get unmuteNotifications => 'Включить уведомления';

  @override
  String get yesterday => 'Вчера';

  @override
  String get audioMessage => 'Голосовое сообщение';

  @override
  String get videoMessage => 'Видео';

  @override
  String get fileMessage => 'Файл';

  @override
  String get markAllRead => 'Отметить все как прочитанные';

  @override
  String get clearAll => 'Очистить все';

  @override
  String get notificationSettings => 'Настройки уведомлений';

  @override
  String newFollowerNotif(String name) {
    return '$name подписался на вас.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name оценил вашу историю: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name прокомментировал вашу историю.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Новая глава в «$storyTitle»!';
  }

  @override
  String get systemMessage => 'Системное сообщение';

  @override
  String get earlier => 'Ранее';

  @override
  String get newNotif => 'Новое';

  @override
  String get monthlyRank => 'За месяц';

  @override
  String get allTimeRank => 'За все время';

  @override
  String get topWriters => 'Топ писателей';

  @override
  String get topReaders => 'Топ читателей';

  @override
  String get rankColumn => 'Место';

  @override
  String get scoreColumn => 'Очки';

  @override
  String get userColumn => 'Пользователь';

  @override
  String get retention => 'Удержание';

  @override
  String get audience => 'Аудитория';

  @override
  String get avgReadingTime => 'Ср. время чтения';

  @override
  String get readerRetention => 'Удержание читателей';

  @override
  String get ageGroups => 'Возрастные группы';

  @override
  String get dailyReadsTitle => 'Чтения за день';

  @override
  String get noDailyData => 'Дневных данных пока нет.';

  @override
  String get dailyDataDesc => 'Графики появятся, когда начнутся чтения.';

  @override
  String get noReadingData => 'Данных о чтении пока нет.';

  @override
  String get readingDataDesc =>
      'Графики появятся, когда читатели начнут читать.';

  @override
  String get realReadingStats => 'Реальное количество чтений';

  @override
  String get noAudienceData => 'Недостаточно данных об аудитории.';

  @override
  String get audienceDataDesc => 'Данные появятся по мере роста аудитории.';

  @override
  String get writerSubscription => 'Подписка на писателя';

  @override
  String get subscribe => 'ПОДПИСАТЬСЯ';

  @override
  String get subscribed => 'Вы подписаны';

  @override
  String subscriptionInfo(int amount) {
    return 'Подписка: $amount монет / месяц';
  }

  @override
  String get subscribeConfirm => 'Хотите подписаться?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Подписаться на $name. Стоимость: $amount монет';
  }

  @override
  String get insufficientCoinsSub => 'Недостаточно монет.';

  @override
  String get subscriptionSuccess => 'Успешная подписка!';

  @override
  String get subscriptionRevenue => 'Доход от подписок';

  @override
  String get shareQuote => 'Поделиться цитатой';

  @override
  String get shareAsImage => 'Как изображение';

  @override
  String get shareOnInstagram => 'Поделиться';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Цитата из истории $storyTitle...';
  }

  @override
  String get codexOriginal => 'ОРИГИНАЛ КОДЕКСА';

  @override
  String get subscriptionApply => 'ПОДАТЬ ЗАЯВКУ НА ПОДПИСКУ';

  @override
  String get subscriptionActive => 'ПОДПИСКА АКТИВНА';

  @override
  String get subscriptionPending => 'ПОДПИСКА НА РАССМОТРЕНИИ';

  @override
  String get subscriptionDialogTitle => 'ЗАЯВКА НА ПОДПИСКУ';

  @override
  String get subscriptionRequirementMsg => 'Требования к доходу:';

  @override
  String get subscriptionRequirement1 => 'Минимум 1 книга';

  @override
  String get subscriptionRequirement2 => '10 000 чтений';

  @override
  String get verificationRequirement3 => '1 000 подписчиков';

  @override
  String get verificationRequirementMsg => 'Требования к верификации:';

  @override
  String get verificationApply => 'ЗАПРОСИТЬ ВЕРИФИКАЦИЮ';

  @override
  String get verificationPending => 'ВЕРИФИКАЦИЯ НА РАССМОТРЕНИИ';

  @override
  String get verificationActive => 'ПОДТВЕРЖДЕННЫЙ АККАУНТ';

  @override
  String get sendApplication => 'ОТПРАВИТЬ ЗАЯВКУ';

  @override
  String get cleanupFeatured => 'ОЧИСТИТЬ НЕКОРРЕКТНЫЕ ЗАПИСИ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Очищено некорректных записей: $count.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Подпишись на $name!';
  }

  @override
  String get subscribeBenefit => 'Доступ к эксклюзивному контенту.';

  @override
  String get startSubscription => 'НАЧАТЬ ПОДПИСКУ';

  @override
  String get searchPlaceholder => 'Поиск историй или авторов...';

  @override
  String get noResultsFound => 'Ничего не найдено.';

  @override
  String get offlineSyncError => 'Сбой синхронизации.';

  @override
  String get minWithdrawLimit => 'Минимальный лимит вывода';

  @override
  String get minWithdrawLimitShort => 'Мин. вывод';

  @override
  String get insufficientLimit => 'Лимит не достигнут';

  @override
  String get giftAndSales => 'Подарки и продажи';

  @override
  String get subscriptionEarnings => 'Доход от подписок';

  @override
  String get grossEarnings => 'Валовой доход:';

  @override
  String get deductionRate => 'Ставка удержания:';

  @override
  String get netEarnings => 'Чистый доход:';

  @override
  String get subscriptionIncome => 'Доход от подписок';

  @override
  String get chapterSaleIncome => 'Доход от глав';

  @override
  String get unknownReader => 'Неизвестный читатель';

  @override
  String get globalPaymentInfo => 'Информация о платеже';

  @override
  String get sponsoredAd => 'Спонсируемая реклама';

  @override
  String get adDescription => 'Premium убирает рекламу!';

  @override
  String get lookNow => 'Посмотреть';

  @override
  String crossedPathMsg(String roadName) {
    return 'Пути пересеклись на $roadName';
  }

  @override
  String get reportUser => 'Пожаловаться';

  @override
  String get reportReasonDesc => 'Укажите причину:';

  @override
  String get reason => 'Причина...';

  @override
  String get userUnblocked => 'Пользователь разблокирован.';

  @override
  String get youBlockedThisUser => 'Пользователь в черном списке.';

  @override
  String get editMessage => 'Изменить';

  @override
  String get deleteMessage => 'Удалить';

  @override
  String get replyMessage => 'Ответить';

  @override
  String get messageDeleted => 'Сообщение удалено';

  @override
  String get messageEdited => '(изменено)';

  @override
  String get you => 'Вы';

  @override
  String get privacyPolicyTitle => 'ПОЛИТИКА КОНФИДЕНЦИАЛЬНОСТИ';

  @override
  String get termsOfUseTitle => 'УСЛОВИЯ ИСПОЛЬЗОВАНИЯ';

  @override
  String get privacyPolicyContent => 'PRIVACY POLICY content here...';

  @override
  String get termsOfUseContent => 'TERMS OF USE content here...';

  @override
  String get genreTraveler => 'Путешественник по жанрам';

  @override
  String get marathonRunner => 'Марафонец';

  @override
  String get speedReader => 'Скороход';

  @override
  String get libraryWorm => 'Книжный червь';

  @override
  String get loyalReader => 'Лояльный читатель';

  @override
  String get consistencyKing => 'Король постоянства';

  @override
  String get bestSeller => 'Бестселлер';

  @override
  String get lordOfWords => 'Властелин слов';

  @override
  String get firstStep => 'Первый шаг';

  @override
  String get sharer => 'Тот, кто делится';

  @override
  String get patron => 'Патрон';

  @override
  String get founder => 'Основатель';

  @override
  String get level => 'Уровень';

  @override
  String get locked => 'ЗАКРЫТО';

  @override
  String get writersOfTheDay => 'Писатели дня';

  @override
  String get noCommentsYet => 'Комментариев пока нет.';

  @override
  String get storyWorld => 'Мир истории';

  @override
  String get exploreStoryWorld => 'Исследовать мир';

  @override
  String get worldAndGlossary => 'Мир и глоссарий';

  @override
  String get timeline => 'Хронология';

  @override
  String get addCharacter => 'Добавить персонажа';

  @override
  String get editCharacter => 'Редактировать персонажа';

  @override
  String get charNameLabel => 'Имя';

  @override
  String get charRoleLabel => 'Роль';

  @override
  String get charDescLabel => 'Черты';

  @override
  String get noCharactersYet => 'Персонажей пока нет.';

  @override
  String get unnamed => 'Без имени';

  @override
  String get newEntry => 'Новая запись';

  @override
  String get termNameLabel => 'Название';

  @override
  String get descriptionLabel => 'Описание';

  @override
  String get typeLocation => 'Локация';

  @override
  String get typeTerm => 'Термин';

  @override
  String get typeLocationLabel => 'Расположение';

  @override
  String get typeTermLabel => 'Срок';

  @override
  String get typeItem => 'Предмет';

  @override
  String get typeMagic => 'Магия';

  @override
  String get noDescription => 'Нет описания.';

  @override
  String get addEvent => 'Добавить событие';

  @override
  String get eventHint => 'Что произошло?';

  @override
  String get addToPlaylist => 'В список';

  @override
  String get createPlaylist => 'Новый список';

  @override
  String get playlistNameHint => 'Название списка';

  @override
  String get noPlaylists => 'Списков пока нет.';

  @override
  String get noPublicPlaylists => 'Нет публичных списков.';

  @override
  String get addedToPlaylist => 'Добавлено в список';

  @override
  String get removedFromPlaylist => 'Удалено из списка';

  @override
  String get deletePlaylistQuestion => 'Удалить список?';

  @override
  String get discussionTitle => 'Обсуждение';

  @override
  String get discussionPlaceholder => 'Ваше мнение...';

  @override
  String get globalFeed => 'Обзор';

  @override
  String get followingFeed => 'Подписки';

  @override
  String get repost => 'Репост';

  @override
  String get reply => 'Ответить';

  @override
  String get loadMore => 'Еще';

  @override
  String characterLimit(int count) {
    return 'Осталось: $count';
  }

  @override
  String get reposted => 'Репостнуто';

  @override
  String get discussionDetailTitle => 'Детали обсуждения';

  @override
  String get discussionDeleted => 'Обсуждение удалено.';

  @override
  String get commentsTitle => 'Комментарии';

  @override
  String get noComments => 'Комментариев пока нет.';

  @override
  String get writeComment => 'Написать комментарий...';

  @override
  String replyingTo(String userName) {
    return 'Ответ пользователю $userName';
  }

  @override
  String get hintReply => 'Ваш ответ...';

  @override
  String get hintComment => 'Ваш комментарий...';

  @override
  String get selectStory => 'Выбрать историю';

  @override
  String get searchBook => 'Поиск книги...';

  @override
  String get noResults => 'Ничего не найдено.';

  @override
  String get anonymous => 'Аноним';

  @override
  String get emptyFollowing => 'Лента подписок пуста.';

  @override
  String get quoteShared => 'Цитата опубликована!';

  @override
  String get quote => 'Цитата';

  @override
  String get quoteSubtitle => 'Поделиться с комментарием';

  @override
  String get reportReason => 'Причина жалобы...';

  @override
  String get writeSomething => 'Напишите что-нибудь...';

  @override
  String get authorLabel => 'Автор';

  @override
  String get readButton => 'ЧИТАТЬ';

  @override
  String shareText(String content) {
    return '$content \n\nПоделился через приложение Codex.';
  }

  @override
  String get timeJustNow => 'Только что';

  @override
  String timeMinutes(int count) {
    return '$count мин. назад';
  }

  @override
  String timeHours(int count) {
    return '$count ч. назад';
  }

  @override
  String timeDays(int count) {
    return '$count дн. назад';
  }

  @override
  String get popularSearches => 'Популярные запросы';

  @override
  String get discussionsTab => 'Обсуждения';

  @override
  String get booksTab => 'Книги';

  @override
  String get noDiscussionFound => 'Обсуждений не найдено.';

  @override
  String get incomeSection => 'Доходы и заявки';

  @override
  String get blockUser => 'Заблокировать';

  @override
  String get noBlockedUsers => 'Нет заблокированных пользователей.';

  @override
  String get unblockSuccess => 'Разблокирован.';

  @override
  String get userBlocked => 'Пользователь заблокирован';

  @override
  String get reportSent => 'Жалоба отправлена.';

  @override
  String get userBlockedDescription => 'Пользователь находится в блоке.';

  @override
  String get unblockUserCapital => 'РАЗБЛОКИРОВАТЬ';

  @override
  String get addToList => 'Добавить в список';

  @override
  String get createNewList => 'Создать новый список';

  @override
  String get listNameHint => 'Название списка';

  @override
  String get noListsYet => 'Списков пока нет.';

  @override
  String get untitledList => 'Список без названия';

  @override
  String get seeAll => 'СМОТРЕТЬ ВСЕ >';

  @override
  String get noTrendingTags => 'Трендов пока нет';

  @override
  String get quickSearch => 'Быстрый поиск';

  @override
  String get trendingTitle => 'Тренды для вас';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают.';

  @override
  String get usernameAlreadyExists => 'Имя занято.';

  @override
  String get googleAccountRestored => 'Аккаунт восстановлен.';

  @override
  String get ageRequiredForGoogle => 'Выберите дату рождения.';

  @override
  String get emailAlreadyInUse => 'Email уже используется.';

  @override
  String get weakPassword => 'Слабый пароль.';

  @override
  String get passwordWrong => 'Неверный пароль.';

  @override
  String get logoutConfirmation => 'Выйти?';

  @override
  String get pioneerBadge => 'Пионер';

  @override
  String get pioneerBadgeDesc => 'Один из первых участников.';

  @override
  String registrationRank(int rank) {
    return 'Номер регистрации: $rank';
  }

  @override
  String get verifiedBadge => 'Верифицирован';

  @override
  String get verifiedBadgeDesc => 'Подтвержденный автор';

  @override
  String get wordHunterDesc => '10 000 слов';

  @override
  String get chapterBeastDesc => '50 глав';

  @override
  String get genreTravelerDesc => '5 жанров';

  @override
  String get marathonRunnerDesc => '3 часа';

  @override
  String get speedReaderDesc => 'Книга за день';

  @override
  String get libraryWormDesc => '20 книг';

  @override
  String get loyalReaderDesc => '7 дней подряд';

  @override
  String get consistencyKingDesc => 'Каждый день в течение месяца';

  @override
  String get bestSellerDesc => '1 000 читателей';

  @override
  String get lordOfWordsDesc => '100 000 слов';

  @override
  String get firstStepDesc => 'Первая история';

  @override
  String get sharerDesc => 'Поделился 10 историями';

  @override
  String get patronDesc => 'Поддержал монетами';

  @override
  String get founderDesc => 'Один из первых 100 участников';

  @override
  String get like => 'Нравится';

  @override
  String get nope => 'Нет';

  @override
  String get superLike => 'Суперлайк';

  @override
  String get swipeLimitReached => 'Лимит исчерпан! Попробуйте позже.';

  @override
  String get hour => 'час';

  @override
  String get minute => 'мин';

  @override
  String get second => 'сек';

  @override
  String get charImageLabel => 'Изображение';

  @override
  String get editEntry => 'Изм.';

  @override
  String get type => 'Тип';

  @override
  String get noEntriesYet => 'Записей пока нет.';

  @override
  String get editEvent => 'Изм.';

  @override
  String get noEventsYet => 'Событий пока нет.';

  @override
  String get search => 'Поиск';

  @override
  String get matureContentInfo => 'Контент для взрослых?';

  @override
  String get freeChaptersCount => 'Бесплатные главы';

  @override
  String get storyTitleHint => 'Название...';

  @override
  String get freeChaptersCountLabel => 'Бесплатные главы';

  @override
  String get storySummaryHint => 'Описание...';

  @override
  String get trending => 'В тренде';

  @override
  String get newLabel => 'НОВОЕ';

  @override
  String get mostPopularWork => 'Самая популярная работа';

  @override
  String get joinedAt => 'Регистрация';

  @override
  String get socialMedia => 'Соцсети';

  @override
  String get months => 'месяцев';

  @override
  String get paymentMethodInfo => 'Инфо о платеже';

  @override
  String get paymentMethodHint => 'Выберите метод';

  @override
  String get systemDeduction => 'Удержание';

  @override
  String get popularFeed => 'Популярное';

  @override
  String get discussionSearchHint => 'Поиск...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Посмотреть $count ответов',
      one: 'Посмотреть 1 ответ',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Историй',
      one: '1 История',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Посмотри список «$name»! Там $count историй.';
  }

  @override
  String get sharePost => 'Поделиться';

  @override
  String get noDiscussions => 'Нарушьте тишину!';

  @override
  String get social => 'Соцсети';

  @override
  String get system => 'Система';

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get unblockUser => 'Разблокировать';

  @override
  String get charactersLabel => 'Персонажи';

  @override
  String get today => 'Сегодня';

  @override
  String get startDiscussion => 'Начать обсуждение';

  @override
  String get reportPost => 'Пожаловаться';

  @override
  String get legalSection => 'Юридическая информация';

  @override
  String get noTrending => 'Тренды пока не найдены';

  @override
  String get amount => 'Сумма';

  @override
  String get invalidFeaturedCleared => 'Некорректные записи очищены.';

  @override
  String get blockConfirmation =>
      'Вы уверены, что хотите заблокировать этого пользователя?';

  @override
  String get recommendationsForYou => 'Рекомендации для вас';

  @override
  String get noRecommendations => 'Пока нет рекомендаций.';

  @override
  String get noStoriesFound => 'Историй не найдено.';

  @override
  String get users => 'Пользователи';

  @override
  String get searchForUsers => 'Введите имя для поиска...';

  @override
  String get noUsersFound => 'Пользователи не найдены.';

  @override
  String get requests => 'Запросы';

  @override
  String get matches => 'Пары';

  @override
  String get noMatchesYet => 'Пар пока нет.';

  @override
  String get selected => 'Выбрано';

  @override
  String get mostLikedChapter => 'Самая популярная глава';

  @override
  String get cantMessage => 'Вы не можете отправить сообщение';

  @override
  String get copy => 'Копировать';

  @override
  String get addSection => 'Добавить раздел';

  @override
  String get popularTags => 'Популярные теги';

  @override
  String get writerStats => 'Статистика писателя';

  @override
  String get mustLogin => 'Вы должны войти в систему';

  @override
  String get readyToExploreWorld => 'Готовы исследовать новые миры?';

  @override
  String get viewWorld => 'Смотреть мир';

  @override
  String get resume => 'Продолжить';

  @override
  String get finish => 'Завершить';

  @override
  String get tags => 'Теги';

  @override
  String get adultContentWarning => 'Предупреждение (+18)';

  @override
  String get freeChapters => 'Бесплатные главы';

  @override
  String get codexPremium => 'КОДЕКС ПРЕМИУМ';

  @override
  String get proLabel => 'ПРО';

  @override
  String get user => 'Пользователь';

  @override
  String get photoSent => '📸 Фото отправлено';

  @override
  String get photoMessage2 => '📸 Фото';

  @override
  String get contentLoadError => 'Ошибка загрузки контента.';

  @override
  String get paymentError => 'Ошибка оплаты: error';

  @override
  String get errorGeneric => 'Ошибка';

  @override
  String get storyLanguage => 'Язык истории';

  @override
  String get contentLanguagePref => 'Язык контента';

  @override
  String get contentLangDesc => 'На каком языке вы хотите читать истории?';

  @override
  String get contentSection => 'КОНТЕНТ';

  @override
  String get chinese => 'китайский';

  @override
  String get hindi => 'хинди';

  @override
  String get portuguese => 'португальский';

  @override
  String get japanese => 'японский';

  @override
  String get arabic => 'арабский';

  @override
  String get korean => 'корейский';

  @override
  String get sendFeedback => 'Отправить отзыв';

  @override
  String get feedbackPlaceholder => 'Напишите здесь...';

  @override
  String get feedbackSent => 'Отправлено!';

  @override
  String get noFeedback => 'Нет отзывов.';

  @override
  String get writeReply => 'Напишите ваш ответ...';

  @override
  String get replySent => 'Ответ отправлен!';

  @override
  String get systemAndFeedback => 'Система и отзывы';

  @override
  String get signature => 'Подпись';

  @override
  String get codexTeam => 'Команда CODEX';

  @override
  String get feedbackTitle => 'Обратная связь';

  @override
  String get feedbackSubtitle => 'Мы хотели бы услышать ваше мнение!';

  @override
  String get feedbackHint => 'Введите ваш отзыв здесь...';

  @override
  String get feedbackError =>
      'Не удалось отправить отзыв. Пожалуйста, попробуйте позже.';

  @override
  String get feedbackTypeLabel => 'Тип отзыва';

  @override
  String get bugReport => 'Сообщить об ошибке';

  @override
  String get featureRequest => 'Запрос функции';

  @override
  String get generalFeedback => 'Общий отзыв';

  @override
  String get selectFeedbackType => 'Выберите тип отзыва';

  @override
  String get feedbackTypeRequired => 'Тип отзыва обязателен.';

  @override
  String get yourMessage => 'Ваше сообщение';

  @override
  String get adminReply => 'Ответ администратора';

  @override
  String get waitingForReply => 'Ожидание ответа...';

  @override
  String get updateAvailableTitle => 'Доступно новое обновление!';

  @override
  String get updateAvailableDesc =>
      'Загрузите обновление для новых функций и улучшений.';

  @override
  String get updateRequiredDesc =>
      'Вам необходимо установить это обновление, чтобы продолжить использовать приложение.';

  @override
  String get updateNowButton => 'Обновить сейчас';

  @override
  String get updateLaterButton => 'Позже';

  @override
  String get updateRequiredWarning => 'Это обновление обязательно';

  @override
  String get tutorialHomeWalletTitle => 'Кошелек и Магазин';

  @override
  String get tutorialHomeWalletDesc =>
      'Просматривайте свой баланс Codex Coin и покупайте новые монеты в магазине здесь.';

  @override
  String get tutorialHomeNotificationsTitle => 'Уведомления';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Мгновенно узнавайте о новостях в ваших историях и новых подписчиках.';

  @override
  String get tutorialHomeChatTitle => 'Сообщения';

  @override
  String get tutorialHomeChatDesc =>
      'Общайтесь с другими авторами и читателями здесь.';

  @override
  String get tutorialHomeForumTitle => 'Форум и обсуждения';

  @override
  String get tutorialHomeForumDesc =>
      'Используйте этот раздел для взаимодействия с сообществом и обсуждения различных тем.';

  @override
  String get tutorialHomeWriteTitle => 'Написать историю';

  @override
  String get tutorialHomeWriteDesc =>
      'Нажмите эту кнопку, чтобы создать свою собственную историю и поделиться ею с миром.';

  @override
  String get tutorialHomeProfileTitle => 'Мой профиль';

  @override
  String get tutorialHomeProfileDesc =>
      'Перейдите сюда, чтобы управлять своими историями и настраивать свой профиль.';

  @override
  String get tutorialHomeMatchTitle => 'Подбор авторов';

  @override
  String get tutorialHomeMatchDesc =>
      'Используйте эту кнопку, чтобы находить новых авторов и знакомиться с ними! Давайте попробуем.';

  @override
  String get tutorialChatNewMsgTitle => 'Новое сообщение';

  @override
  String get tutorialChatNewMsgDesc => 'Начните новый чат отсюда.';

  @override
  String get tutorialChatSearchTitle => 'Поиск';

  @override
  String get tutorialChatSearchDesc => 'Ищите в ваших существующих чатах.';

  @override
  String get tutorialProfileEditTitle => 'Редактировать профиль';

  @override
  String get tutorialProfileEditDesc =>
      'Обновляйте свою биографию, имя пользователя и фотографии профиля здесь.';

  @override
  String get tutorialProfileSettingsTitle => 'Настройки';

  @override
  String get tutorialProfileSettingsDesc =>
      'Настраивайте предпочтения приложения, параметры конфиденциальности и тему оформления здесь.';

  @override
  String get tutorialSearchTitle => 'Расширенный поиск';

  @override
  String get tutorialSearchDesc =>
      'Ищите по названию истории, автору или ключевым словам.';

  @override
  String get tutorialSearchCategoriesTitle => 'Категории';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Фильтруйте истории, выбирая интересующие вас жанры.';

  @override
  String get tutorialDiscussionTitle => 'Темы обсуждений';

  @override
  String get tutorialDiscussionDesc =>
      'Просматривайте текущие обсуждения, в которых вы можете участвовать.';

  @override
  String get tutorialDiscussionAddTitle => 'Открыть новую тему';

  @override
  String get tutorialDiscussionAddDesc =>
      'Используйте эту кнопку, чтобы начать свою собственную тему обсуждения.';

  @override
  String get tutorialCoinPackagesTitle => 'Пакеты Codex Coin';

  @override
  String get tutorialCoinPackagesDesc =>
      'Приобретайте монеты для доступа к оригинальным историям и поддержки авторов.';

  @override
  String get tutorialCoinFreeTitle => 'Бесплатные монеты';

  @override
  String get tutorialCoinFreeDesc =>
      'Зарабатывайте бесплатные монеты за просмотр рекламы или ежедневные бонусы.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Фильтры рейтинга';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Смотрите лучших за неделю, месяц или за все время.';

  @override
  String get tutorialLeaderboardListTitle => 'Пьедестал рейтинга';

  @override
  String get tutorialLeaderboardListDesc =>
      'Открывайте для себя самых популярных авторов и истории приложения.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Обложка истории';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Загрузите потрясающую обложку, чтобы привлечь читателей.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Детали истории';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Опишите свою историю, выбрав название, краткое содержание и жанр.';

  @override
  String get tutorialWriteStatsTitle => 'Статистика автора';

  @override
  String get tutorialWriteStatsDesc =>
      'Отслеживайте общее количество прочтений, лайков и подписчиков ваших историй здесь.';

  @override
  String get tutorialWriteCreateTitle => 'Создать новую историю';

  @override
  String get tutorialWriteCreateDesc =>
      'Дайте волю своему воображению! Используйте эту кнопку, чтобы начать писать новую историю.';

  @override
  String get tutorialReadingSettingsTitle => 'Настройки внешнего вида';

  @override
  String get tutorialReadingSettingsDesc =>
      'Настройте размер шрифта, сам шрифт и цвет фона так, как вам удобно.';

  @override
  String get tutorialReadingTtsTitle => 'Озвучка текста';

  @override
  String get tutorialReadingTtsDesc =>
      'Хотите расслабиться и послушать историю? Запустите озвучку этой кнопкой.';

  @override
  String get tutorialReadingLikeTitle => 'Лайк и комментарии';

  @override
  String get tutorialReadingLikeDesc =>
      'Ставьте лайк, чтобы поддержать автора, и делитесь своими мыслями в комментариях.';

  @override
  String get tutorialMatchCardTitle => 'Карточки авторов';

  @override
  String get tutorialMatchCardDesc =>
      'Просматривайте профили авторов и популярные истории здесь.';

  @override
  String get tutorialMatchLikeTitle => 'Нравится';

  @override
  String get tutorialMatchLikeDesc =>
      'Проведите вправо или нажмите эту кнопку, чтобы поставить лайк автору.';

  @override
  String get tutorialMatchDislikeTitle => 'Пропустить';

  @override
  String get tutorialMatchDislikeDesc =>
      'Проведите влево или нажмите эту кнопку, если вам неинтересно.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Суперлайк';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Если вам кто-то очень понравился, выделитесь с помощью суперлайка!';

  @override
  String get tutorialSkip => 'ПРОПУСТИТЬ';

  @override
  String get tutorialContinueReadingTitle => 'Продолжить чтение';

  @override
  String get tutorialContinueReadingDesc =>
      'Продолжайте свои истории с того места, где вы остановились.';

  @override
  String get tutorialStoryCardsTitle => 'Карты-истории';

  @override
  String get tutorialStoryCardsDesc =>
      'Нажмите, чтобы начать чтение или просмотреть подробности.';

  @override
  String get tutorialLibraryTitle => 'Ваша библиотека';

  @override
  String get tutorialLibraryDesc =>
      'Получите доступ к своим сохраненным историям, загрузкам и спискам чтения здесь.';

  @override
  String get tutorialMenuSettingsTitle => 'Меню и настройки';

  @override
  String get tutorialMenuSettingsDesc =>
      'В этом меню вы найдете настройки, параметры темы, таблицу лидеров и многое другое.';

  @override
  String get tutorialWelcomeTitle => 'Добро пожаловать в Кодекс!';

  @override
  String get tutorialWelcomeDesc =>
      'Давайте познакомим вас с приложением. Нажмите в любом месте, чтобы продолжить или пропустить тур.';

  @override
  String get totalLabel => 'всего';

  @override
  String get reactionsLabel => 'Реакции';

  @override
  String get voiceNotesLabel => 'Голосовые заметки';

  @override
  String get recordLabel => 'Запись';

  @override
  String get noVoiceNotes => 'Пока нет голосовых заметок';

  @override
  String get firstVoiceNotePrompt =>
      'Станьте первым, кто оставит голосовую заметку!';

  @override
  String get microphonePermissionRequired => 'Требуется разрешение на микрофон';

  @override
  String get saveVoiceNote => 'Сохранить заметку';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Голосовая запись для параграфа $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Максимум $time';
  }

  @override
  String get startRecordingPrompt => 'Нажмите на кнопку, чтобы начать запись';

  @override
  String get voiceNoteUploadError => 'Не удалось загрузить голосовую заметку';

  @override
  String get report => 'Пожаловаться';

  @override
  String get podcastStudio => 'Подкаст-студия';

  @override
  String get soundEffects => 'Звуковые эффекты';

  @override
  String get startNarrationPrompt =>
      'Нажмите кнопку записи, чтобы начать чтение главы вслух';

  @override
  String get narrationUploading => 'Загрузка озвучки...';

  @override
  String get narrationUploadSuccess => 'Успешно загружено!';

  @override
  String get narrationUploadError => 'Ошибка загрузки';

  @override
  String get selectNarration => 'Выбрать озвучку';

  @override
  String narratorLabel(String name) {
    return 'Озвучено: $name';
  }

  @override
  String get noNarrations => 'Озвучек пока нет';

  @override
  String get firstNarrationPrompt => 'Станьте первым, кто запишет озвучку!';

  @override
  String get pendingNarrationsEmpty => 'Нет ожидающих озвучек';

  @override
  String get approve => 'Одобрить';

  @override
  String get nowPlaying => 'СЕЙЧАС ИГРАЕТ';

  @override
  String get sleepTimer => 'Таймер сна';

  @override
  String minutesLabel(int minutes) {
    return '$minutes мин.';
  }

  @override
  String get endOfChapter => 'В конце главы';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Остановится через $minutes мин.';
  }

  @override
  String get newAudioChapter => 'Новая аудиоглава';

  @override
  String get editAudioChapter => 'Редактировать главу';

  @override
  String get recordingStatusLabel => 'Идет запись...';

  @override
  String get recordingCompleteLabel => 'Запись завершена';

  @override
  String get rerecordLabel => 'Записать заново';

  @override
  String get readyToRecordLabel => 'Готово к записи';

  @override
  String get startRecordingActionLabel => 'Нажмите кнопку, чтобы начать запись';

  @override
  String get storyFormat => 'Формат истории';

  @override
  String get writtenStory => 'Текст';

  @override
  String get writeText => 'Написать текст';

  @override
  String get audioStory => 'Аудио';

  @override
  String get recordAudio => 'Записать аудио';

  @override
  String get audioStoryInfo =>
      'В режиме аудио вы можете записать свой голос для каждого главы.';

  @override
  String get effectRain => 'Дождь';

  @override
  String get effectThunder => 'Гром';

  @override
  String get effectWind => 'Ветер';

  @override
  String get effectFire => 'Огонь';

  @override
  String get effectOcean => 'Морские волни';

  @override
  String get effectBirds => 'Пение птиц';

  @override
  String get effectFootsteps => 'Шаги';

  @override
  String get effectDoor => 'Открытие двери';

  @override
  String get effectKnock => 'Стук в дверь';

  @override
  String get effectGlass => 'Брызги стекла';

  @override
  String get effectSuspense => 'Напряжение';

  @override
  String get effectRomantic => 'Романтика';

  @override
  String get effectHappy => 'Веселье';

  @override
  String get effectSad => 'Грусть';

  @override
  String get effectHorror => 'Ужас';

  @override
  String get effectCrowd => 'Толпа';

  @override
  String get effectCity => 'Город';

  @override
  String get effectForest => 'Лес';

  @override
  String get anonymousLabel => 'Аноним';

  @override
  String get categoryNature => 'Природа';

  @override
  String get categoryAction => 'Действие';

  @override
  String get categoryMusic => 'Музыка';

  @override
  String get categoryAmbience => 'Атмосфера';

  @override
  String get pleaseEnterChapterTitle => 'Пожалуйста, введите название главы';

  @override
  String get pleaseRecordAudio => 'Пожалуйста, запишите аудио';

  @override
  String get paragraph => 'Абзац';

  @override
  String get noPendingNarrations => 'Нет ожидающих озвучек';

  @override
  String effectsCount(int count) {
    return '$count эффектов';
  }

  @override
  String get studioGain => 'Прирост';

  @override
  String get studioReverb => 'Реверберация';

  @override
  String get studioNoiseReduction => 'Шумоподавление';

  @override
  String get micSettings => 'Настройки микрофона';

  @override
  String get waveform => 'Форма волны';

  @override
  String get fromYourVoice => 'От твоего голоса';

  @override
  String get listenNow => 'Слушай сейчас';

  @override
  String get minutes => 'Минуты';

  @override
  String get effectPiano => 'Фортепиано';

  @override
  String get speed => 'Скорость';

  @override
  String get likeVerb => 'Нравиться';

  @override
  String get studioRecording => 'Запись';

  @override
  String get studioPaused => 'Приостановлено';

  @override
  String get studioResume => 'Резюме';

  @override
  String get studioStop => 'Останавливаться';

  @override
  String get studioTrimStart => 'Обрезать начало';

  @override
  String get studioTrimEnd => 'Обрезать конец';

  @override
  String get studioDeleteSegment => 'Удалить сегмент';

  @override
  String get studioNoiseRemoval => 'Удаление шума';

  @override
  String get studioAudioCleaning => 'Очистка аудио';

  @override
  String get studioEffectsLibrary => 'Библиотека эффектов';

  @override
  String get authorNote => 'Заметка автора';

  @override
  String get listenAuthorNote => 'Послушайте заметку автора';

  @override
  String get addToCollection => 'Добавить в коллекцию';

  @override
  String get createCollection => 'Создать коллекцию';

  @override
  String get collectionName => 'Название коллекции';

  @override
  String get myCollections => 'Мои коллекции';

  @override
  String get readyToRecord => 'Готов к записи';

  @override
  String get script => 'Скрипт';

  @override
  String get autoScroll => 'Автоматическая прокрутка';

  @override
  String get discardRecordingTitle => 'Отменить запись';

  @override
  String get discardRecordingDesc => 'Отменить описание записи';

  @override
  String get uploadSuccess => 'Загрузка прошла успешно';

  @override
  String uploadFailed(String error) {
    return 'Загрузка не удалась';
  }

  @override
  String get narrationPublishedTitle => 'Повествование опубликовано';

  @override
  String get narrationPublishedDesc => 'Повествование Опубликованное описание';

  @override
  String get micPermissionRequired =>
      'Требуется разрешение на использование микрофона';

  @override
  String get giftLabel => 'Подарочная этикетка';

  @override
  String get bookmark => 'Закладка';

  @override
  String get bookmarkAdded => 'Закладка добавлена';

  @override
  String get bookmarkRemoved => 'Закладка удалена';

  @override
  String get selectGift => 'Выберите подарок';

  @override
  String giftSent(String name) {
    return 'Gift sent!';
  }

  @override
  String get premiumListening => 'Премиум-прослушивание';

  @override
  String get noCollectionsYet => 'Коллекций пока нет.';

  @override
  String get createFirstCollection => 'Создайте свою первую коллекцию!';

  @override
  String storiesCount(int count) {
    return '$count историй';
  }

  @override
  String get addedToCollection => 'Добавлено в коллекцию';

  @override
  String get removedFromCollection => 'Удален из коллекции';

  @override
  String get reviewRecording => 'Обзор записи';

  @override
  String get rerecord => 'Перезаписать';

  @override
  String get exitRecordingTitle => 'Выйти из записи';

  @override
  String get exitRecordingMessage => 'Сообщение о выходе из записи';

  @override
  String get effectAdded => 'Эффект добавлен';

  @override
  String get cutRegions => 'Вырезать регионы';

  @override
  String get recording => 'Запись';

  @override
  String get ready => 'Готовый';

  @override
  String get voiceNote => 'Голосовая заметка';

  @override
  String get ecoCancellation => 'Эко отмена';

  @override
  String get audioCompression => 'Сжатие звука';

  @override
  String get scriptReading => 'Чтение';

  @override
  String get scriptWriting => 'Письмо';

  @override
  String get scriptWritingHint => 'Совет по написанию сценария';

  @override
  String get enterScriptHint => 'Введите подсказку сценария';

  @override
  String get audioEditor => 'Аудио редактор';

  @override
  String get trimAudio => 'Обрезать аудио';

  @override
  String get audioEffects => 'Аудио эффекты';

  @override
  String get fadeEffects => 'Эффекты затухания';

  @override
  String get backgroundMusic => 'Фоновая музыка';

  @override
  String get noiseReduction => 'Шумоподавление';

  @override
  String get bassBoost => 'Усиление басов';

  @override
  String get reverb => 'Реверберация';

  @override
  String get duration => 'Продолжительность';

  @override
  String get applyChanges => 'Применить изменения';

  @override
  String get bgMusicRain => 'Дождь';

  @override
  String get bgMusicForest => 'Лес';

  @override
  String get bgMusicPiano => 'Фортепиано';

  @override
  String get bgMusicLofi => 'Лофи';

  @override
  String get bgMusicOcean => 'Океан';

  @override
  String get bgMusicCafe => 'Кафе';

  @override
  String get equalizer => 'Эквалайзер';

  @override
  String get bass => 'Бас';

  @override
  String get treble => 'Высокие частоты';

  @override
  String get reset => 'Перезагрузить';

  @override
  String get addBookmark => 'Добавить закладку';

  @override
  String get bookmarks => 'Закладки';

  @override
  String get noBookmarks => 'Закладок пока нет.';

  @override
  String get downloadForOffline => 'Скачать оффлайн';

  @override
  String get downloading => 'Загрузка...';

  @override
  String get deleteDownload => 'Удалить загрузку';

  @override
  String get deleteDownloadConfirm => 'Удалить Загрузить Подтвердить';

  @override
  String get shareAtTime => 'Поделитесь во время';

  @override
  String get searchWord => 'Поиск слова';

  @override
  String get chapterTitle => 'Название главы';

  @override
  String get apply => 'Применить';

  @override
  String get maxDistance => 'Макс. Дистанция';

  @override
  String get defaultUserName => 'Пользователь';

  @override
  String get insufficientCoinsForSuperLike =>
      'Недостаточно монет для Super Like!';

  @override
  String get km => 'км';

  @override
  String get storyNotFound => 'История не найдена';

  @override
  String get continueListening => 'Продолжить слушать';

  @override
  String get continueReadingPrefix => 'Вы остановились на: ';

  @override
  String get startListening => 'СЛУШАТЬ';

  @override
  String get minutesAbbr => 'мин';

  @override
  String get audioNote => 'Аудио заметка';

  @override
  String get commentAction => 'Комментировать';

  @override
  String get commentNotificationTitle => 'Новый комментарий! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username прокомментировал цитату: \"$comment\"';
  }

  @override
  String get tokenError => 'Ошибка сессии, пожалуйста, войдите снова.';

  @override
  String get socialLikeNotifTitle => 'Новый лайк';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name liked your post: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'Новый ответ';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name replied to your post: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Цитируется';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name quoted your post: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'Репостено';

  @override
  String socialRepostNotifBody(String name) {
    return '$name сделал репост вашего сообщения.';
  }

  @override
  String get codexCoinRateTR => '1 монета Кодекса = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 монета Кодекса = 0,20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount Монет';
  }

  @override
  String get adminPanelSubtitle => 'Управление системой';

  @override
  String get loginRequired => 'Войти';

  @override
  String get noDrafts => 'Нет черновиков.';

  @override
  String get defaultShareText => 'Цитата из Codex...';

  @override
  String get requiredField => 'Обязательно';

  @override
  String get passwordMismatch => 'Пароли не совпадают';

  @override
  String get other => 'Другое';

  @override
  String get postUpdated => 'Пост обновлен!';

  @override
  String get commentDeleted => 'Комментарий удален!';

  @override
  String get editComment => 'Редактировать комментарий';

  @override
  String get commentUpdated => 'Комментарий обновлен!';

  @override
  String get userBlockedYou => 'Этот пользователь заблокировал вас';

  @override
  String get unblock => 'Разблокировать';

  @override
  String get premiumSubscription => 'Кодекс Премиум';

  @override
  String get premiumActive => 'АКТИВЕН';

  @override
  String get premiumFeatureNoAds => 'Без рекламы';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins каждый месяц';

  @override
  String get premiumFeatureBadge => 'Эксклюзивный премиум значок';

  @override
  String premiumExpiryDate(String date) {
    return 'Истекает: $date';
  }

  @override
  String get purchaseButton => 'Купить';

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get coinPackageSubtitle => 'Пакет Codex Coins';

  @override
  String get premiumActivated => 'Премиум-подписка активирована! 🎉';

  @override
  String get giftReceivedTitle => 'Подарок получен! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName отправил вам $amount монет за \'$storyTitle\'!';
  }

  @override
  String get giftSentTitle => 'Подарок отправлен ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Вы отправили $amount монет автору $authorName.';
  }

  @override
  String get premiumActiveTitle => 'Премиум активен! 🌟';

  @override
  String get premiumActiveBody =>
      'Ваша подписка Codex Premium успешно активирована. Спасибо!';

  @override
  String get coinsLoadedTitle => 'Монеты зачислены 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount монет добавлено на ваш счет. Приятного чтения!';
  }

  @override
  String get editorsChoiceDesc =>
      'Обязательно прочтите, обязательно посмотрите';

  @override
  String get channels => 'Каналы';

  @override
  String get createChannel => 'Создать канал';

  @override
  String get channelDesc => 'Описание';

  @override
  String get channelNameHint => 'Пример: Книжный клуб';

  @override
  String get joinChannel => 'Присоединиться к каналу';

  @override
  String get channelMembers => 'Члены';

  @override
  String get noChannels => 'Каналов пока нет. Создайте его!';

  @override
  String get createChannelTitle => 'Создать канал';

  @override
  String get noPinnedMessages => 'Нет закрепленных сообщений.';

  @override
  String pinnedBy(String senderName) {
    return 'Закреплен пользователем $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Медленный режим активен. Пожалуйста, подождите ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Загрузка медиа...';

  @override
  String get shareImage => 'Поделиться изображением';

  @override
  String get shareVideo => 'Поделиться видео';

  @override
  String get camera => 'Камера';

  @override
  String get moderationSettings => 'Настройки модерации';

  @override
  String get slowMode => 'Медленный режим';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Время ожидания между сообщениями ${seconds}s';
  }

  @override
  String get selectDuration => 'Выберите продолжительность';

  @override
  String userMutedFor(String duration) {
    return 'Пользователь отключил звук для $duration';
  }

  @override
  String get myProfile => 'Мой профиль';

  @override
  String get promoteToAdmin => 'Повышение до администратора';

  @override
  String get demoteAdmin => 'Удалить администратора';

  @override
  String get muteUser => 'Немой';

  @override
  String get kick => 'Пинать';

  @override
  String get ban => 'Запретить';

  @override
  String get unpinMessage => 'Открепить сообщение';

  @override
  String get pinMessage => 'Пин-сообщение';

  @override
  String welcomeToRoom(String roomName) {
    return 'Добро пожаловать в комнату #$roomName!';
  }

  @override
  String get startConversation => 'Начать разговор.';

  @override
  String get typeToSearch => 'Введите для поиска';

  @override
  String noResultsFor(String query) {
    return 'Нет результатов по запросу \"$query\"';
  }

  @override
  String get changePassword => 'Изменить пароль';

  @override
  String get oldPassword => 'Старый пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get passwordRequired => 'Требуется пароль';

  @override
  String get incorrectPassword => 'Неправильный пароль';

  @override
  String get passwordUpdated => 'Пароль успешно обновлен';

  @override
  String enterRoomPassword(String roomName) {
    return 'Введите пароль для #$roomName';
  }

  @override
  String get textChannels => 'ТЕКСТОВЫЕ КАНАЛЫ';

  @override
  String get createTextChannel => 'Создать текстовый канал';

  @override
  String get textChannel => 'Текстовый канал';

  @override
  String get lockedChannel => 'Заблокированный канал (зашифрованный)';

  @override
  String get editChannel => 'Редактировать канал';

  @override
  String get channelDescription => 'Описание канала';

  @override
  String get members => 'ЧЛЕНЫ';

  @override
  String get online => 'ОНЛАЙН';

  @override
  String get offline => 'OFFLINE';

  @override
  String get owner => 'Владелец';

  @override
  String get admin => 'Админ';

  @override
  String slowModeDesc(int seconds) {
    return 'Участники могут отправлять сообщения каждые $seconds секунд.';
  }

  @override
  String get channelCreated => 'Канал успешно создан';

  @override
  String get channelDeleted => 'Канал удален';

  @override
  String get deleteChannelConfirm =>
      'Вы уверены, что хотите удалить этот канал? Невозможно отменить.';

  @override
  String get leaveChannelConfirm =>
      'Вы уверены, что хотите покинуть этот канал?';

  @override
  String get messagePinned => 'Сообщение закреплено';

  @override
  String get messageUnpinned => 'Сообщение откреплено';

  @override
  String get searchChannels => 'Поиск каналов';

  @override
  String get searchMembers => 'Поиск участников';

  @override
  String get noMembers => 'Участники не найдены';

  @override
  String get gallery => 'Галерея';

  @override
  String get copyText => 'Копировать текст';

  @override
  String get readingListCreated => 'Список для чтения создан.';

  @override
  String get readingListDeleted => 'Список чтения удален';

  @override
  String get addToReadingList => 'Добавить в список чтения';

  @override
  String get createReadingList => 'Создать список чтения';

  @override
  String get publicList => 'Общественный';

  @override
  String get privateList => 'Частный список';

  @override
  String get emptyReadingList => 'Этот список для чтения пуст';

  @override
  String get join => 'Присоединиться';

  @override
  String get required => 'Необходимый';

  @override
  String get closeSearch => 'Закрыть поиск';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Check out my reading list \'$listName\' on Codex! It has $count great stories.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Мой список чтения Кодекса: $listName';
  }

  @override
  String get noReadingListsCreated =>
      'You haven\'t created any reading lists yet.';

  @override
  String get noPublicReadingLists => 'This user has no public reading lists.';

  @override
  String get untitledCollection => 'Безымянная коллекция';

  @override
  String get shareList => 'Поделиться списком';

  @override
  String get addMembers => 'Добавить участников';

  @override
  String get broadcastChannel => 'Трансляционный канал';

  @override
  String get broadcastRoom => 'Трансляционная комната';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Только администраторы могут публиковать сообщения в этой комнате.';

  @override
  String get roomCapacity => 'Вместимость помещения';

  @override
  String get unlimited => 'Безлимитный';

  @override
  String usersCount(int count) {
    return '$count Пользователи';
  }

  @override
  String get roomFull => 'Полный номер';

  @override
  String get joinRoom => 'Присоединиться к комнате';

  @override
  String chapterAge(String age) {
    return 'Глава $age';
  }

  @override
  String get synopsis => 'Краткое содержание';

  @override
  String get nextBook => 'Следующая книга';

  @override
  String get currentlyReading => 'Сейчас читаю';

  @override
  String get editorsChoiceAction => 'Выбор редакции';

  @override
  String matchScore(int score) {
    return '%$score Матч';
  }

  @override
  String get nearby => 'Рядом';

  @override
  String get editMatchProfile => 'Редактировать профиль матча';

  @override
  String get photosMax5 => 'Photos (Max 5)';

  @override
  String get booksReadCount => 'Книги прочитаны';

  @override
  String get favoriteBook => 'Любимая книга';

  @override
  String get top10Books => 'Top 10 Books';

  @override
  String get bookLabel => 'Книга';

  @override
  String get favGenresMax5 => 'Favorite Genres (Max 5)';

  @override
  String get max5GenresError => 'Вы можете выбрать до 5 жанров';

  @override
  String get matchBio => 'Match Bio';

  @override
  String get matchBioHint =>
      'What you write here will appear on your match card...';

  @override
  String get uploadAtLeastOnePhoto =>
      'Вы должны загрузить хотя бы 1 фотографию';

  @override
  String get profileSavedSuccess => 'Профиль успешно сохранен';

  @override
  String get favoriteBooks => 'Favorite Books';

  @override
  String get removeAdsDescription => 'Получите Премиум, чтобы убрать рекламу!';

  @override
  String get premiumCTA => 'Проверьте это';

  @override
  String get reasonSameFavBook => 'Та самая любимая книга! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Общие книги: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Распространенные жанры: $genres';
  }

  @override
  String get reasonReadingSameBook => 'Чтение одной и той же книги 📖';

  @override
  String get reasonNewDiscovery => 'Откройте для себя кого-то нового 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Общий: $common';
  }

  @override
  String get initialMatchMessage => 'Это матч! Передавай привет 👋';

  @override
  String get legalDisclosureTitle =>
      'Юридическая информация и отказ от ответственности';

  @override
  String get legalHeaderWarning =>
      'Пожалуйста, внимательно прочтите эту юридическую информацию перед использованием платформы Кодекса. Прежде чем заниматься монетизацией, подарками, покупками и подпиской на платформе, убедитесь, что вы понимаете все свои права и обязанности.';

  @override
  String get legalTableOfContents => 'Оглавление';

  @override
  String get legalEarningMechTitle => 'Механизм заработка';

  @override
  String get legalEarningMechContent =>
      '1. МОДЕЛЬ ЗАРАБОТКА АВТОРОВ\n\nБудучи автором платформы Кодекса, вы можете получать доход следующими способами:\n\n• Заблокированные главы: вы можете пометить определенные главы своей истории как премиум-контент. Читатели платят монеты за чтение этих глав.\n\n• Советы/подарки: читатели могут отправлять вам монеты напрямую, если им понравилась ваша история.\n\n• Доход от подписки. Авторы-подписчики Кодекса пользуются особыми преимуществами и получают более высокую долю дохода.\n\n2. ВАЖНЫЕ ПРИМЕЧАНИЯ\n\n• Ваш доход рассчитывается после вычета комиссии платформы.\n• Существует минимальная сумма вывода (см. раздел настроек).\n• Платежные запросы обрабатываются в течение 7-14 рабочих дней.\n• Может потребоваться одобрение руководства платформы.\n\n3. ЮРИДИЧЕСКАЯ ОТВЕТСТВЕННОСТЬ\n\n• Вы несете ответственность за свой заработанный доход.\n• Вы должны выполнить свои налоговые обязательства.\n• Кодекс служит лишь промежуточной платформой.';

  @override
  String get legalGiftSystemTitle => 'Система подарков и чаевых';

  @override
  String get legalGiftSystemContent =>
      '1. КАК РАБОТАЕТ СИСТЕМА ПОДАРКОВ\n\nЧитатели могут поддержать своих любимых авторов, отправив монеты:\n\n• Можно отправить минимум 1 монету.\n• Максимального лимита подарков не существует.\n• Отправленные подарки ВОЗВРАТУ НЕ ПОДЛЕЖАТ.\n\n2. ДЛЯ АВТОРОВ\n\n• Из полученных вами подарков вычитается 30% комиссии платформы.\n• Оставшаяся сумма зачисляется на ваш кошелек.\n• Вы можете инициировать вывод средств со своего кошелька.\n\n3. ДЛЯ ЧИТАТЕЛЕЙ\n\n• Возврат монет НЕ МОЖЕТ быть произведен после отправки подарка.\n• Если вы отправите подарок не тому человеку, платформа не несет ответственности.\n• Подарочные транзакции обрабатываются мгновенно.\n\n4. ОТВЕТСТВЕННОСТЬ ПЛАТФОРМЫ\n\n• Кодекс действует только как посредник в сделках дарения между пользователями.\n• Свяжитесь со службой поддержки, если после отправки подарка возникла техническая ошибка.\n• Платформа не гарантирует возврат подарков ни при каких обстоятельствах.';

  @override
  String get legalLockedContentTitle =>
      'Заблокированный контент и политика покупок';

  @override
  String get legalLockedContentContent =>
      '1. ЧТО ТАКОЕ ЗАКРЫТЫЙ КОНТЕНТ?\n\nАвторы могут пометить определенные главы своих рассказов как «Оригинальный Кодекс». Эти главы:\n\n• Требовать от читателей платить монеты за разблокировку.\n• Обычно стоимость главы составляет 5 монет (автор может изменить ее).\n• Доступны постоянно после разблокировки.\n\n2. ПРАВИЛА ПОКУПКИ\n\n• Заблокированные главы НЕ МОГУТ БЫТЬ ВОЗВРАЩЕНЫ после покупки.\n• У вас есть неограниченный доступ к контенту.\n• Если у вас возникли технические проблемы, обратитесь в службу поддержки.\n\n3. ИСПОЛЬЗОВАНИЕ МОНЕТОВ\n\n• Транзакция покупки мгновенно списывается с вашего баланса Coin.\n• Транзакция не будет завершена, если на балансе недостаточно средств.\n• Вы можете использовать раздел «Магазин» для покупки монет.\n\n4. КАЧЕСТВО КОНТЕНТА И ОТВЕТСТВЕННОСТЬ\n\n• Кодекс НЕ НЕСЕТ ОТВЕТСТВЕННОСТИ за качество контента, создаваемого авторами.\n• Вы можете сообщить о жалобах на контент в службу поддержки.\n• Платформа оставляет за собой право удалять нежелательный контент.';

  @override
  String get legalSubscriptionTitle => 'Подписка и система монет';

  @override
  String get legalSubscriptionContent =>
      '1. СИСТЕМА МОНЕТ КОДЕКСА\n\nМонета — это виртуальная валюта платформы Кодекса:\n\n• Приобретено за реальные деньги.\n• Используется для разблокировки заблокированного контента.\n• Используется для отправки советов авторам.\n• Покупка монет НЕ ПОДЛЕЖИТ ВОЗВРАТУ.\n\n2. ПОКУПКА МОНЕТ\n\n• Приобретено в магазине Google Play или App Store.\n• Можно использовать мобильный платеж, кредитную карту или другие способы оплаты.\n• Купленные монеты мгновенно загружаются на ваш аккаунт.\n\n3. СИСТЕМА ПОДПИСКИ (ДЛЯ АВТОРОВ)\n\nАвторы могут подать заявку на получение статуса «Автора-подписчика Кодекса»:\n\n• Требуется одобрение руководства платформы.\n• Авторы-подписчики получают выгоду от более низких комиссионных ставок.\n• Предлагает специальные значки и преимущества видимости.\n\n4. ВАЖНЫЕ ПРЕДУПРЕЖДЕНИЯ\n\n• Монеты НЕ МОГУТ ОБРАТИТЬСЯ в реальные деньги (можно вывести только заработок авторов).\n• Если вы удалите свою учетную запись, неиспользованные монеты НЕ БУДУТ ВОЗВРАЩЕНЫ.\n• Баланс ваших монет не имеет срока действия.';

  @override
  String get legalCommissionTitle => 'Комиссия платформы';

  @override
  String get legalCommissionContent =>
      '1. СТАВКИ КОМИССИИ\n\nПлатформа Кодекса взимает комиссию со следующих транзакций:\n\n• От продаж заблокированных глав: 30 %\n• Доход от чаевых/подарков: 30 %.\n• Эти тарифы могут измениться (пользователи будут уведомлены заранее).\n\n2. РАСЧЕТ КОМИССИИ\n\nПример:\n• Читатель отправляет 10 монет в качестве чаевых.\n• Комиссия платформы: 3 монеты (30%)\n• На кошелек автора зачислено: 7 монет.\n\n3. ПОЧЕМУ ВЗИМАЕТСЯ КОМИССИЯ?\n\n• Стоимость сервера\n• Разработка и обслуживание приложений.\n• Комиссия за обработку платежей\n• Поддержка клиентов и модерация.\n• Безопасность и защита данных\n\n4. ПРЕИМУЩЕСТВА ПОДПИСКИ\n\nСтавки комиссионных ниже для авторов-подписчиков Кодекса:\n\n• Стандартная комиссия: 30%\n• Авторская комиссия подписчика: 20% (можно определить после подачи заявки)\n\n5. ПРОЗРАЧНОСТЬ\n\n• Вы можете просмотреть информацию о комиссии на экране вашего кошелька.\n• Сумма чистой прибыли отображается для каждой транзакции.';

  @override
  String get legalDisclaimerTitle => 'Отказ от ответственности';

  @override
  String get legalDisclaimerContent =>
      '1. ОТВЕТСТВЕННОСТЬ ПЛАТФОРМЫ\n\nПлатформа Кодекса:\n\n• Действует только как ПОСРЕДНИЧЕСКАЯ платформа между пользователями.\n• НЕ НЕСЕТ ОТВЕТСТВЕННОСТИ за контент, созданный пользователями.\n• Предоставляет только техническую инфраструктуру для финансовых транзакций между пользователями.\n\n2. ОТВЕТСТВЕННОСТЬ ЗА КОНТЕНТ\n\n• Авторы заявляют, что им принадлежат авторские права на создаваемый ими контент.\n• Кодекс НЕ НЕСЕТ ОТВЕТСТВЕННОСТИ за контент, нарушающий авторские права.\n• Содержимое, о котором сообщается, проверяется и при необходимости удаляется.\n\n3. ОПЛАТА И ФИНАНСОВАЯ ОТВЕТСТВЕННОСТЬ\n\n• Платформа использует сторонние сервисы для проведения платежных операций (Google Play, App Store).\n• Применяются положения и условия этих услуг.\n• Кодекс не несет ответственности за технические ошибки при проведении платежных операций (но предоставляет поддержку).\n\n4. ПЕРЕРЫВЫ ОБСЛУЖИВАНИЯ\n\n• Платформа может быть временно неработоспособна из-за технического обслуживания или чрезвычайных ситуаций.\n• По возможности пользователи будут уведомлены заранее.\n• Платформа не несет ответственности за убытки из-за перебоев в обслуживании.\n\n5. ОБЯЗАННОСТИ ПОЛЬЗОВАТЕЛЯ\n\n• ВЫ несете ответственность за безопасность своей учетной записи.\n• Никому не сообщайте свой пароль.\n• Немедленно свяжитесь со службой поддержки в случае несанкционированного доступа.\n\n6. ЮРИДИЧЕСКИЕ ПРЕДУПРЕЖДЕНИЯ\n\n• Использование платформы осуществляется исключительно на собственный риск пользователя.\n• Кодекс не дает никаких гарантий (гарантия обслуживания, гарантия дохода и т. д.).\n• Платформа оставляет за собой право вносить изменения в соответствии с требованиями законодательства.';

  @override
  String get legalTaxTitle => 'Налоговая ответственность';

  @override
  String get legalTaxContent =>
      '1. НАЛОГОВАЯ ОТВЕТСТВЕННОСТЬ ПОЛЬЗОВАТЕЛЯ\n\n⚠️ВАЖНО: Налоговая ответственность за ВСЕ ДОХОДЫ, которые вы получаете через платформу Кодекса, лежите на ВАС.\n\n• Платформа НЕ подает налоговые декларации от вашего имени.\n• Вы ДОЛЖНЫ декларировать свои доходы в соответствии с местным налоговым законодательством.\n• Кодекс НЕ предоставляет консультационные услуги по налогообложению.\n\n2. ДОКУМЕНТЫ О ДОХОДАХ\n\n• Вы можете загрузить историю транзакций с экрана своего кошелька.\n• Эти документы можно использовать для вашей налоговой декларации.\n• Свяжитесь со службой поддержки для получения более подробных запросов на документы.\n\n3. МЕЖДУНАРОДНЫЕ ПОЛЬЗОВАТЕЛИ\n\n• Вы обязаны соблюдать налоговое законодательство вашей страны.\n• Кодекс НЕ НЕСЕТ ОТВЕТСТВЕННОСТИ за соблюдение международных налоговых правил.\n• Возможно, вам придется платить налоги в соответствии с законодательством страны, в которой вы получаете доход.\n\n4. НАЛОГОВАЯ ОБЯЗАТЕЛЬСТВА\n\n• Возможно, вам придется стать налогоплательщиком, если вы превысите определенный порог дохода.\n• Мы рекомендуем проконсультироваться по этому вопросу в местной налоговой инспекции или у финансового консультанта.\n\n5. ЗАПИСИ ПЛАТФОРМЫ\n\n• Кодекс может передавать информацию налоговым органам, когда это требуется по закону.\n• Все ваши транзакции записываются.\n• Настоятельно рекомендуется проводить прозрачные и законные транзакции.\n\n6. РЕКОМЕНДАЦИИ\n\n• Ведите регулярный учет доходов и расходов.\n• Отслеживайте свои доходы на отдельном счете.\n• Получите профессиональную поддержку по налоговым вопросам.\n• Своевременно выполняйте свои юридические обязательства.';

  @override
  String get legalRefundTitle => 'Политика возврата';

  @override
  String get legalRefundContent =>
      '1. ОБЩАЯ ПОЛИТИКА ВОЗВРАТА\n\n⚠️ОЧЕНЬ ВАЖНО: МОНЕТЫ и цифровой контент, приобретенные на платформе Codex, ВОЗВРАТУ НЕ ПОДЛЕЖАТ.\n\nПричины:\n• Мгновенная доставка цифрового контента.\n• Потребленный контент не подлежит возврату.\n• Эксплуатационная устойчивость платформы\n\n2. ПРОДУКТЫ, НЕ ПОДЛЕЖАЩИЕ ВОЗВРАТУ.\n\n• Приобретенные пакеты монет\n• Разблокированные главы истории.\n• Отправленные чаевые/подарки.\n• Используемые премиум-функции.\n\n3. ИСКЛЮЧИТЕЛЬНЫЕ СЛУЧАИ\n\nЗапросить возврат средств можно только в следующих ситуациях:\n\n• Если двойной платеж был произведен из-за технической ошибки\n• Если транзакция покупки завершена, но контент не доставлен.\n• Если несанкционированная транзакция была совершена с вашей учетной записи из-за несанкционированного доступа\n\n4. ПРОЦЕСС ЗАПРОСА НА ВОЗВРАТ СРЕДСТВ\n\nЕсли у вас исключительная ситуация:\n\n• Обратиться в службу поддержки.\n• Предоставьте подробную информацию о транзакции (дата, сумма, идентификатор транзакции).\n• Отправляйте скриншоты и доказательства.\n• Ответ в течение 7–14 рабочих дней.\n\n5. ВОЗВРАТЫ В APP STORE/GOOGLE PLAY\n\n• Запросы на возврат средств за покупки монет должны быть поданы в соответствующий магазин (App Store или Google Play).\n• На Codex распространяются правила возврата средств этих магазинов.\n• Политика магазина может отличаться.\n\n6. НАШЕ ПРЕДУПРЕЖДЕНИЕ\n\nПрежде чем совершить покупку:\n• Внимательно проверяйте, что покупаете.\n• Проверьте количество и цену монет.\n• Помните, что возврат средств невозможен.\n• Если у вас есть вопросы, сначала свяжитесь со службой поддержки.';

  @override
  String get legalUserRightsTitle =>
      'Права пользователей и конфиденциальность данных';

  @override
  String get legalUserRightsContent =>
      '1. KVKK И КОНФИДЕНЦИАЛЬНОСТЬ ДАННЫХ\n\nКодекс защищает данные пользователей в соответствии с KVKK (Закон о защите персональных данных) и GDPR (Общие европейские правила защиты данных).\n\n• Ваши личные данные зашифрованы.\n• Не передается третьим лицам без разрешения.\n• Хранится на защищенных серверах.\n\n2. ПРАВА ПОЛЬЗОВАТЕЛЯ\n\nВаши права как пользователя:\n\n• Право на доступ к вашим данным\n• Право требовать исправления данных\n• Право требовать удаления данных («Право на забвение»)\n• Право на переносимость данных\n• Право возражать против автоматизированных процессов принятия решений.\n\n3. СБОР И ИСПОЛЬЗОВАНИЕ ДАННЫХ\n\nКодекс собирает следующие данные:\n\n• Информация об учетной записи (адрес электронной почты, имя пользователя)\n• Информация профиля (биография, фото)\n• Данные об использовании (привычки чтения, лайки).\n• История транзакций (покупки, доходы)\n\nЭти данные используются для:\n• Предоставление и улучшение услуг\n• Система персонализированных рекомендаций.\n• Безопасность и предотвращение мошенничества.\n• Выполнение юридических обязательств\n\n4. ФАЙЛЫ КУКИ\n\n• Платформа использует файлы cookie для улучшения пользовательского опыта.\n• Основные файлы cookie: необходимы для функциональности приложения.\n• Аналитические файлы cookie: используются для статистики использования.\n• Вы можете управлять настройками файлов cookie в настройках.\n\n5. УДАЛЕНИЕ АККАУНТА\n\nВы можете удалить свою учетную запись в любое время:\n\n• Используйте «Настройки» > «Удалить учетную запись».\n• Восстановление возможно в течение 30 дней.\n• ВСЕ ваши данные НАВСЕГДА удаляются через 30 дней.\n• Неиспользованный баланс монет НЕ ВОЗВРАЩАЕТСЯ.\n\n6. БЕЗОПАСНОСТЬ ДАННЫХ\n\nКодекс защищает ваши данные посредством:\n\n• Использование шифрования SSL/TLS.\n• Проведение регулярных проверок безопасности.\n• Мониторинг и блокировка несанкционированного доступа\n• Регулярное применение обновлений безопасности.\n\n7. СВЯЖИТЕСЬ С НАМИ ДЛЯ ПОДДЕРЖКИ\n\nПо вопросам конфиденциальности данных или ваших прав пользователя:\n• Система поддержки в приложении.\n• Электронная почта: support@codexapp.com.\n• Для Политики конфиденциальности: Настройки > Политика конфиденциальности.\n\n8. ИЗМЕНЕНИЯ ПОЛИТИКИ\n\n• Кодекс оставляет за собой право обновлять эту юридическую информацию.\n• Пользователи будут уведомлены о существенных изменениях.\n• Рекомендуется регулярно просматривать эту страницу.';

  @override
  String get legalFooterText =>
      'Эта юридическая информация объясняет ваши права и обязанности и права и обязанности платформы при использовании платформы Кодекса. Если у вас есть какие-либо вопросы или проблемы, пожалуйста, свяжитесь с нашей службой поддержки.';

  @override
  String get legalLastUpdated => 'Последнее обновление: февраль 2026 г.';

  @override
  String get legalAndDisclaimer =>
      'Юридическая информация и отказ от ответственности';

  @override
  String get noBioYet => 'Биография пока не добавлена.';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String get wrongPassword => 'Текущий пароль неверен.';

  @override
  String get likedYourPost => 'понравился твой пост';

  @override
  String get commentedOnYourPost => 'прокомментировал ваше сообщение';

  @override
  String get repliedToYourLine => 'ответил на твою линию';

  @override
  String get sentYouAGift => 'отправил тебе подарок';

  @override
  String get repostedYourPost => 'репостнул твой пост';

  @override
  String get repliedToYourPost => 'ответил на твой пост';

  @override
  String get mentionedYou => 'упомянул тебя';

  @override
  String get publishedANewStory => 'опубликовал новую историю';

  @override
  String get publishedANewChapter => 'опубликовал новую главу';

  @override
  String get codexChatTitle => 'Поговорить с Codex';

  @override
  String get codexChatSubtitle => 'Чат с персонажами';

  @override
  String get codexChatBadge => 'ИИ';

  @override
  String get codexPreparing => 'Подготовка Codex...';

  @override
  String get codexActivate => 'Активировать Codex';

  @override
  String get codexLoadingInfo =>
      'Загрузка движка Codex. Это происходит только один раз.';

  @override
  String get codexFirstTimeInfo =>
      'Мне нужно загрузить движок Codex на ваш телефон (~2.5 ГБ) для чата с персонажами. Он загружается один раз и работает полностью офлайн.';

  @override
  String get stopDownload => 'Остановить загрузку';

  @override
  String get codexOfflineSupport => 'Интернет не требуется после загрузки';

  @override
  String get poweredByCodex => 'На базе Codex';

  @override
  String get aboutCodex => 'О Codex';

  @override
  String get codexDescription =>
      'Codex — это проприетарный ИИ-движок, разработанный специально для Codex Story. Все вычисления происходят прямо на вашем устройстве.';

  @override
  String get codexLabelEngine => '🚀 Движок';

  @override
  String get codexLabelPrivacy => '🔒 Конфиденциальность';

  @override
  String get codexLabelInternet => '🌐 Интернет';

  @override
  String get codexLabelChat => '💬 Чат';

  @override
  String get codexStatusUnlimitedChat => 'Безлимитные сообщения';

  @override
  String get codexStatusPrivacyInfo => 'Данные не покидают устройство';

  @override
  String get codexStatusNoInternet => 'Не требуется (Полностью офлайн)';

  @override
  String get codexStatusCheckingDevice => 'Проверка устройства...';

  @override
  String get codexStatusCheckingModel => 'Проверка файла модели...';

  @override
  String get codexStatusLoadingContext =>
      'Загрузка глав и контекста персонажа...';

  @override
  String get codexStatusStartingSession => 'Запуск сессии персонажа...';

  @override
  String get codexToChatWith => 'для общения с';

  @override
  String codexChatHint(String characterName) {
    return 'Поговорите с $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Файл модели не найден. Пожалуйста, сначала скачайте.';

  @override
  String get storyWorldTitle => 'Сюжетный мир';

  @override
  String get charactersTab => 'Персонажи';

  @override
  String get glossaryTab => 'Глоссарий';

  @override
  String get timelineTab => 'Хронология';

  @override
  String get factionsTab => 'Фракции';

  @override
  String get worldMapTab => 'Карта мира';

  @override
  String get relationMapTab => 'Карта отношений';

  @override
  String get factionName => 'Название фракции';

  @override
  String get factionMotto => 'Девиз';

  @override
  String get factionMottoHint => 'Пример: Единство – это сила…';

  @override
  String get factionDescription => 'Описание';

  @override
  String get factionColor => 'Цвет';

  @override
  String get factionMembers => 'Члены';

  @override
  String get addFaction => 'Добавить фракцию';

  @override
  String get editFaction => 'Редактировать фракцию';

  @override
  String get noFactionsYet => 'Фракции пока не добавлены.';

  @override
  String get selectMembers => 'Выберите участников';

  @override
  String memberCount(int count) {
    return '$count Участники';
  }

  @override
  String get addRelation => 'Добавить отношение';

  @override
  String get editRelation => 'Редактировать отношение';

  @override
  String get relationType => 'Тип';

  @override
  String get relationRomantic => '❤️ Романтик';

  @override
  String get relationEnemy => '⚔️ Враг';

  @override
  String get relationFamily => '👨‍👩‍👧 Семья';

  @override
  String get relationAlly => '🤝 Союзник';

  @override
  String get relationRival => '🔥 Соперник';

  @override
  String get relationMentor => '🎓 Наставник';

  @override
  String get relationBetrayal => '💔 Предательство';

  @override
  String get relationServant => '🛡️ Слуга';

  @override
  String get relationPolitical => '🏛️ Политическая';

  @override
  String get relationMysterious => '❓Загадочный';

  @override
  String get relationDescription => 'Описание';

  @override
  String get relationStrength => 'Сила отношений';

  @override
  String get relationDirection => 'Направление';

  @override
  String get oneWay => 'В одну сторону';

  @override
  String get twoWay => 'двухсторонний';

  @override
  String get showAll => 'Все';

  @override
  String get connections => 'связи';

  @override
  String get noRelationsYet => 'Отношения между персонажами пока не добавлены.';

  @override
  String get selectCharacter => 'Выберите персонажа';

  @override
  String get fromCharacter => 'От';

  @override
  String get toCharacter => 'К';

  @override
  String get characterStatus => 'Статус';

  @override
  String get statusAlive => 'Живой';

  @override
  String get statusDead => 'Мертвый';

  @override
  String get statusMissing => 'Отсутствующий';

  @override
  String get statusUnknown => 'Неизвестный';

  @override
  String get firstAppearance => 'Первое появление';

  @override
  String get firstAppearanceHint => 'Пример: Глава 3';

  @override
  String get personalityTraits => 'Черты личности';

  @override
  String get addTrait => 'Добавить черту';

  @override
  String get traitName => 'Имя черты';

  @override
  String get traitNameHint => 'Пример: Мужество';

  @override
  String get traitValue => 'Значение (1-10)';

  @override
  String get characterGallery => 'Галерея персонажей';

  @override
  String get addImage => 'Добавить изображение';

  @override
  String get characterProfile => 'Профиль персонажа';

  @override
  String get worldMap => 'Карта мира';

  @override
  String get uploadMap => 'Загрузить карту';

  @override
  String get addPin => 'Добавить пин';

  @override
  String get editPin => 'Изменить пин';

  @override
  String get pinTitle => 'Название местоположения';

  @override
  String get pinDescription => 'Описание местоположения';

  @override
  String get noPinsYet => 'Пины пока не добавлены.';

  @override
  String get noMapYet => 'Карта мира еще не загружена.';

  @override
  String get tapToAddPin => 'Нажмите на карту, чтобы добавить булавку';

  @override
  String get authorControls => 'Авторский контроль';

  @override
  String get visibilitySettings => 'Настройки видимости';

  @override
  String get hideItem => 'Скрывать';

  @override
  String get showItem => 'Показывать';

  @override
  String get spoilerProtection => 'Защита от спойлеров';

  @override
  String get visibleAfterChapter => 'Видно после главы';

  @override
  String get worldStats => 'Мировая статистика';

  @override
  String get hiddenItems => 'Скрытые предметы';

  @override
  String get visibleItems => 'Видимые элементы';

  @override
  String get exploreWorld => 'Исследуй мир';

  @override
  String get worldBuilding => 'Мировое строительство';

  @override
  String get noContentYet => 'Контент еще не добавлен.';

  @override
  String get writeToCreateStory => 'Напишите, чтобы создать историю';

  @override
  String get recordToCreateStory => 'Запишите, чтобы создать историю';

  @override
  String get voiceNoteManagementDesc =>
      'К вашей истории прикреплена голосовая заметка. Что бы вы хотели сделать?';

  @override
  String get draftAutoLoaded => 'Черновик загружен автоматически';

  @override
  String get draftFound => 'Черновик найден';

  @override
  String get draftRestoreQuestion =>
      'У вас есть несохраненный черновик. Хотите загрузить его?';

  @override
  String get noDelete => 'Нет, Удалить';

  @override
  String get yesLoad => 'Да, загрузить';

  @override
  String get selectHint => 'Выбирать...';

  @override
  String get currentMembers => 'Текущие участники';

  @override
  String get charactersCount => 'count Персонажи';

  @override
  String get wordCountLabel => 'count Слова';

  @override
  String get overview => 'Обзор';

  @override
  String get analytics => 'Аналитика';

  @override
  String get quickLook => 'Быстрый просмотр';

  @override
  String get likesNoun => 'Нравится';

  @override
  String get commentsNoun => 'Комментарии';

  @override
  String get libraryNoun => 'Библиотека';

  @override
  String get authorNoteTab => 'Примечание автора';

  @override
  String get storyTip => 'Совет по истории';

  @override
  String get dashboardAuthorNoteDesc =>
      'Убедитесь, что ваша обложка высокого качества. Читатели кликают на привлекательные обложки на 40% чаще.';

  @override
  String get formatInteractive => 'Интерактивная история';

  @override
  String get formatStandard => 'Стандартный';

  @override
  String get interactiveStoryDesc =>
      'Создайте интерактивную фантастику с разветвляющимися путями и разными концовками в зависимости от выбора читателя.';

  @override
  String get standardStoryDesc =>
      'Традиционный опыт линейного чтения, написанный глава за главой.';

  @override
  String get nodes => 'Узлы';

  @override
  String get roadmap => 'Дорожная карта';

  @override
  String get howToWriteInteractive => 'Как написать интерактивную историю?';

  @override
  String get howToWriteStep1Title => 'Создать стартовый узел';

  @override
  String get howToWriteStep1Desc =>
      'Первый добавляемый вами узел становится точкой входа в историю.';

  @override
  String get howToWriteStep2Title => 'Написать текст истории';

  @override
  String get howToWriteStep2Desc =>
      'Напишите абзацы, которые читатель увидит внутри узла.';

  @override
  String get howToWriteStep3Title => 'Добавить варианты решения';

  @override
  String get howToWriteStep3Desc =>
      'Добавьте кнопки типа «Идти налево», «Идти направо» для читателя.';

  @override
  String get howToWriteStep4Title => 'Связать узлы вместе';

  @override
  String get howToWriteStep4Desc =>
      'Выберите, к какому узлу ведет каждое решение.';

  @override
  String get howToWriteStep5Title => 'Установить конечные точки';

  @override
  String get howToWriteStep5Desc =>
      'Отметьте узлы, где история заканчивается, как «Конечная точка».';

  @override
  String get gotItClose => 'Понял, закрываю';

  @override
  String get totalNodes => 'Всего узлов';

  @override
  String get endPoints => 'Конечные точки';

  @override
  String get noChoiceNodes => 'Нет выбора';

  @override
  String get unlinkedOptions => 'Отключено';

  @override
  String get fullyLinked => 'Полностью связан';

  @override
  String get missingLink => 'Недостающее звено';

  @override
  String get noOptions => 'Нет вариантов';

  @override
  String get endNode => 'Конечный узел';

  @override
  String get unlinked => 'Отключено';

  @override
  String get notSet => 'Не установлено';

  @override
  String nodeOptions(int count) {
    return 'Опции: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Вы уверены, что хотите удалить этот узел и связанные с ним параметры?';

  @override
  String get treeStartNode => 'Стартовый узел';

  @override
  String get treeNormalNode => 'Обычный узел';

  @override
  String get treeEndNode => 'Конечный узел';

  @override
  String get treeWarning => 'Отсутствует/ошибка';

  @override
  String routeTo(String target) {
    return 'Цель: $target';
  }

  @override
  String get nodeEditor => 'Редактор узлов';

  @override
  String get addNode => 'Добавить новый узел';

  @override
  String get editNode => 'Редактировать узел';

  @override
  String get nodeTitle => 'Название узла';

  @override
  String get nodeContent => 'Содержание истории';

  @override
  String get nodeTitleHint => 'Пример: Темный лес.';

  @override
  String get nodeContentHint =>
      'Что происходит в этой части истории? Опишите сцену...';

  @override
  String get nodeIsEnd => 'Это КОНЕЧНАЯ точка?';

  @override
  String get nodeIsEndDesc =>
      'Если выбрано, никаких вариантов не будет, и на этом история закончится.';

  @override
  String get options => 'Параметры';

  @override
  String get addOption => 'Добавить вариант';

  @override
  String get optionTextHint => 'Пример: Идите глубже в лес.';

  @override
  String get targetNodeNotSet => 'Целевой узел не установлен';

  @override
  String targetNodeSet(String target) {
    return 'Цель: $target';
  }

  @override
  String get selectTargetNode => 'Выберите целевой узел';

  @override
  String get nodeStartStart => 'Начать сначала';

  @override
  String nodeTransitions(int count) {
    return 'Шаг $count';
  }

  @override
  String get decisionRequired => 'Требуемое решение:';

  @override
  String get noOptionForReader =>
      'Никаких опций для читателя здесь не добавлено.';

  @override
  String get optionNotLinked => 'Эта опция еще не привязана ни к одному узлу!';

  @override
  String get storyEnd => 'КОНЕЦ';

  @override
  String storyEndSteps(int count) {
    return 'Вы достигли этой концовки за $count шагов!';
  }

  @override
  String get storyEndChoices => 'Ваш выбор привел вас к такому финалу.';

  @override
  String get playAgainDiff => 'Играйте снова с разными вариантами выбора';

  @override
  String get badgeInteractive => 'ИНТЕРАКТИВНЫЙ';

  @override
  String get badgeDuet => 'ДУЭТ';

  @override
  String get badgeAudioBook => 'АУДИОКНИГА';

  @override
  String get likeLoginRequired => 'Вам нужно войти, чтобы поставить лайк.';

  @override
  String get giftLoginRequired =>
      'Вам необходимо войти в систему, чтобы отправить подарок.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Монеты отправлены автору! Спасибо 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Не удалось отправить подарок: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get targetNodeNotFound => 'Целевой узел не найден.';

  @override
  String get noDataFound => 'Данные не найдены.';

  @override
  String get goBack => 'Возвращаться';

  @override
  String welcomeUser(String name) {
    return 'Добро пожаловать, $name';
  }

  @override
  String get writeJourneyReady =>
      'Что вы можете сделать сегодня на своем авторском пути?';

  @override
  String get coAuthors => 'Соавторы';

  @override
  String get addCoAuthor => 'Добавлять';

  @override
  String get noCoAuthorsYet => 'Соавторов пока нет.';

  @override
  String get searchUserHint => 'Поиск по имени пользователя...';

  @override
  String get coAuthorInviteTitle => 'Приглашение соавтора';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => 'Безымянная история';

  @override
  String get anonymousWriter => 'Писатель';

  @override
  String currentlyEditing(String name) {
    return 'Сейчас редактирует: $name';
  }

  @override
  String get unnamedCoAuthor => 'Соавтор';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Мы рекомендуем оставить как минимум 3 главы бесплатными для Codex Originals. Если читателям понравятся первые главы, они захотят купить остальную часть истории.';

  @override
  String get swipeUpForNextCody =>
      'Проведите пальцем вверх, чтобы увидеть следующий Коди';

  @override
  String get featuresSection => 'ФУНКЦИИ';

  @override
  String get codexWrapped => 'Кодекс в упаковке';

  @override
  String get codexWrappedDesc => 'Ваш ежегодный обзор чтения';

  @override
  String get readingChallenges => 'Проблемы чтения';

  @override
  String get readingChallengesDesc => 'Установите цели чтения';

  @override
  String get writingStreak => 'Написание полос';

  @override
  String get writingStreakDesc =>
      'Отслеживайте свою ежедневную привычку писать';

  @override
  String get bookClubs => 'Книжные клубы';

  @override
  String get bookClubsDesc => 'Читайте и обсуждайте вместе';

  @override
  String get writingMarathon => 'Написание марафона';

  @override
  String get writingMarathonDesc => 'Мероприятия в стиле NaNoWriMo';

  @override
  String get wrappedLoading => 'Подводим итоги года...';

  @override
  String get wrappedNoData => 'Пока недостаточно данных';

  @override
  String get wrappedNoDataDesc =>
      'Продолжайте читать и писать, чтобы разблокировать свой Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Проведите пальцем по экрану';

  @override
  String wrappedYourYear(int year) {
    return '$year Был твой год!';
  }

  @override
  String get wrappedStoriesRead => 'прочитанные истории';

  @override
  String get wrappedTopGenre => 'Лучший жанр';

  @override
  String get wrappedTopGenreDesc => 'Жанр, который украл ваше сердце';

  @override
  String get wrappedReadingTime => 'Общее время чтения';

  @override
  String get wrappedReadingTimeDesc =>
      'часы, потраченные на погружение в истории';

  @override
  String get wrappedWordsRead => 'Словесный марафон';

  @override
  String get wrappedWordsReadDesc => 'слова прочитаны';

  @override
  String get wrappedWriterSoul => 'Душа Писателя';

  @override
  String get wrappedWriterSoulDesc => 'слова написаны';

  @override
  String wrappedPercentile(int percentile) {
    return 'Вы в топе $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Среди читателей Кодекса';

  @override
  String get wrappedLongestStreak => 'Самая длинная серия';

  @override
  String get wrappedLongestStreakDesc => 'писательские дни подряд — круто!';

  @override
  String get quizTitle => 'Какой ты персонаж?';

  @override
  String get quizDesc => 'Пройдите личностный тест!';

  @override
  String get quizYouAre => 'Ты...';

  @override
  String quizShareText(String name) {
    return 'Я получил $name! Какой ты персонаж? #Кодекс';
  }

  @override
  String get quizChatBtn => 'Чат';

  @override
  String get quoteStudioTitle => 'Котировочная карта';

  @override
  String get quoteStudioShareBtn => 'Делиться';

  @override
  String get quoteCardTitle => 'Котировочная карта';

  @override
  String get quoteShare => 'Делиться';

  @override
  String get challengesTitle => 'Проблемы чтения';

  @override
  String get challengesEmpty => 'Цели пока не поставлены';

  @override
  String get challengesEmptyDesc =>
      'Установите цели по чтению, чтобы повысить свою мотивацию!';

  @override
  String get challengesAddGoal => 'Добавить цель';

  @override
  String get challengesPickGoal => 'Выберите цель';

  @override
  String get challengesSetTarget => 'Установите цель';

  @override
  String challengesGoalSet(int target) {
    return 'Установлена ​​цель: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Цель чтения';
  }

  @override
  String get challengeGenreExplorer => 'Исследователь жанров';

  @override
  String get challengeNewAuthors => 'Открытие нового автора';

  @override
  String get challengeReadingMarathon => 'Чтение марафона';

  @override
  String get challengeChapterHunter => 'Охотник за главами';

  @override
  String get streakTitle => 'Написание полос';

  @override
  String get streakDaysInRow => 'дни подряд';

  @override
  String streakLongest(int days) {
    return 'Самый длинный: $days дней';
  }

  @override
  String get streakCalendar => 'Написание календаря';

  @override
  String get streakDailyGoal => 'Ежедневная цель';

  @override
  String get streakRecordStreak => 'Рекордная серия';

  @override
  String get streakFreezing => 'Стрик замерз!';

  @override
  String get streakFreezingDesc =>
      'Ты сегодня не написал. Спасите свою серию за 10 монет!';

  @override
  String get streakRescue => 'Спасать';

  @override
  String get streakRescued => 'Стрик спасён! 🔥';

  @override
  String get streakNotEnoughCoins => 'Недостаточно монет';

  @override
  String get streakLessLabel => 'Меньше';

  @override
  String get streakMoreLabel => 'Более';

  @override
  String get streakWords => 'Слова';

  @override
  String get bookClubTitle => 'Книжные клубы';

  @override
  String get bookClubDiscover => 'Обнаружить';

  @override
  String get bookClubMine => 'Мои клубы';

  @override
  String get bookClubCreate => 'Создать клуб';

  @override
  String get bookClubJoin => 'Присоединиться';

  @override
  String get bookClubJoined => 'Вступил в клуб! 🎉';

  @override
  String get bookClubCreated => 'Клуб создан! 🎉';

  @override
  String get bookClubNoClubs => 'Клубов пока нет. Создайте первый!';

  @override
  String get bookClubNoJoined => 'Вы еще не вступили ни в один клуб';

  @override
  String get bookClubName => 'Название клуба';

  @override
  String get bookClubDescription => 'Описание';

  @override
  String get bookClubStoryId => 'Идентификатор истории (необязательно)';

  @override
  String bookClubMembers(int count) {
    return '$count участников';
  }

  @override
  String get liveReadingTitle => 'Живое чтение';

  @override
  String get liveLabel => 'ЖИТЬ';

  @override
  String get liveListeners => 'слушатели';

  @override
  String get liveYouAreReading => 'Вы читаете';

  @override
  String get liveYouAreListening => 'Прослушивание';

  @override
  String get liveReading => 'Вы читаете';

  @override
  String get liveListening => 'Прослушивание';

  @override
  String get liveWriteMsg => 'Напишите сообщение...';

  @override
  String get liveChatHint => 'Введите сообщение...';

  @override
  String get liveSessionEnded => 'Сессия завершена';

  @override
  String get betaReaderTitle => 'Выберите бета-ридеры';

  @override
  String get betaReaderInfo =>
      'Избранные читатели могут читать и комментировать главу до ее публикации. Вы можете выбрать до 5 человек.';

  @override
  String betaReaderSend(int count) {
    return 'Отправить ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Отправлено бета-ридерам $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Подписчики не найдены';

  @override
  String get betaInviteTitle => '📝 Приглашение к бета-чтению';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => 'Написание марафона';

  @override
  String get marathonStyle => 'Стиль НаНоРиМо';

  @override
  String get marathonActiveEvents => 'Активные события';

  @override
  String get marathonLeaderboard => '🏆 Таблица лидеров';

  @override
  String get marathonNoEvents => 'Сейчас нет активных событий';

  @override
  String get marathonComingSoon => 'Большой марафон стартует в ноябре!';

  @override
  String get marathonJoin => 'Присоединиться';

  @override
  String marathonTargetWords(int target) {
    return 'Цель: $target слов';
  }

  @override
  String get marathonJoined => 'Вы присоединились к марафону! ✍️';

  @override
  String get marathonWords => 'слова';

  @override
  String marathonTarget(int count) {
    return 'Цель: $count слов';
  }

  @override
  String marathonWordCount(int count) {
    return '$count слов';
  }

  @override
  String get giftChapterTitle => '🎁 Подарок серии!';

  @override
  String get giftChapterPrice => 'За 5 монет';

  @override
  String get giftSearchUser => 'Поиск пользователя...';

  @override
  String get giftSendBtn => 'Отправь 🎁';

  @override
  String get giftNotEnoughCoins => 'Недостаточно монет';

  @override
  String get giftAlreadyOwned =>
      'Этот пользователь уже является владельцем этой главы';

  @override
  String get giftNotifTitle => '🎁 Подарок главы!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => 'Аудио комментарии';

  @override
  String get audioCommentsRecord => 'Записывать';

  @override
  String get audioCommentsStop => 'Останавливаться';

  @override
  String get audioCommentsEmpty =>
      'Аудиокомментариев пока нет. Будь первым! 🎙️';

  @override
  String get audioCommentAdded => 'Добавлен аудиокомментарий!';

  @override
  String get spoilerLabel => '⚠️ Спойлер — нажмите, чтобы открыть.';

  @override
  String purchaseBuyAll(int price) {
    return 'Купить все (монеты $price)';
  }

  @override
  String get purchaseBuyAllDesc => 'Разблокировать все главы одновременно';

  @override
  String get purchaseBuyAllTitle => 'Купить все главы';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Разблокировать все главы за монеты $price? (скидка 20%!)';
  }

  @override
  String get purchaseBuyBtn => 'КУПИТЬ';

  @override
  String get purchaseSuccess => 'Все главы разблокированы! 🎉';

  @override
  String get pdfExportTitle => 'Скачать в формате PDF';

  @override
  String get pdfExportDesc => 'Читать историю офлайн';

  @override
  String get pdfGenerating => 'Создание PDF-файла...';

  @override
  String get pdfGenerateError => 'Не удалось создать PDF';

  @override
  String get voiceMappingTitle => 'Голосовое отображение';

  @override
  String get voiceMappingSave => 'Сохранять';

  @override
  String get voiceMappingInfo =>
      'Выберите другой голос для каждого персонажа. Во время чтения TTS диалоги будут читаться сопоставленным голосом.';

  @override
  String get voiceMappingSaved => 'Голосовые сопоставления сохранены! 🎙️';

  @override
  String get voiceMappingNarrator => 'Рассказчик';

  @override
  String get fanficLabel => 'Фанфики';

  @override
  String get fanficOriginalStory => 'Оригинальная история';

  @override
  String get fanficBadge => 'ФАНФИКИ';

  @override
  String get fanficCreateLabel => 'Это фанфик?';

  @override
  String get fanficSelectOriginal => 'Выберите оригинальную историю';

  @override
  String get storyViews => 'Просмотры';

  @override
  String get storyLikes => 'Нравится';

  @override
  String get storyStatus => 'Статус';

  @override
  String get storyCompleted => 'Завершенный';

  @override
  String get storyOngoing => 'Непрерывный';

  @override
  String get storyCopyright => 'Авторское право';

  @override
  String get storyAllRightsReserved => 'Все права защищены';

  @override
  String get storyTargetAudience => 'Целевая аудитория';

  @override
  String get storyGeneral => 'Общий';

  @override
  String storyChapter(int num) {
    return 'Глава $num';
  }

  @override
  String get settingsLibrary => 'Библиотека';

  @override
  String get editorPicksManagement => 'Выбор редакции';

  @override
  String get editorPicksAddList => 'Добавить список';

  @override
  String get editorPicksCreateNew => 'Создать новый';

  @override
  String get editorPicksShowOnHome => 'Показать на главной странице';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Если эта функция отключена, подборки не будут отображаться на главной странице.';

  @override
  String get editorPicksNoneYet => 'Выбора редактора пока нет';

  @override
  String get editorPicksGetStarted =>
      'Начните с «Добавить список» или «Создать новый».';

  @override
  String get editorPicksUntitled => 'Без названия';

  @override
  String get editorPicksUnknown => 'Неизвестный';

  @override
  String editorPicksStoryCount(int count) {
    return '$count историй';
  }

  @override
  String get editorPicksDeactivate => 'Деактивировать';

  @override
  String get editorPicksActivate => 'Активировать';

  @override
  String get editorPicksChangePriority => 'Изменить приоритет';

  @override
  String get editorPicksEdit => 'Редактировать';

  @override
  String get editorPicksDeleteLabel => 'Удалить';

  @override
  String get editorPicksPriorityHint => 'Приоритет (выше = сверху)';

  @override
  String get editorPicksCancel => 'ОТМЕНА';

  @override
  String get editorPicksSave => 'СОХРАНЯТЬ';

  @override
  String get editorPicksDeleteTitle => 'Удалить выбор';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '«$title» будет удален. Вы уверены?';
  }

  @override
  String get editorPicksDeleteButton => 'УДАЛИТЬ';

  @override
  String get editorPicksImportPublicLists =>
      'Импортировать общедоступные списки';

  @override
  String get editorPicksNoPublicLists =>
      'Списки общедоступного чтения не найдены';

  @override
  String get editorPicksUnnamed => 'Безымянный';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" добавлен в избранное редактора!';
  }

  @override
  String get editorPicksDefaultCurator => 'Редакторы Кодекса';

  @override
  String get editorPicksNewPickTitle => 'Новый выбор редактора';

  @override
  String get editorPicksTitleLabel => 'Заголовок';

  @override
  String get editorPicksTitleHint => 'Для дождливых дней...';

  @override
  String get editorPicksCuratorLabel => 'Имя редактора';

  @override
  String get editorPicksCoverUrlLabel => 'URL-адрес обложки (необязательно)';

  @override
  String get editorPicksTagsLabel => 'Теги (через запятую)';

  @override
  String get editorPicksTagsHint => 'романтический, приключенческий';

  @override
  String get editorPicksCreateButton => 'СОЗДАВАТЬ';

  @override
  String get editorPicksCreatedSuccess => 'Новый выбор создан!';

  @override
  String get editorPicksEditTitle => 'Изменить выбор';

  @override
  String get editorPicksCoverUrlShort => 'URL-адрес обложки';

  @override
  String get editorPicksTagsShortLabel => 'Теги (запятая)';

  @override
  String get editorPicksUpdateButton => 'ОБНОВЛЯТЬ';

  @override
  String get editorPicksSectionTitle => 'Выбор редактора';

  @override
  String get storyDnaTitle => 'ДНК вашей истории';

  @override
  String get storyDnaSubtitle => 'Ваши привычки чтения';

  @override
  String get writerStories => 'Истории';

  @override
  String get writerReads => 'Читает';

  @override
  String get writerFollowers => 'Последователи';

  @override
  String get searchInStories => 'Ищите в сторис...';

  @override
  String get collaboratorsTab => 'Соавторы';

  @override
  String get quickActions => 'Быстрые действия';

  @override
  String get previewAction => 'Предварительный просмотр';

  @override
  String get finishAction => 'Заканчивать';

  @override
  String get continueAction => 'Продолжать';

  @override
  String get mapTab => 'Карта';

  @override
  String get relationsTab => 'Отношения';

  @override
  String get detailedAnalysis => 'Детальный анализ';

  @override
  String get analyticsSubtitle =>
      'Узнайте эффективность своей истории и аудиторию.';

  @override
  String get editMetadata => 'Редактировать метаданные';

  @override
  String get markAsCompleted => 'Отметить как завершенное';

  @override
  String get markAsOngoing => 'Отметить как продолжающееся';

  @override
  String get dangerZone => 'Опасная зона';

  @override
  String get deleteStoryPermanently => 'Удалить историю навсегда';

  @override
  String get globalRanking => 'ГЛОБАЛЬНЫЙ РЕЙТИНГ';

  @override
  String get newAudioChapterTitle => 'Новая глава аудио';

  @override
  String get untitledStory => 'Без названия';

  @override
  String get anAuthor => 'Автор';

  @override
  String get tapToContinue => 'Нажмите, чтобы продолжить';

  @override
  String get deleteDraft => 'Удалить черновик';

  @override
  String get deleteDraftConfirm =>
      'Вы уверены, что хотите навсегда удалить этот черновик?';

  @override
  String get deleteAction => 'Удалить';

  @override
  String get analysisTab => 'Анализ';

  @override
  String get notEnoughChaptersForAnalysis => 'Недостаточно глав для анализа.';

  @override
  String get engagementScore => 'Оценка вовлеченности';

  @override
  String get readingConsistency => 'Последовательность чтения';

  @override
  String get chapterTransitionRate => 'Коэффициент перехода глав (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Управление подпиской';

  @override
  String get mySubscribers => 'Мои подписчики';

  @override
  String get mySubscribersDesc => 'Просмотрите своих подписчиков';

  @override
  String get appearance => 'Появление';

  @override
  String get mySubscriptionsTitle => 'Мои подписки';

  @override
  String get webVersionBeta => 'ВЕБ-ВЕРСИЯ (БЕТА)';

  @override
  String get webServer => 'Веб-сервер';

  @override
  String webServerRunning(String url) {
    return 'Бег: $url';
  }

  @override
  String get webServerDesc =>
      'Пишите свои истории из браузера на рабочем столе';

  @override
  String get addressCopied => 'Адрес скопирован в буфер обмена!';

  @override
  String get webVersionTitle => 'Веб-версия Кодекса';

  @override
  String get betaLabel => 'БЕТА';

  @override
  String get webVersionDesc =>
      'Веб-версия Кодекса в настоящее время находится в стадии бета-тестирования и находится в стадии активной разработки. Эта функция доступна исключительно авторам, использующим приложение.';

  @override
  String get whyWebVersion => 'Почему веб-версия?';

  @override
  String get webFeature1 =>
      'Пишите с комфортом на большом экране — используйте широкий экран рабочего стола и полнофункциональную клавиатуру, чтобы писать свои истории гораздо эффективнее.';

  @override
  String get webFeature2 =>
      'Мгновенная синхронизация — все, что вы пишете на своем телефоне или в Интернете, мгновенно появляется на другой платформе.';

  @override
  String get webFeature3 =>
      'Профессиональный опыт написания — поднимите свой авторский опыт на новый уровень благодаря более широкому редактору, расширенной панели инструментов и интерфейсу, адаптированному для настольных компьютеров.';

  @override
  String get connectionInfo => 'Информация о соединении';

  @override
  String get connectionDesc =>
      'Откройте указанный выше адрес в браузере вашего компьютера. Ваш телефон и компьютер должны находиться в одной сети Wi-Fi.';

  @override
  String get betaWarning =>
      'Во время бета-тестирования некоторые функции могут быть ограничены или могут возникнуть непредвиденные ошибки. Он поддерживает 13 разных языков, но переводы могут отсутствовать. Ваш отзыв очень ценен для нас.';

  @override
  String get okButton => 'ХОРОШО';

  @override
  String get themeTitle => 'Тема';

  @override
  String get themeLight => 'Свет';

  @override
  String get themeDark => 'Темный';

  @override
  String get themeSystem => 'Система';

  @override
  String get chooseTheme => 'Выбрать тему';

  @override
  String get followDeviceSetting => 'Следуйте настройкам устройства';

  @override
  String get brightTheme => 'Яркая тема';

  @override
  String get darkThemeDesc => 'Темная тема';

  @override
  String get wrappedTotalReadTime => 'Общее время чтения';

  @override
  String get wrappedReadHoursDesc => 'часы погрузились в истории';

  @override
  String get wrappedWordMarathon => 'Словесный марафон';

  @override
  String get wrappedAuthorSoul => 'Автор Душа';

  @override
  String get wrappedWordsWrittenDesc => 'слова написаны';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Топ $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Среди читателей Кодекса';

  @override
  String wrappedStreakDays(int days) {
    return '$days дней';
  }

  @override
  String get wrappedStreakDesc => 'написал последовательно — потрясающе!';

  @override
  String get wrappedKeepExploring => 'Продолжайте исследовать!';

  @override
  String get challengeYearlyBooksDesc =>
      'Сколько рассказов вы прочитаете в этом году?';

  @override
  String get challengeMonthlyGenres => 'Исследователь жанров';

  @override
  String get challengeMonthlyGenresDesc =>
      'Читайте рассказы в разных жанрах в этом месяце';

  @override
  String get challengeNewAuthorsDesc =>
      'Откройте для себя новых авторов в этом году';

  @override
  String get challengeReadingHours => 'Чтение марафона';

  @override
  String get challengeReadingHoursDesc =>
      'Сколько часов вы будете читать в этом году?';

  @override
  String get challengeChaptersRead => 'Охотник за главами';

  @override
  String get challengeChaptersReadDesc =>
      'Сколько глав вы закончите в этом году?';

  @override
  String get challengeTypeTitle1 => 'Ежегодная цель по чтению';

  @override
  String get challengeTypeTitle2 => 'Исследователь жанров';

  @override
  String get challengeTypeTitle3 => 'Открытие нового автора';

  @override
  String get challengeTypeTitle4 => 'Чтение марафона';

  @override
  String get challengeTypeTitle5 => 'Охотник за главами';

  @override
  String get challengeTypeDesc1 => 'читать истории';

  @override
  String get challengeTypeDesc2 => 'открыть для себя разные жанры';

  @override
  String get challengeTypeDesc3 => 'открыть для себя новых авторов';

  @override
  String get challengeTypeDesc4 => 'часы чтения';

  @override
  String get challengeTypeDesc5 => 'закончить главы';

  @override
  String get bookClubNotStarted => 'Еще не началось';

  @override
  String get bookClubDefaultName => 'Книжный клуб';

  @override
  String get bookClubWeek1 => 'Неделя 1';

  @override
  String get challengeDefault => 'Испытание';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Ввод...';

  @override
  String get startChatConversation =>
      'Отправьте первое сообщение, чтобы начать разговор.';

  @override
  String get chatBubblePost => 'Почта';

  @override
  String get chatBubblePostNotFound => 'Сообщение не найдено';

  @override
  String get chatBubbleAnonymous => 'Анонимный';

  @override
  String get chatBubbleStory => 'История';

  @override
  String get chatBubbleRead => 'Читать';

  @override
  String get errorLoadingContent => 'Ошибка загрузки контента.';

  @override
  String get newLikeTitle => 'Новый лайк!';

  @override
  String chapterWithNumber(int number) {
    return 'Глава $number';
  }

  @override
  String get nextChapter => 'СЛЕДУЮЩАЯ ГЛАВА';

  @override
  String get prevChapter => 'ПРЕДЫДУЩАЯ ГЛАВА';

  @override
  String get shareSelectedText => 'Поделиться выделенным текстом';

  @override
  String get selectTextFirst => 'Сначала выберите текст';

  @override
  String get shareAsDiscussionDescription =>
      'Поделиться публикацией в обсуждениях';

  @override
  String get shareStoryToFriendDescription => 'Отправить историю как сообщение';

  @override
  String get selectTextToShare => 'Выберите текст, чтобы поделиться';

  @override
  String get autoArrange => 'Автоматическое расположение';

  @override
  String get factionPowerInfluence => 'Ценности власти и влияния';

  @override
  String get factionPower => 'Власть';

  @override
  String get factionInfluence => 'Влияние';

  @override
  String get factionLeader => 'Лидер фракции';

  @override
  String get factionLeaderRole => 'Лидер';

  @override
  String get factionNoLeaderSelected => 'Лидер не выбран';

  @override
  String get factionNoLeader => 'Нет лидера';

  @override
  String get factionNoMembers => 'В этой фракции пока нет членов.';

  @override
  String factionPowerPercent(String value) {
    return 'Сила фракции: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Влияние: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Лидер: $name';
  }

  @override
  String get factionPowerLabel => 'Власть';

  @override
  String get factionInfluenceLabel => 'Влияние';

  @override
  String get timelineDateLabel => 'Дата/Время';

  @override
  String get mapLoadError => 'Не удалось загрузить карту (CORS/сеть)';

  @override
  String get mapCartographyPanel => 'КАРТОГРАФИЯ ПАНЕЛЬ';

  @override
  String get mapAllLocations => 'Все локации';

  @override
  String get mapNoLocationsFound => 'Местоположение не найдено.';

  @override
  String get mapPinLocationType => 'Тип местоположения';

  @override
  String get mapPinDefault => 'Стандартная точка';

  @override
  String get mapPinCastle => 'Замок / Крепость';

  @override
  String get mapPinCity => 'Город/Поселение';

  @override
  String get mapPinForest => 'Лес/Регион';

  @override
  String get mapPinDungeon => 'Темница/Подвал';

  @override
  String get mapPinTemple => 'Храм / Священное место';

  @override
  String get relationTreeView => 'Семейное древо';

  @override
  String get relationNetworkView => 'Сеть отношений';

  @override
  String generationLevel(int level) {
    return 'Поколение $level';
  }

  @override
  String get spouse => 'Супруг';

  @override
  String get siblings => 'Братья и сестры';

  @override
  String get descendants => 'Потомки';

  @override
  String get ancestors => 'Предки';

  @override
  String get familyTreeTab => 'Семейное древо';

  @override
  String get moreFamilyTrees => 'Более';

  @override
  String get createFamilyTree => 'Создать семейное древо';

  @override
  String get familyTreeName => 'Фамилия';

  @override
  String get familyTreeNameHint => 'например Семья Кроули';

  @override
  String get addFamilyMember => 'Добавить участника';

  @override
  String get editFamilyMember => 'Редактировать участника';

  @override
  String get memberName => 'Имя';

  @override
  String get memberNameHint => 'Введите имя человека';

  @override
  String get relatedTo => 'Связано с';

  @override
  String get relationLabelTitle => 'Отношение';

  @override
  String get relationLabelHint => 'например Сын, дочь, супруга, внук...';

  @override
  String get familyFounder => 'Основатель семьи';

  @override
  String get noFamilyTreesYet => 'Генеалогические деревья еще не созданы.';

  @override
  String get noMembersYet =>
      'В этом дереве пока нет участников.\nНачните с добавления основателя.';

  @override
  String get deleteFamilyTree => 'Удалить семейное древо';

  @override
  String get deleteMember => 'Удалить участника';

  @override
  String get familyTreeDeleteConfirm =>
      'Вы уверены, что хотите удалить это генеалогическое древо и всех его членов?';

  @override
  String get memberDeleteConfirm =>
      'Вы уверены, что хотите удалить этого участника?';

  @override
  String get familyTreeCreated => 'Генеалогическое древо создано.';

  @override
  String get selectNone => 'Нет (Корневой предок)';

  @override
  String get founderLabel => 'Основатель';

  @override
  String get swipeUpDiscover => 'Проведите пальцем вверх, чтобы узнать';

  @override
  String get postSaved => 'Пост сохранен!';

  @override
  String get postUnsaved => 'Сообщение удалено из сохраненных.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Ежедневные пролистывания влево: $count';
  }

  @override
  String get matchEveryone => 'Каждый';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'Общий вкус к художественной литературе ✍️';

  @override
  String get authorCompatibility => 'Совместимость авторов ✨';

  @override
  String get itsAMatch => 'ЭТО МАТЧ! 🎉';

  @override
  String get icebreakerPrompt =>
      'Ледокол: Спросите их:\n«Что вас больше всего вдохновляет при написании?» ✍️';

  @override
  String get addBook => 'Добавить книгу';

  @override
  String get matchProfilePreviewReason => 'Предварительный просмотр профиля ✨';

  @override
  String get profileDefaultName => 'Имя';

  @override
  String get genrePsychology => 'Психология';

  @override
  String get genrePersonalGrowth => 'Личностный рост';

  @override
  String get focusModeTitle => 'Режим Фокуса (Помодоро)';

  @override
  String get focusModeTooltip => 'Режим Фокуса (Помодоро)';

  @override
  String get focusModeDescription =>
      'Установите время чтения и сохраняйте концентрацию. Вы получите 25 XP по истечении времени!';

  @override
  String get focusModeComplete =>
      'Вы успешно завершили Режим Фокуса! Вы заработали 25 XP.';

  @override
  String get focusModeCongrats => 'Поздравляем!';

  @override
  String get focusModeClose => 'Закрыть';

  @override
  String get focusModePause => 'Пауза';

  @override
  String get focusModeResume => 'Продолжить';

  @override
  String get focusModeStop => 'Остановить';

  @override
  String get focusModeTestLabel => '10 сек (Тестовый режим)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Мин';
  }

  @override
  String get messagesTab => 'Сообщения';

  @override
  String get newDiscussion => 'НОВАЯ ОБСУЖДЕНИЕ';

  @override
  String get filters => 'ФИЛЬТРЫ';

  @override
  String get allPosts => 'Все сообщения';

  @override
  String get popularTopics => 'Популярные темы';

  @override
  String get myPosts => 'Мои сообщения';

  @override
  String get communityFeed => 'Лента сообщества';

  @override
  String get searchDiscussionsHint => 'Поиск обсуждений...';

  @override
  String get popupAnnouncements => 'Всплывающие объявления';

  @override
  String get popupAnnouncementsDesc =>
      'Управляйте всплывающими окнами объявлений, отображаемыми пользователям при запуске приложения и веб-сайта.';

  @override
  String get newPopupAnnouncement => 'Новое всплывающее объявление';

  @override
  String get editPopupAnnouncement => 'Редактировать объявление';

  @override
  String get popupTitle => 'Название объявления';

  @override
  String get popupMessage => 'Объявление сообщение';

  @override
  String get popupImageUrl => 'URL-адрес изображения баннера (необязательно)';

  @override
  String get popupButtonText => 'Текст кнопки';

  @override
  String get popupActionUrl => 'Ссылка на действие (URL – необязательно)';

  @override
  String get popupActiveDays => 'Продолжительность отображения';

  @override
  String get popupPlatform => 'Целевая платформа';

  @override
  String get popupAllPlatforms => 'Все платформы';

  @override
  String get popupOnlyMobile => 'Только мобильный';

  @override
  String get popupOnlyWeb => 'Только Интернет';

  @override
  String get popupPublishNow => 'Опубликовать сейчас';

  @override
  String get popupAutoTranslateAll => 'Перевести на все языки';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Успешно автоматически переведен на 13 языков! Проверьте вкладки для просмотра.';

  @override
  String get popupPreview => 'Предварительный просмотр';

  @override
  String get popupPreviewMode =>
      'Режим предварительного просмотра (административный тест)';

  @override
  String get popupStatistics => 'Статистика';

  @override
  String get popupViews => 'Просмотры';

  @override
  String get popupClicks => 'Клики';

  @override
  String get popupCtr => 'Рейтинг кликов (CTR)';

  @override
  String get popupRemainingDays => 'Оставшаяся продолжительность';

  @override
  String get popupUnlimited => 'Безлимитный/бессрочный';

  @override
  String get popupResetStats => 'Сбросить статистику';

  @override
  String get popupDeleteConfirm =>
      'Вы уверены, что хотите удалить это объявление?';

  @override
  String get popupResetStatsConfirm =>
      'Вы уверены, что хотите сбросить статистические счетчики?';

  @override
  String get popupNoAnnouncements =>
      'Всплывающие объявления пока не добавлены.';

  @override
  String get popupInspectNow => 'Проверить сейчас';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Чтобы подписаться на автора и получить доступ к премиум-контенту, используйте мобильное приложение Кодекса.';

  @override
  String get subscriptionRequiredNotice =>
      'Заявка на подписку не одобрена или не активна.';

  @override
  String get directMessages => 'Прямые сообщения';

  @override
  String get selectChatToStart =>
      'Выберите разговор из списка, чтобы начать общение.';

  @override
  String get searchChats => 'Поиск чатов или пользователей...';

  @override
  String get typeYourMessage => 'Введите сообщение...';

  @override
  String get onlineNow => 'Онлайн';

  @override
  String get adminPortal => 'Административный портал Кодекса';

  @override
  String get adminPortalSubtitle =>
      'Полный центр управления системой, контентом и пользователями';

  @override
  String get creativeCommons => 'Creative Commons (с указанием авторства)';

  @override
  String get hikayeyiSil => 'Удалить историю';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Он отправляет уведомления о цветах смайликов в соответствии с языком устройства пользователя.';

  @override
  String get profilBasariylaTamamlandi => 'Профиль успешно заполнен!';

  @override
  String get yetkisizErisim => '⛔ НЕСАНКЦИОНИРОВАННЫЙ ДОСТУП';

  @override
  String get yeniHikayeBaslat => 'Начать новую историю';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Большое изображение, которое появится вверху вашего профиля. Рекомендуется: 1500x500 пикселей.';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Уведомление отправлено пользователю для подсчета!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Эта история содержит контент для взрослых.';

  @override
  String get gider => 'РАСХОД';

  @override
  String get dugumKaydedildi => 'Узел сохранен.';

  @override
  String get str1Bolum => '1 серия';

  @override
  String get yeniBolumYaz => 'Написать новую главу';

  @override
  String get hikayeYayinlansinMi => 'Опубликовать историю?';

  @override
  String get kanalBulunamadi => 'Канал не найден.';

  @override
  String get str7Gun1Hafta => '7 дней (1 неделя)';

  @override
  String get hataNexterror => 'Ошибка: следующая.ошибка';

  @override
  String get paraKazanmaSatinAlma => 'Заработок денег, покупки и обязанности';

  @override
  String get istatistiklerSifirlandi => 'Статистика сброшена.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Комментариев пока нет.\\nБудьте первым, кто оставит комментарий!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Умная прокрутка без помощи рук';

  @override
  String get bolumBasligiYazin => 'Напишите название раздела...';

  @override
  String get hikayeyiSil1 => 'УДАЛИТЬ ИСТОРИЮ';

  @override
  String get bosBolumEkle => 'Добавить пустой раздел';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Вы не можете отправлять подарки в свою историю!';

  @override
  String get ortalamaOkumaSuresi => 'СРЕДНЕЕ ВРЕМЯ ЧТЕНИЯ';

  @override
  String get kapakFotografiGuncellendi => 'Обложка обновлена!';

  @override
  String get buHikayeIcinHediye =>
      'Функция отправки подарков для этой истории неактивна.';

  @override
  String get henuzTartismaBulunmuyor => 'Обсуждений пока нет.';

  @override
  String get girisYapmalisiniz => 'Вы должны войти в систему.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Волшебник приготовил ваше приключение!';

  @override
  String get magazaUrunIdSku => 'Идентификатор продукта в магазине (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ОТПРАВИТЬ УВЕДОМЛЕНИЕ ВСЕМ ПОЛЬЗОВАТЕЛЯМ';

  @override
  String get bolumleriYonet => 'Управление разделами';

  @override
  String get girisYapmanizGerekiyor => 'Вам необходимо войти в систему';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'По мере добавления узлов дорожная карта будет создаваться автоматически.';

  @override
  String get islemYapiliyor => 'Транзакция в процессе...';

  @override
  String get ulkeDagilimi => '🌍 РАСПРЕДЕЛЕНИЕ ПО СТРАНАМ';

  @override
  String get tarihformatdatedata => 'ДАТА: _formatDate(данные[';

  @override
  String get metinKopyalandi => 'Текст скопирован';

  @override
  String get secenekI1Orn => 'Вариант i + 1 (Пример: двигаться влево)';

  @override
  String get profilFotografi => 'Фото профиля';

  @override
  String get sonGuncellenen => 'Последнее обновление';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Аудиофайл успешно загружен.';

  @override
  String get buyut => 'увеличить';

  @override
  String get hikayeBasariylaSilindi => 'История успешно удалена.';

  @override
  String get henuzKullaniciDilVerisi => 'Данных о языке пользователя пока нет.';

  @override
  String get codexYoneticiKonsolu => 'Консоль администратора Кодекса';

  @override
  String get str30Gun1Ay => '30 дней (1 месяц)';

  @override
  String get sesEsleme => 'Согласование голоса';

  @override
  String get pleaseSelectAChannel => 'Пожалуйста, выберите изображение канала';

  @override
  String get coinMiktari => 'КОЛИЧЕСТВО МОНЕТЫ';

  @override
  String get siralamayiGuncelle => 'Обновить рейтинг';

  @override
  String get str2026CodexTumHaklari => '© 2026 Кодекс. Все права защищены.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Ваш голос успешно зарегистрирован! Судьба повести определяется.';

  @override
  String get gelir => 'ДОХОД';

  @override
  String get birMesajYazinGondermek =>
      'Введите сообщение... (Введите для отправки, Shift+Enter для новой строки)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Управляйте безопасностью своей учетной записи и пользовательскими настройками.';

  @override
  String get profilFotografiGuncellendi => 'Фотография профиля обновлена!';

  @override
  String get profiliGor => 'См. профиль';

  @override
  String get gelismisOzellikler => 'РАСШИРЕННЫЕ ФУНКЦИИ';

  @override
  String get sekmeBulunamadi => 'Вкладка не найдена';

  @override
  String get appleGirisHatasiE => 'Ошибка входа в Apple: e';

  @override
  String get profiliGoruntule => 'Посмотреть профиль';

  @override
  String get detayIcinTikla => 'Нажмите, чтобы узнать подробности';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Включите/выключите функции искусственного интеллекта для всех пользователей.';

  @override
  String get str1BuradanBasla => '1. НАЧНИТЕ ЗДЕСЬ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Вы уверены, что хотите выйти из своей учетной записи?';

  @override
  String get ornekAlintiEkle => '🎲 Добавить образец предложения';

  @override
  String get str3Gun => '3 дня';

  @override
  String get hikayeDallanmaHaritasi => 'Карта ветвления истории';

  @override
  String get enCokOkunan10 => 'Топ-10 самых читаемых историй';

  @override
  String get yazarVeyaKullaniciAra => 'Поиск автора или пользователя...';

  @override
  String get buyuMaceraOkulVe =>
      'Магия, приключения, школа и захватывающие вселенные';

  @override
  String get ornCodex32Buyuk => 'Пример: Большое обновление Кодекса 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Создать и смонтировать новый раздел';

  @override
  String get otomatikTaslakOlusturur => 'Автоматически создает черновики';

  @override
  String get yorumunuzuYazin => 'Напишите свой комментарий...';

  @override
  String get lutfenBirHikayeSecin => 'Пожалуйста, выберите историю.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Опубликовать как платную историю';

  @override
  String get degistir => 'Изменять';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Уведомление отправлено пользователю для подсчета на языках [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Не найдено файлов для воспроизведения';

  @override
  String get yoneticiPaneliniAc => 'Открыть панель администратора';

  @override
  String get siralama => 'Договоренность';

  @override
  String get henuzMesajinizYok => 'У вас пока нет сообщений';

  @override
  String get str10801620Onerilir => 'рекомендуется 1080×1620';

  @override
  String get okumaHizi => 'Скорость чтения';

  @override
  String get lutfenEnAzBir =>
      'Пожалуйста, заполните заголовок и текст объявления хотя бы на одном языке.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Реферальная ссылка (URL — общий для всех языков)';

  @override
  String get str14Gun2Hafta => '14 дней (2 недели)';

  @override
  String get str10Bolum => '10 серий';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Половых данных пока нет.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Правила платформы, условия использования и политика конфиденциальности.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Круглая аватарка, которая будет появляться в ваших историях и комментариях.';

  @override
  String get sehirDagilimi => '🏙️РАСПРЕДЕЛЕНИЕ ПО ГОРОДУ';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Отправляет уведомление всем пользователям.';

  @override
  String get tumHayaletVerileriSiler =>
      'Удаляет все призрачные данные и синхронизирует счетчики с реальными данными.';

  @override
  String get altin => 'Золото';

  @override
  String get enCokBegenilen => 'Больше всего понравилось';

  @override
  String get magazaUrunId => 'МАГАЗИН ИДЕНТИФИКАТОР ПРОДУКТА';

  @override
  String get enFazla2Secenek => 'Максимум 2 варианта';

  @override
  String get kisaBirAltNot => 'Вы можете добавить краткую сноску или контекст.';

  @override
  String get kapakResmiSec => 'Выберите изображение обложки';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Текст объявления, который будет показан пользователям...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Вы уверены, что хотите удалить этот раздел? Это действие невозможно отменить.';

  @override
  String get nasilYapilir => 'Как?';

  @override
  String get dileOzelBildirim => 'УВЕДОМЛЕНИЕ О ЯЗЫКЕ';

  @override
  String get fotografYuklenemediE => 'Не удалось загрузить фото: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Создан и связан новый раздел: PlaceholderTitle.';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'На канал пока не отправлено ни одного сообщения.';

  @override
  String get ozelBirArkaPlan =>
      'Загрузите собственную фоновую фотографию или настройте цветовые градиенты.';

  @override
  String get yeniDuyuru => 'НОВОЕ ОБЪЯВЛЕНИЕ';

  @override
  String get str90Gun3Ay => '90 дней (3 месяца)';

  @override
  String get duyuruSilindi => 'Объявление удалено.';

  @override
  String get hataSnapshoterror => 'Ошибка: снимок.error';

  @override
  String get yorumGonderilemedi => 'Не удалось отправить комментарий.';

  @override
  String get duyuruyuSil => 'Удалить объявление';

  @override
  String get buHikayeyeIlkYorumu =>
      'Будьте первым, кто прокомментирует эту историю!';

  @override
  String get ilkBolumuYaz => 'Напишите первую главу';

  @override
  String get gelismisDuzenleyici => 'Расширенный редактор';

  @override
  String get bildirimIcerigi => 'Содержание уведомления';

  @override
  String get bolumBasligi => 'Название раздела...';

  @override
  String get buHikayeninTelifHaklari =>
      'Авторские права на эту историю принадлежат мне.';

  @override
  String get coinMiktari1 => 'Количество монет';

  @override
  String get sesEslemeleriKaydedildi => 'Голосовые совпадения записаны!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Примечание автора/описание (по желанию)';

  @override
  String get kirpBaslangic => 'Обрезать начало';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Зарабатывайте деньги на своих произведениях, повышайте свой авторский статус и участвуйте в мероприятиях.';

  @override
  String get enCokOkunan => 'Самые читаемые';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Многоязычное всплывающее объявление успешно опубликовано!';

  @override
  String get sesliOkumaTts => 'Чтение вслух (TTS)';

  @override
  String get fiyatCurrencysym => 'ЦЕНА (валютаSym)';

  @override
  String get onizleTest => 'Предварительный просмотр (Тест)';

  @override
  String get ceviriHatasiE => 'Ошибка перевода: е';

  @override
  String get hataE => 'Ошибка: е';

  @override
  String get sesDosyasiSecilirkenHata => 'Ошибка выбора аудиофайла: e';

  @override
  String get konumAlinamadiE => 'Не удалось получить местоположение: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'При ремонте сохраняются данные последовательности.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Успешно доставлено всем пользователям.';

  @override
  String get anaSayfayaDon => 'Вернуться на главную страницу';

  @override
  String get yeniSohbetBaslat => 'Начать новый чат';

  @override
  String get satis => 'ПРОДАЖИ';

  @override
  String get vazgec => 'Отмена';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Напишите яркое предложение или цитату, которая привлечет внимание читателей.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Обновите версию, чтобы получить доступ к эксклюзивным эпизодам и многому другому без рекламы.';

  @override
  String get koleksiyonAdi => 'Название коллекции...';

  @override
  String get yeniYorum => 'Новый комментарий';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Ваша история станет видна читателям. Хотите продолжить?';

  @override
  String get kucult => 'уменьшать';

  @override
  String get sistemOnarildiResult => '✅ Система восстановлена: результат[';

  @override
  String get topluSistemMesaji => 'Массовое системное сообщение';

  @override
  String get str365Gun1Yil => '365 дней (1 год)';

  @override
  String get burasiHenuzBaglanmadi => 'Это место еще не подключено!';

  @override
  String get dileOzelTopluBildirim =>
      'Массовое уведомление для конкретного языка';

  @override
  String get mesajIcerigi => 'Содержание сообщения';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Эпизоды от мастеров озвучивания, которые вы можете послушать';

  @override
  String get ayarlarYakindaEklenecek =>
      'Настройки будут добавлены в ближайшее время';

  @override
  String get simdiYukselt => 'ОБНОВИТЬ СЕЙЧАС';

  @override
  String get yorumBegenisi => 'Комментируйте лайки';

  @override
  String get oynatmaHatasiE => 'Ошибка воспроизведения: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL-адрес изображения/баннера (необязательно – общий)';

  @override
  String get hemenBaslayalim => 'Давайте начнем прямо сейчас!';

  @override
  String get gecersizGorselUrl => '⚠️ Неверный URL-адрес изображения.';

  @override
  String get ileri => 'Вперед';

  @override
  String get gumus => 'Серебро';

  @override
  String get yazarlar => 'Авторы';

  @override
  String get siteyeDon => 'Вернуться на сайт';

  @override
  String get destekYaniti => 'Ответ поддержки';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Делитесь котировками в ленте открытий';

  @override
  String get str1HikayeBaglantisiIstege =>
      '1. Ссылка на историю (необязательно)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 серия серий Streak Day • ⭐ XP';

  @override
  String get aylikOtomatikYenilenir => 'Автоматически продлевается ежемесячно';

  @override
  String get ornIncele => 'Пример: Обзор';

  @override
  String get yetiskinIcerik18 => 'Контент для взрослых (18+)';

  @override
  String get yorumunuzGonderildi => 'Ваш комментарий отправлен!';

  @override
  String get baskaBirHikayedenIlham => 'Вдохновленный другой историей';

  @override
  String get baslikVeIcerikBos =>
      'Название и содержание не могут быть пустыми!';

  @override
  String get lutfenOnceBirDilde =>
      'Пожалуйста, сначала напишите заголовок и сообщение на одном языке, а затем выполните автоматический перевод.';

  @override
  String get herkeseGonder => 'ОТПРАВИТЬ ВСЕМ';

  @override
  String get kapakFotografi => 'Фото на обложке';

  @override
  String get cikar => 'ИНТЕРЕС';

  @override
  String get henuzYasVerisiBulunmuyor => 'Данных о возрасте пока нет.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Заголовок (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Введите цитату или текст тизера.';

  @override
  String get mesajiniz => 'Ваше сообщение...';

  @override
  String get hataOlustuE => 'Произошла ошибка: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Уведомления отправляются...';

  @override
  String get yalnizcaCodex => 'Только Кодекс';

  @override
  String get toplulugunEnCokOkudugu =>
      'Истории, которые сообщество читает и обсуждает больше всего';

  @override
  String get ortakliktanCikar => 'Выход из партнерства';

  @override
  String get bolumKaydedildi => 'Эпизод записан';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Доступ к системному администрированию, модерации, финансам и инструментам демонстрации.';

  @override
  String get alintilandi => 'Цитируется';

  @override
  String get dahaFazlaGor => 'Посмотреть больше';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Начните с Волшебника (вступление + 2 концовки)';

  @override
  String get str1Gun => '1 день';

  @override
  String get gorselGonder => 'Отправить изображение';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'НЕТ ОЖИДАЮЩИХ ЗАЯВОК НА ПОДПИСКУ.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Аудиоистории и рассказы';

  @override
  String get bolumSilindi => 'Раздел удален';

  @override
  String get ornHarikaHaber => 'Пример: Отличные новости! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Детализируйте свою историю и поделитесь ею со всем миром';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Находите, пишите и делитесь своими историями.';

  @override
  String get hikayeyiGoruntule => 'Посмотреть историю';

  @override
  String get bildirimBasligi => 'Название уведомления';

  @override
  String get ornYeniBolumYayinlandi =>
      'Пример: Вышел новый эпизод, прочтите его прямо сейчас! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Новые яркие писатели сообщества';

  @override
  String get silinecek => 'Будет удалено';

  @override
  String get buPaneleErismekIcin =>
      'Вы должны войти в систему, чтобы получить доступ к этой панели.';

  @override
  String get str2AlintiTeaserMetni => '2. Цитата и текст тизера';

  @override
  String get henuzAktifOkurVerisi => 'Данных активных читателей пока нет.';

  @override
  String get tirnakIcineAl => '❝ Заключите его в кавычки.';

  @override
  String get ornBolum4 => 'Пример: Глава 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Обновлено многоязычное объявление!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ подсчитайте, что пользователь обновил, восстановил отсутствующий профиль!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Скрытые жемчужины с высокими баллами, ожидающие своего открытия';

  @override
  String get fiyat => 'ЦЕНА (\\)';

  @override
  String get kirpBitisSil => 'Обрезать конец (Удалить)';

  @override
  String get kapsamliSistemOnarimi => 'Комплексный ремонт системы';

  @override
  String get romanVeyaOykuKurgusu => 'Создать роман или рассказ';

  @override
  String get str4GorselDegradeTasarimi => '4. Визуальный и градиентный дизайн';

  @override
  String get henuzBolumEklenmemis => 'Ни одна глава еще не добавлена.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Напишите, пожалуйста, цитату или аннотацию.';

  @override
  String get teaserPaylas => 'Поделиться тизером';

  @override
  String get monetizationAndResponsibilities =>
      'Заработок денег, покупки и обязанности';

  @override
  String get voiceMappingsSaved => 'Голосовые совпадения записаны!';

  @override
  String get storyLinkOptional => '1. Ссылка на историю (необязательно)';

  @override
  String get quoteTeaserTextTitle => '2. Цитата и текст тизера';

  @override
  String get writeCatchySentenceOrQuote =>
      'Напишите яркое предложение или цитату, которая привлечет внимание читателей.';

  @override
  String get authorNoteOptional => '3. Примечание автора/описание (по желанию)';

  @override
  String get addShortNoteOrContext =>
      'Вы можете добавить краткую сноску или контекст.';

  @override
  String get imageAndGradientDesign => '4. Визуальный и градиентный дизайн';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Загрузите собственную фоновую фотографию или настройте цветовые градиенты.';

  @override
  String get copyrightBelongsToMe =>
      'Авторские права на эту историю принадлежат мне.';

  @override
  String get matureContent18 => 'Контент для взрослых (18+)';

  @override
  String get storyContainsMatureContent =>
      'Эта история содержит контент для взрослых.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Эксклюзивная серия, которую можно прочитать только на Codex.';

  @override
  String get mostReadAndDiscussedStories =>
      'Истории, которые сообщество читает и обсуждает больше всего';

  @override
  String get top10ReadStories => 'Топ-10 самых читаемых историй';

  @override
  String get audioStoriesAndNarrations => '🎙️ Аудиоистории и рассказы';

  @override
  String get episodesNarratedByMasters =>
      'Эпизоды от мастеров озвучивания, которые вы можете послушать';

  @override
  String get magicAdventureSchoolUniverses =>
      'Магия, приключения, школа и захватывающие вселенные';

  @override
  String get newShiningAuthorsOfCommunity => 'Новые яркие писатели сообщества';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Скрытые жемчужины с высокими баллами, ожидающие своего открытия';

  @override
  String get manageAccountSecurityPreferences =>
      'Управляйте безопасностью своей учетной записи и пользовательскими настройками.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Зарабатывайте деньги на своих произведениях, повышайте свой авторский статус и участвуйте в мероприятиях.';

  @override
  String get platformRulesTermsPrivacy =>
      'Правила платформы, условия использования и политика конфиденциальности.';

  @override
  String get accessAdminToolsAndFinance =>
      'Доступ к системному администрированию, модерации, финансам и инструментам демонстрации.';

  @override
  String get startNewStory => 'Начать новую историю';

  @override
  String get createNovelOrStoryPlot => 'Создать роман или рассказ';

  @override
  String get shareQuoteInExploreFeed => 'Делитесь котировками в ленте открытий';

  @override
  String get supportReply => 'Ответ поддержки';

  @override
  String get invalidImageUrlWarning => '⚠️ Неверный URL-адрес изображения.';

  @override
  String get incomeHeader => 'ДОХОД';

  @override
  String get expenseHeader => 'ИДЕТ';

  @override
  String get salesHeader => 'ПРОДАЖА';

  @override
  String get bulkSystemMessage => 'Массовое системное сообщение';

  @override
  String get sendsNotificationToAllUsers =>
      'Отправляет уведомление всем пользователям.';

  @override
  String get languageSpecificBulkNotification =>
      'Массовое уведомление для конкретного языка';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Он отправляет уведомления о цветах смайликов в соответствии с языком устройства пользователя.';

  @override
  String get updateRankings => 'Обновить рейтинг';

  @override
  String get repairsRecordOrderData =>
      'При ремонте сохраняются данные последовательности.';

  @override
  String get comprehensiveSystemRepair => 'Комплексный ремонт системы';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Удаляет все призрачные данные и синхронизирует счетчики с реальными данными.';

  @override
  String get coverPhotoLabel => 'Фото на обложке';

  @override
  String get coverPhotoDesc =>
      'Большое изображение, которое появится вверху вашего профиля. Рекомендуется: 1500x500 пикселей.';

  @override
  String get profilePhotoLabel => 'Фото профиля';

  @override
  String get profilePhotoDesc =>
      'Круглая аватарка, которая будет появляться в ваших историях и комментариях.';

  @override
  String get silverTier => 'серебро';

  @override
  String get goldTier => 'золото';

  @override
  String get payAction => 'ПЛАТИТЬ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Это действие невозможно отменить. Ваша история, ее главы и персонажи полностью удалены.';

  @override
  String get sendAction => 'ОТПРАВИТЬ';

  @override
  String get quotedLabel => 'Цитируется';

  @override
  String get likesLabel => 'нравится';

  @override
  String get commentLikesLabel => 'Комментируйте лайки';

  @override
  String get newReplyLabel => 'Новый ответ';

  @override
  String get chaptersHeader => 'РАЗДЕЛЫ';

  @override
  String get appearanceHeader => 'ПОСМОТРЕТЬ';

  @override
  String get libraryNav => 'библиотека';

  @override
  String get evetOkumaEkraninda => 'Да! На экране чтения';

  @override
  String get epikDunyalar => 'Эпические миры';

  @override
  String get kaldiginYerdenDevamEt =>
      'Продолжить с того места, где вы остановились';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Время было иллюзией; Мы были двумя душами, затерянными в этой иллюзии.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Чтобы изменить настройки цен, вы должны сначала опубликовать платную оригинальную работу на авторском портале.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Возможно, вам придется получить его из MainScreen или просто из него.';

  @override
  String get sifremiUnuttum => 'Забыли мой пароль?';

  @override
  String get kalbimeDanisirim => 'Я советуюсь со своим сердцем';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World — это специальный раздел, который позволяет подробно описать вселенную истории. Он имеет три вкладки:\\n\\n• Персонажи: профили, характеристики и взаимоотношения персонажей истории.\\n• Мир и словарь: термины, места и понятия, характерные для истории.\\n• Временная шкала: хронологический порядок событий в истории.\\n\\nНа странице сведений об истории.';

  @override
  String get tartismaCodex => 'Обсуждение – Кодекс';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Глава';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Ошибка значка авторства: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'ПОКАЗАТЕЛИ ЭФФЕКТИВНОСТИ';

  @override
  String get hikayeDiliniSecin => 'Выберите язык истории';

  @override
  String get maceraVeKesif => 'Приключения и исследования';

  @override
  String get baglanmadi => 'Не подключен!';

  @override
  String get islemIptalEdildi => 'Транзакция отменена.';

  @override
  String get googlePlayStoreGuvenli =>
      'Безопасный платеж в магазине Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return 'Зарегистрированный пользователь $totalLangs';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Конец времени должен опережать начало!';

  @override
  String get kuslar => 'птицы';

  @override
  String get ispanya => 'Испания';

  @override
  String get ctrOrani => 'Рейтинг CTR';

  @override
  String get premium => 'Премиум\\';

  @override
  String get hizliGecildi => 'ЭТО БЫЛО БЫСТРО';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Разблокировка с помощью $coinCost Coins';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Добавлено: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Ошибка обработчика фонового сообщения: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Скидка на оптовую покупку (вся книга)';

  @override
  String get aytugCan => 'Айтуг Джан';

  @override
  String get empatiVeSefkat => 'Сочувствие и сострадание';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Недостаточно средств или произошла ошибка.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Сделайте этот раздел только для своих подписчиков.';

  @override
  String get codexCoinPackage => 'Пакет монет Кодекса';

  @override
  String get muzikZatenCaliyor => 'Музыка уже играет.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Отладка ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Отчеты о продажах';

  @override
  String get subscriptionpricecoins => 'подпискаЦенаМонеты';

  @override
  String get goToProfileSettings =>
      'Откройте «Профиль» > «Настройки» > «Язык», чтобы переключиться между турецким, английским и другими поддерживаемыми языками.';

  @override
  String get hakkimizda => 'О нас';

  @override
  String get kategori => 'Категория';

  @override
  String get guvendigimInsanlaraSorarim => 'Я спрашиваю людей, которым доверяю';

  @override
  String get kalpCarpintisi => 'Сердцебиение';

  @override
  String get sistemTemaAyarlari => 'Настройки системы и темы';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Скорость';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-\$платформенные монеты';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Вы можете получить к нему доступ с помощью кнопки.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Если вы не видите письмо во входящих, проверьте папку **Спам**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDays г назад';
  }

  @override
  String get savastaHangiSilahiSecersin => 'Какое оружие вы бы выбрали в бою?';

  @override
  String get insanSesiniOnPlana =>
      'Выводит человеческий голос на передний план';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Чтобы создать свою первую историю';

  @override
  String get aylikAbonelik => 'ежемесячная подписка';

  @override
  String get gonderiniYenidenPaylasti => '] поделился вашей публикацией.';

  @override
  String get elaraYilmaz => 'Элара Йылмаз';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Ошибка популярного потока: $e';
  }

  @override
  String get istatistiklerPerformans => 'Статистика и производительность';

  @override
  String get butonunuKullanin => 'Используйте кнопку.';

  @override
  String get morRuya => 'Пурпурная мечта';

  @override
  String get ruyalarindaNeGorursun => 'Что вы видите во сне?';

  @override
  String get liderBenYonetirim => 'Лидер — я веду';

  @override
  String get studyoYankisi => 'Студия Эхо';

  @override
  String get yazarinMelekYatirimcisiOl => 'Станьте ангелом-инвестором автора';

  @override
  String get str45CodexCoinsCredited =>
      '45 монет Кодекса автоматически зачисляются на ваш счет каждый месяц.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Вы можете получить доступ к своим уведомлениям, нажав на значок колокольчика в верхней панели. Вы будете получать уведомления о таких событиях, как новые подписчики, лайки эпизодов, комментарии и совпадения.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Начните писать главы, выбрав один из форматов. Вы можете форматировать текст с помощью расширенного редактора форматированного текста.';

  @override
  String get baskalariniKorumayaCalisirim => 'Я стараюсь защитить других';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Эту часть истории вы еще не написали...';

  @override
  String get digerBelirtilmemis => 'Другое / Не указано';

  @override
  String get hikayeTamamlandiMi => 'История завершена?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Ошибка при получении профиля: $e.';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Вы можете навсегда удалить свою учетную запись в разделе «Профиль» > «Настройки» > «Управление учетной записью». Для удаления требуется проверка пароля. Это действие является необратимым, и все ваши истории, комментарии и данные будут безвозвратно удалены.';

  @override
  String get abonelikBasarili => 'Подписка прошла успешно!';

  @override
  String get esi => 'жена';

  @override
  String get sirlar => 'секреты';

  @override
  String get enKaliteliGorunumIcin =>
      'Для просмотра в наилучшем качестве мы рекомендуем выбирать изображение с соотношением сторон 1:1 (квадратное) и размером не менее 1080x1080 пикселей.';

  @override
  String get rusca => '🇷🇺 Русский (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Краткое описание (краткое описание/аннотация)';

  @override
  String get kalkisaSonOnSaniye =>
      'Десять секунд до взлета. Я не оглядывался назад, пока мир не превратился в маленькую синюю точку внизу. Мы были последними живыми людьми.';

  @override
  String get ogle => 'полдень';

  @override
  String get eserUcretlendirmesi => 'Цены на работу';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays дней';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'НЕ ПОДКЛЮЧЕН НИ К КУДА (Нажмите, чтобы выбрать)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Ангелы-инвесторы истории (Стена босса)';

  @override
  String get yonetimPaneli => 'Панель администрирования';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Письмо с подтверждением было отправлено повторно. Пожалуйста, проверьте свой почтовый ящик.';

  @override
  String get yeniProfilCercevenAktif => 'Ваш новый фрейм профиля активен!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Пусть он побежит в сторону темного леса';

  @override
  String get yasSiniri => 'Возрастное ограничение';

  @override
  String get kategori1 => 'КАТЕГОРИЯ *';

  @override
  String get seftali => '🍑 Персик';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$монеты';
  }

  @override
  String get basarili => 'успешный';

  @override
  String get ispanyolcaEs => 'Испанский (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Вся реклама удалена, непрерывный опыт чтения.';

  @override
  String get ortalamaOkunmaHikaye => 'СРЕДНИЙ ПРОЧТЕНИЙ/ИСТОРИЙ';

  @override
  String get derinSulardaGecenBir => 'Борьба за выживание в глубоких водах.';

  @override
  String get cevrimici => ') • Онлайн';

  @override
  String get gecmistenSil => 'Удалить из истории';

  @override
  String get sosyalMedyaBaglantilar => 'Социальные сети и ссылки';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle уже доступен! Начните читать прямо сейчас.';
  }

  @override
  String get userProfileSynced => '👤 Профиль пользователя синхронизирован';

  @override
  String get kapakResmi => 'ИЗОБРАЖЕНИЕ НА ОБЛОЖКЕ';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Профиль - Кодекс';
  }

  @override
  String get yazili => 'написано';

  @override
  String get tartismaKonusu => 'Тема обсуждения';

  @override
  String get googlePlayUzerinden => 'через Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Слушайте из $widget.storyTitle – $widget.chapterTitle\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Массовая скидка';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'абзацы.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Название истории';

  @override
  String get hizSpeed => 'Скорость';

  @override
  String get yeniMesajYaz => 'Написать новое сообщение';

  @override
  String get yildizTozuGunlukleri => 'Хроники звездной пыли';

  @override
  String get affederimHerkesHataYapar => 'извини, все совершают ошибки';

  @override
  String get topluBildirimGonder => 'ОТПРАВИТЬ МАССОВОЕ УВЕДОМЛЕНИЕ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'Profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Таинственный остров: первый шаг';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Разрешение на уведомление предоставлено!';

  @override
  String get magarayaSaklan => 'спрятаться в пещере';

  @override
  String get arabic1 => 'арабский';

  @override
  String get kitapOkurArastirmaYaparim =>
      'Я читаю книги и занимаюсь исследованиями.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монеты / Глава';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) Просмотров';
  }

  @override
  String get earnedcoins => 'заработанные монеты';

  @override
  String get birHikayeninDetaySayfasinda => 'На странице сведений о истории';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Я провожу время с друзьями';

  @override
  String get geriBildirimlerIletisim => 'Обратная связь и контакты';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Ежемесячная плата за подписку (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Ошибка массового удаления уведомлений (некоторые из них могли быть уже удалены): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Вы можете создать новую историю, нажав кнопку. Добавьте в свою историю заголовок, изображение обложки, категорию, теги и информацию о персонаже. Тогда';

  @override
  String get satinAlmalarGeriYukleniyor => 'Восстановление покупок...';

  @override
  String get bolumlerHalinde => 'в разделах';

  @override
  String get okumaEkranininAltKismindaki =>
      'Вы можете прокомментировать выпуск, нажав на значок комментария в нижней части экрана чтения. Вы также можете выделить абзац в тексте и оставить встроенный комментарий непосредственно к этому разделу.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Ошибка синхронизации профиля пользователя: $e.';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Ошибка автоматической синхронизации статистики: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Еженедельная таблица лидеров';

  @override
  String get toplamBegeni => 'Всего лайков';

  @override
  String get okuyucuSeviyeGruplariRpg => 'ГРУППЫ УРОВНЯ ЧИТАТЕЛЯ (RPG)';

  @override
  String get ingilizceEn => 'английский (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'С изобретением, которое изменило мир';

  @override
  String get mutluDonus => 'Счастливого возвращения';

  @override
  String get terkSayisi => 'Количество выбывших';

  @override
  String get karanlikSular => 'Темные воды';

  @override
  String get studyoMikseri => 'Студийный микшер';

  @override
  String get golgeSehir => 'Город теней';

  @override
  String get hikayeBasariylaYayinlandi => 'История успешно опубликована!';

  @override
  String get zirveOdakClimax => 'САММИТ-ФОКУС (Кульминация)';

  @override
  String get okumayaHazirMisin => 'Вы готовы читать?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Добавьте соавторов, вместе с которыми вы сможете написать или отредактировать свою историю.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Изменение имени пользователя ограничено. Через $days вы сможете выбрать новое имя.';
  }

  @override
  String get oldumSenHangiKaraktersin => 'Я стал ]! Какой ты персонаж? #Кодекс';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Когда я стоял на последнем краю вселенной, мне не на что было оглядываться.';

  @override
  String get kitaplar => 'КНИГИ';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Профиль пользователя в кэше: $cachedUser.username.';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin — это виртуальная валюта внутри приложения. Вы можете зарабатывать следующими способами:\\n\\n• Ежедневный вход в систему\\n• Чтение историй\\n• Комментирование\\n• Заработок значков достижений\\n• Высокое место в таблице лидеров\\n\\nТакже магазин монет\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Вы можете отправить совет по монете автору, нажав на значок. Это отличный способ поддержать автора.';

  @override
  String get tumVerileriToplarim => 'Я собираю все данные';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match — это социальная функция, которая позволяет вам находить других читателей с похожими вкусами чтения. Вы можете лайкать или передавать другим пользователям с помощью интерфейса смахивания, похожего на Tinder. Если есть взаимный лайк, вас подберут, и вы сможете напрямую начать чат. Вы можете указать предпочитаемый жанр и языковые критерии с помощью настроек фильтра.';

  @override
  String get populer => 'ПОПУЛЯРНЫЕ';

  @override
  String get dunya => 'мир';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Вы еще не добавили решение читателя.\\nВы можете добавить максимум 2 разных способа.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Не удалось создать AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Подписка управляется через Google Play. Он будет автоматически продлен, если он не будет отменен по крайней мере за 24 часа до истечения срока действия.';

  @override
  String get buyu => 'магия';

  @override
  String get yuksekOnemliBildirimler => 'Высокие важные уведомления';

  @override
  String get isimsiz => 'Без названия';

  @override
  String get belcika => 'Бельгия';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'Цены успешно обновлены! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink и письмо на email. Отправьте сообщение по электронной почте (и рассылку спама) и щелкните по ссылке.';

  @override
  String get degradeRengiSecin => 'Выберите цвет градиента';

  @override
  String get yazardanOzel => '📖Специальное предложение от автора';

  @override
  String get ozelLinkUrlHttps =>
      'URL-адрес пользовательской ссылки (https://...)';

  @override
  String get etiketler => 'ТЕГИ';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Система восстановлена: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Я немедленно приму меры';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Ошибка поиска истории: $e';
  }

  @override
  String get bildirim => 'уведомление';

  @override
  String get hayattaEnOnemliDegerin =>
      'Какая для вас самая главная ценность в жизни?';

  @override
  String get buBolumSadeceYazarin =>
      'Этот раздел предназначен только для подписчиков автора. Чтобы прочитать, необходимо подписаться на автора.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] ответил на комментарий: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'значок на экране чтения, чтобы отправить автору подсказку о монете. Это\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Электронная почта еще не подтверждена. Пожалуйста, нажмите на ссылку в вашем почтовом ящике.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Составляйте список и управляйте пользователями, которых вы заблокировали.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Я не мог оторвать от него глаз. Мы были только вдвоем под дождем, и время словно остановилось.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio — это профессиональный инструмент, который позволяет вам записывать свою историю со звуком. Вы можете записывать звук, приостанавливать его, добавлять маркеры, регулировать скорость и редактировать запись. Записанные звуки можно добавлять к частям вашей истории в виде голосового повествования.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Не удалось отправить электронное письмо для сброса:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Ошибка: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'Готово!';

  @override
  String get instagramKullaniciAdi => 'Имя пользователя Instagram';

  @override
  String get reenviarEmailDeVerificaco =>
      'Повторная электронная почта также проверена';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Сообщение, полученное в фоновом режиме: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Ошибка создания чата: данные пользователя не найдены';

  @override
  String birthdateprofiledata(Object profileData) {
    return '-birthDate=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Плагин Just Audio не найден: $e';
  }

  @override
  String get profildekiKanalAdi => 'Название канала в профиле';

  @override
  String get yonet => 'Управление';

  @override
  String get yazarAdiVeyaKullanici => 'Введите имя автора или имя пользователя';

  @override
  String get hikayeAyarlariMetaVerileri => 'Настройки истории и метаданные';

  @override
  String get toplulukGundemi => 'Повестка дня сообщества';

  @override
  String get userProfileSynced1 => '✅ Профиль пользователя синхронизирован';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Ошибка поиска аргумента: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Если ваша история завершена, включите эту опцию.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'новичок';

  @override
  String get baslangicSecildiIlerletip => 'Начало выбрано. заранее';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'После подтверждения указанная сумма будет списана с вашего кошелька. Ваша поддержка достигает непосредственно автора!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Музыкальный сервис недоступен – пропущен.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Входной файл не найден: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'У вас уже есть канал. Вы можете создать только один канал.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ САМЫЕ АКТИВНЫЕ ПОЛЬЗОВАТЕЛИ И ВРЕМЯ ЧТЕНИЯ';

  @override
  String get toplamBolum => 'ОБЩИЙ РАЗДЕЛ';

  @override
  String get emailAdresineBirDogrulama =>
      'Мы отправили ссылку для подтверждения на адрес email. Пожалуйста, проверьте свой почтовый ящик (и спам) и нажмите на ссылку.';

  @override
  String get isiHaritasi => 'Тепловая карта';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'В интерактивных историях читатели определяют ход истории своим выбором.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Авторы могут конвертировать часть доходов от монет из своих заблокированных разделов в реальные деньги. Вы можете видеть свой валовой доход, налоговые вычеты и чистый доход на экране своего кошелька. Вы можете создать заявку на вывод средств, когда достигнете минимальной суммы.';

  @override
  String get favoriRepligimOldu => 'Это стало моей любимой строкой';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Текст объявления ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return 'Монеты $localPrice';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Читайте тысячи оригинальных историй, создайте свой собственный мир и общайтесь с большим сообществом читателей.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesмин назад';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Ошибка профиля пользователя: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Какова ваша первая реакция, когда вы столкнулись с опасностью?';

  @override
  String get maincharacters => 'ГлавнаяПерсонажи';

  @override
  String get sehirVeUlkeDagilimi => '🏙️РАСПРЕДЕЛЕНИЕ ПО ГОРОДУ И СТРАНЕ';

  @override
  String get deniseFrancais => 'Дениз (Франция)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Доступ ко всем инструментам администрирования, включая статистику, продажи, запросы на снятие средств, подтверждения авторов, настройки витрины и системы.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Слова: дипломатия – лучшее оружие';

  @override
  String get barisGetirenBirLider => 'Как лидер, несущий мир';

  @override
  String get abonelikBasvurulari => 'Приложения по подписке';

  @override
  String get icerikBos => 'Содержимое пусто...';

  @override
  String get silver => 'СЕРЕБРО';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'ТРУБКА ФИНАНСОВОГО ДОХОДА';

  @override
  String get emojiEkleHizliDokun => 'Добавить эмодзи (быстрое нажатие):';

  @override
  String get ortalamaBegeniHikaye => 'СРЕДНЕЕ ЛАЙКОВ / ИСТОРИЙ';

  @override
  String get murdum => '🌙 Слива';

  @override
  String get epostamiDogruladim => 'Я подтвердил свой адрес электронной почты';

  @override
  String get buEserUcretsizdirGelir =>
      'Эта работа бесплатна. Для того, чтобы увидеть статистику доходов, необходимо сделать продукт премиум/платным из панели настроек.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Разблокировать все главы за $price монеты? (скидка 20%!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Не удалось получить счетчик пользователей в CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'НА РАССМОТРЕНИИ';

  @override
  String get premiumUyeliginizAktif => 'Ваше премиум-членство активно!';

  @override
  String get enPopuler => 'Самый популярный';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Свяжитесь с нами';

  @override
  String get sesiTakipEt => 'следовать за голосом';

  @override
  String get startingCharacterSession => '🤖 Начинаем сеанс персонажа...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Ошибка загрузки профиля: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Вы можете общаться один на один с другими пользователями через обмен сообщениями в приложении. Вы также можете участвовать в групповых чатах, присоединившись к каналам сообщества. Каналы организованы по конкретным темам.';

  @override
  String get yeniKesifler => '✨ Новые открытия';

  @override
  String get okumaAlaniGenisligi => 'Ширина области чтения';

  @override
  String kesfetHatasiE(Object e) {
    return 'Ошибка обнаружения: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Таблица лидеров ранжирует авторов по различным показателям:\\n\\n• Количество слов\\n• Количество работ\\n• Количество прочтений\\n• Количество глав\\n• Оценка отзывов\\n• Количество комментариев\\n• Количество подписчиков\\n\\nВы можете фильтровать, выбирая разные показатели. Трое лучших пользователей специально представлены на подиуме.';

  @override
  String get bolumBasinaUcret => 'Цена за серию';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays дней назад';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Станьте сторонником Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Комментарии к стилю Кодекса';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Предупреждение: написание разветвляющихся историй требует серьезного внимания и планирования. Это очень трудный сорт. Рекомендуется только опытным писателям.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Вы можете включить режим чтения вслух, щелкнув значок динамика на панели инструментов экрана чтения. Приложение зачитает вам этот раздел вслух. Вы можете регулировать скорость и громкость чтения. Ваш прогресс автоматически сохраняется.';

  @override
  String get kategoriOlustur => 'Создать категорию';

  @override
  String get premiumexpirydate => 'ПремиумИстечениеДата';

  @override
  String get premiumSubscriptionProductNot =>
      'Продукт с премиум-подпиской не найден';

  @override
  String get buOzellikSuAn =>
      'Эта функция в настоящее время отключена администратором.';

  @override
  String get premiumBenefits => 'Премиальные преимущества';

  @override
  String get katiliSimdiAnladim => 'Теперь я понимаю убийцу';

  @override
  String get gemiSeniFarkEtti =>
      'Корабль заметил вас! Вы благополучно воссоединились со своей семьей и домом.';

  @override
  String get onceki => 'Предыдущий';

  @override
  String get satirAraligi => 'Межстрочный интервал';

  @override
  String get str0Bolum => '] ?? 0 Раздел';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Вы можете обновить свое имя пользователя, биографию, профиль и обложку, нажав кнопку.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Ошибка инициализации: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Покупки не удалось восстановить: $e';
  }

  @override
  String get guncellendi => 'Обновлено';

  @override
  String get ozetBlurb => 'ОПИСАНИЕ / СИНОПСИС';

  @override
  String get henuzAktifVeyaKayitli =>
      'Активных и зарегистрированных объявлений пока нет.';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI позволяет вам общаться в чате с помощью искусственного интеллекта с сюжетными персонажами. Модель AI работает непосредственно на вашем устройстве (Codex AI 2B), не требует Интернета и ваши данные не покидают ваше устройство. Вы можете получить доступ к чату персонажа со страницы подробностей истории.';

  @override
  String get gencKizEdebiyati => 'Литература для молодых девушек';

  @override
  String get coinbalance => 'монетаБаланс';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Аудио-раздел: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'Посмотреть все >';

  @override
  String get bilgiler => 'ИНФОРМАЦИЯ';

  @override
  String get aksam => 'вечер';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Введите свой адрес электронной почты, чтобы получить ссылку для сброса пароля.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Главы ($count.length)';
  }

  @override
  String get bilinmiyor => 'НЕИЗВЕСТНО';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Изучите свою читательскую аудиторию, взаимодействие и диаграмму роста вашей истории.';

  @override
  String get kaydirarakHikayeKesfet =>
      'Откройте для себя истории, проведя пальцем по экрану';

  @override
  String get dil => 'ЯЗЫК *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Ошибка настройки звука: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Эстетические темы для чтения';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] прокомментировал свое сообщение: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Цифровой мир литературы и воображения';

  @override
  String get vitrinIcerik => 'ВИТРИНА И СОДЕРЖИМОЕ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Аудиоэпизод: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'МЕНЮ УПРАВЛЕНИЯ';

  @override
  String get ozelKoleksiyonlar => 'Специальные коллекции';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Введите тег и нажмите Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Ошибка сброса значка: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle — Новая глава!';
  }

  @override
  String get characterThoughts => 'МЫСЛИ ПЕРСОНАЖА';

  @override
  String get userprofilepic => 'ПользовательПрофилеПик';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. ГЛАВА';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return 'Обсуждение $authorName - Кодекс';
  }

  @override
  String get fiyatUsd => 'Цена (\$ USD)';

  @override
  String get gunBatimi => 'закат';

  @override
  String get netKazanc => 'Чистая прибыль';

  @override
  String get onceAnalizEderim => 'я сначала анализирую';

  @override
  String get kapiCalma => 'Стук в дверь';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Когда все двери закрылись, в окнах засияли звезды.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail всегда будет отправлен. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Возраст 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Отслеживайте свой баланс и управляйте запросами на оплату.';

  @override
  String get kapagiDegistir => 'Заменить крышку';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Ошибка входа в Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Ошибка при сохранении полного профиля: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Возврат AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Особые преимущества для подписчиков:';

  @override
  String get cinsiyetDagilimi => 'ГЕНДЕРНОЕ РАСПРЕДЕЛЕНИЕ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Специальный значок босса, который светится в комментариях и профиле.';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Ошибка удаления игрока: $e';
  }

  @override
  String get youCanCreateReading =>
      'Вы можете создавать списки для чтения в своем профиле или в разделе «Обзор». Создавайте тематические коллекции, которыми можно поделиться с другими пользователями (например,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Ошибка загрузки редактора: $e';
  }

  @override
  String get yazarStudyosu => 'Писательская студия';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Узнайте, как обрабатываются ваши данные.';

  @override
  String get yoneticiPaneliCodex => 'Панель администратора - Кодекс';

  @override
  String get aliciBulunamadi => 'Покупатель не найден';

  @override
  String get buHikayeyiVeDiger =>
      'Чтобы прочитать эту историю и другие главы, войдите в свою учетную запись Кодекса.';

  @override
  String get hikayeSayfasindaki => '👑 На странице истории';

  @override
  String get epostaniziDogrulayin => 'Подтвердите свой адрес электронной почты';

  @override
  String get yanitAlinamadi => 'Ответа не получено.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Ошибка совместного доступа: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Управление настройками подписки';

  @override
  String bolumI1(Object i) {
    return 'Раздел $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Механизм чата не удалось запустить. Пожалуйста, попробуйте еще раз, закрыв и открыв приложение.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Отладка ProfileCheckWrapper: поставщикData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium предоставляет следующие преимущества при ежемесячной подписке:\\n\\n• Без рекламы.\\n• 45 монет Codex каждый месяц.\\n• Специальный значок премиум-класса в вашем профиле и комментариях.\\n\\nУправление подпиской осуществляется через Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Подтвердите повторную отправку электронной почты. Verifique sua caixa de entrada.';

  @override
  String get francais => 'французский';

  @override
  String get yetersizCodexCoinBakiyesi => 'Недостаточный баланс монет Кодекса.';

  @override
  String get bolumdekiDigerOkurlar => 'Другие читатели раздела';

  @override
  String get kategorisiz => 'Без категории';

  @override
  String get yasGruplari => 'ВОЗРАСТНЫЕ ГРУППЫ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Ежемесячная плата за подписку (Codex Coin):';

  @override
  String get isaret => 'знак';

  @override
  String get parazitFiltresi => 'Шумовой фильтр';

  @override
  String paragrafIndex1(int index) {
    return 'Абзац #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Если электронная почта не будет отправлена в ваш почтовый ящик, вы можете отменить ее **Спам/Нежелательная почта**.';

  @override
  String get dengeliAkis => '🟢 Сбалансированный поток';

  @override
  String get okumaEkranindaBirMetin =>
      'На экране чтения выделите фрагмент текста, нажав и удерживая его, затем';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Вы можете сохранить историю на свое устройство, нажав кнопку загрузки на странице сведений об истории. Загруженные истории можно читать без подключения к Интернету. Вы можете получить доступ ко всем загруженным вами историям на вкладке «Библиотека» > «Загрузки».';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Ошибка следования за потоком: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Я анализирую ситуацию и пытаюсь понять, почему';

  @override
  String get ilkYorumuSenYaz => 'Будьте первым, кто оставит комментарий! ✨';

  @override
  String get erisimi => 'доступ';

  @override
  String get codexcoins => 'кодексМонеты';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Ошибка проверки статуса аутентификации: $e';
  }

  @override
  String get eBasin => 'Нажмите .';

  @override
  String get kaydetVeUygula => 'СОХРАНИТЕ И ПРИМЕНИТЕ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Комментарий';
  }

  @override
  String get biyografiHakkimda => 'Биография / Обо мне';

  @override
  String get kararlilikVeGuc => 'Решительность и сила';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Поддержите историю на раннем этапе и получите особые привилегии!';

  @override
  String get characteranalysis => 'Анализ характера';

  @override
  String get edebiEstetikYaziTipleri => 'Литературные и эстетические шрифты';

  @override
  String paragraphsidxviews(Object idx) {
    return 'абзацы.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Минуты/Пользователь';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Испанский (Español)';

  @override
  String get pasif => 'ПАССИВНЫЙ';

  @override
  String get studyodanCik => 'Покинуть студию?';

  @override
  String get hedefKitleyiSecin => 'Выберите целевую аудиторию';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Я противостою, я говорю прямо';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory (результат $stories.length)';
  }

  @override
  String get takipEdiliyor => 'СЛЕДУЮЩИЕ';

  @override
  String get premiumAvantajlari => 'Премиальные преимущества';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Вы можете сразу начать писать, коснувшись отмеченных нами мест!';

  @override
  String get isminiSuAnGeri => 'Вы можете вернуть свое имя прямо сейчас.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) Нравится';
  }

  @override
  String get henuzYeniBirAktivite => 'Новых мероприятий пока нет.';

  @override
  String get str3544Yas => '35–44 года';

  @override
  String get francais1 => '🇫🇷Француз';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Регулярная публикация глав и ответы на комментарии читателей повышают уровень открытия вашей истории на 60%.';

  @override
  String get gecersizDugum => 'Неверный узел!';

  @override
  String get okuyucuSayfasi => 'Страница читателя';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Ошибка очистки кэша: $e';
  }

  @override
  String get isprofilesetupdone => 'испрофилесетупдоне';

  @override
  String get kategoriyiYenidenAdlandir => 'Переименовать категорию';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Повторно отправить письмо с подтверждением';

  @override
  String get authorispremium => 'авторIsPremium';

  @override
  String get llBeDirectedTo => 'Меня направят в магазин монет.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Админ-панель доступна только системным администраторам. У вас нет разрешения на доступ к этой странице.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Ошибка при получении сообщений пользователя: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 лет назад';
  }

  @override
  String get paragraphindex => 'индекс абзаца';

  @override
  String get yeniPaketEkle => 'Добавить новый пакет';

  @override
  String get coin => 'Монета';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Смотрите и слушайте самые яркие цитаты и аудиотрейлеры историй в формате роликов.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName опубликовал новую историю: $storyTitle';
  }

  @override
  String get buycoins => 'купитьМонеты';

  @override
  String get henriFrancais => 'Анри (Франция)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Станция управления и контроля системы';

  @override
  String get hikayeBulunamadi => 'История не найдена.';

  @override
  String get italyancaIt => 'Итальянский (ИТ)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Совет по доходам: ваш коэффициент конверсии составляет $conversionRate.toStringAsFixed(1)%! Рассмотрите возможность изменения цены главы с 5 до 8 монет, чтобы увеличить чистый доход почти на 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Введите имя персонажа и нажмите Enter.';

  @override
  String get arapca => '🇸🇦 Арабский (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Хотите разблокировать все главы с помощью монет $price? (скидка 20%!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Писательская студия - Кодекс';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Не удалось создать пароль: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монета/глава';
  }

  @override
  String get bildirimlerCodex => 'Уведомления - Кодекс';

  @override
  String get okumaModuTercihi => 'ПРЕДПОЧТЕНИЯ РЕЖИМА ЧТЕНИЯ';

  @override
  String get ilkBolumeTiklaVe =>
      'Нажмите на первую главу и начните рассказывать свою историю.';

  @override
  String get istatistik => 'СТАТИСТИКА';

  @override
  String get suresiDoldu => 'Срок действия истек';

  @override
  String get epostaGonder => 'Отправить электронное письмо';

  @override
  String get newProfileFrameUnlocked => 'Новая рамка профиля разблокирована!';

  @override
  String get coinMagazasiCodex => 'Магазин монет - Кодекс';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length добавлен в коллекцию';
  }

  @override
  String get sistemDuyurusu => 'Системное объявление';

  @override
  String get hikayeOzeti => 'РЕЗЮМЕ ИСТОРИИ';

  @override
  String get spirituel => 'духовный';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 монет Кодекса автоматически добавляются в ваш аккаунт каждый месяц.';

  @override
  String get henuzCody => 'Коди еще';

  @override
  String get sagUstMenudekiCekmece => 'Из меню ящика в верхнем правом меню.';

  @override
  String get oGeceSokakLambalari =>
      'В ту ночь уличные фонари так и не погасли. Но тьма была острее, чем когда-либо. Я не знала, что меня ждет...';

  @override
  String get ingilizceEnglish => '🇬🇧 английский';

  @override
  String get goToProfileSettings1 =>
      'Перейдите в «Профиль» > «Настройки» > «Управление учетной записью», чтобы окончательно удалить свою учетную запись. Требуется проверка пароля. Это действие нельзя отменить, и оно приведет к безвозвратному удалению всех ваших историй, комментариев и данных.';

  @override
  String get birDildeYazinTek =>
      'Пишите на одном языке, и он будет автоматически переведен на все языки одним щелчком мыши.';

  @override
  String get yourPremiumMembershipIs => 'Ваше премиум-членство активно!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Ошибка выбора изображения профиля: $e';
  }

  @override
  String get editorunSeckileri => 'Выбор редактора';

  @override
  String get begeniOrani => 'Нравится Оценка';

  @override
  String get someChaptersInOriginal =>
      'Некоторые главы историй из оригинальной серии могут быть заблокированы. Вы можете разблокировать их, потратив монеты. При нажатии на заблокированную главу отображается необходимое количество монет. Если вы этого не сделаете';

  @override
  String get kaderiniSec => 'ВЫБЕРИТЕ СВОЮ СУДЬБУ';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Ошибка сохранения уведомления: $e';
  }

  @override
  String get yazarBulunamadi => 'Автор не найден.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Я найду решение дипломатическим путем';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Ошибка синхронизации профиля пользователя: $e';
  }

  @override
  String get hizliEmojiEkle => 'Добавьте быстрые эмодзи:';

  @override
  String get latestversion => 'последняя версия';

  @override
  String get buKanalUygulamaIci =>
      'Этот канал предназначен для оповещений в приложении.';

  @override
  String get kilicDogrudanVeGuclu => 'Меч — прямой и мощный';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Ошибка загрузки профиля пользователя: $e.';
  }

  @override
  String get suresiz => 'На неопределенный срок';

  @override
  String get duyurular => 'ОБЪЯВЛЕНИЯ';

  @override
  String get bilinmeyenYazar => 'Неизвестный автор';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Вы можете создавать списки для чтения на странице своего профиля или в разделе «Обзор». Вы можете составлять тематические списки и делиться ими с другими пользователями (например,';

  @override
  String get gizliSehir => 'Секретный город';

  @override
  String get toUpdateYourUsername =>
      'чтобы обновить свое имя пользователя, биографию, фотографию профиля и изображение обложки.';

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
      'Вас пугают странные звуки, доносящиеся из-за деревьев. Что ты будешь делать?';

  @override
  String get kesfetCodex => 'Откройте для себя - Кодекс';

  @override
  String get cevriliyor => 'Перевод...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned монеты';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Цена ($currencySym)';
  }

  @override
  String get grossCoins => 'валовые монеты';

  @override
  String get linkDeRedefinicoEnviado =>
      'Ссылка на переопределение отправляется по адресу email. Проверка или спам.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Спокойная жизнь с близкими';

  @override
  String get immersifKaydirma => 'Иммерсивный сдвиг';

  @override
  String get platformPayi30 => 'Доля платформы (30%)';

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
  String get issizSahil => 'Пустынный берег';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'Profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Бумага';

  @override
  String get ozetHizliAksiyon => 'Резюме и быстрые действия';

  @override
  String get profilEkraninizda => 'На экране вашего профиля';

  @override
  String get enCokBegeniAlan => 'САМЫЕ ЛЮБИМЫЕ АВТОРЫ';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'Массовое сообщение';

  @override
  String get ask => '#любовь';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Управление - Кодекс';
  }

  @override
  String get silindi => ']!) (Удалено)';

  @override
  String get etkilesim => 'ВЗАИМОДЕЙСТВИЕ';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Откройте для себя - Кодекс';
  }

  @override
  String get matchprofile => 'профиль совпадения';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'У вас нет опубликованной истории. Коди также независимо';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'С помощью кнопки вы можете пригласить любого автора.';

  @override
  String get platformOzeti => 'ОБЗОР ПЛАТФОРМЫ';

  @override
  String get sessizOkumaOdasiSilent => 'Тихий читальный зал (Тихая гостиная)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Привет, я $characterName. Это мой голос.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Вы можете изменить язык приложения между турецким, английским или другими поддерживаемыми языками в разделе «Профиль» > «Настройки» > «Язык».';

  @override
  String get kesifAkisi => 'Поток открытий';

  @override
  String get str14GunlukOkumaGrafigi => 'Таблица чтения на 14 дней';

  @override
  String get marsGunlukleri => 'Марсианские хроники';

  @override
  String get ruscaRu => 'Русский (RU)';

  @override
  String get str2534Yas => '25–34 года';

  @override
  String get sikSorulanSorular => 'Часто задаваемые вопросы';

  @override
  String get sicakKumlarVeUcsuz =>
      'Теплый песок и бескрайнее море... На горизонте силуэт.';

  @override
  String get toplamOkunma => 'Всего прочитано';

  @override
  String genderprofiledata(Object profileData) {
    return '- гендер=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Чтобы подписаться на автора, оформите подписку через мобильное приложение Кодекса.';

  @override
  String get tiktokKullaniciAdi => 'Имя пользователя ТикТок';

  @override
  String get kapali => 'Закрыто';

  @override
  String get kapakResmiIcin169 =>
      'В качестве изображения обложки рекомендуется выбрать изображение высокого разрешения с соотношением сторон 16:9 (широкоэкранное) (например, 1920x1080 пикселей).';

  @override
  String get emelKadin => 'Эмель (женщина)';

  @override
  String get esyazar => 'Соавтор';

  @override
  String get profilepic => 'профильPic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Не удалось обновить счетчик пользователей в CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'На экране профиля нажмите';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Рекомендация по потоковому вещанию: %$completionRate читателей, дочитавших книгу до конца. Вы можете усилить показатели клиффхэнгера (элемента любопытства) в первых главах.';
  }

  @override
  String get yeniEklenenler => 'Недавно добавлено';

  @override
  String get insiraSeuEmailPara =>
      'Отправьте электронное письмо для получения ссылки на переопределение.';

  @override
  String get authorsCanConvertA =>
      'Авторы могут конвертировать часть доходов от монет от заблокированных глав в реальные деньги. На экране «Кошелька» вы можете видеть свой валовой доход, налоговые вычеты и чистый доход. Как только вы достигнете минимального порога, вы можете отправить запрос на вывод средств.';

  @override
  String get enCokYorumAlan => 'АВТОРЫ С САМЫМ КОММЕНТАРИЯМИ';

  @override
  String get abonelik => 'ПОДПИСКА';

  @override
  String get tekrarGonderSecondss => 'Повторная отправка (секунды сек.)';

  @override
  String get appleAppStoreGuvenli =>
      'Безопасная оплата Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 Китайский (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Поздравляем! Вы стали официальным инвестором-ангелом $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Войдите, чтобы прочитать';

  @override
  String get yayindanAl => 'Получить';

  @override
  String get oglu => 'сын';

  @override
  String get stratejikOyunlarOynarim => 'Я играю в стратегические игры';

  @override
  String tokenHatasiE(Object e) {
    return 'Ошибка токена: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$монеты';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Выберите отдельный голос для каждого персонажа. Во время чтения TTS диалоги будут автоматически читаться парным голосом.';

  @override
  String get kizi => 'дочь';

  @override
  String get hazirDegradeTemalari => 'Готовые градиентные темы';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length абзац';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Ошибка работы библиотеки: $e';
  }

  @override
  String get ayarlarCodex => 'Настройки - Кодекс';

  @override
  String get eYukselterekNetGelirinizi =>
      'Увеличьте свой чистый доход на 60%, увеличив';

  @override
  String get telifSecin => 'Выберите авторские права';

  @override
  String get anaKategori => 'Основная категория';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Пример: ранний доступ к новым сериям на 1 неделю, право дать имя персонажу...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Ошибка вывода обменного курса: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Ошибка платформы (музыка): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: время инициализации истекло через 15 секунд.';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Используйте эту опцию. Заблокированными вами пользователями можно управлять в разделе «Настройки» > «Заблокированные пользователи».';

  @override
  String get okunmaOrani => 'Скорость чтения';

  @override
  String get brutKazanc => 'Валовой доход';

  @override
  String get amerikaBirlesikDevletleri => 'Соединенные Штаты';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Вы можете менять свое имя пользователя каждые 2 недели. Вы можете вернуть свое старое имя в течение 2 недель.';

  @override
  String get cormorantGaramond => 'Баклан Гарамонд';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Ошибка службы уведомлений: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'Электронная почта успешно подтверждена!';

  @override
  String get kufur2 => 'ругань2';

  @override
  String get telifHakki => 'АВТОРСКОЕ ПРАВО';

  @override
  String get konumSehir => 'Местоположение/Город';

  @override
  String get gorselYuklenemedi => 'Не удалось загрузить изображение';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Ни одна серия еще не выпущена и не записана';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: проверка требований не выполнена или истекло время ожидания: $e';
  }

  @override
  String get tartismalarCodex => 'Обсуждения - Кодекс';

  @override
  String get yazarlikAraclari => 'ПИСЬМЕННЫЕ ИНСТРУМЕНТЫ';

  @override
  String get kapi => 'дверь';

  @override
  String get birArkadasinSeniHayal =>
      'Друг вас разочаровал. Что бы ты ни делал?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Напишите 2 разные концовки в зависимости от выбора читателя.';

  @override
  String get coinSales => 'Монеты и продажи';

  @override
  String get ucretsizEser => 'Бесплатная работа';

  @override
  String hataOlustuE1(Object e) {
    return 'Произошла ошибка: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Увидимся позже! 👋';

  @override
  String get iletisim => 'Контакт';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Ошибка загрузки фотографии: $e';
  }

  @override
  String get telifHakkiLisansi => 'Лицензия на авторские права';

  @override
  String get muzikBittiVeDurdu => 'Музыка закончилась и остановилась.';

  @override
  String get altMenudeki => 'В подменю';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'Hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Ссылка на Zurücksetzen и письмо по email. Не забудьте отправить спам-заказ.';

  @override
  String get bilinmeyenKullanici => 'Неизвестный пользователь';

  @override
  String get seninleEtkilesimeGecti => 'общался с тобой';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'ДАТА: $formatDate(данные[';
  }

  @override
  String get str1317Yas => '13–17 лет';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Вы можете добавить историю в свою библиотеку, нажав кнопку. Ваша библиотека состоит из двух частей: «Список чтения» (сохраненные вами истории) и «Загрузки» (истории, которые вы загрузили для чтения в автономном режиме).';

  @override
  String get paraCekmeTalepleri => 'Запросы на вывод средств';

  @override
  String get silver1 => 'Серебро';

  @override
  String get basliksiz => 'БЕЗ НАЗВАНИЯ';

  @override
  String get enCokBegenilenler => 'САМОЕ НРАВИТСЯ';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Ошибка магазина: $response.error.';
  }

  @override
  String get tanitimlar => '🎬 Акции';

  @override
  String get ortakYazarAraEkle => 'Найдите и добавьте соавторов';

  @override
  String get yazarlikStudyosu => 'Писательская студия';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Я постараюсь разрешить ситуацию дипломатическим путем.';

  @override
  String get ozelLinkBasligi => 'Пользовательский заголовок ссылки';

  @override
  String get okuyucuReaksiyonlariDuygu => 'РЕАКЦИИ ЧИТАТЕЛЯ (ЭМОЦИИ)';

  @override
  String profileInitErrorE(Object e) {
    return 'Ошибка инициализации профиля: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Процесс спонсорства не удалось завершить. Возможно, средств недостаточно.';

  @override
  String get hikayeyiYayinla => 'Опубликовать историю';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Стоп-ошибка: $e';
  }

  @override
  String get yazarTavsiyesi => 'Рекомендация автора';

  @override
  String get henuzBirOrtakYazar => 'Соавторы пока не добавлены.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Подписка управляется через App Store. Он будет автоматически продлен, если он не будет отменен по крайней мере за 24 часа до истечения срока действия.';

  @override
  String get maraton => 'марафон';

  @override
  String get characterdescription => 'персонажОписание';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Должен ли персонаж войти в старый замок или сбежать в лес?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Начните разговор, отправив первое сообщение!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Захватывающие мистические и триллеры перед сном';

  @override
  String get yayinlananHikayeler => 'Опубликованные истории';

  @override
  String get newprofileimage => 'новыйпрофильизображение';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Шаг $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Используйте эту опцию. Ваша цитата будет оформлена в виде стильного визуального оформления с обложкой истории, и вы сможете поделиться ею в социальных сетях.';

  @override
  String get cokDilliDuyuruSistemi => 'Многоязычная система объявлений';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Поднимите свой опыт чтения на новый уровень';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories История • $fmt(followers) Подписчиков';
  }

  @override
  String get hizliAtlanan => '⚡ Быстрый переход';

  @override
  String get profilCodex => 'Профиль - Кодекс';

  @override
  String get estetikOkumaTemalariPastel =>
      'Эстетические темы для чтения и пастельные режимы';

  @override
  String usernameprofiledata(Object profileData) {
    return '- имя пользователя=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Настройки цен на работу';

  @override
  String get askinBinbirTonu => 'Тысяча оттенков любви';

  @override
  String get fransizcaFr => 'Французский (FR)';

  @override
  String get kaldir => 'Удалить';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'премиум-провайдер';

  @override
  String get secenekA => 'Вариант А';

  @override
  String get incele => 'Обзор';

  @override
  String get enviamosUmLinkDe =>
      'Отправьте ссылку для проверки на email. Подтвердите свой запрос на вход (и спам-рассылку) и нажмите «Нет ссылки».';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Обсуждения — это область форума, где члены сообщества могут публиковать истории или общие темы. Вы можете создавать публикации, комментировать, ставить лайки и присоединяться к публикациям других.';

  @override
  String get haftaninEnIyileri => 'ЛУЧШЕЕ НЕДЕЛИ';

  @override
  String get acikTema => 'Открытая тема';

  @override
  String get turkiye => 'Турция';

  @override
  String get sesli => 'ГРОМКИЙ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Вы думали, что попали в ловушку, но оказались в продвинутом подземном городе...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Самый активный: вечер';

  @override
  String get gezinmekIcinYonTuslari =>
      'Клавиши со стрелками/пробел для навигации';

  @override
  String get narrationBasariylaYuklendi => 'Повествование успешно загружено!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().milliсекундыSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Ошибка выбора изображения: $e';
  }

  @override
  String get topluSistemMesaji1 => 'МАССОВОЕ СИСТЕМНОЕ СООБЩЕНИЕ';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'абзацы.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'ВремяПутешествия';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Ошибка прослушивания конфигурации: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Добавлен маркер: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Возврат загрузочного шаблона';

  @override
  String get kullaniciDilDagilimi => '🌐 РАСПРЕДЕЛЕНИЕ ЯЗЫКОВ ПОЛЬЗОВАТЕЛЯ';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Что происходит дальше в истории?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Вы можете присоединиться к системе авторской подписки и подать заявку, чтобы получить поддержку от своих читателей. Ваша заявка будет рассмотрена администраторами.';

  @override
  String get bagimsizCody => 'Независимый Коди';

  @override
  String konumHatasiE(Object e) {
    return 'Ошибка местоположения: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Раздел для тепловой карты пока не опубликован.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Ссылка для сброса пароля была отправлена на адрес email. Проверьте свой почтовый ящик и папку «Спам».';

  @override
  String get yazmayaDevamEtmekIcin => 'Нажмите, чтобы продолжить писать';

  @override
  String get yorumunuBegendi => ' понравился ваш комментарий.';

  @override
  String get studyoAraclari => 'Инструменты студии';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Наступает темнота, вы должны быть готовы.';

  @override
  String get turkce => '🇹🇷 турецкий';

  @override
  String get yeniKoleksiyonOlustur => 'Создать новую коллекцию';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Поздравляем! Вы нашли потерянное сокровище глубоко в лесу и разбогатели.';

  @override
  String get yazarAbonesi => 'АВТОР ПОДПИСЧИК';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Перейдите на страницу профиля пользователя, которого хотите заблокировать, и из меню';

  @override
  String get ozelLinkUrl => 'URL-адрес пользовательской ссылки';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Ошибка проверки библиотеки: $e';
  }

  @override
  String get str1Bolum1 => 'Часть 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Не удалось инициализировать Firebase – пропуск аутентификации';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] процитировал ваше сообщение: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Медиатор — пусть все будут счастливы';

  @override
  String get turkceAhmetemel => 'Турецкий (Ахмет/Эмель)';

  @override
  String get codexKullanimKosullariVe =>
      'Условия использования Кодекса и правила сообщества.';

  @override
  String get coinGelir => 'Монеты и доход';

  @override
  String get devamEtmekIcinRecord => 'Запись\\продолжение.';

  @override
  String get hazirlaniyor => 'Готовимся...';

  @override
  String get moderasyonBasvuru => 'МОДЕРАЦИЯ И ПРИМЕНЕНИЕ';

  @override
  String get codexAiLetsYou =>
      'Codex AI позволяет вам общаться с сюжетными персонажами, используя искусственный интеллект. Модель искусственного интеллекта (Codex AI 2B) полностью работает на вашем устройстве, не требует Интернета, и ваши данные никогда не покидают ваш телефон. Получите доступ к чату персонажа со страницы сведений об истории.';

  @override
  String get iniKesfet => 'Откройте для себя';

  @override
  String get platformIstatistikleri => 'Статистика платформы';

  @override
  String get charactername => 'Имя персонажа';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Удалите свой аккаунт навсегда. Это действие невозможно отменить.';

  @override
  String get sadeceAbonelerIcin => 'Только для подписчиков';

  @override
  String get buyuBilgiGuctur => 'Магия — знание — сила';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Некоторые главы историй из оригинальной серии могут быть заблокированы. Открыть эти разделы можно, потратив монеты. При нажатии на заблокированный раздел отображается необходимое количество монет. Если у вас недостаточно средств, посетите Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Интересы и жанры';

  @override
  String get ozelAbonelikSistemiIle =>
      'Начните получать доход с помощью специальной системы подписки.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Создано с помощью Кодекса';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Всего $sortedEntries.length Другой язык';
  }

  @override
  String get firstappearance => 'первое появление';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Вдохновляя толпу';

  @override
  String get toplamOkunma1 => 'ВСЕГО ЧТЕНИЙ';

  @override
  String get secenekEklenmemisYolKesik => 'Варианты не добавлены (Тупик)';

  @override
  String get oGeceSokakLambalari1 =>
      'В ту ночь уличные фонари так и не погасли. Но тьма была острее, чем когда-либо.';

  @override
  String get ask1 => 'любовь';

  @override
  String get hikayenizeCarpiciBirIsim => 'Дайте вашей истории яркое название';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'СПЕЦИАЛЬНОЕ СООБЩЕНИЕ ДЛЯ $userName';
  }

  @override
  String get henuzBirBolumYok => 'Пока нет глав';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Сообщения - Кодекс';

  @override
  String get kullaniciAdiHandle => 'Имя пользователя (@handle)';

  @override
  String get appStoreUzerinden => 'через магазин приложений';

  @override
  String get anaKarakterler => 'ГЛАВНЫЕ ПЕРСОНАЖИ';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return 'Монета $selectedGift!.cost';
  }

  @override
  String get baslik => 'НАЗВАНИЕ *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Следующую главу автор напишет по варианту, набравшему наибольшее количество голосов! (подано $poll.totalVotes голосов)';
  }

  @override
  String get efektlerUygulaniyor => 'Эффекты применяются...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Музыка была остановлена вручную.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Напишите краткое описание, которое привлечет читателей. Это текст-витрина для вашей истории...';

  @override
  String get hikayeTaslagaAlindi => 'История составлена';

  @override
  String hataEmessage(Object e) {
    return 'Ошибка: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Двигатель не запустился)';

  @override
  String get icgudumeGuvenirim => 'Я доверяю своему инстинкту';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Разблокировка с помощью $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'ИЗ РАЗУМА ГЕРОЯ';

  @override
  String get enCokOkunanlar => 'САМЫЕ ЧИТАЕМЫЕ';

  @override
  String get birKullanici => 'пользователь';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Да! Как автор, вы можете добавлять голосовые заметки к своим главам. Читатели могут прослушивать голосовую заметку автора во время чтения главы. Эта особенность укрепляет связь читателя и писателя.';

  @override
  String get fransizcaFrancais => '🇫🇷 Французский (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Ошибка загрузки конфигурации: $e';
  }

  @override
  String get populerYazarlar => 'Популярные авторы';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Пишите новую художественную литературу, направляйте главы и расширяйте свою читательскую аудиторию.';

  @override
  String yorumHatasiE(Object e) {
    return 'Ошибка комментария: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Страстная любовь, незабываемые встречи и сильные эмоции';

  @override
  String get premiumOnly => 'Только Премиум';

  @override
  String get seniEnIyiTanimlayan =>
      'Какая особенность характеризует вас лучше всего?';

  @override
  String get uyeliginizAktif => 'Ваше членство активно';

  @override
  String get cografiKonum => 'ГЕОГРАФИЧЕСКОЕ ПОЛОЖЕНИЕ';

  @override
  String get kararNoktasi => 'ТОЧКА РЕШЕНИЯ';

  @override
  String get example1WeekEarly =>
      'Пример: ранний доступ к главам на 1 неделю, права на присвоение имен персонажам...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Используйте левую панель, чтобы начать обмен сообщениями или открыть новый разговор.';

  @override
  String get editorunVitrini => 'ВИТРИНА РЕДАКЦИИ';

  @override
  String get paylastiginBirSeyiBegendi => 'понравилось то, чем вы поделились';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Вы не можете взаимодействовать с этим пользователем.';

  @override
  String get str0Coin => '] ?? 0 МОНЕТА';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count пользователей (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'звать на помощь';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Волшебные королевства, драконы и легендарные путешествия';

  @override
  String get bolumBitirmeOrani => 'Уровень завершения отдела';

  @override
  String get yetersiz => 'НЕДОСТАТОЧНО';

  @override
  String get alintiBegeni => 'Цитата / Нравится';

  @override
  String get sonAktiviteler => 'ПОСЛЕДНИЕ ДЕЯТЕЛЬНОСТИ';

  @override
  String get codexOrijinal => 'CODEX ОРИГИНАЛ';

  @override
  String get ingiltere => 'Англия';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Повысьте свой авторитет, получив значок проверенного автора.';

  @override
  String get gunlukOkuma => 'Ежедневное чтение';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Отправляйте привлекательные уведомления с помощью смайлов, чтобы привлечь пользователей к приложению.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Добавьте опрос в конце раздела, где читатели смогут голосовать.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Ошибка извлечения текста: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Ошибка вывода: $e';
  }

  @override
  String get yasDagilimi => '🎂 ВОЗРАСТНОЕ РАСПРЕДЕЛЕНИЕ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Совет для заработка: ваш коэффициент конверсии составляет $conversionRate.toStringAsFixed(1)%! Стоимость монет за серию: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Проверка премиум-статуса не удалась: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥ПОЛОВОЕ РАСПРЕДЕЛЕНИЕ';

  @override
  String get birKullanici1 => 'Пользователь';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Истории сообщений пока нет.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Ошибка прослушивателя FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Обычная плата за раздел';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Описание истории еще не добавлено.';

  @override
  String get sesNetlestirme => 'Разъяснение голоса';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Ошибка выбора изображения обложки: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Добавить в коллекцию';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Отправлено!';
  }

  @override
  String get seviyeAtladin => 'ВЫ ПОВЫШИЛИ УРОВЕНЬ! 🎉';

  @override
  String get birGruptaHangiRolu => 'Какую роль вы играете в группе?';

  @override
  String get finansMagaza => 'ФИНАНСЫ И МАГАЗИН';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Вы можете переключаться между ночным режимом и дневным режимом с помощью переключателя темы в меню ящика в правом верхнем углу.';

  @override
  String get enCokTakipciliYazarlar => 'САМЫЕ ПОСЛЕДУЮЩИЕ АВТОРЫ';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Он отдал свою часть!';

  @override
  String get firtinaHerSeyiYok =>
      'Шторм уничтожил все. Теперь вы новый правитель этого острова...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Прочтите эту замечательную интерактивную историю в приложении Кодекса: $storyTitle.';
  }

  @override
  String get akisKayip => 'Поток и потери';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Ошибка выборки тренда: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Биография еще не добавлена.';

  @override
  String get coinprice => 'монетаЦена';

  @override
  String get sonYildizGemisi => 'Последний звездолет';

  @override
  String get iyiBirBaslikVe =>
      'Хороший заголовок и аннотация привлекают вашего читателя на 60% больше. Пишите коротко и увлекательно.';

  @override
  String get profileimg => 'профильImg';

  @override
  String get ozgurluk => 'свобода';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Если вы уйдете, ваша регистрация будет удалена. Вы уверены?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Специальный значок премиум-класса появится в вашем профиле и комментариях.';

  @override
  String get isvicre => 'Швейцария';

  @override
  String bolumDocid(Object doc) {
    return 'Раздел $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'САМЫЕ КОММЕНТИРУЕМЫЕ';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Первые шаги жизни на красной планете.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Ошибка создания чата: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Подробной летописи и пояснений об этом регионе пока нет.';

  @override
  String get yukle => 'Загрузить';

  @override
  String get efsaneOlarakHatirlananBir =>
      'С героем, которого помнят как легенду';

  @override
  String get hataOlustu1 => 'Произошла ошибка:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Вы можете начать с нуля или создать свою историю за считанные секунды, используя наш готовый шаблон.';

  @override
  String get girisYapKayitOl => 'Войти / Зарегистрироваться';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Полученное сообщение на переднем плане: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Переименовать комнату';

  @override
  String get onemliBilgilendirme => '⚠️ ВАЖНАЯ ИНФОРМАЦИЯ';

  @override
  String get isimsizDugum => 'Узел без названия';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 месяцев назад';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Безопасно обновите пароль своей учетной записи.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'У вас пока нет истории чтения.\\nНачните читать историю!';

  @override
  String bolumI11(Object i) {
    return 'Раздел $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'РИСКОВАННАЯ ТОЧКА ЗАБРОШЕНИЯ';

  @override
  String get gizliGucSessizceHallederim =>
      'Скрытая сила - я справляюсь с этим спокойно';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Открыв глаза, вы оказались на незнакомом острове. Перед вами два пути...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Добро пожаловать, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Ошибка входа в Google: $e';
  }

  @override
  String get cikVeSil => 'Выйти и удалить';

  @override
  String get codexIkiAnaHikaye =>
      'Кодекс предлагает два основных формата историй:\\n\\n• Обычная история: написание глав в традиционном книжном стиле.\\n• История в чате: повествование в формате сообщений (диалог в стиле WhatsApp).\\n\\nВы можете добавлять, редактировать и публиковать главы в обоих форматах.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Ежемесячная подписка Codex Premium обеспечивает:\\n\\n• Без рекламы.\\n• 45 монет Codex каждый месяц.\\n• Эксклюзивный значок премиум-класса в вашем профиле и комментариях.\\n\\nУправление подпиской осуществляется через Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Имя пользователя Twitter/X';

  @override
  String get bolumSayisi => 'Количество серий';

  @override
  String get kitaplikta => 'в библиотеке';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Перечислите два различных решения, которые может принять читатель.';

  @override
  String get yazarOnaylariMaviTik => 'Одобрение автора (синяя галочка)';

  @override
  String get yayinlananHikaye => 'ОПУБЛИКОВАННАЯ ИСТОРИЯ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Нажмите выше, чтобы показать специальное объявление пользователям, открывшим приложение.';

  @override
  String get yayinlaniyor => 'Публикация...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '\$цена монет/месяц';
  }

  @override
  String get farkliHesaplaGirisYap => 'Войти/Выйти с другой учетной записью';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Это сообщение будет отправлено всем пользователям платформы без исключения. Пожалуйста, используйте осторожно.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Время истекает. Найдём ли мы правду?';

  @override
  String get yazarStudyosu1 => 'ПИСАТЕЛЬСКАЯ СТУДИЯ';

  @override
  String get secki => 'ВЫБОР';

  @override
  String get danismanPlanYaparim => 'Консультант — я строю планы';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Когда я стоял на последнем краю вселенной, мне не на что было оглядываться. Всего лишь шепот и яркое воспоминание.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Ошибка загрузки голосовой заметки: $e';
  }

  @override
  String get herTurluSoruVe => 'По любым вопросам и предложениям';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Небольшой дождь и ритм лофи синхронизируются с читателями в тихой комнате';

  @override
  String get profilCodex1 => ' — Профиль — Кодекс';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Ошибка воспроизведения музыки: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Коснитесь значка комментария в нижней части экрана чтения, чтобы написать комментарий к главе. Вы также можете выбрать абзац, чтобы оставить встроенный комментарий непосредственно к этому конкретному разделу.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Вчера $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Подставка для глаз (фильтр синего света)';

  @override
  String get podcastTarzi => 'стиль подкаста';

  @override
  String get tumHikayeler => 'Все истории';

  @override
  String get baslangic => 'Начало';

  @override
  String get kararAnketiEkle => 'Добавить опрос о принятии решений';

  @override
  String get buttonInTheBottom =>
      'Кнопка в нижнем меню, чтобы создать новую историю. Добавьте заголовок, изображение обложки, категорию, теги и информацию о персонаже. Затем выберите между';

  @override
  String get dileGoreBildirimGonder => 'ОТПРАВИТЬ УВЕДОМЛЕНИЕ ПО ЯЗЫКУ';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Нажмите на историю на главной странице или в разделе «Обзор». На странице сведений об истории';

  @override
  String get oGeceSokakLambalari2 =>
      'В ту ночь уличные фонари так и не погасли. Но тьма была острее, чем когда-либо...';

  @override
  String get interaktif => 'интерактивный';

  @override
  String get codexYazari => 'Автор Кодекса';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: ошибка чтения Swipes (правила проверки): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Подписавшись на этого автора, вы получаете доступ к эксклюзивным эпизодам, закулисному контенту и привилегиям авторского сообщества.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHours сек. назад';
  }

  @override
  String get comez => 'новичок';

  @override
  String get introduceTuCorreoPara =>
      'Введите коррео, чтобы получить надежную фиксацию.';

  @override
  String get dileGoreBildirim => 'Уведомление по языку';

  @override
  String get topluAlimdaBolumUcreti => 'Плата за оптовую закупку';

  @override
  String get fotograf => 'фото';

  @override
  String get donusumOrani => 'Коэффициент конверсии';

  @override
  String get kategoriSecin => 'Выберите категорию';

  @override
  String get netGelirYazaraKalan => 'Чистый доход (остаток автору)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'В главах с аудиоповествованием открывается премиум-аудиоплеер. Он предлагает такие функции, как отслеживание текста в стиле караоке, эквалайзер, создание закладок, контроль скорости, таймер сна и загрузки.';

  @override
  String get geceOkumalari => 'Ночные чтения';

  @override
  String get ahmetYilmaz => 'Ахмет Йылмаз';

  @override
  String get anExclusiveBadgeAppears =>
      'Эксклюзивный значок появится в вашем профиле и комментариях.';

  @override
  String get profileimageurl => 'профильимижаурл';

  @override
  String get thisStoryIsFree =>
      'Эта история бесплатна. Измените параметры ценообразования в настройках, чтобы начать зарабатывать монеты.';

  @override
  String get kullaniciDuzeltildi => '] исправлено пользователем.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Здесь все совсем не так, как кажется...';

  @override
  String get genelBakis => 'ОБЗОР';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'Ошибка: \$е';
  }

  @override
  String get secenekB => 'Вариант Б';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:сказал|он спросил|крикнул|прошептал|сказал)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] МОНЕТА КОДЕКСА';

  @override
  String get codexCoinsAreThe =>
      'Монеты Кодекса — это виртуальная валюта внутри приложения. Вы можете заработать их следующим образом:\\n\\n• Ежедневный вход в систему\\n• Чтение историй\\n• Выход из игры\\n• Заработок значков достижений\\n• Занимая высокие позиции в таблице лидеров\\n\\nВы также можете приобрести монеты в магазине монет через Google Play.';

  @override
  String get yonetDuzenle => 'Управление и редактирование';

  @override
  String get sonSoruSeninHikyen =>
      'Последний вопрос: чем должна закончиться ваша история?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Начать чтение можно, нажав кнопку. Вы можете изменить размер текста, шрифт, межстрочный интервал и тему чтения (Светлая, Темная, Сепия, Бумага) на экране чтения.';

  @override
  String get tamamlandi1 => 'завершено';

  @override
  String get takipciler => 'последователи';

  @override
  String get dugum => 'Узел';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Присоединяйтесь к нам, чтобы написать свою собственную историю, обсудить ее с сообществом и многое другое.';

  @override
  String get premiumEserinizBulunmuyor => 'У вас нет премиум-работы';

  @override
  String get huzun => '#грусть';

  @override
  String get buyukSavaslarVeZaferler => 'Великие сражения и победы';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Возврат CompleteProfileScreen';

  @override
  String get takipEt => 'СЛЕДУЙТЕ';

  @override
  String get noPremiumStoriesYet => 'Премиум-историй пока нет';

  @override
  String get turkceTr => 'Турецкий (TR)';

  @override
  String get islemler => 'Транзакции';

  @override
  String get dengeliOkuma => 'СБАЛАНСИРОВАННОЕ ЧТЕНИЕ';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Тени прошлого следуют за нами...';

  @override
  String get ortKalmaSuresi => 'Среднее Продолжительность пребывания';

  @override
  String get kufur1 => 'ругань1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Раздел: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Помогите этому автору создавать лучшие истории и создавать новые миры, поддерживая его! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Свяжите свою историю с опубликованной историей.';

  @override
  String get aktifKullanicilarGorecek => 'Активно (пользователи увидят)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders читает в этом разделе';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Откройте для себя - Кодекс';
  }

  @override
  String get butonunaTiklayin => 'Нажмите кнопку.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Я хочу вам рассказать большой секрет... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount человек сейчас читают эту историю вместе с вами';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Обсуждения - Кодекс';
  }

  @override
  String get channelNameOnProfile => 'Название канала в профиле';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Ошибка исходного сообщения: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ВРЕМЯ АКТИВНОГО ЧТЕНИЯ В ДЕНЬ';

  @override
  String get profilimCodex => 'Мой профиль - Кодекс';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Нажав , вы увидите все прочитанные вами истории, последнюю серию, на которой вы остановились, и время чтения.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Возвращение главного экрана!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Люди, которые это прочитали, также читают это';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Здесь вы можете управлять объявлениями, которые появляются, когда пользователи открывают приложение или веб-сайт, их продолжительностью и частотой просмотров/кликов.';

  @override
  String get banaGercektenGuveniyorMusun => 'Ты действительно мне доверяешь?';

  @override
  String get yazaski => 'ЛетоЛюбовь';

  @override
  String get kagit1 => 'бумага';

  @override
  String get chaptersWithAudioNarration =>
      'Главы с аудиозаголовком открывают аудиоплеер премиум-класса с отслеживанием текста в стиле караоке, эквалайзером, закладками, контролем скорости, таймером сна и опциями загрузки.';

  @override
  String get isimsizEser => 'Безымянная работа';

  @override
  String get henuzHikayeBulunamadi => 'Истории пока не найдены';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Исследование - Кодекс';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Звук, который вы слышите, когда закрываете глаза, на самом деле — тихий крик прошлого.';

  @override
  String get kullaniciYok => 'Нет пользователей!';

  @override
  String get str1824Yas => '18–24 года';

  @override
  String get yorumOrani => 'Оценка комментариев';

  @override
  String get isimsizKitap => 'Книга без названия';

  @override
  String get muzikJustaudioIleBaslatildi => 'Музыка началась с just_audio.';

  @override
  String get terkNoktasi => '🔴 Точка отказа';

  @override
  String get italya => 'Италия';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coins';
  }

  @override
  String get sistemYapilandirma => 'СИСТЕМА И КОНФИГУРАЦИЯ';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes минут назад';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Чем вы занимаетесь в свободное время?';

  @override
  String get ara => 'Искать...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours часов назад';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned монет';
  }

  @override
  String get acilisPopupDuyurulari => 'Открытие всплывающих объявлений';

  @override
  String get zorBirKararVermek =>
      'Вам предстоит принять трудное решение. Что бы ты ни делал?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] понравилось то, чем вы поделились.';

  @override
  String get profilepicurl => 'профильPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Пусть он откроет секретную дверь в замке';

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
  String get ornBolum4tenDiyalog => 'Напр.: Незабываемый диалог из Главы 4...';

  @override
  String get profilFotografiSubtitle =>
      'Круглый аватар, который будет отображаться в ваших историях и комментариях.';

  @override
  String get kapakFotografiSubtitle =>
      'Широкое изображение в верхней части профиля. Рекомендуется: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName подарил(а) вам главу \"$chapterTitle\"!';
  }

  @override
  String get birOkur => 'Читатель';

  @override
  String get codysStudyo => 'СТУДИЯ CODY\'S';

  @override
  String get yeniCodysTeaserOlustur => 'Создать новый тизер Cody\'s';

  @override
  String get codysYayinla => 'Опубликовать Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Опубликовать тизер Cody\'s в «Обзор»';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (Optional)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Свяжите свой тизер Cody\'s с одной из опубликованных историй.';

  @override
  String get alintiTeaserMetni => '2. Цитата и текст тизера';

  @override
  String get yazarNotuAciklama =>
      '3. Заметка автора / Описание (Необязательно)';

  @override
  String get gorselDegradeTasarimi => '4. Дизайн визуала и градиента';

  @override
  String get bagimsizCodys => 'Независимый Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'У вас нет опубликованных историй. Вы также можете публиковать Cody\'s независимо.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Войдите, чтобы поделиться Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s успешно опубликован! 🎉';

  @override
  String get codysOlusturCodex => 'Создать Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Вы уверены, что хотите удалить узел \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" удален.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Прочитайте эту потрясающую интерактивную историю в приложении Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Напишите краткое описание, чтобы привлечь читателей. Это визитная карточка вашей истории...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Не удалось создать пароль: $error';
  }

  @override
  String get buradanBaslaUst => '1. НАЧНИТЕ ЗДЕСЬ';

  @override
  String get hikayeSonuUst => 'КОНЕЦ ИСТОРИИ';

  @override
  String get kararNoktasiUst => 'ТОЧКА ВЫБОРА';

  @override
  String get son => 'Конец';

  @override
  String get eksik => 'Не хватает';

  @override
  String get baslikZorunlu => 'НАЗВАНИЕ *';

  @override
  String get kategoriZorunlu => 'КАТЕГОРИЯ *';

  @override
  String get dilZorunlu => 'ЯЗЫК *';

  @override
  String get hedefKitle => 'ЦЕЛЕВАЯ АУДИТОРИЯ';

  @override
  String get kapakResmiUst => 'ОБЛОЖКА';

  @override
  String get orijinal => 'Оригинал';

  @override
  String get isimsizHikaye => 'История без названия';

  @override
  String get azOnce => 'Только что';

  @override
  String get begen => 'Нравится';

  @override
  String get yorum => 'Комментарий';

  @override
  String get hediye => 'Подарок';

  @override
  String get geri => 'Назад';

  @override
  String get yetiskin => 'Для взрослых';

  @override
  String get karakterler => 'Персонажи';

  @override
  String get evet => 'Да';

  @override
  String get hayir => 'Нет';

  @override
  String get genel => 'Общие';

  @override
  String get detaylar => 'Детали';

  @override
  String get ayarlar => 'Настройки';

  @override
  String get yeniHikayeOlustur => 'Создать новую историю';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Укажите основную информацию о вашей истории';

  @override
  String get anonim => 'Аноним';

  @override
  String get bolumlerUpper => 'ГЛАВЫ';

  @override
  String get yazarUpper => 'АВТОР';

  @override
  String get yorumlarUpper => 'КОММЕНТАРИИ';

  @override
  String get duetBadge => 'ДУЭТ';

  @override
  String get interaktifUpper => 'ИНТЕРАКТИВ';

  @override
  String get goruntulenmeStat => 'Просмотры';

  @override
  String get begeniStat => 'Нравится';

  @override
  String get yorumStat => 'Комментарии';

  @override
  String get kelimeStat => 'Слов';

  @override
  String get okumaStat => 'Время чтения';

  @override
  String get yayinTarihiLabel => 'Дата публикации';

  @override
  String get durumLabel => 'Статус';

  @override
  String get dilLabel => 'Язык';

  @override
  String get telifLabel => 'Авторские права';

  @override
  String get hedefKitleLabel => 'Целевая аудитория';

  @override
  String get kelimeSuffix => 'слов';

  @override
  String get dakikaSuffix => 'мин';

  @override
  String get saatSuffix => 'ч';

  @override
  String bolumParam(Object number) {
    return 'Глава $number';
  }

  @override
  String get badgeOriginal => 'ОРИГИНАЛ';

  @override
  String get readsCountSuffix => 'Прочтений';

  @override
  String get likesCountSuffix => 'Лайков';

  @override
  String get collectionNightReadsTitle => 'Ночное чтение';

  @override
  String get collectionNightReadsSubtitle =>
      'Захватывающие мистические и детективные истории перед сном';

  @override
  String get collectionEpicWorldsTitle => 'Эпические миры';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Волшебные королевства, драконы и легендарные путешествия';

  @override
  String get collectionHeartbeatTitle => 'Биение сердца';

  @override
  String get collectionHeartbeatSubtitle =>
      'Страстная любовь, незабываемые встречи и сильные эмоции';

  @override
  String get tagTrailers => '🎬 Трейлеры';

  @override
  String get tagAudio => '🎙️ Аудио';

  @override
  String get tagNewDiscoveries => '✨ Новые открытия';

  @override
  String get startCodysFeed => 'Запустить ленту Cody\'s';

  @override
  String get firstChapter => 'Глава 1';

  @override
  String get untitledBook => 'Книга без названия';

  @override
  String get tagGlobal => 'Глобальный';

  @override
  String get enYeni => 'Новейшие';

  @override
  String get sonuc => 'Результатов';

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
      'Пожалуйста, войдите в систему, чтобы читать статьи и главы Кодекса.';

  @override
  String get storyPricingSettings => 'Настройки ценообразования для истории';

  @override
  String get manageStory => 'Управлять';

  @override
  String get notificationsSeoDesc =>
      'Центр уведомлений и обратной связи Кодекса.';

  @override
  String get notificationsSubtitle =>
      'Активность в ваших историях, взаимодействиях при чтении и объявлениях сообщества.';

  @override
  String get markAllReadSuccess => 'Все уведомления отмечены как прочитанные.';

  @override
  String get supportAndFeedback => 'Поддержка и обратная связь';

  @override
  String get noNotificationsYet => 'Уведомлений пока нет.';

  @override
  String get contactCodexTeam => 'Связаться с командой Кодекса';

  @override
  String get contactCodexTeamDesc =>
      'Поделитесь с нами своими отзывами, идеями или техническими проблемами.';

  @override
  String get feedbackSentSuccess => 'Ваш отзыв успешно отправлен. Спасибо!';

  @override
  String get loginToViewNotifications =>
      'Войдите, чтобы просмотреть ваши уведомления';

  @override
  String get leaderboardSeoDesc =>
      'Таблица лидеров Кодекса: самые популярные писатели, популярные произведения и самые активные читатели.';

  @override
  String get leaderboardSubtitle =>
      'Самые популярные писатели, популярные произведения и самые активные читатели Кодекса';

  @override
  String get metricReads => 'Читает';

  @override
  String get liste => 'Список';

  @override
  String get alinti => 'Цитата';

  @override
  String get kategorilerVeKanallar => 'Категории и каналы';

  @override
  String get tartismaBaslatAciklama =>
      'Делитесь своими мыслями с сообществом, задавайте вопросы или обсуждайте теории.';

  @override
  String get reklamKoduHtmlScript =>
      'Рекламный код (HTML/скрипт/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'быстро опубликовать';

  @override
  String get gundemdekiKonular => 'Актуальные темы';

  @override
  String get ilkTartismayiSenBaslat =>
      'Здесь пока не открыто ни одной темы. Начните обсуждение первым!';

  @override
  String get etiketEkleHint =>
      'Добавьте теги (например, #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Содержание обсуждения';

  @override
  String get hikayeBagla => 'Прикрепить историю';

  @override
  String get reklamKoduHint =>
      'Вставьте сюда свой код <script>...</script> или <ins class=\'adsbygoogle\'>...</ins>.';

  @override
  String get inceleDetay => 'Исследуйте';

  @override
  String get sohbetlerdeAra => 'Искать в чатах...';

  @override
  String get bannerBaslik => 'Название баннера';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Позволяет размещать нативную и скриптовую рекламу на веб-сайте.';

  @override
  String get saatOnce => 'часов назад';

  @override
  String get lutfenBirBaslikGirin => 'Пожалуйста, введите название';

  @override
  String get sponsorlu => 'Спонсор';

  @override
  String get sponsorluIcerik => 'Спонсорский контент';

  @override
  String get gorsel => 'Изображение';

  @override
  String get kanallardaAra => 'Поиск по каналам...';

  @override
  String get sen => 'ты';

  @override
  String get tartismaBasariylaOlusturuldu => 'Обсуждение успешно опубликовано!';

  @override
  String get oku => 'Читать';

  @override
  String get tartismaIcerikHint =>
      'Каковы ваши мысли? Подробности пишите сюда...';

  @override
  String get hikayeSec => 'Выберите историю';

  @override
  String get tartismaBasligiHint =>
      'Напишите убедительный заголовок, отражающий основную тему...';

  @override
  String get sponsorluIcerikAciklama =>
      'Рекомендации и объявления издателей для нашего сообщества.';

  @override
  String get baglantiPanoyaKopyalandi => 'Ссылка скопирована в буфер обмена!';

  @override
  String get haftaninYazarlari => 'Писатели недели';

  @override
  String get egik => 'Курсив';

  @override
  String get birHataOlustu => 'Произошла ошибка';

  @override
  String get teoriVeInceleme => 'Теория и обзор';

  @override
  String get yenile => 'Обновить';

  @override
  String get gorselEkle => 'Добавить изображение';

  @override
  String get ayarlarBasariylaKaydedildi => 'Настройки успешно сохранены!';

  @override
  String get lutfenBirIcerikGirin =>
      'Пожалуйста, введите содержание обсуждения';

  @override
  String get yazarlarYukleniyor => 'Загрузка авторов...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Пользовательские настройки спонсора/рекламного баннера';

  @override
  String get sonucBulunamadi => 'Результаты не найдены';

  @override
  String get ornekBannerAciklama =>
      'например: Откройте для себя нашу новую фэнтезийную серию прямо сейчас!';

  @override
  String get yeniBirTartismaBaslat => 'Начать новое обсуждение';

  @override
  String get iptal => 'Отмена';

  @override
  String get dakikaOnce => 'минут назад';

  @override
  String get mesajlar => 'Сообщения';

  @override
  String get toplulukKurallariKisa =>
      'Используйте уважительный язык, предупреждайте о спойлерах и соблюдайте авторские права.';

  @override
  String get ornekBannerBaslik => 'например: Лучшая книга недели';

  @override
  String get birKanalSecin => 'Выберите канал';

  @override
  String get reklamAyarlariniKaydet => 'Сохранить настройки рекламы';

  @override
  String get bannerHedefBaglanti => 'Целевая ссылка на баннер (URL)';

  @override
  String get kanallar => 'Каналы';

  @override
  String get reklamlariEtkinlestir => 'Включить рекламу';

  @override
  String get tartismaBasligi => 'Название обсуждения';

  @override
  String get kalin => 'Жирный';

  @override
  String get hikayeAraHint => 'Поиск по названию или автору истории...';

  @override
  String get bagliHikaye => 'Прикрепленная история';

  @override
  String get yeniBirSohbetBaslatin =>
      'Найдите или используйте кнопку нового сообщения, чтобы начать общение с читателем или автором.';

  @override
  String get tartismayiYayinla => 'Опубликовать обсуждение';

  @override
  String get profil => 'Профиль';

  @override
  String get yazarlikTavsiyesi => 'Совет по написанию';

  @override
  String get kod => 'Код';

  @override
  String get reklamYonetimi => 'Управление рекламой';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Поделитесь своими мыслями, теориями или вопросами с сообществом...';

  @override
  String get reklamYonetimiAciklama =>
      'Настройте рекламные и спонсорские места на сайте.';

  @override
  String get toplulukKurallari => 'Правила сообщества';

  @override
  String get hikayeHakkinda => 'О истории';

  @override
  String get bannerAciklama => 'Описание баннера';

  @override
  String get bannerGorselUrl => 'URL-адрес изображения баннера';

  @override
  String get direktMesajlar => 'Прямые сообщения';

  @override
  String get kesfet => 'Исследуйте';

  @override
  String get birSohbetSecin => 'Выберите чат';

  @override
  String get pulseSixtyLanguagesLiterature => 'Литература на 60 языках';

  @override
  String get pulseAudioStoriesAndNarration => 'Аудиоистории и озвучка';

  @override
  String get pulseInteractiveAndCoAuthored => 'Интерактив и соавторство';

  @override
  String get pulseWriterAndReaderClubs => 'Клубы авторов и читателей';

  @override
  String get appleSignInAdminTitle => 'Вход с помощью Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Показать или скрыть вход с помощью Apple для веб и мобильных пользователей.';

  @override
  String get secureAuthNote =>
      'Безопасный и зашифрованный вход • Ваша конфиденциальность защищена';

  @override
  String get kitapKulubu => 'Книжный клуб';

  @override
  String get yazarlikTavsiyeleri => 'Советы писателям';

  @override
  String get karakterAnalizi => 'Анализ персонажей';

  @override
  String get evrenTasarimi => 'Создание миров';

  @override
  String get sesliHikayeler => 'Аудиоистории';

  @override
  String get codexUyesi => 'Участник Codex';

  @override
  String get tartisma => 'Обсуждение';

  @override
  String get tumAkis => 'Все ленты';

  @override
  String get populerVeTrend => 'Популярное и тренды';

  @override
  String get benimBasliklarim => 'Мои темы';

  @override
  String get okur => 'Читатель';

  @override
  String get anladim => 'ПОНЯТНО';

  @override
  String get baglantiyiKopyala => 'Скопировать ссылку';

  @override
  String get tartisBaglantiKopyalandi =>
      'Ссылка на обсуждение скопирована в буфер обмена!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Вы уверены, что хотите удалить этот комментарий?';

  @override
  String get yorumuSil => 'Удалить комментарий';

  @override
  String get userProfileNotFoundDesc =>
      'Профиль пользователя не существует или был удален.';

  @override
  String get accountDeleted => 'Аккаунт удален';

  @override
  String get accountDeletedDesc =>
      'Этот пользователь удалил свою учетную запись или она больше не активна.';

  @override
  String get yazaraAboneOl => 'Подписаться на автора';

  @override
  String get jetonPaketleri => 'Пакеты монет';

  @override
  String get codyBaglantisiKopyalandi =>
      'Ссылка Cody\'s скопирована в буфер обмена!';

  @override
  String get seckinIcerik => 'Премиум-контент';

  @override
  String get yazarProfilineGit => 'ПЕРЕЙТИ В ПРОФИЛЬ';

  @override
  String get kayitliKitaplar => 'Сохраненные истории';

  @override
  String get kutuphanemdeAraHint => 'Поиск в библиотеке (название, автор)...';

  @override
  String get sonEklenenler => 'Недавно добавленные';

  @override
  String get sonOkunanlar => 'Недавно прочитанные';

  @override
  String get dilVeBolge => 'Язык и регион';

  @override
  String get gorselIipucu => 'Совет по изображению';

  @override
  String get galeriyiAc => 'Открыть галерею';

  @override
  String get versiyon => 'Версия';

  @override
  String get bugunKatildin => 'Присоединился сегодня';

  @override
  String get bugunKatildi => 'Присоединился сегодня';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'У вас пока нет подписок на авторов.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Вы можете подписаться на любимых авторов, чтобы поддержать их.';

  @override
  String get toplamAbonelik => 'Всего подписок';

  @override
  String get sizeOzelAvantajlar => 'Ваши эксклюзивные преимущества:';

  @override
  String get bolumOkundu => 'глав прочитано';

  @override
  String get kararSorusu => 'Вопрос для решения';

  @override
  String get kararSorusuOrnek => 'напр., Должна ли Сара открыть дверь?';

  @override
  String get henuzAbonenizBulunmuyor => 'У вас пока нет подписчиков.';

  @override
  String get satinAlAction => 'КУПИТЬ';

  @override
  String get tumunuSatinAl => 'Купить все главы';

  @override
  String get tumBolumleriTekSeferdeAc => 'Разблокировать все главы разом';

  @override
  String get tumBolumlerAcildi => 'Все главы разблокированы! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Цены успешно обновлены! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Настройте цены на главы и пакетную разблокировку';

  @override
  String get yetersizBakiyeHata => 'Недостаточно средств или произошла ошибка.';

  @override
  String get readAction => 'Читать';

  @override
  String get inceleAction => 'Смотреть';

  @override
  String get yeniListeOlustur => 'Создать новый список';

  @override
  String get koleksiyonOlusturuldu => 'Коллекция создана!';

  @override
  String get listeyiSil => 'Удалить список';

  @override
  String get listeSilindi => 'Список удален.';

  @override
  String get inLibrary => 'В библиотеке';

  @override
  String get addToLibrary => 'Добавить в библиотеку';

  @override
  String get harikaExclamation => 'Отлично!';

  @override
  String get abonelereSunulanAvantajlar => 'Преимущества для подписчиков:';

  @override
  String get toplamAbone => 'Всего подписчиков';

  @override
  String get communityNewsHeadline => 'Пульс сообщества';

  @override
  String get communityLiveBadge => 'В ЭФИРЕ';

  @override
  String communityUserJoined(String name) {
    return '$name присоединился к Codex! Добро пожаловать! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name опубликовал(а) свою первую книгу: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name опубликовал(а) новую историю: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» сейчас в тренде! 🔥';
  }

  @override
  String get communityJustNow => 'Только что';

  @override
  String get communityViewAction => 'Посмотреть';

  @override
  String get differentExperiences => 'Уникальный Опыт';

  @override
  String get interactiveStoriesTitle => 'Интерактивные Истории';

  @override
  String get interactiveStoriesSubtitle => 'Определяйте финал своими решениями';

  @override
  String get interactiveStoriesBadge => 'Ваш Выбор';

  @override
  String get duetStoriesTitle => 'Дуэт-Истории';

  @override
  String get duetStoriesSubtitle => 'Два автора, одна легенда';

  @override
  String get duetStoriesBadge => 'Соавторство';

  @override
  String dailyReadingStreak(int count) {
    return '$count-дневная серия чтения';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'Сегодня прочитано $current/$target мин • Отлично!';
  }

  @override
  String get dailyQuoteTitle => 'ЦИТАТА ДНЯ';

  @override
  String get quoteSampleText =>
      '«Слова подобны звёздам на небе: поодиночке они светят, но вместе создают вселенную.»';

  @override
  String get quoteAuthor => 'Литературный клуб Codex';

  @override
  String get quoteStory => 'Шёпот звёзд';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Посмотрите профиль $name (@$username) на Codex:\n$url';
  }

  @override
  String get channelTitle => 'Канал';

  @override
  String monthlySupportCoins(int price) {
    return 'Ежемесячная поддержка: $price монет Codex';
  }

  @override
  String get confirmUpper => 'ПОДТВЕРДИТЬ';

  @override
  String get newReadingListTitle => 'Новый список для чтения';

  @override
  String get enterListNameHint => 'Введите название списка...';

  @override
  String get addFirstBoardPhoto => 'Добавьте первое фото на доску';

  @override
  String get codysTeasersTitle => 'ТИЗЕРЫ CODYS';

  @override
  String get followingStatus => 'Вы подписаны';

  @override
  String get followAction => 'Подписаться';

  @override
  String get ratingUpper => 'РЕЙТИНГ';

  @override
  String get savedUpper => 'СОХРАНЕНО';

  @override
  String get authorsNoteUpper => 'ПРИМЕЧАНИЕ АВТОРА';

  @override
  String get showLess => 'Показать меньше';

  @override
  String get readMore => 'Читать дальше';

  @override
  String charactersCountNoun(int count) {
    return '$count персонажей';
  }

  @override
  String get vibeDarkAtmosphere => 'Мрачная атмосфера';

  @override
  String get vibeTimeTravel => 'Путешествие во времени';

  @override
  String get vibeEmotionalDepth => 'Эмоциональная глубина';

  @override
  String get vibeMysteryIntrigue => 'Тайна и интрига';

  @override
  String get vibeFastPaced => 'Быстрый темп';

  @override
  String get vibeEpicMagic => 'Эпическая магия';

  @override
  String get vibeImmersiveStory => 'Захватывающее повествование';

  @override
  String get vibeUniqueWorld => 'Уникальный мир';

  @override
  String get storyVibesUpper => 'АТМОСФЕРА ИСТОРИИ';

  @override
  String get characterThoughtsUpper => 'МЫСЛИ ПЕРСОНАЖА';

  @override
  String get tableOfContentsUpper => 'СОДЕРЖАНИЕ';

  @override
  String get searchChaptersTooltip => 'Поиск по главам';

  @override
  String get sortNewestFirst => 'Сначала новые';

  @override
  String get sortOldestFirst => 'Сначала старые';

  @override
  String get searchChapterHint => 'Поиск по названию или номеру главы...';

  @override
  String get noMatchingChapters => 'Совпадающих глав не найдено';

  @override
  String get audioUpper => 'АУДИО';

  @override
  String get nextUpper => 'СЛЕДУЮЩИЙ';

  @override
  String readingTimeRemaining(int minutes) {
    return 'Осталось $minutes мин чтения';
  }

  @override
  String get bookCompletedMessage => 'Книга завершена! 🎉';

  @override
  String get readingProgressUpper => 'ПРОГРЕСС ЧТЕНИЯ';

  @override
  String reviewsCount(int count) {
    return '$count отзывов';
  }

  @override
  String get rateAndReview => 'Оценить и оставить отзыв';

  @override
  String get rateAndReviewUpper => 'ОЦЕНИТЬ';

  @override
  String get rateAndReviewDesc =>
      'Поделитесь своими мыслями об истории с читателями.';

  @override
  String get writeReviewHint => 'Напишите ваш отзыв здесь...';

  @override
  String get reviewSharedSuccess => 'Отзыв успешно опубликован!';

  @override
  String get submitReviewUpper => 'ОТПРАВИТЬ ОТЗЫВ';

  @override
  String get reReadUpper => 'ЧИТАТЬ СНОВА';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'ПРОДОЛЖИТЬ С ГЛ. $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'Читатели также читают';

  @override
  String angelInvestorSuccess(String title) {
    return 'Поздравляем! Вы стали официальным бизнес-ангелом истории $title!';
  }

  @override
  String get angelInvestorFailed =>
      'Спонсорство не завершено. Возможно, недостаточно средств на балансе.';

  @override
  String get tierGold => 'Золото';

  @override
  String get perkPatronWall =>
      'Постоянное имя на \'Стене патронов\' на странице истории';

  @override
  String get perkSecretEpilogue =>
      'Доступ к эксклюзивному \'Секретному эпилогу / За кулисами\' от автора';

  @override
  String get perkPatronBadge =>
      'Эксклюзивный значок патрона, сияющий в комментариях и профиле';

  @override
  String becomePatronWithCoins(int coins) {
    return 'Стать патроном за $coins монет Codex';
  }

  @override
  String get exploreSubtitle =>
      'Откройте для себя истории, вселенные и авторов';

  @override
  String get popularGenres => 'Популярные жанры';

  @override
  String get genresCountSuffix => 'Жанры';

  @override
  String get curatedBadge => 'Выбор редакции';

  @override
  String get topTenBadge => 'ТОП 10';

  @override
  String get trendingRankBadge => 'В ТРЕНДЕ';

  @override
  String get storyCountUnit => 'работ';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Новинки';

  @override
  String get popularAuthors => 'Популярные авторы';

  @override
  String get anonymousUser => 'Аноним';

  @override
  String get newBadge => 'НОВОЕ';

  @override
  String get chapterDecisionPoll => 'ОПРОС РЕШЕНИЯ В КОНЦЕ ГЛАВЫ';

  @override
  String get pollClosed => 'Завершён';

  @override
  String pollSubtitleDesc(int count) {
    return 'Автор может продолжить следующую главу на основе голосов • $count голосов';
  }

  @override
  String pollVoteCount(int count) {
    return '$count голосов';
  }

  @override
  String get endOfChapterPollTitle => 'Опрос решения в конце главы';

  @override
  String get addEndOfChapterPoll => 'Добавить опрос в конце главы';

  @override
  String get endOfChapterPollDesc =>
      'Читатели могут голосовать за развитие сюжета или прогнозы в конце главы.';

  @override
  String get updateChapterAndPollDesc =>
      'Обновить изменения и настройки опроса.';

  @override
  String get pollBadge => 'Опрос';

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
