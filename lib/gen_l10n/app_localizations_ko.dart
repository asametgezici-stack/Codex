// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => '사본';

  @override
  String get codyTitle => '코디의';

  @override
  String get codySubtitle => '스와이프하여 새로운 이야기를 찾아보세요';

  @override
  String get publish => '게시';

  @override
  String get selectStoryOptional => '1. 스토리 선택 (선택)';

  @override
  String get noStoryNeeded => '게시물을 스토리에 연결할 필요는 없습니다.';

  @override
  String get independentPost => '독립 포스트';

  @override
  String get selectColor => '색상 선택';

  @override
  String get sendMessage => '메시지로 보내기';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\n코덱스 앱에서 이런 멋진 코디를 발견했어요! ✨\n지금 다운로드: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => '코디 만들기';

  @override
  String get livePreview => '실시간 미리보기';

  @override
  String get quoteHint => '여기에 인상적인 인용문을 적어보세요...';

  @override
  String get gradientPresets => '그라디언트 사전 설정';

  @override
  String get codySuccess => '코디가 추가되었습니다! 🎉';

  @override
  String get codyEmpty => '아직 코디가 없습니다.';

  @override
  String get saved => '저장됨';

  @override
  String get savedTeasersSubtitle => '저장된 게시물';

  @override
  String get noSavedTeasers => '아직 저장한 게시물이 없습니다.';

  @override
  String get readingList => '독서 목록';

  @override
  String get premiumMembership => '프리미엄 멤버십';

  @override
  String get premiumBenefit => '무제한 읽기 및 쓰기';

  @override
  String get readingHistory => '독서 역사';

  @override
  String get coinStore => '코인스토어';

  @override
  String get dayMode => '주간 모드';

  @override
  String get nightMode => '야간 모드';

  @override
  String get helpSupport => '도움말 및 지원';

  @override
  String get shareApp => '앱 공유';

  @override
  String get viewProfile => '프로필 보기';

  @override
  String get shareAppText =>
      'Codex - 이야기 읽기 및 쓰기 플랫폼\n\n수천 개의 이야기를 발견하고 나만의 이야기를 써보세요!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => '탐색';

  @override
  String get noDiscoverContent => '아직 발견할 콘텐츠가 없습니다.';

  @override
  String sharedTeaser(String title) {
    return '코디를 공유했습니다: $title';
  }

  @override
  String sentTo(String name) {
    return '$name(으)로 보냈습니다.';
  }

  @override
  String get sendToFriend => '친구에게 보내기';

  @override
  String get searchFriend => '친구 검색...';

  @override
  String get ok => '확인';

  @override
  String get cancel => '취소';

  @override
  String get delete => '삭제';

  @override
  String error(String errorMessage) {
    return '오류: $errorMessage';
  }

  @override
  String get loading => '로딩 중...';

  @override
  String get trendingStories => '인기 상승 중인 이야기 🔥';

  @override
  String get bestOfWeek => '이번 주 최고 인기작';

  @override
  String get bestOfWeekDesc => '이번 주 가장 많이 읽힌 이야기';

  @override
  String get hiddenGems => '숨겨진 보석';

  @override
  String get hiddenGemsDesc => '발견되기를 기다리는 걸작들';

  @override
  String get shortAndSweet => '짧고 굵게';

  @override
  String get shortAndSweetDesc => '한 번에 다 읽을 수 있는 이야기';

  @override
  String get featuredCollections => '추천 컬렉션';

  @override
  String get freshAuthors => '새로운 작가 🌟';

  @override
  String get waitingToBeDiscovered => '발견을 기다리는 작품 💎';

  @override
  String get whatsYourMood => '지금 기분은 어떠신가요?';

  @override
  String get moodSad => '슬픈';

  @override
  String get moodExciting => '흥미진진한';

  @override
  String get moodRomantic => '로맨틱한';

  @override
  String get moodScary => '공포스러운';

  @override
  String get moodRelaxing => '편안한';

  @override
  String get moodMysterious => '신비로운';

  @override
  String get moodFunny => '재미있는';

  @override
  String get processing => '처리 중...';

  @override
  String get save => '저장';

  @override
  String get update => '업데이트';

  @override
  String get add => '추가';

  @override
  String get close => '닫기';

  @override
  String get send => '전송';

  @override
  String get share => '공유';

  @override
  String get message => '메시지';

  @override
  String get linkCopied => '링크가 클립보드에 복사되었습니다.';

  @override
  String get edit => '편집';

  @override
  String get remove => '제거';

  @override
  String get unknown => '알 수 없음';

  @override
  String get status => '상태';

  @override
  String get reject => '거절';

  @override
  String get pay => '결제';

  @override
  String get price => '가격';

  @override
  String get yes => '예';

  @override
  String get no => '아니요';

  @override
  String get all => '전체';

  @override
  String loginFailed(String error) {
    return '로그인 실패: $error';
  }

  @override
  String generalError(String message) {
    return '일반 오류: $message';
  }

  @override
  String get googleUser => 'Google 사용자';

  @override
  String get defaultBioReader => '안녕하세요, 새로운 독자입니다!';

  @override
  String get defaultBioWriter => '안녕하세요, 새로운 작가입니다!';

  @override
  String get fillAllFields => '모든 필드를 채워주세요.';

  @override
  String get ageRestrictionError => '앱을 사용하려면 최소 만 13세 이상이어야 합니다.';

  @override
  String get unknownError => '오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get login => '로그인';

  @override
  String get signup => '회원가입';

  @override
  String get email => '이메일';

  @override
  String get invalidEmail => '유효하지 않은 이메일 주소입니다.';

  @override
  String get username => '사용자 이름';

  @override
  String get usernameHint => '예: bookworm';

  @override
  String get usernameLengthError => '최소 4자 이상이어야 합니다.';

  @override
  String get usernameSpaceError => '공백을 포함할 수 없습니다.';

  @override
  String get password => '비밀번호';

  @override
  String get passwordLengthError => '최소 6자 이상이어야 합니다.';

  @override
  String get gender => '성별';

  @override
  String get female => '여성';

  @override
  String get male => '남성';

  @override
  String get preferNotToSay => '밝히고 싶지 않음';

  @override
  String get birthDate => '생년월일';

  @override
  String get select => '선택';

  @override
  String get or => '또는';

  @override
  String get google => '구글';

  @override
  String get noAccountSignup => '계정이 없으신가요? 회원가입';

  @override
  String get haveAccountLogin => '이미 계정이 있으신가요? 로그인';

  @override
  String get oneLastStep => '마지막 한 단계가 남았습니다! 🎉';

  @override
  String get completeInfoToContinue => '계속하려면 정보를 완료해 주세요.';

  @override
  String get chooseUsername => '사용자 이름 선택';

  @override
  String get completeRegistration => '가입 완료';

  @override
  String get loginNeededTitle => '로그인 필요';

  @override
  String get loginNeededSubtitle => '이 작업을 수행하려면 로그인해야 합니다.';

  @override
  String get signInWithGoogle => 'Google로 로그인';

  @override
  String get signInWithApple => 'Apple로 로그인';

  @override
  String get otherLoginOptions => '기타 로그인 옵션';

  @override
  String get writerPortal => '작가 포털';

  @override
  String get continuingStories => '연재 중';

  @override
  String get completedStories => '완결작';

  @override
  String get saving => '저장 중...';

  @override
  String get storyPublished => '이야기가 게시되었습니다!';

  @override
  String get draftCreated => '임시 저장본이 생성되었습니다!';

  @override
  String get writeNewStory => '새 이야기 쓰기';

  @override
  String get noCompletedStories => '완결된 이야기가 없습니다.';

  @override
  String get noStoriesYet => '아직 이야기가 없습니다.';

  @override
  String get untitled => '제목 없음';

  @override
  String get draft => '임시 저장';

  @override
  String get createNewStory => '새 이야기 만들기';

  @override
  String get create => '만들기';

  @override
  String get selectCover => '커버 선택';

  @override
  String get storyTitleLabel => '이야기 제목 (주제)';

  @override
  String get categoriesLabel => '카테고리 (1개만 선택 가능)';

  @override
  String get selectCategory => '카테고리를 선택하세요';

  @override
  String get selectCategorySingle => '카테고리 선택 (1개만 가능)';

  @override
  String get heroes => '주인공들';

  @override
  String get addCharacterName => '캐릭터 이름 추가';

  @override
  String get targetAudience => '타겟 독자층';

  @override
  String get adultLabel => '성인용 (+18)';

  @override
  String get descriptionIntro => '설명 / 도입부';

  @override
  String get writeIntroWithAI => 'AI로 도입부 작성';

  @override
  String get summaryHint => '독자의 마음을 사로잡을 도입부나 줄거리를 작성해 보세요...';

  @override
  String get addTagHint => '태그 추가 (Enter 키 입력)';

  @override
  String get copyrights => '저작권';

  @override
  String get copyrightType => '저작권 유형';

  @override
  String get allRightsReserved => '모든 권리 보유 (All Rights Reserved)';

  @override
  String get allRightsReservedDesc =>
      '저자는 이 저작물에 대한 모든 권리를 보유합니다. 허가 없이는 그 어떤 부분도 복제할 수 없습니다.';

  @override
  String get publicDomain => '공개 도메인';

  @override
  String get publicDomainDesc => '이 작품은 저작권 제한이 없습니다. 누구나 사용, 수정, 배포할 수 있습니다.';

  @override
  String get creativeCommonsAttribution => '크리에이티브 커먼즈(귀속)';

  @override
  String get creativeCommonsAttributionDesc =>
      '다른 사람들도 저자에게 적절한 출처를 표시하는 한 이 저작물을 공유하고 개작할 수 있습니다.';

  @override
  String get creativeCommonsNonCommercial => '크리에이티브 커먼즈(비영리)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      '다른 사람들은 이 저작물을 비상업적 목적으로만 신용을 바탕으로 공유하고 개작할 수 있습니다.';

  @override
  String get copyrightAccept => '저작권 규정을 읽었으며 내 이야기가 독창적임을 인정합니다.';

  @override
  String get aiRequirementWarning =>
      'AI 기능을 위해 제목, 카테고리, 최소 한 명의 캐릭터를 입력해 주세요.';

  @override
  String get aiGenerating => 'AI가 이야기 도입부를 작성 중입니다... 🤖';

  @override
  String get introCreated => '도입부가 생성되었습니다! ✨';

  @override
  String get aiNoResponse => 'AI가 응답할 수 없습니다.';

  @override
  String get draftManagement => '임시 저장 관리';

  @override
  String get published => '게시됨';

  @override
  String get completed => '완결됨';

  @override
  String get storyCompletedMsg =>
      '이야기가 \'완결\' 상태로 표시됩니다.\n이는 이야기가 끝났으며 더 이상의 업데이트가 없음을 의미합니다.\n\n이야기는 \'완결작\' 탭으로 이동됩니다.';

  @override
  String get storyContinuingMsg =>
      '이야기가 다시 \'연재 중\' 상태로 표시되며 \'연재 중\' 탭으로 이동됩니다.';

  @override
  String get completeStoryQuestion => '이야기를 완결하시겠습니까?';

  @override
  String get continueStoryQuestion => '계속 연재하시겠습니까?';

  @override
  String get storyCompletedSuccess => '이야기가 완결되었습니다! 🎉';

  @override
  String get storyReactivated => '이야기가 다시 활성화되었습니다.';

  @override
  String get editStoryDetails => '이야기 상세 정보 수정';

  @override
  String get isStoryPaidQuestion => '이 이야기를 유료로 설정하시겠습니까?';

  @override
  String get publishing => '게시 중...';

  @override
  String get storyPublishedSuccess => '이야기가 게시되었습니다!';

  @override
  String get chapterUpdated => '회차가 업데이트되었습니다!';

  @override
  String get chapterAdded => '회차가 추가되었습니다';

  @override
  String get wordCountBonus => '🌟 1000자 돌파! 포인트가 적립되었습니다.';

  @override
  String get chapterDeleted => '회차가 삭제되었습니다.';

  @override
  String get deleteStoryQuestion => '이야기를 삭제하시겠습니까?';

  @override
  String get deleteStoryWarning =>
      '이 작업은 되돌릴 수 없습니다.\n\n- 이야기가 데이터베이스에서 삭제됩니다.\n- 모든 회차가 삭제됩니다.\n- 독자의 라이브러리에서 제거됩니다.\n\n정말 삭제하시겠습니까?';

  @override
  String get yesDelete => '네, 삭제합니다';

  @override
  String get generalStats => '일반 통계';

  @override
  String get totalWords => '총 단어 수';

  @override
  String get totalComments => '총 댓글 수';

  @override
  String get totalLikes => '총 좋아요 수';

  @override
  String get readDuration => '조회 시간';

  @override
  String get chapterInteractionAnalysis => '회차별 상호작용 분석';

  @override
  String get mostRatedChapter => '최고 평점 회차';

  @override
  String get mostCommentedChapter => '최다 댓글 회차';

  @override
  String get scopeAnalysis => '분량 분석';

  @override
  String get longestChapter => '가장 긴 회차';

  @override
  String get shortestChapter => '가장 짧은 회차';

  @override
  String get noData => '데이터 없음';

  @override
  String get noChaptersAdded => '아직 추가된 회차가 없습니다.';

  @override
  String get scheduled => '예약됨';

  @override
  String get publishToAddChapters => '회차를 추가하려면 먼저 이야기를 게시해 주세요.';

  @override
  String get writeNewChapter => '새 회차 쓰기';

  @override
  String get untitledChapter => '제목 없는 회차';

  @override
  String get editorLoadError => '에디터 로딩 오류';

  @override
  String get chapterUpper => '회차';

  @override
  String get aiWriterAssistant => '✨ AI 집필 보조';

  @override
  String get continueStory => '이야기 이어 쓰기';

  @override
  String get aiContinueDesc => '이전 회차들을 분석하여 내용을 이어 씁니다.';

  @override
  String get createDraftScene => '초안 / 장면 생성';

  @override
  String get aiDraftDesc => '주제와 캐릭터를 입력하여 장면을 작성합니다.';

  @override
  String get fixGrammar => '문법 및 표현 교정';

  @override
  String get aiFixDesc => '현재 텍스트를 다듬습니다.';

  @override
  String get sceneCreator => '장면 생성기';

  @override
  String get sceneTopic => '장면 주제 / 사건';

  @override
  String get sceneTopicHint => '예: 철수가 오래된 상자를 발견한다...';

  @override
  String get sceneCharacters => '장면 속 캐릭터';

  @override
  String get sceneCharactersHint => '예: 철수, 영희...';

  @override
  String get aiReadingHistory => '이전 내용을 읽고 이어 쓰는 중입니다... 📖';

  @override
  String get storyContinued => '내용이 이어졌습니다! ✨';

  @override
  String get turkish => '터키어';

  @override
  String get english => '영어';

  @override
  String get russian => '러시아어';

  @override
  String get german => '독일어';

  @override
  String get french => '프랑스어';

  @override
  String get spanish => '스페인어';

  @override
  String get italian => '이탈리아어';

  @override
  String get aiThinking => 'AI가 생각 중입니다... 🤖';

  @override
  String get added => '추가됨';

  @override
  String get aiResults => 'AI 결과';

  @override
  String get publishingOptions => '게시 옵션';

  @override
  String get publishNow => '즉시 게시';

  @override
  String get publishNowDesc => '회차가 독자들에게 즉시 공개됩니다.';

  @override
  String get schedulePublish => '예약 게시';

  @override
  String get schedulePublishDesc => '날짜와 시간을 선택하여 예약합니다.';

  @override
  String get selectDate => '날짜 선택';

  @override
  String get deleteChapter => '회차 삭제';

  @override
  String get deleteChapterConfirm => '이 회차는 영구적으로 삭제됩니다. 정말 삭제하시겠습니까?';

  @override
  String get draftSaved => '임시 저장되었습니다.';

  @override
  String get editChapter => '회차 편집';

  @override
  String get newChapter => '새 회차';

  @override
  String get chapterTitleLabel => '회차 제목';

  @override
  String wordCount(int count) {
    return '단어 수: $count';
  }

  @override
  String get attention => '주의!';

  @override
  String get seederWarning =>
      '이 작업은 데이터베이스에 50명의 사용자와 수백 개의 이야기를 추가합니다. 계속하시겠습니까?';

  @override
  String get seederSuccess => '테스트 데이터가 성공적으로 생성되었습니다!';

  @override
  String get fixingData => '데이터를 복구 중입니다... 잠시만 기다려 주세요.';

  @override
  String get dataFixed => '데이터가 성공적으로 복구되었습니다! 이제 검색이 가능합니다.';

  @override
  String get logoUpdated => '로고가 업데이트되었습니다!';

  @override
  String get logoReset => '기본 로고로 재설정되었습니다.';

  @override
  String get paymentSuccess => '결제가 성공적으로 완료되었습니다.';

  @override
  String get requestRejected => '요청이 거절되었습니다';

  @override
  String get userVerified => '사용자 인증 완료! 블루 체크가 부여되었습니다.';

  @override
  String get featuredLimitError => '추천 도서는 최대 5권까지만 설정할 수 있습니다.';

  @override
  String get addedToFeatured => '도서가 추천 도서에 추가되었습니다!';

  @override
  String get removedFromFeatured => '도서가 추천 도서에서 제거되었습니다!';

  @override
  String get addNewPackage => '새 패키지 추가';

  @override
  String get editPackage => '패키지 수정';

  @override
  String get coinAmountHint => '코인 수량 (예: 100)';

  @override
  String get priceHint => '가격 (TL) (예: 39.99)';

  @override
  String get deleteConfirmation => '삭제 확인';

  @override
  String get packageDeleteWarning => '이 패키지는 상점에서 삭제됩니다.';

  @override
  String get adminPanel => '관리자 패널';

  @override
  String get dashboard => '대시보드';

  @override
  String get sales => '판매 기록';

  @override
  String get payments => '결제 관리';

  @override
  String get approvals => '승인 대기';

  @override
  String get store => '상점';

  @override
  String get showcase => '추천 도서';

  @override
  String get settings => '설정';

  @override
  String get generalStatus => '일반 현황';

  @override
  String get totalRevenue => '총 매출';

  @override
  String get totalExpense => '총 지출';

  @override
  String get netProfit => '순이익 (금고)';

  @override
  String get totalSales => '총 판매수';

  @override
  String get paidRequests => '결제 완료된 요청';

  @override
  String get databaseTools => '데이터베이스 도구';

  @override
  String get createTestData => '테스트 데이터 생성 (사용자 50명)';

  @override
  String get fixData => '기존 데이터 수정 (키워드 추가)';

  @override
  String get searchNameOrEmail => '이름 또는 이메일 검색';

  @override
  String get noRecordFound => '기록을 찾을 수 없습니다.';

  @override
  String get noRequests => '요청이 없습니다.';

  @override
  String get noPendingRequests => '대기 중인 신청이 없습니다.';

  @override
  String get noEmail => '이메일 없음';

  @override
  String get noPackagesAdd => '패키지가 없습니다. (+)를 눌러 추가하세요.';

  @override
  String get codexCoin => 'CODEX 코인';

  @override
  String get searchBookTitle => '도서 제목 검색...';

  @override
  String get bookNotFound => '도서를 찾을 수 없습니다.';

  @override
  String showcaseNumber(int number) {
    return '추천 번호: $number';
  }

  @override
  String get addToShowcase => '추천 도서로 설정';

  @override
  String get full5of5 => '꽉 참 (5/5)';

  @override
  String get appearanceLogo => '디자인 및 로고';

  @override
  String get currentLogo => '현재 로고';

  @override
  String get uploadLogo => '로고 업로드';

  @override
  String get resetToDefault => '기본값으로 재설정';

  @override
  String logoSize(int size) {
    return '로고 크기: ${size}px';
  }

  @override
  String get themeColors => '테마 색상';

  @override
  String get primaryColor => '기본 색상';

  @override
  String get backgroundColor => '배경 색상';

  @override
  String get pickColor => '색상 선택';

  @override
  String get editorsChoice => '에디터 추천';

  @override
  String get readNow => '지금 읽기';

  @override
  String get storiesOfTheDay => '오늘의 이야기 📅';

  @override
  String get completedStoriesSection => '완결된 이야기 ✅';

  @override
  String get codexPicks => 'Codex가 당신을 위해 골랐어요 ✨';

  @override
  String get immersiveStories => '눈을 뗄 수 없는 몰입감 😲';

  @override
  String get codexOriginals => 'CODEX 오리지널';

  @override
  String get popularTrend => '인기 및 트렌드';

  @override
  String get browseCategories => '카테고리 둘러보기';

  @override
  String get homeTab => '홈';

  @override
  String get exploreTab => '탐색';

  @override
  String get writeTab => '창작';

  @override
  String get libraryTab => '서재';

  @override
  String get profileTab => '프로필';

  @override
  String get codexAiEnabled => 'CODEX AI 활성화됨';

  @override
  String get aiRequirementTitle => '💡 시스템 요구 사항';

  @override
  String get aiRequirementBody =>
      'Codex AI는 스토리 캐릭터와 실시간 상호작용을 가능하게 하는 고성능 지능형 AI입니다. 최상의 경험을 위해 다음 사양을 권장합니다:';

  @override
  String get aiWarningRisk =>
      '⚠️ 경고: 요구 사항 미달 기기에서는 지연이나 예기치 않은 충돌이 발생할 수 있습니다.';

  @override
  String get aiMinRam => '• 최소 4GB RAM (6GB+ 권장)';

  @override
  String get aiGpuRequired => '• OpenCL 지원 GPU';

  @override
  String get startAiChat => 'AI 채팅 시작';

  @override
  String get writersOfWeek => '이번 주의 작가';

  @override
  String get mostActive => '가장 활발한 작가';

  @override
  String get continueReading => '계속 읽기';

  @override
  String get whereYouLeftOff => '읽던 곳';

  @override
  String get noStories => '아직 이야기가 없습니다.';

  @override
  String get writersFlow => '이번 주의 작가 피드';

  @override
  String get storyDownloading => '이야기 다운로드 중...';

  @override
  String get downloadComplete => '다운로드 완료!';

  @override
  String get deleteConfirmationTitle => '삭제하시겠습니까?';

  @override
  String get deleteConfirmationBody => '이 이야기가 기기에서 삭제되며 오프라인에서 읽을 수 없게 됩니다.';

  @override
  String get downloadsDeleted => '다운로드한 파일이 삭제되었습니다.';

  @override
  String get addedToLibrary => '서재에 추가되었습니다!';

  @override
  String get removedFromLibrary => '서재에서 제거되었습니다.';

  @override
  String get offlineWarning => '인터넷 연결이 없으며 다운로드된 이야기가 아닙니다.';

  @override
  String get offlineSelectChapter => '오프라인 모드: 목록에서 회차를 선택해 주세요.';

  @override
  String get noChapters => '아직 회차가 없습니다.';

  @override
  String get chapter => '회차';

  @override
  String get chapters => '회차 목록';

  @override
  String get chapterNotDownloaded => '이 회차는 다운로드되지 않았습니다!';

  @override
  String get lockedChapter => '잠긴 회차';

  @override
  String get lockedContentWarning =>
      '이 회차는 Codex 오리지널 콘텐츠입니다. 읽으려면 잠금을 해제해야 합니다.';

  @override
  String get unlock => '잠금 해제';

  @override
  String get unlockCost => '가격: 5 코인';

  @override
  String get chapterUnlockedEnjoy => '잠금이 해제되었습니다! 즐거운 독서 되세요.';

  @override
  String get insufficientCoins => '코인 부족';

  @override
  String get insufficientCoinsBody => '지갑에 잔액이 부족합니다. 상점으로 이동하시겠습니까?';

  @override
  String get goToStore => '상점으로 이동';

  @override
  String get tipSent => '후원금이 전달되었습니다!';

  @override
  String get supportAuthor => '작가 후원하기';

  @override
  String get supportAuthorBody => '이 이야기가 마음에 드셨다면 작가에게 코인을 보내 감사 인사를 전해 보세요.';

  @override
  String get likes => '좋아요';

  @override
  String get comments => '댓글';

  @override
  String get views => '조회수';

  @override
  String get readingTime => '읽는 시간';

  @override
  String get offlineMode => '오프라인 모드';

  @override
  String get storyDownloadedOfflineMsg => '이 이야기는 다운로드되었습니다. 독서를 시작할 수 있습니다.';

  @override
  String get deleteOfflineData => '이야기 삭제 (오프라인 데이터)';

  @override
  String get noInternetOrStoryNotFound => '인터넷 연결이 없거나 이야기를 찾을 수 없습니다.';

  @override
  String get author => '작가';

  @override
  String get noSummary => '줄거리가 없습니다.';

  @override
  String get summary => '설명';

  @override
  String get characters => '주인공들';

  @override
  String get adultWarning => '성인용 (+18)';

  @override
  String get general => '일반';

  @override
  String get copyrightUnknown => '저작권 명시되지 않음';

  @override
  String get startReading => '독서 시작';

  @override
  String get youMayAlsoLike => '함께 보면 좋은 작품';

  @override
  String get cost5Coins => '가격: 5 코인';

  @override
  String get chapterUnlockedMsg => '잠금이 해제되었습니다! 즐거운 독서 되세요.';

  @override
  String get tipSentMsg => '후원금이 전달되었습니다!';

  @override
  String get downloadCompleteMsg => '다운로드 완료!';

  @override
  String get insufficientBalance => '잔액 부족';

  @override
  String get tipSentSuccess => '후원금이 성공적으로 전달되었습니다! 🎉';

  @override
  String get chapterLockedTitle => '이 회차는 잠겨 있습니다';

  @override
  String get chapterLockedDesc => 'Codex 오리지널 시리즈인 이 회차를 읽으려면 잠금을 해제해야 합니다.';

  @override
  String get unlockWith5Coins => '5 코인으로 잠금 해제';

  @override
  String get addInlineComment => '단락 댓글 추가';

  @override
  String get commentedText => '댓글이 달린 문구:';

  @override
  String get yourComment => '내 댓글:';

  @override
  String get writeYourOpinion => '의견을 입력하세요...';

  @override
  String get saveComment => '댓글 저장';

  @override
  String get inlineCommentSaved => '단락 댓글이 저장되었습니다!';

  @override
  String get chapterComments => '회차 댓글';

  @override
  String get inlineComments => '단락 댓글';

  @override
  String get beFirstToComment => '첫 번째 댓글을 달아보세요!';

  @override
  String get noInlineComments => '아직 단락 댓글이 없습니다. 문구를 선택하고 댓글 버튼을 눌러 추가해 보세요!';

  @override
  String get writeChapterComment => '회차 댓글을 입력하세요...';

  @override
  String get commentSent => '댓글이 전송되었습니다!';

  @override
  String get appearanceSettings => '보기 설정';

  @override
  String get theme => '테마';

  @override
  String get dayTheme => '주간';

  @override
  String get sepiaTheme => '세피아';

  @override
  String get nightTheme => '야간';

  @override
  String get fontSize => '글자 크기';

  @override
  String get fontType => '글꼴';

  @override
  String get defaultFont => '기본';

  @override
  String get serifFont => '바탕체';

  @override
  String get monospaceFont => '고정폭';

  @override
  String get supportWriterTitle => '작가 후원하기 🎁';

  @override
  String get supportWriterDesc => '작가에게 코인을 보내 고마움을 표현할 수 있습니다.';

  @override
  String get editProfile => '프로필 수정';

  @override
  String get setProfilePic => '프로필 사진 설정';

  @override
  String get setCoverPic => '커버 사진 설정';

  @override
  String get usernameError => '사용자 이름은 최소 4자 이상이어야 하며 공백을 포함할 수 없습니다.';

  @override
  String get basicInfo => '기본 정보';

  @override
  String get displayName => '표시 이름';

  @override
  String get usernameLabel => '사용자 이름';

  @override
  String get bioLabel => '소개글';

  @override
  String get details => '상세 정보';

  @override
  String get location => '위치';

  @override
  String get birthDateLabel => '생년월일';

  @override
  String get writingStyle => '집필 스타일';

  @override
  String get website => '웹사이트';

  @override
  String get favGenre => '선호 장르';

  @override
  String get updateFullStory => '전체 이야기 업데이트';

  @override
  String get updated => '업데이트됨!';

  @override
  String get writerWallet => '작가 지갑 💰';

  @override
  String get pleaseLogin => '로그인해 주세요.';

  @override
  String get walletNotFound => '지갑 데이터를 찾을 수 없습니다.';

  @override
  String get activateWallet => '지갑 활성화';

  @override
  String get totalEarnings => '총 수익';

  @override
  String get earned => '수익금';

  @override
  String get commission => '수수료';

  @override
  String get net => '순수익';

  @override
  String get withdrawMoney => '출금하기';

  @override
  String get lastTransactions => '최근 거래 기록';

  @override
  String get noTransactions => '아직 거래 기록이 없습니다.';

  @override
  String get boughtChapter => '회차를 구매함';

  @override
  String get withdrawalRequest => '출금 신청';

  @override
  String withdrawableAmount(double amount) {
    return '출금 가능 금액: $amount ₩';
  }

  @override
  String get fullName => '이름(실명)';

  @override
  String get iban => '계좌번호/IBAN';

  @override
  String get amountTL => '금액 (KRW)';

  @override
  String get submitRequest => '신청 전송';

  @override
  String get requestReceived => '출금 신청이 접수되었습니다!';

  @override
  String get newFollower => '새 팔로워 🎉';

  @override
  String get startedFollowingYou => '님이 회원님을 팔로우하기 시작했습니다!';

  @override
  String get unfollow => '팔로우 취소';

  @override
  String get follow => '팔로우';

  @override
  String get weeklyRank => '주간 랭킹';

  @override
  String youAreRanked(int rank) {
    return '$rank위에 올라 있습니다';
  }

  @override
  String get readingStats => '독서 통계';

  @override
  String get words => '단어';

  @override
  String get books => '도서';

  @override
  String get points => '포인트';

  @override
  String get streak => '연속 기록';

  @override
  String get badgeCollection => '배지 컬렉션';

  @override
  String get favGenres => '좋아하는 장르';

  @override
  String get viewTable => '표 보기';

  @override
  String get stories => '이야기';

  @override
  String get boards => '게시판';

  @override
  String get achievements => '업적';

  @override
  String get about => '소개';

  @override
  String get addNewPhoto => '새 사진 추가';

  @override
  String get uploading => '업로드 중...';

  @override
  String get boardEmpty => '게시판이 비어 있습니다';

  @override
  String get sharePhoto => '사진 공유';

  @override
  String get writeDescription => '설명을 입력하세요...';

  @override
  String get fastUploadStarted => '빠른 업로드가 시작되었습니다...';

  @override
  String get success => '성공!';

  @override
  String get deletePhotoWarning => '이 사진은 게시판에서 영구적으로 삭제됩니다.';

  @override
  String get photoDeleted => '사진이 삭제되었습니다.';

  @override
  String get wordHunter => '단어 사냥꾼';

  @override
  String get chapterBeast => '회차 파괴자';

  @override
  String get masterWriter => '집필 거장';

  @override
  String get wordWizard => '단어 마법사';

  @override
  String get commentator => '비평가';

  @override
  String get critic => '평론가';

  @override
  String get phenomenon => '인기 스타';

  @override
  String get explorer => '탐험가';

  @override
  String get streakCatcher => '기록 수집가';

  @override
  String get librarian => '사서';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' 카테고리에 이야기가 없습니다.';
  }

  @override
  String get messages => '메시지';

  @override
  String get noMessagesYet => '아직 메시지가 없습니다.';

  @override
  String get searchUser => '사용자 검색...';

  @override
  String get userNotFound => '사용자를 찾을 수 없습니다';

  @override
  String get noChatHistory => '아직 대화가 없습니다. 인사를 건네보세요! 👋';

  @override
  String get photoMessage => '📷 사진';

  @override
  String get writeMessage => '메시지 입력...';

  @override
  String get rooms => '대화방';

  @override
  String get pinnedMessages => '고정된 메시지';

  @override
  String slowModeHint(int count) {
    return '슬로우 모드 ($count초)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '# $roomName 방에 메시지 보내기';
  }

  @override
  String get searchMessagesHint => '메시지에서 검색...';

  @override
  String get channelType => '채널 유형';

  @override
  String get generalChannel => '일반';

  @override
  String get announcementChannel => '공지사항 (관리자만 작성 가능)';

  @override
  String get onlyAdminsCanPost => '이 채널은 관리자만 게시물을 올릴 수 있습니다.';

  @override
  String get channelName => '채널 이름';

  @override
  String get readingBuddy => '독서 친구';

  @override
  String get matchModeClosed => '매칭 모드 비활성화';

  @override
  String get matchModeDesc =>
      '매칭 시스템을 켜면 같은 책을 읽는 사람들과 만날 수 있습니다.\n\n사진과 관심사가 매칭 카드에 표시됩니다.';

  @override
  String get startMatching => '매칭 시작하기';

  @override
  String get whoAreYouLookingFor => '누구를 찾으시나요?';

  @override
  String get everyone => '모두';

  @override
  String get matchFound => '🔥 매칭 성공!';

  @override
  String matchedWith(String name) {
    return '$name님과 매칭되었습니다!';
  }

  @override
  String get startChattingDesc => '대화 화면에서 대화를 시작할 수 있습니다.';

  @override
  String get keepSwiping => '계속 둘러보기';

  @override
  String get writeMessageBtn => '메시지 보내기';

  @override
  String get noOneLeft => '현재 매칭 가능한 상대가 없습니다.';

  @override
  String noOneInCat(String category) {
    return '$category 카테고리에 아무도 없습니다.';
  }

  @override
  String get resetHistoryRetry => '기록 초기화 후 다시 시도';

  @override
  String get sameBookReason => '같은 책을 읽는 중 📖';

  @override
  String get commonInterestsReason => '공통 관심사 🎭';

  @override
  String get discoverNewReason => '새로운 인연 발견 👋';

  @override
  String get myLibrary => '내 서재';

  @override
  String get downloads => '다운로드';

  @override
  String get libraryEmpty => '서재가 비어 있습니다.\n탐색 탭에서 새 이야기를 추가해 보세요!';

  @override
  String get downloadsEmpty => '다운로드한 이야기가 없습니다.\n이야기 상세 화면에서 다운로드할 수 있습니다.';

  @override
  String get deletingAllNotifications => '모든 알림을 삭제 중입니다...';

  @override
  String get noNotificationsToDelete => '삭제할 알림이 없습니다.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count개의 알림이 삭제되었습니다.';
  }

  @override
  String deleteError(String error) {
    return '삭제 중 오류 발생: $error';
  }

  @override
  String get notifications => '알림';

  @override
  String get deleteAllConfirm => '전체 삭제';

  @override
  String get deleteAllWarning => '모든 알림을 삭제하시겠습니까?';

  @override
  String get profileInfoMissing => '프로필 정보가 없습니다. 알림 등록 오류.';

  @override
  String get noNotifications => '아직 알림이 없습니다.';

  @override
  String get newChapterPrefix => '새 회차: ';

  @override
  String get newInlineCommentTitle => '새 단락 댓글 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name님이 회원님의 선택 영역에 댓글을 남겼습니다.';
  }

  @override
  String get deleteAccountWarning =>
      '30일 이내에 다시 로그인하면 계정을 복구할 수 있습니다.\n30일이 지나면 모든 데이터가 \'영구적으로 삭제\'됩니다.';

  @override
  String get continueBtn => '계속';

  @override
  String get securityCheck => '보안 확인';

  @override
  String get enterPasswordConfirm => '본인 확인을 위해 비밀번호를 입력해 주세요.';

  @override
  String get verificationRequest => '인증 신청';

  @override
  String get verificationRequestDesc =>
      '계정의 독창성과 가치를 인증받으시겠습니까?\n\n신청을 보내면 관리자 패널에 요청이 생성됩니다.';

  @override
  String get submitApplication => '신청서 제출';

  @override
  String get applicationSent => '신청서가 성공적으로 제출되었습니다!';

  @override
  String get verifiedAccount => '인증된 계정';

  @override
  String get applicationUnderReview => '신청 검토 중';

  @override
  String get requestVerification => '인증 요청하기';

  @override
  String get account => '계정';

  @override
  String get logout => '로그아웃';

  @override
  String get codexStore => 'Codex 상점 💎';

  @override
  String get webPaymentNotSupported => '웹 버전에서는 결제가 지원되지 않습니다';

  @override
  String get useMobileForCoins => '코인 구매 또는 광고 시청을 위해\n모바일 앱을 사용해 주세요.';

  @override
  String get paymentFailed => '결제에 실패했습니다.';

  @override
  String coinsLoadedSuccess(int amount) {
    return '성공! $amount 코인이 충전되었습니다.';
  }

  @override
  String get freeCoin => '무료 코인';

  @override
  String get watchAdEarnCoin => '광고 보고 1 코인 받기!';

  @override
  String get watch => '시청';

  @override
  String get googlePlayPackages => 'Google Play 패키지';

  @override
  String get appStorePackages => 'App Store 패키지';

  @override
  String get productNotFound => '상품을 찾을 수 없습니다.';

  @override
  String get storeConnectionFailed => '상점 연결에 실패했습니다.';

  @override
  String get leaderboard => '리더보드 🏆';

  @override
  String get metricWord => '단어 수';

  @override
  String get metricRating => '평점';

  @override
  String get metricFollower => '팔로워';

  @override
  String shareImageText(String url) {
    return 'Codex 앱에서 이 이미지를 확인해 보세요: $url';
  }

  @override
  String get ended => '종료';

  @override
  String get continueReadingBtn => '계속 읽기';

  @override
  String get newMatchGreeting => '새로운 매칭! 인사를 나눠보세요 👋';

  @override
  String get ongoing => '연재 중';

  @override
  String get newStory => '새 이야기';

  @override
  String get categorySelectLabel => '카테고리 선택';

  @override
  String get youngAdult => '청소년';

  @override
  String get newAdult => '뉴 어덜트';

  @override
  String get adult => '성인';

  @override
  String get createStoryTitle => '이야기 만들기';

  @override
  String get createButton => '만들기';

  @override
  String get coverSelect => '커버 선택';

  @override
  String get pickCategory => '카테고리 선택';

  @override
  String get addCharacterLabel => '캐릭터 추가';

  @override
  String get targetAudienceLabel => '타겟 독자';

  @override
  String get descriptionIntroLabel => '작품 소개';

  @override
  String get aiIntroButton => 'AI로 소개문 작성';

  @override
  String get introHint => '독자들에게 작품을 간단히 소개해 보세요...';

  @override
  String get addTagLabel => '태그 추가';

  @override
  String get copyrightsLabel => '저작권';

  @override
  String get copyrightTypeLabel => '저작권 유형';

  @override
  String get copyrightAcceptLabel => '저작권 및 규정에 동의합니다.';

  @override
  String get searchHint => '책, 주제 또는 태그 검색...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName 카테고리에서 검색...';
  }

  @override
  String get works => '작품';

  @override
  String get woman => '여성';

  @override
  String get man => '남성';

  @override
  String get startChatting => '대화 시작하기';

  @override
  String get matchScreenTitle => '매칭 화면';

  @override
  String get filter => '필터';

  @override
  String get noMatchesLeft => '매칭 가능한 상대가 없습니다';

  @override
  String noMatchesFilter(String gender) {
    return '$gender 카테고리에 매칭된 상대가 없습니다';
  }

  @override
  String get resetHistory => '기록 초기화';

  @override
  String get notSpecified => '지정되지 않음';

  @override
  String get catAction => '액션';

  @override
  String get catSciFi => 'SF';

  @override
  String get catDystopia => '디스토피아';

  @override
  String get catFantasy => '판타지';

  @override
  String get catTeen => '하이틴';

  @override
  String get catChickLit => '칙릿';

  @override
  String get catThriller => '스릴러';

  @override
  String get catMystery => '미스터리';

  @override
  String get catHorror => '공포';

  @override
  String get catWerewolf => '늑대인간';

  @override
  String get catNonFiction => '비소설';

  @override
  String get catHumor => '유머';

  @override
  String get catParanormal => '초자연';

  @override
  String get catRomance => '로맨스';

  @override
  String get catSpiritual => '영성';

  @override
  String get catPoetry => '시';

  @override
  String get catHistorical => '역사 소설';

  @override
  String get catVampire => '뱀파이어';

  @override
  String get catLiterary => '문학 소설';

  @override
  String get catFanfic => '2차 창작';

  @override
  String get catDrama => '드라마';

  @override
  String get catFuturistic => '미래지향적';

  @override
  String get catClassics => '세계 고전';

  @override
  String get catBiography => '전기 / 자서전';

  @override
  String get catPhilosophy => '철학';

  @override
  String get catNovella => '중편 소설';

  @override
  String get cantStopReading => '멈출 수 없는 재미';

  @override
  String get home => '홈';

  @override
  String get explore => '탐색';

  @override
  String get write => '창작';

  @override
  String get library => '서재';

  @override
  String get profile => '프로필';

  @override
  String get writersOfTheWeek => '이번 주의 작가';

  @override
  String get downloaded => '다운로드 완료';

  @override
  String get emptyLibrary => '서재가 비어 있습니다. 탐색 탭에서 새 이야기를 추가해 보세요.';

  @override
  String get emptyDownloads => '아직 다운로드한 이야기가 없습니다.';

  @override
  String get sendTip => '후원하기';

  @override
  String get profileTitle => '프로필';

  @override
  String get followers => '팔로워';

  @override
  String get following => '팔로잉';

  @override
  String get readingLists => '컬렉션';

  @override
  String get aboutMe => '자기소개';

  @override
  String get joined => '가입일';

  @override
  String get logOut => '로그아웃';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get noWorksYet => '아직 공유된 작품이 없습니다.';

  @override
  String get noReadingLists => '아직 생성된 독서 목록이 없습니다.';

  @override
  String get editProfileTitle => '프로필 수정';

  @override
  String get changeProfilePhoto => '프로필 사진 변경';

  @override
  String get changeCoverPhoto => '커버 사진 변경';

  @override
  String get enterUsername => '사용자 이름을 입력하세요';

  @override
  String get bioHint => '자신에 대해 간단히 소개해 주세요...';

  @override
  String get websiteHint => '웹사이트 또는 SNS 링크';

  @override
  String get locationHint => '도시, 국가';

  @override
  String get saveChanges => '변경사항 저장';

  @override
  String get profileUpdated => '프로필이 성공적으로 업데이트되었습니다!';

  @override
  String get uploadingImage => '사진 업로드 중...';

  @override
  String get imageUploadError => '사진 업로드 중 오류가 발생했습니다.';

  @override
  String get enterValidUrl => '유효한 인터넷 주소를 입력해 주세요.';

  @override
  String get createdBoards => '생성한 게시판';

  @override
  String get earnedBadges => '획득한 배지';

  @override
  String get totalPoints => '총 포인트';

  @override
  String get userBio => '사용자 소개';

  @override
  String get noBadgesYet => '아직 획득한 배지가 없습니다.';

  @override
  String get supportButton => '후원하기';

  @override
  String get sendGift => '선물 보내기';

  @override
  String get gift => '선물';

  @override
  String get supportConfirmTitle => '작가 후원';

  @override
  String get supportConfirmMsg => '이 이야기를 후원하기 위해 코인을 보내시겠습니까?';

  @override
  String get giftSentThanks => '후원해 주셔서 감사합니다! 🎁';

  @override
  String get onlineStatus => '온라인';

  @override
  String get offlineStatus => '오프라인';

  @override
  String get typingStatus => '입력 중...';

  @override
  String lastSeen(String time) {
    return '마지막 접속: $time';
  }

  @override
  String get typeSomething => '내용을 입력하세요...';

  @override
  String get deleteChatTitle => '대화 삭제';

  @override
  String get deleteChatConfirm => '이 대화는 영구적으로 삭제됩니다. 정말 삭제하시겠습니까?';

  @override
  String get blockUserTitle => '사용자 차단';

  @override
  String get blockUserConfirm => '이 사용자를 차단하시겠습니까?';

  @override
  String get muteNotifications => '알림 끄기';

  @override
  String get unmuteNotifications => '알림 켜기';

  @override
  String get yesterday => '어제';

  @override
  String get audioMessage => '음성 메시지';

  @override
  String get videoMessage => '동영상';

  @override
  String get fileMessage => '파일';

  @override
  String get markAllRead => '모두 읽음으로 표시';

  @override
  String get clearAll => '모두 지우기';

  @override
  String get notificationSettings => '알림 설정';

  @override
  String newFollowerNotif(String name) {
    return '$name님이 회원님을 팔로우하기 시작했습니다.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name님이 회원님의 이야기를 좋아합니다: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name님이 회원님의 이야기에 댓글을 남겼습니다.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return '\"$storyTitle\" 이야기에 새 회차가 게시되었습니다!';
  }

  @override
  String get systemMessage => '시스템 메시지';

  @override
  String get earlier => '이전 알림';

  @override
  String get newNotif => '새로운 알림';

  @override
  String get monthlyRank => '월간 랭킹';

  @override
  String get allTimeRank => '전체 랭킹';

  @override
  String get topWriters => '인기 작가';

  @override
  String get topReaders => '다독가';

  @override
  String get rankColumn => '순위';

  @override
  String get scoreColumn => '점수';

  @override
  String get userColumn => '사용자';

  @override
  String get retention => '충성도';

  @override
  String get audience => '독자층';

  @override
  String get avgReadingTime => '평균 독서 시간';

  @override
  String get readerRetention => '독자 유지율';

  @override
  String get ageGroups => '연령대별 분포';

  @override
  String get dailyReadsTitle => '일일 조회수 (최근 14일)';

  @override
  String get noDailyData => '아직 일일 데이터가 생성되지 않았습니다.';

  @override
  String get dailyDataDesc => '조회가 시작되면 날짜별 그래프가 여기에 표시됩니다.';

  @override
  String get noReadingData => '아직 독서 데이터가 생성되지 않았습니다.';

  @override
  String get readingDataDesc => '독자들이 회차를 읽으면 그래프가 생성됩니다.';

  @override
  String get realReadingStats => '회차별 실제 조회수';

  @override
  String get noAudienceData => '독자 데이터가 충분하지 않습니다.';

  @override
  String get audienceDataDesc => '독자층이 두터워지면 이 데이터가 생성됩니다.';

  @override
  String get writerSubscription => '작가 구독';

  @override
  String get subscribe => '구독하기';

  @override
  String get subscribed => '구독 중';

  @override
  String subscriptionInfo(int amount) {
    return '구독료: 월 $amount 코인';
  }

  @override
  String get subscribeConfirm => '구독하시겠습니까?';

  @override
  String subscribeDesc(String name, int amount) {
    return '$name 작가를 월간 구독하여 후원할 수 있습니다.\n\n비용: $amount 코인';
  }

  @override
  String get insufficientCoinsSub => '잔액이 부족합니다. 상점으로 이동하시겠습니까?';

  @override
  String get subscriptionSuccess => '성공적으로 구독되었습니다!';

  @override
  String get subscriptionRevenue => '구독 수익';

  @override
  String get shareQuote => '문구 공유';

  @override
  String get shareAsImage => '이미지로 공유';

  @override
  String get shareOnInstagram => '공유하기';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle 이야기의 한 구절...';
  }

  @override
  String get codexOriginal => 'CODEX 오리지널';

  @override
  String get subscriptionApply => '구독 기능 신청';

  @override
  String get subscriptionActive => '구독 기능 활성화됨';

  @override
  String get subscriptionPending => '구독 기능 심사 중';

  @override
  String get subscriptionDialogTitle => '구독 기능 신청';

  @override
  String get subscriptionRequirementMsg =>
      '수익 창출 및 구독 기능을 열려면 다음 조건을 충족해야 합니다:';

  @override
  String get subscriptionRequirement1 => '최소 1권 이상의 도서 게시';

  @override
  String get subscriptionRequirement2 => '누적 조회수 10,000회';

  @override
  String get verificationRequirement3 => '팔로워 1,000명';

  @override
  String get verificationRequirementMsg =>
      '인증 배지(블루 체크)를 받으려면 다음 조건을 충족해야 합니다:';

  @override
  String get verificationApply => '인증 요청하기';

  @override
  String get verificationPending => '인증 심사 중';

  @override
  String get verificationActive => '인증된 계정';

  @override
  String get sendApplication => '신청서 보내기';

  @override
  String get cleanupFeatured => '잘못된 추천 기록 정리';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '잘못된 추천 기록 $count건이 정리되었습니다.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name님을 구독하세요!';
  }

  @override
  String get subscribeBenefit => '전용 콘텐츠를 즐기고 작가를 후원하세요.';

  @override
  String get startSubscription => '구독 시작하기';

  @override
  String get searchPlaceholder => '책 또는 작가 검색...';

  @override
  String get noResultsFound => '검색 결과가 없습니다.';

  @override
  String get offlineSyncError => '오프라인 데이터를 동기화할 수 없습니다.';

  @override
  String get minWithdrawLimit => '최소 출금 한도';

  @override
  String get minWithdrawLimitShort => '최소 출금';

  @override
  String get insufficientLimit => '한도 미달';

  @override
  String get giftAndSales => '선물 및 회차 판매';

  @override
  String get subscriptionEarnings => '구독 수익';

  @override
  String get grossEarnings => '총 수익:';

  @override
  String get deductionRate => '공제율:';

  @override
  String get netEarnings => '실수령액:';

  @override
  String get subscriptionIncome => '구독 수입';

  @override
  String get chapterSaleIncome => '회차 판매 수입';

  @override
  String get unknownReader => '익명의 독자';

  @override
  String get globalPaymentInfo => '송금/지갑 정보';

  @override
  String get sponsoredAd => '스폰서 광고';

  @override
  String get adDescription => '프리미엄 버전을 구매하면 광고를 제거할 수 있습니다!';

  @override
  String get lookNow => '지금 확인하기';

  @override
  String crossedPathMsg(String roadName) {
    return '$roadName 거리에서 스쳐 지나갔습니다';
  }

  @override
  String get reportUser => '사용자 신고';

  @override
  String get reportReasonDesc => '신고 사유를 선택해 주세요:';

  @override
  String get reason => '사유...';

  @override
  String get userUnblocked => '사용자 차단이 해제되었습니다';

  @override
  String get youBlockedThisUser => '이 사용자를 차단했습니다';

  @override
  String get editMessage => '수정';

  @override
  String get deleteMessage => '메시지 삭제';

  @override
  String get replyMessage => '답장';

  @override
  String get messageDeleted => '삭제된 메시지입니다';

  @override
  String get messageEdited => '(수정됨)';

  @override
  String get you => '나';

  @override
  String get privacyPolicyTitle => '개인정보 처리방침';

  @override
  String get termsOfUseTitle => '이용약관';

  @override
  String get privacyPolicyContent =>
      '개인정보 처리방침\n최종 업데이트: 2025.12.27\n\n1. 도입\nCodex(\"앱\", \"우리\")는 사용자(\"사용자\", \"귀하\")의 개인정보를 보호하기 위해 최선을 다합니다. 이 개인정보 처리방침은 모바일 앱을 사용할 때 귀하의 개인 데이터가 어떻게 수집, 처리, 저장 및 공유되는지 자세히 설명합니다.\n\n2. 수집하는 정보\n서비스 제공 및 개선을 위해 다음과 같은 유형의 데이터를 수집합니다.\n\nA. 귀하가 직접 제공하는 정보:\n• 계정 정보: 회원가입 시 제공하는 이메일 주소, 사용자 이름, 비밀번호(암호화됨) 및 프로필 사진.\n• 사용자 콘텐츠(UGC): 귀하가 작성한 이야기, 도서, 회차 내용, 댓글, 단락 댓글 및 독서 목록.\n• 커뮤니케이션: 고객 지원 팀과 주고받은 서신.\n\nB. 자동으로 수집되는 정보:\n• 기기 정보: 기기 모델, 운영체제 버전, 고유 기기 식별자(Device ID), IP 주소.\n• 이용 데이터: 조회 시간, 조회한 페이지, 클릭 수, 상호작용 및 앱 내 이동 기록.\n• 위치 데이터: 일반적인 위치 데이터(국가/도시 단위)는 분석 목적으로 사용될 수 있습니다(GPS를 통한 정밀 위치 추적은 하지 않음).\n\n3. 데이터 사용 목적\n수집한 데이터를 다음과 같은 목적으로 사용합니다.\n• 서비스 제공: 앱의 기본 기능(이야기 읽기/쓰기) 제공.\n• 개인화: 관심사에 맞는 도서 추천 및 광고 표시.\n• 보안: 사기 방지, 스팸 차단 및 계정 보안 유지.\n• 분석: 앱 성능 측정 및 오류 해결.\n• 법적 의무: 법적 요청에 대한 응답.\n\n4. 제3자 서비스 및 공유\n귀하의 데이터는 앱 운영을 위해 다음과 같은 신뢰할 수 있는 제3자 서비스 제공업체와 공유될 수 있습니다.\n\n• Google Firebase:\n  - Authentication: 계정 인증 보안.\n  - Firestore & Storage: 데이터 및 이미지 클라우드 저장.\n  - Analytics: 이용 통계 익명 분석.\n  - Crashlytics: 앱 충돌 보고서 확인.\n\n• Google AdMob:\n  - 앱 내 개인 맞춤 광고 제공을 위해 기기 식별자(Advertising ID) 사용.\n\n5. 데이터 보안\n귀하의 데이터는 업계 표준 보안 프로토콜(SSL/TLS 암호화)로 보호됩니다. Firebase 인프라의 보안 서버에 저장됩니다. 그러나 인터넷을 통한 어떠한 데이터 전송도 100% 안전함을 보장할 수는 없습니다.\n\n6. 아동의 개인정보 보호\n우리의 앱은 만 13세 미만 아동을 대상으로 하지 않습니다. 만 13세 미만 아동의 개인 데이터를 인지하고 수집한 경우 이를 즉시 삭제합니다.\n\n7. 데이터 삭제 (계정 삭제)\n사용자는 언제든지 설정 메뉴의 \"계정 삭제\" 옵션을 사용하여 계정과 모든 개인 데이터를 영구적으로 삭제할 수 있습니다. 삭제 프로세스는 되돌릴 수 없으며 모든 콘텐츠(이야기, 댓글)는 데이터베이스에서 제거되거나 익명화됩니다.\n\n8. 문의하기\n이 방침에 대해 궁금한 점이 있으면 문의해 주세요.\n이메일: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      '이용약관 (EULA)\n최종 업데이트: 2025.12.27\n\n1. 당사자 및 동의\n이 이용약관은 Codex 앱(\"앱\")을 다운로드하고 사용하는 모든 사람(\"사용자\")과 Codex(\"회사\") 간의 구속력 있는 계약입니다. 앱을 사용함으로써 귀하는 이 약관에 미리 동의하게 됩니다.\n\n2. 계정 보안\n• 사용자는 자신의 계정 보안에 대한 책임이 있습니다.\n• 비밀번호 공유는 금지됩니다.\n• 타인의 이름으로 계정을 개설하거나 사칭 계정을 만들 수 없습니다.\n\n3. 콘텐츠 정책 및 사용자 행동 (UGC)\nCodex는 사용자가 콘텐츠를 제작하는 것을 허용합니다. 다음 행위는 \'엄격히 금지\'되며 계정이 영구적으로 폐쇄(차단)될 수 있습니다.\n\nA. 금지된 콘텐츠:\n• 혐오 표현: 인종, 종교, 성별, 성적 지향 또는 출신 국가에 따른 차별 및 모욕.\n• 폭력 및 괴롭힘: 위협, 괴롭힘, 자살 조장 또는 과도한 폭력이 포함된 텍스트.\n• 음란물: 성적 콘텐츠 및 아동 학대를 포함한 모든 형태의 콘텐츠.\n• 불법 활동: 마약, 무기 판매 또는 범죄 조장.\n\nB. 스팸 및 조작:\n• 반복적인 댓글, 허위 조회수 조작 또는 시스템 남용.\n\n4. 지식재산권 및 저작권\n• 작가 권리: 귀하가 Codex에서 작성한 이야기와 도서의 저작권은 100% 귀하에게 있습니다. Codex는 귀하의 저작물에 대한 소유권을 주장하지 않습니다.\n• 라이선스 부여: 앱에 콘텐츠를 업로드함으로써 귀하는 Codex에 해당 콘텐츠를 앱 내에서 표시, 게시, 홍보 및 저장할 수 있는 전 세계적이고 무상인 라이선스를 부여하게 됩니다.\n• 저작권 침해: 허가 없이 타인의 저작물을 복제(표절)하는 것은 금지됩니다. 저작권 침해 신고가 접수되면 해당 콘텐츠는 삭제되며, 반복될 경우 사용자 계정이 폐쇄됩니다.\n\n5. 구독 및 가상 상품 (COIN)\n• 코인 시스템: 앱 내에서 구매한 \"코인\"은 가상 상품이며 실제 화폐가 아닙니다.\n• 환불 정책: 디지털 상품의 특성상 코인 구매 후에는 환불이 불가능합니다.\n• 수익 모델: 작가는 Codex가 정한 결제 기준 및 규정에 따라 구독 시스템을 통해 발생한 수익을 청구할 수 있습니다.\n\n6. 책임 제한\n앱은 \"있는 그대로\" 제공됩니다. Codex는 앱이 중단 없이 작동하거나 오류가 없거나 데이터 손실이 발생하지 않음을 보장하지 않습니다. 사용자가 공유한 콘텐츠에 대해 Codex는 책임을 지지 않습니다.\n\n7. 변경사항\nCodex는 언제든지 이 약관을 업데이트할 권리를 보유합니다. 중요한 변경사항은 앱 내에서 공지됩니다.';

  @override
  String get genreTraveler => '장르 여행가';

  @override
  String get marathonRunner => '마라톤 독자';

  @override
  String get speedReader => '폭풍 독식자';

  @override
  String get libraryWorm => '서재의 책벌레';

  @override
  String get loyalReader => '충성스러운 독자';

  @override
  String get consistencyKing => '성실의 끝판왕';

  @override
  String get bestSeller => '베스트셀러 작가';

  @override
  String get lordOfWords => '단어의 제왕';

  @override
  String get firstStep => '첫 걸음';

  @override
  String get sharer => '공유의 달인';

  @override
  String get patron => '후원자';

  @override
  String get founder => '창립 멤버';

  @override
  String get level => '레벨';

  @override
  String get locked => '잠김';

  @override
  String get writersOfTheDay => '오늘의 작가';

  @override
  String get noCommentsYet => '아직 댓글이 없습니다.';

  @override
  String get storyWorld => '이야기 세계관';

  @override
  String get exploreStoryWorld => '세계관 탐험하기';

  @override
  String get worldAndGlossary => '세계관 및 용어사전';

  @override
  String get timeline => '타임라인';

  @override
  String get addCharacter => '캐릭터 추가';

  @override
  String get editCharacter => '캐릭터 수정';

  @override
  String get charNameLabel => '이름';

  @override
  String get charRoleLabel => '역할 (예: 주인공)';

  @override
  String get charDescLabel => '특징/성격';

  @override
  String get noCharactersYet => '아직 추가된 캐릭터가 없습니다.';

  @override
  String get unnamed => '이름 없음';

  @override
  String get newEntry => '새 항목';

  @override
  String get termNameLabel => '용어/이름';

  @override
  String get descriptionLabel => '설명';

  @override
  String get typeLocation => '장소';

  @override
  String get typeTerm => '용어';

  @override
  String get typeLocationLabel => '장소';

  @override
  String get typeTermLabel => '용어';

  @override
  String get typeItem => '아이템';

  @override
  String get typeMagic => '마법/능력';

  @override
  String get noDescription => '설명이 없습니다.';

  @override
  String get addEvent => '사건 추가';

  @override
  String get eventHint => '어떤 사건인가요?';

  @override
  String get addToPlaylist => '목록에 추가';

  @override
  String get createPlaylist => '새 목록 만들기';

  @override
  String get playlistNameHint => '목록 이름 (예: 최고의 공포 소설)';

  @override
  String get noPlaylists => '아직 목록이 없습니다.';

  @override
  String get noPublicPlaylists => '이 사용자는 공개된 목록이 없습니다.';

  @override
  String get addedToPlaylist => '목록에 추가되었습니다';

  @override
  String get removedFromPlaylist => '목록에서 제거되었습니다';

  @override
  String get deletePlaylistQuestion => '이 독서 목록을 삭제하시겠습니까?';

  @override
  String get discussionTitle => '토론 광장';

  @override
  String get discussionPlaceholder => '의견을 공유하세요...';

  @override
  String get globalFeed => '탐색';

  @override
  String get followingFeed => '팔로잉 피드';

  @override
  String get repost => '재공유';

  @override
  String get reply => '답글';

  @override
  String get loadMore => '더 보기';

  @override
  String characterLimit(int count) {
    return '남은 글자: $count';
  }

  @override
  String get reposted => '재공유됨';

  @override
  String get discussionDetailTitle => '토론 상세';

  @override
  String get discussionDeleted => '삭제된 토론입니다.';

  @override
  String get commentsTitle => '댓글';

  @override
  String get noComments => '아직 댓글이 없습니다.';

  @override
  String get writeComment => '댓글을 입력하세요...';

  @override
  String replyingTo(String userName) {
    return '$userName님에게 답글 남기는 중';
  }

  @override
  String get hintReply => '답글을 입력하세요...';

  @override
  String get hintComment => '댓글을 입력하세요...';

  @override
  String get selectStory => '이야기 선택';

  @override
  String get searchBook => '책 검색...';

  @override
  String get noResults => '검색 결과가 없습니다.';

  @override
  String get anonymous => '익명';

  @override
  String get emptyFollowing => '팔로잉 피드가 비어 있습니다.';

  @override
  String get quoteShared => '문구가 공유되었습니다!';

  @override
  String get quote => '인용';

  @override
  String get quoteSubtitle => '의견을 추가해 공유하기';

  @override
  String get reportReason => '신고 사유...';

  @override
  String get writeSomething => '내용을 입력하세요...';

  @override
  String get authorLabel => '작가';

  @override
  String get readButton => '읽기';

  @override
  String shareText(String content) {
    return '$content \n\nCodex 앱에서 공유되었습니다.';
  }

  @override
  String get timeJustNow => '방금 전';

  @override
  String timeMinutes(int count) {
    return '$count분 전';
  }

  @override
  String timeHours(int count) {
    return '$count시간 전';
  }

  @override
  String timeDays(int count) {
    return '$count일 전';
  }

  @override
  String get popularSearches => '인기 검색어';

  @override
  String get discussionsTab => '토론';

  @override
  String get booksTab => '도서';

  @override
  String get noDiscussionFound => '일치하는 토론을 찾을 수 없습니다.';

  @override
  String get incomeSection => '수익 및 신청';

  @override
  String get blockUser => '차단된 사용자';

  @override
  String get noBlockedUsers => '차단된 사용자가 없습니다.';

  @override
  String get unblockSuccess => '사용자 차단이 해제되었습니다.';

  @override
  String get userBlocked => '사용자 차단됨';

  @override
  String get reportSent => '신고가 접수되었습니다.';

  @override
  String get userBlockedDescription => '사용자를 차단하여 프로필 내용을 볼 수 없습니다.';

  @override
  String get unblockUserCapital => '차단 해제';

  @override
  String get addToList => '목록에 추가';

  @override
  String get createNewList => '새 목록 만들기';

  @override
  String get listNameHint => '목록 이름 (예: 슬픈 이야기들)';

  @override
  String get noListsYet => '아직 목록이 없습니다.';

  @override
  String get untitledList => '제목 없는 목록';

  @override
  String get seeAll => '전체 보기';

  @override
  String get noTrendingTags => '현재 생성된 트렌드가 없습니다';

  @override
  String get quickSearch => '빠른 검색';

  @override
  String get trendingTitle => '당신을 위한 트렌드';

  @override
  String get confirmPassword => '비밀번호 확인';

  @override
  String get passwordsDoNotMatch => '비밀번호가 일치하지 않습니다.';

  @override
  String get usernameAlreadyExists => '이미 사용 중인 이름입니다. 다른 이름을 입력해 주세요.';

  @override
  String get googleAccountRestored => '이전 계정이 성공적으로 복구되었습니다.';

  @override
  String get ageRequiredForGoogle => '계속하려면 생년월일을 선택해 주세요.';

  @override
  String get emailAlreadyInUse => '이미 다른 계정에서 사용 중인 이메일입니다.';

  @override
  String get weakPassword => '비밀번호가 너무 취약합니다. 더 강력한 비밀번호를 선택해 주세요.';

  @override
  String get passwordWrong => '입력하신 비밀번호가 틀렸습니다.';

  @override
  String get logoutConfirmation => '로그아웃하시겠습니까?';

  @override
  String get pioneerBadge => '개척자';

  @override
  String get pioneerBadgeDesc => 'Codex 초기 멤버';

  @override
  String registrationRank(int rank) {
    return '가입 순위: $rank번째';
  }

  @override
  String get verifiedBadge => '인증됨';

  @override
  String get verifiedBadgeDesc => '인증된 작가';

  @override
  String get wordHunterDesc => '10,000 단어를 찾아냈습니다';

  @override
  String get chapterBeastDesc => '50개 회차를 읽었습니다';

  @override
  String get genreTravelerDesc => '5개의 다른 장르를 읽었습니다';

  @override
  String get marathonRunnerDesc => '3시간 연속으로 독서했습니다';

  @override
  String get speedReaderDesc => '하루 만에 한 권을 완독했습니다';

  @override
  String get libraryWormDesc => '서재에 도서 20권을 추가했습니다';

  @override
  String get loyalReaderDesc => '7일 연속으로 접속했습니다';

  @override
  String get consistencyKingDesc => '한 달 동안 매일 글을 썼습니다';

  @override
  String get bestSellerDesc => '독자 1,000명에게 도달했습니다';

  @override
  String get lordOfWordsDesc => '100,000자 이상의 글을 썼습니다';

  @override
  String get firstStepDesc => '첫 번째 이야기를 게시했습니다';

  @override
  String get sharerDesc => '친구들에게 이야기 10개를 공유했습니다';

  @override
  String get patronDesc => '코인으로 작가를 후원했습니다';

  @override
  String get founderDesc => '초기 멤버 100명 중 한 명';

  @override
  String get like => '좋아요';

  @override
  String get nope => '패스';

  @override
  String get superLike => '슈퍼 라이크';

  @override
  String get swipeLimitReached => '오늘의 책갈피 한도에 도달했습니다!';

  @override
  String get hour => '시간';

  @override
  String get minute => '분';

  @override
  String get second => '초';

  @override
  String get charImageLabel => '캐릭터 이미지';

  @override
  String get editEntry => '항목 수정';

  @override
  String get type => '유형';

  @override
  String get noEntriesYet => '아직 항목이 없습니다.';

  @override
  String get editEvent => '사건 수정';

  @override
  String get noEventsYet => '아직 사건이 없습니다.';

  @override
  String get search => '검색';

  @override
  String get matureContentInfo => '이 이야기에 성인용 콘텐츠(폭력, 비속어 또는 선정성)가 포함되어 있나요?';

  @override
  String get freeChaptersCount => '무료 회차 수';

  @override
  String get storyTitleHint => '이야기 제목을 지어주세요...';

  @override
  String get freeChaptersCountLabel => '무료 회차 수';

  @override
  String get storySummaryHint => '독자들의 호기심을 자극할 짧은 줄거리를 써주세요.';

  @override
  String get trending => '트렌드';

  @override
  String get newLabel => '새로운';

  @override
  String get mostPopularWork => '가장 인기 있는 작품';

  @override
  String get joinedAt => '가입일';

  @override
  String get socialMedia => '소셜 미디어';

  @override
  String get months => '개월';

  @override
  String get paymentMethodInfo => '결제 수단 정보';

  @override
  String get paymentMethodHint => '결제 수단을 선택하거나 추가하세요';

  @override
  String get systemDeduction => '시스템 공제';

  @override
  String get popularFeed => '인기 피드';

  @override
  String get discussionSearchHint => '책, 주제 또는 태그 검색...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '답글 $count개 보기',
      one: '답글 1개 보기',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 이야기',
      one: '1개의 이야기',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' 목록을 확인해 보세요! $count개의 이야기가 들어있어요.';
  }

  @override
  String get sharePost => '공유하기';

  @override
  String get noDiscussions => '아직 조용하네요. 침묵을 깨보세요!';

  @override
  String get social => '소셜';

  @override
  String get system => '시스템';

  @override
  String get notificationsTitle => '알림';

  @override
  String get unblockUser => '차단 해제';

  @override
  String get charactersLabel => '캐릭터';

  @override
  String get today => '오늘';

  @override
  String get startDiscussion => '토론 시작하기';

  @override
  String get reportPost => '게시물 신고';

  @override
  String get legalSection => '법적 정보';

  @override
  String get noTrending => '현재 트렌드가 없습니다';

  @override
  String get amount => '금액';

  @override
  String get invalidFeaturedCleared => '잘못된 추천 기록이 정리되었습니다.';

  @override
  String get blockConfirmation => '이 사용자를 차단하시겠습니까?';

  @override
  String get recommendationsForYou => '당신을 위한 추천';

  @override
  String get noRecommendations => '아직 추천할 내용이 없습니다.';

  @override
  String get noStoriesFound => '이야기를 찾을 수 없습니다.';

  @override
  String get users => '사용자';

  @override
  String get searchForUsers => '사용자를 검색하려면 입력하세요...';

  @override
  String get noUsersFound => '사용자를 찾을 수 없습니다.';

  @override
  String get requests => '요청';

  @override
  String get matches => '매칭';

  @override
  String get noMatchesYet => '아직 매칭 내역이 없습니다.';

  @override
  String get selected => '선택됨';

  @override
  String get mostLikedChapter => '최고 좋아요 회차';

  @override
  String get cantMessage => '메시지를 보낼 수 없습니다';

  @override
  String get copy => '복사';

  @override
  String get addSection => '단락 추가';

  @override
  String get popularTags => '인기 태그';

  @override
  String get writerStats => '작가 통계';

  @override
  String get mustLogin => '로그인이 필요합니다';

  @override
  String get readyToExploreWorld => '새로운 세계를 탐험할 준비가 되셨나요?';

  @override
  String get viewWorld => '세계관 보기';

  @override
  String get resume => '재개';

  @override
  String get finish => '종료';

  @override
  String get tags => '태그';

  @override
  String get adultContentWarning => '성인 콘텐츠 주의 (+18)';

  @override
  String get freeChapters => '무료 회차';

  @override
  String get codexPremium => 'CODEX 프리미엄';

  @override
  String get proLabel => '찬성';

  @override
  String get user => '사용자';

  @override
  String get photoSent => '📸 사진을 보냈습니다';

  @override
  String get photoMessage2 => '📸 사진';

  @override
  String get contentLoadError => '콘텐츠를 불러올 수 없습니다.';

  @override
  String get paymentError => '결제 오류: error';

  @override
  String get errorGeneric => '오류';

  @override
  String get storyLanguage => '이야기 언어';

  @override
  String get contentLanguagePref => '콘텐츠 언어 설정';

  @override
  String get contentLangDesc => '어떤 언어의 이야기를 보고 싶으신가요?';

  @override
  String get contentSection => '콘텐츠';

  @override
  String get chinese => '중국어';

  @override
  String get hindi => '힌디어';

  @override
  String get portuguese => '포르투갈어';

  @override
  String get japanese => '일본어';

  @override
  String get arabic => '아랍어';

  @override
  String get korean => '한국어';

  @override
  String get sendFeedback => '의견 보내기';

  @override
  String get feedbackPlaceholder => '여기에 의견을 작성해 주세요...';

  @override
  String get feedbackSent => '의견이 전송되었습니다!';

  @override
  String get noFeedback => '아직 보낸 의견이 없습니다.';

  @override
  String get writeReply => '답장 작성...';

  @override
  String get replySent => '답장이 전송되었습니다!';

  @override
  String get systemAndFeedback => '시스템 및 피드백';

  @override
  String get signature => '서명';

  @override
  String get codexTeam => 'CODEX 팀';

  @override
  String get feedbackTitle => '피드백';

  @override
  String get feedbackSubtitle => '여러분의 소중한 의견을 듣고 싶습니다!';

  @override
  String get feedbackHint => '여기에 의견을 작성해 주세요...';

  @override
  String get feedbackError => '의견을 보내지 못했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get feedbackTypeLabel => '피드백 유형';

  @override
  String get bugReport => '버그 제보';

  @override
  String get featureRequest => '기능 제안';

  @override
  String get generalFeedback => '일반 피드백';

  @override
  String get selectFeedbackType => '피드백 유형을 선택하세요';

  @override
  String get feedbackTypeRequired => '피드백 유형 선택은 필수입니다.';

  @override
  String get yourMessage => '보낸 메시지';

  @override
  String get adminReply => '관리자 답변';

  @override
  String get waitingForReply => '답변을 기다리는 중입니다...';

  @override
  String get updateAvailableTitle => '새 업데이트 가능!';

  @override
  String get updateAvailableDesc =>
      '더 나은 경험을 위해 새로운 기능과 개선 사항이 포함된 업데이트를 다운로드하세요.';

  @override
  String get updateRequiredDesc => '앱을 계속 사용하려면 이 업데이트를 설치해야 합니다.';

  @override
  String get updateNowButton => '지금 업데이트';

  @override
  String get updateLaterButton => '나중에';

  @override
  String get updateRequiredWarning => '이 업데이트는 필수입니다';

  @override
  String get tutorialHomeWalletTitle => '지갑 및 마켓';

  @override
  String get tutorialHomeWalletDesc =>
      '여기서 Codex 코인 잔액을 확인하고 마켓에서 새 코인을 구매할 수 있습니다.';

  @override
  String get tutorialHomeNotificationsTitle => '알림';

  @override
  String get tutorialHomeNotificationsDesc =>
      '내 이야기의 소식과 새 팔로워 정보를 실시간으로 확인하세요.';

  @override
  String get tutorialHomeChatTitle => '메시지';

  @override
  String get tutorialHomeChatDesc => '다른 작가 및 독자들과 여기서 대화할 수 있습니다.';

  @override
  String get tutorialHomeForumTitle => '포럼 및 토론';

  @override
  String get tutorialHomeForumDesc => '커뮤니티와 소통하고 다양한 주제에 대해 토론하려면 여기를 이용하세요.';

  @override
  String get tutorialHomeWriteTitle => '이야기 쓰기';

  @override
  String get tutorialHomeWriteDesc => '자신만의 이야기를 만들고 세상에 알리려면 이 버튼을 클릭하세요.';

  @override
  String get tutorialHomeProfileTitle => '내 프로필';

  @override
  String get tutorialHomeProfileDesc => '내 이야기를 관리하고 프로필 설정을 하려면 여기로 이동하세요.';

  @override
  String get tutorialHomeMatchTitle => '작가 매칭';

  @override
  String get tutorialHomeMatchDesc =>
      '새로운 작가를 발견하고 매칭되려면 이 버튼을 사용하세요! 한번 해볼까요?';

  @override
  String get tutorialChatNewMsgTitle => '새 메시지';

  @override
  String get tutorialChatNewMsgDesc => '여기서 새로운 대화를 시작할 수 있습니다.';

  @override
  String get tutorialChatSearchTitle => '검색';

  @override
  String get tutorialChatSearchDesc => '기존 대화 목록에서 검색해 보세요.';

  @override
  String get tutorialProfileEditTitle => '프로필 수정';

  @override
  String get tutorialProfileEditDesc =>
      '소개글, 사용자 이름, 프로필 사진을 여기서 업데이트할 수 있습니다.';

  @override
  String get tutorialProfileSettingsTitle => '설정';

  @override
  String get tutorialProfileSettingsDesc => '앱 기본 설정, 개인정보 설정, 테마 선택을 여기서 하세요.';

  @override
  String get tutorialSearchTitle => '상세 검색';

  @override
  String get tutorialSearchDesc => '제목, 작가 또는 키워드로 이야기를 검색해 보세요.';

  @override
  String get tutorialSearchCategoriesTitle => '카테고리';

  @override
  String get tutorialSearchCategoriesDesc => '관심 있는 장르를 선택하여 이야기를 필터링하세요.';

  @override
  String get tutorialDiscussionTitle => '토론 주제';

  @override
  String get tutorialDiscussionDesc => '커뮤니티와 소통할 수 있는 최신 토론들을 여기서 볼 수 있습니다.';

  @override
  String get tutorialDiscussionAddTitle => '새 주제 만들기';

  @override
  String get tutorialDiscussionAddDesc => '나만의 토론 주제를 시작하려면 이 버튼을 사용하세요.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex 코인 패키지';

  @override
  String get tutorialCoinPackagesDesc => '오리지널 이야기를 읽고 작가를 후원하기 위해 코인을 구매하세요.';

  @override
  String get tutorialCoinFreeTitle => '무료 코인';

  @override
  String get tutorialCoinFreeDesc => '광고 시청이나 일일 보너스를 통해 무료 코인을 받으세요.';

  @override
  String get tutorialLeaderboardFiltersTitle => '랭킹 필터';

  @override
  String get tutorialLeaderboardFiltersDesc => '주간, 월간 또는 전체 기간의 최고 기록을 확인하세요.';

  @override
  String get tutorialLeaderboardListTitle => '명예의 전당';

  @override
  String get tutorialLeaderboardListDesc => '앱에서 가장 인기 있는 작가와 이야기를 발견해 보세요.';

  @override
  String get tutorialCreateStoryCoverTitle => '이야기 커버';

  @override
  String get tutorialCreateStoryCoverDesc => '독자들의 시선을 사로잡을 멋진 커버 사진을 업로드하세요.';

  @override
  String get tutorialCreateStoryDetailsTitle => '이야기 상세 정보';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      '제목, 줄거리, 장르를 설정하여 내 이야기를 정의하세요.';

  @override
  String get tutorialWriteStatsTitle => '작가 통계';

  @override
  String get tutorialWriteStatsDesc =>
      '내 이야기의 총 조회수, 좋아요, 팔로워 수를 여기서 확인할 수 있습니다.';

  @override
  String get tutorialWriteCreateTitle => '새 이야기 만들기';

  @override
  String get tutorialWriteCreateDesc =>
      '상상력을 펼쳐보세요! 새 이야기를 쓰기 시작하려면 이 버튼을 사용하세요.';

  @override
  String get tutorialReadingSettingsTitle => '보기 설정';

  @override
  String get tutorialReadingSettingsDesc => '글자 크기, 글꼴, 배경색을 나에게 맞게 조절하세요.';

  @override
  String get tutorialReadingTtsTitle => '음성 읽기';

  @override
  String get tutorialReadingTtsDesc =>
      '편하게 듣고 싶으신가요? 이 버튼으로 음성 읽기를 시작할 수 있습니다.';

  @override
  String get tutorialReadingLikeTitle => '좋아요 및 댓글';

  @override
  String get tutorialReadingLikeDesc => '작가를 응원하기 위해 좋아요를 누르고 댓글로 의견을 공유해 보세요.';

  @override
  String get tutorialMatchCardTitle => '작가 카드';

  @override
  String get tutorialMatchCardDesc => '작가들의 프로필과 인기 이야기를 여기서 볼 수 있습니다.';

  @override
  String get tutorialMatchLikeTitle => '좋아요';

  @override
  String get tutorialMatchLikeDesc => '작가가 마음에 들면 오른쪽으로 밀거나 이 버튼을 누르세요.';

  @override
  String get tutorialMatchDislikeTitle => '넘기기';

  @override
  String get tutorialMatchDislikeDesc => '관심이 없다면 왼쪽으로 밀거나 이 버튼을 누르세요.';

  @override
  String get tutorialMatchSuperLikeTitle => '슈퍼 라이크';

  @override
  String get tutorialMatchSuperLikeDesc => '정말 마음에 든다면 슈퍼 라이크를 보내 관심을 끌어보세요!';

  @override
  String get tutorialSkip => '건너뛰기';

  @override
  String get tutorialContinueReadingTitle => '계속 읽기';

  @override
  String get tutorialContinueReadingDesc => '읽던 곳에서부터 이야기를 이어 읽으세요.';

  @override
  String get tutorialStoryCardsTitle => '이야기 카드';

  @override
  String get tutorialStoryCardsDesc => '읽기를 시작하거나 상세 정보를 보려면 탭하세요.';

  @override
  String get tutorialLibraryTitle => '내 서재';

  @override
  String get tutorialLibraryDesc => '저장된 이야기, 다운로드 목록, 독서 목록을 여기서 확인하세요.';

  @override
  String get tutorialMenuSettingsTitle => '메뉴 및 설정';

  @override
  String get tutorialMenuSettingsDesc => '설정, 테마 옵션, 리더보드 등을 이 메뉴에서 찾을 수 있습니다.';

  @override
  String get tutorialWelcomeTitle => 'Codex에 오신 것을 환영합니다!';

  @override
  String get tutorialWelcomeDesc => '앱을 소개해 드릴게요. 계속하려면 아무 곳이나 탭하거나 투어를 건너뛰세요.';

  @override
  String get totalLabel => '총합';

  @override
  String get reactionsLabel => '반응';

  @override
  String get voiceNotesLabel => '음성 노트';

  @override
  String get recordLabel => '녹음';

  @override
  String get noVoiceNotes => '아직 음성 노트가 없습니다';

  @override
  String get firstVoiceNotePrompt => '첫 번째 음성 노트를 남겨보세요!';

  @override
  String get microphonePermissionRequired => '마이크 권한이 필요합니다';

  @override
  String get saveVoiceNote => '음성 노트 저장';

  @override
  String paragraphRecordingLabel(int index) {
    return '$index번 단락에 대한 음성 녹음';
  }

  @override
  String maxRecordingTime(String time) {
    return '최대: 30:00';
  }

  @override
  String get startRecordingPrompt => '녹음을 시작하려면 버튼을 누르세요';

  @override
  String get voiceNoteUploadError => '음성 노트를 업로드하지 못했습니다';

  @override
  String get report => '신고';

  @override
  String get podcastStudio => '팟캐스트 스튜디오';

  @override
  String get soundEffects => '사운드 효과';

  @override
  String get startNarrationPrompt => '회차 낭독을 시작하려면 녹음 버튼을 누르세요';

  @override
  String get narrationUploading => '내레이션 업로드 중...';

  @override
  String get narrationUploadSuccess => '성공적으로 업로드되었습니다!';

  @override
  String get narrationUploadError => '업로드에 실패했습니다';

  @override
  String get selectNarration => '내레이션 선택';

  @override
  String narratorLabel(String name) {
    return '낭독자: $name';
  }

  @override
  String get noNarrations => '아직 내레이션이 없습니다';

  @override
  String get firstNarrationPrompt => '첫 번째 오디오북의 주인공이 되어보세요!';

  @override
  String get pendingNarrationsEmpty => '대기 중인 내레이션이 없습니다';

  @override
  String get approve => '승인';

  @override
  String get nowPlaying => '현재 재생 중';

  @override
  String get sleepTimer => '취침 예약';

  @override
  String minutesLabel(int minutes) {
    return '$minutes분';
  }

  @override
  String get endOfChapter => '회차 종료 시';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes분 후에 종료됩니다';
  }

  @override
  String get newAudioChapter => '새 오디오 회차';

  @override
  String get editAudioChapter => '회차 수정';

  @override
  String get recordingStatusLabel => '녹음 중...';

  @override
  String get recordingCompleteLabel => '녹음 완료';

  @override
  String get rerecordLabel => '다시 녹음';

  @override
  String get readyToRecordLabel => '녹음 준비 완료';

  @override
  String get startRecordingActionLabel => '버튼을 눌러 녹음을 시작하세요';

  @override
  String get storyFormat => '이야기 형식';

  @override
  String get writtenStory => '글로 쓰는 이야기';

  @override
  String get writeText => '회차를 텍스트로 작성';

  @override
  String get audioStory => '말로 하는 이야기';

  @override
  String get recordAudio => '음성 내레이션 녹음';

  @override
  String get audioStoryInfo => '오디오 이야기 모드에서는 각 회차에 자신의 목소리를 녹음할 수 있습니다.';

  @override
  String get effectRain => '빗소리';

  @override
  String get effectThunder => '천둥';

  @override
  String get effectWind => '바람';

  @override
  String get effectFire => '장작불';

  @override
  String get effectOcean => '파도';

  @override
  String get effectBirds => '새소리';

  @override
  String get effectFootsteps => '발소리';

  @override
  String get effectDoor => '문 여는 소리';

  @override
  String get effectKnock => '노크 소리';

  @override
  String get effectGlass => '유리 깨지는 소리';

  @override
  String get effectSuspense => '긴박함';

  @override
  String get effectRomantic => '낭만적';

  @override
  String get effectHappy => '즐거움';

  @override
  String get effectSad => '슬픔';

  @override
  String get effectHorror => '공포';

  @override
  String get effectCrowd => '군중';

  @override
  String get effectCity => '도시';

  @override
  String get effectForest => '숲';

  @override
  String get anonymousLabel => '익명';

  @override
  String get categoryNature => '자연';

  @override
  String get categoryAction => '액션';

  @override
  String get categoryMusic => '음악';

  @override
  String get categoryAmbience => '앰비언스';

  @override
  String get pleaseEnterChapterTitle => '회차 제목을 입력해 주세요';

  @override
  String get pleaseRecordAudio => '음성을 녹음해 주세요';

  @override
  String get paragraph => '단락';

  @override
  String get noPendingNarrations => '대기 중인 내레이션이 없습니다';

  @override
  String effectsCount(int count) {
    return '$count개의 효과';
  }

  @override
  String get studioGain => '게인';

  @override
  String get studioReverb => '잔향';

  @override
  String get studioNoiseReduction => '노이즈 감소';

  @override
  String get micSettings => '마이크 설정';

  @override
  String get waveform => '파형';

  @override
  String get fromYourVoice => '내 목소리부터';

  @override
  String get listenNow => '지금 듣기';

  @override
  String get minutes => '분';

  @override
  String get effectPiano => '피아노';

  @override
  String get speed => '배속';

  @override
  String get likeVerb => '좋아요';

  @override
  String get studioRecording => '녹음 중';

  @override
  String get studioPaused => '일시 정지됨';

  @override
  String get studioResume => '재개';

  @override
  String get studioStop => '정지';

  @override
  String get studioTrimStart => '시작점 자르기';

  @override
  String get studioTrimEnd => '끝점 자르기';

  @override
  String get studioDeleteSegment => '구간 삭제';

  @override
  String get studioNoiseRemoval => '노이즈 제거';

  @override
  String get studioAudioCleaning => '오디오 클리닝';

  @override
  String get studioEffectsLibrary => '효과 라이브러리';

  @override
  String get authorNote => '작가의 노트';

  @override
  String get listenAuthorNote => '작가의 음성 노트 듣기';

  @override
  String get addToCollection => '컬렉션에 추가';

  @override
  String get createCollection => '컬렉션 만들기';

  @override
  String get collectionName => '컬렉션 이름';

  @override
  String get myCollections => '내 컬렉션';

  @override
  String get readyToRecord => '녹음 가능';

  @override
  String get script => '스크립트';

  @override
  String get autoScroll => '자동 스크롤';

  @override
  String get discardRecordingTitle => '녹음 삭제?';

  @override
  String get discardRecordingDesc => '이 녹음 내용이 삭제됩니다...';

  @override
  String get uploadSuccess => '내레이션 게시 완료!';

  @override
  String uploadFailed(String error) {
    return '업로드 실패: $error';
  }

  @override
  String get narrationPublishedTitle => '내레이션 게시 완료!';

  @override
  String get narrationPublishedDesc => '내레이션이 성공적으로 업로드되어 이제 독자들이 들을 수 있습니다.';

  @override
  String get micPermissionRequired => '마이크 권한이 필요합니다';

  @override
  String get giftLabel => '선물';

  @override
  String get bookmark => '책갈피 추가';

  @override
  String get bookmarkAdded => '책갈피가 추가되었습니다';

  @override
  String get bookmarkRemoved => '책갈피가 제거되었습니다';

  @override
  String get selectGift => '선물 선택';

  @override
  String giftSent(String name) {
    return '선물을 보냈습니다!';
  }

  @override
  String get premiumListening => '프리미엄 감상';

  @override
  String get noCollectionsYet => '아직 컬렉션이 없습니다';

  @override
  String get createFirstCollection => '첫 번째 컬렉션을 만들어 보세요!';

  @override
  String storiesCount(int count) {
    return '이야기 $count개';
  }

  @override
  String get addedToCollection => '컬렉션에 추가됨';

  @override
  String get removedFromCollection => '컬렉션에서 제거됨';

  @override
  String get reviewRecording => '녹음 검토';

  @override
  String get rerecord => '재녹음';

  @override
  String get exitRecordingTitle => '녹음 진행 중';

  @override
  String get exitRecordingMessage => '나가면 현재 녹음 내용이 손실됩니다. 정말 나가시겠습니까?';

  @override
  String get effectAdded => '효과 추가됨';

  @override
  String get cutRegions => '잘라낸 구간';

  @override
  String get recording => '녹음';

  @override
  String get ready => '준비됨';

  @override
  String get voiceNote => '음성 노트';

  @override
  String get ecoCancellation => '에코 제거';

  @override
  String get audioCompression => '오디오 압축';

  @override
  String get scriptReading => '읽기 모드';

  @override
  String get scriptWriting => '작성 모드';

  @override
  String get scriptWritingHint => '청취자가 따라 읽을 텍스트입니다. 단락 사이에 빈 줄을 남겨주세요.';

  @override
  String get enterScriptHint => '이야기 텍스트를 여기에 입력하세요...';

  @override
  String get audioEditor => '오디오 편집기';

  @override
  String get trimAudio => '자르기';

  @override
  String get audioEffects => '오디오 효과';

  @override
  String get fadeEffects => '페이드 효과';

  @override
  String get backgroundMusic => '배경음';

  @override
  String get noiseReduction => '노이즈 감소';

  @override
  String get bassBoost => '베이스 강화';

  @override
  String get reverb => '리버브';

  @override
  String get duration => '길이';

  @override
  String get applyChanges => '변경사항 적용';

  @override
  String get bgMusicRain => '비';

  @override
  String get bgMusicForest => '숲';

  @override
  String get bgMusicPiano => '피아노';

  @override
  String get bgMusicLofi => '로파이';

  @override
  String get bgMusicOcean => '바다';

  @override
  String get bgMusicCafe => '카페';

  @override
  String get equalizer => '이퀄라이저';

  @override
  String get bass => '저음';

  @override
  String get treble => '고음';

  @override
  String get reset => '초기화';

  @override
  String get addBookmark => '책갈피 추가';

  @override
  String get bookmarks => '책갈피';

  @override
  String get noBookmarks => '아직 책갈피가 없습니다';

  @override
  String get downloadForOffline => '오프라인 저장';

  @override
  String get downloading => '다운로드 중...';

  @override
  String get deleteDownload => '다운로드 삭제';

  @override
  String get deleteDownloadConfirm => '오프라인 파일을 삭제하시겠습니까?';

  @override
  String get shareAtTime => '이 시간대 공유';

  @override
  String get searchWord => '단어 사전 검색';

  @override
  String get chapterTitle => '회차 제목';

  @override
  String get apply => '적용';

  @override
  String get maxDistance => '최대 거리';

  @override
  String get defaultUserName => '사용자';

  @override
  String get insufficientCoinsForSuperLike => '에디터 추천을 위한 코인이 부족합니다!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => '이야기를 찾을 수 없습니다';

  @override
  String get continueListening => '계속 듣기';

  @override
  String get continueReadingPrefix => '읽던 곳: ';

  @override
  String get startListening => '감상 시작하기';

  @override
  String get minutesAbbr => '분';

  @override
  String get audioNote => '음성 노트';

  @override
  String get commentAction => '댓글 달기';

  @override
  String get commentNotificationTitle => '내 이야기에 새 댓글! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username님이 인용구에 댓글을 남겼습니다: \"$comment\"';
  }

  @override
  String get tokenError => '토큰 정보를 가져올 수 없습니다.';

  @override
  String get socialLikeNotifTitle => '새 좋아요';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name님이 회원님의 게시물을 좋아합니다: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => '새 답글';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name님이 게시물에 답글을 남겼습니다: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => '인용됨';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name님이 회원님의 게시물을 인용했습니다: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => '재공유됨';

  @override
  String socialRepostNotifBody(String name) {
    return '$name님이 회원님의 게시물을 재공유했습니다.';
  }

  @override
  String get codexCoinRateTR => '1 Codex 코인 = 3.00 ₩';

  @override
  String get codexCoinRateUSD => '1 Codex 코인 = 0.20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEX 코인';
  }

  @override
  String get adminPanelSubtitle => '시스템 관리 및 통계';

  @override
  String get loginRequired => '로그인이 필요합니다';

  @override
  String get noDrafts => '임시 저장본이 없습니다.';

  @override
  String get defaultShareText => 'Codex 이야기의 한 구절...';

  @override
  String get requiredField => '이 필드는 필수입니다';

  @override
  String get passwordMismatch => '비밀번호가 일치하지 않습니다';

  @override
  String get other => '기타';

  @override
  String get postUpdated => '게시물이 업데이트되었습니다!';

  @override
  String get commentDeleted => '댓글이 삭제되었습니다!';

  @override
  String get editComment => '댓글 수정';

  @override
  String get commentUpdated => '댓글이 업데이트되었습니다!';

  @override
  String get userBlockedYou => '이 사용자가 회원님을 차단했습니다';

  @override
  String get unblock => '차단 해제';

  @override
  String get premiumSubscription => 'Codex 프리미엄';

  @override
  String get premiumActive => '활성 중';

  @override
  String get premiumFeatureNoAds => '광고 없는 환경';

  @override
  String get premiumFeatureMonthlyCoins => '매월 45 Codex 코인 지급';

  @override
  String get premiumFeatureBadge => '전용 프리미엄 배지';

  @override
  String premiumExpiryDate(String date) {
    return '만료일: $date';
  }

  @override
  String get purchaseButton => '구매하기';

  @override
  String get restorePurchases => '구매 내역 복원';

  @override
  String get coinPackageSubtitle => 'Codex 코인 패키지';

  @override
  String get premiumActivated => '프리미엄 멤버십이 활성화되었습니다! 🎉';

  @override
  String get giftReceivedTitle => '선물을 받았습니다! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName님이 \'$storyTitle\' 작품에 $amount 코인을 선물했습니다!';
  }

  @override
  String get giftSentTitle => '선물 전송 완료 ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return '$authorName 작가님에게 $amount 코인을 선물했습니다.';
  }

  @override
  String get premiumActiveTitle => '프리미엄 활성! 🌟';

  @override
  String get premiumActiveBody => 'Codex 프리미엄 멤버십이 시작되었습니다. 감사합니다!';

  @override
  String get coinsLoadedTitle => '코인 충전 완료 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount 코인이 계정에 추가되었습니다. 즐거운 독서 되세요!';
  }

  @override
  String get editorsChoiceDesc => '절대 놓쳐서는 안 될 작품들';

  @override
  String get channels => '채널';

  @override
  String get createChannel => '채널 만들기';

  @override
  String get channelDesc => '설명';

  @override
  String get channelNameHint => '예: 독서 클럽';

  @override
  String get joinChannel => '채널 입장';

  @override
  String get channelMembers => '멤버';

  @override
  String get noChannels => '채널을 찾을 수 없습니다';

  @override
  String get createChannelTitle => '채널 만들기';

  @override
  String get noPinnedMessages => '고정된 메시지가 없습니다';

  @override
  String pinnedBy(String senderName) {
    return '$senderName님에 의해 고정됨';
  }

  @override
  String slowModeActive(int seconds) {
    return '슬로우 모드 활성 중. $seconds초 후에 가능합니다.';
  }

  @override
  String get uploadingMedia => '미디어 업로드 중...';

  @override
  String get shareImage => '사진 공유';

  @override
  String get shareVideo => '동영상 공유';

  @override
  String get camera => '카메라';

  @override
  String get moderationSettings => '관리 설정';

  @override
  String get slowMode => '슬로우 모드';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '메시지 간 $seconds초 대기 시간';
  }

  @override
  String get selectDuration => '시간 선택';

  @override
  String userMutedFor(String duration) {
    return '사용자가 $duration 동안 차단되었습니다';
  }

  @override
  String get myProfile => '내 프로필';

  @override
  String get promoteToAdmin => '관리자로 승급';

  @override
  String get demoteAdmin => '관리자 권한 해제';

  @override
  String get muteUser => '채팅 금지';

  @override
  String get kick => '강퇴';

  @override
  String get ban => '차단';

  @override
  String get unpinMessage => '고정 해제';

  @override
  String get pinMessage => '메시지 고정';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName 방에 오신 것을 환영합니다!';
  }

  @override
  String get startConversation => '대화를 시작해 보세요.';

  @override
  String get typeToSearch => '검색어를 입력하세요';

  @override
  String noResultsFor(String query) {
    return '\"$query\"에 대한 결과를 찾을 수 없습니다';
  }

  @override
  String get changePassword => '비밀번호 변경';

  @override
  String get oldPassword => '현재 비밀번호';

  @override
  String get newPassword => '새 비밀번호';

  @override
  String get passwordRequired => '비밀번호가 필요합니다';

  @override
  String get incorrectPassword => '비밀번호가 틀렸습니다';

  @override
  String get passwordUpdated => '비밀번호가 성공적으로 업데이트되었습니다';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName 방의 비밀번호 입력';
  }

  @override
  String get textChannels => '텍스트 채널';

  @override
  String get createTextChannel => '텍스트 채널 만들기';

  @override
  String get textChannel => '텍스트 채널';

  @override
  String get lockedChannel => '잠긴 채널 (비밀번호 필요)';

  @override
  String get editChannel => '채널 수정';

  @override
  String get channelDescription => '채널 설명';

  @override
  String get members => '멤버';

  @override
  String get online => '온라인';

  @override
  String get offline => '오프라인';

  @override
  String get owner => '방장';

  @override
  String get admin => '관리자';

  @override
  String slowModeDesc(int seconds) {
    return '멤버들은 $seconds초마다 한 번씩 메시지를 보낼 수 있습니다.';
  }

  @override
  String get channelCreated => '채널이 생성되었습니다';

  @override
  String get channelDeleted => '채널이 삭제되었습니다';

  @override
  String get deleteChannelConfirm => '정말 이 채널을 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get leaveChannelConfirm => '정말 이 채널에서 나가시겠습니까?';

  @override
  String get messagePinned => '메시지가 고정되었습니다';

  @override
  String get messageUnpinned => '메시지 고정이 해제되었습니다';

  @override
  String get searchChannels => '채널 검색';

  @override
  String get searchMembers => '멤버 검색';

  @override
  String get noMembers => '멤버를 찾을 수 없습니다';

  @override
  String get gallery => '갤러리';

  @override
  String get copyText => '텍스트 복사';

  @override
  String get readingListCreated => '독서 목록이 생성되었습니다';

  @override
  String get readingListDeleted => '독서 목록이 삭제되었습니다';

  @override
  String get addToReadingList => '독서 목록에 추가';

  @override
  String get createReadingList => '독서 목록 만들기';

  @override
  String get publicList => '공개 목록';

  @override
  String get privateList => '비공개 목록';

  @override
  String get emptyReadingList => '독서 목록이 비어 있습니다';

  @override
  String get join => '참여';

  @override
  String get required => '필수';

  @override
  String get closeSearch => '검색 닫기';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Codex 앱에서 만든 \'$listName\' 독서 목록을 확인해 보세요! $count개의 멋진 이야기들이 담겨 있습니다.';
  }

  @override
  String readingListShareSubject(String listName) {
    return '나의 Codex 독서 목록: $listName';
  }

  @override
  String get noReadingListsCreated => '아직 생성한 독서 목록이 없습니다.';

  @override
  String get noPublicReadingLists => '이 사용자는 공개된 독서 목록이 없습니다.';

  @override
  String get untitledCollection => '제목 없는 컬렉션';

  @override
  String get shareList => '목록 공유';

  @override
  String get addMembers => '멤버 추가';

  @override
  String get broadcastChannel => '공지 전용 (관리자만)';

  @override
  String get broadcastRoom => '공지방';

  @override
  String get onlyAdminsCanPostInRoom => '이 방은 관리자만 메시지를 올릴 수 있습니다.';

  @override
  String get roomCapacity => '방 정원';

  @override
  String get unlimited => '무제한';

  @override
  String usersCount(int count) {
    return '$count명';
  }

  @override
  String get roomFull => '방이 꽉 찼습니다';

  @override
  String get joinRoom => '방 입장하기';

  @override
  String chapterAge(String age) {
    return '$age화';
  }

  @override
  String get synopsis => '작품 줄거리';

  @override
  String get nextBook => '다음 책';

  @override
  String get currentlyReading => '현재 읽는 중';

  @override
  String get editorsChoiceAction => '에디터 추천';

  @override
  String matchScore(int score) {
    return '$score% 일치';
  }

  @override
  String get nearby => '주변';

  @override
  String get editMatchProfile => '매칭 프로필 수정';

  @override
  String get photosMax5 => '사진 (최대 5장)';

  @override
  String get booksReadCount => '읽은 도서 수';

  @override
  String get favoriteBook => '가장 좋아하는 책';

  @override
  String get top10Books => '내 인생 도서 TOP 10';

  @override
  String get bookLabel => '도서';

  @override
  String get favGenresMax5 => '좋아하는 장르 (최대 5개)';

  @override
  String get max5GenresError => '장르는 최대 5개까지만 선택할 수 있습니다';

  @override
  String get matchBio => '매칭용 소개글';

  @override
  String get matchBioHint => '여기에 작성한 내용이 매칭 카드에 표시됩니다...';

  @override
  String get uploadAtLeastOnePhoto => '최소 1장의 사진을 업로드해야 합니다';

  @override
  String get profileSavedSuccess => '프로필이 성공적으로 저장되었습니다';

  @override
  String get favoriteBooks => '좋아하는 도서';

  @override
  String get removeAdsDescription => '프리미엄 버전을 구매하여 광고를 제거하세요!';

  @override
  String get premiumCTA => '지금 확인하기';

  @override
  String get reasonSameFavBook => '가장 좋아하는 책이 같네요! 📖';

  @override
  String reasonCommonBooks(String books) {
    return '함께 읽은 책: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return '공통 장르: $genres';
  }

  @override
  String get reasonReadingSameBook => '같은 책을 읽는 중 📖';

  @override
  String get reasonNewDiscovery => '새로운 친구 발견 👋';

  @override
  String matchScoreCommon(String common) {
    return '공통점: $common';
  }

  @override
  String get initialMatchMessage => '매칭 성공! 인사를 나눠보세요 👋';

  @override
  String get legalDisclosureTitle => '법적 정보 및 면책 조항';

  @override
  String get legalHeaderWarning =>
      'Codex 플랫폼을 사용하기 전에 이 법적 정보를 주의 깊게 읽으십시오. 플랫폼에서 수익화, 선물, 구매, 구독 활동에 참여하기 전에 귀하의 모든 권리와 책임을 이해했는지 확인하십시오.';

  @override
  String get legalTableOfContents => '목차';

  @override
  String get legalEarningMechTitle => '수익 창출 메커니즘';

  @override
  String get legalEarningMechContent =>
      '1. 작가를 위한 수익 창출 모델\n\nCodex 플랫폼의 저자로서 귀하는 다음 방법을 통해 수익을 얻을 수 있습니다:\n\n• 잠긴 챕터: 스토리의 특정 챕터를 프리미엄 콘텐츠로 표시할 수 있습니다. 독자들은 이 장을 읽기 위해 코인을 지불합니다.\n\n• 팁/선물: 독자가 귀하의 스토리를 좋아한다면 귀하에게 직접 코인을 보낼 수 있습니다.\n\n• 구독 수익: Codex 구독자 저자는 특별한 혜택을 누리고 더 높은 수익 지분을 받습니다.\n\n2. 중요 공지사항\n\n• 귀하의 수입은 플랫폼 수수료를 공제한 후 계산됩니다.\n• 최소 인출 금액이 있습니다(설정 섹션 확인).\n• 결제 요청은 영업일 기준 7~14일 이내에 처리됩니다.\n• 플랫폼 관리 승인이 필요할 수 있습니다.\n\n3. 법적 책임\n\n• 귀하는 귀하의 근로 소득에 대한 책임이 있습니다.\n• 납세의무를 이행해야 합니다.\n• Codex는 중개 플랫폼 역할만 합니다.';

  @override
  String get legalGiftSystemTitle => '선물 및 팁 시스템';

  @override
  String get legalGiftSystemContent =>
      '1. 선물 시스템의 작동 원리\n\n독자는 코인을 보내 자신이 좋아하는 작가를 지원할 수 있습니다.\n\n• 최소 1개의 코인을 보낼 수 있습니다.\n• 최대 선물 한도는 없습니다.\n• 보낸 선물은 환불되지 않습니다.\n\n2. 저자의 경우\n\n• 귀하가 받은 선물에서 플랫폼 커미션 30%가 공제됩니다.\n• 남은 금액은 지갑에 적립됩니다.\n• 지갑에서 출금을 시작할 수 있습니다.\n\n3. 독자를 위한\n\n• 선물을 보낸 후에는 코인 환불이 불가능합니다.\n• 잘못된 사람에게 선물을 보낸 경우 플랫폼에서는 책임을 지지 않습니다.\n• 선물 거래는 즉시 처리됩니다.\n\n4. 플랫폼 책임\n\n• Codex는 사용자 간의 선물 거래에서 중개자 역할만 합니다.\n• 선물을 보낸 후 기술적인 오류가 발생하는 경우 지원팀에 문의하세요.\n• 플랫폼은 어떠한 경우에도 선물 환불을 보장하지 않습니다.';

  @override
  String get legalLockedContentTitle => '잠긴 콘텐츠 및 구매 정책';

  @override
  String get legalLockedContentContent =>
      '1. 잠긴 콘텐츠란 무엇입니까?\n\n저자는 자신의 이야기의 특정 장을 \'Codex Original\'로 표시할 수 있습니다. 이 장들은:\n\n• 잠금을 해제하려면 독자가 코인을 지불해야 합니다.\n• 일반적으로 챕터당 5개의 코인이 필요합니다(저자는 조정할 수 있음).\n• 잠금이 해제되면 영구적으로 액세스할 수 있습니다.\n\n2. 구매 규칙\n\n• 잠긴 챕터는 구매 후 환불될 수 없습니다.\n• 콘텐츠에 무제한으로 액세스할 수 있습니다.\n• 기술적인 문제가 발생하면 지원팀에 문의하세요.\n\n3. 코인 사용\n\n• 구매 거래는 코인 잔액에서 즉시 차감됩니다.\n• 잔액이 부족하면 거래가 완료되지 않습니다.\n• 스토어 섹션을 이용하여 코인을 구매할 수 있습니다.\n\n4. 콘텐츠 품질 및 책임\n\n• Codex는 작성자가 제작한 콘텐츠의 품질에 대해 책임을 지지 않습니다.\n• 콘텐츠 불만사항을 지원팀에 신고할 수 있습니다.\n• 플랫폼은 부적절한 콘텐츠를 삭제할 권리를 보유합니다.';

  @override
  String get legalSubscriptionTitle => '구독 및 코인 시스템';

  @override
  String get legalSubscriptionContent =>
      '1. 코덱스 코인 시스템\n\n코인은 Codex 플랫폼의 가상 화폐입니다:\n\n• 실제 돈으로 구매했습니다.\n• 잠긴 콘텐츠를 잠금 해제하는 데 사용됩니다.\n• 작성자에게 팁을 보내는 데 사용됩니다.\n• 코인 구매는 환불되지 않습니다.\n\n2. 코인 구매\n\n• Google Play Store 또는 App Store를 통해 구매했습니다.\n• 모바일 결제, 신용카드, 기타 결제수단을 이용하실 수 있습니다.\n• 구매한 코인은 즉시 귀하의 계정에 로드됩니다.\n\n3. 구독 시스템(저자용)\n\n저자는 \'Codex 구독자 저자\'가 되기 위해 신청할 수 있습니다.\n\n• 플랫폼 관리 승인이 필요합니다.\n• 구독자 작성자는 더 낮은 수수료율의 혜택을 받습니다.\n• 특별한 배지와 가시성 이점을 제공합니다.\n\n4. 중요 경고\n\n• 코인은 실제 화폐로 전환될 수 없습니다(저자의 수입만 인출될 수 있습니다).\n• 계정을 삭제하면 사용하지 않은 코인은 환불되지 않습니다.\n• 귀하의 코인 잔액에는 만료일이 없습니다.';

  @override
  String get legalCommissionTitle => '플랫폼 수수료';

  @override
  String get legalCommissionContent =>
      '1. 수수료율\n\nCodex 플랫폼은 다음 거래에서 수수료를 받습니다.\n\n• 잠긴 챕터 판매에서: 30%\n• 팁/선물 수익에서: 30%\n• 이 요금은 변경될 수 있습니다(사용자에게 사전에 통보됩니다).\n\n2. 수수료 계산\n\n예:\n• 독자는 팁으로 10코인을 보냅니다.\n• 플랫폼 수수료: 3코인(30%)\n• 작성자의 지갑에 적립됨: 코인 7개\n\n3. 수수료는 왜 청구되나요?\n\n• 서버 비용\n• 애플리케이션 개발 및 유지 관리\n• 결제 처리 수수료\n• 고객 지원 및 조정\n• 보안 및 데이터 보호\n\n4. 구독 혜택\n\nCodex 구독자 저자의 수수료율은 더 낮습니다.\n\n• 표준 수수료: 30%\n• 구독자 작가수수료 : 20% (신청 후 결정)\n\n5. 투명성\n\n• 지갑 화면에서 커미션 세부정보를 볼 수 있습니다.\n• 각 거래에 대한 순이익 금액이 표시됩니다.';

  @override
  String get legalDisclaimerTitle => '부인 성명';

  @override
  String get legalDisclaimerContent =>
      '1. 플랫폼 책임\n\n코덱스 플랫폼:\n\n• 사용자 간의 중개 플랫폼 역할만 합니다.\n• 사용자가 제작한 콘텐츠에 대해서는 책임을 지지 않습니다.\n• 사용자간 금융거래를 위한 기술적 인프라만을 제공합니다.\n\n2. 콘텐츠 책임\n\n• 작성자는 자신이 제작한 콘텐츠에 대한 저작권을 보유하고 있음을 선언합니다.\n• Codex는 저작권 침해 콘텐츠에 대해 책임을 지지 않습니다.\n• 신고된 콘텐츠는 검토 후 필요한 경우 삭제됩니다.\n\n3. 지불 및 재정적 책임\n\n• 플랫폼은 결제 거래를 위해 제3자 서비스(Google Play, App Store)를 사용합니다.\n• 해당 서비스의 이용 약관이 적용됩니다.\n• Codex는 결제 거래 중 기술적인 오류에 대해 책임을 지지 않습니다(단, 지원은 제공합니다).\n\n4. 서비스 중단\n\n• 플랫폼은 유지 보수 또는 긴급 상황으로 인해 일시적으로 서비스가 중단될 수 있습니다.\n• 가능한 경우 사전에 이용자에게 통지합니다.\n• 플랫폼은 서비스 중단으로 인한 손실에 대해 책임을 지지 않습니다.\n\n5. 사용자의 책임\n\n• 귀하의 계정 보안에 대한 책임은 귀하에게 있습니다.\n• 귀하의 비밀번호를 누구와도 공유하지 마십시오.\n• 무단 접속이 발생한 경우 즉시 지원팀에 연락하세요.\n\n6. 법적 경고\n\n• 플랫폼 사용에 따른 위험은 전적으로 사용자 본인이 부담합니다.\n• Codex는 어떠한 보장도 하지 않습니다(서비스 보장, 수익 보장 등).\n• 플랫폼은 법적 규정에 따라 변경할 권리를 보유합니다.';

  @override
  String get legalTaxTitle => '세금 책임';

  @override
  String get legalTaxContent =>
      '1. 사용자 세금 책임\n\n⚠️ 중요: Codex 플랫폼을 통해 얻은 모든 소득에 대한 세금 책임은 귀하에게 있습니다.\n\n• 플랫폼은 귀하를 대신하여 세금 신고서를 제출하지 않습니다.\n• 반드시 현지 세법에 따라 소득을 신고해야 합니다.\n• Codex는 세금 컨설팅 서비스를 제공하지 않습니다.\n\n2. 소득 서류\n\n• 지갑 화면에서 거래 내역을 다운로드할 수 있습니다.\n• 이 문서는 세금 신고에 사용될 수 있습니다.\n• 더 자세한 문서 요청은 지원팀에 문의하세요.\n\n3. 해외 사용자\n\n• 귀하는 해당 국가의 세법을 준수할 의무가 있습니다.\n• Codex는 국제 조세 규정에 대해 책임을 지지 않습니다.\n• 소득이 있는 국가의 법률에 따라 세금을 납부해야 할 수도 있습니다.\n\n4. 납세의무\n\n• 특정 소득 기준액을 초과하면 납세자가 되어야 할 수도 있습니다.\n• 이 문제에 대해서는 현지 세무서나 재정 자문가와 상담하는 것이 좋습니다.\n\n5. 플랫폼 기록\n\n• Codex는 법적으로 요구되는 경우 세무 당국과 정보를 공유할 수 있습니다.\n• 귀하의 모든 거래가 기록됩니다.\n• 투명하고 합법적인 거래를 적극 권장합니다.\n\n6. 권장 사항\n\n• 정기적인 수입-지출 기록을 유지하십시오.\n• 별도의 계정에서 수입을 추적하세요.\n• 세금 문제에 대해 전문적인 지원을 받으세요.\n• 법적 의무를 적시에 이행하십시오.';

  @override
  String get legalRefundTitle => '환불 정책';

  @override
  String get legalRefundContent =>
      '1. 일반 환불 정책\n\n⚠️ 매우 중요: Codex 플랫폼에서 구매한 코인과 디지털 콘텐츠는 환불되지 않습니다.\n\n이유:\n• 디지털 콘텐츠의 즉각적인 전달\n• 소비한 콘텐츠는 반환할 수 없습니다.\n• 플랫폼 운영 지속 가능성\n\n2. 환불 불가능한 제품\n\n• 구매한 코인 패키지\n• 잠금 해제된 스토리 챕터\n• 팁/선물 전송\n• 중고 프리미엄 기능\n\n3. 예외적인 경우\n\n다음 상황에서만 환불을 요청할 수 있습니다.\n\n• 기술적인 오류로 인해 이중 결제가 이루어진 경우\n• 구매 거래가 완료되었으나 콘텐츠가 배송되지 않은 경우\n• 무단 접속으로 인해 귀하의 계정에서 무단 거래가 이루어진 경우\n\n4. 환불요청 절차\n\n예외적인 상황이 발생한 경우:\n\n• 지원팀에 문의\n• 거래내역(날짜, 금액, 거래ID) 제공\n• 스크린샷과 증거물 보내기\n• 영업일 기준 7~14일 이내에 응답\n\n5. 앱스토어/구글플레이 환불\n\n• 코인 구매에 대한 환불 요청은 해당 스토어(App Store, Google Play)를 통해 이루어져야 합니다.\n• Codex에는 해당 매장의 환불 정책이 적용됩니다.\n• 매장 정책은 다를 수 있습니다.\n\n6. 우리의 경고\n\n구매하기 전:\n• 구매하는 제품을 주의 깊게 확인하세요.\n• 코인 수량 및 가격 확인\n• 환불은 불가능하다는 점을 기억하세요.\n• 질문이 있는 경우 먼저 지원팀에 문의하세요.';

  @override
  String get legalUserRightsTitle => '사용자 권리 및 데이터 개인 정보 보호';

  @override
  String get legalUserRightsContent =>
      '1. KVKK 및 데이터 개인정보 보호\n\nCodex는 KVKK(개인 데이터 보호법) 및 GDPR(유럽 일반 데이터 보호 규정)에 따라 사용자 데이터를 보호합니다.\n\n• 귀하의 개인 데이터는 암호화되어 있습니다.\n• 허가 없이 제3자와 공유하지 않습니다.\n• 보안 서버에 저장\n\n2. 사용자 권리\n\n사용자로서 귀하의 권리:\n\n• 귀하의 데이터에 접근할 수 있는 권리\n• 데이터 수정을 요청할 권리\n• 데이터 삭제를 요청할 권리(\"잊혀질 권리\")\n• 데이터 이동성에 대한 권리\n• 자동화된 의사결정 과정에 반대할 권리\n\n3. 데이터 수집 및 사용\n\nCodex는 다음 데이터를 수집합니다.\n\n• 계정 정보(이메일, 사용자 이름)\n• 프로필 정보(약력, 사진)\n• 사용 데이터(독서 습관, 좋아요)\n• 거래내역(구매, 수입)\n\n이 데이터는 다음 용도로 사용됩니다.\n• 서비스 제공 및 개선\n• 맞춤형 추천 시스템\n• 보안 및 사기 방지\n• 법적 의무 이행\n\n4. 쿠키\n\n• 플랫폼은 사용자 경험을 개선하기 위해 쿠키를 사용합니다.\n• 필수 쿠키: 애플리케이션 기능에 필요합니다.\n• 분석 쿠키: 사용 통계에 사용됩니다.\n• 설정에서 쿠키 기본 설정을 관리할 수 있습니다.\n\n5. 계정 삭제\n\n귀하는 언제든지 귀하의 계정을 삭제할 수 있습니다:\n\n• 설정 > 계정 삭제 옵션을 사용하세요.\n• 30일 이내 복구 가능\n• 모든 데이터는 30일 후에 영구적으로 삭제됩니다.\n• 미사용 코인 잔액은 환불되지 않습니다.\n\n6. 데이터 보안\n\nCodex는 다음을 통해 귀하의 데이터를 보호합니다:\n\n• SSL/TLS 암호화 사용\n• 정기적인 보안 감사 실시\n• 무단 접근 모니터링 및 차단\n• 정기적인 보안 업데이트 적용\n\n7. 지원을 받으려면 당사에 문의하세요.\n\n데이터 개인 정보 보호 또는 사용자 권리에 대한 질문이 있는 경우:\n• 인앱 지원 시스템\n• 이메일: support@codexapp.com\n• 개인정보 보호정책: 설정 > 개인정보 보호정책\n\n8. 정책 변경\n\n• Codex는 이 법적 정보를 업데이트할 권리를 보유합니다.\n• 중요한 변경사항이 있을 경우 사용자에게 알림이 전송됩니다.\n• 이 페이지를 정기적으로 검토하는 것이 좋습니다.';

  @override
  String get legalFooterText =>
      '이 법적 정보는 Codex 플랫폼을 사용하는 동안 귀하와 플랫폼의 권리와 책임을 설명합니다. 질문이나 우려사항이 있는 경우 지원팀에 문의하세요.';

  @override
  String get legalLastUpdated => '최종 업데이트: 2026년 2월';

  @override
  String get legalAndDisclaimer => '법률 및 면책조항';

  @override
  String get noBioYet => '아직 추가된 자기소개가 없습니다.';

  @override
  String get currentPassword => '현재 비밀번호';

  @override
  String get wrongPassword => '현재 비밀번호가 잘못되었습니다.';

  @override
  String get likedYourPost => '당신의 게시물을 좋아했습니다';

  @override
  String get commentedOnYourPost => '귀하의 게시물에 댓글을 달았습니다';

  @override
  String get repliedToYourLine => '당신의 회선에 응답했습니다';

  @override
  String get sentYouAGift => '너에게 선물을 보냈어';

  @override
  String get repostedYourPost => '귀하의 게시물을 다시 게시했습니다';

  @override
  String get repliedToYourPost => '네 게시물에 답글을 달았어';

  @override
  String get mentionedYou => '당신을 언급했습니다';

  @override
  String get publishedANewStory => '새로운 이야기를 발표했습니다';

  @override
  String get publishedANewChapter => '새로운 장을 출판했다';

  @override
  String get codexChatTitle => 'Codex와 대화하기';

  @override
  String get codexChatSubtitle => '캐릭터와 채팅';

  @override
  String get codexChatBadge => '일체 포함';

  @override
  String get codexPreparing => 'Codex 준비 중...';

  @override
  String get codexActivate => 'Codex 활성화';

  @override
  String get codexLoadingInfo => 'Codex 엔진을 로드하고 있습니다. 이 작업은 한 번만 수행됩니다.';

  @override
  String get codexFirstTimeInfo =>
      '캐릭터 채팅을 위해 Codex 엔진(~2.5GB)을 휴대폰에 다운로드해야 합니다. 한 번 다운로드하면 완전히 오프라인으로 작동합니다.';

  @override
  String get stopDownload => '다운로드 중지';

  @override
  String get codexOfflineSupport => '다운로드 후 인터넷 필요 없음';

  @override
  String get poweredByCodex => '코덱스 제공';

  @override
  String get aboutCodex => 'Codex 정보';

  @override
  String get codexDescription =>
      'Codex는 Codex Story를 위해 특별히 개발된 독점 AI 엔진입니다. 모든 처리는 장치에서 직접 이루어집니다.';

  @override
  String get codexLabelEngine => '🚀 엔진';

  @override
  String get codexLabelPrivacy => '🔒 개인정보 보호';

  @override
  String get codexLabelInternet => '🌐 인터넷';

  @override
  String get codexLabelChat => '💬 채팅';

  @override
  String get codexStatusUnlimitedChat => '무제한 메시징';

  @override
  String get codexStatusPrivacyInfo => '데이터는 장치를 떠나지 않습니다';

  @override
  String get codexStatusNoInternet => '필요 없음 (완전 오프라인)';

  @override
  String get codexStatusCheckingDevice => '장치 확인 중...';

  @override
  String get codexStatusCheckingModel => '모델 파일 확인 중...';

  @override
  String get codexStatusLoadingContext => '챕터 및 캐릭터 컨텍스트 로드 중...';

  @override
  String get codexStatusStartingSession => '캐릭터 세션 시작 중...';

  @override
  String get codexToChatWith => '와(과) 채팅하기 위해';

  @override
  String codexChatHint(String characterName) {
    return '$characterName와(과) 대화하기...';
  }

  @override
  String get codexModelNotReady => '모델 파일을 찾을 수 없습니다. 먼저 다운로드해 주세요.';

  @override
  String get storyWorldTitle => '스토리월드';

  @override
  String get charactersTab => '캐릭터';

  @override
  String get glossaryTab => '어휘';

  @override
  String get timelineTab => '타임라인';

  @override
  String get factionsTab => '세력';

  @override
  String get worldMapTab => '세계지도';

  @override
  String get relationMapTab => '관계 맵';

  @override
  String get factionName => '세력 이름';

  @override
  String get factionMotto => '금언';

  @override
  String get factionMottoHint => '예: 단결은 힘이다...';

  @override
  String get factionDescription => '설명';

  @override
  String get factionColor => '색상';

  @override
  String get factionMembers => '회원';

  @override
  String get addFaction => '진영 추가';

  @override
  String get editFaction => '세력 편집';

  @override
  String get noFactionsYet => '아직 추가된 세력이 없습니다.';

  @override
  String get selectMembers => '회원 선택';

  @override
  String memberCount(int count) {
    return '$count 회원';
  }

  @override
  String get addRelation => '관계 추가';

  @override
  String get editRelation => '관계 편집';

  @override
  String get relationType => '유형';

  @override
  String get relationRomantic => '❤️ 로맨틱';

  @override
  String get relationEnemy => '⚔️ 적';

  @override
  String get relationFamily => '👨‍👩‍👧 가족';

  @override
  String get relationAlly => '🤝 앨리';

  @override
  String get relationRival => '🔥 라이벌';

  @override
  String get relationMentor => '🎓 멘토';

  @override
  String get relationBetrayal => '💔 배신';

  @override
  String get relationServant => '🛡️ 하인';

  @override
  String get relationPolitical => '🏛️ 정치';

  @override
  String get relationMysterious => '❓ 신비로움';

  @override
  String get relationDescription => '설명';

  @override
  String get relationStrength => '관계 강도';

  @override
  String get relationDirection => '방향';

  @override
  String get oneWay => '편도';

  @override
  String get twoWay => '양방향';

  @override
  String get showAll => '모두';

  @override
  String get connections => '사이';

  @override
  String get noRelationsYet => '아직 캐릭터 관계가 추가되지 않았습니다.';

  @override
  String get selectCharacter => '캐릭터 선택';

  @override
  String get fromCharacter => '에서';

  @override
  String get toCharacter => '에게';

  @override
  String get characterStatus => '상태';

  @override
  String get statusAlive => '살아 있는';

  @override
  String get statusDead => '죽은';

  @override
  String get statusMissing => '없어진';

  @override
  String get statusUnknown => '알려지지 않은';

  @override
  String get firstAppearance => '첫 등장';

  @override
  String get firstAppearanceHint => '예: 3장';

  @override
  String get personalityTraits => '성격 특성';

  @override
  String get addTrait => '특성 추가';

  @override
  String get traitName => '특성 이름';

  @override
  String get traitNameHint => '예: 용기';

  @override
  String get traitValue => '값(1-10)';

  @override
  String get characterGallery => '캐릭터 갤러리';

  @override
  String get addImage => '이미지 추가';

  @override
  String get characterProfile => '캐릭터 프로필';

  @override
  String get worldMap => '세계지도';

  @override
  String get uploadMap => '지도 업로드';

  @override
  String get addPin => '핀 추가';

  @override
  String get editPin => '핀 편집';

  @override
  String get pinTitle => '위치 이름';

  @override
  String get pinDescription => '위치 설명';

  @override
  String get noPinsYet => '아직 추가된 핀이 없습니다.';

  @override
  String get noMapYet => '아직 세계지도가 업로드되지 않았습니다.';

  @override
  String get tapToAddPin => '핀을 추가하려면 지도를 탭하세요.';

  @override
  String get authorControls => '작성자 제어';

  @override
  String get visibilitySettings => '가시성 설정';

  @override
  String get hideItem => '숨다';

  @override
  String get showItem => '보여주다';

  @override
  String get spoilerProtection => '스포일러 보호';

  @override
  String get visibleAfterChapter => '장 이후에 표시됨';

  @override
  String get worldStats => '세계 통계';

  @override
  String get hiddenItems => '숨겨진 아이템';

  @override
  String get visibleItems => '보이는 항목';

  @override
  String get exploreWorld => '세계 탐험';

  @override
  String get worldBuilding => '월드 빌딩';

  @override
  String get noContentYet => '아직 추가된 콘텐츠가 없습니다.';

  @override
  String get writeToCreateStory => '이야기를 만들기 위해 글을 쓰세요';

  @override
  String get recordToCreateStory => '이야기를 만들기 위한 기록';

  @override
  String get voiceNoteManagementDesc =>
      '당신의 이야기에는 음성 메모가 첨부되어 있습니다. 무엇을 하고 싶나요?';

  @override
  String get draftAutoLoaded => '초안이 자동으로 로드됨';

  @override
  String get draftFound => '초안 발견됨';

  @override
  String get draftRestoreQuestion => '저장되지 않은 초안이 있습니다. 로드하시겠습니까?';

  @override
  String get noDelete => '아니요, 삭제합니다.';

  @override
  String get yesLoad => '예, 로드합니다';

  @override
  String get selectHint => '선택하다...';

  @override
  String get currentMembers => '현재 회원';

  @override
  String get charactersCount => 'count 문자';

  @override
  String get wordCountLabel => 'count 단어';

  @override
  String get overview => '개요';

  @override
  String get analytics => '해석학';

  @override
  String get quickLook => '훑어보기';

  @override
  String get likesNoun => '좋아요';

  @override
  String get commentsNoun => '댓글';

  @override
  String get libraryNoun => '도서관';

  @override
  String get authorNoteTab => '저자의 메모';

  @override
  String get storyTip => '스토리팁';

  @override
  String get dashboardAuthorNoteDesc =>
      '표지 이미지의 품질이 높은지 확인하세요. 독자들은 매력적인 표지를 40% 더 많이 클릭합니다.';

  @override
  String get formatInteractive => '인터랙티브 스토리';

  @override
  String get formatStandard => '기준';

  @override
  String get interactiveStoryDesc =>
      '독자의 선택에 따라 분기 경로와 다양한 결말을 갖춘 대화형 소설을 만들어보세요.';

  @override
  String get standardStoryDesc => '장별로 쓰여진 전통적인 선형 읽기 경험.';

  @override
  String get nodes => '노드';

  @override
  String get roadmap => '로드맵';

  @override
  String get howToWriteInteractive => '대화형 스토리를 작성하는 방법은 무엇입니까?';

  @override
  String get howToWriteStep1Title => '시작 노드 생성';

  @override
  String get howToWriteStep1Desc => '추가하는 첫 번째 노드가 스토리의 진입점이 됩니다.';

  @override
  String get howToWriteStep2Title => '스토리 텍스트 쓰기';

  @override
  String get howToWriteStep2Desc => '독자가 노드 내부에서 보게 될 단락을 작성하십시오.';

  @override
  String get howToWriteStep3Title => '결정 옵션 추가';

  @override
  String get howToWriteStep3Desc =>
      '독자를 위해 \'왼쪽으로 이동\', \'오른쪽으로 이동\'과 같은 버튼을 추가합니다.';

  @override
  String get howToWriteStep4Title => '노드를 함께 연결';

  @override
  String get howToWriteStep4Desc => '각 결정이 어떤 노드로 연결되는지 선택하세요.';

  @override
  String get howToWriteStep5Title => '끝점 설정';

  @override
  String get howToWriteStep5Desc => '스토리가 끝나는 노드를 \'End Point\'로 표시합니다.';

  @override
  String get gotItClose => '알았어, 닫아';

  @override
  String get totalNodes => '총 노드';

  @override
  String get endPoints => '끝점';

  @override
  String get noChoiceNodes => '선택의 여지가 없습니다';

  @override
  String get unlinkedOptions => '연결 해제됨';

  @override
  String get fullyLinked => '완전히 연결됨';

  @override
  String get missingLink => '누락된 링크';

  @override
  String get noOptions => '옵션 없음';

  @override
  String get endNode => '끝 노드';

  @override
  String get unlinked => '연결 해제됨';

  @override
  String get notSet => '설정되지 않음';

  @override
  String nodeOptions(int count) {
    return '옵션: $count';
  }

  @override
  String get deleteNodeWarning => '이 노드와 연결된 옵션을 삭제하시겠습니까?';

  @override
  String get treeStartNode => '노드 시작';

  @override
  String get treeNormalNode => '일반 노드';

  @override
  String get treeEndNode => '끝 노드';

  @override
  String get treeWarning => '누락/오류';

  @override
  String routeTo(String target) {
    return '대상: $target';
  }

  @override
  String get nodeEditor => '노드 편집기';

  @override
  String get addNode => '새 노드 추가';

  @override
  String get editNode => '노드 편집';

  @override
  String get nodeTitle => '노드 제목';

  @override
  String get nodeContent => '스토리 내용';

  @override
  String get nodeTitleHint => '예: 어둠의 숲';

  @override
  String get nodeContentHint => '이야기의 이 부분에서는 무슨 일이 일어나는가? 장면을 설명해보세요..';

  @override
  String get nodeIsEnd => '여기가 END 지점인가요?';

  @override
  String get nodeIsEndDesc => '선택하면 옵션이 제공되지 않으며 여기서 이야기가 끝납니다.';

  @override
  String get options => '옵션';

  @override
  String get addOption => '옵션 추가';

  @override
  String get optionTextHint => '예: 숲 속으로 더 깊이 들어가세요.';

  @override
  String get targetNodeNotSet => '대상 노드가 설정되지 않았습니다.';

  @override
  String targetNodeSet(String target) {
    return '대상: $target';
  }

  @override
  String get selectTargetNode => '대상 노드 선택';

  @override
  String get nodeStartStart => '다시 시작';

  @override
  String nodeTransitions(int count) {
    return '$count 단계';
  }

  @override
  String get decisionRequired => '필요한 결정:';

  @override
  String get noOptionForReader => '여기에는 독자를 위한 옵션이 추가되지 않았습니다.';

  @override
  String get optionNotLinked => '이 옵션은 아직 어떤 노드에도 연결되어 있지 않습니다!';

  @override
  String get storyEnd => '끝';

  @override
  String storyEndSteps(int count) {
    return '$count 단계 만에 이 엔딩에 도달했습니다!';
  }

  @override
  String get storyEndChoices => '당신의 선택이 당신을 이 결말로 이끌었습니다.';

  @override
  String get playAgainDiff => '다른 선택으로 다시 플레이';

  @override
  String get badgeInteractive => '인터랙티브';

  @override
  String get badgeDuet => '이중주';

  @override
  String get badgeAudioBook => '오디오북';

  @override
  String get likeLoginRequired => '좋아요를 누르려면 로그인이 필요합니다.';

  @override
  String get giftLoginRequired => '선물을 보내려면 로그인이 필요합니다.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount 작성자에게 코인이 전송되었습니다! 감사합니다 🎉';
  }

  @override
  String giftSentError(String error) {
    return '선물 보내기 실패: $error';
  }

  @override
  String errorOccurred(String error) {
    return '오류 발생: $error';
  }

  @override
  String get targetNodeNotFound => '대상 노드를 찾을 수 없습니다.';

  @override
  String get noDataFound => '데이터가 없습니다.';

  @override
  String get goBack => '돌아가기';

  @override
  String welcomeUser(String name) {
    return '환영합니다, $name';
  }

  @override
  String get writeJourneyReady => '저자로서의 여정에서 오늘 무엇을 할 수 있나요?';

  @override
  String get coAuthors => '공동저자';

  @override
  String get addCoAuthor => '추가하다';

  @override
  String get noCoAuthorsYet => '아직 공동저자가 없습니다.';

  @override
  String get searchUserHint => '사용자 이름으로 검색...';

  @override
  String get coAuthorInviteTitle => '공동저자 초대';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => '이름 없는 이야기';

  @override
  String get anonymousWriter => '작가';

  @override
  String currentlyEditing(String name) {
    return '현재 편집 중: $name';
  }

  @override
  String get unnamedCoAuthor => '공저자';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Codex Originals의 경우 최소 3개의 챕터를 무료로 남겨 두는 것이 좋습니다. 독자들이 첫 번째 장을 재미있게 읽으면 나머지 이야기도 구입하고 싶어할 것입니다.';

  @override
  String get swipeUpForNextCody => '';

  @override
  String get featuresSection => '특징';

  @override
  String get codexWrapped => '';

  @override
  String get codexWrappedDesc => '';

  @override
  String get readingChallenges => '읽기 과제';

  @override
  String get readingChallengesDesc => '';

  @override
  String get writingStreak => '';

  @override
  String get writingStreakDesc => '매일 글쓰기 습관을 추적하세요';

  @override
  String get bookClubs => '북클럽';

  @override
  String get bookClubsDesc => '함께 읽고 토론해보세요';

  @override
  String get writingMarathon => '글쓰기 마라톤';

  @override
  String get writingMarathonDesc => 'NaNoWriMo 스타일 이벤트';

  @override
  String get wrappedLoading => '한 해를 요약하자면...';

  @override
  String get wrappedNoData => '아직 데이터가 충분하지 않습니다.';

  @override
  String get wrappedNoDataDesc => 'Codex Wrapped를 잠금 해제하려면 계속 읽고 쓰세요!';

  @override
  String get wrappedSwipe => '강타';

  @override
  String wrappedYourYear(int year) {
    return '$year은 당신의 해였습니다!';
  }

  @override
  String get wrappedStoriesRead => '읽은 이야기';

  @override
  String get wrappedTopGenre => '상위 장르';

  @override
  String get wrappedTopGenreDesc => '당신의 마음을 훔친 장르';

  @override
  String get wrappedReadingTime => '총 독서 시간';

  @override
  String get wrappedReadingTimeDesc => '이야기를 탐구하는 데 보낸 시간';

  @override
  String get wrappedWordsRead => '워드 마라톤';

  @override
  String get wrappedWordsReadDesc => '읽은 단어';

  @override
  String get wrappedWriterSoul => '작가의 영혼';

  @override
  String get wrappedWriterSoulDesc => '쓰여진 단어';

  @override
  String wrappedPercentile(int percentile) {
    return '당신은 상위 $percentile%에 속해 있습니다!';
  }

  @override
  String get wrappedPercentileDesc => 'Codex 독자 중';

  @override
  String get wrappedLongestStreak => '최장 연속';

  @override
  String get wrappedLongestStreakDesc => '연속해서 쓰는 날 — 대단해요!';

  @override
  String get quizTitle => '당신은 어떤 캐릭터인가요?';

  @override
  String get quizDesc => '성격 퀴즈를 풀어보세요!';

  @override
  String get quizYouAre => '당신은...';

  @override
  String quizShareText(String name) {
    return '나 $name 받았어! 당신은 어떤 캐릭터인가요? #사본';
  }

  @override
  String get quizChatBtn => '채팅';

  @override
  String get quoteStudioTitle => '견적 카드';

  @override
  String get quoteStudioShareBtn => '공유하다';

  @override
  String get quoteCardTitle => '견적 카드';

  @override
  String get quoteShare => '공유하다';

  @override
  String get challengesTitle => '읽기 과제';

  @override
  String get challengesEmpty => '아직 설정된 목표가 없습니다.';

  @override
  String get challengesEmptyDesc => '독서 목표를 설정하여 동기 부여를 강화하세요!';

  @override
  String get challengesAddGoal => '목표 추가';

  @override
  String get challengesPickGoal => '목표 선택';

  @override
  String get challengesSetTarget => '목표 설정';

  @override
  String challengesGoalSet(int target) {
    return '목표 설정: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year 읽기 목표';
  }

  @override
  String get challengeGenreExplorer => '장르탐색기';

  @override
  String get challengeNewAuthors => '새로운 작가 발굴';

  @override
  String get challengeReadingMarathon => '독서 마라톤';

  @override
  String get challengeChapterHunter => '챕터 헌터';

  @override
  String get streakTitle => '연속 쓰기';

  @override
  String get streakDaysInRow => '연속해서';

  @override
  String streakLongest(int days) {
    return '최장 기간: $days일';
  }

  @override
  String get streakCalendar => '달력 작성';

  @override
  String get streakDailyGoal => '일일 목표';

  @override
  String get streakRecordStreak => '연속 기록';

  @override
  String get streakFreezing => '스트릭이 얼고 있어요!';

  @override
  String get streakFreezingDesc => '당신은 오늘 글을 쓰지 않았습니다. 코인 10개로 연승을 구하세요!';

  @override
  String get streakRescue => '구조하다';

  @override
  String get streakRescued => '스트릭을 구출했습니다! 🔥';

  @override
  String get streakNotEnoughCoins => '코인이 부족해요';

  @override
  String get streakLessLabel => '더 적은';

  @override
  String get streakMoreLabel => '더';

  @override
  String get streakWords => '단어';

  @override
  String get bookClubTitle => '북클럽';

  @override
  String get bookClubDiscover => '발견하다';

  @override
  String get bookClubMine => '내 클럽';

  @override
  String get bookClubCreate => '클럽 만들기';

  @override
  String get bookClubJoin => '가입하다';

  @override
  String get bookClubJoined => '클럽에 가입했어요! 🎉';

  @override
  String get bookClubCreated => '클럽이 만들어졌습니다! 🎉';

  @override
  String get bookClubNoClubs => '아직 클럽이 없습니다. 첫 번째 것을 만들어보세요!';

  @override
  String get bookClubNoJoined => '아직 가입한 클럽이 없습니다.';

  @override
  String get bookClubName => '클럽 이름';

  @override
  String get bookClubDescription => '설명';

  @override
  String get bookClubStoryId => '스토리 ID(선택사항)';

  @override
  String bookClubMembers(int count) {
    return '$count 회원';
  }

  @override
  String get liveReadingTitle => '실시간 독서';

  @override
  String get liveLabel => '살다';

  @override
  String get liveListeners => '청취자';

  @override
  String get liveYouAreReading => '당신은 읽고 있습니다';

  @override
  String get liveYouAreListening => '청취';

  @override
  String get liveReading => '당신은 읽고 있습니다';

  @override
  String get liveListening => '청취';

  @override
  String get liveWriteMsg => '메시지를 작성하세요...';

  @override
  String get liveChatHint => '메시지를 입력하세요...';

  @override
  String get liveSessionEnded => '세션이 종료되었습니다.';

  @override
  String get betaReaderTitle => '베타 독자 선택';

  @override
  String get betaReaderInfo =>
      '선택된 독자는 해당 장을 출판하기 전에 해당 장을 읽고 의견을 제시할 수 있습니다. 최대 5명까지 선택할 수 있습니다.';

  @override
  String betaReaderSend(int count) {
    return '보내기($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count 베타 독자들에게 보냈습니다! 📬';
  }

  @override
  String get betaReaderNoFollowers => '팔로어를 찾을 수 없습니다.';

  @override
  String get betaInviteTitle => '📝 베타 읽기 초대';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => '글쓰기 마라톤';

  @override
  String get marathonStyle => 'NaNoWriMo 스타일';

  @override
  String get marathonActiveEvents => '활성 이벤트';

  @override
  String get marathonLeaderboard => '🏆 리더보드';

  @override
  String get marathonNoEvents => '현재 진행 중인 이벤트가 없습니다.';

  @override
  String get marathonComingSoon => '11월부터 빅 마라톤이 시작됩니다!';

  @override
  String get marathonJoin => '가입하다';

  @override
  String marathonTargetWords(int target) {
    return '대상: $target 단어';
  }

  @override
  String get marathonJoined => '마라톤에 참여하셨습니다! ✍️';

  @override
  String get marathonWords => '단어';

  @override
  String marathonTarget(int count) {
    return '대상: $count 단어';
  }

  @override
  String marathonWordCount(int count) {
    return '$count 단어';
  }

  @override
  String get giftChapterTitle => '🎁 에피소드 선물!';

  @override
  String get giftChapterPrice => '5코인의 경우';

  @override
  String get giftSearchUser => '사용자 검색...';

  @override
  String get giftSendBtn => '보내기 🎁';

  @override
  String get giftNotEnoughCoins => '코인이 부족해요';

  @override
  String get giftAlreadyOwned => '이 사용자는 이미 이 챕터를 소유하고 있습니다.';

  @override
  String get giftNotifTitle => '🎁 챕터 선물!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => '오디오 댓글';

  @override
  String get audioCommentsRecord => '기록';

  @override
  String get audioCommentsStop => '멈추다';

  @override
  String get audioCommentsEmpty => '아직 오디오 댓글이 없습니다. 첫 번째가 되세요! 🎙️';

  @override
  String get audioCommentAdded => '오디오 댓글이 추가되었습니다!';

  @override
  String get spoilerLabel => '⚠️ 스포일러 — 탭하여 공개';

  @override
  String purchaseBuyAll(int price) {
    return '모두 구매($price 코인)';
  }

  @override
  String get purchaseBuyAllDesc => '모든 챕터를 한 번에 잠금 해제하세요';

  @override
  String get purchaseBuyAllTitle => '모든 챕터 구매';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price 코인에 대한 모든 챕터를 잠금 해제하시겠습니까? (20% 할인!)';
  }

  @override
  String get purchaseBuyBtn => '구입하다';

  @override
  String get purchaseSuccess => '모든 챕터가 잠금 해제되었습니다! 🎉';

  @override
  String get pdfExportTitle => 'PDF로 다운로드';

  @override
  String get pdfExportDesc => '오프라인에서 이야기 읽기';

  @override
  String get pdfGenerating => 'PDF 생성 중...';

  @override
  String get pdfGenerateError => 'PDF를 생성할 수 없습니다.';

  @override
  String get voiceMappingTitle => '음성 매핑';

  @override
  String get voiceMappingSave => '구하다';

  @override
  String get voiceMappingInfo =>
      '각 캐릭터마다 다른 목소리를 선택하세요. TTS 읽기 중에는 매핑된 음성으로 대화를 읽습니다.';

  @override
  String get voiceMappingSaved => '음성 매핑이 저장되었습니다! 🎙️';

  @override
  String get voiceMappingNarrator => '내레이터';

  @override
  String get fanficLabel => '팬픽션';

  @override
  String get fanficOriginalStory => '오리지널 스토리';

  @override
  String get fanficBadge => '팬픽션';

  @override
  String get fanficCreateLabel => '이거 팬픽인가요?';

  @override
  String get fanficSelectOriginal => '오리지널 스토리를 선택하세요';

  @override
  String get storyViews => '조회수';

  @override
  String get storyLikes => '좋아요';

  @override
  String get storyStatus => '상태';

  @override
  String get storyCompleted => '완전한';

  @override
  String get storyOngoing => '전진';

  @override
  String get storyCopyright => '저작권';

  @override
  String get storyAllRightsReserved => '모든 권리 보유';

  @override
  String get storyTargetAudience => '대상 고객';

  @override
  String get storyGeneral => '일반적인';

  @override
  String storyChapter(int num) {
    return '$num장';
  }

  @override
  String get settingsLibrary => '도서관';

  @override
  String get editorPicksManagement => '에디터 추천 관리';

  @override
  String get editorPicksAddList => '목록 추가';

  @override
  String get editorPicksCreateNew => '새로 만들기';

  @override
  String get editorPicksShowOnHome => '홈에 표시';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      '이 기능이 꺼져 있으면 선택 항목이 홈 페이지에 표시되지 않습니다.';

  @override
  String get editorPicksNoneYet => '아직 편집자 추천이 없습니다.';

  @override
  String get editorPicksGetStarted => '\"목록 추가\" 또는 \"새로 만들기\" 시작하기';

  @override
  String get editorPicksUntitled => '제목 없음';

  @override
  String get editorPicksUnknown => '알려지지 않은';

  @override
  String editorPicksStoryCount(int count) {
    return '$count 이야기';
  }

  @override
  String get editorPicksDeactivate => '비활성화';

  @override
  String get editorPicksActivate => '활성화';

  @override
  String get editorPicksChangePriority => '우선순위 변경';

  @override
  String get editorPicksEdit => '편집하다';

  @override
  String get editorPicksDeleteLabel => '삭제';

  @override
  String get editorPicksPriorityHint => '우선순위(높음 = 최상위)';

  @override
  String get editorPicksCancel => '취소';

  @override
  String get editorPicksSave => '구하다';

  @override
  String get editorPicksDeleteTitle => '선택 삭제';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\"이 삭제됩니다. 확실합니까?';
  }

  @override
  String get editorPicksDeleteButton => '삭제';

  @override
  String get editorPicksImportPublicLists => '공개 목록 가져오기';

  @override
  String get editorPicksNoPublicLists => '공개 읽기 목록이 없습니다.';

  @override
  String get editorPicksUnnamed => '이름 없음';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '에디터 추천에 \"$title\"이 추가되었습니다!';
  }

  @override
  String get editorPicksDefaultCurator => '코덱스 편집자';

  @override
  String get editorPicksNewPickTitle => '새로운 편집자의 선택';

  @override
  String get editorPicksTitleLabel => '제목';

  @override
  String get editorPicksTitleHint => '비오는 날을 위해...';

  @override
  String get editorPicksCuratorLabel => '편집자 이름';

  @override
  String get editorPicksCoverUrlLabel => '표지 URL(선택사항)';

  @override
  String get editorPicksTagsLabel => '태그(쉼표로 구분)';

  @override
  String get editorPicksTagsHint => '로맨틱, 모험';

  @override
  String get editorPicksCreateButton => '만들다';

  @override
  String get editorPicksCreatedSuccess => '새로운 선택이 생성되었습니다!';

  @override
  String get editorPicksEditTitle => '선택 편집';

  @override
  String get editorPicksCoverUrlShort => '표지 URL';

  @override
  String get editorPicksTagsShortLabel => '태그(쉼표)';

  @override
  String get editorPicksUpdateButton => '업데이트';

  @override
  String get editorPicksSectionTitle => '에디터 추천';

  @override
  String get storyDnaTitle => '당신의 스토리 DNA';

  @override
  String get storyDnaSubtitle => '당신의 독서 습관';

  @override
  String get writerStories => '스토리';

  @override
  String get writerReads => '읽기';

  @override
  String get writerFollowers => '추종자';

  @override
  String get searchInStories => '스토리에서 검색...';

  @override
  String get collaboratorsTab => '협력자';

  @override
  String get quickActions => '빠른 작업';

  @override
  String get previewAction => '시사';

  @override
  String get finishAction => '마치다';

  @override
  String get continueAction => '계속하다';

  @override
  String get mapTab => '지도';

  @override
  String get relationsTab => '처지';

  @override
  String get detailedAnalysis => '상세한 분석';

  @override
  String get analyticsSubtitle => '스토리 성과와 청중을 찾아보세요.';

  @override
  String get editMetadata => '메타데이터 편집';

  @override
  String get markAsCompleted => '완료로 표시';

  @override
  String get markAsOngoing => '진행 중으로 표시';

  @override
  String get dangerZone => '위험지대';

  @override
  String get deleteStoryPermanently => '스토리를 영구적으로 삭제';

  @override
  String get globalRanking => '글로벌 순위';

  @override
  String get newAudioChapterTitle => '새로운 오디오 장';

  @override
  String get untitledStory => '제목 없음';

  @override
  String get anAuthor => '저자';

  @override
  String get tapToContinue => '계속하려면 탭하세요.';

  @override
  String get deleteDraft => '초안 삭제';

  @override
  String get deleteDraftConfirm => '이 초안을 영구적으로 삭제하시겠습니까?';

  @override
  String get deleteAction => '삭제';

  @override
  String get analysisTab => '분석';

  @override
  String get notEnoughChaptersForAnalysis => '분석할 장이 부족합니다.';

  @override
  String get engagementScore => '참여 점수';

  @override
  String get readingConsistency => '읽기 일관성';

  @override
  String get chapterTransitionRate => '챕터 전환율(%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => '구독 관리';

  @override
  String get mySubscribers => '내 구독자';

  @override
  String get mySubscribersDesc => '구독자 보기';

  @override
  String get appearance => '모습';

  @override
  String get mySubscriptionsTitle => '내 구독';

  @override
  String get webVersionBeta => '웹 버전(베타)';

  @override
  String get webServer => '웹 서버';

  @override
  String webServerRunning(String url) {
    return '실행 중: $url';
  }

  @override
  String get webServerDesc => '데스크톱 브라우저에서 스토리를 작성하세요';

  @override
  String get addressCopied => '주소가 클립보드에 복사되었습니다!';

  @override
  String get webVersionTitle => '코덱스 웹 버전';

  @override
  String get betaLabel => '베타';

  @override
  String get webVersionDesc =>
      'Codex 웹 버전은 현재 베타 버전이며 활발하게 개발 중입니다. 이 기능은 앱을 사용하는 작성자에게만 제공됩니다.';

  @override
  String get whyWebVersion => '왜 웹 버전인가?';

  @override
  String get webFeature1 =>
      '대형 화면에서 편안하게 작성하세요. 데스크탑의 넓은 화면과 전체 키보드를 사용하여 스토리를 훨씬 더 효율적으로 작성하세요.';

  @override
  String get webFeature2 => '즉각적인 동기화 — 휴대폰이나 웹에 작성한 모든 내용이 즉시 다른 플랫폼에 나타납니다.';

  @override
  String get webFeature3 =>
      '전문적인 글쓰기 경험 — 더욱 폭넓은 편집기, 고급 도구 모음, 데스크톱 맞춤형 인터페이스를 통해 작성자 경험을 한 단계 끌어올립니다.';

  @override
  String get connectionInfo => '연결 정보';

  @override
  String get connectionDesc =>
      '컴퓨터 브라우저에서 위의 주소를 열어보세요. 휴대폰과 컴퓨터는 동일한 Wi-Fi 네트워크에 있어야 합니다.';

  @override
  String get betaWarning =>
      '베타 기간 동안 일부 기능이 제한되거나 예상치 못한 오류가 발생할 수 있습니다. 13개 언어를 지원하지만 번역이 누락될 수 있습니다. 귀하의 의견은 우리에게 매우 소중합니다.';

  @override
  String get okButton => '좋아요';

  @override
  String get themeTitle => '주제';

  @override
  String get themeLight => '빛';

  @override
  String get themeDark => '어두운';

  @override
  String get themeSystem => '체계';

  @override
  String get chooseTheme => '테마 선택';

  @override
  String get followDeviceSetting => '기기 설정을 따르세요.';

  @override
  String get brightTheme => '밝은 테마';

  @override
  String get darkThemeDesc => '어두운 테마';

  @override
  String get wrappedTotalReadTime => '총 읽기 시간';

  @override
  String get wrappedReadHoursDesc => '이야기에 빠져든 시간';

  @override
  String get wrappedWordMarathon => '워드 마라톤';

  @override
  String get wrappedAuthorSoul => '작성자 소울';

  @override
  String get wrappedWordsWrittenDesc => '쓰여진 단어';

  @override
  String wrappedTopPercentile(int percentile) {
    return '상위 $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Codex 독자 중';

  @override
  String wrappedStreakDays(int days) {
    return '$days일';
  }

  @override
  String get wrappedStreakDesc => '연속해서 썼습니다 - 놀랍습니다!';

  @override
  String get wrappedKeepExploring => '계속 탐색해보세요!';

  @override
  String get challengeYearlyBooksDesc => '올해는 몇 편의 이야기를 읽을 것인가?';

  @override
  String get challengeMonthlyGenres => '장르탐색기';

  @override
  String get challengeMonthlyGenresDesc => '이번 달에는 다양한 장르의 이야기를 읽어보세요.';

  @override
  String get challengeNewAuthorsDesc => '올해 새로운 작가를 만나보세요';

  @override
  String get challengeReadingHours => '독서 마라톤';

  @override
  String get challengeReadingHoursDesc => '올해는 몇 시간이나 읽을 것인가?';

  @override
  String get challengeChaptersRead => '챕터 헌터';

  @override
  String get challengeChaptersReadDesc => '올해는 몇 장을 끝낼 예정인가요?';

  @override
  String get challengeTypeTitle1 => '연간 독서 목표';

  @override
  String get challengeTypeTitle2 => '장르탐색기';

  @override
  String get challengeTypeTitle3 => '새로운 작가 발굴';

  @override
  String get challengeTypeTitle4 => '독서 마라톤';

  @override
  String get challengeTypeTitle5 => '챕터 헌터';

  @override
  String get challengeTypeDesc1 => '이야기를 읽어라';

  @override
  String get challengeTypeDesc2 => '다양한 장르를 발견하다';

  @override
  String get challengeTypeDesc3 => '새로운 작가를 발견하다';

  @override
  String get challengeTypeDesc4 => '독서시간';

  @override
  String get challengeTypeDesc5 => '장을 마무리하다';

  @override
  String get bookClubNotStarted => '아직 시작되지 않음';

  @override
  String get bookClubDefaultName => '북클럽';

  @override
  String get bookClubWeek1 => '1주차';

  @override
  String get challengeDefault => '도전';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => '타자...';

  @override
  String get startChatConversation => '대화를 시작하려면 첫 번째 메시지를 보내세요.';

  @override
  String get chatBubblePost => '우편';

  @override
  String get chatBubblePostNotFound => '게시물을 찾을 수 없습니다';

  @override
  String get chatBubbleAnonymous => '익명의';

  @override
  String get chatBubbleStory => '이야기';

  @override
  String get chatBubbleRead => '읽다';

  @override
  String get errorLoadingContent => '콘텐츠를 로드하는 중에 오류가 발생했습니다.';

  @override
  String get newLikeTitle => '새로운 좋아요!';

  @override
  String chapterWithNumber(int number) {
    return '$number장';
  }

  @override
  String get nextChapter => '다음 장';

  @override
  String get prevChapter => '이전 장';

  @override
  String get shareSelectedText => '선택한 텍스트 공유';

  @override
  String get selectTextFirst => '먼저 텍스트를 선택하세요.';

  @override
  String get shareAsDiscussionDescription => '토론에서 게시물로 공유';

  @override
  String get shareStoryToFriendDescription => '사연을 메시지로 보내보세요';

  @override
  String get selectTextToShare => '공유할 텍스트 선택';

  @override
  String get autoArrange => '자동 정렬';

  @override
  String get factionPowerInfluence => '힘과 영향력 가치';

  @override
  String get factionPower => '힘';

  @override
  String get factionInfluence => '영향';

  @override
  String get factionLeader => '세력 지도자';

  @override
  String get factionLeaderRole => '지도자';

  @override
  String get factionNoLeaderSelected => '리더가 선택되지 않았습니다.';

  @override
  String get factionNoLeader => '리더 없음';

  @override
  String get factionNoMembers => '이 파벌에는 아직 회원이 없습니다.';

  @override
  String factionPowerPercent(String value) {
    return '세력 전력: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return '영향: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return '리더: $name';
  }

  @override
  String get factionPowerLabel => '힘';

  @override
  String get factionInfluenceLabel => '영향';

  @override
  String get timelineDateLabel => '날짜/시간';

  @override
  String get mapLoadError => '지도를 로드할 수 없습니다(CORS/네트워크)';

  @override
  String get mapCartographyPanel => '지도 제작 패널';

  @override
  String get mapAllLocations => '모든 위치';

  @override
  String get mapNoLocationsFound => '위치를 찾을 수 없습니다.';

  @override
  String get mapPinLocationType => '위치 유형';

  @override
  String get mapPinDefault => '기준점';

  @override
  String get mapPinCastle => '성 / 요새';

  @override
  String get mapPinCity => '도시 / 정착지';

  @override
  String get mapPinForest => '산림 / 지역';

  @override
  String get mapPinDungeon => '던전/지하실';

  @override
  String get mapPinTemple => '사원 / 신성한 지역';

  @override
  String get relationTreeView => '가계도';

  @override
  String get relationNetworkView => '관계 네트워크';

  @override
  String generationLevel(int level) {
    return '$level세대';
  }

  @override
  String get spouse => '배우자';

  @override
  String get siblings => '형제';

  @override
  String get descendants => '자손';

  @override
  String get ancestors => '부조';

  @override
  String get familyTreeTab => '가계도';

  @override
  String get moreFamilyTrees => '더';

  @override
  String get createFamilyTree => '가계도 만들기';

  @override
  String get familyTreeName => '성';

  @override
  String get familyTreeNameHint => '예를 들어 크롤리 가족';

  @override
  String get addFamilyMember => '회원 추가';

  @override
  String get editFamilyMember => '회원 편집';

  @override
  String get memberName => '이름';

  @override
  String get memberNameHint => '사람의 이름을 입력하세요';

  @override
  String get relatedTo => '관련 항목';

  @override
  String get relationLabelTitle => '관계';

  @override
  String get relationLabelHint => '예를 들어 아들, 딸, 배우자, 손자...';

  @override
  String get familyFounder => '가족 창업자';

  @override
  String get noFamilyTreesYet => '아직 생성된 가계도가 없습니다.';

  @override
  String get noMembersYet => '이 트리에는 아직 멤버가 없습니다.\n창립자를 추가하는 것부터 시작하세요.';

  @override
  String get deleteFamilyTree => '가계도 삭제';

  @override
  String get deleteMember => '회원 삭제';

  @override
  String get familyTreeDeleteConfirm => '이 가계도와 모든 구성원을 삭제하시겠습니까?';

  @override
  String get memberDeleteConfirm => '정말로 이 회원을 삭제하시겠습니까?';

  @override
  String get familyTreeCreated => '가계도가 생성되었습니다.';

  @override
  String get selectNone => '없음(루트 조상)';

  @override
  String get founderLabel => '설립자';

  @override
  String get swipeUpDiscover => '위로 스와이프하여 살펴보세요.';

  @override
  String get postSaved => '게시물이 저장되었습니다.';

  @override
  String get postUnsaved => '저장된 게시물이 삭제되었습니다.';

  @override
  String dailySwipesRemaining(int count) {
    return '일일 왼쪽으로 스와이프: $count';
  }

  @override
  String get matchEveryone => '모든 사람';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => '공유 소설 취향 ✍️';

  @override
  String get authorCompatibility => '작성자 호환성 ✨';

  @override
  String get itsAMatch => '일치합니다! 🎉';

  @override
  String get icebreakerPrompt =>
      '아이스브레이커: 그들에게 물어보세요:\n\"글을 쓸 때 가장 영감을 받는 것은 무엇인가요?\" ✍️';

  @override
  String get addBook => '도서 추가';

  @override
  String get matchProfilePreviewReason => '프로필 미리보기 ✨';

  @override
  String get profileDefaultName => '이름';

  @override
  String get genrePsychology => '심리학';

  @override
  String get genrePersonalGrowth => '개인적 성장';

  @override
  String get focusModeTitle => '집중 모드 (포모도로)';

  @override
  String get focusModeTooltip => '집중 모드 (포모도로)';

  @override
  String get focusModeDescription => '독서 시간을 설정하고 집중하세요. 시간이 끝나면 25 XP를 획득합니다!';

  @override
  String get focusModeComplete => '집중 모드를 성공적으로 완료했습니다! 25 XP를 획득했습니다.';

  @override
  String get focusModeCongrats => '축하합니다!';

  @override
  String get focusModeClose => '닫기';

  @override
  String get focusModePause => '일시정지';

  @override
  String get focusModeResume => '재개';

  @override
  String get focusModeStop => '종료';

  @override
  String get focusModeTestLabel => '10초 (테스트 모드)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get messagesTab => '메시지';

  @override
  String get newDiscussion => '새로운 토론';

  @override
  String get filters => '필터';

  @override
  String get allPosts => '모든 게시물';

  @override
  String get popularTopics => '인기 주제';

  @override
  String get myPosts => '내 게시물';

  @override
  String get communityFeed => '커뮤니티 피드';

  @override
  String get searchDiscussionsHint => '토론 검색...';

  @override
  String get popupAnnouncements => '팝업 공지';

  @override
  String get popupAnnouncementsDesc => '앱 및 웹 실행 시 사용자에게 표시되는 맞춤 공지 팝업을 관리합니다.';

  @override
  String get newPopupAnnouncement => '새로운 팝업 공지';

  @override
  String get editPopupAnnouncement => '공지사항 수정';

  @override
  String get popupTitle => '공지사항 제목';

  @override
  String get popupMessage => '공지사항 메시지';

  @override
  String get popupImageUrl => '배너 이미지 URL(선택사항)';

  @override
  String get popupButtonText => '버튼 텍스트';

  @override
  String get popupActionUrl => '작업 링크(URL - 선택 사항)';

  @override
  String get popupActiveDays => '표시 기간';

  @override
  String get popupPlatform => '대상 플랫폼';

  @override
  String get popupAllPlatforms => '모든 플랫폼';

  @override
  String get popupOnlyMobile => '모바일 전용';

  @override
  String get popupOnlyWeb => '웹만';

  @override
  String get popupPublishNow => '지금 게시';

  @override
  String get popupAutoTranslateAll => '모든 언어로 번역';

  @override
  String get popupAutoTranslateSuccess => '✨ 13개 언어로 자동 번역되었습니다! 검토할 탭을 확인하세요.';

  @override
  String get popupPreview => '시사';

  @override
  String get popupPreviewMode => '미리보기 모드(관리자 테스트)';

  @override
  String get popupStatistics => '통계';

  @override
  String get popupViews => '조회수';

  @override
  String get popupClicks => '클릭수';

  @override
  String get popupCtr => '클릭률(CTR)';

  @override
  String get popupRemainingDays => '남은 기간';

  @override
  String get popupUnlimited => '무제한 / 무기한';

  @override
  String get popupResetStats => '통계 재설정';

  @override
  String get popupDeleteConfirm => '이 공지사항을 삭제하시겠습니까?';

  @override
  String get popupResetStatsConfirm => '통계 카운터를 재설정하시겠습니까?';

  @override
  String get popupNoAnnouncements => '아직 추가된 팝업 공지가 없습니다.';

  @override
  String get popupInspectNow => '지금 검사하세요';

  @override
  String get subscriptionMobileOnlyNotice =>
      '저자를 구독하고 프리미엄 콘텐츠에 액세스하려면 Codex 모바일 앱을 사용하세요.';

  @override
  String get subscriptionRequiredNotice => '구독 신청이 승인되지 않았거나 활성화되지 않았습니다.';

  @override
  String get directMessages => '직접 메시지';

  @override
  String get selectChatToStart => '목록에서 대화를 선택하여 채팅을 시작하세요.';

  @override
  String get searchChats => '채팅 또는 사용자 검색...';

  @override
  String get typeYourMessage => '메시지를 입력하세요...';

  @override
  String get onlineNow => '온라인';

  @override
  String get adminPortal => '코덱스 관리 포털';

  @override
  String get adminPortalSubtitle => '완벽한 시스템, 콘텐츠, 사용자 관리 센터';

  @override
  String get creativeCommons => '크리에이티브 커먼즈 (저작자 표시)';

  @override
  String get hikayeyiSil => '스토리 삭제';

  @override
  String get kullanicilarinCihazDilineGore => '사용자의 기기 언어에 따라 이모티콘 꽃 알림을 보냅니다.';

  @override
  String get profilBasariylaTamamlandi => '프로필이 성공적으로 완료되었습니다!';

  @override
  String get yetkisizErisim => '⛔ 무단 접근';

  @override
  String get yeniHikayeBaslat => '새로운 이야기를 시작하세요';

  @override
  String get profilinizinUstKismindaGorunecek =>
      '프로필 상단에 표시되는 큰 이미지입니다. 권장: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi => '✅ 사용자 수 집계에 알림이 전송되었습니다!';

  @override
  String get buHikayeYetiskinIcerik => '이 이야기에는 성인용 콘텐츠가 포함되어 있습니다.';

  @override
  String get gider => '간다';

  @override
  String get dugumKaydedildi => '노드가 저장됩니다.';

  @override
  String get str1Bolum => '1회';

  @override
  String get yeniBolumYaz => '새로운 장을 써보세요';

  @override
  String get hikayeYayinlansinMi => '스토리를 게시하시겠습니까?';

  @override
  String get kanalBulunamadi => '채널을 찾을 수 없습니다.';

  @override
  String get str7Gun1Hafta => '7일(1주)';

  @override
  String get hataNexterror => '오류: 다음.오류';

  @override
  String get paraKazanmaSatinAlma => '돈 벌기, 구매, 책임';

  @override
  String get istatistiklerSifirlandi => '통계가 재설정되었습니다.';

  @override
  String get henuzYorumYoknilkYorumu => '아직 댓글이 없습니다.\\n가장 먼저 댓글을 달아주세요!';

  @override
  String get ellerSerbestAkilliKaydirma => '핸즈프리 스마트 스크롤링';

  @override
  String get bolumBasligiYazin => '섹션 제목을 작성하세요...';

  @override
  String get hikayeyiSil1 => '스토리 삭제';

  @override
  String get bosBolumEkle => '빈 섹션 추가';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz => '자신의 스토리에는 선물을 보낼 수 없습니다!';

  @override
  String get ortalamaOkumaSuresi => '평균 독서 시간';

  @override
  String get kapakFotografiGuncellendi => '표지 사진이 업데이트되었습니다!';

  @override
  String get buHikayeIcinHediye => '해당 스토리에서는 선물 보내기 기능이 활성화되지 않습니다.';

  @override
  String get henuzTartismaBulunmuyor => '아직 토론이 없습니다.';

  @override
  String get girisYapmalisiniz => '로그인해야 합니다.';

  @override
  String get sihirbazMaceraniziHazirladi => '마법사가 당신의 모험을 준비했습니다!';

  @override
  String get magazaUrunIdSku => '매장 제품 ID(SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => '모든 사용자에게 알림 보내기';

  @override
  String get bolumleriYonet => '섹션 관리';

  @override
  String get girisYapmanizGerekiyor => '로그인이 필요합니다';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik => '노드를 추가하면 로드맵이 자동으로 생성됩니다.';

  @override
  String get islemYapiliyor => '거래 진행 중...';

  @override
  String get ulkeDagilimi => '🌍 국가 분포';

  @override
  String get tarihformatdatedata => '날짜: _formatDate(데이터[';

  @override
  String get metinKopyalandi => '텍스트가 복사되었습니다.';

  @override
  String get secenekI1Orn => '옵션 i + 1 (예: 왼쪽으로 이동)';

  @override
  String get profilFotografi => '프로필 사진';

  @override
  String get sonGuncellenen => '마지막 업데이트';

  @override
  String get sesDosyasiBasariylaYuklendi => '오디오 파일이 성공적으로 업로드되었습니다.';

  @override
  String get buyut => '확대하다';

  @override
  String get hikayeBasariylaSilindi => '스토리가 성공적으로 삭제되었습니다.';

  @override
  String get henuzKullaniciDilVerisi => '아직 사용자 언어 데이터가 없습니다.';

  @override
  String get codexYoneticiKonsolu => '코덱스 관리 콘솔';

  @override
  String get str30Gun1Ay => '30일(1개월)';

  @override
  String get sesEsleme => '음성 매칭';

  @override
  String get pleaseSelectAChannel => '채널 이미지를 선택하세요.';

  @override
  String get coinMiktari => '코인 금액';

  @override
  String get siralamayiGuncelle => '순위 업데이트';

  @override
  String get str2026CodexTumHaklari => '© 2026 코덱스. 모든 권리 보유.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      '귀하의 투표가 성공적으로 등록되었습니다! 이야기의 운명이 결정되고 있습니다.';

  @override
  String get gelir => '소득';

  @override
  String get birMesajYazinGondermek =>
      '메시지를 입력하세요...(보내려면 Enter, 새 줄은 Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici => '계정 보안 및 사용자 기본 설정을 관리하세요.';

  @override
  String get profilFotografiGuncellendi => '프로필 사진이 업데이트되었습니다!';

  @override
  String get profiliGor => '프로필 보기';

  @override
  String get gelismisOzellikler => '고급 기능';

  @override
  String get sekmeBulunamadi => '탭을 찾을 수 없습니다';

  @override
  String get appleGirisHatasiE => 'Apple 로그인 오류: e';

  @override
  String get profiliGoruntule => '프로필 보기';

  @override
  String get detayIcinTikla => '자세한 내용을 보려면 클릭하세요.';

  @override
  String get yapayZekaOzellikleriniTum => '모든 사용자에 대해 AI 기능을 켜거나 끕니다.';

  @override
  String get str1BuradanBasla => '1. 여기서 시작하세요';

  @override
  String get hesabinizdanCikisYapmakIstediginize => '정말로 계정에서 로그아웃하시겠습니까?';

  @override
  String get ornekAlintiEkle => '🎲 샘플 견적 추가';

  @override
  String get str3Gun => '3일';

  @override
  String get hikayeDallanmaHaritasi => '스토리 분기 지도';

  @override
  String get enCokOkunan10 => '가장 많이 읽힌 기사 상위 10개';

  @override
  String get yazarVeyaKullaniciAra => '작성자 또는 사용자 검색...';

  @override
  String get buyuMaceraOkulVe => '마법, 모험, 학교 및 몰입형 우주';

  @override
  String get ornCodex32Buyuk => '예: Codex 3.2 주요 업데이트!';

  @override
  String get yeniBolumOlusturVe => '새 파티션 생성 및 마운트';

  @override
  String get otomatikTaslakOlusturur => '초안을 자동으로 생성합니다.';

  @override
  String get yorumunuzuYazin => '의견을 적어주세요...';

  @override
  String get lutfenBirHikayeSecin => '스토리를 선택해주세요.';

  @override
  String get ucretliHikayeOlarakYayinlayin => '유료 스토리로 게시';

  @override
  String get degistir => '변경';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ 언어[selectedLanguage]로 사용자 수를 계산하기 위해 알림이 전송되었습니다!';

  @override
  String get oynatilacakDosyaBulunamadi => '재생할 파일을 찾을 수 없습니다.';

  @override
  String get yoneticiPaneliniAc => '관리자 패널 열기';

  @override
  String get siralama => '정렬 기준';

  @override
  String get henuzMesajinizYok => '아직 메시지가 없습니다.';

  @override
  String get str10801620Onerilir => '1080×1620 권장';

  @override
  String get okumaHizi => '읽기 속도';

  @override
  String get lutfenEnAzBir => '제목과 공지사항 텍스트를 하나 이상의 언어로 작성해 주세요.';

  @override
  String get yonlendirmeLinkiUrlTum => '추천 링크(URL - 모든 언어에 공통)';

  @override
  String get str14Gun2Hafta => '14일(2주)';

  @override
  String get str10Bolum => '10화';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => '아직 성별 데이터가 없습니다.';

  @override
  String get platformKurallariKullanimKosullari =>
      '플랫폼 규칙, 이용 약관 및 개인 정보 보호 정책.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      '스토리와 댓글에 표시되는 원형 아바타입니다.';

  @override
  String get sehirDagilimi => '🏙️ 도시 분포';

  @override
  String get tumKullanicilaraBildirimGonderir => '모든 사용자에게 알림을 보냅니다.';

  @override
  String get tumHayaletVerileriSiler => '모든 고스트 데이터를 삭제하고 카운터를 실제 데이터와 동기화합니다.';

  @override
  String get altin => '금';

  @override
  String get enCokBegenilen => '가장 좋아하는 것';

  @override
  String get magazaUrunId => '스토어 제품 ID';

  @override
  String get enFazla2Secenek => '최대 2개 옵션';

  @override
  String get kisaBirAltNot => '간단한 각주나 맥락을 추가할 수 있습니다.';

  @override
  String get kapakResmiSec => '표지 이미지 선택';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni => '사용자에게 표시되는 공지 텍스트...';

  @override
  String get buBolumuSilmekIstediginize => '이 섹션을 삭제하시겠습니까? 이 작업은 취소할 수 없습니다.';

  @override
  String get nasilYapilir => '어떻게?';

  @override
  String get dileOzelBildirim => '언어별 고지 사항';

  @override
  String get fotografYuklenemediE => '사진을 로드하지 못했습니다: e';

  @override
  String get yeniBolumOlusturulduVe => '새 섹션이 생성되고 연결됨: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis => '아직 채널로 전송된 메시지가 없습니다.';

  @override
  String get ozelBirArkaPlan => '사용자 정의 배경 사진을 업로드하거나 색상 그라데이션을 사용자 정의하세요.';

  @override
  String get yeniDuyuru => '새로운 발표';

  @override
  String get str90Gun3Ay => '90일(3개월)';

  @override
  String get duyuruSilindi => '공지가 삭제되었습니다.';

  @override
  String get hataSnapshoterror => '오류: snapshot.error';

  @override
  String get yorumGonderilemedi => '댓글을 보낼 수 없습니다.';

  @override
  String get duyuruyuSil => '공지사항 삭제';

  @override
  String get buHikayeyeIlkYorumu => '이 이야기에 가장 먼저 댓글을 달아주세요!';

  @override
  String get ilkBolumuYaz => '첫 번째 장을 쓰세요';

  @override
  String get gelismisDuzenleyici => '고급 편집자';

  @override
  String get bildirimIcerigi => '알림 내용';

  @override
  String get bolumBasligi => '섹션 제목...';

  @override
  String get buHikayeninTelifHaklari => '이 이야기의 저작권은 저에게 있습니다.';

  @override
  String get coinMiktari1 => '코인의 양';

  @override
  String get sesEslemeleriKaydedildi => '음성 매치가 녹음되었습니다!';

  @override
  String get str3YazarNotuAciklama => '3. 저자의 메모/설명(선택)';

  @override
  String get kirpBaslangic => '트림 시작';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      '작품으로 돈을 벌고, 작가 지위를 높이고, 이벤트에 참여해보세요.';

  @override
  String get enCokOkunan => '가장 많이 읽은 것';

  @override
  String get cokDilliPopupDuyuru => '✅ 다국어 팝업 공지가 성공적으로 게시되었습니다!';

  @override
  String get sesliOkumaTts => '소리내어 읽기(TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE(통화 기호)';

  @override
  String get onizleTest => '미리보기(테스트)';

  @override
  String get ceviriHatasiE => '번역 오류: e';

  @override
  String get hataE => '오류: 전자';

  @override
  String get sesDosyasiSecilirkenHata => '오디오 파일 선택 오류: e';

  @override
  String get konumAlinamadiE => '위치를 가져오지 못했습니다: e';

  @override
  String get kayitSirasiVerileriniOnarir => '저장 시퀀스 데이터를 복구합니다.';

  @override
  String get tumKullanicilaraBasariylaIletildi => '✅ 모든 사용자에게 성공적으로 전달되었습니다.';

  @override
  String get anaSayfayaDon => '홈 페이지로 돌아가기';

  @override
  String get yeniSohbetBaslat => '새 채팅 시작';

  @override
  String get satis => '판매';

  @override
  String get vazgec => '취소';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      '독자의 관심을 끌 수 있는 강력한 문장이나 인용문을 작성하세요.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      '광고 없는 경험, 독점 에피소드 등을 즐기려면 업그레이드하세요.';

  @override
  String get koleksiyonAdi => '컬렉션 이름...';

  @override
  String get yeniYorum => '새 댓글';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      '귀하의 이야기는 독자들에게 공개됩니다. 계속하시겠습니까?';

  @override
  String get kucult => '감소시키다';

  @override
  String get sistemOnarildiResult => '✅ 시스템 복구됨: 결과[';

  @override
  String get topluSistemMesaji => '대량 시스템 메시지';

  @override
  String get str365Gun1Yil => '365일(1년)';

  @override
  String get burasiHenuzBaglanmadi => '이 장소는 아직 연결되지 않았습니다!';

  @override
  String get dileOzelTopluBildirim => '언어별 일괄 알림';

  @override
  String get mesajIcerigi => '메시지 내용';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      '성우진의 직접 들을 수 있는 에피소드';

  @override
  String get ayarlarYakindaEklenecek => '설정이 곧 추가될 예정입니다.';

  @override
  String get simdiYukselt => '지금 업그레이드하세요';

  @override
  String get yorumBegenisi => '댓글 좋아요';

  @override
  String get oynatmaHatasiE => '재생 오류: e';

  @override
  String get gorselAfisUrlIstege => '이미지/배너 URL(선택 - 공통)';

  @override
  String get hemenBaslayalim => '지금 시작해 보세요!';

  @override
  String get gecersizGorselUrl => '⚠️ 잘못된 이미지 URL';

  @override
  String get ileri => '다음';

  @override
  String get gumus => '은';

  @override
  String get yazarlar => '저자';

  @override
  String get siteyeDon => '사이트로 돌아가기';

  @override
  String get destekYaniti => '지원 대응';

  @override
  String get kesifAkisindaAlintiPaylasin => '디스커버리 피드에서 인용문을 공유하세요';

  @override
  String get str1HikayeBaglantisiIstege => '1. 스토리 링크 (선택)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥연속일 연속 • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => '매월 자동 갱신';

  @override
  String get ornIncele => '예: 검토';

  @override
  String get yetiskinIcerik18 => '성인용 콘텐츠(18세 이상)';

  @override
  String get yorumunuzGonderildi => '귀하의 의견이 전송되었습니다!';

  @override
  String get baskaBirHikayedenIlham => '또 다른 이야기에서 영감을 받아';

  @override
  String get baslikVeIcerikBos => '제목과 내용은 비워둘 수 없습니다!';

  @override
  String get lutfenOnceBirDilde => '제목과 메시지를 한 언어로 먼저 작성하신 후 자동 번역해 주세요.';

  @override
  String get herkeseGonder => '모두에게 보내기';

  @override
  String get kapakFotografi => '표지 사진';

  @override
  String get cikar => '제거';

  @override
  String get henuzYasVerisiBulunmuyor => '아직 연령 데이터가 없습니다.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      '제목(kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => '인용문이나 티저 텍스트를 입력하세요.';

  @override
  String get mesajiniz => '귀하의 메시지...';

  @override
  String get hataOlustuE => '오류가 발생했습니다: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 알림을 보내는 중입니다...';

  @override
  String get yalnizcaCodex => '코덱스만 해당';

  @override
  String get toplulugunEnCokOkudugu => '커뮤니티에서 가장 많이 읽고 이야기되는 이야기';

  @override
  String get ortakliktanCikar => '파트너십 종료';

  @override
  String get bolumKaydedildi => '녹화된 에피소드';

  @override
  String get sistemYonetimiModerasyonFinans =>
      '시스템 관리, 조정, 재무 및 쇼케이스 도구에 액세스하세요.';

  @override
  String get alintilandi => '인용됨';

  @override
  String get dahaFazlaGor => '자세히 보기';

  @override
  String get sihirbazlaBaslaGiris2 => '마법사로 시작(인트로 + 2엔딩)';

  @override
  String get str1Gun => '1일';

  @override
  String get gorselGonder => '이미지 보내기';

  @override
  String get bekleyenAbonelikBasvurusuYok => '보류 중인 구독 신청이 없습니다.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ 오디오 스토리 및 내러티브';

  @override
  String get bolumSilindi => '섹션이 삭제되었습니다.';

  @override
  String get ornHarikaHaber => '예: 좋은 소식이에요! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      '당신의 이야기를 자세히 설명하고 전 세계와 공유하세요';

  @override
  String get hikayeleriniKesfetYazVe => '당신의 이야기를 발견하고, 쓰고, 공유하세요.';

  @override
  String get hikayeyiGoruntule => '스토리 보기';

  @override
  String get bildirimBasligi => '알림 제목';

  @override
  String get ornYeniBolumYayinlandi => '예: 새 에피소드가 공개되었습니다. 지금 읽어보세요! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => '지역사회의 새로운 빛나는 작가들';

  @override
  String get silinecek => '삭제됩니다';

  @override
  String get buPaneleErismekIcin => '이 패널에 액세스하려면 로그인해야 합니다.';

  @override
  String get str2AlintiTeaserMetni => '2. 인용문 및 티저 텍스트';

  @override
  String get henuzAktifOkurVerisi => '아직 활성 리더 데이터가 없습니다.';

  @override
  String get tirnakIcineAl => '❝ 따옴표로 묶으세요.';

  @override
  String get ornBolum4 => '예: 4장';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ 다국어 공지사항 업데이트!';

  @override
  String get countKullaniciGuncellendiRepaired => '✅ 사용자 수 업데이트, 누락된 프로필 복구!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      '높은 점수를 받은 숨겨진 진주가 발견되기를 기다리고 있습니다';

  @override
  String get fiyat => '가격(\\)';

  @override
  String get kirpBitisSil => '트림 종료(삭제)';

  @override
  String get kapsamliSistemOnarimi => '종합적인 시스템 수리';

  @override
  String get romanVeyaOykuKurgusu => '소설이나 단편 소설 만들기';

  @override
  String get str4GorselDegradeTasarimi => '4. 시각적 & 그라데이션 디자인';

  @override
  String get henuzBolumEklenmemis => '아직 추가된 챕터가 없습니다.';

  @override
  String get lutfenBirAlintiVeya1 => '인용문이나 광고문을 작성해 주세요.';

  @override
  String get teaserPaylas => '티저 공유';

  @override
  String get monetizationAndResponsibilities => '돈 벌기, 구매, 책임';

  @override
  String get voiceMappingsSaved => '음성 매치가 녹음되었습니다!';

  @override
  String get storyLinkOptional => '1. 스토리 링크 (선택)';

  @override
  String get quoteTeaserTextTitle => '2. 인용문 및 티저 텍스트';

  @override
  String get writeCatchySentenceOrQuote =>
      '독자의 관심을 끌 수 있는 강력한 문장이나 인용문을 작성하세요.';

  @override
  String get authorNoteOptional => '3. 저자의 메모/설명(선택)';

  @override
  String get addShortNoteOrContext => '간단한 각주나 맥락을 추가할 수 있습니다.';

  @override
  String get imageAndGradientDesign => '4. 시각적 & 그라데이션 디자인';

  @override
  String get uploadCustomBackgroundOrGradients =>
      '사용자 정의 배경 사진을 업로드하거나 색상 그라데이션을 사용자 정의하세요.';

  @override
  String get copyrightBelongsToMe => '이 이야기의 저작권은 저에게 있습니다.';

  @override
  String get matureContent18 => '성인용 콘텐츠(18세 이상)';

  @override
  String get storyContainsMatureContent => '이 이야기에는 성인용 콘텐츠가 포함되어 있습니다.';

  @override
  String get exclusiveSeriesOnlyOnCodex => '코덱스에서만 읽을 수 있는 독점 시리즈';

  @override
  String get mostReadAndDiscussedStories => '커뮤니티에서 가장 많이 읽고 이야기되는 이야기';

  @override
  String get top10ReadStories => '가장 많이 읽힌 기사 상위 10개';

  @override
  String get audioStoriesAndNarrations => '🎙️ 오디오 스토리 및 내러티브';

  @override
  String get episodesNarratedByMasters => '성우진의 직접 들을 수 있는 에피소드';

  @override
  String get magicAdventureSchoolUniverses => '마법, 모험, 학교 및 몰입형 우주';

  @override
  String get newShiningAuthorsOfCommunity => '지역사회의 새로운 빛나는 작가들';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      '높은 점수를 받은 숨겨진 진주가 발견되기를 기다리고 있습니다';

  @override
  String get manageAccountSecurityPreferences => '계정 보안 및 사용자 기본 설정을 관리하세요.';

  @override
  String get earnFromWorksAndJoinEvents =>
      '작품으로 돈을 벌고, 작가 지위를 높이고, 이벤트에 참여해보세요.';

  @override
  String get platformRulesTermsPrivacy => '플랫폼 규칙, 이용 약관 및 개인 정보 보호 정책.';

  @override
  String get accessAdminToolsAndFinance => '시스템 관리, 조정, 재무 및 쇼케이스 도구에 액세스하세요.';

  @override
  String get startNewStory => '새로운 이야기를 시작하세요';

  @override
  String get createNovelOrStoryPlot => '소설이나 단편 소설 만들기';

  @override
  String get shareQuoteInExploreFeed => '디스커버리 피드에서 인용문을 공유하세요';

  @override
  String get supportReply => '지원 대응';

  @override
  String get invalidImageUrlWarning => '⚠️ 잘못된 이미지 URL';

  @override
  String get incomeHeader => '소득';

  @override
  String get expenseHeader => '간다';

  @override
  String get salesHeader => '판매';

  @override
  String get bulkSystemMessage => '대량 시스템 메시지';

  @override
  String get sendsNotificationToAllUsers => '모든 사용자에게 알림을 보냅니다.';

  @override
  String get languageSpecificBulkNotification => '언어별 일괄 알림';

  @override
  String get sendsDecoratedNotificationsByLang =>
      '사용자의 기기 언어에 따라 이모티콘 꽃 알림을 보냅니다.';

  @override
  String get updateRankings => '순위 업데이트';

  @override
  String get repairsRecordOrderData => '저장 시퀀스 데이터를 복구합니다.';

  @override
  String get comprehensiveSystemRepair => '종합적인 시스템 수리';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      '모든 고스트 데이터를 삭제하고 카운터를 실제 데이터와 동기화합니다.';

  @override
  String get coverPhotoLabel => '표지 사진';

  @override
  String get coverPhotoDesc => '프로필 상단에 표시되는 큰 이미지입니다. 권장: 1500x500px';

  @override
  String get profilePhotoLabel => '프로필 사진';

  @override
  String get profilePhotoDesc => '스토리와 댓글에 표시되는 원형 아바타입니다.';

  @override
  String get silverTier => '은';

  @override
  String get goldTier => '금';

  @override
  String get payAction => '지불';

  @override
  String get deleteStoryPermanentlyDesc =>
      '이 작업은 취소할 수 없습니다. 귀하의 스토리, 해당 장 및 캐릭터가 완전히 삭제됩니다.';

  @override
  String get sendAction => '보내기';

  @override
  String get quotedLabel => '인용됨';

  @override
  String get likesLabel => '같은';

  @override
  String get commentLikesLabel => '댓글 좋아요';

  @override
  String get newReplyLabel => '새 답변';

  @override
  String get chaptersHeader => '섹션';

  @override
  String get appearanceHeader => '보기';

  @override
  String get libraryNav => '도서관';

  @override
  String get evetOkumaEkraninda => '예! 독서 화면에서';

  @override
  String get epikDunyalar => '에픽 월드';

  @override
  String get kaldiginYerdenDevamEt => '중단한 부분부터 계속';

  @override
  String get zamanBirYanilsamaydiBiz =>
      '시간은 환상이었습니다. 우리는 그 환상 속에 길을 잃은 두 영혼이었습니다.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      '가격 설정을 편집하려면 먼저 작성자 포털에서 유료 원본 작품을 게시해야 합니다.';

  @override
  String get danAlmakGerekebilirVeya =>
      'MainScreen에서 가져오거나 간단하게 MainScreen을 가져와야 할 수도 있습니다.';

  @override
  String get sifremiUnuttum => '내 비밀번호를 잊으셨나요?';

  @override
  String get kalbimeDanisirim => '마음으로 상담해요';

  @override
  String get hikayeDunyasiBirHikayenin =>
      '스토리 월드는 스토리의 세계를 자세히 설명할 수 있는 특별 섹션입니다. 여기에는 3개의 탭이 있습니다.\\n\\n• 캐릭터: 스토리 속 캐릭터의 프로필, 특성, 관계\\n• 세계 및 사전: 스토리와 관련된 용어, 장소, 개념\\n• 타임라인: 스토리 내 사건의 연대순 순서\\n\\n스토리 세부정보 페이지.';

  @override
  String get tartismaCodex => '토론 – Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount 장';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return '저작권 배지 오류: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => '성능 지표';

  @override
  String get hikayeDiliniSecin => '스토리 언어 선택';

  @override
  String get maceraVeKesif => '모험과 탐험';

  @override
  String get baglanmadi => '연결되지 않았습니다!';

  @override
  String get islemIptalEdildi => '거래가 취소되었습니다.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play 스토어 보안 결제';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs 등록된 사용자';
  }

  @override
  String get bitisZamaniBaslangictanIleri => '종료 시간은 시작 시간보다 빨라야 합니다!';

  @override
  String get kuslar => '새들';

  @override
  String get ispanya => '스페인';

  @override
  String get ctrOrani => '클릭률(CTR)';

  @override
  String get premium => '프리미엄\\';

  @override
  String get hizliGecildi => '빨랐다';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost 코인으로 잠금 해제';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return '추가됨: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return '백그라운드 메시지 처리기 오류: $e';
  }

  @override
  String get topluAlimIndirimiTum => '대량구매 할인(도서 전체)';

  @override
  String get aytugCan => '아이투그 캔';

  @override
  String get empatiVeSefkat => '공감과 연민';

  @override
  String get yetersizBakiyeVeyaBir => '자금이 부족하거나 오류가 발생했습니다.';

  @override
  String get buBolumuSadeceAbonelerinize => '구독자만을 위해 이 섹션을 만드세요.';

  @override
  String get codexCoinPackage => '코덱스 코인 패키지';

  @override
  String get muzikZatenCaliyor => '음악이 이미 재생되고 있습니다.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper 디버그: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => '판매 보고서';

  @override
  String get subscriptionpricecoins => '구독PriceCoins';

  @override
  String get goToProfileSettings =>
      '프로필 > 설정 > 언어로 이동하여 터키어, 영어 및 기타 지원되는 언어 간에 전환하세요.';

  @override
  String get hakkimizda => '회사 소개';

  @override
  String get kategori => '카테고리';

  @override
  String get guvendigimInsanlaraSorarim => '나는 내가 신뢰하는 사람들에게 묻는다.';

  @override
  String get kalpCarpintisi => '심장 두근거림';

  @override
  String get sistemTemaAyarlari => '시스템 및 테마 설정';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x 속도';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee 코인';
  }

  @override
  String get butonuylaErisebilirsiniz => '버튼으로 접속하실 수 있습니다.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      '받은 편지함에 이메일이 보이지 않으면 **스팸** 폴더를 확인해 보세요.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg 전';
  }

  @override
  String get savastaHangiSilahiSecersin => '전투에서 어떤 무기를 선택하시겠습니까?';

  @override
  String get insanSesiniOnPlana => '인간의 목소리를 전면에 내세우다';

  @override
  String get ilkHikayeniziOlusturmakIcin => '첫 번째 이야기를 만들려면';

  @override
  String get aylikAbonelik => '월간 구독';

  @override
  String get gonderiniYenidenPaylasti => ']님이 게시물을 다시 공유했습니다.';

  @override
  String get elaraYilmaz => '엘라라 일마즈';

  @override
  String populerAkisHatasiE(Object e) {
    return '인기 스트림 오류: $e';
  }

  @override
  String get istatistiklerPerformans => '통계 및 성과';

  @override
  String get butonunuKullanin => '버튼을 사용하세요.';

  @override
  String get morRuya => '퍼플 드림';

  @override
  String get ruyalarindaNeGorursun => '꿈에서 무엇을 보나요?';

  @override
  String get liderBenYonetirim => '리더 - 내가 리드한다';

  @override
  String get studyoYankisi => '스튜디오 에코';

  @override
  String get yazarinMelekYatirimcisiOl => '작가의 엔젤 투자자가 되어보세요';

  @override
  String get str45CodexCoinsCredited => '매월 45개의 Codex 코인이 귀하의 계정에 자동으로 적립됩니다.';

  @override
  String get ustCubuktakiZilIkonundan =>
      '상단 표시줄에 있는 벨 아이콘을 통해 알림에 액세스할 수 있습니다. 새로운 팔로워, 에피소드 좋아요, 댓글, 매치 등의 이벤트에 대한 알림을 받게 됩니다.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      '형식 중 하나를 선택하여 챕터 작성을 시작하세요. 고급 서식 있는 텍스트 편집기를 사용하여 텍스트 서식을 지정할 수 있습니다.';

  @override
  String get baskalariniKorumayaCalisirim => '나는 다른 사람을 보호하려고 노력한다';

  @override
  String get hikayeninBuKisminiHenuz => '아직 이 부분의 이야기를 쓰지 않으셨습니다...';

  @override
  String get digerBelirtilmemis => '기타 / 불특정';

  @override
  String get hikayeTamamlandiMi => '이야기가 완성되었나요?';

  @override
  String errorFetchingProfileE(Object e) {
    return '프로필을 가져오는 중 오류 발생: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      '프로필 > 설정 > 계정 관리에서 계정을 영구적으로 삭제할 수 있습니다. 삭제를 위해서는 비밀번호 확인이 필요합니다. 이 작업은 되돌릴 수 없으며 모든 스토리, 댓글, 데이터가 영구적으로 삭제됩니다.';

  @override
  String get abonelikBasarili => '구독이 성공했습니다!';

  @override
  String get esi => '아내';

  @override
  String get sirlar => '비밀';

  @override
  String get enKaliteliGorunumIcin =>
      '최상의 품질로 보려면 크기가 1080x1080px 이상인 1:1 비율(정사각형)의 이미지를 선택하는 것이 좋습니다.';

  @override
  String get rusca => '🇷🇺 러시아어(Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => '간략한 설명(시놉시스/광고문)';

  @override
  String get kalkisaSonOnSaniye =>
      '이륙까지 10초 남았습니다. 나는 세상이 아래 작은 파란 점이 될 때까지 뒤돌아보지 않았습니다. 우리는 살아있는 마지막 사람들이었습니다.';

  @override
  String get ogle => '정오';

  @override
  String get eserUcretlendirmesi => '작업 가격';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays일';
  }

  @override
  String get birYereBaglanmadiSecmek => '어디에도 연결되지 않음(탭하여 선택)';

  @override
  String get hikayeninMelekYatirimcilariPatron => '이야기의 엔젤 투자자(보스 월)';

  @override
  String get yonetimPaneli => '관리 패널';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      '인증메일이 다시 발송되었습니다. 받은 편지함을 확인하세요.';

  @override
  String get yeniProfilCercevenAktif => '새 프로필 프레임이 활성화되었습니다!';

  @override
  String get karanlikOrmanaDogruKossun => '어두운 숲을 향해 달려가게 해주세요';

  @override
  String get yasSiniri => '연령 제한';

  @override
  String get kategori1 => '카테고리 *';

  @override
  String get seftali => '🍑 복숭아';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$코인';
  }

  @override
  String get basarili => '성공하다';

  @override
  String get ispanyolcaEs => '스페인어(ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      '모든 광고가 제거되어 중단 없이 독서를 즐길 수 있습니다.';

  @override
  String get ortalamaOkunmaHikaye => '평균 읽기/스토리';

  @override
  String get derinSulardaGecenBir => '심해에서의 생존을 위한 투쟁.';

  @override
  String get cevrimici => ') • 온라인';

  @override
  String get gecmistenSil => '기록에서 삭제';

  @override
  String get sosyalMedyaBaglantilar => '소셜 미디어 및 링크';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle 게시되었습니다! 지금 읽기 시작하세요.';
  }

  @override
  String get userProfileSynced => '👤 사용자 프로필이 동기화되었습니다.';

  @override
  String get kapakResmi => '표지 이미지';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - 프로필 - Codex';
  }

  @override
  String get yazili => '쓰여진';

  @override
  String get tartismaKonusu => '토론 주제';

  @override
  String get googlePlayUzerinden => '구글 플레이를 통해';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position)에서 듣기:\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount 대량 할인';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return '단락.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => '스토리 제목';

  @override
  String get hizSpeed => '속도';

  @override
  String get yeniMesajYaz => '새 메시지 작성';

  @override
  String get yildizTozuGunlukleri => '스타더스트 연대기';

  @override
  String get affederimHerkesHataYapar => '미안해 누구나 실수는 해';

  @override
  String get topluBildirimGonder => '대량 알림 보내기';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => '신비한 섬: 첫 번째 단계';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => '알림 권한이 부여되었습니다!';

  @override
  String get magarayaSaklan => '동굴에 숨어';

  @override
  String get arabic1 => '아랍어';

  @override
  String get kitapOkurArastirmaYaparim => '책을 읽고 연구도 해요.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice 코인 / 챕터';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) 조회수';
  }

  @override
  String get earnedcoins => '획득코인';

  @override
  String get birHikayeninDetaySayfasinda => '스토리 상세 페이지에서';

  @override
  String get arkadaslarimlaVakitGeciririm => '나는 친구들과 시간을 보낸다';

  @override
  String get geriBildirimlerIletisim => '피드백 및 연락처';

  @override
  String get aylikAbonelikUcretiCodex => '월간 구독료(Codex 코인):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return '대량 알림 삭제 오류(일부는 이미 삭제되었을 수 있음): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      '버튼을 클릭하면 새로운 스토리를 만들 수 있습니다. 스토리에 제목, 표지 이미지, 카테고리, 태그, 캐릭터 정보를 추가하세요. 그런 다음';

  @override
  String get satinAlmalarGeriYukleniyor => '구매 복원 중...';

  @override
  String get bolumlerHalinde => '섹션에서';

  @override
  String get okumaEkranininAltKismindaki =>
      '읽기 화면 하단의 댓글 아이콘을 클릭하면 해당 에피소드에 댓글을 달 수 있습니다. 텍스트에서 단락을 선택하고 해당 섹션에 직접 인라인 주석을 남길 수도 있습니다.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ 사용자 프로필 동기화 오류: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return '자동 동기화 통계 오류: $e';
  }

  @override
  String get haftalikLiderlikTablosu => '주간 리더보드';

  @override
  String get toplamBegeni => '총 좋아요';

  @override
  String get okuyucuSeviyeGruplariRpg => '독자 수준 그룹(RPG)';

  @override
  String get ingilizceEn => '영어(EN)';

  @override
  String get dunyayiDegistirenBirBulusla => '세상을 바꾼 발명품으로';

  @override
  String get mutluDonus => '행복한 귀환';

  @override
  String get terkSayisi => '탈락자 수';

  @override
  String get karanlikSular => '어두운 바다';

  @override
  String get studyoMikseri => '스튜디오 믹서';

  @override
  String get golgeSehir => '그림자 도시';

  @override
  String get hikayeBasariylaYayinlandi => '스토리가 성공적으로 게시되었습니다!';

  @override
  String get zirveOdakClimax => '서밋 포커스(CLIMAX)';

  @override
  String get okumayaHazirMisin => '읽을 준비가 되셨나요?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      '스토리를 작성하거나 편집할 수 있는 공동 저자를 추가하세요.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return '사용자 이름 변경이 제한됩니다. $days 후에는 새 이름을 선택할 수 있습니다.';
  }

  @override
  String get oldumSenHangiKaraktersin => '나는 ]가 되었습니다! 당신은 어떤 캐릭터인가요? #코덱스';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      '우주의 마지막 끝에 섰을 때 뒤돌아볼 것은 아무것도 남지 않았다.';

  @override
  String get kitaplar => '책';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 캐시된 사용자 프로필: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex 코인은 인앱 가상 화폐입니다. 다음과 같은 방법으로 수익을 얻을 수 있습니다.\\n\\n• 일일 로그인\\n• 스토리 읽기\\n• 댓글 달기\\n• 성과 배지 획득\\n• 리더보드에서 높은 순위\\n\\n코인 스토어도\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      '아이콘을 클릭하면 작성자에게 코인팁을 보낼 수 있습니다. 작가를 지원하는 좋은 방법입니다.';

  @override
  String get tumVerileriToplarim => '나는 모든 데이터를 수집한다';

  @override
  String get matchBenzerOkumaZevklerine =>
      '매치(Match)는 비슷한 독서 취향을 가진 다른 독자들과 매칭해 주는 소셜 기능입니다. Tinder와 유사한 스와이프 인터페이스를 사용하여 다른 사용자를 좋아하거나 전달할 수 있습니다. 상호 좋아요가 있으면 매칭이 되어 바로 채팅을 시작할 수 있습니다. 필터 설정을 통해 선호하는 장르와 언어 기준을 지정할 수 있습니다.';

  @override
  String get populer => '인기';

  @override
  String get dunya => '세계';

  @override
  String get henuzOkurKarariEklemediniznen =>
      '아직 독자 결정을 추가하지 않았습니다.\\n최대 2가지 방법을 추가할 수 있습니다.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer를 생성할 수 없습니다: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      '구독은 Google Play를 통해 관리됩니다. 만료일 최소 24시간 전에 취소하지 않으면 자동으로 갱신됩니다.';

  @override
  String get buyu => '마법';

  @override
  String get yuksekOnemliBildirimler => '높음 중요 알림';

  @override
  String get isimsiz => '제목 없음';

  @override
  String get belcika => '벨기에';

  @override
  String get ucretlendirmeBasariylaGuncellendi => '가격이 성공적으로 업데이트되었습니다! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink를 email gesendet으로 보내세요. Bitte überprüfen Sie Ihren Posteingang(및 Spam-Ordner) 및 Sie auf den Link를 클릭하세요.';

  @override
  String get degradeRengiSecin => '그라데이션 색상 선택';

  @override
  String get yazardanOzel => '📖 저자의 특집';

  @override
  String get ozelLinkUrlHttps => '사용자 정의 링크 URL(https://...)';

  @override
  String get etiketler => '태그';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ 시스템 복구됨: $result[';
  }

  @override
  String get hemenHareketeGecerim => '즉시 조치하겠습니다.';

  @override
  String hikayeAramaHatasiE(Object e) {
    return '스토리 검색 오류: $e';
  }

  @override
  String get bildirim => '알림';

  @override
  String get hayattaEnOnemliDegerin => '당신의 인생에서 가장 중요한 가치는 무엇입니까?';

  @override
  String get buBolumSadeceYazarin =>
      '이 섹션은 작성자의 구독자에게만 제공됩니다. 이 글을 읽으려면 작가를 구독해야 합니다.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] 댓글에 답글을 달았습니다: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      '읽기 화면에 있는 아이콘을 터치해 작성자에게 코인팁을 보낼 수 있습니다. 그것\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      '이메일이 아직 확인되지 않았습니다. 받은편지함의 링크를 클릭하세요.';

  @override
  String get engellediginizKullanicilariListeleyinVe => '차단한 사용자를 나열하고 관리합니다.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      '나는 그에게서 눈을 뗄 수 없었다. 비를 맞으며 우리 둘만 있었고 시간이 멈춘 것 같았습니다.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio는 오디오와 함께 스토리를 녹음할 수 있는 전문 도구입니다. 오디오를 녹음하고, 일시 중지하고, 마커를 추가하고, 속도를 조정하고, 녹음을 편집할 수 있습니다. 녹음된 소리를 스토리의 일부에 음성 내레이션으로 추가할 수 있습니다.';

  @override
  String get sifirlamaMailiGonderilemedi => '재설정 이메일을 보내지 못했습니다:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return '오류: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => '완료!';

  @override
  String get instagramKullaniciAdi => '인스타그램 사용자 이름';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar 이메일도 확인되었습니다.';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return '백그라운드에서 수신된 메시지: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici => '채팅 생성 오류: 사용자 데이터를 찾을 수 없습니다.';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- 생년월일=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return '오디오 플러그인을 찾을 수 없습니다: $e';
  }

  @override
  String get profildekiKanalAdi => '프로필의 채널 이름';

  @override
  String get yonet => '관리하다';

  @override
  String get yazarAdiVeyaKullanici => '작성자 이름 또는 사용자 이름을 입력하세요.';

  @override
  String get hikayeAyarlariMetaVerileri => '스토리 설정 및 메타데이터';

  @override
  String get toplulukGundemi => '커뮤니티 어젠다';

  @override
  String get userProfileSynced1 => '✅ 사용자 프로필이 동기화되었습니다';

  @override
  String munakasaAramaHatasiE(Object e) {
    return '인수 검색 오류: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi => '스토리가 완성되면 이 옵션을 켜세요.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => '신인';

  @override
  String get baslangicSecildiIlerletip => '시작이 선택되었습니다. 사전';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      '확인하시면 지정된 금액이 지갑에서 차감됩니다. 귀하의 지원은 저자에게 직접 전달됩니다!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      '음악 서비스를 사용할 수 없습니다. 건너뛰었습니다.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return '입력 파일을 찾을 수 없습니다: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar => '이미 채널이 있습니다. 채널은 하나만 만들 수 있습니다.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ 가장 활동적인 사용자 및 독서 시간';

  @override
  String get toplamBolum => '전체 섹션';

  @override
  String get emailAdresineBirDogrulama =>
      'email로 확인 링크를 보냈습니다. 받은편지함(및 스팸함)을 확인하고 링크를 클릭하세요.';

  @override
  String get isiHaritasi => '히트맵';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      '대화형 스토리에서는 독자가 자신의 선택에 따라 스토리의 진행 과정을 결정합니다.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      '작성자는 잠긴 섹션의 코인 수입 중 일부를 실제 화폐로 전환할 수 있습니다. 지갑 화면에서 총 수입, 세금 공제, 순 수입을 확인할 수 있습니다. 최소 금액에 도달하면 출금 요청을 생성할 수 있습니다.';

  @override
  String get favoriRepligimOldu => '제가 가장 좋아하는 라인이 되었어요';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return '공지사항 텍스트 ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice 코인';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      '수천 개의 독창적인 이야기를 읽고, 자신만의 세계를 쓰고, 대규모 독자 커뮤니티와 교류하세요.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutes분 전';
  }

  @override
  String errorUserProfileE(Object e) {
    return '사용자 프로필 오류: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk => '위험에 직면했을 때 당신의 첫 반응은 무엇입니까?';

  @override
  String get maincharacters => '주요인물';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ 도시 및 국가 분포';

  @override
  String get deniseFrancais => '데니스(프랑스)';

  @override
  String get istatistiklerSatislarParaCekme =>
      '통계, 판매, 출금 요청, 작성자 확인, 매장 및 시스템 설정을 포함한 모든 관리 도구에 액세스하세요.';

  @override
  String get kelimelerDiplomasiEnIyi => '말 - 외교는 최고의 무기이다';

  @override
  String get barisGetirenBirLider => '평화를 가져오는 리더로서';

  @override
  String get abonelikBasvurulari => '구독 신청';

  @override
  String get icerikBos => '내용이 비어있습니다...';

  @override
  String get silver => '실버';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => '금융 소득 파이프라인';

  @override
  String get emojiEkleHizliDokun => '이모티콘 추가(빠른 탭):';

  @override
  String get ortalamaBegeniHikaye => '평균 좋아요/스토리';

  @override
  String get murdum => '🌙 자두';

  @override
  String get epostamiDogruladim => '내 이메일을 확인했습니다';

  @override
  String get buEserUcretsizdirGelir =>
      '이 작품은 무료입니다. 수익 통계를 보시려면 설정 패널에서 상품 프리미엄/유료를 설정하셔야 합니다.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price 동전으로 모든 챕터를 잠금 해제하시겠습니까? (20% 할인!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen에서 사용자 카운터를 가져오지 못했습니다: $e';
  }

  @override
  String get inceleniyor => '검토중';

  @override
  String get premiumUyeliginizAktif => '귀하의 프리미엄 멤버십이 활성화되었습니다!';

  @override
  String get enPopuler => '가장 인기있는';

  @override
  String get ispremium => '프리미엄';

  @override
  String get bizeUlasin => '문의하기';

  @override
  String get sesiTakipEt => '목소리를 따라가다';

  @override
  String get startingCharacterSession => '🤖 캐릭터 세션을 시작합니다...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return '프로필 로드 오류: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      '인앱 메시지를 통해 다른 사용자와 일대일 채팅을 할 수 있습니다. 커뮤니티 채널에 가입하여 그룹 채팅에 참여할 수도 있습니다. 채널은 특정 주제를 중심으로 구성됩니다.';

  @override
  String get yeniKesifler => '✨ 새로운 발견';

  @override
  String get okumaAlaniGenisligi => '판독 영역 너비';

  @override
  String kesfetHatasiE(Object e) {
    return '발견 오류: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      '리더보드는 다양한 측정항목에 따라 저자 순위를 매깁니다.\\n\\n• 단어 수\\n• 작품 수\\n• 읽은 횟수\\n• 챕터 수\\n• 리뷰 점수\\n• 댓글 수\\n• 팔로어 수\\n\\n다른 측정항목을 선택하여 필터링할 수 있습니다. 상위 3명의 사용자가 특별하게 연단에 등장합니다.';

  @override
  String get bolumBasinaUcret => '에피소드당 가격';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays일 전';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Codex 코인으로 후원자가 되세요';
  }

  @override
  String get codexTarziYorumlar => '코덱스 스타일 설명';

  @override
  String get uyariDallananHikayelerYazmak =>
      '경고: 분기형 스토리를 작성하려면 진지한 집중과 계획이 필요합니다. 매우 어려운 종입니다. 숙련된 작가에게만 권장됩니다.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      '읽기 화면의 툴바에 있는 스피커 아이콘을 클릭하면 소리내어 읽기 모드를 켤 수 있습니다. 앱이 해당 섹션을 소리내어 읽어줍니다. 읽기 속도와 볼륨을 조절할 수 있습니다. 진행 상황은 자동으로 저장됩니다.';

  @override
  String get kategoriOlustur => '카테고리 생성';

  @override
  String get premiumexpirydate => '프리미엄만료일';

  @override
  String get premiumSubscriptionProductNot => '프리미엄 구독 제품을 찾을 수 없습니다';

  @override
  String get buOzellikSuAn => '이 기능은 현재 관리자에 의해 비활성화되었습니다.';

  @override
  String get premiumBenefits => '프리미엄 혜택';

  @override
  String get katiliSimdiAnladim => '이제 범인이 이해가 되네요';

  @override
  String get gemiSeniFarkEtti => '배가 당신을 알아차렸습니다! 가족과 집으로 무사히 재회하셨습니다.';

  @override
  String get onceki => '이전';

  @override
  String get satirAraligi => '줄 간격';

  @override
  String get str0Bolum => '] ?? 0 섹션';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      '버튼을 클릭하면 사용자 이름, 약력, 프로필 및 표지 사진을 업데이트할 수 있습니다.';

  @override
  String baslatmaHatasiE(Object e) {
    return '초기화 오류: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return '구매를 복원할 수 없습니다: $e';
  }

  @override
  String get guncellendi => '업데이트됨';

  @override
  String get ozetBlurb => '요약 / 소개글';

  @override
  String get henuzAktifVeyaKayitli => '아직 활성 또는 등록된 공지사항이 없습니다.';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI를 사용하면 스토리 캐릭터와 AI 기반 채팅을 할 수 있습니다. AI 모델은 귀하의 장치(Codex AI 2B)에서 직접 작동하며 인터넷이 필요하지 않으며 귀하의 데이터가 귀하의 장치를 떠나지 않습니다. 스토리 상세 페이지에서 캐릭터 채팅에 접속할 수 있습니다.';

  @override
  String get gencKizEdebiyati => '소녀문학';

  @override
  String get coinbalance => '코인밸런스';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return '오디오 섹션: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => '모두 보기 >';

  @override
  String get bilgiler => '정보';

  @override
  String get aksam => '저녁';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      '비밀번호 재설정 링크를 받으려면 이메일 주소를 입력하세요.';

  @override
  String bolumlerChapterslength(int count) {
    return '장($count.length)';
  }

  @override
  String get bilinmiyor => '알 수 없음';

  @override
  String get okuyucuKitleniziEtkilesimleriVe => '독자층, 상호작용, 스토리의 성장 차트를 살펴보세요.';

  @override
  String get kaydirarakHikayeKesfet => '스와이프하여 스토리를 찾아보세요';

  @override
  String get dil => '언어 *';

  @override
  String audioSetupHatasiE(Object e) {
    return '오디오 설정 오류: $e';
  }

  @override
  String get estetikOkumaTemalari => '미적인 독서 테마';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return ']가 자신의 게시물에 댓글을 달았습니다: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => '문학과 상상의 디지털 세계';

  @override
  String get vitrinIcerik => '쇼케이스 및 콘텐츠';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return '오디오 에피소드: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => '관리 메뉴';

  @override
  String get ozelKoleksiyonlar => '특별 컬렉션';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => '태그를 입력하고 Enter를 누르세요.';

  @override
  String badgeResetHatasiE(Object e) {
    return '배지 재설정 오류: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - 새로운 장!';
  }

  @override
  String get characterThoughts => '캐릭터의 생각';

  @override
  String get userprofilepic => '사용자프로필사진';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. 장';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName 토론 - Codex';
  }

  @override
  String get fiyatUsd => '가격 (\$ USD)';

  @override
  String get gunBatimi => '일몰';

  @override
  String get netKazanc => '순이익';

  @override
  String get onceAnalizEderim => '내가 먼저 분석한다';

  @override
  String get kapiCalma => '문 두드리는 소리';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      '모든 문이 닫히자 창문을 통해 별들이 빛나기 시작했습니다.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => '45세 이상';

  @override
  String get bakiyeniziTakipEdinVe => '잔액을 추적하고 결제 요청을 관리하세요.';

  @override
  String get kapagiDegistir => '커버 교체';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple 로그인 오류: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return '전체 프로필을 저장하는 중에 오류 발생: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [진단] ProfileCheckWrapper -> AuthScreen 반환 중';

  @override
  String get abonelereOzelAvantajlar => '구독자를 위한 특별한 이점:';

  @override
  String get cinsiyetDagilimi => '성별 분포';

  @override
  String get yorumlardaVeProfildeParlayan => '💎 댓글과 프로필에서 빛나는 특별한 보스 뱃지';

  @override
  String playerDisposeHatasiE(Object e) {
    return '플레이어 처리 오류: $e';
  }

  @override
  String get youCanCreateReading =>
      '프로필이나 탐색 섹션에서 읽기 목록을 만들 수 있습니다. 다른 사용자와 공유할 테마 컬렉션을 구축하세요(예:';

  @override
  String editorYuklemeHatasiE(Object e) {
    return '편집기 로드 오류: $e';
  }

  @override
  String get yazarStudyosu => '작가 스튜디오';

  @override
  String get verilerinizinNasilIslendigiHakkinda => '귀하의 데이터가 어떻게 처리되는지 알아보세요.';

  @override
  String get yoneticiPaneliCodex => '관리자 패널 - Codex';

  @override
  String get aliciBulunamadi => '구매자를 찾을 수 없습니다';

  @override
  String get buHikayeyiVeDiger => '이 이야기와 다른 장을 읽으려면 Codex 계정에 로그인하십시오.';

  @override
  String get hikayeSayfasindaki => '😘 스토리 페이지에서';

  @override
  String get epostaniziDogrulayin => '이메일을 확인하세요';

  @override
  String get yanitAlinamadi => '응답이 수신되지 않았습니다.';

  @override
  String paylasimHatasiE(Object e) {
    return '공유 오류: $e';
  }

  @override
  String get abonelikAyarlariniYonet => '구독 설정 관리';

  @override
  String bolumI1(Object i) {
    return '$i+1 섹션';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      '채팅 엔진을 시작하지 못했습니다. 애플리케이션을 닫았다가 다시 열어서 시도해 보세요.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper 디버그: 공급자Data=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex 프리미엄은 월간 구독으로 다음 혜택을 제공합니다.\\n\\n• 광고 없는 환경\\n• 매달 45 Codex 코인\\n• 프로필 및 댓글에 있는 특별 프리미엄 배지\\n\\n구독은 Google Play를 통해 관리됩니다.';

  @override
  String get emailDeVerificacoReenviado =>
      '이메일을 다시 확인하세요. Verifique sua caixa de entrada.';

  @override
  String get francais => '프랑스어';

  @override
  String get yetersizCodexCoinBakiyesi => '코덱스 코인 잔액이 부족합니다.';

  @override
  String get bolumdekiDigerOkurlar => '섹션의 다른 독자';

  @override
  String get kategorisiz => '분류되지 않음';

  @override
  String get yasGruplari => '연령층';

  @override
  String get monthlySubscriptionFeeCodex => '월간 구독료(Codex 코인):';

  @override
  String get isaret => '기호';

  @override
  String get parazitFiltresi => '노이즈 필터';

  @override
  String paragrafIndex1(int index) {
    return '문단 #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 균형 잡힌 흐름';

  @override
  String get okumaEkranindaBirMetin => '읽기 화면에서 텍스트를 길게 눌러 선택한 후';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      '스토리 세부정보 페이지에서 다운로드 버튼을 클릭하면 스토리를 기기에 저장할 수 있습니다. 다운로드한 스토리는 인터넷 연결 없이도 읽을 수 있습니다. 라이브러리 > 다운로드 탭에서 다운로드한 모든 스토리에 액세스할 수 있습니다.';

  @override
  String takipAkisiHatasiE(Object e) {
    return '팔로우 스트림 오류: $e';
  }

  @override
  String get durumuAnalizEdipNeden => '나는 상황을 분석하고 그 이유를 이해하려고 노력합니다.';

  @override
  String get ilkYorumuSenYaz => '가장 먼저 댓글을 달아주세요! ✨';

  @override
  String get erisimi => '접근하다';

  @override
  String get codexcoins => '코덱스코인';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return '인증 상태 확인 오류: $e';
  }

  @override
  String get eBasin => '를 누릅니다.';

  @override
  String get kaydetVeUygula => '저장하고 적용하세요';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount 댓글';
  }

  @override
  String get biyografiHakkimda => '약력 / 내 소개';

  @override
  String get kararlilikVeGuc => '결단력과 힘';

  @override
  String get hikayeyiErkenAsamadaDestekle => '초반 스토리를 지원하고 특별한 혜택을 받아보세요!';

  @override
  String get characteranalysis => '캐릭터분석';

  @override
  String get edebiEstetikYaziTipleri => '문학적이고 미학적인 글꼴';

  @override
  String paragraphsidxviews(Object idx) {
    return '단락.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1)분/사용자';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 스페인어(Español)';

  @override
  String get pasif => '패시브';

  @override
  String get studyodanCik => '스튜디오를 나가시겠습니까?';

  @override
  String get hedefKitleyiSecin => '타겟층을 선택하세요';

  @override
  String get yuzlesirimDogrudanKonusurum => '나는 맞서고, 직접적으로 말한다';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory($stories.length 결과)';
  }

  @override
  String get takipEdiliyor => '팔로우 중';

  @override
  String get premiumAvantajlari => '프리미엄 혜택';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      '우리가 표시한 장소를 터치하면 바로 글쓰기를 시작할 수 있습니다!';

  @override
  String get isminiSuAnGeri => '지금 당장 이름을 되찾으실 수 있습니다.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) 좋아요';
  }

  @override
  String get henuzYeniBirAktivite => '아직 새로운 활동이 없습니다.';

  @override
  String get str3544Yas => '35~44세';

  @override
  String get francais1 => '🇫🇷프랑세';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      '정기적으로 챕터를 게시하고 독자의 의견에 응답하면 스토리 발견률이 60% 증가합니다.';

  @override
  String get gecersizDugum => '잘못된 노드입니다!';

  @override
  String get okuyucuSayfasi => '리더 페이지';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ 캐시 ClearAll 오류: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetup완료';

  @override
  String get kategoriyiYenidenAdlandir => '카테고리 이름 바꾸기';

  @override
  String get dogrulamaEpostasiTekrarGonder => '확인 이메일 다시 보내기';

  @override
  String get authorispremium => '작성자IsPremium';

  @override
  String get llBeDirectedTo => '코인 스토어로 연결됩니다.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      '관리자 패널은 시스템 관리자만 사용할 수 있습니다. 이 페이지에 액세스할 수 있는 권한이 없습니다.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return '사용자 게시물을 가져오는 중 오류 발생: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365년 전';
  }

  @override
  String get paragraphindex => '단락 인덱스';

  @override
  String get yeniPaketEkle => '새 패키지 추가';

  @override
  String get coin => '코인';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      '이야기의 가장 인상적인 인용문과 오디오 예고편을 릴 형식으로 시청하고 들어보세요.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName 새 스토리를 게시했습니다: $storyTitle';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => '앙리(프랑스)';

  @override
  String get sistemYonetimDenetlemeIstasyonu => '시스템 관리 및 제어 스테이션';

  @override
  String get hikayeBulunamadi => '스토리를 찾을 수 없습니다.';

  @override
  String get italyancaIt => '이탈리아어(IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return '수익 팁: 전환율은 $conversionRate.toStringAsFixed(1)%입니다! 챕터 가격을 코인 5개에서 8개로 조정하여 순이익을 거의 60% 늘리는 것을 고려해 보세요.';
  }

  @override
  String get karakterAdiYazipEnter => '캐릭터 이름을 입력하고 Enter를 누르세요.';

  @override
  String get arapca => '🇸🇦 아랍어(العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return '$price 코인으로 모든 챕터를 잠금 해제하고 싶으신가요? (20% 할인!)';
  }

  @override
  String get yazarlikStudyosuCodex => '글쓰기 스튜디오 - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return '비밀번호를 생성할 수 없습니다: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice 코인 / 챕터';
  }

  @override
  String get bildirimlerCodex => '알림 - Codex';

  @override
  String get okumaModuTercihi => '읽기 모드 기본 설정';

  @override
  String get ilkBolumeTiklaVe => '첫 번째 장을 클릭하고 이야기를 시작하세요.';

  @override
  String get istatistik => '통계';

  @override
  String get suresiDoldu => '만료됨';

  @override
  String get epostaGonder => '이메일 보내기';

  @override
  String get newProfileFrameUnlocked => '새로운 프로필 프레임이 잠금 해제되었습니다!';

  @override
  String get coinMagazasiCodex => '동전 상점 - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length가 컬렉션에 추가되었습니다.';
  }

  @override
  String get sistemDuyurusu => '시스템 공지';

  @override
  String get hikayeOzeti => '스토리 요약';

  @override
  String get spirituel => '영적인';

  @override
  String get herAyHesabinizaOtomatik => '매월 45개의 Codex 코인이 귀하의 계정에 자동으로 추가됩니다.';

  @override
  String get henuzCody => '아직 코디';

  @override
  String get sagUstMenudekiCekmece => '오른쪽 상단 메뉴의 서랍 메뉴에서';

  @override
  String get oGeceSokakLambalari =>
      '그날 밤 가로등은 결코 꺼지지 않았습니다. 그러나 어둠은 그 어느 때보다 날카로웠다. 나는 무엇이 나를 기다리고 있는지 몰랐습니다 ...';

  @override
  String get ingilizceEnglish => '🇬🇧 영어';

  @override
  String get goToProfileSettings1 =>
      '프로필 > 설정 > 계정 관리로 이동하여 계정을 영구적으로 삭제하세요. 비밀번호 확인이 필요합니다. 이 작업은 취소할 수 없으며 모든 스토리, 댓글, 데이터가 영구적으로 삭제됩니다.';

  @override
  String get birDildeYazinTek => '한 가지 언어로 작성하면 한 번의 클릭으로 자동으로 모든 언어로 번역됩니다.';

  @override
  String get yourPremiumMembershipIs => '귀하의 프리미엄 멤버십이 활성화되었습니다!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [진단] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return '프로필 사진 선택 오류: $e';
  }

  @override
  String get editorunSeckileri => '에디터 추천';

  @override
  String get begeniOrani => '좋아요 비율';

  @override
  String get someChaptersInOriginal =>
      'Original 시리즈 스토리의 일부 챕터가 잠겨 있을 수 있습니다. 코인을 사용하여 잠금을 해제할 수 있습니다. 잠긴 챕터를 탭하면 필요한 코인 금액이 표시됩니다. 그렇지 않으면';

  @override
  String get kaderiniSec => '당신의 운명을 선택하세요';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return '알림 저장 오류: $e';
  }

  @override
  String get yazarBulunamadi => '작성자를 찾을 수 없습니다.';

  @override
  String get diplomatikBirSekildeCozum => '외교적으로 해결책을 찾겠다';

  @override
  String userProfileSyncError(Object e) {
    return '❌ 사용자 프로필 동기화 오류: $e';
  }

  @override
  String get hizliEmojiEkle => '빠른 이모티콘 추가:';

  @override
  String get latestversion => '최신버전';

  @override
  String get buKanalUygulamaIci => '이 채널은 인앱 알림을 위한 채널입니다.';

  @override
  String get kilicDogrudanVeGuclu => '검 — 직접적이고 강력함';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ 사용자 프로필 로드 중 오류 발생: $e';
  }

  @override
  String get suresiz => '무기한';

  @override
  String get duyurular => '공지사항';

  @override
  String get bilinmeyenYazar => '알 수 없는 작성자';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      '프로필 페이지나 탐색 섹션에서 읽기 목록을 만들 수 있습니다. 주제별 목록을 준비하고 이를 다른 사용자와 공유할 수 있습니다(예:';

  @override
  String get gizliSehir => '시크릿 시티';

  @override
  String get toUpdateYourUsername => '사용자 이름, 약력, 프로필 사진, 표지 이미지를 업데이트하려면';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount 코인';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      '나무에서 들려오는 이상한 소리가 당신을 겁나게 합니다. 당신은 무엇을 할 것인가?';

  @override
  String get kesfetCodex => '발견하다 - Codex';

  @override
  String get cevriliyor => '번역 중...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned 코인';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return '가격 ($currencySym)';
  }

  @override
  String get grossCoins => '총 동전';

  @override
  String get linkDeRedefinicoEnviado => 'email에 대한 재정의 링크입니다. 스팸인지 확인하세요.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => '사랑하는 사람과 함께하는 평화로운 삶';

  @override
  String get immersifKaydirma => '몰입형 변화';

  @override
  String get platformPayi30 => '플랫폼 점유율(30%)';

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
  String get issizSahil => '황량한 해안';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 종이';

  @override
  String get ozetHizliAksiyon => '요약 및 빠른 조치';

  @override
  String get profilEkraninizda => '프로필 화면에서';

  @override
  String get enCokBegeniAlan => '가장 좋아하는 작가';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => '대량 메시지';

  @override
  String get ask => '#사랑';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - 관리 - Codex';
  }

  @override
  String get silindi => ']!) (삭제됨)';

  @override
  String get etkilesim => '상호작용';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - 발견 - Codex';
  }

  @override
  String get matchprofile => '일치 프로필';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor => '게시된 스토리가 없습니다. 코디도 독립적으로';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      '버튼을 이용해 원하는 작가를 초대할 수 있습니다.';

  @override
  String get platformOzeti => '플랫폼 요약';

  @override
  String get sessizOkumaOdasiSilent => '침묵열람실(Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return '안녕하세요, 저는 $characterName. 이것은 내 목소리입니다.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      '프로필 > 설정 > 언어 섹션에서 터키어, 영어 또는 기타 지원되는 언어 간에 애플리케이션 언어를 변경할 수 있습니다.';

  @override
  String get kesifAkisi => '디스커버리 스트림';

  @override
  String get str14GunlukOkumaGrafigi => '14일 독서 차트';

  @override
  String get marsGunlukleri => '화성 연대기';

  @override
  String get ruscaRu => '러시아어(RU)';

  @override
  String get str2534Yas => '25~34세';

  @override
  String get sikSorulanSorular => '자주 묻는 질문';

  @override
  String get sicakKumlarVeUcsuz => '따뜻한 모래와 끝없는 바다... 수평선에 실루엣이 있습니다.';

  @override
  String get toplamOkunma => '총 읽기';

  @override
  String genderprofiledata(Object profileData) {
    return '- 성별=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      '저자를 구독하려면 Codex 모바일 애플리케이션을 통해 구독하세요.';

  @override
  String get tiktokKullaniciAdi => '틱톡 사용자 이름';

  @override
  String get kapali => '휴무';

  @override
  String get kapakResmiIcin169 =>
      '표지 이미지는 16:9 비율(와이드스크린)의 고해상도 이미지(예: 1920x1080px)를 선택하는 것을 권장합니다.';

  @override
  String get emelKadin => '에멜(여)';

  @override
  String get esyazar => '공동 저자';

  @override
  String get profilepic => '프로필사진';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen에서 사용자 카운터를 업데이트하지 못했습니다: $e';
  }

  @override
  String get onYourProfileScreen => '프로필 화면에서';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return '스트리밍 추천: %$completion%의 독자가 책을 끝까지 읽습니다. 첫 번째 챕터에서는 Cliffhanger(호기심 요소) 비율을 강화할 수 있습니다.';
  }

  @override
  String get yeniEklenenler => '새로 추가됨';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição를 확인하세요.';

  @override
  String get authorsCanConvertA =>
      '작성자는 잠긴 챕터에서 발생하는 코인 수익의 일부를 실제 화폐로 전환할 수 있습니다. 월렛 화면에서 총 수입, 세금 공제 및 순 수입을 확인할 수 있습니다. 최소 기준액에 도달하면 출금 요청을 제출할 수 있습니다.';

  @override
  String get enCokYorumAlan => '댓글이 가장 많은 작가';

  @override
  String get abonelik => '구독';

  @override
  String get tekrarGonderSecondss => '재전송(seconds초)';

  @override
  String get appleAppStoreGuvenli => 'Apple App Store 보안 결제(StoreKit)';

  @override
  String get cince => '🇨🇳 중국어(中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return '축하합니다! $widget.storyTitle의 공식 엔젤 투자자가 되셨습니다!';
  }

  @override
  String get okumakIcinGirisYapin => '읽으려면 로그인하세요';

  @override
  String get yayindanAl => '검색';

  @override
  String get oglu => '아들';

  @override
  String get stratejikOyunlarOynarim => '나는 전략적인 게임을 한다';

  @override
  String tokenHatasiE(Object e) {
    return '토큰 오류: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$코인';
  }

  @override
  String get herKarakterIcinFarkli =>
      '각 캐릭터마다 다른 목소리를 선택하세요. TTS 읽기 중에는 페어링된 음성으로 대화가 자동으로 읽혀집니다.';

  @override
  String get kizi => '딸';

  @override
  String get hazirDegradeTemalari => '준비된 그라디언트 테마';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length 단락';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return '라이브러리 작업 오류: $e';
  }

  @override
  String get ayarlarCodex => '설정 - Codex';

  @override
  String get eYukselterekNetGelirinizi => '증가하여 순이익을 60% 증가시킵니다.';

  @override
  String get telifSecin => '저작권 선택';

  @override
  String get anaKategori => '주요 카테고리';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 => '예: 새 에피소드 1주 먼저 이용권, 캐릭터 이름 지정 권한...';

  @override
  String kurCekmeHatasiE(Object e) {
    return '환율 출금 오류: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return '플랫폼 오류(음악): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: 15초 후 초기화 시간이 초과되었습니다.';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      '옵션을 사용하세요. 차단한 사용자는 설정 > 차단된 사용자에서 관리할 수 있습니다.';

  @override
  String get okunmaOrani => '읽기 속도';

  @override
  String get brutKazanc => '총 수익';

  @override
  String get amerikaBirlesikDevletleri => '미국';

  @override
  String get kullaniciAdinizi2Haftada =>
      '2주마다 사용자 이름을 변경할 수 있습니다. 2주 안에 이전 이름을 되찾을 수 있습니다.';

  @override
  String get cormorantGaramond => '가마우지 가라몬드';

  @override
  String bildirimServisiHatasiE(Object e) {
    return '알림 서비스 오류: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => '이메일이 확인되었습니다!';

  @override
  String get kufur2 => '욕설2';

  @override
  String get telifHakki => '저작권';

  @override
  String get konumSehir => '위치 / 도시';

  @override
  String get gorselYuklenemedi => '이미지를 로드하지 못했습니다.';

  @override
  String get henuzYayinlanmisVeyaKayitli => '아직 공개되거나 녹화된 에피소드가 없습니다.';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: 요구 사항 확인 실패 또는 시간 초과: $e';
  }

  @override
  String get tartismalarCodex => '토론 - Codex';

  @override
  String get yazarlikAraclari => '글쓰기 도구';

  @override
  String get kapi => '문';

  @override
  String get birArkadasinSeniHayal => '친구가 당신을 실망시켰습니다. 무엇을 하든?';

  @override
  String get okurunSecimineGoreVaracagi => '독자의 선택에 따라 2가지 다른 엔딩을 씁니다.';

  @override
  String get coinSales => '코인 및 판매';

  @override
  String get ucretsizEser => '무료 근무';

  @override
  String hataOlustuE1(Object e) {
    return '오류 발생: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => '나중에 다시 만나요! 👋';

  @override
  String get iletisim => '연락처';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return '사진 업로드 오류: $e';
  }

  @override
  String get telifHakkiLisansi => '저작권 라이센스';

  @override
  String get muzikBittiVeDurdu => '음악이 끝나고 멈췄습니다.';

  @override
  String get altMenudeki => '하위 메뉴에서';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'Hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'zum Zurücksetzen을 email gesendet로 연결하세요. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => '알 수 없는 사용자';

  @override
  String get seninleEtkilesimeGecti => '당신과 교류했습니다';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return '날짜: $formatDate(데이터[';
  }

  @override
  String get str1317Yas => '13~17세';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      '버튼을 클릭하면 스토리를 라이브러리에 추가할 수 있습니다. 라이브러리는 읽기 목록(저장한 스토리)과 다운로드(오프라인 읽기를 위해 다운로드한 스토리)의 두 부분으로 구성됩니다.';

  @override
  String get paraCekmeTalepleri => '출금 요청';

  @override
  String get silver1 => '실버';

  @override
  String get basliksiz => '제목 없음';

  @override
  String get enCokBegenilenler => '가장 좋아하는 것';

  @override
  String magazaHatasiResponseerror(Object response) {
    return '저장 오류: $response.error';
  }

  @override
  String get tanitimlar => '🎬 프로모션';

  @override
  String get ortakYazarAraEkle => '공동저자 검색 및 추가';

  @override
  String get yazarlikStudyosu => '글쓰기 스튜디오';

  @override
  String get durumuDiplomatikCozmeyeCalisirim => '외교적으로 해결하도록 노력하겠습니다.';

  @override
  String get ozelLinkBasligi => '사용자 정의 링크 제목';

  @override
  String get okuyucuReaksiyonlariDuygu => '독자 반응(감정)';

  @override
  String profileInitErrorE(Object e) {
    return '프로필 초기화 오류: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      '후원 절차를 완료할 수 없습니다. 자금이 부족할 수 있습니다.';

  @override
  String get hikayeyiYayinla => '스토리 게시';

  @override
  String durdurmaHatasiE(Object e) {
    return '중지 오류: $e';
  }

  @override
  String get yazarTavsiyesi => '저자 추천';

  @override
  String get henuzBirOrtakYazar => '아직 공동저자가 추가되지 않았습니다.';

  @override
  String get abonelikAppStoreUzerinden =>
      '구독은 App Store를 통해 관리됩니다. 만료일 최소 24시간 전에 취소하지 않으면 자동으로 갱신됩니다.';

  @override
  String get maraton => '마라톤';

  @override
  String get characterdescription => '캐릭터설명';

  @override
  String get karakterEskiSatoyaGirmeli =>
      '캐릭터는 옛성에 들어가야 할까요, 아니면 숲으로 탈출해야 할까요?';

  @override
  String get ilkMesajiGondererekSohbeti => '첫 번째 메시지를 보내 대화를 시작하세요!';

  @override
  String get uykudanOnceSurukleyiciGizem => '잠들기 전 몰입도 높은 미스터리 & 스릴러 스토리';

  @override
  String get yayinlananHikayeler => '게시된 스토리';

  @override
  String get newprofileimage => '새프로필이미지';

  @override
  String adimcurrentstep13(Object currentStep) {
    return '단계 $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      '옵션을 사용하세요. 귀하의 명언은 스토리 커버와 함께 세련된 비주얼로 제작되며, 소셜 미디어에 공유할 수 있습니다.';

  @override
  String get cokDilliDuyuruSistemi => '다국어 안내 시스템';

  @override
  String get okumaDeneyiminiziBirUst => '독서 경험을 한 단계 더 발전시키세요';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories 스토리 • $fmt(followers) 팔로워';
  }

  @override
  String get hizliAtlanan => '⚡ 빠른 건너뛰기';

  @override
  String get profilCodex => '프로필 - Codex';

  @override
  String get estetikOkumaTemalariPastel => '미적인 읽기 테마 및 파스텔 모드';

  @override
  String usernameprofiledata(Object profileData) {
    return '- 사용자 이름=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => '작업 가격 설정';

  @override
  String get askinBinbirTonu => '사랑의 천가지 그림자';

  @override
  String get fransizcaFr => '프랑스어(프랑스어)';

  @override
  String get kaldir => '제거';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => '프리미엄 제공자';

  @override
  String get secenekA => '옵션 A';

  @override
  String get incele => '검토';

  @override
  String get enviamosUmLinkDe =>
      'email에 대한 확인 링크를 보내주세요. Verifique sua caixa de entrada(e 파스타 드 스팸) e clique 링크가 없습니다.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      '토론은 커뮤니티 구성원이 이야기나 일반적인 주제에 대해 게시할 수 있는 포럼 영역입니다. 다른 사람의 게시물을 작성하고, 댓글을 달고, 좋아요를 누르고, 참여할 수 있습니다.';

  @override
  String get haftaninEnIyileri => '이번 주 최고';

  @override
  String get acikTema => '테마 열기';

  @override
  String get turkiye => '터키';

  @override
  String get sesli => '시끄러운';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      '갇혀 있는 줄 알았는데, 어느덧 고도화된 지하도시에 들어섰는데...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => '가장 활동적인 시간: 저녁';

  @override
  String get gezinmekIcinYonTuslari => '탐색하려면 화살표 키/스페이스바';

  @override
  String get narrationBasariylaYuklendi => '내레이션이 성공적으로 업로드되었습니다!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return '이미지 선택 오류: $e';
  }

  @override
  String get topluSistemMesaji1 => '대량 시스템 메시지';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return '단락.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => '시간여행';

  @override
  String configDinlemeHatasiE(Object e) {
    return '구성 수신 오류: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return '마커 추가됨: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [진단] ProfileCheckWrapper -> 로딩 스캐폴드 반환 중';

  @override
  String get kullaniciDilDagilimi => '🌐 사용자 언어 분포';

  @override
  String get hikayeninBirSonrakiBolumunde => '이야기의 다음 단계는 어떻게 되나요?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      '작가 구독 시스템에 가입하고 신청서를 제출하면 독자들의 지지를 받을 수 있습니다. 귀하의 신청서는 관리자의 검토를 받게 됩니다.';

  @override
  String get bagimsizCody => '독립 코디';

  @override
  String konumHatasiE(Object e) {
    return '위치 오류: $e';
  }

  @override
  String get isiHaritasiIcinHenuz => '아직 히트맵에 대해 게시된 섹션이 없습니다.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      '비밀번호 재설정 링크가 email로 전송되었습니다. 받은 편지함과 스팸 폴더를 확인하세요.';

  @override
  String get yazmayaDevamEtmekIcin => '계속 작성하려면 클릭하세요.';

  @override
  String get yorumunuBegendi => ' 귀하의 댓글이 마음에 들었습니다.';

  @override
  String get studyoAraclari => '스튜디오 도구';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin => '어둠이 다가오고 있으니 대비해야 합니다.';

  @override
  String get turkce => '🇹🇷 터키어';

  @override
  String get yeniKoleksiyonOlustur => '새 컬렉션 만들기';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      '축하합니다! 당신은 깊은 숲 속에서 잃어버린 보물을 찾아 부자가 되었습니다.';

  @override
  String get yazarAbonesi => '저자 구독자';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      '차단하려는 사용자의 프로필 페이지로 이동한 후 메뉴에서';

  @override
  String get ozelLinkUrl => '맞춤 링크 URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return '라이브러리 확인 오류: $e';
  }

  @override
  String get str1Bolum1 => '1부';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor => 'Firebase 초기화 실패 - 인증 건너뛰기';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] 님의 게시물을 인용했습니다: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => '중재자 - 모두가 행복하길 바랍니다';

  @override
  String get turkceAhmetemel => '터키어(아메트/에멜)';

  @override
  String get codexKullanimKosullariVe => '코덱스 이용약관 및 커뮤니티 가이드라인.';

  @override
  String get coinGelir => '코인 & 수입';

  @override
  String get devamEtmekIcinRecord => '계속하려면 녹음하세요.';

  @override
  String get hazirlaniyor => '준비 중...';

  @override
  String get moderasyonBasvuru => '조정 및 적용';

  @override
  String get codexAiLetsYou =>
      'Codex AI를 사용하면 인공 지능을 사용하여 스토리 캐릭터와 채팅할 수 있습니다. AI 모델(Codex AI 2B)은 전적으로 귀하의 기기에서 실행되며, 인터넷이 필요하지 않으며, 귀하의 데이터가 휴대전화 외부로 유출되지 않습니다. 스토리 상세 페이지에서 캐릭터 채팅에 접속하세요.';

  @override
  String get iniKesfet => '발견하다';

  @override
  String get platformIstatistikleri => '플랫폼 통계';

  @override
  String get charactername => '캐릭터이름';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      '귀하의 계정을 영구적으로 삭제하십시오. 이 작업은 취소할 수 없습니다.';

  @override
  String get sadeceAbonelerIcin => '구독자 전용';

  @override
  String get buyuBilgiGuctur => '마법 - 아는 것이 힘이다';

  @override
  String get originalSerisiHikayelerindeBazi =>
      '오리지널 시리즈 스토리의 일부 챕터가 잠겨 있을 수 있습니다. 코인을 사용하여 이 섹션을 열 수 있습니다. 잠긴 부분을 클릭하면 필요한 코인량이 표시됩니다. 자금이 충분하지 않은 경우 Coin Store\\를 방문하세요.';

  @override
  String get ilgiAlanlariTurler => '관심분야 및 장르';

  @override
  String get ozelAbonelikSistemiIle => '특별한 구독 시스템으로 수익 창출을 시작해 보세요.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Codex로 생성됨';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return '총 $sortedEntries.length 다른 언어';
  }

  @override
  String get firstappearance => '첫 번째외관';

  @override
  String get kalabaliklaraIlhamVerdigini => '군중에게 영감을 줌';

  @override
  String get toplamOkunma1 => '총 읽기';

  @override
  String get secenekEklenmemisYolKesik => '선택지가 추가되지 않음 (끊어진 경로)';

  @override
  String get oGeceSokakLambalari1 =>
      '그날 밤 가로등은 결코 꺼지지 않았습니다. 그러나 어둠은 그 어느 때보다 날카로웠다.';

  @override
  String get ask1 => '사랑';

  @override
  String get hikayenizeCarpiciBirIsim => '스토리에 눈에 띄는 이름을 지정하세요.';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName 위한 특별 메시지';
  }

  @override
  String get henuzBirBolumYok => '아직 챕터가 없습니다.';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => '메시지 - Codex';

  @override
  String get kullaniciAdiHandle => '사용자 이름(@handle)';

  @override
  String get appStoreUzerinden => '앱 스토어를 통해';

  @override
  String get anaKarakterler => '주요 캐릭터';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost 코인';
  }

  @override
  String get baslik => '제목 *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return '저자는 가장 많은 표를 얻은 옵션에 따라 다음 장을 작성합니다! ($poll.totalVotes표 투표)';
  }

  @override
  String get efektlerUygulaniyor => '효과가 적용됩니다...';

  @override
  String get muzikManuelOlarakDurduruldu => '음악이 수동으로 중지되었습니다.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      '독자의 관심을 끌 수 있는 간단한 설명을 작성하세요. 이것은 귀하의 이야기에 대한 쇼케이스 텍스트입니다...';

  @override
  String get hikayeTaslagaAlindi => '스토리 초안 작성';

  @override
  String hataEmessage(Object e) {
    return '오류: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(엔진 시동 실패)';

  @override
  String get icgudumeGuvenirim => '나는 내 직감을 믿는다.';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost 코인으로 잠금 해제';
  }

  @override
  String get kahramaninZihninden => '영웅의 마음에서';

  @override
  String get enCokOkunanlar => '가장 많이 읽은 책';

  @override
  String get birKullanici => '사용자';

  @override
  String get evetYazarOlarakBolumlerinize =>
      '예! 작성자는 챕터에 음성 메모를 추가할 수 있습니다. 독자는 장을 읽으면서 저자의 음성 메모를 들을 수 있습니다. 이 기능은 독자와 작가의 유대를 강화합니다.';

  @override
  String get fransizcaFrancais => '🇫🇷 프랑스어(프랑스어)';

  @override
  String configYuklemeHatasiE(Object e) {
    return '구성 로드 오류: $e';
  }

  @override
  String get populerYazarlar => '인기 작가';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      '새로운 소설을 쓰고, 장을 직접 작성하고, 독자층을 넓혀보세요.';

  @override
  String yorumHatasiE(Object e) {
    return '댓글 오류: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar => '뜨거운 사랑, 잊지 못할 만남, 강렬한 감정';

  @override
  String get premiumOnly => '프리미엄 전용';

  @override
  String get seniEnIyiTanimlayan => '당신을 가장 잘 정의하는 특징은 무엇입니까?';

  @override
  String get uyeliginizAktif => '귀하의 멤버십이 활성 상태입니다';

  @override
  String get cografiKonum => '지리적 위치';

  @override
  String get kararNoktasi => '결정 포인트';

  @override
  String get example1WeekEarly => '예: 챕터 1주 사전 이용권, 캐릭터 명명 권한...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      '왼쪽 패널을 사용하여 메시징을 시작하거나 새 대화를 엽니다.';

  @override
  String get editorunVitrini => '편집자의 쇼케이스';

  @override
  String get paylastiginBirSeyiBegendi => '당신이 공유한 항목에 좋아요를 표시했습니다.';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz => '이 사용자와 상호작용할 수 없습니다.';

  @override
  String get str0Coin => '] ?? 0 코인';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count 사용자(%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => '도움을 요청하다';

  @override
  String get buyuluKralliklarEjderhalarVe => '마법의 왕국, 용, 전설적인 여행';

  @override
  String get bolumBitirmeOrani => '학과 이수율';

  @override
  String get yetersiz => '부족함';

  @override
  String get alintiBegeni => '인용 / 좋아요';

  @override
  String get sonAktiviteler => '최신 활동';

  @override
  String get codexOrijinal => 'CODEX 오리지널';

  @override
  String get ingiltere => '영국';

  @override
  String get dogrulanmisYazarRozetiAlarak => '검증된 작성자 배지를 획득하여 신뢰성을 높이세요.';

  @override
  String get gunlukOkuma => '매일의 독서';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      '사용자를 앱으로 끌어들이기 위해 이모티콘과 함께 매력적인 알림을 보냅니다.';

  @override
  String get bolumSonunaOkuyucularinOy => '독자가 투표할 수 있는 섹션 끝에 설문조사를 추가하세요.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return '텍스트 추출 오류: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return '출력 오류: $e';
  }

  @override
  String get yasDagilimi => '🎂 연령 분포';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return '소득 팁: 전환율은 $conversionRate.toStringAsFixed(1)%입니다! 에피소드당 코인 비용: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return '프리미엄 상태 확인 실패: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 성별 분포';

  @override
  String get birKullanici1 => '사용자';

  @override
  String get henuzBirMesajlasmaGecmisi => '아직 메시지 기록이 없습니다.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM 리스너 오류: $e';
  }

  @override
  String get normalBolumUcreti => '일반 구간 수수료';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => '아직 스토리 설명이 추가되지 않았습니다.';

  @override
  String get sesNetlestirme => '음성 설명';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return '표지 이미지 선택 오류: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length 컬렉션에 추가';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name 보냈습니다!';
  }

  @override
  String get seviyeAtladin => '레벨이 올랐어요! 🎉';

  @override
  String get birGruptaHangiRolu => '그룹에서 어떤 역할을 하시나요?';

  @override
  String get finansMagaza => '금융 및 매장';

  @override
  String get sagUstMenudekiCekmece1 =>
      '오른쪽 상단 메뉴의 서랍 메뉴에서 테마 토글 스위치를 사용하여 야간 모드와 주간 모드 사이를 전환할 수 있습니다.';

  @override
  String get enCokTakipciliYazarlar => '가장 많이 팔로우하는 작가';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => '그는 자신의 역할을 선물했습니다!';

  @override
  String get firtinaHerSeyiYok => '폭풍은 모든 것을 파괴했습니다. 당신은 이제 이 섬의 새로운 통치자입니다...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Codex 앱에서 이 멋진 대화형 이야기를 읽어보세요: $storyTitle';
  }

  @override
  String get akisKayip => '흐름 및 손실';

  @override
  String trendGetirmeHatasiE(Object e) {
    return '트렌드 가져오기 오류: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => '아직 추가된 자기소개가 없습니다.';

  @override
  String get coinprice => '코인가격';

  @override
  String get sonYildizGemisi => '마지막 우주선';

  @override
  String get iyiBirBaslikVe =>
      '좋은 제목과 요약은 독자의 관심을 60% 더 끌어당깁니다. 짧고 매력적으로 작성하세요.';

  @override
  String get profileimg => '프로필이미지';

  @override
  String get ozgurluk => '자유';

  @override
  String get cikarsanizKaydinizSilinecekEmin => '탈퇴하시면 등록이 삭제됩니다. 확실합니까?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel => '프로필과 댓글에 특별한 프리미엄 배지가 표시됩니다.';

  @override
  String get isvicre => '스위스';

  @override
  String bolumDocid(Object doc) {
    return '$doc.id 섹션';
  }

  @override
  String get enCokYorumlananlar => '가장 많이 언급된 댓글';

  @override
  String get kizilGezegendeYasaminIlk => '붉은 행성에서의 삶의 첫 번째 단계.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return '채팅 생성 오류: $e';
  }

  @override
  String get buBolgeHakkindaHenuz => '아직 이 지역에 대한 자세한 연대기나 설명은 없습니다.';

  @override
  String get yukle => '업로드';

  @override
  String get efsaneOlarakHatirlananBir => '전설로 기억되는 영웅과 함께';

  @override
  String get hataOlustu1 => '오류가 발생했습니다:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      '사전 제작된 템플릿을 사용하여 처음부터 시작하거나 몇 초 만에 스토리를 설정할 수 있습니다.';

  @override
  String get girisYapKayitOl => '로그인 / 회원가입';

  @override
  String onPlandaMesajAlindi(Object message) {
    return '포그라운드에서 수신된 메시지: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => '방 이름 바꾸기';

  @override
  String get onemliBilgilendirme => '⚠️ 중요 정보';

  @override
  String get isimsizDugum => '제목 없는 노드';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30개월 전';
  }

  @override
  String get hesapSifreniziGuvenliBir => '계정 비밀번호를 안전하게 업데이트하세요.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      '아직 읽은 기록이 없습니다.\\n스토리 읽기를 시작해 보세요!';

  @override
  String bolumI11(Object i) {
    return '섹션 $i + 1';
  }

  @override
  String get riskliTerkNoktasi => '위험한 포기 지점';

  @override
  String get gizliGucSessizceHallederim => '숨겨진 힘 - 조용히 처리해요';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      '눈을 떠보니 낯선 섬이었다. 당신 앞에는 두 가지 길이 있습니다 ...';

  @override
  String hosGeldinUsername(String userName) {
    return '환영합니다, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google 로그인 오류: $e';
  }

  @override
  String get cikVeSil => '종료 및 삭제';

  @override
  String get codexIkiAnaHikaye =>
      'Codex는 두 가지 주요 스토리 형식을 제공합니다.\\n\\n• 일반 스토리: 전통적인 책 스타일로 챕터 쓰기.\\n• 채팅 스토리: 메시지 형식의 스토리텔링(WhatsApp 스타일 대화).\\n\\n두 형식 모두에서 챕터를 추가, 편집 및 게시할 수 있습니다.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex 프리미엄 월간 구독은 다음을 제공합니다:\\n\\n• 광고 없는 경험\\n• 매월 45개의 Codex 코인\\n• 프로필 및 댓글에 대한 독점 프리미엄 배지\\n\\n구독은 Google Play를 통해 관리됩니다.';

  @override
  String get twitterXKullaniciAdi => '트위터/X 사용자 이름';

  @override
  String get bolumSayisi => '에피소드 수';

  @override
  String get kitaplikta => '도서관에서';

  @override
  String get okurunYapabilecegi2Farkli => '독자가 내릴 수 있는 다른 결정 2가지를 나열하십시오.';

  @override
  String get yazarOnaylariMaviTik => '저자 승인(파란색 체크)';

  @override
  String get yayinlananHikaye => '출판된 이야기';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      '애플리케이션을 여는 사용자에게 특별 공지사항을 표시하려면 위를 클릭하세요.';

  @override
  String get yayinlaniyor => '게시 중...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price 코인/월';
  }

  @override
  String get farkliHesaplaGirisYap => '다른 계정으로 로그인/로그아웃';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      '이 메시지는 예외 없이 플랫폼의 모든 사용자에게 전송됩니다. 주의해서 사용하시기 바랍니다.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      '시간이 얼마 남지 않았습니다. 우리는 진실을 찾을 수 있을까요?';

  @override
  String get yazarStudyosu1 => '작가 스튜디오';

  @override
  String get secki => '선택';

  @override
  String get danismanPlanYaparim => '컨설턴트 - 나는 계획을 세운다';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      '우주의 마지막 끝에 섰을 때 뒤돌아볼 것은 아무것도 남지 않았다. 그저 속삭임과 빛나는 기억뿐이다.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return '음성 메모 업로드 오류: $e';
  }

  @override
  String get herTurluSoruVe => '질문이나 제안 사항이 있으면';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      '조용한 방에서 독자와 동기화되는 가벼운 비 & 로피 리듬';

  @override
  String get profilCodex1 => ' - 프로필 - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return '음악 재생 오류: $e';
  }

  @override
  String get tapTheCommentIcon =>
      '읽기 화면 하단의 댓글 아이콘을 눌러 해당 장에 대한 댓글을 작성하세요. 단락을 선택하여 특정 섹션에 직접 인라인 댓글을 남길 수도 있습니다.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return '어제 $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Eye Rest(블루라이트 필터)';

  @override
  String get podcastTarzi => '팟캐스트 스타일';

  @override
  String get tumHikayeler => '모든 이야기';

  @override
  String get baslangic => '시작';

  @override
  String get kararAnketiEkle => '의사결정 설문조사 추가';

  @override
  String get buttonInTheBottom =>
      '하단 메뉴의 버튼을 눌러 새 스토리를 생성하세요. 제목, 표지 이미지, 카테고리, 태그, 캐릭터 정보를 추가하세요. 그런 다음 중에서 선택하세요.';

  @override
  String get dileGoreBildirimGonder => '언어별로 알림 보내기';

  @override
  String get anaSayfadaVeyaKesfet => '홈 페이지나 탐색 섹션에서 스토리를 클릭합니다. 스토리 상세페이지에서';

  @override
  String get oGeceSokakLambalari2 =>
      '그날 밤 가로등은 결코 꺼지지 않았습니다. 하지만 그 어둠은 그 어느 때보다 날카로웠어요...';

  @override
  String get interaktif => '대화형';

  @override
  String get codexYazari => '코덱스 작성자';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: 스와이프 읽기 오류(규칙 확인): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      '이 작가를 구독하면 독점 에피소드, 비하인드 스토리 콘텐츠, 작가 커뮤니티 권한에 액세스할 수 있습니다.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHours초 전';
  }

  @override
  String get comez => '초보자';

  @override
  String get introduceTuCorreoPara =>
      'tu correo para recibir un enlace de Restablecimiento를 소개합니다.';

  @override
  String get dileGoreBildirim => '언어별 알림';

  @override
  String get topluAlimdaBolumUcreti => '대량 구매 섹션 수수료';

  @override
  String get fotograf => '사진';

  @override
  String get donusumOrani => '전환율';

  @override
  String get kategoriSecin => '카테고리 선택';

  @override
  String get netGelirYazaraKalan => '순이익(저자에게 남은 금액)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      '오디오 내레이션이 포함된 챕터에서는 프리미엄 오디오 플레이어가 열립니다. 노래방 스타일의 텍스트 추적, 이퀄라이저, 북마크, 속도 제어, 수면 타이머 및 다운로드와 같은 기능을 제공합니다.';

  @override
  String get geceOkumalari => '야간 독서';

  @override
  String get ahmetYilmaz => '아멧 일마즈(Ahmet Yilmaz)';

  @override
  String get anExclusiveBadgeAppears => '프로필과 댓글에 독점 배지가 표시됩니다.';

  @override
  String get profileimageurl => '프로필이미지 URL';

  @override
  String get thisStoryIsFree => '이 이야기는 무료입니다. 코인 획득을 시작하려면 설정에서 가격 옵션을 변경하세요.';

  @override
  String get kullaniciDuzeltildi => '] 사용자가 수정했습니다.';

  @override
  String get buradaHerSeyGorundugunden => '이곳의 모든 것은 보이는 것과 많이 다릅니다...';

  @override
  String get genelBakis => '개요';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return '오류: $e';
  }

  @override
  String get secenekB => '옵션 B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:said|그가 물었다|소리쳤다|속삭였다|말했다)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] 코덱스 코인';

  @override
  String get codexCoinsAreThe =>
      'Codex 코인은 앱 내 가상 화폐입니다. 다음을 통해 코인을 얻을 수 있습니다.\\n\\n• 일일 로그인\\n• 스토리 읽기\\n• 탈퇴\\n• 업적 배지 획득\\n• 리더보드에서 높은 순위\\n\\n또한 Google Play를 통해 코인 스토어에서 코인을 구매할 수도 있습니다.';

  @override
  String get yonetDuzenle => '관리 및 편집';

  @override
  String get sonSoruSeninHikyen => '마지막 질문: 당신의 이야기는 어떻게 끝나야 할까요?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      '버튼을 누르면 읽기를 시작할 수 있습니다. 읽기 화면에서 텍스트 크기, 글꼴, 줄 간격, 읽기 테마(밝게, 어둡게, 세피아, 종이)를 변경할 수 있습니다.';

  @override
  String get tamamlandi1 => '완료';

  @override
  String get takipciler => '추종자';

  @override
  String get dugum => '노드';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      '우리와 함께 자신만의 이야기를 쓰고, 커뮤니티와 토론하는 등 다양한 활동을 해보세요.';

  @override
  String get premiumEserinizBulunmuyor => '당신에게는 프리미엄 작품이 없습니다';

  @override
  String get huzun => '#슬픔';

  @override
  String get buyukSavaslarVeZaferler => '위대한 전투와 승리';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [진단] ProfileCheckWrapper -> CompleteProfileScreen 반환';

  @override
  String get takipEt => '팔로우';

  @override
  String get noPremiumStoriesYet => '아직 프리미엄 스토리가 없습니다';

  @override
  String get turkceTr => '터키어(TR)';

  @override
  String get islemler => '거래';

  @override
  String get dengeliOkuma => '균형잡힌 독서';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor => '과거의 그림자가 우리를 따라다닌다...';

  @override
  String get ortKalmaSuresi => '평균 체류 기간';

  @override
  String get kufur1 => '욕설1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return '섹션: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      '이 작가를 후원하여 더 나은 이야기를 만들고 새로운 세계를 만들 수 있도록 도와주세요! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle => '당신의 이야기를 출판된 이야기에 연결하세요.';

  @override
  String get aktifKullanicilarGorecek => '활성(사용자에게 표시됨)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders 이 섹션을 읽습니다.';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - 발견 - Codex';
  }

  @override
  String get butonunaTiklayin => '버튼을 클릭하세요.';

  @override
  String get sanaAnlatmamGerekenBuyuk => '여러분에게 알려드릴 큰 비밀이 있습니다... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '현재 $widget.readerCount명이 나와 함께 이 스토리를 읽고 있습니다.';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - 토론 - Codex';
  }

  @override
  String get channelNameOnProfile => '프로필의 채널 이름';

  @override
  String initialMessageHatasiE(Object e) {
    return '초기 메시지 오류: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => '하루 중 활동적인 독서 시간';

  @override
  String get profilimCodex => '내 프로필 - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      '을 클릭하면 읽은 모든 스토리, 마지막으로 읽은 에피소드 및 읽은 시간을 볼 수 있습니다.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [진단] ProfileCheckWrapper -> 메인화면 복귀!';

  @override
  String get bunuOkuyanlarSunuDa => '이 글을 읽는 사람들도 이 글을 읽습니다';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      '사용자가 애플리케이션이나 웹사이트를 열 때 표시되는 공지사항, 기간, 보기/클릭률을 여기에서 관리하세요.';

  @override
  String get banaGercektenGuveniyorMusun => '정말 나를 믿나요?';

  @override
  String get yazaski => '여름사랑';

  @override
  String get kagit1 => '종이';

  @override
  String get chaptersWithAudioNarration =>
      '오디오 내레이션이 포함된 챕터에서는 노래방 스타일의 텍스트 추적, 이퀄라이저, 북마크, 속도 제어, 취침 타이머 및 다운로드 옵션을 갖춘 프리미엄 오디오 플레이어가 열립니다.';

  @override
  String get isimsizEser => '제목 없는 작품';

  @override
  String get henuzHikayeBulunamadi => '아직 스토리를 찾을 수 없습니다.';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - 탐험 - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      '눈을 감았을 때 들리는 소리는 사실은 과거의 조용한 비명이다.';

  @override
  String get kullaniciYok => '사용자가 없습니다!';

  @override
  String get str1824Yas => '18~24세';

  @override
  String get yorumOrani => '댓글 비율';

  @override
  String get isimsizKitap => '제목 없는 책';

  @override
  String get muzikJustaudioIleBaslatildi => 'just_audio로 시작된 음악.';

  @override
  String get terkNoktasi => '🔴 포기 지점';

  @override
  String get italya => '이탈리아';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount 코인';
  }

  @override
  String get sistemYapilandirma => '시스템 및 구성';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes분 전';
  }

  @override
  String get bosZamanlarindaNeYaparsin => '여가 시간에는 무엇을 하시나요?';

  @override
  String get ara => '검색...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours시간 전';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned 코인';
  }

  @override
  String get acilisPopupDuyurulari => '팝업 공지 열기';

  @override
  String get zorBirKararVermek => '어려운 결정을 내려야 합니다. 무엇을 하든?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] 귀하가 공유한 항목에 좋아요를 표시했습니다.';

  @override
  String get profilepicurl => '프로필사진 URL';

  @override
  String get satodakiGizliKapiyiAcsin => '그에게 성의 비밀 문을 열게 해주세요';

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
  String get ornBolum4tenDiyalog => '예: 4장의 잊을 수 없는 대화...';

  @override
  String get profilFotografiSubtitle => '스토리와 댓글에 표시될 원형 아바타입니다.';

  @override
  String get kapakFotografiSubtitle => '프로필 상단에 표시될 넓은 이미지입니다. 권장: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName님이 \"$chapterTitle\" 챕터를 선물했습니다!';
  }

  @override
  String get birOkur => '어느 독자';

  @override
  String get codysStudyo => 'CODY\'S 스튜디오';

  @override
  String get yeniCodysTeaserOlustur => '새 Cody\'s 티저 만들기';

  @override
  String get codysYayinla => 'Cody\'s 게시';

  @override
  String get codysTeaseriniKesfetteYayinla => '탐색에서 Cody\'s 티저 게시';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (Optional)';

  @override
  String get hikayeBaglantisiSubtitle => 'Cody\'s 티저를 게시된 스토리 중 하나와 연결하세요.';

  @override
  String get alintiTeaserMetni => '2. 인용구 및 티저 텍스트';

  @override
  String get yazarNotuAciklama => '3. 작가 노트 / 설명 (선택 사항)';

  @override
  String get gorselDegradeTasarimi => '4. 시각 및 그라데이션 디자인';

  @override
  String get bagimsizCodys => '독립형 Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      '게시된 스토리가 없습니다. 독립적으로 Cody\'s를 게시할 수도 있습니다.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz => 'Cody\'s를 공유하려면 로그인해야 합니다.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s가 성공적으로 게시되었습니다! 🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s 만들기 - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return '\"$title\" 노드를 삭제하시겠습니까?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" 삭제되었습니다.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Codex 앱에서 이 멋진 인터랙티브 스토리를 읽어보세요: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      '독자를 사로잡을 짧은 설명을 작성하세요. 이것은 스토리의 대표 소개글입니다...';

  @override
  String sifreOlusturulamadi(String error) {
    return '비밀번호를 생성할 수 없습니다: $error';
  }

  @override
  String get buradanBaslaUst => '1. 여기서 시작';

  @override
  String get hikayeSonuUst => '스토리 끝';

  @override
  String get kararNoktasiUst => '선택 지점';

  @override
  String get son => '끝';

  @override
  String get eksik => '누락됨';

  @override
  String get baslikZorunlu => '제목 *';

  @override
  String get kategoriZorunlu => '카테고리 *';

  @override
  String get dilZorunlu => '언어 *';

  @override
  String get hedefKitle => '타겟 독자';

  @override
  String get kapakResmiUst => '커버 이미지';

  @override
  String get orijinal => '오리지널';

  @override
  String get isimsizHikaye => '제목 없는 스토리';

  @override
  String get azOnce => '방금 전';

  @override
  String get begen => '좋아요';

  @override
  String get yorum => '댓글';

  @override
  String get hediye => '선물';

  @override
  String get geri => '뒤로';

  @override
  String get yetiskin => '성인용';

  @override
  String get karakterler => '등장인물';

  @override
  String get evet => '예';

  @override
  String get hayir => '아니오';

  @override
  String get genel => '일반';

  @override
  String get detaylar => '세부정보';

  @override
  String get ayarlar => '설정';

  @override
  String get yeniHikayeOlustur => '새 스토리 만들기';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin => '스토리의 기본 정보를 설정하세요';

  @override
  String get anonim => '익명';

  @override
  String get bolumlerUpper => '챕터';

  @override
  String get yazarUpper => '작가';

  @override
  String get yorumlarUpper => '댓글';

  @override
  String get duetBadge => '듀엣';

  @override
  String get interaktifUpper => '인터랙티브';

  @override
  String get goruntulenmeStat => '조회수';

  @override
  String get begeniStat => '좋아요';

  @override
  String get yorumStat => '댓글';

  @override
  String get kelimeStat => '단어수';

  @override
  String get okumaStat => '읽는 시간';

  @override
  String get yayinTarihiLabel => '출판일';

  @override
  String get durumLabel => '상태';

  @override
  String get dilLabel => '언어';

  @override
  String get telifLabel => '저작권';

  @override
  String get hedefKitleLabel => '대상 독자';

  @override
  String get kelimeSuffix => '단어';

  @override
  String get dakikaSuffix => '분';

  @override
  String get saatSuffix => '시간';

  @override
  String bolumParam(Object number) {
    return '제 $number 장';
  }

  @override
  String get badgeOriginal => '오리지널';

  @override
  String get readsCountSuffix => '회 읽음';

  @override
  String get likesCountSuffix => '좋아요';

  @override
  String get collectionNightReadsTitle => '심야 독서';

  @override
  String get collectionNightReadsSubtitle => '잠들기 전 몰입감 넘치는 미스터리 & 스릴러 이야기';

  @override
  String get collectionEpicWorldsTitle => '에픽 월드';

  @override
  String get collectionEpicWorldsSubtitle => '마법 왕국, 드래곤, 전설적인 여정';

  @override
  String get collectionHeartbeatTitle => '심쿵 로맨스';

  @override
  String get collectionHeartbeatSubtitle => '열정적인 사랑, 잊지 못할 만남, 강렬한 감정';

  @override
  String get tagTrailers => '🎬 트레일러';

  @override
  String get tagAudio => '🎙️ 오디오';

  @override
  String get tagNewDiscoveries => '✨ 새로운 발견';

  @override
  String get startCodysFeed => 'Cody\'s 피드 시작';

  @override
  String get firstChapter => '1장';

  @override
  String get untitledBook => '제목 없는 책';

  @override
  String get tagGlobal => '글로벌';

  @override
  String get enYeni => '최신순';

  @override
  String get sonuc => '개의 결과';

  @override
  String get aboutUs => '회사 소개';

  @override
  String get rules => '커뮤니티 규칙';

  @override
  String get contact => '연락처 및 지원';

  @override
  String get legalNotice => '법적 고지';

  @override
  String get aboutUsTitle => '코덱스 소개';

  @override
  String get aboutUsContent =>
      'CODEX에 오신 것을 환영합니다 - 디지털 스토리텔링의 미래\n\n1. 우리는 누구인가\nCodex는 전 세계 독자와 작가를 위해 설계된 차세대 대화형 이야기 읽기 및 창의적 글쓰기 플랫폼입니다. 몰입도 높은 시각적 디자인, 지점 기반 내러티브 선택 메커니즘, 커뮤니티 토론, 창작자 수익 창출을 웹, iOS 및 Android에서 사용할 수 있는 원활한 크로스 플랫폼 환경에 결합합니다.\n\n2. 대화형 독서 경험\n- 독자 선택: 주요 연결 지점에서 스토리라인을 형성하고 대체 엔딩을 탐색하세요.\n- 코디 짧은 명언: 매혹적인 이야기의 순간, 명언, 맞춤형 그라디언트 카드로 제작된 티저를 찾아보세요.\n- 오디오 및 내레이션: 풍부한 내레이션 오디오와 몰입형 사운드트랙 재생으로 이야기를 들어보세요.\n- 실시간 토론 및 인라인 댓글: 장 단락 내에서 바로 동료 독자들과 연결됩니다.\n\n3. 작가 및 창작자를 위한\n- 창작자 수익 창출: 프리미엄 챕터 잠금, 독자 팁, 독점 작가 구독을 통해 스토리에서 수입을 얻으세요.\n- 크리에이터 스튜디오: 스토리 초안 작성, 캐릭터 시트 관리, 분기 노드 설정, 분석 추적, 챕터 잠금 해제 가격 사용자 정의.\n- 인증된 작성자 배지: 평판을 쌓고 인기 광고판에서 검색 가능성을 높이며 수입을 은행 계좌로 직접 인출하세요.\n\n4. 글로벌 접근성\nCodex는 즉각적인 번역과 반응형 웹 디자인을 통해 60개 글로벌 언어로 현지화되어 모든 대륙의 스토리텔러와 독자에게 힘을 실어줍니다.\n\n사명: 모든 목소리에 힘을 실어 자신의 이야기를 전달하고 독자에게 무한한 몰입형 세계를 제공하는 것입니다.';

  @override
  String get communityRulesTitle => '커뮤니티 가이드라인 및 콘텐츠 규칙';

  @override
  String get communityRulesContent =>
      'CODEX 커뮤니티 지침 및 콘텐츠 정책\n최종 업데이트: 2026년\n\n1. 존중과 안전\nCodex는 창의적인 표현을 환영하는 커뮤니티입니다. 우리는 다음에 대해 무관용 원칙을 유지합니다:\n- 인종, 민족, 종교, 장애, 성별 또는 성적 지향을 표적으로 하는 괴롭힘, 따돌림, 위협 또는 증오심 표현.\n- 신상 털기, 개인 정보 공유, 다른 개인이나 창작자를 사칭하는 행위.\n\n2. 지적재산권 및 원본 저작물\n- 귀하는 Codex에 게시된 원본 기사에 대한 지적 재산권을 100% 보유합니다.\n- 명시적인 허가 없이 표절, 복사, 번역하거나 저작물을 업로드하는 것은 엄격히 금지됩니다.\n- 반복적으로 저작권을 침해할 경우 계정이 영구 정지되고 콘텐츠가 삭제됩니다.\n\n3. 성인용 및 민감한 콘텐츠\n- 성인용 주제(폭력, 노골적인 로맨스, 심리적 스릴러)가 포함된 스토리는 게시 시 18+ 성인 라벨로 적절하게 태그를 지정해야 합니다.\n- 라벨이 지정되지 않은 선정적인 내용이나 미성년자에게 유해한 내용은 즉시 영구 삭제됩니다.\n\n4. 공정한 사용 및 커뮤니티 행동\n- 홍보 링크나 관련 없는 내용이 포함된 댓글 섹션, 토론 게시판, 읽기 목록을 스팸으로 보내지 마세요.\n- 판독 지표 조작, 인위적인 투표 부스팅, 봇 계정 조작은 엄격히 금지됩니다.';

  @override
  String get contactUsTitle => '문의 및 지원 센터';

  @override
  String get contactUsContent =>
      '도움이 필요하거나 질문이 있으신가요? 우리는 당신을 위해 여기 있습니다\n\n1. 공식 지원 이메일\n기술 지원, 계정 문의, 결제/지갑 관련 질문 또는 일반적인 피드백의 경우:\n- 이메일 : hello@codexstories.com\n- 일반적인 응답 시간: 영업일 기준 24~48시간 이내.\n\n2. 작성자 및 검증 지원\n배지 인증, 구독 수익 파트너십, 계약 문의를 신청하는 작가라면:\n- 제목 앞자리 : [저자지원] 또는 [검증요청]\n- 보내기: hello@codexstories.com\n\n3. 저작권 및 DMCA 게시 중단 고지\nCodex의 콘텐츠가 귀하의 저작권을 침해한다고 생각되는 경우 다음을 제공하십시오.\n- 저작물의 식별.\n- 침해 자료의 URL/링크.\n- 소유권 증명 및 연락처 정보.\n- [DMCA 공지]라는 제목으로 hello@codexstories.com으로 보내주세요.\n\n4. 사회 및 커뮤니티\n플랫폼 업데이트, 글쓰기 대회, 읽기 도전에 대한 공식 채널을 팔로우하세요.';

  @override
  String get legalDisclosureFullContent =>
      '법률 정보, 수익 창출 정책 및 면책조항\n최종 업데이트: 2026년\n\n1. 디지털 코인 경제\n- Codex 내에서 구매한 코인은 프리미엄 챕터, 팁 작성자의 잠금을 해제하고 독점 콘텐츠에 액세스하는 데만 사용되는 가상 인앱 상품입니다.\n- 가상 코인은 현금 등가물을 보유하지 않으며 플랫폼 외부로 환불되거나 양도될 수 없습니다.\n\n2. 작가 수입 및 인출\n- 잠긴 챕터, 구독자 패스, 팁을 통해 코인을 획득한 검증된 작가는 작가 지갑을 통해 법정화폐 지급을 요청할 수 있습니다.\n- 지급 요청에는 최소 인출 기준액, 표준 처리 확인 및 지역 세금 규정이 적용됩니다.\n\n3. 플랫폼 수수료 및 운영 비용\n- Codex는 서버 인프라, 클라우드 데이터 스토리지, 결제 프로세서 수수료 및 지속적인 기능 유지 관리를 포함하는 표준 플랫폼 수수료를 유지합니다.\n\n4. 책임의 부인\n- 사용자가 생성한 모든 스토리, 댓글, 토론은 전적으로 해당 작성자의 견해를 나타냅니다.\n- Codex는 서비스가 중단되지 않거나 오류가 없을 것이라고 보증하지 않지만 최대의 신뢰성과 데이터 무결성을 위해 노력합니다.';

  @override
  String get webGuestBannerText => 'Codex의 이야기와 장을 읽으려면 로그인하십시오.';

  @override
  String get storyPricingSettings => '스토리 가격 설정';

  @override
  String get manageStory => '관리하다';

  @override
  String get notificationsSeoDesc => 'Codex 통지 및 피드백 센터.';

  @override
  String get notificationsSubtitle => '스토리 활동, 독서 상호작용, 커뮤니티 공지사항';

  @override
  String get markAllReadSuccess => '모든 알림은 읽음으로 표시됩니다.';

  @override
  String get supportAndFeedback => '지원 및 피드백';

  @override
  String get noNotificationsYet => '아직 알림이 없습니다.';

  @override
  String get contactCodexTeam => 'Codex 팀에 문의하세요';

  @override
  String get contactCodexTeamDesc => '피드백, 기능 아이디어 또는 기술적인 문제를 공유해 주세요.';

  @override
  String get feedbackSentSuccess => '귀하의 의견이 성공적으로 전송되었습니다. 감사합니다!';

  @override
  String get loginToViewNotifications => '알림을 보려면 로그인하세요.';

  @override
  String get leaderboardSeoDesc => 'Codex 리더보드: 최고 순위의 작가, 인기 작품, 가장 활동적인 독자.';

  @override
  String get leaderboardSubtitle => 'Codex의 최고 작가, 인기 작품, 가장 활동적인 독자';

  @override
  String get metricReads => '읽기';

  @override
  String get liste => '목록';

  @override
  String get alinti => '견적';

  @override
  String get kategorilerVeKanallar => '카테고리 및 채널';

  @override
  String get tartismaBaslatAciklama => '커뮤니티와 생각을 공유하고, 질문하고, 이론에 대해 토론하세요.';

  @override
  String get reklamKoduHtmlScript => '광고 코드(HTML/스크립트/Google 애드센스)';

  @override
  String get yayinlaKisaYol => '빨리 출판하기 위해';

  @override
  String get gundemdekiKonular => '인기 주제';

  @override
  String get ilkTartismayiSenBaslat =>
      '아직 여기에 개설된 주제가 없습니다. 가장 먼저 토론을 시작해 보세요!';

  @override
  String get etiketEkleHint => '태그 추가(예: #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => '토론 내용';

  @override
  String get hikayeBagla => '스토리 첨부';

  @override
  String get reklamKoduHint =>
      '여기에 <script>...</script> 또는 <ins class=\'adsbygoogle\'>...</ins> 코드를 붙여넣으세요.';

  @override
  String get inceleDetay => '탐색';

  @override
  String get sohbetlerdeAra => '채팅에서 검색하세요...';

  @override
  String get bannerBaslik => '배너 제목';

  @override
  String get reklamlariEtkinlestirAciklama =>
      '웹사이트 전반에 걸쳐 기본 및 스크립트 광고 배치를 활성화합니다.';

  @override
  String get saatOnce => '몇 시간 전';

  @override
  String get lutfenBirBaslikGirin => '제목을 입력하세요';

  @override
  String get sponsorlu => '후원';

  @override
  String get sponsorluIcerik => '스폰서 콘텐츠';

  @override
  String get gorsel => '이미지';

  @override
  String get kanallardaAra => '채널에서 검색...';

  @override
  String get sen => '당신';

  @override
  String get tartismaBasariylaOlusturuldu => '토론이 성공적으로 게시되었습니다!';

  @override
  String get oku => '읽기';

  @override
  String get tartismaIcerikHint => '당신의 생각은 무엇입니까? 여기에 세부사항을 작성하세요...';

  @override
  String get hikayeSec => '스토리 선택';

  @override
  String get tartismaBasligiHint => '주요 주제를 요약하는 설득력 있는 제목을 작성하세요.';

  @override
  String get sponsorluIcerikAciklama => '커뮤니티를 위한 엄선된 추천 및 게시자 공지입니다.';

  @override
  String get baglantiPanoyaKopyalandi => '링크가 클립보드에 복사되었습니다!';

  @override
  String get haftaninYazarlari => '금주의 작가';

  @override
  String get egik => '이탤릭체';

  @override
  String get birHataOlustu => '오류가 발생했습니다';

  @override
  String get teoriVeInceleme => '이론 및 검토';

  @override
  String get yenile => '새로고침';

  @override
  String get gorselEkle => '이미지 추가';

  @override
  String get ayarlarBasariylaKaydedildi => '설정이 성공적으로 저장되었습니다!';

  @override
  String get lutfenBirIcerikGirin => '토론 내용을 입력해주세요';

  @override
  String get yazarlarYukleniyor => '작성자 로드 중...';

  @override
  String get ozelSponsorBannerAyarlari => '맞춤형 스폰서/프로모션 배너 설정';

  @override
  String get sonucBulunamadi => '검색결과가 없습니다';

  @override
  String get ornekBannerAciklama => '예: 지금 새로운 판타지 시리즈를 만나보세요!';

  @override
  String get yeniBirTartismaBaslat => '새 토론 시작';

  @override
  String get iptal => '취소';

  @override
  String get dakikaOnce => '몇 분 전';

  @override
  String get mesajlar => '메시지';

  @override
  String get toplulukKurallariKisa =>
      '정중한 언어를 사용하고, 스포일러에 대해 경고하고, 저작권을 존중하십시오.';

  @override
  String get ornekBannerBaslik => '예: 금주의 추천 도서';

  @override
  String get birKanalSecin => '채널 선택';

  @override
  String get reklamAyarlariniKaydet => '광고 설정 저장';

  @override
  String get bannerHedefBaglanti => '배너 대상 링크(URL)';

  @override
  String get kanallar => '채널';

  @override
  String get reklamlariEtkinlestir => '광고 활성화';

  @override
  String get tartismaBasligi => '토론 제목';

  @override
  String get kalin => '굵게';

  @override
  String get hikayeAraHint => '기사 제목이나 저자 검색...';

  @override
  String get bagliHikaye => '첨부된 스토리';

  @override
  String get yeniBirSohbetBaslatin =>
      '새 메시지 버튼을 검색하거나 사용하여 독자 또는 작성자와 채팅을 시작하세요.';

  @override
  String get tartismayiYayinla => '토론 게시';

  @override
  String get profil => '프로필';

  @override
  String get yazarlikTavsiyesi => '작문 조언';

  @override
  String get kod => '코드';

  @override
  String get reklamYonetimi => '광고 관리';

  @override
  String get dusunceleriniTopluluklaPaylas => '자신의 생각, 이론, 질문을 커뮤니티와 공유하세요...';

  @override
  String get reklamYonetimiAciklama => '웹사이트 전반에 걸쳐 광고 및 스폰서 공간을 구성합니다.';

  @override
  String get toplulukKurallari => '커뮤니티 가이드라인';

  @override
  String get hikayeHakkinda => '스토리 소개';

  @override
  String get bannerAciklama => '배너 설명';

  @override
  String get bannerGorselUrl => '배너 이미지 URL';

  @override
  String get direktMesajlar => '직접 메시지';

  @override
  String get kesfet => '탐색';

  @override
  String get birSohbetSecin => '채팅을 선택하세요';

  @override
  String get pulseSixtyLanguagesLiterature => '60개 언어의 문학';

  @override
  String get pulseAudioStoriesAndNarration => '오디오 스토리 & 낭독';

  @override
  String get pulseInteractiveAndCoAuthored => '인터랙티브 & 공동 저작';

  @override
  String get pulseWriterAndReaderClubs => '작가 & 독자 클럽';

  @override
  String get appleSignInAdminTitle => 'Apple로 로그인';

  @override
  String get appleSignInAdminSubtitle =>
      '웹 및 모바일 사용자를 위한 Apple 로그인 옵션을 표시하거나 숨깁니다.';

  @override
  String get secureAuthNote => '안전하고 암호화된 로그인 • 개인정보 보호';

  @override
  String get kitapKulubu => '북클럽';

  @override
  String get yazarlikTavsiyeleri => '글쓰기 조언';

  @override
  String get karakterAnalizi => '캐릭터 분석';

  @override
  String get evrenTasarimi => '세계관 구축';

  @override
  String get sesliHikayeler => '오디오 스토리';

  @override
  String get codexUyesi => 'Codex 멤버';

  @override
  String get tartisma => '토론';

  @override
  String get tumAkis => '전체 피드';

  @override
  String get populerVeTrend => '인기 및 트렌드';

  @override
  String get benimBasliklarim => '내 토픽';

  @override
  String get okur => '독자';

  @override
  String get anladim => '알겠습니다';

  @override
  String get baglantiyiKopyala => '링크 복사';

  @override
  String get tartisBaglantiKopyalandi => '토론 링크가 클립보드에 복사되었습니다!';

  @override
  String get buYorumuSilmekIstediginize => '이 댓글을 삭제하시겠습니까?';

  @override
  String get yorumuSil => '댓글 삭제';

  @override
  String get userProfileNotFoundDesc => '찾으시는 사용자 프로필이 존재하지 않거나 삭제되었습니다.';

  @override
  String get accountDeleted => '계정이 삭제되었습니다';

  @override
  String get accountDeletedDesc => '이 사용자는 계정을 삭제했거나 계정이 더 이상 활성 상태가 아닙니다.';

  @override
  String get yazaraAboneOl => '작가 구독';

  @override
  String get jetonPaketleri => '코인 패키지';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s 링크가 클립보드에 복사되었습니다!';

  @override
  String get seckinIcerik => '프리미엄 콘텐츠';

  @override
  String get yazarProfilineGit => '프로필로 이동';

  @override
  String get kayitliKitaplar => '저장된 스토리';

  @override
  String get kutuphanemdeAraHint => '내 서재에서 검색 (제목, 작가)...';

  @override
  String get sonEklenenler => '최근 추가됨';

  @override
  String get sonOkunanlar => '최근 읽은 작품';

  @override
  String get dilVeBolge => '언어 및 지역';

  @override
  String get gorselIipucu => '이미지 팁';

  @override
  String get galeriyiAc => '갤러리 열기';

  @override
  String get versiyon => '버전';

  @override
  String get bugunKatildin => '오늘 가입함';

  @override
  String get bugunKatildi => '오늘 가입함';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz => '아직 구독 중인 작가가 없습니다.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin => '좋아하는 작가를 구독하여 응원할 수 있습니다.';

  @override
  String get toplamAbonelik => '총 구독 수';

  @override
  String get sizeOzelAvantajlar => '회원님만을 위한 특별 혜택:';

  @override
  String get bolumOkundu => '화 읽음';

  @override
  String get kararSorusu => '선택 질문';

  @override
  String get kararSorusuOrnek => '예: 사라는 문을 열어야 할까요?';

  @override
  String get henuzAbonenizBulunmuyor => '아직 구독자가 없습니다.';

  @override
  String get satinAlAction => '구매하기';

  @override
  String get tumunuSatinAl => '전체 회차 구매';

  @override
  String get tumBolumleriTekSeferdeAc => '모든 회차 한 번에 잠금 해제';

  @override
  String get tumBolumlerAcildi => '모든 회차가 잠금 해제되었습니다! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => '가격이 성공적으로 업데이트되었습니다! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle => '회차별 및 일괄 잠금 해제 가격 설정';

  @override
  String get yetersizBakiyeHata => '잔액이 부족하거나 오류가 발생했습니다.';

  @override
  String get readAction => '읽기';

  @override
  String get inceleAction => '보기';

  @override
  String get yeniListeOlustur => '새 목록 만들기';

  @override
  String get koleksiyonOlusturuldu => '컬렉션이 생성되었습니다!';

  @override
  String get listeyiSil => '목록 삭제';

  @override
  String get listeSilindi => '목록이 삭제되었습니다.';

  @override
  String get inLibrary => '내 서재에 있음';

  @override
  String get addToLibrary => '내 서재에 추가';

  @override
  String get harikaExclamation => '멋져요!';

  @override
  String get abonelereSunulanAvantajlar => '구독자 전용 혜택:';

  @override
  String get toplamAbone => '총 구독자 수';

  @override
  String get communityNewsHeadline => '커뮤니티 소식';

  @override
  String get communityLiveBadge => '라이브';

  @override
  String communityUserJoined(String name) {
    return '$name님이 Codex에 참여했습니다! 환영합니다! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name님이 첫 번째 책을 출간했습니다: 《$title》📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name님이 새로운 이야기를 공유했습니다: 《$title》✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '《$title》이(가) 지금 트렌드 중입니다! 🔥';
  }

  @override
  String get communityJustNow => '방금 전';

  @override
  String get communityViewAction => '보기';

  @override
  String get differentExperiences => '특별한 경험';

  @override
  String get interactiveStoriesTitle => '인터랙티브 스토리';

  @override
  String get interactiveStoriesSubtitle => '당신의 선택으로 결말을 완성하세요';

  @override
  String get interactiveStoriesBadge => '당신의 선택';

  @override
  String get duetStoriesTitle => '듀엣 스토리';

  @override
  String get duetStoriesSubtitle => '두 작가가 빚어낸 하나의 전설';

  @override
  String get duetStoriesBadge => '공동 집필';

  @override
  String dailyReadingStreak(int count) {
    return '$count일 연속 독서';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return '오늘 $current/$target분 읽음 • 정말 훌륭해요!';
  }

  @override
  String get dailyQuoteTitle => '오늘의 명언';

  @override
  String get quoteSampleText => '“말은 밤하늘의 별과 같아서, 홀로 빛나지만 함께 모여 우주를 이룬다.”';

  @override
  String get quoteAuthor => 'Codex 문학 클럽';

  @override
  String get quoteStory => '별들의 속삭임';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Codex에서 $name(@$username)님의 프로필을 확인해보세요:\n$url';
  }

  @override
  String get channelTitle => '채널';

  @override
  String monthlySupportCoins(int price) {
    return '월간 후원: $price Codex 코인';
  }

  @override
  String get confirmUpper => '확인';

  @override
  String get newReadingListTitle => '새 읽기 목록';

  @override
  String get enterListNameHint => '목록 이름 입력...';

  @override
  String get addFirstBoardPhoto => '첫 번째 보드 사진 추가';

  @override
  String get codysTeasersTitle => 'CODYS 티저';

  @override
  String get followingStatus => '팔로잉';

  @override
  String get followAction => '팔로우';

  @override
  String get ratingUpper => '평점';

  @override
  String get savedUpper => '저장됨';

  @override
  String get authorsNoteUpper => '작가의 말';

  @override
  String get showLess => '간략히 보기';

  @override
  String get readMore => '더 읽기';

  @override
  String charactersCountNoun(int count) {
    return '$count명의 등장인물';
  }

  @override
  String get vibeDarkAtmosphere => '어두운 분위기';

  @override
  String get vibeTimeTravel => '시간 여행';

  @override
  String get vibeEmotionalDepth => '감정적 깊이';

  @override
  String get vibeMysteryIntrigue => '미스터리와 호기심';

  @override
  String get vibeFastPaced => '빠른 전개';

  @override
  String get vibeEpicMagic => '에픽 마법';

  @override
  String get vibeImmersiveStory => '몰입감 넘치는 서사';

  @override
  String get vibeUniqueWorld => '독창적인 세계관';

  @override
  String get storyVibesUpper => '스토리 분위기';

  @override
  String get characterThoughtsUpper => '인물의 속마음';

  @override
  String get tableOfContentsUpper => '목차';

  @override
  String get searchChaptersTooltip => '챕터 검색';

  @override
  String get sortNewestFirst => '최신순';

  @override
  String get sortOldestFirst => '오래된순';

  @override
  String get searchChapterHint => '챕터 이름 또는 번호 검색...';

  @override
  String get noMatchingChapters => '일치하는 챕터를 찾을 수 없습니다';

  @override
  String get audioUpper => '오디오';

  @override
  String get nextUpper => '다음';

  @override
  String readingTimeRemaining(int minutes) {
    return '읽는 데 $minutes분 남음';
  }

  @override
  String get bookCompletedMessage => '완독했습니다! 🎉';

  @override
  String get readingProgressUpper => '읽기 진행도';

  @override
  String reviewsCount(int count) {
    return '$count개의 평가';
  }

  @override
  String get rateAndReview => '평가 및 리뷰';

  @override
  String get rateAndReviewUpper => '별점 주기';

  @override
  String get rateAndReviewDesc => '이야기에 대한 생각을 다른 독자들과 나눠보세요.';

  @override
  String get writeReviewHint => '여기에 리뷰를 작성하세요...';

  @override
  String get reviewSharedSuccess => '평가가 성공적으로 등록되었습니다!';

  @override
  String get submitReviewUpper => '리뷰 제출';

  @override
  String get reReadUpper => '다시 읽기';

  @override
  String continueFromChapter(int chapter, int pct) {
    return '$chapter화부터 계속 읽기 ($pct%)';
  }

  @override
  String get readersAlsoRead => '이 책을 읽은 독자가 함께 본 책';

  @override
  String angelInvestorSuccess(String title) {
    return '축하합니다! \'$title\'의 공식 엔젤 투자자가 되었습니다!';
  }

  @override
  String get angelInvestorFailed => '후원을 완료할 수 없습니다. 잔액이 부족할 수 있습니다.';

  @override
  String get tierGold => '골드';

  @override
  String get perkPatronWall => '스토리 페이지의 \'패트론 월\'에 영구적으로 이름 등재';

  @override
  String get perkSecretEpilogue => '작가의 독점 \'비밀 에필로그 / 비하인드 스토리\' 열람 권한';

  @override
  String get perkPatronBadge => '댓글과 프로필에서 빛나는 전용 패트론 배지';

  @override
  String becomePatronWithCoins(int coins) {
    return '$coins Codex 코인으로 패트론 되기';
  }

  @override
  String get exploreSubtitle => '이야기, 세계관 및 작가를 발견하세요';

  @override
  String get popularGenres => '인기 장르';

  @override
  String get genresCountSuffix => '장르';

  @override
  String get curatedBadge => '엄선';

  @override
  String get topTenBadge => '탑 10';

  @override
  String get trendingRankBadge => '인기 급상승';

  @override
  String get storyCountUnit => '개 작품';

  @override
  String get codexOriginalBadge => 'CODEX 오리지널';

  @override
  String get newReleases => '신작 출시';

  @override
  String get popularAuthors => '인기 작가';

  @override
  String get anonymousUser => '익명';

  @override
  String get newBadge => '신규';

  @override
  String get chapterDecisionPoll => '챕터 마무리 결정 투표';

  @override
  String get pollClosed => '종료됨';

  @override
  String pollSubtitleDesc(int count) {
    return '작가가 최다 득표 선택지에 따라 다음 챕터를 구성할 수 있습니다 • $count표';
  }

  @override
  String pollVoteCount(int count) {
    return '$count표';
  }

  @override
  String get endOfChapterPollTitle => '챕터 마무리 결정 / 예측 투표';

  @override
  String get addEndOfChapterPoll => '챕터 마무리 투표 추가';

  @override
  String get endOfChapterPollDesc => '독자들이 챕터 끝에서 이야기 전개나 예측에 투표할 수 있습니다.';

  @override
  String get updateChapterAndPollDesc => '변경 사항 및 투표 설정 업데이트.';

  @override
  String get pollBadge => '투표';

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
