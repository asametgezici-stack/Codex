// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => '法典';

  @override
  String get codyTitle => '科迪的';

  @override
  String get codySubtitle => '滑动查找新故事';

  @override
  String get publish => '发布';

  @override
  String get selectStoryOptional => '1. 选择故事（可选）';

  @override
  String get noStoryNeeded => '您不必将您的帖子链接到故事。';

  @override
  String get independentPost => '独立邮报';

  @override
  String get selectColor => '选择颜色';

  @override
  String get sendMessage => '作为消息发送';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\n我在 Codex 应用程序上发现了这个伟大的科迪！ ✨\n立即下载：play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => '创建科迪';

  @override
  String get livePreview => '实时预览';

  @override
  String get quoteHint => '在这里写下引人注目的引言......';

  @override
  String get gradientPresets => '渐变预设';

  @override
  String get codySuccess => '科迪添加成功！ 🎉';

  @override
  String get codyEmpty => '还没有科迪斯。';

  @override
  String get saved => '已保存';

  @override
  String get savedTeasersSubtitle => '您保存的帖子';

  @override
  String get noSavedTeasers => '您尚未保存任何帖子。';

  @override
  String get readingList => '阅读清单';

  @override
  String get premiumMembership => '高级会员资格';

  @override
  String get premiumBenefit => '无限阅读和写作';

  @override
  String get readingHistory => '读历史';

  @override
  String get coinStore => '钱币店';

  @override
  String get dayMode => '日间模式';

  @override
  String get nightMode => '夜间模式';

  @override
  String get helpSupport => '帮助与支持';

  @override
  String get shareApp => '分享应用程序';

  @override
  String get viewProfile => '查看个人资料';

  @override
  String get shareAppText =>
      'Codex - 故事阅读和写作平台\n\n发现数以千计的故事，写出你自己的故事！\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => '发现';

  @override
  String get noDiscoverContent => '尚无内容可发现。';

  @override
  String sharedTeaser(String title) {
    return '共享科迪：$title';
  }

  @override
  String sentTo(String name) {
    return '发送至 $name';
  }

  @override
  String get sendToFriend => '发送给朋友';

  @override
  String get searchFriend => '寻找朋友...';

  @override
  String get ok => '确定';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String error(String errorMessage) {
    return '错误: $errorMessage';
  }

  @override
  String get loading => '加载中...';

  @override
  String get trendingStories => '热门故事 🔥';

  @override
  String get bestOfWeek => '本周最佳';

  @override
  String get bestOfWeekDesc => '本周阅读量最高的故事';

  @override
  String get hiddenGems => '宝藏故事';

  @override
  String get hiddenGemsDesc => '等待被发掘的杰作';

  @override
  String get shortAndSweet => '短小精悍';

  @override
  String get shortAndSweetDesc => '一口气就能读完的故事';

  @override
  String get featuredCollections => '精选合集';

  @override
  String get freshAuthors => '新锐作者 🌟';

  @override
  String get waitingToBeDiscovered => '待发掘 💎';

  @override
  String get whatsYourMood => '现在是什么心情？';

  @override
  String get moodSad => '忧伤';

  @override
  String get moodExciting => '刺激';

  @override
  String get moodRomantic => '浪漫';

  @override
  String get moodScary => '恐怖';

  @override
  String get moodRelaxing => '放松';

  @override
  String get moodMysterious => '神秘';

  @override
  String get moodFunny => '幽默';

  @override
  String get processing => '处理中...';

  @override
  String get save => '保存';

  @override
  String get update => '更新';

  @override
  String get add => '添加';

  @override
  String get close => '关闭';

  @override
  String get send => '发送';

  @override
  String get share => '分享';

  @override
  String get message => '信息';

  @override
  String get linkCopied => '链接已复制到剪贴板';

  @override
  String get edit => '编辑';

  @override
  String get remove => '移除';

  @override
  String get unknown => '未知';

  @override
  String get status => '状态';

  @override
  String get reject => '拒绝';

  @override
  String get pay => '支付';

  @override
  String get price => '价格';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get all => '全部';

  @override
  String loginFailed(String error) {
    return '登录失败: $error';
  }

  @override
  String generalError(String message) {
    return '通用错误: $message';
  }

  @override
  String get googleUser => 'Google 用户';

  @override
  String get defaultBioReader => '你好，我是一名为新读者！';

  @override
  String get defaultBioWriter => '你好，我是一名为新作者！';

  @override
  String get fillAllFields => '请填写所有字段。';

  @override
  String get ageRestrictionError => '您必须年满 13 岁才能使用此应用。';

  @override
  String get unknownError => '发生错误，请重试。';

  @override
  String get login => '登录';

  @override
  String get signup => '注册';

  @override
  String get email => '电子邮件';

  @override
  String get invalidEmail => '请输入有效的电子邮件地址。';

  @override
  String get username => '用户名';

  @override
  String get usernameHint => '例如: bookworm';

  @override
  String get usernameLengthError => '至少 4 个字符。';

  @override
  String get usernameSpaceError => '不能包含空格。';

  @override
  String get password => '密码';

  @override
  String get passwordLengthError => '至少 6 个字符。';

  @override
  String get gender => '性别';

  @override
  String get female => '女';

  @override
  String get male => '男';

  @override
  String get preferNotToSay => '不愿透露';

  @override
  String get birthDate => '出生日期';

  @override
  String get select => '选择';

  @override
  String get or => '或';

  @override
  String get google => '谷歌';

  @override
  String get noAccountSignup => '还没有账号？点击注册';

  @override
  String get haveAccountLogin => '已有账号？点击登录';

  @override
  String get oneLastStep => '最后一步！🎉';

  @override
  String get completeInfoToContinue => '请完善您的信息以继续。';

  @override
  String get chooseUsername => '选择用户名';

  @override
  String get completeRegistration => '完成注册';

  @override
  String get loginNeededTitle => '需要登录';

  @override
  String get loginNeededSubtitle => '您需要登录才能执行此操作。';

  @override
  String get signInWithGoogle => '使用 Google 登录';

  @override
  String get signInWithApple => '使用 Apple 登录';

  @override
  String get otherLoginOptions => '其他登录选项';

  @override
  String get writerPortal => '作者后台';

  @override
  String get continuingStories => '连载中';

  @override
  String get completedStories => '已完结';

  @override
  String get saving => '保存中...';

  @override
  String get storyPublished => '故事已发布！';

  @override
  String get draftCreated => '草稿已创建！';

  @override
  String get writeNewStory => '写新故事';

  @override
  String get noCompletedStories => '未找到已完结故事。';

  @override
  String get noStoriesYet => '暂无故事。';

  @override
  String get untitled => '无标题';

  @override
  String get draft => '草稿';

  @override
  String get createNewStory => '创建新故事';

  @override
  String get create => '创建';

  @override
  String get selectCover => '选择封面';

  @override
  String get storyTitleLabel => '故事标题（主题）';

  @override
  String get categoriesLabel => '分类（仅选一个）';

  @override
  String get selectCategory => '选择分类';

  @override
  String get selectCategorySingle => '选择分类（仅限 1 个）';

  @override
  String get heroes => '主角';

  @override
  String get addCharacterName => '添加角色名称';

  @override
  String get targetAudience => '目标受众';

  @override
  String get adultLabel => '成人 (+18)';

  @override
  String get descriptionIntro => '描述 / 简介';

  @override
  String get writeIntroWithAI => '使用 AI 创作简介';

  @override
  String get summaryHint => '写一段吸引读者的简介或摘要...';

  @override
  String get addTagHint => '添加标签（按 Enter）';

  @override
  String get copyrights => '版权';

  @override
  String get copyrightType => '版权类型';

  @override
  String get allRightsReserved => '保留所有权利';

  @override
  String get allRightsReservedDesc => '作者拥有本作品的所有权利。未经许可，不得复制其中任何部分。';

  @override
  String get publicDomain => '公共领域';

  @override
  String get publicDomainDesc => '本作品不受版权限制。任何人都可以使用、修改和分发它。';

  @override
  String get creativeCommonsAttribution => '知识共享（归属）';

  @override
  String get creativeCommonsAttributionDesc => '其他人只要给予作者适当的认可，就可以分享和改编本作品。';

  @override
  String get creativeCommonsNonCommercial => '知识共享（非商业）';

  @override
  String get creativeCommonsNonCommercialDesc => '其他人只能出于非商业目的分享和改编本作品，并注明出处。';

  @override
  String get copyrightAccept => '我已阅读版权规则并确认我的故事为原创。';

  @override
  String get aiRequirementWarning => '请先输入标题、分类和至少一个角色以使用 AI。';

  @override
  String get aiGenerating => 'AI 正在创作故事简介... 🤖';

  @override
  String get introCreated => '简介已生成！✨';

  @override
  String get aiNoResponse => 'AI 未能响应。';

  @override
  String get draftManagement => '草稿管理';

  @override
  String get published => '已发布';

  @override
  String get completed => '已完结';

  @override
  String get storyCompletedMsg =>
      '故事将被标记为“已完结”。\n这意味着故事已结束，不会再有新章节。\n\n故事将移至“已完结”选项卡。';

  @override
  String get storyContinuingMsg => '故事将重新标记为“连载中”并移至“连载中”选项卡。';

  @override
  String get completeStoryQuestion => '完结故事？';

  @override
  String get continueStoryQuestion => '继续连载？';

  @override
  String get storyCompletedSuccess => '故事已完结！🎉';

  @override
  String get storyReactivated => '故事已重新激活。';

  @override
  String get editStoryDetails => '编辑故事详情';

  @override
  String get isStoryPaidQuestion => '此故事是否为付费内容？';

  @override
  String get publishing => '发布中...';

  @override
  String get storyPublishedSuccess => '故事发布成功！';

  @override
  String get chapterUpdated => '章节已更新！';

  @override
  String get chapterAdded => '章节已添加';

  @override
  String get wordCountBonus => '🌟 超过 1000 字！获得奖励积分。';

  @override
  String get chapterDeleted => '章节已删除。';

  @override
  String get deleteStoryQuestion => '删除故事？';

  @override
  String get deleteStoryWarning =>
      '此操作不可撤销。\n\n- 故事将从数据库中删除。\n- 所有章节将被删除。\n- 将从读者的书架中移除。\n\n你确定吗？';

  @override
  String get yesDelete => '是的，删除';

  @override
  String get generalStats => '数据统计';

  @override
  String get totalWords => '总字数';

  @override
  String get totalComments => '总评论数';

  @override
  String get totalLikes => '总点赞数';

  @override
  String get readDuration => '阅读时长';

  @override
  String get chapterInteractionAnalysis => '章节互动分析';

  @override
  String get mostRatedChapter => '评分最高章节';

  @override
  String get mostCommentedChapter => '评论最多章节';

  @override
  String get scopeAnalysis => '内容分析';

  @override
  String get longestChapter => '最长章节';

  @override
  String get shortestChapter => '最短章节';

  @override
  String get noData => '暂无数据';

  @override
  String get noChaptersAdded => '尚未添加任何章节。';

  @override
  String get scheduled => '已预约';

  @override
  String get publishToAddChapters => '请先发布故事后再添加章节。';

  @override
  String get writeNewChapter => '写新章节';

  @override
  String get untitledChapter => '无标题章节';

  @override
  String get editorLoadError => '编辑器加载失败';

  @override
  String get chapterUpper => '章节';

  @override
  String get aiWriterAssistant => '✨ AI 写作助手';

  @override
  String get continueStory => '续写故事';

  @override
  String get aiContinueDesc => '分析前文并继续创作。';

  @override
  String get createDraftScene => '创建草稿 / 场景';

  @override
  String get aiDraftDesc => '根据主题和角色生成场景。';

  @override
  String get fixGrammar => '纠正语法和表达';

  @override
  String get aiFixDesc => '优化现有文本。';

  @override
  String get sceneCreator => '场景生成器';

  @override
  String get sceneTopic => '场景主题 / 事件';

  @override
  String get sceneTopicHint => '例如：阿默特发现了一个旧箱子...';

  @override
  String get sceneCharacters => '场景中的角色';

  @override
  String get sceneCharactersHint => '例如：阿默特，艾谢...';

  @override
  String get aiReadingHistory => '正在阅读前文并继续... 📖';

  @override
  String get storyContinued => '故事已续写！✨';

  @override
  String get turkish => '土耳其语';

  @override
  String get english => '英语';

  @override
  String get russian => '俄语';

  @override
  String get german => '德语';

  @override
  String get french => '法语';

  @override
  String get spanish => '西班牙语';

  @override
  String get italian => '意大利语';

  @override
  String get aiThinking => 'AI 思考中... 🤖';

  @override
  String get added => '已添加';

  @override
  String get aiResults => 'AI 结果';

  @override
  String get publishingOptions => '发布选项';

  @override
  String get publishNow => '立即发布';

  @override
  String get publishNowDesc => '章节将立即对读者可见。';

  @override
  String get schedulePublish => '定时发布';

  @override
  String get schedulePublishDesc => '选择发布的日期和时间。';

  @override
  String get selectDate => '选择日期';

  @override
  String get deleteChapter => '删除章节';

  @override
  String get deleteChapterConfirm => '此章节将被永久删除。你确定吗？';

  @override
  String get draftSaved => '草稿已保存。';

  @override
  String get editChapter => '编辑章节';

  @override
  String get newChapter => '新章节';

  @override
  String get chapterTitleLabel => '章节标题';

  @override
  String wordCount(int count) {
    return '字数: $count';
  }

  @override
  String get attention => '注意！';

  @override
  String get seederWarning => '此操作将向数据库添加 50 个用户和数百个故事。是否继续？';

  @override
  String get seederSuccess => '测试数据创建成功！';

  @override
  String get fixingData => '正在修复数据... 请稍候。';

  @override
  String get dataFixed => '数据修复成功！现在可以进行搜索了。';

  @override
  String get logoUpdated => 'Logo 已更新！';

  @override
  String get logoReset => '已恢复默认 Logo。';

  @override
  String get paymentSuccess => '支付成功。';

  @override
  String get requestRejected => '请求已被拒绝';

  @override
  String get userVerified => '用户已验证！已授予蓝标认证。';

  @override
  String get featuredLimitError => '橱窗中最多只能放置 5 本书。';

  @override
  String get addedToFeatured => '书籍已添加至橱窗！';

  @override
  String get removedFromFeatured => '书籍已从橱窗移除！';

  @override
  String get addNewPackage => '添加新礼包';

  @override
  String get editPackage => '编辑礼包';

  @override
  String get coinAmountHint => '金币数量 (例: 100)';

  @override
  String get priceHint => '价格 (TL) (例: 39.99)';

  @override
  String get deleteConfirmation => '删除确认';

  @override
  String get packageDeleteWarning => '此礼包将从商店中移除。';

  @override
  String get adminPanel => '管理员面板';

  @override
  String get dashboard => '总览';

  @override
  String get sales => '销售';

  @override
  String get payments => '支付';

  @override
  String get approvals => '审核';

  @override
  String get store => '商店';

  @override
  String get showcase => '橱窗';

  @override
  String get settings => '设置';

  @override
  String get generalStatus => '运行状态';

  @override
  String get totalRevenue => '总收入';

  @override
  String get totalExpense => '总支出';

  @override
  String get netProfit => '净利润 (金库)';

  @override
  String get totalSales => '总销量';

  @override
  String get paidRequests => '已支付申请';

  @override
  String get databaseTools => '数据库工具';

  @override
  String get createTestData => '创建测试数据 (50 用户)';

  @override
  String get fixData => '修复现有数据 (添加关键词)';

  @override
  String get searchNameOrEmail => '搜索姓名或电子邮件';

  @override
  String get noRecordFound => '未找到记录。';

  @override
  String get noRequests => '无申请。';

  @override
  String get noPendingRequests => '无待处理申请。';

  @override
  String get noEmail => '无电子邮件';

  @override
  String get noPackagesAdd => '暂无礼包，点击 (+) 添加';

  @override
  String get codexCoin => 'CODEX 金币';

  @override
  String get searchBookTitle => '搜索书名...';

  @override
  String get bookNotFound => '未找到书籍。';

  @override
  String showcaseNumber(int number) {
    return '橱窗编号: $number';
  }

  @override
  String get addToShowcase => '放入橱窗';

  @override
  String get full5of5 => '已满 (5/5)';

  @override
  String get appearanceLogo => '外观与 Logo';

  @override
  String get currentLogo => '当前 Logo';

  @override
  String get uploadLogo => '上传 Logo';

  @override
  String get resetToDefault => '恢复默认';

  @override
  String logoSize(int size) {
    return 'Logo 大小: ${size}px';
  }

  @override
  String get themeColors => '主题颜色';

  @override
  String get primaryColor => '主色调';

  @override
  String get backgroundColor => '背景颜色';

  @override
  String get pickColor => '拾取颜色';

  @override
  String get editorsChoice => '编辑推荐';

  @override
  String get readNow => '立即阅读';

  @override
  String get storiesOfTheDay => '每日推荐故事 📅';

  @override
  String get completedStoriesSection => '完结故事 ✅';

  @override
  String get codexPicks => 'Codex 为您精选 ✨';

  @override
  String get immersiveStories => '沉浸式阅读，爱不释手 😲';

  @override
  String get codexOriginals => 'Codex 原创';

  @override
  String get popularTrend => '人气排行 & 趋势';

  @override
  String get browseCategories => '浏览分类';

  @override
  String get homeTab => '首页';

  @override
  String get exploreTab => '发现';

  @override
  String get writeTab => '创作';

  @override
  String get libraryTab => '书架';

  @override
  String get profileTab => '个人';

  @override
  String get codexAiEnabled => 'CODEX AI 已启用';

  @override
  String get aiRequirementTitle => '💡 系统要求';

  @override
  String get aiRequirementBody =>
      'Codex AI 是一种高性能智能，可实现与故事角色的实时交互。为了获得最佳体验，我们建议以下规格：';

  @override
  String get aiWarningRisk => '⚠️ 警告：低于要求的设备可能会出现延迟或意外崩溃。';

  @override
  String get aiMinRam => '• 最低 4GB RAM（建议 6GB+）';

  @override
  String get aiGpuRequired => '• 支持 OpenCL 的 GPU';

  @override
  String get startAiChat => '开始 AI 聊天';

  @override
  String get writersOfWeek => '本周作者';

  @override
  String get mostActive => '最活跃作者';

  @override
  String get continueReading => '继续阅读';

  @override
  String get whereYouLeftOff => '上次读到这里';

  @override
  String get noStories => '暂无故事。';

  @override
  String get writersFlow => '本周作者动态';

  @override
  String get storyDownloading => '正在下载故事...';

  @override
  String get downloadComplete => '下载完成！';

  @override
  String get deleteConfirmationTitle => '确认删除？';

  @override
  String get deleteConfirmationBody => '此故事将从您的设备中删除，无法离线阅读。';

  @override
  String get downloadsDeleted => '下载内容已删除。';

  @override
  String get addedToLibrary => '已添加至书架！';

  @override
  String get removedFromLibrary => '已从书架移除。';

  @override
  String get offlineWarning => '没有网络连接且故事未下载。';

  @override
  String get offlineSelectChapter => '离线模式：请从列表中选择章节。';

  @override
  String get noChapters => '暂无章节。';

  @override
  String get chapter => '章节';

  @override
  String get chapters => '章节列表';

  @override
  String get chapterNotDownloaded => '此章节尚未下载！';

  @override
  String get lockedChapter => '锁定章节';

  @override
  String get lockedContentWarning => '此章节为 Codex 原创内容。您需要解锁后才能阅读。';

  @override
  String get unlock => '解锁';

  @override
  String get unlockCost => '价格: 5 金币';

  @override
  String get chapterUnlockedEnjoy => '已解锁！祝阅读愉快。';

  @override
  String get insufficientCoins => '金币不足';

  @override
  String get insufficientCoinsBody => '您的钱包余额不足。要前往商店吗？';

  @override
  String get goToStore => '前往商店';

  @override
  String get tipSent => '赏金已发送！';

  @override
  String get supportAuthor => '支持作者';

  @override
  String get supportAuthorBody => '如果您喜欢这个故事，可以向作者赠送金币以示感谢。';

  @override
  String get likes => '点赞';

  @override
  String get comments => '评论';

  @override
  String get views => '浏览';

  @override
  String get readingTime => '阅读时长';

  @override
  String get offlineMode => '离线模式';

  @override
  String get storyDownloadedOfflineMsg => '此故事已下载，可以开始阅读。';

  @override
  String get deleteOfflineData => '删除故事 (离线数据)';

  @override
  String get noInternetOrStoryNotFound => '无网络或找不到故事。';

  @override
  String get author => '作者';

  @override
  String get noSummary => '暂无简介。';

  @override
  String get summary => '描述';

  @override
  String get characters => '角色';

  @override
  String get adultWarning => '成人内容 (+18)';

  @override
  String get general => '常规';

  @override
  String get copyrightUnknown => '版权未明';

  @override
  String get startReading => '开始阅读';

  @override
  String get youMayAlsoLike => '您可能还会喜欢';

  @override
  String get cost5Coins => '价格: 5 金币';

  @override
  String get chapterUnlockedMsg => '已解锁！祝阅读愉快。';

  @override
  String get tipSentMsg => '赏金已发送！';

  @override
  String get downloadCompleteMsg => '下载完成！';

  @override
  String get insufficientBalance => '余额不足';

  @override
  String get tipSentSuccess => '赏金发送成功！🎉';

  @override
  String get chapterLockedTitle => '此章节已锁定';

  @override
  String get chapterLockedDesc => '此章节属于 Codex 原创系列，需解锁后阅读。';

  @override
  String get unlockWith5Coins => '使用 5 金币解锁';

  @override
  String get addInlineComment => '添加行间评论';

  @override
  String get commentedText => '被点评文本:';

  @override
  String get yourComment => '您的评论:';

  @override
  String get writeYourOpinion => '写下您的看法...';

  @override
  String get saveComment => '保存评论';

  @override
  String get inlineCommentSaved => '行间评论已保存！';

  @override
  String get chapterComments => '章节评论';

  @override
  String get inlineComments => '行间评论';

  @override
  String get beFirstToComment => '抢个沙发吧！';

  @override
  String get noInlineComments => '暂无行间评论。选中文字并点击评论按钮来添加！';

  @override
  String get writeChapterComment => '写下章节评论...';

  @override
  String get commentSent => '评论已发送！';

  @override
  String get appearanceSettings => '外观设置';

  @override
  String get theme => '主题';

  @override
  String get dayTheme => '日间';

  @override
  String get sepiaTheme => '护眼';

  @override
  String get nightTheme => '夜间';

  @override
  String get fontSize => '字体大小';

  @override
  String get fontType => '字体类型';

  @override
  String get defaultFont => '默认';

  @override
  String get serifFont => '衬线体';

  @override
  String get monospaceFont => '等宽体';

  @override
  String get supportWriterTitle => '支持作者 🎁';

  @override
  String get supportWriterDesc => '您可以赠送金币来感谢作者。';

  @override
  String get editProfile => '编辑个人资料';

  @override
  String get setProfilePic => '设置头像';

  @override
  String get setCoverPic => '设置封面图';

  @override
  String get usernameError => '用户名至少 4 个字符且不能包含空格。';

  @override
  String get basicInfo => '基本信息';

  @override
  String get displayName => '显示名称';

  @override
  String get usernameLabel => '用户名';

  @override
  String get bioLabel => '个人简介';

  @override
  String get details => '详情';

  @override
  String get location => '位置';

  @override
  String get birthDateLabel => '出生日期';

  @override
  String get writingStyle => '写作风格';

  @override
  String get website => '个人网站';

  @override
  String get favGenre => '最爱类型';

  @override
  String get updateFullStory => '更新整个故事';

  @override
  String get updated => '已更新！';

  @override
  String get writerWallet => '作者钱包 💰';

  @override
  String get pleaseLogin => '请先登录。';

  @override
  String get walletNotFound => '未找到钱包数据。';

  @override
  String get activateWallet => '激活钱包';

  @override
  String get totalEarnings => '总计酬金';

  @override
  String get earned => '已赚取';

  @override
  String get commission => '手续费';

  @override
  String get net => '净收益';

  @override
  String get withdrawMoney => '提现';

  @override
  String get lastTransactions => '最近交易';

  @override
  String get noTransactions => '暂无交易记录。';

  @override
  String get boughtChapter => '购买了一个章节';

  @override
  String get withdrawalRequest => '提现申请';

  @override
  String withdrawableAmount(double amount) {
    return '可提现金额: $amount ₺';
  }

  @override
  String get fullName => '姓名';

  @override
  String get iban => '国际银行账号';

  @override
  String get amountTL => '金额 (TL)';

  @override
  String get submitRequest => '提交申请';

  @override
  String get requestReceived => '提现申请已收到！';

  @override
  String get newFollower => '新粉丝 🎉';

  @override
  String get startedFollowingYou => '开始关注你了！';

  @override
  String get unfollow => '取消关注';

  @override
  String get follow => '关注';

  @override
  String get weeklyRank => '每周排行';

  @override
  String youAreRanked(int rank) {
    return '你排名第 $rank';
  }

  @override
  String get readingStats => '阅读统计';

  @override
  String get words => '字数';

  @override
  String get books => '书籍';

  @override
  String get points => '积分';

  @override
  String get streak => '连续登录';

  @override
  String get badgeCollection => '徽章馆';

  @override
  String get favGenres => '喜欢的类型';

  @override
  String get viewTable => '查看表格';

  @override
  String get stories => '故事';

  @override
  String get boards => '动态墙';

  @override
  String get achievements => '成就';

  @override
  String get about => '关于';

  @override
  String get addNewPhoto => '添加新照片';

  @override
  String get uploading => '上传中...';

  @override
  String get boardEmpty => '墙上空空如也';

  @override
  String get sharePhoto => '分享照片';

  @override
  String get writeDescription => '写下描述...';

  @override
  String get fastUploadStarted => '快速上传已开始...';

  @override
  String get success => '成功！';

  @override
  String get deletePhotoWarning => '这张照片将从您的动态墙中永久删除。';

  @override
  String get photoDeleted => '照片已删除。';

  @override
  String get wordHunter => '文字猎人';

  @override
  String get chapterBeast => '章节狂人';

  @override
  String get masterWriter => '写作大师';

  @override
  String get wordWizard => '词汇向导';

  @override
  String get commentator => '评论家';

  @override
  String get critic => '评论员';

  @override
  String get phenomenon => '人气王';

  @override
  String get explorer => '探险家';

  @override
  String get streakCatcher => '全勤达人';

  @override
  String get librarian => '图书馆管理员';

  @override
  String noStoriesInCat(String category) {
    return '“$category”分类下暂无故事。';
  }

  @override
  String get messages => '消息';

  @override
  String get noMessagesYet => '您还没有消息。';

  @override
  String get searchUser => '搜索用户...';

  @override
  String get userNotFound => '未找到用户';

  @override
  String get noChatHistory => '暂无消息，打个招呼吧！👋';

  @override
  String get photoMessage => '📷 照片';

  @override
  String get writeMessage => '写消息...';

  @override
  String get rooms => '聊天室';

  @override
  String get pinnedMessages => '置顶消息';

  @override
  String slowModeHint(int count) {
    return '慢速模式 ($count秒)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '在 # $roomName 发送消息';
  }

  @override
  String get searchMessagesHint => '搜索消息...';

  @override
  String get channelType => '频道类型';

  @override
  String get generalChannel => '常规';

  @override
  String get announcementChannel => '公告 (仅管理员可发)';

  @override
  String get onlyAdminsCanPost => '此频道只有管理员可以发帖。';

  @override
  String get channelName => '频道名称';

  @override
  String get readingBuddy => '书友';

  @override
  String get matchModeClosed => '匹配模式已关闭';

  @override
  String get matchModeDesc => '开启匹配系统，结识和你读同样书的人。\n\n你的照片和感兴趣的内容将显示在卡片上。';

  @override
  String get startMatching => '开始匹配';

  @override
  String get whoAreYouLookingFor => '你在寻找谁？';

  @override
  String get everyone => '所有人';

  @override
  String get matchFound => '🔥 匹配成功！';

  @override
  String matchedWith(String name) {
    return '你与 $name 匹配成功！';
  }

  @override
  String get startChattingDesc => '现在可以在聊天界面开始对话了。';

  @override
  String get keepSwiping => '继续滑动';

  @override
  String get writeMessageBtn => '发消息';

  @override
  String get noOneLeft => '目前没有更多可匹配的人了。';

  @override
  String noOneInCat(String category) {
    return '$category 分类下未发现用户。';
  }

  @override
  String get resetHistoryRetry => '重置历史并重试';

  @override
  String get sameBookReason => '正在读同一本书 📖';

  @override
  String get commonInterestsReason => '共同兴趣爱好 🎭';

  @override
  String get discoverNewReason => '发现新书友 👋';

  @override
  String get myLibrary => '我的书架';

  @override
  String get downloads => '下载内容';

  @override
  String get libraryEmpty => '书架空了。\n从“发现”中添加新故事吧！';

  @override
  String get downloadsEmpty => '暂无下载的故事。\n您可以从故事详情页下载。';

  @override
  String get deletingAllNotifications => '正在删除所有通知...';

  @override
  String get noNotificationsToDelete => '已经没有可以删除的通知了。';

  @override
  String notificationsDeletedSuccess(int count) {
    return '成功删除了 $count 条通知。';
  }

  @override
  String deleteError(String error) {
    return '删除时出错: $error';
  }

  @override
  String get notifications => '通知';

  @override
  String get deleteAllConfirm => '全部删除';

  @override
  String get deleteAllWarning => '确定要删除所有通知吗？';

  @override
  String get profileInfoMissing => '个人资料信息缺失。通知记录出错。';

  @override
  String get noNotifications => '暂无通知。';

  @override
  String get newChapterPrefix => '新章节: ';

  @override
  String get newInlineCommentTitle => '新行间评论 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name 评论了您的内容。';
  }

  @override
  String get deleteAccountWarning =>
      '如果您在 30 天内重新登录，可以找回账号。\n30 天后，所有数据将被永久删除。';

  @override
  String get continueBtn => '继续';

  @override
  String get securityCheck => '安全检查';

  @override
  String get enterPasswordConfirm => '请输入密码以确认操作。';

  @override
  String get verificationRequest => '认证申请';

  @override
  String get verificationRequestDesc =>
      '确认您的账号是原创且有影响力的吗？\n\n提交后，管理员面板将生成一条申请记录。';

  @override
  String get submitApplication => '提交申请';

  @override
  String get applicationSent => '您的申请已成功提交！';

  @override
  String get verifiedAccount => '已认证账号';

  @override
  String get applicationUnderReview => '申请审核中';

  @override
  String get requestVerification => '申请认证';

  @override
  String get account => '账号';

  @override
  String get logout => '注销登录';

  @override
  String get codexStore => 'Codex 商店 💎';

  @override
  String get webPaymentNotSupported => '网页版暂不支持支付';

  @override
  String get useMobileForCoins => '请使用移动应用购买金币或观看广告。';

  @override
  String get paymentFailed => '支付失败。';

  @override
  String coinsLoadedSuccess(int amount) {
    return '成功！已充值 $amount 金币。';
  }

  @override
  String get freeCoin => '免费金币';

  @override
  String get watchAdEarnCoin => '观看广告，赚取 1 金币！';

  @override
  String get watch => '观看';

  @override
  String get googlePlayPackages => 'Google Play 礼包';

  @override
  String get appStorePackages => 'App Store 礼包';

  @override
  String get productNotFound => '找不到产品。';

  @override
  String get storeConnectionFailed => '无法连接到商店。';

  @override
  String get leaderboard => '排行榜 🏆';

  @override
  String get metricWord => '字数';

  @override
  String get metricRating => '评分';

  @override
  String get metricFollower => '粉丝';

  @override
  String shareImageText(String url) {
    return '在 Codex 应用中查看这张图片: $url';
  }

  @override
  String get ended => '完结';

  @override
  String get continueReadingBtn => '继续阅读';

  @override
  String get newMatchGreeting => '新匹配！打个招呼吧 👋';

  @override
  String get ongoing => '连载中';

  @override
  String get newStory => '新故事';

  @override
  String get categorySelectLabel => '分类选择';

  @override
  String get youngAdult => '青少年';

  @override
  String get newAdult => '职场新人';

  @override
  String get adult => '成人';

  @override
  String get createStoryTitle => '创建故事';

  @override
  String get createButton => '创建';

  @override
  String get coverSelect => '选择封面';

  @override
  String get pickCategory => '选择分类';

  @override
  String get addCharacterLabel => '添加角色';

  @override
  String get targetAudienceLabel => '目标受众';

  @override
  String get descriptionIntroLabel => '推介文案';

  @override
  String get aiIntroButton => 'AI 创作推介文';

  @override
  String get introHint => '向读者简单介绍一下您的故事...';

  @override
  String get addTagLabel => '添加标签';

  @override
  String get copyrightsLabel => '版权信息';

  @override
  String get copyrightTypeLabel => '版权类型';

  @override
  String get copyrightAcceptLabel => '我接受版权条款和规则。';

  @override
  String get searchHint => '搜索书籍、主题或标签...';

  @override
  String categorySearchHint(String categoryName) {
    return '在 $categoryName 分类中搜索...';
  }

  @override
  String get works => '作品';

  @override
  String get woman => '女';

  @override
  String get man => '男';

  @override
  String get startChatting => '开始聊天';

  @override
  String get matchScreenTitle => '匹配界面';

  @override
  String get filter => '筛选';

  @override
  String get noMatchesLeft => '没有更多匹配了';

  @override
  String noMatchesFilter(String gender) {
    return '$gender 分类下无匹配';
  }

  @override
  String get resetHistory => '重置历史';

  @override
  String get notSpecified => '未说明';

  @override
  String get catAction => '动作';

  @override
  String get catSciFi => '科幻';

  @override
  String get catDystopia => '反乌托邦';

  @override
  String get catFantasy => '奇幻';

  @override
  String get catTeen => '校园青春';

  @override
  String get catChickLit => '都市女性';

  @override
  String get catThriller => '惊悚';

  @override
  String get catMystery => '悬疑';

  @override
  String get catHorror => '恐怖';

  @override
  String get catWerewolf => '狼人';

  @override
  String get catNonFiction => '非虚构';

  @override
  String get catHumor => '幽默';

  @override
  String get catParanormal => '灵异';

  @override
  String get catRomance => '言情';

  @override
  String get catSpiritual => '心灵';

  @override
  String get catPoetry => '诗歌';

  @override
  String get catHistorical => '历史架空';

  @override
  String get catVampire => '吸血鬼';

  @override
  String get catLiterary => '文学经典';

  @override
  String get catFanfic => '同人小说';

  @override
  String get catDrama => '戏剧';

  @override
  String get catFuturistic => '未来主义';

  @override
  String get catClassics => '世界名著';

  @override
  String get catBiography => '传记 / 自传';

  @override
  String get catPhilosophy => '哲学';

  @override
  String get catNovella => '中短篇小说';

  @override
  String get cantStopReading => '欲罢不能的阅读体验';

  @override
  String get home => '首页';

  @override
  String get explore => '发现';

  @override
  String get write => '创作';

  @override
  String get library => '书架';

  @override
  String get profile => '个人';

  @override
  String get writersOfTheWeek => '本周作者';

  @override
  String get downloaded => '已下载';

  @override
  String get emptyLibrary => '书架目前是空的。您可以从“发现”部分添加新故事。';

  @override
  String get emptyDownloads => '目前没有下载的故事。';

  @override
  String get sendTip => '打赏';

  @override
  String get profileTitle => '个人资料';

  @override
  String get followers => '关注者';

  @override
  String get following => '关注';

  @override
  String get readingLists => '合集';

  @override
  String get aboutMe => '关于我';

  @override
  String get joined => '加入时间';

  @override
  String get logOut => '注销登录';

  @override
  String get deleteAccount => '删除账号';

  @override
  String get noWorksYet => '尚未分享任何作品。';

  @override
  String get noReadingLists => '尚未创建阅读清单。';

  @override
  String get editProfileTitle => '编辑个人资料';

  @override
  String get changeProfilePhoto => '更换头像';

  @override
  String get changeCoverPhoto => '更换封面';

  @override
  String get enterUsername => '请输入用户名';

  @override
  String get bioHint => '简要介绍一下你自己...';

  @override
  String get websiteHint => '网站或社交媒体链接';

  @override
  String get locationHint => '城市, 国家';

  @override
  String get saveChanges => '保存更改';

  @override
  String get profileUpdated => '资料更新成功！';

  @override
  String get uploadingImage => '图片上传中...';

  @override
  String get imageUploadError => '图片上传失败。';

  @override
  String get enterValidUrl => '请输入有效的网址。';

  @override
  String get createdBoards => '已创建动态';

  @override
  String get earnedBadges => '已获徽章';

  @override
  String get totalPoints => '总积分';

  @override
  String get userBio => '用户简介';

  @override
  String get noBadgesYet => '尚未获得徽章。';

  @override
  String get supportButton => '支持';

  @override
  String get sendGift => '送礼物';

  @override
  String get gift => '礼物';

  @override
  String get supportConfirmTitle => '支持作者';

  @override
  String get supportConfirmMsg => '是否赠送金币以支持该故事？';

  @override
  String get giftSentThanks => '感谢您的支持！🎁';

  @override
  String get onlineStatus => '在线';

  @override
  String get offlineStatus => '离线';

  @override
  String get typingStatus => '正在输入...';

  @override
  String lastSeen(String time) {
    return '上次在线: $time';
  }

  @override
  String get typeSomething => '输入内容...';

  @override
  String get deleteChatTitle => '删除对话';

  @override
  String get deleteChatConfirm => '此对话将被永久删除。确认吗？';

  @override
  String get blockUserTitle => '屏蔽用户';

  @override
  String get blockUserConfirm => '确定要屏蔽该用户吗？';

  @override
  String get muteNotifications => '消息免打扰';

  @override
  String get unmuteNotifications => '开启消息通知';

  @override
  String get yesterday => '昨天';

  @override
  String get audioMessage => '语音消息';

  @override
  String get videoMessage => '视频';

  @override
  String get fileMessage => '文件';

  @override
  String get markAllRead => '全部标记为已读';

  @override
  String get clearAll => '全部清除';

  @override
  String get notificationSettings => '通知设置';

  @override
  String newFollowerNotif(String name) {
    return '$name 开始关注你了。';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name 赞了你的故事: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name 评论了你的故事。';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return '故事“$storyTitle”发布了新章节！';
  }

  @override
  String get systemMessage => '系统消息';

  @override
  String get earlier => '更早';

  @override
  String get newNotif => '新通知';

  @override
  String get monthlyRank => '月度排行';

  @override
  String get allTimeRank => '总排行';

  @override
  String get topWriters => '顶尖作者';

  @override
  String get topReaders => '阅读达人';

  @override
  String get rankColumn => '排名';

  @override
  String get scoreColumn => '积分';

  @override
  String get userColumn => '用户';

  @override
  String get retention => '留存';

  @override
  String get audience => '受众';

  @override
  String get avgReadingTime => '平均阅读时长';

  @override
  String get readerRetention => '读者粘性';

  @override
  String get ageGroups => '年龄分布';

  @override
  String get dailyReadsTitle => '每日阅读 (近14天)';

  @override
  String get noDailyData => '尚未生成每日数据。';

  @override
  String get dailyDataDesc => '开始阅读后，您将在此看到基于日期的图表。';

  @override
  String get noReadingData => '尚未生成阅读数据。';

  @override
  String get readingDataDesc => '当读者阅读章节后，将生成图表。';

  @override
  String get realReadingStats => '各章节实际阅读量';

  @override
  String get noAudienceData => '受众数据不足。';

  @override
  String get audienceDataDesc => '这些数据将随读者群体的扩大而生成。';

  @override
  String get writerSubscription => '作者订阅';

  @override
  String get subscribe => '订阅';

  @override
  String get subscribed => '已订阅';

  @override
  String subscriptionInfo(int amount) {
    return '订阅费: $amount 金币 / 月';
  }

  @override
  String get subscribeConfirm => '要订阅吗？';

  @override
  String subscribeDesc(String name, int amount) {
    return '按月订阅作者 $name 以支持他们。\n\n费用: $amount 金币';
  }

  @override
  String get insufficientCoinsSub => '余额不足。要前往商店吗？';

  @override
  String get subscriptionSuccess => '订阅成功！';

  @override
  String get subscriptionRevenue => '订阅收入';

  @override
  String get shareQuote => '分享金句';

  @override
  String get shareAsImage => '作为图片分享';

  @override
  String get shareOnInstagram => '分享';

  @override
  String quoteFromStory(String storyTitle) {
    return '来自故事《$storyTitle》的金句...';
  }

  @override
  String get codexOriginal => 'CODEX 原创';

  @override
  String get subscriptionApply => '申请开通订阅';

  @override
  String get subscriptionActive => '订阅功能已开启';

  @override
  String get subscriptionPending => '订阅申请审核中';

  @override
  String get subscriptionDialogTitle => '订阅申请';

  @override
  String get subscriptionRequirementMsg => '要开启订阅并获得收益，您需要满足以下条件：';

  @override
  String get subscriptionRequirement1 => '发布至少 1 本书';

  @override
  String get subscriptionRequirement2 => '累计阅读量达 10,000';

  @override
  String get verificationRequirement3 => '粉丝数达 1,000';

  @override
  String get verificationRequirementMsg => '要获得认证徽章（蓝标），您需要满足以下条件：';

  @override
  String get verificationApply => '申请认证';

  @override
  String get verificationPending => '认证申请审核中';

  @override
  String get verificationActive => '已认证账号';

  @override
  String get sendApplication => '提交申请';

  @override
  String get cleanupFeatured => '清理无效记录';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '已从橱窗中清理了 $count 条无效记录。';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '订阅作者 $name！';
  }

  @override
  String get subscribeBenefit => '访问独家内容并支持您喜爱的作者。';

  @override
  String get startSubscription => '开始订阅';

  @override
  String get searchPlaceholder => '搜索书籍或作者...';

  @override
  String get noResultsFound => '未找到结果。';

  @override
  String get offlineSyncError => '离线数据无法同步。';

  @override
  String get minWithdrawLimit => '最低提现额度';

  @override
  String get minWithdrawLimitShort => '起提额度';

  @override
  String get insufficientLimit => '未达提现额度';

  @override
  String get giftAndSales => '礼物 & 章节销售';

  @override
  String get subscriptionEarnings => '订阅收益';

  @override
  String get grossEarnings => '总收益:';

  @override
  String get deductionRate => '手续费比例:';

  @override
  String get netEarnings => '净收益:';

  @override
  String get subscriptionIncome => '订阅收益';

  @override
  String get chapterSaleIncome => '章节销售收益';

  @override
  String get unknownReader => '匿名读者';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / 钱包 ID';

  @override
  String get sponsoredAd => '赞助广告';

  @override
  String get adDescription => '购买高级版可移除广告！';

  @override
  String get lookNow => '点击查看';

  @override
  String crossedPathMsg(String roadName) {
    return '你在 $roadName 与某人擦肩而过';
  }

  @override
  String get reportUser => '举报用户';

  @override
  String get reportReasonDesc => '请说明举报原因:';

  @override
  String get reason => '原因...';

  @override
  String get userUnblocked => '用户已取消屏蔽';

  @override
  String get youBlockedThisUser => '你屏蔽了该用户';

  @override
  String get editMessage => '编辑';

  @override
  String get deleteMessage => '删除消息';

  @override
  String get replyMessage => '回复';

  @override
  String get messageDeleted => '此消息已删除';

  @override
  String get messageEdited => '(已编辑)';

  @override
  String get you => '你';

  @override
  String get privacyPolicyTitle => '隐私政策';

  @override
  String get termsOfUseTitle => '使用条款';

  @override
  String get privacyPolicyContent =>
      '隐私政策\n最后更新：2025.12.27\n\n1. 简介\nCodex（“应用”、“我们”）致力于保护用户（“用户”、“您”）的隐私。本隐私政策详细说明了您使用我们移动应用时，我们如何收集、处理、存储和分享您的个人数据。\n\n2. 收集的信息\n为了提供并改进我们的服务，我们收集以下类型的数据：\n\nA. 您提供的信息：\n• 账号信息：注册时提供的电子邮件地址、用户名、密码（已加密）和头像。\n• 用户内容 (UGC)：您撰写的故事、书籍、章节内容、评论、行间评论以及创建的阅读清单。\n• 沟通：您与我们支持团队的通信记录。\n\nB. 自动收集的信息：\n• 设备信息：设备型号、操作系统版本、唯一设备标识符 (Device ID)、IP 地址。\n• 使用数据：阅读时长、查看的页面、点击、互动及应用内行为。\n• 位置数据：用于分析的一般位置数据（国家/城市级别，不使用 GPS 追踪精确位置）。\n\n3. 数据使用目的\n我们收集的数据用于以下目的：\n• 服务提供：提供应用的核心功能（读写故事）。\n• 个性化：推荐符合您兴趣的书籍并展示相关广告。\n• 安全：预防欺诈、拦截垃圾内容并确保账号安全。\n• 分析：衡量应用性能并修复错误。\n• 法律义务：响应法律要求。\n\n4. 第三方服务与分享\n为了应用的运行，您的数据可能会与以下值得信赖的第三方服务提供商分享：\n\n• Google Firebase：\n  - Authentication：用于身份验证安全。\n  - Firestore & Storage：用于在云端存储您的数据和图像。\n  - Analytics：用于匿名分析使用统计数据。\n  - Crashlytics：用于检查应用崩溃报告。\n\n• Google AdMob：\n  - 使用设备标识符 (Advertising ID) 在应用内提供个性化广告。\n\n5. 数据安全\n您的数据受行业标准安全协议 (SSL/TLS 加密) 保护，存储在 Firebase 基础设施的受保护服务器上。但请注意，互联网上的任何传输都无法保证 100% 安全。\n\n6. 儿童隐私\n我们的应用不面向 13 岁以下的儿童。如果我们发现知情收集了 13 岁以下儿童的个人数据，我们将立即删除。\n\n7. 数据删除 (注销账号)\n用户可以随时通过设置菜单中的“删除账号”选项永久删除其账号及所有个人数据。此操作不可撤销，所有内容（故事、评论）将从数据库中移除或进行匿名化处理。\n\n8. 联系方式\n如对本政策有疑问，请联系我们：\n电子邮件: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      '使用条款 (EULA)\n最后更新：2025.12.27\n\n1. 当事人与接受\n本使用条款是下载并使用 Codex 应用的所有人（“用户”）与 Codex（“公司”）之间具有约束力的协议。使用应用即视为您已预先接受这些条款。\n\n2. 账号安全\n• 用户对自身的账号安全负全责。\n• 禁止分享密码。\n• 禁止冒充他人创建账号或创建仿冒账号。\n\n3. 内容政策与用户行为 (UGC)\nCodex 允许用户生产内容。以下行为严厉禁止，并会导致账号永久封禁：\n\nA. 违禁内容：\n• 仇恨言论：基于种族、宗教、性别、性取向或民族的歧视与侮辱。\n• 暴力与霸凌：威胁、骚扰、鼓励自杀或包含极端暴力的文本。\n• 色情：色情材料及任何涉及儿童性虐待的内容。\n• 非法活动：毒品、武器交易或煽动犯罪。\n\nB. 垃圾信息与操纵：\n• 重复评论、虚假阅读量或操纵系统。\n\n4. 知识产权与版权\n• 作者权利：您在 Codex 上创作的故事和书籍的版权 100% 属于您。Codex 不对您的作品主张所有权。\n• 授权许可：通过将内容上传到应用，您授予 Codex 在全球范围内免版税的许可，以便在应用内展示、发布、推广和存储该内容。\n• 版权侵权：严禁未经许可复制他人作品（剽窃）。在版权侵权投诉中，侵权内容将被移除，重复违规将关闭用户账号。\n\n5. 订阅与虚拟产品 (COIN)\n• 金币系统：应用内购买的“金币”是虚拟产品，并非真实货币。\n• 退款政策：由于数字产品的性质，金币购买后不可退款。\n• 收益模式：作者可根据 Codex 确定的支付阈值和规则，申请提取通过订阅系统获得的收益。\n\n6. 免责声明\n应用按“原样”提供。Codex 不保证应用无间断运行、无错误或无数据丢失。Codex 不对用户分享的内容负责。\n\n7. 变更\nCodex 保留随时更新这些条款的权利。重大变更将在应用内通知。';

  @override
  String get genreTraveler => '类型旅行者';

  @override
  String get marathonRunner => '马拉松读者';

  @override
  String get speedReader => '速读达人';

  @override
  String get libraryWorm => '书架书虫';

  @override
  String get loyalReader => '忠实读者';

  @override
  String get consistencyKing => '毅力之王';

  @override
  String get bestSeller => '畅销作家';

  @override
  String get lordOfWords => '文字领主';

  @override
  String get firstStep => '第一步';

  @override
  String get sharer => '分享者';

  @override
  String get patron => '资助人';

  @override
  String get founder => '创始人成员';

  @override
  String get level => '等级';

  @override
  String get locked => '已锁定';

  @override
  String get writersOfTheDay => '每日作者';

  @override
  String get noCommentsYet => '暂无评论。';

  @override
  String get storyWorld => '故事世界';

  @override
  String get exploreStoryWorld => '探索故事世界';

  @override
  String get worldAndGlossary => '世界观与词典';

  @override
  String get timeline => '时间线';

  @override
  String get addCharacter => '添加角色';

  @override
  String get editCharacter => '编辑角色';

  @override
  String get charNameLabel => '名称';

  @override
  String get charRoleLabel => '角色 (例: 主角)';

  @override
  String get charDescLabel => '特征/性格';

  @override
  String get noCharactersYet => '尚未添加角色。';

  @override
  String get unnamed => '未命名';

  @override
  String get newEntry => '新条目';

  @override
  String get termNameLabel => '术语/名称';

  @override
  String get descriptionLabel => '描述';

  @override
  String get typeLocation => '位置';

  @override
  String get typeTerm => '术语';

  @override
  String get typeLocationLabel => '地点';

  @override
  String get typeTermLabel => '术语';

  @override
  String get typeItem => '物品';

  @override
  String get typeMagic => '魔法/超能力';

  @override
  String get noDescription => '无描述。';

  @override
  String get addEvent => '添加事件';

  @override
  String get eventHint => '发生了什么？';

  @override
  String get addToPlaylist => '添加到清单';

  @override
  String get createPlaylist => '创建新清单';

  @override
  String get playlistNameHint => '清单名称 (例: 最佳恐怖故事)';

  @override
  String get noPlaylists => '您还没有清单。';

  @override
  String get noPublicPlaylists => '该用户没有公开清单。';

  @override
  String get addedToPlaylist => '已添加到清单';

  @override
  String get removedFromPlaylist => '已从清单移除';

  @override
  String get deletePlaylistQuestion => '确定要删除这个阅读清单吗？';

  @override
  String get discussionTitle => '辩论';

  @override
  String get discussionPlaceholder => '分享你的想法...';

  @override
  String get globalFeed => '发现';

  @override
  String get followingFeed => '关注中';

  @override
  String get repost => '转帖';

  @override
  String get reply => '回复';

  @override
  String get loadMore => '加载更多';

  @override
  String characterLimit(int count) {
    return '剩余: $count';
  }

  @override
  String get reposted => '已转帖';

  @override
  String get discussionDetailTitle => '辩论详情';

  @override
  String get discussionDeleted => '此辩论已删除。';

  @override
  String get commentsTitle => '评论';

  @override
  String get noComments => '暂无评论。';

  @override
  String get writeComment => '写评论...';

  @override
  String replyingTo(String userName) {
    return '回复 $userName';
  }

  @override
  String get hintReply => '写下你的回复...';

  @override
  String get hintComment => '写下你的评论...';

  @override
  String get selectStory => '选择故事';

  @override
  String get searchBook => '搜索书籍...';

  @override
  String get noResults => '无结果。';

  @override
  String get anonymous => '匿名';

  @override
  String get emptyFollowing => '关注动态为空。';

  @override
  String get quoteShared => '金句已分享！';

  @override
  String get quote => '引用';

  @override
  String get quoteSubtitle => '添加评论并分享';

  @override
  String get reportReason => '举报原因...';

  @override
  String get writeSomething => '写点什么...';

  @override
  String get authorLabel => '作者';

  @override
  String get readButton => '阅读';

  @override
  String shareText(String content) {
    return '$content \n\n分享自 Codex 应用。';
  }

  @override
  String get timeJustNow => '刚刚';

  @override
  String timeMinutes(int count) {
    return '$count 分钟前';
  }

  @override
  String timeHours(int count) {
    return '$count 小时前';
  }

  @override
  String timeDays(int count) {
    return '$count 天前';
  }

  @override
  String get popularSearches => '热门搜索';

  @override
  String get discussionsTab => '辩论';

  @override
  String get booksTab => '书籍';

  @override
  String get noDiscussionFound => '未找到匹配的辩论。';

  @override
  String get incomeSection => '收益与申请';

  @override
  String get blockUser => '已屏蔽用户';

  @override
  String get noBlockedUsers => '暂无屏蔽的用户。';

  @override
  String get unblockSuccess => '用户已取消屏蔽。';

  @override
  String get userBlocked => '用户已屏蔽';

  @override
  String get reportSent => '您的举报已提交。';

  @override
  String get userBlockedDescription => '由于您已屏蔽此用户，无法查看其个人资料内容。';

  @override
  String get unblockUserCapital => '取消屏蔽';

  @override
  String get addToList => '添加至清单';

  @override
  String get createNewList => '创建新清单';

  @override
  String get listNameHint => '清单名称 (例: 忧伤故事)';

  @override
  String get noListsYet => '您还没有清单。';

  @override
  String get untitledList => '无标题清单';

  @override
  String get seeAll => '查看全部';

  @override
  String get noTrendingTags => '暂无热搜标签';

  @override
  String get quickSearch => '快速搜索';

  @override
  String get trendingTitle => '为你推荐的趋势';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get passwordsDoNotMatch => '密码不匹配。';

  @override
  String get usernameAlreadyExists => '用户名已被占用，请尝试其他名称。';

  @override
  String get googleAccountRestored => '旧账号已成功恢复。';

  @override
  String get ageRequiredForGoogle => '请选择您的出生日期以继续。';

  @override
  String get emailAlreadyInUse => '此电子邮件地址已被其他账号使用。';

  @override
  String get weakPassword => '密码太弱。请选择更强的密码。';

  @override
  String get passwordWrong => '输入的密码错误。';

  @override
  String get logoutConfirmation => '确定要注销登录吗？';

  @override
  String get pioneerBadge => '先驱';

  @override
  String get pioneerBadgeDesc => 'Codex 的早期成员';

  @override
  String registrationRank(int rank) {
    return '注册排名: $rank';
  }

  @override
  String get verifiedBadge => '已认证';

  @override
  String get verifiedBadgeDesc => '认证作者';

  @override
  String get wordHunterDesc => '发现了 10,000 个文字';

  @override
  String get chapterBeastDesc => '阅读了 50 个章节';

  @override
  String get genreTravelerDesc => '阅读了 5 种不同类型';

  @override
  String get marathonRunnerDesc => '连续阅读了 3 小时';

  @override
  String get speedReaderDesc => '一天读完了一本书';

  @override
  String get libraryWormDesc => '书架添加了 20 本书';

  @override
  String get loyalReaderDesc => '连续 7 天登录';

  @override
  String get consistencyKingDesc => '持续写了一个月';

  @override
  String get bestSellerDesc => '达到了 1,000 名读者';

  @override
  String get lordOfWordsDesc => '写了超过 100,000 字';

  @override
  String get firstStepDesc => '发布了第一个故事';

  @override
  String get sharerDesc => '与朋友分享了 10 个故事';

  @override
  String get patronDesc => '用金币支持了一名作者';

  @override
  String get founderDesc => '首批 100 名成员之一';

  @override
  String get like => '喜欢';

  @override
  String get nope => '无感';

  @override
  String get superLike => '超级喜欢';

  @override
  String get swipeLimitReached => '已达每日匹配限制！';

  @override
  String get hour => '小时';

  @override
  String get minute => '分';

  @override
  String get second => '秒';

  @override
  String get charImageLabel => '角色形象';

  @override
  String get editEntry => '编辑条目';

  @override
  String get type => '类型';

  @override
  String get noEntriesYet => '尚未有条目。';

  @override
  String get editEvent => '编辑事件';

  @override
  String get noEventsYet => '尚未有事件。';

  @override
  String get search => '搜索';

  @override
  String get matureContentInfo => '此故事是否包含成人内容（暴力、粗口或性暗示）？';

  @override
  String get freeChaptersCount => '免费章节数';

  @override
  String get storyTitleHint => '给你的故事起个标题...';

  @override
  String get freeChaptersCountLabel => '免费章节数';

  @override
  String get storySummaryHint => '写一段吸引读者的简短摘要。';

  @override
  String get trending => '趋势';

  @override
  String get newLabel => '最新';

  @override
  String get mostPopularWork => '最受欢迎作品';

  @override
  String get joinedAt => '加入日期';

  @override
  String get socialMedia => '社交媒体';

  @override
  String get months => '月';

  @override
  String get paymentMethodInfo => '支付方式信息';

  @override
  String get paymentMethodHint => '选择或添加支付方式';

  @override
  String get systemDeduction => '系统扣除';

  @override
  String get popularFeed => '热门动态';

  @override
  String get discussionSearchHint => '搜索书籍、主题或标签...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '查看 $count 条回复',
      one: '查看 1 条回复',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 部作品',
      one: '1 部作品',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '来看看“$name”清单！内含 $count 个故事。';
  }

  @override
  String get sharePost => '分享帖子';

  @override
  String get noDiscussions => '这里很安静。由你来打破沉默吧！';

  @override
  String get social => '社交';

  @override
  String get system => '系统';

  @override
  String get notificationsTitle => '通知';

  @override
  String get unblockUser => '取消屏蔽';

  @override
  String get charactersLabel => '角色';

  @override
  String get today => '今天';

  @override
  String get startDiscussion => '发起辩论';

  @override
  String get reportPost => '举报帖子';

  @override
  String get legalSection => '法律信息';

  @override
  String get noTrending => '暂无热点';

  @override
  String get amount => '金额';

  @override
  String get invalidFeaturedCleared => '无效的橱窗记录已清理。';

  @override
  String get blockConfirmation => '确定要屏蔽该用户吗？';

  @override
  String get recommendationsForYou => '为您推荐';

  @override
  String get noRecommendations => '暂无推荐。';

  @override
  String get noStoriesFound => '未找到任何故事。';

  @override
  String get users => '用户';

  @override
  String get searchForUsers => '输入以搜索用户...';

  @override
  String get noUsersFound => '未找到用户。';

  @override
  String get requests => '申请';

  @override
  String get matches => '匹配';

  @override
  String get noMatchesYet => '尚未有匹配。';

  @override
  String get selected => '已选择';

  @override
  String get mostLikedChapter => '获赞最多章节';

  @override
  String get cantMessage => '无法发送消息';

  @override
  String get copy => '复制';

  @override
  String get addSection => '添加章节';

  @override
  String get popularTags => '热门标签';

  @override
  String get writerStats => '作者统计';

  @override
  String get mustLogin => '您必须登录';

  @override
  String get readyToExploreWorld => '准备好探索新世界了吗？';

  @override
  String get viewWorld => '查看世界观';

  @override
  String get resume => '继续';

  @override
  String get finish => '结束';

  @override
  String get tags => '标签';

  @override
  String get adultContentWarning => '成人内容警告 (+18)';

  @override
  String get freeChapters => '免费章节';

  @override
  String get codexPremium => '法典高级版';

  @override
  String get proLabel => '专业版';

  @override
  String get user => '用户';

  @override
  String get photoSent => '📸 发送了照片';

  @override
  String get photoMessage2 => '📸 照片';

  @override
  String get contentLoadError => '内容加载失败。';

  @override
  String get paymentError => '支付错误: error';

  @override
  String get errorGeneric => '错误';

  @override
  String get storyLanguage => '故事语言';

  @override
  String get contentLanguagePref => '内容语言偏好';

  @override
  String get contentLangDesc => '您想看哪种语言的故事？';

  @override
  String get contentSection => '内容';

  @override
  String get chinese => '中文';

  @override
  String get hindi => '印地语';

  @override
  String get portuguese => '葡萄牙语';

  @override
  String get japanese => '日语';

  @override
  String get arabic => '阿拉伯语';

  @override
  String get korean => '韩语';

  @override
  String get sendFeedback => '发送反馈';

  @override
  String get feedbackPlaceholder => '在此处输入您的反馈...';

  @override
  String get feedbackSent => '反馈已发送！';

  @override
  String get noFeedback => '尚未有反馈。';

  @override
  String get writeReply => '输入您的回复...';

  @override
  String get replySent => '回复已发送！';

  @override
  String get systemAndFeedback => '系统与反馈';

  @override
  String get signature => '签名';

  @override
  String get codexTeam => 'CODEX 团队';

  @override
  String get feedbackTitle => '反馈';

  @override
  String get feedbackSubtitle => '我们很想听听您的想法！';

  @override
  String get feedbackHint => '在此处输入您的反馈...';

  @override
  String get feedbackError => '反馈发送失败。请稍后重试。';

  @override
  String get feedbackTypeLabel => '反馈类型';

  @override
  String get bugReport => '故障报告';

  @override
  String get featureRequest => '功能申请';

  @override
  String get generalFeedback => '一般反馈';

  @override
  String get selectFeedbackType => '选择反馈类型';

  @override
  String get feedbackTypeRequired => '反馈类型为必填项。';

  @override
  String get yourMessage => '您的消息';

  @override
  String get adminReply => '管理员回复';

  @override
  String get waitingForReply => '等待回复中...';

  @override
  String get updateAvailableTitle => '发现新版本！';

  @override
  String get updateAvailableDesc => '请下载包含新功能和改进的更新以获得更好的体验。';

  @override
  String get updateRequiredDesc => '您需要安装此更新才能继续使用该应用。';

  @override
  String get updateNowButton => '立即更新';

  @override
  String get updateLaterButton => '稍后再说';

  @override
  String get updateRequiredWarning => '此更新是强制性的';

  @override
  String get tutorialHomeWalletTitle => '钱包与市场';

  @override
  String get tutorialHomeWalletDesc => '在此查看您的 Codex 金币余额，并从商店购买新金币。';

  @override
  String get tutorialHomeNotificationsTitle => '通知';

  @override
  String get tutorialHomeNotificationsDesc => '即时获取关于您故事的进展和新粉丝的动态。';

  @override
  String get tutorialHomeChatTitle => '消息';

  @override
  String get tutorialHomeChatDesc => '在此与其他作者和读者进行交流。';

  @override
  String get tutorialHomeForumTitle => '论坛与讨论';

  @override
  String get tutorialHomeForumDesc => '在此与社区互动并讨论各种话题。';

  @override
  String get tutorialHomeWriteTitle => '创作故事';

  @override
  String get tutorialHomeWriteDesc => '点击此按钮创作您自己的故事并向世界展示。';

  @override
  String get tutorialHomeProfileTitle => '我的个人资料';

  @override
  String get tutorialHomeProfileDesc => '在此管理您的故事并配置个人设置。';

  @override
  String get tutorialHomeMatchTitle => '作者匹配';

  @override
  String get tutorialHomeMatchDesc => '使用此按钮发现新作者并进行匹配！让我们试试看。';

  @override
  String get tutorialChatNewMsgTitle => '新消息';

  @override
  String get tutorialChatNewMsgDesc => '在此开启一段新对话。';

  @override
  String get tutorialChatSearchTitle => '搜索';

  @override
  String get tutorialChatSearchDesc => '在现有对话中进行搜索。';

  @override
  String get tutorialProfileEditTitle => '编辑个人资料';

  @override
  String get tutorialProfileEditDesc => '在此更新您的个人简介、用户名和头像。';

  @override
  String get tutorialProfileSettingsTitle => '设置';

  @override
  String get tutorialProfileSettingsDesc => '在此设置应用偏好、隐私和主题。';

  @override
  String get tutorialSearchTitle => '深度搜索';

  @override
  String get tutorialSearchDesc => '通过故事名称、作者或关键词进行搜索。';

  @override
  String get tutorialSearchCategoriesTitle => '分类';

  @override
  String get tutorialSearchCategoriesDesc => '选择您感兴趣的类型来过滤故事。';

  @override
  String get tutorialDiscussionTitle => '辩论话题';

  @override
  String get tutorialDiscussionDesc => '在此查看可以参与互动的当前社区讨论。';

  @override
  String get tutorialDiscussionAddTitle => '开启新话题';

  @override
  String get tutorialDiscussionAddDesc => '使用此按钮发起您自己的讨论主题。';

  @override
  String get tutorialCoinPackagesTitle => 'Codex 金币礼包';

  @override
  String get tutorialCoinPackagesDesc => '获取金币以阅读原创故事并支持作者。';

  @override
  String get tutorialCoinFreeTitle => '免费金币';

  @override
  String get tutorialCoinFreeDesc => '通过观看广告或每日奖励赢取免费金币。';

  @override
  String get tutorialLeaderboardFiltersTitle => '排名筛选';

  @override
  String get tutorialLeaderboardFiltersDesc => '查看每周、每月或总榜的最佳表现。';

  @override
  String get tutorialLeaderboardListTitle => '荣誉榜';

  @override
  String get tutorialLeaderboardListDesc => '发现应用中最受欢迎的作者和故事。';

  @override
  String get tutorialCreateStoryCoverTitle => '故事封面';

  @override
  String get tutorialCreateStoryCoverDesc => '上传引人注目的封面图以吸引读者。';

  @override
  String get tutorialCreateStoryDetailsTitle => '故事详情';

  @override
  String get tutorialCreateStoryDetailsDesc => '通过设置标题、摘要和类型来定义您的故事。';

  @override
  String get tutorialWriteStatsTitle => '作者统计';

  @override
  String get tutorialWriteStatsDesc => '在此跟踪您故事的总阅读量、点赞数和粉丝数。';

  @override
  String get tutorialWriteCreateTitle => '创建新故事';

  @override
  String get tutorialWriteCreateDesc => '尽情挥洒您的想象力！点击此按钮开始写新故事。';

  @override
  String get tutorialReadingSettingsTitle => '外观设置';

  @override
  String get tutorialReadingSettingsDesc => '将字体大小、类型和背景颜色调整到最适合您的状态。';

  @override
  String get tutorialReadingTtsTitle => '语音朗读';

  @override
  String get tutorialReadingTtsDesc => '想坐下来听故事吗？通过此按钮开启语音朗读。';

  @override
  String get tutorialReadingLikeTitle => '点赞与评论';

  @override
  String get tutorialReadingLikeDesc => '您可以点赞故事并分享您的想法来支持作者。';

  @override
  String get tutorialMatchCardTitle => '作者卡片';

  @override
  String get tutorialMatchCardDesc => '在此查看作者的资料和热门故事。';

  @override
  String get tutorialMatchLikeTitle => '喜欢';

  @override
  String get tutorialMatchLikeDesc => '向右滑动或点击此按钮以表示喜欢。';

  @override
  String get tutorialMatchDislikeTitle => '跳过';

  @override
  String get tutorialMatchDislikeDesc => '如果不感兴趣，向左滑动或点击此按钮。';

  @override
  String get tutorialMatchSuperLikeTitle => '超级喜欢';

  @override
  String get tutorialMatchSuperLikeDesc => '如果非常喜欢，发送超级喜欢以引起关注！';

  @override
  String get tutorialSkip => '跳过';

  @override
  String get tutorialContinueReadingTitle => '继续阅读';

  @override
  String get tutorialContinueReadingDesc => '从上次停下的地方继续您的故事。';

  @override
  String get tutorialStoryCardsTitle => '故事卡片';

  @override
  String get tutorialStoryCardsDesc => '点击以开始阅读或查看详情。';

  @override
  String get tutorialLibraryTitle => '您的书架';

  @override
  String get tutorialLibraryDesc => '在此访问已保存的故事、下载内容和阅读清单。';

  @override
  String get tutorialMenuSettingsTitle => '菜单与设置';

  @override
  String get tutorialMenuSettingsDesc => '在此菜单中可以找到设置、主题、排行榜等更多内容。';

  @override
  String get tutorialWelcomeTitle => '欢迎来到 Codex！';

  @override
  String get tutorialWelcomeDesc => '让我们为您介绍应用。点击屏幕任意位置继续，或跳过向导。';

  @override
  String get totalLabel => '总计';

  @override
  String get reactionsLabel => '反应';

  @override
  String get voiceNotesLabel => '语音笔记';

  @override
  String get recordLabel => '录音';

  @override
  String get noVoiceNotes => '尚未有语音笔记';

  @override
  String get firstVoiceNotePrompt => '留下第一条语音笔记吧！';

  @override
  String get microphonePermissionRequired => '需要麦克风权限';

  @override
  String get saveVoiceNote => '保存语音笔记';

  @override
  String paragraphRecordingLabel(int index) {
    return '段落 $index 的录音';
  }

  @override
  String maxRecordingTime(String time) {
    return '最大: 30:00';
  }

  @override
  String get startRecordingPrompt => '点击按钮开始录音';

  @override
  String get voiceNoteUploadError => '语音笔记上传失败';

  @override
  String get report => '举报';

  @override
  String get podcastStudio => '播客工作室';

  @override
  String get soundEffects => '音效';

  @override
  String get startNarrationPrompt => '点击录音按钮开始朗读章节';

  @override
  String get narrationUploading => '旁白上传中...';

  @override
  String get narrationUploadSuccess => '上传成功！';

  @override
  String get narrationUploadError => '上传失败';

  @override
  String get selectNarration => '选择旁白';

  @override
  String narratorLabel(String name) {
    return '朗读者: $name';
  }

  @override
  String get noNarrations => '尚未有旁白';

  @override
  String get firstNarrationPrompt => '录制第一本有声书吧！';

  @override
  String get pendingNarrationsEmpty => '无待处理旁白';

  @override
  String get approve => '批准';

  @override
  String get nowPlaying => '正在播放';

  @override
  String get sleepTimer => '睡眠定时器';

  @override
  String minutesLabel(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get endOfChapter => '章节结束时';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes 分钟后停止';
  }

  @override
  String get newAudioChapter => '新有声章节';

  @override
  String get editAudioChapter => '编辑章节';

  @override
  String get recordingStatusLabel => '录音中...';

  @override
  String get recordingCompleteLabel => '录音已完成';

  @override
  String get rerecordLabel => '重新录制';

  @override
  String get readyToRecordLabel => '准备录音';

  @override
  String get startRecordingActionLabel => '点击按钮开始录音';

  @override
  String get storyFormat => '故事格式';

  @override
  String get writtenStory => '文字故事';

  @override
  String get writeText => '以文字形式撰写章节';

  @override
  String get audioStory => '有声故事';

  @override
  String get recordAudio => '录制语音旁白';

  @override
  String get audioStoryInfo => '在有声故事模式下，您可以为每个章节录制自己的声音。';

  @override
  String get effectRain => '雨声';

  @override
  String get effectThunder => '雷声';

  @override
  String get effectWind => '风声';

  @override
  String get effectFire => '火声';

  @override
  String get effectOcean => '海浪';

  @override
  String get effectBirds => '鸟鸣';

  @override
  String get effectFootsteps => '脚步声';

  @override
  String get effectDoor => '开门声';

  @override
  String get effectKnock => '敲门声';

  @override
  String get effectGlass => '玻璃破碎';

  @override
  String get effectSuspense => '悬疑';

  @override
  String get effectRomantic => '浪漫';

  @override
  String get effectHappy => '欢快';

  @override
  String get effectSad => '忧伤';

  @override
  String get effectHorror => '恐怖';

  @override
  String get effectCrowd => '人群';

  @override
  String get effectCity => '城市';

  @override
  String get effectForest => '森林';

  @override
  String get anonymousLabel => '匿名';

  @override
  String get categoryNature => '自然';

  @override
  String get categoryAction => '动作';

  @override
  String get categoryMusic => '音乐';

  @override
  String get categoryAmbience => '环境';

  @override
  String get pleaseEnterChapterTitle => '请输入章节标题';

  @override
  String get pleaseRecordAudio => '请录制一段音频';

  @override
  String get paragraph => '段落';

  @override
  String get noPendingNarrations => '无待处理旁白';

  @override
  String effectsCount(int count) {
    return '$count 种特效';
  }

  @override
  String get studioGain => '增益';

  @override
  String get studioReverb => '混响';

  @override
  String get studioNoiseReduction => '降噪';

  @override
  String get micSettings => '麦克风设置';

  @override
  String get waveform => '波形';

  @override
  String get fromYourVoice => '来自您的声音';

  @override
  String get listenNow => '现在收听';

  @override
  String get minutes => '分钟';

  @override
  String get effectPiano => '钢琴';

  @override
  String get speed => '倍速';

  @override
  String get likeVerb => '点赞';

  @override
  String get studioRecording => '正在录音';

  @override
  String get studioPaused => '已暂停';

  @override
  String get studioResume => '继续';

  @override
  String get studioStop => '停止';

  @override
  String get studioTrimStart => '修剪起点';

  @override
  String get studioTrimEnd => '修剪终点';

  @override
  String get studioDeleteSegment => '删除片段';

  @override
  String get studioNoiseRemoval => '消除噪音';

  @override
  String get studioAudioCleaning => '音频清理';

  @override
  String get studioEffectsLibrary => '音效库';

  @override
  String get authorNote => '作者寄语';

  @override
  String get listenAuthorNote => '听听作者的语音笔记';

  @override
  String get addToCollection => '添加到合集';

  @override
  String get createCollection => '创建合集';

  @override
  String get collectionName => '合集名称';

  @override
  String get myCollections => '我的合集';

  @override
  String get readyToRecord => '可以录音';

  @override
  String get script => '剧本';

  @override
  String get autoScroll => '自动滚动';

  @override
  String get discardRecordingTitle => '删除录音？';

  @override
  String get discardRecordingDesc => '此录音将被删除...';

  @override
  String get uploadSuccess => '旁白已发布！';

  @override
  String uploadFailed(String error) {
    return '上传失败: $error';
  }

  @override
  String get narrationPublishedTitle => '旁白已发布！';

  @override
  String get narrationPublishedDesc => '您的旁白已成功上传，读者现在可以收听了。';

  @override
  String get micPermissionRequired => '需要麦克风权限';

  @override
  String get giftLabel => '礼物';

  @override
  String get bookmark => '添加书签';

  @override
  String get bookmarkAdded => '书签已添加';

  @override
  String get bookmarkRemoved => '书签已移除';

  @override
  String get selectGift => '选择礼物';

  @override
  String giftSent(String name) {
    return '礼物已送出！';
  }

  @override
  String get premiumListening => '高级收听';

  @override
  String get noCollectionsYet => '尚未有合集';

  @override
  String get createFirstCollection => '创建您的第一个合集！';

  @override
  String storiesCount(int count) {
    return '$count 个故事';
  }

  @override
  String get addedToCollection => '已添加到合集';

  @override
  String get removedFromCollection => '已从合集移除';

  @override
  String get reviewRecording => '回顾录音';

  @override
  String get rerecord => '重新录制';

  @override
  String get exitRecordingTitle => '录音正在进行';

  @override
  String get exitRecordingMessage => '如果退出，当前录音将丢失。确定要退出吗？';

  @override
  String get effectAdded => '特效已添加';

  @override
  String get cutRegions => '裁剪区域';

  @override
  String get recording => '录音';

  @override
  String get ready => '准备就绪';

  @override
  String get voiceNote => '语音笔记';

  @override
  String get ecoCancellation => '回声消除';

  @override
  String get audioCompression => '音频压缩';

  @override
  String get scriptReading => '阅读中';

  @override
  String get scriptWriting => '编写中';

  @override
  String get scriptWritingHint => '听众将跟随的文本。段落之间请留空行。';

  @override
  String get enterScriptHint => '在此处输入故事文本...';

  @override
  String get audioEditor => '音频编辑';

  @override
  String get trimAudio => '修剪';

  @override
  String get audioEffects => '音频效果';

  @override
  String get fadeEffects => '淡入淡出效果';

  @override
  String get backgroundMusic => '背景音';

  @override
  String get noiseReduction => '降噪';

  @override
  String get bassBoost => '低音增强';

  @override
  String get reverb => '混响';

  @override
  String get duration => '时长';

  @override
  String get applyChanges => '应用更改';

  @override
  String get bgMusicRain => '下雨';

  @override
  String get bgMusicForest => '森林';

  @override
  String get bgMusicPiano => '钢琴';

  @override
  String get bgMusicLofi => '轻音乐 (Lo-Fi)';

  @override
  String get bgMusicOcean => '海洋';

  @override
  String get bgMusicCafe => '咖啡馆';

  @override
  String get equalizer => '均衡器';

  @override
  String get bass => '低音';

  @override
  String get treble => '高音';

  @override
  String get reset => '重置';

  @override
  String get addBookmark => '添加书签';

  @override
  String get bookmarks => '书签';

  @override
  String get noBookmarks => '尚未有书签';

  @override
  String get downloadForOffline => '离线下载';

  @override
  String get downloading => '正在下载...';

  @override
  String get deleteDownload => '删除下载';

  @override
  String get deleteDownloadConfirm => '确定要删除离线文件吗？';

  @override
  String get shareAtTime => '分享此时间点';

  @override
  String get searchWord => '在词典中搜索此词';

  @override
  String get chapterTitle => '章节标题';

  @override
  String get apply => '应用';

  @override
  String get maxDistance => '最大距离';

  @override
  String get defaultUserName => '用户';

  @override
  String get insufficientCoinsForSuperLike => '金币不足，无法进行编辑推荐！';

  @override
  String get km => '公里';

  @override
  String get storyNotFound => '找不到故事';

  @override
  String get continueListening => '继续收听';

  @override
  String get continueReadingPrefix => '读到这里: ';

  @override
  String get startListening => '开始收听';

  @override
  String get minutesAbbr => '分';

  @override
  String get audioNote => '语音笔记';

  @override
  String get commentAction => '评论';

  @override
  String get commentNotificationTitle => '您的故事有新评论！✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username 评论了一个金句: “$comment”';
  }

  @override
  String get tokenError => '无法获取令牌信息。';

  @override
  String get socialLikeNotifTitle => '新点赞';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name 赞了您的分享: “$postSnippet”';
  }

  @override
  String get socialCommentNotifTitle => '新回复';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name 回复了您的分享: “$commentText”';
  }

  @override
  String get socialQuoteNotifTitle => '已被引用';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name 引用了您的帖子: “$quoteText”';
  }

  @override
  String get socialRepostNotifTitle => '已被转帖';

  @override
  String socialRepostNotifBody(String name) {
    return '$name 转帖了您的帖子。';
  }

  @override
  String get codexCoinRateTR => '1 Codex 金币 = 3.00 ₺';

  @override
  String get codexCoinRateUSD => '1 Codex 金币 = 0.20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEX 金币';
  }

  @override
  String get adminPanelSubtitle => '系统管理与统计';

  @override
  String get loginRequired => '请先登录';

  @override
  String get noDrafts => '未找到草稿。';

  @override
  String get defaultShareText => '来自 Codex 故事的一个金句...';

  @override
  String get requiredField => '此字段为必填项';

  @override
  String get passwordMismatch => '密码不匹配';

  @override
  String get other => '其他';

  @override
  String get postUpdated => '分享已更新！';

  @override
  String get commentDeleted => '评论已删除！';

  @override
  String get editComment => '编辑评论';

  @override
  String get commentUpdated => '评论已更新！';

  @override
  String get userBlockedYou => '该用户已屏蔽您';

  @override
  String get unblock => '取消屏蔽';

  @override
  String get premiumSubscription => '法典高级版';

  @override
  String get premiumActive => '激活中';

  @override
  String get premiumFeatureNoAds => '无广告体验';

  @override
  String get premiumFeatureMonthlyCoins => '每月 45 个 Codex 金币';

  @override
  String get premiumFeatureBadge => '专属 Premium 徽章';

  @override
  String premiumExpiryDate(String date) {
    return '到期日期: $date';
  }

  @override
  String get purchaseButton => '购买';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get coinPackageSubtitle => 'Codex 金币礼包';

  @override
  String get premiumActivated => 'Premium 会员已激活！🎉';

  @override
  String get giftReceivedTitle => '收到礼物了！🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName 为《$storyTitle》送了您 $amount 个金币礼物！';
  }

  @override
  String get giftSentTitle => '礼物已发送 ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return '您已向作者 $authorName 赠送了 $amount 个金币。';
  }

  @override
  String get premiumActiveTitle => 'Premium 已激活！🌟';

  @override
  String get premiumActiveBody => '您的 Codex Premium 会员已成功开启。谢谢支持！';

  @override
  String get coinsLoadedTitle => '金币充值成功 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount 个金币已存入您的账户。祝阅读愉快！';
  }

  @override
  String get editorsChoiceDesc => '绝对不容错过的精彩内容';

  @override
  String get channels => '频道';

  @override
  String get createChannel => '创建频道';

  @override
  String get channelDesc => '描述';

  @override
  String get channelNameHint => '例如: 读书俱乐部';

  @override
  String get joinChannel => '加入频道';

  @override
  String get channelMembers => '成员';

  @override
  String get noChannels => '未找到频道';

  @override
  String get createChannelTitle => '创建频道';

  @override
  String get noPinnedMessages => '无置顶消息';

  @override
  String pinnedBy(String senderName) {
    return '由 $senderName 置顶';
  }

  @override
  String slowModeActive(int seconds) {
    return '慢速模式已开启。请等待 $seconds 秒。';
  }

  @override
  String get uploadingMedia => '媒体文件上传中...';

  @override
  String get shareImage => '分享图片';

  @override
  String get shareVideo => '分享视频';

  @override
  String get camera => '相机';

  @override
  String get moderationSettings => '版务设置';

  @override
  String get slowMode => '慢速模式';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '消息之间的冷却时间为 $seconds 秒';
  }

  @override
  String get selectDuration => '选择时长';

  @override
  String userMutedFor(String duration) {
    return '用户已被禁言 $duration';
  }

  @override
  String get myProfile => '我的个人资料';

  @override
  String get promoteToAdmin => '提拔为管理员';

  @override
  String get demoteAdmin => '撤销管理员权限';

  @override
  String get muteUser => '禁言';

  @override
  String get kick => '踢出';

  @override
  String get ban => '封禁';

  @override
  String get unpinMessage => '取消置顶';

  @override
  String get pinMessage => '置顶消息';

  @override
  String welcomeToRoom(String roomName) {
    return '欢迎来到 # $roomName 房间！';
  }

  @override
  String get startConversation => '开始对话。';

  @override
  String get typeToSearch => '输入以搜索';

  @override
  String noResultsFor(String query) {
    return '未找到 “$query” 的结果';
  }

  @override
  String get changePassword => '修改密码';

  @override
  String get oldPassword => '原密码';

  @override
  String get newPassword => '新密码';

  @override
  String get passwordRequired => '需要密码';

  @override
  String get incorrectPassword => '密码错误';

  @override
  String get passwordUpdated => '密码已成功更新';

  @override
  String enterRoomPassword(String roomName) {
    return '输入 #$roomName 的密码';
  }

  @override
  String get textChannels => '文字频道';

  @override
  String get createTextChannel => '创建文字频道';

  @override
  String get textChannel => '文字频道';

  @override
  String get lockedChannel => '锁定频道 (受密码保护)';

  @override
  String get editChannel => '编辑频道';

  @override
  String get channelDescription => '频道描述';

  @override
  String get members => '成员';

  @override
  String get online => '在线';

  @override
  String get offline => '离线';

  @override
  String get owner => '创建者';

  @override
  String get admin => '管理员';

  @override
  String slowModeDesc(int seconds) {
    return '成员每隔 $seconds 秒可发送一次消息。';
  }

  @override
  String get channelCreated => '频道已成功创建';

  @override
  String get channelDeleted => '频道已删除';

  @override
  String get deleteChannelConfirm => '确定要删除此频道吗？此操作不可撤销。';

  @override
  String get leaveChannelConfirm => '确定要离开此频道吗？';

  @override
  String get messagePinned => '消息已置顶';

  @override
  String get messageUnpinned => '消息置顶已取消';

  @override
  String get searchChannels => '搜索频道';

  @override
  String get searchMembers => '搜索成员';

  @override
  String get noMembers => '未找到成员';

  @override
  String get gallery => '相册';

  @override
  String get copyText => '复制文本';

  @override
  String get readingListCreated => '阅读清单已创建';

  @override
  String get readingListDeleted => '阅读清单已删除';

  @override
  String get addToReadingList => '添加到阅读清单';

  @override
  String get createReadingList => '创建阅读清单';

  @override
  String get publicList => '公开清单';

  @override
  String get privateList => '私密清单';

  @override
  String get emptyReadingList => '此清单是空的';

  @override
  String get join => '加入';

  @override
  String get required => '必填';

  @override
  String get closeSearch => '关闭搜索';

  @override
  String readingListShareMessage(String listName, int count) {
    return '来看看我在 Codex 上准备的“$listName”阅读清单！里面有 $count 个超棒的故事。';
  }

  @override
  String readingListShareSubject(String listName) {
    return '我的 Codex 阅读清单: $listName';
  }

  @override
  String get noReadingListsCreated => '您尚未创建任何清单。';

  @override
  String get noPublicReadingLists => '该用户没有公开清单。';

  @override
  String get untitledCollection => '无标题合集';

  @override
  String get shareList => '分享清单';

  @override
  String get addMembers => '添加成员';

  @override
  String get broadcastChannel => '公告 (仅限管理员)';

  @override
  String get broadcastRoom => '公告室';

  @override
  String get onlyAdminsCanPostInRoom => '只有管理员可以在此房间发布内容。';

  @override
  String get roomCapacity => '房间容量';

  @override
  String get unlimited => '无限制';

  @override
  String usersCount(int count) {
    return '$count 人';
  }

  @override
  String get roomFull => '房间已满';

  @override
  String get joinRoom => '加入房间';

  @override
  String chapterAge(String age) {
    return '第 $age 章节';
  }

  @override
  String get synopsis => '封底推介';

  @override
  String get nextBook => '下一本书';

  @override
  String get currentlyReading => '正在阅读';

  @override
  String get editorsChoiceAction => '编辑推荐';

  @override
  String matchScore(int score) {
    return '$score% 匹配度';
  }

  @override
  String get nearby => '附近';

  @override
  String get editMatchProfile => '编辑匹配资料';

  @override
  String get photosMax5 => '照片 (最多 5 张)';

  @override
  String get booksReadCount => '阅读书籍数量';

  @override
  String get favoriteBook => '最喜欢的书';

  @override
  String get top10Books => '前 10 名书籍列表';

  @override
  String get bookLabel => '书籍';

  @override
  String get favGenresMax5 => '喜欢的类型 (最多 5 种)';

  @override
  String get max5GenresError => '您最多只能选择 5 种类型';

  @override
  String get matchBio => '匹配资料简介';

  @override
  String get matchBioHint => '此处写下的内容将显示在匹配卡片上...';

  @override
  String get uploadAtLeastOnePhoto => '您必须至少上传 1 张照片';

  @override
  String get profileSavedSuccess => '资料已成功保存';

  @override
  String get favoriteBooks => '收藏书籍';

  @override
  String get removeAdsDescription => '购买高级版可移除广告！';

  @override
  String get premiumCTA => '现在查看';

  @override
  String get reasonSameFavBook => '你们有共同的最爱书籍！📖';

  @override
  String reasonCommonBooks(String books) {
    return '共同阅读书籍: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return '共同爱好类型: $genres';
  }

  @override
  String get reasonReadingSameBook => '正在读同一本书 📖';

  @override
  String get reasonNewDiscovery => '发现新书友 👋';

  @override
  String matchScoreCommon(String common) {
    return '共同点: $common';
  }

  @override
  String get initialMatchMessage => '新匹配！打个招呼吧 👋';

  @override
  String get legalDisclosureTitle => '法律信息和免责声明';

  @override
  String get legalHeaderWarning =>
      '请在使用 Codex 平台之前仔细阅读本法律信息。在平台上参与获利、赠送、购买和订阅活动之前，请确保您了解自己的所有权利和责任。';

  @override
  String get legalTableOfContents => '目录';

  @override
  String get legalEarningMechTitle => '收益机制';

  @override
  String get legalEarningMechContent =>
      '1. 作者的盈利模式\n\n作为Codex平台的作者，您可以通过以下方式获得收入：\n\n• 锁定章节：您可以将故事的某些章节标记为优质内容。读者支付金币来阅读这些章节。\n\n• 提示/礼物：如果读者喜欢您的故事，可以直接向您发送硬币。\n\n• 订阅收入：Codex 订阅者作者享有特殊福利并获得更高的收入份额。\n\n2. 重要提示\n\n• 您的收入是扣除平台佣金后计算的。\n• 有最低提款金额（检查设置部分）。\n• 付款请求将在7-14 个工作日内得到处理。\n• 可能需要平台管理层批准。\n\n三、法律责任\n\n• 您对自己的收入负责。\n• 您必须履行纳税义务。\n• Codex 仅充当中介平台。';

  @override
  String get legalGiftSystemTitle => '礼物和小费系统';

  @override
  String get legalGiftSystemContent =>
      '1. 礼品系统如何运作\n\n读者可以通过发送硬币来支持他们喜欢的作者：\n\n• 至少可以发送1 个硬币。\n• 礼物没有最高限额。\n• 发送的礼物不可退还。\n\n2. 对于作者\n\n• 30%的平台佣金将从您收到的礼物中扣除。\n• 剩余金额存入您的钱包。\n• 您可以从钱包中提款。\n\n3. 致读者\n\n• 送出礼物后不能退还硬币。\n• 如果您将礼物送错人，平台不承担任何责任。\n• 礼品交易立即处理。\n\n4. 平台责任\n\n• Codex 仅充当用户之间礼品交易的中介。\n• 如果发送礼物后出现技术错误，请联系支持团队。\n• 平台不保证任何情况下礼品退款。';

  @override
  String get legalLockedContentTitle => '锁定内容和购买政策';

  @override
  String get legalLockedContentContent =>
      '1. 什么是锁定内容？\n\n作者可以将故事的某些章节标记为“Codex Original”。这些章节：\n\n• 要求读者支付金币才能解锁。\n• 通常每章花费 5 个硬币（作者可以调整）。\n• 解锁后可永久访问。\n\n2. 购买规则\n\n• 购买后锁定的章节无法退款。\n• 您可以无限制地访问内容。\n• 如果您遇到技术问题，请联系支持团队。\n\n3. 代币使用\n\n• 购买交易会立即从您的硬币余额中扣除。\n• 如果余额不足，交易将无法完成。\n• 您可以使用商店部分购买金币。\n\n4. 内容质量和责任\n\n• Codex 对作者所制作内容的质量不负任何责任。\n• 您可以向支持团队报告内容投诉。\n• 平台保留删除不当内容的权利。';

  @override
  String get legalSubscriptionTitle => '订阅和硬币系统';

  @override
  String get legalSubscriptionContent =>
      '1. 法典硬币系统\n\nCoin是Codex平台的虚拟货币：\n\n• 用真钱购买。\n• 用于解锁锁定的内容。\n• 用于向作者发送提示。\n• 购买硬币后不可退款。\n\n2. 购买金币\n\n• 通过Google Play Store 或App Store 购买。\n• 可以使用移动支付、信用卡或其他支付方式。\n• 购买的硬币会立即存入您的帐户。\n\n3.订阅系统（针对作者）\n\n作者可以申请成为“法典订户作者”：\n\n• 需要平台管理层批准。\n• 订户作者受益于较低的佣金率。\n• 提供特殊徽章和可见性优势。\n\n4. 重要警告\n\n• 硬币不能转换为真实货币（只有作者的收入可以提取）。\n• 如果您删除帐户，未使用的硬币将不会被退还。\n• 您的硬币余额没有到期日。';

  @override
  String get legalCommissionTitle => '平台佣金';

  @override
  String get legalCommissionContent =>
      '1. 佣金率\n\nCodex 平台从以下交易中收取佣金：\n\n• 来自锁定章节销售：30%\n• 来自小费/礼物收入：30%\n• 这些费率可能会发生变化（将提前通知用户）。\n\n2. 佣金计算\n\n示例：\n• 读者发送10 个硬币作为小费。\n• 平台佣金：3 个币（30%）\n• 记入作者钱包：7 个硬币\n\n3. 为什么要收取佣金？\n\n• 服务器成本\n• 应用程序开发和维护\n• 付款处理费\n• 客户支持和审核\n• 安全和数据保护\n\n4. 订阅福利\n\nCodex 订户作者的佣金率较低：\n\n• 标准佣金：30%\n• 订户作者佣金：20%（申请后确定）\n\n5. 透明度\n\n• 您可以从钱包屏幕查看佣金详细信息。\n• 显示每笔交易的净利润金额。';

  @override
  String get legalDisclaimerTitle => '免责声明';

  @override
  String get legalDisclaimerContent =>
      '1. 平台责任\n\n法典平台：\n\n• 仅充当用户之间的中介平台。\n• 对用户制作的内容不承担责任。\n• 仅为用户之间的金融交易提供技术基础设施。\n\n2. 内容责任\n\n• 作者声明他们拥有其创作内容的版权。\n• Codex 对侵犯版权的内容不承担任何责任。\n• 举报的内容将被审核并在必要时删除。\n\n3. 付款和财务责任\n\n• 该平台使用第三方服务进行支付交易（Google Play、App Store）。\n• 这些服务的条款和条件适用。\n• Codex 对支付交易期间的技术错误不承担任何责任（但提供支持）。\n\n4. 服务中断\n\n• 平台可能因维护或紧急情况而暂时停止服务。\n• 如果可能，将提前通知用户。\n• 平台不承担因服务中断造成的损失。\n\n5. 用户的责任\n\n• 您对您的帐户安全负责。\n• 不要与任何人分享您的密码。\n• 如果出现未经授权的访问，请立即联系支持团队。\n\n6. 法律警告\n\n• 使用平台的风险完全由用户自行承担。\n• Codex 不提供任何保证（服务保证、收益保证等）。\n• 平台保留根据法律规定进行变更的权利。';

  @override
  String get legalTaxTitle => '税务责任';

  @override
  String get legalTaxContent =>
      '1. 用户纳税责任\n\n⚠️ 重要提示：您通过 Codex 平台赚取的所有收入的纳税责任均由您承担。\n\n• 该平台不会代表您提交纳税申报表。\n• 您必须根据当地税法申报您的收入。\n• Codex 不提供税务咨询服务。\n\n2. 收入文件\n\n• 您可以从钱包屏幕下载交易历史记录。\n• 这些文件可用于您的纳税申报。\n• 请联系支持团队以获取更详细的文档请求。\n\n3. 国际用户\n\n• 您有义务遵守您所在国家/地区的税法。\n• Codex 不对国际税务法规负责。\n• 您可能需要根据您赚取收入的国家/地区的法律纳税。\n\n4. 税务责任\n\n• 当您超过一定的收入门槛时，您可能需要成为纳税人。\n• 我们建议就此事咨询您当地的税务局或财务顾问。\n\n5. 平台记录\n\n• 当法律要求时，食典委可以与税务机关共享信息。\n• 您的所有交易都会被记录。\n• 强烈建议透明、合法的交易。\n\n6. 建议\n\n• 定期保存收入-支出记录。\n• 在单独的帐户中跟踪您的收入。\n• 获得税务方面的专业支持。\n• 按时履行您的法律义务。';

  @override
  String get legalRefundTitle => '退款政策';

  @override
  String get legalRefundContent =>
      '1. 一般退款政策\n\n⚠️非常重要：在 Codex 平台上购买的硬币和数字内容不可退款。\n\n理由：\n• 即时交付数字内容\n• 已消费的内容无法退回\n• 平台运营可持续性\n\n2. 不可退款产品\n\n• 购买的金币包\n• 解锁故事章节\n• 发送提示/礼物\n• 使用高级功能\n\n3. 特殊情况\n\n仅在以下情况下您可以申请退款：\n\n• 如果由于技术错误导致重复付款\n• 如果购买交易已完成但内容未交付\n• 如果由于未经授权的访问而从您的帐户进行未经授权的交易\n\n4. 退款申请流程\n\n如果您有特殊情况：\n\n• 联系支持团队\n• 提供交易详细信息（日期、金额、交易ID）\n• 发送屏幕截图和证据\n• 7-14 个工作日内回复\n\n5. APP STORE / GOOGLE PLAY 退款\n\n• 购买硬币的退款请求必须向相关商店（App Store 或Google Play）提出。\n• Codex 受这些商店的退款政策约束。\n• 商店政策可能有所不同。\n\n6. 我们的警告\n\n购买前：\n• 仔细检查您所购买的商品\n• 验证硬币数量和价格\n• 请记住，无法退款\n• 如果您有疑问，请先联系支持团队';

  @override
  String get legalUserRightsTitle => '用户权利和数据隐私';

  @override
  String get legalUserRightsContent =>
      '1.KVKK 和数据隐私\n\nCodex 根据 KVKK（个人数据保护法）和 GDPR（欧洲通用数据保护条例）保护用户数据。\n\n• 您的个人数据已加密\n• 未经许可不得与第三方共享\n• 存储在安全服务器上\n\n2. 用户权利\n\n您作为用户的权利：\n\n• 访问您的数据的权利\n• 要求更正数据的权利\n• 请求删除数据的权利（“被遗忘权”）\n• 数据可移植性的权利\n• 反对自动化决策流程的权利\n\n3. 数据收集和使用\n\n法典收集以下数据：\n\n• 帐户信息（电子邮件、用户名）\n• 个人资料信息（简历、照片）\n• 使用数据（阅读习惯、喜好）\n• 交易历史（购买、收入）\n\n该数据用于：\n• 服务提供和改进\n• 个性化推荐系统\n• 安全和欺诈预防\n• 履行法律义务\n\n4. cookie\n\n• 平台使用cookies来改善用户体验\n• 基本cookie：应用程序功能所需\n• 分析cookie：用于使用情况统计\n• 您可以通过设置管理 cookie 首选项\n\n5. 账户删除\n\n您可以随时删除您的帐户：\n\n• 使用“设置”>“删除帐户”选项\n• 可在 30 天内恢复\n• 您的所有数据将在 30 天后永久删除\n• 未使用的硬币余额不予退还\n\n6. 数据安全\n\nCodex 通过以下方式保护您的数据：\n\n• 使用SSL/TLS 加密\n• 定期进行安全审计\n• 监控和阻止未经授权的访问\n• 定期应用安全更新\n\n7.联系我们寻求支持\n\n对于有关数据隐私或您的用户权利的问题：\n• 应用内支持系统\n• 电子邮件：support@codexapp.com\n• 对于隐私政策：设置 > 隐私政策\n\n8. 政策变更\n\n• Codex 保留更新此法律信息的权利\n• 用户将收到重大变更通知\n• 建议定期查看此页面';

  @override
  String get legalFooterText =>
      '该法律信息解释了您和平台在使用 Codex 平台时的权利和责任。如果您有任何问题或疑虑，请联系我们的支持团队。';

  @override
  String get legalLastUpdated => '最后更新时间：2026 年 2 月';

  @override
  String get legalAndDisclaimer => '法律及免责声明';

  @override
  String get noBioYet => '尚未添加传记。';

  @override
  String get currentPassword => '当前密码';

  @override
  String get wrongPassword => '当前密码错误。';

  @override
  String get likedYourPost => '喜欢你的帖子';

  @override
  String get commentedOnYourPost => '评论了你的帖子';

  @override
  String get repliedToYourLine => '回复了你的电话';

  @override
  String get sentYouAGift => '给你送了一份礼物';

  @override
  String get repostedYourPost => '转发了你的帖子';

  @override
  String get repliedToYourPost => '回复了你的帖子';

  @override
  String get mentionedYou => '提到你';

  @override
  String get publishedANewStory => '发表了一个新故事';

  @override
  String get publishedANewChapter => '发表了新的章节';

  @override
  String get codexChatTitle => '与 Codex 对话';

  @override
  String get codexChatSubtitle => '与角色聊天';

  @override
  String get codexChatBadge => '人工智能';

  @override
  String get codexPreparing => '正在准备 Codex...';

  @override
  String get codexActivate => '激活 Codex';

  @override
  String get codexLoadingInfo => '正在加载 Codex 引擎。这只会发生一次。';

  @override
  String get codexFirstTimeInfo =>
      '我需要下载 Codex 引擎 (~2.5 GB) 到您的手机上，以便与角色聊天。它只需下载一次，即可完全离线运行。';

  @override
  String get stopDownload => '停止下载';

  @override
  String get codexOfflineSupport => '下载后无需互联网';

  @override
  String get poweredByCodex => '由 Codex 提供技术支持';

  @override
  String get aboutCodex => '关于 Codex';

  @override
  String get codexDescription =>
      'Codex 是专门为 Codex Story 开发的专有 AI 引擎。所有处理均直接在您的设备上完成。';

  @override
  String get codexLabelEngine => '🚀 引擎';

  @override
  String get codexLabelPrivacy => '🔒 隐私';

  @override
  String get codexLabelInternet => '🌐 互联网';

  @override
  String get codexLabelChat => '💬 聊天';

  @override
  String get codexStatusUnlimitedChat => '无限消息';

  @override
  String get codexStatusPrivacyInfo => '数据绝不会离开设备';

  @override
  String get codexStatusNoInternet => '不需要 (完全离线)';

  @override
  String get codexStatusCheckingDevice => '正在检查设备...';

  @override
  String get codexStatusCheckingModel => '正在检查模型文件...';

  @override
  String get codexStatusLoadingContext => '正在加载章节和角色背景...';

  @override
  String get codexStatusStartingSession => '正在启动角色会话...';

  @override
  String get codexToChatWith => '以便与交流';

  @override
  String codexChatHint(String characterName) {
    return '与 $characterName 对话...';
  }

  @override
  String get codexModelNotReady => '找不到模型文件。请先下载。';

  @override
  String get storyWorldTitle => '故事世界';

  @override
  String get charactersTab => '人物';

  @override
  String get glossaryTab => '词汇表';

  @override
  String get timelineTab => '时间轴';

  @override
  String get factionsTab => '派系';

  @override
  String get worldMapTab => '世界地图';

  @override
  String get relationMapTab => '关系图谱';

  @override
  String get factionName => '派系名称';

  @override
  String get factionMotto => '座右铭';

  @override
  String get factionMottoHint => '例如：团结就是力量……';

  @override
  String get factionDescription => '描述';

  @override
  String get factionColor => '颜色';

  @override
  String get factionMembers => '会员';

  @override
  String get addFaction => '添加派系';

  @override
  String get editFaction => '编辑派系';

  @override
  String get noFactionsYet => '尚未添加派系。';

  @override
  String get selectMembers => '选择会员';

  @override
  String memberCount(int count) {
    return '$count 成员';
  }

  @override
  String get addRelation => '添加关系';

  @override
  String get editRelation => '编辑关系';

  @override
  String get relationType => '类型';

  @override
  String get relationRomantic => '❤️浪漫';

  @override
  String get relationEnemy => '⚔️敌人';

  @override
  String get relationFamily => '👨‍👩‍👧 家庭';

  @override
  String get relationAlly => '🤝 盟友';

  @override
  String get relationRival => '🔥 竞争对手';

  @override
  String get relationMentor => '🎓 导师';

  @override
  String get relationBetrayal => '💔 背叛';

  @override
  String get relationServant => '🛡️仆人';

  @override
  String get relationPolitical => '🏛️政治';

  @override
  String get relationMysterious => '❓ 神秘';

  @override
  String get relationDescription => '描述';

  @override
  String get relationStrength => '关系强度';

  @override
  String get relationDirection => '方向';

  @override
  String get oneWay => '单程';

  @override
  String get twoWay => '两种方式';

  @override
  String get showAll => '全部';

  @override
  String get connections => '连接';

  @override
  String get noRelationsYet => '尚未添加角色关系。';

  @override
  String get selectCharacter => '选择角色';

  @override
  String get fromCharacter => '从';

  @override
  String get toCharacter => '到';

  @override
  String get characterStatus => '地位';

  @override
  String get statusAlive => '活';

  @override
  String get statusDead => '死的';

  @override
  String get statusMissing => '丢失的';

  @override
  String get statusUnknown => '未知';

  @override
  String get firstAppearance => '首次亮相';

  @override
  String get firstAppearanceHint => '例如：第 3 章';

  @override
  String get personalityTraits => '性格特征';

  @override
  String get addTrait => '添加特质';

  @override
  String get traitName => '性状名称';

  @override
  String get traitNameHint => '例如：勇气';

  @override
  String get traitValue => '值（1-10）';

  @override
  String get characterGallery => '人物画廊';

  @override
  String get addImage => '添加图片';

  @override
  String get characterProfile => '人物简介';

  @override
  String get worldMap => '世界地图';

  @override
  String get uploadMap => '上传地图';

  @override
  String get addPin => '添加 Pin 图';

  @override
  String get editPin => '编辑图钉';

  @override
  String get pinTitle => '地点名称';

  @override
  String get pinDescription => '地点描述';

  @override
  String get noPinsYet => '尚未添加引脚。';

  @override
  String get noMapYet => '尚未上传世界地图。';

  @override
  String get tapToAddPin => '点击地图即可添加图钉';

  @override
  String get authorControls => '作者控制';

  @override
  String get visibilitySettings => '可见性设置';

  @override
  String get hideItem => '隐藏';

  @override
  String get showItem => '展示';

  @override
  String get spoilerProtection => '扰流板保护';

  @override
  String get visibleAfterChapter => '章节后可见';

  @override
  String get worldStats => '世界统计';

  @override
  String get hiddenItems => '隐藏物品';

  @override
  String get visibleItems => '可见项目';

  @override
  String get exploreWorld => '探索世界';

  @override
  String get worldBuilding => '世界大厦';

  @override
  String get noContentYet => '尚未添加内容。';

  @override
  String get writeToCreateStory => '写作来创造一个故事';

  @override
  String get recordToCreateStory => '记录创造故事';

  @override
  String get voiceNoteManagementDesc => '您的故事附有语音注释。你想做什么？';

  @override
  String get draftAutoLoaded => '草稿自动加载';

  @override
  String get draftFound => '发现草稿';

  @override
  String get draftRestoreQuestion => '您有一份未保存的草稿。您想加载它吗？';

  @override
  String get noDelete => '不，删除';

  @override
  String get yesLoad => '是的，加载';

  @override
  String get selectHint => '选择...';

  @override
  String get currentMembers => '现任会员';

  @override
  String get charactersCount => 'count 字符';

  @override
  String get wordCountLabel => 'count 字';

  @override
  String get overview => '概述';

  @override
  String get analytics => '分析';

  @override
  String get quickLook => '快速浏览';

  @override
  String get likesNoun => '喜欢';

  @override
  String get commentsNoun => '评论';

  @override
  String get libraryNoun => '图书馆';

  @override
  String get authorNoteTab => '作者注';

  @override
  String get storyTip => '故事提示';

  @override
  String get dashboardAuthorNoteDesc => '确保您的封面图片是高质量的。读者点击有吸引力的封面的次数增加了 40%。';

  @override
  String get formatInteractive => '互动故事';

  @override
  String get formatStandard => '标准';

  @override
  String get interactiveStoryDesc => '根据读者的选择创建具有分支路径和不同结局的互动小说。';

  @override
  String get standardStoryDesc => '传统的线性阅读体验是逐章书写的。';

  @override
  String get nodes => '节点';

  @override
  String get roadmap => '路线图';

  @override
  String get howToWriteInteractive => '如何写一个互动故事？';

  @override
  String get howToWriteStep1Title => '创建起始节点';

  @override
  String get howToWriteStep1Desc => '您添加的第一个节点将成为故事的入口点。';

  @override
  String get howToWriteStep2Title => '写故事文本';

  @override
  String get howToWriteStep2Desc => '写下读者将在节点内看到的段落。';

  @override
  String get howToWriteStep3Title => '添加决策选项';

  @override
  String get howToWriteStep3Desc => '为读者添加“向左”、“向右”等按钮。';

  @override
  String get howToWriteStep4Title => '将节点链接在一起';

  @override
  String get howToWriteStep4Desc => '选择每个决策导致哪个节点。';

  @override
  String get howToWriteStep5Title => '设置端点';

  @override
  String get howToWriteStep5Desc => '将故事结束的节点标记为“终点”。';

  @override
  String get gotItClose => '明白了，关闭';

  @override
  String get totalNodes => '节点总数';

  @override
  String get endPoints => '终点';

  @override
  String get noChoiceNodes => '别无选择';

  @override
  String get unlinkedOptions => '未链接';

  @override
  String get fullyLinked => '完全链接';

  @override
  String get missingLink => '缺失的链接';

  @override
  String get noOptions => '无选项';

  @override
  String get endNode => '终端节点';

  @override
  String get unlinked => '未链接';

  @override
  String get notSet => '未设置';

  @override
  String nodeOptions(int count) {
    return '选项：$count';
  }

  @override
  String get deleteNodeWarning => '您确定要删除该节点及其链接选项吗？';

  @override
  String get treeStartNode => '启动节点';

  @override
  String get treeNormalNode => '常规节点';

  @override
  String get treeEndNode => '终端节点';

  @override
  String get treeWarning => '缺失/错误';

  @override
  String routeTo(String target) {
    return '目标：$target';
  }

  @override
  String get nodeEditor => '节点编辑器';

  @override
  String get addNode => '添加新节点';

  @override
  String get editNode => '编辑节点';

  @override
  String get nodeTitle => '节点标题';

  @override
  String get nodeContent => '故事内容';

  @override
  String get nodeTitleHint => '例如：黑暗森林';

  @override
  String get nodeContentHint => '故事的这一部分会发生什么？描述一下当时的场景...';

  @override
  String get nodeIsEnd => '这是终点吗？';

  @override
  String get nodeIsEndDesc => '如果选择，则不会给出任何选项，故事到此结束。';

  @override
  String get options => '选项';

  @override
  String get addOption => '添加选项';

  @override
  String get optionTextHint => '例如：深入森林';

  @override
  String get targetNodeNotSet => '目标节点未设置';

  @override
  String targetNodeSet(String target) {
    return '目标：$target';
  }

  @override
  String get selectTargetNode => '选择目标节点';

  @override
  String get nodeStartStart => '重新开始';

  @override
  String nodeTransitions(int count) {
    return '步骤 $count';
  }

  @override
  String get decisionRequired => '需要做出的决定：';

  @override
  String get noOptionForReader => '';

  @override
  String get optionNotLinked => '';

  @override
  String get storyEnd => '结局';

  @override
  String storyEndSteps(int count) {
    return '您以 $count 步到达了这个结局！';
  }

  @override
  String get storyEndChoices => '';

  @override
  String get playAgainDiff => '用不同的选择再玩一次';

  @override
  String get badgeInteractive => '交互的';

  @override
  String get badgeDuet => '杜伊特';

  @override
  String get badgeAudioBook => '有声读物';

  @override
  String get likeLoginRequired => '您需要登录才能点赞。';

  @override
  String get giftLoginRequired => '您需要登录才能发送礼物。';

  @override
  String giftSentSuccess(int amount) {
    return '$amount 硬币已发送给作者！谢谢你🎉';
  }

  @override
  String giftSentError(String error) {
    return '发送礼物失败：$error';
  }

  @override
  String errorOccurred(String error) {
    return '发生错误: $error';
  }

  @override
  String get targetNodeNotFound => '未找到目标节点。';

  @override
  String get noDataFound => '没有找到数据。';

  @override
  String get goBack => '回去';

  @override
  String welcomeUser(String name) {
    return '欢迎，$name';
  }

  @override
  String get writeJourneyReady => '今天在你的创作之旅中你能做什么？';

  @override
  String get coAuthors => '共同作者';

  @override
  String get addCoAuthor => '添加';

  @override
  String get noCoAuthorsYet => '还没有共同作者。';

  @override
  String get searchUserHint => '使用用户名搜索...';

  @override
  String get coAuthorInviteTitle => '共同作者邀请';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => '无名故事';

  @override
  String get anonymousWriter => '一位作家';

  @override
  String currentlyEditing(String name) {
    return '当前编辑：$name';
  }

  @override
  String get unnamedCoAuthor => '共同作者';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      '我们建议至少为 Codex Originals 保留 3 个章节。如果读者喜欢前几章，他们就会想购买故事的其余部分。';

  @override
  String get swipeUpForNextCody => '向上滑动查看下一个 Cody\'s';

  @override
  String get featuresSection => '特征';

  @override
  String get codexWrapped => '法典包装';

  @override
  String get codexWrappedDesc => '你的年度阅读总结';

  @override
  String get readingChallenges => '阅读挑战';

  @override
  String get readingChallengesDesc => '设定你的阅读目标';

  @override
  String get writingStreak => '连续写作';

  @override
  String get writingStreakDesc => '跟踪您的日常写作习惯';

  @override
  String get bookClubs => '读书俱乐部';

  @override
  String get bookClubsDesc => '一起阅读并讨论';

  @override
  String get writingMarathon => '写作马拉松';

  @override
  String get writingMarathonDesc => 'NaNoWriMo 风格的活动';

  @override
  String get wrappedLoading => '总结一下这一年...';

  @override
  String get wrappedNoData => '还没有足够的数据';

  @override
  String get wrappedNoDataDesc => '继续阅读和写作来解锁你的 Codex Wrapped！';

  @override
  String get wrappedSwipe => '滑动';

  @override
  String wrappedYourYear(int year) {
    return '$year 是你的一年！';
  }

  @override
  String get wrappedStoriesRead => '读的故事';

  @override
  String get wrappedTopGenre => '热门流派';

  @override
  String get wrappedTopGenreDesc => '偷走你心的类型';

  @override
  String get wrappedReadingTime => '总阅读时间';

  @override
  String get wrappedReadingTimeDesc => '花几个小时深入研究故事';

  @override
  String get wrappedWordsRead => '文字马拉松';

  @override
  String get wrappedWordsReadDesc => '读到的话';

  @override
  String get wrappedWriterSoul => '作家的灵魂';

  @override
  String get wrappedWriterSoulDesc => '写下的话';

  @override
  String wrappedPercentile(int percentile) {
    return '您位于前 $percentile%！';
  }

  @override
  String get wrappedPercentileDesc => '法典读者中';

  @override
  String get wrappedLongestStreak => '最长连续纪录';

  @override
  String get wrappedLongestStreakDesc => '连续写作日——太棒了！';

  @override
  String get quizTitle => '你是哪个角色？';

  @override
  String get quizDesc => '来参加性格测试吧！';

  @override
  String get quizYouAre => '你是...';

  @override
  String quizShareText(String name) {
    return '我得到了 $name！你是哪个角色？ ＃法典';
  }

  @override
  String get quizChatBtn => '聊天';

  @override
  String get quoteStudioTitle => '报价卡';

  @override
  String get quoteStudioShareBtn => '分享';

  @override
  String get quoteCardTitle => '报价卡';

  @override
  String get quoteShare => '分享';

  @override
  String get challengesTitle => '阅读挑战';

  @override
  String get challengesEmpty => '尚未设定目标';

  @override
  String get challengesEmptyDesc => '设定阅读目标以增强您的动力！';

  @override
  String get challengesAddGoal => '添加目标';

  @override
  String get challengesPickGoal => '选择一个目标';

  @override
  String get challengesSetTarget => '设定你的目标';

  @override
  String challengesGoalSet(int target) {
    return '目标设定：$target！';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year 阅读目标';
  }

  @override
  String get challengeGenreExplorer => '流派探索者';

  @override
  String get challengeNewAuthors => '新作者发现';

  @override
  String get challengeReadingMarathon => '阅读马拉松';

  @override
  String get challengeChapterHunter => '章节猎人';

  @override
  String get streakTitle => '连续写作';

  @override
  String get streakDaysInRow => '连续几天';

  @override
  String streakLongest(int days) {
    return '最长：$days 天';
  }

  @override
  String get streakCalendar => '写日历';

  @override
  String get streakDailyGoal => '每日目标';

  @override
  String get streakRecordStreak => '连胜纪录';

  @override
  String get streakFreezing => '连胜冻结了！';

  @override
  String get streakFreezingDesc => '你今天还没写。用 10 个金币拯救你的连胜！';

  @override
  String get streakRescue => '救援';

  @override
  String get streakRescued => '连胜得救了！ 🔥';

  @override
  String get streakNotEnoughCoins => '金币不够';

  @override
  String get streakLessLabel => '较少的';

  @override
  String get streakMoreLabel => '更多的';

  @override
  String get streakWords => '字';

  @override
  String get bookClubTitle => '读书俱乐部';

  @override
  String get bookClubDiscover => '发现';

  @override
  String get bookClubMine => '我的俱乐部';

  @override
  String get bookClubCreate => '创建俱乐部';

  @override
  String get bookClubJoin => '加入';

  @override
  String get bookClubJoined => '加入俱乐部了！ 🎉';

  @override
  String get bookClubCreated => '俱乐部创建！ 🎉';

  @override
  String get bookClubNoClubs => '还没有俱乐部。创建第一个！';

  @override
  String get bookClubNoJoined => '您还没有加入任何俱乐部';

  @override
  String get bookClubName => '俱乐部名称';

  @override
  String get bookClubDescription => '描述';

  @override
  String get bookClubStoryId => '故事 ID（可选）';

  @override
  String bookClubMembers(int count) {
    return '$count 成员';
  }

  @override
  String get liveReadingTitle => '现场阅读';

  @override
  String get liveLabel => '居住';

  @override
  String get liveListeners => '听众';

  @override
  String get liveYouAreReading => '你正在阅读';

  @override
  String get liveYouAreListening => '听力';

  @override
  String get liveReading => '你正在阅读';

  @override
  String get liveListening => '听力';

  @override
  String get liveWriteMsg => '写留言...';

  @override
  String get liveChatHint => '输入消息...';

  @override
  String get liveSessionEnded => '会议结束';

  @override
  String get betaReaderTitle => '选择测试版读者';

  @override
  String get betaReaderInfo => '选定的读者可以在该章发布之前阅读该章并发表评论。您最多可以选择 5 个人。';

  @override
  String betaReaderSend(int count) {
    return '发送 ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '发送给 $count 测试版读者！ 📬';
  }

  @override
  String get betaReaderNoFollowers => '没有找到关注者';

  @override
  String get betaInviteTitle => '📝 Beta 阅读邀请';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => '写作马拉松';

  @override
  String get marathonStyle => 'NaNoWriMo 风格';

  @override
  String get marathonActiveEvents => '活动活动';

  @override
  String get marathonLeaderboard => '🏆 排行榜';

  @override
  String get marathonNoEvents => '目前没有活动活动';

  @override
  String get marathonComingSoon => '大型马拉松11月开跑！';

  @override
  String get marathonJoin => '加入';

  @override
  String marathonTargetWords(int target) {
    return '目标：$target 个单词';
  }

  @override
  String get marathonJoined => '你参加了马拉松！ ✍️';

  @override
  String get marathonWords => '字';

  @override
  String marathonTarget(int count) {
    return '目标：$count 个单词';
  }

  @override
  String marathonWordCount(int count) {
    return '$count 字';
  }

  @override
  String get giftChapterTitle => '🎁 剧集礼物！';

  @override
  String get giftChapterPrice => '5个硬币';

  @override
  String get giftSearchUser => '搜索用户...';

  @override
  String get giftSendBtn => '发送🎁';

  @override
  String get giftNotEnoughCoins => '金币不够';

  @override
  String get giftAlreadyOwned => '该用户已经拥有本章';

  @override
  String get giftNotifTitle => '🎁章节礼物！';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => '音频评论';

  @override
  String get audioCommentsRecord => '记录';

  @override
  String get audioCommentsStop => '停止';

  @override
  String get audioCommentsEmpty => '还没有音频评论。成为第一！ 🎙️';

  @override
  String get audioCommentAdded => '添加音频评论！';

  @override
  String get spoilerLabel => '⚠️ 剧透 — 点击即可揭晓';

  @override
  String purchaseBuyAll(int price) {
    return '购买全部（$price 硬币）';
  }

  @override
  String get purchaseBuyAllDesc => '一次解锁所有章节';

  @override
  String get purchaseBuyAllTitle => '购买所有章节';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '解锁 $price 硬币的所有章节？ （20% 折扣！）';
  }

  @override
  String get purchaseBuyBtn => '买';

  @override
  String get purchaseSuccess => '所有章节已解锁！ 🎉';

  @override
  String get pdfExportTitle => '下载 PDF 格式';

  @override
  String get pdfExportDesc => '离线阅读故事';

  @override
  String get pdfGenerating => '正在生成 PDF...';

  @override
  String get pdfGenerateError => '无法生成 PDF';

  @override
  String get voiceMappingTitle => '语音映射';

  @override
  String get voiceMappingSave => '节省';

  @override
  String get voiceMappingInfo => '为每个角色选择不同的声音。在 TTS 朗读过程中，将使用映射的语音朗读对话。';

  @override
  String get voiceMappingSaved => '语音映射已保存！ 🎙️';

  @override
  String get voiceMappingNarrator => '旁白';

  @override
  String get fanficLabel => '同人小说';

  @override
  String get fanficOriginalStory => '本事';

  @override
  String get fanficBadge => '同人小说';

  @override
  String get fanficCreateLabel => '这是同人小说吗？';

  @override
  String get fanficSelectOriginal => '选择原创故事';

  @override
  String get storyViews => '意见';

  @override
  String get storyLikes => '喜欢';

  @override
  String get storyStatus => '地位';

  @override
  String get storyCompleted => '完全的';

  @override
  String get storyOngoing => '进行中';

  @override
  String get storyCopyright => '版权';

  @override
  String get storyAllRightsReserved => '版权所有';

  @override
  String get storyTargetAudience => '目标受众';

  @override
  String get storyGeneral => '一般的';

  @override
  String storyChapter(int num) {
    return '第$num章';
  }

  @override
  String get settingsLibrary => '图书馆';

  @override
  String get editorPicksManagement => '编辑精选管理';

  @override
  String get editorPicksAddList => '添加列表';

  @override
  String get editorPicksCreateNew => '新建';

  @override
  String get editorPicksShowOnHome => '在首页显示';

  @override
  String get editorPicksShowOnHomeSubtitle => '关闭此功能后，精选内容将不会显示在主页上。';

  @override
  String get editorPicksNoneYet => '尚无编辑精选';

  @override
  String get editorPicksGetStarted => '开始使用“添加列表”或“新建列表”';

  @override
  String get editorPicksUntitled => '无题';

  @override
  String get editorPicksUnknown => '未知';

  @override
  String editorPicksStoryCount(int count) {
    return '$count 故事';
  }

  @override
  String get editorPicksDeactivate => '停用';

  @override
  String get editorPicksActivate => '激活';

  @override
  String get editorPicksChangePriority => '改变优先级';

  @override
  String get editorPicksEdit => '编辑';

  @override
  String get editorPicksDeleteLabel => '删除';

  @override
  String get editorPicksPriorityHint => '优先级（较高=最高）';

  @override
  String get editorPicksCancel => '取消';

  @override
  String get editorPicksSave => '节省';

  @override
  String get editorPicksDeleteTitle => '删除选择';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '“$title”将被删除。你确定吗？';
  }

  @override
  String get editorPicksDeleteButton => '删除';

  @override
  String get editorPicksImportPublicLists => '导入公共列表';

  @override
  String get editorPicksNoPublicLists => '未找到公共阅读列表';

  @override
  String get editorPicksUnnamed => '未命名';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '“$title”已添加到编辑精选中！';
  }

  @override
  String get editorPicksDefaultCurator => '法典编辑';

  @override
  String get editorPicksNewPickTitle => '新编辑精选';

  @override
  String get editorPicksTitleLabel => '标题';

  @override
  String get editorPicksTitleHint => '对于雨天...';

  @override
  String get editorPicksCuratorLabel => '编辑姓名';

  @override
  String get editorPicksCoverUrlLabel => '封面网址（可选）';

  @override
  String get editorPicksTagsLabel => '标签（逗号分隔）';

  @override
  String get editorPicksTagsHint => '浪漫、冒险';

  @override
  String get editorPicksCreateButton => '创造';

  @override
  String get editorPicksCreatedSuccess => '新选秀已创建！';

  @override
  String get editorPicksEditTitle => '编辑选择';

  @override
  String get editorPicksCoverUrlShort => '封面网址';

  @override
  String get editorPicksTagsShortLabel => '标签（逗号）';

  @override
  String get editorPicksUpdateButton => '更新';

  @override
  String get editorPicksSectionTitle => '编辑精选';

  @override
  String get storyDnaTitle => '你的故事基因';

  @override
  String get storyDnaSubtitle => '你的阅读习惯';

  @override
  String get writerStories => '故事';

  @override
  String get writerReads => '读';

  @override
  String get writerFollowers => '追随者';

  @override
  String get searchInStories => '在故事中搜索...';

  @override
  String get collaboratorsTab => '合作者';

  @override
  String get quickActions => '快速行动';

  @override
  String get previewAction => '预览';

  @override
  String get finishAction => '结束';

  @override
  String get continueAction => '继续';

  @override
  String get mapTab => '地图';

  @override
  String get relationsTab => '关系';

  @override
  String get detailedAnalysis => '详细分析';

  @override
  String get analyticsSubtitle => '发现你的故事表演和观众。';

  @override
  String get editMetadata => '编辑元数据';

  @override
  String get markAsCompleted => '标记为已完成';

  @override
  String get markAsOngoing => '标记为正在进行';

  @override
  String get dangerZone => '危险区';

  @override
  String get deleteStoryPermanently => '永久删除故事';

  @override
  String get globalRanking => '全球排名';

  @override
  String get newAudioChapterTitle => '新音频章节';

  @override
  String get untitledStory => '无题';

  @override
  String get anAuthor => '一位作家';

  @override
  String get tapToContinue => '点击继续';

  @override
  String get deleteDraft => '删除草稿';

  @override
  String get deleteDraftConfirm => '您确定要永久删除此草稿吗？';

  @override
  String get deleteAction => '删除';

  @override
  String get analysisTab => '分析';

  @override
  String get notEnoughChaptersForAnalysis => '分析章节不够。';

  @override
  String get engagementScore => '参与度分数';

  @override
  String get readingConsistency => '阅读一致性';

  @override
  String get chapterTransitionRate => '章节转换率 (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'ch$number';
  }

  @override
  String get manageSubscription => '管理订阅';

  @override
  String get mySubscribers => '我的订阅者';

  @override
  String get mySubscribersDesc => '查看您的订阅者';

  @override
  String get appearance => '外貌';

  @override
  String get mySubscriptionsTitle => '我的订阅';

  @override
  String get webVersionBeta => '网页版（测试版）';

  @override
  String get webServer => '网络服务器';

  @override
  String webServerRunning(String url) {
    return '运行：$url';
  }

  @override
  String get webServerDesc => '通过桌面浏览器编写您的故事';

  @override
  String get addressCopied => '地址已复制到剪贴板！';

  @override
  String get webVersionTitle => '食品法典网页版';

  @override
  String get betaLabel => '测试版';

  @override
  String get webVersionDesc => 'Codex 网页版目前处于测试阶段并正在积极开发中。此功能仅供使用该应用程序的作者使用。';

  @override
  String get whyWebVersion => '为什么选择网页版？';

  @override
  String get webFeature1 => '在大屏幕上舒适地书写 - 使用桌面的宽屏幕和全键盘更有效地书写您的故事。';

  @override
  String get webFeature2 => '即时同步 - 您在手机或网络上编写的所有内容都会立即显示在另一个平台上。';

  @override
  String get webFeature3 => '专业的写作体验 - 通过更广泛的编辑器、高级工具栏和桌面定制界面将您的作者体验提升到一个新的水平。';

  @override
  String get connectionInfo => '连接信息';

  @override
  String get connectionDesc => '在计算机的浏览器中打开上面的地址。您的手机和电脑必须处于同一 Wi-Fi 网络。';

  @override
  String get betaWarning =>
      '某些功能在测试期间可能会受到限制，或者可能会出现意外错误。它支持 13 种不同的语言，但可能会缺少翻译。您的反馈对我们非常有价值。';

  @override
  String get okButton => '好的';

  @override
  String get themeTitle => '主题';

  @override
  String get themeLight => '光';

  @override
  String get themeDark => '黑暗的';

  @override
  String get themeSystem => '系统';

  @override
  String get chooseTheme => '选择主题';

  @override
  String get followDeviceSetting => '遵循设备设置';

  @override
  String get brightTheme => '鲜明的主题';

  @override
  String get darkThemeDesc => '深色主题';

  @override
  String get wrappedTotalReadTime => '总阅读时间';

  @override
  String get wrappedReadHoursDesc => '投入故事的时间';

  @override
  String get wrappedWordMarathon => '文字马拉松';

  @override
  String get wrappedAuthorSoul => '作者灵魂';

  @override
  String get wrappedWordsWrittenDesc => '写下的话';

  @override
  String wrappedTopPercentile(int percentile) {
    return '顶部 $percentile%';
  }

  @override
  String get wrappedAmongReaders => '法典读者中';

  @override
  String wrappedStreakDays(int days) {
    return '$days 天';
  }

  @override
  String get wrappedStreakDesc => '连续写——太棒了！';

  @override
  String get wrappedKeepExploring => '继续探索！';

  @override
  String get challengeYearlyBooksDesc => '今年你会读多少个故事？';

  @override
  String get challengeMonthlyGenres => '流派探索者';

  @override
  String get challengeMonthlyGenresDesc => '本月阅读不同类型的故事';

  @override
  String get challengeNewAuthorsDesc => '今年发现新作者';

  @override
  String get challengeReadingHours => '阅读马拉松';

  @override
  String get challengeReadingHoursDesc => '今年你要读书多少小时？';

  @override
  String get challengeChaptersRead => '章节猎人';

  @override
  String get challengeChaptersReadDesc => '今年你会完成多少章？';

  @override
  String get challengeTypeTitle1 => '年度阅读目标';

  @override
  String get challengeTypeTitle2 => '流派探索者';

  @override
  String get challengeTypeTitle3 => '新作者发现';

  @override
  String get challengeTypeTitle4 => '阅读马拉松';

  @override
  String get challengeTypeTitle5 => '章节猎人';

  @override
  String get challengeTypeDesc1 => '读故事';

  @override
  String get challengeTypeDesc2 => '发现不同的流派';

  @override
  String get challengeTypeDesc3 => '发现新作者';

  @override
  String get challengeTypeDesc4 => '阅读时间';

  @override
  String get challengeTypeDesc5 => '完成章节';

  @override
  String get bookClubNotStarted => '尚未开始';

  @override
  String get bookClubDefaultName => '读书俱乐部';

  @override
  String get bookClubWeek1 => '第一周';

  @override
  String get challengeDefault => '挑战';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => '正在打字...';

  @override
  String get startChatConversation => '发送第一条消息以开始对话。';

  @override
  String get chatBubblePost => '邮政';

  @override
  String get chatBubblePostNotFound => '找不到帖子';

  @override
  String get chatBubbleAnonymous => '匿名的';

  @override
  String get chatBubbleStory => '故事';

  @override
  String get chatBubbleRead => '读';

  @override
  String get errorLoadingContent => '加载内容时出错。';

  @override
  String get newLikeTitle => '新喜欢！';

  @override
  String chapterWithNumber(int number) {
    return '第$number章';
  }

  @override
  String get nextChapter => '下一章';

  @override
  String get prevChapter => '上一章';

  @override
  String get shareSelectedText => '分享选定的文本';

  @override
  String get selectTextFirst => '首先选择文本';

  @override
  String get shareAsDiscussionDescription => '在讨论中分享为帖子';

  @override
  String get shareStoryToFriendDescription => '将故事作为消息发送';

  @override
  String get selectTextToShare => '选择要分享的文字';

  @override
  String get autoArrange => '自动排列';

  @override
  String get factionPowerInfluence => '权力与影响力价值观';

  @override
  String get factionPower => '力量';

  @override
  String get factionInfluence => '影响';

  @override
  String get factionLeader => '派系领袖';

  @override
  String get factionLeaderRole => '领导者';

  @override
  String get factionNoLeaderSelected => '没有选择领导者';

  @override
  String get factionNoLeader => '无领导者';

  @override
  String get factionNoMembers => '该派系还没有成员。';

  @override
  String factionPowerPercent(String value) {
    return '派系力量：$value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return '影响力：$value%';
  }

  @override
  String factionLeaderName(String name) {
    return '领导者：$name';
  }

  @override
  String get factionPowerLabel => '力量';

  @override
  String get factionInfluenceLabel => '影响';

  @override
  String get timelineDateLabel => '日期/时间';

  @override
  String get mapLoadError => '无法加载地图（CORS/网络）';

  @override
  String get mapCartographyPanel => '制图面板';

  @override
  String get mapAllLocations => '所有地点';

  @override
  String get mapNoLocationsFound => '没有找到地点。';

  @override
  String get mapPinLocationType => '位置类型';

  @override
  String get mapPinDefault => '标准点';

  @override
  String get mapPinCastle => '城堡/要塞';

  @override
  String get mapPinCity => '城市/聚落';

  @override
  String get mapPinForest => '森林/地区';

  @override
  String get mapPinDungeon => '地牢/地窖';

  @override
  String get mapPinTemple => '寺庙/圣地';

  @override
  String get relationTreeView => '家谱';

  @override
  String get relationNetworkView => '关系网络';

  @override
  String generationLevel(int level) {
    return '$level 代';
  }

  @override
  String get spouse => '配偶';

  @override
  String get siblings => '兄弟姐妹';

  @override
  String get descendants => '后裔';

  @override
  String get ancestors => '祖先';

  @override
  String get familyTreeTab => '家谱';

  @override
  String get moreFamilyTrees => '更多的';

  @override
  String get createFamilyTree => '创建家谱';

  @override
  String get familyTreeName => '姓';

  @override
  String get familyTreeNameHint => '例如克劳利家族';

  @override
  String get addFamilyMember => '添加会员';

  @override
  String get editFamilyMember => '编辑会员';

  @override
  String get memberName => '姓名';

  @override
  String get memberNameHint => '输入人名';

  @override
  String get relatedTo => '相关于';

  @override
  String get relationLabelTitle => '关系';

  @override
  String get relationLabelHint => '例如儿子、女儿、配偶、孙子……';

  @override
  String get familyFounder => '家族创始人';

  @override
  String get noFamilyTreesYet => '尚未创建家谱。';

  @override
  String get noMembersYet => '此树中还没有成员。\n首先添加创始人。';

  @override
  String get deleteFamilyTree => '删除家谱';

  @override
  String get deleteMember => '删除会员';

  @override
  String get familyTreeDeleteConfirm => '您确定要删除此家谱及其所有成员吗？';

  @override
  String get memberDeleteConfirm => '您确定要删除该会员吗？';

  @override
  String get familyTreeCreated => '创建家谱。';

  @override
  String get selectNone => '无（根祖先）';

  @override
  String get founderLabel => '创始人';

  @override
  String get swipeUpDiscover => '向上滑动即可发现';

  @override
  String get postSaved => '帖子已保存！';

  @override
  String get postUnsaved => '帖子已从保存中删除。';

  @override
  String dailySwipesRemaining(int count) {
    return '每日向左滑动：$count';
  }

  @override
  String get matchEveryone => '每个人';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => '共同的小说品味✍️';

  @override
  String get authorCompatibility => '作者兼容性✨';

  @override
  String get itsAMatch => '这是一场比赛！ 🎉';

  @override
  String get icebreakerPrompt => '破冰活动：问他们：\n“写作时最能激发你灵感的是什么？” ✍️';

  @override
  String get addBook => '添加图书';

  @override
  String get matchProfilePreviewReason => '个人资料预览✨';

  @override
  String get profileDefaultName => '姓名';

  @override
  String get genrePsychology => '心理学';

  @override
  String get genrePersonalGrowth => '个人成长';

  @override
  String get focusModeTitle => '专注模式（番茄钟）';

  @override
  String get focusModeTooltip => '专注模式（番茄钟）';

  @override
  String get focusModeDescription => '设置阅读时间并保持专注。时间结束后将获得25 XP！';

  @override
  String get focusModeComplete => '您已成功完成专注模式！获得了25 XP。';

  @override
  String get focusModeCongrats => '恭喜！';

  @override
  String get focusModeClose => '关闭';

  @override
  String get focusModePause => '暂停';

  @override
  String get focusModeResume => '继续';

  @override
  String get focusModeStop => '结束';

  @override
  String get focusModeTestLabel => '10秒（测试模式）';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes分钟';
  }

  @override
  String get messagesTab => '留言';

  @override
  String get newDiscussion => '新的讨论';

  @override
  String get filters => '过滤器';

  @override
  String get allPosts => '所有帖子';

  @override
  String get popularTopics => '热门话题';

  @override
  String get myPosts => '我的帖子';

  @override
  String get communityFeed => '社区动态';

  @override
  String get searchDiscussionsHint => '搜索讨论...';

  @override
  String get popupAnnouncements => '弹出公告';

  @override
  String get popupAnnouncementsDesc => '管理在应用程序和网络启动时向用户显示的自定义公告弹出窗口。';

  @override
  String get newPopupAnnouncement => '新弹出公告';

  @override
  String get editPopupAnnouncement => '编辑公告';

  @override
  String get popupTitle => '公告标题';

  @override
  String get popupMessage => '公告信息';

  @override
  String get popupImageUrl => '横幅图片 URL（可选）';

  @override
  String get popupButtonText => '按钮文字';

  @override
  String get popupActionUrl => '操作链接（URL - 可选）';

  @override
  String get popupActiveDays => '显示持续时间';

  @override
  String get popupPlatform => '目标平台';

  @override
  String get popupAllPlatforms => '所有平台';

  @override
  String get popupOnlyMobile => '仅限移动设备';

  @override
  String get popupOnlyWeb => '仅网络';

  @override
  String get popupPublishNow => '立即发布';

  @override
  String get popupAutoTranslateAll => '翻译成所有语言';

  @override
  String get popupAutoTranslateSuccess => '✨ 成功自动翻译成 13 种语言！检查要查看的选项卡。';

  @override
  String get popupPreview => '预览';

  @override
  String get popupPreviewMode => '预览模式（管理员测试）';

  @override
  String get popupStatistics => '统计数据';

  @override
  String get popupViews => '意见';

  @override
  String get popupClicks => '点击次数';

  @override
  String get popupCtr => '点击率 (CTR)';

  @override
  String get popupRemainingDays => '剩余时间';

  @override
  String get popupUnlimited => '无限制/无限期';

  @override
  String get popupResetStats => '重置统计数据';

  @override
  String get popupDeleteConfirm => '您确定要删除此公告吗？';

  @override
  String get popupResetStatsConfirm => '您确定要重置统计计数器吗？';

  @override
  String get popupNoAnnouncements => '尚未添加弹出公告。';

  @override
  String get popupInspectNow => '立即检查';

  @override
  String get subscriptionMobileOnlyNotice => '要订阅作者并访问优质内容，请使用 Codex 移动应用程序。';

  @override
  String get subscriptionRequiredNotice => '订阅申请未获批准或未激活。';

  @override
  String get directMessages => '直接消息';

  @override
  String get selectChatToStart => '从列表中选择一个对话以开始聊天。';

  @override
  String get searchChats => '搜索聊天或用户...';

  @override
  String get typeYourMessage => '输入消息...';

  @override
  String get onlineNow => '在线的';

  @override
  String get adminPortal => '法典管理门户';

  @override
  String get adminPortalSubtitle => '完整的系统、内容和用户管理中心';

  @override
  String get creativeCommons => '知识共享 (CC 署名)';

  @override
  String get hikayeyiSil => '删除故事';

  @override
  String get kullanicilarinCihazDilineGore => '它根据用户的设备语言发送表情符号花通知。';

  @override
  String get profilBasariylaTamamlandi => '个人资料已成功完成！';

  @override
  String get yetkisizErisim => '⛔ 未经授权的访问';

  @override
  String get yeniHikayeBaslat => '开始新故事';

  @override
  String get profilinizinUstKismindaGorunecek =>
      '大图像将出现在您的个人资料顶部。建议：1500x500 像素';

  @override
  String get countKullaniciyaBildirimGonderildi => '✅ 通知已发送给计数用户！';

  @override
  String get buHikayeYetiskinIcerik => '这个故事包含成人内容。';

  @override
  String get gider => 'GOES';

  @override
  String get dugumKaydedildi => '节点已保存。';

  @override
  String get str1Bolum => '1 集';

  @override
  String get yeniBolumYaz => '谱写新篇章';

  @override
  String get hikayeYayinlansinMi => '发布故事？';

  @override
  String get kanalBulunamadi => '找不到频道。';

  @override
  String get str7Gun1Hafta => '7 天（1 周）';

  @override
  String get hataNexterror => '错误：下一个错误';

  @override
  String get paraKazanmaSatinAlma => '赚钱、采购和责任';

  @override
  String get istatistiklerSifirlandi => '统计数据已重置。';

  @override
  String get henuzYorumYoknilkYorumu => '尚未发表评论。\\n成为第一个发表评论的人！';

  @override
  String get ellerSerbestAkilliKaydirma => '免提智能滚动';

  @override
  String get bolumBasligiYazin => '写一个章节标题...';

  @override
  String get hikayeyiSil1 => '删除故事';

  @override
  String get bosBolumEkle => '添加空部分';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz => '你不能给你自己的故事送礼物！';

  @override
  String get ortalamaOkumaSuresi => '平均阅读时间';

  @override
  String get kapakFotografiGuncellendi => '封面照片已更新！';

  @override
  String get buHikayeIcinHediye => '此故事未激活礼物发送功能。';

  @override
  String get henuzTartismaBulunmuyor => '还没有讨论。';

  @override
  String get girisYapmalisiniz => '您必须登录。';

  @override
  String get sihirbazMaceraniziHazirladi => '巫师已经为你的冒险做好了准备！';

  @override
  String get magazaUrunIdSku => '商店产品 ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => '向所有用户发送通知';

  @override
  String get bolumleriYonet => '管理版块';

  @override
  String get girisYapmanizGerekiyor => '您需要登录';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik => '添加节点时，将自动创建路线图。';

  @override
  String get islemYapiliyor => '交易进行中...';

  @override
  String get ulkeDagilimi => '🌍 国家分布';

  @override
  String get tarihformatdatedata => '日期：_formatDate（数据[';

  @override
  String get metinKopyalandi => '复制文本';

  @override
  String get secenekI1Orn => '选项 i + 1（例如：向左移动）';

  @override
  String get profilFotografi => '个人资料照片';

  @override
  String get sonGuncellenen => '最后更新';

  @override
  String get sesDosyasiBasariylaYuklendi => '音频文件已成功上传。';

  @override
  String get buyut => '放大';

  @override
  String get hikayeBasariylaSilindi => '该故事已成功删除。';

  @override
  String get henuzKullaniciDilVerisi => '尚无用户语言数据。';

  @override
  String get codexYoneticiKonsolu => '法典管理控制台';

  @override
  String get str30Gun1Ay => '30 天（1 个月）';

  @override
  String get sesEsleme => '语音匹配';

  @override
  String get pleaseSelectAChannel => '请选择频道图片';

  @override
  String get coinMiktari => '硬币数量';

  @override
  String get siralamayiGuncelle => '更新排名';

  @override
  String get str2026CodexTumHaklari => '© 2026 食品法典委员会。版权所有。';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin => '您的投票已成功登记！故事的命运正在被决定。';

  @override
  String get gelir => '收入';

  @override
  String get birMesajYazinGondermek => '输入消息...（Enter 发送，Shift+Enter 换行）';

  @override
  String get hesapGuvenligiVeKullanici => '管理您的帐户安全和用户首选项。';

  @override
  String get profilFotografiGuncellendi => '个人资料照片已更新！';

  @override
  String get profiliGor => '查看简介';

  @override
  String get gelismisOzellikler => '高级功能';

  @override
  String get sekmeBulunamadi => '未找到选项卡';

  @override
  String get appleGirisHatasiE => '苹果登录错误：e';

  @override
  String get profiliGoruntule => '查看资料';

  @override
  String get detayIcinTikla => '点击查看详情';

  @override
  String get yapayZekaOzellikleriniTum => '为所有用户打开/关闭 AI 功能。';

  @override
  String get str1BuradanBasla => '1. 从这里开始';

  @override
  String get hesabinizdanCikisYapmakIstediginize => '您确定要退出您的帐户吗？';

  @override
  String get ornekAlintiEkle => '🎲 添加示例报价';

  @override
  String get str3Gun => '3天';

  @override
  String get hikayeDallanmaHaritasi => '故事分支图';

  @override
  String get enCokOkunan10 => '阅读最多的 10 个故事';

  @override
  String get yazarVeyaKullaniciAra => '搜索作者或用户...';

  @override
  String get buyuMaceraOkulVe => '魔法、冒险、学校和沉浸式宇宙';

  @override
  String get ornCodex32Buyuk => '例如：Codex 3.2 主要更新！';

  @override
  String get yeniBolumOlusturVe => '创建并挂载新分区';

  @override
  String get otomatikTaslakOlusturur => '自动创建草稿';

  @override
  String get yorumunuzuYazin => '写下你的评论...';

  @override
  String get lutfenBirHikayeSecin => '请选择一个故事。';

  @override
  String get ucretliHikayeOlarakYayinlayin => '作为付费故事发布';

  @override
  String get degistir => '改变';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ 以语言 [selectedLanguage] 向计数用户发送通知！';

  @override
  String get oynatilacakDosyaBulunamadi => '找不到可以播放的文件';

  @override
  String get yoneticiPaneliniAc => '打开管理面板';

  @override
  String get siralama => '排序依据';

  @override
  String get henuzMesajinizYok => '您还没有留言';

  @override
  String get str10801620Onerilir => '推荐1080×1620';

  @override
  String get okumaHizi => '阅读速度';

  @override
  String get lutfenEnAzBir => '请用至少一种语言填写标题和公告文字。';

  @override
  String get yonlendirmeLinkiUrlTum => '推荐链接（URL - 所有语言通用）';

  @override
  String get str14Gun2Hafta => '14 天（2 周）';

  @override
  String get str10Bolum => '10集';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => '目前还没有性别数据。';

  @override
  String get platformKurallariKullanimKosullari => '平台规则、使用条款和隐私政策。';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek => '将出现在您的故事和评论中的圆形头像。';

  @override
  String get sehirDagilimi => '🏙️城市分布';

  @override
  String get tumKullanicilaraBildirimGonderir => '向所有用户发送通知。';

  @override
  String get tumHayaletVerileriSiler => '删除所有幻影数据并将计数器与真实数据同步。';

  @override
  String get altin => '黄金';

  @override
  String get enCokBegenilen => '最喜欢的';

  @override
  String get magazaUrunId => '商店产品 ID';

  @override
  String get enFazla2Secenek => '最多 2 个选项';

  @override
  String get kisaBirAltNot => '您可以添加简短的脚注或上下文。';

  @override
  String get kapakResmiSec => '选择封面图片';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni => '将向用户显示的公告文本...';

  @override
  String get buBolumuSilmekIstediginize => '您确定要删除此部分吗？此操作无法撤消。';

  @override
  String get nasilYapilir => '怎么做？';

  @override
  String get dileOzelBildirim => '语言特定通知';

  @override
  String get fotografYuklenemediE => '无法加载照片：e';

  @override
  String get yeniBolumOlusturulduVe => '创建并链接新部分：placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis => '尚未向该频道发送任何消息。';

  @override
  String get ozelBirArkaPlan => '上传自定义背景照片或自定义颜色渐变。';

  @override
  String get yeniDuyuru => '新公告';

  @override
  String get str90Gun3Ay => '90 天（3 个月）';

  @override
  String get duyuruSilindi => '该公告已被删除。';

  @override
  String get hataSnapshoterror => '错误：快照错误';

  @override
  String get yorumGonderilemedi => '无法发送评论。';

  @override
  String get duyuruyuSil => '删除公告';

  @override
  String get buHikayeyeIlkYorumu => '成为第一个评论这个故事的人！';

  @override
  String get ilkBolumuYaz => '写第一章';

  @override
  String get gelismisDuzenleyici => '高级编辑器';

  @override
  String get bildirimIcerigi => '通知内容';

  @override
  String get bolumBasligi => '章节标题...';

  @override
  String get buHikayeninTelifHaklari => '这个故事的版权归我所有。';

  @override
  String get coinMiktari1 => '硬币数量';

  @override
  String get sesEslemeleriKaydedildi => '语音匹配已录制！';

  @override
  String get str3YazarNotuAciklama => '3. 作者注释/描述（可选）';

  @override
  String get kirpBaslangic => '修剪开始';

  @override
  String get eserlerinizdenKazancEldeEdin => '从你的作品中赚钱，提高你的作者地位并参加活动。';

  @override
  String get enCokOkunan => '最常阅读';

  @override
  String get cokDilliPopupDuyuru => '✅ 多语言弹窗公告发布成功！';

  @override
  String get sesliOkumaTts => '大声朗读（TTS）';

  @override
  String get fiyatCurrencysym => '价格（货币符号）';

  @override
  String get onizleTest => '预览（测试）';

  @override
  String get ceviriHatasiE => '翻译错误：e';

  @override
  String get hataE => '错误：e';

  @override
  String get sesDosyasiSecilirkenHata => '选择音频文件时出错：e';

  @override
  String get konumAlinamadiE => '无法获取位置：e';

  @override
  String get kayitSirasiVerileriniOnarir => '修复保存序列数据。';

  @override
  String get tumKullanicilaraBasariylaIletildi => '✅ 已成功交付给所有用户。';

  @override
  String get anaSayfayaDon => '返回首页';

  @override
  String get yeniSohbetBaslat => '开始新聊天';

  @override
  String get satis => '促销';

  @override
  String get vazgec => '取消';

  @override
  String get okuyucularinDikkatiniCekecekVurucu => '写一个有力的句子或引言来吸引读者的注意力。';

  @override
  String get reklamsizDeneyimOzelBolumler => '升级以获得无广告体验、独家剧集等。';

  @override
  String get koleksiyonAdi => '合集名称...';

  @override
  String get yeniYorum => '新评论';

  @override
  String get hikayenizOkuyucularaGorunurHale => '您的故事将被读者看到。您想继续吗？';

  @override
  String get kucult => '减少';

  @override
  String get sistemOnarildiResult => '✅ 系统已修复：结果[';

  @override
  String get topluSistemMesaji => '批量系统消息';

  @override
  String get str365Gun1Yil => '365 天（1 年）';

  @override
  String get burasiHenuzBaglanmadi => '这个地方还没有连接！';

  @override
  String get dileOzelTopluBildirim => '特定语言的批量通知';

  @override
  String get mesajIcerigi => '留言内容';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler => '可以聆听声优大师的剧集';

  @override
  String get ayarlarYakindaEklenecek => '设置将很快添加';

  @override
  String get simdiYukselt => '立即升级';

  @override
  String get yorumBegenisi => '评论点赞';

  @override
  String get oynatmaHatasiE => '播放错误：e';

  @override
  String get gorselAfisUrlIstege => '图片/横幅 URL（可选 - 通用）';

  @override
  String get hemenBaslayalim => '让我们现在就开始吧！';

  @override
  String get gecersizGorselUrl => '⚠️ 图片网址无效';

  @override
  String get ileri => '下一步';

  @override
  String get gumus => '银';

  @override
  String get yazarlar => '作者';

  @override
  String get siteyeDon => '返回网站';

  @override
  String get destekYaniti => '支持响应';

  @override
  String get kesifAkisindaAlintiPaylasin => '在发现源中分享引言';

  @override
  String get str1HikayeBaglantisiIstege => '1. 故事链接（可选）';

  @override
  String get usernameStreakGunSeri => '@用户名• 🔥 连胜日系列• ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => '每月自动更新';

  @override
  String get ornIncele => '例如：评论';

  @override
  String get yetiskinIcerik18 => '成人内容（18 岁以上）';

  @override
  String get yorumunuzGonderildi => '您的评论已发送！';

  @override
  String get baskaBirHikayedenIlham => '受到另一个故事的启发';

  @override
  String get baslikVeIcerikBos => '标题和内容不能为空！';

  @override
  String get lutfenOnceBirDilde => '请先用一种语言写下标题和消息，然后自动翻译。';

  @override
  String get herkeseGonder => '发送给大家';

  @override
  String get kapakFotografi => '封面照片';

  @override
  String get cikar => '删除';

  @override
  String get henuzYasVerisiBulunmuyor => '目前还没有年龄数据。';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      '标题 (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => '请输入引言或预告文本。';

  @override
  String get mesajiniz => '您的留言...';

  @override
  String get hataOlustuE => '发生错误：e';

  @override
  String get bildirimlerGonderiliyor => '🚀 通知正在发送中...';

  @override
  String get yalnizcaCodex => '仅法典';

  @override
  String get toplulugunEnCokOkudugu => '社区阅读和谈论最多的故事';

  @override
  String get ortakliktanCikar => '退出合作伙伴关系';

  @override
  String get bolumKaydedildi => '已录制剧集';

  @override
  String get sistemYonetimiModerasyonFinans => '访问系统管理、审核、财务和展示工具。';

  @override
  String get alintilandi => '引用';

  @override
  String get dahaFazlaGor => '查看更多';

  @override
  String get sihirbazlaBaslaGiris2 => '从向导开始（简介 + 2 个结局）';

  @override
  String get str1Gun => '1 天';

  @override
  String get gorselGonder => '发送图片';

  @override
  String get bekleyenAbonelikBasvurusuYok => '没有待处理的订阅申请。';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ 音频故事和叙述';

  @override
  String get bolumSilindi => '部分已删除';

  @override
  String get ornHarikaHaber => '例如：好消息！ 🌟';

  @override
  String get hikayeniziDetaylandirinVeDunyayla => '详细讲述您的故事并与世界分享';

  @override
  String get hikayeleriniKesfetYazVe => '发现、撰写和分享您的故事。';

  @override
  String get hikayeyiGoruntule => '查看故事';

  @override
  String get bildirimBasligi => '通知标题';

  @override
  String get ornYeniBolumYayinlandi => '例如：新剧集已发布，请立即阅读！ 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => '社会新锐作家';

  @override
  String get silinecek => '将被删除';

  @override
  String get buPaneleErismekIcin => '您必须登录才能访问此面板。';

  @override
  String get str2AlintiTeaserMetni => '2. 引言和预告文本';

  @override
  String get henuzAktifOkurVerisi => '目前还没有活跃的读者数据。';

  @override
  String get tirnakIcineAl => '❝ 将其括在引号中';

  @override
  String get ornBolum4 => '例如：第 4 章';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ 多语言公告已更新！';

  @override
  String get countKullaniciGuncellendiRepaired => '✅ 更新计数用户，修复丢失的个人资料！';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen => '隐藏的高分珍珠等待被发现';

  @override
  String get fiyat => '价格 (\\)';

  @override
  String get kirpBitisSil => '修剪结束（删除）';

  @override
  String get kapsamliSistemOnarimi => '全面的系统修复';

  @override
  String get romanVeyaOykuKurgusu => '创作小说或短篇故事';

  @override
  String get str4GorselDegradeTasarimi => '4.视觉与渐变设计';

  @override
  String get henuzBolumEklenmemis => '尚未添加任何章节。';

  @override
  String get lutfenBirAlintiVeya1 => '请写一段引言或简介。';

  @override
  String get teaserPaylas => '分享预告片';

  @override
  String get monetizationAndResponsibilities => '赚钱、采购和责任';

  @override
  String get voiceMappingsSaved => '语音匹配已录制！';

  @override
  String get storyLinkOptional => '1. 故事链接（可选）';

  @override
  String get quoteTeaserTextTitle => '2. 引言和预告文本';

  @override
  String get writeCatchySentenceOrQuote => '写一个有力的句子或引言来吸引读者的注意力。';

  @override
  String get authorNoteOptional => '3. 作者注释/描述（可选）';

  @override
  String get addShortNoteOrContext => '您可以添加简短的脚注或上下文。';

  @override
  String get imageAndGradientDesign => '4.视觉与渐变设计';

  @override
  String get uploadCustomBackgroundOrGradients => '上传自定义背景照片或自定义颜色渐变。';

  @override
  String get copyrightBelongsToMe => '这个故事的版权归我所有。';

  @override
  String get matureContent18 => '成人内容（18 岁以上）';

  @override
  String get storyContainsMatureContent => '这个故事包含成人内容。';

  @override
  String get exclusiveSeriesOnlyOnCodex => '您只能在 Codex 上阅读的独家系列';

  @override
  String get mostReadAndDiscussedStories => '社区阅读和谈论最多的故事';

  @override
  String get top10ReadStories => '阅读最多的 10 个故事';

  @override
  String get audioStoriesAndNarrations => '🎙️ 音频故事和叙述';

  @override
  String get episodesNarratedByMasters => '可以聆听声优大师的剧集';

  @override
  String get magicAdventureSchoolUniverses => '魔法、冒险、学校和沉浸式宇宙';

  @override
  String get newShiningAuthorsOfCommunity => '社会新锐作家';

  @override
  String get hiddenGemsWaitingToBeDiscovered => '隐藏的高分珍珠等待被发现';

  @override
  String get manageAccountSecurityPreferences => '管理您的帐户安全和用户首选项。';

  @override
  String get earnFromWorksAndJoinEvents => '从你的作品中赚钱，提高你的作者地位并参加活动。';

  @override
  String get platformRulesTermsPrivacy => '平台规则、使用条款和隐私政策。';

  @override
  String get accessAdminToolsAndFinance => '访问系统管理、审核、财务和展示工具。';

  @override
  String get startNewStory => '开始新故事';

  @override
  String get createNovelOrStoryPlot => '创作小说或短篇故事';

  @override
  String get shareQuoteInExploreFeed => '在发现源中分享引言';

  @override
  String get supportReply => '支持响应';

  @override
  String get invalidImageUrlWarning => '⚠️ 图片网址无效';

  @override
  String get incomeHeader => '收入';

  @override
  String get expenseHeader => 'GOES';

  @override
  String get salesHeader => '促销';

  @override
  String get bulkSystemMessage => '批量系统消息';

  @override
  String get sendsNotificationToAllUsers => '向所有用户发送通知。';

  @override
  String get languageSpecificBulkNotification => '特定语言的批量通知';

  @override
  String get sendsDecoratedNotificationsByLang => '它根据用户的设备语言发送表情符号花通知。';

  @override
  String get updateRankings => '更新排名';

  @override
  String get repairsRecordOrderData => '修复保存序列数据。';

  @override
  String get comprehensiveSystemRepair => '全面的系统修复';

  @override
  String get deletesGhostDataAndSyncsCounters => '删除所有幻影数据并将计数器与真实数据同步。';

  @override
  String get coverPhotoLabel => '封面照片';

  @override
  String get coverPhotoDesc => '大图像将出现在您的个人资料顶部。建议：1500x500 像素';

  @override
  String get profilePhotoLabel => '个人资料照片';

  @override
  String get profilePhotoDesc => '将出现在您的故事和评论中的圆形头像。';

  @override
  String get silverTier => '银';

  @override
  String get goldTier => '黄金';

  @override
  String get payAction => '支付';

  @override
  String get deleteStoryPermanentlyDesc => '此操作无法撤消。你的故事、章节和人物都被完全删除。';

  @override
  String get sendAction => '发送';

  @override
  String get quotedLabel => '引用';

  @override
  String get likesLabel => '喜欢';

  @override
  String get commentLikesLabel => '评论点赞';

  @override
  String get newReplyLabel => '新回复';

  @override
  String get chaptersHeader => '部分';

  @override
  String get appearanceHeader => '查看';

  @override
  String get libraryNav => '图书馆';

  @override
  String get evetOkumaEkraninda => '是的！在阅读屏幕上';

  @override
  String get epikDunyalar => '史诗世界';

  @override
  String get kaldiginYerdenDevamEt => '从上次停下的地方继续';

  @override
  String get zamanBirYanilsamaydiBiz => '时间是一种幻觉；我们是两个迷失在幻觉中的灵魂。';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      '要编辑定价设置，您必须首先从作者门户发布付费原创作品。';

  @override
  String get danAlmakGerekebilirVeya => '您可能需要从主屏幕获取它或直接从主屏幕获取它';

  @override
  String get sifremiUnuttum => '忘记密码了？';

  @override
  String get kalbimeDanisirim => '我咨询我的心';

  @override
  String get hikayeDunyasiBirHikayenin =>
      '故事世界是一个特殊的部分，可让您详细介绍故事的宇宙。它具有三个选项卡：\\n\\n• 人物：故事中人物的简介、特征和关系。\\n• 世界和词典：故事特定的术语、地点和概念。\\n• 时间轴：故事中事件的时间顺序。\\n\\n在故事详细信息页面上。';

  @override
  String get tartismaCodex => '讨论 - 法典';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount 章';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return '作者徽章错误：$e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => '绩效指标';

  @override
  String get hikayeDiliniSecin => '选择故事语言';

  @override
  String get maceraVeKesif => '冒险与探索';

  @override
  String get baglanmadi => '未连接！';

  @override
  String get islemIptalEdildi => '交易已被取消。';

  @override
  String get googlePlayStoreGuvenli => 'Google Play 商店安全支付';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs 注册用户';
  }

  @override
  String get bitisZamaniBaslangictanIleri => '结束时间必须早于开始时间！';

  @override
  String get kuslar => '鸟';

  @override
  String get ispanya => '西班牙';

  @override
  String get ctrOrani => '点击率';

  @override
  String get premium => '高级版\\';

  @override
  String get hizliGecildi => '速度很快';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '使用 $coinCost 硬币解锁';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return '添加：$widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return '后台消息处理程序错误：$e';
  }

  @override
  String get topluAlimIndirimiTum => '批量购买折扣（整本书）';

  @override
  String get aytugCan => '艾图格坎';

  @override
  String get empatiVeSefkat => '同理心和同情心';

  @override
  String get yetersizBakiyeVeyaBir => '资金不足或发生错误。';

  @override
  String get buBolumuSadeceAbonelerinize => '使此部分仅供您的订阅者使用。';

  @override
  String get codexCoinPackage => '法典硬币包';

  @override
  String get muzikZatenCaliyor => '音乐已经开始播放。';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍ProfileCheckWrapper 调试：uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => '销售报告';

  @override
  String get subscriptionpricecoins => '订阅价格币';

  @override
  String get goToProfileSettings => '转到“个人资料”>“设置”>“语言”可在土耳其语、英语和其他支持的语言之间切换。';

  @override
  String get hakkimizda => '关于我们';

  @override
  String get kategori => '类别';

  @override
  String get guvendigimInsanlaraSorarim => '我问我信任的人';

  @override
  String get kalpCarpintisi => '心悸';

  @override
  String get sistemTemaAyarlari => '系统和主题设置';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x 速度';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee';
  }

  @override
  String get butonuylaErisebilirsiniz => '您可以使用按钮访问它。';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      '如果您在收件箱中没有看到该电子邮件，请检查您的**垃圾邮件**文件夹。';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg 前';
  }

  @override
  String get savastaHangiSilahiSecersin => '在战斗中你会选择哪种武器？';

  @override
  String get insanSesiniOnPlana => '突出人声';

  @override
  String get ilkHikayeniziOlusturmakIcin => '创建您的第一个故事';

  @override
  String get aylikAbonelik => '每月订阅';

  @override
  String get gonderiniYenidenPaylasti => ']转发了您的帖子。';

  @override
  String get elaraYilmaz => '埃拉拉·耶尔马兹';

  @override
  String populerAkisHatasiE(Object e) {
    return '热门流错误：$e';
  }

  @override
  String get istatistiklerPerformans => '统计与表现';

  @override
  String get butonunuKullanin => '使用按钮。';

  @override
  String get morRuya => '紫梦';

  @override
  String get ruyalarindaNeGorursun => '你在梦中看到什么？';

  @override
  String get liderBenYonetirim => '领导者——我领导';

  @override
  String get studyoYankisi => '回声工作室';

  @override
  String get yazarinMelekYatirimcisiOl => '成为作者的天使投资人';

  @override
  String get str45CodexCoinsCredited => '每月 45 个 Codex 硬币会自动存入您的帐户。';

  @override
  String get ustCubuktakiZilIkonundan =>
      '您可以通过顶部栏中的响铃图标访问通知。您将收到新关注者、剧集点赞、评论和比赛等活动通知。';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      '通过选择一种格式开始编写章节。您可以使用高级富文本编辑器设置文本格式。';

  @override
  String get baskalariniKorumayaCalisirim => '我努力保护别人';

  @override
  String get hikayeninBuKisminiHenuz => '你还没有写出故事的这一部分......';

  @override
  String get digerBelirtilmemis => '其他/未指定';

  @override
  String get hikayeTamamlandiMi => '故事完整了吗？';

  @override
  String errorFetchingProfileE(Object e) {
    return '获取配置文件时出错：$e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      '您可以通过“个人资料”>“设置”>“帐户管理”永久删除您的帐户。删除时需要验证密码。此操作不可逆转，您的所有故事、评论和数据将被永久删除。';

  @override
  String get abonelikBasarili => '订阅成功！';

  @override
  String get esi => '妻子';

  @override
  String get sirlar => '秘密';

  @override
  String get enKaliteliGorunumIcin =>
      '为了获得最佳质量的视图，我们建议选择比例为 1:1（方形）且尺寸至少为 1080x1080 像素的图像。';

  @override
  String get rusca => '🇷🇺 俄语 (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => '简要说明（概要/简介）';

  @override
  String get kalkisaSonOnSaniye => '距离起飞还有十秒。直到下面的世界变成了一个小蓝点，我才回头。我们是最后活着的人。';

  @override
  String get ogle => '中午';

  @override
  String get eserUcretlendirmesi => '工作定价';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays 天';
  }

  @override
  String get birYereBaglanmadiSecmek => '未连接到任何地方（点击选择）';

  @override
  String get hikayeninMelekYatirimcilariPatron => '天使投资人的故事（Boss Wall）';

  @override
  String get yonetimPaneli => '管理面板';

  @override
  String get dogrulamaEpostasiTekrarGonderildi => '验证邮件已再次发送。请检查您的收件箱。';

  @override
  String get yeniProfilCercevenAktif => '您的新个人资料框架已激活！';

  @override
  String get karanlikOrmanaDogruKossun => '让他跑向黑暗森林';

  @override
  String get yasSiniri => '年龄限制';

  @override
  String get kategori1 => '类别 *';

  @override
  String get seftali => '🍑 桃子';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$硬币';
  }

  @override
  String get basarili => '成功的';

  @override
  String get ispanyolcaEs => '西班牙语（西班牙）';

  @override
  String get tumReklamlarKaldirilirKesintisiz => '所有广告均去除，阅读体验不间断。';

  @override
  String get ortalamaOkunmaHikaye => '平均阅读量/故事数';

  @override
  String get derinSulardaGecenBir => '深水中的生存斗争。';

  @override
  String get cevrimici => ') • 在线';

  @override
  String get gecmistenSil => '从历史记录中删除';

  @override
  String get sosyalMedyaBaglantilar => '社交媒体和链接';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle 已上线！现在开始阅读。';
  }

  @override
  String get userProfileSynced => '👤 用户个人资料已同步';

  @override
  String get kapakResmi => '封面图片';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - 简介 - Codex';
  }

  @override
  String get yazili => '书面的';

  @override
  String get tartismaKonusu => '讨论主题';

  @override
  String get googlePlayUzerinden => '通过谷歌播放';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '从 $widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position) 收听：\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount 批量折扣';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragraphs.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => '故事标题';

  @override
  String get hizSpeed => '速度';

  @override
  String get yeniMesajYaz => '写新消息';

  @override
  String get yildizTozuGunlukleri => '星尘编年史';

  @override
  String get affederimHerkesHataYapar => 'I\'m sorry, everyone makes mistakes';

  @override
  String get topluBildirimGonder => '发送大量通知';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return '个人资料图片_$userId';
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
  String get magarayaSaklan => '躲进山洞里';

  @override
  String get arabic1 => '阿拉伯语';

  @override
  String get kitapOkurArastirmaYaparim => 'I read books and do research.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Coins / Chapter';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) 观看次数';
  }

  @override
  String get earnedcoins => '赚取的金币';

  @override
  String get birHikayeninDetaySayfasinda => '在故事的详细信息页面上';

  @override
  String get arkadaslarimlaVakitGeciririm => '我和朋友们一起度过时光';

  @override
  String get geriBildirimlerIletisim => '反馈与联系';

  @override
  String get aylikAbonelikUcretiCodex => '每月订阅费（Codex 币）：';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return '批量通知删除错误（有些可能已被删除）：\\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      '您可以通过单击按钮创建新故事。将标题、封面图片、类别、标签和角色信息添加到您的故事中。然后';

  @override
  String get satinAlmalarGeriYukleniyor => '正在恢复购买...';

  @override
  String get bolumlerHalinde => '分节';

  @override
  String get okumaEkranininAltKismindaki =>
      '您可以通过单击阅读屏幕底部的评论图标来评论该剧集。您还可以在文本中选择一个段落，然后直接在该部分留下内嵌注释。';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ 同步用户配置文件时出错：$e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return '静默同步统计错误：$e';
  }

  @override
  String get haftalikLiderlikTablosu => '每周排行榜';

  @override
  String get toplamBegeni => '总喜欢数';

  @override
  String get okuyucuSeviyeGruplariRpg => '读者级别组 (RPG)';

  @override
  String get ingilizceEn => '英语（EN）';

  @override
  String get dunyayiDegistirenBirBulusla => '拥有改变世界的发明';

  @override
  String get mutluDonus => '快乐归来';

  @override
  String get terkSayisi => '辍学人数';

  @override
  String get karanlikSular => '黑暗水域';

  @override
  String get studyoMikseri => '录音室调音台';

  @override
  String get golgeSehir => '影子城';

  @override
  String get hikayeBasariylaYayinlandi => '故事发布成功！';

  @override
  String get zirveOdakClimax => '峰会焦点（高潮）';

  @override
  String get okumayaHazirMisin => '你准备好阅读了吗？';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      '添加共同作者，您可以与他们共同撰写或编辑您的故事。';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return '用户名更改受到限制。 $days 后您可以选择一个新名称。';
  }

  @override
  String get oldumSenHangiKaraktersin => '我变成了]！你是哪个角色？ #法典';

  @override
  String get evreninSonKiyisindaDurdugumda => '当我站在宇宙的最后边缘时，已经没有什么可以回头看的了。';

  @override
  String get kitaplar => '书籍';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 缓存的用户个人资料：$cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin 是一种应用内虚拟货币。您可以通过以下方式赚取收入：\\n\\n• 每日登录\\n• 阅读故事\\n• 评论\\n• 赚取成就徽章\\n• 在排行榜上排名靠前\\n\\n还有金币商店\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin => '您可以通过单击图标向作者发送硬币提示。这是支持作者的好方法。';

  @override
  String get tumVerileriToplarim => '我收集所有数据';

  @override
  String get matchBenzerOkumaZevklerine =>
      '匹配是一项社交功能，可让您与具有相似阅读品味的其他读者进行匹配。您可以使用类似 Tinder 的滑动界面喜欢或超越其他用户。如果互相点赞，就会匹配到，可以直接开始聊天。您可以使用过滤器设置指定您喜欢的类型和语言标准。';

  @override
  String get populer => '热门';

  @override
  String get dunya => '世界';

  @override
  String get henuzOkurKarariEklemediniznen =>
      '您尚未添加读者决定。\\n您最多可以通过 2 种不同的方式添加。';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return '无法创建音频播放器：$e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      '订阅通过 Google Play 进行管理。除非在到期日期前至少 24 小时取消，否则它将自动续订。';

  @override
  String get buyu => '魔法';

  @override
  String get yuksekOnemliBildirimler => '高重要通知';

  @override
  String get isimsiz => '未命名';

  @override
  String get belcika => '比利时';

  @override
  String get ucretlendirmeBasariylaGuncellendi => '价格更新成功！ 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet。请点击 Sie Ihren Posteingang（和 Spam-Ordner）并点击 Sie auf den Link。';

  @override
  String get degradeRengiSecin => '选择渐变颜色';

  @override
  String get yazardanOzel => '📖 作者特别推荐';

  @override
  String get ozelLinkUrlHttps => '自定义链接 URL (https://...)';

  @override
  String get etiketler => '标签';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ 系统已修复：\$结果[';
  }

  @override
  String get hemenHareketeGecerim => '我会立即采取行动';

  @override
  String hikayeAramaHatasiE(Object e) {
    return '故事搜索错误：$e';
  }

  @override
  String get bildirim => '通知';

  @override
  String get hayattaEnOnemliDegerin => '你人生中最重要的价值是什么？';

  @override
  String get buBolumSadeceYazarin => '此部分仅供作者的订阅者使用。您必须订阅作者才能阅读。';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] 回复了评论：$content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading => '阅读屏幕中的图标可向作者发送硬币小费。它\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen => '该电子邮件尚未得到验证。请点击收件箱中的链接。';

  @override
  String get engellediginizKullanicilariListeleyinVe => '列出并管理您已阻止的用户。';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      '我无法将目光从他身上移开。雨中只有我们两个人，时间仿佛静止了。';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio 是一款专业工具，可让您用音频记录故事。您可以录制音频、暂停、添加标记、调整速度和编辑录音。录制的声音可以作为语音旁白添加到故事的某些部分。';

  @override
  String get sifirlamaMailiGonderilemedi => '发送重置邮件失败：';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return '错误：$logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => '完成！';

  @override
  String get instagramKullaniciAdi => 'Instagram 用户名';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar 电子邮件也已验证';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return '后台收到消息：$message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici => '聊天创建错误：未找到用户数据';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- 出生日期=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return '只是找不到音频插件：$e';
  }

  @override
  String get profildekiKanalAdi => '个人资料中的频道名称';

  @override
  String get yonet => '管理';

  @override
  String get yazarAdiVeyaKullanici => '输入作者姓名或用户名';

  @override
  String get hikayeAyarlariMetaVerileri => '故事设置和元数据';

  @override
  String get toplulukGundemi => '社区议程';

  @override
  String get userProfileSynced1 => '✅ 用户个人资料已同步';

  @override
  String munakasaAramaHatasiE(Object e) {
    return '参数搜索错误：$e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi => '如果您的故事已完成，请打开此选项。';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => '新秀';

  @override
  String get baslangicSecildiIlerletip => '开始选择。提前';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      '一旦您确认，指定金额将从您的钱包中扣除。您的支持将直接传达给作者！';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor => '音乐服务不可用 - 已跳过。';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return '未找到输入文件：$inputPath';
  }

  @override
  String get zatenBirKanalinizVar => '您已经有一个频道了。您只能创建一个频道。';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ 最活跃的用户和阅读时间';

  @override
  String get toplamBolum => '总部分';

  @override
  String get emailAdresineBirDogrulama =>
      '我们已将验证链接发送至 email。请检查您的收件箱（和垃圾邮件）并单击链接。';

  @override
  String get isiHaritasi => '热图';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      '在互动故事中，读者通过他们所做的选择来决定故事的进程。';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      '作者可以将锁定部分的部分代币收入转换为真实货币。您可以在钱包屏幕上查看您的总收入、税收减免和净收入。当您达到最低金额时，您可以创建提款请求。';

  @override
  String get favoriRepligimOldu => '这成了我最喜欢的台词';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return '公告文本 ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice 硬币';
  }

  @override
  String get binlerceOzgunHikayeOku => '阅读数千个原创故事，书写自己的世界，并与庞大的读者社区互动。';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutes 分钟前';
  }

  @override
  String errorUserProfileE(Object e) {
    return '错误的用户配置文件：$e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk => '当你遇到危险时，你的第一反应是什么？';

  @override
  String get maincharacters => '主要人物';

  @override
  String get sehirVeUlkeDagilimi => '🏙️城市和国家分布';

  @override
  String get deniseFrancais => '丹尼斯（法国人）';

  @override
  String get istatistiklerSatislarParaCekme =>
      '访问所有管理工具，包括统计、销售、提款请求、作者确认、店面和系统设置。';

  @override
  String get kelimelerDiplomasiEnIyi => '言语——外交是最好的武器';

  @override
  String get barisGetirenBirLider => '作为带来和平的领袖';

  @override
  String get abonelikBasvurulari => '订阅申请';

  @override
  String get icerikBos => '内容为空...';

  @override
  String get silver => '银';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => '财务收入渠道';

  @override
  String get emojiEkleHizliDokun => '添加表情符号（快速点击）：';

  @override
  String get ortalamaBegeniHikaye => '平均点赞/故事';

  @override
  String get murdum => '🌙李子';

  @override
  String get epostamiDogruladim => '我验证了我的电子邮件';

  @override
  String get buEserUcretsizdirGelir =>
      '这项工作是免费的。为了查看收入统计数据，您必须从设置面板将产品设为高级/付费。';

  @override
  String unlockAllChaptersFor(Object price) {
    return '需要花费\$价格硬币才能解锁所有章节吗？ （20% 折扣！）';
  }

  @override
  String failedToFetchUser(Object e) {
    return '无法在 CompleteProfileScreen 中获取用户计数器：$e';
  }

  @override
  String get inceleniyor => '正在审查中';

  @override
  String get premiumUyeliginizAktif => '您的高级会员资格已激活！';

  @override
  String get enPopuler => '最受欢迎';

  @override
  String get ispremium => '是高级版';

  @override
  String get bizeUlasin => '联系我们';

  @override
  String get sesiTakipEt => '跟随声音';

  @override
  String get startingCharacterSession => '🤖 开始角色会话...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return '配置文件加载错误：$e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      '您可以通过应用内消息与其他用户一对一聊天。您还可以通过加入社区频道来参与群聊。频道围绕特定主题进行组织。';

  @override
  String get yeniKesifler => '✨ 新发现';

  @override
  String get okumaAlaniGenisligi => '阅读区宽度';

  @override
  String kesfetHatasiE(Object e) {
    return '发现错误：$e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      '排行榜根据各种指标对作者进行排名：\\n\\n• 字数\\n• 作品数量\\n• 阅读数量\\n• 章节数量\\n• 评论分数\\n• 评论数量\\n• 关注者数量\\n\\n您可以通过选择不同的指标进行筛选。前 3 名用户特别登上领奖台。';

  @override
  String get bolumBasinaUcret => '每集价格';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays 天前';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) 成为 Codex Coin 的支持者';
  }

  @override
  String get codexTarziYorumlar => '法典风格评论';

  @override
  String get uyariDallananHikayelerYazmak =>
      '警告：编写分支故事需要认真的关注和规划。这是一个非常困难的物种。仅推荐给经验丰富的作家。';

  @override
  String get okumaEkranindaAracCubugundaki =>
      '您可以通过单击阅读屏幕上工具栏中的扬声器图标来打开朗读模式。该应用程序向您大声朗读该部分。您可以调整阅读速度和音量。您的进度会自动保存。';

  @override
  String get kategoriOlustur => '创建类别';

  @override
  String get premiumexpirydate => '保费到期日';

  @override
  String get premiumSubscriptionProductNot => '未找到高级订阅产品';

  @override
  String get buOzellikSuAn => '该功能目前已被管理员禁用。';

  @override
  String get premiumBenefits => '高级福利';

  @override
  String get katiliSimdiAnladim => '我现在明白凶手了';

  @override
  String get gemiSeniFarkEtti => '船注意到你了！您已安全与家人团聚并回家。';

  @override
  String get onceki => '上一页';

  @override
  String get satirAraligi => '行距';

  @override
  String get str0Bolum => '] ?? 0 部分';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      '您可以通过单击按钮更新您的用户名、简介、个人资料和封面照片。';

  @override
  String baslatmaHatasiE(Object e) {
    return '初始化错误：$e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return '无法恢复购买：$e';
  }

  @override
  String get guncellendi => '已更新';

  @override
  String get ozetBlurb => '摘要 / 简介';

  @override
  String get henuzAktifVeyaKayitli => '尚无有效或已注册的公告';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI 允许您与故事角色进行人工智能驱动的聊天。 AI 模型直接在您的设备（Codex AI 2B）上运行，不需要互联网，并且您的数据不会离开您的设备。您可以从故事详细信息页面访问角色聊天。';

  @override
  String get gencKizEdebiyati => '少女文学';

  @override
  String get coinbalance => '币余额';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return '音频部分：$titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => '查看全部>';

  @override
  String get bilgiler => '信息';

  @override
  String get aksam => '晚上';

  @override
  String get sifreSifirlamaBaglantisiAlmak => '输入您的电子邮件地址以接收密码重置链接。';

  @override
  String bolumlerChapterslength(int count) {
    return '章节 ($count.length)';
  }

  @override
  String get bilinmiyor => '未知';

  @override
  String get okuyucuKitleniziEtkilesimleriVe => '检查您的读者群、互动情况和故事的成长图表。';

  @override
  String get kaydirarakHikayeKesfet => '通过滑动发现故事';

  @override
  String get dil => '语言 *';

  @override
  String audioSetupHatasiE(Object e) {
    return '音频设置错误：$e';
  }

  @override
  String get estetikOkumaTemalari => '美感阅读主题';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] 对他的帖子发表了评论：$commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => '文学与想象的数字世界';

  @override
  String get vitrinIcerik => '展示和内容';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return '音频片段：$chapterTitle ??';
  }

  @override
  String get yonetimMenusu => '管理菜单';

  @override
  String get ozelKoleksiyonlar => '特别收藏';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => '输入标签并输入';

  @override
  String badgeResetHatasiE(Object e) {
    return '徽章重置错误：$e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - 新章节！';
  }

  @override
  String get characterThoughts => '人物思想';

  @override
  String get userprofilepic => '用户头像';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1。章节';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName 讨论 - Codex';
  }

  @override
  String get fiyatUsd => '价格 (\$ USD)';

  @override
  String get gunBatimi => '日落';

  @override
  String get netKazanc => '净利润';

  @override
  String get onceAnalizEderim => '我先分析一下';

  @override
  String get kapiCalma => '敲门';

  @override
  String get butunKapilarKapandigindaPencerelerden => '当所有的门都关上时，星星开始透过窗户闪耀。';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet。 Bitte überprüfen Sie Ihren Posteingang。';

  @override
  String get str45Yas => '45岁以上';

  @override
  String get bakiyeniziTakipEdinVe => '跟踪您的余额并管理您的付款请求。';

  @override
  String get kapagiDegistir => '更换盖子';

  @override
  String appleGirisHatasiE1(Object e) {
    return '苹果登录错误：$e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return '保存完整配置文件时出错：$e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [诊断] ProfileCheckWrapper -> 返回 AuthScreen';

  @override
  String get abonelereOzelAvantajlar => '订阅者的特殊优势：';

  @override
  String get cinsiyetDagilimi => '性别分布';

  @override
  String get yorumlardaVeProfildeParlayan => '💎 在评论和个人资料中闪闪发光的特殊老板徽章';

  @override
  String playerDisposeHatasiE(Object e) {
    return '玩家处理错误：$e';
  }

  @override
  String get youCanCreateReading =>
      '您可以从您的个人资料或“探索”部分创建阅读列表。构建主题集合以与其他用户共享（例如，';

  @override
  String editorYuklemeHatasiE(Object e) {
    return '编辑器加载错误：$e';
  }

  @override
  String get yazarStudyosu => '作家工作室';

  @override
  String get verilerinizinNasilIslendigiHakkinda => '了解您的数据是如何处理的。';

  @override
  String get yoneticiPaneliCodex => '管理面板 - Codex';

  @override
  String get aliciBulunamadi => '找不到买家';

  @override
  String get buHikayeyiVeDiger => '要阅读这个故事和其他章节，请登录您的 Codex 帐户。';

  @override
  String get hikayeSayfasindaki => '👑 在故事页面';

  @override
  String get epostaniziDogrulayin => '验证您的电子邮件';

  @override
  String get yanitAlinamadi => '没有收到回复。';

  @override
  String paylasimHatasiE(Object e) {
    return '共享错误：$e';
  }

  @override
  String get abonelikAyarlariniYonet => '管理订阅设置';

  @override
  String bolumI1(Object i) {
    return '$i+1 节';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen => '聊天引擎无法启动。请关闭并打开应用程序再试一次。';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍ProfileCheckWrapper 调试：providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium 通过每月订阅提供以下优势：\\n\\n• 无广告体验\\n• 每月 45 Codex Coins\\n• 您的个人资料和评论上的特殊高级徽章\\n\\n订阅通过 Google Play 管理。';

  @override
  String get emailDeVerificacoReenviado =>
      '重新验证电子邮件。 Verifique sua caixa de entrada。';

  @override
  String get francais => '法国人';

  @override
  String get yetersizCodexCoinBakiyesi => 'Codex 硬币余额不足。';

  @override
  String get bolumdekiDigerOkurlar => '本节的其他读者';

  @override
  String get kategorisiz => '未分类';

  @override
  String get yasGruplari => '年龄组';

  @override
  String get monthlySubscriptionFeeCodex => '每月订阅费（Codex 币）：';

  @override
  String get isaret => '标志';

  @override
  String get parazitFiltresi => '噪声滤波器';

  @override
  String paragrafIndex1(int index) {
    return '段落 #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**。';

  @override
  String get dengeliAkis => '🟢 平衡流量';

  @override
  String get okumaEkranindaBirMetin => '在阅读屏幕上，长按选择一段文字，然后';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      '您可以通过单击故事详细信息页面上的下载按钮将故事保存到您的设备。下载的故事无需互联网连接即可阅读。您可以访问从“库”>“下载”选项卡下载的所有故事。';

  @override
  String takipAkisiHatasiE(Object e) {
    return '关注流错误：$e';
  }

  @override
  String get durumuAnalizEdipNeden => '我分析情况并尝试理解原因';

  @override
  String get ilkYorumuSenYaz => '成为第一个发表评论的人！ ✨';

  @override
  String get erisimi => '访问';

  @override
  String get codexcoins => '法典硬币';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return '身份验证状态检查错误：$e';
  }

  @override
  String get eBasin => '按 。';

  @override
  String get kaydetVeUygula => '保存并应用';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount 评论';
  }

  @override
  String get biyografiHakkimda => '传记/关于我';

  @override
  String get kararlilikVeGuc => '决心和力量';

  @override
  String get hikayeyiErkenAsamadaDestekle => '尽早支持故事并获得特权！';

  @override
  String get characteranalysis => '性格分析';

  @override
  String get edebiEstetikYaziTipleri => '文学与美学字体';

  @override
  String paragraphsidxviews(Object idx) {
    return '段落.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) 分钟/用户';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 西班牙语 (Español)';

  @override
  String get pasif => '被动';

  @override
  String get studyodanCik => '离开工作室？';

  @override
  String get hedefKitleyiSecin => '选择目标受众';

  @override
  String get yuzlesirimDogrudanKonusurum => '我面对，我直接说话';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory（$stories.length 结果）';
  }

  @override
  String get takipEdiliyor => '被关注';

  @override
  String get premiumAvantajlari => '高级福利';

  @override
  String get isaretledigimizYerlereDokunarakHemen => '触摸我们标记的地方即可立即开始书写！';

  @override
  String get isminiSuAnGeri => '你现在就可以取回你的名字。';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) 喜欢';
  }

  @override
  String get henuzYeniBirAktivite => '目前还没有新的活动。';

  @override
  String get str3544Yas => '35 - 44 岁';

  @override
  String get francais1 => '🇫🇷法语';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      '定期发布章节并回复读者的评论可以将故事的发现率提高 60%。';

  @override
  String get gecersizDugum => '无效节点！';

  @override
  String get okuyucuSayfasi => '读者页面';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ 缓存清除全部错误：$e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => '重命名类别';

  @override
  String get dogrulamaEpostasiTekrarGonder => '重新发送验证邮件';

  @override
  String get authorispremium => '作者是高级会员';

  @override
  String get llBeDirectedTo => '将被引导至硬币商店。';

  @override
  String get yoneticiPaneliYalnizcaSistem => '管理面板仅供系统管理员使用。您没有访问此页面的权限。';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return '获取用户帖子时出错：$e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 年前';
  }

  @override
  String get paragraphindex => '段落索引';

  @override
  String get yeniPaketEkle => '添加新包';

  @override
  String get coin => '硬币';

  @override
  String get hikayelerinEnCarpiciAlintilarini => '以卷轴形式观看和聆听故事中最引人注目的引言和音频预告片。';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName 发布了一个新故事：$storyTitle';
  }

  @override
  String get buycoins => '买金币';

  @override
  String get henriFrancais => '亨利（法国人）';

  @override
  String get sistemYonetimDenetlemeIstasyonu => '系统管理及控制站';

  @override
  String get hikayeBulunamadi => '没有找到故事。';

  @override
  String get italyancaIt => '意大利语（IT）';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return '收入提示：您的转化率为 $conversionRate.toStringAsFixed(1)%！考虑将章节定价从 5 个硬币调整为 8 个硬币，以使净利润增加近 60%。';
  }

  @override
  String get karakterAdiYazipEnter => '输入角色名称并回车';

  @override
  String get arapca => '🇸🇦 阿拉伯语 (???)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return '您想用\$价格硬币解锁所有章节吗？ （20% 折扣！）';
  }

  @override
  String get yazarlikStudyosuCodex => '写作工作室 - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return '无法创建密码：$e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice 硬币 / 章节';
  }

  @override
  String get bildirimlerCodex => '通知 - 法典';

  @override
  String get okumaModuTercihi => '阅读模式偏好';

  @override
  String get ilkBolumeTiklaVe => '单击第一章并开始讲述您的故事。';

  @override
  String get istatistik => '统计数据';

  @override
  String get suresiDoldu => '已过期';

  @override
  String get epostaGonder => '发送电子邮件';

  @override
  String get newProfileFrameUnlocked => '新的个人资料框架已解锁！';

  @override
  String get coinMagazasiCodex => '钱币商店 - 法典';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length 添加到集合中';
  }

  @override
  String get sistemDuyurusu => '系统公告';

  @override
  String get hikayeOzeti => '故事概要';

  @override
  String get spirituel => '精神的';

  @override
  String get herAyHesabinizaOtomatik => '每月 45 个 Codex 硬币会自动添加到您的帐户中。';

  @override
  String get henuzCody => '科迪还';

  @override
  String get sagUstMenudekiCekmece => '从右上角菜单的抽屉菜单中';

  @override
  String get oGeceSokakLambalari =>
      '那天晚上，路灯从未熄灭。但黑暗比以往任何时候都更加刺眼。我不知道等待我的是什么......';

  @override
  String get ingilizceEnglish => '🇬🇧 英语';

  @override
  String get goToProfileSettings1 =>
      '转到“个人资料”>“设置”>“帐户管理”以永久删除您的帐户。需要密码验证。此操作无法撤消，并将永久删除您的所有故事、评论和数据。';

  @override
  String get birDildeYazinTek => '用一种语言编写，一键自动翻译成所有语言。';

  @override
  String get yourPremiumMembershipIs => '您的高级会员资格已激活！';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [诊断] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return '个人资料图片选择错误：$e';
  }

  @override
  String get editorunSeckileri => '编辑精选';

  @override
  String get begeniOrani => '点赞率';

  @override
  String get someChaptersInOriginal =>
      '原创系列故事中的某些章节可能会被锁定。您可以通过花费金币来解锁它们。当您点击锁定的章节时，会显示所需的硬币金额。如果你不这样做';

  @override
  String get kaderiniSec => '选择你的命运';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return '通知保存错误：$e';
  }

  @override
  String get yazarBulunamadi => '未找到作者。';

  @override
  String get diplomatikBirSekildeCozum => '我会通过外交途径找到解决方案';

  @override
  String userProfileSyncError(Object e) {
    return '❌ 用户个人资料同步错误：$e';
  }

  @override
  String get hizliEmojiEkle => '添加快速表情符号：';

  @override
  String get latestversion => '最新版本';

  @override
  String get buKanalUygulamaIci => '此频道用于应用内警报。';

  @override
  String get kilicDogrudanVeGuclu => '剑——直接而有力';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ 加载用户配置文件时出错：$e';
  }

  @override
  String get suresiz => '无限期';

  @override
  String get duyurular => '公告';

  @override
  String get bilinmeyenYazar => '作者未知';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      '您可以从个人资料页面或探索部分创建阅读列表。您可以准备主题列表并与其他用户共享（例如';

  @override
  String get gizliSehir => '秘密之城';

  @override
  String get toUpdateYourUsername => '更新您的用户名、个人简介、个人资料照片和封面图片。';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount 硬币';
  }

  @override
  String get agaclarinArasindanGelenTuhaf => '树林里传来奇怪的声音让你害怕。你会做什么？';

  @override
  String get kesfetCodex => '发现 - 法典';

  @override
  String get cevriliyor => '翻译...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return '价格 ($currencySym)';
  }

  @override
  String get grossCoins => '总硬币数';

  @override
  String get linkDeRedefinicoEnviado => 'email 的重新定义链接。验证垃圾邮件。';

  @override
  String get sevdikleriyleHuzurluBirYasamla => '与所爱的人过着平静的生活';

  @override
  String get immersifKaydirma => '沉浸式转变';

  @override
  String get platformPayi30 => '平台份额（30%）';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$latestVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstAppearance：$firstAppearance';
  }

  @override
  String get issizSahil => '荒芜的海岸';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 纸';

  @override
  String get ozetHizliAksiyon => '总结和快速行动';

  @override
  String get profilEkraninizda => '在您的个人资料屏幕上';

  @override
  String get enCokBegeniAlan => '最受喜爱的作者';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => '群发消息';

  @override
  String get ask => '#爱';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - 管理 - Codex';
  }

  @override
  String get silindi => ']!)（已删除）';

  @override
  String get etkilesim => '互动';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - 发现 - Codex';
  }

  @override
  String get matchprofile => '匹配配置文件';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor => '您没有已发表的故事。科迪也独立';

  @override
  String get butonunuKullanarakDilediginizYazari => '您可以使用 按钮邀请任何您想要的作者。';

  @override
  String get platformOzeti => '平台概要';

  @override
  String get sessizOkumaOdasiSilent => '静音阅览室（静音休息室）';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return '你好，我是$characterName。这是我的声音。';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      '您可以在“配置文件”>“设置”>“语言”部分中在土耳其语、英语或其他支持的语言之间更改应用程序语言。';

  @override
  String get kesifAkisi => '探索流';

  @override
  String get str14GunlukOkumaGrafigi => '14天阅读图表';

  @override
  String get marsGunlukleri => '火星编年史';

  @override
  String get ruscaRu => '俄语 (RU)';

  @override
  String get str2534Yas => '25 - 34 岁';

  @override
  String get sikSorulanSorular => '常见问题解答';

  @override
  String get sicakKumlarVeUcsuz => '温暖的沙滩，一望无际的大海……地平线上有一个剪影。';

  @override
  String get toplamOkunma => '总阅读数';

  @override
  String genderprofiledata(Object profileData) {
    return '- 性别=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin => '要订阅作者，请通过 Codex 移动应用程序订阅。';

  @override
  String get tiktokKullaniciAdi => '抖音用户名';

  @override
  String get kapali => '关闭';

  @override
  String get kapakResmiIcin169 =>
      '对于封面图片，建议您选择 16:9 比例（宽屏）的高分辨率图片（例如：1920x1080px）。';

  @override
  String get emelKadin => '埃梅尔（女）';

  @override
  String get esyazar => '共同作者';

  @override
  String get profilepic => '个人资料图片';

  @override
  String failedToUpdateUser(Object e) {
    return '无法更新 CompleteProfileScreen 中的用户计数器：$e';
  }

  @override
  String get onYourProfileScreen => '在您的个人资料屏幕上，点击';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return '流媒体推荐：%$completionRate 的读者读完本书。您可以加强第一章中的悬念（好奇心元素）率。';
  }

  @override
  String get yeniEklenenler => '新增';

  @override
  String get insiraSeuEmailPara => '请通过电子邮件接收重新定义的链接。';

  @override
  String get authorsCanConvertA =>
      '作者可以将锁定章节中的一部分硬币收入转换成真实货币。在您的电子钱包屏幕中，您可以查看您的总收入、税收减免和净收入。一旦达到最低阈值，您就可以提交提款请求。';

  @override
  String get enCokYorumAlan => '评论最多的作者';

  @override
  String get abonelik => '订阅';

  @override
  String get tekrarGonderSecondss => '重新发送（秒秒）';

  @override
  String get appleAppStoreGuvenli => 'Apple 应用商店安全支付 (StoreKit)';

  @override
  String get cince => '🇨🇳 中文 (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return '恭喜！您已成为$widget.storyTitle的官方天使投资人！';
  }

  @override
  String get okumakIcinGirisYapin => '登录阅读';

  @override
  String get yayindanAl => '检索';

  @override
  String get oglu => '儿子';

  @override
  String get stratejikOyunlarOynarim => '我玩策略游戏';

  @override
  String tokenHatasiE(Object e) {
    return '令牌错误：$e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$硬币';
  }

  @override
  String get herKarakterIcinFarkli => '为每个角色选择不同的声音。 TTS 朗读时，将自动使用配对语音朗读对话。';

  @override
  String get kizi => '女儿';

  @override
  String get hazirDegradeTemalari => '准备好的渐变主题';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length 段落';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return '库操作错误：$e';
  }

  @override
  String get ayarlarCodex => '设置 - 法典';

  @override
  String get eYukselterekNetGelirinizi => '通过增加您的净收入增加 60%';

  @override
  String get telifSecin => '选择版权';

  @override
  String get anaKategori => '主要类别';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 => '示例：提前 1 周观看新剧集、角色命名权……';

  @override
  String kurCekmeHatasiE(Object e) {
    return '汇率提现错误：$e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return '平台错误（音乐）：$e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper：初始化15秒后超时';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      '使用该选项。您可以在“设置”>“阻止的用户”中管理您阻止的用户。';

  @override
  String get okunmaOrani => '读取率';

  @override
  String get brutKazanc => '毛收入';

  @override
  String get amerikaBirlesikDevletleri => '美国';

  @override
  String get kullaniciAdinizi2Haftada => '您可以每两周更改一次用户名。您可以在 2 周内恢复您的旧名字。';

  @override
  String get cormorantGaramond => '鸬鹚加拉蒙德';

  @override
  String bildirimServisiHatasiE(Object e) {
    return '通知服务错误：$e';
  }

  @override
  String get epostaBasariylaDogrulandi => '邮箱验证成功！';

  @override
  String get kufur2 => '脏话2';

  @override
  String get telifHakki => '版权';

  @override
  String get konumSehir => '地点/城市';

  @override
  String get gorselYuklenemedi => '图片加载失败';

  @override
  String get henuzYayinlanmisVeyaKayitli => '尚未发布或录制任何剧集';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen：检查要求失败或超时：$e';
  }

  @override
  String get tartismalarCodex => '讨论 - 法典';

  @override
  String get yazarlikAraclari => '书写工具';

  @override
  String get kapi => '门';

  @override
  String get birArkadasinSeniHayal => '一个朋友让你失望了。不管你做什么？';

  @override
  String get okurunSecimineGoreVaracagi => '根据读者的选择写出2个不同的结局。';

  @override
  String get coinSales => '硬币和销售';

  @override
  String get ucretsizEser => '免费工作';

  @override
  String hataOlustuE1(Object e) {
    return '发生错误：$e';
  }

  @override
  String get dahaSonraTekrarGorusmek => '稍后再见！ 👋';

  @override
  String get iletisim => '联系方式';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return '照片上传错误：$e';
  }

  @override
  String get telifHakkiLisansi => '版权许可';

  @override
  String get muzikBittiVeDurdu => '音乐结束并停止了。';

  @override
  String get altMenudeki => '在子菜单中';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'Hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      '链接 zum Zurücksetzen 和 email gesendet。 Bitte Spam-Ordner prüfen。';

  @override
  String get bilinmeyenKullanici => '未知用户';

  @override
  String get seninleEtkilesimeGecti => '与你互动';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return '日期：$formatDate(数据[';
  }

  @override
  String get str1317Yas => '13 - 17 岁';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      '您可以通过单击按钮将故事添加到您的库中。您的图书馆由两部分组成：阅读列表（您保存的故事）和下载（您下载供离线阅读的故事）。';

  @override
  String get paraCekmeTalepleri => '提款请求';

  @override
  String get silver1 => '银牌';

  @override
  String get basliksiz => '无题';

  @override
  String get enCokBegenilenler => '最喜欢';

  @override
  String magazaHatasiResponseerror(Object response) {
    return '存储错误：$response.error';
  }

  @override
  String get tanitimlar => '🎬 促销活动';

  @override
  String get ortakYazarAraEkle => '搜索并添加共同作者';

  @override
  String get yazarlikStudyosu => '写作工作室';

  @override
  String get durumuDiplomatikCozmeyeCalisirim => '我将尝试通过外交手段解决这一问题。';

  @override
  String get ozelLinkBasligi => '自定义链接标题';

  @override
  String get okuyucuReaksiyonlariDuygu => '读者反应（情绪）';

  @override
  String profileInitErrorE(Object e) {
    return '配置文件初始化错误：$e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz => '赞助过程无法完成。可能资金不足。';

  @override
  String get hikayeyiYayinla => '发布故事';

  @override
  String durdurmaHatasiE(Object e) {
    return '停止错误：$e';
  }

  @override
  String get yazarTavsiyesi => '作者推荐';

  @override
  String get henuzBirOrtakYazar => '尚未添加共同作者。';

  @override
  String get abonelikAppStoreUzerinden =>
      '订阅通过 App Store 进行管理。除非在到期日期前至少 24 小时取消，否则它将自动续订。';

  @override
  String get maraton => '马拉松';

  @override
  String get characterdescription => '人物描述';

  @override
  String get karakterEskiSatoyaGirmeli => '角色应该进入古城堡还是逃进森林？';

  @override
  String get ilkMesajiGondererekSohbeti => '通过发送第一条消息开始对话！';

  @override
  String get uykudanOnceSurukleyiciGizem => '睡前沉浸式神秘和惊悚故事';

  @override
  String get yayinlananHikayeler => '已发表的故事';

  @override
  String get newprofileimage => '新的个人资料图片';

  @override
  String adimcurrentstep13(Object currentStep) {
    return '步骤 $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      '使用该选项。您的引言将被创建为带有故事封面的时尚视觉效果，您可以在社交媒体上分享。';

  @override
  String get cokDilliDuyuruSistemi => '多语言公告系统';

  @override
  String get okumaDeneyiminiziBirUst => '将您的阅读体验提升到一个新的水平';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories 故事 • $fmt(followers) 关注者';
  }

  @override
  String get hizliAtlanan => '⚡ 快速跳过';

  @override
  String get profilCodex => '简介 - 法典';

  @override
  String get estetikOkumaTemalariPastel => '审美阅读主题和柔和模式';

  @override
  String usernameprofiledata(Object profileData) {
    return '- 用户名=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => '工作定价设置';

  @override
  String get askinBinbirTonu => '爱的千层阴影';

  @override
  String get fransizcaFr => '法语（FR）';

  @override
  String get kaldir => '删除';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => '高级提供商';

  @override
  String get secenekA => '选项A';

  @override
  String get incele => '评论';

  @override
  String get enviamosUmLinkDe =>
      '请查看 email 的验证链接。 Verifique sua caixa de entrada（垃圾邮件意大利面）和集团没有链接。';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      '讨论是一个论坛区域，社区成员可以在其中发布有关故事或一般主题的文章。您可以创建帖子、评论、点赞和加入其他人的帖子。';

  @override
  String get haftaninEnIyileri => '本周最佳';

  @override
  String get acikTema => '开放主题';

  @override
  String get turkiye => '土耳其';

  @override
  String get sesli => '大声';

  @override
  String get tuzagaDustugunuSanmistinAma => '你以为自己被困住了，却发现自己身处一座高级地下城……';

  @override
  String get ispremiumonly => '仅限高级版';

  @override
  String get enAktifAksam => '最活跃：晚上';

  @override
  String get gezinmekIcinYonTuslari => '箭头键/空格键进行导航';

  @override
  String get narrationBasariylaYuklendi => '旁白上传成功！';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return '图像选择错误：$e';
  }

  @override
  String get topluSistemMesaji1 => '批量系统消息';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return '段落.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => '时光旅行';

  @override
  String configDinlemeHatasiE(Object e) {
    return '配置监听错误：$e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return '添加标记：$formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [诊断] ProfileCheckWrapper -> 返回加载脚手架';

  @override
  String get kullaniciDilDagilimi => '🌐 用户语言分布';

  @override
  String get hikayeninBirSonrakiBolumunde => '故事接下来会发生什么？';

  @override
  String get yazarAbonelikSistemineKatilip =>
      '您可以加入作者订阅系统并提交申请，以获得读者的支持。您的申请将由管理员审核。';

  @override
  String get bagimsizCody => '独立科迪';

  @override
  String konumHatasiE(Object e) {
    return '位置错误：$e';
  }

  @override
  String get isiHaritasiIcinHenuz => '尚未发布热图部分。';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      '密码重置链接已发送至 email。检查您的收件箱和垃圾邮件文件夹。';

  @override
  String get yazmayaDevamEtmekIcin => '点击继续写作';

  @override
  String get yorumunuBegendi => '喜欢你的评论。';

  @override
  String get studyoAraclari => '工作室工具';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin => '黑暗即将来临，你必须做好准备。';

  @override
  String get turkce => '🇹🇷土耳其语';

  @override
  String get yeniKoleksiyonOlustur => '创建新集合';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip => '恭喜！你在森林深处找到了失落的宝藏，并变得富有。';

  @override
  String get yazarAbonesi => '作者订阅者';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      '转到您要阻止的用户的个人资料页面，然后从菜单中';

  @override
  String get ozelLinkUrl => '自定义链接网址';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return '库检查错误：$e';
  }

  @override
  String get str1Bolum1 => '第 1 部分';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor => '无法初始化 Firebase - 跳过身份验证';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] 引用了您的帖子：$content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => '调解人——愿大家幸福';

  @override
  String get turkceAhmetemel => '土耳其语（艾哈迈德/埃梅尔）';

  @override
  String get codexKullanimKosullariVe => '法典使用条款和社区准则。';

  @override
  String get coinGelir => '硬币与收入';

  @override
  String get devamEtmekIcinRecord => '记录\\以继续。';

  @override
  String get hazirlaniyor => '准备中...';

  @override
  String get moderasyonBasvuru => '适度与应用';

  @override
  String get codexAiLetsYou =>
      'Codex AI 可让您使用人工智能与故事角色聊天。 AI模型（Codex AI 2B）完全在您的设备上运行，不需要互联网，并且您的数据永远不会离开您的手机。从故事详细信息页面访问角色聊天。';

  @override
  String get iniKesfet => '发现';

  @override
  String get platformIstatistikleri => '平台统计';

  @override
  String get charactername => '角色名称';

  @override
  String get hesabiniziKaliciOlarakSilin => '永久删除您的帐户。此操作无法撤消。';

  @override
  String get sadeceAbonelerIcin => '仅供订阅者使用';

  @override
  String get buyuBilgiGuctur => '魔法——知识就是力量';

  @override
  String get originalSerisiHikayelerindeBazi =>
      '原作系列故事中的某些章节可能会被锁定。您可以通过花费金币来打开这些部分。当您单击锁定的部分时，会显示所需的硬币数量。如果您没有足够的资金，请访问金币商店\\';

  @override
  String get ilgiAlanlariTurler => '兴趣和类型';

  @override
  String get ozelAbonelikSistemiIle => '通过特殊的订阅系统开始赚取收入。';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — 使用 Codex 创建';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return '总计 $sortedEntries.length 种不同语言';
  }

  @override
  String get firstappearance => '首次亮相';

  @override
  String get kalabaliklaraIlhamVerdigini => '鼓舞群众';

  @override
  String get toplamOkunma1 => '总阅读数';

  @override
  String get secenekEklenmemisYolKesik => '未添加选项（死路）';

  @override
  String get oGeceSokakLambalari1 => '那天晚上，路灯从未熄灭。但黑暗比以往任何时候都更加刺眼。';

  @override
  String get ask1 => '爱';

  @override
  String get hikayenizeCarpiciBirIsim => '给你的故事起一个醒目的名字';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName 的特别消息';
  }

  @override
  String get henuzBirBolumYok => '还没有章节';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => '消息 - 法典';

  @override
  String get kullaniciAdiHandle => '用户名（@handle）';

  @override
  String get appStoreUzerinden => '通过应用商店';

  @override
  String get anaKarakterler => '主要人物';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost 硬币';
  }

  @override
  String get baslik => '标题 *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return '作者将根据得票最多的选项来撰写下一章！ （$poll.totalVotes 票）';
  }

  @override
  String get efektlerUygulaniyor => '效果已应用...';

  @override
  String get muzikManuelOlarakDurduruldu => '音乐被手动停止。';

  @override
  String get okuyuculariCezbedecekKisaBir => '写一个简短的描述来吸引读者。这是您的故事的展示文本......';

  @override
  String get hikayeTaslagaAlindi => '故事起草';

  @override
  String hataEmessage(Object e) {
    return '错误：$e.message';
  }

  @override
  String get motorBaslatilamadi => '（发动机无法启动）';

  @override
  String get icgudumeGuvenirim => '我相信我的直觉';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '使用 $coinCost 硬币解锁';
  }

  @override
  String get kahramaninZihninden => '来自英雄的心灵';

  @override
  String get enCokOkunanlar => '阅读最多的';

  @override
  String get birKullanici => '一个用户';

  @override
  String get evetYazarOlarakBolumlerinize =>
      '是的！作为作者，您可以向章节添加语音注释。读者在阅读章节时可以听到作者的语音笔记。此功能加强了读者与作者之间的联系。';

  @override
  String get fransizcaFrancais => '🇫🇷法语（Français）';

  @override
  String configYuklemeHatasiE(Object e) {
    return '配置加载错误：$e';
  }

  @override
  String get populerYazarlar => '热门作家';

  @override
  String get yeniKurgulariniYazBolumlerini => '撰写新小说、直接章节并扩大读者群。';

  @override
  String yorumHatasiE(Object e) {
    return '评论错误：$e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar => '热烈的爱情、难忘的邂逅和强烈的情感';

  @override
  String get premiumOnly => '仅限高级版';

  @override
  String get seniEnIyiTanimlayan => '哪个特征最能体现您的特征？';

  @override
  String get uyeliginizAktif => '您的会员资格已激活';

  @override
  String get cografiKonum => '地理位置';

  @override
  String get kararNoktasi => '决策点';

  @override
  String get example1WeekEarly => '示例：提前 1 周访问章节、角色命名权......';

  @override
  String get mesajlasmayaBaslamakVeyaYeni => '使用左侧面板开始消息传递或打开新对话。';

  @override
  String get editorunVitrini => '编辑展示';

  @override
  String get paylastiginBirSeyiBegendi => '喜欢你分享的东西';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz => '您无法与该用户交互。';

  @override
  String get str0Coin => '] ?? 0 硬币';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count 个用户 (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => '寻求帮助';

  @override
  String get buyuluKralliklarEjderhalarVe => '魔法王国、龙和传奇旅程';

  @override
  String get bolumBitirmeOrani => '部门完成率';

  @override
  String get yetersiz => '不足';

  @override
  String get alintiBegeni => '引用/喜欢';

  @override
  String get sonAktiviteler => '最新活动';

  @override
  String get codexOrijinal => 'CODEX 原创';

  @override
  String get ingiltere => '英格兰';

  @override
  String get dogrulanmisYazarRozetiAlarak => '通过获得经过验证的作者徽章来提高您的可信度。';

  @override
  String get gunlukOkuma => '每日阅读';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      '使用表情符号发送引人入胜的通知，以吸引用户使用该应用程序。';

  @override
  String get bolumSonunaOkuyucularinOy => '在该部分的末尾添加一个民意调查，读者可以投票。';

  @override
  String metinCikarmaHatasiE(Object e) {
    return '文本提取错误：$e';
  }

  @override
  String cikisHatasiE(Object e) {
    return '输出错误：$e';
  }

  @override
  String get yasDagilimi => '🎂 年龄分布';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return '收入提示：您的转化率为 $conversionRate.toStringAsFixed(1)%！每集金币成本：5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return '高级状态检查失败：$e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 性别分布';

  @override
  String get birKullanici1 => '一个用户';

  @override
  String get henuzBirMesajlasmaGecmisi => '还没有消息历史记录。';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM 侦听器错误：$e';
  }

  @override
  String get normalBolumUcreti => '正常部分费用';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => '故事描述尚未添加。';

  @override
  String get sesNetlestirme => '语音澄清';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return '封面图片选择错误：$e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length 添加到集合';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name 已发送！';
  }

  @override
  String get seviyeAtladin => '你升级了！ 🎉';

  @override
  String get birGruptaHangiRolu => '你在团体中扮演什么角色？';

  @override
  String get finansMagaza => '金融与商店';

  @override
  String get sagUstMenudekiCekmece1 => '您可以使用右上角菜单中抽屉菜单中的主题切换开关在夜间模式和白天模式之间切换。';

  @override
  String get enCokTakipciliYazarlar => '最受关注的作者';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => '他奉献了自己的部分！';

  @override
  String get firtinaHerSeyiYok => '暴风雨摧毁了一切。你现在是这个岛的新统治者......';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return '在 Codex 应用程序中阅读这个精彩的互动故事：$storyTitle';
  }

  @override
  String get akisKayip => '流量和损失';

  @override
  String trendGetirmeHatasiE(Object e) {
    return '趋势获取错误：$e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => '尚未添加传记。';

  @override
  String get coinprice => '币价';

  @override
  String get sonYildizGemisi => '最后的星舰';

  @override
  String get iyiBirBaslikVe => '好的标题和摘要对读者的吸引力增加 60%。写得简短而引人入胜。';

  @override
  String get profileimg => '轮廓图像';

  @override
  String get ozgurluk => '自由';

  @override
  String get cikarsanizKaydinizSilinecekEmin => '如果您离开，您的注册将被删除。你确定吗？';

  @override
  String get profilinizdeVeYorumlarinizdaOzel => '特殊的高级徽章会出现在您的个人资料和评论中。';

  @override
  String get isvicre => '瑞士';

  @override
  String bolumDocid(Object doc) {
    return '$doc.id 节';
  }

  @override
  String get enCokYorumlananlar => '评论最多';

  @override
  String get kizilGezegendeYasaminIlk => '在这颗红色星球上生命的第一步。';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞйÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return '聊天创建错误：$e';
  }

  @override
  String get buBolgeHakkindaHenuz => '目前还没有关于该地区的详细编年史或解释。';

  @override
  String get yukle => '上传';

  @override
  String get efsaneOlarakHatirlananBir => '一个被铭记为传奇的英雄';

  @override
  String get hataOlustu1 => '发生错误：';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      '您可以从头开始，也可以使用我们现成的模板在几秒钟内设置您的故事。';

  @override
  String get girisYapKayitOl => '登录/注册';

  @override
  String onPlandaMesajAlindi(Object message) {
    return '前台收到消息：$message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => '重命名房间';

  @override
  String get onemliBilgilendirme => '⚠️重要信息';

  @override
  String get isimsizDugum => '未命名节点';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 个月前';
  }

  @override
  String get hesapSifreniziGuvenliBir => '安全地更新您的帐户密码。';

  @override
  String get henuzOkumaGecmisinizYoknbir => '您还没有任何阅读历史记录。\\n开始阅读故事！';

  @override
  String bolumI11(Object i) {
    return '$i + 1 节';
  }

  @override
  String get riskliTerkNoktasi => '危险的放弃点';

  @override
  String get gizliGucSessizceHallederim => '隐藏的力量——我静静地处理它';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      '当你睁开眼睛时，发现自己身处一个陌生的岛屿。摆在你面前的有两条路……';

  @override
  String hosGeldinUsername(String userName) {
    return '欢迎，$userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google 登录错误：$e';
  }

  @override
  String get cikVeSil => '退出并删除';

  @override
  String get codexIkiAnaHikaye =>
      'Codex 提供两种主要的故事格式：\\n\\n• 普通故事：以传统书籍风格编写章节。\\n• 聊天故事：以消息传递格式讲故事（WhatsApp 风格的对话）。\\n\\n您可以以两种格式添加、编辑和发布章节。';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium 每月订阅提供：\\n\\n• 无广告体验\\n• 每月 45 Codex 金币\\n• 您的个人资料和评论上的专属高级徽章\\n\\n订阅通过 Google Play 进行管理。';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X 用户名';

  @override
  String get bolumSayisi => '集数';

  @override
  String get kitaplikta => '在图书馆里';

  @override
  String get okurunYapabilecegi2Farkli => '列出读者可以做出的 2 个不同决定。';

  @override
  String get yazarOnaylariMaviTik => '作者批准（蓝色勾号）';

  @override
  String get yayinlananHikaye => '已发表的故事';

  @override
  String get uygulamayiAcanKullanicilaraOzel => '单击上方可向打开该应用程序的用户显示特别公告。';

  @override
  String get yayinlaniyor => '出版...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '\$价格币/月';
  }

  @override
  String get farkliHesaplaGirisYap => '使用不同的帐户登录/注销';

  @override
  String get buMesajPlatformdakiIstisnasiz => '该消息将无一例外地发送给平台上的所有用户。请谨慎使用。';

  @override
  String get zamanDaraliyorGercegiBulabilecek => '时间已经不多了。我们会找到真相吗？';

  @override
  String get yazarStudyosu1 => '作家工作室';

  @override
  String get secki => '精选';

  @override
  String get danismanPlanYaparim => '顾问——我制定计划';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      '当我站在宇宙的最后边缘时，已经没有什么可以回头看的了。只是一句耳语和一段闪亮的记忆。';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return '语音备忘录上传错误：$e';
  }

  @override
  String get herTurluSoruVe => '如有任何问题和建议';

  @override
  String get sessizOdadakiOkurlarlaSenkronize => '小雨和洛菲节奏在安静的房间里与读者同步';

  @override
  String get profilCodex1 => ' - 简介 - 法典';

  @override
  String muzikCalmaHatasiE(Object e) {
    return '音乐播放错误：$e';
  }

  @override
  String get tapTheCommentIcon =>
      '点击阅读屏幕底部的评论图标即可撰写有关该章节的评论。您还可以选择一个段落，直接在该特定部分留下内嵌评论。';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return '昨天 $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 眼托（滤蓝光）';

  @override
  String get podcastTarzi => '播客风格';

  @override
  String get tumHikayeler => '所有故事';

  @override
  String get baslangic => '开始';

  @override
  String get kararAnketiEkle => '添加决策调查';

  @override
  String get buttonInTheBottom => '底部菜单中的按钮可创建新故事。添加标题、封面图片、类别、标签和角色信息。然后选择';

  @override
  String get dileGoreBildirimGonder => '按语言发送通知';

  @override
  String get anaSayfadaVeyaKesfet => '单击主页或“探索”部分中的故事。在故事详情页面';

  @override
  String get oGeceSokakLambalari2 => '那天晚上，路灯从未熄灭。但黑暗却比以往任何时候都更加刺眼……';

  @override
  String get interaktif => '互动式';

  @override
  String get codexYazari => '法典作者';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService：读取滑动时出错（检查规则）：$e';
  }

  @override
  String get buYazaraAboneOlarak => '通过订阅该作者，您可以访问独家剧集、幕后内容和作者社区特权。';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHours 年前';
  }

  @override
  String get comez => '新手';

  @override
  String get introduceTuCorreoPara => '介绍一下您的联系方式。';

  @override
  String get dileGoreBildirim => '按语言通知';

  @override
  String get topluAlimdaBolumUcreti => '批量购买部分费用';

  @override
  String get fotograf => '照片';

  @override
  String get donusumOrani => '转化率';

  @override
  String get kategoriSecin => '选择类别';

  @override
  String get netGelirYazaraKalan => '净收入（作者剩余部分）';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      '在带有音频旁白的章节中，会打开高级音频播放器。它提供卡拉 OK 式文本跟踪、均衡器、书签、速度控制、睡眠定时器和下载等功能。';

  @override
  String get geceOkumalari => '夜间读物';

  @override
  String get ahmetYilmaz => '艾哈迈德·耶尔马兹';

  @override
  String get anExclusiveBadgeAppears => '您的个人资料和评论中会出现专属徽章。';

  @override
  String get profileimageurl => '个人资料图片网址';

  @override
  String get thisStoryIsFree => '这个故事是免费的。更改设置中的定价选项以开始赚取金币。';

  @override
  String get kullaniciDuzeltildi => '] 用户已更正。';

  @override
  String get buradaHerSeyGorundugunden => '这里的一切与看上去的有很大不同……';

  @override
  String get genelBakis => '概述';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return '错误：$e';
  }

  @override
  String get secenekB => '选项B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:说|他问|喊|低声|说)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] 法典硬币';

  @override
  String get codexCoinsAreThe =>
      'Codex 硬币是应用内虚拟货币。您可以通过以下方式获得金币：\\n\\n• 每日登录\\n• 阅读故事\\n• 离开\\n• 获得成就徽章\\n• 在排行榜上排名靠前\\n\\n您还可以通过Google Play 从金币商店购买金币。';

  @override
  String get yonetDuzenle => '管理和编辑';

  @override
  String get sonSoruSeninHikyen => '最后一个问题：你的故事应该如何结束？';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      '您可以通过按按钮开始阅读。您可以在阅读屏幕上更改文本大小、字体、行距和阅读主题（浅色、深色、棕褐色、纸张）。';

  @override
  String get tamamlandi1 => '已完成';

  @override
  String get takipciler => '追随者';

  @override
  String get dugum => '节点';

  @override
  String get kendiHikayeniYazmakToplulukla => '加入我们，书写您自己的故事，与社区讨论等等。';

  @override
  String get premiumEserinizBulunmuyor => '你没有优质的工作';

  @override
  String get huzun => '#悲伤';

  @override
  String get buyukSavaslarVeZaferler => '伟大的战斗和胜利';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [诊断] ProfileCheckWrapper -> 返回 CompleteProfileScreen';

  @override
  String get takipEt => '关注';

  @override
  String get noPremiumStoriesYet => '还没有高级故事';

  @override
  String get turkceTr => '土耳其语 (TR)';

  @override
  String get islemler => '交易';

  @override
  String get dengeliOkuma => '平衡阅读';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor => '过去的影子一直追随着我们……';

  @override
  String get ortKalmaSuresi => '平均。停留时间';

  @override
  String get kufur1 => '脏话1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return '部分：$optionText';
  }

  @override
  String get buYazariDestekleyerekDaha => '支持这位作者，帮助他创作出更好的故事，创造新的世界！ 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle => '将您的故事链接到您已发表的故事。';

  @override
  String get aktifKullanicilarGorecek => '活动（用户将看到）';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders 阅读本节';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - 发现 - Codex';
  }

  @override
  String get butonunaTiklayin => '单击按钮。';

  @override
  String get sanaAnlatmamGerekenBuyuk => '我有一个天大的秘密要告诉你...🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '目前有 $widget.readerCount 个人正在与您一起阅读这个故事';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - 讨论 - Codex';
  }

  @override
  String get channelNameOnProfile => '个人资料上的频道名称';

  @override
  String initialMessageHatasiE(Object e) {
    return '初始消息错误：$e';
  }

  @override
  String get gununAktifOkumaSaatleri => '一天中的活跃阅读时间';

  @override
  String get profilimCodex => '我的个人资料 - 法典';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      '点击 ，您可以看到您已读过的所有故事、您未读的最后一集以及您的阅读时间。';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [诊断] ProfileCheckWrapper -> 返回主屏幕！';

  @override
  String get bunuOkuyanlarSunuDa => '读过这篇文章的人还读过这篇文章';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      '管理用户打开应用程序或网站时出现的公告、其持续时间以及查看/点击率。';

  @override
  String get banaGercektenGuveniyorMusun => '你真的信任我吗？';

  @override
  String get yazaski => '夏日之恋';

  @override
  String get kagit1 => '纸';

  @override
  String get chaptersWithAudioNarration =>
      '带有音频旁白的章节打开了一个高级音频播放器，具有卡拉 OK 风格的文本跟踪、均衡器、书签、速度控制、睡眠定时器和下载选项。';

  @override
  String get isimsizEser => '无题作品';

  @override
  String get henuzHikayeBulunamadi => '尚未找到故事';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - 探索 - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes => '闭上眼睛时听到的声音，其实是过去无声的尖叫。';

  @override
  String get kullaniciYok => '没有用户！';

  @override
  String get str1824Yas => '18 - 24 岁';

  @override
  String get yorumOrani => '评论率';

  @override
  String get isimsizKitap => '无题书';

  @override
  String get muzikJustaudioIleBaslatildi => '音乐以 just_audio 开始。';

  @override
  String get terkNoktasi => '🔴 放弃点';

  @override
  String get italya => '意大利';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount 硬币';
  }

  @override
  String get sistemYapilandirma => '系统与配置';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes 分钟前';
  }

  @override
  String get bosZamanlarindaNeYaparsin => '你闲暇时做什么？';

  @override
  String get ara => '搜索...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours 小时前';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '\$净赚硬币';
  }

  @override
  String get acilisPopupDuyurulari => '打开弹出公告';

  @override
  String get zorBirKararVermek => '你必须做出一个艰难的决定。不管你做什么？';

  @override
  String get paylastiginBirSeyiBegendi1 => '] 喜欢您分享的内容。';

  @override
  String get profilepicurl => '个人资料图片网址';

  @override
  String get satodakiGizliKapiyiAcsin => '让他打开城堡里的暗门';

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
  String get ornBolum4tenDiyalog => '例：第4章令人难忘的对话...';

  @override
  String get profilFotografiSubtitle => '将显示在您的故事和评论中的圆形头像。';

  @override
  String get kapakFotografiSubtitle => '显示在个人资料顶部的宽图。建议：1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName 赠送了您 \"$chapterTitle\" 章节！';
  }

  @override
  String get birOkur => '一位读者';

  @override
  String get codysStudyo => 'CODY\'S 工作室';

  @override
  String get yeniCodysTeaserOlustur => '创建新 Cody\'s 预告';

  @override
  String get codysYayinla => '发布 Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla => '在探索中发布 Cody\'s 预告';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (Optional)';

  @override
  String get hikayeBaglantisiSubtitle => '将您的 Cody\'s 预告与已发布的故事关联。';

  @override
  String get alintiTeaserMetni => '2. 引文与预告文本';

  @override
  String get yazarNotuAciklama => '3. 作者寄语 / 描述（可选）';

  @override
  String get gorselDegradeTasarimi => '4. 视觉与渐变设计';

  @override
  String get bagimsizCodys => '独立 Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz => '您没有已发布的故事。您也可以独立发布 Cody\'s。';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz => '您必须登录才能分享 Cody\'s。';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s 发布成功！🎉';

  @override
  String get codysOlusturCodex => '创建 Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return '确定要删除节点 \"$title\" 吗？';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" 已删除。';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return '在 Codex 应用上阅读这篇精彩的互动故事：$storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      '写一段简短的描述来吸引读者。这是您故事的橱窗文本...';

  @override
  String sifreOlusturulamadi(String error) {
    return '无法创建密码：$error';
  }

  @override
  String get buradanBaslaUst => '1. 从这里开始';

  @override
  String get hikayeSonuUst => '故事结局';

  @override
  String get kararNoktasiUst => '决策点';

  @override
  String get son => '结束';

  @override
  String get eksik => '缺失';

  @override
  String get baslikZorunlu => '标题 *';

  @override
  String get kategoriZorunlu => '分类 *';

  @override
  String get dilZorunlu => '语言 *';

  @override
  String get hedefKitle => '目标受众';

  @override
  String get kapakResmiUst => '封面图片';

  @override
  String get orijinal => '原创';

  @override
  String get isimsizHikaye => '未命名故事';

  @override
  String get azOnce => '刚刚';

  @override
  String get begen => '点赞';

  @override
  String get yorum => '评论';

  @override
  String get hediye => '礼物';

  @override
  String get geri => '返回';

  @override
  String get yetiskin => '成人';

  @override
  String get karakterler => '角色';

  @override
  String get evet => '是';

  @override
  String get hayir => '否';

  @override
  String get genel => '通用';

  @override
  String get detaylar => '详情';

  @override
  String get ayarlar => '设置';

  @override
  String get yeniHikayeOlustur => '创建新故事';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin => '设置故事的基本信息';

  @override
  String get anonim => '匿名';

  @override
  String get bolumlerUpper => '章节';

  @override
  String get yazarUpper => '作者';

  @override
  String get yorumlarUpper => '评论';

  @override
  String get duetBadge => '双人合作';

  @override
  String get interaktifUpper => '互动';

  @override
  String get goruntulenmeStat => '浏览量';

  @override
  String get begeniStat => '喜欢';

  @override
  String get yorumStat => '评论';

  @override
  String get kelimeStat => '字数';

  @override
  String get okumaStat => '阅读时间';

  @override
  String get yayinTarihiLabel => '发布日期';

  @override
  String get durumLabel => '状态';

  @override
  String get dilLabel => '语言';

  @override
  String get telifLabel => '版权';

  @override
  String get hedefKitleLabel => '目标受众';

  @override
  String get kelimeSuffix => '字';

  @override
  String get dakikaSuffix => '分钟';

  @override
  String get saatSuffix => '小时';

  @override
  String bolumParam(Object number) {
    return '第 $number 章';
  }

  @override
  String get badgeOriginal => '原创';

  @override
  String get readsCountSuffix => '次阅读';

  @override
  String get likesCountSuffix => '个赞';

  @override
  String get collectionNightReadsTitle => '深夜阅读';

  @override
  String get collectionNightReadsSubtitle => '睡前扣人心弦的悬疑惊悚故事';

  @override
  String get collectionEpicWorldsTitle => '史诗世界';

  @override
  String get collectionEpicWorldsSubtitle => '魔法王国、巨龙与传奇之旅';

  @override
  String get collectionHeartbeatTitle => '心跳悸动';

  @override
  String get collectionHeartbeatSubtitle => '热烈的爱恋、难忘的邂逅与浓烈的情感';

  @override
  String get tagTrailers => '🎬 预告';

  @override
  String get tagAudio => '🎙️ 有声';

  @override
  String get tagNewDiscoveries => '✨ 新发现';

  @override
  String get startCodysFeed => '开启 Cody\'s 流';

  @override
  String get firstChapter => '第1章';

  @override
  String get untitledBook => '无标题书籍';

  @override
  String get tagGlobal => '全球';

  @override
  String get enYeni => '最新';

  @override
  String get sonuc => '条结果';

  @override
  String get aboutUs => '关于我们';

  @override
  String get rules => '社区规则';

  @override
  String get contact => '联系与支持';

  @override
  String get legalNotice => '法律声明';

  @override
  String get aboutUsTitle => '关于法典';

  @override
  String get aboutUsContent =>
      '欢迎来到 CODEX - 数字叙事的未来\n\n1. 我们是谁\nCodex 是专为全球读者和作者设计的下一代互动故事阅读和创意写作平台。我们将沉浸式视觉设计、基于分支的叙事选择机制、社区讨论和创作者货币化融入到 Web、iOS 和 Android 上提供的无缝跨平台体验中。\n\n2. 互动阅读体验\n- 读者选择：在关键的交汇点塑造故事情节并探索不同的结局。\n- 科迪短语录：探索用定制渐变卡制作的迷人故事时刻、语录和预告片。\n- 音频和旁白：通过丰富的旁白音频和身临其境的配乐播放来聆听故事。\n- 实时讨论和在线评论：在章节段落内与其他读者联系。\n\n3. 对于作家和创作者\n- 创作者货币化：通过高级章节锁定、读者打赏和独家作者订阅，从您的故事中赚取收入。\n- 创作者工作室：起草故事、管理角色表、设置分支节点、跟踪分析以及自定义章节解锁定价。\n- 经过验证的作者徽章：建立声誉，在趋势广告牌上获得曝光度，并将收入直接提取到您的银行帐户。\n\n4. 全球可及性\nCodex 已本地化为 60 种全球语言，具有即时翻译和响应式网页设计，为各大洲的故事讲述者和读者提供支持。\n\n使命：让每个声音都能讲述自己的故事，为读者提供无限的沉浸式世界。';

  @override
  String get communityRulesTitle => '社区准则和内容规则';

  @override
  String get communityRulesContent =>
      '法典社区指南和内容政策\n最后更新时间：2026\n\n1. 尊重和安全\nCodex 是一个欢迎创意表达的社区。我们对以下方面保持零容忍：\n- 针对种族、民族、宗教、残疾、性别或性取向的骚扰、欺凌、威胁或仇恨言论。\n- 人肉搜索、分享私人详细信息或冒充其他个人或创作者。\n\n2. 知识产权与原创作品\n- 对于在 Codex 上发布的原创故事，您保留 100% 的知识产权。\n- 严禁抄袭、复制、未经明确许可翻译或上传受版权保护的作品。\n- 重复侵犯版权将导致永久帐户暂停和内容删除。\n\n3. 成熟且敏感的内容\n- 包含成人主题（暴力、露骨浪漫、心理惊悚片）的故事在出版时必须正确贴上 18+ 成人标签。\n- 未标注的露骨内容或涉及伤害未成年人的内容将立即永久删除。\n\n4. 合理使用和社区行为\n- 不要向评论部分、讨论区或阅读列表发送包含促销链接或不相关内容的垃圾邮件。\n- 严格禁止操纵阅读指标、人为拉票或机器人帐户。';

  @override
  String get contactUsTitle => '联系与帮助中心';

  @override
  String get contactUsContent =>
      '需要帮助或有疑问？我们随时为您服务\n\n1. 官方支持电子邮件\n如需技术帮助、账户查询、付款/钱包问题或一般反馈：\n- 电子邮件：hello@codexstories.com\n- 典型响应时间：24-48 个工作小时内。\n\n2. 作者和验证支持\n如果您是一名作家，正在申请验证徽章状态、订阅收入合作伙伴关系或合同查询：\n- 主题行前缀：[作者支持] 或 [验证请求]\n- 发送至：hello@codexstories.com\n\n3. 版权和 DMCA 删除通知\n如果您认为 Codex 上的内容侵犯了您的版权，请提供：\n- 受版权保护的作品的标识。\n- 侵权材料的 URL/链接。\n- 所有权证明和联系信息。\n- 发送至：hello@codexstories.com，主题为 [DMCA 通知]。\n\n4. 社交与社区\n关注我们的官方渠道了解平台更新、写作比赛和阅读挑战。';

  @override
  String get legalDisclosureFullContent =>
      '法律信息、货币化政策和免责声明\n最后更新时间：2026\n\n1. 数字货币经济\n- 在 Codex 中购买的硬币是虚拟的应用内商品，专门用于解锁高级章节、提示作者和访问独家内容。\n- 虚拟币不包含现金等价物，不能退款或转移到平台之外。\n\n2. 作家收入和提款\n- 通过锁定章节、订户通行证和小费赚取金币的经过验证的作家可以通过作家钱包请求法定付款。\n- 付款请求须遵守最低提款门槛、标准处理验证和地区税务法规。\n\n3. 平台费用及运营成本\n- Codex 保留标准平台费用，以涵盖服务器基础设施、云数据存储、支付处理器佣金和持续功能维护。\n\n4. 免责声明\n- 所有用户生成的故事、评论和讨论仅代表其各自作者的观点。\n- Codex 不保证服务不会中断或没有错误，但会努力实现最大的可靠性和数据完整性。';

  @override
  String get webGuestBannerText => '请登录以阅读有关 Codex 的故事和章节。';

  @override
  String get storyPricingSettings => '故事定价设置';

  @override
  String get manageStory => '管理';

  @override
  String get notificationsSeoDesc => '法典通知和反馈中心。';

  @override
  String get notificationsSubtitle => '关于您的故事的活动、阅读互动和社区公告';

  @override
  String get markAllReadSuccess => '所有通知均标记为已读。';

  @override
  String get supportAndFeedback => '支持与反馈';

  @override
  String get noNotificationsYet => '还没有通知。';

  @override
  String get contactCodexTeam => '联系法典团队';

  @override
  String get contactCodexTeamDesc => '与我们分享您的反馈、功能想法或技术问题。';

  @override
  String get feedbackSentSuccess => '您的反馈已成功发送。谢谢你！';

  @override
  String get loginToViewNotifications => '登录查看您的通知';

  @override
  String get leaderboardSeoDesc => 'Codex 排行榜：排名靠前的作家、热门作品和最活跃的读者。';

  @override
  String get leaderboardSubtitle => 'Codex 上排名靠前的作家、热门作品和最活跃的读者';

  @override
  String get metricReads => '读';

  @override
  String get liste => '列表';

  @override
  String get alinti => '报价';

  @override
  String get kategorilerVeKanallar => '类别和频道';

  @override
  String get tartismaBaslatAciklama => '与社区分享您的想法、提出问题或讨论理论。';

  @override
  String get reklamKoduHtmlScript => '广告代码（HTML / 脚本 / Google AdSense）';

  @override
  String get yayinlaKisaYol => '快速发布';

  @override
  String get gundemdekiKonular => '热门话题';

  @override
  String get ilkTartismayiSenBaslat => '这里还没有打开任何主题。成为第一个发起讨论的人！';

  @override
  String get etiketEkleHint => '添加标签（例如#fantasy、#characters）...';

  @override
  String get tartismaIcerigi => '讨论内容';

  @override
  String get hikayeBagla => '附加故事';

  @override
  String get reklamKoduHint =>
      '将您的 <script>...</script> 或 <ins class=\'adsbygoogle\'>...</ins> 代码粘贴到此处';

  @override
  String get inceleDetay => '探索';

  @override
  String get sohbetlerdeAra => '在聊天中搜索...';

  @override
  String get bannerBaslik => '横幅标题';

  @override
  String get reklamlariEtkinlestirAciklama => '在整个网站上启用原生广告和脚本广告展示位置。';

  @override
  String get saatOnce => '几小时前';

  @override
  String get lutfenBirBaslikGirin => '请输入标题';

  @override
  String get sponsorlu => '赞助';

  @override
  String get sponsorluIcerik => '赞助内容';

  @override
  String get gorsel => '图片';

  @override
  String get kanallardaAra => '在频道中搜索...';

  @override
  String get sen => '你';

  @override
  String get tartismaBasariylaOlusturuldu => '讨论发布成功！';

  @override
  String get oku => '阅读';

  @override
  String get tartismaIcerikHint => '你有什么想法？在这里写下详细信息...';

  @override
  String get hikayeSec => '选择一个故事';

  @override
  String get tartismaBasligiHint => '写一个引人注目的标题来总结主要主题......';

  @override
  String get sponsorluIcerikAciklama => '为我们的社区策划的推荐和发布商公告。';

  @override
  String get baglantiPanoyaKopyalandi => '链接已复制到剪贴板！';

  @override
  String get haftaninYazarlari => '本周作家';

  @override
  String get egik => '斜体';

  @override
  String get birHataOlustu => '发生错误';

  @override
  String get teoriVeInceleme => '理论与评论';

  @override
  String get yenile => '刷新';

  @override
  String get gorselEkle => '添加图片';

  @override
  String get ayarlarBasariylaKaydedildi => '设置保存成功！';

  @override
  String get lutfenBirIcerikGirin => '请输入讨论内容';

  @override
  String get yazarlarYukleniyor => '正在加载作家...';

  @override
  String get ozelSponsorBannerAyarlari => '自定义赞助商/促销横幅设置';

  @override
  String get sonucBulunamadi => '没有找到结果';

  @override
  String get ornekBannerAciklama => '例如：立即探索我们的新奇幻系列！';

  @override
  String get yeniBirTartismaBaslat => '开始新的讨论';

  @override
  String get iptal => '取消';

  @override
  String get dakikaOnce => '分钟前';

  @override
  String get mesajlar => '留言';

  @override
  String get toplulukKurallariKisa => '使用尊重的语言，警告剧透，并尊重版权。';

  @override
  String get ornekBannerBaslik => '例如：本周精选书籍';

  @override
  String get birKanalSecin => '选择频道';

  @override
  String get reklamAyarlariniKaydet => '保存广告设置';

  @override
  String get bannerHedefBaglanti => '横幅目标链接 (URL)';

  @override
  String get kanallar => '渠道';

  @override
  String get reklamlariEtkinlestir => '启用广告';

  @override
  String get tartismaBasligi => '讨论标题';

  @override
  String get kalin => '粗体';

  @override
  String get hikayeAraHint => '搜索故事标题或作者...';

  @override
  String get bagliHikaye => '附故事';

  @override
  String get yeniBirSohbetBaslatin => '搜索或使用新消息按钮开始与读者或作者聊天。';

  @override
  String get tartismayiYayinla => '发表讨论';

  @override
  String get profil => '公司简介';

  @override
  String get yazarlikTavsiyesi => '写作建议';

  @override
  String get kod => '代码';

  @override
  String get reklamYonetimi => '广告管理';

  @override
  String get dusunceleriniTopluluklaPaylas => '与社区分享您的想法、理论或问题......';

  @override
  String get reklamYonetimiAciklama => '在整个网站上配置广告和赞助商空间。';

  @override
  String get toplulukKurallari => '社区准则';

  @override
  String get hikayeHakkinda => '关于故事';

  @override
  String get bannerAciklama => '横幅说明';

  @override
  String get bannerGorselUrl => '横幅图片 URL';

  @override
  String get direktMesajlar => '直接消息';

  @override
  String get kesfet => '探索';

  @override
  String get birSohbetSecin => '选择聊天';

  @override
  String get pulseSixtyLanguagesLiterature => '60种语言的文学作品';

  @override
  String get pulseAudioStoriesAndNarration => '有声故事与旁白';

  @override
  String get pulseInteractiveAndCoAuthored => '互动与多作者共创';

  @override
  String get pulseWriterAndReaderClubs => '作家与读者俱乐部';

  @override
  String get appleSignInAdminTitle => '通过 Apple 登录';

  @override
  String get appleSignInAdminSubtitle => '为网页和移动端用户显示或隐藏通过 Apple 登录的选项。';

  @override
  String get secureAuthNote => '安全加密登录 • 保护您的隐私';

  @override
  String get kitapKulubu => '读书俱乐部';

  @override
  String get yazarlikTavsiyeleri => '写作建议';

  @override
  String get karakterAnalizi => '人物分析';

  @override
  String get evrenTasarimi => '世界构建';

  @override
  String get sesliHikayeler => '有声故事';

  @override
  String get codexUyesi => 'Codex 成员';

  @override
  String get tartisma => '讨论';

  @override
  String get tumAkis => '所有动态';

  @override
  String get populerVeTrend => '热门与趋势';

  @override
  String get benimBasliklarim => '我的话题';

  @override
  String get okur => '读者';

  @override
  String get anladim => '明白了';

  @override
  String get baglantiyiKopyala => '复制链接';

  @override
  String get tartisBaglantiKopyalandi => '讨论链接已复制到剪贴板！';

  @override
  String get buYorumuSilmekIstediginize => '确定要删除此评论吗？';

  @override
  String get yorumuSil => '删除评论';

  @override
  String get userProfileNotFoundDesc => '您查找的用户个人资料不存在或已被删除。';

  @override
  String get accountDeleted => '帐户已删除';

  @override
  String get accountDeletedDesc => '该用户已注销其帐户或该帐户不再处于活动状态。';

  @override
  String get yazaraAboneOl => '订阅作者';

  @override
  String get jetonPaketleri => '金币礼包';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s 链接已复制到剪贴板！';

  @override
  String get seckinIcerik => '高级内容';

  @override
  String get yazarProfilineGit => '前往个人主页';

  @override
  String get kayitliKitaplar => '已保存的故事';

  @override
  String get kutuphanemdeAraHint => '在书库中搜索（书名、作者）...';

  @override
  String get sonEklenenler => '最近添加';

  @override
  String get sonOkunanlar => '最近阅读';

  @override
  String get dilVeBolge => '语言与地区';

  @override
  String get gorselIipucu => '图片提示';

  @override
  String get galeriyiAc => '打开相册';

  @override
  String get versiyon => '版本';

  @override
  String get bugunKatildin => '今天加入';

  @override
  String get bugunKatildi => '今天加入';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz => '您目前尚未订阅任何作者。';

  @override
  String get sevdiginizYazarlariDesteklemekIcin => '您可以订阅喜爱的作者以支持他们的创作。';

  @override
  String get toplamAbonelik => '总订阅数';

  @override
  String get sizeOzelAvantajlar => '您的专享特权：';

  @override
  String get bolumOkundu => '章已读';

  @override
  String get kararSorusu => '抉择问题';

  @override
  String get kararSorusuOrnek => '例：萨拉应该开门吗？';

  @override
  String get henuzAbonenizBulunmuyor => '您目前尚未拥有任何订阅者。';

  @override
  String get satinAlAction => '购买';

  @override
  String get tumunuSatinAl => '购买全部章节';

  @override
  String get tumBolumleriTekSeferdeAc => '一次性解锁全部章节';

  @override
  String get tumBolumlerAcildi => '全部章节已解锁！🎉';

  @override
  String get fiyatlandirmaGuncellendi => '定价更新成功！🎉';

  @override
  String get premiumBolumlerUcretDuzenle => '设置章节与批量解锁价格';

  @override
  String get yetersizBakiyeHata => '余额不足或发生错误。';

  @override
  String get readAction => '阅读';

  @override
  String get inceleAction => '查看';

  @override
  String get yeniListeOlustur => '创建新书单';

  @override
  String get koleksiyonOlusturuldu => '书单创建成功！';

  @override
  String get listeyiSil => '删除书单';

  @override
  String get listeSilindi => '书单已删除。';

  @override
  String get inLibrary => '已在书库';

  @override
  String get addToLibrary => '加入书库';

  @override
  String get harikaExclamation => '太棒了！';

  @override
  String get abonelereSunulanAvantajlar => '订阅者特权福利：';

  @override
  String get toplamAbone => '总订阅者';

  @override
  String get communityNewsHeadline => '社区动态';

  @override
  String get communityLiveBadge => '直播中';

  @override
  String communityUserJoined(String name) {
    return '$name 加入了 Codex！欢迎！🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name 发布了第一本书：《$title》📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name 分享了新故事：《$title》✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '《$title》正在热门趋势中！🔥';
  }

  @override
  String get communityJustNow => '刚刚';

  @override
  String get communityViewAction => '查看';

  @override
  String get differentExperiences => '独特体验';

  @override
  String get interactiveStoriesTitle => '互动故事';

  @override
  String get interactiveStoriesSubtitle => '用你的抉择决定最终结局';

  @override
  String get interactiveStoriesBadge => '由你抉择';

  @override
  String get duetStoriesTitle => '联袂之作';

  @override
  String get duetStoriesSubtitle => '两位作者，共谱传奇';

  @override
  String get duetStoriesBadge => '合著';

  @override
  String dailyReadingStreak(int count) {
    return '连续阅读 $count 天';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return '今日已读 $current/$target 分钟 • 太棒了！';
  }

  @override
  String get dailyQuoteTitle => '今日名言';

  @override
  String get quoteSampleText => '“言语如天际星辰，独曜其光，聚成宇宙。”';

  @override
  String get quoteAuthor => 'Codex 文学俱乐部';

  @override
  String get quoteStory => '星辰轻语';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return '在 Codex 上查看 $name（@$username）的个人主页：\n$url';
  }

  @override
  String get channelTitle => '频道';

  @override
  String monthlySupportCoins(int price) {
    return '每月支持：$price Codex 币';
  }

  @override
  String get confirmUpper => '确认';

  @override
  String get newReadingListTitle => '新建书单';

  @override
  String get enterListNameHint => '输入书单名称...';

  @override
  String get addFirstBoardPhoto => '添加你的首张画板图片';

  @override
  String get codysTeasersTitle => 'CODYS 预告';

  @override
  String get followingStatus => '已关注';

  @override
  String get followAction => '关注';

  @override
  String get ratingUpper => '评分';

  @override
  String get savedUpper => '已保存';

  @override
  String get authorsNoteUpper => '作者寄语';

  @override
  String get showLess => '收起';

  @override
  String get readMore => '阅读全文';

  @override
  String charactersCountNoun(int count) {
    return '$count 个角色';
  }

  @override
  String get vibeDarkAtmosphere => '幽暗氛围';

  @override
  String get vibeTimeTravel => '时空穿越';

  @override
  String get vibeEmotionalDepth => '情感深度';

  @override
  String get vibeMysteryIntrigue => '悬疑内幕';

  @override
  String get vibeFastPaced => '节奏紧凑';

  @override
  String get vibeEpicMagic => '史诗魔法';

  @override
  String get vibeImmersiveStory => '身临其境的叙事';

  @override
  String get vibeUniqueWorld => '独特世界观';

  @override
  String get storyVibesUpper => '阅读氛围';

  @override
  String get characterThoughtsUpper => '角色心声';

  @override
  String get tableOfContentsUpper => '目录';

  @override
  String get searchChaptersTooltip => '搜索章节';

  @override
  String get sortNewestFirst => '从新到旧';

  @override
  String get sortOldestFirst => '从旧到新';

  @override
  String get searchChapterHint => '搜索章节名称或编号...';

  @override
  String get noMatchingChapters => '未找到匹配的章节';

  @override
  String get audioUpper => '音频';

  @override
  String get nextUpper => '下一章';

  @override
  String readingTimeRemaining(int minutes) {
    return '剩余阅读时间 $minutes 分钟';
  }

  @override
  String get bookCompletedMessage => '全书完结！🎉';

  @override
  String get readingProgressUpper => '阅读进度';

  @override
  String reviewsCount(int count) {
    return '$count 条评价';
  }

  @override
  String get rateAndReview => '评价与书评';

  @override
  String get rateAndReviewUpper => '去评分';

  @override
  String get rateAndReviewDesc => '与读者分享你对这个故事的看法。';

  @override
  String get writeReviewHint => '在此输入你的评价...';

  @override
  String get reviewSharedSuccess => '评价发布成功！';

  @override
  String get submitReviewUpper => '提交评价';

  @override
  String get reReadUpper => '重新阅读';

  @override
  String continueFromChapter(int chapter, int pct) {
    return '从第 $chapter 章继续 ($pct%)';
  }

  @override
  String get readersAlsoRead => '读者还阅读了';

  @override
  String angelInvestorSuccess(String title) {
    return '恭喜！你已成为《$title》的官方天使投资人！';
  }

  @override
  String get angelInvestorFailed => '赞助未能完成。可能是余额不足。';

  @override
  String get tierGold => '黄金';

  @override
  String get perkPatronWall => '故事页面“赞助者墙”永久留名';

  @override
  String get perkSecretEpilogue => '独家获取作者的“秘密尾声/幕后花絮”';

  @override
  String get perkPatronBadge => '在评论和个人主页中闪耀的专属赞助者徽章';

  @override
  String becomePatronWithCoins(int coins) {
    return '使用 $coins Codex 币成为赞助者';
  }

  @override
  String get exploreSubtitle => '发现故事、宇宙和作者';

  @override
  String get popularGenres => '热门流派';

  @override
  String get genresCountSuffix => '流派';

  @override
  String get curatedBadge => '精选';

  @override
  String get topTenBadge => '前10名';

  @override
  String get trendingRankBadge => '趋势榜';

  @override
  String get storyCountUnit => '部作品';

  @override
  String get codexOriginalBadge => 'CODEX 原创';

  @override
  String get newReleases => '新发布';

  @override
  String get popularAuthors => '热门作者';

  @override
  String get anonymousUser => '匿名';

  @override
  String get newBadge => '最新';

  @override
  String get chapterDecisionPoll => '章节末尾决策投票';

  @override
  String get pollClosed => '已结束';

  @override
  String pollSubtitleDesc(int count) {
    return '作者可根据最高票选项来创作下一章 • $count 票';
  }

  @override
  String pollVoteCount(int count) {
    return '$count 票';
  }

  @override
  String get endOfChapterPollTitle => '章节末尾决策 / 预测投票';

  @override
  String get addEndOfChapterPoll => '添加章节末尾投票';

  @override
  String get endOfChapterPollDesc => '让读者在章节末尾对故事走向或剧情预测进行投票。';

  @override
  String get updateChapterAndPollDesc => '更新修改与投票设置。';

  @override
  String get pollBadge => '投票';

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
