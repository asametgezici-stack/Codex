// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'của Cody';

  @override
  String get codySubtitle => 'Tìm truyện mới bằng cách vuốt';

  @override
  String get publish => 'Xuất bản';

  @override
  String get selectStoryOptional => '1. Chọn Câu chuyện (Tùy chọn)';

  @override
  String get noStoryNeeded =>
      'Bạn không cần phải liên kết bài đăng của mình với một câu chuyện.';

  @override
  String get independentPost => 'Bài đăng độc lập';

  @override
  String get selectColor => 'Chọn màu';

  @override
  String get sendMessage => 'Gửi dưới dạng tin nhắn';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nTôi đã phát hiện ra Cody tuyệt vời này trên ứng dụng Codex! ✨\nTải xuống ngay: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Tạo Cody';

  @override
  String get livePreview => 'XEM TRƯỚC TRỰC TIẾP';

  @override
  String get quoteHint => 'Viết một trích dẫn ấn tượng ở đây...';

  @override
  String get gradientPresets => 'Cài đặt sẵn gradient';

  @override
  String get codySuccess => 'Cody đã thêm thành công! 🎉';

  @override
  String get codyEmpty => 'Chưa có Cody.';

  @override
  String get saved => 'Đã lưu';

  @override
  String get savedTeasersSubtitle => 'Bài viết đã lưu của bạn';

  @override
  String get noSavedTeasers => 'Bạn chưa lưu bất kỳ bài viết nào.';

  @override
  String get readingList => 'DANH SÁCH ĐỌC';

  @override
  String get premiumMembership => 'Tư cách thành viên cao cấp';

  @override
  String get premiumBenefit => 'Đọc và viết không giới hạn';

  @override
  String get readingHistory => 'Lịch sử đọc';

  @override
  String get coinStore => 'Cửa hàng tiền xu';

  @override
  String get dayMode => 'Chế độ ngày';

  @override
  String get nightMode => 'Chế độ ban đêm';

  @override
  String get helpSupport => 'Trợ giúp & Hỗ trợ';

  @override
  String get shareApp => 'Chia sẻ ứng dụng';

  @override
  String get viewProfile => 'Xem hồ sơ';

  @override
  String get shareAppText =>
      'Codex - Nền tảng đọc và viết truyện\n\nKhám phá hàng ngàn câu chuyện, viết của riêng bạn!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Khám phá';

  @override
  String get noDiscoverContent => 'Chưa có nội dung để khám phá.';

  @override
  String sharedTeaser(String title) {
    return 'Đã chia sẻ một Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Đã gửi tới $name';
  }

  @override
  String get sendToFriend => 'Gửi cho bạn bè';

  @override
  String get searchFriend => 'Tìm kiếm bạn bè...';

  @override
  String get ok => 'được rồi';

  @override
  String get cancel => 'Hủy bỏ';

  @override
  String get delete => 'Xóa';

  @override
  String error(String errorMessage) {
    return 'Lỗi: $errorMessage';
  }

  @override
  String get loading => 'Đang tải...';

  @override
  String get trendingStories => 'Câu chuyện thịnh hành 🔥';

  @override
  String get bestOfWeek => 'Tốt nhất trong tuần';

  @override
  String get bestOfWeekDesc => 'Đọc nhiều nhất trong tuần này';

  @override
  String get hiddenGems => 'Viên ngọc ẩn';

  @override
  String get hiddenGemsDesc => 'Đang chờ được khám phá';

  @override
  String get shortAndSweet => 'Ngắn & Ngọt ngào';

  @override
  String get shortAndSweetDesc =>
      'Những câu chuyện bạn có thể hoàn thành chỉ trong một lần ngồi';

  @override
  String get featuredCollections => 'Bộ sưu tập nổi bật';

  @override
  String get freshAuthors => 'TÁC GIẢ MỚI 🌟';

  @override
  String get waitingToBeDiscovered => 'CHỜ ĐƯỢC KHÁM PHÁ 💎';

  @override
  String get whatsYourMood => 'Tâm trạng của bạn thế nào?';

  @override
  String get moodSad => 'Buồn';

  @override
  String get moodExciting => 'Sôi động';

  @override
  String get moodRomantic => 'lãng mạn';

  @override
  String get moodScary => 'đáng sợ';

  @override
  String get moodRelaxing => 'Thư giãn';

  @override
  String get moodMysterious => 'Bí ẩn';

  @override
  String get moodFunny => 'Hài hước';

  @override
  String get processing => 'Đang xử lý...';

  @override
  String get save => 'Lưu';

  @override
  String get update => 'cập nhật';

  @override
  String get add => 'Thêm';

  @override
  String get close => 'Đóng';

  @override
  String get send => 'Gửi';

  @override
  String get share => 'Chia sẻ';

  @override
  String get message => 'Tin nhắn';

  @override
  String get linkCopied => 'Đã sao chép liên kết vào bảng nhớ tạm';

  @override
  String get edit => 'Chỉnh sửa';

  @override
  String get remove => 'Xóa';

  @override
  String get unknown => 'Không xác định';

  @override
  String get status => 'Trạng thái';

  @override
  String get reject => 'Từ chối';

  @override
  String get pay => 'Trả tiền';

  @override
  String get price => 'Giá';

  @override
  String get yes => 'Có';

  @override
  String get no => 'Không';

  @override
  String get all => 'Tất cả';

  @override
  String loginFailed(String error) {
    return 'Đăng nhập thất bại: $error';
  }

  @override
  String generalError(String message) {
    return 'Lỗi chung: $message';
  }

  @override
  String get googleUser => 'Người dùng Google';

  @override
  String get defaultBioReader => 'Xin chào, tôi là độc giả mới!';

  @override
  String get defaultBioWriter => 'Xin chào, tôi là nhà văn mới!';

  @override
  String get fillAllFields => 'Vui lòng điền vào tất cả các trường.';

  @override
  String get ageRestrictionError =>
      'Bạn phải ít nhất 13 tuổi để sử dụng ứng dụng này.';

  @override
  String get unknownError => 'Đã xảy ra lỗi, vui lòng thử lại.';

  @override
  String get login => 'Đăng nhập';

  @override
  String get signup => 'Đăng ký';

  @override
  String get email => 'Email';

  @override
  String get invalidEmail => 'Bạn đã nhập một địa chỉ email không hợp lệ.';

  @override
  String get username => 'Tên người dùng';

  @override
  String get usernameHint => 'Ví dụ: mọt sách';

  @override
  String get usernameLengthError => 'Ít nhất 4 ký tự.';

  @override
  String get usernameSpaceError => 'Không thể chứa dấu cách.';

  @override
  String get password => 'Mật khẩu';

  @override
  String get passwordLengthError => 'Ít nhất 6 ký tự.';

  @override
  String get gender => 'Giới tính';

  @override
  String get female => 'Nữ';

  @override
  String get male => 'Nam';

  @override
  String get preferNotToSay => 'Không muốn nói';

  @override
  String get birthDate => 'Ngày sinh';

  @override
  String get select => 'chọn';

  @override
  String get or => 'hoặc';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Bạn chưa có tài khoản? Đăng ký';

  @override
  String get haveAccountLogin => 'Đã có tài khoản? Đăng nhập';

  @override
  String get oneLastStep => 'Một bước cuối cùng! 🎉';

  @override
  String get completeInfoToContinue =>
      'Hoàn thành thông tin của bạn để tiếp tục.';

  @override
  String get chooseUsername => 'Chọn tên người dùng';

  @override
  String get completeRegistration => 'Hoàn tất đăng ký';

  @override
  String get loginNeededTitle => 'Yêu cầu đăng nhập';

  @override
  String get loginNeededSubtitle =>
      'Bạn cần đăng nhập để thực hiện hành động này.';

  @override
  String get signInWithGoogle => 'Đăng nhập bằng Google';

  @override
  String get signInWithApple => 'Đăng nhập bằng Apple';

  @override
  String get otherLoginOptions => 'Tùy chọn đăng nhập khác';

  @override
  String get writerPortal => 'CỔNG NGƯỜI VIẾT';

  @override
  String get continuingStories => 'ĐANG TIẾP TỤC';

  @override
  String get completedStories => 'ĐÃ HOÀN THÀNH';

  @override
  String get saving => 'ĐANG LƯU...';

  @override
  String get storyPublished => 'CÂU CHUYỆN ĐƯỢC XUẤT BẢN!';

  @override
  String get draftCreated => 'BẢN DỰ THẢO ĐƯỢC TẠO!';

  @override
  String get writeNewStory => 'VIẾT CÂU CHUYỆN MỚI';

  @override
  String get noCompletedStories => 'Bạn chưa có câu chuyện nào hoàn chỉnh.';

  @override
  String get noStoriesYet => 'Bạn chưa có câu chuyện nào';

  @override
  String get untitled => 'KHÔNG CÓ TÊN';

  @override
  String get draft => 'BẢN THẢO';

  @override
  String get createNewStory => 'TẠO CÂU CHUYỆN MỚI';

  @override
  String get create => 'TẠO';

  @override
  String get selectCover => 'CHỌN BÌA';

  @override
  String get storyTitleLabel => 'TÊN CÂU CHUYỆN';

  @override
  String get categoriesLabel => 'LOẠI (CHỈ CHỌN 1)';

  @override
  String get selectCategory => 'CHỌN DANH MỤC';

  @override
  String get selectCategorySingle => 'CHỌN DANH MỤC (CHỈ 1)';

  @override
  String get heroes => 'anh hùng';

  @override
  String get addCharacterName => 'THÊM TÊN NHÂN VẬT';

  @override
  String get targetAudience => 'ĐỐI TƯỢNG MỤC TIÊU';

  @override
  String get adultLabel => 'NGƯỜI LỚN (18+)';

  @override
  String get descriptionIntro => 'MÔ TẢ/ GIỚI THIỆU';

  @override
  String get writeIntroWithAI => 'Viết phần giới thiệu bằng AI';

  @override
  String get summaryHint =>
      'Viết đoạn giới thiệu hoặc tóm tắt lôi cuốn người đọc...';

  @override
  String get addTagHint => 'Thêm thẻ (Nhấn Enter)';

  @override
  String get copyrights => 'BẢN QUYỀN';

  @override
  String get copyrightType => 'LOẠI BẢN QUYỀN';

  @override
  String get allRightsReserved => 'Đã đăng ký Bản quyền';

  @override
  String get allRightsReservedDesc =>
      'Tác giả sở hữu tất cả các quyền đối với tác phẩm này. Không có phần nào của nó có thể được sao chép mà không được phép.';

  @override
  String get publicDomain => 'Miền công cộng';

  @override
  String get publicDomainDesc =>
      'Tác phẩm này không có hạn chế về bản quyền. Bất cứ ai cũng có thể sử dụng, sửa đổi và phân phối nó.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Ghi công)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Những người khác có thể chia sẻ và chuyển thể tác phẩm này miễn là họ ghi công phù hợp cho tác giả.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (Phi thương mại)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Những người khác có thể chia sẻ và điều chỉnh tác phẩm này chỉ cho mục đích phi thương mại, kèm theo tín dụng.';

  @override
  String get copyrightAccept =>
      'Tôi đã đọc các quy định về bản quyền và tôi đồng ý rằng câu chuyện của tôi là nguyên bản.';

  @override
  String get aiRequirementWarning =>
      'Vui lòng nhập Tiêu đề, Danh mục và ít nhất một Ký tự cho AI.';

  @override
  String get aiGenerating => 'AI đang viết phần giới thiệu câu chuyện... 🤖';

  @override
  String get introCreated => 'Đã tạo phần giới thiệu! ✨';

  @override
  String get aiNoResponse => 'AI không thể trả lời.';

  @override
  String get draftManagement => 'QUẢN LÝ DỰ THẢO';

  @override
  String get published => 'ĐÃ XUẤT BẢN';

  @override
  String get completed => 'ĐÃ HOÀN THÀNH';

  @override
  String get storyCompletedMsg =>
      'Câu chuyện sẽ được đánh dấu là HOÀN THÀNH.\nĐiều này cho thấy câu chuyện đã kết thúc và sẽ không có chương mới.\n\nCâu chuyện sẽ chuyển sang tab \'Đã hoàn thành\'.';

  @override
  String get storyContinuingMsg =>
      'Câu chuyện sẽ được đánh dấu là ĐANG ĐANG ĐANG và được chuyển sang tab \'Đang diễn ra\'.';

  @override
  String get completeStoryQuestion => 'Câu chuyện hoàn chỉnh?';

  @override
  String get continueStoryQuestion => 'Tiếp tục câu chuyện?';

  @override
  String get storyCompletedSuccess => 'Câu chuyện đã hoàn thành! 🎉';

  @override
  String get storyReactivated => 'Câu chuyện đã được kích hoạt lại.';

  @override
  String get editStoryDetails => 'Chỉnh sửa chi tiết câu chuyện';

  @override
  String get isStoryPaidQuestion => 'Câu chuyện này sẽ được trả tiền?';

  @override
  String get publishing => 'Đang xuất bản...';

  @override
  String get storyPublishedSuccess => 'Truyện đã xuất bản!';

  @override
  String get chapterUpdated => 'Chương được cập nhật!';

  @override
  String get chapterAdded => 'Đã thêm chương';

  @override
  String get wordCountBonus => '🌟 Hơn 1000 từ! Điểm kiếm được.';

  @override
  String get chapterDeleted => 'Đã xóa chương.';

  @override
  String get deleteStoryQuestion => 'XÓA CÂU CHUYỆN?';

  @override
  String get deleteStoryWarning =>
      'Không thể hoàn tác hành động này.\n\n- Câu chuyện sẽ bị xóa khỏi cơ sở dữ liệu.\n- Tất cả các chương sẽ bị xóa.\n- Nó sẽ bị xóa khỏi thư viện của độc giả.\n\nBạn có chắc không?';

  @override
  String get yesDelete => 'Có, Xóa';

  @override
  String get generalStats => 'THỐNG KÊ CHUNG';

  @override
  String get totalWords => 'TỔNG TỪ';

  @override
  String get totalComments => 'TỔNG BÌNH LUẬN';

  @override
  String get totalLikes => 'TỔNG LƯỢT THÍCH';

  @override
  String get readDuration => 'THỜI GIAN ĐỌC';

  @override
  String get chapterInteractionAnalysis => 'CHƯƠNG PHÂN TÍCH TƯƠNG TÁC';

  @override
  String get mostRatedChapter => 'CHƯƠNG ĐƯỢC ĐÁNH GIÁ NHẤT';

  @override
  String get mostCommentedChapter => 'CHƯƠNG ĐƯỢC BÌNH LUẬN NHIỀU NHẤT';

  @override
  String get scopeAnalysis => 'PHÂN TÍCH PHẠM VI';

  @override
  String get longestChapter => 'CHƯƠNG DÀI NHẤT';

  @override
  String get shortestChapter => 'CHƯƠNG NGẮN NHẤT';

  @override
  String get noData => 'Không có dữ liệu';

  @override
  String get noChaptersAdded => 'CHƯA CÓ CHƯƠNG ĐƯỢC THÊM.';

  @override
  String get scheduled => 'ĐÃ LẬP LỊCH';

  @override
  String get publishToAddChapters => 'XUẤT CÂU CHUYỆN ĐẦU TIÊN ĐỂ THÊM CHƯƠNG.';

  @override
  String get writeNewChapter => 'VIẾT CHƯƠNG MỚI';

  @override
  String get untitledChapter => 'Chương không có tiêu đề';

  @override
  String get editorLoadError => 'Lỗi tải trình soạn thảo';

  @override
  String get chapterUpper => 'CHƯƠNG';

  @override
  String get aiWriterAssistant => '✨ Trợ lý nhà văn AI';

  @override
  String get continueStory => 'Tiếp tục câu chuyện';

  @override
  String get aiContinueDesc => 'Phân tích các chương trước và tiếp tục.';

  @override
  String get createDraftScene => 'Tạo bản nháp/cảnh';

  @override
  String get aiDraftDesc => 'Đưa ra chủ đề và nhân vật, tạo cảnh.';

  @override
  String get fixGrammar => 'Sửa lỗi ngữ pháp và dòng chảy';

  @override
  String get aiFixDesc => 'Chỉnh sửa văn bản hiện tại.';

  @override
  String get sceneCreator => 'Người tạo cảnh';

  @override
  String get sceneTopic => 'Cảnh Chủ đề / Sự kiện';

  @override
  String get sceneTopicHint => 'Ví dụ: Ahmed tìm thấy một chiếc rương cũ...';

  @override
  String get sceneCharacters => 'Nhân vật trong Cảnh';

  @override
  String get sceneCharactersHint => 'Ví dụ: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Đọc các chương trước và tiếp tục... 📖';

  @override
  String get storyContinued => 'Câu chuyện tiếp tục! ✨';

  @override
  String get turkish => 'tiếng Thổ Nhĩ Kỳ';

  @override
  String get english => 'Tiếng Anh';

  @override
  String get russian => 'tiếng Nga';

  @override
  String get german => 'tiếng Đức';

  @override
  String get french => 'người Pháp';

  @override
  String get spanish => 'tiếng Tây Ban Nha';

  @override
  String get italian => 'người Ý';

  @override
  String get aiThinking => 'AI đang suy nghĩ... 🤖';

  @override
  String get added => 'Đã thêm';

  @override
  String get aiResults => 'Kết quả AI';

  @override
  String get publishingOptions => 'Tùy chọn xuất bản';

  @override
  String get publishNow => 'Xuất bản ngay';

  @override
  String get publishNowDesc => 'Chương sẽ hiển thị ngay lập tức.';

  @override
  String get schedulePublish => 'Lên lịch xuất bản';

  @override
  String get schedulePublishDesc => 'Cuộn để chọn ngày và giờ.';

  @override
  String get selectDate => 'Chọn ngày';

  @override
  String get deleteChapter => 'Xóa chương';

  @override
  String get deleteChapterConfirm => 'Bạn có chắc chắn muốn xóa chương này?';

  @override
  String get draftSaved => 'Đã lưu bản nháp.';

  @override
  String get editChapter => 'Chỉnh sửa chương';

  @override
  String get newChapter => 'Chương mới';

  @override
  String get chapterTitleLabel => 'Tiêu đề chương';

  @override
  String wordCount(int count) {
    return '$count Từ';
  }

  @override
  String get attention => 'CHÚ Ý!';

  @override
  String get seederWarning =>
      'Điều này sẽ thêm 50 người dùng và hàng trăm câu chuyện vào cơ sở dữ liệu. Tiếp tục?';

  @override
  String get seederSuccess => 'Dữ liệu thử nghiệm được tạo thành công!';

  @override
  String get fixingData => 'Đang sửa dữ liệu... Vui lòng đợi.';

  @override
  String get dataFixed =>
      'Đã sửa dữ liệu thành công! Bạn có thể tìm kiếm ngay bây giờ.';

  @override
  String get logoUpdated => 'BIỂU TƯỢNG CẬP NHẬT!';

  @override
  String get logoReset => 'ĐẶT LẠI VỀ LOGO MẶC ĐỊNH.';

  @override
  String get paymentSuccess => 'THANH TOÁN THÀNH CÔNG.';

  @override
  String get requestRejected => 'YÊU CẦU BỊ TỪ CHỐI';

  @override
  String get userVerified =>
      'NGƯỜI DÙNG ĐƯỢC XÁC MINH! Tick ​​xanh được đưa ra.';

  @override
  String get featuredLimitError => 'BẠN CHỈ CÓ THỂ THÊM 5 SÁCH ĐỂ TRÌNH BÀY.';

  @override
  String get addedToFeatured => 'SÁCH ĐƯỢC THÊM VÀO TRÌNH BÀY!';

  @override
  String get removedFromFeatured => 'SÁCH BỊ XÓA Khỏi TRÌNH TRÌNH!';

  @override
  String get addNewPackage => 'THÊM GÓI MỚI';

  @override
  String get editPackage => 'GÓI CHỈNH SỬA';

  @override
  String get coinAmountHint => 'SỐ TIỀN XU (Ví dụ: 100)';

  @override
  String get priceHint => 'GIÁ (TL) (Ví dụ: 39,99)';

  @override
  String get deleteConfirmation => 'Xóa xác nhận';

  @override
  String get packageDeleteWarning => 'GÓI NÀY SẼ BỊ XÓA KHỎI CỬA HÀNG.';

  @override
  String get adminPanel => 'BẢNG QUẢN TRỊ';

  @override
  String get dashboard => 'BẢNG ĐIỀU KHIỂN';

  @override
  String get sales => 'BÁN HÀNG';

  @override
  String get payments => 'THANH TOÁN';

  @override
  String get approvals => 'PHÊ DUYỆT';

  @override
  String get store => 'CỬA HÀNG';

  @override
  String get showcase => 'TRÌNH DUYỆT';

  @override
  String get settings => 'CÀI ĐẶT';

  @override
  String get generalStatus => 'TÌNH TRẠNG CHUNG';

  @override
  String get totalRevenue => 'TỔNG DOANH THU';

  @override
  String get totalExpense => 'TỔNG CHI PHÍ';

  @override
  String get netProfit => 'LỢI NHUẬN RÒNG';

  @override
  String get totalSales => 'TỔNG DOANH THU';

  @override
  String get paidRequests => 'YÊU CẦU TRẢ TIỀN';

  @override
  String get databaseTools => 'CÔNG CỤ CƠ SỞ DỮ LIỆU';

  @override
  String get createTestData => 'TẠO DỮ LIỆU KIỂM TRA (50 NGƯỜI DÙNG)';

  @override
  String get fixData => 'CỐ ĐỊNH DỮ LIỆU HIỆN CÓ (Thêm Từ Khóa)';

  @override
  String get searchNameOrEmail => 'TÌM KIẾM TÊN HOẶC EMAIL';

  @override
  String get noRecordFound => 'KHÔNG TÌM THẤY BẢN GHI.';

  @override
  String get noRequests => 'KHÔNG KHIẾU NẠI.';

  @override
  String get noPendingRequests => 'KHÔNG ĐANG KHIẾU NẠI.';

  @override
  String get noEmail => 'KHÔNG CÓ EMAIL';

  @override
  String get noPackagesAdd => 'KHÔNG CÓ GÓI. THÊM (+)';

  @override
  String get codexCoin => 'ĐỒNG CODEX';

  @override
  String get searchBookTitle => 'TÌM TÊN SÁCH...';

  @override
  String get bookNotFound => 'KHÔNG TÌM THẤY SÁCH.';

  @override
  String showcaseNumber(int number) {
    return 'Số trưng bày: $number';
  }

  @override
  String get addToShowcase => 'THÊM VÀO TRANG TRÌNH';

  @override
  String get full5of5 => 'ĐẦY ĐỦ (5/5)';

  @override
  String get appearanceLogo => 'HÌNH THỨC & LOGO';

  @override
  String get currentLogo => 'LOGO HIỆN TẠI';

  @override
  String get uploadLogo => 'TẢI Logo lên';

  @override
  String get resetToDefault => 'ĐẶT LẠI VỀ MẶC ĐỊNH';

  @override
  String logoSize(int size) {
    return 'KÍCH THƯỚC BIỂU TƯỢNG: ${size}px';
  }

  @override
  String get themeColors => 'MÀU SẮC CHỦ ĐỀ';

  @override
  String get primaryColor => 'Màu cơ bản';

  @override
  String get backgroundColor => 'MÀU NỀN';

  @override
  String get pickColor => 'Chọn màu';

  @override
  String get editorsChoice => 'LỰA CHỌN CỦA BIÊN TẬP';

  @override
  String get readNow => 'ĐỌC NGAY';

  @override
  String get storiesOfTheDay => 'CÂU CHUYỆN TRONG NGÀY 📅';

  @override
  String get completedStoriesSection => 'CÂU CHUYỆN ĐÃ HOÀN THÀNH ✅';

  @override
  String get codexPicks => 'LỰA CHỌN CODEX ✨';

  @override
  String get immersiveStories => 'CÂU CHUYỆN Đắm chìm 😲';

  @override
  String get codexOriginals => 'BẢN GỐC CODEX';

  @override
  String get popularTrend => 'PHỔ BIẾN & XU HƯỚNG';

  @override
  String get browseCategories => 'DUYỆT DANH MỤC';

  @override
  String get homeTab => 'Trang chủ';

  @override
  String get exploreTab => 'KHÁM PHÁ';

  @override
  String get writeTab => 'Viết';

  @override
  String get libraryTab => 'THƯ VIỆN';

  @override
  String get profileTab => 'HỒ SƠ';

  @override
  String get codexAiEnabled => 'Đã kích hoạt CODEX AI';

  @override
  String get aiRequirementTitle => '💡 Yêu cầu hệ thống';

  @override
  String get aiRequirementBody =>
      'Codex AI là trí thông minh hiệu suất cao cho phép tương tác theo thời gian thực với các nhân vật trong câu chuyện. Để có trải nghiệm tốt nhất, chúng tôi khuyên bạn nên sử dụng các thông số kỹ thuật sau:';

  @override
  String get aiWarningRisk =>
      '⚠️ Cảnh báo: Các thiết bị có yêu cầu dưới đây có thể gặp tình trạng lag hoặc treo máy không mong muốn.';

  @override
  String get aiMinRam => '• RAM tối thiểu 4GB (khuyên dùng 6GB+)';

  @override
  String get aiGpuRequired => '• GPU có hỗ trợ OpenCL';

  @override
  String get startAiChat => 'Bắt đầu trò chuyện AI';

  @override
  String get writersOfWeek => 'NHÀ VIẾT CỦA TUẦN';

  @override
  String get mostActive => 'HOẠT ĐỘNG NHẤT';

  @override
  String get continueReading => 'TIẾP TỤC ĐỌC';

  @override
  String get whereYouLeftOff => 'Nơi bạn đã dừng lại';

  @override
  String get noStories => 'Chưa có câu chuyện nào.';

  @override
  String get writersFlow => 'Dòng chảy của nhà văn';

  @override
  String get storyDownloading => 'Đang tải xuống câu chuyện...';

  @override
  String get downloadComplete => 'Tải xuống hoàn tất!';

  @override
  String get deleteConfirmationTitle => 'Xóa?';

  @override
  String get deleteConfirmationBody =>
      'Câu chuyện này sẽ bị xóa khỏi thiết bị của bạn.';

  @override
  String get downloadsDeleted => 'Tải xuống đã bị xóa.';

  @override
  String get addedToLibrary => 'Đã thêm vào Thư viện!';

  @override
  String get removedFromLibrary => 'Đã xóa khỏi Thư viện.';

  @override
  String get offlineWarning =>
      'Không có internet và câu chuyện không được tải xuống.';

  @override
  String get offlineSelectChapter =>
      'Chế độ ngoại tuyến: Vui lòng chọn một chương.';

  @override
  String get noChapters => 'Chưa có chương nào.';

  @override
  String get chapter => 'chương';

  @override
  String get chapters => 'chương';

  @override
  String get chapterNotDownloaded => 'Chương này chưa được tải xuống!';

  @override
  String get lockedChapter => 'Chương bị khóa';

  @override
  String get lockedContentWarning =>
      'Đây là nội dung gốc của Codex. Bạn phải mở khóa để đọc.';

  @override
  String get unlock => 'Mở khóa';

  @override
  String get unlockCost => 'Chi phí: 5 xu';

  @override
  String get chapterUnlockedEnjoy => 'Chương đã được mở khóa! Thưởng thức.';

  @override
  String get insufficientCoins => 'Không đủ xu';

  @override
  String get insufficientCoinsBody => 'Bạn không có đủ số dư. Đi đến cửa hàng?';

  @override
  String get goToStore => 'Đi đến cửa hàng';

  @override
  String get tipSent => 'Mẹo đã được gửi!';

  @override
  String get supportAuthor => 'Hỗ trợ tác giả';

  @override
  String get supportAuthorBody =>
      'Nếu bạn thích câu chuyện này, bạn có thể gửi Xu để ủng hộ tác giả.';

  @override
  String get likes => 'Lượt thích';

  @override
  String get comments => 'Bình luận';

  @override
  String get views => 'lượt xem';

  @override
  String get readingTime => 'đọc tối thiểu';

  @override
  String get offlineMode => 'Chế độ ngoại tuyến';

  @override
  String get storyDownloadedOfflineMsg =>
      'Câu chuyện này đã được tải xuống. Bạn có thể bắt đầu đọc.';

  @override
  String get deleteOfflineData => 'Xóa câu chuyện (Dữ liệu ngoại tuyến)';

  @override
  String get noInternetOrStoryNotFound =>
      'Không có internet hoặc câu chuyện không được tìm thấy.';

  @override
  String get author => 'tác giả';

  @override
  String get noSummary => 'Không có tóm tắt.';

  @override
  String get summary => 'Tóm tắt';

  @override
  String get characters => 'Anh hùng';

  @override
  String get adultWarning => 'NGƯỜI LỚN (18+)';

  @override
  String get general => 'chung';

  @override
  String get copyrightUnknown => 'Bản quyền không xác định';

  @override
  String get startReading => 'Bắt đầu đọc';

  @override
  String get youMayAlsoLike => 'Có Thể Bạn Cũng Thích';

  @override
  String get cost5Coins => 'Chi phí: 5 xu';

  @override
  String get chapterUnlockedMsg => 'Chương đã được mở khóa! Thưởng thức.';

  @override
  String get tipSentMsg => 'Mẹo đã được gửi!';

  @override
  String get downloadCompleteMsg => 'Tải xuống hoàn tất!';

  @override
  String get insufficientBalance => 'KHÔNG ĐỦ CÂN BẰNG';

  @override
  String get tipSentSuccess => 'MẸO ĐÃ GỬI! 🎉';

  @override
  String get chapterLockedTitle => 'Chương đã bị khóa';

  @override
  String get chapterLockedDesc =>
      'Bạn phải mở khóa chương Codex Original này để đọc.';

  @override
  String get unlockWith5Coins => 'Mở khóa bằng 5 xu';

  @override
  String get addInlineComment => 'Thêm bình luận nội tuyến';

  @override
  String get commentedText => 'Văn bản đã bình luận:';

  @override
  String get yourComment => 'Bình luận của bạn:';

  @override
  String get writeYourOpinion => 'Viết ý kiến của bạn...';

  @override
  String get saveComment => 'Lưu bình luận';

  @override
  String get inlineCommentSaved => 'Đã lưu nhận xét nội tuyến!';

  @override
  String get chapterComments => 'Bình luận chương';

  @override
  String get inlineComments => 'Nhận xét nội tuyến';

  @override
  String get beFirstToComment => 'Hãy là người đầu tiên bình luận!';

  @override
  String get noInlineComments =>
      'Chưa có nhận xét nội tuyến nào. Chọn văn bản để thêm một!';

  @override
  String get writeChapterComment => 'Viết bình luận của bạn...';

  @override
  String get commentSent => 'Đã gửi bình luận!';

  @override
  String get appearanceSettings => 'Cài đặt giao diện';

  @override
  String get theme => 'chủ đề';

  @override
  String get dayTheme => 'ngày';

  @override
  String get sepiaTheme => 'màu nâu đỏ';

  @override
  String get nightTheme => 'Đêm';

  @override
  String get fontSize => 'Cỡ chữ';

  @override
  String get fontType => 'Loại phông chữ';

  @override
  String get defaultFont => 'Mặc định';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Không gian đơn';

  @override
  String get supportWriterTitle => 'NGƯỜI VIẾT HỖ TRỢ 🎁';

  @override
  String get supportWriterDesc => 'Gửi tiền xu để cảm ơn tác giả.';

  @override
  String get editProfile => 'CHỈNH SỬA HỒ SƠ';

  @override
  String get setProfilePic => 'Đặt ảnh hồ sơ';

  @override
  String get setCoverPic => 'Đặt ảnh bìa';

  @override
  String get usernameError =>
      'Tên người dùng phải có ít nhất 4 ký tự và không có dấu cách.';

  @override
  String get basicInfo => 'THÔNG TIN CƠ BẢN';

  @override
  String get displayName => 'TÊN HIỂN THỊ';

  @override
  String get usernameLabel => 'TÊN NGƯỜI DÙNG';

  @override
  String get bioLabel => 'SINH HỌC';

  @override
  String get details => 'CHI TIẾT';

  @override
  String get location => 'VỊ TRÍ';

  @override
  String get birthDateLabel => 'NGÀY SINH (DD-MM-YYYY)';

  @override
  String get writingStyle => 'Phong cách viết';

  @override
  String get website => 'TRANG WEB';

  @override
  String get favGenre => 'Thể loại yêu thích';

  @override
  String get updateFullStory => 'Cập nhật toàn bộ câu chuyện';

  @override
  String get updated => 'Đã cập nhật!';

  @override
  String get writerWallet => 'Ví nhà văn 💰';

  @override
  String get pleaseLogin => 'Vui lòng đăng nhập.';

  @override
  String get walletNotFound => 'Không tìm thấy dữ liệu ví.';

  @override
  String get activateWallet => 'Kích hoạt Ví';

  @override
  String get totalEarnings => 'Tổng thu nhập';

  @override
  String get earned => 'kiếm được';

  @override
  String get commission => 'Hoa hồng';

  @override
  String get net => 'mạng lưới';

  @override
  String get withdrawMoney => 'Rút tiền';

  @override
  String get lastTransactions => 'Giao dịch cuối cùng';

  @override
  String get noTransactions => 'Chưa có giao dịch nào.';

  @override
  String get boughtChapter => 'đã mua một chương';

  @override
  String get withdrawalRequest => 'Yêu cầu rút tiền';

  @override
  String withdrawableAmount(double amount) {
    return 'Có thể rút: $amount ₺';
  }

  @override
  String get fullName => 'Tên đầy đủ';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Số tiền (TL)';

  @override
  String get submitRequest => 'Gửi yêu cầu';

  @override
  String get requestReceived => 'Đã nhận được yêu cầu rút tiền!';

  @override
  String get newFollower => 'Người theo dõi mới 🎉';

  @override
  String get startedFollowingYou => 'đã bắt đầu theo dõi bạn!';

  @override
  String get unfollow => 'HỦY THEO DÕI';

  @override
  String get follow => 'Theo dõi';

  @override
  String get weeklyRank => 'XẾP HẠNG HÀNG TUẦN';

  @override
  String youAreRanked(int rank) {
    return 'BẠN ĐƯỢC XẾP HẠNG #$rank';
  }

  @override
  String get readingStats => 'THỐNG KÊ ĐỌC';

  @override
  String get words => 'TỪ';

  @override
  String get books => 'SÁCH';

  @override
  String get points => 'ĐIỂM';

  @override
  String get streak => 'VÒI';

  @override
  String get badgeCollection => 'BỘ SƯU TẬP HUY HIỆU';

  @override
  String get favGenres => 'THỂ LOẠI YÊU THÍCH';

  @override
  String get viewTable => 'XEM BẢNG';

  @override
  String get stories => 'CÂU CHUYỆN';

  @override
  String get boards => 'BẢNG';

  @override
  String get achievements => 'THÀNH TÍCH';

  @override
  String get about => 'GIỚI THIỆU';

  @override
  String get addNewPhoto => 'THÊM ẢNH MỚI';

  @override
  String get uploading => 'Đang tải lên...';

  @override
  String get boardEmpty => 'BAN TRỐNG';

  @override
  String get sharePhoto => 'CHIA SẺ ẢNH';

  @override
  String get writeDescription => 'Viết mô tả...';

  @override
  String get fastUploadStarted => 'Quá trình tải lên nhanh chóng đã bắt đầu...';

  @override
  String get success => 'THÀNH CÔNG!';

  @override
  String get deletePhotoWarning =>
      'Ảnh này sẽ bị xóa vĩnh viễn khỏi bảng của bạn.';

  @override
  String get photoDeleted => 'Đã xóa ảnh.';

  @override
  String get wordHunter => 'THỢ SĂN TỪ';

  @override
  String get chapterBeast => 'CHƯƠNG THÚ VẬT';

  @override
  String get masterWriter => 'BÀI VIẾT CHỦ';

  @override
  String get wordWizard => 'TUYỆT VỜI TỪ';

  @override
  String get commentator => 'BÌNH LUẬN';

  @override
  String get critic => 'TIÊU CHUẨN';

  @override
  String get phenomenon => 'Hiện tượng';

  @override
  String get explorer => 'nhà thám hiểm';

  @override
  String get streakCatcher => 'MÁY BẮT DÒNG';

  @override
  String get librarian => 'THƯ VIỆN';

  @override
  String noStoriesInCat(String category) {
    return 'Không có câu chuyện nào trong \'$category\'.';
  }

  @override
  String get messages => 'Tin nhắn';

  @override
  String get noMessagesYet => 'Chưa có tin nhắn nào.';

  @override
  String get searchUser => 'Tìm kiếm người dùng...';

  @override
  String get userNotFound => 'Không tìm thấy người dùng';

  @override
  String get noChatHistory => 'Không có lịch sử. Nói xin chào! 👋';

  @override
  String get photoMessage => '📷 Ảnh';

  @override
  String get writeMessage => 'Viết tin nhắn...';

  @override
  String get rooms => 'Phòng';

  @override
  String get pinnedMessages => 'Tin nhắn được ghim';

  @override
  String slowModeHint(int count) {
    return 'Đang hoạt động ở chế độ chậm (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Tin nhắn trong $roomName...';
  }

  @override
  String get searchMessagesHint => 'Tìm kiếm trong tin nhắn...';

  @override
  String get channelType => 'Loại kênh';

  @override
  String get generalChannel => 'Chung (Mọi người đều có thể đăng)';

  @override
  String get announcementChannel => 'Kênh thông báo';

  @override
  String get onlyAdminsCanPost => 'Chỉ quản trị viên mới có thể đăng bài.';

  @override
  String get channelName => 'Tên kênh';

  @override
  String get readingBuddy => 'Bạn đọc';

  @override
  String get matchModeClosed => 'Chế độ trận đấu đã đóng';

  @override
  String get matchModeDesc =>
      'Kích hoạt hệ thống kết hợp để gặp gỡ những người đọc cùng sách với bạn.\n\nẢnh và sở thích của bạn sẽ đóng vai trò là thẻ của bạn.';

  @override
  String get startMatching => 'Bắt đầu khớp';

  @override
  String get whoAreYouLookingFor => 'Bạn đang tìm kiếm ai?';

  @override
  String get everyone => 'mọi người';

  @override
  String get matchFound => '🔥 ĐÃ TÌM THẤY TRẬN ĐẤU!';

  @override
  String matchedWith(String name) {
    return 'Bạn đã khớp với $name!';
  }

  @override
  String get startChattingDesc =>
      'Bạn có thể bắt đầu trò chuyện trong màn hình Tin nhắn.';

  @override
  String get keepSwiping => 'Tiếp tục vuốt';

  @override
  String get writeMessageBtn => 'Viết tin nhắn';

  @override
  String get noOneLeft => 'Hiện tại không còn trận đấu nào nữa.';

  @override
  String noOneInCat(String category) {
    return 'Không tìm thấy ai trong $category.';
  }

  @override
  String get resetHistoryRetry => 'Đặt lại lịch sử & thử lại';

  @override
  String get sameBookReason => 'Đọc cùng một cuốn sách 📖';

  @override
  String get commonInterestsReason => 'Sở thích chung 🎭';

  @override
  String get discoverNewReason => 'Khám phá người mới 👋';

  @override
  String get myLibrary => 'THƯ VIỆN CỦA TÔI';

  @override
  String get downloads => 'TẢI XUỐNG';

  @override
  String get libraryEmpty =>
      'Thư viện trống rỗng.\nThêm câu chuyện từ Khám phá!';

  @override
  String get downloadsEmpty =>
      'Không có tải xuống.\nBạn có thể tải xuống từ chi tiết câu chuyện.';

  @override
  String get deletingAllNotifications => 'Đang xóa tất cả thông báo...';

  @override
  String get noNotificationsToDelete => 'Không có thông báo để xóa.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count thông báo đã bị xóa.';
  }

  @override
  String deleteError(String error) {
    return 'Lỗi xóa: $error';
  }

  @override
  String get notifications => 'Thông báo';

  @override
  String get deleteAllConfirm => 'Xóa tất cả';

  @override
  String get deleteAllWarning =>
      'Tất cả các thông báo sẽ bị xóa. Bạn có chắc không?';

  @override
  String get profileInfoMissing =>
      'Thiếu thông tin hồ sơ. Lỗi đăng ký thông báo.';

  @override
  String get noNotifications => 'Chưa có thông báo nào.';

  @override
  String get newChapterPrefix => 'Chương mới:';

  @override
  String get newInlineCommentTitle => 'Bình luận nội tuyến mới 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name đã nhận xét về lựa chọn của bạn.';
  }

  @override
  String get deleteAccountWarning =>
      'Nếu bạn đăng nhập trong vòng 30 ngày, bạn có thể khôi phục tài khoản của mình.\nSau 30 ngày, tất cả dữ liệu sẽ bị XÓA VĨNH VIỄN.';

  @override
  String get continueBtn => 'TIẾP TỤC';

  @override
  String get securityCheck => 'KIỂM TRA AN NINH';

  @override
  String get enterPasswordConfirm => 'Vui lòng nhập mật khẩu để xác nhận.';

  @override
  String get verificationRequest => 'YÊU CẦU XÁC MINH';

  @override
  String get verificationRequestDesc =>
      'Bạn có xác nhận tài khoản của bạn là nguyên bản và đáng chú ý không?\n\nMột yêu cầu sẽ được tạo trong Bảng quản trị.';

  @override
  String get submitApplication => 'NỘP ĐƠN';

  @override
  String get applicationSent => 'Đơn đăng ký đã được gửi thành công!';

  @override
  String get verifiedAccount => 'TÀI KHOẢN ĐƯỢC XÁC MINH';

  @override
  String get applicationUnderReview => 'ĐƠN ĐĂNG KÝ ĐANG XEM XÉT';

  @override
  String get requestVerification => 'YÊU CẦU XÁC MINH';

  @override
  String get account => 'TÀI KHOẢN';

  @override
  String get logout => 'ĐĂNG NHẬP';

  @override
  String get codexStore => 'Cửa hàng Codex 💎';

  @override
  String get webPaymentNotSupported => 'Thanh toán qua web không được hỗ trợ';

  @override
  String get useMobileForCoins =>
      'Vui lòng sử dụng ứng dụng di động của chúng tôi để mua xu hoặc xem quảng cáo.';

  @override
  String get paymentFailed => 'Thanh toán không thành công.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Thành công! $amount Đã nạp xu.';
  }

  @override
  String get freeCoin => 'Tiền miễn phí';

  @override
  String get watchAdEarnCoin => 'Xem quảng cáo, kiếm 1 xu!';

  @override
  String get watch => 'XEM';

  @override
  String get googlePlayPackages => 'Gói Google Play';

  @override
  String get appStorePackages => 'Gói cửa hàng ứng dụng';

  @override
  String get productNotFound => 'Không tìm thấy sản phẩm.';

  @override
  String get storeConnectionFailed => 'Kết nối cửa hàng không thành công.';

  @override
  String get leaderboard => 'Bảng xếp hạng 🏆';

  @override
  String get metricWord => 'từ';

  @override
  String get metricRating => 'Đánh giá';

  @override
  String get metricFollower => 'Người theo dõi';

  @override
  String shareImageText(String url) {
    return 'Hãy xem điều này trên ứng dụng Codex: $url';
  }

  @override
  String get ended => 'KẾT THÚC';

  @override
  String get continueReadingBtn => 'Tiếp tục đọc';

  @override
  String get newMatchGreeting => 'Đó là một trận đấu! Nói xin chào 👋';

  @override
  String get ongoing => 'Đang thực hiện';

  @override
  String get newStory => 'Truyện mới';

  @override
  String get categorySelectLabel => 'Lựa chọn danh mục';

  @override
  String get youngAdult => 'thanh niên trưởng thành';

  @override
  String get newAdult => 'Người lớn mới';

  @override
  String get adult => 'Người lớn';

  @override
  String get createStoryTitle => 'Tạo câu chuyện';

  @override
  String get createButton => 'Tạo';

  @override
  String get coverSelect => 'Chọn bìa';

  @override
  String get pickCategory => 'Chọn danh mục';

  @override
  String get addCharacterLabel => 'Thêm nhân vật';

  @override
  String get targetAudienceLabel => 'Đối tượng mục tiêu';

  @override
  String get descriptionIntroLabel => 'Giới thiệu/Mô tả';

  @override
  String get aiIntroButton => 'Viết phần giới thiệu bằng AI';

  @override
  String get introHint => 'Giới thiệu ngắn gọn câu chuyện của bạn...';

  @override
  String get addTagLabel => 'Thêm thẻ';

  @override
  String get copyrightsLabel => 'Bản quyền';

  @override
  String get copyrightTypeLabel => 'Loại bản quyền';

  @override
  String get copyrightAcceptLabel => 'Tôi chấp nhận bản quyền và các quy tắc.';

  @override
  String get searchHint => 'Tìm kiếm sách, chủ đề hoặc thẻ...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Tìm kiếm trong $categoryName...';
  }

  @override
  String get works => 'Tác phẩm';

  @override
  String get woman => 'người phụ nữ';

  @override
  String get man => 'người đàn ông';

  @override
  String get startChatting => 'Bắt đầu trò chuyện';

  @override
  String get matchScreenTitle => 'Màn hình trận đấu';

  @override
  String get filter => 'Lọc';

  @override
  String get noMatchesLeft => 'Không còn trận đấu nào';

  @override
  String noMatchesFilter(String gender) {
    return 'Không có kết quả trùng khớp nào trong $gender';
  }

  @override
  String get resetHistory => 'Đặt lại lịch sử';

  @override
  String get notSpecified => 'Không được chỉ định';

  @override
  String get catAction => 'hành động';

  @override
  String get catSciFi => 'khoa học viễn tưởng';

  @override
  String get catDystopia => 'đen tối';

  @override
  String get catFantasy => 'Tưởng tượng';

  @override
  String get catTeen => 'Tiểu thuyết tuổi teen';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Phim kinh dị';

  @override
  String get catMystery => 'bí ẩn';

  @override
  String get catHorror => 'kinh dị';

  @override
  String get catWerewolf => 'Người sói';

  @override
  String get catNonFiction => 'Phi hư cấu';

  @override
  String get catHumor => 'hài hước';

  @override
  String get catParanormal => 'huyền bí';

  @override
  String get catRomance => 'lãng mạn';

  @override
  String get catSpiritual => 'tâm linh';

  @override
  String get catPoetry => 'Thơ';

  @override
  String get catHistorical => 'Tiểu thuyết lịch sử';

  @override
  String get catVampire => 'Ma cà rồng';

  @override
  String get catLiterary => 'Tiểu thuyết văn học';

  @override
  String get catFanfic => 'truyện cổ tích';

  @override
  String get catDrama => 'kịch';

  @override
  String get catFuturistic => 'tương lai';

  @override
  String get catClassics => 'Kinh điển';

  @override
  String get catBiography => 'Tiểu sử';

  @override
  String get catPhilosophy => 'Triết học';

  @override
  String get catNovella => 'tiểu thuyết ngắn';

  @override
  String get cantStopReading => 'Không thể ngừng đọc';

  @override
  String get home => 'Trang chủ';

  @override
  String get explore => 'Khám phá';

  @override
  String get write => 'Viết';

  @override
  String get library => 'Thư viện';

  @override
  String get profile => 'Hồ sơ';

  @override
  String get writersOfTheWeek => 'Nhà văn của tuần';

  @override
  String get downloaded => 'Đã tải xuống';

  @override
  String get emptyLibrary => 'Thư viện trống. Thêm câu chuyện mới từ Khám phá.';

  @override
  String get emptyDownloads => 'Chưa có câu chuyện nào được tải xuống.';

  @override
  String get sendTip => 'Gửi mẹo';

  @override
  String get profileTitle => 'Hồ sơ';

  @override
  String get followers => 'người theo dõi';

  @override
  String get following => 'Đang theo dõi';

  @override
  String get readingLists => 'BỘ SƯU TẬP';

  @override
  String get aboutMe => 'Giới thiệu về tôi';

  @override
  String get joined => 'Đã tham gia';

  @override
  String get logOut => 'ĐĂNG NHẬP';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get noWorksYet => 'Chưa có tác phẩm nào được chia sẻ.';

  @override
  String get noReadingLists => 'Chưa có danh sách đọc nào được tạo.';

  @override
  String get editProfileTitle => 'Chỉnh sửa hồ sơ';

  @override
  String get changeProfilePhoto => 'Thay đổi ảnh hồ sơ';

  @override
  String get changeCoverPhoto => 'Thay đổi ảnh bìa';

  @override
  String get enterUsername => 'Nhập tên người dùng';

  @override
  String get bioHint => 'Hãy mô tả ngắn gọn về bản thân bạn...';

  @override
  String get websiteHint => 'Liên kết trang web hoặc mạng xã hội';

  @override
  String get locationHint => 'Thành phố, Quốc gia';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get profileUpdated => 'Hồ sơ được cập nhật thành công!';

  @override
  String get uploadingImage => 'Đang tải hình ảnh lên...';

  @override
  String get imageUploadError => 'Lỗi tải lên hình ảnh.';

  @override
  String get enterValidUrl => 'Vui lòng nhập một URL hợp lệ.';

  @override
  String get createdBoards => 'Bảng đã tạo';

  @override
  String get earnedBadges => 'Huy hiệu đã kiếm được';

  @override
  String get totalPoints => 'Tổng số điểm';

  @override
  String get userBio => 'Tiểu sử người dùng';

  @override
  String get noBadgesYet => 'Chưa kiếm được huy hiệu nào.';

  @override
  String get supportButton => 'Hỗ trợ';

  @override
  String get sendGift => 'Gửi quà';

  @override
  String get gift => 'Quà tặng';

  @override
  String get supportConfirmTitle => 'Người viết hỗ trợ';

  @override
  String get supportConfirmMsg =>
      'Bạn có muốn gửi Xu để hỗ trợ câu chuyện này không?';

  @override
  String get giftSentThanks => 'Cảm ơn sự hỗ trợ của bạn! 🎁';

  @override
  String get onlineStatus => 'Trực tuyến';

  @override
  String get offlineStatus => 'Ngoại tuyến';

  @override
  String get typingStatus => 'Đang gõ...';

  @override
  String lastSeen(String time) {
    return 'Nhìn thấy lần cuối: $time';
  }

  @override
  String get typeSomething => 'Nhập nội dung nào đó...';

  @override
  String get deleteChatTitle => 'Xóa cuộc trò chuyện';

  @override
  String get deleteChatConfirm =>
      'Cuộc trò chuyện này sẽ bị xóa vĩnh viễn. Bạn có chắc không?';

  @override
  String get blockUserTitle => 'Chặn người dùng';

  @override
  String get blockUserConfirm => 'Bạn có chắc chắn muốn chặn người dùng này?';

  @override
  String get muteNotifications => 'Tắt tiếng thông báo';

  @override
  String get unmuteNotifications => 'Bật tiếng thông báo';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String get audioMessage => 'Tin nhắn âm thanh';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'tập tin';

  @override
  String get markAllRead => 'Đánh dấu tất cả là đã đọc';

  @override
  String get clearAll => 'Xóa tất cả';

  @override
  String get notificationSettings => 'Cài đặt thông báo';

  @override
  String newFollowerNotif(String name) {
    return '$name đã bắt đầu theo dõi bạn.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name thích câu chuyện của bạn: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name đã bình luận về câu chuyện của bạn.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Chương mới';
  }

  @override
  String get systemMessage => 'Thông báo hệ thống';

  @override
  String get earlier => 'Trước đó';

  @override
  String get newNotif => 'Mới';

  @override
  String get monthlyRank => 'Xếp hạng hàng tháng';

  @override
  String get allTimeRank => 'mọi lúc';

  @override
  String get topWriters => 'Nhà văn hàng đầu';

  @override
  String get topReaders => 'Người đọc hàng đầu';

  @override
  String get rankColumn => 'Xếp hạng';

  @override
  String get scoreColumn => 'Điểm';

  @override
  String get userColumn => 'người dùng';

  @override
  String get retention => 'giữ lại';

  @override
  String get audience => 'khán giả';

  @override
  String get avgReadingTime => 'Trung bình Thời gian đọc';

  @override
  String get readerRetention => 'Tỷ lệ giữ chân người đọc';

  @override
  String get ageGroups => 'Nhóm tuổi';

  @override
  String get dailyReadsTitle => 'Số lần đọc hàng ngày (14 ngày qua)';

  @override
  String get noDailyData => 'Chưa có dữ liệu hàng ngày.';

  @override
  String get dailyDataDesc =>
      'Bạn sẽ thấy biểu đồ dựa trên ngày ở đây khi quá trình đọc bắt đầu.';

  @override
  String get noReadingData => 'Chưa có dữ liệu đọc.';

  @override
  String get readingDataDesc =>
      'Biểu đồ sẽ xuất hiện khi người đọc đọc chương.';

  @override
  String get realReadingStats => 'Số liệu thống kê đọc thực tế theo chương';

  @override
  String get noAudienceData => 'Không đủ dữ liệu về đối tượng.';

  @override
  String get audienceDataDesc =>
      'Dữ liệu sẽ xuất hiện khi lượng khán giả tăng lên.';

  @override
  String get writerSubscription => 'Đăng ký nhà văn';

  @override
  String get subscribe => 'ĐĂNG KÝ';

  @override
  String get subscribed => 'Đã đăng ký';

  @override
  String subscriptionInfo(int amount) {
    return 'Đăng ký: $amount Xu / Tháng';
  }

  @override
  String get subscribeConfirm => 'Bạn có muốn đăng ký không?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Hãy ủng hộ tác giả $name bằng cách đăng ký hàng tháng.\n\nChi phí: $name Xu';
  }

  @override
  String get insufficientCoinsSub => 'Số dư không đủ. Đi đến cửa hàng?';

  @override
  String get subscriptionSuccess => 'Đã đăng ký thành công!';

  @override
  String get subscriptionRevenue => 'Hưởng lợi từ lợi thế về doanh thu';

  @override
  String get shareQuote => 'Chia sẻ trích dẫn';

  @override
  String get shareAsImage => 'Chia sẻ dưới dạng hình ảnh';

  @override
  String get shareOnInstagram => 'Chia sẻ';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Trích dẫn từ $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX GỐC';

  @override
  String get subscriptionApply => 'Ứng dụng tác giả người đăng ký';

  @override
  String get subscriptionActive => 'Đăng ký đang hoạt động';

  @override
  String get subscriptionPending => 'Đơn đăng ký đang chờ xử lý';

  @override
  String get subscriptionDialogTitle => 'ĐƠN ĐĂNG KÝ';

  @override
  String get subscriptionRequirementMsg =>
      'Để kiếm doanh thu và mở đăng ký, bạn phải đáp ứng:';

  @override
  String get subscriptionRequirement1 => 'Xuất bản ít nhất 1 cuốn sách';

  @override
  String get subscriptionRequirement2 => 'Tổng số 10.000 lượt đọc';

  @override
  String get verificationRequirement3 => '1.000 người theo dõi';

  @override
  String get verificationRequirementMsg =>
      'Đối với Huy hiệu đã được xác minh (Tick xanh), bạn phải đáp ứng:';

  @override
  String get verificationApply => 'Đơn xin xác minh tài khoản';

  @override
  String get verificationPending => 'Đơn đăng ký xác minh đang chờ xử lý';

  @override
  String get verificationActive => 'Tài khoản đã được xác minh';

  @override
  String get sendApplication => 'NỘP ĐƠN';

  @override
  String get cleanupFeatured => 'DỌN DẪN CÁC MỤC ĐĂNG KHÔNG HỢP LỆ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Đã xóa $count mục nhập không hợp lệ.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Đăng ký $name!';
  }

  @override
  String get subscribeBenefit =>
      'Truy cập nội dung độc quyền và hỗ trợ tác giả của bạn.';

  @override
  String get startSubscription => 'BẮT ĐẦU ĐĂNG KÝ';

  @override
  String get searchPlaceholder => 'Tìm kiếm sách hoặc tác giả...';

  @override
  String get noResultsFound => 'Không tìm thấy kết quả nào';

  @override
  String get offlineSyncError =>
      'Đồng bộ hóa dữ liệu ngoại tuyến không thành công.';

  @override
  String get minWithdrawLimit => 'Giới hạn rút tiền tối thiểu';

  @override
  String get minWithdrawLimitShort => 'Tối thiểu. Rút tiền';

  @override
  String get insufficientLimit => 'Giới hạn không đủ';

  @override
  String get giftAndSales => 'Bán quà tặng & chương trình';

  @override
  String get subscriptionEarnings => 'Thu nhập đăng ký';

  @override
  String get grossEarnings => 'Tổng thu nhập:';

  @override
  String get deductionRate => 'Tỷ lệ khấu trừ:';

  @override
  String get netEarnings => 'Thu nhập ròng:';

  @override
  String get subscriptionIncome => 'Thu nhập đăng ký';

  @override
  String get chapterSaleIncome => 'Thu nhập bán chương';

  @override
  String get unknownReader => 'Người đọc không xác định';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID ví';

  @override
  String get sponsoredAd => 'Quảng cáo được tài trợ';

  @override
  String get adDescription => 'Loại bỏ quảng cáo bằng cách nhận Premium!';

  @override
  String get lookNow => 'Kiểm tra ngay';

  @override
  String crossedPathMsg(String roadName) {
    return 'Bạn đã băng qua đường ở $roadName';
  }

  @override
  String get reportUser => 'Báo cáo người dùng';

  @override
  String get reportReasonDesc => 'Hãy nêu lý do của bạn:';

  @override
  String get reason => 'Lý do...';

  @override
  String get userUnblocked => 'Đã bỏ chặn người dùng.';

  @override
  String get youBlockedThisUser =>
      'Bạn đã chặn người dùng này. Không thể gửi tin nhắn.';

  @override
  String get editMessage => 'Chỉnh sửa';

  @override
  String get deleteMessage => 'Xóa tin nhắn';

  @override
  String get replyMessage => 'trả lời';

  @override
  String get messageDeleted => 'Tin nhắn này đã bị xóa';

  @override
  String get messageEdited => '(đã chỉnh sửa)';

  @override
  String get you => 'bạn';

  @override
  String get privacyPolicyTitle => 'Chính sách bảo mật';

  @override
  String get termsOfUseTitle => 'Điều khoản sử dụng';

  @override
  String get privacyPolicyContent =>
      'CHÍNH SÁCH RIÊNG TƯ & BẢO VỆ DỮ LIỆU\nCập nhật lần cuối: ngày 27 tháng 12 năm 2025\n\n1. GIỚI THIỆU\nCodex (\"Ứng dụng\", \"Chúng tôi\"), cam kết bảo vệ quyền riêng tư của người dùng (\"Người dùng\", \"Bạn\"). Chính sách quyền riêng tư này giải thích chi tiết cách dữ liệu cá nhân của bạn được thu thập, xử lý, lưu trữ và chia sẻ khi bạn sử dụng ứng dụng di động của chúng tôi.\n\n2. DỮ LIỆU ĐƯỢC THU THẬP\nĐể cung cấp và cải thiện dịch vụ của mình, chúng tôi thu thập các loại dữ liệu sau:\n\nA. Thông tin bạn cung cấp:\n• Thông tin tài khoản: Địa chỉ email, Tên người dùng, Mật khẩu (được mã hóa) và Ảnh hồ sơ được cung cấp khi đăng ký.\n• Nội dung Người dùng (UGC): Các câu chuyện đã viết, sách, nội dung chương, nhận xét, nhận xét nội tuyến và danh sách đọc được tạo.\n• Giao tiếp: Trao đổi thư từ với nhóm hỗ trợ của chúng tôi.\n\nB. Thông tin được thu thập tự động:\n• Thông tin thiết bị: Model thiết bị, phiên bản hệ điều hành, số nhận dạng thiết bị duy nhất (ID thiết bị), địa chỉ IP.\n• Dữ liệu sử dụng: Thời lượng đọc, số trang đã xem, số lần nhấp, tương tác và lịch sử điều hướng trong ứng dụng.\n• Dữ liệu Vị trí: Dữ liệu vị trí chung (cấp quốc gia/thành phố) có thể được sử dụng để phân tích (không theo dõi GPS chính xác).\n\n3. MỤC ĐÍCH SỬ DỤNG DỮ LIỆU\nChúng tôi sử dụng dữ liệu được thu thập cho các mục đích sau:\n• Cung cấp dịch vụ: Cung cấp các tính năng cốt lõi (đọc/viết truyện).\n• Cá nhân hóa: Để giới thiệu những cuốn sách phù hợp với sở thích của bạn và hiển thị các quảng cáo có liên quan.\n• Bảo mật: Ngăn chặn gian lận, chặn nội dung spam và bảo mật quyền truy cập tài khoản.\n• Phân tích: Để đo hiệu suất ứng dụng và sửa lỗi.\n• Nghĩa vụ pháp lý: Đáp ứng các yêu cầu pháp lý.\n\n4. DỊCH VỤ & CHIA SẺ CỦA BÊN THỨ BA\nDữ liệu của bạn có thể được chia sẻ với các nhà cung cấp dịch vụ bên thứ ba đáng tin cậy sau đây để vận hành ứng dụng:\n\n• Google Firebase:\n  - Xác thực: Để xác thực danh tính an toàn.\n  - Firestore & Storage: Để lưu trữ dữ liệu và hình ảnh của bạn trên đám mây.\n  - Phân tích: Để phân tích ẩn danh số liệu thống kê sử dụng.\n  - Crashlytics: Để kiểm tra các báo cáo sự cố ứng dụng.\n\n• Google AdMob:\n  - Sử dụng số nhận dạng thiết bị (ID quảng cáo) để phân phát quảng cáo được cá nhân hóa trong ứng dụng.\n\n5. BẢO MẬT DỮ LIỆU\nDữ liệu của bạn được bảo vệ bằng các giao thức bảo mật tiêu chuẩn ngành (mã hóa SSL/TLS) và được lưu trữ trên các máy chủ Firebase an toàn. Tuy nhiên, không có đường truyền qua internet nào có thể được đảm bảo an toàn 100%.\n\n6. QUYỀN RIÊNG TƯ CỦA TRẺ EM\nỨng dụng của chúng tôi không dành cho trẻ em dưới 13 tuổi. Nếu chúng tôi phát hiện ra rằng chúng tôi đã cố tình thu thập dữ liệu cá nhân từ trẻ em dưới 13 tuổi, chúng tôi sẽ xóa dữ liệu đó ngay lập tức.\n\n7. XÓA DỮ LIỆU (XÓA TÀI KHOẢN)\nNgười dùng có thể xóa vĩnh viễn tài khoản của mình và tất cả dữ liệu cá nhân bất kỳ lúc nào bằng cách sử dụng tùy chọn \"Xóa tài khoản\" trong Cài đặt. Quá trình xóa là không thể đảo ngược và tất cả nội dung (câu chuyện, nhận xét) sẽ bị xóa khỏi cơ sở dữ liệu hoặc ẩn danh.\n\n8. LIÊN HỆ VỚI CHÚNG TÔI\nNếu bạn có thắc mắc về chính sách này, vui lòng liên hệ với chúng tôi:\nEmail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'ĐIỀU KHOẢN SỬ DỤNG (EULA)\nCập nhật lần cuối: ngày 27 tháng 12 năm 2025\n\n1. CÁC BÊN VÀ CHẤP NHẬN\nCác Điều khoản sử dụng này là hợp đồng ràng buộc giữa bất kỳ ai tải xuống và sử dụng ứng dụng Codex (\"Người dùng\") và Codex (\"Công ty\"). Bằng cách sử dụng ứng dụng, bạn đồng ý với các điều khoản này.\n\n2. BẢO MẬT TÀI KHOẢN\n• Người dùng chịu trách nhiệm cá nhân về bảo mật tài khoản của mình.\n• Nghiêm cấm chia sẻ mật khẩu.\n• Không được phép tạo tài khoản thay mặt người khác hoặc mạo danh tài khoản.\n\n3. CHÍNH SÁCH NỘI DUNG & HÀNH VI CỦA NGƯỜI DÙNG (UGC)\nCodex cho phép người dùng sản xuất nội dung. Các hành động sau đây bị NGHIÊM CẤM và sẽ dẫn đến việc chấm dứt tài khoản vĩnh viễn (cấm):\n\nA. Nội dung bị cấm:\n• Lời nói căm thù: Phân biệt đối xử và xúc phạm dựa trên chủng tộc, tôn giáo, giới tính, khuynh hướng tình dục hoặc nguồn gốc dân tộc.\n• Bạo lực & Bắt nạt: Đe dọa, quấy rối, khuyến khích tự tử hoặc văn bản chứa đựng bạo lực cực độ.\n• Nội dung khiêu dâm: Tài liệu khiêu dâm rõ ràng và bất kỳ nội dung nào liên quan đến lạm dụng trẻ em.\n• Hoạt động bất hợp pháp: Buôn bán ma túy, bán vũ khí hoặc kích động tội phạm.\n\nB. Thư rác & Thao túng:\n• Nhận xét lặp đi lặp lại, số lượt đọc giả mạo hoặc thao túng hệ thống.\n\n4. SỞ HỮU TRÍ TUỆ & BẢN QUYỀN\n• Quyền tác giả: Bản quyền truyện, sách viết trên Codex 100% THUỘC VỀ BẠN. Codex tuyên bố không có quyền sở hữu đối với tác phẩm của bạn.\n• Cấp giấy phép: Bằng cách tải nội dung lên ứng dụng, bạn cấp cho Codex giấy phép toàn cầu, miễn phí bản quyền để hiển thị, xuất bản, quảng bá và lưu trữ nội dung này trong ứng dụng.\n• Vi phạm bản quyền: Nghiêm cấm việc sao chép tác phẩm của người khác mà không được phép (đạo văn). Nội dung vi phạm sẽ bị xóa và tài khoản của người vi phạm nhiều lần sẽ bị đóng.\n\n5. ĐĂNG KÝ & SẢN PHẨM ẢO (COIN)\n• Hệ thống tiền xu: \"Xu\" mua trong ứng dụng là sản phẩm ảo chứ không phải tiền thật.\n• Chính sách hoàn tiền: Do tính chất của hàng hóa kỹ thuật số, việc mua Coin sẽ không được hoàn lại.\n• Mô hình thu nhập: Tác giả có thể yêu cầu các khoản thanh toán kiếm được thông qua hệ thống đăng ký theo các quy tắc và ngưỡng do Codex đặt ra.\n\n6. TUYÊN BỐ TỪ CHỐI TRÁCH NHIỆM\nỨng dụng này được cung cấp \"NGUYÊN TRẠNG\". Codex không đảm bảo hoạt động hoặc bảo vệ dữ liệu không bị gián đoạn hoặc không có lỗi trước mọi tổn thất. Codex không chịu trách nhiệm về nội dung do người dùng chia sẻ.\n\n7. THAY ĐỔI\nCodex có quyền cập nhật các điều khoản này bất cứ lúc nào. Những thay đổi lớn sẽ được thông báo trong ứng dụng.';

  @override
  String get genreTraveler => 'Thể loại Du khách';

  @override
  String get marathonRunner => 'Vận động viên marathon';

  @override
  String get speedReader => 'Đầu đọc tốc độ';

  @override
  String get libraryWorm => 'Sâu thư viện';

  @override
  String get loyalReader => 'Độc giả trung thành';

  @override
  String get consistencyKing => 'Vua nhất quán';

  @override
  String get bestSeller => 'Bán chạy nhất';

  @override
  String get lordOfWords => 'Chúa tể của ngôn từ';

  @override
  String get firstStep => 'Bước đầu tiên';

  @override
  String get sharer => 'Người chia sẻ';

  @override
  String get patron => 'người bảo trợ';

  @override
  String get founder => 'Thành viên sáng lập';

  @override
  String get level => 'Cấp độ';

  @override
  String get locked => 'ĐÃ KHÓA';

  @override
  String get writersOfTheDay => 'Nhà văn của ngày';

  @override
  String get noCommentsYet => 'Chưa có bình luận nào';

  @override
  String get storyWorld => 'Thế giới truyện';

  @override
  String get exploreStoryWorld => 'Khám phá thế giới câu chuyện';

  @override
  String get worldAndGlossary => 'Thế giới & Thuật ngữ';

  @override
  String get timeline => 'Dòng thời gian';

  @override
  String get addCharacter => 'Thêm nhân vật';

  @override
  String get editCharacter => 'Chỉnh sửa nhân vật';

  @override
  String get charNameLabel => 'Tên';

  @override
  String get charRoleLabel => 'Vai trò (Ví dụ: Nhân vật chính)';

  @override
  String get charDescLabel => 'Đặc điểm/Tính cách';

  @override
  String get noCharactersYet => 'Chưa có nhân vật nào được thêm vào.';

  @override
  String get unnamed => 'Chưa đặt tên';

  @override
  String get newEntry => 'Mục mới';

  @override
  String get termNameLabel => 'Tên thuật ngữ';

  @override
  String get descriptionLabel => 'Mô tả';

  @override
  String get typeLocation => 'Vị trí';

  @override
  String get typeTerm => 'kỳ hạn';

  @override
  String get typeLocationLabel => 'Vị trí';

  @override
  String get typeTermLabel => 'kỳ hạn';

  @override
  String get typeItem => 'Mục';

  @override
  String get typeMagic => 'phép thuật';

  @override
  String get noDescription => 'Không có mô tả.';

  @override
  String get addEvent => 'Thêm sự kiện';

  @override
  String get eventHint => 'Gợi ý sự kiện';

  @override
  String get addToPlaylist => 'Thêm vào danh sách';

  @override
  String get createPlaylist => 'Tạo danh sách mới';

  @override
  String get playlistNameHint =>
      'Tên danh sách (Ví dụ: Truyện kinh dị hay nhất)';

  @override
  String get noPlaylists => 'Bạn không có danh sách nào.';

  @override
  String get noPublicPlaylists =>
      'Không có danh sách công khai cho người dùng này.';

  @override
  String get addedToPlaylist => 'Đã thêm vào danh sách';

  @override
  String get removedFromPlaylist => 'Đã xóa khỏi danh sách';

  @override
  String get deletePlaylistQuestion =>
      'Bạn có chắc chắn muốn xóa danh sách này?';

  @override
  String get discussionTitle => 'Thảo luận';

  @override
  String get discussionPlaceholder => 'Chia sẻ suy nghĩ của bạn...';

  @override
  String get globalFeed => 'Toàn cầu';

  @override
  String get followingFeed => 'Đang theo dõi';

  @override
  String get repost => 'Đăng lại';

  @override
  String get reply => 'trả lời';

  @override
  String get loadMore => 'Tải thêm';

  @override
  String characterLimit(int count) {
    return 'Còn lại: $count';
  }

  @override
  String get reposted => 'Đã đăng lại';

  @override
  String get discussionDetailTitle => 'Chi tiết thảo luận';

  @override
  String get discussionDeleted => 'Cuộc thảo luận này đã bị xóa.';

  @override
  String get commentsTitle => 'Bình luận';

  @override
  String get noComments => 'Chưa có bình luận nào';

  @override
  String get writeComment => 'Viết bình luận...';

  @override
  String replyingTo(String userName) {
    return 'Đang trả lời $userName';
  }

  @override
  String get hintReply => 'Viết trả lời...';

  @override
  String get hintComment => 'Viết bình luận...';

  @override
  String get selectStory => 'Chọn câu chuyện';

  @override
  String get searchBook => 'Tìm kiếm sách...';

  @override
  String get noResults => 'Không có kết quả.';

  @override
  String get anonymous => 'Ẩn danh';

  @override
  String get emptyFollowing => 'Nguồn cấp dữ liệu sau trống.';

  @override
  String get quoteShared => 'Trích dẫn được chia sẻ!';

  @override
  String get quote => 'Trích dẫn';

  @override
  String get quoteSubtitle => 'Chia sẻ kèm bình luận';

  @override
  String get reportReason => 'Báo cáo lý do...';

  @override
  String get writeSomething => 'Viết một cái gì đó...';

  @override
  String get authorLabel => 'tác giả';

  @override
  String get readButton => 'ĐỌC';

  @override
  String shareText(String content) {
    return '$content \n\nĐược chia sẻ trên ứng dụng Codex.';
  }

  @override
  String get timeJustNow => 'Vừa rồi';

  @override
  String timeMinutes(int count) {
    return '$count phút trước';
  }

  @override
  String timeHours(int count) {
    return '$count giờ trước';
  }

  @override
  String timeDays(int count) {
    return '$count ngày trước';
  }

  @override
  String get popularSearches => 'Tìm kiếm phổ biến';

  @override
  String get discussionsTab => 'Thảo luận';

  @override
  String get booksTab => 'Sách';

  @override
  String get noDiscussionFound => 'Không tìm thấy cuộc thảo luận phù hợp.';

  @override
  String get incomeSection => 'Thu nhập';

  @override
  String get blockUser => 'Người dùng bị chặn';

  @override
  String get noBlockedUsers => 'Không có người dùng bị chặn.';

  @override
  String get unblockSuccess => 'Đã bỏ chặn người dùng.';

  @override
  String get userBlocked => 'Người dùng bị chặn';

  @override
  String get reportSent => 'Đã gửi báo cáo.';

  @override
  String get userBlockedDescription =>
      'Bạn không thể xem hồ sơ này vì bạn đã chặn người dùng này.';

  @override
  String get unblockUserCapital => 'BỎ CHẶN';

  @override
  String get addToList => 'Thêm vào danh sách';

  @override
  String get createNewList => 'Tạo danh sách mới';

  @override
  String get listNameHint => 'Tên danh sách (Ví dụ: Những câu chuyện buồn)';

  @override
  String get noListsYet => 'Bạn chưa có danh sách nào.';

  @override
  String get untitledList => 'Danh sách không có tiêu đề';

  @override
  String get seeAll => 'Xem Tất Cả';

  @override
  String get noTrendingTags => 'Chưa có thẻ xu hướng nào';

  @override
  String get quickSearch => 'Tìm kiếm nhanh';

  @override
  String get trendingTitle => 'Xu hướng dành cho bạn';

  @override
  String get confirmPassword => 'Xác nhận mật khẩu mới';

  @override
  String get passwordsDoNotMatch => 'Mật khẩu không khớp.';

  @override
  String get usernameAlreadyExists =>
      'Tên người dùng đã được sử dụng, vui lòng thử tên khác.';

  @override
  String get googleAccountRestored => 'Tài khoản cũ được khôi phục thành công.';

  @override
  String get ageRequiredForGoogle => 'Vui lòng chọn ngày sinh để tiếp tục.';

  @override
  String get emailAlreadyInUse => 'Email đã được sử dụng.';

  @override
  String get weakPassword => 'Mật khẩu quá yếu.';

  @override
  String get passwordWrong => 'Mật khẩu không chính xác';

  @override
  String get logoutConfirmation => 'Bạn có chắc chắn muốn đăng xuất không?';

  @override
  String get pioneerBadge => 'Tiên phong';

  @override
  String get pioneerBadgeDesc => 'Thành viên đầu tiên của Codex';

  @override
  String registrationRank(int rank) {
    return 'Xếp hạng đăng ký: $rank';
  }

  @override
  String get verifiedBadge => 'Đã xác minh';

  @override
  String get verifiedBadgeDesc => 'Người viết đã được xác minh';

  @override
  String get wordHunterDesc => 'Tìm thấy 10.000 từ';

  @override
  String get chapterBeastDesc => 'Đọc 50 chương';

  @override
  String get genreTravelerDesc => 'Đọc 5 thể loại khác nhau';

  @override
  String get marathonRunnerDesc => 'Đọc liên tục trong 3 giờ';

  @override
  String get speedReaderDesc => 'Đọc xong một cuốn sách trong một ngày';

  @override
  String get libraryWormDesc => 'Đã thêm 20 cuốn sách vào thư viện';

  @override
  String get loyalReaderDesc => 'Đã đăng nhập 7 ngày liên tiếp';

  @override
  String get consistencyKingDesc => 'Viết mỗi ngày trong một tháng';

  @override
  String get bestSellerDesc => 'Đạt 1.000 độc giả';

  @override
  String get lordOfWordsDesc => 'Đã viết hơn 100.000 từ';

  @override
  String get firstStepDesc => 'Truyện đầu tiên được xuất bản';

  @override
  String get sharerDesc => 'Chia sẻ 10 câu chuyện với bạn bè';

  @override
  String get patronDesc => 'Hỗ trợ một tác giả bằng tiền xu';

  @override
  String get founderDesc => 'Một trong 100 thành viên đầu tiên';

  @override
  String get like => 'thích';

  @override
  String get nope => 'Không';

  @override
  String get superLike => 'Siêu thích';

  @override
  String get swipeLimitReached => 'Đã đạt đến giới hạn vuốt hàng ngày!';

  @override
  String get hour => 'giờ';

  @override
  String get minute => 'phút';

  @override
  String get second => 'giây';

  @override
  String get charImageLabel => 'Hình ảnh nhân vật';

  @override
  String get editEntry => 'Chỉnh sửa mục nhập';

  @override
  String get type => 'Loại';

  @override
  String get noEntriesYet => 'Chưa có mục nào.';

  @override
  String get editEvent => 'Chỉnh sửa sự kiện';

  @override
  String get noEventsYet => 'Chưa có sự kiện nào.';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get matureContentInfo =>
      'Câu chuyện này có chứa nội dung người lớn (bạo lực, tiếng lóng hoặc tình dục) không?';

  @override
  String get freeChaptersCount => 'Số chương miễn phí';

  @override
  String get storyTitleHint => 'Đặt tiêu đề cho câu chuyện của bạn...';

  @override
  String get freeChaptersCountLabel => 'Số chương miễn phí';

  @override
  String get storySummaryHint =>
      'Viết một bản tóm tắt ngắn để thu hút người đọc.';

  @override
  String get trending => 'Đang thịnh hành';

  @override
  String get newLabel => 'MỚI';

  @override
  String get mostPopularWork => 'Tác phẩm phổ biến nhất';

  @override
  String get joinedAt => 'Đã tham gia tại';

  @override
  String get socialMedia => 'Truyền thông xã hội';

  @override
  String get months => 'tháng';

  @override
  String get paymentMethodInfo => 'Thông tin phương thức thanh toán';

  @override
  String get paymentMethodHint => 'Chọn hoặc thêm phương thức thanh toán';

  @override
  String get systemDeduction => 'Khấu trừ hệ thống';

  @override
  String get popularFeed => 'Nguồn cấp dữ liệu phổ biến';

  @override
  String get discussionSearchHint => 'Tìm kiếm sách, chủ đề hoặc thẻ...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xem $count câu trả lời',
      one: 'Xem 1 câu trả lời',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Câu chuyện',
      one: '1 Câu chuyện',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Hãy xem danh sách \'$name\'! Chứa các câu chuyện $name.';
  }

  @override
  String get sharePost => 'Chia sẻ';

  @override
  String get noDiscussions => 'Yên tĩnh ở đây. Phá vỡ sự im lặng!';

  @override
  String get social => 'Xã hội';

  @override
  String get system => 'Hệ thống';

  @override
  String get notificationsTitle => 'Thông báo';

  @override
  String get unblockUser => 'Bỏ chặn';

  @override
  String get charactersLabel => 'nhân vật';

  @override
  String get today => 'hôm nay';

  @override
  String get startDiscussion => 'Bắt đầu thảo luận';

  @override
  String get reportPost => 'Báo cáo';

  @override
  String get legalSection => 'pháp lý';

  @override
  String get noTrending => 'Chưa có xu hướng';

  @override
  String get amount => 'Số tiền';

  @override
  String get invalidFeaturedCleared =>
      'Các mục đặc trưng không hợp lệ đã được xóa.';

  @override
  String get blockConfirmation => 'Bạn có chắc chắn muốn chặn người dùng này?';

  @override
  String get recommendationsForYou => 'Khuyến nghị dành cho bạn';

  @override
  String get noRecommendations => 'Chưa có khuyến nghị nào.';

  @override
  String get noStoriesFound => 'Không tìm thấy câu chuyện nào.';

  @override
  String get users => 'Người dùng';

  @override
  String get searchForUsers => 'Nhập để tìm kiếm người dùng...';

  @override
  String get noUsersFound => 'Không tìm thấy người dùng nào.';

  @override
  String get requests => 'Yêu cầu';

  @override
  String get matches => 'Trận đấu';

  @override
  String get noMatchesYet => 'Chưa có trận đấu nào.';

  @override
  String get selected => 'Đã chọn';

  @override
  String get mostLikedChapter => 'Chương thích nhất';

  @override
  String get cantMessage => 'Không thể gửi tin nhắn';

  @override
  String get copy => 'Sao chép';

  @override
  String get addSection => 'Thêm phần';

  @override
  String get popularTags => 'Thẻ phổ biến';

  @override
  String get writerStats => 'Thống kê nhà văn';

  @override
  String get mustLogin => 'Bạn phải đăng nhập';

  @override
  String get readyToExploreWorld => 'Sẵn sàng khám phá thế giới mới?';

  @override
  String get viewWorld => 'Xem thế giới';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get finish => 'Kết thúc';

  @override
  String get tags => 'Thẻ';

  @override
  String get adultContentWarning => 'Cảnh báo nội dung người lớn (18+)';

  @override
  String get freeChapters => 'Chương miễn phí';

  @override
  String get codexPremium => 'CODEX CAO CẤP';

  @override
  String get proLabel => 'CHUYÊN NGHIỆP';

  @override
  String get user => 'người dùng';

  @override
  String get photoSent => '📸 Đã gửi ảnh';

  @override
  String get photoMessage2 => '📸 Ảnh';

  @override
  String get contentLoadError => 'Lỗi tải nội dung.';

  @override
  String get paymentError => 'Lỗi thanh toán';

  @override
  String get errorGeneric => 'Lỗi';

  @override
  String get storyLanguage => 'Ngôn ngữ câu chuyện';

  @override
  String get contentLanguagePref => 'Tùy chọn ngôn ngữ nội dung';

  @override
  String get contentLangDesc =>
      'Bạn muốn xem nội dung ngôn ngữ nào trên trang Khám phá?';

  @override
  String get contentSection => 'NỘI DUNG';

  @override
  String get chinese => 'Tiếng Trung';

  @override
  String get hindi => 'Tiếng Hindi';

  @override
  String get portuguese => 'tiếng Bồ Đào Nha';

  @override
  String get japanese => 'tiếng Nhật';

  @override
  String get arabic => 'tiếng Ả Rập';

  @override
  String get korean => 'Tiếng Hàn';

  @override
  String get sendFeedback => 'Gửi phản hồi';

  @override
  String get feedbackPlaceholder => 'Viết lỗi, góp ý hoặc khiếu nại...';

  @override
  String get feedbackSent => 'Message sent!';

  @override
  String get noFeedback => 'Chưa có tin nhắn nào.';

  @override
  String get writeReply => 'Viết câu trả lời của bạn...';

  @override
  String get replySent => 'Đã gửi trả lời!';

  @override
  String get systemAndFeedback => 'Hệ thống';

  @override
  String get signature => 'Chữ ký';

  @override
  String get codexTeam => 'Nhóm CODEX';

  @override
  String get feedbackTitle => 'Phản hồi';

  @override
  String get feedbackSubtitle => 'Chúng tôi muốn nghe ý kiến từ bạn!';

  @override
  String get feedbackHint => 'Viết phản hồi của bạn ở đây...';

  @override
  String get feedbackError => 'Không thể gửi phản hồi. Vui lòng thử lại sau.';

  @override
  String get feedbackTypeLabel => 'Loại phản hồi';

  @override
  String get bugReport => 'Báo cáo lỗi';

  @override
  String get featureRequest => 'Yêu cầu tính năng';

  @override
  String get generalFeedback => 'Phản hồi chung';

  @override
  String get selectFeedbackType => 'Chọn loại phản hồi';

  @override
  String get feedbackTypeRequired => 'Loại phản hồi là bắt buộc.';

  @override
  String get yourMessage => 'Tin nhắn của bạn';

  @override
  String get adminReply => 'Trả lời của quản trị viên';

  @override
  String get waitingForReply => 'Đang chờ trả lời...';

  @override
  String get updateAvailableTitle => 'Đã có bản cập nhật mới!';

  @override
  String get updateAvailableDesc =>
      'Tải xuống bản cập nhật để có trải nghiệm tốt hơn và các tính năng mới.';

  @override
  String get updateRequiredDesc =>
      'Bạn phải cài đặt bản cập nhật này để tiếp tục sử dụng ứng dụng.';

  @override
  String get updateNowButton => 'Cập nhật ngay';

  @override
  String get updateLaterButton => 'sau này';

  @override
  String get updateRequiredWarning => 'Bản cập nhật này là bắt buộc';

  @override
  String get tutorialHomeWalletTitle => 'Ví & Cửa hàng';

  @override
  String get tutorialHomeWalletDesc =>
      'Xem số dư Codex Coin của bạn và mua tiền mới từ cửa hàng.';

  @override
  String get tutorialHomeNotificationsTitle => 'Thông báo';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Nhận thông báo tức thì về câu chuyện của bạn và những người theo dõi mới.';

  @override
  String get tutorialHomeChatTitle => 'Tin nhắn';

  @override
  String get tutorialHomeChatDesc =>
      'Tin nhắn với các nhà văn và độc giả khác.';

  @override
  String get tutorialHomeForumTitle => 'Diễn đàn & Thảo luận';

  @override
  String get tutorialHomeForumDesc =>
      'Sử dụng ở đây để tương tác với cộng đồng và thảo luận về các chủ đề.';

  @override
  String get tutorialHomeWriteTitle => 'Viết truyện';

  @override
  String get tutorialHomeWriteDesc =>
      'Nhấp vào nút này để tạo câu chuyện của riêng bạn và công bố nó với thế giới.';

  @override
  String get tutorialHomeProfileTitle => 'Hồ sơ của tôi';

  @override
  String get tutorialHomeProfileDesc =>
      'Vào đây để quản lý câu chuyện và cài đặt hồ sơ của bạn.';

  @override
  String get tutorialHomeMatchTitle => 'Trận đấu giữa nhà văn';

  @override
  String get tutorialHomeMatchDesc =>
      'Sử dụng nút này để khám phá và kết hợp với các nhà văn mới! Hãy thử.';

  @override
  String get tutorialChatNewMsgTitle => 'Tin nhắn mới';

  @override
  String get tutorialChatNewMsgDesc =>
      'Bắt đầu một cuộc trò chuyện mới từ đây.';

  @override
  String get tutorialChatSearchTitle => 'Tìm kiếm';

  @override
  String get tutorialChatSearchDesc =>
      'Tìm kiếm trong các cuộc trò chuyện hiện có của bạn.';

  @override
  String get tutorialProfileEditTitle => 'Chỉnh sửa hồ sơ';

  @override
  String get tutorialProfileEditDesc =>
      'Cập nhật tiểu sử, tên người dùng và ảnh hồ sơ của bạn tại đây.';

  @override
  String get tutorialProfileSettingsTitle => 'Cài đặt';

  @override
  String get tutorialProfileSettingsDesc =>
      'Quản lý tùy chọn ứng dụng, cài đặt quyền riêng tư và chủ đề tại đây.';

  @override
  String get tutorialSearchTitle => 'Tìm kiếm toàn diện';

  @override
  String get tutorialSearchDesc =>
      'Tìm kiếm theo tên truyện, tác giả hoặc từ khóa.';

  @override
  String get tutorialSearchCategoriesTitle => 'Danh mục';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Lọc truyện bằng cách chọn thể loại mà bạn quan tâm.';

  @override
  String get tutorialDiscussionTitle => 'Chủ đề thảo luận';

  @override
  String get tutorialDiscussionDesc =>
      'Xem các cuộc thảo luận hiện tại nơi bạn có thể tương tác với cộng đồng.';

  @override
  String get tutorialDiscussionAddTitle => 'Mở chủ đề mới';

  @override
  String get tutorialDiscussionAddDesc =>
      'Sử dụng nút này để bắt đầu chủ đề thảo luận của riêng bạn.';

  @override
  String get tutorialCoinPackagesTitle => 'Gói tiền xu Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Nhận tiền để truy cập các câu chuyện gốc và hỗ trợ các nhà văn.';

  @override
  String get tutorialCoinFreeTitle => 'Tiền miễn phí';

  @override
  String get tutorialCoinFreeDesc =>
      'Kiếm tiền miễn phí bằng cách xem quảng cáo hoặc tiền thưởng hàng ngày.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Bộ lọc xếp hạng';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Xem những điều tốt nhất hàng tuần, hàng tháng hoặc mọi thời đại.';

  @override
  String get tutorialLeaderboardListTitle => 'Bục giảng';

  @override
  String get tutorialLeaderboardListDesc =>
      'Khám phá các nhà văn và câu chuyện phổ biến nhất của ứng dụng.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Bìa truyện';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Tải lên một bức ảnh bìa nổi bật để gây ấn tượng với người đọc.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Chi tiết câu chuyện';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Xác định câu chuyện của bạn bằng cách đặt tiêu đề, tóm tắt và thể loại.';

  @override
  String get tutorialWriteStatsTitle => 'Thống kê nhà văn';

  @override
  String get tutorialWriteStatsDesc =>
      'Theo dõi tổng số lượt đọc, lượt thích và người theo dõi câu chuyện của bạn tại đây.';

  @override
  String get tutorialWriteCreateTitle => 'Tạo câu chuyện mới';

  @override
  String get tutorialWriteCreateDesc =>
      'Giải phóng trí tưởng tượng của bạn! Sử dụng nút này để bắt đầu viết một câu chuyện mới.';

  @override
  String get tutorialReadingSettingsTitle => 'Cài đặt giao diện';

  @override
  String get tutorialReadingSettingsDesc =>
      'Điều chỉnh cỡ chữ, kiểu chữ và màu nền theo ý muốn.';

  @override
  String get tutorialReadingTtsTitle => 'Đọc giọng nói';

  @override
  String get tutorialReadingTtsDesc =>
      'Bạn muốn nghe câu chuyện? Bắt đầu đọc giọng nói bằng nút này.';

  @override
  String get tutorialReadingLikeTitle => 'Thích và bình luận';

  @override
  String get tutorialReadingLikeDesc =>
      'Like truyện để ủng hộ tác giả và chia sẻ suy nghĩ ở phần bình luận nhé.';

  @override
  String get tutorialMatchCardTitle => 'Thẻ nhà văn';

  @override
  String get tutorialMatchCardDesc =>
      'Xem hồ sơ tác giả và những câu chuyện phổ biến ở đây.';

  @override
  String get tutorialMatchLikeTitle => 'thích';

  @override
  String get tutorialMatchLikeDesc =>
      'Vuốt sang phải hoặc nhấn nút này để thích người viết.';

  @override
  String get tutorialMatchDislikeTitle => 'Vượt qua';

  @override
  String get tutorialMatchDislikeDesc =>
      'Vuốt sang trái hoặc nhấn nút này nếu không quan tâm.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Siêu thích';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Thích rất nhiều? Siêu thích để được chú ý!';

  @override
  String get tutorialSkip => 'BỎ QUA';

  @override
  String get tutorialContinueReadingTitle => 'Tiếp tục đọc';

  @override
  String get tutorialContinueReadingDesc =>
      'Tiếp tục câu chuyện của bạn từ nơi bạn đã dừng lại.';

  @override
  String get tutorialStoryCardsTitle => 'Thẻ câu chuyện';

  @override
  String get tutorialStoryCardsDesc => 'Nhấn để bắt đầu đọc hoặc xem chi tiết.';

  @override
  String get tutorialLibraryTitle => 'Thư viện của bạn';

  @override
  String get tutorialLibraryDesc =>
      'Truy cập các câu chuyện đã lưu, nội dung tải xuống và danh sách đọc của bạn tại đây.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu và Cài đặt';

  @override
  String get tutorialMenuSettingsDesc =>
      'Tìm cài đặt, tùy chọn chủ đề, bảng xếp hạng và nhiều nội dung khác trong menu này.';

  @override
  String get tutorialWelcomeTitle => 'Chào mừng đến với Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Hãy giới thiệu cho bạn ứng dụng. Nhấn vào bất kỳ đâu để tiếp tục hoặc bỏ qua chuyến tham quan.';

  @override
  String get totalLabel => 'tổng cộng';

  @override
  String get reactionsLabel => 'phản ứng';

  @override
  String get voiceNotesLabel => 'Ghi chú bằng giọng nói';

  @override
  String get recordLabel => 'Ghi lại';

  @override
  String get noVoiceNotes => 'Chưa có ghi chú thoại nào';

  @override
  String get firstVoiceNotePrompt => 'Để lại ghi chú bằng giọng nói đầu tiên!';

  @override
  String get microphonePermissionRequired => 'Cần có sự cho phép của micrô';

  @override
  String get saveVoiceNote => 'Lưu ghi chú bằng giọng nói';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Ghi âm đoạn $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Tối đa $time';
  }

  @override
  String get startRecordingPrompt => 'Nhấn nút để bắt đầu ghi';

  @override
  String get voiceNoteUploadError => 'Tải lên ghi chú thoại không thành công';

  @override
  String get report => 'Báo cáo';

  @override
  String get podcastStudio => 'Studio podcast';

  @override
  String get soundEffects => 'Hiệu ứng âm thanh';

  @override
  String get startNarrationPrompt =>
      'Nhấn vào nút ghi để bắt đầu tường thuật chương';

  @override
  String get narrationUploading => 'Đang tải tường thuật lên...';

  @override
  String get narrationUploadSuccess => 'Đã tải lên thành công!';

  @override
  String get narrationUploadError => 'Tải lên không thành công';

  @override
  String get selectNarration => 'Chọn tường thuật';

  @override
  String narratorLabel(String name) {
    return 'Người kể chuyện: $name';
  }

  @override
  String get noNarrations => 'Chưa có lời tường thuật nào';

  @override
  String get firstNarrationPrompt => 'Ghi lại cuốn sách nói đầu tiên!';

  @override
  String get pendingNarrationsEmpty => 'Không có tường thuật đang chờ xử lý';

  @override
  String get approve => 'Phê duyệt';

  @override
  String get nowPlaying => 'ĐANG CHƠI';

  @override
  String get sleepTimer => 'Hẹn giờ ngủ';

  @override
  String minutesLabel(int minutes) {
    return '$minutes phút';
  }

  @override
  String get endOfChapter => 'Cuối chương';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Dừng sau $minutes phút';
  }

  @override
  String get newAudioChapter => 'Chương âm thanh mới';

  @override
  String get editAudioChapter => 'Chỉnh sửa chương';

  @override
  String get recordingStatusLabel => 'Đang ghi...';

  @override
  String get recordingCompleteLabel => 'Ghi âm hoàn tất';

  @override
  String get rerecordLabel => 'Ghi lại';

  @override
  String get readyToRecordLabel => 'Sẵn sàng ghi lại';

  @override
  String get startRecordingActionLabel => 'Nhấn nút để bắt đầu ghi';

  @override
  String get storyFormat => 'Định dạng câu chuyện';

  @override
  String get writtenStory => 'Truyện viết';

  @override
  String get writeText => 'Viết dưới dạng văn bản';

  @override
  String get audioStory => 'Câu chuyện âm thanh';

  @override
  String get recordAudio => 'Ghi dưới dạng âm thanh';

  @override
  String get audioStoryInfo =>
      'Bạn sẽ ghi lại câu chuyện của mình dưới dạng âm thanh. Bạn có thể đọc từng chương bằng micro.';

  @override
  String get effectRain => 'Mưa';

  @override
  String get effectThunder => 'Sấm sét';

  @override
  String get effectWind => 'Gió';

  @override
  String get effectFire => 'lửa';

  @override
  String get effectOcean => 'Sóng Biển';

  @override
  String get effectBirds => 'Chim';

  @override
  String get effectFootsteps => 'Bước chân';

  @override
  String get effectDoor => 'Mở cửa';

  @override
  String get effectKnock => 'gõ cửa';

  @override
  String get effectGlass => 'Phá vỡ kính';

  @override
  String get effectSuspense => 'Hồi hộp';

  @override
  String get effectRomantic => 'lãng mạn';

  @override
  String get effectHappy => 'hạnh phúc';

  @override
  String get effectSad => 'Buồn';

  @override
  String get effectHorror => 'kinh dị';

  @override
  String get effectCrowd => 'Đám đông';

  @override
  String get effectCity => 'Thành phố';

  @override
  String get effectForest => 'rừng';

  @override
  String get anonymousLabel => 'Ẩn danh';

  @override
  String get categoryNature => 'thiên nhiên';

  @override
  String get categoryAction => 'hành động';

  @override
  String get categoryMusic => 'Âm nhạc';

  @override
  String get categoryAmbience => 'Môi trường xung quanh';

  @override
  String get pleaseEnterChapterTitle => 'Vui lòng nhập tiêu đề chương';

  @override
  String get pleaseRecordAudio => 'Vui lòng ghi lại âm thanh';

  @override
  String get paragraph => 'Đoạn';

  @override
  String get noPendingNarrations => 'Không có tường thuật đang chờ xử lý';

  @override
  String effectsCount(int count) {
    return '$count hiệu ứng';
  }

  @override
  String get studioGain => 'Đạt được';

  @override
  String get studioReverb => 'hồi âm';

  @override
  String get studioNoiseReduction => 'Giảm tiếng ồn';

  @override
  String get micSettings => 'Cài đặt micrô';

  @override
  String get waveform => 'Dạng sóng';

  @override
  String get fromYourVoice => 'Từ giọng nói của bạn';

  @override
  String get listenNow => 'Nghe ngay';

  @override
  String get minutes => 'Phút';

  @override
  String get effectPiano => 'Đàn piano';

  @override
  String get speed => 'Tốc độ';

  @override
  String get likeVerb => 'thích';

  @override
  String get studioRecording => 'Ghi âm';

  @override
  String get studioPaused => 'Đã tạm dừng';

  @override
  String get studioResume => 'Tiếp tục';

  @override
  String get studioStop => 'Dừng lại';

  @override
  String get studioTrimStart => 'Cắt bắt đầu';

  @override
  String get studioTrimEnd => 'Cắt bớt phần cuối';

  @override
  String get studioDeleteSegment => 'Xóa phân đoạn';

  @override
  String get studioNoiseRemoval => 'Loại bỏ tiếng ồn';

  @override
  String get studioAudioCleaning => 'Làm sạch âm thanh';

  @override
  String get studioEffectsLibrary => 'Thư viện hiệu ứng';

  @override
  String get authorNote => 'Ghi chú của tác giả';

  @override
  String get listenAuthorNote => 'Nghe ghi chú của tác giả';

  @override
  String get addToCollection => 'Thêm vào bộ sưu tập';

  @override
  String get createCollection => 'Tạo bộ sưu tập';

  @override
  String get collectionName => 'Tên bộ sưu tập';

  @override
  String get myCollections => 'Bộ sưu tập của tôi';

  @override
  String get readyToRecord => 'Sẵn sàng ghi lại';

  @override
  String get script => 'kịch bản';

  @override
  String get autoScroll => 'Tự động cuộn';

  @override
  String get discardRecordingTitle => 'Hủy ghi âm';

  @override
  String get discardRecordingDesc => 'Hủy bỏ mô tả ghi âm';

  @override
  String get uploadSuccess => 'Tải lên thành công';

  @override
  String uploadFailed(String error) {
    return 'Tải lên không thành công';
  }

  @override
  String get narrationPublishedTitle => 'Tường thuật đã xuất bản';

  @override
  String get narrationPublishedDesc => 'Tường thuật đã xuất bản Mô tả';

  @override
  String get micPermissionRequired => 'Cần có sự cho phép của micrô';

  @override
  String get giftLabel => 'Nhãn quà tặng';

  @override
  String get bookmark => 'Đánh dấu';

  @override
  String get bookmarkAdded => 'Đã thêm dấu trang';

  @override
  String get bookmarkRemoved => 'Đã xóa dấu trang';

  @override
  String get selectGift => 'Chọn quà';

  @override
  String giftSent(String name) {
    return 'Quà gửi tới: $name';
  }

  @override
  String get premiumListening => 'Nghe cao cấp';

  @override
  String get noCollectionsYet => 'Chưa có bộ sưu tập nào.';

  @override
  String get createFirstCollection => 'Tạo bộ sưu tập đầu tiên của bạn!';

  @override
  String storiesCount(int count) {
    return '$count câu chuyện';
  }

  @override
  String get addedToCollection => 'Đã thêm vào bộ sưu tập';

  @override
  String get removedFromCollection => 'Đã xóa khỏi bộ sưu tập';

  @override
  String get reviewRecording => 'Xem lại bản ghi';

  @override
  String get rerecord => 'Ghi lại';

  @override
  String get exitRecordingTitle => 'Thoát ghi âm';

  @override
  String get exitRecordingMessage => 'Thoát ghi tin nhắn';

  @override
  String get effectAdded => 'Đã thêm hiệu ứng';

  @override
  String get cutRegions => 'Cắt vùng';

  @override
  String get recording => 'Ghi âm';

  @override
  String get ready => 'Sẵn sàng';

  @override
  String get voiceNote => 'Ghi chú bằng giọng nói';

  @override
  String get ecoCancellation => 'Hủy sinh thái';

  @override
  String get audioCompression => 'Nén âm thanh';

  @override
  String get scriptReading => 'Đọc';

  @override
  String get scriptWriting => 'Viết';

  @override
  String get scriptWritingHint => 'Gợi ý viết kịch bản';

  @override
  String get enterScriptHint => 'Nhập gợi ý tập lệnh';

  @override
  String get audioEditor => 'Trình chỉnh sửa âm thanh';

  @override
  String get trimAudio => 'Cắt âm thanh';

  @override
  String get audioEffects => 'Hiệu ứng âm thanh';

  @override
  String get fadeEffects => 'Hiệu ứng mờ dần';

  @override
  String get backgroundMusic => 'Nhạc nền';

  @override
  String get noiseReduction => 'Giảm tiếng ồn';

  @override
  String get bassBoost => 'Tăng âm trầm';

  @override
  String get reverb => 'hồi âm';

  @override
  String get duration => 'Thời lượng';

  @override
  String get applyChanges => 'Áp dụng Thay đổi';

  @override
  String get bgMusicRain => 'Mưa';

  @override
  String get bgMusicForest => 'rừng';

  @override
  String get bgMusicPiano => 'đàn piano';

  @override
  String get bgMusicLofi => 'lofi';

  @override
  String get bgMusicOcean => 'đại dương';

  @override
  String get bgMusicCafe => 'quán cà phê';

  @override
  String get equalizer => 'Bộ chỉnh âm';

  @override
  String get bass => 'âm trầm';

  @override
  String get treble => 'âm cao';

  @override
  String get reset => 'Đặt lại';

  @override
  String get addBookmark => 'Thêm dấu trang';

  @override
  String get bookmarks => 'Dấu trang';

  @override
  String get noBookmarks => 'Chưa có dấu trang nào.';

  @override
  String get downloadForOffline => 'Tải xuống ngoại tuyến';

  @override
  String get downloading => 'Đang tải xuống...';

  @override
  String get deleteDownload => 'Xóa tải xuống';

  @override
  String get deleteDownloadConfirm => 'Xóa Tải xuống Xác nhận';

  @override
  String get shareAtTime => 'Chia sẻ vào thời điểm';

  @override
  String get searchWord => 'Tìm kiếm từ';

  @override
  String get chapterTitle => 'Tiêu đề chương';

  @override
  String get apply => 'Áp dụng';

  @override
  String get maxDistance => 'Khoảng cách tối đa';

  @override
  String get defaultUserName => 'người dùng';

  @override
  String get insufficientCoinsForSuperLike =>
      'Không đủ tiền cho Lựa chọn của Biên tập viên!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Không tìm thấy câu chuyện';

  @override
  String get continueListening => 'Tiếp tục nghe';

  @override
  String get continueReadingPrefix => 'Nơi bạn đã rời đi:';

  @override
  String get startListening => 'BẮT ĐẦU NGHE';

  @override
  String get minutesAbbr => 'phút';

  @override
  String get audioNote => 'Ghi chú âm thanh';

  @override
  String get commentAction => 'Bình luận';

  @override
  String get commentNotificationTitle =>
      'Bình luận mới về câu chuyện của bạn! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username đã bình luận về một câu trích dẫn: \"$username\"';
  }

  @override
  String get tokenError => 'Thông tin mã thông báo không có sẵn.';

  @override
  String get socialLikeNotifTitle => 'Thích mới';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name thích bài viết của bạn: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Trả lời mới';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name đã trả lời bài viết của bạn: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Đã trích dẫn';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name trích dẫn bài viết của bạn: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Đã đăng lại';

  @override
  String socialRepostNotifBody(String name) {
    return '$name đã đăng lại bài viết của bạn.';
  }

  @override
  String get codexCoinRateTR => '1 Đồng Codex = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Đồng Codex = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'số lượng CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Quản lý và cài đặt';

  @override
  String get loginRequired => 'Vui lòng đăng nhập';

  @override
  String get noDrafts => 'Không tìm thấy bản nháp nào.';

  @override
  String get defaultShareText => 'Trích dẫn từ câu chuyện Codex...';

  @override
  String get requiredField => 'Trường này là bắt buộc';

  @override
  String get passwordMismatch => 'Mật khẩu không khớp';

  @override
  String get other => 'Khác';

  @override
  String get postUpdated => 'Bài đăng được cập nhật!';

  @override
  String get commentDeleted => 'Đã xóa bình luận!';

  @override
  String get editComment => 'Chỉnh sửa nhận xét';

  @override
  String get commentUpdated => 'Đã cập nhật bình luận!';

  @override
  String get userBlockedYou => 'Người dùng này đã chặn bạn';

  @override
  String get unblock => 'Bỏ chặn';

  @override
  String get premiumSubscription => 'Codex cao cấp';

  @override
  String get premiumActive => 'HOẠT ĐỘNG';

  @override
  String get premiumFeatureNoAds => 'Trải nghiệm không có quảng cáo';

  @override
  String get premiumFeatureMonthlyCoins => '45 xu Codex mỗi tháng';

  @override
  String get premiumFeatureBadge => 'Huy hiệu cao cấp độc quyền';

  @override
  String premiumExpiryDate(String date) {
    return 'Hết hạn: $date';
  }

  @override
  String get purchaseButton => 'Mua hàng';

  @override
  String get restorePurchases => 'Khôi phục mua hàng';

  @override
  String get coinPackageSubtitle => 'Gói tiền xu Codex';

  @override
  String get premiumActivated => 'Thành viên cao cấp đã được kích hoạt! 🎉';

  @override
  String get giftReceivedTitle => 'Đã nhận được quà! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName đã gửi cho bạn $senderName Xu cho \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Đã gửi quà ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Bạn đã gửi $amount xu cho tác giả $amount.';
  }

  @override
  String get premiumActiveTitle => 'Hoạt động cao cấp! 🌟';

  @override
  String get premiumActiveBody =>
      'Tư cách thành viên Codex Premium của bạn đã được kích hoạt thành công. Cảm ơn!';

  @override
  String get coinsLoadedTitle => 'Đã nạp xu 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Tiền được thêm vào tài khoản của bạn. Chúc bạn đọc vui vẻ!';
  }

  @override
  String get editorsChoiceDesc => 'Phải đọc, nhất định phải xem';

  @override
  String get channels => 'Kênh';

  @override
  String get createChannel => 'Tạo kênh';

  @override
  String get channelDesc => 'Mô tả';

  @override
  String get channelNameHint => 'Ví dụ: Câu lạc bộ sách';

  @override
  String get joinChannel => 'Tham gia kênh';

  @override
  String get channelMembers => 'Thành viên';

  @override
  String get noChannels => 'Chưa có kênh nào. Tạo một cái!';

  @override
  String get createChannelTitle => 'Tạo kênh';

  @override
  String get noPinnedMessages => 'Không có tin nhắn được ghim.';

  @override
  String pinnedBy(String senderName) {
    return 'Được ghim bởi $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Chế độ chậm đang hoạt động. Vui lòng đợi ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Đang tải lên phương tiện...';

  @override
  String get shareImage => 'Chia sẻ hình ảnh';

  @override
  String get shareVideo => 'Chia sẻ video';

  @override
  String get camera => 'Máy ảnh';

  @override
  String get moderationSettings => 'Cài đặt kiểm duyệt';

  @override
  String get slowMode => 'Chế độ chậm';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s thời gian chờ giữa các tin nhắn';
  }

  @override
  String get selectDuration => 'Chọn thời lượng';

  @override
  String userMutedFor(String duration) {
    return 'Người dùng bị tắt tiếng vì $duration';
  }

  @override
  String get myProfile => 'Hồ sơ của tôi';

  @override
  String get promoteToAdmin => 'Thăng cấp lên quản trị viên';

  @override
  String get demoteAdmin => 'Xóa quản trị viên';

  @override
  String get muteUser => 'Tắt tiếng';

  @override
  String get kick => 'Đá';

  @override
  String get ban => 'Cấm';

  @override
  String get unpinMessage => 'Bỏ ghim tin nhắn';

  @override
  String get pinMessage => 'Ghim tin nhắn';

  @override
  String welcomeToRoom(String roomName) {
    return 'Chào mừng đến với phòng #$roomName!';
  }

  @override
  String get startConversation => 'Bắt đầu cuộc trò chuyện.';

  @override
  String get typeToSearch => 'Nhập để tìm kiếm';

  @override
  String noResultsFor(String query) {
    return 'Không có kết quả cho \"$query\"';
  }

  @override
  String get changePassword => 'Thay đổi mật khẩu';

  @override
  String get oldPassword => 'Mật khẩu cũ';

  @override
  String get newPassword => 'Mật khẩu mới';

  @override
  String get passwordRequired => 'Yêu cầu mật khẩu';

  @override
  String get incorrectPassword => 'Mật khẩu sai';

  @override
  String get passwordUpdated => 'Đã cập nhật mật khẩu thành công';

  @override
  String enterRoomPassword(String roomName) {
    return 'Nhập mật khẩu cho #$roomName';
  }

  @override
  String get textChannels => 'KÊNH VĂN BẢN';

  @override
  String get createTextChannel => 'Tạo kênh văn bản';

  @override
  String get textChannel => 'Kênh văn bản';

  @override
  String get lockedChannel => 'Kênh bị khóa (Đã mã hóa)';

  @override
  String get editChannel => 'Chỉnh sửa kênh';

  @override
  String get channelDescription => 'Mô tả kênh';

  @override
  String get members => 'THÀNH VIÊN';

  @override
  String get online => 'TRỰC TUYẾN';

  @override
  String get offline => 'Ngoại tuyến';

  @override
  String get owner => 'chủ sở hữu';

  @override
  String get admin => 'Quản trị viên';

  @override
  String slowModeDesc(int seconds) {
    return 'Thành viên có thể gửi tin nhắn mỗi $seconds giây.';
  }

  @override
  String get channelCreated => 'Kênh được tạo thành công';

  @override
  String get channelDeleted => 'Đã xóa kênh';

  @override
  String get deleteChannelConfirm =>
      'Bạn có chắc chắn muốn xóa kênh này không? Không thể hoàn tác.';

  @override
  String get leaveChannelConfirm =>
      'Bạn có chắc chắn muốn rời khỏi kênh này không?';

  @override
  String get messagePinned => 'Đã ghim tin nhắn';

  @override
  String get messageUnpinned => 'Đã bỏ ghim tin nhắn';

  @override
  String get searchChannels => 'Tìm kiếm kênh';

  @override
  String get searchMembers => 'Tìm kiếm thành viên';

  @override
  String get noMembers => 'Không tìm thấy thành viên nào';

  @override
  String get gallery => 'Thư viện ảnh';

  @override
  String get copyText => 'Sao chép văn bản';

  @override
  String get readingListCreated => 'Đã tạo danh sách đọc';

  @override
  String get readingListDeleted => 'Danh sách đọc đã bị xóa';

  @override
  String get addToReadingList => 'Thêm vào danh sách đọc';

  @override
  String get createReadingList => 'Tạo danh sách đọc';

  @override
  String get publicList => 'công khai';

  @override
  String get privateList => 'Danh sách riêng tư';

  @override
  String get emptyReadingList => 'Danh sách đọc này trống';

  @override
  String get join => 'Tham gia';

  @override
  String get required => 'Bắt buộc';

  @override
  String get closeSearch => 'Đóng tìm kiếm';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Hãy xem danh sách đọc \'$listName\' tôi đã tạo trên Codex! Chứa $listName những câu chuyện hay.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Danh sách đọc Codex của tôi: $listName';
  }

  @override
  String get noReadingListsCreated => 'Bạn chưa tạo bất kỳ danh sách nào.';

  @override
  String get noPublicReadingLists =>
      'Không có danh sách công khai cho người dùng này.';

  @override
  String get untitledCollection => 'Bộ sưu tập không có tiêu đề';

  @override
  String get shareList => 'Chia sẻ danh sách';

  @override
  String get addMembers => 'Thêm thành viên';

  @override
  String get broadcastChannel => 'Kênh phát sóng';

  @override
  String get broadcastRoom => 'Phòng phát sóng';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Chỉ quản trị viên mới có thể đăng bài trong phòng này.';

  @override
  String get roomCapacity => 'Công suất phòng';

  @override
  String get unlimited => 'Không giới hạn';

  @override
  String usersCount(int count) {
    return '$count Người dùng';
  }

  @override
  String get roomFull => 'Phòng đầy đủ';

  @override
  String get joinRoom => 'Tham gia phòng';

  @override
  String chapterAge(String age) {
    return 'Chương $age';
  }

  @override
  String get synopsis => 'Tóm tắt';

  @override
  String get nextBook => 'Cuốn sách tiếp theo';

  @override
  String get currentlyReading => 'Hiện đang đọc';

  @override
  String get editorsChoiceAction => 'Sự lựa chọn của biên tập viên';

  @override
  String matchScore(int score) {
    return '%$score Trận đấu';
  }

  @override
  String get nearby => 'lân cận';

  @override
  String get editMatchProfile => 'Chỉnh sửa hồ sơ đối sánh';

  @override
  String get photosMax5 => 'Ảnh (Tối đa 6)';

  @override
  String get booksReadCount => 'Sách đã đọc';

  @override
  String get favoriteBook => 'Sách yêu thích';

  @override
  String get top10Books => 'Sách yêu thích';

  @override
  String get bookLabel => 'Sách';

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
  String get publishedANewStory => 'đã xuất bản một câu chuyện mới';

  @override
  String get publishedANewChapter => 'đã đăng chap mới';

  @override
  String get codexChatTitle => 'Trò chuyện với Codex';

  @override
  String get codexChatSubtitle => 'Trò chuyện với nhân vật';

  @override
  String get codexChatBadge => 'trí tuệ nhân tạo';

  @override
  String get codexPreparing => 'Đang chuẩn bị Codex...';

  @override
  String get codexActivate => 'Kích hoạt Codex';

  @override
  String get codexLoadingInfo =>
      'Đang tải xuống công cụ Codex (~ 2,5 GB). Đây là quy trình một lần để sử dụng hoàn toàn ngoại tuyến.';

  @override
  String get codexFirstTimeInfo =>
      'Để trò chuyện với nhân vật này, tôi cần tải Codex engine về điện thoại của bạn (~2,5 GB). Sau khi tải xuống, nó hoạt động ngoại tuyến 100%.';

  @override
  String get stopDownload => 'Dừng tải xuống';

  @override
  String get codexOfflineSupport => 'Không cần internet sau khi tải xuống';

  @override
  String get poweredByCodex => 'Được cung cấp bởi Codex';

  @override
  String get aboutCodex => 'Giới thiệu về Codex';

  @override
  String get codexDescription =>
      'Codex là một công cụ AI độc quyền được phát triển riêng cho Codex Story. Tất cả quá trình xử lý diễn ra trực tiếp trên thiết bị của bạn.';

  @override
  String get codexLabelEngine => '🚀 Động cơ';

  @override
  String get codexLabelPrivacy => '🔒 Quyền riêng tư';

  @override
  String get codexLabelInternet => '🌐Internet';

  @override
  String get codexLabelChat => '💬 Trò chuyện';

  @override
  String get codexStatusUnlimitedChat => 'Nhắn tin không giới hạn';

  @override
  String get codexStatusPrivacyInfo =>
      'Dữ liệu không bao giờ rời khỏi thiết bị';

  @override
  String get codexStatusNoInternet => 'Không bắt buộc (Hoàn toàn ngoại tuyến)';

  @override
  String get codexStatusCheckingDevice => 'Đang kiểm tra thiết bị...';

  @override
  String get codexStatusCheckingModel => 'Đang kiểm tra tệp mô hình...';

  @override
  String get codexStatusLoadingContext =>
      'Đang tải các chương và bối cảnh nhân vật...';

  @override
  String get codexStatusStartingSession => 'Đang bắt đầu phiên ký tự...';

  @override
  String get codexToChatWith => 'để trò chuyện với';

  @override
  String codexChatHint(String characterName) {
    return 'Nói chuyện với $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Không tìm thấy tập tin mô hình. Vui lòng tải xuống trước.';

  @override
  String get storyWorldTitle => 'Thế giới truyện';

  @override
  String get charactersTab => 'nhân vật';

  @override
  String get glossaryTab => 'Thuật ngữ';

  @override
  String get timelineTab => 'Dòng thời gian';

  @override
  String get factionsTab => 'Phe phái';

  @override
  String get worldMapTab => 'Bản đồ thế giới';

  @override
  String get relationMapTab => 'Bản đồ quan hệ';

  @override
  String get factionName => 'Tên phe phái';

  @override
  String get factionMotto => 'Phương châm';

  @override
  String get factionMottoHint => 'Ví dụ: Đoàn kết là sức mạnh...';

  @override
  String get factionDescription => 'Mô tả';

  @override
  String get factionColor => 'Màu sắc';

  @override
  String get factionMembers => 'Thành viên';

  @override
  String get addFaction => 'Thêm phe phái';

  @override
  String get editFaction => 'Chỉnh sửa phe phái';

  @override
  String get noFactionsYet => 'Chưa có phe phái nào được thêm vào.';

  @override
  String get selectMembers => 'Chọn thành viên';

  @override
  String memberCount(int count) {
    return '$count Thành viên';
  }

  @override
  String get addRelation => 'Thêm mối quan hệ';

  @override
  String get editRelation => 'Chỉnh sửa mối quan hệ';

  @override
  String get relationType => 'Loại';

  @override
  String get relationRomantic => '❤️ Lãng mạn';

  @override
  String get relationEnemy => '⚔️ Kẻ thù';

  @override
  String get relationFamily => '👨‍👩‍👧 Gia đình';

  @override
  String get relationAlly => '🤝 đồng minh';

  @override
  String get relationRival => '🔥 Đối thủ';

  @override
  String get relationMentor => '🎓 Người cố vấn';

  @override
  String get relationBetrayal => '💔 Sự phản bội';

  @override
  String get relationServant => '🛡️ Người hầu';

  @override
  String get relationPolitical => '🏛️ Chính trị';

  @override
  String get relationMysterious => '❓ Bí ẩn';

  @override
  String get relationDescription => 'Mô tả';

  @override
  String get relationStrength => 'Sức mạnh mối quan hệ';

  @override
  String get relationDirection => 'Hướng';

  @override
  String get oneWay => 'Một chiều';

  @override
  String get twoWay => 'hai chiều';

  @override
  String get showAll => 'Tất cả';

  @override
  String get connections => 'kết nối';

  @override
  String get noRelationsYet =>
      'Chưa có mối quan hệ nhân vật nào được thêm vào.';

  @override
  String get selectCharacter => 'Chọn nhân vật';

  @override
  String get fromCharacter => 'Từ';

  @override
  String get toCharacter => 'Đến';

  @override
  String get characterStatus => 'Trạng thái';

  @override
  String get statusAlive => 'Còn sống';

  @override
  String get statusDead => 'Chết';

  @override
  String get statusMissing => 'Thiếu';

  @override
  String get statusUnknown => 'Không xác định';

  @override
  String get firstAppearance => 'Xuất hiện lần đầu';

  @override
  String get firstAppearanceHint => 'Ví dụ: Chương 3';

  @override
  String get personalityTraits => 'Đặc điểm tính cách';

  @override
  String get addTrait => 'Thêm đặc điểm';

  @override
  String get traitName => 'Tên đặc điểm';

  @override
  String get traitNameHint => 'Ví dụ: Lòng dũng cảm';

  @override
  String get traitValue => 'Giá trị (1-10)';

  @override
  String get characterGallery => 'Thư viện nhân vật';

  @override
  String get addImage => 'Thêm hình ảnh';

  @override
  String get characterProfile => 'Hồ sơ nhân vật';

  @override
  String get worldMap => 'Bản đồ thế giới';

  @override
  String get uploadMap => 'Tải lên bản đồ';

  @override
  String get addPin => 'Thêm Ghim';

  @override
  String get editPin => 'Chỉnh sửa Ghim';

  @override
  String get pinTitle => 'Tên địa điểm';

  @override
  String get pinDescription => 'Mô tả vị trí';

  @override
  String get noPinsYet => 'Chưa có ghim nào được thêm vào.';

  @override
  String get noMapYet => 'Chưa có bản đồ thế giới nào được tải lên.';

  @override
  String get tapToAddPin => 'Nhấn vào bản đồ để thêm ghim';

  @override
  String get authorControls => 'Kiểm soát tác giả';

  @override
  String get visibilitySettings => 'Cài đặt hiển thị';

  @override
  String get hideItem => 'Ẩn';

  @override
  String get showItem => 'Hiển thị';

  @override
  String get spoilerProtection => 'Bảo vệ spoiler';

  @override
  String get visibleAfterChapter => 'Hiển thị sau chương';

  @override
  String get worldStats => 'Thống kê thế giới';

  @override
  String get hiddenItems => 'Mục ẩn';

  @override
  String get visibleItems => 'Các mục hiển thị';

  @override
  String get exploreWorld => 'Khám phá thế giới';

  @override
  String get worldBuilding => 'Tòa nhà thế giới';

  @override
  String get noContentYet => 'Chưa có nội dung nào được thêm vào.';

  @override
  String get writeToCreateStory => 'Viết để tạo nên một câu chuyện';

  @override
  String get recordToCreateStory => 'Ghi lại để tạo một câu chuyện';

  @override
  String get voiceNoteManagementDesc =>
      'Có một ghi chú bằng giọng nói kèm theo câu chuyện của bạn. Bạn muốn làm gì?';

  @override
  String get draftAutoLoaded => 'Bản nháp được tải tự động';

  @override
  String get draftFound => 'Đã tìm thấy bản nháp';

  @override
  String get draftRestoreQuestion =>
      'Bạn có một bản nháp chưa được lưu. Bạn có muốn tải nó không?';

  @override
  String get noDelete => 'Không, Xóa';

  @override
  String get yesLoad => 'Có, tải';

  @override
  String get selectHint => 'Chọn...';

  @override
  String get currentMembers => 'Thành viên hiện tại';

  @override
  String get charactersCount => 'đếm ký tự';

  @override
  String get wordCountLabel => 'đếm từ';

  @override
  String get overview => 'Tổng quan';

  @override
  String get analytics => 'Phân tích';

  @override
  String get quickLook => 'Nhìn nhanh';

  @override
  String get likesNoun => 'Lượt thích';

  @override
  String get commentsNoun => 'Bình luận';

  @override
  String get libraryNoun => 'Thư viện';

  @override
  String get authorNoteTab => 'Ghi chú của tác giả';

  @override
  String get storyTip => 'Mẹo câu chuyện';

  @override
  String get dashboardAuthorNoteDesc =>
      'Đảm bảo ảnh bìa của bạn có chất lượng cao. Người đọc nhấp vào những trang bìa hấp dẫn hơn 40%.';

  @override
  String get formatInteractive => 'Câu chuyện tương tác';

  @override
  String get formatStandard => 'Tiêu chuẩn';

  @override
  String get interactiveStoryDesc =>
      'Tạo một tiểu thuyết tương tác với các đường dẫn phân nhánh và các kết thúc khác nhau dựa trên lựa chọn của người đọc.';

  @override
  String get standardStoryDesc =>
      'Kinh nghiệm đọc tuyến tính truyền thống được viết theo từng chương.';

  @override
  String get nodes => 'Nút';

  @override
  String get roadmap => 'Lộ trình';

  @override
  String get howToWriteInteractive =>
      'Làm thế nào để viết một câu chuyện tương tác?';

  @override
  String get howToWriteStep1Title => 'Tạo nút bắt đầu';

  @override
  String get howToWriteStep1Desc =>
      'Nút đầu tiên bạn thêm vào sẽ trở thành điểm vào của câu chuyện.';

  @override
  String get howToWriteStep2Title => 'Viết văn bản câu chuyện';

  @override
  String get howToWriteStep2Desc =>
      'Viết các đoạn văn mà người đọc sẽ thấy bên trong nút.';

  @override
  String get howToWriteStep3Title => 'Thêm tùy chọn quyết định';

  @override
  String get howToWriteStep3Desc =>
      'Thêm các nút như “Go left”, “Go right” cho người đọc.';

  @override
  String get howToWriteStep4Title => 'Liên kết các nút với nhau';

  @override
  String get howToWriteStep4Desc => 'Chọn nút mà mỗi quyết định sẽ dẫn đến.';

  @override
  String get howToWriteStep5Title => 'Đặt điểm cuối';

  @override
  String get howToWriteStep5Desc =>
      'Đánh dấu các nút nơi câu chuyện kết thúc là \'Điểm kết thúc\'.';

  @override
  String get gotItClose => 'Hiểu rồi, đóng lại';

  @override
  String get totalNodes => 'Tổng số nút';

  @override
  String get endPoints => 'Điểm cuối';

  @override
  String get noChoiceNodes => 'Không có sự lựa chọn';

  @override
  String get unlinkedOptions => 'Đã hủy liên kết';

  @override
  String get fullyLinked => 'Liên kết đầy đủ';

  @override
  String get missingLink => 'Thiếu liên kết';

  @override
  String get noOptions => 'Không có tùy chọn';

  @override
  String get endNode => 'Nút cuối';

  @override
  String get unlinked => 'Đã hủy liên kết';

  @override
  String get notSet => 'Chưa đặt';

  @override
  String nodeOptions(int count) {
    return 'Tùy chọn: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Bạn có chắc chắn muốn xóa nút này và các tùy chọn được liên kết của nó không?';

  @override
  String get treeStartNode => 'Nút bắt đầu';

  @override
  String get treeNormalNode => 'Nút thông thường';

  @override
  String get treeEndNode => 'Nút cuối';

  @override
  String get treeWarning => 'Thiếu/Lỗi';

  @override
  String routeTo(String target) {
    return 'Mục tiêu: $target';
  }

  @override
  String get nodeEditor => 'Trình chỉnh sửa nút';

  @override
  String get addNode => 'Thêm nút mới';

  @override
  String get editNode => 'Chỉnh sửa nút';

  @override
  String get nodeTitle => 'Tiêu đề nút';

  @override
  String get nodeContent => 'Nội dung câu chuyện';

  @override
  String get nodeTitleHint => 'Ví dụ: Khu rừng tối';

  @override
  String get nodeContentHint =>
      'Điều gì xảy ra trong phần này của câu chuyện? Hãy tả lại cảnh...';

  @override
  String get nodeIsEnd => 'Đây có phải là điểm KẾT THÚC không?';

  @override
  String get nodeIsEndDesc =>
      'Nếu được chọn, không có lựa chọn nào được đưa ra và câu chuyện kết thúc tại đây.';

  @override
  String get options => 'Tùy chọn';

  @override
  String get addOption => 'Thêm tùy chọn';

  @override
  String get optionTextHint => 'Ví dụ: Đi sâu hơn vào rừng';

  @override
  String get targetNodeNotSet => 'Nút mục tiêu chưa được đặt';

  @override
  String targetNodeSet(String target) {
    return 'Mục tiêu: $target';
  }

  @override
  String get selectTargetNode => 'Chọn nút mục tiêu';

  @override
  String get nodeStartStart => 'Bắt đầu lại';

  @override
  String nodeTransitions(int count) {
    return 'Bước $count';
  }

  @override
  String get decisionRequired => 'Quyết định cần thiết:';

  @override
  String get noOptionForReader =>
      'Không có tùy chọn nào được thêm vào cho người đọc ở đây.';

  @override
  String get optionNotLinked =>
      'Tùy chọn này chưa được liên kết với bất kỳ nút nào!';

  @override
  String get storyEnd => 'KẾT THÚC';

  @override
  String storyEndSteps(int count) {
    return 'Bạn đã đạt đến đích này sau $count bước!';
  }

  @override
  String get storyEndChoices =>
      'Sự lựa chọn của bạn đã dẫn bạn đến kết thúc này.';

  @override
  String get playAgainDiff => 'Chơi lại với những lựa chọn khác nhau';

  @override
  String get badgeInteractive => 'TƯƠNG TÁC';

  @override
  String get badgeDuet => 'Song ca';

  @override
  String get badgeAudioBook => 'SÁCH ÂM THANH';

  @override
  String get likeLoginRequired => 'Bạn cần phải đăng nhập để thích.';

  @override
  String get giftLoginRequired => 'Bạn cần đăng nhập để gửi quà.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Xu được gửi cho tác giả! Cảm ơn bạn 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Không gửi được quà: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Đã xảy ra lỗi: $error';
  }

  @override
  String get targetNodeNotFound => 'Nút mục tiêu không được tìm thấy.';

  @override
  String get noDataFound => 'Không tìm thấy dữ liệu.';

  @override
  String get goBack => 'Quay lại';

  @override
  String welcomeUser(String name) {
    return 'Chào mừng, $name';
  }

  @override
  String get writeJourneyReady =>
      'Hôm nay bạn có thể làm gì trên hành trình sáng tác của mình?';

  @override
  String get coAuthors => 'đồng tác giả';

  @override
  String get addCoAuthor => 'Thêm';

  @override
  String get noCoAuthorsYet => 'Chưa có đồng tác giả.';

  @override
  String get searchUserHint => 'Tìm kiếm với tên người dùng...';

  @override
  String get coAuthorInviteTitle => 'Lời mời đồng tác giả';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName đã thêm bạn làm đồng tác giả cho câu chuyện \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Truyện Không Tên';

  @override
  String get anonymousWriter => 'Một nhà văn';

  @override
  String currentlyEditing(String name) {
    return 'Đang chỉnh sửa: $name';
  }

  @override
  String get unnamedCoAuthor => 'Đồng tác giả';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Chúng tôi khuyên bạn nên để lại ít nhất 3 chương miễn phí cho Codex Originals. Nếu độc giả thích những chương đầu tiên, họ sẽ muốn mua phần còn lại của câu chuyện.';

  @override
  String get swipeUpForNextCody => 'Vuốt lên để xem Cody\'s tiếp theo';

  @override
  String get featuresSection => 'TÍNH NĂNG';

  @override
  String get codexWrapped => 'Codex được bọc';

  @override
  String get codexWrappedDesc => 'Tóm tắt đọc hàng năm của bạn';

  @override
  String get readingChallenges => 'Thử thách đọc';

  @override
  String get readingChallengesDesc => 'Đặt mục tiêu đọc của bạn';

  @override
  String get writingStreak => 'Viết sọc';

  @override
  String get writingStreakDesc => 'Theo dõi thói quen viết hàng ngày của bạn';

  @override
  String get bookClubs => 'Câu lạc bộ sách';

  @override
  String get bookClubsDesc => 'Cùng nhau đọc và thảo luận';

  @override
  String get writingMarathon => 'Viết Marathon';

  @override
  String get writingMarathonDesc => 'Sự kiện theo phong cách NaNoWriMo';

  @override
  String get wrappedLoading => 'Tổng kết một năm của bạn...';

  @override
  String get wrappedNoData => 'Chưa đủ dữ liệu';

  @override
  String get wrappedNoDataDesc =>
      'Hãy tiếp tục đọc và viết để mở khóa Codex Wrapped của bạn!';

  @override
  String get wrappedSwipe => 'Vuốt';

  @override
  String wrappedYourYear(int year) {
    return '$year là năm của bạn!';
  }

  @override
  String get wrappedStoriesRead => 'truyện đã đọc';

  @override
  String get wrappedTopGenre => 'Thể loại hàng đầu';

  @override
  String get wrappedTopGenreDesc => 'Thể loại đã đánh cắp trái tim của bạn';

  @override
  String get wrappedReadingTime => 'Tổng thời gian đọc';

  @override
  String get wrappedReadingTimeDesc => 'dành hàng giờ để đi sâu vào câu chuyện';

  @override
  String get wrappedWordsRead => 'Từ Marathon';

  @override
  String get wrappedWordsReadDesc => 'từ đọc';

  @override
  String get wrappedWriterSoul => 'Tâm hồn nhà văn';

  @override
  String get wrappedWriterSoulDesc => 'từ viết';

  @override
  String wrappedPercentile(int percentile) {
    return 'Bạn đang ở trong top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Trong số những người đọc Codex';

  @override
  String get wrappedLongestStreak => 'Vệt dài nhất';

  @override
  String get wrappedLongestStreakDesc => 'ngày viết liên tiếp - tuyệt vời!';

  @override
  String get quizTitle => 'Bạn là nhân vật nào?';

  @override
  String get quizDesc => 'Hãy làm bài trắc nghiệm tính cách!';

  @override
  String get quizYouAre => 'Bạn là...';

  @override
  String quizShareText(String name) {
    return 'Tôi đã nhận được $name! Bạn là nhân vật nào? #Codex';
  }

  @override
  String get quizChatBtn => 'Trò chuyện';

  @override
  String get quoteStudioTitle => 'Thẻ trích dẫn';

  @override
  String get quoteStudioShareBtn => 'Chia sẻ';

  @override
  String get quoteCardTitle => 'Thẻ trích dẫn';

  @override
  String get quoteShare => 'Chia sẻ';

  @override
  String get challengesTitle => 'Thử thách đọc';

  @override
  String get challengesEmpty => 'Chưa đặt mục tiêu';

  @override
  String get challengesEmptyDesc =>
      'Đặt mục tiêu đọc để tăng động lực của bạn!';

  @override
  String get challengesAddGoal => 'Thêm mục tiêu';

  @override
  String get challengesPickGoal => 'Chọn một mục tiêu';

  @override
  String get challengesSetTarget => 'Đặt mục tiêu của bạn';

  @override
  String challengesGoalSet(int target) {
    return 'Đặt mục tiêu: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Mục tiêu đọc';
  }

  @override
  String get challengeGenreExplorer => 'Khám phá thể loại';

  @override
  String get challengeNewAuthors => 'Khám phá tác giả mới';

  @override
  String get challengeReadingMarathon => 'Đọc Marathon';

  @override
  String get challengeChapterHunter => 'Chương thợ săn';

  @override
  String get streakTitle => 'Viết sọc';

  @override
  String get streakDaysInRow => 'ngày liên tiếp';

  @override
  String streakLongest(int days) {
    return 'Dài nhất: $days ngày';
  }

  @override
  String get streakCalendar => 'Viết lịch';

  @override
  String get streakDailyGoal => 'Mục tiêu hàng ngày';

  @override
  String get streakRecordStreak => 'Chuỗi kỷ lục';

  @override
  String get streakFreezing => 'Streak đang đóng băng!';

  @override
  String get streakFreezingDesc =>
      'Hôm nay bạn chưa viết. Giải cứu chuỗi của bạn với 10 xu!';

  @override
  String get streakRescue => 'Cứu hộ';

  @override
  String get streakRescued => 'Streak được giải cứu! 🔥';

  @override
  String get streakNotEnoughCoins => 'Không đủ xu';

  @override
  String get streakLessLabel => 'Ít hơn';

  @override
  String get streakMoreLabel => 'Thêm';

  @override
  String get streakWords => 'từ';

  @override
  String get bookClubTitle => 'Câu lạc bộ sách';

  @override
  String get bookClubDiscover => 'Khám phá';

  @override
  String get bookClubMine => 'Câu lạc bộ của tôi';

  @override
  String get bookClubCreate => 'Tạo câu lạc bộ';

  @override
  String get bookClubJoin => 'Tham gia';

  @override
  String get bookClubJoined => 'Đã tham gia câu lạc bộ! 🎉';

  @override
  String get bookClubCreated => 'Câu lạc bộ được tạo ra! 🎉';

  @override
  String get bookClubNoClubs => 'Chưa có câu lạc bộ nào. Tạo cái đầu tiên!';

  @override
  String get bookClubNoJoined => 'Bạn chưa tham gia câu lạc bộ nào';

  @override
  String get bookClubName => 'Tên câu lạc bộ';

  @override
  String get bookClubDescription => 'Mô tả';

  @override
  String get bookClubStoryId => 'ID câu chuyện (tùy chọn)';

  @override
  String bookClubMembers(int count) {
    return '$count thành viên';
  }

  @override
  String get liveReadingTitle => 'Đọc trực tiếp';

  @override
  String get liveLabel => 'TRỰC TIẾP';

  @override
  String get liveListeners => 'người nghe';

  @override
  String get liveYouAreReading => 'Bạn đang đọc';

  @override
  String get liveYouAreListening => 'Nghe';

  @override
  String get liveReading => 'Bạn đang đọc';

  @override
  String get liveListening => 'Nghe';

  @override
  String get liveWriteMsg => 'Viết tin nhắn...';

  @override
  String get liveChatHint => 'Nhập tin nhắn...';

  @override
  String get liveSessionEnded => 'Phiên kết thúc';

  @override
  String get betaReaderTitle => 'Chọn trình đọc Beta';

  @override
  String get betaReaderInfo =>
      'Những độc giả được chọn có thể đọc và bình luận về chương này trước khi nó được xuất bản. Bạn có thể chọn tối đa 5 người.';

  @override
  String betaReaderSend(int count) {
    return 'Gửi ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Đã gửi tới độc giả $count beta! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Không tìm thấy người theo dõi';

  @override
  String get betaInviteTitle => '📝 Lời mời đọc bản Beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Bạn đã được mời đọc \"$storyTitle\" — $storyTitle trước khi nó được xuất bản!';
  }

  @override
  String get marathonTitle => 'Viết Marathon';

  @override
  String get marathonStyle => 'Phong cách NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Sự kiện đang hoạt động';

  @override
  String get marathonLeaderboard => '🏆 Bảng xếp hạng';

  @override
  String get marathonNoEvents => 'Hiện tại không có sự kiện nào đang diễn ra';

  @override
  String get marathonComingSoon =>
      'Cuộc chạy marathon lớn bắt đầu vào tháng 11!';

  @override
  String get marathonJoin => 'Tham gia';

  @override
  String marathonTargetWords(int target) {
    return 'Mục tiêu: $target từ';
  }

  @override
  String get marathonJoined => 'Bạn đã tham gia cuộc chạy marathon! ✍️';

  @override
  String get marathonWords => 'lời nói';

  @override
  String marathonTarget(int count) {
    return 'Mục tiêu: $count từ';
  }

  @override
  String marathonWordCount(int count) {
    return '$count từ';
  }

  @override
  String get giftChapterTitle => '🎁 Quà tặng tập phim!';

  @override
  String get giftChapterPrice => 'Với 5 xu';

  @override
  String get giftSearchUser => 'Tìm kiếm người dùng...';

  @override
  String get giftSendBtn => 'Gửi 🎁';

  @override
  String get giftNotEnoughCoins => 'Không đủ xu';

  @override
  String get giftAlreadyOwned => 'Người dùng này đã sở hữu chương này';

  @override
  String get giftNotifTitle => '🎁 Quà tặng chương!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender tặng bạn chương \"$sender\"!';
  }

  @override
  String get audioComments => 'Bình luận âm thanh';

  @override
  String get audioCommentsRecord => 'Ghi lại';

  @override
  String get audioCommentsStop => 'Dừng lại';

  @override
  String get audioCommentsEmpty =>
      'Chưa có bình luận âm thanh nào. Hãy là người đầu tiên! 🎙️';

  @override
  String get audioCommentAdded => 'Đã thêm bình luận âm thanh!';

  @override
  String get spoilerLabel => '⚠️ Tiết lộ nội dung — Nhấn để tiết lộ';

  @override
  String purchaseBuyAll(int price) {
    return 'Mua tất cả ($price xu)';
  }

  @override
  String get purchaseBuyAllDesc => 'Mở khóa tất cả các chương cùng một lúc';

  @override
  String get purchaseBuyAllTitle => 'Mua tất cả các chương';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Mở khóa tất cả các chương để nhận xu $price? (Giảm giá 20%!)';
  }

  @override
  String get purchaseBuyBtn => 'MUA';

  @override
  String get purchaseSuccess => 'Tất cả các chương đã được mở khóa! 🎉';

  @override
  String get pdfExportTitle => 'Tải xuống dưới dạng PDF';

  @override
  String get pdfExportDesc => 'Đọc truyện ngoại tuyến';

  @override
  String get pdfGenerating => 'Đang tạo PDF...';

  @override
  String get pdfGenerateError => 'Không thể tạo PDF';

  @override
  String get voiceMappingTitle => 'Bản đồ giọng nói';

  @override
  String get voiceMappingSave => 'Lưu';

  @override
  String get voiceMappingInfo =>
      'Chọn một giọng nói khác nhau cho mỗi nhân vật. Trong quá trình đọc TTS, các đoạn hội thoại sẽ được đọc bằng giọng nói được ánh xạ.';

  @override
  String get voiceMappingSaved => 'Đã lưu bản đồ giọng nói! 🎙️';

  @override
  String get voiceMappingNarrator => 'Người kể chuyện';

  @override
  String get fanficLabel => 'Tiểu thuyết của người hâm mộ';

  @override
  String get fanficOriginalStory => 'Câu chuyện gốc';

  @override
  String get fanficBadge => 'FIC FIC FIC';

  @override
  String get fanficCreateLabel => 'Đây có phải là fanfic không?';

  @override
  String get fanficSelectOriginal => 'Chọn câu chuyện gốc';

  @override
  String get storyViews => 'Lượt xem';

  @override
  String get storyLikes => 'Lượt thích';

  @override
  String get storyStatus => 'Trạng thái';

  @override
  String get storyCompleted => 'Đã hoàn thành';

  @override
  String get storyOngoing => 'Đang thực hiện';

  @override
  String get storyCopyright => 'Bản quyền';

  @override
  String get storyAllRightsReserved => 'Đã đăng ký Bản quyền';

  @override
  String get storyTargetAudience => 'Đối tượng mục tiêu';

  @override
  String get storyGeneral => 'chung';

  @override
  String storyChapter(int num) {
    return 'Chương $num';
  }

  @override
  String get settingsLibrary => 'Thư viện';

  @override
  String get editorPicksManagement => 'Quản lý lựa chọn của biên tập viên';

  @override
  String get editorPicksAddList => 'Thêm danh sách';

  @override
  String get editorPicksCreateNew => 'Tạo mới';

  @override
  String get editorPicksShowOnHome => 'Hiển thị trên Trang chủ';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Khi tính năng này tắt, các lựa chọn sẽ không xuất hiện trên trang chủ.';

  @override
  String get editorPicksNoneYet => 'Chưa có lựa chọn của biên tập viên';

  @override
  String get editorPicksGetStarted =>
      'Bắt đầu với \"Thêm danh sách\" hoặc \"Tạo mới\"';

  @override
  String get editorPicksUntitled => 'Không có tiêu đề';

  @override
  String get editorPicksUnknown => 'Không xác định';

  @override
  String editorPicksStoryCount(int count) {
    return '$count câu chuyện';
  }

  @override
  String get editorPicksDeactivate => 'Vô hiệu hóa';

  @override
  String get editorPicksActivate => 'Kích hoạt';

  @override
  String get editorPicksChangePriority => 'Thay đổi mức độ ưu tiên';

  @override
  String get editorPicksEdit => 'Chỉnh sửa';

  @override
  String get editorPicksDeleteLabel => 'Xóa';

  @override
  String get editorPicksPriorityHint => 'Mức độ ưu tiên (cao hơn = trên cùng)';

  @override
  String get editorPicksCancel => 'HỦY';

  @override
  String get editorPicksSave => 'LƯU';

  @override
  String get editorPicksDeleteTitle => 'Xóa lựa chọn';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" sẽ bị xóa. Bạn có chắc không?';
  }

  @override
  String get editorPicksDeleteButton => 'XÓA';

  @override
  String get editorPicksImportPublicLists => 'Nhập danh sách công khai';

  @override
  String get editorPicksNoPublicLists =>
      'Không tìm thấy danh sách đọc công khai';

  @override
  String get editorPicksUnnamed => 'Chưa đặt tên';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator câu chuyện';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" đã được thêm vào lựa chọn của biên tập viên!';
  }

  @override
  String get editorPicksDefaultCurator => 'Biên tập viên Codex';

  @override
  String get editorPicksNewPickTitle => 'Lựa chọn của biên tập viên mới';

  @override
  String get editorPicksTitleLabel => 'Tiêu đề';

  @override
  String get editorPicksTitleHint => 'Cho những ngày mưa...';

  @override
  String get editorPicksCuratorLabel => 'Tên người biên tập';

  @override
  String get editorPicksCoverUrlLabel => 'URL bìa (tùy chọn)';

  @override
  String get editorPicksTagsLabel => 'Thẻ (được phân tách bằng dấu phẩy)';

  @override
  String get editorPicksTagsHint => 'lãng mạn, phiêu lưu';

  @override
  String get editorPicksCreateButton => 'TẠO';

  @override
  String get editorPicksCreatedSuccess => 'Lựa chọn mới được tạo ra!';

  @override
  String get editorPicksEditTitle => 'Chỉnh sửa Chọn';

  @override
  String get editorPicksCoverUrlShort => 'URL bìa';

  @override
  String get editorPicksTagsShortLabel => 'Thẻ (dấu phẩy)';

  @override
  String get editorPicksUpdateButton => 'CẬP NHẬT';

  @override
  String get editorPicksSectionTitle => 'Lựa chọn của biên tập viên';

  @override
  String get storyDnaTitle => 'DNA câu chuyện của bạn';

  @override
  String get storyDnaSubtitle => 'Thói quen đọc sách của bạn';

  @override
  String get writerStories => 'Truyện';

  @override
  String get writerReads => 'Đọc';

  @override
  String get writerFollowers => 'Người theo dõi';

  @override
  String get searchInStories => 'Tìm kiếm trong câu chuyện...';

  @override
  String get collaboratorsTab => 'Cộng tác viên';

  @override
  String get quickActions => 'Thao tác nhanh';

  @override
  String get previewAction => 'Xem trước';

  @override
  String get finishAction => 'Kết thúc';

  @override
  String get continueAction => 'Tiếp tục';

  @override
  String get mapTab => 'Bản đồ';

  @override
  String get relationsTab => 'quan hệ';

  @override
  String get detailedAnalysis => 'Phân tích chi tiết';

  @override
  String get analyticsSubtitle =>
      'Khám phá hiệu suất câu chuyện và khán giả của bạn.';

  @override
  String get editMetadata => 'Chỉnh sửa siêu dữ liệu';

  @override
  String get markAsCompleted => 'Đánh dấu là đã hoàn thành';

  @override
  String get markAsOngoing => 'Đánh dấu là đang thực hiện';

  @override
  String get dangerZone => 'Vùng nguy hiểm';

  @override
  String get deleteStoryPermanently => 'Xóa câu chuyện vĩnh viễn';

  @override
  String get globalRanking => 'XẾP HẠNG TOÀN CẦU';

  @override
  String get newAudioChapterTitle => 'Chương âm thanh mới';

  @override
  String get untitledStory => 'Chưa đặt tên';

  @override
  String get anAuthor => 'một tác giả';

  @override
  String get tapToContinue => 'Nhấn để tiếp tục';

  @override
  String get deleteDraft => 'Xóa bản nháp';

  @override
  String get deleteDraftConfirm =>
      'Bạn có chắc chắn muốn xóa vĩnh viễn bản nháp này không?';

  @override
  String get deleteAction => 'Xóa';

  @override
  String get analysisTab => 'Phân tích';

  @override
  String get notEnoughChaptersForAnalysis => 'Không đủ chương để phân tích.';

  @override
  String get engagementScore => 'Điểm tương tác';

  @override
  String get readingConsistency => 'Đọc nhất quán';

  @override
  String get chapterTransitionRate => 'Tỷ lệ chuyển đổi chương (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Quản lý đăng ký';

  @override
  String get mySubscribers => 'Người đăng ký của tôi';

  @override
  String get mySubscribersDesc => 'Xem người đăng ký của bạn';

  @override
  String get appearance => 'Ngoại hình';

  @override
  String get mySubscriptionsTitle => 'Đăng ký của tôi';

  @override
  String get webVersionBeta => 'PHIÊN BẢN TRANG WEB (BETA)';

  @override
  String get webServer => 'Máy chủ web';

  @override
  String webServerRunning(String url) {
    return 'Đang chạy: $url';
  }

  @override
  String get webServerDesc =>
      'Viết câu chuyện của bạn từ trình duyệt máy tính để bàn của bạn';

  @override
  String get addressCopied => 'Đã sao chép địa chỉ vào clipboard!';

  @override
  String get webVersionTitle => 'Phiên bản web Codex';

  @override
  String get betaLabel => 'THỬ NGHIỆM';

  @override
  String get webVersionDesc =>
      'Phiên bản web Codex hiện đang trong giai đoạn thử nghiệm và đang được phát triển tích cực. Tính năng này chỉ dành riêng cho các tác giả sử dụng ứng dụng.';

  @override
  String get whyWebVersion => 'Tại sao phiên bản web?';

  @override
  String get webFeature1 =>
      'Viết thoải mái trên màn hình lớn — sử dụng màn hình rộng và bàn phím đầy đủ của máy tính để bàn để viết câu chuyện của bạn hiệu quả hơn nhiều.';

  @override
  String get webFeature2 =>
      'Đồng bộ hóa tức thì - mọi thứ bạn viết trên điện thoại hoặc web sẽ xuất hiện ngay lập tức trên nền tảng khác.';

  @override
  String get webFeature3 =>
      'Trải nghiệm viết chuyên nghiệp - đưa trải nghiệm tác giả của bạn lên một tầm cao mới với trình chỉnh sửa rộng hơn, thanh công cụ nâng cao và giao diện phù hợp với máy tính để bàn.';

  @override
  String get connectionInfo => 'Thông tin kết nối';

  @override
  String get connectionDesc =>
      'Mở địa chỉ trên trong trình duyệt máy tính của bạn. Điện thoại và máy tính của bạn phải nằm trên cùng một mạng Wi-Fi.';

  @override
  String get betaWarning =>
      'Một số tính năng có thể bị hạn chế trong quá trình thử nghiệm beta hoặc có thể xảy ra lỗi không mong muốn. Nó hỗ trợ 13 ngôn ngữ khác nhau nhưng có thể thiếu bản dịch. Phản hồi của bạn rất có giá trị đối với chúng tôi.';

  @override
  String get okButton => 'được rồi';

  @override
  String get themeTitle => 'chủ đề';

  @override
  String get themeLight => 'Ánh sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get themeSystem => 'Hệ thống';

  @override
  String get chooseTheme => 'Chọn chủ đề';

  @override
  String get followDeviceSetting => 'Theo dõi cài đặt thiết bị';

  @override
  String get brightTheme => 'Chủ đề tươi sáng';

  @override
  String get darkThemeDesc => 'Chủ đề tối';

  @override
  String get wrappedTotalReadTime => 'Tổng thời gian đọc';

  @override
  String get wrappedReadHoursDesc => 'hàng giờ lao vào câu chuyện';

  @override
  String get wrappedWordMarathon => 'Từ Marathon';

  @override
  String get wrappedAuthorSoul => 'Tâm hồn tác giả';

  @override
  String get wrappedWordsWrittenDesc => 'từ viết';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Hàng đầu $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Trong số những người đọc Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days ngày';
  }

  @override
  String get wrappedStreakDesc => 'đã viết liên tiếp - thật tuyệt vời!';

  @override
  String get wrappedKeepExploring => 'Hãy tiếp tục khám phá!';

  @override
  String get challengeYearlyBooksDesc =>
      'Bạn sẽ đọc bao nhiêu câu chuyện trong năm nay?';

  @override
  String get challengeMonthlyGenres => 'Khám phá thể loại';

  @override
  String get challengeMonthlyGenresDesc =>
      'Đọc truyện ở nhiều thể loại khác nhau trong tháng này';

  @override
  String get challengeNewAuthorsDesc =>
      'Khám phá các tác giả mới trong năm nay';

  @override
  String get challengeReadingHours => 'Đọc Marathon';

  @override
  String get challengeReadingHoursDesc =>
      'Bạn sẽ đọc bao nhiêu giờ trong năm nay?';

  @override
  String get challengeChaptersRead => 'Chương thợ săn';

  @override
  String get challengeChaptersReadDesc =>
      'Bạn sẽ hoàn thành bao nhiêu chương trong năm nay?';

  @override
  String get challengeTypeTitle1 => 'Mục tiêu đọc sách hàng năm';

  @override
  String get challengeTypeTitle2 => 'Khám phá thể loại';

  @override
  String get challengeTypeTitle3 => 'Khám phá tác giả mới';

  @override
  String get challengeTypeTitle4 => 'Đọc Marathon';

  @override
  String get challengeTypeTitle5 => 'Chương thợ săn';

  @override
  String get challengeTypeDesc1 => 'đọc truyện';

  @override
  String get challengeTypeDesc2 => 'khám phá các thể loại khác nhau';

  @override
  String get challengeTypeDesc3 => 'khám phá tác giả mới';

  @override
  String get challengeTypeDesc4 => 'đọc giờ';

  @override
  String get challengeTypeDesc5 => 'kết thúc chương';

  @override
  String get bookClubNotStarted => 'Chưa bắt đầu';

  @override
  String get bookClubDefaultName => 'Câu lạc bộ sách';

  @override
  String get bookClubWeek1 => 'Tuần 1';

  @override
  String get challengeDefault => 'thử thách';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Đang gõ...';

  @override
  String get startChatConversation =>
      'Gửi tin nhắn đầu tiên để bắt đầu cuộc trò chuyện.';

  @override
  String get chatBubblePost => 'bài đăng';

  @override
  String get chatBubblePostNotFound => 'Không tìm thấy bài đăng';

  @override
  String get chatBubbleAnonymous => 'Ẩn danh';

  @override
  String get chatBubbleStory => 'Câu chuyện';

  @override
  String get chatBubbleRead => 'Đọc';

  @override
  String get errorLoadingContent => 'Lỗi tải nội dung.';

  @override
  String get newLikeTitle => 'Thích mới!';

  @override
  String chapterWithNumber(int number) {
    return 'Chương $number';
  }

  @override
  String get nextChapter => 'CHƯƠNG TIẾP THEO';

  @override
  String get prevChapter => 'CHƯƠNG TRƯỚC';

  @override
  String get shareSelectedText => 'Chia sẻ văn bản đã chọn';

  @override
  String get selectTextFirst => 'Chọn văn bản đầu tiên';

  @override
  String get shareAsDiscussionDescription =>
      'Chia sẻ dưới dạng bài đăng trong các cuộc thảo luận';

  @override
  String get shareStoryToFriendDescription =>
      'Gửi câu chuyện dưới dạng tin nhắn';

  @override
  String get selectTextToShare => 'Chọn văn bản để chia sẻ';

  @override
  String get autoArrange => 'Tự động sắp xếp';

  @override
  String get factionPowerInfluence => 'Giá trị quyền lực và ảnh hưởng';

  @override
  String get factionPower => 'quyền lực';

  @override
  String get factionInfluence => 'Ảnh hưởng';

  @override
  String get factionLeader => 'Lãnh đạo phe phái';

  @override
  String get factionLeaderRole => 'Lãnh đạo';

  @override
  String get factionNoLeaderSelected => 'Không có người lãnh đạo nào được chọn';

  @override
  String get factionNoLeader => 'Không có người lãnh đạo';

  @override
  String get factionNoMembers => 'Hiện chưa có thành viên nào trong phe này.';

  @override
  String factionPowerPercent(String value) {
    return 'Sức mạnh phe phái: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Ảnh hưởng: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Trưởng nhóm: $name';
  }

  @override
  String get factionPowerLabel => 'quyền lực';

  @override
  String get factionInfluenceLabel => 'Ảnh hưởng';

  @override
  String get timelineDateLabel => 'Ngày/Giờ';

  @override
  String get mapLoadError => 'Không thể tải bản đồ (CORS / Mạng)';

  @override
  String get mapCartographyPanel => 'BẢNG BẢN ĐỒ';

  @override
  String get mapAllLocations => 'Tất cả vị trí';

  @override
  String get mapNoLocationsFound => 'Không tìm thấy địa điểm nào.';

  @override
  String get mapPinLocationType => 'Loại vị trí';

  @override
  String get mapPinDefault => 'Điểm chuẩn';

  @override
  String get mapPinCastle => 'Lâu đài/Thành trì';

  @override
  String get mapPinCity => 'Thành phố / Khu định cư';

  @override
  String get mapPinForest => 'Rừng/Vùng';

  @override
  String get mapPinDungeon => 'Ngục tối / Hầm';

  @override
  String get mapPinTemple => 'Đền Thờ/Khu vực linh thiêng';

  @override
  String get relationTreeView => 'Cây gia phả';

  @override
  String get relationNetworkView => 'Mạng lưới quan hệ';

  @override
  String generationLevel(int level) {
    return 'Thế hệ $level';
  }

  @override
  String get spouse => 'Vợ/chồng';

  @override
  String get siblings => 'Anh chị em';

  @override
  String get descendants => 'Con cháu';

  @override
  String get ancestors => 'Tổ tiên';

  @override
  String get familyTreeTab => 'Cây gia phả';

  @override
  String get moreFamilyTrees => 'Thêm';

  @override
  String get createFamilyTree => 'Tạo cây gia phả';

  @override
  String get familyTreeName => 'Tên gia đình';

  @override
  String get familyTreeNameHint => 'ví dụ: Gia đình Crawley';

  @override
  String get addFamilyMember => 'Thêm thành viên';

  @override
  String get editFamilyMember => 'Chỉnh sửa thành viên';

  @override
  String get memberName => 'Tên';

  @override
  String get memberNameHint => 'Nhập tên người';

  @override
  String get relatedTo => 'Liên quan đến';

  @override
  String get relationLabelTitle => 'Mối quan hệ';

  @override
  String get relationLabelHint =>
      'ví dụ: Con trai, con gái, vợ chồng, cháu nội...';

  @override
  String get familyFounder => 'Người sáng lập gia đình';

  @override
  String get noFamilyTreesYet => 'Chưa có cây gia phả nào được tạo ra.';

  @override
  String get noMembersYet =>
      'Chưa có thành viên nào trong cây này.\nBắt đầu bằng cách thêm người sáng lập.';

  @override
  String get deleteFamilyTree => 'Xóa cây gia phả';

  @override
  String get deleteMember => 'Xóa thành viên';

  @override
  String get familyTreeDeleteConfirm =>
      'Bạn có chắc chắn muốn xóa cây gia phả này và tất cả các thành viên của nó không?';

  @override
  String get memberDeleteConfirm => 'Bạn có chắc chắn muốn xóa thành viên này?';

  @override
  String get familyTreeCreated => 'Cây gia đình được tạo ra.';

  @override
  String get selectNone => 'Không có (Tổ tiên gốc)';

  @override
  String get founderLabel => 'Người sáng lập';

  @override
  String get swipeUpDiscover => 'Vuốt lên để khám phá';

  @override
  String get postSaved => 'Đã lưu bài đăng!';

  @override
  String get postUnsaved => 'Đã xóa bài đăng khỏi đã lưu.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Vuốt sang trái hàng ngày: $count';
  }

  @override
  String get matchEveryone => 'mọi người';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Sở thích chung: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Hương vị tiểu thuyết được chia sẻ ✍️';

  @override
  String get authorCompatibility => 'Khả năng tương thích của tác giả ✨';

  @override
  String get itsAMatch => 'ĐÓ LÀ MỘT TRẬN ĐẤU! 🎉';

  @override
  String get icebreakerPrompt =>
      'Tàu phá băng: Hãy hỏi họ:\n“Điều gì truyền cảm hứng cho bạn nhất khi viết?” ✍️';

  @override
  String get addBook => 'Thêm sách';

  @override
  String get matchProfilePreviewReason => 'Xem trước hồ sơ ✨';

  @override
  String get profileDefaultName => 'Tên';

  @override
  String get genrePsychology => 'Tâm lý học';

  @override
  String get genrePersonalGrowth => 'Phát triển cá nhân';

  @override
  String get focusModeTitle => 'Chế độ lấy nét (Pomodoro)';

  @override
  String get focusModeTooltip => 'Chế độ lấy nét (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Đặt thời gian đọc của bạn và tập trung. Bạn sẽ kiếm được 25 XP khi hết thời gian!';

  @override
  String get focusModeComplete =>
      'Bạn đã hoàn tất thành công Chế độ lấy nét! Bạn đã kiếm được 25 XP.';

  @override
  String get focusModeCongrats => 'Xin chúc mừng!';

  @override
  String get focusModeClose => 'Đóng';

  @override
  String get focusModePause => 'Tạm dừng';

  @override
  String get focusModeResume => 'Tiếp tục';

  @override
  String get focusModeStop => 'Dừng lại';

  @override
  String get focusModeTestLabel => '10 giây (Chế độ kiểm tra)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String get messagesTab => 'Tin nhắn';

  @override
  String get newDiscussion => 'THẢO LUẬN MỚI';

  @override
  String get filters => 'LỌC';

  @override
  String get allPosts => 'Tất cả bài viết';

  @override
  String get popularTopics => 'Chủ đề phổ biến';

  @override
  String get myPosts => 'Bài viết của tôi';

  @override
  String get communityFeed => 'Nguồn cấp dữ liệu cộng đồng';

  @override
  String get searchDiscussionsHint => 'Tìm kiếm thảo luận...';

  @override
  String get popupAnnouncements => 'Thông báo bật lên';

  @override
  String get popupAnnouncementsDesc =>
      'Quản lý cửa sổ bật lên thông báo tùy chỉnh được hiển thị cho người dùng khi khởi chạy ứng dụng và web.';

  @override
  String get newPopupAnnouncement => 'Thông báo bật lên mới';

  @override
  String get editPopupAnnouncement => 'Chỉnh sửa thông báo';

  @override
  String get popupTitle => 'Tiêu đề thông báo';

  @override
  String get popupMessage => 'Tin nhắn thông báo';

  @override
  String get popupImageUrl => 'URL hình ảnh biểu ngữ (Tùy chọn)';

  @override
  String get popupButtonText => 'Văn bản nút';

  @override
  String get popupActionUrl => 'Liên kết hành động (URL - Tùy chọn)';

  @override
  String get popupActiveDays => 'Thời lượng hiển thị';

  @override
  String get popupPlatform => 'Nền tảng mục tiêu';

  @override
  String get popupAllPlatforms => 'Tất cả nền tảng';

  @override
  String get popupOnlyMobile => 'Chỉ di động';

  @override
  String get popupOnlyWeb => 'Chỉ Web';

  @override
  String get popupPublishNow => 'Xuất bản ngay';

  @override
  String get popupAutoTranslateAll => 'Dịch sang tất cả các ngôn ngữ';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Tự động dịch thành công sang 13 ngôn ngữ! Kiểm tra các tab để xem xét.';

  @override
  String get popupPreview => 'Xem trước';

  @override
  String get popupPreviewMode => 'Chế độ xem trước (Kiểm tra quản trị)';

  @override
  String get popupStatistics => 'Thống kê';

  @override
  String get popupViews => 'Lượt xem';

  @override
  String get popupClicks => 'Số nhấp chuột';

  @override
  String get popupCtr => 'Tỷ lệ nhấp qua (TLB)';

  @override
  String get popupRemainingDays => 'Thời lượng còn lại';

  @override
  String get popupUnlimited => 'Không giới hạn / vô thời hạn';

  @override
  String get popupResetStats => 'Đặt lại số liệu thống kê';

  @override
  String get popupDeleteConfirm => 'Bạn có chắc chắn muốn xóa thông báo này?';

  @override
  String get popupResetStatsConfirm =>
      'Bạn có chắc chắn muốn đặt lại bộ đếm thống kê không?';

  @override
  String get popupNoAnnouncements =>
      'Chưa có thông báo bật lên nào được thêm vào.';

  @override
  String get popupInspectNow => 'Kiểm tra ngay';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Để đăng ký tác giả và truy cập nội dung cao cấp, vui lòng sử dụng ứng dụng di động Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Ứng dụng đăng ký không được phê duyệt hoặc hoạt động.';

  @override
  String get directMessages => 'Tin nhắn trực tiếp';

  @override
  String get selectChatToStart =>
      'Chọn một cuộc trò chuyện từ danh sách để bắt đầu trò chuyện.';

  @override
  String get searchChats => 'Tìm kiếm cuộc trò chuyện hoặc người dùng...';

  @override
  String get typeYourMessage => 'Nhập tin nhắn...';

  @override
  String get onlineNow => 'Trực tuyến';

  @override
  String get adminPortal => 'Cổng quản trị Codex';

  @override
  String get adminPortalSubtitle =>
      'Trung tâm quản lý người dùng, nội dung và hệ thống hoàn chỉnh';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Xóa câu chuyện';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Nó gửi thông báo hoa biểu tượng cảm xúc theo ngôn ngữ thiết bị của người dùng.';

  @override
  String get profilBasariylaTamamlandi => 'Hồ sơ đã hoàn tất thành công!';

  @override
  String get yetkisizErisim => '⛔ TRUY CẬP TRÁI PHÉP';

  @override
  String get yeniHikayeBaslat => 'Bắt đầu câu chuyện mới';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Hình ảnh lớn sẽ xuất hiện ở đầu hồ sơ của bạn. Khuyến nghị: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Thông báo được gửi để đếm người dùng!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Câu chuyện này có chứa nội dung người lớn.';

  @override
  String get gider => 'CHI PHÍ';

  @override
  String get dugumKaydedildi => 'Nút được lưu.';

  @override
  String get str1Bolum => '1 tập';

  @override
  String get yeniBolumYaz => 'Viết một chương mới';

  @override
  String get hikayeYayinlansinMi => 'Xuất bản câu chuyện?';

  @override
  String get kanalBulunamadi => 'Không tìm thấy kênh.';

  @override
  String get str7Gun1Hafta => '7 ngày (1 tuần)';

  @override
  String get hataNexterror => 'Lỗi: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Kiếm tiền, mua sắm và trách nhiệm';

  @override
  String get istatistiklerSifirlandi => 'Thống kê đã được thiết lập lại.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Chưa có nhận xét nào.\\nHãy là người đầu tiên nhận xét!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Cuộn thông minh rảnh tay';

  @override
  String get bolumBasligiYazin => 'Viết tiêu đề phần...';

  @override
  String get hikayeyiSil1 => 'XÓA CÂU CHUYỆN';

  @override
  String get bosBolumEkle => 'Thêm phần trống';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Bạn không thể gửi quà cho câu chuyện của chính mình!';

  @override
  String get ortalamaOkumaSuresi => 'THỜI GIAN ĐỌC TRUNG BÌNH';

  @override
  String get kapakFotografiGuncellendi => 'Đã cập nhật ảnh bìa!';

  @override
  String get buHikayeIcinHediye =>
      'Tính năng gửi quà không hoạt động cho câu chuyện này.';

  @override
  String get henuzTartismaBulunmuyor => 'Chưa có cuộc thảo luận nào.';

  @override
  String get girisYapmalisiniz => 'Bạn phải đăng nhập.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Thuật sĩ đã chuẩn bị cuộc phiêu lưu của bạn!';

  @override
  String get magazaUrunIdSku => 'Lưu trữ ID sản phẩm (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'GỬI THÔNG BÁO TỚI TẤT CẢ NGƯỜI DÙNG';

  @override
  String get bolumleriYonet => 'Quản lý phần';

  @override
  String get girisYapmanizGerekiyor => 'Bạn cần đăng nhập';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Khi bạn thêm nút, bản đồ đường đi sẽ được tạo tự động.';

  @override
  String get islemYapiliyor => 'Giao dịch đang được tiến hành...';

  @override
  String get ulkeDagilimi => '🌍 PHÂN PHỐI QUỐC GIA';

  @override
  String get tarihformatdatedata => 'NGÀY: _formatDate(dữ liệu[';

  @override
  String get metinKopyalandi => 'Đã sao chép văn bản';

  @override
  String get secenekI1Orn => 'Tùy chọn i + 1 (Ví dụ: Di chuyển sang trái)';

  @override
  String get profilFotografi => 'Ảnh hồ sơ';

  @override
  String get sonGuncellenen => 'Cập nhật lần cuối';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Tệp âm thanh đã được tải lên thành công.';

  @override
  String get buyut => 'phóng to';

  @override
  String get hikayeBasariylaSilindi => 'Câu chuyện đã được xóa thành công.';

  @override
  String get henuzKullaniciDilVerisi => 'Chưa có dữ liệu ngôn ngữ người dùng.';

  @override
  String get codexYoneticiKonsolu =>
      'Bảng điều khiển dành cho quản trị viên Codex';

  @override
  String get str30Gun1Ay => '30 ngày (1 tháng)';

  @override
  String get sesEsleme => 'Khớp giọng nói';

  @override
  String get pleaseSelectAChannel => 'Vui lòng chọn một hình ảnh kênh';

  @override
  String get coinMiktari => 'SỐ TIỀN';

  @override
  String get siralamayiGuncelle => 'Cập nhật thứ hạng';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Mọi quyền được bảo lưu.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Phiếu bầu của bạn đã được đăng ký thành công! Số phận của câu chuyện đang được quyết định.';

  @override
  String get gelir => 'THU NHẬP';

  @override
  String get birMesajYazinGondermek =>
      'Nhập tin nhắn... (Enter để gửi, Shift+Enter để dòng mới)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Quản lý bảo mật tài khoản của bạn và tùy chọn người dùng.';

  @override
  String get profilFotografiGuncellendi => 'Đã cập nhật ảnh hồ sơ!';

  @override
  String get profiliGor => 'Xem hồ sơ';

  @override
  String get gelismisOzellikler => 'TÍNH NĂNG NÂNG CAO';

  @override
  String get sekmeBulunamadi => 'Không tìm thấy thẻ';

  @override
  String get appleGirisHatasiE => 'Lỗi đăng nhập Apple: e';

  @override
  String get profiliGoruntule => 'Xem hồ sơ';

  @override
  String get detayIcinTikla => 'Bấm để biết chi tiết';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Bật/tắt tính năng AI cho tất cả người dùng.';

  @override
  String get str1BuradanBasla => '1. BẮT ĐẦU TẠI ĐÂY';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Bạn có chắc chắn muốn đăng xuất khỏi tài khoản của mình không?';

  @override
  String get ornekAlintiEkle => '🎲 Thêm báo giá mẫu';

  @override
  String get str3Gun => '3 ngày';

  @override
  String get hikayeDallanmaHaritasi => 'Bản đồ phân nhánh câu chuyện';

  @override
  String get enCokOkunan10 => 'Top 10 truyện được đọc nhiều nhất';

  @override
  String get yazarVeyaKullaniciAra => 'Tìm kiếm tác giả hoặc người dùng...';

  @override
  String get buyuMaceraOkulVe =>
      'Vũ trụ ma thuật, phiêu lưu, trường học và nhập vai';

  @override
  String get ornCodex32Buyuk => 'Ví dụ: Cập nhật lớn Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Tạo và gắn kết phân vùng mới';

  @override
  String get otomatikTaslakOlusturur => 'Tự động tạo bản nháp';

  @override
  String get yorumunuzuYazin => 'Viết bình luận của bạn...';

  @override
  String get lutfenBirHikayeSecin => 'Hãy chọn một câu chuyện.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Xuất bản dưới dạng câu chuyện trả phí';

  @override
  String get degistir => 'Thay đổi';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Thông báo được gửi để đếm người dùng ở các ngôn ngữ [Ngôn ngữ đã chọn]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Không tìm thấy tập tin nào để phát';

  @override
  String get yoneticiPaneliniAc => 'Mở bảng quản trị';

  @override
  String get siralama => 'Sắp xếp';

  @override
  String get henuzMesajinizYok => 'Bạn chưa có tin nhắn nào';

  @override
  String get str10801620Onerilir => 'Khuyến nghị 1080×1620';

  @override
  String get okumaHizi => 'Tốc độ đọc';

  @override
  String get lutfenEnAzBir =>
      'Vui lòng điền tiêu đề và nội dung thông báo bằng ít nhất một ngôn ngữ.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Liên kết giới thiệu (URL - Chung cho tất cả ngôn ngữ)';

  @override
  String get str14Gun2Hafta => '14 ngày (2 tuần)';

  @override
  String get str10Bolum => '10 tập';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Chưa có dữ liệu về giới tính.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Quy tắc nền tảng, điều khoản sử dụng và chính sách bảo mật.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Hình đại diện tròn sẽ xuất hiện trong câu chuyện và bình luận của bạn.';

  @override
  String get sehirDagilimi => '🏙️ PHÂN PHỐI THÀNH PHỐ';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Gửi thông báo cho tất cả người dùng.';

  @override
  String get tumHayaletVerileriSiler =>
      'Xóa tất cả dữ liệu ma và đồng bộ bộ đếm với dữ liệu thực.';

  @override
  String get altin => 'Vàng';

  @override
  String get enCokBegenilen => 'Thích nhất';

  @override
  String get magazaUrunId => 'CỬA HÀNG ID SẢN PHẨM';

  @override
  String get enFazla2Secenek => 'Tối đa 2 lựa chọn';

  @override
  String get kisaBirAltNot =>
      'Bạn có thể thêm chú thích cuối trang hoặc ngữ cảnh ngắn gọn.';

  @override
  String get kapakResmiSec => 'Chọn ảnh bìa';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Văn bản thông báo sẽ được hiển thị cho người dùng...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Bạn có chắc chắn muốn xóa phần này? Không thể hoàn tác hành động này.';

  @override
  String get nasilYapilir => 'Làm cách nào để?';

  @override
  String get dileOzelBildirim => 'THÔNG BÁO CỤ THỂ VỀ NGÔN NGỮ';

  @override
  String get fotografYuklenemediE => 'Tải ảnh không được :e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Phần mới được tạo và liên kết: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Chưa có tin nhắn nào được gửi đến kênh.';

  @override
  String get ozelBirArkaPlan =>
      'Tải lên ảnh nền tùy chỉnh hoặc tùy chỉnh chuyển màu.';

  @override
  String get yeniDuyuru => 'THÔNG BÁO MỚI';

  @override
  String get str90Gun3Ay => '90 ngày (3 tháng)';

  @override
  String get duyuruSilindi => 'Thông báo đã bị xóa.';

  @override
  String get hataSnapshoterror => 'Lỗi: ảnh chụp nhanh.error';

  @override
  String get yorumGonderilemedi => 'Không thể gửi bình luận.';

  @override
  String get duyuruyuSil => 'Xóa thông báo';

  @override
  String get buHikayeyeIlkYorumu =>
      'Hãy là người đầu tiên bình luận về câu chuyện này!';

  @override
  String get ilkBolumuYaz => 'Viết chương đầu tiên';

  @override
  String get gelismisDuzenleyici => 'Trình chỉnh sửa nâng cao';

  @override
  String get bildirimIcerigi => 'Nội dung thông báo';

  @override
  String get bolumBasligi => 'Tiêu đề phần...';

  @override
  String get buHikayeninTelifHaklari =>
      'Bản quyền của câu chuyện này thuộc về tôi.';

  @override
  String get coinMiktari1 => 'Số lượng xu';

  @override
  String get sesEslemeleriKaydedildi => 'Trận đấu bằng giọng nói được ghi lại!';

  @override
  String get str3YazarNotuAciklama => '3. Ghi chú/Mô tả của tác giả (Tùy chọn)';

  @override
  String get kirpBaslangic => 'Cắt bắt đầu';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Kiếm tiền từ tác phẩm của bạn, nâng cao vị thế tác giả của bạn và tham gia các sự kiện.';

  @override
  String get enCokOkunan => 'Đọc nhiều nhất';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Thông báo bật lên đa ngôn ngữ được xuất bản thành công!';

  @override
  String get sesliOkumaTts => 'Đọc to (TTS)';

  @override
  String get fiyatCurrencysym => 'GIÁ (tiền tệSym)';

  @override
  String get onizleTest => 'Xem trước (Thử nghiệm)';

  @override
  String get ceviriHatasiE => 'Lỗi dịch thuật: e';

  @override
  String get hataE => 'Lỗi: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Lỗi chọn file âm thanh: e';

  @override
  String get konumAlinamadiE => 'Không lấy được vị trí: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Sửa chữa lưu dữ liệu trình tự.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Giao hàng thành công tới mọi người dùng.';

  @override
  String get anaSayfayaDon => 'Trở về Trang chủ';

  @override
  String get yeniSohbetBaslat => 'Bắt đầu cuộc trò chuyện mới';

  @override
  String get satis => 'BÁN HÀNG';

  @override
  String get vazgec => 'Hủy bỏ';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Viết một câu hoặc trích dẫn mạnh mẽ sẽ thu hút sự chú ý của người đọc.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Nâng cấp để có trải nghiệm không có quảng cáo, các tập độc quyền và hơn thế nữa.';

  @override
  String get koleksiyonAdi => 'Tên bộ sưu tập...';

  @override
  String get yeniYorum => 'Bình luận mới';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Câu chuyện của bạn sẽ được hiển thị cho người đọc. Bạn có muốn tiếp tục không?';

  @override
  String get kucult => 'giảm bớt';

  @override
  String get sistemOnarildiResult => '✅ Đã sửa chữa hệ thống: kết quả[';

  @override
  String get topluSistemMesaji => 'Tin nhắn hệ thống hàng loạt';

  @override
  String get str365Gun1Yil => '365 Ngày (1 Năm)';

  @override
  String get burasiHenuzBaglanmadi => 'Địa điểm này chưa được kết nối!';

  @override
  String get dileOzelTopluBildirim =>
      'Thông báo hàng loạt theo ngôn ngữ cụ thể';

  @override
  String get mesajIcerigi => 'Nội dung tin nhắn';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Các tập bạn có thể nghe từ các diễn viên lồng tiếng bậc thầy';

  @override
  String get ayarlarYakindaEklenecek => 'Cài đặt sẽ sớm được bổ sung';

  @override
  String get simdiYukselt => 'NÂNG CẤP NGAY';

  @override
  String get yorumBegenisi => 'Bình luận Thích';

  @override
  String get oynatmaHatasiE => 'Lỗi phát lại: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL hình ảnh / biểu ngữ (Tùy chọn - Chung)';

  @override
  String get hemenBaslayalim => 'Hãy bắt đầu ngay bây giờ!';

  @override
  String get gecersizGorselUrl => '⚠️ URL hình ảnh không hợp lệ';

  @override
  String get ileri => 'Chuyển tiếp';

  @override
  String get gumus => 'Bạc';

  @override
  String get yazarlar => 'tác giả';

  @override
  String get siteyeDon => 'Quay lại trang web';

  @override
  String get destekYaniti => 'Phản hồi hỗ trợ';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Chia sẻ trích dẫn trong nguồn cấp dữ liệu khám phá';

  @override
  String get str1HikayeBaglantisiIstege => '1. Liên kết câu chuyện (Tùy chọn)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 nối tiếp chuỗi ngày • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Tự động gia hạn hàng tháng';

  @override
  String get ornIncele => 'Ví dụ: Đánh giá';

  @override
  String get yetiskinIcerik18 => 'Nội dung Người lớn (18+)';

  @override
  String get yorumunuzGonderildi => 'Bình luận của bạn đã được gửi!';

  @override
  String get baskaBirHikayedenIlham => 'Lấy cảm hứng từ một câu chuyện khác';

  @override
  String get baslikVeIcerikBos => 'Tiêu đề và nội dung không được để trống!';

  @override
  String get lutfenOnceBirDilde =>
      'Vui lòng viết tiêu đề và tin nhắn bằng một ngôn ngữ trước, sau đó dịch tự động.';

  @override
  String get herkeseGonder => 'GỬI TỚI MỌI NGƯỜI';

  @override
  String get kapakFotografi => 'Ảnh bìa';

  @override
  String get cikar => 'LÃI SUẤT';

  @override
  String get henuzYasVerisiBulunmuyor => 'Chưa có dữ liệu về độ tuổi.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Tiêu đề (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Vui lòng nhập một trích dẫn hoặc văn bản giới thiệu.';

  @override
  String get mesajiniz => 'Tin nhắn của bạn...';

  @override
  String get hataOlustuE => 'Đã xảy ra lỗi: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Thông báo đang được gửi...';

  @override
  String get yalnizcaCodex => 'Chỉ Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Những câu chuyện được cộng đồng đọc và bàn tán nhiều nhất';

  @override
  String get ortakliktanCikar => 'Thoát khỏi quan hệ đối tác';

  @override
  String get bolumKaydedildi => 'Tập đã ghi';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Truy cập các công cụ quản trị, kiểm duyệt, tài chính và giới thiệu hệ thống.';

  @override
  String get alintilandi => 'Đã trích dẫn';

  @override
  String get dahaFazlaGor => 'Xem thêm';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Bắt đầu với Wizard (Giới thiệu + 2 Kết thúc)';

  @override
  String get str1Gun => '1 ngày';

  @override
  String get gorselGonder => 'Gửi hình ảnh';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'KHÔNG CÓ ĐƠN ĐĂNG KÝ ĐANG CHỜ XỬ LÝ.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Câu chuyện âm thanh & tường thuật';

  @override
  String get bolumSilindi => 'Đã xóa phần';

  @override
  String get ornHarikaHaber => 'Ví dụ: Tin tuyệt vời! ✨';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Chi tiết câu chuyện của bạn và chia sẻ nó với thế giới';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Khám phá, viết và chia sẻ câu chuyện của bạn.';

  @override
  String get hikayeyiGoruntule => 'Xem câu chuyện';

  @override
  String get bildirimBasligi => 'Tiêu đề thông báo';

  @override
  String get ornYeniBolumYayinlandi =>
      'Ví dụ: Tập mới đã ra mắt, hãy đọc ngay nhé! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Những nhà văn mới tỏa sáng của cộng đồng';

  @override
  String get silinecek => 'Sẽ bị xóa';

  @override
  String get buPaneleErismekIcin => 'Bạn phải đăng nhập để truy cập bảng này.';

  @override
  String get str2AlintiTeaserMetni => '2. Văn bản trích dẫn & giới thiệu';

  @override
  String get henuzAktifOkurVerisi =>
      'Chưa có dữ liệu người đọc đang hoạt động.';

  @override
  String get tirnakIcineAl => '❝ Đặt nó trong dấu ngoặc kép';

  @override
  String get ornBolum4 => 'Ví dụ: Chương 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Cập nhật thông báo đa ngôn ngữ!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ đếm người dùng cập nhật, sửa hồ sơ bị thiếu!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Những viên ngọc ẩn với điểm số cao đang chờ được khám phá';

  @override
  String get fiyat => 'GIÁ (\\)';

  @override
  String get kirpBitisSil => 'Cắt cuối (Xóa)';

  @override
  String get kapsamliSistemOnarimi => 'Sửa chữa hệ thống toàn diện';

  @override
  String get romanVeyaOykuKurgusu =>
      'Tạo một cuốn tiểu thuyết hoặc truyện ngắn';

  @override
  String get str4GorselDegradeTasarimi => '4. Thiết kế trực quan & chuyển màu';

  @override
  String get henuzBolumEklenmemis => 'Chưa có chương nào được thêm vào.';

  @override
  String get lutfenBirAlintiVeya1 => 'Hãy viết một trích dẫn hoặc giới thiệu.';

  @override
  String get teaserPaylas => 'Chia sẻ đoạn giới thiệu';

  @override
  String get monetizationAndResponsibilities =>
      'Kiếm tiền, mua sắm và trách nhiệm';

  @override
  String get voiceMappingsSaved => 'Trận đấu bằng giọng nói được ghi lại!';

  @override
  String get storyLinkOptional => '1. Liên kết câu chuyện (Tùy chọn)';

  @override
  String get quoteTeaserTextTitle => '2. Văn bản trích dẫn & giới thiệu';

  @override
  String get writeCatchySentenceOrQuote =>
      'Viết một câu hoặc trích dẫn mạnh mẽ sẽ thu hút sự chú ý của người đọc.';

  @override
  String get authorNoteOptional => '3. Ghi chú/Mô tả của tác giả (Tùy chọn)';

  @override
  String get addShortNoteOrContext =>
      'Bạn có thể thêm chú thích cuối trang hoặc ngữ cảnh ngắn gọn.';

  @override
  String get imageAndGradientDesign => '4. Thiết kế trực quan & chuyển màu';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Tải lên ảnh nền tùy chỉnh hoặc tùy chỉnh chuyển màu.';

  @override
  String get copyrightBelongsToMe =>
      'Bản quyền của câu chuyện này thuộc về tôi.';

  @override
  String get matureContent18 => 'Nội dung Người lớn (18+)';

  @override
  String get storyContainsMatureContent =>
      'Câu chuyện này có chứa nội dung người lớn.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Bộ truyện độc quyền mà bạn chỉ có thể đọc trên Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Những câu chuyện được cộng đồng đọc và bàn tán nhiều nhất';

  @override
  String get top10ReadStories => 'Top 10 truyện được đọc nhiều nhất';

  @override
  String get audioStoriesAndNarrations =>
      '🎙️ Câu chuyện âm thanh & tường thuật';

  @override
  String get episodesNarratedByMasters =>
      'Các tập bạn có thể nghe từ các diễn viên lồng tiếng bậc thầy';

  @override
  String get magicAdventureSchoolUniverses =>
      'Vũ trụ ma thuật, phiêu lưu, trường học và nhập vai';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Những nhà văn mới tỏa sáng của cộng đồng';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Những viên ngọc ẩn với điểm số cao đang chờ được khám phá';

  @override
  String get manageAccountSecurityPreferences =>
      'Quản lý bảo mật tài khoản của bạn và tùy chọn người dùng.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Kiếm tiền từ tác phẩm của bạn, nâng cao vị thế tác giả của bạn và tham gia các sự kiện.';

  @override
  String get platformRulesTermsPrivacy =>
      'Quy tắc nền tảng, điều khoản sử dụng và chính sách bảo mật.';

  @override
  String get accessAdminToolsAndFinance =>
      'Truy cập các công cụ quản trị, kiểm duyệt, tài chính và giới thiệu hệ thống.';

  @override
  String get startNewStory => 'Bắt đầu câu chuyện mới';

  @override
  String get createNovelOrStoryPlot =>
      'Tạo một cuốn tiểu thuyết hoặc truyện ngắn';

  @override
  String get shareQuoteInExploreFeed =>
      'Chia sẻ trích dẫn trong nguồn cấp dữ liệu khám phá';

  @override
  String get supportReply => 'Phản hồi hỗ trợ';

  @override
  String get invalidImageUrlWarning => '⚠️ URL hình ảnh không hợp lệ';

  @override
  String get incomeHeader => 'THU NHẬP';

  @override
  String get expenseHeader => 'ĐI';

  @override
  String get salesHeader => 'BÁN';

  @override
  String get bulkSystemMessage => 'Tin nhắn hệ thống hàng loạt';

  @override
  String get sendsNotificationToAllUsers =>
      'Gửi thông báo cho tất cả người dùng.';

  @override
  String get languageSpecificBulkNotification =>
      'Thông báo hàng loạt theo ngôn ngữ cụ thể';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Nó gửi thông báo hoa biểu tượng cảm xúc theo ngôn ngữ thiết bị của người dùng.';

  @override
  String get updateRankings => 'Cập nhật thứ hạng';

  @override
  String get repairsRecordOrderData => 'Sửa chữa lưu dữ liệu trình tự.';

  @override
  String get comprehensiveSystemRepair => 'Sửa chữa hệ thống toàn diện';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Xóa tất cả dữ liệu ma và đồng bộ bộ đếm với dữ liệu thực.';

  @override
  String get coverPhotoLabel => 'Ảnh bìa';

  @override
  String get coverPhotoDesc =>
      'Hình ảnh lớn sẽ xuất hiện ở đầu hồ sơ của bạn. Khuyến nghị: 1500x500px';

  @override
  String get profilePhotoLabel => 'Ảnh hồ sơ';

  @override
  String get profilePhotoDesc =>
      'Hình đại diện tròn sẽ xuất hiện trong câu chuyện và bình luận của bạn.';

  @override
  String get silverTier => 'bạc';

  @override
  String get goldTier => 'vàng';

  @override
  String get payAction => 'TRẢ TIỀN';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Không thể hoàn tác hành động này. Câu chuyện của bạn, các chương và nhân vật trong đó sẽ bị xóa hoàn toàn.';

  @override
  String get sendAction => 'GỬI';

  @override
  String get quotedLabel => 'Đã trích dẫn';

  @override
  String get likesLabel => 'thích';

  @override
  String get commentLikesLabel => 'Bình luận Thích';

  @override
  String get newReplyLabel => 'Trả lời mới';

  @override
  String get chaptersHeader => 'PHẦN';

  @override
  String get appearanceHeader => 'XEM';

  @override
  String get libraryNav => 'thư viện';

  @override
  String get evetOkumaEkraninda => 'Vâng! Trên màn hình đọc';

  @override
  String get epikDunyalar => 'Thế giới sử thi';

  @override
  String get kaldiginYerdenDevamEt => 'Tiếp tục nơi bạn đã dừng lại';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Thời gian là một ảo ảnh; Chúng ta là hai tâm hồn lạc lối trong ảo ảnh đó.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Để chỉnh sửa cài đặt giá, trước tiên bạn phải xuất bản tác phẩm gốc được trả phí từ cổng tác giả.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Bạn có thể cần lấy nó từ hoặc đơn giản là MainScreen';

  @override
  String get sifremiUnuttum => 'Quên mật khẩu của tôi?';

  @override
  String get kalbimeDanisirim => 'Tôi hỏi ý kiến trái tim mình';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World là một phần đặc biệt cho phép bạn mô tả chi tiết vũ trụ của một câu chuyện. Nó có ba tab:\\n\\n^ Nhân vật: Hồ sơ, đặc điểm và mối quan hệ của các nhân vật trong câu chuyện.\\n\\ Thế giới & Từ điển: Thuật ngữ, địa điểm và khái niệm cụ thể cho câu chuyện.\\n Dòng thời gian: Thứ tự thời gian của các sự kiện trong câu chuyện.\\n\\nTrên trang chi tiết câu chuyện.';

  @override
  String get tartismaCodex => 'Thảo luận - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Chương';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Lỗi huy hiệu tác giả: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'ĐỐI TƯỢNG HIỆU SUẤT';

  @override
  String get hikayeDiliniSecin => 'Chọn ngôn ngữ câu chuyện';

  @override
  String get maceraVeKesif => 'Phiêu lưu và khám phá';

  @override
  String get baglanmadi => 'Không được kết nối!';

  @override
  String get islemIptalEdildi => 'Giao dịch đã bị hủy.';

  @override
  String get googlePlayStoreGuvenli =>
      'Thanh toán an toàn trên Cửa hàng Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Người dùng đã đăng ký';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Thời điểm kết thúc phải sớm hơn thời điểm bắt đầu!';

  @override
  String get kuslar => 'chim';

  @override
  String get ispanya => 'Tây Ban Nha';

  @override
  String get ctrOrani => 'Tỷ lệ TLB';

  @override
  String get premium => 'Cao cấp\\';

  @override
  String get hizliGecildi => 'NHANH CHÓNG';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Mở khóa bằng $coinCost xu';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Đã thêm: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Lỗi xử lý thông báo nền: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Giảm giá khi mua số lượng lớn (Toàn bộ cuốn sách)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Sự đồng cảm và lòng trắc ẩn';

  @override
  String get yetersizBakiyeVeyaBir => 'Không đủ tiền hoặc đã xảy ra lỗi.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Chỉ tạo phần này cho người đăng ký của bạn.';

  @override
  String get codexCoinPackage => 'Gói tiền xu Codex';

  @override
  String get muzikZatenCaliyor => 'Nhạc đã được phát rồi.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Gỡ lỗi ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Báo cáo bán hàng';

  @override
  String get subscriptionpricecoins => 'đăng kýGiáTiền xu';

  @override
  String get goToProfileSettings =>
      'Đi tới Hồ sơ > Cài đặt > Ngôn ngữ để chuyển đổi giữa tiếng Thổ Nhĩ Kỳ, tiếng Anh và các ngôn ngữ được hỗ trợ khác.';

  @override
  String get hakkimizda => 'Về chúng tôi';

  @override
  String get kategori => 'Danh mục';

  @override
  String get guvendigimInsanlaraSorarim => 'Tôi hỏi những người tôi tin tưởng';

  @override
  String get kalpCarpintisi => 'Tim đập nhanh';

  @override
  String get sistemTemaAyarlari => 'Cài đặt hệ thống & chủ đề';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Tốc độ';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Tiền xu';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Bạn có thể truy cập nó bằng nút.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Nếu bạn không thấy email trong hộp thư đến, vui lòng kiểm tra thư mục **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg trước';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Bạn sẽ chọn vũ khí nào trong trận chiến?';

  @override
  String get insanSesiniOnPlana => 'Đưa tiếng nói của con người lên hàng đầu';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Để tạo câu chuyện đầu tiên của bạn';

  @override
  String get aylikAbonelik => 'đăng ký hàng tháng';

  @override
  String get gonderiniYenidenPaylasti => '] đã chia sẻ lại bài đăng của bạn.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Lỗi phát trực tuyến phổ biến: $e';
  }

  @override
  String get istatistiklerPerformans => 'Thống kê & Hiệu suất';

  @override
  String get butonunuKullanin => 'Sử dụng nút.';

  @override
  String get morRuya => 'Giấc mơ tím';

  @override
  String get ruyalarindaNeGorursun => 'Bạn nhìn thấy gì trong giấc mơ?';

  @override
  String get liderBenYonetirim => 'Người lãnh đạo – tôi dẫn dắt';

  @override
  String get studyoYankisi => 'Tiếng vang phòng thu';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Trở thành nhà đầu tư thiên thần của tác giả';

  @override
  String get str45CodexCoinsCredited =>
      '45 xu Codex được ghi có tự động vào tài khoản của bạn mỗi tháng.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Bạn có thể truy cập thông báo của mình từ biểu tượng chuông ở thanh trên cùng. Bạn sẽ nhận được thông báo về các sự kiện như người theo dõi mới, lượt thích tập, nhận xét và trận đấu.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Bắt đầu viết chương của bạn bằng cách chọn một trong các định dạng. Bạn có thể định dạng văn bản của mình bằng trình soạn thảo văn bản đa dạng thức nâng cao.';

  @override
  String get baskalariniKorumayaCalisirim => 'Tôi cố gắng bảo vệ người khác';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Bạn vẫn chưa viết phần này của câu chuyện...';

  @override
  String get digerBelirtilmemis => 'Khác / Không xác định';

  @override
  String get hikayeTamamlandiMi => 'Truyện đã hoàn thành chưa?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Lỗi tìm nạp hồ sơ: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Bạn có thể xóa vĩnh viễn tài khoản của mình khỏi Hồ sơ > Cài đặt > Quản lý tài khoản. Cần phải xác minh mật khẩu để xóa. Hành động này không thể thay đổi được và tất cả câu chuyện, nhận xét và dữ liệu của bạn sẽ bị xóa vĩnh viễn.';

  @override
  String get abonelikBasarili => 'Đăng ký thành công!';

  @override
  String get esi => 'vợ';

  @override
  String get sirlar => 'bí mật';

  @override
  String get enKaliteliGorunumIcin =>
      'Để có chế độ xem chất lượng tốt nhất, chúng tôi khuyên bạn nên chọn hình ảnh có tỷ lệ 1:1 (Hình vuông) và kích thước tối thiểu 1080x1080px.';

  @override
  String get rusca => '🇷🇺 Tiếng Nga (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Mô tả ngắn gọn (Tóm tắt / Lời giới thiệu)';

  @override
  String get kalkisaSonOnSaniye =>
      'Còn mười giây nữa là cất cánh. Tôi không nhìn lại cho đến khi thế giới trở thành một chấm nhỏ màu xanh bên dưới. Chúng tôi là những người cuối cùng còn sống.';

  @override
  String get ogle => 'buổi trưa';

  @override
  String get eserUcretlendirmesi => 'Giá công việc';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.số ngày còn lại';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'KHÔNG KẾT NỐI VỚI MỌI ĐÂU (Nhấn để chọn)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Câu chuyện về nhà đầu tư thiên thần (Boss Wall)';

  @override
  String get yonetimPaneli => 'Bảng quản trị';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Email xác minh đã được gửi lại. Vui lòng kiểm tra hộp thư đến của bạn.';

  @override
  String get yeniProfilCercevenAktif =>
      'Khung hồ sơ mới của bạn đang hoạt động!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Hãy để anh ấy chạy về phía khu rừng tối tăm';

  @override
  String get yasSiniri => 'Giới hạn độ tuổi';

  @override
  String get kategori1 => 'LOẠI *';

  @override
  String get seftali => '🍑 Đào';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'thành công';

  @override
  String get ispanyolcaEs => 'Tiếng Tây Ban Nha (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Tất cả quảng cáo đều bị loại bỏ, trải nghiệm đọc không bị gián đoạn.';

  @override
  String get ortalamaOkunmaHikaye => 'TRÌNH ĐỌC/CÂU CHUYỆN TRUNG BÌNH';

  @override
  String get derinSulardaGecenBir => 'Cuộc đấu tranh sinh tồn ở vùng nước sâu.';

  @override
  String get cevrimici => ') • Trực tuyến';

  @override
  String get gecmistenSil => 'Xóa khỏi Lịch sử';

  @override
  String get sosyalMedyaBaglantilar => 'Truyền thông xã hội & liên kết';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle đang trực tiếp! Bắt đầu đọc ngay bây giờ.';
  }

  @override
  String get userProfileSynced => '👤 Hồ sơ người dùng đã được đồng bộ hóa';

  @override
  String get kapakResmi => 'HÌNH BÌA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Hồ sơ - Codex';
  }

  @override
  String get yazili => 'bằng văn bản';

  @override
  String get tartismaKonusu => 'Chủ đề thảo luận';

  @override
  String get googlePlayUzerinden => 'thông qua Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Nghe từ $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Giảm giá hàng loạt';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'đoạn văn.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Tiêu đề câu chuyện';

  @override
  String get hizSpeed => 'Tốc độ';

  @override
  String get yeniMesajYaz => 'Viết tin nhắn mới';

  @override
  String get yildizTozuGunlukleri => 'Biên niên sử bụi sao';

  @override
  String get affederimHerkesHataYapar =>
      'Tôi xin lỗi, mọi người đều mắc sai lầm';

  @override
  String get topluBildirimGonder => 'GỬI THÔNG BÁO HÀNG LẦN';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'hồ sơ_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Hòn đảo bí ẩn: Bước đầu tiên';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Đã cấp quyền thông báo!';

  @override
  String get magarayaSaklan => 'trốn trong hang';

  @override
  String get arabic1 => 'tiếng Ả Rập';

  @override
  String get kitapOkurArastirmaYaparim => 'Tôi đọc sách và nghiên cứu.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Xu / Chương';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(lượt xem) Lượt xem';
  }

  @override
  String get earnedcoins => 'kiếm được xu';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Trên trang chi tiết của một câu chuyện';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Tôi dành thời gian với bạn bè của tôi';

  @override
  String get geriBildirimlerIletisim => 'Phản hồi & Liên hệ';

  @override
  String get aylikAbonelikUcretiCodex => 'Phí đăng ký hàng tháng (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Lỗi xóa thông báo hàng loạt (một số có thể đã bị xóa): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Bạn có thể tạo một câu chuyện mới bằng cách nhấp vào nút. Thêm tiêu đề, ảnh bìa, danh mục, thẻ và thông tin nhân vật vào câu chuyện của bạn. Sau đó';

  @override
  String get satinAlmalarGeriYukleniyor => 'Đang khôi phục giao dịch mua...';

  @override
  String get bolumlerHalinde => 'trong các phần';

  @override
  String get okumaEkranininAltKismindaki =>
      'Bạn có thể bình luận về tập phim bằng cách nhấp vào biểu tượng bình luận ở cuối màn hình đọc. Bạn cũng có thể chọn một đoạn trong văn bản và để lại nhận xét nội tuyến trực tiếp cho phần đó.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Lỗi đồng bộ hồ sơ người dùng: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Lỗi thống kê đồng bộ hóa im lặng: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Bảng xếp hạng hàng tuần';

  @override
  String get toplamBegeni => 'Tổng số lượt thích';

  @override
  String get okuyucuSeviyeGruplariRpg => 'NHÓM CẤP ĐỘ ĐỌC (RPG)';

  @override
  String get ingilizceEn => 'Tiếng Anh (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Với một phát minh đã thay đổi thế giới';

  @override
  String get mutluDonus => 'Chúc mừng sự trở lại';

  @override
  String get terkSayisi => 'Số học sinh bỏ học';

  @override
  String get karanlikSular => 'Vùng nước tối';

  @override
  String get studyoMikseri => 'Máy trộn phòng thu';

  @override
  String get golgeSehir => 'Thành phố bóng tối';

  @override
  String get hikayeBasariylaYayinlandi => 'Truyện đã được xuất bản thành công!';

  @override
  String get zirveOdakClimax => 'TẬP TRUNG THƯỢNG ĐỈNH (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Bạn đã sẵn sàng để đọc chưa?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Thêm đồng tác giả mà bạn có thể viết hoặc chỉnh sửa câu chuyện của mình.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Thay đổi tên người dùng bị hạn chế. Sau $days bạn có thể chọn tên mới.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Tôi đã trở thành]! Bạn là nhân vật nào? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Khi tôi đứng ở rìa cuối cùng của vũ trụ, chẳng còn gì để nhìn lại nữa.';

  @override
  String get kitaplar => 'SÁCH';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Hồ sơ người dùng được lưu trong bộ nhớ đệm: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin là một loại tiền ảo trong ứng dụng. Bạn có thể kiếm tiền theo những cách sau:\\n\\n→ Đăng nhập hàng ngày\\n→ Đọc truyện\\n→ Bình luận\\n→ Kiếm huy hiệu thành tích\\n Xếp hạng cao trên bảng xếp hạng\\n\\nNgoài ra, Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Bạn có thể gửi tiền xu cho tác giả bằng cách nhấp vào biểu tượng. Đó là một cách tuyệt vời để hỗ trợ tác giả.';

  @override
  String get tumVerileriToplarim => 'Tôi thu thập tất cả dữ liệu';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match là một tính năng xã hội cho phép bạn kết nối với những độc giả khác có cùng sở thích đọc. Bạn có thể thích hoặc bỏ qua những người dùng khác bằng giao diện vuốt giống Tinder. Nếu có lượt thích chung, bạn sẽ được ghép đôi và có thể bắt đầu trò chuyện trực tiếp. Bạn có thể chỉ định tiêu chí thể loại và ngôn ngữ ưa thích của mình bằng cài đặt bộ lọc.';

  @override
  String get populer => 'PHỔ BIẾN';

  @override
  String get dunya => 'thế giới';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Bạn chưa thêm quyết định của người đọc.\\nBạn có thể thêm tối đa 2 cách khác nhau.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Không thể tạo AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Đăng ký được quản lý thông qua Google Play. Nó sẽ tự động gia hạn trừ khi bị hủy ít nhất 24 giờ trước ngày hết hạn.';

  @override
  String get buyu => 'ma thuật';

  @override
  String get yuksekOnemliBildirimler => 'Thông báo quan trọng cao';

  @override
  String get isimsiz => 'Không có tiêu đề';

  @override
  String get belcika => 'nước Bỉ';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'Cập nhật giá thành công! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink một email gesendet. Bạn nên sử dụng Sie Ihren Postesteingang (và Spam-Ordner) và nhấp vào Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Chọn màu chuyển màu';

  @override
  String get yazardanOzel => '📖 Đặc biệt từ tác giả';

  @override
  String get ozelLinkUrlHttps => 'URL liên kết tùy chỉnh (https://...)';

  @override
  String get etiketler => 'THẺ';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Hệ thống đã sửa chữa: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Tôi sẽ hành động ngay lập tức';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Lỗi tìm kiếm câu chuyện: $e';
  }

  @override
  String get bildirim => 'thông báo';

  @override
  String get hayattaEnOnemliDegerin =>
      'Giá trị quan trọng nhất trong cuộc sống của bạn là gì?';

  @override
  String get buBolumSadeceYazarin =>
      'Phần này chỉ dành riêng cho người đăng ký của tác giả. Bạn phải đăng ký với tác giả để đọc nó.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] đã trả lời bình luận: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'biểu tượng trong màn hình đọc để gửi tiền boa cho tác giả. Nó\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Email vẫn chưa được xác minh. Vui lòng nhấp vào liên kết trong hộp thư đến của bạn.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Liệt kê và quản lý người dùng bạn đã chặn.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Tôi không thể rời mắt khỏi anh ấy. Chỉ có hai chúng tôi dưới mưa và thời gian như ngừng trôi.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio là một công cụ chuyên nghiệp cho phép bạn ghi lại câu chuyện của mình bằng âm thanh. Bạn có thể ghi âm, tạm dừng, thêm điểm đánh dấu, điều chỉnh tốc độ và chỉnh sửa bản ghi của mình. Âm thanh đã ghi có thể được thêm vào các phần trong câu chuyện của bạn dưới dạng tường thuật bằng giọng nói.';

  @override
  String get sifirlamaMailiGonderilemedi => 'Không gửi được email đặt lại:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Lỗi: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Xong!';

  @override
  String get instagramKullaniciAdi => 'Tên người dùng Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail cũng được xác minh';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Tin nhắn nhận được ở chế độ nền: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Lỗi tạo cuộc trò chuyện: Không tìm thấy dữ liệu người dùng';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- Ngày sinh=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Chỉ không tìm thấy plugin âm thanh: $e';
  }

  @override
  String get profildekiKanalAdi => 'Tên kênh trong hồ sơ';

  @override
  String get yonet => 'Quản lý';

  @override
  String get yazarAdiVeyaKullanici => 'Nhập tên tác giả hoặc tên người dùng';

  @override
  String get hikayeAyarlariMetaVerileri => 'Cài đặt câu chuyện & siêu dữ liệu';

  @override
  String get toplulukGundemi => 'Chương trình nghị sự cộng đồng';

  @override
  String get userProfileSynced1 => '✅ Hồ sơ người dùng được đồng bộ hóa';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Lỗi tìm kiếm đối số: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Nếu câu chuyện của bạn đã hoàn tất, hãy bật tùy chọn này.';

  @override
  String countKullanici(int count, String pct) {
    return '$count người dùng (%$count)';
  }

  @override
  String get caylak => 'tân binh';

  @override
  String get baslangicSecildiIlerletip => 'Bắt đầu chọn. tiến lên';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Sau khi bạn xác nhận, số tiền được chỉ định sẽ được khấu trừ khỏi ví của bạn. Sự hỗ trợ của bạn đến trực tiếp với tác giả!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Dịch vụ âm nhạc không có sẵn - bị bỏ qua.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Không tìm thấy tệp đầu vào: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Bạn đã có một kênh. Bạn chỉ có thể tạo một kênh.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ NGƯỜI SỬ DỤNG VÀ THỜI GIAN ĐỌC NHIỀU NHẤT';

  @override
  String get toplamBolum => 'TỔNG PHẦN';

  @override
  String get emailAdresineBirDogrulama =>
      'Chúng tôi đã gửi liên kết xác minh tới email. Vui lòng kiểm tra hộp thư đến của bạn (và thư rác) và nhấp vào liên kết.';

  @override
  String get isiHaritasi => 'Bản đồ nhiệt';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Trong những câu chuyện tương tác, người đọc xác định diễn biến của câu chuyện bằng những lựa chọn mà họ đưa ra.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Tác giả có thể chuyển đổi một số thu nhập từ tiền xu từ các phần bị khóa của họ thành tiền thật. Bạn có thể xem tổng thu nhập, các khoản khấu trừ thuế và thu nhập ròng trên màn hình ví của mình. Bạn có thể tạo yêu cầu rút tiền khi đạt đến số tiền tối thiểu.';

  @override
  String get favoriRepligimOldu => 'Nó đã trở thành dòng yêu thích của tôi';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Văn bản thông báo ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Tiền xu';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Đọc hàng nghìn câu chuyện gốc, viết nên thế giới của riêng bạn và tương tác với cộng đồng độc giả đông đảo.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inPhútphút trước';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Hồ sơ người dùng lỗi: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Phản ứng đầu tiên của bạn khi gặp nguy hiểm là gì?';

  @override
  String get maincharacters => 'nhân vật chính';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ PHÂN PHỐI THÀNH PHỐ VÀ QUỐC GIA';

  @override
  String get deniseFrancais => 'Denise (Pháp)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Truy cập tất cả các công cụ quản trị bao gồm số liệu thống kê, bán hàng, yêu cầu rút tiền, xác nhận tác giả, mặt tiền cửa hàng và cài đặt hệ thống.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Lời nói - ngoại giao là vũ khí tốt nhất';

  @override
  String get barisGetirenBirLider => 'Là người lãnh đạo mang lại hòa bình';

  @override
  String get abonelikBasvurulari => 'Ứng dụng đăng ký';

  @override
  String get icerikBos => 'Nội dung trống...';

  @override
  String get silver => 'BẠC';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'DÒNG THU NHẬP TÀI CHÍNH';

  @override
  String get emojiEkleHizliDokun => 'Thêm biểu tượng cảm xúc (Nhấn nhanh):';

  @override
  String get ortalamaBegeniHikaye => 'LƯỢT THÍCH/CÂU CHUYỆN TRUNG BÌNH';

  @override
  String get murdum => '🌙 mận';

  @override
  String get epostamiDogruladim => 'Tôi đã xác minh email của mình';

  @override
  String get buEserUcretsizdirGelir =>
      'Công việc này là miễn phí. Để xem thống kê doanh thu, bạn phải đặt sản phẩm cao cấp / thanh toán từ bảng cài đặt.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Mở khóa tất cả các chương để nhận xu $price? (Giảm giá 20%!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Không thể tìm nạp bộ đếm người dùng trong CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'ĐANG XEM XÉT';

  @override
  String get premiumUyeliginizAktif =>
      'Tư cách thành viên cao cấp của bạn đang hoạt động!';

  @override
  String get enPopuler => 'Phổ biến nhất';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Liên hệ với chúng tôi';

  @override
  String get sesiTakipEt => 'đi theo giọng nói';

  @override
  String get startingCharacterSession => '🤖 Bắt đầu phiên nhân vật...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Lỗi tải hồ sơ: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Bạn có thể trò chuyện trực tiếp với những người dùng khác thông qua tin nhắn trong ứng dụng. Bạn cũng có thể tham gia trò chuyện nhóm bằng cách tham gia các kênh cộng đồng. Các kênh được tổ chức xung quanh các chủ đề cụ thể.';

  @override
  String get yeniKesifler => '✨ Những khám phá mới';

  @override
  String get okumaAlaniGenisligi => 'Chiều rộng khu vực đọc';

  @override
  String kesfetHatasiE(Object e) {
    return 'Phát hiện lỗi: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Bảng xếp hạng xếp hạng các tác giả theo nhiều số liệu khác nhau:\\n\\n^ Số từ\\n^ Số lượng tác phẩm\\nÃ Số bài đọc\\nÃ Số chương\\n^ Điểm đánh giá\\n^ Số lượng nhận xét\\n^ Số lượng người theo dõi\\n\\nBạn có thể lọc bằng cách chọn các số liệu khác nhau. 3 người dùng hàng đầu được đặc biệt giới thiệu trên bục vinh quang.';

  @override
  String get bolumBasinaUcret => 'Giá mỗi tập';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inNgày trước';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Trở thành người hỗ trợ với Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Nhận xét kiểu Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Cảnh báo: Viết những câu chuyện phân nhánh cần có sự tập trung và lập kế hoạch nghiêm túc. Nó là một loài rất khó khăn. Chỉ được đề xuất cho các nhà văn có kinh nghiệm.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Bạn có thể bật chế độ Reading Aloud bằng cách nhấn vào biểu tượng loa ở thanh công cụ trên màn hình đọc. Ứng dụng sẽ đọc to phần này cho bạn. Bạn có thể điều chỉnh tốc độ đọc và âm lượng. Tiến trình của bạn được lưu tự động.';

  @override
  String get kategoriOlustur => 'Tạo danh mục';

  @override
  String get premiumexpirydate => 'phí bảo hiểmNgày hết hạn';

  @override
  String get premiumSubscriptionProductNot =>
      'Không tìm thấy sản phẩm đăng ký cao cấp';

  @override
  String get buOzellikSuAn => 'Tính năng này hiện đã bị quản trị viên tắt.';

  @override
  String get premiumBenefits => 'Lợi ích cao cấp';

  @override
  String get katiliSimdiAnladim => 'Bây giờ tôi đã hiểu kẻ giết người';

  @override
  String get gemiSeniFarkEtti =>
      'Con tàu đã chú ý đến bạn! Bạn đã đoàn tụ với gia đình và về nhà an toàn.';

  @override
  String get onceki => 'trước đó';

  @override
  String get satirAraligi => 'Khoảng cách dòng';

  @override
  String get str0Bolum => '] ?? 0 phần';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Bạn có thể cập nhật tên người dùng, tiểu sử, hồ sơ và ảnh bìa của mình bằng cách nhấp vào nút.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Lỗi khởi tạo: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Không thể khôi phục giao dịch mua: $e';
  }

  @override
  String get guncellendi => 'Đã cập nhật';

  @override
  String get ozetBlurb => 'TÓM TẮT / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Chưa có thông báo nào đang hoạt động hoặc đã đăng ký';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI cho phép bạn trò chuyện dựa trên AI với các nhân vật trong câu chuyện. Mô hình AI hoạt động trực tiếp trên thiết bị của bạn (Codex AI 2B), không cần internet và dữ liệu của bạn không rời khỏi thiết bị của bạn. Bạn có thể truy cập cuộc trò chuyện của nhân vật từ trang chi tiết câu chuyện.';

  @override
  String get gencKizEdebiyati => 'Văn học thiếu nữ';

  @override
  String get coinbalance => 'đồng xuSố dư';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Phần âm thanh: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Xem tất cả >';

  @override
  String get bilgiler => 'THÔNG TIN';

  @override
  String get aksam => 'buổi tối';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Nhập địa chỉ email của bạn để nhận liên kết đặt lại mật khẩu.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Các chương ($count.độ dài)';
  }

  @override
  String get bilinmiyor => 'KHÔNG XÁC ĐỊNH';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Kiểm tra lượng độc giả, sự tương tác và biểu đồ tăng trưởng câu chuyện của bạn.';

  @override
  String get kaydirarakHikayeKesfet => 'Khám phá câu chuyện bằng cách vuốt';

  @override
  String get dil => 'NGÔN NGỮ *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Lỗi thiết lập âm thanh: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Chủ đề đọc thẩm mỹ';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] đã bình luận về bài viết của mình: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Thế giới kỹ thuật số của văn học và trí tưởng tượng';

  @override
  String get vitrinIcerik => 'TRÌNH BÀY & NỘI DUNG';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Tập âm thanh: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENU QUẢN LÝ';

  @override
  String get ozelKoleksiyonlar => 'Bộ sưu tập đặc biệt';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Nhập thẻ và Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Lỗi đặt lại huy hiệu: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Chương mới!';
  }

  @override
  String get characterThoughts => 'SUY NGHĨ NHÂN VẬT';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. CHƯƠNG';
  }

  @override
  String hataOlustu(String error) {
    return 'Đã xảy ra lỗi: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Thảo luận - Codex';
  }

  @override
  String get fiyatUsd => 'Giá (\$USD)';

  @override
  String get gunBatimi => 'hoàng hôn';

  @override
  String get netKazanc => 'Thu nhập ròng';

  @override
  String get onceAnalizEderim => 'Tôi phân tích trước';

  @override
  String get kapiCalma => 'gõ cửa';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Khi tất cả các cánh cửa đều đóng lại, những ngôi sao bắt đầu chiếu qua cửa sổ.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Tuổi 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Theo dõi số dư của bạn và quản lý các yêu cầu thanh toán của bạn.';

  @override
  String get kapagiDegistir => 'Thay thế bìa';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Lỗi đăng nhập Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Lỗi lưu hồ sơ đầy đủ: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [CHẨN ĐOÁN] ProfileCheckWrapper -> Trả về AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Ưu đãi đặc biệt dành cho thuê bao:';

  @override
  String get cinsiyetDagilimi => 'PHÂN PHỐI GIỚI TÍNH';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Huy hiệu Boss Đặc biệt tỏa sáng trong phần bình luận và hồ sơ';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Lỗi xử lý người chơi: $e';
  }

  @override
  String get youCanCreateReading =>
      'Bạn có thể tạo danh sách đọc từ hồ sơ của mình hoặc phần Khám phá. Xây dựng bộ sưu tập theo chủ đề để chia sẻ với những người dùng khác (ví dụ:';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Lỗi tải trình soạn thảo: $e';
  }

  @override
  String get yazarStudyosu => 'Studio nhà văn';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Tìm hiểu về cách dữ liệu của bạn được xử lý.';

  @override
  String get yoneticiPaneliCodex => 'Bảng quản trị - Codex';

  @override
  String get aliciBulunamadi => 'Không tìm thấy người mua';

  @override
  String get buHikayeyiVeDiger =>
      'Để đọc câu chuyện này và các chương khác, vui lòng đăng nhập vào tài khoản Codex của bạn.';

  @override
  String get hikayeSayfasindaki => '👑 Trên trang truyện';

  @override
  String get epostaniziDogrulayin => 'Xác minh email của bạn';

  @override
  String get yanitAlinamadi => 'Không nhận được phản hồi.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Lỗi chia sẻ: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Quản lý cài đặt đăng ký';

  @override
  String bolumI1(Object i) {
    return 'Phần $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Công cụ trò chuyện không khởi động được. Vui lòng thử lại bằng cách đóng và mở ứng dụng.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Gỡ lỗi ProfileCheckWrapper: ProviderData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium cung cấp các lợi ích sau khi đăng ký hàng tháng:\\n\\n^ Trải nghiệm không có quảng cáo\\n\\ 45 Codex Coin mỗi tháng\\n Huy hiệu cao cấp đặc biệt trên hồ sơ và nhận xét của bạn\\n\\nĐăng ký được quản lý thông qua Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Xác minh lại email. Xác minh sua caixa de entrada.';

  @override
  String get francais => 'tiếng Pháp';

  @override
  String get yetersizCodexCoinBakiyesi => 'Số dư Codex Coin không đủ.';

  @override
  String get bolumdekiDigerOkurlar => 'Những độc giả khác trong phần';

  @override
  String get kategorisiz => 'Chưa được phân loại';

  @override
  String get yasGruplari => 'NHÓM TUỔI';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Phí đăng ký hàng tháng (Codex Coin):';

  @override
  String get isaret => 'ký tên';

  @override
  String get parazitFiltresi => 'Bộ lọc tiếng ồn';

  @override
  String paragrafIndex1(int index) {
    return 'Đoạn #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Dòng chảy cân bằng';

  @override
  String get okumaEkranindaBirMetin =>
      'Trên màn hình đọc, chọn một đoạn văn bản bằng cách nhấn và giữ nó, sau đó';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Bạn có thể lưu câu chuyện vào thiết bị của mình bằng cách nhấp vào nút tải xuống trên trang chi tiết câu chuyện. Những câu chuyện đã tải xuống có thể được đọc mà không cần kết nối internet. Bạn có thể truy cập tất cả các câu chuyện bạn đã tải xuống từ tab Thư viện > Tải xuống.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Lỗi theo dõi luồng: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Tôi phân tích tình huống và cố gắng hiểu tại sao';

  @override
  String get ilkYorumuSenYaz => 'Hãy là người đầu tiên bình luận! ✨';

  @override
  String get erisimi => 'truy cập';

  @override
  String get codexcoins => 'codexCoin';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Lỗi kiểm tra trạng thái xác thực: $e';
  }

  @override
  String get eBasin => 'Nhấn .';

  @override
  String get kaydetVeUygula => 'LƯU VÀ ÁP DỤNG';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Bình luận';
  }

  @override
  String get biyografiHakkimda => 'Tiểu sử / Giới thiệu về tôi';

  @override
  String get kararlilikVeGuc => 'Quyết tâm và sức mạnh';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Hãy ủng hộ câu chuyện ở giai đoạn đầu và nhận những đặc quyền!';

  @override
  String get characteranalysis => 'phân tích nhân vật';

  @override
  String get edebiEstetikYaziTipleri => 'Phông chữ văn học và thẩm mỹ';

  @override
  String paragraphsidxviews(Object idx) {
    return 'đoạn văn.$idx.lượt xem';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Phút / Người dùng';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Tiếng Tây Ban Nha (Español)';

  @override
  String get pasif => 'THỤ ĐỘNG';

  @override
  String get studyodanCik => 'Rời khỏi Studio?';

  @override
  String get hedefKitleyiSecin => 'Chọn đối tượng mục tiêu';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Tôi đối đầu, tôi nói thẳng';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.kết quả độ dài)';
  }

  @override
  String get takipEdiliyor => 'ĐANG THEO DÕI';

  @override
  String get premiumAvantajlari => 'Lợi ích cao cấp';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Bạn có thể bắt đầu viết ngay bằng cách chạm vào những nơi chúng tôi đã đánh dấu!';

  @override
  String get isminiSuAnGeri => 'Bạn có thể lấy lại tên của mình ngay bây giờ.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(thích) Lượt thích';
  }

  @override
  String get henuzYeniBirAktivite => 'Chưa có hoạt động mới nào.';

  @override
  String get str3544Yas => '35 - 44 tuổi';

  @override
  String get francais1 => '🇫🇷Pháp';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Xuất bản các chương của bạn thường xuyên và phản hồi nhận xét của độc giả sẽ tăng tỷ lệ khám phá câu chuyện của bạn lên 60%.';

  @override
  String get gecersizDugum => 'Nút không hợp lệ!';

  @override
  String get okuyucuSayfasi => 'Trang đọc';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Xóa bộ nhớ đệmTất cả lỗi: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupXong';

  @override
  String get kategoriyiYenidenAdlandir => 'Đổi tên danh mục';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Gửi lại email xác minh';

  @override
  String get authorispremium => 'tác giảIsPremium';

  @override
  String get llBeDirectedTo => 'sẽ được chuyển đến Cửa hàng tiền xu.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Bảng quản trị chỉ có sẵn cho quản trị viên hệ thống. Bạn không có quyền truy cập trang này.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Lỗi tìm nạp bài viết của người dùng: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 năm trước';
  }

  @override
  String get paragraphindex => 'đoạn Index';

  @override
  String get yeniPaketEkle => 'Thêm gói mới';

  @override
  String get coin => 'đồng xu';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Xem và nghe các đoạn trích dẫn và đoạn giới thiệu âm thanh nổi bật nhất của các câu chuyện ở dạng cuộn.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName đăng truyện mới: $authorName';
  }

  @override
  String get buycoins => 'mua xu';

  @override
  String get henriFrancais => 'Henri (Pháp)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Trạm quản lý và điều khiển hệ thống';

  @override
  String get hikayeBulunamadi => 'Không tìm thấy câu chuyện nào.';

  @override
  String get italyancaIt => 'Tiếng Ý (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Mẹo về doanh thu: Tỷ lệ chuyển đổi của bạn là $conversionRate.toStringAsFixed(1)%! Hãy cân nhắc việc điều chỉnh giá chương từ 5 lên 8 Xu để tăng thu nhập ròng lên gần 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Gõ tên nhân vật và Enter';

  @override
  String get arapca => '🇸🇦 Tiếng Ả Rập (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Bạn có muốn mở khóa tất cả các chương bằng đồng xu $price không? (Giảm giá 20%!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio Viết - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Không thể tạo mật khẩu: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Đồng xu / Chương';
  }

  @override
  String get bildirimlerCodex => 'Thông báo - Codex';

  @override
  String get okumaModuTercihi => 'ƯU TIÊN CHẾ ĐỘ ĐỌC';

  @override
  String get ilkBolumeTiklaVe =>
      'Bấm vào chương đầu tiên và bắt đầu kể câu chuyện của bạn.';

  @override
  String get istatistik => 'THỐNG KÊ';

  @override
  String get suresiDoldu => 'HẾT HẠN';

  @override
  String get epostaGonder => 'Gửi email';

  @override
  String get newProfileFrameUnlocked => 'Đã mở khóa khung hồ sơ mới!';

  @override
  String get coinMagazasiCodex => 'Cửa Hàng Tiền Xu - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length được thêm vào bộ sưu tập';
  }

  @override
  String get sistemDuyurusu => 'Thông báo hệ thống';

  @override
  String get hikayeOzeti => 'TÓM TẮT CÂU CHUYỆN';

  @override
  String get spirituel => 'tinh thần';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 xu Codex được tự động thêm vào tài khoản của bạn mỗi tháng.';

  @override
  String get henuzCody => 'Cody chưa';

  @override
  String get sagUstMenudekiCekmece =>
      'Từ menu ngăn kéo ở menu trên cùng bên phải';

  @override
  String get oGeceSokakLambalari =>
      'Đêm đó đèn đường không bao giờ tắt. Nhưng bóng tối lại sắc nét hơn bao giờ hết. Tôi không biết điều gì đang chờ đợi mình...';

  @override
  String get ingilizceEnglish => '🇬🇧 Tiếng Anh';

  @override
  String get goToProfileSettings1 =>
      'Đi tới Hồ sơ > Cài đặt > Quản lý tài khoản để xóa vĩnh viễn tài khoản của bạn. Cần phải xác minh mật khẩu. Hành động này không thể hoàn tác và sẽ xóa vĩnh viễn tất cả câu chuyện, nhận xét và dữ liệu của bạn.';

  @override
  String get birDildeYazinTek =>
      'Viết bằng một ngôn ngữ và nó sẽ được dịch tự động sang tất cả các ngôn ngữ chỉ bằng một cú nhấp chuột.';

  @override
  String get yourPremiumMembershipIs =>
      'Tư cách thành viên cao cấp của bạn đang hoạt động!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [CHẨN ĐOÁN] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Lỗi chọn ảnh hồ sơ: $e';
  }

  @override
  String get editorunSeckileri => 'Lựa chọn của biên tập viên';

  @override
  String get begeniOrani => 'Tỷ lệ thích';

  @override
  String get someChaptersInOriginal =>
      'Một số chương trong truyện gốc có thể bị khóa. Bạn có thể mở khóa chúng bằng cách tiêu xu. Khi bạn nhấn vào một chương bị khóa, số xu yêu cầu sẽ được hiển thị. Nếu bạn không';

  @override
  String get kaderiniSec => 'CHỌN SỐ PHẬN CỦA BẠN';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Lỗi lưu thông báo: $e';
  }

  @override
  String get yazarBulunamadi => 'Tác giả không được tìm thấy.';

  @override
  String get diplomatikBirSekildeCozum => 'Tôi sẽ tìm giải pháp ngoại giao';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Lỗi đồng bộ hồ sơ người dùng: $e';
  }

  @override
  String get hizliEmojiEkle => 'Thêm biểu tượng cảm xúc nhanh:';

  @override
  String get latestversion => 'phiên bản mới nhất';

  @override
  String get buKanalUygulamaIci =>
      'Kênh này dành cho các cảnh báo trong ứng dụng.';

  @override
  String get kilicDogrudanVeGuclu => 'Kiếm - trực tiếp và mạnh mẽ';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Lỗi tải hồ sơ người dùng: $e';
  }

  @override
  String get suresiz => 'Vô thời hạn';

  @override
  String get duyurular => 'THÔNG BÁO';

  @override
  String get bilinmeyenYazar => 'Tác giả không xác định';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Bạn có thể tạo danh sách đọc từ trang hồ sơ của mình hoặc phần Khám phá. Bạn có thể chuẩn bị danh sách theo chủ đề và chia sẻ chúng với những người dùng khác (ví dụ:';

  @override
  String get gizliSehir => 'Thành phố bí mật';

  @override
  String get toUpdateYourUsername =>
      'để cập nhật tên người dùng, tiểu sử, ảnh hồ sơ và ảnh bìa của bạn.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Đồng xu';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Những âm thanh lạ phát ra từ cây cối khiến bạn sợ hãi. Bạn sẽ làm gì?';

  @override
  String get kesfetCodex => 'Khám phá - Codex';

  @override
  String get cevriliyor => 'Đang dịch...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Tiền xu';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Giá ($currencySym)';
  }

  @override
  String get grossCoins => 'tổng tiền xu';

  @override
  String get linkDeRedefinicoEnviado =>
      'Liên kết xác định lại địa chỉ email. Xác minh hoặc thư rác.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Cuộc sống bình yên bên những người thân yêu';

  @override
  String get immersifKaydirma => 'Sự thay đổi sâu sắc';

  @override
  String get platformPayi30 => 'Chia sẻ nền tảng (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstNgoại hình: $l10n';
  }

  @override
  String get issizSahil => 'Bờ Biển Hoang';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'hồ sơ_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Giấy';

  @override
  String get ozetHizliAksiyon => 'Tóm tắt & hành động nhanh';

  @override
  String get profilEkraninizda => 'Trên màn hình hồ sơ của bạn';

  @override
  String get enCokBegeniAlan => 'TÁC GIẢ ĐƯỢC THÍCH NHIỀU NHẤT';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Tin nhắn hàng loạt';

  @override
  String get ask => '#tình yêu';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Quản lý - Codex';
  }

  @override
  String get silindi => ']!) (Đã xóa)';

  @override
  String get etkilesim => 'TƯƠNG TÁC';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Khám phá - Codex';
  }

  @override
  String get matchprofile => 'hồ sơ trận đấu';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Bạn chưa có câu chuyện nào được xuất bản. Cody cũng độc lập';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Bạn có thể mời bất kỳ tác giả nào bạn muốn bằng cách sử dụng nút.';

  @override
  String get platformOzeti => 'TÓM TẮT NỀN TẢNG';

  @override
  String get sessizOkumaOdasiSilent => 'Phòng Đọc Im Lặng (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Xin chào, tôi là $characterName. Đây là giọng nói của tôi.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Bạn có thể thay đổi ngôn ngữ ứng dụng giữa tiếng Thổ Nhĩ Kỳ, tiếng Anh hoặc các ngôn ngữ được hỗ trợ khác trong phần Cấu hình > Cài đặt > Ngôn ngữ.';

  @override
  String get kesifAkisi => 'Dòng khám phá';

  @override
  String get str14GunlukOkumaGrafigi => 'Biểu đồ đọc 14 ngày';

  @override
  String get marsGunlukleri => 'Biên niên sử sao Hỏa';

  @override
  String get ruscaRu => 'Tiếng Nga (RU)';

  @override
  String get str2534Yas => '25 - 34 tuổi';

  @override
  String get sikSorulanSorular => 'Câu hỏi thường gặp';

  @override
  String get sicakKumlarVeUcsuz =>
      'Cát ấm và biển vô tận... Có một hình bóng ở phía chân trời.';

  @override
  String get toplamOkunma => 'Tổng số lần đọc';

  @override
  String genderprofiledata(Object profileData) {
    return '- giới tính=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Để đăng ký theo dõi tác giả, vui lòng đăng ký qua ứng dụng di động Codex.';

  @override
  String get tiktokKullaniciAdi => 'Tên người dùng TikTok';

  @override
  String get kapali => 'Đã đóng';

  @override
  String get kapakResmiIcin169 =>
      'Đối với ảnh bìa, bạn nên chọn ảnh có độ phân giải cao với tỷ lệ 16:9 (Màn hình rộng) (Ví dụ: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Nữ)';

  @override
  String get esyazar => 'Đồng tác giả';

  @override
  String get profilepic => 'hồ sơPic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Không thể cập nhật bộ đếm người dùng trong CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Trên màn hình hồ sơ của bạn, hãy chạm vào';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Khuyến nghị phát trực tuyến: %$completionRate độc giả đọc hết cuốn sách. Bạn có thể tăng tỷ lệ người xem (yếu tố tò mò) trong các chương đầu tiên.';
  }

  @override
  String get yeniEklenenler => 'Mới được thêm vào';

  @override
  String get insiraSeuEmailPara =>
      'Hãy gửi e-mail của bạn để nhận được một liên kết được xác định lại.';

  @override
  String get authorsCanConvertA =>
      'Tác giả có thể chuyển đổi một phần doanh thu tiền xu từ các chương bị khóa của họ thành tiền thật. Trong màn hình Ví, bạn có thể xem tổng thu nhập, các khoản khấu trừ thuế và thu nhập ròng của mình. Khi bạn đạt đến ngưỡng tối thiểu, bạn có thể gửi yêu cầu rút tiền.';

  @override
  String get enCokYorumAlan => 'TÁC GIẢ CÓ NHIỀU BÌNH LUẬN NHIỀU NHẤT';

  @override
  String get abonelik => 'ĐĂNG KÝ';

  @override
  String get tekrarGonderSecondss => 'Gửi lại (giây)';

  @override
  String get appleAppStoreGuvenli =>
      'Thanh toán an toàn trên Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 Tiếng Trung (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Xin chúc mừng! Bạn đã trở thành Nhà đầu tư thiên thần chính thức của $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Đăng nhập để đọc';

  @override
  String get yayindanAl => 'Truy xuất';

  @override
  String get oglu => 'con trai';

  @override
  String get stratejikOyunlarOynarim => 'Tôi chơi trò chơi chiến lược';

  @override
  String tokenHatasiE(Object e) {
    return 'Lỗi mã thông báo: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Chọn một giọng nói khác nhau cho mỗi nhân vật. Trong quá trình đọc TTS, các đoạn hội thoại sẽ được đọc tự động bằng giọng nói được ghép nối.';

  @override
  String get kizi => 'con gái';

  @override
  String get hazirDegradeTemalari => 'Chủ đề chuyển màu sẵn sàng';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.đoạn dài';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Lỗi thao tác thư viện: $e';
  }

  @override
  String get ayarlarCodex => 'Cài đặt - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Tăng thu nhập ròng của bạn lên 60% bằng cách tăng';

  @override
  String get telifSecin => 'Chọn bản quyền';

  @override
  String get anaKategori => 'Danh mục chính';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonTừ';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Ví dụ: Được xem tập mới sớm 1 tuần, được quyền đặt tên nhân vật...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Lỗi rút tỷ giá: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Lỗi nền tảng (âm nhạc): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: hết thời gian khởi tạo sau 15 giây';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Sử dụng tùy chọn. Những người dùng bạn đã chặn có thể được quản lý trong Cài đặt > Người dùng bị chặn.';

  @override
  String get okunmaOrani => 'Tốc độ đọc';

  @override
  String get brutKazanc => 'Tổng thu nhập';

  @override
  String get amerikaBirlesikDevletleri => 'Hoa Kỳ';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Bạn có thể thay đổi tên người dùng của mình 2 tuần một lần. Bạn có thể lấy lại tên cũ trong vòng 2 tuần.';

  @override
  String get cormorantGaramond => 'Chim Cốc Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Lỗi dịch vụ thông báo: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Email đã được xác minh thành công!';

  @override
  String get kufur2 => 'chửi thề2';

  @override
  String get telifHakki => 'BẢN QUYỀN';

  @override
  String get konumSehir => 'Vị trí / Thành phố';

  @override
  String get gorselYuklenemedi => 'Không tải được hình ảnh';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Chưa có tập nào được phát hành hoặc ghi hình';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: kiểm tra yêu cầu không thành công hoặc hết thời gian chờ: $e';
  }

  @override
  String get tartismalarCodex => 'Thảo luận - Codex';

  @override
  String get yazarlikAraclari => 'CÔNG CỤ VIẾT';

  @override
  String get kapi => 'cửa';

  @override
  String get birArkadasinSeniHayal =>
      'Một người bạn làm bạn thất vọng. Dù bạn làm gì?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Viết 2 kết thúc khác nhau tùy theo sự lựa chọn của người đọc.';

  @override
  String get coinSales => 'Tiền xu & Bán hàng';

  @override
  String get ucretsizEser => 'Công việc miễn phí';

  @override
  String hataOlustuE1(Object e) {
    return 'Đã xảy ra lỗi: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Hẹn gặp lại sau! 👋';

  @override
  String get iletisim => 'Liên hệ';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Lỗi tải ảnh lên: $e';
  }

  @override
  String get telifHakkiLisansi => 'Giấy phép bản quyền';

  @override
  String get muzikBittiVeDurdu => 'Âm nhạc kết thúc và dừng lại.';

  @override
  String get altMenudeki => 'Trong menu phụ';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Liên kết zum Zurücksetzen với một địa chỉ email. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Người dùng không xác định';

  @override
  String get seninleEtkilesimeGecti => 'đã tương tác với bạn';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'NGÀY: $formatDate(dữ liệu[';
  }

  @override
  String get str1317Yas => '13 - 17 tuổi';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Bạn có thể thêm câu chuyện vào thư viện của mình bằng cách nhấp vào nút. Thư viện của bạn bao gồm hai phần: Danh sách đọc (truyện bạn đã lưu) và Tải xuống (truyện bạn đã tải xuống để đọc ngoại tuyến).';

  @override
  String get paraCekmeTalepleri => 'Yêu cầu rút tiền';

  @override
  String get silver1 => 'Bạc';

  @override
  String get basliksiz => 'KHÔNG CÓ TÊN';

  @override
  String get enCokBegenilenler => 'THÍCH NHẤT';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Lỗi lưu trữ: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Khuyến mãi';

  @override
  String get ortakYazarAraEkle => 'Tìm kiếm và thêm đồng tác giả';

  @override
  String get yazarlikStudyosu => 'Xưởng viết';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Tôi sẽ cố gắng giải quyết tình hình bằng con đường ngoại giao.';

  @override
  String get ozelLinkBasligi => 'Tiêu đề liên kết tùy chỉnh';

  @override
  String get okuyucuReaksiyonlariDuygu =>
      'PHẢN ỨNG CỦA NGƯỜI ĐỌC (CÁC CẢM XÚC)';

  @override
  String profileInitErrorE(Object e) {
    return 'Lỗi khởi tạo hồ sơ: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Quá trình tài trợ không thể được hoàn thành. Có thể không có đủ tiền.';

  @override
  String get hikayeyiYayinla => 'Xuất bản câu chuyện';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Lỗi dừng: $e';
  }

  @override
  String get yazarTavsiyesi => 'Khuyến nghị của tác giả';

  @override
  String get henuzBirOrtakYazar => 'Chưa có đồng tác giả nào được thêm vào.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Đăng ký được quản lý thông qua App Store. Nó sẽ tự động gia hạn trừ khi bị hủy ít nhất 24 giờ trước ngày hết hạn.';

  @override
  String get maraton => 'maratông';

  @override
  String get characterdescription => 'nhân vậtMô tả';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Nhân vật nên vào lâu đài cổ hay trốn vào rừng?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Bắt đầu cuộc trò chuyện bằng cách gửi tin nhắn đầu tiên!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Những câu chuyện bí ẩn và ly kỳ đắm chìm trước khi ngủ';

  @override
  String get yayinlananHikayeler => 'Truyện đã xuất bản';

  @override
  String get newprofileimage => 'hình ảnh hồ sơ mới';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Bước $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Sử dụng tùy chọn. Trích dẫn của bạn sẽ được tạo dưới dạng hình ảnh đầy phong cách với bìa câu chuyện và bạn có thể chia sẻ nó trên mạng xã hội.';

  @override
  String get cokDilliDuyuruSistemi => 'Hệ thống thông báo đa ngôn ngữ';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Đưa trải nghiệm đọc của bạn lên một tầm cao mới';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Câu chuyện • $stories(người theo dõi) Người theo dõi';
  }

  @override
  String get hizliAtlanan => '⚡ Bỏ qua nhanh';

  @override
  String get profilCodex => 'Hồ sơ - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Chủ đề đọc thẩm mỹ & Chế độ màu pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- tên người dùng=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Cài đặt giá công việc';

  @override
  String get askinBinbirTonu => 'Một ngàn sắc thái tình yêu';

  @override
  String get fransizcaFr => 'Tiếng Pháp (FR)';

  @override
  String get kaldir => 'Xóa';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Trưng bày: $lang / 5';
  }

  @override
  String get premiumprovider => 'nhà cung cấp cao cấp';

  @override
  String get secenekA => 'Lựa chọn A';

  @override
  String get incele => 'Xem lại';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link xác minh cho email. Xác minh sua caixa de entrada (e mì ống thư rác) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Thảo luận là khu vực diễn đàn nơi các thành viên cộng đồng có thể đăng bài về những câu chuyện hoặc chủ đề chung. Bạn có thể tạo bài viết, bình luận, thích và tham gia bài viết của người khác.';

  @override
  String get haftaninEnIyileri => 'TỐT NHẤT TRONG TUẦN';

  @override
  String get acikTema => 'Mở chủ đề';

  @override
  String get turkiye => 'Thổ Nhĩ Kỳ';

  @override
  String get sesli => 'LỚN';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Bạn nghĩ rằng mình đã bị mắc kẹt, nhưng bạn lại thấy mình đang ở một thành phố ngầm tiên tiến...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Hoạt động tích cực nhất: Buổi tối';

  @override
  String get gezinmekIcinYonTuslari => 'Phím mũi tên / Phím cách để điều hướng';

  @override
  String get narrationBasariylaYuklendi =>
      'Tường thuật đã được tải lên thành công!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Lỗi chọn ảnh: $e';
  }

  @override
  String get topluSistemMesaji1 => 'TIN NHẮN HỆ THỐNG LỚN';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'đoạn văn.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Thời GianDu Lịch';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Lỗi nghe cấu hình: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Đã thêm điểm đánh dấu: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [CHẨN ĐOÁN] ProfileCheckWrapper -> Đang tải lại giàn giáo';

  @override
  String get kullaniciDilDagilimi => '🌐 PHÂN PHỐI NGÔN NGỮ NGƯỜI DÙNG';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Điều gì xảy ra tiếp theo trong câu chuyện?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Bạn có thể tham gia hệ thống đăng ký tác giả và gửi đơn đăng ký của mình để nhận được sự hỗ trợ từ độc giả. Đơn đăng ký của bạn sẽ được quản trị viên xem xét.';

  @override
  String get bagimsizCody => 'Cody độc lập';

  @override
  String konumHatasiE(Object e) {
    return 'Lỗi vị trí: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Chưa có phần nào được xuất bản cho bản đồ nhiệt.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Link đặt lại mật khẩu đã được gửi tới email. Kiểm tra hộp thư đến và thư mục thư rác của bạn.';

  @override
  String get yazmayaDevamEtmekIcin => 'Click để tiếp tục viết';

  @override
  String get yorumunuBegendi => 'thích bình luận của bạn.';

  @override
  String get studyoAraclari => 'Công cụ phòng thu';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Bóng tối đang đến, bạn phải chuẩn bị.';

  @override
  String get turkce => '🇹🇷 tiếng Thổ Nhĩ Kỳ';

  @override
  String get yeniKoleksiyonOlustur => 'Tạo bộ sưu tập mới';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Xin chúc mừng! Bạn tìm thấy kho báu bị mất sâu trong rừng và trở nên giàu có.';

  @override
  String get yazarAbonesi => 'TÁC GIẢ NGƯỜI ĐĂNG KÝ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Đi tới trang hồ sơ của người dùng bạn muốn chặn và từ menu';

  @override
  String get ozelLinkUrl => 'URL liên kết tùy chỉnh';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Lỗi kiểm tra thư viện: $e';
  }

  @override
  String get str1Bolum1 => 'Phần 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Không thể khởi chạy Firebase - Bỏ qua xác thực';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] đã trích dẫn bài viết của bạn: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Người hòa giải - cầu mong mọi người được hạnh phúc';

  @override
  String get turkceAhmetemel => 'Tiếng Thổ Nhĩ Kỳ (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Điều khoản sử dụng và nguyên tắc cộng đồng của Codex.';

  @override
  String get coinGelir => 'Tiền xu & Thu nhập';

  @override
  String get devamEtmekIcinRecord => 'Ghi\\để tiếp tục.';

  @override
  String get hazirlaniyor => 'Đang chuẩn bị...';

  @override
  String get moderasyonBasvuru => 'ĐIỀU CHỈNH & ỨNG DỤNG';

  @override
  String get codexAiLetsYou =>
      'Codex AI cho phép bạn trò chuyện với các nhân vật trong câu chuyện bằng trí tuệ nhân tạo. Mô hình AI (Codex AI 2B) chạy hoàn toàn trên thiết bị của bạn, không cần internet và dữ liệu của bạn không bao giờ rời khỏi điện thoại. Truy cập trò chuyện nhân vật từ trang chi tiết câu chuyện.';

  @override
  String get iniKesfet => 'Khám phá';

  @override
  String get platformIstatistikleri => 'Thống kê nền tảng';

  @override
  String get charactername => 'tên nhân vật';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Xóa vĩnh viễn tài khoản của bạn. Không thể hoàn tác hành động này.';

  @override
  String get sadeceAbonelerIcin => 'Chỉ dành cho người đăng ký';

  @override
  String get buyuBilgiGuctur => 'Phép thuật - kiến thức là sức mạnh';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Một số chương trong truyện gốc có thể bị khóa. Bạn có thể mở các phần này bằng cách tiêu xu. Khi bạn nhấp vào phần bị khóa, số lượng xu yêu cầu sẽ được hiển thị. Nếu bạn không có đủ tiền, hãy truy cập Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Sở thích & Thể loại';

  @override
  String get ozelAbonelikSistemiIle =>
      'Bắt đầu kiếm thu nhập với hệ thống đăng ký đặc biệt.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Được tạo bằng Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Tổng cộng $sortedEntries.độ dài Ngôn ngữ khác nhau';
  }

  @override
  String get firstappearance => 'đầu tiênxuất hiện';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Truyền cảm hứng cho đám đông';

  @override
  String get toplamOkunma1 => 'TỔNG SỐ ĐỌC';

  @override
  String get secenekEklenmemisYolKesik =>
      'Không có tùy chọn nào được thêm vào (Ngõ cụt)';

  @override
  String get oGeceSokakLambalari1 =>
      'Đêm đó đèn đường không bao giờ tắt. Nhưng bóng tối lại sắc nét hơn bao giờ hết.';

  @override
  String get ask1 => 'tình yêu';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Đặt cho câu chuyện của bạn một cái tên ấn tượng';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'TIN NHẮN ĐẶC BIỆT DÀNH CHO $userName';
  }

  @override
  String get henuzBirBolumYok => 'Chưa có chương nào';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.tiếng Ả Rập';
  }

  @override
  String get mesajlarCodex => 'Tin nhắn - Codex';

  @override
  String get kullaniciAdiHandle => 'Tên người dùng (@handle)';

  @override
  String get appStoreUzerinden => 'thông qua App Store';

  @override
  String get anaKarakterler => 'NHÂN VẬT CHÍNH';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'TIÊU ĐỀ *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Tác giả sẽ viết chương tiếp theo theo phương án được nhiều người bình chọn nhất! ($poll.totalVotes phiếu bầu)';
  }

  @override
  String get efektlerUygulaniyor => 'Hiệu ứng được áp dụng...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Âm nhạc đã được dừng bằng tay.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Viết một mô tả ngắn sẽ thu hút người đọc. Đây là văn bản giới thiệu cho câu chuyện của bạn...';

  @override
  String get hikayeTaslagaAlindi => 'Truyện đã được soạn thảo';

  @override
  String hataEmessage(Object e) {
    return 'Lỗi: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Động cơ không khởi động được)';

  @override
  String get icgudumeGuvenirim => 'Tôi tin vào bản năng của mình';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Mở khóa bằng $coinCost xu';
  }

  @override
  String get kahramaninZihninden => 'TỪ TÂM CỦA NGƯỜI ANH HÙNG';

  @override
  String get enCokOkunanlar => 'ĐỌC NHIỀU NHẤT';

  @override
  String get birKullanici => 'một người dùng';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Vâng! Với tư cách là tác giả, bạn có thể thêm ghi chú thoại vào các chương của mình. Người đọc có thể nghe ghi chú giọng nói của tác giả trong khi đọc chương. Tính năng này tăng cường mối quan hệ giữa người đọc và người viết.';

  @override
  String get fransizcaFrancais => '🇫🇷 Tiếng Pháp (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Lỗi tải cấu hình: $e';
  }

  @override
  String get populerYazarlar => 'tác giả nổi tiếng';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Viết tiểu thuyết mới, viết chương trực tiếp và tăng lượng độc giả của bạn.';

  @override
  String yorumHatasiE(Object e) {
    return 'Lỗi bình luận: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Những cuộc tình say đắm, những cuộc gặp gỡ khó quên và những cảm xúc mãnh liệt';

  @override
  String get premiumOnly => 'Chỉ trả phí';

  @override
  String get seniEnIyiTanimlayan => 'Đặc điểm nào xác định rõ nhất về bạn?';

  @override
  String get uyeliginizAktif => 'Tư cách thành viên của bạn đang hoạt động';

  @override
  String get cografiKonum => 'VỊ TRÍ ĐỊA LÝ';

  @override
  String get kararNoktasi => 'ĐIỂM QUYẾT ĐỊNH';

  @override
  String get example1WeekEarly =>
      'Ví dụ: Quyền truy cập sớm 1 tuần vào các chương, quyền đặt tên nhân vật...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Sử dụng bảng điều khiển bên trái để bắt đầu nhắn tin hoặc mở cuộc trò chuyện mới.';

  @override
  String get editorunVitrini => 'TRÌNH BÀY CỦA BIÊN TẬP';

  @override
  String get paylastiginBirSeyiBegendi => 'thích điều gì đó bạn đã chia sẻ';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Bạn không thể tương tác với người dùng này.';

  @override
  String get str0Coin => '] ?? 0 ĐỒNG XU';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count người dùng (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'kêu gọi giúp đỡ';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Vương quốc huyền diệu, rồng và những cuộc hành trình huyền thoại';

  @override
  String get bolumBitirmeOrani => 'Tỷ lệ hoàn thành bộ phận';

  @override
  String get yetersiz => 'KHÔNG ĐỦ';

  @override
  String get alintiBegeni => 'Trích dẫn/Thích';

  @override
  String get sonAktiviteler => 'HOẠT ĐỘNG MỚI NHẤT';

  @override
  String get codexOrijinal => 'CODEX GỐC';

  @override
  String get ingiltere => 'nước Anh';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Tăng uy tín của bạn bằng cách nhận được huy hiệu tác giả đã được xác minh.';

  @override
  String get gunlukOkuma => 'Đọc hàng ngày';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Gửi thông báo hấp dẫn kèm biểu tượng cảm xúc để thu hút người dùng đến với ứng dụng.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Thêm một cuộc thăm dò ở cuối phần để độc giả có thể bình chọn.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Lỗi trích xuất văn bản: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Lỗi đầu ra: $e';
  }

  @override
  String get yasDagilimi => '🎂 PHÂN PHỐI TUỔI';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Mẹo về thu nhập: Tỷ lệ chuyển đổi của bạn ở mức $conversionRate.toStringAsFixed(1)%! Giá xu mỗi tập: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Kiểm tra trạng thái cao cấp không thành công: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 PHÂN PHỐI GIỚI TÍNH';

  @override
  String get birKullanici1 => 'Một người dùng';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Chưa có lịch sử nhắn tin.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Lỗi trình nghe FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Phí phần thông thường';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Mô tả câu chuyện chưa được thêm vào.';

  @override
  String get sesNetlestirme => 'Làm rõ giọng nói';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Lỗi chọn ảnh bìa: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Thêm vào bộ sưu tập';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Đã gửi!';
  }

  @override
  String get seviyeAtladin => 'BẠN LÊN CẤP! 🎉';

  @override
  String get birGruptaHangiRolu => 'Bạn đóng vai trò gì trong một nhóm?';

  @override
  String get finansMagaza => 'TÀI CHÍNH & CỬA HÀNG';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Bạn có thể chuyển đổi giữa Chế độ ban đêm và Chế độ ban ngày bằng cách sử dụng công tắc bật tắt chủ đề từ menu ngăn kéo ở menu trên cùng bên phải.';

  @override
  String get enCokTakipciliYazarlar => 'TÁC GIẢ ĐƯỢC THEO DÕI NHIỀU NHẤT';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(ngữ cảnh)!.đoạn $AppLocalizations! + 1 - $AppLocalizations.of(ngữ cảnh)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Anh ấy đã tặng phần của mình!';

  @override
  String get firtinaHerSeyiYok =>
      'Cơn bão đã phá hủy mọi thứ. Bây giờ bạn là người cai trị mới của hòn đảo này...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Đọc câu chuyện tương tác tuyệt vời này trong ứng dụng Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Dòng chảy & Tổn thất';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Lỗi tìm nạp xu hướng: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Chưa có tiểu sử nào được thêm vào.';

  @override
  String get coinprice => 'đồng xuGiá';

  @override
  String get sonYildizGemisi => 'Phi thuyền cuối cùng';

  @override
  String get iyiBirBaslikVe =>
      'Một tiêu đề và bản tóm tắt hay sẽ thu hút người đọc của bạn hơn 60%. Viết ngắn gọn và hấp dẫn.';

  @override
  String get profileimg => 'hồ sơImg';

  @override
  String get ozgurluk => 'sự tự do';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Nếu bạn rời đi, đăng ký của bạn sẽ bị xóa. Bạn có chắc không?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Huy hiệu cao cấp đặc biệt xuất hiện trên hồ sơ và bình luận của bạn.';

  @override
  String get isvicre => 'Thụy Sĩ';

  @override
  String bolumDocid(Object doc) {
    return 'Phần $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'NHẬN XÉT NHIỀU NHẤT';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Những bước đầu tiên của sự sống trên hành tinh đỏ.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Lỗi tạo cuộc trò chuyện: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Vẫn chưa có biên niên sử hoặc lời giải thích chi tiết về khu vực này.';

  @override
  String get yukle => 'Tải lên';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Với người anh hùng được nhớ đến như một huyền thoại';

  @override
  String get hataOlustu1 => 'Đã xảy ra lỗi:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Bạn có thể bắt đầu lại từ đầu hoặc thiết lập câu chuyện của mình sau vài giây bằng cách sử dụng mẫu tạo sẵn của chúng tôi.';

  @override
  String get girisYapKayitOl => 'Đăng nhập / Đăng ký';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Tin nhắn nhận được ở nền trước: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Đổi tên phòng';

  @override
  String get onemliBilgilendirme => '⚠️ THÔNG TIN QUAN TRỌNG';

  @override
  String get isimsizDugum => 'Nút không có tiêu đề';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 tháng trước';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Cập nhật mật khẩu tài khoản của bạn một cách an toàn.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Bạn chưa có lịch sử đọc nào.\\nBắt đầu đọc truyện!';

  @override
  String bolumI11(Object i) {
    return 'Phần $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'ĐIỂM BỎ CUỘC RỦI RO';

  @override
  String get gizliGucSessizceHallederim =>
      'Sức mạnh tiềm ẩn - Tôi lặng lẽ xử lý';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Khi mở mắt ra, bạn thấy mình đang ở trên một hòn đảo xa lạ. Trước mắt bạn có hai con đường...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Chào mừng, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Lỗi đăng nhập Google: $e';
  }

  @override
  String get cikVeSil => 'Thoát và xóa';

  @override
  String get codexIkiAnaHikaye =>
      'Codex cung cấp hai định dạng câu chuyện chính:\\n\\n^ Câu chuyện thông thường: Viết các chương theo phong cách sách truyền thống.\\n→ Câu chuyện trò chuyện: Kể chuyện ở định dạng nhắn tin (đối thoại kiểu WhatsApp).\\n\\nBạn có thể thêm, chỉnh sửa và xuất bản các chương ở cả hai định dạng.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Đăng ký Codex Premium hàng tháng cung cấp:\\n\\n^ Trải nghiệm không có quảng cáo\\n\\ 45 xu Codex mỗi tháng\\n^ Huy hiệu cao cấp độc quyền trên hồ sơ và nhận xét của bạn\\n\\nĐăng ký được quản lý thông qua Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Tên người dùng Twitter/X';

  @override
  String get bolumSayisi => 'Số tập';

  @override
  String get kitaplikta => 'trong thư viện';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Liệt kê 2 quyết định khác nhau mà người đọc có thể đưa ra.';

  @override
  String get yazarOnaylariMaviTik => 'Phê duyệt của tác giả (Tick xanh)';

  @override
  String get yayinlananHikaye => 'CÂU CHUYỆN ĐÃ XUẤT BẢN';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Nhấp vào bên trên để hiển thị thông báo đặc biệt cho người dùng mở ứng dụng.';

  @override
  String get yayinlaniyor => 'Đang xuất bản...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Xu/tháng';
  }

  @override
  String get farkliHesaplaGirisYap => 'Đăng nhập/Đăng xuất bằng tài khoản khác';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Thông báo này sẽ được gửi đến tất cả người dùng trên nền tảng mà không có ngoại lệ. Hãy sử dụng cẩn thận.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Thời gian sắp hết. Chúng ta sẽ tìm ra sự thật chứ?';

  @override
  String get yazarStudyosu1 => 'Studio nhà văn';

  @override
  String get secki => 'LỰA CHỌN';

  @override
  String get danismanPlanYaparim => 'Chuyên gia tư vấn - Tôi lập kế hoạch';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Khi tôi đứng ở rìa cuối cùng của vũ trụ, chẳng còn gì để nhìn lại nữa. Chỉ là một lời thì thầm và một kỷ niệm sáng ngời.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Lỗi tải lên ghi nhớ giọng nói: $e';
  }

  @override
  String get herTurluSoruVe => 'Đối với bất kỳ câu hỏi và đề xuất';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Cơn mưa nhẹ & nhịp điệu lofi đồng điệu với độc giả trong căn phòng yên tĩnh';

  @override
  String get profilCodex1 => '- Hồ sơ - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Lỗi phát nhạc: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Nhấn vào biểu tượng nhận xét ở cuối màn hình đọc để viết nhận xét về chương đó. Bạn cũng có thể chọn một đoạn văn để để lại nhận xét nội tuyến trực tiếp trên phần cụ thể đó.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Hôm qua $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Nghỉ ngơi cho mắt (Bộ lọc ánh sáng xanh)';

  @override
  String get podcastTarzi => 'phong cách podcast';

  @override
  String get tumHikayeler => 'Tất cả câu chuyện';

  @override
  String get baslangic => 'Bắt đầu';

  @override
  String get kararAnketiEkle => 'Thêm khảo sát quyết định';

  @override
  String get buttonInTheBottom =>
      'ở menu dưới cùng để tạo một câu chuyện mới. Thêm tiêu đề, ảnh bìa, danh mục, thẻ và thông tin nhân vật. Sau đó chọn giữa';

  @override
  String get dileGoreBildirimGonder => 'GỬI THÔNG BÁO BẰNG NGÔN NGỮ';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Nhấp vào một câu chuyện trên trang chủ hoặc trong phần Khám phá. Trên trang chi tiết câu chuyện';

  @override
  String get oGeceSokakLambalari2 =>
      'Đêm đó đèn đường không bao giờ tắt. Nhưng bóng tối lại sắc nét hơn bao giờ hết...';

  @override
  String get interaktif => 'tương tác';

  @override
  String get codexYazari => 'Tác giả Codex';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Lỗi khi đọc Vuốt (Kiểm tra quy tắc): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Bằng cách đăng ký tác giả này, bạn có quyền truy cập vào các tập độc quyền, nội dung hậu trường và các đặc quyền của cộng đồng tác giả.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inGiờ trước';
  }

  @override
  String get comez => 'người mới vào nghề';

  @override
  String get introduceTuCorreoPara =>
      'Giới thiệu bạn correo para recibir un enlace de Restablecimiento.';

  @override
  String get dileGoreBildirim => 'Thông báo bằng ngôn ngữ';

  @override
  String get topluAlimdaBolumUcreti => 'Phí phần cho việc mua số lượng lớn';

  @override
  String get fotograf => 'bức ảnh';

  @override
  String get donusumOrani => 'Tỷ lệ chuyển đổi';

  @override
  String get kategoriSecin => 'Chọn danh mục';

  @override
  String get netGelirYazaraKalan => 'Thu nhập ròng (Phần còn lại cho tác giả)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Trong các chương có tường thuật bằng âm thanh, trình phát âm thanh cao cấp sẽ mở ra. Nó cung cấp các tính năng như theo dõi văn bản kiểu karaoke, bộ chỉnh âm, đánh dấu trang, kiểm soát tốc độ, hẹn giờ ngủ và tải xuống.';

  @override
  String get geceOkumalari => 'Bài đọc ban đêm';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Một huy hiệu độc quyền sẽ xuất hiện trên hồ sơ và bình luận của bạn.';

  @override
  String get profileimageurl => 'hồ sơHình ảnhUrl';

  @override
  String get thisStoryIsFree =>
      'Câu chuyện này là miễn phí. Thay đổi tùy chọn giá trong cài đặt để bắt đầu kiếm tiền.';

  @override
  String get kullaniciDuzeltildi => '] người dùng đã sửa.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Mọi thứ ở đây khác nhiều so với vẻ ngoài của nó...';

  @override
  String get genelBakis => 'TỔNG QUAN';

  @override
  String countKisi(int count) {
    return '$count mọi người';
  }

  @override
  String hataE1(Object e) {
    return 'Lỗi: $e';
  }

  @override
  String get secenekB => 'Lựa chọn B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:said|anh hỏi|hét|thì thầm|nói)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] ĐỒNG CODEX';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins là loại tiền ảo trong ứng dụng. Bạn có thể kiếm chúng bằng cách:\\n\\n→ Đăng nhập hàng ngày\\n\\Đọc truyện\\n^ Rời khỏi\\n^ Kiếm huy hiệu thành tích\\n^ Xếp hạng cao trên Bảng xếp hạng\\n\\nBạn cũng có thể mua xu từ Coin Store qua Google Play.';

  @override
  String get yonetDuzenle => 'Quản lý & Chỉnh sửa';

  @override
  String get sonSoruSeninHikyen =>
      'Câu hỏi cuối cùng: Câu chuyện của bạn sẽ kết thúc như thế nào?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Bạn có thể bắt đầu đọc bằng cách nhấn nút. Bạn có thể thay đổi kích thước văn bản, phông chữ, khoảng cách dòng và chủ đề đọc (Sáng, Tối, Nâu đỏ, Giấy) trên màn hình đọc.';

  @override
  String get tamamlandi1 => 'hoàn thành';

  @override
  String get takipciler => 'người theo dõi';

  @override
  String get dugum => 'nút';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Hãy tham gia cùng chúng tôi để viết nên câu chuyện của riêng bạn, thảo luận với cộng đồng và hơn thế nữa.';

  @override
  String get premiumEserinizBulunmuyor => 'Bạn không có công việc cao cấp';

  @override
  String get huzun => '#nỗi buồn';

  @override
  String get buyukSavaslarVeZaferler =>
      'Những trận chiến và chiến thắng vĩ đại';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [CHẨN ĐOÁN] ProfileCheckWrapper -> Trả về CompleteProfileScreen';

  @override
  String get takipEt => 'THEO DÕI';

  @override
  String get noPremiumStoriesYet => 'Chưa có câu chuyện cao cấp nào';

  @override
  String get turkceTr => 'Thổ Nhĩ Kỳ (TR)';

  @override
  String get islemler => 'Giao dịch';

  @override
  String get dengeliOkuma => 'ĐỌC CÂN BẰNG';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Bóng tối của quá khứ theo chúng ta...';

  @override
  String get ortKalmaSuresi => 'Trung bình Thời gian lưu trú';

  @override
  String get kufur1 => 'chửi thề1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Mục: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Hãy giúp tác giả này tạo ra những câu chuyện hay hơn và tạo ra thế giới mới bằng cách hỗ trợ anh ấy! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Liên kết câu chuyện của bạn với một câu chuyện đã xuất bản của bạn.';

  @override
  String get aktifKullanicilarGorecek => 'Đang hoạt động (Người dùng sẽ thấy)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders đọc trong phần này';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Khám phá - Codex';
  }

  @override
  String get butonunaTiklayin => 'Bấm vào nút.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Tôi có một bí mật lớn muốn nói với bạn... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerĐếm số người hiện đang đọc câu chuyện này cùng bạn';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Thảo luận - Codex';
  }

  @override
  String get channelNameOnProfile => 'Tên kênh trên hồ sơ';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Lỗi tin nhắn ban đầu: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'GIỜ ĐỌC CHỦ ĐỘNG TRONG NGÀY';

  @override
  String get profilimCodex => 'Hồ sơ của tôi - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Bằng cách nhấp vào , bạn có thể xem tất cả các câu chuyện bạn đã đọc, tập cuối cùng bạn đã đọc và thời gian đọc của bạn.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [CHẨN ĐOÁN] ProfileCheckWrapper -> Quay lại MainScreen!';

  @override
  String get bunuOkuyanlarSunuDa => 'Những người đọc cái này cũng đọc cái này';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Quản lý các thông báo xuất hiện khi người dùng mở ứng dụng hoặc trang web, thời lượng và tỷ lệ xem/click tại đây.';

  @override
  String get banaGercektenGuveniyorMusun =>
      'Bạn có thực sự tin tưởng tôi không?';

  @override
  String get yazaski => 'Mùa HèTình Yêu';

  @override
  String get kagit1 => 'giấy';

  @override
  String get chaptersWithAudioNarration =>
      'Các chương có tường thuật bằng âm thanh sẽ mở ra một trình phát âm thanh cao cấp có tính năng theo dõi văn bản kiểu karaoke, bộ chỉnh âm, đánh dấu trang, kiểm soát tốc độ, hẹn giờ ngủ và các tùy chọn tải xuống.';

  @override
  String get isimsizEser => 'Tác phẩm không tên';

  @override
  String get henuzHikayeBulunamadi => 'Chưa tìm thấy câu chuyện nào';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Khám phá - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Âm thanh bạn nghe thấy khi nhắm mắt lại thực chất là tiếng hét thầm lặng của quá khứ.';

  @override
  String get kullaniciYok => 'Không có người dùng!';

  @override
  String get str1824Yas => '18 - 24 tuổi';

  @override
  String get yorumOrani => 'Tỷ lệ bình luận';

  @override
  String get isimsizKitap => 'Sách Không Tên';

  @override
  String get muzikJustaudioIleBaslatildi => 'Âm nhạc bắt đầu bằng just_audio.';

  @override
  String get terkNoktasi => '🔴 Điểm bỏ rơi';

  @override
  String get italya => 'Ý';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Tiền xu';
  }

  @override
  String get sistemYapilandirma => 'HỆ THỐNG & CẤU HÌNH';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inPhút phút trước';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Bạn làm gì trong thời gian rảnh rỗi?';

  @override
  String get ara => 'Tìm kiếm...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inGiờ giờ trước';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Tiền xu';
  }

  @override
  String get acilisPopupDuyurulari => 'Mở thông báo bật lên';

  @override
  String get zorBirKararVermek =>
      'Bạn phải đưa ra một quyết định khó khăn. Dù bạn làm gì?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] thích nội dung nào đó bạn đã chia sẻ.';

  @override
  String get profilepicurl => 'hồ sơPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Hãy để anh ta mở cánh cửa bí mật trong lâu đài';

  @override
  String get sistemMesaji => 'Thông báo hệ thống';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Ngôn ngữ mục tiêu';

  @override
  String get ozet => 'TÓM TẮT';

  @override
  String get satislar => 'BÁN HÀNG';

  @override
  String get odemeler => 'THANH TOÁN';

  @override
  String get magaza => 'CỬA HÀNG';

  @override
  String get belirtmekIstemiyorum => 'Không muốn nói';

  @override
  String get sohbetEt => 'Trò chuyện';

  @override
  String get begeni => 'thích';

  @override
  String get yeniYanit => 'Trả lời mới';

  @override
  String get konumIzniReddedildi => 'Quyền vị trí bị từ chối';

  @override
  String get harikaBirHikayeYaz => 'Viết một câu chuyện tuyệt vời!';

  @override
  String get paylas => 'Chia sẻ';

  @override
  String get yolunSonuBelirsiz => 'Điểm cuối của con đường không chắc chắn...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Thu nhập, mua hàng và trách nhiệm';

  @override
  String get codexWrapped1 => 'Codex được bọc';

  @override
  String get memberAddedSuccessfully => 'Đã thêm thành viên thành công!';

  @override
  String get addMember => 'Thêm thành viên';

  @override
  String get searchByUsername => 'Tìm kiếm theo tên người dùng...';

  @override
  String get shareChannel => 'Chia sẻ kênh';

  @override
  String get addMembers1 => 'Thêm thành viên';

  @override
  String get editChannel1 => 'Chỉnh sửa kênh';

  @override
  String get deleteChannel => 'Xóa kênh';

  @override
  String get thisActionCannotBeUndone => 'Không thể hoàn tác hành động này';

  @override
  String get deleteChannel1 => 'Xóa kênh?';

  @override
  String get leaveChannel => 'Rời khỏi kênh';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Bạn sẽ không còn nhận được tin nhắn';

  @override
  String get leaveChannel1 => 'Rời khỏi kênh?';

  @override
  String get inviteOthersToJoin => 'Mời người khác tham gia';

  @override
  String get channelId => 'ID kênh';

  @override
  String get channelIdCopiedToClipboard =>
      'Đã sao chép ID kênh vào bảng nhớ tạm';

  @override
  String get channelOwner => 'CHỦ SỞ HỮU KÊNH';

  @override
  String get roomManagement => 'QUẢN LÝ PHÒNG';

  @override
  String get changePassword1 => 'Thay đổi mật khẩu';

  @override
  String get detayPaneli => 'Bảng chi tiết';

  @override
  String get dilLanguage => 'Ngôn ngữ';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Hệ thống sửa chữa';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Viết một câu hoặc trích dẫn nổi bật để thu hút người đọc.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Bạn có thể thêm phụ đề hoặc ngữ cảnh ngắn.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Tải lên ảnh nền tùy chỉnh hoặc tùy chỉnh chuyển màu.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Đặt cho câu chuyện của bạn một cái tên ấn tượng';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Tôi sở hữu bản quyền của câu chuyện này.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Câu chuyện này có chứa nội dung người lớn.';

  @override
  String get codexOriginals1 => 'Bản gốc Codex';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Truyện được cộng đồng đọc và thảo luận nhiều nhất';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 truyện được đọc nhiều nhất';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Vũ trụ ma thuật, phiêu lưu, trường học và nhập vai';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Những viên ngọc ẩn được đánh giá cao đang chờ được khám phá';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Quản lý bảo mật tài khoản của bạn và tùy chọn người dùng.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Kiếm tiền từ tác phẩm của bạn, nâng cấp trạng thái tác giả của bạn và tham gia các sự kiện.';

  @override
  String get toplulukEtkinlikler => 'Cộng đồng & Sự kiện';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Quy tắc nền tảng, điều khoản sử dụng và chính sách bảo mật.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Truy cập các công cụ quản lý, kiểm duyệt, tài chính và giới thiệu hệ thống.';

  @override
  String get kutuphane => 'Thư viện';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Tạo một cuốn tiểu thuyết hoặc câu chuyện viễn tưởng';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Kênh này dành cho các cảnh báo trong ứng dụng.';

  @override
  String get codexPremium1 => 'Codex cao cấp';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Gửi thông báo biểu tượng cảm xúc dựa trên ngôn ngữ thiết bị.';

  @override
  String get addPeopleToRoom => 'Thêm người vào phòng';

  @override
  String get searchMembers1 => 'Tìm kiếm thành viên';

  @override
  String get noAccessibleMembersFound =>
      'Không tìm thấy thành viên có thể truy cập nào.';

  @override
  String get roomName => 'Tên phòng';

  @override
  String get categoryName => 'Tên danh mục';

  @override
  String get voiceRoomFree => 'Phòng Thoại (Miễn phí)';

  @override
  String get imageUrlOptional => 'URL hình ảnh (Tùy chọn)';

  @override
  String get perdePitch => 'Cao độ';

  @override
  String get syncStats => 'Đồng bộ hóa số liệu thống kê';

  @override
  String get shareToChannel => 'Chia sẻ lên kênh';

  @override
  String commentCountYorum(int count) {
    return '$count Bình luận';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Câu chuyện • $stories Người theo dõi';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Được tạo bằng Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price xu/tháng';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes phút';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Từ';
  }

  @override
  String durumStatus(String status) {
    return 'TÌNH TRẠNG: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'KÍCH THƯỚC BIỂU TƯỢNG: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'NGÀY: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Nhập thẻ và nhấn Enter';

  @override
  String get karakterAdiYazipEnterBasin => 'Nhập tên nhân vật và nhấn Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Bộ truyện độc quyền bạn chỉ có thể đọc trên Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Codex được gói $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex được gói $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Điểm đánh dấu $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Tôi là $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Hệ thống đã sửa chữa: $result';
  }

  @override
  String get varsayilan => 'MẶC ĐỊNH';

  @override
  String get ornBolum4tenDiyalog =>
      'Ví dụ: Một đoạn hội thoại khó quên ở Chương 4...';

  @override
  String get profilFotografiSubtitle =>
      'Hình đại diện tròn sẽ xuất hiện trong câu chuyện và bình luận của bạn.';

  @override
  String get kapakFotografiSubtitle =>
      'Hình ảnh rộng sẽ xuất hiện ở đầu hồ sơ của bạn. Khuyến nghị: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName tặng bạn chương \"$senderName\"!';
  }

  @override
  String get birOkur => 'một độc giả';

  @override
  String get codysStudyo => 'Studio của CODY';

  @override
  String get yeniCodysTeaserOlustur => 'Tạo đoạn giới thiệu mới của Cody';

  @override
  String get codysYayinla => 'Xuất bản Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Xuất bản đoạn giới thiệu của Cody trên Khám phá';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Kết nối câu chuyện (Tùy chọn)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Liên kết đoạn giới thiệu của Cody với một trong những câu chuyện đã xuất bản của bạn.';

  @override
  String get alintiTeaserMetni => '2. Văn bản trích dẫn & giới thiệu';

  @override
  String get yazarNotuAciklama => '3. Ghi chú / Mô tả tác giả (Tùy chọn)';

  @override
  String get gorselDegradeTasarimi => '4. Thiết kế trực quan & chuyển màu';

  @override
  String get bagimsizCodys => 'Cody độc lập';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Bạn không có câu chuyện nào được xuất bản. Bạn cũng có thể xuất bản Cody một cách độc lập.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Bạn phải đăng nhập để chia sẻ Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody đã xuất bản thành công! 🎉';

  @override
  String get codysOlusturCodex => 'Tạo Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Bạn có chắc chắn muốn xóa nút \"$title\" không?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" đã bị xóa.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Đọc câu chuyện tương tác thú vị này trên ứng dụng Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Viết mô tả ngắn gọn để thu hút người đọc. Đây là văn bản giới thiệu cho câu chuyện của bạn...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Không thể tạo mật khẩu: $error';
  }

  @override
  String get buradanBaslaUst => '1. BẮT ĐẦU TẠI ĐÂY';

  @override
  String get hikayeSonuUst => 'KẾT THÚC CÂU CHUYỆN';

  @override
  String get kararNoktasiUst => 'ĐIỂM QUYẾT ĐỊNH';

  @override
  String get son => 'Kết thúc';

  @override
  String get eksik => 'Thiếu';

  @override
  String get baslikZorunlu => 'TIÊU ĐỀ *';

  @override
  String get kategoriZorunlu => 'LOẠI *';

  @override
  String get dilZorunlu => 'NGÔN NGỮ *';

  @override
  String get hedefKitle => 'ĐỐI TƯỢNG MỤC TIÊU';

  @override
  String get kapakResmiUst => 'HÌNH BÌA';

  @override
  String get orijinal => 'Bản gốc';

  @override
  String get isimsizHikaye => 'Truyện Không Tên';

  @override
  String get azOnce => 'Vừa rồi';

  @override
  String get begen => 'thích';

  @override
  String get yorum => 'Bình luận';

  @override
  String get hediye => 'Quà tặng';

  @override
  String get geri => 'Quay lại';

  @override
  String get yetiskin => 'Trưởng thành';

  @override
  String get karakterler => 'nhân vật';

  @override
  String get evet => 'Có';

  @override
  String get hayir => 'Không';

  @override
  String get genel => 'chung';

  @override
  String get detaylar => 'Chi tiết';

  @override
  String get ayarlar => 'Cài đặt';

  @override
  String get yeniHikayeOlustur => 'Tạo câu chuyện mới';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Xác định thông tin cơ bản của câu chuyện của bạn';

  @override
  String get anonim => 'Ẩn danh';

  @override
  String get bolumlerUpper => 'CHƯƠNG';

  @override
  String get yazarUpper => 'TÁC GIẢ';

  @override
  String get yorumlarUpper => 'BÌNH LUẬN';

  @override
  String get duetBadge => 'Song ca';

  @override
  String get interaktifUpper => 'TƯƠNG TÁC';

  @override
  String get goruntulenmeStat => 'Lượt xem';

  @override
  String get begeniStat => 'Lượt thích';

  @override
  String get yorumStat => 'Bình luận';

  @override
  String get kelimeStat => 'từ';

  @override
  String get okumaStat => 'Đọc thời gian';

  @override
  String get yayinTarihiLabel => 'Ngày xuất bản';

  @override
  String get durumLabel => 'Trạng thái';

  @override
  String get dilLabel => 'Ngôn ngữ';

  @override
  String get telifLabel => 'Bản quyền';

  @override
  String get hedefKitleLabel => 'Đối tượng mục tiêu';

  @override
  String get kelimeSuffix => 'lời nói';

  @override
  String get dakikaSuffix => 'phút';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Chương $number';
  }

  @override
  String get badgeOriginal => 'GỐC';

  @override
  String get readsCountSuffix => 'Đọc';

  @override
  String get likesCountSuffix => 'Lượt thích';

  @override
  String get collectionNightReadsTitle => 'Đọc đêm';

  @override
  String get collectionNightReadsSubtitle =>
      'Những câu chuyện bí ẩn và ly kỳ đắm chìm trước khi ngủ';

  @override
  String get collectionEpicWorldsTitle => 'Thế giới sử thi';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Vương quốc huyền diệu, rồng và những cuộc hành trình huyền thoại';

  @override
  String get collectionHeartbeatTitle => 'Nhịp tim';

  @override
  String get collectionHeartbeatSubtitle =>
      'Những mối tình lãng mạn nồng nàn, những cuộc gặp gỡ khó quên và những cảm xúc mãnh liệt';

  @override
  String get tagTrailers => '🎬 Đoạn giới thiệu';

  @override
  String get tagAudio => '🎙️ Âm thanh';

  @override
  String get tagNewDiscoveries => '✨ Những khám phá mới';

  @override
  String get startCodysFeed => 'Bắt đầu nguồn cấp dữ liệu của Cody';

  @override
  String get firstChapter => 'Chương 1';

  @override
  String get untitledBook => 'Sách Không Tên';

  @override
  String get tagGlobal => 'Toàn cầu';

  @override
  String get enYeni => 'Mới nhất';

  @override
  String get sonuc => 'Kết quả';

  @override
  String get aboutUs => 'Về chúng tôi';

  @override
  String get rules => 'Quy tắc cộng đồng';

  @override
  String get contact => 'Liên hệ & Hỗ trợ';

  @override
  String get legalNotice => 'Thông báo pháp lý';

  @override
  String get aboutUsTitle => 'Giới thiệu về Codex';

  @override
  String get aboutUsContent =>
      'CHÀO MỪNG BẠN ĐẾN VỚI CODEX - TƯƠNG LAI CỦA KỂ CHUYỆN KỸ THUẬT SỐ\n\n1. CHÚNG TÔI LÀ AI\nCodex là nền tảng đọc truyện tương tác và viết sáng tạo thế hệ tiếp theo được thiết kế dành cho độc giả và tác giả trên toàn thế giới. Chúng tôi kết hợp thiết kế hình ảnh sống động, cơ chế lựa chọn câu chuyện theo nhánh, thảo luận cộng đồng và khả năng kiếm tiền của người sáng tạo thành trải nghiệm đa nền tảng liền mạch có sẵn trên Web, iOS và Android.\n\n2. KINH NGHIỆM ĐỌC TƯƠNG TÁC\n- Lựa chọn của độc giả: Định hình cốt truyện ở những điểm giao nhau chính và khám phá những kết thúc thay thế.\n- Trích dẫn ngắn của Cody: Khám phá những khoảnh khắc câu chuyện, câu trích dẫn và đoạn giới thiệu hấp dẫn được tạo bằng thẻ chuyển màu tùy chỉnh.\n- Âm thanh & Tường thuật: Nghe những câu chuyện với âm thanh tường thuật phong phú và phát lại nhạc nền sống động.\n- Thảo luận trực tiếp & Nhận xét nội tuyến: Kết nối với những độc giả khác ngay trong các đoạn chương.\n\n3. DÀNH CHO NHÀ VIẾT VÀ NGƯỜI SÁNG TẠO\n- Kiếm tiền từ người sáng tạo: Kiếm thu nhập từ câu chuyện của bạn thông qua khóa chương cao cấp, mẹo cho người đọc và đăng ký tác giả độc quyền.\n- Creator Studio: Soạn thảo câu chuyện, quản lý bảng ký tự, đặt nút nhánh, theo dõi phân tích và tùy chỉnh giá mở khóa chương.\n- Huy hiệu tác giả đã được xác minh: Xây dựng danh tiếng, tăng khả năng được khám phá trên các bảng quảng cáo theo xu hướng và rút thu nhập trực tiếp vào tài khoản ngân hàng của bạn.\n\n4. KHẢ NĂNG TIẾP CẬN TOÀN CẦU\nCodex được bản địa hóa thành 60 ngôn ngữ toàn cầu với tính năng dịch tức thời và thiết kế web đáp ứng, hỗ trợ người kể chuyện và người đọc trên khắp châu lục.\n\nSứ mệnh: Trao quyền cho mọi tiếng nói để kể câu chuyện của họ và cung cấp cho độc giả những thế giới nhập vai vô biên.';

  @override
  String get communityRulesTitle => 'Nguyên tắc cộng đồng và quy tắc nội dung';

  @override
  String get communityRulesContent =>
      'HƯỚNG DẪN CỘNG ĐỒNG CODEX & CHÍNH SÁCH NỘI DUNG\nCập nhật lần cuối: 2026\n\n1. TÔN TRỌNG VÀ AN TOÀN\nCodex là một cộng đồng chào đón sự thể hiện sáng tạo. Chúng tôi duy trì không khoan nhượng đối với:\n- Quấy rối, bắt nạt, đe dọa hoặc lời nói căm thù nhắm vào chủng tộc, sắc tộc, tôn giáo, khuyết tật, giới tính hoặc khuynh hướng tình dục.\n- Doxxing, chia sẻ thông tin cá nhân riêng tư hoặc mạo danh cá nhân hoặc người sáng tạo khác.\n\n2. SỞ HỮU TRÍ TUỆ & TÁC PHẨM GỐC\n- Bạn giữ 100% quyền sở hữu trí tuệ của mình đối với các câu chuyện gốc được xuất bản trên Codex.\n- Nghiêm cấm đạo văn, sao chép, dịch thuật mà không có sự cho phép rõ ràng hoặc tải lên các tác phẩm có bản quyền.\n- Vi phạm bản quyền nhiều lần dẫn đến đình chỉ tài khoản vĩnh viễn và xóa nội dung.\n\n3. NỘI DUNG TRƯỞNG THÀNH VÀ NHẠY CẢM\n- Những câu chuyện có chủ đề dành cho người trưởng thành (bạo lực, lãng mạn rõ ràng, tâm lý kinh dị) phải được gắn thẻ Người lớn 18+ đúng cách khi xuất bản.\n- Nội dung tục tĩu không được gắn nhãn hoặc nội dung liên quan đến gây hại cho trẻ vị thành niên sẽ bị xóa vĩnh viễn ngay lập tức.\n\n4. SỬ DỤNG CÔNG BẰNG & HÀNH VI CỘNG ĐỒNG\n- Không spam phần bình luận, diễn đàn thảo luận, danh sách đọc có link quảng cáo hoặc nội dung không liên quan.\n- Nghiêm cấm thao túng việc đọc số liệu, tăng phiếu bầu giả tạo hoặc tài khoản bot.';

  @override
  String get contactUsTitle => 'Trung tâm liên hệ và trợ giúp';

  @override
  String get contactUsContent =>
      'CẦN GIÚP ĐỠ HOẶC CÓ CÂU HỎI? CHÚNG TÔI Ở ĐÂY DÀNH CHO BẠN\n\n1. EMAIL HỖ TRỢ CHÍNH THỨC\nĐể được hỗ trợ kỹ thuật, thắc mắc về tài khoản, câu hỏi về thanh toán/ví hoặc phản hồi chung:\n- Email: hello@codexstories.com\n- Thời gian phản hồi điển hình: Trong vòng 24-48 giờ làm việc.\n\n2. HỖ TRỢ TÁC GIẢ & XÁC MINH\nNếu bạn là nhà văn đăng ký trạng thái huy hiệu đã được xác minh, quan hệ đối tác doanh thu đăng ký hoặc yêu cầu hợp đồng:\n- Tiền tố dòng chủ đề: [Hỗ trợ tác giả] hoặc [Yêu cầu xác minh]\n- Gửi về: hello@codexstories.com\n\n3. THÔNG BÁO VỀ BẢN QUYỀN & GỠ BỎ DMCA\nNếu bạn cho rằng nội dung trên Codex vi phạm bản quyền của bạn, vui lòng cung cấp:\n- Xác định tác phẩm có bản quyền.\n- URL/Liên kết của tài liệu vi phạm.\n- Bằng chứng về quyền sở hữu và thông tin liên lạc.\n- Gửi về: hello@codexstories.com với tiêu đề [Thông báo DMCA].\n\n4. XÃ HỘI & CỘNG ĐỒNG\nTheo dõi các kênh chính thức của chúng tôi để biết thông tin cập nhật về nền tảng, cuộc thi viết và thử thách đọc.';

  @override
  String get legalDisclosureFullContent =>
      'THÔNG TIN PHÁP LÝ, CHÍNH SÁCH KIẾM TIỀN & TUYÊN BỐ TỪ CHỐI TRÁCH NHIỆM\nCập nhật lần cuối: 2026\n\n1. KINH TẾ TIỀN KỸ THUẬT SỐ\n- Tiền xu được mua trong Codex là hàng hóa ảo trong ứng dụng được sử dụng riêng để mở khóa các chương cao cấp, mẹo về tác giả và truy cập nội dung độc quyền.\n- Tiền ảo không có giá trị tương đương tiền mặt và không thể hoàn trả hoặc chuyển ra ngoài nền tảng.\n\n2. THU NHẬP VÀ RÚT TIỀN CỦA NGƯỜI VIẾT\n- Những nhà văn đã được xác minh kiếm được tiền thông qua các chương bị khóa, thẻ đăng ký và mẹo có thể yêu cầu thanh toán bằng tiền pháp định thông qua Ví nhà văn.\n- Yêu cầu thanh toán phải tuân theo ngưỡng rút tiền tối thiểu, xác minh xử lý tiêu chuẩn và quy định thuế khu vực.\n\n3. PHÍ NỀN TẢNG & CHI PHÍ HOẠT ĐỘNG\n- Codex giữ lại một khoản phí nền tảng tiêu chuẩn để chi trả cho cơ sở hạ tầng máy chủ, lưu trữ dữ liệu đám mây, hoa hồng xử lý thanh toán và bảo trì tính năng liên tục.\n\n4. TUYÊN BỐ TỪ CHỐI TRÁCH NHIỆM\n- Tất cả các câu chuyện, nhận xét và thảo luận do người dùng tạo chỉ thể hiện quan điểm của các tác giả tương ứng.\n- Codex không đảm bảo rằng dịch vụ sẽ không bị gián đoạn hoặc không có lỗi, nhưng cố gắng đạt được độ tin cậy và tính toàn vẹn dữ liệu tối đa.';

  @override
  String get webGuestBannerText =>
      'Vui lòng đăng nhập để đọc truyện và chương trên Codex.';

  @override
  String get storyPricingSettings => 'Cài đặt giá câu chuyện';

  @override
  String get manageStory => 'Quản lý';

  @override
  String get notificationsSeoDesc => 'Trung tâm thông báo và phản hồi Codex.';

  @override
  String get notificationsSubtitle =>
      'Hoạt động trên câu chuyện của bạn, tương tác đọc và thông báo cộng đồng';

  @override
  String get markAllReadSuccess => 'Tất cả thông báo được đánh dấu là đã đọc.';

  @override
  String get supportAndFeedback => 'Hỗ trợ & Phản hồi';

  @override
  String get noNotificationsYet => 'Chưa có thông báo nào.';

  @override
  String get contactCodexTeam => 'Liên hệ với nhóm Codex';

  @override
  String get contactCodexTeamDesc =>
      'Chia sẻ phản hồi, ý tưởng về tính năng hoặc vấn đề kỹ thuật của bạn với chúng tôi.';

  @override
  String get feedbackSentSuccess =>
      'Phản hồi của bạn đã được gửi thành công. Cảm ơn!';

  @override
  String get loginToViewNotifications => 'Đăng nhập để xem thông báo của bạn';

  @override
  String get leaderboardSeoDesc =>
      'Bảng xếp hạng Codex: Các nhà văn xếp hạng hàng đầu, các tác phẩm thịnh hành và độc giả tích cực nhất.';

  @override
  String get leaderboardSubtitle =>
      'Các nhà văn được xếp hạng hàng đầu, các tác phẩm thịnh hành và độc giả tích cực nhất trên Codex';

  @override
  String get metricReads => 'Đọc';

  @override
  String get liste => 'Danh sách';

  @override
  String get alinti => 'Trích dẫn';

  @override
  String get kategorilerVeKanallar => 'Danh mục và Kênh';

  @override
  String get tartismaBaslatAciklama =>
      'Chia sẻ suy nghĩ của bạn với cộng đồng, đặt câu hỏi hoặc thảo luận về lý thuyết.';

  @override
  String get reklamKoduHtmlScript =>
      'Mã quảng cáo (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'nhanh chóng xuất bản';

  @override
  String get gundemdekiKonular => 'Chủ đề thịnh hành';

  @override
  String get ilkTartismayiSenBaslat =>
      'Chưa có chủ đề nào được mở ở đây. Hãy là người đầu tiên bắt đầu một cuộc thảo luận!';

  @override
  String get etiketEkleHint => 'Thêm thẻ (ví dụ: #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Nội dung thảo luận';

  @override
  String get hikayeBagla => 'Đính kèm câu chuyện';

  @override
  String get reklamKoduHint =>
      'Dán mã <script>...</script> hoặc <ins class=\'adsbygoogle\'>...</ins> của bạn vào đây';

  @override
  String get inceleDetay => 'Khám phá';

  @override
  String get sohbetlerdeAra => 'Tìm kiếm trong cuộc trò chuyện...';

  @override
  String get bannerBaslik => 'Tiêu đề biểu ngữ';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Cho phép các vị trí đặt quảng cáo gốc và tập lệnh trên trang web.';

  @override
  String get saatOnce => 'giờ trước';

  @override
  String get lutfenBirBaslikGirin => 'Vui lòng nhập tiêu đề';

  @override
  String get sponsorlu => 'Được tài trợ';

  @override
  String get sponsorluIcerik => 'Nội dung được tài trợ';

  @override
  String get gorsel => 'Hình ảnh';

  @override
  String get kanallardaAra => 'Tìm kiếm trong các kênh...';

  @override
  String get sen => 'bạn';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Cuộc thảo luận đã được xuất bản thành công!';

  @override
  String get oku => 'Đọc';

  @override
  String get tartismaIcerikHint =>
      'Suy nghĩ của bạn là gì? Viết chi tiết ở đây...';

  @override
  String get hikayeSec => 'Chọn một câu chuyện';

  @override
  String get tartismaBasligiHint =>
      'Viết một tiêu đề hấp dẫn tóm tắt chủ đề chính...';

  @override
  String get sponsorluIcerikAciklama =>
      'Các đề xuất được tuyển chọn và thông báo của nhà xuất bản dành cho cộng đồng của chúng tôi.';

  @override
  String get baglantiPanoyaKopyalandi => 'Đã sao chép liên kết vào clipboard!';

  @override
  String get haftaninYazarlari => 'Nhà văn của tuần';

  @override
  String get egik => 'Nghiêng';

  @override
  String get birHataOlustu => 'Đã xảy ra lỗi';

  @override
  String get teoriVeInceleme => 'Lý thuyết & Đánh giá';

  @override
  String get yenile => 'Làm mới';

  @override
  String get gorselEkle => 'Thêm hình ảnh';

  @override
  String get ayarlarBasariylaKaydedildi => 'Đã lưu cài đặt thành công!';

  @override
  String get lutfenBirIcerikGirin => 'Vui lòng nhập nội dung thảo luận';

  @override
  String get yazarlarYukleniyor => 'Đang tải người viết...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Cài đặt biểu ngữ quảng cáo / nhà tài trợ tùy chỉnh';

  @override
  String get sonucBulunamadi => 'Không tìm thấy kết quả nào';

  @override
  String get ornekBannerAciklama =>
      'ví dụ: Khám phá loạt phim giả tưởng mới của chúng tôi ngay bây giờ!';

  @override
  String get yeniBirTartismaBaslat => 'Bắt đầu một cuộc thảo luận mới';

  @override
  String get iptal => 'Hủy bỏ';

  @override
  String get dakikaOnce => 'phút trước';

  @override
  String get mesajlar => 'Tin nhắn';

  @override
  String get toplulukKurallariKisa =>
      'Sử dụng ngôn ngữ tôn trọng, cảnh báo về những kẻ tiết lộ nội dung và tôn trọng bản quyền.';

  @override
  String get ornekBannerBaslik => 'ví dụ: Sách nổi bật trong tuần';

  @override
  String get birKanalSecin => 'Chọn một kênh';

  @override
  String get reklamAyarlariniKaydet => 'Lưu cài đặt quảng cáo';

  @override
  String get bannerHedefBaglanti => 'Liên kết mục tiêu biểu ngữ (URL)';

  @override
  String get kanallar => 'Kênh';

  @override
  String get reklamlariEtkinlestir => 'Bật quảng cáo';

  @override
  String get tartismaBasligi => 'Tiêu đề thảo luận';

  @override
  String get kalin => 'Đậm';

  @override
  String get hikayeAraHint => 'Tìm kiếm tên truyện hoặc tác giả...';

  @override
  String get bagliHikaye => 'Câu chuyện đính kèm';

  @override
  String get yeniBirSohbetBaslatin =>
      'Tìm kiếm hoặc sử dụng nút tin nhắn mới để bắt đầu trò chuyện với người đọc hoặc người viết.';

  @override
  String get tartismayiYayinla => 'Xuất bản thảo luận';

  @override
  String get profil => 'Hồ sơ';

  @override
  String get yazarlikTavsiyesi => 'Viết lời khuyên';

  @override
  String get kod => 'Mã';

  @override
  String get reklamYonetimi => 'Quản lý quảng cáo';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Chia sẻ suy nghĩ, lý thuyết hoặc câu hỏi của bạn với cộng đồng...';

  @override
  String get reklamYonetimiAciklama =>
      'Định cấu hình không gian quảng cáo và tài trợ trên trang web.';

  @override
  String get toplulukKurallari => 'Nguyên tắc cộng đồng';

  @override
  String get hikayeHakkinda => 'Về câu chuyện';

  @override
  String get bannerAciklama => 'Mô tả biểu ngữ';

  @override
  String get bannerGorselUrl => 'URL hình ảnh biểu ngữ';

  @override
  String get direktMesajlar => 'Tin nhắn trực tiếp';

  @override
  String get kesfet => 'Khám phá';

  @override
  String get birSohbetSecin => 'Chọn một cuộc trò chuyện';

  @override
  String get pulseSixtyLanguagesLiterature => 'Văn học bằng 60 ngôn ngữ';

  @override
  String get pulseAudioStoriesAndNarration => 'Truyện âm thanh & Lời kể';

  @override
  String get pulseInteractiveAndCoAuthored => 'Tương tác & Đồng tác giả';

  @override
  String get pulseWriterAndReaderClubs => 'Câu lạc bộ Tác giả & Độc giả';

  @override
  String get appleSignInAdminTitle => 'Đăng nhập bằng Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Hiện hoặc ẩn tùy chọn Đăng nhập bằng Apple cho người dùng web và di động.';

  @override
  String get secureAuthNote =>
      'Đăng nhập an toàn & mã hóa • Quyền riêng tư của bạn được bảo vệ';

  @override
  String get kitapKulubu => 'Câu lạc bộ sách';

  @override
  String get yazarlikTavsiyeleri => 'Lời khuyên viết lách';

  @override
  String get karakterAnalizi => 'Phân tích nhân vật';

  @override
  String get evrenTasarimi => 'Xây dựng thế giới';

  @override
  String get sesliHikayeler => 'Truyện âm thanh';

  @override
  String get codexUyesi => 'Thành viên Codex';

  @override
  String get tartisma => 'Thảo luận';

  @override
  String get tumAkis => 'Tất cả bảng tin';

  @override
  String get populerVeTrend => 'Phổ biến & Thịnh hành';

  @override
  String get benimBasliklarim => 'Chủ đề của tôi';

  @override
  String get okur => 'Độc giả';

  @override
  String get anladim => 'DA HIEU';

  @override
  String get baglantiyiKopyala => 'Sao chép liên kết';

  @override
  String get tartisBaglantiKopyalandi =>
      'Đã sao chép liên kết thảo luận vào khay nhớ tạm!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Bạn có chắc chắn muốn xóa bình luận này không?';

  @override
  String get yorumuSil => 'Xóa bình luận';

  @override
  String get userProfileNotFoundDesc =>
      'Hồ sơ người dùng bạn đang tìm kiếm không tồn tại hoặc đã bị xóa.';

  @override
  String get accountDeleted => 'Tài khoản đã bị xóa';

  @override
  String get accountDeletedDesc =>
      'Người dùng này đã xóa tài khoản của họ hoặc tài khoản không còn hoạt động.';

  @override
  String get yazaraAboneOl => 'Đăng ký tác giả';

  @override
  String get jetonPaketleri => 'Gói xu';

  @override
  String get codyBaglantisiKopyalandi =>
      'Đã sao chép liên kết Cody\'s vào khay nhớ tạm!';

  @override
  String get seckinIcerik => 'Nội dung cao cấp';

  @override
  String get yazarProfilineGit => 'ĐI ĐẾN HỒ SƠ';

  @override
  String get kayitliKitaplar => 'Truyện đã lưu';

  @override
  String get kutuphanemdeAraHint =>
      'Tìm kiếm trong thư viện (tiêu đề, tác giả)...';

  @override
  String get sonEklenenler => 'Đã thêm gần đây';

  @override
  String get sonOkunanlar => 'Đã đọc gần đây';

  @override
  String get dilVeBolge => 'Ngôn ngữ & Khu vực';

  @override
  String get gorselIipucu => 'Mẹo hình ảnh';

  @override
  String get galeriyiAc => 'Mở thư viện';

  @override
  String get versiyon => 'Phiên bản';

  @override
  String get bugunKatildin => 'Đã tham gia hôm nay';

  @override
  String get bugunKatildi => 'Đã tham gia hôm nay';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Bạn chưa đăng ký tác giả nào.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Bạn có thể đăng ký tác giả yêu thích để ủng hộ họ.';

  @override
  String get toplamAbonelik => 'Tổng số đăng ký';

  @override
  String get sizeOzelAvantajlar => 'Quyền lợi độc quyền của bạn:';

  @override
  String get bolumOkundu => 'chương đã đọc';

  @override
  String get kararSorusu => 'Câu hỏi quyết định';

  @override
  String get kararSorusuOrnek => 'VD: Sarah có nên mở cửa không?';

  @override
  String get henuzAbonenizBulunmuyor => 'Bạn chưa có người đăng ký nào.';

  @override
  String get satinAlAction => 'MUA';

  @override
  String get tumunuSatinAl => 'Mua tất cả các chương';

  @override
  String get tumBolumleriTekSeferdeAc => 'Mở khóa tất cả các chương cùng lúc';

  @override
  String get tumBolumlerAcildi => 'Tất cả các chương đã được mở khóa! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Đã cập nhật bảng giá thành công! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Thiết lập giá tùy chỉnh cho chương và mở khóa hàng loạt';

  @override
  String get yetersizBakiyeHata => 'Không đủ số dư hoặc đã xảy ra lỗi.';

  @override
  String get readAction => 'Đọc';

  @override
  String get inceleAction => 'Xem';

  @override
  String get yeniListeOlustur => 'Tạo danh sách mới';

  @override
  String get koleksiyonOlusturuldu => 'Đã tạo bộ sưu tập!';

  @override
  String get listeyiSil => 'Xóa danh sách';

  @override
  String get listeSilindi => 'Đã xóa danh sách.';

  @override
  String get inLibrary => 'Trong thư viện';

  @override
  String get addToLibrary => 'Thêm vào thư viện';

  @override
  String get harikaExclamation => 'Tuyệt vời!';

  @override
  String get abonelereSunulanAvantajlar => 'Quyền lợi dành cho người đăng ký:';

  @override
  String get toplamAbone => 'Tổng số người đăng ký';

  @override
  String get communityNewsHeadline => 'Nhịp đập cộng đồng';

  @override
  String get communityLiveBadge => 'TRỰC TIẾP';

  @override
  String communityUserJoined(String name) {
    return '$name đã tham gia Codex! Chào mừng! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name đã xuất bản cuốn sách đầu tiên: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name đã chia sẻ một câu chuyện mới: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» đang là xu hướng hiện nay! 🔥';
  }

  @override
  String get communityJustNow => 'Vừa xong';

  @override
  String get communityViewAction => 'Xem';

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
  String get exploreSubtitle => 'Khám phá các câu chuyện, vũ trụ và tác giả';

  @override
  String get popularGenres => 'Thể loại phổ biến';

  @override
  String get genresCountSuffix => 'Thể loại';

  @override
  String get curatedBadge => 'Tuyển chọn';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'THỊNH HÀNH';

  @override
  String get storyCountUnit => 'tác phẩm';

  @override
  String get codexOriginalBadge => 'CODEX NGUYÊN BẢN';

  @override
  String get newReleases => 'Mới phát hành';

  @override
  String get popularAuthors => 'Tác giả nổi tiếng';

  @override
  String get anonymousUser => 'Ẩn danh';

  @override
  String get newBadge => 'MỚI';

  @override
  String get chapterDecisionPoll => 'BÌNH CHỌN QUYẾT ĐỊNH CUỐI CHƯƠNG';

  @override
  String get pollClosed => 'Đã đóng';

  @override
  String pollSubtitleDesc(int count) {
    return 'Tác giả có thể xây dựng chương tiếp theo dựa trên số phiếu cao nhất • $count phiếu';
  }

  @override
  String pollVoteCount(int count) {
    return '$count phiếu';
  }

  @override
  String get endOfChapterPollTitle =>
      'Bình chọn quyết định / dự đoán cuối chương';

  @override
  String get addEndOfChapterPoll => 'Thêm bình chọn cuối chương';

  @override
  String get endOfChapterPollDesc =>
      'Độc giả có thể bình chọn hướng đi của câu chuyện ở cuối chương.';

  @override
  String get updateChapterAndPollDesc =>
      'Cập nhật thay đổi và cài đặt bình chọn.';

  @override
  String get pollBadge => 'Bình chọn';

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
