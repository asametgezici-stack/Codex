// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'コーデックス';

  @override
  String get codyTitle => 'コーディさんの';

  @override
  String get codySubtitle => 'スワイプして新しいストーリーを見つける';

  @override
  String get publish => '公開';

  @override
  String get selectStoryOptional => '1. ストーリーを選択します (オプション)';

  @override
  String get noStoryNeeded => '投稿をストーリーにリンクする必要はありません。';

  @override
  String get independentPost => '独立したポスト';

  @override
  String get selectColor => '色の選択';

  @override
  String get sendMessage => 'メッセージとして送信';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nCodex アプリでこの素晴らしい Cody を発見しました。 ✨\n今すぐダウンロード: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'コーディの作成';

  @override
  String get livePreview => 'ライブプレビュー';

  @override
  String get quoteHint => 'ここに印象的な引用を書きます...';

  @override
  String get gradientPresets => 'グラデーションのプリセット';

  @override
  String get codySuccess => 'コーディが正常に追加されました。 🎉';

  @override
  String get codyEmpty => 'まだコーディーはいません。';

  @override
  String get saved => '保存されました';

  @override
  String get savedTeasersSubtitle => '保存した投稿';

  @override
  String get noSavedTeasers => 'まだ投稿を保存していません。';

  @override
  String get readingList => '読書リスト';

  @override
  String get premiumMembership => 'プレミアム会員';

  @override
  String get premiumBenefit => '無制限の読み書き';

  @override
  String get readingHistory => '読書履歴';

  @override
  String get coinStore => 'コインストア';

  @override
  String get dayMode => 'デイモード';

  @override
  String get nightMode => 'ナイトモード';

  @override
  String get helpSupport => 'ヘルプとサポート';

  @override
  String get shareApp => 'アプリを共有する';

  @override
  String get viewProfile => 'プロフィールを見る';

  @override
  String get shareAppText =>
      'Codex - ストーリーの読み書きプラットフォーム\n\n何千もの物語を見つけて、自分だけの物語を書いてください!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => '見つける';

  @override
  String get noDiscoverContent => 'まだ発見できるコンテンツはありません。';

  @override
  String sharedTeaser(String title) {
    return 'コーディを共有しました: $title';
  }

  @override
  String sentTo(String name) {
    return '$name に送信されました';
  }

  @override
  String get sendToFriend => '友達に送る';

  @override
  String get searchFriend => '友達を検索...';

  @override
  String get ok => 'わかりました';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String error(String errorMessage) {
    return 'エラー: $errorMessage';
  }

  @override
  String get loading => '読み込み中...';

  @override
  String get trendingStories => '急上昇中のストーリー 🔥';

  @override
  String get bestOfWeek => '今週のベスト';

  @override
  String get bestOfWeekDesc => '今週最も読まれた作品';

  @override
  String get hiddenGems => '隠れた名作';

  @override
  String get hiddenGemsDesc => '発見されるのを待っている傑作';

  @override
  String get shortAndSweet => '短編・読み切り';

  @override
  String get shortAndSweetDesc => '一度の読書で読み終えられるストーリー';

  @override
  String get featuredCollections => '注目のコレクション';

  @override
  String get freshAuthors => '新人作家 🌟';

  @override
  String get waitingToBeDiscovered => '発見を待つ作品 💎';

  @override
  String get whatsYourMood => '今の気分は？';

  @override
  String get moodSad => '悲しい';

  @override
  String get moodExciting => 'ワクワクする';

  @override
  String get moodRomantic => 'ロマンチック';

  @override
  String get moodScary => '怖い';

  @override
  String get moodRelaxing => 'リラックス';

  @override
  String get moodMysterious => 'ミステリアス';

  @override
  String get moodFunny => '面白い';

  @override
  String get processing => '処理中...';

  @override
  String get save => '保存';

  @override
  String get update => '更新';

  @override
  String get add => '追加';

  @override
  String get close => '閉じる';

  @override
  String get send => '送信';

  @override
  String get share => '共有';

  @override
  String get message => 'メッセージ';

  @override
  String get linkCopied => 'リンクがクリップボードにコピーされました';

  @override
  String get edit => '編集';

  @override
  String get remove => '取り消し';

  @override
  String get unknown => '不明';

  @override
  String get status => 'ステータス';

  @override
  String get reject => '拒否';

  @override
  String get pay => '支払う';

  @override
  String get price => '価格';

  @override
  String get yes => 'はい';

  @override
  String get no => 'いいえ';

  @override
  String get all => 'すべて';

  @override
  String loginFailed(String error) {
    return 'ログイン失敗: $error';
  }

  @override
  String generalError(String message) {
    return '一般的なエラー: $message';
  }

  @override
  String get googleUser => 'Googleユーザー';

  @override
  String get defaultBioReader => 'こんにちは、新しい読者です！';

  @override
  String get defaultBioWriter => 'こんにちは、新しい作家です！';

  @override
  String get fillAllFields => 'すべての項目を入力してください。';

  @override
  String get ageRestrictionError => 'アプリを利用するには13歳以上である必要があります。';

  @override
  String get unknownError => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get login => 'ログイン';

  @override
  String get signup => '新規登録';

  @override
  String get email => 'メールアドレス';

  @override
  String get invalidEmail => '無効なメールアドレスが入力されました。';

  @override
  String get username => 'ユーザー名';

  @override
  String get usernameHint => '例: bookworm';

  @override
  String get usernameLengthError => '最低4文字以上。';

  @override
  String get usernameSpaceError => 'スペースを含めることはできません。';

  @override
  String get password => 'パスワード';

  @override
  String get passwordLengthError => '最低6文字以上。';

  @override
  String get gender => '性別';

  @override
  String get female => '女性';

  @override
  String get male => '男性';

  @override
  String get preferNotToSay => '回答しない';

  @override
  String get birthDate => '生年月日';

  @override
  String get select => '選択';

  @override
  String get or => 'または';

  @override
  String get google => 'グーグル';

  @override
  String get noAccountSignup => 'アカウントをお持ちでないですか？ 新規登録';

  @override
  String get haveAccountLogin => '既にアカウントをお持ちですか？ ログイン';

  @override
  String get oneLastStep => 'あと一歩です！ 🎉';

  @override
  String get completeInfoToContinue => '続行するには情報を入力してください。';

  @override
  String get chooseUsername => 'ユーザー名を選択';

  @override
  String get completeRegistration => '登録を完了する';

  @override
  String get loginNeededTitle => 'ログインが必要です';

  @override
  String get loginNeededSubtitle => 'このアクションを実行するにはログインする必要があります。';

  @override
  String get signInWithGoogle => 'Googleでサインイン';

  @override
  String get signInWithApple => 'Apple でサインインする';

  @override
  String get otherLoginOptions => 'その他のログイン オプション';

  @override
  String get writerPortal => '作家ポータル';

  @override
  String get continuingStories => '連載中';

  @override
  String get completedStories => '完結済み';

  @override
  String get saving => '保存中...';

  @override
  String get storyPublished => 'ストーリーが公開されました！';

  @override
  String get draftCreated => '下書きが作成されました！';

  @override
  String get writeNewStory => '新しいストーリーを書く';

  @override
  String get noCompletedStories => '完結したストーリーは見つかりませんでした。';

  @override
  String get noStoriesYet => 'まだストーリーがありません。';

  @override
  String get untitled => '無題';

  @override
  String get draft => '下書き';

  @override
  String get createNewStory => '新しいストーリーを作成';

  @override
  String get create => '作成';

  @override
  String get selectCover => 'カバーを選択';

  @override
  String get storyTitleLabel => 'タイトル (件名)';

  @override
  String get categoriesLabel => 'カテゴリー (1つのみ選択)';

  @override
  String get selectCategory => 'カテゴリーを選択してください';

  @override
  String get selectCategorySingle => 'カテゴリーを選択 (1つのみ)';

  @override
  String get heroes => '登場人物';

  @override
  String get addCharacterName => 'キャラクター名を追加';

  @override
  String get targetAudience => 'ターゲット層';

  @override
  String get adultLabel => '成人向け (+18)';

  @override
  String get descriptionIntro => '説明 / 導入';

  @override
  String get writeIntroWithAI => 'AIで導入文を書く';

  @override
  String get summaryHint => '読者を惹きつける導入文やあらすじを書きましょう...';

  @override
  String get addTagHint => 'タグを追加 (Enterキー)';

  @override
  String get copyrights => '著作権';

  @override
  String get copyrightType => '著作権の種類';

  @override
  String get allRightsReserved => '著作権留保 (All Rights Reserved)';

  @override
  String get allRightsReservedDesc =>
      '著者はこの作品に対するすべての権利を所有します。許可なくその一部を複製することはできません。';

  @override
  String get publicDomain => 'パブリックドメイン';

  @override
  String get publicDomainDesc => 'この作品には著作権制限はありません。誰でも使用、改変、配布することができます。';

  @override
  String get creativeCommonsAttribution => 'クリエイティブ・コモンズ (帰属)';

  @override
  String get creativeCommonsAttributionDesc =>
      '著者に適切なクレジットを与える限り、他の人がこの作品を共有したり改変したりすることができます。';

  @override
  String get creativeCommonsNonCommercial => 'クリエイティブ・コモンズ（非営利）';

  @override
  String get creativeCommonsNonCommercialDesc =>
      '他の人は、非営利目的に限り、クレジットを明記してこの作品を共有および改変することができます。';

  @override
  String get copyrightAccept => '著作権の規則を読み、私のストーリーがオリジナルであることを認めます。';

  @override
  String get aiRequirementWarning =>
      'AIを利用するには、タイトル、カテゴリー、少なくとも1人のキャラクターを入力してください。';

  @override
  String get aiGenerating => 'AIがストーリーの導入文を作成中... 🤖';

  @override
  String get introCreated => '導入文が作成されました！ ✨';

  @override
  String get aiNoResponse => 'AIが応答できませんでした。';

  @override
  String get draftManagement => '下書き管理';

  @override
  String get published => '公開中';

  @override
  String get completed => '完結';

  @override
  String get storyCompletedMsg =>
      'ストーリーを「完結」としてマークします。\nこれはストーリーが終了し、新しいエピソードが追加されないことを示します。\n\nストーリーは「完結済み」タブに移動されます。';

  @override
  String get storyContinuingMsg => 'ストーリーを再び「連載中」に設定し、「連載中」タブに戻します。';

  @override
  String get completeStoryQuestion => 'ストーリーを完結させますか？';

  @override
  String get continueStoryQuestion => '連載を再開しますか？';

  @override
  String get storyCompletedSuccess => 'ストーリーが完結しました！ 🎉';

  @override
  String get storyReactivated => 'ストーリーが再び有効になりました。';

  @override
  String get editStoryDetails => 'ストーリーの詳細を編集';

  @override
  String get isStoryPaidQuestion => 'このストーリーは有料になりますか？';

  @override
  String get publishing => '公開中...';

  @override
  String get storyPublishedSuccess => 'ストーリーが公開されました！';

  @override
  String get chapterUpdated => 'チャプターが更新されました！';

  @override
  String get chapterAdded => 'チャプターが追加されました';

  @override
  String get wordCountBonus => '🌟 1000文字達成！ポイントを獲得しました。';

  @override
  String get chapterDeleted => 'チャプターが削除されました。';

  @override
  String get deleteStoryQuestion => 'ストーリーを削除しますか？';

  @override
  String get deleteStoryWarning =>
      'この操作は取り消せません。\n\n- ストーリーがデータベースから削除されます。\n- すべてのチャプターが削除されます。\n- 読者のライブラリから消去されます。\n\n本当によろしいですか？';

  @override
  String get yesDelete => 'はい、削除します';

  @override
  String get generalStats => '総合統計';

  @override
  String get totalWords => '総文字数';

  @override
  String get totalComments => '総コメント数';

  @override
  String get totalLikes => '総いいね数';

  @override
  String get readDuration => '読書時間';

  @override
  String get chapterInteractionAnalysis => 'チャプター交流分析';

  @override
  String get mostRatedChapter => '最高評価のチャプター';

  @override
  String get mostCommentedChapter => '最多コメントのチャプター';

  @override
  String get scopeAnalysis => 'ボリューム分析';

  @override
  String get longestChapter => '最長チャプター';

  @override
  String get shortestChapter => '最短チャプター';

  @override
  String get noData => 'データなし';

  @override
  String get noChaptersAdded => 'チャプターはまだ追加されていません。';

  @override
  String get scheduled => '予約済み';

  @override
  String get publishToAddChapters => 'チャプターを追加する前にストーリーを公開してください。';

  @override
  String get writeNewChapter => '新しいチャプターを書く';

  @override
  String get untitledChapter => '無題のチャプター';

  @override
  String get editorLoadError => 'エディタの読み込みエラー';

  @override
  String get chapterUpper => 'チャプター';

  @override
  String get aiWriterAssistant => '✨ AI執筆アシスタント';

  @override
  String get continueStory => 'ストーリーを書き継ぐ';

  @override
  String get aiContinueDesc => '以前のチャプターを分析して続きを書きます。';

  @override
  String get createDraftScene => '下書き / シーン作成';

  @override
  String get aiDraftDesc => 'テーマとキャラクターを指定してシーンを作成します。';

  @override
  String get fixGrammar => '校正・文章の修正';

  @override
  String get aiFixDesc => '既存のテキストを修正します。';

  @override
  String get sceneCreator => 'シーン作成';

  @override
  String get sceneTopic => 'シーンのトピック / 出来事';

  @override
  String get sceneTopicHint => '例: アフメットが古い箱を見つける...';

  @override
  String get sceneCharacters => 'シーン内のキャラクター';

  @override
  String get sceneCharactersHint => '例: アフメット、アイシェ...';

  @override
  String get aiReadingHistory => '過去のチャプターを読み込んで続きを作成中... 📖';

  @override
  String get storyContinued => 'ストーリーの続きが作成されました！ ✨';

  @override
  String get turkish => 'トルコ語';

  @override
  String get english => '英語';

  @override
  String get russian => 'ロシア語';

  @override
  String get german => 'ドイツ語';

  @override
  String get french => 'フランス語';

  @override
  String get spanish => 'スペイン語';

  @override
  String get italian => 'イタリア語';

  @override
  String get aiThinking => 'AIが考えています... 🤖';

  @override
  String get added => '追加済み';

  @override
  String get aiResults => 'AIの結果';

  @override
  String get publishingOptions => '公開オプション';

  @override
  String get publishNow => '今すぐ公開';

  @override
  String get publishNowDesc => 'チャプターは即座に読者に表示されます。';

  @override
  String get schedulePublish => '予約投稿';

  @override
  String get schedulePublishDesc => '日付と時間を選択してください。';

  @override
  String get selectDate => '日付を選択';

  @override
  String get deleteChapter => 'チャプターを削除';

  @override
  String get deleteChapterConfirm => 'このチャプターは永久に削除されます。よろしいですか？';

  @override
  String get draftSaved => '下書きが保存されました。';

  @override
  String get editChapter => 'チャプターを編集';

  @override
  String get newChapter => '新規チャプター';

  @override
  String get chapterTitleLabel => 'チャプターのタイトル';

  @override
  String wordCount(int count) {
    return '文字数: $count';
  }

  @override
  String get attention => '注意！';

  @override
  String get seederWarning => 'この操作により、データベースに50人のユーザーと数百のストーリーが追加されます。続行しますか？';

  @override
  String get seederSuccess => 'テストデータが正常に作成されました！';

  @override
  String get fixingData => 'データを修復中... お待ちください。';

  @override
  String get dataFixed => 'データの修復が完了しました！検索が可能になりました。';

  @override
  String get logoUpdated => 'ロゴが更新されました！';

  @override
  String get logoReset => 'デフォルトのロゴに戻されました。';

  @override
  String get paymentSuccess => '支払いが正常に完了しました。';

  @override
  String get requestRejected => 'リクエストが拒否されました';

  @override
  String get userVerified => 'ユーザーが認証されました！ブルーバッジが付与されました。';

  @override
  String get featuredLimitError => 'ショーケースには最大5冊までしか登録できません。';

  @override
  String get addedToFeatured => '本がショーケースに追加されました！';

  @override
  String get removedFromFeatured => '本がショーケースから削除されました！';

  @override
  String get addNewPackage => '新しいパッケージを追加';

  @override
  String get editPackage => 'パッケージを編集';

  @override
  String get coinAmountHint => 'コイン量 (例: 100)';

  @override
  String get priceHint => '価格 (TL) (例: 39.99)';

  @override
  String get deleteConfirmation => '削除の確認';

  @override
  String get packageDeleteWarning => 'このパッケージはショップから削除されます。';

  @override
  String get adminPanel => '管理者パネル';

  @override
  String get dashboard => 'ダッシュボード';

  @override
  String get sales => '売上';

  @override
  String get payments => '支払い管理';

  @override
  String get approvals => '承認待ち';

  @override
  String get store => 'ショップ';

  @override
  String get showcase => 'ショーケース';

  @override
  String get settings => '設定';

  @override
  String get generalStatus => '全般ステータス';

  @override
  String get totalRevenue => '総収益';

  @override
  String get totalExpense => '総支出';

  @override
  String get netProfit => '純利益 (金庫)';

  @override
  String get totalSales => '総販売数';

  @override
  String get paidRequests => '支払い済みリクエスト';

  @override
  String get databaseTools => 'データベースツール';

  @override
  String get createTestData => 'テストデータ作成 (50ユーザー)';

  @override
  String get fixData => '既存データの修復 (キーワード追加)';

  @override
  String get searchNameOrEmail => '名前またはメールアドレスで検索';

  @override
  String get noRecordFound => '記録が見つかりませんでした。';

  @override
  String get noRequests => 'リクエストはありません。';

  @override
  String get noPendingRequests => '保留中の申請はありません。';

  @override
  String get noEmail => 'メールアドレスなし';

  @override
  String get noPackagesAdd => 'パッケージがありません。(+) で追加してください。';

  @override
  String get codexCoin => 'CODEXコイン';

  @override
  String get searchBookTitle => '作品タイトルで検索...';

  @override
  String get bookNotFound => '作品が見つかりませんでした。';

  @override
  String showcaseNumber(int number) {
    return 'ショーケース番号: $number';
  }

  @override
  String get addToShowcase => 'ショーケースに入れる';

  @override
  String get full5of5 => '満杯 (5/5)';

  @override
  String get appearanceLogo => '外観とロゴ';

  @override
  String get currentLogo => '現在のロゴ';

  @override
  String get uploadLogo => 'ロゴをアップロード';

  @override
  String get resetToDefault => 'デフォルトに戻す';

  @override
  String logoSize(int size) {
    return 'ロゴサイズ: ${size}px';
  }

  @override
  String get themeColors => 'テーマカラー';

  @override
  String get primaryColor => 'メインカラー';

  @override
  String get backgroundColor => '背景色';

  @override
  String get pickColor => '色を選択';

  @override
  String get editorsChoice => 'エディターズ・チョイス';

  @override
  String get readNow => '今すぐ読む';

  @override
  String get storiesOfTheDay => '今日のストーリー 📅';

  @override
  String get completedStoriesSection => '完結したストーリー ✅';

  @override
  String get codexPicks => 'Codexのセレクション ✨';

  @override
  String get immersiveStories => '没入感抜群の作品 😲';

  @override
  String get codexOriginals => 'CODEXオリジナル';

  @override
  String get popularTrend => '人気＆トレンド';

  @override
  String get browseCategories => 'カテゴリーを閲覧';

  @override
  String get homeTab => 'ホーム';

  @override
  String get exploreTab => '見つける';

  @override
  String get writeTab => '書く';

  @override
  String get libraryTab => 'ライブラリ';

  @override
  String get profileTab => 'プロフィール';

  @override
  String get codexAiEnabled => 'CODEX AI 有効';

  @override
  String get aiRequirementTitle => '💡 システム要件';

  @override
  String get aiRequirementBody =>
      'Codex AIは、ストーリーのキャラクターとリアルタイムで対話できる高性能なインテリジェンスです。最高の体験のために、以下のスペックを推奨します：';

  @override
  String get aiWarningRisk =>
      '⚠️ 警告：要件を満たしていないデバイスでは、ラグや予期しないクラッシュが発生する可能性があります。';

  @override
  String get aiMinRam => '• 最小4GB RAM（6GB以上を推奨）';

  @override
  String get aiGpuRequired => '• OpenCL対応のGPU';

  @override
  String get startAiChat => 'AIチャットを開始';

  @override
  String get writersOfWeek => '今週の作家';

  @override
  String get mostActive => '最もアクティブ';

  @override
  String get continueReading => '読書を再開';

  @override
  String get whereYouLeftOff => '前回の続きから';

  @override
  String get noStories => 'まだストーリーがありません。';

  @override
  String get writersFlow => '今週の作家フィード';

  @override
  String get storyDownloading => 'ストーリーをダウンロード中...';

  @override
  String get downloadComplete => 'ダウンロード完了！';

  @override
  String get deleteConfirmationTitle => '削除しますか？';

  @override
  String get deleteConfirmationBody => 'このストーリーはデバイスから削除され、オフラインで読めなくなります。';

  @override
  String get downloadsDeleted => 'ダウンロード済みデータが削除されました。';

  @override
  String get addedToLibrary => 'ライブラリに追加されました！';

  @override
  String get removedFromLibrary => 'ライブラリから削除されました。';

  @override
  String get offlineWarning => 'インターネットに接続されておらず、ストーリーもダウンロードされていません。';

  @override
  String get offlineSelectChapter => 'オフラインモード: リストからチャプターを選択してください。';

  @override
  String get noChapters => 'まだチャプターがありません。';

  @override
  String get chapter => 'チャプター';

  @override
  String get chapters => 'チャプターリスト';

  @override
  String get chapterNotDownloaded => 'このチャプターはダウンロードされていません！';

  @override
  String get lockedChapter => 'ロックされたチャプター';

  @override
  String get lockedContentWarning =>
      'このチャプターはCodexオリジナルコンテンツです。読むにはロックを解除する必要があります。';

  @override
  String get unlock => 'ロック解除';

  @override
  String get unlockCost => '費用: 5コイン';

  @override
  String get chapterUnlockedEnjoy => 'ロックが解除されました！読書をお楽しみください。';

  @override
  String get insufficientCoins => 'コイン不足';

  @override
  String get insufficientCoinsBody => 'ウォレットの残高が不足しています。ショップへ移動しますか？';

  @override
  String get goToStore => 'ショップへ';

  @override
  String get tipSent => 'チップを送りました！';

  @override
  String get supportAuthor => '作家を応援する';

  @override
  String get supportAuthorBody => 'このストーリーが気に入ったら、作家にコインを送って感謝を伝えましょう。';

  @override
  String get likes => 'いいね';

  @override
  String get comments => 'コメント';

  @override
  String get views => '閲覧数';

  @override
  String get readingTime => '読書時間';

  @override
  String get offlineMode => 'オフラインモード';

  @override
  String get storyDownloadedOfflineMsg => 'このストーリーはダウンロード済みです。読み始めることができます。';

  @override
  String get deleteOfflineData => 'ストーリーを削除 (オフラインデータ)';

  @override
  String get noInternetOrStoryNotFound => 'ネット接続がないか、ストーリーが見つかりません。';

  @override
  String get author => '作家';

  @override
  String get noSummary => 'あらすじがありません。';

  @override
  String get summary => '説明';

  @override
  String get characters => '登場人物';

  @override
  String get adultWarning => '成人向け (+18)';

  @override
  String get general => '全般';

  @override
  String get copyrightUnknown => '著作権未指定';

  @override
  String get startReading => '読み始める';

  @override
  String get youMayAlsoLike => 'こちらもおすすめ';

  @override
  String get cost5Coins => '価格: 5コイン';

  @override
  String get chapterUnlockedMsg => 'ロック解除されました！読書をお楽しみください。';

  @override
  String get tipSentMsg => 'チップを送りました！';

  @override
  String get downloadCompleteMsg => 'ダウンロード完了！';

  @override
  String get insufficientBalance => '残高不足';

  @override
  String get tipSentSuccess => 'チップを送りました！ 🎉';

  @override
  String get chapterLockedTitle => 'このチャプターはロックされています';

  @override
  String get chapterLockedDesc => 'Codexオリジナルシリーズのこのチャプターを読むにはロック解除が必要です。';

  @override
  String get unlockWith5Coins => '5コインでロック解除';

  @override
  String get addInlineComment => '文章にコメントを追加';

  @override
  String get commentedText => 'コメント対象のテキスト:';

  @override
  String get yourComment => 'あなたのコメント:';

  @override
  String get writeYourOpinion => '意見を書く...';

  @override
  String get saveComment => 'コメントを保存';

  @override
  String get inlineCommentSaved => '文章へのコメントが保存されました！';

  @override
  String get chapterComments => 'チャプターのコメント';

  @override
  String get inlineComments => '文章内コメント';

  @override
  String get beFirstToComment => '最初のコメントを書きましょう！';

  @override
  String get noInlineComments =>
      'まだ文章へのコメントはありません。テキストを選択してコメントボタンを押して追加してください！';

  @override
  String get writeChapterComment => 'チャプターのコメントを書く...';

  @override
  String get commentSent => 'コメントを送信しました！';

  @override
  String get appearanceSettings => '表示設定';

  @override
  String get theme => 'テーマ';

  @override
  String get dayTheme => 'ライト';

  @override
  String get sepiaTheme => 'セピア';

  @override
  String get nightTheme => 'ダーク';

  @override
  String get fontSize => '文字サイズ';

  @override
  String get fontType => 'フォント';

  @override
  String get defaultFont => 'デフォルト';

  @override
  String get serifFont => '明朝体';

  @override
  String get monospaceFont => '等幅フォント';

  @override
  String get supportWriterTitle => '作家を応援する 🎁';

  @override
  String get supportWriterDesc => '作家にコインを送って感謝を伝えることができます。';

  @override
  String get editProfile => 'プロフィールを編集';

  @override
  String get setProfilePic => 'プロフィール写真を設定';

  @override
  String get setCoverPic => 'カバー写真を設定';

  @override
  String get usernameError => 'ユーザー名は4文字以上で、スペースを含めないでください。';

  @override
  String get basicInfo => '基本情報';

  @override
  String get displayName => '表示名';

  @override
  String get usernameLabel => 'ユーザー名';

  @override
  String get bioLabel => '自己紹介';

  @override
  String get details => '詳細';

  @override
  String get location => '場所';

  @override
  String get birthDateLabel => '生年月日';

  @override
  String get writingStyle => '執筆スタイル';

  @override
  String get website => 'ウェブサイト';

  @override
  String get favGenre => '好きなジャンル';

  @override
  String get updateFullStory => 'ストーリー全体を更新';

  @override
  String get updated => '更新しました！';

  @override
  String get writerWallet => '作家ウォレット 💰';

  @override
  String get pleaseLogin => 'ログインしてください。';

  @override
  String get walletNotFound => 'ウォレットデータが見つかりませんでした。';

  @override
  String get activateWallet => 'ウォレットを有効化';

  @override
  String get totalEarnings => '総獲得額';

  @override
  String get earned => '獲得済み';

  @override
  String get commission => '手数料';

  @override
  String get net => 'ネット収益';

  @override
  String get withdrawMoney => '出金する';

  @override
  String get lastTransactions => '最近の取引';

  @override
  String get noTransactions => 'まだ取引はありません。';

  @override
  String get boughtChapter => 'がチャプターを購入しました';

  @override
  String get withdrawalRequest => '出金リクエスト';

  @override
  String withdrawableAmount(double amount) {
    return '出金可能額: $amount ₺';
  }

  @override
  String get fullName => '氏名';

  @override
  String get iban => '銀行口座 / IBAN';

  @override
  String get amountTL => '金額 (TL)';

  @override
  String get submitRequest => 'リクエストを送信';

  @override
  String get requestReceived => '出金リクエストを受け付けました！';

  @override
  String get newFollower => '新しいフォロワー 🎉';

  @override
  String get startedFollowingYou => 'があなたをフォローし始めました！';

  @override
  String get unfollow => 'フォロー解除';

  @override
  String get follow => 'フォローする';

  @override
  String get weeklyRank => '週間ランキング';

  @override
  String youAreRanked(int rank) {
    return '$rank位にランクインしています';
  }

  @override
  String get readingStats => '読書統計';

  @override
  String get words => '文字';

  @override
  String get books => '作品';

  @override
  String get points => 'ポイント';

  @override
  String get streak => '継続日数';

  @override
  String get badgeCollection => 'バッジコレクション';

  @override
  String get favGenres => '好きなジャンル';

  @override
  String get viewTable => '詳細を見る';

  @override
  String get stories => 'ストーリー';

  @override
  String get boards => '掲示板';

  @override
  String get achievements => '実績';

  @override
  String get about => '情報';

  @override
  String get addNewPhoto => '新しい写真を追加';

  @override
  String get uploading => 'アップロード中...';

  @override
  String get boardEmpty => '掲示板は空です';

  @override
  String get sharePhoto => '写真を共有';

  @override
  String get writeDescription => '説明を書く...';

  @override
  String get fastUploadStarted => '高速アップロードを開始しました...';

  @override
  String get success => '成功！';

  @override
  String get deletePhotoWarning => 'この写真は掲示板から永久に削除されます。';

  @override
  String get photoDeleted => '写真を削除しました。';

  @override
  String get wordHunter => 'ワードハンター';

  @override
  String get chapterBeast => 'チャプタービースト';

  @override
  String get masterWriter => 'マスターライター';

  @override
  String get wordWizard => 'ワードウィザード';

  @override
  String get commentator => 'コメンテーター';

  @override
  String get critic => '批評家';

  @override
  String get phenomenon => 'フェノメノン';

  @override
  String get explorer => 'エクスプローラー';

  @override
  String get streakCatcher => '継続の達人';

  @override
  String get librarian => 'ライブラリアン';

  @override
  String noStoriesInCat(String category) {
    return '「$category」カテゴリーにストーリーはありません。';
  }

  @override
  String get messages => 'メッセージ';

  @override
  String get noMessagesYet => 'まだメッセージはありません。';

  @override
  String get searchUser => 'ユーザーを検索...';

  @override
  String get userNotFound => 'ユーザーが見つかりません';

  @override
  String get noChatHistory => 'まだメッセージはありません。挨拶してみましょう！ 👋';

  @override
  String get photoMessage => '📷 写真';

  @override
  String get writeMessage => 'メッセージを書く...';

  @override
  String get rooms => 'ルーム';

  @override
  String get pinnedMessages => 'ピン留めされたメッセージ';

  @override
  String slowModeHint(int count) {
    return 'スローモード制限中 ($count秒)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '# $roomName ルームにメッセージを送信';
  }

  @override
  String get searchMessagesHint => 'メッセージを検索...';

  @override
  String get channelType => 'チャンネルの種類';

  @override
  String get generalChannel => '一般';

  @override
  String get announcementChannel => 'アナウンス (管理者のみ投稿可能)';

  @override
  String get onlyAdminsCanPost => 'このチャンネルには管理者のみ投稿できます。';

  @override
  String get channelName => 'チャンネル名';

  @override
  String get readingBuddy => '読書仲間';

  @override
  String get matchModeClosed => 'マッチングモードオフ';

  @override
  String get matchModeDesc =>
      'マッチング機能をオンにすると、同じ本を読んでいる人と知り合うことができます。\n\nあなたの写真や興味のある内容がカードに表示されます。';

  @override
  String get startMatching => 'マッチングを開始';

  @override
  String get whoAreYouLookingFor => '誰を探していますか？';

  @override
  String get everyone => '全員';

  @override
  String get matchFound => '🔥 マッチしました！';

  @override
  String matchedWith(String name) {
    return '$nameさんとマッチしました！';
  }

  @override
  String get startChattingDesc => 'チャット画面で会話を始めることができます。';

  @override
  String get keepSwiping => 'スワイプを続ける';

  @override
  String get writeMessageBtn => 'メッセージを書く';

  @override
  String get noOneLeft => '現在、マッチングできる相手がいません。';

  @override
  String noOneInCat(String category) {
    return '$category カテゴリーに誰も見つかりませんでした。';
  }

  @override
  String get resetHistoryRetry => '履歴をリセットして再試行';

  @override
  String get sameBookReason => '同じ本を読んでいます 📖';

  @override
  String get commonInterestsReason => '共通の趣味 🎭';

  @override
  String get discoverNewReason => '新しい誰かを見つける 👋';

  @override
  String get myLibrary => 'マイライブラリ';

  @override
  String get downloads => 'ダウンロード';

  @override
  String get libraryEmpty => 'ライブラリは空です。\n「見つける」から新しいストーリーを追加しましょう！';

  @override
  String get downloadsEmpty => 'ダウンロードされたストーリーはありません。\nストーリー詳細からダウンロードできます。';

  @override
  String get deletingAllNotifications => 'すべての通知を削除しています...';

  @override
  String get noNotificationsToDelete => '削除する通知がありません。';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count件の通知を削除しました。';
  }

  @override
  String deleteError(String error) {
    return '削除中にエラーが発生しました: $error';
  }

  @override
  String get notifications => '通知';

  @override
  String get deleteAllConfirm => 'すべて削除';

  @override
  String get deleteAllWarning => 'すべての通知を削除してもよろしいですか？';

  @override
  String get profileInfoMissing => 'プロフィール情報が不足しています。通知の登録に失敗しました。';

  @override
  String get noNotifications => '通知はまだありません。';

  @override
  String get newChapterPrefix => '新しいチャプター: ';

  @override
  String get newInlineCommentTitle => '新しい文章内コメント 💬';

  @override
  String commentedOnSelection(String name) {
    return '$nameさんがあなたの選択範囲にコメントしました。';
  }

  @override
  String get deleteAccountWarning =>
      '30日以内に再度ログインすれば、アカウントを復元できます。\n30日が経過すると、すべてのデータが「完全に削除」されます。';

  @override
  String get continueBtn => '続行';

  @override
  String get securityCheck => 'セキュリティチェック';

  @override
  String get enterPasswordConfirm => '確認のためにパスワードを入力してください。';

  @override
  String get verificationRequest => '認証リクエスト';

  @override
  String get verificationRequestDesc =>
      'あなたのアカウントが公式かつ注目に値することを申請しますか？\n\n申請を送信すると、管理者パネルにリクエストが作成されます。';

  @override
  String get submitApplication => '申請を送信';

  @override
  String get applicationSent => '申請が正常に送信されました！';

  @override
  String get verifiedAccount => '認証済みアカウント';

  @override
  String get applicationUnderReview => '申請審査中';

  @override
  String get requestVerification => '認証をリクエスト';

  @override
  String get account => 'アカウント';

  @override
  String get logout => 'ログアウト';

  @override
  String get codexStore => 'Codexショップ 💎';

  @override
  String get webPaymentNotSupported => 'ウェブ版では支払いがサポートされていません';

  @override
  String get useMobileForCoins => 'コインの購入や広告視聴にはモバイルアプリ版をご利用ください。';

  @override
  String get paymentFailed => '支払いに失敗しました。';

  @override
  String coinsLoadedSuccess(int amount) {
    return '成功！ $amount コインがチャージされました。';
  }

  @override
  String get freeCoin => '無料コイン';

  @override
  String get watchAdEarnCoin => '広告を見て、1コイン獲得！';

  @override
  String get watch => '見る';

  @override
  String get googlePlayPackages => 'Google Play パッケージ';

  @override
  String get appStorePackages => 'App Store パッケージ';

  @override
  String get productNotFound => '商品が見つかりません。';

  @override
  String get storeConnectionFailed => 'ショップへの接続に失敗しました。';

  @override
  String get leaderboard => 'リーダーボード 🏆';

  @override
  String get metricWord => '単語数';

  @override
  String get metricRating => '評価';

  @override
  String get metricFollower => 'フォロワー';

  @override
  String shareImageText(String url) {
    return 'Codexアプリでこの画像をチェック: $url';
  }

  @override
  String get ended => '終了';

  @override
  String get continueReadingBtn => '読書を再開する';

  @override
  String get newMatchGreeting => '新しいマッチング！挨拶してみましょう 👋';

  @override
  String get ongoing => '連載中';

  @override
  String get newStory => '新しいストーリー';

  @override
  String get categorySelectLabel => 'カテゴリー選択';

  @override
  String get youngAdult => 'ヤングアダルト';

  @override
  String get newAdult => 'ニューアダルト';

  @override
  String get adult => 'アダルト';

  @override
  String get createStoryTitle => 'ストーリーを作成';

  @override
  String get createButton => '作成';

  @override
  String get coverSelect => 'カバーを選択';

  @override
  String get pickCategory => 'カテゴリーを選ぶ';

  @override
  String get addCharacterLabel => 'キャラクターを追加';

  @override
  String get targetAudienceLabel => 'ターゲット層';

  @override
  String get descriptionIntroLabel => '紹介文';

  @override
  String get aiIntroButton => 'AIで紹介文を作成';

  @override
  String get introHint => 'あなたのストーリーを読者に紹介してください...';

  @override
  String get addTagLabel => 'タグを追加';

  @override
  String get copyrightsLabel => '著作権';

  @override
  String get copyrightTypeLabel => '著作権の種類';

  @override
  String get copyrightAcceptLabel => '著作権と規則に同意します。';

  @override
  String get searchHint => '作品、トピック、タグを検索...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName カテゴリー内で検索...';
  }

  @override
  String get works => '作品';

  @override
  String get woman => '女性';

  @override
  String get man => '男性';

  @override
  String get startChatting => 'チャットを始める';

  @override
  String get matchScreenTitle => 'マッチング画面';

  @override
  String get filter => 'フィルター';

  @override
  String get noMatchesLeft => 'これ以上のマッチング候補はいません';

  @override
  String noMatchesFilter(String gender) {
    return '$gender カテゴリーにはマッチする人がいません';
  }

  @override
  String get resetHistory => '履歴をリセット';

  @override
  String get notSpecified => '指定なし';

  @override
  String get catAction => 'アクション';

  @override
  String get catSciFi => 'SF';

  @override
  String get catDystopia => 'ディストピア';

  @override
  String get catFantasy => 'ファンタジー';

  @override
  String get catTeen => 'ティーン';

  @override
  String get catChickLit => 'チックリット';

  @override
  String get catThriller => 'スリラー';

  @override
  String get catMystery => 'ミステリー';

  @override
  String get catHorror => 'ホラー';

  @override
  String get catWerewolf => '人狼';

  @override
  String get catNonFiction => 'ノンフィクション';

  @override
  String get catHumor => 'ユーモア';

  @override
  String get catParanormal => 'パラノーマル';

  @override
  String get catRomance => 'ロマンス';

  @override
  String get catSpiritual => 'スピリチュアル';

  @override
  String get catPoetry => '詩';

  @override
  String get catHistorical => '歴史フィクション';

  @override
  String get catVampire => 'ヴァンパイア';

  @override
  String get catLiterary => '文学';

  @override
  String get catFanfic => '二次創作';

  @override
  String get catDrama => 'ドラマ';

  @override
  String get catFuturistic => '近未来';

  @override
  String get catClassics => '世界古典';

  @override
  String get catBiography => '伝記 / 自叙伝';

  @override
  String get catPhilosophy => '哲学';

  @override
  String get catNovella => 'ノヴェラ';

  @override
  String get cantStopReading => 'ページをめくる手が止まらない';

  @override
  String get home => 'ホーム';

  @override
  String get explore => '見つける';

  @override
  String get write => '書く';

  @override
  String get library => 'ライブラリ';

  @override
  String get profile => 'プロフィール';

  @override
  String get writersOfTheWeek => '今週の作家';

  @override
  String get downloaded => 'ダウンロード済み';

  @override
  String get emptyLibrary => 'ライブラリは空です。「見つける」から新しいストーリーを追加できます。';

  @override
  String get emptyDownloads => 'ダウンロードされたストーリーはまだありません。';

  @override
  String get sendTip => 'チップを送る';

  @override
  String get profileTitle => 'プロフィール';

  @override
  String get followers => 'フォロワー';

  @override
  String get following => 'フォロー中';

  @override
  String get readingLists => 'コレクション';

  @override
  String get aboutMe => '自己紹介';

  @override
  String get joined => '登録日';

  @override
  String get logOut => 'ログアウト';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get noWorksYet => '公開された作品はまだありません。';

  @override
  String get noReadingLists => '作成された読書リストはまだありません。';

  @override
  String get editProfileTitle => 'プロフィールを編集';

  @override
  String get changeProfilePhoto => 'プロフィール写真を変更';

  @override
  String get changeCoverPhoto => 'カバー写真を変更';

  @override
  String get enterUsername => 'ユーザー名を入力';

  @override
  String get bioHint => 'あなたのことを簡単に紹介してください...';

  @override
  String get websiteHint => 'ウェブサイトまたはSNSのリンク';

  @override
  String get locationHint => '市区町村、国';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get profileUpdated => 'プロフィールが更新されました！';

  @override
  String get uploadingImage => '写真をアップロード中...';

  @override
  String get imageUploadError => '写真のアップロード中にエラーが発生しました。';

  @override
  String get enterValidUrl => '有効なURLを入力してください。';

  @override
  String get createdBoards => '作成された掲示板';

  @override
  String get earnedBadges => '獲得したバッジ';

  @override
  String get totalPoints => '合計ポイント';

  @override
  String get userBio => 'ユーザーの自己紹介';

  @override
  String get noBadgesYet => 'バッジはまだ獲得していません。';

  @override
  String get supportButton => '応援する';

  @override
  String get sendGift => 'ギフトを送る';

  @override
  String get gift => 'ギフト';

  @override
  String get supportConfirmTitle => '作家を応援';

  @override
  String get supportConfirmMsg => 'このストーリーを応援するためにコインを送りますか？';

  @override
  String get giftSentThanks => '応援ありがとうございます！ 🎁';

  @override
  String get onlineStatus => 'オンライン';

  @override
  String get offlineStatus => 'オフライン';

  @override
  String get typingStatus => '入力中...';

  @override
  String lastSeen(String time) {
    return '最終ログイン: $time';
  }

  @override
  String get typeSomething => '何か書く...';

  @override
  String get deleteChatTitle => 'チャットを削除';

  @override
  String get deleteChatConfirm => 'このチャットは永久に削除されます。よろしいですか？';

  @override
  String get blockUserTitle => 'ユーザーをブロック';

  @override
  String get blockUserConfirm => 'このユーザーをブロックしてもよろしいですか？';

  @override
  String get muteNotifications => '通知をミュート';

  @override
  String get unmuteNotifications => '通知を解除';

  @override
  String get yesterday => '昨日';

  @override
  String get audioMessage => 'ボイスメッセージ';

  @override
  String get videoMessage => 'ビデオ';

  @override
  String get fileMessage => 'ファイル';

  @override
  String get markAllRead => 'すべて既読にする';

  @override
  String get clearAll => 'すべて削除';

  @override
  String get notificationSettings => '通知設定';

  @override
  String newFollowerNotif(String name) {
    return '$name さんがあなたをフォローしました。';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name さんがあなたのストーリーを「いいね」しました: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name さんがあなたのストーリーにコメントしました。';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return '「$storyTitle」に新しいチャプターが公開されました！';
  }

  @override
  String get systemMessage => 'システムメッセージ';

  @override
  String get earlier => '以前';

  @override
  String get newNotif => '新規';

  @override
  String get monthlyRank => '月間ランキング';

  @override
  String get allTimeRank => '通算ランキング';

  @override
  String get topWriters => 'トップ作家';

  @override
  String get topReaders => 'トップ読者';

  @override
  String get rankColumn => '順位';

  @override
  String get scoreColumn => 'スコア';

  @override
  String get userColumn => 'ユーザー';

  @override
  String get retention => '継続率';

  @override
  String get audience => '層';

  @override
  String get avgReadingTime => '平均読書時間';

  @override
  String get readerRetention => '読者継続率';

  @override
  String get ageGroups => '年齢層';

  @override
  String get dailyReadsTitle => '日別読書数 (直近14日間)';

  @override
  String get noDailyData => 'まだ日別データがありません。';

  @override
  String get dailyDataDesc => '読書が始まると、ここに日付ベースのグラフが表示されます。';

  @override
  String get noReadingData => 'まだ読書データがありません。';

  @override
  String get readingDataDesc => '読者がチャプターを読むとグラフが表示されます。';

  @override
  String get realReadingStats => 'チャプターごとの実際の読書数';

  @override
  String get noAudienceData => '十分な読者層データがありません。';

  @override
  String get audienceDataDesc => '読者が増えるにつれて、このデータが蓄積されます。';

  @override
  String get writerSubscription => '作家サブスクリプション';

  @override
  String get subscribe => 'サブスク登録';

  @override
  String get subscribed => '登録中';

  @override
  String subscriptionInfo(int amount) {
    return 'サブスク: 月額 $amount コイン';
  }

  @override
  String get subscribeConfirm => 'サブスクリプションに登録しますか？';

  @override
  String subscribeDesc(String name, int amount) {
    return '$name 作家を月額サブスクリプションで応援できます。\n\n価格: $amount コイン';
  }

  @override
  String get insufficientCoinsSub => '残高不足です。ショップへ移動しますか？';

  @override
  String get subscriptionSuccess => 'サブスクリプション登録が完了しました！';

  @override
  String get subscriptionRevenue => 'サブスク収益';

  @override
  String get shareQuote => '引用を共有';

  @override
  String get shareAsImage => '画像として共有';

  @override
  String get shareOnInstagram => '共有する';

  @override
  String quoteFromStory(String storyTitle) {
    return 'ストーリー「$storyTitle」から引用...';
  }

  @override
  String get codexOriginal => 'CODEXオリジナル';

  @override
  String get subscriptionApply => 'サブスクリプションを申請';

  @override
  String get subscriptionActive => 'サブスクリプション有効';

  @override
  String get subscriptionPending => 'サブスクリプション審査中';

  @override
  String get subscriptionDialogTitle => 'サブスクリプション申請';

  @override
  String get subscriptionRequirementMsg =>
      '収益化およびサブスクリプションを開始するには、以下の条件を満たす必要があります:';

  @override
  String get subscriptionRequirement1 => '少なくとも1冊の作品を公開';

  @override
  String get subscriptionRequirement2 => '合計閲覧数 10,000回';

  @override
  String get verificationRequirement3 => 'フォロワー 1,000人';

  @override
  String get verificationRequirementMsg =>
      '認証バッジ (ブルーチェック) を取得するには、以下の条件を満たす必要があります:';

  @override
  String get verificationApply => '認証をリクエスト';

  @override
  String get verificationPending => '認証審査中';

  @override
  String get verificationActive => '認証済みアカウント';

  @override
  String get sendApplication => '申請を送信';

  @override
  String get cleanupFeatured => '無効な記録をクリーンアップ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'ショーケースから無効な記録 $count 件を削除しました。';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name さんをサブスクライブ！';
  }

  @override
  String get subscribeBenefit => '限定コンテンツにアクセスして、作家をサポートしましょう。';

  @override
  String get startSubscription => 'サブスクリプションを開始';

  @override
  String get searchPlaceholder => '作品または作家を検索...';

  @override
  String get noResultsFound => '結果が見つかりませんでした。';

  @override
  String get offlineSyncError => 'オフラインデータが同期できませんでした。';

  @override
  String get minWithdrawLimit => '最低出金制限';

  @override
  String get minWithdrawLimitShort => '最低出金';

  @override
  String get insufficientLimit => '限度額不足';

  @override
  String get giftAndSales => 'ギフト＆チャプター売上';

  @override
  String get subscriptionEarnings => 'サブスク収益';

  @override
  String get grossEarnings => '総獲得額:';

  @override
  String get deductionRate => '控除率:';

  @override
  String get netEarnings => '純獲得額:';

  @override
  String get subscriptionIncome => 'サブスク収入';

  @override
  String get chapterSaleIncome => 'チャプター販売収入';

  @override
  String get unknownReader => '匿名の読者';

  @override
  String get globalPaymentInfo => '海外送金 / Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'スポンサー広告';

  @override
  String get adDescription => 'プレミアム版を購入して広告を非表示にできます！';

  @override
  String get lookNow => '今すぐチェック';

  @override
  String crossedPathMsg(String roadName) {
    return '$roadName 通りですれ違いました';
  }

  @override
  String get reportUser => 'ユーザーを報告';

  @override
  String get reportReasonDesc => '報告の理由を記入してください:';

  @override
  String get reason => '理由...';

  @override
  String get userUnblocked => 'ユーザーのブロックを解除しました';

  @override
  String get youBlockedThisUser => 'このユーザーをブロックしました';

  @override
  String get editMessage => '編集';

  @override
  String get deleteMessage => 'メッセージを削除';

  @override
  String get replyMessage => '返信';

  @override
  String get messageDeleted => 'このメッセージは削除されました';

  @override
  String get messageEdited => '(編集済み)';

  @override
  String get you => 'あなた';

  @override
  String get privacyPolicyTitle => 'プライバシーポリシー';

  @override
  String get termsOfUseTitle => '利用規約';

  @override
  String get privacyPolicyContent =>
      'プライバシーポリシー\n最終更新日: 2025年12月27日\n\n1. はじめに\nCodex (以下「当アプリ」「当社」) は、ユーザー (以下「あなた」) のプライバシー保護に努めます。このプライバシーポリシーは、モバイルアプリの使用時に個人データがどのように収集、処理、保存、共有されるかを詳細に説明したものです。\n\n2. 収集する情報\nサービスを提供し改善するために、以下の種類のデータを収集します。\n\nA. あなたが提供する情報:\n・アカウント情報: 登録時に入力したメールアドレス、ユーザー名、パスワード (暗号化済み)、プロフィール写真。\n・ユーザー生成コンテンツ (UGC): あなたが執筆したストーリー、書籍、チャプター内容、コメント、文章内コメント、作成した読書リスト。\n・コミュニケーション: サポートチームとのやり取り。\n\nB. 自動的に収集される情報:\n・デバイス情報: デバイスモデル、OSのバージョン、デバイス固有の識別子 (Device ID)、IPアドレス。\n・利用データ: 読書時間、閲覧ページ、クリック、インタラクション、アプリ内での行動履歴。\n・位置データ: 一般的な位置データ (国/都市単位) は分析目的で使用される場合があります (GPSによる詳細な位置追跡は行いません)。\n\n3. データの使用目的\n収集したデータを以下の目的で使用します。\n・サービスの提供: アプリの基本機能 (ストーリーの閲覧/執筆) の提供。\n・パーソナライズ: 興味に合った作品の推奨や広告の表示。\n・セキュリティ: 不正行為の防止、スパムコンテンツのブロック、アカウントの安全性確保。\n・分析: アプリのパフォーマンス測定とエラー修正。\n・法的義務: 法的な要請への対応。\n\n4. 第三者サービスと共有\nアプリの動作のために、以下の信頼できる第三者サービスプロバイダーとデータを共有する場合があります。\n\n・Google Firebase:\n  - Authentication: 認証の安全確保のため。\n  - Firestore & Storage: データと画像をクラウドに保存するため。\n  - Analytics: 利用統計を匿名で分析するため。\n  - Crashlytics: アプリのクラッシュレポートを調査するため。\n\n・Google AdMob:\n  - アプリ内でパーソナライズされた広告を提供するためにデバイス識別子 (Advertising ID) を使用します。\n\n5. データのセキュリティ\nあなたのデータは業界標準のセキュリティプロトコル (SSL/TLS暗号化) で保護されています。Firebaseインフラストラクチャ上の安全なサーバーに保存されます。ただし、インターネット上のデータ転送が100%安全であることは保証できません。\n\n6. お子様のプライバシー\n当アプリは13歳未満のお子様を対象としていません。13歳未満の方の個人データを意図的に収集したことが判明した場合は、直ちに削除します。\n\n7. データの削除 (アカウント削除)\nユーザーは設定メニューの「アカウント削除」オプションを使用して、いつでもアカウントとすべての個人データを完全に削除できます。削除プロセスは取り消し不可能であり、すべてのコンテンツ (ストーリー、コメント) はデータベースから削除されるか、匿名化されます。\n\n8. お問い合わせ\n本ポリシーに関する質問がある場合は、以下までご連絡ください。\nメール: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      '利用規約 (EULA)\n最終更新日: 2025年12月27日\n\n1. 当事者と同意\n本利用規約は、Codexアプリ (以下「当アプリ」) をダウンロードして使用するすべての人 (以下「ユーザー」) と、Codex (以下「当社」) との間の拘束力のある契約です。アプリを使用することで、これらの条件に予め同意したものとみなされます。\n\n2. アカウントのセキュリティ\n・ユーザーは、自身のアカウントのセキュリティに対して個人的に責任を負います。\n・パスワードの共有は禁止されています。\n・他人の名前でアカウントを開設したり、なりすましアカウントを作成したりすることはできません。\n\n3. コンテンツポリシーとユーザーの行動 (UGC)\nCodexはユーザーがコンテンツを作成することを許可します。以下の行為は「厳格に禁止」されており、アカウントの永久閉鎖 (BAN) の対象となります。\n\nA. 禁止されているコンテンツ:\n・ヘイトスピーチ: 人種、宗教、性別、性的指向、民族に基づく差別や侮辱。\n・暴力と嫌がらせ: 脅迫、ハラスメント、自殺の助長、または過激な暴力を含むテキスト。\n・ポルノグラフィ: 性的コンテンツおよび児童虐待を含むあらゆる種類のコンテンツ。\n・違法行為: 薬物、武器の販売、または犯罪の助長。\n\nB. スパムと操作:\n・繰り返しのコメント、偽の閲覧数操作、またはシステムの悪用。\n\n4. 知的財産権と著作権\n・作家の権利: Codex上で執筆したストーリーや書籍の著作権は、100% あなたに帰属します。Codexがあなたの作品に対して所有権を主張することはありません。\n・ライセンスの付与: コンテンツをアプリにアップロードすることにより、あなたはCodexに対し、アプリ内でそのコンテンツを表示、公開、宣伝、保存するための全世界的かつ無償のライセンスを付与するものとします。\n・著作権侵害: 他人の作品を許可なく複製すること (盗作) は禁止されています。著作権侵害の報告があった場合、該当するコンテンツは削除され、再犯の場合はユーザーアカウントが閉鎖されます。\n\n5. サブスクリプションと仮想商品 (コイン)\n・コインシステム: アプリ内で購入された「コイン」は仮想商品であり、現実の通貨ではありません。\n・返金ポリシー: デジタル商品という性質上、コイン購入後の返金はできません。\n・収益モデル: 作家は、Codexが定める支払い基準と規則の範囲内で、サブスクリプションシステムを通じて得た収益を請求できます。\n\n6. 免責事項\nアプリは「現状のまま」提供されます。Codexは、アプリが中断なく動作すること、エラーがないこと、またはデータが失われないことを保証しません。ユーザーが共有したコンテンツについて、Codexは責任を負いません。\n\n7. 変更\nCodexは、いつでも本規約を更新する権利を留保します。重要な変更はアプリ内でお知らせします。';

  @override
  String get genreTraveler => 'ジャンル・トラベラー';

  @override
  String get marathonRunner => 'マラソン読者';

  @override
  String get speedReader => 'スピード読破者';

  @override
  String get libraryWorm => '図書館の虫';

  @override
  String get loyalReader => '忠実な読者';

  @override
  String get consistencyKing => '継続の王様';

  @override
  String get bestSeller => 'ベストセラー作家';

  @override
  String get lordOfWords => '言葉の覇者';

  @override
  String get firstStep => '最初の一歩';

  @override
  String get sharer => 'シェアの達人';

  @override
  String get patron => 'パトロン';

  @override
  String get founder => '創設メンバー';

  @override
  String get level => 'レベル';

  @override
  String get locked => 'ロック済み';

  @override
  String get writersOfTheDay => '今日の作家';

  @override
  String get noCommentsYet => 'まだコメントはありません。';

  @override
  String get storyWorld => '物語の世界観';

  @override
  String get exploreStoryWorld => '世界観を探索する';

  @override
  String get worldAndGlossary => '設定・用語集';

  @override
  String get timeline => '年表';

  @override
  String get addCharacter => 'キャラクターを追加';

  @override
  String get editCharacter => 'キャラクターを編集';

  @override
  String get charNameLabel => '名前';

  @override
  String get charRoleLabel => '役割 (例: 主人公)';

  @override
  String get charDescLabel => '特徴・性格';

  @override
  String get noCharactersYet => 'キャラクターはまだ追加されていません。';

  @override
  String get unnamed => '名前なし';

  @override
  String get newEntry => '新しい項目';

  @override
  String get termNameLabel => '用語・名称';

  @override
  String get descriptionLabel => '説明';

  @override
  String get typeLocation => '場所';

  @override
  String get typeTerm => '用語';

  @override
  String get typeLocationLabel => '場所';

  @override
  String get typeTermLabel => '用語';

  @override
  String get typeItem => 'アイテム';

  @override
  String get typeMagic => '魔法・能力';

  @override
  String get noDescription => '説明がありません。';

  @override
  String get addEvent => '出来事を追加';

  @override
  String get eventHint => '何が起きましたか？';

  @override
  String get addToPlaylist => 'リストに追加';

  @override
  String get createPlaylist => '新しいリストを作成';

  @override
  String get playlistNameHint => 'リスト名 (例: 最高に怖い話)';

  @override
  String get noPlaylists => 'まだリストがありません。';

  @override
  String get noPublicPlaylists => 'このユーザーの公開リストはありません。';

  @override
  String get addedToPlaylist => 'リストに追加しました';

  @override
  String get removedFromPlaylist => 'リストから削除しました';

  @override
  String get deletePlaylistQuestion => 'この読書リストを削除してもよろしいですか？';

  @override
  String get discussionTitle => '掲示板';

  @override
  String get discussionPlaceholder => '意見を共有しましょう...';

  @override
  String get globalFeed => '見つける';

  @override
  String get followingFeed => 'フォロー中';

  @override
  String get repost => 'リポスト';

  @override
  String get reply => '返信';

  @override
  String get loadMore => 'もっと見る';

  @override
  String characterLimit(int count) {
    return '残り: $count';
  }

  @override
  String get reposted => 'リポスト済み';

  @override
  String get discussionDetailTitle => '投稿の詳細';

  @override
  String get discussionDeleted => 'この投稿は削除されました。';

  @override
  String get commentsTitle => 'コメント';

  @override
  String get noComments => 'まだコメントはありません。';

  @override
  String get writeComment => 'コメントを書く...';

  @override
  String replyingTo(String userName) {
    return '$userName さんに返信中';
  }

  @override
  String get hintReply => '返信を書く...';

  @override
  String get hintComment => 'コメントする...';

  @override
  String get selectStory => 'ストーリーを選択';

  @override
  String get searchBook => '本を検索...';

  @override
  String get noResults => '結果が見つかりませんでした。';

  @override
  String get anonymous => '匿名';

  @override
  String get emptyFollowing => 'フォロー中のフィードは空です。';

  @override
  String get quoteShared => '引用が共有されました！';

  @override
  String get quote => '引用';

  @override
  String get quoteSubtitle => 'コメントを添えて共有';

  @override
  String get reportReason => '報告の理由...';

  @override
  String get writeSomething => '何か書く...';

  @override
  String get authorLabel => '作家';

  @override
  String get readButton => '読む';

  @override
  String shareText(String content) {
    return '$content \n\nCodexアプリで共有されました。';
  }

  @override
  String get timeJustNow => 'たった今';

  @override
  String timeMinutes(int count) {
    return '$count 分前';
  }

  @override
  String timeHours(int count) {
    return '$count 時間前';
  }

  @override
  String timeDays(int count) {
    return '$count 日前';
  }

  @override
  String get popularSearches => '人気の検索';

  @override
  String get discussionsTab => '掲示板';

  @override
  String get booksTab => '書籍';

  @override
  String get noDiscussionFound => '一致する投稿は見つかりませんでした。';

  @override
  String get incomeSection => '収益と申請';

  @override
  String get blockUser => 'ブロックしたユーザー';

  @override
  String get noBlockedUsers => 'ブロックしている人はいません。';

  @override
  String get unblockSuccess => 'ユーザーのブロックを解除しました。';

  @override
  String get userBlocked => 'ユーザーをブロックしました';

  @override
  String get reportSent => '報告を送信しました。';

  @override
  String get userBlockedDescription => 'このユーザーをブロックしているため、プロフィール内容を表示できません。';

  @override
  String get unblockUserCapital => 'ブロック解除';

  @override
  String get addToList => 'リストに追加';

  @override
  String get createNewList => '新しいリストを作成';

  @override
  String get listNameHint => 'リスト名 (例: 泣けるストーリー)';

  @override
  String get noListsYet => 'まだリストがありません。';

  @override
  String get untitledList => '無題のリスト';

  @override
  String get seeAll => 'すべて見る';

  @override
  String get noTrendingTags => 'トレンドはまだありません';

  @override
  String get quickSearch => 'クイック検索';

  @override
  String get trendingTitle => 'あなたへのトレンド';

  @override
  String get confirmPassword => 'パスワードを再入力';

  @override
  String get passwordsDoNotMatch => 'パスワードが一致しません。';

  @override
  String get usernameAlreadyExists => 'このユーザー名は既に使用されています。別の名前を試してください。';

  @override
  String get googleAccountRestored => '以前のアカウントが正常に復元されました。';

  @override
  String get ageRequiredForGoogle => '続行するには、生年月日を選択してください。';

  @override
  String get emailAlreadyInUse => 'このメールアドレスは既に別のアカウントで使用されています。';

  @override
  String get weakPassword => 'パスワードが弱すぎます。もっと強力なパスワードを選択してください。';

  @override
  String get passwordWrong => '入力されたパスワードが間違っています。';

  @override
  String get logoutConfirmation => 'ログアウトしてもよろしいですか？';

  @override
  String get pioneerBadge => 'パイオニア';

  @override
  String get pioneerBadgeDesc => 'Codexの初期メンバー';

  @override
  String registrationRank(int rank) {
    return '登録順位: $rank';
  }

  @override
  String get verifiedBadge => '認証済み';

  @override
  String get verifiedBadgeDesc => '認証済み作家';

  @override
  String get wordHunterDesc => '10,000文字を読みました';

  @override
  String get chapterBeastDesc => '50チャプターを読みました';

  @override
  String get genreTravelerDesc => '5つの異なるジャンルを読みました';

  @override
  String get marathonRunnerDesc => '3時間連続で読書しました';

  @override
  String get speedReaderDesc => '1日で1冊読み終えました';

  @override
  String get libraryWormDesc => 'ライブラリに20冊追加しました';

  @override
  String get loyalReaderDesc => '7日間連続でログインしました';

  @override
  String get consistencyKingDesc => '1ヶ月間、毎日執筆しました';

  @override
  String get bestSellerDesc => '読者数が1,000人に達しました';

  @override
  String get lordOfWordsDesc => '100,000文字以上執筆しました';

  @override
  String get firstStepDesc => '最初のストーリーを公開しました';

  @override
  String get sharerDesc => '友だちに10ストーリー共有しました';

  @override
  String get patronDesc => 'トークンで作家を応援しました';

  @override
  String get founderDesc => '最初の100メンバーの一人';

  @override
  String get like => 'いいね';

  @override
  String get nope => 'スキップ';

  @override
  String get superLike => 'スーパーいいね';

  @override
  String get swipeLimitReached => '1日のマッチング制限に達しました！';

  @override
  String get hour => '時間';

  @override
  String get minute => '分';

  @override
  String get second => '秒';

  @override
  String get charImageLabel => 'キャラクター画像';

  @override
  String get editEntry => '項目を編集';

  @override
  String get type => 'タイプ';

  @override
  String get noEntriesYet => 'まだ項目がありません。';

  @override
  String get editEvent => '出来事を編集';

  @override
  String get noEventsYet => 'まだ出来事がありません。';

  @override
  String get search => '検索';

  @override
  String get matureContentInfo => 'このストーリーには成人向けコンテンツ (暴力、暴言、性的描写) が含まれていますか？';

  @override
  String get freeChaptersCount => '無料チャプター数';

  @override
  String get storyTitleHint => 'ストーリーにタイトルを付けましょう...';

  @override
  String get freeChaptersCountLabel => '無料チャプター数';

  @override
  String get storySummaryHint => '読者を惹きつける短いあらすじを書きましょう。';

  @override
  String get trending => 'トレンド';

  @override
  String get newLabel => '新しい';

  @override
  String get mostPopularWork => '最も人気の作品';

  @override
  String get joinedAt => '登録日';

  @override
  String get socialMedia => 'ソーシャルメディア';

  @override
  String get months => 'ヶ月';

  @override
  String get paymentMethodInfo => '支払い方法の情報';

  @override
  String get paymentMethodHint => '支払い方法を選択または追加してください';

  @override
  String get systemDeduction => 'システム控除';

  @override
  String get popularFeed => '人気のフィード';

  @override
  String get discussionSearchHint => '作品、トピック、タグを検索...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の返信を表示',
      one: '1件の返信を表示',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のストーリー',
      one: '1件のストーリー',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '「$name」リストをチェック！ $count件のストーリーがあります。';
  }

  @override
  String get sharePost => '共有';

  @override
  String get noDiscussions => 'まだ何もありません。あなたが最初の投稿をしましょう！';

  @override
  String get social => 'ソーシャル';

  @override
  String get system => 'システム';

  @override
  String get notificationsTitle => '通知';

  @override
  String get unblockUser => 'ブロック解除';

  @override
  String get charactersLabel => '登場人物';

  @override
  String get today => '今日';

  @override
  String get startDiscussion => '投稿する';

  @override
  String get reportPost => '通報する';

  @override
  String get legalSection => '法的情報';

  @override
  String get noTrending => 'まだトレンドはありません';

  @override
  String get amount => '金額';

  @override
  String get invalidFeaturedCleared => '無効なショーケース記録がクリーンアップされました。';

  @override
  String get blockConfirmation => 'このユーザーをブロックしてもよろしいですか？';

  @override
  String get recommendationsForYou => 'あなたへのおすすめ';

  @override
  String get noRecommendations => 'まだおすすめはありません。';

  @override
  String get noStoriesFound => 'ストーリーが見つかりませんでした。';

  @override
  String get users => 'ユーザー';

  @override
  String get searchForUsers => 'ユーザーを検索...';

  @override
  String get noUsersFound => 'ユーザーが見つかりませんでした。';

  @override
  String get requests => 'リクエスト';

  @override
  String get matches => 'マッチング';

  @override
  String get noMatchesYet => 'まだマッチングはありません。';

  @override
  String get selected => '選択済み';

  @override
  String get mostLikedChapter => '最も「いいね」されたチャプター';

  @override
  String get cantMessage => 'メッセージを送信できません';

  @override
  String get copy => 'コピー';

  @override
  String get addSection => 'セクションを追加';

  @override
  String get popularTags => '人気のタグ';

  @override
  String get writerStats => '作家の統計';

  @override
  String get mustLogin => 'ログインが必要です';

  @override
  String get readyToExploreWorld => '新しい世界を探索する準備はいいですか？';

  @override
  String get viewWorld => '世界観を見る';

  @override
  String get resume => '再開';

  @override
  String get finish => '完了';

  @override
  String get tags => 'タグ';

  @override
  String get adultContentWarning => '成人向けコンテンツの警告 (+18)';

  @override
  String get freeChapters => '無料チャプター';

  @override
  String get codexPremium => 'CODEXプレミアム';

  @override
  String get proLabel => 'プロ';

  @override
  String get user => 'ユーザー';

  @override
  String get photoSent => '📸 写真を送信しました';

  @override
  String get photoMessage2 => '📸 写真';

  @override
  String get contentLoadError => 'コンテンツを読み込めませんでした。';

  @override
  String get paymentError => '支払いエラー: error';

  @override
  String get errorGeneric => 'エラー';

  @override
  String get storyLanguage => 'ストーリーの言語';

  @override
  String get contentLanguagePref => 'コンテンツ言語設定';

  @override
  String get contentLangDesc => 'どの言語のストーリーを表示したいですか？';

  @override
  String get contentSection => 'コンテンツ';

  @override
  String get chinese => '中国語';

  @override
  String get hindi => 'ヒンディー語';

  @override
  String get portuguese => 'ポルトガル語';

  @override
  String get japanese => '日本語';

  @override
  String get arabic => 'アラビア語';

  @override
  String get korean => '韓国語';

  @override
  String get sendFeedback => 'フィードバックを送信';

  @override
  String get feedbackPlaceholder => 'ここにフィードバックを記入してください...';

  @override
  String get feedbackSent => 'フィードバックを送信しました！';

  @override
  String get noFeedback => 'まだフィードバックはありません。';

  @override
  String get writeReply => '返信を書く...';

  @override
  String get replySent => '返信を送信しました！';

  @override
  String get systemAndFeedback => 'システム ＆ フィードバック';

  @override
  String get signature => '署名';

  @override
  String get codexTeam => 'CODEXチーム';

  @override
  String get feedbackTitle => 'フィードバック';

  @override
  String get feedbackSubtitle => 'ご意見をお聞かせください！';

  @override
  String get feedbackHint => 'ここにフィードバックを記入してください...';

  @override
  String get feedbackError => 'フィードバックを送信できませんでした。後でもう一度お試しください。';

  @override
  String get feedbackTypeLabel => 'フィードバックの種類';

  @override
  String get bugReport => 'バグ報告';

  @override
  String get featureRequest => '機能のリクエスト';

  @override
  String get generalFeedback => '一般的なフィードバック';

  @override
  String get selectFeedbackType => 'フィードバックの種類を選択';

  @override
  String get feedbackTypeRequired => 'フィードバックの種類は必須です。';

  @override
  String get yourMessage => 'あなたのメッセージ';

  @override
  String get adminReply => '管理者からの返信';

  @override
  String get waitingForReply => '返信待ち...';

  @override
  String get updateAvailableTitle => '新しいアップデートがあります！';

  @override
  String get updateAvailableDesc =>
      'より良い体験のために、新機能や改善が含まれたアップデートをダウンロードしてください。';

  @override
  String get updateRequiredDesc => 'アプリを引き続き使用するには、このアップデートをインストールする必要があります。';

  @override
  String get updateNowButton => '今すぐ更新';

  @override
  String get updateLaterButton => '後で';

  @override
  String get updateRequiredWarning => 'このアップデートは必須です';

  @override
  String get tutorialHomeWalletTitle => 'ウォレット ＆ マーケット';

  @override
  String get tutorialHomeWalletDesc => 'ここからCodexコインの残高確認や、マーケットでのコイン購入ができます。';

  @override
  String get tutorialHomeNotificationsTitle => '通知';

  @override
  String get tutorialHomeNotificationsDesc =>
      'ストーリーの更新や新しいフォロワーについて即座に通知を受け取ります。';

  @override
  String get tutorialHomeChatTitle => 'メッセージ';

  @override
  String get tutorialHomeChatDesc => '他の作家や読者とここでメッセージのやり取りができます。';

  @override
  String get tutorialHomeForumTitle => 'フォーラム ＆ 掲示板';

  @override
  String get tutorialHomeForumDesc => 'コミュニティとの交流やトピックについての議論に利用してください。';

  @override
  String get tutorialHomeWriteTitle => 'ストーリーを書く';

  @override
  String get tutorialHomeWriteDesc =>
      '自分自身のストーリーを作成して世界に発信するには、このボタンをクリックしてください。';

  @override
  String get tutorialHomeProfileTitle => 'マイプロフィール';

  @override
  String get tutorialHomeProfileDesc => 'ストーリーの管理やプロフィールの設定はここで行います。';

  @override
  String get tutorialHomeMatchTitle => '作家マッチング';

  @override
  String get tutorialHomeMatchDesc => '新しい作家を発見しマッチングするにはこのボタンを使います！試してみましょう。';

  @override
  String get tutorialChatNewMsgTitle => '新しいメッセージ';

  @override
  String get tutorialChatNewMsgDesc => 'ここから新しいチャットを開始できます。';

  @override
  String get tutorialChatSearchTitle => '検索';

  @override
  String get tutorialChatSearchDesc => '既存のチャット内を検索します。';

  @override
  String get tutorialProfileEditTitle => 'プロフィール編集';

  @override
  String get tutorialProfileEditDesc => '自己紹介、ユーザー名、プロフィール写真をここで更新できます。';

  @override
  String get tutorialProfileSettingsTitle => '設定';

  @override
  String get tutorialProfileSettingsDesc => 'アプリの設定、プライバシー設定、テーマの選択をここで行います。';

  @override
  String get tutorialSearchTitle => '詳細検索';

  @override
  String get tutorialSearchDesc => 'ストーリー名、作家、キーワードで検索できます。';

  @override
  String get tutorialSearchCategoriesTitle => 'カテゴリー';

  @override
  String get tutorialSearchCategoriesDesc => '興味のあるジャンルを選択してストーリーを絞り込みます。';

  @override
  String get tutorialDiscussionTitle => '掲示板のトピック';

  @override
  String get tutorialDiscussionDesc => 'コミュニティと交流できる最新の投稿をここで確認できます。';

  @override
  String get tutorialDiscussionAddTitle => '新しく投稿する';

  @override
  String get tutorialDiscussionAddDesc => '自分でディスカッショントピックを開始するにはこのボタンを使います。';

  @override
  String get tutorialCoinPackagesTitle => 'Codexコインパッケージ';

  @override
  String get tutorialCoinPackagesDesc =>
      'オリジナルストーリーへのアクセスや作家の応援のためにコインを入手しましょう。';

  @override
  String get tutorialCoinFreeTitle => '無料コイン';

  @override
  String get tutorialCoinFreeDesc => '広告の視聴やデイリーボーナスで無料コインを獲得できます。';

  @override
  String get tutorialLeaderboardFiltersTitle => 'ランキングフィルター';

  @override
  String get tutorialLeaderboardFiltersDesc => '週間、月間、または通算のトップを確認できます。';

  @override
  String get tutorialLeaderboardListTitle => 'リーダーボード';

  @override
  String get tutorialLeaderboardListDesc => 'アプリで最も人気の作家やストーリーを見つけましょう。';

  @override
  String get tutorialCreateStoryCoverTitle => 'ストーリーのカバー';

  @override
  String get tutorialCreateStoryCoverDesc => '読者を惹きつける魅力的なカバー写真をアップロードしてください。';

  @override
  String get tutorialCreateStoryDetailsTitle => 'ストーリーの詳細';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'タイトル、あらすじ、ジャンルを設定してストーリーを定義します。';

  @override
  String get tutorialWriteStatsTitle => '作家の統計';

  @override
  String get tutorialWriteStatsDesc => 'ストーリーの総閲覧数、いいね数、フォロワー数をここで確認できます。';

  @override
  String get tutorialWriteCreateTitle => '新しいストーリーを作成';

  @override
  String get tutorialWriteCreateDesc =>
      '想像力を解き放ちましょう！新しいストーリーを書き始めるにはこのボタンを使います。';

  @override
  String get tutorialReadingSettingsTitle => '表示設定';

  @override
  String get tutorialReadingSettingsDesc => '文字サイズ、フォント、背景色を自分好みに調整してください。';

  @override
  String get tutorialReadingTtsTitle => '音声読み上げ';

  @override
  String get tutorialReadingTtsDesc =>
      'ゆったりとストーリーを聴きたいですか？このボタンで音声読み上げを開始できます。';

  @override
  String get tutorialReadingLikeTitle => 'いいね ＆ コメント';

  @override
  String get tutorialReadingLikeDesc =>
      '作品を「いいね」して作家を応援したり、コメント欄で感想を共有したりできます。';

  @override
  String get tutorialMatchCardTitle => '作家カード';

  @override
  String get tutorialMatchCardDesc => '作家のプロフィールや人気のストーリーをここで確認できます。';

  @override
  String get tutorialMatchLikeTitle => 'いいね';

  @override
  String get tutorialMatchLikeDesc => '作家が気に入ったら右にスワイプするか、このボタンを押してください。';

  @override
  String get tutorialMatchDislikeTitle => 'スキップ';

  @override
  String get tutorialMatchDislikeDesc => '興味がない場合は左にスワイプするか、このボタンを押してください。';

  @override
  String get tutorialMatchSuperLikeTitle => 'スーパーいいね';

  @override
  String get tutorialMatchSuperLikeDesc => 'とても気に入った場合は、スーパーいいねを送ってアピールしましょう！';

  @override
  String get tutorialSkip => 'スキップ';

  @override
  String get tutorialContinueReadingTitle => '読書を再開';

  @override
  String get tutorialContinueReadingDesc => '前回の続きからストーリーを読みます。';

  @override
  String get tutorialStoryCardsTitle => 'ストーリーカード';

  @override
  String get tutorialStoryCardsDesc => 'タップして読み始めるか、詳細を表示します。';

  @override
  String get tutorialLibraryTitle => 'あなたのライブラリ';

  @override
  String get tutorialLibraryDesc => '保存したストーリー、ダウンロード、読書リストにここからアクセスします。';

  @override
  String get tutorialMenuSettingsTitle => 'メニューと設定';

  @override
  String get tutorialMenuSettingsDesc => '設定、テーマ設定、リーダーボードなどがこのメニューにあります。';

  @override
  String get tutorialWelcomeTitle => 'Codexへようこそ！';

  @override
  String get tutorialWelcomeDesc => 'アプリを紹介します。どこかをタップして進むか、ツアーをスキップしてください。';

  @override
  String get totalLabel => '合計';

  @override
  String get reactionsLabel => 'リアクション';

  @override
  String get voiceNotesLabel => 'ボイスノート';

  @override
  String get recordLabel => '録音';

  @override
  String get noVoiceNotes => 'まだボイスノートはありません';

  @override
  String get firstVoiceNotePrompt => '最初のボイスノートを残しましょう！';

  @override
  String get microphonePermissionRequired => 'マイクの権限が必要です';

  @override
  String get saveVoiceNote => 'ボイスノートを保存';

  @override
  String paragraphRecordingLabel(int index) {
    return '段落 $index の音声録音';
  }

  @override
  String maxRecordingTime(String time) {
    return '最大: 30:00';
  }

  @override
  String get startRecordingPrompt => 'ボタンをタップして録音を開始';

  @override
  String get voiceNoteUploadError => 'ボイスノートをアップロードできませんでした';

  @override
  String get report => '報告';

  @override
  String get podcastStudio => 'ポッドキャストスタジオ';

  @override
  String get soundEffects => '効果音';

  @override
  String get startNarrationPrompt => '録音ボタンをタップしてチャプターの読み上げを開始';

  @override
  String get narrationUploading => 'ナレーションをアップロード中...';

  @override
  String get narrationUploadSuccess => 'アップロードに成功しました！';

  @override
  String get narrationUploadError => 'アップロードに失敗しました';

  @override
  String get selectNarration => 'ナレーションを選択';

  @override
  String narratorLabel(String name) {
    return 'ナレーター: $name';
  }

  @override
  String get noNarrations => 'まだナレーションはありません';

  @override
  String get firstNarrationPrompt => 'あなたが最初のオーディオブックを録音しましょう！';

  @override
  String get pendingNarrationsEmpty => '保留中のナレーションはありません';

  @override
  String get approve => '承認';

  @override
  String get nowPlaying => '再生中';

  @override
  String get sleepTimer => 'スリープタイマー';

  @override
  String minutesLabel(int minutes) {
    return '$minutes 分';
  }

  @override
  String get endOfChapter => 'チャプターの終わり';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes 分後に停止します';
  }

  @override
  String get newAudioChapter => '新しい音声チャプター';

  @override
  String get editAudioChapter => 'チャプターを編集';

  @override
  String get recordingStatusLabel => '録音中...';

  @override
  String get recordingCompleteLabel => '録音完了';

  @override
  String get rerecordLabel => '録り直す';

  @override
  String get readyToRecordLabel => '録音準備完了';

  @override
  String get startRecordingActionLabel => 'ボタンをタップして録音開始';

  @override
  String get storyFormat => 'ストーリー形式';

  @override
  String get writtenStory => 'テキストストーリー';

  @override
  String get writeText => 'チャプターをテキストで書く';

  @override
  String get audioStory => '音声ストーリー';

  @override
  String get recordAudio => '音声ナレーションを録音';

  @override
  String get audioStoryInfo => '音声ストーリーモードでは、各チャプターに自分の声を録音できます。';

  @override
  String get effectRain => '雨';

  @override
  String get effectThunder => '雷';

  @override
  String get effectWind => '風';

  @override
  String get effectFire => '焚き火';

  @override
  String get effectOcean => '波';

  @override
  String get effectBirds => '鳥のさえずり';

  @override
  String get effectFootsteps => '足音';

  @override
  String get effectDoor => 'ドアの開閉';

  @override
  String get effectKnock => 'ノック';

  @override
  String get effectGlass => 'ガラスの割れる音';

  @override
  String get effectSuspense => 'サスペンス';

  @override
  String get effectRomantic => 'ロマンチック';

  @override
  String get effectHappy => 'ハッピー';

  @override
  String get effectSad => '悲しい';

  @override
  String get effectHorror => 'ホラー';

  @override
  String get effectCrowd => '雑踏';

  @override
  String get effectCity => '都会';

  @override
  String get effectForest => '森';

  @override
  String get anonymousLabel => '匿名';

  @override
  String get categoryNature => '自然';

  @override
  String get categoryAction => 'アクション';

  @override
  String get categoryMusic => '音楽';

  @override
  String get categoryAmbience => '環境音';

  @override
  String get pleaseEnterChapterTitle => 'チャプターのタイトルを入力してください';

  @override
  String get pleaseRecordAudio => '音声を録音してください';

  @override
  String get paragraph => '段落';

  @override
  String get noPendingNarrations => '保留中のナレーションはありません';

  @override
  String effectsCount(int count) {
    return '$count 個の効果音';
  }

  @override
  String get studioGain => 'ゲイン';

  @override
  String get studioReverb => 'リバーブ';

  @override
  String get studioNoiseReduction => 'ノイズ除去';

  @override
  String get micSettings => 'マイク設定';

  @override
  String get waveform => '波形';

  @override
  String get fromYourVoice => 'あなたの声から';

  @override
  String get listenNow => '今すぐ聴く';

  @override
  String get minutes => '分';

  @override
  String get effectPiano => 'ピアノ';

  @override
  String get speed => '速度';

  @override
  String get likeVerb => 'いいね';

  @override
  String get studioRecording => '録音中';

  @override
  String get studioPaused => '一時停止中';

  @override
  String get studioResume => '再開';

  @override
  String get studioStop => '停止';

  @override
  String get studioTrimStart => '開始位置をトリム';

  @override
  String get studioTrimEnd => '終了位置をトリム';

  @override
  String get studioDeleteSegment => 'セグメントを削除';

  @override
  String get studioNoiseRemoval => 'ノイズ除去';

  @override
  String get studioAudioCleaning => 'オーディオクリーニング';

  @override
  String get studioEffectsLibrary => 'エフェクトライブラリ';

  @override
  String get authorNote => '作者のノート';

  @override
  String get listenAuthorNote => '作者のボイスノートを聴く';

  @override
  String get addToCollection => 'コレクションに追加';

  @override
  String get createCollection => 'コレクションを作成';

  @override
  String get collectionName => 'コレクション名';

  @override
  String get myCollections => 'マイコレクション';

  @override
  String get readyToRecord => '録音準備完了';

  @override
  String get script => '台本';

  @override
  String get autoScroll => 'オートスクロール';

  @override
  String get discardRecordingTitle => '録音を削除しますか？';

  @override
  String get discardRecordingDesc => 'この録音は削除されます...';

  @override
  String get uploadSuccess => 'ナレーションが公開されました！';

  @override
  String uploadFailed(String error) {
    return 'アップロードに失敗しました: $error';
  }

  @override
  String get narrationPublishedTitle => 'ナレーションが公開されました！';

  @override
  String get narrationPublishedDesc => 'ナレーションが正常にアップロードされ、読者が聴けるようになりました。';

  @override
  String get micPermissionRequired => 'マイクの権限が必要です';

  @override
  String get giftLabel => 'ギフト';

  @override
  String get bookmark => 'ブックマークを追加';

  @override
  String get bookmarkAdded => 'ブックマークしました';

  @override
  String get bookmarkRemoved => 'ブックマークを解除しました';

  @override
  String get selectGift => 'ギフトを選択';

  @override
  String giftSent(String name) {
    return 'ギフトを送信しました！';
  }

  @override
  String get premiumListening => 'プレミアムリスニング';

  @override
  String get noCollectionsYet => 'まだコレクションはありません';

  @override
  String get createFirstCollection => '最初のコレクションを作成しましょう！';

  @override
  String storiesCount(int count) {
    return '$count 作品';
  }

  @override
  String get addedToCollection => 'コレクションに追加されました';

  @override
  String get removedFromCollection => 'コレクションから削除されました';

  @override
  String get reviewRecording => '録音を確認';

  @override
  String get rerecord => '録り直す';

  @override
  String get exitRecordingTitle => '録音中';

  @override
  String get exitRecordingMessage => '終了すると現在の録音は失われます。終了してもよろしいですか？';

  @override
  String get effectAdded => 'エフェクトを追加しました';

  @override
  String get cutRegions => 'カットした範囲';

  @override
  String get recording => '録音';

  @override
  String get ready => '準備完了';

  @override
  String get voiceNote => 'ボイスノート';

  @override
  String get ecoCancellation => 'エコーキャンセル';

  @override
  String get audioCompression => 'オーディオ圧縮';

  @override
  String get scriptReading => '読み上げ用';

  @override
  String get scriptWriting => '執筆用';

  @override
  String get scriptWritingHint => 'リスナーが追うためのテキスト。段落の間には空行を入れてください。';

  @override
  String get enterScriptHint => 'ストーリーのテキストをここに入力...';

  @override
  String get audioEditor => 'オーディオエディタ';

  @override
  String get trimAudio => 'トリム';

  @override
  String get audioEffects => 'オーディオエフェクト';

  @override
  String get fadeEffects => 'フェードエフェクト';

  @override
  String get backgroundMusic => 'BGM';

  @override
  String get noiseReduction => 'ノイズ除去';

  @override
  String get bassBoost => 'バスブースト';

  @override
  String get reverb => 'リバーブ';

  @override
  String get duration => '長さ';

  @override
  String get applyChanges => '変更を適用';

  @override
  String get bgMusicRain => '雨';

  @override
  String get bgMusicForest => '森';

  @override
  String get bgMusicPiano => 'ピアノ';

  @override
  String get bgMusicLofi => 'ロフィ';

  @override
  String get bgMusicOcean => '海';

  @override
  String get bgMusicCafe => 'カフェ';

  @override
  String get equalizer => 'イコライザー';

  @override
  String get bass => '低音';

  @override
  String get treble => '高音';

  @override
  String get reset => 'リセット';

  @override
  String get addBookmark => '付箋を追加';

  @override
  String get bookmarks => '付箋';

  @override
  String get noBookmarks => 'まだ付箋はありません';

  @override
  String get downloadForOffline => 'オフライン用にダウンロード';

  @override
  String get downloading => 'ダウンロード中...';

  @override
  String get deleteDownload => 'ダウンロードを削除';

  @override
  String get deleteDownloadConfirm => 'オフライン用ファイルを削除しますか？';

  @override
  String get shareAtTime => 'この再生時間を共有';

  @override
  String get searchWord => 'この単語を辞書で検索';

  @override
  String get chapterTitle => 'チャプタータイトル';

  @override
  String get apply => '適用';

  @override
  String get maxDistance => '最大距離';

  @override
  String get defaultUserName => 'ユーザー';

  @override
  String get insufficientCoinsForSuperLike => 'エディターズチョイスにするためのコインが不足しています！';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'ストーリーが見つかりませんでした';

  @override
  String get continueListening => '再生を再開';

  @override
  String get continueReadingPrefix => '前回の続き: ';

  @override
  String get startListening => '再生開始';

  @override
  String get minutesAbbr => '分';

  @override
  String get audioNote => 'オーディオノート';

  @override
  String get commentAction => 'コメントする';

  @override
  String get commentNotificationTitle => 'ストーリーに新着コメント！ ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username さんが引用部分にコメントしました: \"$comment\"';
  }

  @override
  String get tokenError => 'トークン情報を取得できませんでした。';

  @override
  String get socialLikeNotifTitle => '新しい「いいね」';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name さんがあなたの投稿に「いいね」しました: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => '新しい返信';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name さんがあなたの投稿に返信しました: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => '引用されました';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name さんがあなたの投稿を引用しました: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'リポストされました';

  @override
  String socialRepostNotifBody(String name) {
    return '$name さんがあなたの投稿をリポストしました。';
  }

  @override
  String get codexCoinRateTR => '1 Codexコイン = 3.00 ₺';

  @override
  String get codexCoinRateUSD => '1 Codexコイン = 0.20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEXコイン';
  }

  @override
  String get adminPanelSubtitle => 'システム管理と統計';

  @override
  String get loginRequired => 'ログインしてください';

  @override
  String get noDrafts => '下書きが見つかりませんでした。';

  @override
  String get defaultShareText => 'Codexのストーリーから引用...';

  @override
  String get requiredField => 'この項目は必須です';

  @override
  String get passwordMismatch => 'パスワードが一致しません';

  @override
  String get other => 'その他';

  @override
  String get postUpdated => '投稿が更新されました！';

  @override
  String get commentDeleted => 'コメントが削除されました！';

  @override
  String get editComment => 'コメントを編集';

  @override
  String get commentUpdated => 'コメントが更新されました！';

  @override
  String get userBlockedYou => 'このユーザーからブロックされています';

  @override
  String get unblock => 'ブロック解除';

  @override
  String get premiumSubscription => 'Codexプレミアム';

  @override
  String get premiumActive => '有効';

  @override
  String get premiumFeatureNoAds => '広告非表示';

  @override
  String get premiumFeatureMonthlyCoins => '毎月45 Codexコイン付与';

  @override
  String get premiumFeatureBadge => '専用プレミアムバッジ';

  @override
  String premiumExpiryDate(String date) {
    return '期限: $date';
  }

  @override
  String get purchaseButton => '購入する';

  @override
  String get restorePurchases => '購入を復元';

  @override
  String get coinPackageSubtitle => 'Codexコインパッケージ';

  @override
  String get premiumActivated => 'プレミアムプランが有効化されました！ 🎉';

  @override
  String get giftReceivedTitle => 'ギフトが届きました！ 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName さんから「$storyTitle」に対して $amount コインのギフトが届きました！';
  }

  @override
  String get giftSentTitle => 'ギフトを送信しました ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return '作家 $authorName さんに $amount コインを贈りました。';
  }

  @override
  String get premiumActiveTitle => 'プレミアム有効化！ 🌟';

  @override
  String get premiumActiveBody => 'Codexプレミアムへの加入が完了しました。ありがとうございます！';

  @override
  String get coinsLoadedTitle => 'コインをチャージしました 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount コインがアカウントに追加されました。読書をお楽しみください！';
  }

  @override
  String get editorsChoiceDesc => '絶対に見逃せないおすすめ作品';

  @override
  String get channels => 'チャンネル';

  @override
  String get createChannel => 'チャンネルを作成';

  @override
  String get channelDesc => '説明';

  @override
  String get channelNameHint => '例: 読書クラブ';

  @override
  String get joinChannel => 'チャンネルに参加';

  @override
  String get channelMembers => 'メンバー';

  @override
  String get noChannels => 'チャンネルが見つかりませんでした';

  @override
  String get createChannelTitle => 'チャンネルを作成';

  @override
  String get noPinnedMessages => 'ピン留めされたメッセージはありません';

  @override
  String pinnedBy(String senderName) {
    return '$senderName によってピン留めされました';
  }

  @override
  String slowModeActive(int seconds) {
    return 'スローモードが有効です。$seconds秒お待ちください。';
  }

  @override
  String get uploadingMedia => 'メディアをアップロード中...';

  @override
  String get shareImage => '画像をシェア';

  @override
  String get shareVideo => 'ビデオをシェア';

  @override
  String get camera => 'カメラ';

  @override
  String get moderationSettings => '管理設定';

  @override
  String get slowMode => 'スローモード';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'メッセージ送信の待機時間: $seconds秒';
  }

  @override
  String get selectDuration => '期間を選択';

  @override
  String userMutedFor(String duration) {
    return 'ユーザーを $duration 間ミュートしました';
  }

  @override
  String get myProfile => 'マイプロフィール';

  @override
  String get promoteToAdmin => '管理者に昇格';

  @override
  String get demoteAdmin => '管理者から外す';

  @override
  String get muteUser => 'ミュート';

  @override
  String get kick => 'キック';

  @override
  String get ban => 'BAN';

  @override
  String get unpinMessage => 'ピン留めを解除';

  @override
  String get pinMessage => 'メッセージをピン留め';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName ルームへようこそ！';
  }

  @override
  String get startConversation => '会話を始めましょう。';

  @override
  String get typeToSearch => '入力して検索';

  @override
  String noResultsFor(String query) {
    return '「$query」の結果は見つかりませんでした';
  }

  @override
  String get changePassword => 'パスワード変更';

  @override
  String get oldPassword => '現在のパスワード';

  @override
  String get newPassword => '新しいパスワード';

  @override
  String get passwordRequired => 'パスワードは必須です';

  @override
  String get incorrectPassword => 'パスワードが正しくありません';

  @override
  String get passwordUpdated => 'パスワードが更新されました';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName のパスワードを入力';
  }

  @override
  String get textChannels => 'テキストチャンネル';

  @override
  String get createTextChannel => 'テキストチャンネルを作成';

  @override
  String get textChannel => 'テキストチャンネル';

  @override
  String get lockedChannel => 'ロックされたチャンネル (パスワード付き)';

  @override
  String get editChannel => 'チャンネルを編集';

  @override
  String get channelDescription => 'チャンネルの説明';

  @override
  String get members => 'メンバー';

  @override
  String get online => 'オンライン';

  @override
  String get offline => 'オフライン';

  @override
  String get owner => 'オーナー';

  @override
  String get admin => '管理者';

  @override
  String slowModeDesc(int seconds) {
    return 'メンバーは $seconds 秒ごとに1通送信できます。';
  }

  @override
  String get channelCreated => 'チャンネルが作成されました';

  @override
  String get channelDeleted => 'チャンネルが削除されました';

  @override
  String get deleteChannelConfirm => 'このチャンネルを削除してもよろしいですか？この操作は取り消せません。';

  @override
  String get leaveChannelConfirm => 'このチャンネルから退会してもよろしいですか？';

  @override
  String get messagePinned => 'メッセージをピン留めしました';

  @override
  String get messageUnpinned => 'ピン留めを解除しました';

  @override
  String get searchChannels => 'チャンネルを検索';

  @override
  String get searchMembers => 'メンバーを検索';

  @override
  String get noMembers => 'メンバーが見つかりませんでした';

  @override
  String get gallery => 'ギャラリー';

  @override
  String get copyText => 'テキストをコピー';

  @override
  String get readingListCreated => '読書リストが作成されました';

  @override
  String get readingListDeleted => '読書リストが削除されました';

  @override
  String get addToReadingList => '読書リストに追加';

  @override
  String get createReadingList => '読書リストを作成';

  @override
  String get publicList => '公開';

  @override
  String get privateList => '非公開リスト';

  @override
  String get emptyReadingList => 'この読書リストは空です';

  @override
  String get join => '参加';

  @override
  String get required => '必須';

  @override
  String get closeSearch => '検索を閉じる';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Codexアプリで作成した「$listName」読書リストをチェックして！ $count件の素晴らしいストーリーが入っています。';
  }

  @override
  String readingListShareSubject(String listName) {
    return '私のCodex読書リスト: $listName';
  }

  @override
  String get noReadingListsCreated => 'まだリストを作成していません。';

  @override
  String get noPublicReadingLists => 'このユーザーの公開読書リストはありません。';

  @override
  String get untitledCollection => '無題のコレクション';

  @override
  String get shareList => 'リストを共有';

  @override
  String get addMembers => 'メンバーを追加';

  @override
  String get broadcastChannel => 'お知らせ (管理者のみ)';

  @override
  String get broadcastRoom => 'お知らせルーム';

  @override
  String get onlyAdminsCanPostInRoom => 'このルームには管理者のみ投稿できます。';

  @override
  String get roomCapacity => '定員';

  @override
  String get unlimited => '無制限';

  @override
  String usersCount(int count) {
    return '$count 名';
  }

  @override
  String get roomFull => '満員';

  @override
  String get joinRoom => 'ルームに参加';

  @override
  String chapterAge(String age) {
    return '第 $age 話';
  }

  @override
  String get synopsis => '背表紙';

  @override
  String get nextBook => '次の本';

  @override
  String get currentlyReading => '現在読んでいる本';

  @override
  String get editorsChoiceAction => 'エディターズチョイス';

  @override
  String matchScore(int score) {
    return 'マッチ度 $score%';
  }

  @override
  String get nearby => '近くにいる人';

  @override
  String get editMatchProfile => 'マッチング用プロフィール編集';

  @override
  String get photosMax5 => '写真 (最大5枚)';

  @override
  String get booksReadCount => '読んだ本の数';

  @override
  String get favoriteBook => '一番好きな本';

  @override
  String get top10Books => 'マイ・ベスト10';

  @override
  String get bookLabel => '本';

  @override
  String get favGenresMax5 => '好きなジャンル (最大5つ)';

  @override
  String get max5GenresError => 'ジャンルは最大5つまで選択できます';

  @override
  String get matchBio => 'マッチング用自己紹介';

  @override
  String get matchBioHint => 'ここに書いた内容はマッチングカードに表示されます...';

  @override
  String get uploadAtLeastOnePhoto => '少なくとも1枚は写真をアップロードしてください';

  @override
  String get profileSavedSuccess => 'プロフィールを保存しました';

  @override
  String get favoriteBooks => 'お気に入りの本';

  @override
  String get removeAdsDescription => 'プレミアム版を購入して広告を削除！';

  @override
  String get premiumCTA => '今すぐチェック';

  @override
  String get reasonSameFavBook => 'お気に入りの本が同じです！ 📖';

  @override
  String reasonCommonBooks(String books) {
    return '共通の本: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return '共通のジャンル: $genres';
  }

  @override
  String get reasonReadingSameBook => '同じ本を読んでいます 📖';

  @override
  String get reasonNewDiscovery => '新しい誰かを見つける 👋';

  @override
  String matchScoreCommon(String common) {
    return '共通点: $common';
  }

  @override
  String get initialMatchMessage => '新しいマッチング！挨拶してみましょう 👋';

  @override
  String get legalDisclosureTitle => '法的情報と免責事項';

  @override
  String get legalHeaderWarning =>
      'Codex プラットフォームを使用する前に、この法的情報をよくお読みください。プラットフォーム上で収益化、ギフト、購入、サブスクリプション活動を行う前に、すべての権利と責任を必ず理解してください。';

  @override
  String get legalTableOfContents => '目次';

  @override
  String get legalEarningMechTitle => '収益の仕組み';

  @override
  String get legalEarningMechContent =>
      '1. 著者の収益モデル\n\nCodex プラットフォームの著者は、次の方法で収益を得ることができます。\n\n• ロックされたチャプター: ストーリーの特定のチャプターをプレミアム コンテンツとしてマークできます。読者はこれらの章を読むためにコインを支払います。\n\n• ヒント/ギフト: 読者は、あなたのストーリーを気に入った場合、あなたに直接コインを送信できます。\n\n• 購読収入: Codex 購読者の著者は特別な特典を享受し、より多くの収益を受け取ります。\n\n2. 重要なお知らせ\n\n• 収益は、プラットフォーム手数料が差し引かれた後に計算されます。\n• 最低引き出し金額があります (設定セクションを確認してください)。\n• 支払いリクエストは 7 ～ 14 営業日以内に処理されます。\n• プラットフォーム管理者の承認が必要な場合があります。\n\n3. 法的責任\n\n• あなたは自分の稼いだ収入に対して責任を負います。\n• 納税義務を果たさなければなりません。\n• Codex は中間プラットフォームとしてのみ機能します。';

  @override
  String get legalGiftSystemTitle => 'ギフトとチップシステム';

  @override
  String get legalGiftSystemContent =>
      '1. ギフトシステムの仕組み\n\n読者はコインを送信してお気に入りの著者をサポートできます。\n\n• 最低 1 コインから送信できます。\n• ギフトの上限はありません。\n• 送信されたギフトは返金不可です。\n\n2. 著者向け\n\n• 受け取ったギフトから 30% のプラットフォーム手数料が差し引かれます。\n• 残りの金額はウォレットに入金されます。\n• ウォレットからの出金を開始できます。\n\n3. 読者向け\n\n• ギフト送信後のコインの払い戻しはできません。\n• ギフトを間違った人に送った場合、プラットフォームは責任を負いません。\n• ギフトの取引は即座に処理されます。\n\n4. プラットフォームの責任\n\n• Codex は、ユーザー間のギフト取引の仲介としてのみ機能します。\n• ギフトの送信後に技術的エラーが発生した場合は、サポート チームに連絡してください。\n• プラットフォームは、いかなる状況においてもギフトの返金を保証しません。';

  @override
  String get legalLockedContentTitle => 'ロックされたコンテンツと購入ポリシー';

  @override
  String get legalLockedContentContent =>
      '1. ロックされたコンテンツとは何ですか?\n\n著者はストーリーの特定の章を「コーデックス オリジナル」としてマークできます。これらの章:\n\n• ロックを解除するには読者にコインの支払いを要求します。\n• 通常、章ごとに 5 コインのコストがかかります (著者は調整可能)。\n• ロックを解除すると、永続的にアクセスできます。\n\n2. 購入ルール\n\n• ロックされたチャプターは購入後に返金できません。\n• コンテンツに無制限にアクセスできます。\n• 技術的な問題が発生した場合は、サポート チームにお問い合わせください。\n\n3. コインの使用\n\n• 購入取引はコイン残高から即座に差し引かれます。\n• 残高が不足している場合、取引は完了しません。\n• ストアセクションを使用してコインを購入できます。\n\n4. コンテンツの品質と責任\n\n• Codex は、作成者が作成したコンテンツの品質については責任を負いません。\n• コンテンツに関する苦情をサポート チームに報告できます。\n• プラットフォームは、不適切なコンテンツを削除する権利を留保します。';

  @override
  String get legalSubscriptionTitle => 'サブスクリプションとコインシステム';

  @override
  String get legalSubscriptionContent =>
      '1. コーデックスコインシステム\n\nCoin は Codex プラットフォームの仮想通貨です。\n\n• リアルマネーで購入。\n• ロックされたコンテンツのロックを解除するために使用されます。\n• 著者にヒントを送信するために使用されます。\n• コインの購入は返金不可です。\n\n2. コインの購入\n\n• Google Play ストアまたは App Store を通じて購入した場合。\n・モバイル決済、クレジットカード等の決済方法がご利用いただけます。\n• 購入したコインはすぐにアカウントにロードされます。\n\n3. 購読システム（著者向け）\n\n著者は「Codex 購読著者」になることを申請できます。\n\n• プラットフォーム管理者の承認が必要です。\n• 購読者著者は手数料率の低下による恩恵を受けます。\n• 特別なバッジと可視性の利点を提供します。\n\n4. 重要な警告\n\n• コインを実際のお金に変換することはできません (著者の収益のみを引き出すことができます)。\n• アカウントを削除した場合、未使用のコインは返金されません。\n• コイン残高には有効期限がありません。';

  @override
  String get legalCommissionTitle => 'プラットフォーム委員会';

  @override
  String get legalCommissionContent =>
      '1. 手数料\n\nCodex プラットフォームは、次のトランザクションから手数料を受け取ります。\n\n• ロックされたチャプターの売上から: 30%\n• チップ/ギフトによる収益: 30%\n• これらの料金は変更される場合があります (ユーザーには事前に通知されます)。\n\n2. コミッションの計算\n\n例:\n• リーダーはチップとして 10 コインを送信します。\n• プラットフォーム手数料: 3 コイン (30%)\n• 著者のウォレットに入金: 7 コイン\n\n3. なぜ手数料がかかるのですか?\n\n• サーバーコスト\n• アプリケーションの開発と保守\n• 支払い手数料\n• 顧客サポートとモデレーション\n• セキュリティとデータ保護\n\n4. サブスクリプションの特典\n\nCodex 購読者著者の手数料率は低くなります。\n\n• 標準手数料: 30%\n・購読著者手数料：20％（お申込み後に決定）\n\n5. 透明性\n\n• ウォレット画面から手数料の詳細を確認できます。\n• 純収益額は取引ごとに表示されます。';

  @override
  String get legalDisclaimerTitle => '免責事項';

  @override
  String get legalDisclaimerContent =>
      '1. プラットフォームの責任\n\nコーデックス プラットフォーム:\n\n• ユーザー間の仲介プラットフォームとしてのみ機能します。\n• ユーザーが作成したコンテンツについては責任を負いません。\n• ユーザー間の金融取引のための技術インフラストラクチャのみを提供します。\n\n2. コンテンツの責任\n\n• 作成者は、自分が作成したコンテンツの著作権を所有していることを宣言します。\n• Codex は著作権を侵害するコンテンツに対して責任を負いません。\n• 報告されたコンテンツは検討され、必要に応じて削除されます。\n\n3. 支払いと財務責任\n\n• このプラットフォームは、支払い取引にサードパーティのサービス (Google Play、App Store) を使用します。\n• これらのサービスの利用規約が適用されます。\n• Codex は、支払い取引中の技術的エラーについては責任を負いません (ただし、サポートは提供します)。\n\n4. サービスの中断\n\n• メンテナンスや緊急事態により、プラットフォームが一時的に利用できなくなる場合があります。\n• 可能な場合には、ユーザーに事前に通知されます。\n• プラットフォームは、サービスの中断による損失に対して責任を負いません。\n\n5. ユーザーの責任\n\n• アカウントのセキュリティについてはお客様が責任を負います。\n• パスワードを誰とも共有しないでください。\n• 不正アクセスが発生した場合は、ただちにサポート チームに連絡してください。\n\n6. 法的警告\n\n• プラットフォームの使用は完全にユーザー自身の責任で行われます。\n• コーデックスはいかなる保証（サービス保証、収益保証など）も行いません。\n• プラットフォームは、法的規制の要求に応じて変更を加える権利を留保します。';

  @override
  String get legalTaxTitle => '納税責任';

  @override
  String get legalTaxContent =>
      '1. ユーザーの納税責任\n\n⚠️ 重要: Codex プラットフォームを通じて得たすべての収入に対する納税責任は、あなたに帰属します。\n\n• プラットフォームは、お客様に代わって納税申告書を提出することはありません。\n• 地方税法に従って収入を申告しなければなりません。\n• Codex は税務コンサルティング サービスを提供しません。\n\n2. 収入書類\n\n• ウォレット画面から取引履歴をダウンロードできます。\n• これらの書類は納税申告に使用できます。\n• さらに詳細なドキュメントをリクエストするには、サポート チームにお問い合わせください。\n\n3. 海外ユーザー\n\n• あなたはあなたの国の税法を遵守する義務があります。\n• Codex は国際税務規制については責任を負いません。\n• 収入を得ている国の法律に従って税金を支払う必要がある場合があります。\n\n4. 納税義務\n\n• 一定の所得基準を超えると、納税者になる必要がある場合があります。\n• この件については、地元の税務署または財務アドバイザーに相談することをお勧めします。\n\n5. プラットフォームの記録\n\n• Codex は、法的に要求された場合、税務当局と情報を共有する場合があります。\n• すべての取引は記録されます。\n• 透明性のある合法的な取引を強く推奨します。\n\n6. 推奨事項\n\n• 定期的な収入と支出の記録を保管します。\n• 収益を別のアカウントで追跡します。\n• 税務問題について専門家のサポートを受けることができます。\n• 法的義務を期限内に履行します。';

  @override
  String get legalRefundTitle => '返金ポリシー';

  @override
  String get legalRefundContent =>
      '1. 一般的な返金ポリシー\n\n⚠️ 非常に重要: Codex プラットフォームで購入したコインとデジタル コンテンツは返金できません。\n\n理由:\n• デジタルコンテンツの即時配信\n• 消費したコンテンツは返品できません\n• プラットフォーム運用の持続可能性\n\n2. 返品不可の商品\n\n• 購入したコインパッケージ\n• ロック解除されたストーリーチャプター\n• チップ/ギフトの送信\n• プレミアム機能を使用した\n\n3. 例外的なケース\n\n次の場合にのみ返金をリクエストできます。\n\n• 技術的エラーにより二重支払いが行われた場合\n• 購入取引は完了したが、コンテンツが配信されなかった場合\n• 不正アクセスによりアカウントから不正な取引が行われた場合\n\n4. 返金リクエストのプロセス\n\n例外的な状況がある場合:\n\n• サポートチームに連絡する\n• 取引の詳細 (日付、金額、取引 ID) を提供します。\n• スクリーンショットと証拠を送信する\n• 7 ～ 14 営業日以内に返信します\n\n5. App Store / Google Playの払い戻し\n\n• Coin の購入に対する返金リクエストは、該当するストア (App Store または Google Play) に行う必要があります。\n• Codex にはこれらのストアの返金ポリシーが適用されます。\n• ストアのポリシーは異なる場合があります。\n\n6. 私たちの警告\n\n購入する前に:\n• 購入するものを注意深く確認してください\n• コインの量と価格を確認する\n• 返金はできませんのでご了承ください。\n• ご質問がある場合は、まずサポートチームにお問い合わせください。';

  @override
  String get legalUserRightsTitle => 'ユーザーの権利とデータプライバシー';

  @override
  String get legalUserRightsContent =>
      '1. KVKK とデータプライバシー\n\nCodex は、KVKK (個人データ保護法) および GDPR (欧州一般データ保護規則) に基づいてユーザー データを保護します。\n\n• あなたの個人データは暗号化されています\n• 許可なく第三者と共有しないでください。\n• 安全なサーバーに保存される\n\n2. ユーザーの権利\n\nユーザーとしての権利:\n\n• 自分のデータにアクセスする権利\n• データの修正を要求する権利\n• データの削除を要求する権利 (「忘れられる権利」)\n• データポータビリティの権利\n• 自動化された意思決定プロセスに反対する権利\n\n3. データの収集と使用\n\nCodex は次のデータを収集します。\n\n• アカウント情報（メールアドレス、ユーザー名）\n• プロフィール情報（略歴、写真）\n• 使用状況データ (読書習慣、好み)\n• 取引履歴（購入、収益）\n\nこのデータは次の目的で使用されます。\n・サービスの提供と改善\n• パーソナライズされた推奨システム\n• セキュリティと不正行為の防止\n• 法的義務の履行\n\n4. クッキー\n\n• プラットフォームはユーザー エクスペリエンスを向上させるために Cookie を使用します。\n• 必須 Cookie: アプリケーションの機能に必要です。\n• 分析 Cookie: 使用状況の統計に使用されます。\n• 設定からCookieの設定を管理できます\n\n5. アカウントの削除\n\nアカウントはいつでも削除できます。\n\n• [設定] > [アカウントの削除] オプションを使用します。\n• 30 日以内に回復可能\n• すべてのデータは 30 日後に完全に削除されます\n• 未使用のコイン残高は返金されません。\n\n6. データセキュリティ\n\nCodex は次の方法でデータを保護します。\n\n• SSL/TLS暗号化の使用\n• 定期的なセキュリティ監査の実施\n• 不正アクセスの監視とブロック\n• セキュリティアップデートを定期的に適用する\n\n7. サポートについてはお問い合わせください\n\nデータのプライバシーまたはユーザーの権利に関する質問については、次のとおりです。\n• アプリ内サポートシステム\n• 電子メール: support@codexapp.com\n• プライバシー ポリシーの場合: [設定] > [プライバシー ポリシー]\n\n8. ポリシーの変更\n\n• Codex は、この法的情報を更新する権利を留保します。\n• 重要な変更がユーザーに通知されます\n• このページを定期的に確認することをお勧めします';

  @override
  String get legalFooterText =>
      'この法的情報では、Codex プラットフォームを使用する際のユーザーとプラットフォームの権利と責任について説明します。ご質問やご不明な点がございましたら、サポートチームまでお問い合わせください。';

  @override
  String get legalLastUpdated => '最終更新日: 2026 年 2 月';

  @override
  String get legalAndDisclaimer => '法的事項と免責事項';

  @override
  String get noBioYet => 'まだ経歴は追加されていません。';

  @override
  String get currentPassword => '現在のパスワード';

  @override
  String get wrongPassword => '現在のパスワードが間違っています。';

  @override
  String get likedYourPost => 'あなたの投稿にいいね！';

  @override
  String get commentedOnYourPost => 'あなたの投稿にコメントしました';

  @override
  String get repliedToYourLine => 'あなたのラインに返信しました';

  @override
  String get sentYouAGift => 'あなたに贈り物を送りました';

  @override
  String get repostedYourPost => 'あなたの投稿を再投稿しました';

  @override
  String get repliedToYourPost => 'あなたの投稿に返信しました';

  @override
  String get mentionedYou => 'あなたについて言及しました';

  @override
  String get publishedANewStory => '新しい物語を公開しました';

  @override
  String get publishedANewChapter => '新しい章を公開しました';

  @override
  String get codexChatTitle => 'Codexと話す';

  @override
  String get codexChatSubtitle => 'キャラクターとチャット';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Codexを準備中...';

  @override
  String get codexActivate => 'Codexを有効化';

  @override
  String get codexLoadingInfo => 'Codexエンジンをロードしています。これは一度だけ行われます。';

  @override
  String get codexFirstTimeInfo =>
      'キャラクターチャットのために、Codexエンジン（約2.5GB）を携帯電話にダウンロードする必要があります。一度ダウンロードすれば、完全にオフラインで動作します。';

  @override
  String get stopDownload => 'ダウンロードを停止';

  @override
  String get codexOfflineSupport => 'ダウンロード後はインターネット不要';

  @override
  String get poweredByCodex => 'コーデックスを搭載';

  @override
  String get aboutCodex => 'Codexについて';

  @override
  String get codexDescription =>
      'Codexは、Codex Storyのために特別に開発された独自のAIエンジンです。すべての処理はデバイス上で直接行われます。';

  @override
  String get codexLabelEngine => '🚀 エンジン';

  @override
  String get codexLabelPrivacy => '🔒 プライバシー';

  @override
  String get codexLabelInternet => '🌐 インターネット';

  @override
  String get codexLabelChat => '💬 チャット';

  @override
  String get codexStatusUnlimitedChat => '無制限のメッセージング';

  @override
  String get codexStatusPrivacyInfo => 'データがデバイスから出ることはありません';

  @override
  String get codexStatusNoInternet => '不要（完全オフライン）';

  @override
  String get codexStatusCheckingDevice => 'デバイスを確認中...';

  @override
  String get codexStatusCheckingModel => 'モデルファイルを確認中...';

  @override
  String get codexStatusLoadingContext => 'チャプターとキャラクターのコンテキストをロード中...';

  @override
  String get codexStatusStartingSession => 'キャラクターセッションを開始中...';

  @override
  String get codexToChatWith => 'とチャットするために';

  @override
  String codexChatHint(String characterName) {
    return '$characterNameと話す...';
  }

  @override
  String get codexModelNotReady => 'モデルファイルが見つかりません。先にダウンロードしてください。';

  @override
  String get storyWorldTitle => 'ストーリーワールド';

  @override
  String get charactersTab => 'キャラクター';

  @override
  String get glossaryTab => '用語集';

  @override
  String get timelineTab => 'タイムライン';

  @override
  String get factionsTab => '派閥';

  @override
  String get worldMapTab => '世界地図';

  @override
  String get relationMapTab => '関係マップ';

  @override
  String get factionName => '派閥名';

  @override
  String get factionMotto => 'モットー';

  @override
  String get factionMottoHint => '例: 団結は力です...';

  @override
  String get factionDescription => '説明';

  @override
  String get factionColor => '色';

  @override
  String get factionMembers => 'メンバー';

  @override
  String get addFaction => '派閥の追加';

  @override
  String get editFaction => '派閥の編集';

  @override
  String get noFactionsYet => 'まだ派閥は追加されていません。';

  @override
  String get selectMembers => 'メンバーの選択';

  @override
  String memberCount(int count) {
    return '$count メンバー';
  }

  @override
  String get addRelation => 'リレーションの追加';

  @override
  String get editRelation => '関係の編集';

  @override
  String get relationType => 'タイプ';

  @override
  String get relationRomantic => '❤️ ロマンチック';

  @override
  String get relationEnemy => '⚔️敵';

  @override
  String get relationFamily => '👨‍👩‍👧 家族';

  @override
  String get relationAlly => '🤝 味方';

  @override
  String get relationRival => '🔥 ライバル';

  @override
  String get relationMentor => '🎓 メンター';

  @override
  String get relationBetrayal => '💔 裏切り';

  @override
  String get relationServant => '🛡️サーヴァント';

  @override
  String get relationPolitical => '🏛️ 政治的';

  @override
  String get relationMysterious => '❓ ミステリアス';

  @override
  String get relationDescription => '説明';

  @override
  String get relationStrength => '関係の強さ';

  @override
  String get relationDirection => '方向';

  @override
  String get oneWay => '一方通行';

  @override
  String get twoWay => '双方向';

  @override
  String get showAll => '全て';

  @override
  String get connections => '接続';

  @override
  String get noRelationsYet => 'キャラクター関係はまだ追加されていません。';

  @override
  String get selectCharacter => 'キャラクターを選択';

  @override
  String get fromCharacter => 'から';

  @override
  String get toCharacter => 'に';

  @override
  String get characterStatus => '状態';

  @override
  String get statusAlive => '生きている';

  @override
  String get statusDead => '死んだ';

  @override
  String get statusMissing => 'ない';

  @override
  String get statusUnknown => '未知';

  @override
  String get firstAppearance => '初登場';

  @override
  String get firstAppearanceHint => '例: 第 3 章';

  @override
  String get personalityTraits => '性格特性';

  @override
  String get addTrait => '特性の追加';

  @override
  String get traitName => '特性名';

  @override
  String get traitNameHint => '例：勇気';

  @override
  String get traitValue => '値 (1 ～ 10)';

  @override
  String get characterGallery => 'キャラクターギャラリー';

  @override
  String get addImage => '画像を追加';

  @override
  String get characterProfile => 'キャラクタープロフィール';

  @override
  String get worldMap => '世界地図';

  @override
  String get uploadMap => '地図をアップロードする';

  @override
  String get addPin => 'ピンを追加';

  @override
  String get editPin => 'ピンの編集';

  @override
  String get pinTitle => '地名';

  @override
  String get pinDescription => '場所の説明';

  @override
  String get noPinsYet => 'まだピンは追加されていません。';

  @override
  String get noMapYet => '世界地図はまだアップロードされていません。';

  @override
  String get tapToAddPin => '地図をタップしてピンを追加します';

  @override
  String get authorControls => '作成者のコントロール';

  @override
  String get visibilitySettings => '可視性の設定';

  @override
  String get hideItem => '隠れる';

  @override
  String get showItem => '見せる';

  @override
  String get spoilerProtection => 'スポイラー保護';

  @override
  String get visibleAfterChapter => '章の後に表示されます';

  @override
  String get worldStats => '世界の統計';

  @override
  String get hiddenItems => '隠しアイテム';

  @override
  String get visibleItems => '表示可能なアイテム';

  @override
  String get exploreWorld => '世界を探検する';

  @override
  String get worldBuilding => 'ワールドビルディング';

  @override
  String get noContentYet => 'まだコンテンツは追加されていません。';

  @override
  String get writeToCreateStory => '物語を作るために書く';

  @override
  String get recordToCreateStory => 'ストーリーを作成するために記録する';

  @override
  String get voiceNoteManagementDesc => 'あなたのストーリーには音声メモが添付されています。何をしたいですか?';

  @override
  String get draftAutoLoaded => 'ドラフトの自動ロード';

  @override
  String get draftFound => 'ドラフトが見つかりました';

  @override
  String get draftRestoreQuestion => '未保存の下書きがあります。ロードしますか?';

  @override
  String get noDelete => 'いいえ、削除します';

  @override
  String get yesLoad => 'はい、ロードします';

  @override
  String get selectHint => '選択してください...';

  @override
  String get currentMembers => '現在のメンバー';

  @override
  String get charactersCount => 'count 文字';

  @override
  String get wordCountLabel => 'count 言葉';

  @override
  String get overview => '概要';

  @override
  String get analytics => '分析';

  @override
  String get quickLook => 'クイックルック';

  @override
  String get likesNoun => 'いいね！';

  @override
  String get commentsNoun => 'コメント';

  @override
  String get libraryNoun => '図書館';

  @override
  String get authorNoteTab => '著者のメモ';

  @override
  String get storyTip => 'ストーリーのヒント';

  @override
  String get dashboardAuthorNoteDesc =>
      'カバー画像が高画質であることを確認してください。魅力的な表紙をクリックする読者の数は 40% 増加します。';

  @override
  String get formatInteractive => 'インタラクティブなストーリー';

  @override
  String get formatStandard => '標準';

  @override
  String get interactiveStoryDesc =>
      '読者の選択に基づいて、分岐するパスと異なる結末を備えたインタラクティブなフィクションを作成します。';

  @override
  String get standardStoryDesc => '章ごとに書かれた伝統的なリニアな読書体験。';

  @override
  String get nodes => 'ノード';

  @override
  String get roadmap => 'ロードマップ';

  @override
  String get howToWriteInteractive => 'インタラクティブなストーリーを書くには?';

  @override
  String get howToWriteStep1Title => '開始ノードの作成';

  @override
  String get howToWriteStep1Desc => '';

  @override
  String get howToWriteStep2Title => 'ストーリーテキストを書く';

  @override
  String get howToWriteStep2Desc => '';

  @override
  String get howToWriteStep3Title => '決定オプションの追加';

  @override
  String get howToWriteStep3Desc => 'リーダー用に「左に進む」、「右に進む」などのボタンを追加します。';

  @override
  String get howToWriteStep4Title => 'ノードをリンクする';

  @override
  String get howToWriteStep4Desc => '各決定がどのノードにつながるかを選択します。';

  @override
  String get howToWriteStep5Title => 'エンドポイントの設定';

  @override
  String get howToWriteStep5Desc => 'ストーリーが終了するノードを「エンドポイント」としてマークします。';

  @override
  String get gotItClose => '分かった、閉じて';

  @override
  String get totalNodes => '総ノード数';

  @override
  String get endPoints => 'エンドポイント';

  @override
  String get noChoiceNodes => '選択肢はありません';

  @override
  String get unlinkedOptions => 'リンクされていない';

  @override
  String get fullyLinked => '完全にリンクされています';

  @override
  String get missingLink => 'ミッシングリンク';

  @override
  String get noOptions => 'オプションなし';

  @override
  String get endNode => 'エンドノード';

  @override
  String get unlinked => 'リンクされていない';

  @override
  String get notSet => '未設定';

  @override
  String nodeOptions(int count) {
    return 'オプション: $count';
  }

  @override
  String get deleteNodeWarning => 'このノードとそのリンクされたオプションを削除してもよろしいですか?';

  @override
  String get treeStartNode => '開始ノード';

  @override
  String get treeNormalNode => '通常のノード';

  @override
  String get treeEndNode => 'エンドノード';

  @override
  String get treeWarning => '欠落/エラー';

  @override
  String routeTo(String target) {
    return 'ターゲット: $target';
  }

  @override
  String get nodeEditor => 'ノードエディタ';

  @override
  String get addNode => '新しいノードの追加';

  @override
  String get editNode => 'ノードの編集';

  @override
  String get nodeTitle => 'ノードタイトル';

  @override
  String get nodeContent => 'ストーリーの内容';

  @override
  String get nodeTitleHint => '例: 暗い森';

  @override
  String get nodeContentHint => '物語のこの部分では何が起こるのでしょうか?場面を説明すると…';

  @override
  String get nodeIsEnd => 'ここがエンドポイントなのか？';

  @override
  String get nodeIsEndDesc => '選択した場合、選択肢は表示されず、ストーリーはここで終了します。';

  @override
  String get options => 'オプション';

  @override
  String get addOption => 'オプションの追加';

  @override
  String get optionTextHint => '例：森の奥へ行く';

  @override
  String get targetNodeNotSet => 'ターゲットノードが設定されていません';

  @override
  String targetNodeSet(String target) {
    return 'ターゲット: $target';
  }

  @override
  String get selectTargetNode => 'ターゲットノードの選択';

  @override
  String get nodeStartStart => '最初からやり直す';

  @override
  String nodeTransitions(int count) {
    return 'ステップ$count';
  }

  @override
  String get decisionRequired => '決定が必要:';

  @override
  String get noOptionForReader => 'ここではリーダー用のオプションは追加されません。';

  @override
  String get optionNotLinked => 'このオプションはまだどのノードにもリンクされていません。';

  @override
  String get storyEnd => '終わり';

  @override
  String storyEndSteps(int count) {
    return '$count ステップでこのエンディングに到達しました!';
  }

  @override
  String get storyEndChoices => 'あなたの選択がこの結末につながりました。';

  @override
  String get playAgainDiff => '別の選択肢でもう一度プレイしてください';

  @override
  String get badgeInteractive => '相互の作用';

  @override
  String get badgeDuet => 'デュエット';

  @override
  String get badgeAudioBook => 'オーディオブック';

  @override
  String get likeLoginRequired => 'いいねするにはログインする必要があります。';

  @override
  String get giftLoginRequired => 'ギフトを送るにはログインする必要があります。';

  @override
  String giftSentSuccess(int amount) {
    return '$amount 作者にコインを送りました!ありがとうございます🎉';
  }

  @override
  String giftSentError(String error) {
    return 'ギフトの送信に失敗しました: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'エラーが発生しました: $error';
  }

  @override
  String get targetNodeNotFound => 'ターゲットノードが見つかりません。';

  @override
  String get noDataFound => 'データが見つかりませんでした。';

  @override
  String get goBack => '戻る';

  @override
  String welcomeUser(String name) {
    return 'ようこそ、$name';
  }

  @override
  String get writeJourneyReady => '著者としての活動において、今日何ができるでしょうか?';

  @override
  String get coAuthors => '共著者';

  @override
  String get addCoAuthor => '追加';

  @override
  String get noCoAuthorsYet => 'まだ共著者はいません。';

  @override
  String get searchUserHint => 'ユーザー名で検索...';

  @override
  String get coAuthorInviteTitle => '共著者への招待';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => '名前のない物語';

  @override
  String get anonymousWriter => '作家';

  @override
  String currentlyEditing(String name) {
    return '現在編集中: $name';
  }

  @override
  String get unnamedCoAuthor => '共著者';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Codex Originals については、少なくとも 3 章を無料のままにすることをお勧めします。読者が最初の章を気に入ったら、残りのストーリーも購入したくなるでしょう。';

  @override
  String get swipeUpForNextCody => '上にスワイプして次のコーディを表示します';

  @override
  String get featuresSection => '特徴';

  @override
  String get codexWrapped => 'コーデックスラップ';

  @override
  String get codexWrappedDesc => '年間読書の要約';

  @override
  String get readingChallenges => '読書の課題';

  @override
  String get readingChallengesDesc => '読書の目標を設定する';

  @override
  String get writingStreak => '連続書き込み';

  @override
  String get writingStreakDesc => '毎日の執筆習慣を追跡する';

  @override
  String get bookClubs => '読書クラブ';

  @override
  String get bookClubsDesc => '一緒に読んで話し合う';

  @override
  String get writingMarathon => 'ライティングマラソン';

  @override
  String get writingMarathonDesc => 'NaNoWriMo スタイルのイベント';

  @override
  String get wrappedLoading => 'あなたの一年を総括すると…';

  @override
  String get wrappedNoData => 'まだ十分なデータがありません';

  @override
  String get wrappedNoDataDesc => '読み書きを続けて、Codex Wrapped のロックを解除してください!';

  @override
  String get wrappedSwipe => 'スワイプ';

  @override
  String wrappedYourYear(int year) {
    return '$year はあなたの年でした!';
  }

  @override
  String get wrappedStoriesRead => '読んだ物語';

  @override
  String get wrappedTopGenre => 'トップジャンル';

  @override
  String get wrappedTopGenreDesc => 'あなたの心を盗んだジャンル';

  @override
  String get wrappedReadingTime => '合計読書時間';

  @override
  String get wrappedReadingTimeDesc => '物語に没頭するのに何時間も費やした';

  @override
  String get wrappedWordsRead => 'ワードマラソン';

  @override
  String get wrappedWordsReadDesc => '読まれた言葉';

  @override
  String get wrappedWriterSoul => '作家の魂';

  @override
  String get wrappedWriterSoulDesc => '書かれた言葉';

  @override
  String wrappedPercentile(int percentile) {
    return 'あなたは上位 $percentile% に入っています!';
  }

  @override
  String get wrappedPercentileDesc => 'コーデックス読者の間で';

  @override
  String get wrappedLongestStreak => '最長連続記録';

  @override
  String get wrappedLongestStreakDesc => '連日の執筆 — 素晴らしい！';

  @override
  String get quizTitle => 'あなたはどのキャラクターですか?';

  @override
  String get quizDesc => '性格クイズに挑戦してみよう！';

  @override
  String get quizYouAre => 'あなたは...';

  @override
  String quizShareText(String name) {
    return '$name を受け取りました!あなたはどのキャラクターですか？ #コーデックス';
  }

  @override
  String get quizChatBtn => 'チャット';

  @override
  String get quoteStudioTitle => '引用カード';

  @override
  String get quoteStudioShareBtn => '共有';

  @override
  String get quoteCardTitle => '引用カード';

  @override
  String get quoteShare => '共有';

  @override
  String get challengesTitle => '読書の課題';

  @override
  String get challengesEmpty => 'まだ目標は設定されていません';

  @override
  String get challengesEmptyDesc => '読書目標を設定してモチベーションを高めましょう！';

  @override
  String get challengesAddGoal => '目標を追加';

  @override
  String get challengesPickGoal => '目標を選ぶ';

  @override
  String get challengesSetTarget => '目標を設定する';

  @override
  String challengesGoalSet(int target) {
    return '設定された目標: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year 読書の目標';
  }

  @override
  String get challengeGenreExplorer => 'ジャンルエクスプローラー';

  @override
  String get challengeNewAuthors => '新しい著者の発見';

  @override
  String get challengeReadingMarathon => '読書マラソン';

  @override
  String get challengeChapterHunter => 'ハンター章';

  @override
  String get streakTitle => '連続書き込み';

  @override
  String get streakDaysInRow => '連日';

  @override
  String streakLongest(int days) {
    return '最長: $days 日';
  }

  @override
  String get streakCalendar => 'カレンダーを書く';

  @override
  String get streakDailyGoal => '毎日の目標';

  @override
  String get streakRecordStreak => '連続記録';

  @override
  String get streakFreezing => 'ストリークが凍ってます！';

  @override
  String get streakFreezingDesc => '今日は書いていませんね。 10 コインを獲得して連続記録を取り戻しましょう!';

  @override
  String get streakRescue => 'レスキュー';

  @override
  String get streakRescued => 'ストリーク救出！ 🔥';

  @override
  String get streakNotEnoughCoins => 'コインが足りません';

  @override
  String get streakLessLabel => '少ない';

  @override
  String get streakMoreLabel => 'もっと';

  @override
  String get streakWords => '言葉';

  @override
  String get bookClubTitle => '読書クラブ';

  @override
  String get bookClubDiscover => '発見する';

  @override
  String get bookClubMine => '私のクラブ';

  @override
  String get bookClubCreate => 'クラブを作成する';

  @override
  String get bookClubJoin => '参加する';

  @override
  String get bookClubJoined => 'クラブに入会しました！ 🎉';

  @override
  String get bookClubCreated => 'クラブができました！ 🎉';

  @override
  String get bookClubNoClubs => 'まだクラブはありません。最初のものを作成してください!';

  @override
  String get bookClubNoJoined => 'まだどのクラブにも参加していません';

  @override
  String get bookClubName => 'クラブ名';

  @override
  String get bookClubDescription => '説明';

  @override
  String get bookClubStoryId => 'ストーリーID (オプション)';

  @override
  String bookClubMembers(int count) {
    return '$count メンバー';
  }

  @override
  String get liveReadingTitle => 'ライブリーディング';

  @override
  String get liveLabel => 'ライブ';

  @override
  String get liveListeners => 'リスナー';

  @override
  String get liveYouAreReading => 'あなたは読んでいます';

  @override
  String get liveYouAreListening => 'リスニング';

  @override
  String get liveReading => 'あなたは読んでいます';

  @override
  String get liveListening => 'リスニング';

  @override
  String get liveWriteMsg => 'メッセージを書いてください...';

  @override
  String get liveChatHint => 'メッセージを入力してください...';

  @override
  String get liveSessionEnded => 'セッションが終了しました';

  @override
  String get betaReaderTitle => 'ベータ版の読者を選択してください';

  @override
  String get betaReaderInfo =>
      '選択された読者は、公開前にその章を読んでコメントすることができます。最大5人まで選択できます。';

  @override
  String betaReaderSend(int count) {
    return '送信 ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count ベータ版読者に送信します。 📬';
  }

  @override
  String get betaReaderNoFollowers => 'フォロワーが見つかりませんでした';

  @override
  String get betaInviteTitle => '📝 ベータ版の読書への招待';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => 'ライティングマラソン';

  @override
  String get marathonStyle => 'NaNoWriMo スタイル';

  @override
  String get marathonActiveEvents => 'アクティブなイベント';

  @override
  String get marathonLeaderboard => '🏆リーダーボード';

  @override
  String get marathonNoEvents => '現在アクティブなイベントはありません';

  @override
  String get marathonComingSoon => '11月からは大マラソンが始まります！';

  @override
  String get marathonJoin => '参加する';

  @override
  String marathonTargetWords(int target) {
    return 'ターゲット: $target ワード';
  }

  @override
  String get marathonJoined => 'マラソンに参加しました！ ✍️';

  @override
  String get marathonWords => '言葉';

  @override
  String marathonTarget(int count) {
    return 'ターゲット: $count ワード';
  }

  @override
  String marathonWordCount(int count) {
    return '$count 単語';
  }

  @override
  String get giftChapterTitle => '🎁エピソードプレゼント！';

  @override
  String get giftChapterPrice => '5コインの場合';

  @override
  String get giftSearchUser => 'ユーザーを検索...';

  @override
  String get giftSendBtn => '🎁を送信';

  @override
  String get giftNotEnoughCoins => 'コインが足りません';

  @override
  String get giftAlreadyOwned => 'このユーザーはすでにこの章を所有しています';

  @override
  String get giftNotifTitle => '🎁 チャプターギフト！';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => '音声コメント';

  @override
  String get audioCommentsRecord => '記録';

  @override
  String get audioCommentsStop => '停止';

  @override
  String get audioCommentsEmpty => '音声コメントはまだありません。最初になろう！ 🎙️';

  @override
  String get audioCommentAdded => '音声コメント追加しました！';

  @override
  String get spoilerLabel => '⚠️ ネタバレ — タップして表示します';

  @override
  String purchaseBuyAll(int price) {
    return 'すべて購入 ($price コイン)';
  }

  @override
  String get purchaseBuyAllDesc => 'すべての章を一度にロック解除する';

  @override
  String get purchaseBuyAllTitle => 'すべての章を購入する';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price コインですべての章のロックを解除しますか? (20%割引!)';
  }

  @override
  String get purchaseBuyBtn => '買う';

  @override
  String get purchaseSuccess => '全チャプターがアンロックされました！ 🎉';

  @override
  String get pdfExportTitle => 'PDFとしてダウンロード';

  @override
  String get pdfExportDesc => 'オフラインでストーリーを読む';

  @override
  String get pdfGenerating => 'PDF を生成しています...';

  @override
  String get pdfGenerateError => 'PDFを生成できませんでした';

  @override
  String get voiceMappingTitle => '音声マッピング';

  @override
  String get voiceMappingSave => '保存';

  @override
  String get voiceMappingInfo =>
      'キャラクターごとに異なるボイスを選択します。 TTS の読み上げ中、ダイアログはマッピングされた音声で読み上げられます。';

  @override
  String get voiceMappingSaved => '音声マッピングが保存されました! 🎙️';

  @override
  String get voiceMappingNarrator => 'ナレーター';

  @override
  String get fanficLabel => 'ファンフィクション';

  @override
  String get fanficOriginalStory => 'オリジナルストーリー';

  @override
  String get fanficBadge => 'ファンフィクション';

  @override
  String get fanficCreateLabel => 'これはファンフィクションですか？';

  @override
  String get fanficSelectOriginal => '元のストーリーを選択してください';

  @override
  String get storyViews => 'ビュー';

  @override
  String get storyLikes => 'いいね！';

  @override
  String get storyStatus => '状態';

  @override
  String get storyCompleted => '完了';

  @override
  String get storyOngoing => '進行中';

  @override
  String get storyCopyright => '著作権';

  @override
  String get storyAllRightsReserved => '無断転載を禁じます';

  @override
  String get storyTargetAudience => '対象者';

  @override
  String get storyGeneral => '一般的な';

  @override
  String storyChapter(int num) {
    return '$num章';
  }

  @override
  String get settingsLibrary => '図書館';

  @override
  String get editorPicksManagement => '編集者のおすすめ管理';

  @override
  String get editorPicksAddList => 'リストの追加';

  @override
  String get editorPicksCreateNew => '新規作成';

  @override
  String get editorPicksShowOnHome => 'ホームで表示';

  @override
  String get editorPicksShowOnHomeSubtitle => 'この機能がオフの場合、ピックはホームページに表示されません。';

  @override
  String get editorPicksNoneYet => '編集者のおすすめはまだありません';

  @override
  String get editorPicksGetStarted => '「リストを追加」または「新規作成」から始めましょう';

  @override
  String get editorPicksUntitled => '無題';

  @override
  String get editorPicksUnknown => '未知';

  @override
  String editorPicksStoryCount(int count) {
    return '$count のストーリー';
  }

  @override
  String get editorPicksDeactivate => '非アクティブ化';

  @override
  String get editorPicksActivate => '活性化';

  @override
  String get editorPicksChangePriority => '優先度の変更';

  @override
  String get editorPicksEdit => '編集';

  @override
  String get editorPicksDeleteLabel => '消去';

  @override
  String get editorPicksPriorityHint => '優先度（高い＝上）';

  @override
  String get editorPicksCancel => 'キャンセル';

  @override
  String get editorPicksSave => '保存';

  @override
  String get editorPicksDeleteTitle => 'ピックの削除';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '「$title」は削除されます。本気ですか？';
  }

  @override
  String get editorPicksDeleteButton => '消去';

  @override
  String get editorPicksImportPublicLists => 'パブリックリストをインポートする';

  @override
  String get editorPicksNoPublicLists => '公開図書リストが見つかりませんでした';

  @override
  String get editorPicksUnnamed => '無名';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '「$title」が編集者のおすすめに追加されました！';
  }

  @override
  String get editorPicksDefaultCurator => 'コーデックス編集者';

  @override
  String get editorPicksNewPickTitle => '新しい編集者のおすすめ';

  @override
  String get editorPicksTitleLabel => 'タイトル';

  @override
  String get editorPicksTitleHint => '雨の日のために…';

  @override
  String get editorPicksCuratorLabel => '編集者名';

  @override
  String get editorPicksCoverUrlLabel => 'カバー URL (オプション)';

  @override
  String get editorPicksTagsLabel => 'タグ (カンマ区切り)';

  @override
  String get editorPicksTagsHint => 'ロマンチック、冒険';

  @override
  String get editorPicksCreateButton => '作成する';

  @override
  String get editorPicksCreatedSuccess => '新しいピックが作成されました!';

  @override
  String get editorPicksEditTitle => '選択の編集';

  @override
  String get editorPicksCoverUrlShort => '表紙のURL';

  @override
  String get editorPicksTagsShortLabel => 'タグ (カンマ)';

  @override
  String get editorPicksUpdateButton => 'アップデート';

  @override
  String get editorPicksSectionTitle => '編集者のおすすめ';

  @override
  String get storyDnaTitle => 'あなたのストーリーの DNA';

  @override
  String get storyDnaSubtitle => 'あなたの読書習慣';

  @override
  String get writerStories => 'ストーリー';

  @override
  String get writerReads => '読み取り';

  @override
  String get writerFollowers => 'フォロワー';

  @override
  String get searchInStories => 'ストーリー内を検索...';

  @override
  String get collaboratorsTab => '協力者';

  @override
  String get quickActions => 'クイックアクション';

  @override
  String get previewAction => 'プレビュー';

  @override
  String get finishAction => '仕上げる';

  @override
  String get continueAction => '続く';

  @override
  String get mapTab => '地図';

  @override
  String get relationsTab => '関係';

  @override
  String get detailedAnalysis => '詳細な分析';

  @override
  String get analyticsSubtitle => 'ストーリーのパフォーマンスと視聴者を発見します。';

  @override
  String get editMetadata => 'メタデータの編集';

  @override
  String get markAsCompleted => '完了としてマークする';

  @override
  String get markAsOngoing => '進行中としてマークする';

  @override
  String get dangerZone => '危険地帯';

  @override
  String get deleteStoryPermanently => 'ストーリーを完全に削除する';

  @override
  String get globalRanking => 'グローバルランキング';

  @override
  String get newAudioChapterTitle => '新しいオーディオチャプター';

  @override
  String get untitledStory => '無題';

  @override
  String get anAuthor => '著者';

  @override
  String get tapToContinue => 'タップして続行します';

  @override
  String get deleteDraft => '下書きの削除';

  @override
  String get deleteDraftConfirm => 'この下書きを完全に削除してもよろしいですか?';

  @override
  String get deleteAction => '消去';

  @override
  String get analysisTab => '分析';

  @override
  String get notEnoughChaptersForAnalysis => '分析するには章が足りません。';

  @override
  String get engagementScore => 'エンゲージメントスコア';

  @override
  String get readingConsistency => '読み取りの一貫性';

  @override
  String get chapterTransitionRate => '章移行率 (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'サブスクリプションの管理';

  @override
  String get mySubscribers => '私の購読者';

  @override
  String get mySubscribersDesc => '購読者を表示する';

  @override
  String get appearance => '外観';

  @override
  String get mySubscriptionsTitle => '私の定期購入';

  @override
  String get webVersionBeta => 'ウェブ版（ベータ版）';

  @override
  String get webServer => 'ウェブサーバー';

  @override
  String webServerRunning(String url) {
    return '実行中: $url';
  }

  @override
  String get webServerDesc => 'デスクトップブラウザからストーリーを書く';

  @override
  String get addressCopied => 'アドレスがクリップボードにコピーされました!';

  @override
  String get webVersionTitle => 'コーデックス Web バージョン';

  @override
  String get betaLabel => 'ベータ';

  @override
  String get webVersionDesc =>
      'Codex Web バージョンは現在ベータ版であり、鋭意開発中です。この機能は、アプリを使用している著者のみが利用できます。';

  @override
  String get whyWebVersion => 'なぜウェブ版なのか?';

  @override
  String get webFeature1 =>
      '大画面で快適に執筆 — デスクトップのワイド画面とフルキーボードを使用すると、ストーリーをより効率的に書くことができます。';

  @override
  String get webFeature2 => '即時同期 — 携帯電話や Web に書いた内容はすべて、他のプラットフォームに即座に表示されます。';

  @override
  String get webFeature3 => '';

  @override
  String get connectionInfo => '接続情報';

  @override
  String get connectionDesc =>
      'コンピュータのブラウザで上記のアドレスを開きます。携帯電話とコンピュータは同じ Wi-Fi ネットワーク上にある必要があります。';

  @override
  String get betaWarning =>
      'ベータ期間中は一部の機能が制限されたり、予期しないエラーが発生したりする場合があります。 13 の異なる言語をサポートしていますが、翻訳が不足している可能性があります。あなたのフィードバックは私たちにとって非常に貴重です。';

  @override
  String get okButton => 'わかりました';

  @override
  String get themeTitle => 'テーマ';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => '暗い';

  @override
  String get themeSystem => 'システム';

  @override
  String get chooseTheme => 'テーマを選択してください';

  @override
  String get followDeviceSetting => 'デバイス設定に従ってください';

  @override
  String get brightTheme => '明るいテーマ';

  @override
  String get darkThemeDesc => 'ダークテーマ';

  @override
  String get wrappedTotalReadTime => '合計読み取り時間';

  @override
  String get wrappedReadHoursDesc => '何時間も物語に没頭した';

  @override
  String get wrappedWordMarathon => 'ワードマラソン';

  @override
  String get wrappedAuthorSoul => '著者の魂';

  @override
  String get wrappedWordsWrittenDesc => '書かれた言葉';

  @override
  String wrappedTopPercentile(int percentile) {
    return '上位$percentile%';
  }

  @override
  String get wrappedAmongReaders => 'コーデックス読者の間で';

  @override
  String wrappedStreakDays(int days) {
    return '$days days';
  }

  @override
  String get wrappedStreakDesc => '続けて書いた — すごい！';

  @override
  String get wrappedKeepExploring => '探索を続けてください！';

  @override
  String get challengeYearlyBooksDesc => '今年は何話読むでしょうか？';

  @override
  String get challengeMonthlyGenres => 'ジャンルエクスプローラー';

  @override
  String get challengeMonthlyGenresDesc => '今月はさまざまなジャンルの物語を読んでください';

  @override
  String get challengeNewAuthorsDesc => '今年の新しい作家を発見';

  @override
  String get challengeReadingHours => '読書マラソン';

  @override
  String get challengeReadingHoursDesc => '今年は何時間本を読みますか？';

  @override
  String get challengeChaptersRead => 'ハンター章';

  @override
  String get challengeChaptersReadDesc => '今年は何章終わるでしょうか？';

  @override
  String get challengeTypeTitle1 => '年間読書目標';

  @override
  String get challengeTypeTitle2 => 'ジャンルエクスプローラー';

  @override
  String get challengeTypeTitle3 => '新しい著者の発見';

  @override
  String get challengeTypeTitle4 => '読書マラソン';

  @override
  String get challengeTypeTitle5 => 'ハンター章';

  @override
  String get challengeTypeDesc1 => '物語を読む';

  @override
  String get challengeTypeDesc2 => 'さまざまなジャンルを発見する';

  @override
  String get challengeTypeDesc3 => '新しい作家を発見する';

  @override
  String get challengeTypeDesc4 => '読書時間';

  @override
  String get challengeTypeDesc5 => '章を終える';

  @override
  String get bookClubNotStarted => 'まだ始まっていない';

  @override
  String get bookClubDefaultName => 'ブッククラブ';

  @override
  String get bookClubWeek1 => '1週目';

  @override
  String get challengeDefault => 'チャレンジ';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'タイピング...';

  @override
  String get startChatConversation => '最初のメッセージを送信して会話を開始します。';

  @override
  String get chatBubblePost => '役職';

  @override
  String get chatBubblePostNotFound => '投稿が見つかりません';

  @override
  String get chatBubbleAnonymous => '匿名';

  @override
  String get chatBubbleStory => '話';

  @override
  String get chatBubbleRead => '読む';

  @override
  String get errorLoadingContent => 'コンテンツの読み込み中にエラーが発生しました。';

  @override
  String get newLikeTitle => '新しいいいね!';

  @override
  String chapterWithNumber(int number) {
    return '$number章';
  }

  @override
  String get nextChapter => '次の章';

  @override
  String get prevChapter => '前の章';

  @override
  String get shareSelectedText => '選択したテキストを共有する';

  @override
  String get selectTextFirst => '最初にテキストを選択してください';

  @override
  String get shareAsDiscussionDescription => 'ディスカッションで投稿として共有する';

  @override
  String get shareStoryToFriendDescription => 'ストーリーをメッセージとして送信する';

  @override
  String get selectTextToShare => '共有するテキストを選択してください';

  @override
  String get autoArrange => '自動配置';

  @override
  String get factionPowerInfluence => 'パワーと影響力の値';

  @override
  String get factionPower => '力';

  @override
  String get factionInfluence => '影響';

  @override
  String get factionLeader => '派閥リーダー';

  @override
  String get factionLeaderRole => 'リーダー';

  @override
  String get factionNoLeaderSelected => 'リーダーが選択されていません';

  @override
  String get factionNoLeader => 'リーダーがいない';

  @override
  String get factionNoMembers => 'この派閥にはまだメンバーがいません。';

  @override
  String factionPowerPercent(String value) {
    return '派閥勢力: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return '影響: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'リーダー: $name';
  }

  @override
  String get factionPowerLabel => '力';

  @override
  String get factionInfluenceLabel => '影響';

  @override
  String get timelineDateLabel => '日付/時刻';

  @override
  String get mapLoadError => 'マップをロードできませんでした (CORS / ネットワーク)';

  @override
  String get mapCartographyPanel => '製図パネル';

  @override
  String get mapAllLocations => 'すべての場所';

  @override
  String get mapNoLocationsFound => '場所が見つかりませんでした。';

  @override
  String get mapPinLocationType => '場所の種類';

  @override
  String get mapPinDefault => '基準点';

  @override
  String get mapPinCastle => '城・要塞';

  @override
  String get mapPinCity => '都市/集落';

  @override
  String get mapPinForest => '森林・地域';

  @override
  String get mapPinDungeon => 'ダンジョン/地下室';

  @override
  String get mapPinTemple => '寺院・神域';

  @override
  String get relationTreeView => '家系図';

  @override
  String get relationNetworkView => '関係ネットワーク';

  @override
  String generationLevel(int level) {
    return '世代$level';
  }

  @override
  String get spouse => '配偶者';

  @override
  String get siblings => '兄弟';

  @override
  String get descendants => '子孫';

  @override
  String get ancestors => '祖先';

  @override
  String get familyTreeTab => '家系図';

  @override
  String get moreFamilyTrees => 'もっと';

  @override
  String get createFamilyTree => '家系図の作成';

  @override
  String get familyTreeName => '苗字';

  @override
  String get familyTreeNameHint => '例えばクローリー一家';

  @override
  String get addFamilyMember => 'メンバーを追加';

  @override
  String get editFamilyMember => 'メンバーの編集';

  @override
  String get memberName => '名前';

  @override
  String get memberNameHint => '人の名前を入力してください';

  @override
  String get relatedTo => '関連するもの';

  @override
  String get relationLabelTitle => '関係';

  @override
  String get relationLabelHint => '例えば息子、娘、配偶者、孫…';

  @override
  String get familyFounder => 'ファミリー創設者';

  @override
  String get noFamilyTreesYet => '家系図はまだ作成されていません。';

  @override
  String get noMembersYet => 'このツリーにはまだメンバーがいません。\nまず創設者を追加します。';

  @override
  String get deleteFamilyTree => '家系図の削除';

  @override
  String get deleteMember => 'メンバーの削除';

  @override
  String get familyTreeDeleteConfirm => 'この家系図とそのすべてのメンバーを削除してもよろしいですか?';

  @override
  String get memberDeleteConfirm => 'このメンバーを削除してもよろしいですか?';

  @override
  String get familyTreeCreated => '家系図が作成されました。';

  @override
  String get selectNone => 'なし (ルート祖先)';

  @override
  String get founderLabel => '創設者';

  @override
  String get swipeUpDiscover => '上にスワイプして見つけてください';

  @override
  String get postSaved => '投稿が保存されました!';

  @override
  String get postUnsaved => '投稿が保存から削除されました。';

  @override
  String dailySwipesRemaining(int count) {
    return '毎日の左スワイプ数: $count';
  }

  @override
  String get matchEveryone => 'みんな';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => '小説の趣味を共有する ✍️';

  @override
  String get authorCompatibility => '作者の互換性✨';

  @override
  String get itsAMatch => 'マッチだよ！ 🎉';

  @override
  String get icebreakerPrompt =>
      'アイスブレーカー: 彼らに尋ねてください:\n「書くときに最もインスピレーションを受けるものは何ですか?」 ✍️';

  @override
  String get addBook => '本を追加';

  @override
  String get matchProfilePreviewReason => 'プロフィールプレビュー✨';

  @override
  String get profileDefaultName => '名前';

  @override
  String get genrePsychology => '心理学';

  @override
  String get genrePersonalGrowth => '個人の成長';

  @override
  String get focusModeTitle => '集中モード（ポモドーロ）';

  @override
  String get focusModeTooltip => '集中モード（ポモドーロ）';

  @override
  String get focusModeDescription => '読書時間を設定して集中しましょう。時間終了時に25 XPが獲得できます！';

  @override
  String get focusModeComplete => '集中モードを正常に完了しました！25 XPを獲得しました。';

  @override
  String get focusModeCongrats => 'おめでとうございます！';

  @override
  String get focusModeClose => '閉じる';

  @override
  String get focusModePause => '一時停止';

  @override
  String get focusModeResume => '再開';

  @override
  String get focusModeStop => '終了';

  @override
  String get focusModeTestLabel => '10秒（テストモード）';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get messagesTab => 'メッセージ';

  @override
  String get newDiscussion => '新しい議論';

  @override
  String get filters => 'フィルター';

  @override
  String get allPosts => 'すべての投稿';

  @override
  String get popularTopics => '人気のトピック';

  @override
  String get myPosts => '私の投稿';

  @override
  String get communityFeed => 'コミュニティフィード';

  @override
  String get searchDiscussionsHint => 'ディスカッションを検索...';

  @override
  String get popupAnnouncements => 'ポップアップのお知らせ';

  @override
  String get popupAnnouncementsDesc =>
      'アプリや Web の起動時にユーザーに表示されるカスタムのお知らせポップアップを管理します。';

  @override
  String get newPopupAnnouncement => '新しいポップアップのお知らせ';

  @override
  String get editPopupAnnouncement => 'お知らせの編集';

  @override
  String get popupTitle => 'お知らせタイトル';

  @override
  String get popupMessage => 'お知らせメッセージ';

  @override
  String get popupImageUrl => 'バナー画像のURL（オプション）';

  @override
  String get popupButtonText => 'ボタンのテキスト';

  @override
  String get popupActionUrl => 'アクションリンク (URL - オプション)';

  @override
  String get popupActiveDays => '表示時間';

  @override
  String get popupPlatform => 'ターゲットプラットフォーム';

  @override
  String get popupAllPlatforms => 'すべてのプラットフォーム';

  @override
  String get popupOnlyMobile => 'モバイルのみ';

  @override
  String get popupOnlyWeb => 'ウェブのみ';

  @override
  String get popupPublishNow => '今すぐ公開';

  @override
  String get popupAutoTranslateAll => 'すべての言語に翻訳';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 か国語への自動翻訳に成功しました!タブを確認して確認してください。';

  @override
  String get popupPreview => 'プレビュー';

  @override
  String get popupPreviewMode => 'プレビュー モード (管理者テスト)';

  @override
  String get popupStatistics => '統計';

  @override
  String get popupViews => 'ビュー';

  @override
  String get popupClicks => 'クリック数';

  @override
  String get popupCtr => 'クリックスルー率 (CTR)';

  @override
  String get popupRemainingDays => '残りの持続時間';

  @override
  String get popupUnlimited => '無制限 / 無期限';

  @override
  String get popupResetStats => '統計のリセット';

  @override
  String get popupDeleteConfirm => 'このお知らせを削除してもよろしいですか?';

  @override
  String get popupResetStatsConfirm => '統計カウンターをリセットしてもよろしいですか?';

  @override
  String get popupNoAnnouncements => '';

  @override
  String get popupInspectNow => '今すぐ検査してください';

  @override
  String get subscriptionMobileOnlyNotice =>
      '著者を購読してプレミアム コンテンツにアクセスするには、Codex モバイル アプリを使用してください。';

  @override
  String get subscriptionRequiredNotice =>
      'サブスクリプションの申請は承認されていないか、アクティブではありません。';

  @override
  String get directMessages => 'ダイレクトメッセージ';

  @override
  String get selectChatToStart => 'リストから会話を選択してチャットを開始します。';

  @override
  String get searchChats => 'チャットまたはユーザーを検索...';

  @override
  String get typeYourMessage => 'メッセージを入力してください...';

  @override
  String get onlineNow => 'オンライン';

  @override
  String get adminPortal => 'コーデックス管理ポータル';

  @override
  String get adminPortalSubtitle => '完全なシステム、コンテンツ、およびユーザー管理センター';

  @override
  String get creativeCommons => 'クリエイティブ・コモンズ (表示)';

  @override
  String get hikayeyiSil => 'ストーリーの削除';

  @override
  String get kullanicilarinCihazDilineGore =>
      'ユーザーのデバイスの言語に応じて、絵文字の花の通知を送信します。';

  @override
  String get profilBasariylaTamamlandi => 'プロフィールが無事完成しました！';

  @override
  String get yetkisizErisim => '⛔ 不正アクセス';

  @override
  String get yeniHikayeBaslat => '新しいストーリーを始める';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'プロフィールの上部に表示される大きな画像。推奨: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi => '✅ カウントユーザーに通知が送信されました!';

  @override
  String get buHikayeYetiskinIcerik => 'この物語にはアダルトコンテンツが含まれています。';

  @override
  String get gider => '行きます';

  @override
  String get dugumKaydedildi => 'ノードが保存されます。';

  @override
  String get str1Bolum => '1話';

  @override
  String get yeniBolumYaz => '新しい章を書く';

  @override
  String get hikayeYayinlansinMi => 'ストーリーを公開しますか?';

  @override
  String get kanalBulunamadi => 'チャンネルが見つかりません。';

  @override
  String get str7Gun1Hafta => '7日間(1週間)';

  @override
  String get hataNexterror => 'エラー: next.error';

  @override
  String get paraKazanmaSatinAlma => 'お金を稼ぐ、買う、そして責任';

  @override
  String get istatistiklerSifirlandi => '統計がリセットされました。';

  @override
  String get henuzYorumYoknilkYorumu => 'コメントはまだありません。\\n最初にコメントしてください。';

  @override
  String get ellerSerbestAkilliKaydirma => 'ハンズフリーのスマートスクロール';

  @override
  String get bolumBasligiYazin => 'セクションのタイトルを書いてください...';

  @override
  String get hikayeyiSil1 => 'ストーリーを削除';

  @override
  String get bosBolumEkle => '空のセクションを追加';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      '自分のストーリーにギフトを送信することはできません。';

  @override
  String get ortalamaOkumaSuresi => '平均読書時間';

  @override
  String get kapakFotografiGuncellendi => 'カバー写真を更新しました！';

  @override
  String get buHikayeIcinHediye => 'このストーリーではギフト送信機能が無効になっています。';

  @override
  String get henuzTartismaBulunmuyor => 'まだ議論はありません。';

  @override
  String get girisYapmalisiniz => 'ログインする必要があります。';

  @override
  String get sihirbazMaceraniziHazirladi => '魔法使いがあなたの冒険の準備をしました！';

  @override
  String get magazaUrunIdSku => 'ストアの製品 ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => 'すべてのユーザーに通知を送信';

  @override
  String get bolumleriYonet => 'セクションの管理';

  @override
  String get girisYapmanizGerekiyor => 'ログインする必要があります';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'ノードを追加すると、ロードマップが自動的に作成されます。';

  @override
  String get islemYapiliyor => 'トランザクションが進行中...';

  @override
  String get ulkeDagilimi => '🌍 国の分布';

  @override
  String get tarihformatdatedata => '日付: _formatDate(データ[';

  @override
  String get metinKopyalandi => 'コピーされたテキスト';

  @override
  String get secenekI1Orn => 'オプション i + 1 (例: 左に移動)';

  @override
  String get profilFotografi => 'プロフィール写真';

  @override
  String get sonGuncellenen => '最終更新日';

  @override
  String get sesDosyasiBasariylaYuklendi => '音声ファイルは正常にアップロードされました。';

  @override
  String get buyut => '拡大する';

  @override
  String get hikayeBasariylaSilindi => 'ストーリーは正常に削除されました。';

  @override
  String get henuzKullaniciDilVerisi => 'ユーザー言語データはまだありません。';

  @override
  String get codexYoneticiKonsolu => 'コーデックス管理コンソール';

  @override
  String get str30Gun1Ay => '30日(1ヶ月)';

  @override
  String get sesEsleme => '音声マッチング';

  @override
  String get pleaseSelectAChannel => 'チャンネル画像を選択してください';

  @override
  String get coinMiktari => 'コイン量';

  @override
  String get siralamayiGuncelle => 'ランキングを更新';

  @override
  String get str2026CodexTumHaklari => '© 2026 コーデックス。無断転載を禁じます。';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'あなたの投票は正常に登録されました。物語の運命は決まっている。';

  @override
  String get gelir => '収入';

  @override
  String get birMesajYazinGondermek =>
      'メッセージを入力してください... (送信するには Enter、改行するには Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici => 'アカウントのセキュリティとユーザー設定を管理します。';

  @override
  String get profilFotografiGuncellendi => 'プロフィール写真を更新しました！';

  @override
  String get profiliGor => 'プロフィールを見る';

  @override
  String get gelismisOzellikler => '高度な機能';

  @override
  String get sekmeBulunamadi => 'タブが見つかりません';

  @override
  String get appleGirisHatasiE => 'Apple ログイン エラー: e';

  @override
  String get profiliGoruntule => 'プロフィールを見る';

  @override
  String get detayIcinTikla => 'クリックすると詳細が表示されます';

  @override
  String get yapayZekaOzellikleriniTum => 'すべてのユーザーの AI 機能をオン/オフにします。';

  @override
  String get str1BuradanBasla => '1. ここから始めてください';

  @override
  String get hesabinizdanCikisYapmakIstediginize => 'アカウントからログアウトしてもよろしいですか?';

  @override
  String get ornekAlintiEkle => '🎲 サンプル見積を追加';

  @override
  String get str3Gun => '3日間';

  @override
  String get hikayeDallanmaHaritasi => 'ストーリー分岐マップ';

  @override
  String get enCokOkunan10 => '最も読まれた記事トップ 10';

  @override
  String get yazarVeyaKullaniciAra => '作成者またはユーザーを検索...';

  @override
  String get buyuMaceraOkulVe => '魔法、冒険、学校、没入型の世界';

  @override
  String get ornCodex32Buyuk => '例: Codex 3.2 メジャー アップデート!';

  @override
  String get yeniBolumOlusturVe => '新しいパーティションの作成とマウント';

  @override
  String get otomatikTaslakOlusturur => '下書きを自動的に作成します';

  @override
  String get yorumunuzuYazin => 'コメントを書いてください...';

  @override
  String get lutfenBirHikayeSecin => 'ストーリーを選択してください。';

  @override
  String get ucretliHikayeOlarakYayinlayin => '有料ストーリーとして公開する';

  @override
  String get degistir => '変更';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ 言語 [selectedLanguage] でカウント ユーザーに通知が送信されました!';

  @override
  String get oynatilacakDosyaBulunamadi => '再生するファイルが見つかりません';

  @override
  String get yoneticiPaneliniAc => '管理パネルを開く';

  @override
  String get siralama => '並べ替え順';

  @override
  String get henuzMesajinizYok => 'まだメッセージがありません';

  @override
  String get str10801620Onerilir => '1080×1620推奨';

  @override
  String get okumaHizi => '読み取り速度';

  @override
  String get lutfenEnAzBir => 'タイトルとお知らせテキストを少なくとも 1 つの言語で入力してください。';

  @override
  String get yonlendirmeLinkiUrlTum => '紹介リンク (URL - 全言語共通)';

  @override
  String get str14Gun2Hafta => '14日間(2週間)';

  @override
  String get str10Bolum => '10話';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => '性別データはまだありません。';

  @override
  String get platformKurallariKullanimKosullari =>
      'プラットフォームのルール、利用規約、プライバシー ポリシー。';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'ストーリーやコメントに表示される円形のアバター。';

  @override
  String get sehirDagilimi => '🏙️都市分布';

  @override
  String get tumKullanicilaraBildirimGonderir => 'すべてのユーザーに通知を送信します。';

  @override
  String get tumHayaletVerileriSiler => 'すべてのゴースト データを削除し、カウンターを実際のデータと同期します。';

  @override
  String get altin => 'ゴールド';

  @override
  String get enCokBegenilen => '最も気に入ったもの';

  @override
  String get magazaUrunId => '製品IDを保存';

  @override
  String get enFazla2Secenek => '最大 2 つのオプション';

  @override
  String get kisaBirAltNot => '簡単な脚注やコンテキストを追加できます。';

  @override
  String get kapakResmiSec => 'カバー画像を選択';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni => 'ユーザーに表示されるお知らせテキスト...';

  @override
  String get buBolumuSilmekIstediginize =>
      'このセクションを削除してもよろしいですか?この操作は元に戻すことができません。';

  @override
  String get nasilYapilir => 'どのように?';

  @override
  String get dileOzelBildirim => '言語固有の注意事項';

  @override
  String get fotografYuklenemediE => '写真の読み込みに失敗しました: e';

  @override
  String get yeniBolumOlusturulduVe =>
      '新しいセクションが作成され、リンクされました: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis => 'チャネルにはまだメッセージが送信されていません。';

  @override
  String get ozelBirArkaPlan => 'カスタムの背景写真をアップロードするか、色のグラデーションをカスタマイズします。';

  @override
  String get yeniDuyuru => '新しいお知らせ';

  @override
  String get str90Gun3Ay => '90日(3ヶ月)';

  @override
  String get duyuruSilindi => 'お知らせは削除されました。';

  @override
  String get hataSnapshoterror => 'エラー: スナップショット.エラー';

  @override
  String get yorumGonderilemedi => 'コメントを送信できませんでした。';

  @override
  String get duyuruyuSil => 'お知らせの削除';

  @override
  String get buHikayeyeIlkYorumu => 'このストーリーについて最初にコメントしてください。';

  @override
  String get ilkBolumuYaz => '最初の章を書く';

  @override
  String get gelismisDuzenleyici => '高度なエディター';

  @override
  String get bildirimIcerigi => 'お知らせ内容';

  @override
  String get bolumBasligi => 'セクションのタイトル...';

  @override
  String get buHikayeninTelifHaklari => 'この物語の著作権は私にあります。';

  @override
  String get coinMiktari1 => 'コインの量';

  @override
  String get sesEslemeleriKaydedildi => 'ボイスマッチを収録！';

  @override
  String get str3YazarNotuAciklama => '3. 著者のメモ/説明 (オプション)';

  @override
  String get kirpBaslangic => 'トリムスタート';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      '作品からお金を稼ぎ、作者のステータスを高め、イベントに参加してください。';

  @override
  String get enCokOkunan => 'よく読まれている';

  @override
  String get cokDilliPopupDuyuru => '✅ 多言語ポップアップアナウンスが正常に公開されました!';

  @override
  String get sesliOkumaTts => '読み上げ (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (通貨記号)';

  @override
  String get onizleTest => 'プレビュー (テスト)';

  @override
  String get ceviriHatasiE => '翻訳エラー: e';

  @override
  String get hataE => 'エラー: e';

  @override
  String get sesDosyasiSecilirkenHata => '音声ファイルの選択中にエラーが発生しました: e';

  @override
  String get konumAlinamadiE => '場所の取得に失敗しました: e';

  @override
  String get kayitSirasiVerileriniOnarir => '保存されているシーケンスデータを修復します。';

  @override
  String get tumKullanicilaraBasariylaIletildi => '✅ すべてのユーザーに正常に配信されました。';

  @override
  String get anaSayfayaDon => 'ホームページに戻る';

  @override
  String get yeniSohbetBaslat => '新しいチャットを開始する';

  @override
  String get satis => 'セール';

  @override
  String get vazgec => 'キャンセル';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      '読者の注意を引くようなパンチの効いた文章や引用を書きます。';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'アップグレードすると、広告なしのエクスペリエンスや独占エピソードなどが得られます。';

  @override
  String get koleksiyonAdi => 'コレクション名...';

  @override
  String get yeniYorum => '新しいコメント';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'あなたのストーリーが読者に見えるようになります。続けますか?';

  @override
  String get kucult => '減らす';

  @override
  String get sistemOnarildiResult => '✅ システム修復: 結果[';

  @override
  String get topluSistemMesaji => 'バルクシステムメッセージ';

  @override
  String get str365Gun1Yil => '365日(1年)';

  @override
  String get burasiHenuzBaglanmadi => 'この場所はまだ接続されていません!';

  @override
  String get dileOzelTopluBildirim => '言語固有の一括通知';

  @override
  String get mesajIcerigi => 'メッセージの内容';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      '名声優たちから聞けるエピソード';

  @override
  String get ayarlarYakindaEklenecek => '設定はすぐに追加されます';

  @override
  String get simdiYukselt => '今すぐアップグレード';

  @override
  String get yorumBegenisi => 'コメントの「いいね！」';

  @override
  String get oynatmaHatasiE => '再生エラー: e';

  @override
  String get gorselAfisUrlIstege => '画像・バナーURL（任意 - 共通）';

  @override
  String get hemenBaslayalim => '今すぐ始めましょう!';

  @override
  String get gecersizGorselUrl => '⚠️ 画像 URL が無効です';

  @override
  String get ileri => '次へ';

  @override
  String get gumus => '銀色';

  @override
  String get yazarlar => '著者';

  @override
  String get siteyeDon => 'サイトに戻る';

  @override
  String get destekYaniti => 'サポート対応';

  @override
  String get kesifAkisindaAlintiPaylasin => 'ディスカバリーフィードで引用を共有する';

  @override
  String get str1HikayeBaglantisiIstege => '1. ストーリーリンク (オプション)';

  @override
  String get usernameStreakGunSeri => '@ユーザー名 • 🔥 連続日シリアル • ⭐ XP';

  @override
  String get aylikOtomatikYenilenir => '毎月自動更新';

  @override
  String get ornIncele => '例: レビュー';

  @override
  String get yetiskinIcerik18 => 'アダルト コンテンツ (18 歳以上)';

  @override
  String get yorumunuzGonderildi => 'コメントが送信されました。';

  @override
  String get baskaBirHikayedenIlham => '別の物語からインスピレーションを受けて';

  @override
  String get baslikVeIcerikBos => 'タイトルとコンテンツを空にすることはできません。';

  @override
  String get lutfenOnceBirDilde => 'まずタイトルとメッセージを 1 つの言語で入力してから、自動翻訳してください。';

  @override
  String get herkeseGonder => '全員に送信';

  @override
  String get kapakFotografi => 'カバー写真';

  @override
  String get cikar => '削除';

  @override
  String get henuzYasVerisiBulunmuyor => '年齢データはまだありません。';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'タイトル (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => '引用文またはティーザーテキストを入力してください。';

  @override
  String get mesajiniz => 'あなたのメッセージ...';

  @override
  String get hataOlustuE => 'エラーが発生しました: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 通知が送信されています...';

  @override
  String get yalnizcaCodex => 'コーデックスのみ';

  @override
  String get toplulugunEnCokOkudugu => 'コミュニティで最も読まれ、話題になっているストーリー';

  @override
  String get ortakliktanCikar => 'パートナーシップを終了する';

  @override
  String get bolumKaydedildi => '収録エピソード';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'システム管理、モデレーション、財務、およびショーケースのツールにアクセスします。';

  @override
  String get alintilandi => '引用';

  @override
  String get dahaFazlaGor => 'もっと見る';

  @override
  String get sihirbazlaBaslaGiris2 => 'ウィザードから始める (イントロ + 2 エンディング)';

  @override
  String get str1Gun => '1日';

  @override
  String get gorselGonder => '画像の送信';

  @override
  String get bekleyenAbonelikBasvurusuYok => '保留中のサブスクリプション申し込みはありません。';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ オーディオストーリーとナレーション';

  @override
  String get bolumSilindi => 'セクションが削除されました';

  @override
  String get ornHarikaHaber => '例: 素晴らしいニュースです! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla => 'ストーリーを詳しく説明して世界と共有する';

  @override
  String get hikayeleriniKesfetYazVe => 'あなたのストーリーを発見し、書いて、共有しましょう。';

  @override
  String get hikayeyiGoruntule => 'ストーリーを見る';

  @override
  String get bildirimBasligi => '通知のタイトル';

  @override
  String get ornYeniBolumYayinlandi => '例: 新しいエピソードが公開されました。今すぐ読んでください。 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'コミュニティの新しく輝く作家たち';

  @override
  String get silinecek => '削除されます';

  @override
  String get buPaneleErismekIcin => 'このパネルにアクセスするには、ログインする必要があります。';

  @override
  String get str2AlintiTeaserMetni => '2. 引用とティーザーテキスト';

  @override
  String get henuzAktifOkurVerisi => 'アクティブなリーダー データはまだありません。';

  @override
  String get tirnakIcineAl => '❝ 引用符で囲みます';

  @override
  String get ornBolum4 => '例: 第 4 章';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ 多言語アナウンスを更新しました!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ カウントユーザーが更新され、欠落しているプロファイルが修復されました!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen => '発見されるのを待っている高得点の隠された真珠';

  @override
  String get fiyat => '価格(\\)';

  @override
  String get kirpBitisSil => 'トリムエンド（削除）';

  @override
  String get kapsamliSistemOnarimi => '包括的なシステム修復';

  @override
  String get romanVeyaOykuKurgusu => '小説や短編小説を作成する';

  @override
  String get str4GorselDegradeTasarimi => '4. ビジュアルとグラデーションのデザイン';

  @override
  String get henuzBolumEklenmemis => 'まだ章は追加されていません。';

  @override
  String get lutfenBirAlintiVeya1 => '引用または宣伝文句を書いてください。';

  @override
  String get teaserPaylas => 'ティーザーをシェアする';

  @override
  String get monetizationAndResponsibilities => 'お金を稼ぐ、買う、そして責任';

  @override
  String get voiceMappingsSaved => 'ボイスマッチを収録！';

  @override
  String get storyLinkOptional => '1. ストーリーリンク (オプション)';

  @override
  String get quoteTeaserTextTitle => '2. 引用とティーザーテキスト';

  @override
  String get writeCatchySentenceOrQuote => '読者の注意を引くようなパンチの効いた文章や引用を書きます。';

  @override
  String get authorNoteOptional => '3. 著者のメモ/説明 (オプション)';

  @override
  String get addShortNoteOrContext => '簡単な脚注やコンテキストを追加できます。';

  @override
  String get imageAndGradientDesign => '4. ビジュアルとグラデーションのデザイン';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'カスタムの背景写真をアップロードするか、色のグラデーションをカスタマイズします。';

  @override
  String get copyrightBelongsToMe => 'この物語の著作権は私にあります。';

  @override
  String get matureContent18 => 'アダルト コンテンツ (18 歳以上)';

  @override
  String get storyContainsMatureContent => 'この物語にはアダルトコンテンツが含まれています。';

  @override
  String get exclusiveSeriesOnlyOnCodex => 'Codexでしか読めない独占連載';

  @override
  String get mostReadAndDiscussedStories => 'コミュニティで最も読まれ、話題になっているストーリー';

  @override
  String get top10ReadStories => '最も読まれた記事トップ 10';

  @override
  String get audioStoriesAndNarrations => '🎙️ オーディオストーリーとナレーション';

  @override
  String get episodesNarratedByMasters => '名声優たちから聞けるエピソード';

  @override
  String get magicAdventureSchoolUniverses => '魔法、冒険、学校、没入型の世界';

  @override
  String get newShiningAuthorsOfCommunity => 'コミュニティの新しく輝く作家たち';

  @override
  String get hiddenGemsWaitingToBeDiscovered => '発見されるのを待っている高得点の隠された真珠';

  @override
  String get manageAccountSecurityPreferences => 'アカウントのセキュリティとユーザー設定を管理します。';

  @override
  String get earnFromWorksAndJoinEvents =>
      '作品からお金を稼ぎ、作者のステータスを高め、イベントに参加してください。';

  @override
  String get platformRulesTermsPrivacy => 'プラットフォームのルール、利用規約、プライバシー ポリシー。';

  @override
  String get accessAdminToolsAndFinance =>
      'システム管理、モデレーション、財務、およびショーケースのツールにアクセスします。';

  @override
  String get startNewStory => '新しいストーリーを始める';

  @override
  String get createNovelOrStoryPlot => '小説や短編小説を作成する';

  @override
  String get shareQuoteInExploreFeed => 'ディスカバリーフィードで引用を共有する';

  @override
  String get supportReply => 'サポート対応';

  @override
  String get invalidImageUrlWarning => '⚠️ 画像 URL が無効です';

  @override
  String get incomeHeader => '収入';

  @override
  String get expenseHeader => '行きます';

  @override
  String get salesHeader => 'セール';

  @override
  String get bulkSystemMessage => 'バルクシステムメッセージ';

  @override
  String get sendsNotificationToAllUsers => 'すべてのユーザーに通知を送信します。';

  @override
  String get languageSpecificBulkNotification => '言語固有の一括通知';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'ユーザーのデバイスの言語に応じて、絵文字の花の通知を送信します。';

  @override
  String get updateRankings => 'ランキングを更新';

  @override
  String get repairsRecordOrderData => '保存されているシーケンスデータを修復します。';

  @override
  String get comprehensiveSystemRepair => '包括的なシステム修復';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'すべてのゴースト データを削除し、カウンターを実際のデータと同期します。';

  @override
  String get coverPhotoLabel => 'カバー写真';

  @override
  String get coverPhotoDesc => 'プロフィールの上部に表示される大きな画像。推奨: 1500x500px';

  @override
  String get profilePhotoLabel => 'プロフィール写真';

  @override
  String get profilePhotoDesc => 'ストーリーやコメントに表示される円形のアバター。';

  @override
  String get silverTier => '銀色';

  @override
  String get goldTier => 'ゴールド';

  @override
  String get payAction => '支払う';

  @override
  String get deleteStoryPermanentlyDesc =>
      'この操作は元に戻すことができません。ストーリー、その章、キャラクターが完全に削除されます。';

  @override
  String get sendAction => '送信';

  @override
  String get quotedLabel => '引用';

  @override
  String get likesLabel => 'みたいな';

  @override
  String get commentLikesLabel => 'コメントの「いいね！」';

  @override
  String get newReplyLabel => '新しい返信';

  @override
  String get chaptersHeader => 'セクション';

  @override
  String get appearanceHeader => '見る';

  @override
  String get libraryNav => '図書館';

  @override
  String get evetOkumaEkraninda => 'はい！読み取り画面で';

  @override
  String get epikDunyalar => '壮大な世界';

  @override
  String get kaldiginYerdenDevamEt => '中断したところから続行';

  @override
  String get zamanBirYanilsamaydiBiz => '時間は幻想だった。私たちはその幻想の中で失われた二人の魂でした。';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      '価格設定を編集するには、まず著者ポータルから有料のオリジナル作品を公開しておく必要があります。';

  @override
  String get danAlmakGerekebilirVeya =>
      'メインスクリーンから、または単にメインスクリーンから取得する必要がある場合があります。';

  @override
  String get sifremiUnuttum => 'パスワードを忘れましたか?';

  @override
  String get kalbimeDanisirim => '心に相談してみます';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'ストーリー ワールドは、物語の世界を詳細に説明できる特別なセクションです。 3 つのタブがあります:\\n\\n• 登場人物: ストーリー内の登場人物のプロフィール、特徴、関係。\\n• 世界と辞書: ストーリーに特有の用語、場所、概念。\\n• タイムライン: ストーリー内の出来事の時系列順。\\n\\nストーリーの詳細ページ。';

  @override
  String get tartismaCodex => 'ディスカッション - コーデックス';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount 章';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return '著者バッジ エラー: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'パフォーマンス指標';

  @override
  String get hikayeDiliniSecin => 'ストーリー言語を選択してください';

  @override
  String get maceraVeKesif => '冒険と探検';

  @override
  String get baglanmadi => '接続されていません!';

  @override
  String get islemIptalEdildi => '取引はキャンセルされました。';

  @override
  String get googlePlayStoreGuvenli => 'Google Play ストアの安全な支払い';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs 登録ユーザー';
  }

  @override
  String get bitisZamaniBaslangictanIleri => '終了時間は開始時間より早くなければなりません!';

  @override
  String get kuslar => '鳥';

  @override
  String get ispanya => 'スペイン';

  @override
  String get ctrOrani => 'CTR率';

  @override
  String get premium => 'プレミアム\\';

  @override
  String get hizliGecildi => '速かった';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost コインでロックを解除';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return '追加: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'バックグラウンド メッセージ ハンドラー エラー: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'まとめ買い割引（全冊）';

  @override
  String get aytugCan => 'アイトゥグ・カン';

  @override
  String get empatiVeSefkat => '共感と同情';

  @override
  String get yetersizBakiyeVeyaBir => '資金不足またはエラーが発生しました。';

  @override
  String get buBolumuSadeceAbonelerinize => 'このセクションは購読者のみに向けて作成してください。';

  @override
  String get codexCoinPackage => 'コーデックスコインパッケージ';

  @override
  String get muzikZatenCaliyor => '音楽はすでに再生されています。';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper デバッグ: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => '販売レポート';

  @override
  String get subscriptionpricecoins => 'サブスクリプション価格コイン';

  @override
  String get goToProfileSettings =>
      '[プロファイル] > [設定] > [言語] に移動して、トルコ語、英語、およびその他のサポートされている言語を切り替えます。';

  @override
  String get hakkimizda => '私たちについて';

  @override
  String get kategori => 'カテゴリ';

  @override
  String get guvendigimInsanlaraSorarim => '信頼できる人に聞いてみます';

  @override
  String get kalpCarpintisi => '動悸';

  @override
  String get sistemTemaAyarlari => 'システムとテーマの設定';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x 速度';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-\$プラットフォーム手数料コイン';
  }

  @override
  String get butonuylaErisebilirsiniz => 'ボタンからアクセスできます。';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      '受信箱にメールが見つからない場合は、**スパム** フォルダーを確認してください。';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDays 日前';
  }

  @override
  String get savastaHangiSilahiSecersin => 'あなたなら戦闘でどの武器を選びますか？';

  @override
  String get insanSesiniOnPlana => '人間の声を前面に押し出す';

  @override
  String get ilkHikayeniziOlusturmakIcin => '最初のストーリーを作成するには';

  @override
  String get aylikAbonelik => '月額サブスクリプション';

  @override
  String get gonderiniYenidenPaylasti => '] さんがあなたの投稿を再共有しました。';

  @override
  String get elaraYilmaz => 'エララ・ユルマズ';

  @override
  String populerAkisHatasiE(Object e) {
    return '一般的なストリーム エラー: $e';
  }

  @override
  String get istatistiklerPerformans => '統計とパフォーマンス';

  @override
  String get butonunuKullanin => 'ボタンを使用します。';

  @override
  String get morRuya => 'パープルドリーム';

  @override
  String get ruyalarindaNeGorursun => '夢の中で何が見えますか？';

  @override
  String get liderBenYonetirim => 'リーダー — 私がリードします';

  @override
  String get studyoYankisi => 'スタジオエコー';

  @override
  String get yazarinMelekYatirimcisiOl => '著者のエンジェル投資家になる';

  @override
  String get str45CodexCoinsCredited => '45 コーデックス コインが毎月自動的にアカウントに付与されます。';

  @override
  String get ustCubuktakiZilIkonundan =>
      '上部バーのベルのアイコンから通知にアクセスできます。新しいフォロワー、エピソードの「いいね！」、コメント、試合などのイベントの通知を受け取ります。';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'いずれかの形式を選択して、章の作成を開始します。高度なリッチ テキスト エディターを使用してテキストを書式設定できます。';

  @override
  String get baskalariniKorumayaCalisirim => '他人を守ろうとする';

  @override
  String get hikayeninBuKisminiHenuz => '物語のこの部分はまだ書いていません...';

  @override
  String get digerBelirtilmemis => 'その他・指定なし';

  @override
  String get hikayeTamamlandiMi => 'ストーリーは完結していますか?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'プロファイルの取得中にエラーが発生しました: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      '[プロフィール] > [設定] > [アカウント管理] からアカウントを完全に削除できます。削除にはパスワードの認証が必要です。この操作は元に戻すことができず、すべてのストーリー、コメント、データは完全に削除されます。';

  @override
  String get abonelikBasarili => '購読が成功しました!';

  @override
  String get esi => '妻';

  @override
  String get sirlar => '秘密';

  @override
  String get enKaliteliGorunumIcin =>
      '最高の品質で表示するには、1:1 の比率 (正方形) で少なくとも 1080x1080 ピクセルのサイズの画像を選択することをお勧めします。';

  @override
  String get rusca => '🇷🇺 ロシア語 (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => '簡単な説明 (あらすじ/宣伝文句)';

  @override
  String get kalkisaSonOnSaniye =>
      '離陸まであと10秒。世界が下の小さな青い点になるまで、私は振り返らなかった。私たちは生き残った最後の人間でした。';

  @override
  String get ogle => '正午';

  @override
  String get eserUcretlendirmesi => '作業価格';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays 日';
  }

  @override
  String get birYereBaglanmadiSecmek => 'どこにも接続されていません (タップして選択)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'エンジェル・インベスターズ・オブ・ザ・ストーリー (ボスウォール)';

  @override
  String get yonetimPaneli => '管理パネル';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      '確認メールが再度送信されました。受信箱をご確認ください。';

  @override
  String get yeniProfilCercevenAktif => '新しいプロフィール フレームがアクティブになりました。';

  @override
  String get karanlikOrmanaDogruKossun => '暗い森に向かって走らせてください';

  @override
  String get yasSiniri => '年齢制限';

  @override
  String get kategori1 => 'カテゴリー *';

  @override
  String get seftali => '🍑ピーチ';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$コイン';
  }

  @override
  String get basarili => '成功した';

  @override
  String get ispanyolcaEs => 'スペイン語 (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'すべての広告が削除され、中断されることのない読書体験が得られます。';

  @override
  String get ortalamaOkunmaHikaye => '平均読み取り数 / ストーリー数';

  @override
  String get derinSulardaGecenBir => '深海での生存競争。';

  @override
  String get cevrimici => ') • オンライン';

  @override
  String get gecmistenSil => '履歴から削除';

  @override
  String get sosyalMedyaBaglantilar => 'ソーシャルメディアとリンク';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle が公開されました!今すぐ読み始めてください。';
  }

  @override
  String get userProfileSynced => '👤 ユーザープロフィールが同期されました';

  @override
  String get kapakResmi => '表紙画像';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - プロフィール - コーデックス';
  }

  @override
  String get yazili => '書かれた';

  @override
  String get tartismaKonusu => '議論の話題';

  @override
  String get googlePlayUzerinden => 'Google Play経由';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle - $widget.chapterTitle から聞く\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount 一括割引';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return '段落.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => '物語のタイトル';

  @override
  String get hizSpeed => '速度';

  @override
  String get yeniMesajYaz => '新しいメッセージを書く';

  @override
  String get yildizTozuGunlukleri => 'スターダストクロニクルズ';

  @override
  String get affederimHerkesHataYapar => 'ごめんなさい、誰でも間違いはあります';

  @override
  String get topluBildirimGonder => '大量の通知を送信する';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => '不思議な島：はじめの一歩';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => '通知許可が与えられました!';

  @override
  String get magarayaSaklan => '洞窟に隠れる';

  @override
  String get arabic1 => 'アラビア語';

  @override
  String get kitapOkurArastirmaYaparim => '本を読んだり、調べたりします。';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice コイン / チャプター';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) ビュー';
  }

  @override
  String get earnedcoins => '獲得コイン';

  @override
  String get birHikayeninDetaySayfasinda => 'ストーリー詳細ページへ';

  @override
  String get arkadaslarimlaVakitGeciririm => '友達と時間を過ごします';

  @override
  String get geriBildirimlerIletisim => 'フィードバックと連絡先';

  @override
  String get aylikAbonelikUcretiCodex => '月額購読料 (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return '一括通知削除エラー (一部はすでに削除されている可能性があります): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'ボタンをクリックすると新規ストーリーを作成できます。ストーリーにタイトル、カバー画像、カテゴリ、タグ、キャラクター情報を追加します。それから';

  @override
  String get satinAlmalarGeriYukleniyor => '購入を復元しています...';

  @override
  String get bolumlerHalinde => 'セクションで';

  @override
  String get okumaEkranininAltKismindaki =>
      '閲覧画面の下部にあるコメントアイコンをクリックすると、エピソードにコメントできます。テキスト内の段落を選択して、そのセクションに直接インライン コメントを残すこともできます。';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ ユーザー プロファイルの同期中にエラーが発生しました: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'サイレント同期統計エラー: $e';
  }

  @override
  String get haftalikLiderlikTablosu => '週間リーダーボード';

  @override
  String get toplamBegeni => '合計いいね！';

  @override
  String get okuyucuSeviyeGruplariRpg => '読者レベルのグループ (RPG)';

  @override
  String get ingilizceEn => '英語(EN)';

  @override
  String get dunyayiDegistirenBirBulusla => '世界を変えた発明で';

  @override
  String get mutluDonus => 'ハッピーリターン';

  @override
  String get terkSayisi => '中退者数';

  @override
  String get karanlikSular => 'ダークウォーター';

  @override
  String get studyoMikseri => 'スタジオミキサー';

  @override
  String get golgeSehir => 'シャドウシティ';

  @override
  String get hikayeBasariylaYayinlandi => 'ストーリーが正常に公開されました!';

  @override
  String get zirveOdakClimax => 'サミットフォーカス（クライマックス）';

  @override
  String get okumayaHazirMisin => '読む準備はできていますか?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'ストーリーを執筆または編集できる共著者を追加します。';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'ユーザー名の変更は制限されています。 $days が経過すると、新しい名前を選択できるようになります。';
  }

  @override
  String get oldumSenHangiKaraktersin => '私は]になりました!あなたはどのキャラクターですか？ #コーデックス';

  @override
  String get evreninSonKiyisindaDurdugumda => '宇宙の果てに立ったとき、振り返るものは何も残っていなかった。';

  @override
  String get kitaplar => '本';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 キャッシュされたユーザー プロファイル: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coinはアプリ内仮想通貨です。次の方法で獲得できます:\\n\\n• 毎日ログイン\\n• ストーリーを読む\\n• コメント\\n• 実績バッジを獲得する\\n• リーダーボードで上位にランクされる\\n\\nコイン ストアも\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'アイコンをクリックすると作者にコインチップを送ることができます。作者をサポートする素晴らしい方法です。';

  @override
  String get tumVerileriToplarim => 'すべてのデータを収集します';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match は、同じような読書の好みを持つ他の読者とマッチングできるソーシャル機能です。 Tinder のようなスワイプ インターフェイスを使用して、他のユーザーに「いいね」をしたり、他のユーザーを追い越したりできます。相互いいねがあればマッチングされ、直接チャットを開始できます。フィルター設定で、好みのジャンルと言語基準を指定できます。';

  @override
  String get populer => '人気のある';

  @override
  String get dunya => '世界';

  @override
  String get henuzOkurKarariEklemediniznen =>
      '読者の決定をまだ追加していません。\\n最大 2 つの異なる方法を追加できます。';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer を作成できませんでした: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'サブスクリプションは Google Play を通じて管理されます。有効期限の少なくとも 24 時間前にキャンセルしない限り、自動的に更新されます。';

  @override
  String get buyu => '魔法';

  @override
  String get yuksekOnemliBildirimler => '重要性の高い通知';

  @override
  String get isimsiz => '無題';

  @override
  String get belcika => 'ベルギー';

  @override
  String get ucretlendirmeBasariylaGuncellendi => '価格が正常に更新されました。 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet.情報を収集し、Ihren Posteingang (および Spam-Ordner) とリンクをクリッケンしてください。';

  @override
  String get degradeRengiSecin => 'グラデーションカラーの選択';

  @override
  String get yazardanOzel => '📖 著者からのスペシャル';

  @override
  String get ozelLinkUrlHttps => 'カスタムリンク URL (https://...)';

  @override
  String get etiketler => 'タグ';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ システムが修復されました: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'すぐに行動を起こします';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'ストーリー検索エラー: $e';
  }

  @override
  String get bildirim => '通知';

  @override
  String get hayattaEnOnemliDegerin => '人生で最も重要な価値観は何ですか?';

  @override
  String get buBolumSadeceYazarin =>
      'このセクションは著者の購読者のみに限定されています。読むには著者を購読する必要があります。';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] がコメントに返信しました: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading => '閲覧画面の アイコンをクリックすると作者にコインチップが送られます。それ\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'メールはまだ確認されていません。受信箱内のリンクをクリックしてください。';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'ブロックしたユーザーを一覧表示して管理します。';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      '私は彼から目を離すことができませんでした。雨の中で二人だけだったので、時間が止まったかのようでした。';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio は、ストーリーを音声付きで録音できるプロフェッショナルなツールです。音声の録音、一時停止、マーカーの追加、速度の調整、録音の編集が可能です。録音したサウンドを音声ナレーションとしてストーリーの一部に追加できます。';

  @override
  String get sifirlamaMailiGonderilemedi => 'リセットメールの送信に失敗しました:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'エラー: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => '完了！';

  @override
  String get instagramKullaniciAdi => 'インスタグラムのユーザー名';

  @override
  String get reenviarEmailDeVerificaco => 'Reenvia の電子メールも確認します';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'バックグラウンドで受信したメッセージ: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici => 'チャット作成エラー: ユーザー データが見つかりません';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- 生年月日=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'オーディオ プラグインが見つかりません: $e';
  }

  @override
  String get profildekiKanalAdi => 'プロフィールのチャンネル名';

  @override
  String get yonet => '管理する';

  @override
  String get yazarAdiVeyaKullanici => '作成者名またはユーザー名を入力してください';

  @override
  String get hikayeAyarlariMetaVerileri => 'ストーリー設定とメタデータ';

  @override
  String get toplulukGundemi => 'コミュニティのアジェンダ';

  @override
  String get userProfileSynced1 => '✅ ユーザープロファイルが同期されました';

  @override
  String munakasaAramaHatasiE(Object e) {
    return '引数検索エラー: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi => 'ストーリーが完了したら、このオプションをオンにします。';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => '新人';

  @override
  String get baslangicSecildiIlerletip => '開始が選択されました。前進';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      '確認すると、指定した金額がウォレットから引き落とされます。あなたの支援は作者に直接届きます！';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      '音楽サービスは利用できません - スキップされました。';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return '入力ファイルが見つかりません: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar => 'すでにチャンネルをお持ちです。作成できるチャネルは 1 つだけです。';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ 最もアクティブなユーザーと読書時間';

  @override
  String get toplamBolum => '合計セクション';

  @override
  String get emailAdresineBirDogrulama =>
      '確認リンクを email に送信しました。受信箱 (およびスパム) を確認して、リンクをクリックしてください。';

  @override
  String get isiHaritasi => 'ヒートマップ';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'インタラクティブなストーリーでは、読者は選択によってストーリーの方向性を決定します。';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      '著者は、ロックされたセクションからのコイン収入の一部を実際のお金に変換できます。ウォレット画面で総収入、税控除、純利益を確認できます。最低金額に達すると出金リクエストを作成できます。';

  @override
  String get favoriRepligimOldu => '大好きなセリフになりました';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'お知らせテキスト ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice コイン';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      '何千ものオリジナルの物語を読んで、自分の世界を書き、読者の大規模なコミュニティと交流しましょう。';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutes分前';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'エラー ユーザー プロファイル: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk => '危険に遭遇したとき、最初にどのような反応をしますか?';

  @override
  String get maincharacters => 'メインキャラクター';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ 都市と国の分布';

  @override
  String get deniseFrancais => 'デニス (フランセ)';

  @override
  String get istatistiklerSatislarParaCekme =>
      '統計、販売、引き出しリクエスト、作成者確認、ストアフロントおよびシステム設定を含むすべての管理ツールにアクセスします。';

  @override
  String get kelimelerDiplomasiEnIyi => '言葉 — 外交は最大の武器である';

  @override
  String get barisGetirenBirLider => '平和をもたらすリーダーとして';

  @override
  String get abonelikBasvurulari => '購読申し込み';

  @override
  String get icerikBos => '中身が空っぽです…';

  @override
  String get silver => 'シルバー';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_\$ユーザーID';
  }

  @override
  String get finansalGelirPipeline => '金融収入のパイプライン';

  @override
  String get emojiEkleHizliDokun => '絵文字を追加 (クイックタップ):';

  @override
  String get ortalamaBegeniHikaye => '平均いいね数 / ストーリー数';

  @override
  String get murdum => '🌙 プラム';

  @override
  String get epostamiDogruladim => 'メールを確認しました';

  @override
  String get buEserUcretsizdirGelir =>
      'この作品は無料です。収益統計を確認するには、設定パネルから製品をプレミアム/有料にする必要があります。';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price コインですべての章のロックを解除しますか? (20%割引!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen でユーザー カウンターを取得できませんでした: $e';
  }

  @override
  String get inceleniyor => '検討中';

  @override
  String get premiumUyeliginizAktif => 'プレミアムメンバーシップは有効です!';

  @override
  String get enPopuler => '最も人気のある';

  @override
  String get ispremium => 'プレミアムです';

  @override
  String get bizeUlasin => 'お問い合わせ';

  @override
  String get sesiTakipEt => '声に従ってください';

  @override
  String get startingCharacterSession => '🤖 キャラクターセッションを開始しています...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'プロファイル読み込みエラー: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'アプリ内メッセージングを通じて他のユーザーと 1 対 1 でチャットできます。コミュニティ チャンネルに参加してグループ チャットに参加することもできます。チャンネルは特定のトピックを中心に編成されています。';

  @override
  String get yeniKesifler => '✨新しい発見';

  @override
  String get okumaAlaniGenisligi => '読み取りエリア幅';

  @override
  String kesfetHatasiE(Object e) {
    return '検出エラー: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'リーダーボードでは、さまざまな指標に従って著者がランク付けされます。\\n\\n• 単語数\\n• 作品数\\n• 読書数\\n• 章数\\n• レビュー スコア\\n• コメント数\\n• フォロワー数\\n\\nさまざまな指標を選択してフィルタリングできます。上位 3 人のユーザーが表彰台に特別に登場します。';

  @override
  String get bolumBasinaUcret => 'エピソードごとの価格';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays 日前';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Codex Coin でサポーターになる';
  }

  @override
  String get codexTarziYorumlar => 'コーデックススタイルのコメント';

  @override
  String get uyariDallananHikayelerYazmak =>
      '警告: 分岐ストーリーを作成するには、真剣な集中力と計画が必要です。非常に難しい種です。経験豊富なライターのみにお勧めします。';

  @override
  String get okumaEkranindaAracCubugundaki =>
      '読み上げ画面のツールバーにあるスピーカー アイコンをクリックすると、読み上げモードをオンにできます。アプリがそのセクションを読み上げます。読み上げ速度と音量を調整できます。進行状況は自動的に保存されます。';

  @override
  String get kategoriOlustur => 'カテゴリの作成';

  @override
  String get premiumexpirydate => 'プレミアム有効期限';

  @override
  String get premiumSubscriptionProductNot => 'プレミアム サブスクリプション製品が見つかりません';

  @override
  String get buOzellikSuAn => 'この機能は現在、管理者によって無効にされています。';

  @override
  String get premiumBenefits => 'プレミアム特典';

  @override
  String get katiliSimdiAnladim => 'これで犯人が分かりました';

  @override
  String get gemiSeniFarkEtti => '船があなたに気づきました！あなたは無事に家族と家に再会しました。';

  @override
  String get onceki => '前へ';

  @override
  String get satirAraligi => '行間';

  @override
  String get str0Bolum => ']?? 0 セクション';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'ボタンをクリックすると、ユーザー名、経歴、プロフィール、カバー写真を更新できます。';

  @override
  String baslatmaHatasiE(Object e) {
    return '初期化エラー: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return '購入を復元できませんでした: $e';
  }

  @override
  String get guncellendi => '更新されました';

  @override
  String get ozetBlurb => '概要 / あらすじ';

  @override
  String get henuzAktifVeyaKayitli => 'まだアクティブまたは登録済みのアナウンスはありません';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI を使用すると、ストーリーの登場人物と AI を活用したチャットを行うことができます。 AI モデルはデバイス (Codex AI 2B) で直接動作し、インターネットを必要とせず、データがデバイスから流出することもありません。ストーリー詳細ページからキャラクターチャットにアクセスできます。';

  @override
  String get gencKizEdebiyati => '少女文学';

  @override
  String get coinbalance => 'コイン残高';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'オーディオ セクション: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'すべて見る >';

  @override
  String get bilgiler => '情報';

  @override
  String get aksam => '夕方';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      '電子メール アドレスを入力して、パスワード リセット リンクを受け取ります。';

  @override
  String bolumlerChapterslength(int count) {
    return '章 ($count.length)';
  }

  @override
  String get bilinmiyor => '不明';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      '読者数、インタラクション、ストーリーの成長グラフを調べてください。';

  @override
  String get kaydirarakHikayeKesfet => 'スワイプしてストーリーを発見';

  @override
  String get dil => '言語 *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'オーディオ設定エラー: $e';
  }

  @override
  String get estetikOkumaTemalari => '美的読書のテーマ';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] が自分の投稿にコメントしました: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => '文学と想像力のデジタル世界';

  @override
  String get vitrinIcerik => 'ショーケースとコンテンツ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return '音声エピソード: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => '管理メニュー';

  @override
  String get ozelKoleksiyonlar => '特別コレクション';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'タグを入力して Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'バッジリセットエラー: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - 新しい章!';
  }

  @override
  String get characterThoughts => 'キャラクターの考え';

  @override
  String get userprofilepic => 'ユーザープロフィール写真';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1。章';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName ディスカッション - コーデックス';
  }

  @override
  String get fiyatUsd => '価格 (\$ USD)';

  @override
  String get gunBatimi => '日没';

  @override
  String get netKazanc => '純利益';

  @override
  String get onceAnalizEderim => 'まずは分析してみます';

  @override
  String get kapiCalma => 'ドアノック';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'すべてのドアが閉まると、窓から星が輝き始めました。';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet。 Bitte überprüfen Sie Ihren Posteingang。';

  @override
  String get str45Yas => '45歳以上';

  @override
  String get bakiyeniziTakipEdinVe => '残高を追跡し、支払いリクエストを管理します。';

  @override
  String get kapagiDegistir => 'カバーを交換する';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple ログイン エラー: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return '完全なプロファイルの保存中にエラーが発生しました: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [診断] ProfileCheckWrapper -> AuthScreen を返す';

  @override
  String get abonelereOzelAvantajlar => '購読者にとっての特別な利点:';

  @override
  String get cinsiyetDagilimi => '性別の分布';

  @override
  String get yorumlardaVeProfildeParlayan => '💎 コメントとプロフィールで輝く特別なボスバッジ';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'プレーヤー破棄エラー: $e';
  }

  @override
  String get youCanCreateReading =>
      'プロフィールまたは「探索」セクションから読書リストを作成できます。テーマ別のコレクションを作成して他のユーザーと共有します (例:';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'エディターの読み込みエラー: $e';
  }

  @override
  String get yazarStudyosu => 'ライタースタジオ';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'データがどのように処理されるかについて学びましょう。';

  @override
  String get yoneticiPaneliCodex => '管理パネル - コーデックス';

  @override
  String get aliciBulunamadi => '購入者が見つかりません';

  @override
  String get buHikayeyiVeDiger => 'このストーリーや他の章を読むには、Codex アカウントにログインしてください。';

  @override
  String get hikayeSayfasindaki => '👑 ストーリーページで';

  @override
  String get epostaniziDogrulayin => 'メールアドレスを確認してください';

  @override
  String get yanitAlinamadi => '応答がありませんでした。';

  @override
  String paylasimHatasiE(Object e) {
    return '共有エラー: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'サブスクリプション設定の管理';

  @override
  String bolumI1(Object i) {
    return 'セクション $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'チャット エンジンの起動に失敗しました。アプリケーションを閉じてから再度開いて、もう一度お試しください。';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper デバッグ: ProviderData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium では、月額サブスクリプションで次の特典が提供されます:\\n\\n• 広告なし体験\\n• 毎月 45 Codex コイン\\n• プロフィールとコメントに特別なプレミアム バッジ\\n\\nサブスクリプションは Google Play を通じて管理されます。';

  @override
  String get emailDeVerificacoReenviado =>
      '電子メールを再確認します。 Verifique sua caixa de entrada。';

  @override
  String get francais => 'フランス語';

  @override
  String get yetersizCodexCoinBakiyesi => 'コーデックスコインの残高が不足しています。';

  @override
  String get bolumdekiDigerOkurlar => 'このセクションの他の読者';

  @override
  String get kategorisiz => '未分類';

  @override
  String get yasGruplari => '年齢層';

  @override
  String get monthlySubscriptionFeeCodex => '月額購読料 (Codex Coin):';

  @override
  String get isaret => 'サイン';

  @override
  String get parazitFiltresi => 'ノイズフィルター';

  @override
  String paragrafIndex1(int index) {
    return '段落 #$index';
  }

  @override
  String get wennSieDieEmail => '**スパム/ジャンク オードナー** を参照して、電子メールを送信してください。';

  @override
  String get dengeliAkis => '🟢 バランスのとれた流れ';

  @override
  String get okumaEkranindaBirMetin => '閲覧画面で文章を長押しして選択し、';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'ストーリーの詳細ページでダウンロード ボタンをクリックすると、ストーリーをデバイスに保存できます。ダウンロードしたストーリーは、インターネットに接続していなくても読むことができます。ダウンロードしたすべてのストーリーには、[ライブラリ] > [ダウンロード] タブからアクセスできます。';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'フォローストリームエラー: $e';
  }

  @override
  String get durumuAnalizEdipNeden => '私は状況を分析し、その理由を理解しようとします';

  @override
  String get ilkYorumuSenYaz => '最初にコメントしてみませんか! ✨';

  @override
  String get erisimi => 'アクセス';

  @override
  String get codexcoins => 'コーデックスコイン';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return '認証ステータスチェックエラー: $e';
  }

  @override
  String get eBasin => 'を押します。';

  @override
  String get kaydetVeUygula => '保存して適用';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount';
  }

  @override
  String get biyografiHakkimda => '略歴 / 私について';

  @override
  String get kararlilikVeGuc => '決意と強さ';

  @override
  String get hikayeyiErkenAsamadaDestekle => '序盤のストーリーを応援して特典をゲットしよう！';

  @override
  String get characteranalysis => '性格分析';

  @override
  String get edebiEstetikYaziTipleri => '文学的および美的フォント';

  @override
  String paragraphsidxviews(Object idx) {
    return '段落.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) 分 / ユーザー';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 スペイン語 (スペイン語)';

  @override
  String get pasif => 'パッシブ';

  @override
  String get studyodanCik => 'スタジオを出ますか?';

  @override
  String get hedefKitleyiSecin => '対象ユーザーを選択してください';

  @override
  String get yuzlesirimDogrudanKonusurum => '私は立ち向かい、直接話します';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($stories.length 結果)';
  }

  @override
  String get takipEdiliyor => 'フォローされる';

  @override
  String get premiumAvantajlari => 'プレミアム特典';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'マークした場所をタッチするだけですぐに書き始めることができます。';

  @override
  String get isminiSuAnGeri => '今すぐ名前を取り戻すことができます。';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) いいね！';
  }

  @override
  String get henuzYeniBirAktivite => '新しい活動はまだありません。';

  @override
  String get str3544Yas => '35～44歳';

  @override
  String get francais1 => '🇫🇷フランセ';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      '章を定期的に公開し、読者のコメントに応答すると、ストーリーの発見率が 60% 増加します。';

  @override
  String get gecersizDugum => '無効なノードです!';

  @override
  String get okuyucuSayfasi => '読者ページ';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ キャッシュクリアオールエラー: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'カテゴリの名前を変更';

  @override
  String get dogrulamaEpostasiTekrarGonder => '確認メールを再送信する';

  @override
  String get authorispremium => '著者はプレミアムです';

  @override
  String get llBeDirectedTo => 'コインストアに誘導されます。';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      '管理パネルはシステム管理者のみが利用できます。このページにアクセスする権限がありません。';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'ユーザー投稿の取得エラー: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 年前';
  }

  @override
  String get paragraphindex => '段落インデックス';

  @override
  String get yeniPaketEkle => '新しいパッケージを追加';

  @override
  String get coin => 'コイン';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'ストーリーの最も印象的な引用と音声予告編をリール形式で視聴します。';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName が新しいストーリーを公開しました: $storyTitle';
  }

  @override
  String get buycoins => 'コインを買う';

  @override
  String get henriFrancais => 'アンリ (フランセ)';

  @override
  String get sistemYonetimDenetlemeIstasyonu => 'システム管理および制御ステーション';

  @override
  String get hikayeBulunamadi => 'ストーリーが見つかりませんでした。';

  @override
  String get italyancaIt => 'イタリア語 (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return '収益に関するヒント: コンバージョン率は $conversionRate.toStringAsFixed(1)% です。純利益を 60% 近く増やすために、チャプターの価格を 5 コインから 8 コインに調整することを検討してください。';
  }

  @override
  String get karakterAdiYazipEnter => 'キャラクター名を入力してEnter';

  @override
  String get arapca => '🇸🇦 アラビア語 (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return '$price コインを使ってすべての章のロックを解除しますか? (20%オフ!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'ライティング スタジオ - コーデックス';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'パスワードを作成できませんでした: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice コイン / チャプター';
  }

  @override
  String get bildirimlerCodex => '通知 - コーデックス';

  @override
  String get okumaModuTercihi => '読み取りモードの設定';

  @override
  String get ilkBolumeTiklaVe => '最初の章をクリックして、あなたのストーリーを語り始めてください。';

  @override
  String get istatistik => '統計';

  @override
  String get suresiDoldu => '期限切れ';

  @override
  String get epostaGonder => '電子メールを送信する';

  @override
  String get newProfileFrameUnlocked => '新しいプロフィールフレームがロック解除されました！';

  @override
  String get coinMagazasiCodex => 'コインストア - コーデックス';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length がコレクションに追加されました';
  }

  @override
  String get sistemDuyurusu => 'システムのお知らせ';

  @override
  String get hikayeOzeti => 'ストーリーの概要';

  @override
  String get spirituel => '精神的な';

  @override
  String get herAyHesabinizaOtomatik => '45 コーデックス コインが毎月自動的にアカウントに追加されます。';

  @override
  String get henuzCody => 'コーディはまだ';

  @override
  String get sagUstMenudekiCekmece => '右上メニューのドロワーメニューから';

  @override
  String get oGeceSokakLambalari =>
      'その夜、街灯は消えなかった。しかし、闇はこれまで以上に鋭かった。何が私を待っているのか分かりませんでした...';

  @override
  String get ingilizceEnglish => '🇬🇧 英語';

  @override
  String get goToProfileSettings1 =>
      'アカウントを完全に削除するには、[プロフィール] > [設定] > [アカウント管理] に移動します。パスワードの認証が必要です。この操作は元に戻すことができず、すべてのストーリー、コメント、データが完全に削除されます。';

  @override
  String get birDildeYazinTek => '1 つの言語で書くと、ワンクリックですべての言語に自動的に翻訳されます。';

  @override
  String get yourPremiumMembershipIs => 'プレミアムメンバーシップは有効です!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [診断] ProfileCheckWrapper.build: user=$user?.uid、_isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'プロフィール写真の選択エラー: $e';
  }

  @override
  String get editorunSeckileri => '編集者のおすすめ';

  @override
  String get begeniOrani => 'いいね率';

  @override
  String get someChaptersInOriginal =>
      'オリジナル シリーズのストーリーの一部の章はロックされている場合があります。コインを消費することでロックを解除できます。ロックされているチャプターをタップすると、必要なコイン量が表示されます。そうしないと';

  @override
  String get kaderiniSec => '運命を選択してください';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return '通知保存エラー: $e';
  }

  @override
  String get yazarBulunamadi => '著者が見つかりません。';

  @override
  String get diplomatikBirSekildeCozum => '外交的に解決策を見つけます';

  @override
  String userProfileSyncError(Object e) {
    return '❌ ユーザー プロファイル同期エラー: $e';
  }

  @override
  String get hizliEmojiEkle => 'クイック絵文字を追加:';

  @override
  String get latestversion => '最新バージョン';

  @override
  String get buKanalUygulamaIci => 'このチャンネルはアプリ内アラート用です。';

  @override
  String get kilicDogrudanVeGuclu => '剣 — 直接的かつ強力';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ ユーザー プロファイルのロード中にエラーが発生しました: $e';
  }

  @override
  String get suresiz => '無期限に';

  @override
  String get duyurular => 'お知らせ';

  @override
  String get bilinmeyenYazar => '作者不明';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'プロフィール ページまたは [探索] セクションから読書リストを作成できます。テーマ別リストを作成し、他のユーザーと共有できます（例:';

  @override
  String get gizliSehir => 'シークレットシティ';

  @override
  String get toUpdateYourUsername => 'ユーザー名、プロフィール、プロフィール写真、カバー画像を更新します。';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~\$計算された割引コイン付きチャプターあたりの価格';
  }

  @override
  String get agaclarinArasindanGelenTuhaf => '木々から聞こえる奇妙な音はあなたを怖がらせます。何をしますか？';

  @override
  String get kesfetCodex => '発見 - コーデックス';

  @override
  String get cevriliyor => '翻訳中...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return '価格 ($currencySym)';
  }

  @override
  String get grossCoins => '総コイン';

  @override
  String get linkDeRedefinicoEnviado => 'email の再定義リンク。スパムメールを確認してください。';

  @override
  String get sevdikleriyleHuzurluBirYasamla => '大切な人との穏やかな暮らし';

  @override
  String get immersifKaydirma => 'イマーシブシフト';

  @override
  String get platformPayi30 => 'プラットフォームシェア (30%)';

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
  String get issizSahil => '無人の海岸';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 紙';

  @override
  String get ozetHizliAksiyon => '概要と素早いアクション';

  @override
  String get profilEkraninizda => 'プロフィール画面で';

  @override
  String get enCokBegeniAlan => '最も好きな著者';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'バルクメッセージ';

  @override
  String get ask => '#愛';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - 管理 - コーデックス';
  }

  @override
  String get silindi => ']!) (削除されました)';

  @override
  String get etkilesim => 'インタラクション';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - 発見 - コーデックス';
  }

  @override
  String get matchprofile => 'マッチプロファイル';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor => '公開されたストーリーはありません。コーディも独立';

  @override
  String get butonunuKullanarakDilediginizYazari => 'ボタンを使用して、希望する著者を招待できます。';

  @override
  String get platformOzeti => 'プラットフォームの概要';

  @override
  String get sessizOkumaOdasiSilent => 'サイレントリーディングルーム（サイレントラウンジ）';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'こんにちは、$characterName です。これは私の声です。';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      '[プロファイル] > [設定] > [言語] セクションで、アプリケーション言語をトルコ語、英語、またはその他のサポートされている言語の間で変更できます。';

  @override
  String get kesifAkisi => 'ディスカバリーストリーム';

  @override
  String get str14GunlukOkumaGrafigi => '14日間の読書チャート';

  @override
  String get marsGunlukleri => 'マーズ・クロニクルズ';

  @override
  String get ruscaRu => 'ロシア語 (RU)';

  @override
  String get str2534Yas => '25～34歳';

  @override
  String get sikSorulanSorular => 'よくある質問';

  @override
  String get sicakKumlarVeUcsuz => '暖かい砂浜とどこまでも広がる海…水平線にシルエットが浮かび上がります。';

  @override
  String get toplamOkunma => '合計読み取り数';

  @override
  String genderprofiledata(Object profileData) {
    return '- 性別=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      '著者を購読するには、Codex モバイル アプリケーションから購読してください。';

  @override
  String get tiktokKullaniciAdi => 'TikTokのユーザー名';

  @override
  String get kapali => '閉店';

  @override
  String get kapakResmiIcin169 =>
      'カバー画像には、16:9 比率 (ワイドスクリーン) の高解像度画像 (例: 1920x1080px) を選択することをお勧めします。';

  @override
  String get emelKadin => 'エメル(女)';

  @override
  String get esyazar => '共著者';

  @override
  String get profilepic => 'プロフィール写真';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen でユーザー カウンターを更新できませんでした: $e';
  }

  @override
  String get onYourProfileScreen => 'プロフィール画面で、 をタップします';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'ストリーミングの推奨事項: %$completionRate。最初の章ではクリフハンガー（好奇心要素）率を強化できます。';
  }

  @override
  String get yeniEklenenler => '新しく追加された';

  @override
  String get insiraSeuEmailPara => '再定義リンクの受信時に電子メールを送信します。';

  @override
  String get authorsCanConvertA =>
      '著者は、ロックされた章からのコイン収益の一部を実際のお金に変換できます。ウォレット画面では、総収入、税控除、純利益を確認できます。最低しきい値に達したら、出金リクエストを送信できます。';

  @override
  String get enCokYorumAlan => '最も多くのコメントを寄せた著者';

  @override
  String get abonelik => '定期購入';

  @override
  String get tekrarGonderSecondss => '再送信 (秒秒)';

  @override
  String get appleAppStoreGuvenli => 'Apple App Store の安全な支払い (StoreKit)';

  @override
  String get cince => '🇨🇳 中国語 (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'おめでとうございます！あなたは $widget.storyTitle の公式エンジェル投資家になりました!';
  }

  @override
  String get okumakIcinGirisYapin => 'ログインして読む';

  @override
  String get yayindanAl => '取得';

  @override
  String get oglu => '息子';

  @override
  String get stratejikOyunlarOynarim => '戦略的なゲームをプレイします';

  @override
  String tokenHatasiE(Object e) {
    return 'トークンエラー: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$コイン';
  }

  @override
  String get herKarakterIcinFarkli =>
      'キャラクターごとに異なる音声を選択します。 TTS の読み上げ中、ダイアログはペアになった音声で自動的に読み上げられます。';

  @override
  String get kizi => '娘';

  @override
  String get hazirDegradeTemalari => 'すぐに使えるグラデーションテーマ';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length 段落';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'ライブラリ操作エラー: $e';
  }

  @override
  String get ayarlarCodex => '設定 - コーデックス';

  @override
  String get eYukselterekNetGelirinizi => '増加することで純利益が 60% 増加します';

  @override
  String get telifSecin => '著作権を選択してください';

  @override
  String get anaKategori => 'メインカテゴリー';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      '例: 新しいエピソードへの 1 週間の早期アクセス、キャラクターに名前を付ける権利...';

  @override
  String kurCekmeHatasiE(Object e) {
    return '為替レート引き出しエラー: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'プラットフォーム エラー (音楽): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: 初期化が 15 秒後にタイムアウトしました';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'オプションを使用してください。ブロックしたユーザーは、[設定] > [ブロックされたユーザー] で管理できます。';

  @override
  String get okunmaOrani => '読み取り速度';

  @override
  String get brutKazanc => '総収益';

  @override
  String get amerikaBirlesikDevletleri => '米国';

  @override
  String get kullaniciAdinizi2Haftada =>
      'ユーザー名は 2 週間ごとに変更できます。 2週間以内に古い名前に戻すことができます。';

  @override
  String get cormorantGaramond => '鵜のガラモンド';

  @override
  String bildirimServisiHatasiE(Object e) {
    return '通知サービス エラー: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'メールアドレスが正常に認証されました。';

  @override
  String get kufur2 => '悪口2';

  @override
  String get telifHakki => '著作権';

  @override
  String get konumSehir => '場所 / 都市';

  @override
  String get gorselYuklenemedi => '画像のロードに失敗しました';

  @override
  String get henuzYayinlanmisVeyaKayitli => 'まだリリースまたは録画されたエピソードはありません';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: 要件のチェックが失敗したかタイムアウトしました: $e';
  }

  @override
  String get tartismalarCodex => 'ディスカッション - コーデックス';

  @override
  String get yazarlikAraclari => '筆記用具';

  @override
  String get kapi => 'ドア';

  @override
  String get birArkadasinSeniHayal => '友人があなたを失望させました。何をするにしても？';

  @override
  String get okurunSecimineGoreVaracagi => '読者の選択に応じて 2 つの異なる結末を書きます。';

  @override
  String get coinSales => 'コインと販売';

  @override
  String get ucretsizEser => '自由な仕事';

  @override
  String hataOlustuE1(Object e) {
    return 'エラーが発生しました: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'また後で会いましょう! 👋';

  @override
  String get iletisim => 'お問い合わせ';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return '写真アップロード エラー: $e';
  }

  @override
  String get telifHakkiLisansi => '著作権ライセンス';

  @override
  String get muzikBittiVeDurdu => '音楽が終わって止まった。';

  @override
  String get altMenudeki => 'サブメニュー内';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Zurücksetzen を email にリンクしてください。 Bitte Spam-Ordner prüfen。';

  @override
  String get bilinmeyenKullanici => '不明なユーザー';

  @override
  String get seninleEtkilesimeGecti => 'あなたとやり取りしました';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return '日付: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13～17歳';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'ボタンをクリックすると、ストーリーをライブラリに追加できます。ライブラリは、リーディング リスト (保存したストーリー) とダウンロード (オフラインで読むためにダウンロードしたストーリー) の 2 つの部分で構成されます。';

  @override
  String get paraCekmeTalepleri => '出金リクエスト';

  @override
  String get silver1 => 'シルバー';

  @override
  String get basliksiz => '無題';

  @override
  String get enCokBegenilenler => '最も気に入った';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'ストア エラー: $response.error';
  }

  @override
  String get tanitimlar => '🎬 プロモーション';

  @override
  String get ortakYazarAraEkle => '共著者の検索と追加';

  @override
  String get yazarlikStudyosu => 'ライティングスタジオ';

  @override
  String get durumuDiplomatikCozmeyeCalisirim => '私は外交的に状況を解決するよう努めます。';

  @override
  String get ozelLinkBasligi => 'カスタムリンクタイトル';

  @override
  String get okuyucuReaksiyonlariDuygu => '読者の反応 (感情)';

  @override
  String profileInitErrorE(Object e) {
    return 'プロファイル初期化エラー: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'スポンサーシップのプロセスを完了できませんでした。資金が不足している可能性があります。';

  @override
  String get hikayeyiYayinla => 'ストーリーを公開する';

  @override
  String durdurmaHatasiE(Object e) {
    return '停止エラー: $e';
  }

  @override
  String get yazarTavsiyesi => '著者の推薦';

  @override
  String get henuzBirOrtakYazar => '共著者はまだ追加されていません。';

  @override
  String get abonelikAppStoreUzerinden =>
      'サブスクリプションは App Store を通じて管理されます。有効期限の少なくとも 24 時間前にキャンセルしない限り、自動的に更新されます。';

  @override
  String get maraton => 'マラソン';

  @override
  String get characterdescription => 'キャラクター説明';

  @override
  String get karakterEskiSatoyaGirmeli => 'キャラクターは古い城に入るべきですか、それとも森に逃げるべきですか?';

  @override
  String get ilkMesajiGondererekSohbeti => '最初のメッセージを送信して会話を始めましょう。';

  @override
  String get uykudanOnceSurukleyiciGizem => '寝る前に夢中になれるミステリーとスリラーの物語';

  @override
  String get yayinlananHikayeler => '公開されたストーリー';

  @override
  String get newprofileimage => '新しいプロフィール画像';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'ステップ $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'オプションを使用してください。あなたの引用はストーリーの表紙を備えたスタイリッシュなビジュアルとして作成され、ソーシャル メディアで共有できます。';

  @override
  String get cokDilliDuyuruSistemi => '多言語アナウンスシステム';

  @override
  String get okumaDeneyiminiziBirUst => '読書体験を次のレベルに引き上げましょう';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories ストーリー • $fmt(フォロワー) 人のフォロワー';
  }

  @override
  String get hizliAtlanan => '⚡ クイックスキップ';

  @override
  String get profilCodex => 'プロフィール - コーデックス';

  @override
  String get estetikOkumaTemalariPastel => '美的読書テーマとパステルモード';

  @override
  String usernameprofiledata(Object profileData) {
    return '- ユーザー名=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => '作品の価格設定';

  @override
  String get askinBinbirTonu => '千の愛の色合い';

  @override
  String get fransizcaFr => 'フランス語 (フランス)';

  @override
  String get kaldir => '削除';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'プレミアムプロバイダー';

  @override
  String get secenekA => 'オプションA';

  @override
  String get incele => 'レビュー';

  @override
  String get enviamosUmLinkDe =>
      'email の検証リンクを参照してください。 Verifique sua caixa de entrada (e pasta de spam) e clique リンクなし。';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'ディスカッションは、コミュニティのメンバーがストーリーや一般的なトピックについて投稿できるフォーラム エリアです。投稿を作成したり、コメントしたり、他の投稿に「いいね」を付けたり、参加したりできます。';

  @override
  String get haftaninEnIyileri => '今週のベスト';

  @override
  String get acikTema => 'オープンテーマ';

  @override
  String get turkiye => 'トルコ';

  @override
  String get sesli => '大声で';

  @override
  String get tuzagaDustugunuSanmistinAma => '閉じ込められたと思ったら、そこは高度な地下都市だった…。';

  @override
  String get ispremiumonly => 'プレミアムのみです';

  @override
  String get enAktifAksam => '最も活発になる: 夕方';

  @override
  String get gezinmekIcinYonTuslari => '矢印キー/スペースバーで移動';

  @override
  String get narrationBasariylaYuklendi => 'ナレーションが正常にアップロードされました。';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().milli秒後エポック.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return '画像選択エラー: $e';
  }

  @override
  String get topluSistemMesaji1 => 'バルクシステムメッセージ';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return '段落.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'タイムトラベル';

  @override
  String configDinlemeHatasiE(Object e) {
    return '構成リスニング エラー: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return '追加されたマーカー: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [診断] ProfileCheckWrapper -> 読み込み中の足場を返す';

  @override
  String get kullaniciDilDagilimi => '🌐 ユーザー言語の配布';

  @override
  String get hikayeninBirSonrakiBolumunde => '物語では次に何が起こるでしょうか？';

  @override
  String get yazarAbonelikSistemineKatilip =>
      '著者購読システムに参加して申請書を提出し、読者からのサポートを受けることができます。あなたの申請は管理者によって審査されます。';

  @override
  String get bagimsizCody => '独立したコーディ';

  @override
  String konumHatasiE(Object e) {
    return '位置エラー: $e';
  }

  @override
  String get isiHaritasiIcinHenuz => 'ヒート マップについてはまだ公開されたセクションがありません。';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'パスワード リセットのリンクが email に送信されました。受信箱とスパムフォルダーを確認してください。';

  @override
  String get yazmayaDevamEtmekIcin => 'クリックして書き込みを続ける';

  @override
  String get yorumunuBegendi => ' さんがあなたのコメントに「いいね」をしました。';

  @override
  String get studyoAraclari => 'スタジオツール';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      '暗闇が近づいています、準備をしなければなりません。';

  @override
  String get turkce => '🇹🇷トルコ語';

  @override
  String get yeniKoleksiyonOlustur => '新しいコレクションの作成';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'おめでとうございます！あなたは森の奥深くで失われた宝物を見つけて金持ちになりました。';

  @override
  String get yazarAbonesi => '著者 購読者';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'ブロックしたいユーザーのプロフィールページに移動し、メニューから';

  @override
  String get ozelLinkUrl => 'カスタムリンクURL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'ライブラリチェックエラー: $e';
  }

  @override
  String get str1Bolum1 => 'パート 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase の初期化に失敗しました - 認証をスキップしています';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] あなたの投稿を引用しました: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => '調停者 — みんなが幸せでありますように';

  @override
  String get turkceAhmetemel => 'トルコ語 (アフメット/エメル)';

  @override
  String get codexKullanimKosullariVe => 'Codex の利用規約とコミュニティ ガイドライン。';

  @override
  String get coinGelir => 'コインと収入';

  @override
  String get devamEtmekIcinRecord => '続行するには\\記録してください。';

  @override
  String get hazirlaniyor => '準備中...';

  @override
  String get moderasyonBasvuru => '節度と適用';

  @override
  String get codexAiLetsYou =>
      'Codex AI では、人工知能を使用してストーリーの登場人物とチャットできます。 AI モデル (Codex AI 2B) は完全にデバイス上で実行され、インターネットを必要とせず、データが携帯電話の外に出ることはありません。ストーリー詳細ページからキャラクターチャットにアクセスします。';

  @override
  String get iniKesfet => '発見する';

  @override
  String get platformIstatistikleri => 'プラットフォームの統計';

  @override
  String get charactername => 'キャラクター名';

  @override
  String get hesabiniziKaliciOlarakSilin => 'アカウントを完全に削除します。この操作は元に戻すことができません。';

  @override
  String get sadeceAbonelerIcin => '購読者限定';

  @override
  String get buyuBilgiGuctur => '魔法 — 知識は力です';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'オリジナル シリーズのストーリーの一部の章はロックされている場合があります。これらのセクションはコインを消費して開くことができます。ロックされたセクションをクリックすると、必要なコインの量が表示されます。資金が足りない場合は、コインストアにアクセスしてください\\';

  @override
  String get ilgiAlanlariTurler => '興味とジャンル';

  @override
  String get ozelAbonelikSistemiIle => '特別なサブスクリプション システムで収入を生み出し始めましょう。';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Codex で作成';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return '合計 $sortedEntries.length 個の異なる言語';
  }

  @override
  String get firstappearance => '初登場';

  @override
  String get kalabaliklaraIlhamVerdigini => '群衆にインスピレーションを与える';

  @override
  String get toplamOkunma1 => '合計読み取り数';

  @override
  String get secenekEklenmemisYolKesik => '選択肢が追加されていません（行き止まり）';

  @override
  String get oGeceSokakLambalari1 => 'その夜、街灯は消えなかった。しかし、闇はこれまで以上に鋭かった。';

  @override
  String get ask1 => '愛';

  @override
  String get hikayenizeCarpiciBirIsim => 'ストーリーに印象的な名前を付けます';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName への特別なメッセージ';
  }

  @override
  String get henuzBirBolumYok => 'まだ章がありません';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'メッセージ - コーデックス';

  @override
  String get kullaniciAdiHandle => 'ユーザー名 (@ハンドル)';

  @override
  String get appStoreUzerinden => 'App Store経由';

  @override
  String get anaKarakterler => '主な登場人物';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost コイン';
  }

  @override
  String get baslik => 'タイトル *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return '最も投票が多かった選択肢に従って、著者が次の章を書きます! ($poll.totalVotes 票が投じられました)';
  }

  @override
  String get efektlerUygulaniyor => 'エフェクトが適用されます...';

  @override
  String get muzikManuelOlarakDurduruldu => '音楽は手動で停止されました。';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      '読者を惹きつける短い説明を書きます。これはあなたのストーリーのショーケーステキストです...';

  @override
  String get hikayeTaslagaAlindi => 'ストーリーの下書き';

  @override
  String hataEmessage(Object e) {
    return 'エラー: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(エンジン始動に失敗しました)';

  @override
  String get icgudumeGuvenirim => '私は自分の本能を信じます';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost Coin でロックを解除する';
  }

  @override
  String get kahramaninZihninden => '英雄の心から';

  @override
  String get enCokOkunanlar => 'よく読まれている';

  @override
  String get birKullanici => 'ユーザー';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'はい！著者は、章に音声メモを追加できます。読者は章を読みながら著者の音声メモを聞くことができます。この機能により、リーダーとライターの絆が強化されます。';

  @override
  String get fransizcaFrancais => '🇫🇷 フランス語 (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return '構成ロード エラー: $e';
  }

  @override
  String get populerYazarlar => '人気の著者';

  @override
  String get yeniKurgulariniYazBolumlerini => '新しいフィクションを書き、章を指示し、読者を増やします。';

  @override
  String yorumHatasiE(Object e) {
    return 'コメントエラー: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar => '情熱的な愛、忘れられない出会い、そして激しい感情';

  @override
  String get premiumOnly => 'プレミアムのみ';

  @override
  String get seniEnIyiTanimlayan => 'あなたを最もよく表す特徴はどれですか?';

  @override
  String get uyeliginizAktif => 'あなたのメンバーシップは有効です';

  @override
  String get cografiKonum => '地理的位置';

  @override
  String get kararNoktasi => '決定点';

  @override
  String get example1WeekEarly => '例: チャプターへの 1 週間の早期アクセス、キャラクターの命名権...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      '左側のパネルを使用してメッセージングを開始するか、新しい会話を開きます。';

  @override
  String get editorunVitrini => '編集者のショーケース';

  @override
  String get paylastiginBirSeyiBegendi => 'あなたが共有したものを気に入った';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz => 'このユーザーと対話することはできません。';

  @override
  String get str0Coin => ']?? 0コイン';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count ユーザー (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => '助けを呼ぶ';

  @override
  String get buyuluKralliklarEjderhalarVe => '魔法の王国、ドラゴン、そして伝説の旅';

  @override
  String get bolumBitirmeOrani => '学科修了率';

  @override
  String get yetersiz => '不十分です';

  @override
  String get alintiBegeni => '引用/いいね';

  @override
  String get sonAktiviteler => '最新の活動';

  @override
  String get codexOrijinal => 'CODEX オリジナル';

  @override
  String get ingiltere => 'イングランド';

  @override
  String get dogrulanmisYazarRozetiAlarak => '認証済み著者バッジを取得して、信頼性を高めます。';

  @override
  String get gunlukOkuma => '毎日の読書';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      '絵文字を使用した魅力的な通知を送信して、ユーザーをアプリに引き付けます。';

  @override
  String get bolumSonunaOkuyucularinOy => 'セクションの最後に読者が投票できるアンケートを追加します。';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'テキスト抽出エラー: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return '出力エラー: $e';
  }

  @override
  String get yasDagilimi => '🎂 年齢分布';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return '収入に関するヒント: コンバージョン率は $conversionRate.toStringAsFixed(1)% です。エピソードあたりのコインコスト: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'プレミアム ステータス チェックに失敗しました: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 性別分布';

  @override
  String get birKullanici1 => 'ユーザー';

  @override
  String get henuzBirMesajlasmaGecmisi => 'まだメッセージ履歴はありません。';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM リスナー エラー: $e';
  }

  @override
  String get normalBolumUcreti => '通常区間料金';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'ストーリーの説明はまだ追加されていません。';

  @override
  String get sesNetlestirme => '音声の明瞭化';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'カバー画像選択エラー: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length コレクションに追加';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name を送信しました!';
  }

  @override
  String get seviyeAtladin => 'レベルアップしました! 🎉';

  @override
  String get birGruptaHangiRolu => 'グループ内でどんな役割を果たしていますか？';

  @override
  String get finansMagaza => '財務と店舗';

  @override
  String get sagUstMenudekiCekmece1 =>
      '右上のメニューのドロワー メニューからテーマのトグル スイッチを使用して、ナイト モードとデイ モードを切り替えることができます。';

  @override
  String get enCokTakipciliYazarlar => '最もフォローされている著者';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => '彼は自分の役をプレゼントしてくれました！';

  @override
  String get firtinaHerSeyiYok => '嵐はすべてを破壊しました。あなたは今、この島の新しい支配者です...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Codex アプリでこの素晴らしいインタラクティブなストーリーをお読みください: $storyTitle';
  }

  @override
  String get akisKayip => 'フローとロス';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'トレンド取得エラー: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'まだ経歴は追加されていません。';

  @override
  String get coinprice => 'コイン価格';

  @override
  String get sonYildizGemisi => '最後のスターシップ';

  @override
  String get iyiBirBaslikVe => '適切なタイトルと要約は、読者の興味を 60% 高めます。短くて魅力的な文章を書きましょう。';

  @override
  String get profileimg => 'プロフィール画像';

  @override
  String get ozgurluk => '自由';

  @override
  String get cikarsanizKaydinizSilinecekEmin => '退会された場合、登録は削除されます。本気ですか？';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      '特別なプレミアムバッジがプロフィールとコメントに表示されます。';

  @override
  String get isvicre => 'スイス';

  @override
  String bolumDocid(Object doc) {
    return 'セクション $doc.id';
  }

  @override
  String get enCokYorumlananlar => '最もコメントが多かった';

  @override
  String get kizilGezegendeYasaminIlk => '赤い惑星での生活の第一歩。';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'チャット作成エラー: $e';
  }

  @override
  String get buBolgeHakkindaHenuz => 'この地域に関する詳細な年代記や記述はまだありません。';

  @override
  String get yukle => 'アップロード';

  @override
  String get efsaneOlarakHatirlananBir => '伝説として記憶される英雄とともに';

  @override
  String get hataOlustu1 => 'エラーが発生しました:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'ゼロから始めることも、既製のテンプレートを使用して数秒でストーリーを設定することもできます。';

  @override
  String get girisYapKayitOl => 'ログイン/サインアップ';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'フォアグラウンドで受信したメッセージ: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => '部屋の名前を変更';

  @override
  String get onemliBilgilendirme => '⚠️重要な情報';

  @override
  String get isimsizDugum => '無題のノード';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 か月前';
  }

  @override
  String get hesapSifreniziGuvenliBir => 'アカウントのパスワードを安全に更新してください。';

  @override
  String get henuzOkumaGecmisinizYoknbir => 'まだ読書履歴がありません。\\nストーリーを読み始めてください!';

  @override
  String bolumI11(Object i) {
    return 'セクション $i + 1';
  }

  @override
  String get riskliTerkNoktasi => '危険な放棄ポイント';

  @override
  String get gizliGucSessizceHallederim => '秘められた力 静かに扱います';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      '目を開けると、そこは見知らぬ島だった。あなたの前には2つの道があります...';

  @override
  String hosGeldinUsername(String userName) {
    return 'ようこそ、$userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google ログイン エラー: $e';
  }

  @override
  String get cikVeSil => '終了して削除';

  @override
  String get codexIkiAnaHikaye =>
      'Codex では、2 つの主要なストーリー形式を提供しています。\\n\\n• 通常のストーリー: 従来の書籍スタイルで章を作成します。\\n• チャット ストーリー: メッセージング形式 (WhatsApp 形式のダイアログ) でストーリーテリングを行います。\\n\\n両方の形式で章を追加、編集、公開できます。';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium の月額サブスクリプションは次の内容を提供します:\\n\\n• 広告なし体験\\n• 毎月 45 Codex コイン\\n• プロフィールとコメントに限定プレミアム バッジ\\n\\nサブスクリプションは Google Play を通じて管理されます。';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X ユーザー名';

  @override
  String get bolumSayisi => '話数';

  @override
  String get kitaplikta => '図書館で';

  @override
  String get okurunYapabilecegi2Farkli => '読者が下せる異なる決定を 2 つ挙げてください。';

  @override
  String get yazarOnaylariMaviTik => '著者の承認 (青のチェックマーク)';

  @override
  String get yayinlananHikaye => '公開されたストーリー';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      '上をクリックすると、アプリケーションを開いたユーザーに特別なお知らせが表示されます。';

  @override
  String get yayinlaniyor => '公開中...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price コイン/月';
  }

  @override
  String get farkliHesaplaGirisYap => '別のアカウントでログイン/ログアウトする';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'このメッセージは、プラットフォーム上のすべてのユーザーに例外なく送信されます。慎重にご使用ください。';

  @override
  String get zamanDaraliyorGercegiBulabilecek => '時間がなくなりつつあります。真実は見つかるでしょうか？';

  @override
  String get yazarStudyosu1 => 'ライタースタジオ';

  @override
  String get secki => '選択';

  @override
  String get danismanPlanYaparim => 'コンサルタント — 計画を立てます';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      '宇宙の果てに立ったとき、振り返るものは何も残っていなかった。ただのささやきと輝く思い出。';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'ボイスメモアップロードエラー: $e';
  }

  @override
  String get herTurluSoruVe => 'ご質問やご提案がございましたら';

  @override
  String get sessizOdadakiOkurlarlaSenkronize => '小雨と静かな部屋で読者と同期するローファイなリズム';

  @override
  String get profilCodex1 => ' - プロフィール - コーデックス';

  @override
  String muzikCalmaHatasiE(Object e) {
    return '音楽再生エラー: $e';
  }

  @override
  String get tapTheCommentIcon =>
      '閲覧画面の下部にあるコメント アイコンをタップして、その章に関するコメントを書き込みます。段落を選択して、その特定のセクションに直接インライン コメントを残すこともできます。';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return '昨日 $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 アイレスト (ブルーライトフィルター)';

  @override
  String get podcastTarzi => 'ポッドキャストスタイル';

  @override
  String get tumHikayeler => 'すべてのストーリー';

  @override
  String get baslangic => 'スタート';

  @override
  String get kararAnketiEkle => '意思決定アンケートを追加';

  @override
  String get buttonInTheBottom =>
      '下部メニューの ボタンをクリックして新しいストーリーを作成します。タイトル、表紙画像、カテゴリ、タグ、キャラクター情報を追加します。次に、次のいずれかを選択します';

  @override
  String get dileGoreBildirimGonder => '言語で通知を送信する';

  @override
  String get anaSayfadaVeyaKesfet =>
      'ホームページまたは「探索」セクションでストーリーをクリックします。ストーリー詳細ページでは';

  @override
  String get oGeceSokakLambalari2 => 'その夜、街灯は消えなかった。しかし、闇はかつてないほど鋭かった…';

  @override
  String get interaktif => 'インタラクティブ';

  @override
  String get codexYazari => 'コーデックスの著者';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: スワイプの読み取りエラー (ルールのチェック): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'この著者を購読すると、独占的なエピソード、舞台裏のコンテンツ、および著者コミュニティの特権にアクセスできるようになります。';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHours 秒前';
  }

  @override
  String get comez => '初心者';

  @override
  String get introduceTuCorreoPara => '安全な環境を維持するためのレシーバーを紹介します。';

  @override
  String get dileGoreBildirim => '言語別通知';

  @override
  String get topluAlimdaBolumUcreti => 'まとめ買いの場合の手数料';

  @override
  String get fotograf => '写真';

  @override
  String get donusumOrani => 'コンバージョン率';

  @override
  String get kategoriSecin => 'カテゴリを選択してください';

  @override
  String get netGelirYazaraKalan => '純利益（著者への残金）';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'オーディオナレーションのある章では、プレミアムオーディオプレーヤーが開きます。カラオケスタイルのテキストトラッキング、イコライザー、ブックマーク、速度制御、スリープタイマー、ダウンロードなどの機能を提供します。';

  @override
  String get geceOkumalari => '夜の読書';

  @override
  String get ahmetYilmaz => 'アフメト・ユルマズ';

  @override
  String get anExclusiveBadgeAppears => '専用のバッジがプロフィールとコメントに表示されます。';

  @override
  String get profileimageurl => 'プロフィール画像URL';

  @override
  String get thisStoryIsFree => 'この物語は無料です。コインを獲得するには、設定で価格オプションを変更してください。';

  @override
  String get kullaniciDuzeltildi => '] ユーザーが修正しました。';

  @override
  String get buradaHerSeyGorundugunden => 'ここではすべてが見た目とは大きく異なります...';

  @override
  String get genelBakis => '概要';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'エラー: $e';
  }

  @override
  String get secenekB => 'オプション B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:言った|彼は尋ねた|叫んだ|ささやいた|言った)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] コーデックスコイン';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins はアプリ内仮想通貨です。次の方法でコインを獲得できます:\\n\\n• 毎日ログイン\\n• ストーリーを読む\\n• 離れる\\n• 実績バッジを獲得する\\n• リーダーボードで上位にランクされる\\n\\nGoogle Play 経由で Coin Store からコインを購入することもできます。';

  @override
  String get yonetDuzenle => '管理と編集';

  @override
  String get sonSoruSeninHikyen => '最後の質問: あなたの物語はどのように終わるべきですか?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'ボタンを押すと読み上げを開始できます。閲覧画面では文字サイズ、フォント、行間、閲覧テーマ（ライト、ダーク、セピア、ペーパー）を変更できます。';

  @override
  String get tamamlandi1 => '完成した';

  @override
  String get takipciler => 'フォロワー';

  @override
  String get dugum => 'ノード';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      '私たちに参加して、独自のストーリーを書いたり、コミュニティで議論したりしてください。';

  @override
  String get premiumEserinizBulunmuyor => 'プレミアムな作品はありません';

  @override
  String get huzun => '#悲しみ';

  @override
  String get buyukSavaslarVeZaferler => '素晴らしい戦いと勝利';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [診断] ProfileCheckWrapper -> CompleteProfileScreen を返す';

  @override
  String get takipEt => 'フォローする';

  @override
  String get noPremiumStoriesYet => 'プレミアムストーリーはまだありません';

  @override
  String get turkceTr => 'トルコ語 (TR)';

  @override
  String get islemler => '取引';

  @override
  String get dengeliOkuma => 'バランスのとれた読書';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor => '過去の影が私たちを追いかけます...';

  @override
  String get ortKalmaSuresi => '平均滞在期間';

  @override
  String get kufur1 => '悪口1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'セクション: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'この作者をサポートして、より良い物語を生み出し、新しい世界を創造できるようにしてください。 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      '公開されているあなたのストーリーにあなたのストーリーをリンクします。';

  @override
  String get aktifKullanicilarGorecek => 'アクティブ (ユーザーに表示されます)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders はこのセクションを読み取ります';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - 発見 - コーデックス';
  }

  @override
  String get butonunaTiklayin => 'ボタンをクリックします。';

  @override
  String get sanaAnlatmamGerekenBuyuk => '皆さんにお伝えしたい大きな秘密があります…🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '現在 $widget.readerCount 人がこのストーリーを一緒に読んでいます';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - ディスカッション - コーデックス';
  }

  @override
  String get channelNameOnProfile => 'プロフィールのチャンネル名';

  @override
  String initialMessageHatasiE(Object e) {
    return '最初のメッセージ エラー: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => '1 日のアクティブな読書時間';

  @override
  String get profilimCodex => '私のプロフィール - コーデックス';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'をクリックすると、読んだすべてのストーリー、中断した最後のエピソード、読書時間を確認できます。';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [診断] ProfileCheckWrapper -> メイン画面に戻ります!';

  @override
  String get bunuOkuyanlarSunuDa => 'これを読んだ人はこれも読んでいます';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'ユーザーがアプリケーションまたは Web サイトを開いたときに表示されるアナウンス、その期間、表示/クリック率をここで管理します。';

  @override
  String get banaGercektenGuveniyorMusun => '本当に私を信じていますか？';

  @override
  String get yazaski => 'サマーラブ';

  @override
  String get kagit1 => '紙';

  @override
  String get chaptersWithAudioNarration =>
      'オーディオ ナレーション付きのチャプターでは、カラオケ スタイルのテキスト トラッキング、イコライザー、ブックマーク、速度制御、スリープ タイマー、ダウンロード オプションを備えたプレミアム オーディオ プレーヤーが開きます。';

  @override
  String get isimsizEser => '無題の作品';

  @override
  String get henuzHikayeBulunamadi => 'まだストーリーが見つかりません';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - 探索 - コーデックス';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      '目を閉じたときに聞こえる音は、実は過去の静かな叫び声です。';

  @override
  String get kullaniciYok => 'ユーザーがいません!';

  @override
  String get str1824Yas => '18～24歳';

  @override
  String get yorumOrani => 'コメント率';

  @override
  String get isimsizKitap => '無題の本';

  @override
  String get muzikJustaudioIleBaslatildi => '音楽はjust_audioから始まりました。';

  @override
  String get terkNoktasi => '🔴放棄ポイント';

  @override
  String get italya => 'イタリア';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~\$計算された割引コイン付きチャプターあたりの価格';
  }

  @override
  String get sistemYapilandirma => 'システムと構成';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes 分前';
  }

  @override
  String get bosZamanlarindaNeYaparsin => '余暇には何をしますか?';

  @override
  String get ara => '検索...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours 時間前';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned';
  }

  @override
  String get acilisPopupDuyurulari => 'ポップアップアナウンスを開く';

  @override
  String get zorBirKararVermek => '難しい決断をしなければなりません。何をするにしても？';

  @override
  String get paylastiginBirSeyiBegendi1 => '] さんは、あなたが共有したものを気に入っています。';

  @override
  String get profilepicurl => 'プロフィール写真URL';

  @override
  String get satodakiGizliKapiyiAcsin => '城の秘密の扉を開けてもらいましょう';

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
  String get ornBolum4tenDiyalog => '例：第4章の忘れられない対話...';

  @override
  String get profilFotografiSubtitle => 'ストーリーやコメントに表示される円形のアバター。';

  @override
  String get kapakFotografiSubtitle => 'プロフィールの最上部に表示されるワイド画像。推奨：1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName さんから「$chapterTitle」のチャプターがプレゼントされました！';
  }

  @override
  String get birOkur => 'ある読者';

  @override
  String get codysStudyo => 'CODY\'S スタジオ';

  @override
  String get yeniCodysTeaserOlustur => '新しい Cody\'s ティーザーを作成';

  @override
  String get codysYayinla => 'Cody\'s を公開';

  @override
  String get codysTeaseriniKesfetteYayinla => '見つけるページで Cody\'s ティーザーを公開';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. ストーリーの連携（任意）';

  @override
  String get hikayeBaglantisiSubtitle => 'Cody\'s ティーザーを公開済みのストーリーに関連付けます。';

  @override
  String get alintiTeaserMetni => '2. 引用＆ティーザーテキスト';

  @override
  String get yazarNotuAciklama => '3. 著者ノート / 説明（任意）';

  @override
  String get gorselDegradeTasarimi => '4. ビジュアル＆グラデーションデザイン';

  @override
  String get bagimsizCodys => '独立した Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      '公開済みのストーリーがありません。独立して Cody\'s を公開することもできます。';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Cody\'s を共有するにはログインする必要があります。';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s が正常に公開されました！🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s を作成 - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'ノード「$title」を削除してもよろしいですか？';
  }

  @override
  String dugumSilindi(String title) {
    return '「$title」が削除されました。';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Codex アプリでこの素晴らしいインタラクティブストーリーを読もう: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      '読者を魅了する短い説明文を書いてください。これはストーリーの紹介文です...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'パスワードを作成できませんでした: $error';
  }

  @override
  String get buradanBaslaUst => '1. ここからスタート';

  @override
  String get hikayeSonuUst => 'ストーリーの結末';

  @override
  String get kararNoktasiUst => '分岐点';

  @override
  String get son => '結末';

  @override
  String get eksik => '不足';

  @override
  String get baslikZorunlu => 'タイトル *';

  @override
  String get kategoriZorunlu => 'カテゴリー *';

  @override
  String get dilZorunlu => '言語 *';

  @override
  String get hedefKitle => '対象読者';

  @override
  String get kapakResmiUst => 'カバー画像';

  @override
  String get orijinal => 'オリジナル';

  @override
  String get isimsizHikaye => '無題のストーリー';

  @override
  String get azOnce => 'たった今';

  @override
  String get begen => 'いいね';

  @override
  String get yorum => 'コメント';

  @override
  String get hediye => 'ギフト';

  @override
  String get geri => '戻る';

  @override
  String get yetiskin => '成人向け';

  @override
  String get karakterler => 'キャラクター';

  @override
  String get evet => 'はい';

  @override
  String get hayir => 'いいえ';

  @override
  String get genel => '一般';

  @override
  String get detaylar => '詳細';

  @override
  String get ayarlar => '設定';

  @override
  String get yeniHikayeOlustur => '新しいストーリーを作成';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin => 'ストーリーの基本情報を設定します';

  @override
  String get anonim => '匿名';

  @override
  String get bolumlerUpper => '章';

  @override
  String get yazarUpper => '著者';

  @override
  String get yorumlarUpper => 'コメント';

  @override
  String get duetBadge => 'デュエット';

  @override
  String get interaktifUpper => 'インタラクティブ';

  @override
  String get goruntulenmeStat => '閲覧数';

  @override
  String get begeniStat => 'いいね';

  @override
  String get yorumStat => 'コメント';

  @override
  String get kelimeStat => '単語数';

  @override
  String get okumaStat => '読書時間';

  @override
  String get yayinTarihiLabel => '公開日';

  @override
  String get durumLabel => 'ステータス';

  @override
  String get dilLabel => '言語';

  @override
  String get telifLabel => '著作権';

  @override
  String get hedefKitleLabel => '対象読者';

  @override
  String get kelimeSuffix => '語';

  @override
  String get dakikaSuffix => '分';

  @override
  String get saatSuffix => '時間';

  @override
  String bolumParam(Object number) {
    return '第$number章';
  }

  @override
  String get badgeOriginal => 'オリジナル';

  @override
  String get readsCountSuffix => '回閲覧';

  @override
  String get likesCountSuffix => 'いいね';

  @override
  String get collectionNightReadsTitle => '夜の読書';

  @override
  String get collectionNightReadsSubtitle => '就寝前のスリリングなミステリー＆サスペンス物語';

  @override
  String get collectionEpicWorldsTitle => 'エピックワールド';

  @override
  String get collectionEpicWorldsSubtitle => '魔法の王国、ドラゴン、そして伝説の旅';

  @override
  String get collectionHeartbeatTitle => '胸の高鳴り';

  @override
  String get collectionHeartbeatSubtitle => '情熱的な恋、忘れられない出会い、そして強い感情';

  @override
  String get tagTrailers => '🎬 予告編';

  @override
  String get tagAudio => '🎙️ 音声';

  @override
  String get tagNewDiscoveries => '✨ 新しい発見';

  @override
  String get startCodysFeed => 'Cody\'s フィードを開始';

  @override
  String get firstChapter => '第1章';

  @override
  String get untitledBook => '無題の本';

  @override
  String get tagGlobal => 'グローバル';

  @override
  String get enYeni => '最新';

  @override
  String get sonuc => '件の結果';

  @override
  String get aboutUs => '私たちについて';

  @override
  String get rules => 'コミュニティルール';

  @override
  String get contact => 'お問い合わせとサポート';

  @override
  String get legalNotice => '法的通知';

  @override
  String get aboutUsTitle => 'コーデックスについて';

  @override
  String get aboutUsContent =>
      'CODEX へようこそ - デジタル ストーリーテリングの未来\n\n1. 私たちは誰なのか\nCodex は、世界中の読者と著者向けに設計された、次世代のインタラクティブなストーリーの読書と創造的な執筆のプラットフォームです。没入型ビジュアル デザイン、ブランチベースの物語選択メカニズム、コミュニティ ディスカッション、クリエイターの収益化を、Web、iOS、Android で利用できるシームレスなクロスプラットフォーム エクスペリエンスに融合させます。\n\n2. インタラクティブな読書体験\n- 読者の選択: 主要な分岐点でストーリーラインを形成し、別の結末を探索します。\n- コーディの短い引用: カスタム グラデーション カードで作成された魅力的なストーリーの瞬間、引用、ティーザーを発見します。\n- オーディオとナレーション: 豊富なナレーション音声と臨場感あふれるサウンドトラック再生でストーリーを聞きます。\n- ライブディスカッションとインラインコメント: 章の段落内で他の読者とつながります。\n\n3. ライターとクリエイター向け\n- クリエイターの収益化: プレミアム チャプター ロック、読者への投げ銭、著者限定のサブスクリプションを通じて、ストーリーから収入を得ることができます。\n- Creator Studio: ストーリーの草案、キャラクター シートの管理、ブランチ ノードの設定、分析の追跡、チャプターのロック解除価格のカスタマイズを行います。\n- 認証済み著者バッジ: 評判を築き、話題の看板で見つけやすくなり、収益を銀行口座に直接引き出します。\n\n4. グローバルなアクセス性\nCodex は、即時翻訳とレスポンシブ Web デザインにより 60 の世界言語にローカライズされており、あらゆる大陸の語り手と読者に力を与えます。\n\n使命: あらゆる声にストーリーを伝え、読者に無限の没入型の世界を提供すること。';

  @override
  String get communityRulesTitle => 'コミュニティガイドラインとコンテンツルール';

  @override
  String get communityRulesContent =>
      'CODEX コミュニティのガイドラインとコンテンツ ポリシー\n最終更新日: 2026\n\n1. 敬意と安全\nCodex は、創造的な表現を歓迎するコミュニティです。当社は以下に対してゼロトレランスを維持します。\n- 人種、民族、宗教、障害、性別、性的指向を対象とした嫌がらせ、いじめ、脅迫、またはヘイトスピーチ。\n- 公開、個人情報の共有、または他の個人やクリエイターになりすます。\n\n2. 知的財産とオリジナル著作物\n- あなたは、Codex で公開されたオリジナルのストーリーに関する知的財産権を 100% 保持します。\n- 著作権で保護された作品を無断で盗用、コピー、翻訳、アップロードすることは固く禁じられています。\n- 著作権侵害を繰り返すと、アカウントが永久に停止され、コンテンツが削除されます。\n\n3. 成人向けコンテンツと機密性の高いコンテンツ\n- 成人向けのテーマ (暴力、露骨なロマンス、心理スリラー) を含むストーリーは、公開時に 18 歳以上向けのラベルを適切にタグ付けする必要があります。\n- ラベルのない露骨なコンテンツや未成年者への危害を伴うコンテンツは、直ちに完全に削除されます。\n\n4. フェアユースとコミュニティー行動\n- コメント セクション、ディスカッション掲示板、読書リストに宣伝リンクや無関係なコンテンツをスパム送信しないでください。\n- 読み取り指標の操作、人為的な投票数の増加、アカウントのボット化は厳しく禁止されています。';

  @override
  String get contactUsTitle => 'お問い合わせ＆ヘルプセンター';

  @override
  String get contactUsContent =>
      '助けが必要ですか、それとも質問がありますか?私たちはあなたのためにここにいます\n\n1. 公式サポートメール\n技術サポート、アカウントに関する問い合わせ、支払い/ウォレットに関する質問、または一般的なフィードバックについては、次のとおりです。\n- 電子メール: hello@codexstories.com\n- 通常の応答時間: 24 ～ 48 営業時間以内。\n\n2. 著者と検証のサポート\nあなたが認証済みバッジステータス、サブスクリプション収益パートナーシップ、または契約に関する問い合わせを申請しているライターの場合:\n- 件名の接頭辞: [著者サポート] または [検証リクエスト]\n- 送信先: hello@codexstories.com\n\n3. 著作権およびDMCA削除通知\nCodex のコンテンツが著作権を侵害していると思われる場合は、次の情報を提供してください。\n- 著作権で保護された作品の識別。\n- 侵害コンテンツの URL/リンク。\n- 所有権の証明と連絡先情報。\n- 件名を [DMCA Notice] として、hello@codexstories.com に送信します。\n\n4. 社会とコミュニティ\nプラットフォームの更新、執筆コンテスト、読書チャレンジについては、公式チャンネルをフォローしてください。';

  @override
  String get legalDisclosureFullContent =>
      '法的情報、収益化ポリシー、免責事項\n最終更新日: 2026\n\n1. デジタルコイン経済\n- Codex 内で購入したコインは、プレミアム チャプターのロックを解除したり、著者にヒントを与えたり、限定コンテンツにアクセスしたりするためにのみ使用される仮想アプリ内グッズです。\n- バーチャルコインは現金同等物を保持せず、払い戻しやプラットフォーム外への譲渡はできません。\n\n2. ライターの収入と引き出し\n- ロックされたチャプター、購読者パス、チップを通じてコインを獲得した認証済みライターは、ライターウォレット経由で法定支払いをリクエストできます。\n- 支払いリクエストには、最低引き出し限度額、標準処理検証、および地方税規制が適用されます。\n\n3. プラットフォーム料金と運用コスト\n- Codex は、サーバー インフラストラクチャ、クラウド データ ストレージ、決済処理手数料、継続的な機能メンテナンスをカバーする標準プラットフォーム料金を保持します。\n\n4. 責任の放棄\n- ユーザーが作成したすべてのストーリー、コメント、ディスカッションは、それぞれの作成者の見解のみを表します。\n- Codex は、サービスが中断されないことやエラーがないことを保証しませんが、最大限の信頼性とデータの完全性を追求します。';

  @override
  String get webGuestBannerText => 'Codex のストーリーや章を読むにはログインしてください。';

  @override
  String get storyPricingSettings => 'ストーリーの価格設定';

  @override
  String get manageStory => '管理';

  @override
  String get notificationsSeoDesc => 'コーデックスの通知およびフィードバック センター。';

  @override
  String get notificationsSubtitle => 'ストーリーのアクティビティ、読書交流、コミュニティでのお知らせ';

  @override
  String get markAllReadSuccess => 'すべての通知が既読としてマークされます。';

  @override
  String get supportAndFeedback => 'サポートとフィードバック';

  @override
  String get noNotificationsYet => 'まだ通知はありません。';

  @override
  String get contactCodexTeam => 'コーデックス チームに連絡する';

  @override
  String get contactCodexTeamDesc => 'フィードバック、機能のアイデア、技術的な問題などを私たちと共有してください。';

  @override
  String get feedbackSentSuccess => 'フィードバックは正常に送信されました。ありがとう！';

  @override
  String get loginToViewNotifications => 'ログインして通知を表示します';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: 上位にランク付けされた作家、話題の作品、最もアクティブな読者。';

  @override
  String get leaderboardSubtitle => 'Codex で上位にランクされる作家、注目の作品、最もアクティブな読者';

  @override
  String get metricReads => '読み取り';

  @override
  String get liste => 'リスト';

  @override
  String get alinti => '引用';

  @override
  String get kategorilerVeKanallar => 'カテゴリとチャンネル';

  @override
  String get tartismaBaslatAciklama =>
      'コミュニティと意見を共有したり、質問したり、理論について話し合ったりしてください。';

  @override
  String get reklamKoduHtmlScript => '広告コード（HTML / スクリプト / Google AdSense）';

  @override
  String get yayinlaKisaYol => '早く公開するために';

  @override
  String get gundemdekiKonular => 'トレンドのトピック';

  @override
  String get ilkTartismayiSenBaslat =>
      'ここではまだトピックが開かれていません。まずはディスカッションを始めましょう!';

  @override
  String get etiketEkleHint => 'タグを追加します (例: #ファンタジー、#キャラクター)...';

  @override
  String get tartismaIcerigi => 'ディスカッションの内容';

  @override
  String get hikayeBagla => 'ストーリーを添付する';

  @override
  String get reklamKoduHint =>
      '<script>...</script> または <ins class=\'adsbygoogle\'>...</ins> コードをここに貼り付けます';

  @override
  String get inceleDetay => '探検する';

  @override
  String get sohbetlerdeAra => 'チャット内で検索...';

  @override
  String get bannerBaslik => 'バナータイトル';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Web サイト全体でネイティブ広告とスクリプト広告の配置を有効にします。';

  @override
  String get saatOnce => '数時間前';

  @override
  String get lutfenBirBaslikGirin => 'タイトルを入力してください';

  @override
  String get sponsorlu => 'スポンサー付き';

  @override
  String get sponsorluIcerik => 'スポンサー付きコンテンツ';

  @override
  String get gorsel => '画像';

  @override
  String get kanallardaAra => 'チャンネル内を検索...';

  @override
  String get sen => 'あなた';

  @override
  String get tartismaBasariylaOlusturuldu => 'ディスカッションが正常に公開されました。';

  @override
  String get oku => '読む';

  @override
  String get tartismaIcerikHint => 'あなたの考えは何ですか？ここに詳細を書いてください...';

  @override
  String get hikayeSec => 'ストーリーを選択してください';

  @override
  String get tartismaBasligiHint => '主要なトピックを要約した魅力的なタイトルを作成します...';

  @override
  String get sponsorluIcerikAciklama => 'コミュニティ向けに厳選された推奨事項と発行者のお知らせ。';

  @override
  String get baglantiPanoyaKopyalandi => 'リンクがクリップボードにコピーされました!';

  @override
  String get haftaninYazarlari => '今週の作家';

  @override
  String get egik => 'イタリック体';

  @override
  String get birHataOlustu => 'エラーが発生しました';

  @override
  String get teoriVeInceleme => '理論とレビュー';

  @override
  String get yenile => 'リフレッシュ';

  @override
  String get gorselEkle => '画像を追加';

  @override
  String get ayarlarBasariylaKaydedildi => '設定が正常に保存されました。';

  @override
  String get lutfenBirIcerikGirin => 'ディスカッションの内容を入力してください';

  @override
  String get yazarlarYukleniyor => 'ライターをロード中...';

  @override
  String get ozelSponsorBannerAyarlari => 'カスタムスポンサー/プロモーションバナー設定';

  @override
  String get sonucBulunamadi => '結果が見つかりませんでした';

  @override
  String get ornekBannerAciklama => '例: 新しいファンタジー シリーズを今すぐ発見してください!';

  @override
  String get yeniBirTartismaBaslat => '新しいディスカッションを開始する';

  @override
  String get iptal => 'キャンセル';

  @override
  String get dakikaOnce => '数分前';

  @override
  String get mesajlar => 'メッセージ';

  @override
  String get toplulukKurallariKisa => '敬意を持った言葉を使用し、ネタバレについて警告し、著作権を尊重してください。';

  @override
  String get ornekBannerBaslik => '例: 今週の注目の本';

  @override
  String get birKanalSecin => 'チャンネルを選択してください';

  @override
  String get reklamAyarlariniKaydet => '広告設定の保存';

  @override
  String get bannerHedefBaglanti => 'バナーターゲットリンク(URL)';

  @override
  String get kanallar => 'チャンネル';

  @override
  String get reklamlariEtkinlestir => '広告を有効にする';

  @override
  String get tartismaBasligi => 'ディスカッションのタイトル';

  @override
  String get kalin => '太字';

  @override
  String get hikayeAraHint => '小説のタイトルまたは作者を検索...';

  @override
  String get bagliHikaye => '付属のストーリー';

  @override
  String get yeniBirSohbetBaslatin =>
      '検索するか、[新しいメッセージ] ボタンを使用して、リーダーまたはライターとのチャットを開始します。';

  @override
  String get tartismayiYayinla => 'ディスカッションの公開';

  @override
  String get profil => 'プロフィール';

  @override
  String get yazarlikTavsiyesi => 'ライティングに関するアドバイス';

  @override
  String get kod => 'コード';

  @override
  String get reklamYonetimi => '広告管理';

  @override
  String get dusunceleriniTopluluklaPaylas => 'あなたの考え、理論、質問をコミュニティと共有してください...';

  @override
  String get reklamYonetimiAciklama => 'Web サイト全体に広告スペースとスポンサー スペースを設定します。';

  @override
  String get toplulukKurallari => 'コミュニティガイドライン';

  @override
  String get hikayeHakkinda => 'ストーリーについて';

  @override
  String get bannerAciklama => 'バナーの説明';

  @override
  String get bannerGorselUrl => 'バナー画像URL';

  @override
  String get direktMesajlar => 'ダイレクトメッセージ';

  @override
  String get kesfet => '探検する';

  @override
  String get birSohbetSecin => 'チャットを選択してください';

  @override
  String get pulseSixtyLanguagesLiterature => '60言語の文学';

  @override
  String get pulseAudioStoriesAndNarration => 'オーディオストーリー＆朗読';

  @override
  String get pulseInteractiveAndCoAuthored => 'インタラクティブ＆共著';

  @override
  String get pulseWriterAndReaderClubs => '作家＆読者クラブ';

  @override
  String get appleSignInAdminTitle => 'Appleでサインイン';

  @override
  String get appleSignInAdminSubtitle =>
      'ウェブおよびモバイルユーザー向けのAppleでサインインオプションを表示または非表示にします。';

  @override
  String get secureAuthNote => '安全で暗号化されたログイン • プライバシーは保護されています';

  @override
  String get kitapKulubu => '読書クラブ';

  @override
  String get yazarlikTavsiyeleri => '執筆のアドバイス';

  @override
  String get karakterAnalizi => 'キャラクター分析';

  @override
  String get evrenTasarimi => '世界観構築';

  @override
  String get sesliHikayeler => '音声ストーリー';

  @override
  String get codexUyesi => 'Codexメンバー';

  @override
  String get tartisma => 'ディスカッション';

  @override
  String get tumAkis => 'すべてのフィード';

  @override
  String get populerVeTrend => '人気＆トレンド';

  @override
  String get benimBasliklarim => 'マイトピック';

  @override
  String get okur => '読者';

  @override
  String get anladim => '了解';

  @override
  String get baglantiyiKopyala => 'リンクをコピー';

  @override
  String get tartisBaglantiKopyalandi => 'ディスカッションのリンクをクリップボードにコピーしました！';

  @override
  String get buYorumuSilmekIstediginize => 'このコメントを削除してもよろしいですか？';

  @override
  String get yorumuSil => 'コメントを削除';

  @override
  String get userProfileNotFoundDesc => 'お探しのユーザープロフィールは存在しないか、削除されました。';

  @override
  String get accountDeleted => 'アカウントは削除されました';

  @override
  String get accountDeletedDesc => 'このユーザーはアカウントを削除したか、アカウントが有効ではありません。';

  @override
  String get yazaraAboneOl => '作者をサブスクライブ';

  @override
  String get jetonPaketleri => 'コインパッケージ';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s リンクをクリップボードにコピーしました！';

  @override
  String get seckinIcerik => 'プレミアムコンテンツ';

  @override
  String get yazarProfilineGit => 'プロフィールへ';

  @override
  String get kayitliKitaplar => '保存したストーリー';

  @override
  String get kutuphanemdeAraHint => 'ライブラリ内を検索（タイトル、著者）...';

  @override
  String get sonEklenenler => '最近追加されたもの';

  @override
  String get sonOkunanlar => '最近読んだ作品';

  @override
  String get dilVeBolge => '言語と地域';

  @override
  String get gorselIipucu => '画像のヒント';

  @override
  String get galeriyiAc => 'ギャラリーを開く';

  @override
  String get versiyon => 'バージョン';

  @override
  String get bugunKatildin => '今日参加しました';

  @override
  String get bugunKatildi => '今日参加しました';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz => 'まだ定期購読している作者はいません。';

  @override
  String get sevdiginizYazarlariDesteklemekIcin => 'お気に入りの作者をサブスクライブして応援しましょう。';

  @override
  String get toplamAbonelik => '総サブスクリプション数';

  @override
  String get sizeOzelAvantajlar => 'あなただけの限定特典：';

  @override
  String get bolumOkundu => '章読了';

  @override
  String get kararSorusu => '選択の質問';

  @override
  String get kararSorusuOrnek => '例：サラはドアを開けるべきか？';

  @override
  String get henuzAbonenizBulunmuyor => 'まだ登録者はいません。';

  @override
  String get satinAlAction => '購入';

  @override
  String get tumunuSatinAl => '全章を一括購入';

  @override
  String get tumBolumleriTekSeferdeAc => 'すべての章を一度にアンロック';

  @override
  String get tumBolumlerAcildi => 'すべての章がアンロックされました！🎉';

  @override
  String get fiyatlandirmaGuncellendi => '価格設定が更新されました！🎉';

  @override
  String get premiumBolumlerUcretDuzenle => '章および一括アンロックのカスタム価格を設定';

  @override
  String get yetersizBakiyeHata => '残高不足またはエラーが発生しました。';

  @override
  String get readAction => '読む';

  @override
  String get inceleAction => '詳細を見る';

  @override
  String get yeniListeOlustur => '新しいリストを作成';

  @override
  String get koleksiyonOlusturuldu => 'コレクションが作成されました！';

  @override
  String get listeyiSil => 'リストを削除';

  @override
  String get listeSilindi => 'リストが削除されました。';

  @override
  String get inLibrary => 'ライブラリ内';

  @override
  String get addToLibrary => 'ライブラリに追加';

  @override
  String get harikaExclamation => '素晴らしい！';

  @override
  String get abonelereSunulanAvantajlar => '登録者向け特典：';

  @override
  String get toplamAbone => '総チャンネル登録者数';

  @override
  String get communityNewsHeadline => 'コミュニティ動向';

  @override
  String get communityLiveBadge => 'ライブ';

  @override
  String communityUserJoined(String name) {
    return '$nameさんがCodexに参加しました！歓迎します！🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$nameさんが初の作品を公開しました：『$title』📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$nameさんが新しいストーリーを共有しました：『$title』✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '『$title』がトレンド上昇中！🔥';
  }

  @override
  String get communityJustNow => 'たった今';

  @override
  String get communityViewAction => '見る';

  @override
  String get differentExperiences => '特別な体験';

  @override
  String get interactiveStoriesTitle => 'インタラクティブストーリー';

  @override
  String get interactiveStoriesSubtitle => 'あなたの選択で結末を創る';

  @override
  String get interactiveStoriesBadge => 'あなたの選択';

  @override
  String get duetStoriesTitle => 'デュエットストーリー';

  @override
  String get duetStoriesSubtitle => '二人の作家が紡ぐ一つの伝説';

  @override
  String get duetStoriesBadge => '共著';

  @override
  String dailyReadingStreak(int count) {
    return '$count日連続読書';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return '本日 $current/$target 分読了 • 素晴らしい！';
  }

  @override
  String get dailyQuoteTitle => '今日の名言';

  @override
  String get quoteSampleText => '「言葉は空の星のよう。一つでも輝き、集まれば宇宙を創り出す。」';

  @override
  String get quoteAuthor => 'Codex 文学クラブ';

  @override
  String get quoteStory => '星々の囁き';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Codexで $name（@$username）のプロフィールをチェック：\n$url';
  }

  @override
  String get channelTitle => 'チャンネル';

  @override
  String monthlySupportCoins(int price) {
    return '月額サポート: $price Codexコイン';
  }

  @override
  String get confirmUpper => '確認';

  @override
  String get newReadingListTitle => '新しい読書リスト';

  @override
  String get enterListNameHint => 'リスト名を入力...';

  @override
  String get addFirstBoardPhoto => '最初のボード写真を追加';

  @override
  String get codysTeasersTitle => 'CODYS ティーザー';

  @override
  String get followingStatus => 'フォロー中';

  @override
  String get followAction => 'フォロー';

  @override
  String get ratingUpper => '評価';

  @override
  String get savedUpper => '保存済み';

  @override
  String get authorsNoteUpper => '作者の言葉';

  @override
  String get showLess => '閉じる';

  @override
  String get readMore => '続きを読む';

  @override
  String charactersCountNoun(int count) {
    return '$count 人の登場人物';
  }

  @override
  String get vibeDarkAtmosphere => 'ダークな雰囲気';

  @override
  String get vibeTimeTravel => 'タイムトラベル';

  @override
  String get vibeEmotionalDepth => '感情の深み';

  @override
  String get vibeMysteryIntrigue => 'ミステリーと好奇心';

  @override
  String get vibeFastPaced => 'スピーディな展開';

  @override
  String get vibeEpicMagic => '壮大な魔法';

  @override
  String get vibeImmersiveStory => '没入感のある物語';

  @override
  String get vibeUniqueWorld => '独特な世界観';

  @override
  String get storyVibesUpper => 'ストーリーの雰囲気';

  @override
  String get characterThoughtsUpper => '登場人物の思い';

  @override
  String get tableOfContentsUpper => '目次';

  @override
  String get searchChaptersTooltip => 'チャプターを検索';

  @override
  String get sortNewestFirst => '新しい順';

  @override
  String get sortOldestFirst => '古い順';

  @override
  String get searchChapterHint => '章の名前や番号を検索...';

  @override
  String get noMatchingChapters => '一致するチャプターが見つかりません';

  @override
  String get audioUpper => '音声';

  @override
  String get nextUpper => '次へ';

  @override
  String readingTimeRemaining(int minutes) {
    return '残り読書時間 $minutes 分';
  }

  @override
  String get bookCompletedMessage => '読了！🎉';

  @override
  String get readingProgressUpper => '読書の進捗';

  @override
  String reviewsCount(int count) {
    return '$count 件のレビュー';
  }

  @override
  String get rateAndReview => '評価とレビュー';

  @override
  String get rateAndReviewUpper => '評価する';

  @override
  String get rateAndReviewDesc => '物語の感想を読者と共有しましょう。';

  @override
  String get writeReviewHint => 'ここにレビューを入力...';

  @override
  String get reviewSharedSuccess => 'レビューを投稿しました！';

  @override
  String get submitReviewUpper => 'レビューを送信';

  @override
  String get reReadUpper => '再読する';

  @override
  String continueFromChapter(int chapter, int pct) {
    return '第 $chapter 章から続ける ($pct%)';
  }

  @override
  String get readersAlsoRead => 'この本を読んだ人はこれも読んでいます';

  @override
  String angelInvestorSuccess(String title) {
    return 'おめでとうございます！『$title』の公式エンジェル投資家になりました！';
  }

  @override
  String get angelInvestorFailed => 'スポンサーシップを完了できませんでした。残高が不足している可能性があります。';

  @override
  String get tierGold => 'ゴールド';

  @override
  String get perkPatronWall => 'ストーリーページの「パトロンの壁」に恒久的に名前を掲載';

  @override
  String get perkSecretEpilogue => '作者による限定「秘密のエピローグ／舞台裏」へのアクセス';

  @override
  String get perkPatronBadge => 'コメントやプロフィールで輝く専用パトロンバッジ';

  @override
  String becomePatronWithCoins(int coins) {
    return '$coins Codexコインでパトロンになる';
  }

  @override
  String get exploreSubtitle => '物語、宇宙、作家を発見する';

  @override
  String get popularGenres => '人気のジャンル';

  @override
  String get genresCountSuffix => 'ジャンル';

  @override
  String get curatedBadge => '厳選';

  @override
  String get topTenBadge => 'トップ10';

  @override
  String get trendingRankBadge => '急上昇';

  @override
  String get storyCountUnit => '作品';

  @override
  String get codexOriginalBadge => 'CODEX オリジナル';

  @override
  String get newReleases => '新着作品';

  @override
  String get popularAuthors => '人気の作家';

  @override
  String get anonymousUser => '匿名';

  @override
  String get newBadge => '新着';

  @override
  String get chapterDecisionPoll => '章末の決断アンケート';

  @override
  String get pollClosed => '終了';

  @override
  String pollSubtitleDesc(int count) {
    return '作者は最多得票の選択肢を参考に次章を執筆します • $count 票';
  }

  @override
  String pollVoteCount(int count) {
    return '$count 票';
  }

  @override
  String get endOfChapterPollTitle => '章末の決断・予想アンケート';

  @override
  String get addEndOfChapterPoll => '章末アンケートを追加';

  @override
  String get endOfChapterPollDesc => '読者が章末でストーリーの展開や予想に投票できるようにします。';

  @override
  String get updateChapterAndPollDesc => '変更内容とアンケート設定を更新。';

  @override
  String get pollBadge => 'アンケート';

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
