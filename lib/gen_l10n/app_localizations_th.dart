// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'โคเด็กซ์';

  @override
  String get codyTitle => 'โคดี้';

  @override
  String get codySubtitle => 'ค้นหาเรื่องราวใหม่ๆ โดยการปัด';

  @override
  String get publish => 'เผยแพร่';

  @override
  String get selectStoryOptional => '1. เลือกเรื่องราว (ไม่บังคับ)';

  @override
  String get noStoryNeeded =>
      'คุณไม่จำเป็นต้องเชื่อมโยงโพสต์ของคุณกับเรื่องราว';

  @override
  String get independentPost => 'โพสต์อิสระ';

  @override
  String get selectColor => 'เลือกสี';

  @override
  String get sendMessage => 'ส่งเป็นข้อความ';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nฉันค้นพบ Cody ที่ยอดเยี่ยมนี้ในแอป Codex! ✨\nดาวน์โหลดเดี๋ยวนี้: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'สร้างโคดี้';

  @override
  String get livePreview => 'ดูตัวอย่างสด';

  @override
  String get quoteHint => 'เขียนคำคมโดนใจได้ที่นี่...';

  @override
  String get gradientPresets => 'ค่าที่ตั้งล่วงหน้าไล่ระดับสี';

  @override
  String get codySuccess => 'เพิ่มโคดี้เรียบร้อยแล้ว! 🎉';

  @override
  String get codyEmpty => 'ยังไม่มีโคดี้';

  @override
  String get saved => 'บันทึกแล้ว';

  @override
  String get savedTeasersSubtitle => 'โพสต์ที่คุณบันทึกไว้';

  @override
  String get noSavedTeasers => 'คุณยังไม่ได้บันทึกโพสต์ใดๆ';

  @override
  String get readingList => 'รายการเรื่องรออ่าน';

  @override
  String get premiumMembership => 'สมาชิกระดับพรีเมียม';

  @override
  String get premiumBenefit => 'อ่านและเขียนได้ไม่จำกัด';

  @override
  String get readingHistory => 'ประวัติศาสตร์การอ่าน';

  @override
  String get coinStore => 'ร้านเหรียญ';

  @override
  String get dayMode => 'โหมดวัน';

  @override
  String get nightMode => 'โหมดกลางคืน';

  @override
  String get helpSupport => 'ช่วยเหลือและสนับสนุน';

  @override
  String get shareApp => 'แชร์แอป';

  @override
  String get viewProfile => 'ดูโปรไฟล์';

  @override
  String get shareAppText =>
      'Codex - แพลตฟอร์มการอ่านและเขียนเรื่องราว\n\nค้นพบเรื่องราวนับพัน เขียนของคุณเอง!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'ค้นพบ';

  @override
  String get noDiscoverContent => 'ยังไม่มีเนื้อหาให้ค้นพบ';

  @override
  String sharedTeaser(String title) {
    return 'แบ่งปันโคดี้: $title';
  }

  @override
  String sentTo(String name) {
    return 'ส่งไปที่ $name';
  }

  @override
  String get sendToFriend => 'ส่งให้เพื่อน';

  @override
  String get searchFriend => 'ค้นหาเพื่อน...';

  @override
  String get ok => 'ตกลง';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get delete => 'ลบ';

  @override
  String error(String errorMessage) {
    return 'ข้อผิดพลาด: $errorMessage';
  }

  @override
  String get loading => 'กำลังโหลด...';

  @override
  String get trendingStories => 'เรื่องเด่น 🔥';

  @override
  String get bestOfWeek => 'ดีที่สุดประจำสัปดาห์';

  @override
  String get bestOfWeekDesc => 'อ่านมากที่สุดในสัปดาห์นี้';

  @override
  String get hiddenGems => 'อัญมณีที่ซ่อนอยู่';

  @override
  String get hiddenGemsDesc => 'รอคอยที่จะถูกค้นพบ';

  @override
  String get shortAndSweet => 'สั้นและหวาน';

  @override
  String get shortAndSweetDesc => 'เรื่องราวที่คุณสามารถจบได้ในคราวเดียว';

  @override
  String get featuredCollections => 'คอลเลกชันที่โดดเด่น';

  @override
  String get freshAuthors => 'ผู้เขียนสด 🌟';

  @override
  String get waitingToBeDiscovered => 'กำลังรอการค้นพบ 💎';

  @override
  String get whatsYourMood => 'อารมณ์ของคุณคืออะไร?';

  @override
  String get moodSad => 'เศร้า';

  @override
  String get moodExciting => 'น่าตื่นเต้น';

  @override
  String get moodRomantic => 'โรแมนติก';

  @override
  String get moodScary => 'น่ากลัว';

  @override
  String get moodRelaxing => 'ผ่อนคลาย';

  @override
  String get moodMysterious => 'ลึกลับ';

  @override
  String get moodFunny => 'ตลก';

  @override
  String get processing => 'กำลังประมวลผล...';

  @override
  String get save => 'บันทึก';

  @override
  String get update => 'อัปเดต';

  @override
  String get add => 'เพิ่ม';

  @override
  String get close => 'ปิด';

  @override
  String get send => 'ส่ง';

  @override
  String get share => 'แบ่งปัน';

  @override
  String get message => 'ข้อความ';

  @override
  String get linkCopied => 'คัดลอกลิงก์ไปยังคลิปบอร์ดแล้ว';

  @override
  String get edit => 'แก้ไข';

  @override
  String get remove => 'ลบ';

  @override
  String get unknown => 'ไม่ทราบ';

  @override
  String get status => 'สถานะ';

  @override
  String get reject => 'ปฏิเสธ';

  @override
  String get pay => 'จ่าย';

  @override
  String get price => 'ราคา';

  @override
  String get yes => 'ใช่';

  @override
  String get no => 'ไม่';

  @override
  String get all => 'ทั้งหมด';

  @override
  String loginFailed(String error) {
    return 'การเข้าสู่ระบบล้มเหลว: $error';
  }

  @override
  String generalError(String message) {
    return 'ข้อผิดพลาดทั่วไป: $message';
  }

  @override
  String get googleUser => 'ผู้ใช้ Google';

  @override
  String get defaultBioReader => 'สวัสดี ฉันคือนักอ่านหน้าใหม่!';

  @override
  String get defaultBioWriter => 'สวัสดี ฉันคือนักเขียนหน้าใหม่!';

  @override
  String get fillAllFields => 'กรุณากรอกข้อมูลให้ครบทุกช่อง';

  @override
  String get ageRestrictionError =>
      'คุณต้องมีอายุอย่างน้อย 13 ปีจึงจะสามารถใช้แอพนี้ได้';

  @override
  String get unknownError => 'เกิดข้อผิดพลาด โปรดลองอีกครั้ง';

  @override
  String get login => 'เข้าสู่ระบบ';

  @override
  String get signup => 'ลงทะเบียน';

  @override
  String get email => 'อีเมล';

  @override
  String get invalidEmail => 'คุณป้อนที่อยู่อีเมลที่ไม่ถูกต้อง';

  @override
  String get username => 'ชื่อผู้ใช้';

  @override
  String get usernameHint => 'เช่น หนอนหนังสือ';

  @override
  String get usernameLengthError => 'อย่างน้อย 4 ตัวอักษร';

  @override
  String get usernameSpaceError => 'ไม่สามารถมีช่องว่างได้';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get passwordLengthError => 'อย่างน้อย 6 ตัวอักษร';

  @override
  String get gender => 'เพศ';

  @override
  String get female => 'หญิง';

  @override
  String get male => 'ชาย';

  @override
  String get preferNotToSay => 'เลือกที่จะไม่พูด';

  @override
  String get birthDate => 'วันเกิด';

  @override
  String get select => 'เลือก';

  @override
  String get or => 'หรือ';

  @override
  String get google => 'กูเกิล';

  @override
  String get noAccountSignup => 'ยังไม่มีบัญชี? ลงทะเบียน';

  @override
  String get haveAccountLogin => 'มีบัญชีอยู่แล้ว? เข้าสู่ระบบ';

  @override
  String get oneLastStep => 'ขั้นตอนสุดท้าย! 🎉';

  @override
  String get completeInfoToContinue => 'กรอกข้อมูลของคุณเพื่อดำเนินการต่อ';

  @override
  String get chooseUsername => 'เลือกชื่อผู้ใช้';

  @override
  String get completeRegistration => 'ลงทะเบียนให้เสร็จสมบูรณ์';

  @override
  String get loginNeededTitle => 'ต้องเข้าสู่ระบบ';

  @override
  String get loginNeededSubtitle => 'คุณต้องเข้าสู่ระบบเพื่อดำเนินการนี้';

  @override
  String get signInWithGoogle => 'ลงชื่อเข้าใช้งานด้วย Google';

  @override
  String get signInWithApple => 'ลงชื่อเข้าใช้ด้วย Apple';

  @override
  String get otherLoginOptions => 'ตัวเลือกการเข้าสู่ระบบอื่น ๆ';

  @override
  String get writerPortal => 'พอร์ทัลนักเขียน';

  @override
  String get continuingStories => 'กำลังดำเนินการอยู่';

  @override
  String get completedStories => 'เสร็จสมบูรณ์';

  @override
  String get saving => 'กำลังบันทึก...';

  @override
  String get storyPublished => 'เผยแพร่เรื่องราวแล้ว!';

  @override
  String get draftCreated => 'สร้างฉบับร่างแล้ว!';

  @override
  String get writeNewStory => 'เขียนเรื่องราวใหม่';

  @override
  String get noCompletedStories => 'คุณยังไม่มีเรื่องราวที่เสร็จสมบูรณ์เลย';

  @override
  String get noStoriesYet => 'คุณยังไม่มีเรื่องราวใดๆ';

  @override
  String get untitled => 'ไม่มีชื่อ';

  @override
  String get draft => 'ร่าง';

  @override
  String get createNewStory => 'สร้างเรื่องราวใหม่';

  @override
  String get create => 'สร้าง';

  @override
  String get selectCover => 'เลือกปก';

  @override
  String get storyTitleLabel => 'ชื่อเรื่องราว';

  @override
  String get categoriesLabel => 'หมวดหมู่ (เลือกเพียง 1)';

  @override
  String get selectCategory => 'เลือกหมวดหมู่';

  @override
  String get selectCategorySingle => 'เลือกหมวดหมู่ (เพียง 1)';

  @override
  String get heroes => 'ฮีโร่';

  @override
  String get addCharacterName => 'เพิ่มชื่อตัวละคร';

  @override
  String get targetAudience => 'กลุ่มเป้าหมาย';

  @override
  String get adultLabel => 'ผู้ใหญ่ (18+)';

  @override
  String get descriptionIntro => 'คำอธิบาย / บทนำ';

  @override
  String get writeIntroWithAI => 'เขียนบทนำด้วย AI';

  @override
  String get summaryHint => 'เขียนคำนำหรือบทสรุปที่ดึงดูดผู้อ่าน...';

  @override
  String get addTagHint => 'เพิ่มแท็ก (กด Enter)';

  @override
  String get copyrights => 'ลิขสิทธิ์';

  @override
  String get copyrightType => 'ประเภทลิขสิทธิ์';

  @override
  String get allRightsReserved => 'สงวนลิขสิทธิ์';

  @override
  String get allRightsReservedDesc =>
      'ผู้เขียนเป็นเจ้าของสิทธิ์ทั้งหมดในงานนี้ ห้ามทำซ้ำส่วนหนึ่งส่วนใดโดยไม่ได้รับอนุญาต';

  @override
  String get publicDomain => 'โดเมนสาธารณะ';

  @override
  String get publicDomainDesc =>
      'งานนี้ไม่มีข้อจำกัดด้านลิขสิทธิ์ ใครๆ ก็สามารถใช้ แก้ไข และแจกจ่ายได้';

  @override
  String get creativeCommonsAttribution => 'ครีเอทีฟคอมมอนส์ (แสดงที่มา)';

  @override
  String get creativeCommonsAttributionDesc =>
      'คนอื่นๆ สามารถแบ่งปันและดัดแปลงงานนี้ได้ตราบใดที่พวกเขาให้เครดิตผู้เขียนอย่างเหมาะสม';

  @override
  String get creativeCommonsNonCommercial =>
      'ครีเอทีฟคอมมอนส์ (ไม่ใช่เชิงพาณิชย์)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'ผู้อื่นสามารถแบ่งปันและดัดแปลงงานนี้เพื่อวัตถุประสงค์ที่ไม่ใช่เชิงพาณิชย์เท่านั้นพร้อมเครดิต';

  @override
  String get copyrightAccept =>
      'ฉันได้อ่านกฎลิขสิทธิ์แล้ว และยอมรับว่าเรื่องราวของฉันเป็นต้นฉบับ';

  @override
  String get aiRequirementWarning =>
      'กรุณากรอกชื่อเรื่อง หมวดหมู่ และตัวละครอย่างน้อยหนึ่งตัวสำหรับ AI';

  @override
  String get aiGenerating => 'AI กำลังเขียนอินโทรเรื่อง... 🤖';

  @override
  String get introCreated => 'สร้างอินโทรแล้ว! ✨';

  @override
  String get aiNoResponse => 'AI ไม่สามารถตอบสนองได้';

  @override
  String get draftManagement => 'การจัดการร่าง';

  @override
  String get published => 'เผยแพร่แล้ว';

  @override
  String get completed => 'เสร็จสมบูรณ์';

  @override
  String get storyCompletedMsg =>
      'เรื่องราวจะถูกทำเครื่องหมายว่าเสร็จสมบูรณ์\nนี่แสดงว่าเรื่องราวจบลงแล้วและจะไม่มีตอนใหม่เกิดขึ้น\n\nเรื่องราวจะย้ายไปที่แท็บ \'เสร็จสมบูรณ์\'';

  @override
  String get storyContinuingMsg =>
      'เรื่องราวจะถูกทำเครื่องหมายว่ากำลังดำเนินการและย้ายไปที่แท็บ \'กำลังดำเนินการ\'';

  @override
  String get completeStoryQuestion => 'เรื่องราวที่สมบูรณ์?';

  @override
  String get continueStoryQuestion => 'เรื่องราวต่อ?';

  @override
  String get storyCompletedSuccess => 'เรื่องราวเสร็จสมบูรณ์! 🎉';

  @override
  String get storyReactivated => 'เปิดใช้งานเรื่องราวอีกครั้งแล้ว';

  @override
  String get editStoryDetails => 'แก้ไขรายละเอียดเรื่องราว';

  @override
  String get isStoryPaidQuestion => 'เรื่องนี้จะได้รับการชำระหรือไม่?';

  @override
  String get publishing => 'กำลังเผยแพร่...';

  @override
  String get storyPublishedSuccess => 'เผยแพร่เรื่องราวแล้ว!';

  @override
  String get chapterUpdated => 'อัปเดตบทแล้ว!';

  @override
  String get chapterAdded => 'เพิ่มบทแล้ว';

  @override
  String get wordCountBonus => '🌟 1,000+ คำ! คะแนนที่ได้รับ';

  @override
  String get chapterDeleted => 'ลบบทแล้ว';

  @override
  String get deleteStoryQuestion => 'ลบเรื่องราวใช่ไหม';

  @override
  String get deleteStoryWarning =>
      'การดำเนินการนี้ไม่สามารถยกเลิกได้\n\n- เรื่องราวจะถูกลบออกจากฐานข้อมูล\n- บททั้งหมดจะถูกลบ\n- มันจะถูกลบออกจากห้องสมุดของผู้อ่าน\n\nคุณแน่ใจเหรอ?';

  @override
  String get yesDelete => 'ใช่ ลบ';

  @override
  String get generalStats => 'สถิติทั่วไป';

  @override
  String get totalWords => 'รวมคำ';

  @override
  String get totalComments => 'ความคิดเห็นทั้งหมด';

  @override
  String get totalLikes => 'ยอดไลค์ทั้งหมด';

  @override
  String get readDuration => 'ระยะเวลาการอ่าน';

  @override
  String get chapterInteractionAnalysis => 'การวิเคราะห์ปฏิสัมพันธ์ของบท';

  @override
  String get mostRatedChapter => 'บทที่ได้รับการจัดอันดับมากที่สุด';

  @override
  String get mostCommentedChapter => 'บทที่มีคนแสดงความคิดเห็นมากที่สุด';

  @override
  String get scopeAnalysis => 'การวิเคราะห์ขอบเขต';

  @override
  String get longestChapter => 'บทที่ยาวที่สุด';

  @override
  String get shortestChapter => 'บทที่สั้นที่สุด';

  @override
  String get noData => 'ไม่มีข้อมูล';

  @override
  String get noChaptersAdded => 'ยังไม่มีการเพิ่มบท';

  @override
  String get scheduled => 'กำหนดเวลาแล้ว';

  @override
  String get publishToAddChapters => 'เผยแพร่เรื่องราวก่อนเพื่อเพิ่มบท';

  @override
  String get writeNewChapter => 'เขียนบทใหม่';

  @override
  String get untitledChapter => 'บทที่ไม่มีชื่อ';

  @override
  String get editorLoadError => 'เกิดข้อผิดพลาดในการโหลดตัวแก้ไข';

  @override
  String get chapterUpper => 'บทที่';

  @override
  String get aiWriterAssistant => '✨ ผู้ช่วยนักเขียน AI';

  @override
  String get continueStory => 'เรื่องราวต่อ';

  @override
  String get aiContinueDesc => 'วิเคราะห์บทก่อนหน้าและดำเนินการต่อ';

  @override
  String get createDraftScene => 'สร้างร่าง / ฉาก';

  @override
  String get aiDraftDesc => 'กำหนดหัวข้อและตัวละคร สร้างฉาก';

  @override
  String get fixGrammar => 'แก้ไขไวยากรณ์และการไหล';

  @override
  String get aiFixDesc => 'แก้ไขข้อความปัจจุบัน';

  @override
  String get sceneCreator => 'ผู้สร้างฉาก';

  @override
  String get sceneTopic => 'หัวข้อฉาก / กิจกรรม';

  @override
  String get sceneTopicHint => 'ตัวอย่าง: อาเหม็ดพบหีบเก่า...';

  @override
  String get sceneCharacters => 'ตัวละครในฉาก';

  @override
  String get sceneCharactersHint => 'ตัวอย่าง: อาเหม็ด, ไอเซ่...';

  @override
  String get aiReadingHistory => 'อ่านบทที่ผ่านมาและดำเนินการต่อ... 📖';

  @override
  String get storyContinued => 'เรื่องราวดำเนินต่อไป! ✨';

  @override
  String get turkish => 'ภาษาตุรกี';

  @override
  String get english => 'อังกฤษ';

  @override
  String get russian => 'ภาษารัสเซีย';

  @override
  String get german => 'เยอรมัน';

  @override
  String get french => 'ฝรั่งเศส';

  @override
  String get spanish => 'สเปน';

  @override
  String get italian => 'ภาษาอิตาลี';

  @override
  String get aiThinking => 'AI กำลังคิด... 🤖';

  @override
  String get added => 'เพิ่มแล้ว';

  @override
  String get aiResults => 'ผลลัพธ์เอไอ';

  @override
  String get publishingOptions => 'ตัวเลือกการเผยแพร่';

  @override
  String get publishNow => 'เผยแพร่ทันที';

  @override
  String get publishNowDesc => 'บทจะปรากฏให้เห็นทันที';

  @override
  String get schedulePublish => 'กำหนดการเผยแพร่';

  @override
  String get schedulePublishDesc => 'เลื่อนเพื่อเลือกวันที่และเวลา';

  @override
  String get selectDate => 'เลือกวันที่';

  @override
  String get deleteChapter => 'ลบบท';

  @override
  String get deleteChapterConfirm => 'คุณแน่ใจหรือไม่ว่าต้องการลบบทนี้?';

  @override
  String get draftSaved => 'บันทึกฉบับร่างแล้ว';

  @override
  String get editChapter => 'แก้ไขบท';

  @override
  String get newChapter => 'บทใหม่';

  @override
  String get chapterTitleLabel => 'ชื่อบท';

  @override
  String wordCount(int count) {
    return '$count คำพูด';
  }

  @override
  String get attention => 'ความสนใจ!';

  @override
  String get seederWarning =>
      'ซึ่งจะเพิ่มผู้ใช้ 50 รายและเรื่องราวหลายร้อยเรื่องลงในฐานข้อมูล ดำเนินการต่อ?';

  @override
  String get seederSuccess => 'สร้างข้อมูลทดสอบสำเร็จแล้ว!';

  @override
  String get fixingData => 'กำลังแก้ไขข้อมูล... กรุณารอสักครู่';

  @override
  String get dataFixed => 'แก้ไขข้อมูลเรียบร้อยแล้ว! คุณสามารถค้นหาได้เลย';

  @override
  String get logoUpdated => 'ปรับปรุงโลโก้แล้ว!';

  @override
  String get logoReset => 'รีเซ็ตเป็นโลโก้เริ่มต้น';

  @override
  String get paymentSuccess => 'การชำระเงินสำเร็จ';

  @override
  String get requestRejected => 'คำขอถูกปฏิเสธ';

  @override
  String get userVerified => 'ผู้ใช้ยืนยันแล้ว! ให้ติ๊กสีน้ำเงิน';

  @override
  String get featuredLimitError =>
      'คุณสามารถเพิ่มหนังสือเพื่อจัดแสดงได้เพียง 5 เล่มเท่านั้น';

  @override
  String get addedToFeatured => 'เพิ่มหนังสือเพื่อจัดแสดงแล้ว!';

  @override
  String get removedFromFeatured => 'หนังสือถูกลบออกจาก SHOWCASE!';

  @override
  String get addNewPackage => 'เพิ่มแพ็คเกจใหม่';

  @override
  String get editPackage => 'แก้ไขแพ็คเกจ';

  @override
  String get coinAmountHint => 'จำนวนเหรียญ (เช่น: 100)';

  @override
  String get priceHint => 'ราคา (TL) (เช่น: 39.99)';

  @override
  String get deleteConfirmation => 'ลบการยืนยัน';

  @override
  String get packageDeleteWarning => 'แพ็คเกจนี้จะถูกลบออกจากร้านค้า';

  @override
  String get adminPanel => 'แผงผู้ดูแลระบบ';

  @override
  String get dashboard => 'แดชบอร์ด';

  @override
  String get sales => 'การขาย';

  @override
  String get payments => 'การชำระเงิน';

  @override
  String get approvals => 'การอนุมัติ';

  @override
  String get store => 'ร้านค้า';

  @override
  String get showcase => 'ตู้โชว์';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get generalStatus => 'สถานะทั่วไป';

  @override
  String get totalRevenue => 'รายได้ทั้งหมด';

  @override
  String get totalExpense => 'ค่าใช้จ่ายทั้งหมด';

  @override
  String get netProfit => 'กำไรสุทธิ';

  @override
  String get totalSales => 'ยอดขายรวม';

  @override
  String get paidRequests => 'คำขอที่ต้องชำระเงิน';

  @override
  String get databaseTools => 'เครื่องมือฐานข้อมูล';

  @override
  String get createTestData => 'สร้างข้อมูลทดสอบ (50 ผู้ใช้)';

  @override
  String get fixData => 'แก้ไขข้อมูลที่มีอยู่ (เพิ่มคำหลัก)';

  @override
  String get searchNameOrEmail => 'ค้นหาชื่อหรืออีเมล';

  @override
  String get noRecordFound => 'ไม่พบบันทึก';

  @override
  String get noRequests => 'ไม่มีการอุทธรณ์';

  @override
  String get noPendingRequests => 'ไม่มีการอุทธรณ์ที่รอดำเนินการ';

  @override
  String get noEmail => 'ไม่มีอีเมล';

  @override
  String get noPackagesAdd => 'ไม่มีแพ็คเกจ เพิ่ม (+)';

  @override
  String get codexCoin => 'เหรียญโคเด็กซ์';

  @override
  String get searchBookTitle => 'ค้นหาชื่อหนังสือ...';

  @override
  String get bookNotFound => 'ไม่พบหนังสือ';

  @override
  String showcaseNumber(int number) {
    return 'หมายเลขตู้โชว์: $number';
  }

  @override
  String get addToShowcase => 'เพิ่มลงในตู้โชว์';

  @override
  String get full5of5 => 'เต็ม (5/5)';

  @override
  String get appearanceLogo => 'ลักษณะและโลโก้';

  @override
  String get currentLogo => 'โลโก้ปัจจุบัน';

  @override
  String get uploadLogo => 'อัพโหลดโลโก้';

  @override
  String get resetToDefault => 'รีเซ็ตเป็นค่าเริ่มต้น';

  @override
  String logoSize(int size) {
    return 'ขนาดโลโก้: ${size}px';
  }

  @override
  String get themeColors => 'สีของธีม';

  @override
  String get primaryColor => 'สีหลัก';

  @override
  String get backgroundColor => 'สีพื้นหลัง';

  @override
  String get pickColor => 'เลือกสี';

  @override
  String get editorsChoice => 'ตัวเลือกของบรรณาธิการ';

  @override
  String get readNow => 'อ่านตอนนี้';

  @override
  String get storiesOfTheDay => 'เรื่องราวของวัน 📅';

  @override
  String get completedStoriesSection => 'เรื่องราวที่เสร็จสมบูรณ์ ✅';

  @override
  String get codexPicks => 'เลือก CODEX ✨';

  @override
  String get immersiveStories => 'เรื่องราวอันน่าจดจำ 😮';

  @override
  String get codexOriginals => 'ต้นฉบับของโคเด็กซ์';

  @override
  String get popularTrend => 'ยอดนิยมและกำลังมาแรง';

  @override
  String get browseCategories => 'เรียกดูหมวดหมู่';

  @override
  String get homeTab => 'บ้าน';

  @override
  String get exploreTab => 'สำรวจ';

  @override
  String get writeTab => 'เขียน';

  @override
  String get libraryTab => 'ห้องสมุด';

  @override
  String get profileTab => 'โปรไฟล์';

  @override
  String get codexAiEnabled => 'เปิดใช้งาน CODEX AI แล้ว';

  @override
  String get aiRequirementTitle => '💡 ความต้องการของระบบ';

  @override
  String get aiRequirementBody =>
      'Codex AI เป็นระบบอัจฉริยะประสิทธิภาพสูงที่ช่วยให้สามารถโต้ตอบกับตัวละครในเนื้อเรื่องแบบเรียลไทม์ได้ เพื่อประสบการณ์ที่ดีที่สุด เราขอแนะนำข้อกำหนดต่อไปนี้:';

  @override
  String get aiWarningRisk =>
      '⚠️ คำเตือน: อุปกรณ์ที่ต่ำกว่าข้อกำหนดอาจพบความล่าช้าหรือขัดข้องที่ไม่คาดคิด';

  @override
  String get aiMinRam => '• RAM ขั้นต่ำ 4GB (แนะนำ 6GB+)';

  @override
  String get aiGpuRequired => '• GPU พร้อมรองรับ OpenCL';

  @override
  String get startAiChat => 'เริ่มการแชท AI';

  @override
  String get writersOfWeek => 'นักเขียนประจำสัปดาห์';

  @override
  String get mostActive => 'ใช้งานมากที่สุด';

  @override
  String get continueReading => 'อ่านต่อ';

  @override
  String get whereYouLeftOff => 'ที่คุณจากไป';

  @override
  String get noStories => 'ยังไม่มีเรื่องราว';

  @override
  String get writersFlow => 'กระแสของนักเขียน';

  @override
  String get storyDownloading => 'กำลังดาวน์โหลดเรื่องราว...';

  @override
  String get downloadComplete => 'ดาวน์โหลดเสร็จสมบูรณ์!';

  @override
  String get deleteConfirmationTitle => 'ลบเหรอ?';

  @override
  String get deleteConfirmationBody => 'เรื่องราวนี้จะถูกลบออกจากอุปกรณ์ของคุณ';

  @override
  String get downloadsDeleted => 'ดาวน์โหลดถูกลบ';

  @override
  String get addedToLibrary => 'เพิ่มลงในห้องสมุดแล้ว!';

  @override
  String get removedFromLibrary => 'ลบออกจากห้องสมุดแล้ว';

  @override
  String get offlineWarning => 'ไม่มีอินเทอร์เน็ตและไม่ดาวน์โหลดเรื่องราว';

  @override
  String get offlineSelectChapter => 'โหมดออฟไลน์: โปรดเลือกบท';

  @override
  String get noChapters => 'ยังไม่มีบท';

  @override
  String get chapter => 'บทที่';

  @override
  String get chapters => 'บท';

  @override
  String get chapterNotDownloaded => 'ไม่ได้ดาวน์โหลดบทนี้!';

  @override
  String get lockedChapter => 'บทที่ถูกล็อค';

  @override
  String get lockedContentWarning =>
      'นี่คือเนื้อหาต้นฉบับของ Codex คุณต้องปลดล็อคเพื่ออ่าน';

  @override
  String get unlock => 'ปลดล็อค';

  @override
  String get unlockCost => 'ราคา: 5 เหรียญ';

  @override
  String get chapterUnlockedEnjoy => 'ปลดล็อคบทแล้ว! สนุก.';

  @override
  String get insufficientCoins => 'เหรียญไม่เพียงพอ';

  @override
  String get insufficientCoinsBody => 'คุณมียอดเงินคงเหลือไม่เพียงพอ ไปร้าน?';

  @override
  String get goToStore => 'ไปที่ร้านค้า';

  @override
  String get tipSent => 'ส่งทิปแล้ว!';

  @override
  String get supportAuthor => 'สนับสนุนผู้เขียน';

  @override
  String get supportAuthorBody =>
      'หากคุณชอบเรื่องนี้ คุณสามารถส่ง Coins เพื่อสนับสนุนผู้เขียนได้';

  @override
  String get likes => 'ชอบ';

  @override
  String get comments => 'ความคิดเห็น';

  @override
  String get views => 'มุมมอง';

  @override
  String get readingTime => 'นาทีอ่าน';

  @override
  String get offlineMode => 'โหมดออฟไลน์';

  @override
  String get storyDownloadedOfflineMsg =>
      'เรื่องราวนี้ถูกดาวน์โหลดแล้ว คุณสามารถเริ่มอ่านได้';

  @override
  String get deleteOfflineData => 'ลบเรื่องราว (ข้อมูลออฟไลน์)';

  @override
  String get noInternetOrStoryNotFound => 'ไม่พบอินเทอร์เน็ตหรือเรื่องราว';

  @override
  String get author => 'ผู้เขียน';

  @override
  String get noSummary => 'ไม่มีบทสรุป.';

  @override
  String get summary => 'สรุป';

  @override
  String get characters => 'วีรบุรุษ';

  @override
  String get adultWarning => 'ผู้ใหญ่ (18+)';

  @override
  String get general => 'ทั่วไป';

  @override
  String get copyrightUnknown => 'ไม่ทราบลิขสิทธิ์';

  @override
  String get startReading => 'เริ่มอ่าน';

  @override
  String get youMayAlsoLike => 'คุณอาจจะชอบ';

  @override
  String get cost5Coins => 'ราคา: 5 เหรียญ';

  @override
  String get chapterUnlockedMsg => 'ปลดล็อคบทแล้ว! สนุก.';

  @override
  String get tipSentMsg => 'ส่งทิปแล้ว!';

  @override
  String get downloadCompleteMsg => 'ดาวน์โหลดเสร็จสมบูรณ์!';

  @override
  String get insufficientBalance => 'ยอดคงเหลือไม่เพียงพอ';

  @override
  String get tipSentSuccess => 'ส่งทิปแล้ว! 🎉';

  @override
  String get chapterLockedTitle => 'บทถูกล็อค';

  @override
  String get chapterLockedDesc =>
      'คุณต้องปลดล็อคบทต้นฉบับของ Codex นี้จึงจะอ่านได้';

  @override
  String get unlockWith5Coins => 'ปลดล็อคด้วย 5 เหรียญ';

  @override
  String get addInlineComment => 'เพิ่มความคิดเห็นแบบอินไลน์';

  @override
  String get commentedText => 'ข้อความแสดงความคิดเห็น:';

  @override
  String get yourComment => 'ความคิดเห็นของคุณ:';

  @override
  String get writeYourOpinion => 'เขียนความคิดเห็นของคุณ...';

  @override
  String get saveComment => 'บันทึกความคิดเห็น';

  @override
  String get inlineCommentSaved => 'บันทึกความคิดเห็นแบบอินไลน์แล้ว!';

  @override
  String get chapterComments => 'ความคิดเห็นของบท';

  @override
  String get inlineComments => 'ความคิดเห็นแบบอินไลน์';

  @override
  String get beFirstToComment => 'เป็นคนแรกที่แสดงความคิดเห็น!';

  @override
  String get noInlineComments =>
      'ยังไม่มีความคิดเห็นแบบอินไลน์ เลือกข้อความเพื่อเพิ่ม!';

  @override
  String get writeChapterComment => 'เขียนความคิดเห็นของคุณ...';

  @override
  String get commentSent => 'ส่งความคิดเห็นแล้ว!';

  @override
  String get appearanceSettings => 'การตั้งค่าลักษณะที่ปรากฏ';

  @override
  String get theme => 'ธีม';

  @override
  String get dayTheme => 'วัน';

  @override
  String get sepiaTheme => 'ซีเปีย';

  @override
  String get nightTheme => 'กลางคืน';

  @override
  String get fontSize => 'ขนาดตัวอักษร';

  @override
  String get fontType => 'ประเภทแบบอักษร';

  @override
  String get defaultFont => 'ค่าเริ่มต้น';

  @override
  String get serifFont => 'เซริฟ';

  @override
  String get monospaceFont => 'โมโนสเปซ';

  @override
  String get supportWriterTitle => 'นักเขียนสนับสนุน 🎁';

  @override
  String get supportWriterDesc => 'ส่งเหรียญขอบคุณผู้เขียน';

  @override
  String get editProfile => 'แก้ไขโปรไฟล์';

  @override
  String get setProfilePic => 'ตั้งค่ารูปภาพโปรไฟล์';

  @override
  String get setCoverPic => 'ตั้งภาพปก';

  @override
  String get usernameError =>
      'ชื่อผู้ใช้ต้องมีอย่างน้อย 4 ตัวอักษรและไม่เว้นวรรค';

  @override
  String get basicInfo => 'ข้อมูลพื้นฐาน';

  @override
  String get displayName => 'ชื่อที่แสดง';

  @override
  String get usernameLabel => 'ชื่อผู้ใช้';

  @override
  String get bioLabel => 'ไบโอ';

  @override
  String get details => 'รายละเอียด';

  @override
  String get location => 'ที่ตั้ง';

  @override
  String get birthDateLabel => 'วันเกิด (วว-ดด-ปปปป)';

  @override
  String get writingStyle => 'สไตล์การเขียน';

  @override
  String get website => 'เว็บไซต์';

  @override
  String get favGenre => 'ประเภทที่ชื่นชอบ';

  @override
  String get updateFullStory => 'อัปเดตเรื่องราวทั้งหมด';

  @override
  String get updated => 'อัปเดต!';

  @override
  String get writerWallet => 'กระเป๋าเงินนักเขียน 💰';

  @override
  String get pleaseLogin => 'กรุณาเข้าสู่ระบบ.';

  @override
  String get walletNotFound => 'ไม่พบข้อมูลกระเป๋าเงิน';

  @override
  String get activateWallet => 'เปิดใช้งานกระเป๋าเงิน';

  @override
  String get totalEarnings => 'รายได้รวม';

  @override
  String get earned => 'ได้รับ';

  @override
  String get commission => 'ค่าคอมมิชชัน';

  @override
  String get net => 'สุทธิ';

  @override
  String get withdrawMoney => 'ถอนเงิน';

  @override
  String get lastTransactions => 'การทำธุรกรรมครั้งล่าสุด';

  @override
  String get noTransactions => 'ยังไม่มีการทำธุรกรรม';

  @override
  String get boughtChapter => 'ซื้อบท';

  @override
  String get withdrawalRequest => 'คำขอถอนเงิน';

  @override
  String withdrawableAmount(double amount) {
    return 'ถอนได้: $amount ₺';
  }

  @override
  String get fullName => 'ชื่อเต็ม';

  @override
  String get iban => 'ไอแบน';

  @override
  String get amountTL => 'จำนวนเงิน (TL)';

  @override
  String get submitRequest => 'ส่งคำขอ';

  @override
  String get requestReceived => 'ได้รับคำขอถอนเงินแล้ว!';

  @override
  String get newFollower => 'ผู้ติดตามใหม่ 🎉';

  @override
  String get startedFollowingYou => 'เริ่มติดตามคุณ!';

  @override
  String get unfollow => 'เลิกติดตาม';

  @override
  String get follow => 'ติดตาม';

  @override
  String get weeklyRank => 'อันดับรายสัปดาห์';

  @override
  String youAreRanked(int rank) {
    return 'คุณได้รับการจัดอันดับ #$rank';
  }

  @override
  String get readingStats => 'การอ่านสถิติ';

  @override
  String get words => 'คำพูด';

  @override
  String get books => 'หนังสือ';

  @override
  String get points => 'คะแนน';

  @override
  String get streak => 'สตรีค';

  @override
  String get badgeCollection => 'คอลเลกชันป้าย';

  @override
  String get favGenres => 'ประเภทที่ชื่นชอบ';

  @override
  String get viewTable => 'ดูตาราง';

  @override
  String get stories => 'เรื่องราว';

  @override
  String get boards => 'บอร์ด';

  @override
  String get achievements => 'ความสำเร็จ';

  @override
  String get about => 'เกี่ยวกับ';

  @override
  String get addNewPhoto => 'เพิ่มรูปภาพใหม่';

  @override
  String get uploading => 'กำลังอัปโหลด...';

  @override
  String get boardEmpty => 'กระดานว่างเปล่า';

  @override
  String get sharePhoto => 'แบ่งปันภาพถ่าย';

  @override
  String get writeDescription => 'เขียนคำอธิบาย...';

  @override
  String get fastUploadStarted => 'เริ่มการอัปโหลดอย่างรวดเร็ว...';

  @override
  String get success => 'สำเร็จ!';

  @override
  String get deletePhotoWarning => 'รูปภาพนี้จะถูกลบออกจากบอร์ดของคุณอย่างถาวร';

  @override
  String get photoDeleted => 'ลบรูปภาพแล้ว';

  @override
  String get wordHunter => 'นักล่าคำ';

  @override
  String get chapterBeast => 'บทที่สัตว์ร้าย';

  @override
  String get masterWriter => 'นักเขียนระดับปรมาจารย์';

  @override
  String get wordWizard => 'ตัวช่วยสร้างคำ';

  @override
  String get commentator => 'ผู้วิจารณ์';

  @override
  String get critic => 'นักวิจารณ์';

  @override
  String get phenomenon => 'ปรากฏการณ์';

  @override
  String get explorer => 'นักสำรวจ';

  @override
  String get streakCatcher => 'ตัวจับสตรีค';

  @override
  String get librarian => 'บรรณารักษ์';

  @override
  String noStoriesInCat(String category) {
    return 'ไม่มีเรื่องราวใน \'$category\'';
  }

  @override
  String get messages => 'ข้อความ';

  @override
  String get noMessagesYet => 'ยังไม่มีข้อความ';

  @override
  String get searchUser => 'ค้นหาผู้ใช้...';

  @override
  String get userNotFound => 'ไม่พบผู้ใช้';

  @override
  String get noChatHistory => 'ไม่มีประวัติ กล่าวสวัสดี! 😢';

  @override
  String get photoMessage => '📷 ภาพถ่าย';

  @override
  String get writeMessage => 'เขียนข้อความ...';

  @override
  String get rooms => 'ห้องพัก';

  @override
  String get pinnedMessages => 'ข้อความที่ปักหมุด';

  @override
  String slowModeHint(int count) {
    return 'โหมดช้าทำงานอยู่ (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'ข้อความใน $roomName...';
  }

  @override
  String get searchMessagesHint => 'ค้นหาในข้อความ...';

  @override
  String get channelType => 'ประเภทช่อง';

  @override
  String get generalChannel => 'ทั่วไป (ใครๆ ก็โพสได้)';

  @override
  String get announcementChannel => 'ช่องทางการประกาศ';

  @override
  String get onlyAdminsCanPost => 'เฉพาะผู้ดูแลระบบเท่านั้นที่สามารถโพสต์ได้';

  @override
  String get channelName => 'ชื่อช่อง';

  @override
  String get readingBuddy => 'กำลังอ่านเพื่อน.';

  @override
  String get matchModeClosed => 'โหมดการแข่งขันปิดแล้ว';

  @override
  String get matchModeDesc =>
      'เปิดใช้งานระบบจับคู่เพื่อพบปะผู้คนที่อ่านหนังสือเล่มเดียวกันกับคุณ\n\nภาพถ่ายและความสนใจของคุณจะทำหน้าที่เป็นบัตรของคุณ';

  @override
  String get startMatching => 'เริ่มการจับคู่';

  @override
  String get whoAreYouLookingFor => 'คุณกำลังมองหาใคร?';

  @override
  String get everyone => 'ทุกคน';

  @override
  String get matchFound => '🔥 พบการแข่งขันแล้ว!';

  @override
  String matchedWith(String name) {
    return 'คุณตรงกับ $name!';
  }

  @override
  String get startChattingDesc => 'คุณสามารถเริ่มแชทได้ในหน้าจอข้อความ';

  @override
  String get keepSwiping => 'ปัดต่อไป';

  @override
  String get writeMessageBtn => 'เขียนข้อความ';

  @override
  String get noOneLeft => 'ไม่มีการแข่งขันเหลืออยู่ในขณะนี้';

  @override
  String noOneInCat(String category) {
    return 'ไม่พบใครใน $category';
  }

  @override
  String get resetHistoryRetry => 'รีเซ็ตประวัติและลองอีกครั้ง';

  @override
  String get sameBookReason => 'กำลังอ่านหนังสือเล่มเดียวกัน 📖';

  @override
  String get commonInterestsReason => 'ความสนใจร่วมกัน 🎭';

  @override
  String get discoverNewReason => 'ค้นพบคนใหม่ 😏';

  @override
  String get myLibrary => 'ห้องสมุดของฉัน';

  @override
  String get downloads => 'ดาวน์โหลด';

  @override
  String get libraryEmpty => 'ห้องสมุดว่างเปล่า\nเพิ่มเรื่องราวจาก Explore!';

  @override
  String get downloadsEmpty =>
      'ไม่มีการดาวน์โหลด\nคุณสามารถดาวน์โหลดได้จากรายละเอียดเรื่องราว';

  @override
  String get deletingAllNotifications => 'กำลังลบการแจ้งเตือนทั้งหมด...';

  @override
  String get noNotificationsToDelete => 'ไม่มีการแจ้งเตือนให้ลบ';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'ลบการแจ้งเตือน $count แล้ว';
  }

  @override
  String deleteError(String error) {
    return 'เกิดข้อผิดพลาดในการลบ: $error';
  }

  @override
  String get notifications => 'การแจ้งเตือน';

  @override
  String get deleteAllConfirm => 'ลบทั้งหมด';

  @override
  String get deleteAllWarning => 'การแจ้งเตือนทั้งหมดจะถูกลบ คุณแน่ใจเหรอ?';

  @override
  String get profileInfoMissing =>
      'ข้อมูลโปรไฟล์หายไป ข้อผิดพลาดในการลงทะเบียนการแจ้งเตือน';

  @override
  String get noNotifications => 'ยังไม่มีการแจ้งเตือน';

  @override
  String get newChapterPrefix => 'บทใหม่:';

  @override
  String get newInlineCommentTitle => 'ความคิดเห็นแบบอินไลน์ใหม่ 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name แสดงความคิดเห็นเกี่ยวกับการเลือกของคุณ';
  }

  @override
  String get deleteAccountWarning =>
      'หากคุณเข้าสู่ระบบภายใน 30 วัน คุณสามารถกู้คืนบัญชีของคุณได้\nหลังจากผ่านไป 30 วัน ข้อมูลทั้งหมดจะถูกลบอย่างถาวร';

  @override
  String get continueBtn => 'ดำเนินการต่อ';

  @override
  String get securityCheck => 'การตรวจสอบความปลอดภัย';

  @override
  String get enterPasswordConfirm => 'กรุณากรอกรหัสผ่านเพื่อยืนยัน';

  @override
  String get verificationRequest => 'คำขอการยืนยัน';

  @override
  String get verificationRequestDesc =>
      'คุณยืนยันว่าบัญชีของคุณเป็นต้นฉบับและโดดเด่นหรือไม่?\n\nคำขอจะถูกสร้างขึ้นในแผงผู้ดูแลระบบ';

  @override
  String get submitApplication => 'ส่งใบสมัคร';

  @override
  String get applicationSent => 'ส่งใบสมัครเรียบร้อยแล้ว!';

  @override
  String get verifiedAccount => 'บัญชีที่ได้รับการยืนยันแล้ว';

  @override
  String get applicationUnderReview => 'ใบสมัครอยู่ระหว่างการพิจารณา';

  @override
  String get requestVerification => 'ขอการยืนยัน';

  @override
  String get account => 'บัญชี';

  @override
  String get logout => 'ออกจากระบบ';

  @override
  String get codexStore => 'ร้านโคเด็กซ์ 💎';

  @override
  String get webPaymentNotSupported => 'ไม่รองรับการชำระเงินทางเว็บ';

  @override
  String get useMobileForCoins =>
      'โปรดใช้แอพมือถือของเราเพื่อซื้อเหรียญหรือดูโฆษณา';

  @override
  String get paymentFailed => 'การชำระเงินล้มเหลว';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'สำเร็จ! $amount โหลดเหรียญแล้ว';
  }

  @override
  String get freeCoin => 'เหรียญฟรี';

  @override
  String get watchAdEarnCoin => 'ดูโฆษณา รับ 1 เหรียญ!';

  @override
  String get watch => 'ดู';

  @override
  String get googlePlayPackages => 'แพ็คเกจ Google Play';

  @override
  String get appStorePackages => 'แพ็คเกจ App Store';

  @override
  String get productNotFound => 'ไม่พบสินค้า.';

  @override
  String get storeConnectionFailed => 'การเชื่อมต่อร้านค้าล้มเหลว';

  @override
  String get leaderboard => 'ลีดเดอร์บอร์ด 🏆';

  @override
  String get metricWord => 'คำพูด';

  @override
  String get metricRating => 'เรตติ้ง';

  @override
  String get metricFollower => 'ผู้ติดตาม';

  @override
  String shareImageText(String url) {
    return 'ลองดูสิ่งนี้บนแอป Codex: $url';
  }

  @override
  String get ended => 'สิ้นสุดแล้ว';

  @override
  String get continueReadingBtn => 'อ่านต่อ';

  @override
  String get newMatchGreeting => 'มันเป็นการแข่งขัน! กล่าวสวัสดี 😏';

  @override
  String get ongoing => 'กำลังดำเนินการอยู่';

  @override
  String get newStory => 'เรื่องใหม่';

  @override
  String get categorySelectLabel => 'การเลือกหมวดหมู่';

  @override
  String get youngAdult => 'คนหนุ่มสาว';

  @override
  String get newAdult => 'ผู้ใหญ่คนใหม่';

  @override
  String get adult => 'ผู้ใหญ่';

  @override
  String get createStoryTitle => 'สร้างเรื่องราว';

  @override
  String get createButton => 'สร้าง';

  @override
  String get coverSelect => 'เลือกปก';

  @override
  String get pickCategory => 'เลือกหมวดหมู่';

  @override
  String get addCharacterLabel => 'เพิ่มตัวละคร';

  @override
  String get targetAudienceLabel => 'กลุ่มเป้าหมาย';

  @override
  String get descriptionIntroLabel => 'บทนำ / คำอธิบาย';

  @override
  String get aiIntroButton => 'เขียนบทนำด้วย AI';

  @override
  String get introHint => 'แนะนำเรื่องราวของคุณสั้นๆ...';

  @override
  String get addTagLabel => 'เพิ่มแท็ก';

  @override
  String get copyrightsLabel => 'ลิขสิทธิ์';

  @override
  String get copyrightTypeLabel => 'ประเภทลิขสิทธิ์';

  @override
  String get copyrightAcceptLabel => 'ฉันยอมรับลิขสิทธิ์และกฎเกณฑ์';

  @override
  String get searchHint => 'ค้นหาหนังสือ หัวข้อ หรือแท็ก...';

  @override
  String categorySearchHint(String categoryName) {
    return 'ค้นหาใน $categoryName...';
  }

  @override
  String get works => 'ได้ผล';

  @override
  String get woman => 'ผู้หญิง';

  @override
  String get man => 'ผู้ชาย';

  @override
  String get startChatting => 'เริ่มแชท';

  @override
  String get matchScreenTitle => 'หน้าจอการแข่งขัน';

  @override
  String get filter => 'ตัวกรอง';

  @override
  String get noMatchesLeft => 'ไม่มีการแข่งขันเหลือ';

  @override
  String noMatchesFilter(String gender) {
    return 'ไม่มีการแข่งขันใน $gender';
  }

  @override
  String get resetHistory => 'รีเซ็ตประวัติ';

  @override
  String get notSpecified => 'ไม่ระบุ';

  @override
  String get catAction => 'การดำเนินการ';

  @override
  String get catSciFi => 'ไซไฟ';

  @override
  String get catDystopia => 'ดิสโทเปีย';

  @override
  String get catFantasy => 'แฟนตาซี';

  @override
  String get catTeen => 'นิยายวัยรุ่น';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'ระทึกขวัญ';

  @override
  String get catMystery => 'ความลึกลับ';

  @override
  String get catHorror => 'สยองขวัญ';

  @override
  String get catWerewolf => 'มนุษย์หมาป่า';

  @override
  String get catNonFiction => 'ไม่ใช่นิยาย';

  @override
  String get catHumor => 'อารมณ์ขัน';

  @override
  String get catParanormal => 'อาถรรพณ์';

  @override
  String get catRomance => 'โรแมนติก';

  @override
  String get catSpiritual => 'จิตวิญญาณ';

  @override
  String get catPoetry => 'บทกวี';

  @override
  String get catHistorical => 'นิยายอิงประวัติศาสตร์';

  @override
  String get catVampire => 'แวมไพร์';

  @override
  String get catLiterary => 'วรรณกรรม';

  @override
  String get catFanfic => 'แฟนฟิค';

  @override
  String get catDrama => 'ดราม่า';

  @override
  String get catFuturistic => 'แห่งอนาคต';

  @override
  String get catClassics => 'คลาสสิค';

  @override
  String get catBiography => 'ชีวประวัติ';

  @override
  String get catPhilosophy => 'ปรัชญา';

  @override
  String get catNovella => 'โนเวลลา';

  @override
  String get cantStopReading => 'หยุดอ่านไม่ได้';

  @override
  String get home => 'บ้าน';

  @override
  String get explore => 'สำรวจ';

  @override
  String get write => 'เขียน';

  @override
  String get library => 'ห้องสมุด';

  @override
  String get profile => 'โปรไฟล์';

  @override
  String get writersOfTheWeek => 'นักเขียนประจำสัปดาห์';

  @override
  String get downloaded => 'ดาวน์โหลดแล้ว';

  @override
  String get emptyLibrary => 'ห้องสมุดว่างเปล่า เพิ่มเรื่องราวใหม่จาก Explore';

  @override
  String get emptyDownloads => 'ยังไม่มีการดาวน์โหลดเรื่องราว';

  @override
  String get sendTip => 'ส่งทิป';

  @override
  String get profileTitle => 'โปรไฟล์';

  @override
  String get followers => 'ผู้ติดตาม';

  @override
  String get following => 'กำลังติดตาม';

  @override
  String get readingLists => 'คอลเลกชัน';

  @override
  String get aboutMe => 'เกี่ยวกับฉัน';

  @override
  String get joined => 'เข้าร่วม';

  @override
  String get logOut => 'ออกจากระบบ';

  @override
  String get deleteAccount => 'ลบบัญชี';

  @override
  String get noWorksYet => 'ยังไม่มีผลงานมาแบ่งปัน';

  @override
  String get noReadingLists => 'ยังไม่มีการสร้างรายการเรื่องรออ่าน';

  @override
  String get editProfileTitle => 'แก้ไขโปรไฟล์';

  @override
  String get changeProfilePhoto => 'เปลี่ยนรูปโปรไฟล์';

  @override
  String get changeCoverPhoto => 'เปลี่ยนภาพปก';

  @override
  String get enterUsername => 'กรอกชื่อผู้ใช้';

  @override
  String get bioHint => 'อธิบายตัวเองสั้นๆ...';

  @override
  String get websiteHint => 'ลิงค์เว็บไซต์หรือโซเชียลมีเดีย';

  @override
  String get locationHint => 'เมือง, ประเทศ';

  @override
  String get saveChanges => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get profileUpdated => 'อัปเดตโปรไฟล์สำเร็จแล้ว!';

  @override
  String get uploadingImage => 'กำลังอัพโหลดภาพ...';

  @override
  String get imageUploadError => 'เกิดข้อผิดพลาดในการอัปโหลดรูปภาพ';

  @override
  String get enterValidUrl => 'โปรดป้อน URL ที่ถูกต้อง';

  @override
  String get createdBoards => 'บอร์ดที่สร้างขึ้น';

  @override
  String get earnedBadges => 'ป้ายที่ได้รับ';

  @override
  String get totalPoints => 'คะแนนรวม';

  @override
  String get userBio => 'ประวัติผู้ใช้';

  @override
  String get noBadgesYet => 'ยังไม่ได้รับป้ายสถานะ';

  @override
  String get supportButton => 'สนับสนุน';

  @override
  String get sendGift => 'ส่งของขวัญ';

  @override
  String get gift => 'ของขวัญ';

  @override
  String get supportConfirmTitle => 'สนับสนุนนักเขียน';

  @override
  String get supportConfirmMsg =>
      'คุณต้องการส่งเหรียญเพื่อสนับสนุนเรื่องราวนี้หรือไม่?';

  @override
  String get giftSentThanks => 'ขอบคุณสำหรับการสนับสนุนของคุณ! 🎁';

  @override
  String get onlineStatus => 'ออนไลน์';

  @override
  String get offlineStatus => 'ออฟไลน์';

  @override
  String get typingStatus => 'กำลังพิมพ์...';

  @override
  String lastSeen(String time) {
    return 'เห็นครั้งสุดท้าย: $time';
  }

  @override
  String get typeSomething => 'พิมพ์อะไรบางอย่าง...';

  @override
  String get deleteChatTitle => 'ลบแชท';

  @override
  String get deleteChatConfirm => 'การแชทนี้จะถูกลบอย่างถาวร คุณแน่ใจเหรอ?';

  @override
  String get blockUserTitle => 'บล็อกผู้ใช้';

  @override
  String get blockUserConfirm => 'คุณแน่ใจหรือไม่ว่าต้องการบล็อกผู้ใช้รายนี้';

  @override
  String get muteNotifications => 'ปิดเสียงการแจ้งเตือน';

  @override
  String get unmuteNotifications => 'เปิดเสียงการแจ้งเตือน';

  @override
  String get yesterday => 'เมื่อวาน';

  @override
  String get audioMessage => 'ข้อความเสียง';

  @override
  String get videoMessage => 'วิดีโอ';

  @override
  String get fileMessage => 'ไฟล์';

  @override
  String get markAllRead => 'ทำเครื่องหมายทั้งหมดว่าอ่านแล้ว';

  @override
  String get clearAll => 'ล้างทั้งหมด';

  @override
  String get notificationSettings => 'การตั้งค่าการแจ้งเตือน';

  @override
  String newFollowerNotif(String name) {
    return '$name เริ่มติดตามคุณ';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name ชอบเรื่องราวของคุณ: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name แสดงความคิดเห็นเกี่ยวกับเรื่องราวของคุณ';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'บทใหม่';
  }

  @override
  String get systemMessage => 'ข้อความระบบ';

  @override
  String get earlier => 'ก่อนหน้านี้';

  @override
  String get newNotif => 'ใหม่';

  @override
  String get monthlyRank => 'อันดับรายเดือน';

  @override
  String get allTimeRank => 'ตลอดเวลา';

  @override
  String get topWriters => 'นักเขียนยอดนิยม';

  @override
  String get topReaders => 'ผู้อ่านยอดนิยม';

  @override
  String get rankColumn => 'อันดับ';

  @override
  String get scoreColumn => 'คะแนน';

  @override
  String get userColumn => 'ผู้ใช้';

  @override
  String get retention => 'การเก็บรักษา';

  @override
  String get audience => 'ผู้ชม';

  @override
  String get avgReadingTime => 'เฉลี่ย เวลาอ่านหนังสือ';

  @override
  String get readerRetention => 'การรักษาผู้อ่าน';

  @override
  String get ageGroups => 'กลุ่มอายุ';

  @override
  String get dailyReadsTitle => 'การอ่านรายวัน (14 วันที่ผ่านมา)';

  @override
  String get noDailyData => 'ยังไม่มีข้อมูลรายวัน';

  @override
  String get dailyDataDesc => 'คุณจะเห็นกราฟตามวันที่ที่นี่เมื่อเริ่มอ่าน';

  @override
  String get noReadingData => 'ยังไม่มีข้อมูลการอ่าน';

  @override
  String get readingDataDesc => 'กราฟจะปรากฏเมื่อผู้อ่านอ่านบทต่างๆ';

  @override
  String get realReadingStats => 'สถิติการอ่านจริงตามบท';

  @override
  String get noAudienceData => 'ข้อมูลผู้ชมไม่เพียงพอ';

  @override
  String get audienceDataDesc => 'ข้อมูลจะปรากฏเมื่อจำนวนผู้ชมเพิ่มขึ้น';

  @override
  String get writerSubscription => 'การสมัครสมาชิกนักเขียน';

  @override
  String get subscribe => 'สมัครสมาชิก';

  @override
  String get subscribed => 'สมัครสมาชิกแล้ว';

  @override
  String subscriptionInfo(int amount) {
    return 'สมัครสมาชิก: $amount เหรียญ / เดือน';
  }

  @override
  String get subscribeConfirm => 'คุณต้องการที่จะสมัครสมาชิก?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'สนับสนุนผู้เขียน $name โดยสมัครสมาชิกรายเดือน\n\nราคา: $name เหรียญ';
  }

  @override
  String get insufficientCoinsSub => 'ยอดคงเหลือไม่เพียงพอ ไปร้าน?';

  @override
  String get subscriptionSuccess => 'สมัครสมาชิกสำเร็จแล้ว!';

  @override
  String get subscriptionRevenue => 'ได้รับประโยชน์จากความได้เปรียบด้านรายได้';

  @override
  String get shareQuote => 'แบ่งปันใบเสนอราคา';

  @override
  String get shareAsImage => 'แบ่งปันเป็นรูปภาพ';

  @override
  String get shareOnInstagram => 'แบ่งปัน';

  @override
  String quoteFromStory(String storyTitle) {
    return 'คำคมจาก $storyTitle...';
  }

  @override
  String get codexOriginal => 'โคเด็กซ์ของแท้';

  @override
  String get subscriptionApply => 'การสมัครผู้เขียนสมาชิก';

  @override
  String get subscriptionActive => 'สมัครสมาชิกใช้งานอยู่';

  @override
  String get subscriptionPending => 'การสมัครสมัครสมาชิกที่รอดำเนินการ';

  @override
  String get subscriptionDialogTitle => 'การสมัครสมัครสมาชิก';

  @override
  String get subscriptionRequirementMsg =>
      'หากต้องการสร้างรายได้และการสมัครรับข้อมูลแบบเปิด คุณต้องมีคุณสมบัติดังนี้:';

  @override
  String get subscriptionRequirement1 => 'จัดพิมพ์หนังสืออย่างน้อย 1 เล่ม';

  @override
  String get subscriptionRequirement2 => 'อ่านทั้งหมด 10,000 ครั้ง';

  @override
  String get verificationRequirement3 => 'ผู้ติดตาม 1,000 คน';

  @override
  String get verificationRequirementMsg =>
      'สำหรับ Verified Badge (เครื่องหมายสีน้ำเงิน) คุณต้องมีคุณสมบัติดังนี้:';

  @override
  String get verificationApply => 'ใบสมัครยืนยันบัญชี';

  @override
  String get verificationPending => 'ใบสมัครการยืนยันอยู่ระหว่างดำเนินการ';

  @override
  String get verificationActive => 'บัญชีที่ตรวจสอบแล้ว';

  @override
  String get sendApplication => 'ส่งใบสมัคร';

  @override
  String get cleanupFeatured => 'การล้างรายการที่ไม่ถูกต้อง';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'ล้าง $count รายการที่ไม่ถูกต้องแล้ว';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'สมัครสมาชิก $name!';
  }

  @override
  String get subscribeBenefit => 'เข้าถึงเนื้อหาพิเศษและสนับสนุนผู้เขียนของคุณ';

  @override
  String get startSubscription => 'เริ่มสมัครสมาชิก';

  @override
  String get searchPlaceholder => 'ค้นหาหนังสือหรือผู้แต่ง...';

  @override
  String get noResultsFound => 'ไม่พบผลลัพธ์';

  @override
  String get offlineSyncError => 'การซิงค์ข้อมูลออฟไลน์ล้มเหลว';

  @override
  String get minWithdrawLimit => 'วงเงินถอนขั้นต่ำ';

  @override
  String get minWithdrawLimitShort => 'นาที ถอนออก';

  @override
  String get insufficientLimit => 'ขีดจำกัดไม่เพียงพอ';

  @override
  String get giftAndSales => 'ของขวัญและการขายบท';

  @override
  String get subscriptionEarnings => 'รายได้จากการสมัครสมาชิก';

  @override
  String get grossEarnings => 'รายได้รวม:';

  @override
  String get deductionRate => 'อัตราการหักเงิน:';

  @override
  String get netEarnings => 'กำไรสุทธิ:';

  @override
  String get subscriptionIncome => 'รายได้จากการสมัครสมาชิก';

  @override
  String get chapterSaleIncome => 'บทที่ รายได้จากการขาย';

  @override
  String get unknownReader => 'ผู้อ่านที่ไม่รู้จัก';

  @override
  String get globalPaymentInfo => 'รหัส Swift / Payoneer / Wallet';

  @override
  String get sponsoredAd => 'โฆษณาที่ได้รับการสนับสนุน';

  @override
  String get adDescription => 'ลบโฆษณาโดยรับ Premium!';

  @override
  String get lookNow => 'ตรวจสอบตอนนี้';

  @override
  String crossedPathMsg(String roadName) {
    return 'คุณข้ามเส้นทางที่ $roadName';
  }

  @override
  String get reportUser => 'รายงานผู้ใช้';

  @override
  String get reportReasonDesc => 'กรุณาระบุเหตุผลของคุณ:';

  @override
  String get reason => 'เหตุผล...';

  @override
  String get userUnblocked => 'ผู้ใช้เลิกบล็อกแล้ว';

  @override
  String get youBlockedThisUser =>
      'คุณบล็อกผู้ใช้รายนี้ ไม่สามารถส่งข้อความได้';

  @override
  String get editMessage => 'แก้ไข';

  @override
  String get deleteMessage => 'ลบข้อความ';

  @override
  String get replyMessage => 'ตอบกลับ';

  @override
  String get messageDeleted => 'ข้อความนี้ถูกลบแล้ว';

  @override
  String get messageEdited => '(แก้ไข)';

  @override
  String get you => 'คุณ';

  @override
  String get privacyPolicyTitle => 'นโยบายความเป็นส่วนตัว';

  @override
  String get termsOfUseTitle => 'เงื่อนไขการใช้งาน';

  @override
  String get privacyPolicyContent =>
      'นโยบายความเป็นส่วนตัวและการคุ้มครองข้อมูล\nอัปเดตล่าสุด: 27 ธันวาคม 2025\n\n1. บทนำ\nCodex (\"แอปพลิเคชัน\", \"เรา\") มุ่งมั่นที่จะปกป้องความเป็นส่วนตัวของผู้ใช้ของเรา (\"ผู้ใช้\", \"คุณ\") นโยบายความเป็นส่วนตัวนี้อธิบายรายละเอียดวิธีการรวบรวม ประมวลผล จัดเก็บ และแบ่งปันข้อมูลส่วนบุคคลของคุณเมื่อคุณใช้แอปพลิเคชันมือถือของเรา\n\n2. ข้อมูลที่เก็บรวบรวม\nเพื่อให้บริการและปรับปรุงบริการของเรา เรารวบรวมข้อมูลประเภทต่อไปนี้:\n\nก. ข้อมูลที่คุณให้:\n• ข้อมูลบัญชี: ที่อยู่อีเมล ชื่อผู้ใช้ รหัสผ่าน (เข้ารหัส) และรูปโปรไฟล์ที่ให้ไว้ระหว่างการลงทะเบียน\n• เนื้อหาผู้ใช้ (UGC): เรื่องราวที่เขียน หนังสือ เนื้อหาบท ความคิดเห็น ความคิดเห็นแบบอินไลน์ และรายการเรื่องรออ่านที่สร้างขึ้น\n• การสื่อสาร: การโต้ตอบกับทีมสนับสนุนของเรา\n\nB. ข้อมูลที่รวบรวมโดยอัตโนมัติ:\n• ข้อมูลอุปกรณ์: รุ่นอุปกรณ์ เวอร์ชันระบบปฏิบัติการ ตัวระบุอุปกรณ์เฉพาะ (รหัสอุปกรณ์) ที่อยู่ IP\n• ข้อมูลการใช้งาน: ระยะเวลาการอ่าน หน้าที่ดู การคลิก การโต้ตอบ และประวัติการนำทางในแอป\n• ข้อมูลตำแหน่ง: ข้อมูลตำแหน่งทั่วไป (ระดับประเทศ/เมือง) อาจใช้สำหรับการวิเคราะห์ (ไม่มีการติดตาม GPS ที่แม่นยำ)\n\n3. วัตถุประสงค์ของการใช้ข้อมูล\nเราใช้ข้อมูลที่รวบรวมเพื่อวัตถุประสงค์ดังต่อไปนี้:\n• การให้บริการ: เพื่อมอบคุณสมบัติหลัก (การอ่าน/การเขียนเรื่องราว)\n• การปรับเปลี่ยนในแบบของคุณ: เพื่อแนะนำหนังสือที่เหมาะกับความสนใจของคุณและแสดงโฆษณาที่เกี่ยวข้อง\n• ความปลอดภัย: เพื่อป้องกันการฉ้อโกง บล็อกเนื้อหาสแปม และรักษาความปลอดภัยการเข้าถึงบัญชี\n• การวิเคราะห์: เพื่อวัดประสิทธิภาพของแอปพลิเคชันและแก้ไขข้อบกพร่อง\n• ภาระผูกพันทางกฎหมาย: เพื่อตอบสนองต่อคำขอทางกฎหมาย\n\n4. บริการและการแบ่งปันของบุคคลที่สาม\nข้อมูลของคุณอาจถูกแบ่งปันกับผู้ให้บริการบุคคลที่สามที่เชื่อถือได้ต่อไปนี้สำหรับการดำเนินการแอปพลิเคชัน:\n\n• Google Firebase:\n  - การรับรองความถูกต้อง: สำหรับการตรวจสอบตัวตนที่ปลอดภัย\n  - Firestore & Storage: เพื่อจัดเก็บข้อมูลและรูปภาพของคุณในระบบคลาวด์\n  - การวิเคราะห์: เพื่อวิเคราะห์สถิติการใช้งานโดยไม่เปิดเผยตัวตน\n  - Crashlytics: เพื่อตรวจสอบรายงานข้อขัดข้องของแอปพลิเคชัน\n\n• Google AdMob:\n  - ใช้ตัวระบุอุปกรณ์ (รหัสโฆษณา) เพื่อแสดงโฆษณาส่วนบุคคลในแอป\n\n5. ความปลอดภัยของข้อมูล\nข้อมูลของคุณได้รับการปกป้องโดยโปรโตคอลความปลอดภัยมาตรฐานอุตสาหกรรม (การเข้ารหัส SSL/TLS) และจัดเก็บไว้ในเซิร์ฟเวอร์ Firebase ที่ปลอดภัย อย่างไรก็ตาม ไม่มีการรับประกันการส่งผ่านอินเทอร์เน็ตที่ปลอดภัย 100%\n\n6. ความเป็นส่วนตัวของเด็ก\nแอปพลิเคชันของเราไม่ได้มีไว้สำหรับเด็กอายุต่ำกว่า 13 ปี หากเราพบว่าเราได้รวบรวมข้อมูลส่วนบุคคลจากเด็กอายุต่ำกว่า 13 ปีโดยเจตนา เราจะลบข้อมูลนั้นทันที\n\n7. การลบข้อมูล (การลบบัญชี)\nผู้ใช้สามารถลบบัญชีและข้อมูลส่วนบุคคลทั้งหมดของตนอย่างถาวรได้ตลอดเวลาโดยใช้ตัวเลือก \"ลบบัญชี\" ในการตั้งค่า กระบวนการลบไม่สามารถย้อนกลับได้ และเนื้อหาทั้งหมด (เรื่องราว ความคิดเห็น) จะถูกลบออกจากฐานข้อมูลหรือไม่เปิดเผยชื่อ\n\n8. ติดต่อเรา\nหากคุณมีคำถามเกี่ยวกับนโยบายนี้ โปรดติดต่อเรา:\nอีเมล์: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'ข้อกำหนดการใช้งาน (EULA)\nอัปเดตล่าสุด: 27 ธันวาคม 2025\n\n1. คู่สัญญาและการยอมรับ\nข้อกำหนดการใช้งานเหล่านี้เป็นสัญญาที่มีผลผูกพันระหว่างใครก็ตามที่ดาวน์โหลดและใช้แอปพลิเคชัน Codex (\"ผู้ใช้\") และ Codex (\"บริษัท\") โดยการใช้แอปพลิเคชัน แสดงว่าคุณยอมรับข้อกำหนดเหล่านี้\n\n2. ความปลอดภัยของบัญชี\n• ผู้ใช้ต้องรับผิดชอบต่อความปลอดภัยของบัญชีเป็นการส่วนตัว\n• ห้ามแบ่งปันรหัสผ่านโดยเด็ดขาด\n• ไม่อนุญาตให้สร้างบัญชีในนามของผู้อื่นหรือบัญชีที่แอบอ้างบุคคลอื่น\n\n3. นโยบายเนื้อหาและการดำเนินการของผู้ใช้ (UGC)\nCodex อนุญาตให้ผู้ใช้ผลิตเนื้อหา การกระทำต่อไปนี้เป็นสิ่งต้องห้ามอย่างเคร่งครัด และจะส่งผลให้มีการยกเลิกบัญชีอย่างถาวร (แบน):\n\nก. เนื้อหาต้องห้าม:\n• คำพูดแสดงความเกลียดชัง: การเลือกปฏิบัติและการดูถูกเหยียดหยามเชื้อชาติ ศาสนา เพศ รสนิยมทางเพศ หรือชาติพันธุ์\n• ความรุนแรงและการกลั่นแกล้ง: การข่มขู่ การคุกคาม การสนับสนุนการฆ่าตัวตาย หรือข้อความที่มีความรุนแรงขั้นรุนแรง\n• ภาพอนาจาร: เนื้อหาทางเพศที่โจ่งแจ้งและเนื้อหาใดๆ ที่เกี่ยวข้องกับการล่วงละเมิดเด็ก\n• กิจกรรมที่ผิดกฎหมาย: การค้ายาเสพติด การขายอาวุธ หรือการยั่วยุให้เกิดอาชญากรรม\n\nB. สแปมและการจัดการ:\n• ความคิดเห็นซ้ำๆ จำนวนการอ่านปลอม หรือการบิดเบือนระบบ\n\n4. ทรัพย์สินทางปัญญาและลิขสิทธิ์\n• สิทธิ์ของผู้เขียน: ลิขสิทธิ์ของเรื่องราวและหนังสือที่เขียนบน Codex เป็นของคุณ 100% Codex อ้างว่าไม่มีความเป็นเจ้าของผลงานของคุณ\n• การให้ใบอนุญาต: ด้วยการอัปโหลดเนื้อหาไปยังแอป คุณให้สิทธิ์แก่ Codex ทั่วโลกโดยไม่มีค่าลิขสิทธิ์ในการแสดง เผยแพร่ โปรโมต และจัดเก็บเนื้อหานี้ภายในแอป\n• การละเมิดลิขสิทธิ์: ห้ามคัดลอกผลงานของผู้อื่นโดยไม่ได้รับอนุญาต (ลอกเลียนแบบ) ถือเป็นสิ่งต้องห้าม เนื้อหาที่ละเมิดจะถูกลบออก และบัญชีของผู้กระทำผิดซ้ำจะถูกปิด\n\n5. การสมัครสมาชิกและผลิตภัณฑ์เสมือนจริง (เหรียญ)\n• ระบบเหรียญ: \"เหรียญ\" ที่ซื้อในแอปเป็นผลิตภัณฑ์เสมือนจริงและไม่ใช่สกุลเงินจริง\n• นโยบายการคืนเงิน: เนื่องจากลักษณะของสินค้าดิจิทัล การซื้อเหรียญจึงไม่สามารถขอคืนเงินได้\n• โมเดลรายได้: ผู้เขียนสามารถขอการจ่ายเงินที่ได้รับผ่านระบบการสมัครสมาชิกภายในกฎและเกณฑ์ที่กำหนดโดย Codex\n\n6. การปฏิเสธความรับผิด\nใบสมัครมีให้ \"ตามสภาพ\" Codex ไม่รับประกันการทำงานหรือการปกป้องข้อมูลจากการสูญเสียทั้งหมดโดยไม่หยุดชะงักหรือปราศจากข้อผิดพลาด Codex จะไม่รับผิดชอบต่อเนื้อหาที่ผู้ใช้แบ่งปัน\n\n7. การเปลี่ยนแปลง\nCodex ขอสงวนสิทธิ์ในการปรับปรุงข้อกำหนดเหล่านี้ได้ตลอดเวลา การเปลี่ยนแปลงที่สำคัญจะได้รับแจ้งภายในแอปพลิเคชัน';

  @override
  String get genreTraveler => 'ประเภทนักเดินทาง';

  @override
  String get marathonRunner => 'นักวิ่งมาราธอน';

  @override
  String get speedReader => 'เครื่องอ่านความเร็ว';

  @override
  String get libraryWorm => 'หนอนห้องสมุด';

  @override
  String get loyalReader => 'นักอ่านผู้ภักดี';

  @override
  String get consistencyKing => 'กษัตริย์แห่งความสม่ำเสมอ';

  @override
  String get bestSeller => 'ขายดีที่สุด';

  @override
  String get lordOfWords => 'เจ้าแห่งคำพูด';

  @override
  String get firstStep => 'ก้าวแรก';

  @override
  String get sharer => 'ผู้แบ่งปัน';

  @override
  String get patron => 'ผู้อุปถัมภ์';

  @override
  String get founder => 'สมาชิกผู้ก่อตั้ง';

  @override
  String get level => 'ระดับ';

  @override
  String get locked => 'ล็อคแล้ว';

  @override
  String get writersOfTheDay => 'นักเขียนประจำวัน';

  @override
  String get noCommentsYet => 'ยังไม่มีความคิดเห็น';

  @override
  String get storyWorld => 'เรื่องราวโลก';

  @override
  String get exploreStoryWorld => 'สำรวจโลกแห่งเรื่องราว';

  @override
  String get worldAndGlossary => 'โลกและอภิธานศัพท์';

  @override
  String get timeline => 'ไทม์ไลน์';

  @override
  String get addCharacter => 'เพิ่มตัวละคร';

  @override
  String get editCharacter => 'แก้ไขตัวละคร';

  @override
  String get charNameLabel => 'ชื่อ';

  @override
  String get charRoleLabel => 'บทบาท (เช่น: ตัวเอก)';

  @override
  String get charDescLabel => 'ลักษณะ/บุคลิกภาพ';

  @override
  String get noCharactersYet => 'ยังไม่มีการเพิ่มตัวละคร';

  @override
  String get unnamed => 'ไม่มีชื่อ';

  @override
  String get newEntry => 'รายการใหม่';

  @override
  String get termNameLabel => 'ชื่อระยะ';

  @override
  String get descriptionLabel => 'คำอธิบาย';

  @override
  String get typeLocation => 'ที่ตั้ง';

  @override
  String get typeTerm => 'ระยะเวลา';

  @override
  String get typeLocationLabel => 'ที่ตั้ง';

  @override
  String get typeTermLabel => 'ระยะเวลา';

  @override
  String get typeItem => 'รายการ';

  @override
  String get typeMagic => 'มายากล';

  @override
  String get noDescription => 'ไม่มีคำอธิบาย';

  @override
  String get addEvent => 'เพิ่มเหตุการณ์';

  @override
  String get eventHint => 'คำแนะนำกิจกรรม';

  @override
  String get addToPlaylist => 'เพิ่มลงในรายการ';

  @override
  String get createPlaylist => 'สร้างรายการใหม่';

  @override
  String get playlistNameHint => 'ชื่อรายการ (เช่น เรื่องสยองขวัญที่ดีที่สุด)';

  @override
  String get noPlaylists => 'คุณไม่มีรายการ';

  @override
  String get noPublicPlaylists => 'ไม่มีรายการสาธารณะสำหรับผู้ใช้รายนี้';

  @override
  String get addedToPlaylist => 'เพิ่มเข้าในรายการแล้ว';

  @override
  String get removedFromPlaylist => 'ลบออกจากรายการแล้ว';

  @override
  String get deletePlaylistQuestion => 'คุณแน่ใจหรือไม่ว่าต้องการลบรายการนี้';

  @override
  String get discussionTitle => 'การอภิปราย';

  @override
  String get discussionPlaceholder => 'แบ่งปันความคิดของคุณ...';

  @override
  String get globalFeed => 'ทั่วโลก';

  @override
  String get followingFeed => 'กำลังติดตาม';

  @override
  String get repost => 'โพสต์ใหม่';

  @override
  String get reply => 'ตอบกลับ';

  @override
  String get loadMore => 'โหลดเพิ่มเติม';

  @override
  String characterLimit(int count) {
    return 'ที่เหลืออยู่: $count';
  }

  @override
  String get reposted => 'โพสต์ซ้ำแล้ว';

  @override
  String get discussionDetailTitle => 'รายละเอียดการอภิปราย';

  @override
  String get discussionDeleted => 'การสนทนานี้ถูกลบแล้ว';

  @override
  String get commentsTitle => 'ความคิดเห็น';

  @override
  String get noComments => 'ยังไม่มีความคิดเห็น';

  @override
  String get writeComment => 'เขียนความคิดเห็น...';

  @override
  String replyingTo(String userName) {
    return 'กำลังตอบกลับ $userName';
  }

  @override
  String get hintReply => 'เขียนตอบกลับ...';

  @override
  String get hintComment => 'เขียนความคิดเห็น...';

  @override
  String get selectStory => 'เลือกเรื่องราว';

  @override
  String get searchBook => 'ค้นหาหนังสือ...';

  @override
  String get noResults => 'ไม่มีผลลัพธ์';

  @override
  String get anonymous => 'ไม่ระบุชื่อ';

  @override
  String get emptyFollowing => 'ฟีดต่อไปนี้ว่างเปล่า';

  @override
  String get quoteShared => 'แชร์คำคมแล้ว!';

  @override
  String get quote => 'อ้าง';

  @override
  String get quoteSubtitle => 'แบ่งปันพร้อมความคิดเห็น';

  @override
  String get reportReason => 'รายงานเหตุผล...';

  @override
  String get writeSomething => 'เขียนอะไรบางอย่าง...';

  @override
  String get authorLabel => 'ผู้เขียน';

  @override
  String get readButton => 'อ่าน';

  @override
  String shareText(String content) {
    return '$content \n\nแชร์บนแอป Codex';
  }

  @override
  String get timeJustNow => 'แค่ตอนนี้';

  @override
  String timeMinutes(int count) {
    return '$count นาทีที่แล้ว';
  }

  @override
  String timeHours(int count) {
    return '$count ชั่วโมงที่ผ่านมา';
  }

  @override
  String timeDays(int count) {
    return '$count วันที่ผ่านมา';
  }

  @override
  String get popularSearches => 'การค้นหายอดนิยม';

  @override
  String get discussionsTab => 'การอภิปราย';

  @override
  String get booksTab => 'หนังสือ';

  @override
  String get noDiscussionFound => 'ไม่พบการสนทนาที่ตรงกัน';

  @override
  String get incomeSection => 'รายได้';

  @override
  String get blockUser => 'ผู้ใช้ที่ถูกบล็อก';

  @override
  String get noBlockedUsers => 'ไม่มีผู้ใช้ที่ถูกบล็อก';

  @override
  String get unblockSuccess => 'ผู้ใช้เลิกบล็อกแล้ว';

  @override
  String get userBlocked => 'ผู้ใช้ถูกบล็อก';

  @override
  String get reportSent => 'ส่งรายงานแล้ว';

  @override
  String get userBlockedDescription =>
      'คุณไม่สามารถดูโปรไฟล์นี้ได้เนื่องจากคุณบล็อกผู้ใช้รายนี้';

  @override
  String get unblockUserCapital => 'เลิกบล็อก';

  @override
  String get addToList => 'เพิ่มลงในรายการ';

  @override
  String get createNewList => 'สร้างรายการใหม่';

  @override
  String get listNameHint => 'ชื่อรายการ (เช่น เรื่องเศร้า)';

  @override
  String get noListsYet => 'คุณยังไม่มีรายการ';

  @override
  String get untitledList => 'รายการไม่มีชื่อ';

  @override
  String get seeAll => 'ดูทั้งหมด';

  @override
  String get noTrendingTags => 'ยังไม่มีแท็กที่กำลังมาแรง';

  @override
  String get quickSearch => 'ค้นหาด่วน';

  @override
  String get trendingTitle => 'กำลังมาแรงสำหรับคุณ';

  @override
  String get confirmPassword => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get passwordsDoNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get usernameAlreadyExists =>
      'ชื่อผู้ใช้นี้ถูกใช้ไปแล้ว โปรดลองชื่อผู้ใช้อื่น';

  @override
  String get googleAccountRestored => 'กู้คืนบัญชีเก่าสำเร็จแล้ว';

  @override
  String get ageRequiredForGoogle => 'โปรดเลือกวันเกิดเพื่อดำเนินการต่อ';

  @override
  String get emailAlreadyInUse => 'อีเมล์มีการใช้งานแล้ว';

  @override
  String get weakPassword => 'รหัสผ่านอ่อนเกินไป';

  @override
  String get passwordWrong => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String get logoutConfirmation => 'คุณแน่ใจหรือไม่ว่าต้องการออกจากระบบ?';

  @override
  String get pioneerBadge => 'ผู้บุกเบิก';

  @override
  String get pioneerBadgeDesc => 'สมาชิกรุ่นแรกของ Codex';

  @override
  String registrationRank(int rank) {
    return 'อันดับการลงทะเบียน: $rank';
  }

  @override
  String get verifiedBadge => 'ตรวจสอบแล้ว';

  @override
  String get verifiedBadgeDesc => 'นักเขียนที่ได้รับการรับรอง';

  @override
  String get wordHunterDesc => 'พบ 10,000 คำ';

  @override
  String get chapterBeastDesc => 'อ่าน 50 บท';

  @override
  String get genreTravelerDesc => 'อ่านใน 5 ประเภทที่แตกต่างกัน';

  @override
  String get marathonRunnerDesc => 'อ่านต่อเนื่อง 3 ชม';

  @override
  String get speedReaderDesc => 'เล่มเดียวจบภายในวันเดียว';

  @override
  String get libraryWormDesc => 'เพิ่มหนังสือ 20 เล่มลงในห้องสมุด';

  @override
  String get loyalReaderDesc => 'เข้าสู่ระบบเป็นเวลา 7 วันติดต่อกัน';

  @override
  String get consistencyKingDesc => 'เขียนทุกวันเป็นเวลาหนึ่งเดือน';

  @override
  String get bestSellerDesc => 'มีผู้อ่านครบ 1,000 คน';

  @override
  String get lordOfWordsDesc => 'เขียนมากกว่า 100,000 คำ';

  @override
  String get firstStepDesc => 'ตีพิมพ์เรื่องแรก';

  @override
  String get sharerDesc => 'แบ่งปัน 10 เรื่องราวกับเพื่อน ๆ';

  @override
  String get patronDesc => 'สนับสนุนนักเขียนด้วยเหรียญ';

  @override
  String get founderDesc => 'หนึ่งในสมาชิก 100 คนแรก';

  @override
  String get like => 'ชอบ';

  @override
  String get nope => 'ไม่';

  @override
  String get superLike => 'ซุปเปอร์ไลค์';

  @override
  String get swipeLimitReached => 'ถึงขีดจำกัดการปัดรายวันแล้ว!';

  @override
  String get hour => 'ชั่วโมง';

  @override
  String get minute => 'นาที';

  @override
  String get second => 'วินาที';

  @override
  String get charImageLabel => 'รูปภาพตัวละคร';

  @override
  String get editEntry => 'แก้ไขรายการ';

  @override
  String get type => 'ประเภท';

  @override
  String get noEntriesYet => 'ยังไม่มีรายการ';

  @override
  String get editEvent => 'แก้ไขกิจกรรม';

  @override
  String get noEventsYet => 'ยังไม่มีกิจกรรม';

  @override
  String get search => 'ค้นหา';

  @override
  String get matureContentInfo =>
      'เรื่องราวนี้มีเนื้อหาสำหรับผู้ใหญ่ (ความรุนแรง คำสแลง หรือเรื่องเพศ) ไหม';

  @override
  String get freeChaptersCount => 'จำนวนบทฟรี';

  @override
  String get storyTitleHint => 'ตั้งชื่อเรื่องของคุณ...';

  @override
  String get freeChaptersCountLabel => 'จำนวนบทฟรี';

  @override
  String get storySummaryHint => 'เขียนบทสรุปสั้น ๆ เพื่อดึงดูดผู้อ่าน';

  @override
  String get trending => 'กำลังมาแรง';

  @override
  String get newLabel => 'ใหม่';

  @override
  String get mostPopularWork => 'ผลงานยอดนิยม';

  @override
  String get joinedAt => 'เข้าร่วมที่';

  @override
  String get socialMedia => 'โซเชียลมีเดีย';

  @override
  String get months => 'เดือน';

  @override
  String get paymentMethodInfo => 'ข้อมูลวิธีการชำระเงิน';

  @override
  String get paymentMethodHint => 'เลือกหรือเพิ่มวิธีการชำระเงิน';

  @override
  String get systemDeduction => 'การหักเงินจากระบบ';

  @override
  String get popularFeed => 'ฟีดยอดนิยม';

  @override
  String get discussionSearchHint => 'ค้นหาหนังสือ หัวข้อ หรือแท็ก...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดู $count การตอบกลับ',
      one: 'ดู 1 การตอบกลับ',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เรื่องราว',
      one: '1 เรื่องราว',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'ลองดูรายการ \'$name\'! มีเรื่องราว $name';
  }

  @override
  String get sharePost => 'แบ่งปัน';

  @override
  String get noDiscussions => 'เงียบสงบที่นี่ ทำลายความเงียบ!';

  @override
  String get social => 'สังคม';

  @override
  String get system => 'ระบบ';

  @override
  String get notificationsTitle => 'การแจ้งเตือน';

  @override
  String get unblockUser => 'เลิกบล็อก';

  @override
  String get charactersLabel => 'ตัวละคร';

  @override
  String get today => 'วันนี้';

  @override
  String get startDiscussion => 'เริ่มการสนทนา';

  @override
  String get reportPost => 'รายงาน';

  @override
  String get legalSection => 'กฎหมาย';

  @override
  String get noTrending => 'ยังไม่มีกระแสเลย';

  @override
  String get amount => 'จำนวน';

  @override
  String get invalidFeaturedCleared => 'รายการแนะนำที่ไม่ถูกต้องถูกล้างแล้ว';

  @override
  String get blockConfirmation => 'คุณแน่ใจหรือไม่ว่าต้องการบล็อกผู้ใช้รายนี้';

  @override
  String get recommendationsForYou => 'คำแนะนำสำหรับคุณ';

  @override
  String get noRecommendations => 'ยังไม่มีคำแนะนำ';

  @override
  String get noStoriesFound => 'ไม่พบเรื่องราว';

  @override
  String get users => 'ผู้ใช้';

  @override
  String get searchForUsers => 'พิมพ์เพื่อค้นหาผู้ใช้...';

  @override
  String get noUsersFound => 'ไม่พบผู้ใช้';

  @override
  String get requests => 'คำขอ';

  @override
  String get matches => 'ไม้ขีด';

  @override
  String get noMatchesYet => 'ยังไม่มีการแข่งขัน';

  @override
  String get selected => 'เลือกแล้ว';

  @override
  String get mostLikedChapter => 'บทที่ชอบมากที่สุด';

  @override
  String get cantMessage => 'ไม่สามารถส่งข้อความได้';

  @override
  String get copy => 'คัดลอก';

  @override
  String get addSection => 'เพิ่มส่วน';

  @override
  String get popularTags => 'แท็กยอดนิยม';

  @override
  String get writerStats => 'สถิตินักเขียน';

  @override
  String get mustLogin => 'คุณต้องเข้าสู่ระบบ';

  @override
  String get readyToExploreWorld => 'พร้อมที่จะสำรวจโลกใหม่แล้วหรือยัง?';

  @override
  String get viewWorld => 'ดูโลก';

  @override
  String get resume => 'ดำเนินการต่อ';

  @override
  String get finish => 'เสร็จสิ้น';

  @override
  String get tags => 'แท็ก';

  @override
  String get adultContentWarning => 'คำเตือนเนื้อหาสำหรับผู้ใหญ่ (18+)';

  @override
  String get freeChapters => 'บทฟรี';

  @override
  String get codexPremium => 'โคเด็กซ์พรีเมียม';

  @override
  String get proLabel => 'โปร';

  @override
  String get user => 'ผู้ใช้';

  @override
  String get photoSent => '📸 ส่งรูปแล้ว';

  @override
  String get photoMessage2 => '📸 ภาพถ่าย';

  @override
  String get contentLoadError => 'เกิดข้อผิดพลาดในการโหลดเนื้อหา';

  @override
  String get paymentError => 'ข้อผิดพลาดในการชำระเงิน';

  @override
  String get errorGeneric => 'เกิดข้อผิดพลาด';

  @override
  String get storyLanguage => 'ภาษาเรื่องราว';

  @override
  String get contentLanguagePref => 'การตั้งค่าภาษาของเนื้อหา';

  @override
  String get contentLangDesc => 'คุณต้องการดูเนื้อหาภาษาใดในหน้าสำรวจ';

  @override
  String get contentSection => 'เนื้อหา';

  @override
  String get chinese => 'จีน';

  @override
  String get hindi => 'ฮินดี';

  @override
  String get portuguese => 'โปรตุเกส';

  @override
  String get japanese => 'ภาษาญี่ปุ่น';

  @override
  String get arabic => 'ภาษาอาหรับ';

  @override
  String get korean => 'เกาหลี';

  @override
  String get sendFeedback => 'ส่งคำติชม';

  @override
  String get feedbackPlaceholder =>
      'เขียนข้อผิดพลาดข้อเสนอแนะหรือข้อร้องเรียน...';

  @override
  String get feedbackSent => 'ส่งข้อความแล้ว!';

  @override
  String get noFeedback => 'ยังไม่มีข้อความ';

  @override
  String get writeReply => 'เขียนคำตอบของคุณ...';

  @override
  String get replySent => 'ส่งคำตอบแล้ว!';

  @override
  String get systemAndFeedback => 'ระบบ';

  @override
  String get signature => 'ลายเซ็น';

  @override
  String get codexTeam => 'ทีมงานโคเด็กซ์';

  @override
  String get feedbackTitle => 'ข้อเสนอแนะ';

  @override
  String get feedbackSubtitle => 'เราอยากได้ยินจากคุณ!';

  @override
  String get feedbackHint => 'เขียนความคิดเห็นของคุณที่นี่...';

  @override
  String get feedbackError =>
      'ไม่สามารถส่งความคิดเห็นได้ โปรดลองอีกครั้งในภายหลัง';

  @override
  String get feedbackTypeLabel => 'ประเภทคำติชม';

  @override
  String get bugReport => 'รายงานข้อผิดพลาด';

  @override
  String get featureRequest => 'คำขอคุณลักษณะ';

  @override
  String get generalFeedback => 'ข้อเสนอแนะทั่วไป';

  @override
  String get selectFeedbackType => 'เลือกประเภทคำติชม';

  @override
  String get feedbackTypeRequired => 'ต้องระบุประเภทความคิดเห็น';

  @override
  String get yourMessage => 'ข้อความของคุณ';

  @override
  String get adminReply => 'แอดมินตอบ';

  @override
  String get waitingForReply => 'รอการตอบกลับ...';

  @override
  String get updateAvailableTitle => 'มีการอัปเดตใหม่แล้ว!';

  @override
  String get updateAvailableDesc =>
      'ดาวน์โหลดการอัปเดตเพื่อประสบการณ์ที่ดีขึ้นและคุณสมบัติใหม่';

  @override
  String get updateRequiredDesc => 'คุณต้องติดตั้งการอัปเดตนี้เพื่อใช้แอปต่อไป';

  @override
  String get updateNowButton => 'อัปเดตทันที';

  @override
  String get updateLaterButton => 'ต่อมา';

  @override
  String get updateRequiredWarning => 'จำเป็นต้องมีการอัปเดตนี้';

  @override
  String get tutorialHomeWalletTitle => 'กระเป๋าเงินและร้านค้า';

  @override
  String get tutorialHomeWalletDesc =>
      'ดูยอดคงเหลือ Codex Coin ของคุณและซื้อเหรียญใหม่จากร้านค้า';

  @override
  String get tutorialHomeNotificationsTitle => 'การแจ้งเตือน';

  @override
  String get tutorialHomeNotificationsDesc =>
      'รับการแจ้งเตือนทันทีเกี่ยวกับเรื่องราวของคุณและผู้ติดตามใหม่';

  @override
  String get tutorialHomeChatTitle => 'ข้อความ';

  @override
  String get tutorialHomeChatDesc => 'ข้อความกับนักเขียนและผู้อ่านคนอื่น ๆ';

  @override
  String get tutorialHomeForumTitle => 'ฟอรัมและการสนทนา';

  @override
  String get tutorialHomeForumDesc =>
      'ใช้ที่นี่เพื่อโต้ตอบกับชุมชนและหารือเกี่ยวกับหัวข้อต่างๆ';

  @override
  String get tutorialHomeWriteTitle => 'เขียนเรื่องราว';

  @override
  String get tutorialHomeWriteDesc =>
      'คลิกปุ่มนี้เพื่อสร้างเรื่องราวของคุณเองและประกาศให้โลกได้รับรู้';

  @override
  String get tutorialHomeProfileTitle => 'โปรไฟล์ของฉัน';

  @override
  String get tutorialHomeProfileDesc =>
      'ไปที่นี่เพื่อจัดการเรื่องราวและการตั้งค่าโปรไฟล์ของคุณ';

  @override
  String get tutorialHomeMatchTitle => 'การแข่งขันนักเขียน';

  @override
  String get tutorialHomeMatchDesc =>
      'ใช้ปุ่มนี้เพื่อค้นหาและจับคู่กับนักเขียนหน้าใหม่! มาลองกัน';

  @override
  String get tutorialChatNewMsgTitle => 'ข้อความใหม่';

  @override
  String get tutorialChatNewMsgDesc => 'เริ่มแชทใหม่จากที่นี่';

  @override
  String get tutorialChatSearchTitle => 'ค้นหา';

  @override
  String get tutorialChatSearchDesc => 'ค้นหาภายในแชทที่มีอยู่ของคุณ';

  @override
  String get tutorialProfileEditTitle => 'แก้ไขโปรไฟล์';

  @override
  String get tutorialProfileEditDesc =>
      'อัพเดตประวัติ ชื่อผู้ใช้ และรูปโปรไฟล์ของคุณที่นี่';

  @override
  String get tutorialProfileSettingsTitle => 'การตั้งค่า';

  @override
  String get tutorialProfileSettingsDesc =>
      'จัดการการตั้งค่าแอป การตั้งค่าความเป็นส่วนตัว และธีมได้ที่นี่';

  @override
  String get tutorialSearchTitle => 'การค้นหาที่ครอบคลุม';

  @override
  String get tutorialSearchDesc => 'ค้นหาตามชื่อเรื่อง ผู้แต่ง หรือคำสำคัญ';

  @override
  String get tutorialSearchCategoriesTitle => 'หมวดหมู่';

  @override
  String get tutorialSearchCategoriesDesc =>
      'กรองเรื่องราวโดยเลือกประเภทที่คุณสนใจ';

  @override
  String get tutorialDiscussionTitle => 'หัวข้อการสนทนา';

  @override
  String get tutorialDiscussionDesc =>
      'ดูการสนทนาปัจจุบันที่คุณสามารถโต้ตอบกับชุมชนได้';

  @override
  String get tutorialDiscussionAddTitle => 'เปิดหัวข้อใหม่';

  @override
  String get tutorialDiscussionAddDesc =>
      'ใช้ปุ่มนี้เพื่อเริ่มหัวข้อสนทนาของคุณเอง';

  @override
  String get tutorialCoinPackagesTitle => 'แพ็คเกจเหรียญ Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'รับเหรียญเพื่อเข้าถึงเรื่องราวดั้งเดิมและสนับสนุนนักเขียน';

  @override
  String get tutorialCoinFreeTitle => 'เหรียญฟรี';

  @override
  String get tutorialCoinFreeDesc => 'รับเหรียญฟรีจากการดูโฆษณาหรือโบนัสรายวัน';

  @override
  String get tutorialLeaderboardFiltersTitle => 'ตัวกรองอันดับ';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'ดูสิ่งที่ดีที่สุดรายสัปดาห์ รายเดือน หรือตลอดเวลา';

  @override
  String get tutorialLeaderboardListTitle => 'แท่น';

  @override
  String get tutorialLeaderboardListDesc =>
      'ค้นพบนักเขียนและเรื่องราวของแอปยอดนิยม';

  @override
  String get tutorialCreateStoryCoverTitle => 'ปกเรื่อง';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'อัปโหลดภาพปกที่โดดเด่นเพื่อสร้างความประทับใจให้กับผู้อ่าน';

  @override
  String get tutorialCreateStoryDetailsTitle => 'รายละเอียดเรื่องราว';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'กำหนดเรื่องราวของคุณโดยตั้งชื่อเรื่อง สรุป และประเภท';

  @override
  String get tutorialWriteStatsTitle => 'สถิตินักเขียน';

  @override
  String get tutorialWriteStatsDesc =>
      'ติดตามยอดอ่าน ยอดไลค์ และผู้ติดตามเรื่องราวของคุณที่นี่';

  @override
  String get tutorialWriteCreateTitle => 'สร้างเรื่องราวใหม่';

  @override
  String get tutorialWriteCreateDesc =>
      'ปลดปล่อยจินตนาการของคุณ! ใช้ปุ่มนี้เพื่อเริ่มเขียนเรื่องใหม่';

  @override
  String get tutorialReadingSettingsTitle => 'การตั้งค่าลักษณะที่ปรากฏ';

  @override
  String get tutorialReadingSettingsDesc =>
      'ปรับขนาดตัวอักษร ประเภท และสีพื้นหลังตามที่คุณต้องการ';

  @override
  String get tutorialReadingTtsTitle => 'การอ่านด้วยเสียง';

  @override
  String get tutorialReadingTtsDesc =>
      'อยากฟังเรื่องราวไหม? เริ่มการอ่านด้วยเสียงด้วยปุ่มนี้';

  @override
  String get tutorialReadingLikeTitle => 'ชอบและแสดงความคิดเห็น';

  @override
  String get tutorialReadingLikeDesc =>
      'ชอบเรื่องราวเพื่อสนับสนุนผู้เขียนและแบ่งปันความคิดในความคิดเห็น';

  @override
  String get tutorialMatchCardTitle => 'การ์ดนักเขียน';

  @override
  String get tutorialMatchCardDesc =>
      'ดูโปรไฟล์นักเขียนและเรื่องราวยอดนิยมได้ที่นี่';

  @override
  String get tutorialMatchLikeTitle => 'ชอบ';

  @override
  String get tutorialMatchLikeDesc =>
      'ปัดไปทางขวาหรือกดปุ่มนี้เพื่อถูกใจผู้เขียน';

  @override
  String get tutorialMatchDislikeTitle => 'ผ่าน';

  @override
  String get tutorialMatchDislikeDesc => 'ปัดไปทางซ้ายหรือกดปุ่มนี้หากไม่สนใจ';

  @override
  String get tutorialMatchSuperLikeTitle => 'ซุปเปอร์ไลค์';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'ชอบมาก? ซูเปอร์ชอบที่จะได้รับความสนใจ!';

  @override
  String get tutorialSkip => 'ข้าม';

  @override
  String get tutorialContinueReadingTitle => 'อ่านต่อ';

  @override
  String get tutorialContinueReadingDesc =>
      'สานต่อเรื่องราวของคุณจากจุดที่คุณค้างไว้';

  @override
  String get tutorialStoryCardsTitle => 'การ์ดเรื่องราว';

  @override
  String get tutorialStoryCardsDesc => 'แตะเพื่อเริ่มอ่านหรือดูรายละเอียด';

  @override
  String get tutorialLibraryTitle => 'ห้องสมุดของคุณ';

  @override
  String get tutorialLibraryDesc =>
      'เข้าถึงเรื่องราวที่บันทึกไว้ ดาวน์โหลด และรายการเรื่องรออ่านได้ที่นี่';

  @override
  String get tutorialMenuSettingsTitle => 'เมนูและการตั้งค่า';

  @override
  String get tutorialMenuSettingsDesc =>
      'ค้นหาการตั้งค่า ตัวเลือกธีม ลีดเดอร์บอร์ด และอื่นๆ ในเมนูนี้';

  @override
  String get tutorialWelcomeTitle => 'ยินดีต้อนรับสู่ Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'มาแนะนำแอปกันดีกว่า แตะที่ใดก็ได้เพื่อดำเนินการต่อหรือข้ามทัวร์ชม';

  @override
  String get totalLabel => 'ทั้งหมด';

  @override
  String get reactionsLabel => 'ปฏิกิริยา';

  @override
  String get voiceNotesLabel => 'บันทึกเสียง';

  @override
  String get recordLabel => 'บันทึก';

  @override
  String get noVoiceNotes => 'ยังไม่มีบันทึกเสียง';

  @override
  String get firstVoiceNotePrompt => 'ทิ้งบันทึกเสียงแรกไว้!';

  @override
  String get microphonePermissionRequired => 'ต้องได้รับอนุญาตจากไมโครโฟน';

  @override
  String get saveVoiceNote => 'บันทึกบันทึกเสียง';

  @override
  String paragraphRecordingLabel(int index) {
    return 'การบันทึกเสียงสำหรับย่อหน้า $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'แม็กซ์ $time';
  }

  @override
  String get startRecordingPrompt => 'แตะปุ่มเพื่อเริ่มการบันทึก';

  @override
  String get voiceNoteUploadError => 'การอัปโหลดบันทึกเสียงล้มเหลว';

  @override
  String get report => 'รายงาน';

  @override
  String get podcastStudio => 'พอดแคสต์สตูดิโอ';

  @override
  String get soundEffects => 'เอฟเฟกต์เสียง';

  @override
  String get startNarrationPrompt => 'แตะปุ่มบันทึกเพื่อเริ่มบรรยายบท';

  @override
  String get narrationUploading => 'กำลังอัปโหลดคำบรรยาย...';

  @override
  String get narrationUploadSuccess => 'อัปโหลดเรียบร้อยแล้ว!';

  @override
  String get narrationUploadError => 'การอัปโหลดล้มเหลว';

  @override
  String get selectNarration => 'เลือกคำบรรยาย';

  @override
  String narratorLabel(String name) {
    return 'ผู้บรรยาย: $name';
  }

  @override
  String get noNarrations => 'ยังไม่มีคำบรรยายเลย';

  @override
  String get firstNarrationPrompt => 'บันทึกหนังสือเสียงเล่มแรก!';

  @override
  String get pendingNarrationsEmpty => 'ไม่มีคำบรรยายที่ค้างอยู่';

  @override
  String get approve => 'อนุมัติ';

  @override
  String get nowPlaying => 'กำลังเล่นอยู่';

  @override
  String get sleepTimer => 'ตั้งเวลาปิดเครื่อง';

  @override
  String minutesLabel(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get endOfChapter => 'จบบท';

  @override
  String stopAfterMinutes(int minutes) {
    return 'หยุดหลังจาก $minutes นาที';
  }

  @override
  String get newAudioChapter => 'บทเสียงใหม่';

  @override
  String get editAudioChapter => 'แก้ไขบท';

  @override
  String get recordingStatusLabel => 'กำลังบันทึก...';

  @override
  String get recordingCompleteLabel => 'การบันทึกเสร็จสมบูรณ์';

  @override
  String get rerecordLabel => 'บันทึกอีกครั้ง';

  @override
  String get readyToRecordLabel => 'พร้อมบันทึก';

  @override
  String get startRecordingActionLabel => 'แตะปุ่มเพื่อเริ่มการบันทึก';

  @override
  String get storyFormat => 'รูปแบบเรื่องราว';

  @override
  String get writtenStory => 'เรื่องราวที่เขียน';

  @override
  String get writeText => 'เขียนเป็นข้อความ';

  @override
  String get audioStory => 'เรื่องราวเกี่ยวกับเสียง';

  @override
  String get recordAudio => 'บันทึกเป็นเสียง';

  @override
  String get audioStoryInfo =>
      'คุณจะบันทึกเรื่องราวของคุณเป็นเสียง คุณสามารถอ่านแต่ละบทด้วยไมโครโฟน';

  @override
  String get effectRain => 'ฝน';

  @override
  String get effectThunder => 'ฟ้าร้อง';

  @override
  String get effectWind => 'ลม';

  @override
  String get effectFire => 'ไฟ';

  @override
  String get effectOcean => 'คลื่นทะเล';

  @override
  String get effectBirds => 'นก';

  @override
  String get effectFootsteps => 'รอยเท้า';

  @override
  String get effectDoor => 'การเปิดประตู';

  @override
  String get effectKnock => 'เคาะประตู';

  @override
  String get effectGlass => 'กระจกแตก';

  @override
  String get effectSuspense => 'ใจจดใจจ่อ';

  @override
  String get effectRomantic => 'โรแมนติก';

  @override
  String get effectHappy => 'มีความสุข';

  @override
  String get effectSad => 'เศร้า';

  @override
  String get effectHorror => 'สยองขวัญ';

  @override
  String get effectCrowd => 'ฝูงชน';

  @override
  String get effectCity => 'เมือง';

  @override
  String get effectForest => 'ป่า';

  @override
  String get anonymousLabel => 'ไม่ระบุชื่อ';

  @override
  String get categoryNature => 'ธรรมชาติ';

  @override
  String get categoryAction => 'การดำเนินการ';

  @override
  String get categoryMusic => 'ดนตรี';

  @override
  String get categoryAmbience => 'บรรยากาศ';

  @override
  String get pleaseEnterChapterTitle => 'กรุณากรอกชื่อบท';

  @override
  String get pleaseRecordAudio => 'กรุณาบันทึกเสียง';

  @override
  String get paragraph => 'ย่อหน้า';

  @override
  String get noPendingNarrations => 'ไม่มีคำบรรยายที่ค้างอยู่';

  @override
  String effectsCount(int count) {
    return '$count เอฟเฟกต์';
  }

  @override
  String get studioGain => 'ได้รับ';

  @override
  String get studioReverb => 'พัดโบก';

  @override
  String get studioNoiseReduction => 'ลดเสียงรบกวน';

  @override
  String get micSettings => 'การตั้งค่าไมค์';

  @override
  String get waveform => 'รูปคลื่น';

  @override
  String get fromYourVoice => 'จากเสียงของคุณ';

  @override
  String get listenNow => 'ฟังเลย';

  @override
  String get minutes => 'รายงานการประชุม';

  @override
  String get effectPiano => 'เปียโน';

  @override
  String get speed => 'ความเร็ว';

  @override
  String get likeVerb => 'ชอบ';

  @override
  String get studioRecording => 'การบันทึก';

  @override
  String get studioPaused => 'หยุดชั่วคราว';

  @override
  String get studioResume => 'ดำเนินการต่อ';

  @override
  String get studioStop => 'หยุด';

  @override
  String get studioTrimStart => 'ตัดแต่งเริ่มต้น';

  @override
  String get studioTrimEnd => 'ตัดแต่งปลาย';

  @override
  String get studioDeleteSegment => 'ลบเซ็กเมนต์';

  @override
  String get studioNoiseRemoval => 'การกำจัดเสียงรบกวน';

  @override
  String get studioAudioCleaning => 'การทำความสะอาดเครื่องเสียง';

  @override
  String get studioEffectsLibrary => 'ไลบรารีเอฟเฟกต์';

  @override
  String get authorNote => 'หมายเหตุของผู้เขียน';

  @override
  String get listenAuthorNote => 'ฟังหมายเหตุผู้เขียน';

  @override
  String get addToCollection => 'เพิ่มไปยังคอลเลกชัน';

  @override
  String get createCollection => 'สร้างคอลเลกชัน';

  @override
  String get collectionName => 'ชื่อคอลเลกชัน';

  @override
  String get myCollections => 'คอลเลกชันของฉัน';

  @override
  String get readyToRecord => 'พร้อมบันทึก';

  @override
  String get script => 'สคริปต์';

  @override
  String get autoScroll => 'เลื่อนอัตโนมัติ';

  @override
  String get discardRecordingTitle => 'ยกเลิกการบันทึก';

  @override
  String get discardRecordingDesc => 'ละทิ้งคำอธิบายการบันทึก';

  @override
  String get uploadSuccess => 'อัปโหลดสำเร็จ';

  @override
  String uploadFailed(String error) {
    return 'การอัปโหลดล้มเหลว';
  }

  @override
  String get narrationPublishedTitle => 'คำบรรยายถูกตีพิมพ์';

  @override
  String get narrationPublishedDesc => 'คำอธิบายที่เผยแพร่แล้ว';

  @override
  String get micPermissionRequired => 'ต้องได้รับอนุญาตจากไมโครโฟน';

  @override
  String get giftLabel => 'ป้ายของขวัญ';

  @override
  String get bookmark => 'บุ๊กมาร์ก';

  @override
  String get bookmarkAdded => 'เพิ่มบุ๊กมาร์กแล้ว';

  @override
  String get bookmarkRemoved => 'ลบบุ๊กมาร์กแล้ว';

  @override
  String get selectGift => 'เลือกของขวัญ';

  @override
  String giftSent(String name) {
    return 'ของขวัญส่งไปที่: $name';
  }

  @override
  String get premiumListening => 'การฟังระดับพรีเมียม';

  @override
  String get noCollectionsYet => 'ยังไม่มีคอลเลกชัน';

  @override
  String get createFirstCollection => 'สร้างคอลเลกชันแรกของคุณ!';

  @override
  String storiesCount(int count) {
    return '$count เรื่องราว';
  }

  @override
  String get addedToCollection => 'เพิ่มไปยังคอลเลกชันแล้ว';

  @override
  String get removedFromCollection => 'ลบออกจากคอลเลกชันแล้ว';

  @override
  String get reviewRecording => 'ทบทวนการบันทึก';

  @override
  String get rerecord => 'บันทึกอีกครั้ง';

  @override
  String get exitRecordingTitle => 'ออกจากการบันทึก';

  @override
  String get exitRecordingMessage => 'ออกจากข้อความบันทึก';

  @override
  String get effectAdded => 'เพิ่มเอฟเฟกต์แล้ว';

  @override
  String get cutRegions => 'ตัดภูมิภาค';

  @override
  String get recording => 'การบันทึก';

  @override
  String get ready => 'พร้อม';

  @override
  String get voiceNote => 'บันทึกเสียง';

  @override
  String get ecoCancellation => 'การยกเลิกเชิงนิเวศ';

  @override
  String get audioCompression => 'การบีบอัดเสียง';

  @override
  String get scriptReading => 'การอ่าน';

  @override
  String get scriptWriting => 'การเขียน';

  @override
  String get scriptWritingHint => 'คำแนะนำในการเขียนสคริปต์';

  @override
  String get enterScriptHint => 'ป้อนคำแนะนำสคริปต์';

  @override
  String get audioEditor => 'โปรแกรมแก้ไขเสียง';

  @override
  String get trimAudio => 'ตัดแต่งเสียง';

  @override
  String get audioEffects => 'เอฟเฟกต์เสียง';

  @override
  String get fadeEffects => 'เอฟเฟกต์จางลง';

  @override
  String get backgroundMusic => 'เพลงประกอบ';

  @override
  String get noiseReduction => 'ลดเสียงรบกวน';

  @override
  String get bassBoost => 'เพิ่มเสียงเบส';

  @override
  String get reverb => 'พัดโบก';

  @override
  String get duration => 'ระยะเวลา';

  @override
  String get applyChanges => 'ใช้การเปลี่ยนแปลง';

  @override
  String get bgMusicRain => 'ฝน';

  @override
  String get bgMusicForest => 'ป่า';

  @override
  String get bgMusicPiano => 'เปียโน';

  @override
  String get bgMusicLofi => 'โลฟี่';

  @override
  String get bgMusicOcean => 'มหาสมุทร';

  @override
  String get bgMusicCafe => 'คาเฟ่';

  @override
  String get equalizer => 'อีควอไลเซอร์';

  @override
  String get bass => 'เบส';

  @override
  String get treble => 'เสียงแหลม';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get addBookmark => 'เพิ่มบุ๊กมาร์ก';

  @override
  String get bookmarks => 'บุ๊กมาร์ก';

  @override
  String get noBookmarks => 'ยังไม่มีบุ๊กมาร์ก';

  @override
  String get downloadForOffline => 'ดาวน์โหลดออฟไลน์';

  @override
  String get downloading => 'กำลังดาวน์โหลด...';

  @override
  String get deleteDownload => 'ลบการดาวน์โหลด';

  @override
  String get deleteDownloadConfirm => 'ลบการดาวน์โหลด ยืนยัน';

  @override
  String get shareAtTime => 'แบ่งปันในเวลา';

  @override
  String get searchWord => 'ค้นหาคำ';

  @override
  String get chapterTitle => 'ชื่อบท';

  @override
  String get apply => 'สมัคร';

  @override
  String get maxDistance => 'ระยะทางสูงสุด';

  @override
  String get defaultUserName => 'ผู้ใช้';

  @override
  String get insufficientCoinsForSuperLike =>
      'เหรียญไม่เพียงพอสำหรับตัวเลือกของบรรณาธิการ!';

  @override
  String get km => 'กม';

  @override
  String get storyNotFound => 'ไม่พบเรื่องราว';

  @override
  String get continueListening => 'ฟังต่อ';

  @override
  String get continueReadingPrefix => 'ที่คุณจากไป:';

  @override
  String get startListening => 'เริ่มฟัง';

  @override
  String get minutesAbbr => 'นาที';

  @override
  String get audioNote => 'หมายเหตุเสียง';

  @override
  String get commentAction => 'ความคิดเห็น';

  @override
  String get commentNotificationTitle => 'ความคิดเห็นใหม่ในเรื่องราวของคุณ! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username แสดงความคิดเห็นในคำพูด: \"$username\"';
  }

  @override
  String get tokenError => 'ข้อมูลโทเค็นไม่พร้อมใช้งาน';

  @override
  String get socialLikeNotifTitle => 'ไลค์ใหม่';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name ชอบโพสต์ของคุณ: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'ตอบกลับใหม่';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name ตอบกลับโพสต์ของคุณ: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'ยกมา';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name อ้างอิงโพสต์ของคุณ: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'โพสต์ซ้ำแล้ว';

  @override
  String socialRepostNotifBody(String name) {
    return '$name โพสต์โพสต์ของคุณใหม่';
  }

  @override
  String get codexCoinRateTR => '1 เหรียญ Codex = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 เหรียญ Codex = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'จำนวน CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'การจัดการและการตั้งค่า';

  @override
  String get loginRequired => 'กรุณาเข้าสู่ระบบ';

  @override
  String get noDrafts => 'ไม่พบฉบับร่าง';

  @override
  String get defaultShareText => 'คำคมจากเรื่องราวของ Codex...';

  @override
  String get requiredField => 'ต้องระบุข้อมูลในช่องนี้';

  @override
  String get passwordMismatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get other => 'อื่นๆ';

  @override
  String get postUpdated => 'อัปเดตโพสต์แล้ว!';

  @override
  String get commentDeleted => 'ลบความคิดเห็นแล้ว!';

  @override
  String get editComment => 'แก้ไขความคิดเห็น';

  @override
  String get commentUpdated => 'อัปเดตความคิดเห็นแล้ว!';

  @override
  String get userBlockedYou => 'ผู้ใช้รายนี้บล็อกคุณ';

  @override
  String get unblock => 'เลิกบล็อก';

  @override
  String get premiumSubscription => 'โคเด็กซ์ พรีเมียม';

  @override
  String get premiumActive => 'ใช้งานอยู่';

  @override
  String get premiumFeatureNoAds => 'ประสบการณ์ที่ไม่มีโฆษณา';

  @override
  String get premiumFeatureMonthlyCoins => '45 เหรียญ Codex ทุกเดือน';

  @override
  String get premiumFeatureBadge => 'ป้ายพรีเมียมสุดพิเศษ';

  @override
  String premiumExpiryDate(String date) {
    return 'หมดอายุ: $date';
  }

  @override
  String get purchaseButton => 'ซื้อ';

  @override
  String get restorePurchases => 'คืนค่าการซื้อ';

  @override
  String get coinPackageSubtitle => 'แพ็คเกจเหรียญ Codex';

  @override
  String get premiumActivated => 'เปิดใช้งานการเป็นสมาชิกระดับพรีเมียมแล้ว! 🎉';

  @override
  String get giftReceivedTitle => 'ได้รับของขวัญแล้ว! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName ส่ง $senderName เหรียญให้คุณสำหรับ \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'ของขวัญส่งแล้ว ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'คุณส่ง $amount เหรียญให้กับผู้เขียน $amount';
  }

  @override
  String get premiumActiveTitle => 'พรีเมี่ยมแอคทีฟ! 🌟';

  @override
  String get premiumActiveBody =>
      'สมาชิก Codex Premium ของคุณเปิดใช้งานสำเร็จแล้ว ขอบคุณ!';

  @override
  String get coinsLoadedTitle => 'โหลดเหรียญแล้ว 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount เพิ่มเหรียญในบัญชีของคุณ มีความสุขในการอ่าน!';
  }

  @override
  String get editorsChoiceDesc => 'ต้องอ่านลองดูอย่างแน่นอน';

  @override
  String get channels => 'ช่อง';

  @override
  String get createChannel => 'สร้างช่อง';

  @override
  String get channelDesc => 'คำอธิบาย';

  @override
  String get channelNameHint => 'เช่น ชมรมหนังสือ';

  @override
  String get joinChannel => 'เข้าร่วมช่อง';

  @override
  String get channelMembers => 'สมาชิก';

  @override
  String get noChannels => 'ยังไม่มีช่อง. สร้างหนึ่ง!';

  @override
  String get createChannelTitle => 'สร้างช่อง';

  @override
  String get noPinnedMessages => 'ไม่มีข้อความที่ปักหมุด';

  @override
  String pinnedBy(String senderName) {
    return 'ปักหมุดโดย $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'โหมดช้าทำงานอยู่ กรุณารอสักครู่ ${seconds}s';
  }

  @override
  String get uploadingMedia => 'กำลังอัปโหลดสื่อ...';

  @override
  String get shareImage => 'แบ่งปันรูปภาพ';

  @override
  String get shareVideo => 'แบ่งปันวิดีโอ';

  @override
  String get camera => 'กล้อง';

  @override
  String get moderationSettings => 'การตั้งค่าการกลั่นกรอง';

  @override
  String get slowMode => 'โหมดช้า';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s เวลารอระหว่างข้อความ';
  }

  @override
  String get selectDuration => 'เลือกระยะเวลา';

  @override
  String userMutedFor(String duration) {
    return 'ผู้ใช้ปิดเสียงสำหรับ $duration';
  }

  @override
  String get myProfile => 'โปรไฟล์ของฉัน';

  @override
  String get promoteToAdmin => 'เลื่อนระดับเป็นผู้ดูแลระบบ';

  @override
  String get demoteAdmin => 'ลบผู้ดูแลระบบ';

  @override
  String get muteUser => 'ปิดเสียง';

  @override
  String get kick => 'เตะ';

  @override
  String get ban => 'บ้าน';

  @override
  String get unpinMessage => 'เลิกปักหมุดข้อความ';

  @override
  String get pinMessage => 'ปักหมุดข้อความ';

  @override
  String welcomeToRoom(String roomName) {
    return 'ยินดีต้อนรับสู่ห้อง # $roomName!';
  }

  @override
  String get startConversation => 'เริ่มการสนทนา';

  @override
  String get typeToSearch => 'พิมพ์เพื่อค้นหา';

  @override
  String noResultsFor(String query) {
    return 'ไม่มีผลลัพธ์สำหรับ \"$query\"';
  }

  @override
  String get changePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get oldPassword => 'รหัสผ่านเก่า';

  @override
  String get newPassword => 'รหัสผ่านใหม่';

  @override
  String get passwordRequired => 'ต้องใช้รหัสผ่าน';

  @override
  String get incorrectPassword => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String get passwordUpdated => 'อัปเดตรหัสผ่านเรียบร้อยแล้ว';

  @override
  String enterRoomPassword(String roomName) {
    return 'ใส่รหัสผ่านสำหรับ #$roomName';
  }

  @override
  String get textChannels => 'ช่องข้อความ';

  @override
  String get createTextChannel => 'สร้างช่องข้อความ';

  @override
  String get textChannel => 'ช่องข้อความ';

  @override
  String get lockedChannel => 'ช่องที่ถูกล็อค (เข้ารหัส)';

  @override
  String get editChannel => 'แก้ไขช่อง';

  @override
  String get channelDescription => 'คำอธิบายช่อง';

  @override
  String get members => 'สมาชิก';

  @override
  String get online => 'ออนไลน์';

  @override
  String get offline => 'ออฟไลน์';

  @override
  String get owner => 'เจ้าของ';

  @override
  String get admin => 'ผู้ดูแลระบบ';

  @override
  String slowModeDesc(int seconds) {
    return 'สมาชิกสามารถส่งข้อความทุกๆ $seconds วินาที';
  }

  @override
  String get channelCreated => 'สร้างช่องสำเร็จแล้ว';

  @override
  String get channelDeleted => 'ลบช่องแล้ว';

  @override
  String get deleteChannelConfirm =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบช่องนี้ ไม่สามารถยกเลิกได้';

  @override
  String get leaveChannelConfirm => 'คุณแน่ใจหรือไม่ว่าต้องการออกจากช่องนี้';

  @override
  String get messagePinned => 'ปักหมุดข้อความแล้ว';

  @override
  String get messageUnpinned => 'เลิกปักหมุดข้อความแล้ว';

  @override
  String get searchChannels => 'ค้นหาช่อง';

  @override
  String get searchMembers => 'ค้นหาสมาชิก';

  @override
  String get noMembers => 'ไม่พบสมาชิก';

  @override
  String get gallery => 'แกลเลอรี่';

  @override
  String get copyText => 'คัดลอกข้อความ';

  @override
  String get readingListCreated => 'สร้างรายการเรื่องรออ่านแล้ว';

  @override
  String get readingListDeleted => 'ลบรายการเรื่องรออ่านแล้ว';

  @override
  String get addToReadingList => 'เพิ่มในรายการเรื่องรออ่าน';

  @override
  String get createReadingList => 'สร้างรายการเรื่องรออ่าน';

  @override
  String get publicList => 'สาธารณะ';

  @override
  String get privateList => 'รายการส่วนตัว';

  @override
  String get emptyReadingList => 'เรื่องรออ่านนี้ว่างเปล่า';

  @override
  String get join => 'เข้าร่วม';

  @override
  String get required => 'จำเป็น';

  @override
  String get closeSearch => 'ปิดการค้นหา';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'ดูรายการเรื่องรออ่าน \'$listName\' ที่ฉันทำใน Codex! มีเรื่องราวดีๆ $listName';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'รายการเรื่องรออ่าน Codex ของฉัน: $listName';
  }

  @override
  String get noReadingListsCreated => 'คุณยังไม่ได้สร้างรายการใดๆ';

  @override
  String get noPublicReadingLists => 'ไม่มีรายการสาธารณะสำหรับผู้ใช้รายนี้';

  @override
  String get untitledCollection => 'คอลเลกชันที่ไม่มีชื่อ';

  @override
  String get shareList => 'รายการแบ่งปัน';

  @override
  String get addMembers => 'เพิ่มสมาชิก';

  @override
  String get broadcastChannel => 'ช่องออกอากาศ';

  @override
  String get broadcastRoom => 'ห้องออกอากาศ';

  @override
  String get onlyAdminsCanPostInRoom =>
      'มีเพียงผู้ดูแลระบบเท่านั้นที่สามารถโพสต์ในห้องนี้ได้';

  @override
  String get roomCapacity => 'ความจุของห้อง';

  @override
  String get unlimited => 'ไม่จำกัด';

  @override
  String usersCount(int count) {
    return '$count ผู้ใช้';
  }

  @override
  String get roomFull => 'ห้องเต็ม';

  @override
  String get joinRoom => 'เข้าร่วมห้อง';

  @override
  String chapterAge(String age) {
    return 'บทที่ $age';
  }

  @override
  String get synopsis => 'เรื่องย่อ';

  @override
  String get nextBook => 'หนังสือเล่มถัดไป';

  @override
  String get currentlyReading => 'กำลังอ่านอยู่';

  @override
  String get editorsChoiceAction => 'ตัวเลือกของบรรณาธิการ';

  @override
  String matchScore(int score) {
    return '%$score ตรงกัน';
  }

  @override
  String get nearby => 'ใกล้เคียง';

  @override
  String get editMatchProfile => 'แก้ไขโปรไฟล์การแข่งขัน';

  @override
  String get photosMax5 => 'ภาพถ่าย (สูงสุด 6)';

  @override
  String get booksReadCount => 'หนังสืออ่าน';

  @override
  String get favoriteBook => 'หนังสือเล่มโปรด';

  @override
  String get top10Books => 'หนังสือเล่มโปรด';

  @override
  String get bookLabel => 'หนังสือ';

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
  String get publishedANewStory => 'เผยแพร่เรื่องใหม่';

  @override
  String get publishedANewChapter => 'เผยแพร่บทใหม่';

  @override
  String get codexChatTitle => 'พูดคุยกับ Codex';

  @override
  String get codexChatSubtitle => 'สนทนากับตัวละคร';

  @override
  String get codexChatBadge => 'เอไอ';

  @override
  String get codexPreparing => 'กำลังเตรียม Codex...';

  @override
  String get codexActivate => 'เปิดใช้งานโคเด็กซ์';

  @override
  String get codexLoadingInfo =>
      'กำลังดาวน์โหลดเอ็นจิ้น Codex (~ 2.5 GB) นี่เป็นกระบวนการเพียงครั้งเดียวสำหรับการใช้งานออฟไลน์โดยสมบูรณ์';

  @override
  String get codexFirstTimeInfo =>
      'หากต้องการแชทกับตัวละครนี้ ฉันต้องดาวน์โหลด Codex engine ลงในโทรศัพท์ของคุณ (~2.5 GB) เมื่อดาวน์โหลดแล้วจะทำงานได้แบบออฟไลน์ 100%';

  @override
  String get stopDownload => 'หยุดดาวน์โหลด';

  @override
  String get codexOfflineSupport => 'ไม่ต้องใช้อินเทอร์เน็ตหลังจากดาวน์โหลด';

  @override
  String get poweredByCodex => 'ขับเคลื่อนโดย Codex';

  @override
  String get aboutCodex => 'เกี่ยวกับ Codex';

  @override
  String get codexDescription =>
      'Codex เป็นเครื่องมือ AI ที่เป็นเอกสิทธิ์ที่พัฒนาขึ้นสำหรับ Codex Story โดยเฉพาะ การประมวลผลทั้งหมดเกิดขึ้นโดยตรงบนอุปกรณ์ของคุณ';

  @override
  String get codexLabelEngine => '🚀 เครื่องยนต์';

  @override
  String get codexLabelPrivacy => '🔒 ความเป็นส่วนตัว';

  @override
  String get codexLabelInternet => '🌐 อินเตอร์เน็ต';

  @override
  String get codexLabelChat => '💌 แชท';

  @override
  String get codexStatusUnlimitedChat => 'ส่งข้อความได้ไม่จำกัด';

  @override
  String get codexStatusPrivacyInfo => 'ข้อมูลไม่เคยออกจากอุปกรณ์';

  @override
  String get codexStatusNoInternet => 'ไม่จำเป็น (ออฟไลน์โดยสมบูรณ์)';

  @override
  String get codexStatusCheckingDevice => 'กำลังตรวจสอบอุปกรณ์...';

  @override
  String get codexStatusCheckingModel => 'กำลังตรวจสอบไฟล์โมเดล...';

  @override
  String get codexStatusLoadingContext => 'กำลังโหลดบทและบริบทของตัวละคร...';

  @override
  String get codexStatusStartingSession => 'กำลังเริ่มเซสชั่นตัวละคร...';

  @override
  String get codexToChatWith => 'เพื่อสนทนาด้วย';

  @override
  String codexChatHint(String characterName) {
    return 'คุยกับ $characterName...';
  }

  @override
  String get codexModelNotReady => 'ไม่พบไฟล์โมเดล กรุณาดาวน์โหลดก่อน';

  @override
  String get storyWorldTitle => 'เรื่องราวโลก';

  @override
  String get charactersTab => 'ตัวละคร';

  @override
  String get glossaryTab => 'อภิธานศัพท์';

  @override
  String get timelineTab => 'ไทม์ไลน์';

  @override
  String get factionsTab => 'ฝ่าย';

  @override
  String get worldMapTab => 'แผนที่โลก';

  @override
  String get relationMapTab => 'แผนที่ความสัมพันธ์';

  @override
  String get factionName => 'ชื่อฝ่าย';

  @override
  String get factionMotto => 'คำขวัญ';

  @override
  String get factionMottoHint => 'ตัวอย่าง : สามัคคีคือพลัง...';

  @override
  String get factionDescription => 'คำอธิบาย';

  @override
  String get factionColor => 'สี';

  @override
  String get factionMembers => 'สมาชิก';

  @override
  String get addFaction => 'เพิ่มฝ่าย';

  @override
  String get editFaction => 'แก้ไขฝ่าย';

  @override
  String get noFactionsYet => 'ยังไม่มีการเพิ่มกลุ่ม';

  @override
  String get selectMembers => 'เลือกสมาชิก';

  @override
  String memberCount(int count) {
    return '$count สมาชิก';
  }

  @override
  String get addRelation => 'เพิ่มความสัมพันธ์';

  @override
  String get editRelation => 'แก้ไขความสัมพันธ์';

  @override
  String get relationType => 'ประเภท';

  @override
  String get relationRomantic => '❤️โรแมนติก';

  @override
  String get relationEnemy => '⚔️ ศัตรู';

  @override
  String get relationFamily => '👩‍👩‍👧 ครอบครัว';

  @override
  String get relationAlly => '🤝 อัลลี่';

  @override
  String get relationRival => '🔥 คู่แข่ง';

  @override
  String get relationMentor => '🎓 ที่ปรึกษา';

  @override
  String get relationBetrayal => '💔 การทรยศ';

  @override
  String get relationServant => '🛡️คนรับใช้';

  @override
  String get relationPolitical => '🏛️การเมือง';

  @override
  String get relationMysterious => '❓ลึกลับ';

  @override
  String get relationDescription => 'คำอธิบาย';

  @override
  String get relationStrength => 'ความแข็งแกร่งของความสัมพันธ์';

  @override
  String get relationDirection => 'ทิศทาง';

  @override
  String get oneWay => 'วิธีหนึ่ง';

  @override
  String get twoWay => 'สองทาง';

  @override
  String get showAll => 'ทั้งหมด';

  @override
  String get connections => 'การเชื่อมต่อ';

  @override
  String get noRelationsYet => 'ยังไม่มีการเพิ่มความสัมพันธ์ของตัวละคร';

  @override
  String get selectCharacter => 'เลือกตัวละคร';

  @override
  String get fromCharacter => 'จาก';

  @override
  String get toCharacter => 'ถึง';

  @override
  String get characterStatus => 'สถานะ';

  @override
  String get statusAlive => 'ยังมีชีวิตอยู่';

  @override
  String get statusDead => 'ตายแล้ว';

  @override
  String get statusMissing => 'หายไป';

  @override
  String get statusUnknown => 'ไม่ทราบ';

  @override
  String get firstAppearance => 'การปรากฏตัวครั้งแรก';

  @override
  String get firstAppearanceHint => 'ตัวอย่าง: บทที่ 3';

  @override
  String get personalityTraits => 'ลักษณะบุคลิกภาพ';

  @override
  String get addTrait => 'เพิ่มลักษณะ';

  @override
  String get traitName => 'ชื่อลักษณะ';

  @override
  String get traitNameHint => 'ตัวอย่าง: ความกล้าหาญ';

  @override
  String get traitValue => 'ค่า (1-10)';

  @override
  String get characterGallery => 'แกลเลอรี่ตัวละคร';

  @override
  String get addImage => 'เพิ่มรูปภาพ';

  @override
  String get characterProfile => 'โปรไฟล์ตัวละคร';

  @override
  String get worldMap => 'แผนที่โลก';

  @override
  String get uploadMap => 'อัพโหลดแผนที่';

  @override
  String get addPin => 'เพิ่มพิน';

  @override
  String get editPin => 'แก้ไขพิน';

  @override
  String get pinTitle => 'ชื่อสถานที่';

  @override
  String get pinDescription => 'คำอธิบายสถานที่';

  @override
  String get noPinsYet => 'ยังไม่มีการเพิ่มพิน';

  @override
  String get noMapYet => 'ยังไม่ได้อัพโหลดแผนที่โลก';

  @override
  String get tapToAddPin => 'แตะบนแผนที่เพื่อเพิ่มหมุด';

  @override
  String get authorControls => 'การควบคุมผู้เขียน';

  @override
  String get visibilitySettings => 'การตั้งค่าการมองเห็น';

  @override
  String get hideItem => 'ซ่อน';

  @override
  String get showItem => 'แสดง';

  @override
  String get spoilerProtection => 'การป้องกันสปอยเลอร์';

  @override
  String get visibleAfterChapter => 'มองเห็นได้หลังจากบท';

  @override
  String get worldStats => 'สถิติโลก';

  @override
  String get hiddenItems => 'รายการที่ซ่อนอยู่';

  @override
  String get visibleItems => 'รายการที่มองเห็นได้';

  @override
  String get exploreWorld => 'สำรวจโลก';

  @override
  String get worldBuilding => 'อาคารโลก';

  @override
  String get noContentYet => 'ยังไม่มีเนื้อหาเพิ่ม';

  @override
  String get writeToCreateStory => 'เขียนเพื่อสร้างเรื่องราว';

  @override
  String get recordToCreateStory => 'บันทึกเพื่อสร้างเรื่องราว';

  @override
  String get voiceNoteManagementDesc =>
      'มีบันทึกเสียงแนบมากับเรื่องราวของคุณ คุณอยากจะทำอะไร?';

  @override
  String get draftAutoLoaded => 'โหลดแบบร่างอัตโนมัติแล้ว';

  @override
  String get draftFound => 'พบฉบับร่างแล้ว';

  @override
  String get draftRestoreQuestion =>
      'คุณมีฉบับร่างที่ยังไม่ได้บันทึก คุณต้องการที่จะโหลดมัน?';

  @override
  String get noDelete => 'ไม่ ลบ';

  @override
  String get yesLoad => 'ใช่แล้ว โหลดเลย';

  @override
  String get selectHint => 'เลือก...';

  @override
  String get currentMembers => 'สมาชิกปัจจุบัน';

  @override
  String get charactersCount => 'นับตัวอักษร';

  @override
  String get wordCountLabel => 'นับคำ';

  @override
  String get overview => 'ภาพรวม';

  @override
  String get analytics => 'การวิเคราะห์';

  @override
  String get quickLook => 'ดูด่วน';

  @override
  String get likesNoun => 'ชอบ';

  @override
  String get commentsNoun => 'ความคิดเห็น';

  @override
  String get libraryNoun => 'ห้องสมุด';

  @override
  String get authorNoteTab => 'หมายเหตุของผู้เขียน';

  @override
  String get storyTip => 'เคล็ดลับเรื่องราว';

  @override
  String get dashboardAuthorNoteDesc =>
      'ตรวจสอบให้แน่ใจว่าภาพหน้าปกของคุณมีคุณภาพสูง ผู้อ่านคลิกปกที่น่าสนใจเพิ่มขึ้น 40%';

  @override
  String get formatInteractive => 'เรื่องราวแบบโต้ตอบ';

  @override
  String get formatStandard => 'มาตรฐาน';

  @override
  String get interactiveStoryDesc =>
      'สร้างนิยายเชิงโต้ตอบที่มีเส้นทางแตกแขนงและตอนจบที่แตกต่างกันตามตัวเลือกของผู้อ่าน';

  @override
  String get standardStoryDesc =>
      'ประสบการณ์การอ่านเชิงเส้นแบบดั้งเดิมที่เขียนทีละบท';

  @override
  String get nodes => 'โหนด';

  @override
  String get roadmap => 'แผนการทำงาน';

  @override
  String get howToWriteInteractive => 'จะเขียนเรื่องราวเชิงโต้ตอบได้อย่างไร?';

  @override
  String get howToWriteStep1Title => 'สร้างโหนดเริ่มต้น';

  @override
  String get howToWriteStep1Desc =>
      'โหนดแรกที่คุณเพิ่มจะกลายเป็นจุดเริ่มต้นของเรื่องราว';

  @override
  String get howToWriteStep2Title => 'เขียนข้อความเรื่องราว';

  @override
  String get howToWriteStep2Desc => 'เขียนย่อหน้าที่ผู้อ่านจะเห็นภายในโหนด';

  @override
  String get howToWriteStep3Title => 'เพิ่มตัวเลือกการตัดสินใจ';

  @override
  String get howToWriteStep3Desc =>
      'เพิ่มปุ่มเช่น \'ไปทางซ้าย\', \'ไปทางขวา\' สำหรับผู้อ่าน';

  @override
  String get howToWriteStep4Title => 'เชื่อมโยงโหนดเข้าด้วยกัน';

  @override
  String get howToWriteStep4Desc =>
      'เลือกว่าการตัดสินใจแต่ละครั้งจะนำไปสู่โหนดใด';

  @override
  String get howToWriteStep5Title => 'กำหนดจุดสิ้นสุด';

  @override
  String get howToWriteStep5Desc =>
      'ทำเครื่องหมายโหนดที่เรื่องราวจบลงเป็น \'จุดสิ้นสุด\'';

  @override
  String get gotItClose => 'เข้าใจแล้ว ปิดเลย';

  @override
  String get totalNodes => 'โหนดทั้งหมด';

  @override
  String get endPoints => 'จุดสิ้นสุด';

  @override
  String get noChoiceNodes => 'ไม่มีทางเลือก';

  @override
  String get unlinkedOptions => 'ยกเลิกการลิงก์แล้ว';

  @override
  String get fullyLinked => 'เชื่อมโยงอย่างเต็มที่';

  @override
  String get missingLink => 'ลิงค์หายไป';

  @override
  String get noOptions => 'ไม่มีตัวเลือก';

  @override
  String get endNode => 'โหนดสิ้นสุด';

  @override
  String get unlinked => 'ยกเลิกการลิงก์แล้ว';

  @override
  String get notSet => 'ไม่ได้ตั้งค่า';

  @override
  String nodeOptions(int count) {
    return 'ตัวเลือก: $count';
  }

  @override
  String get deleteNodeWarning =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบโหนดนี้และตัวเลือกที่เชื่อมโยง';

  @override
  String get treeStartNode => 'เริ่มโหนด';

  @override
  String get treeNormalNode => 'โหนดปกติ';

  @override
  String get treeEndNode => 'โหนดสิ้นสุด';

  @override
  String get treeWarning => 'หายไป/ผิดพลาด';

  @override
  String routeTo(String target) {
    return 'เป้าหมาย: $target';
  }

  @override
  String get nodeEditor => 'ตัวแก้ไขโหนด';

  @override
  String get addNode => 'เพิ่มโหนดใหม่';

  @override
  String get editNode => 'แก้ไขโหนด';

  @override
  String get nodeTitle => 'ชื่อโหนด';

  @override
  String get nodeContent => 'เนื้อหาเรื่องราว';

  @override
  String get nodeTitleHint => 'ตัวอย่าง: ป่าแห่งความมืด';

  @override
  String get nodeContentHint =>
      'จะเกิดอะไรขึ้นในภาคนี้ของเรื่อง? อธิบายเหตุการณ์...';

  @override
  String get nodeIsEnd => 'นี่คือจุดสิ้นสุดใช่ไหม';

  @override
  String get nodeIsEndDesc =>
      'หากเลือก จะไม่มีตัวเลือกให้และเรื่องราวก็จบลงที่นี่';

  @override
  String get options => 'ตัวเลือก';

  @override
  String get addOption => 'เพิ่มตัวเลือก';

  @override
  String get optionTextHint => 'ตัวอย่าง :เข้าไปในป่าให้ลึกยิ่งขึ้น';

  @override
  String get targetNodeNotSet => 'ไม่ได้ตั้งค่าโหนดเป้าหมาย';

  @override
  String targetNodeSet(String target) {
    return 'เป้าหมาย: $target';
  }

  @override
  String get selectTargetNode => 'เลือกโหนดเป้าหมาย';

  @override
  String get nodeStartStart => 'เริ่มต้นใหม่';

  @override
  String nodeTransitions(int count) {
    return 'ขั้นตอนที่ $count';
  }

  @override
  String get decisionRequired => 'การตัดสินใจที่จำเป็น:';

  @override
  String get noOptionForReader => 'ไม่มีการเพิ่มตัวเลือกสำหรับผู้อ่านที่นี่';

  @override
  String get optionNotLinked => 'ตัวเลือกนี้ยังไม่ได้เชื่อมโยงกับโหนดใดๆ!';

  @override
  String get storyEnd => 'ตอนจบ';

  @override
  String storyEndSteps(int count) {
    return 'คุณมาถึงจุดสิ้นสุดนี้ใน $count ขั้นตอน!';
  }

  @override
  String get storyEndChoices => 'ทางเลือกของคุณนำคุณไปสู่จุดจบนี้';

  @override
  String get playAgainDiff => 'เล่นอีกครั้งด้วยตัวเลือกที่แตกต่างกัน';

  @override
  String get badgeInteractive => 'โต้ตอบ';

  @override
  String get badgeDuet => 'ดูเอต';

  @override
  String get badgeAudioBook => 'หนังสือเสียง';

  @override
  String get likeLoginRequired => 'คุณต้องเข้าสู่ระบบเพื่อที่จะชอบ';

  @override
  String get giftLoginRequired => 'คุณต้องเข้าสู่ระบบเพื่อส่งของขวัญ';

  @override
  String giftSentSuccess(int amount) {
    return '$amount เหรียญส่งถึงผู้เขียนแล้ว! ขอบคุณ 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'ไม่สามารถส่งของขวัญ: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'เกิดข้อผิดพลาด: $error';
  }

  @override
  String get targetNodeNotFound => 'ไม่พบโหนดเป้าหมาย';

  @override
  String get noDataFound => 'ไม่พบข้อมูล';

  @override
  String get goBack => 'กลับไป';

  @override
  String welcomeUser(String name) {
    return 'ยินดีต้อนรับ $name';
  }

  @override
  String get writeJourneyReady =>
      'วันนี้คุณทำอะไรได้บ้างบนเส้นทางการเป็นนักเขียนของคุณ?';

  @override
  String get coAuthors => 'ผู้เขียนร่วม';

  @override
  String get addCoAuthor => 'เพิ่ม';

  @override
  String get noCoAuthorsYet => 'ยังไม่มีผู้เขียนร่วม';

  @override
  String get searchUserHint => 'ค้นหาด้วยชื่อผู้ใช้...';

  @override
  String get coAuthorInviteTitle => 'คำเชิญผู้เขียนร่วม';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName เพิ่มคุณเป็นผู้เขียนร่วมในเรื่อง \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'เรื่องราวที่ไม่มีชื่อ';

  @override
  String get anonymousWriter => 'นักเขียน';

  @override
  String currentlyEditing(String name) {
    return 'กำลังแก้ไข: $name';
  }

  @override
  String get unnamedCoAuthor => 'ผู้เขียนร่วม';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'เราขอแนะนำให้ปล่อยให้ Codex Originals ว่างอย่างน้อย 3 บท หากผู้อ่านเพลิดเพลินกับบทแรก พวกเขาจะต้องการซื้อเรื่องที่เหลือ';

  @override
  String get swipeUpForNextCody => 'ปัดขึ้นเพื่อดู Cody\'s ถัดไป';

  @override
  String get featuresSection => 'คุณสมบัติ';

  @override
  String get codexWrapped => 'ห่อ Codex';

  @override
  String get codexWrappedDesc => 'สรุปการอ่านประจำปีของคุณ';

  @override
  String get readingChallenges => 'ความท้าทายในการอ่าน';

  @override
  String get readingChallengesDesc => 'ตั้งเป้าหมายการอ่านของคุณ';

  @override
  String get writingStreak => 'การเขียนแนว';

  @override
  String get writingStreakDesc => 'ติดตามนิสัยการเขียนประจำวันของคุณ';

  @override
  String get bookClubs => 'ชมรมหนังสือ';

  @override
  String get bookClubsDesc => 'อ่านและหารือร่วมกัน';

  @override
  String get writingMarathon => 'การเขียนมาราธอน';

  @override
  String get writingMarathonDesc => 'กิจกรรมสไตล์ NaNoWriMo';

  @override
  String get wrappedLoading => 'สรุปปีของคุณ...';

  @override
  String get wrappedNoData => 'ข้อมูลยังไม่เพียงพอ';

  @override
  String get wrappedNoDataDesc =>
      'อ่านและเขียนต่อไปเพื่อปลดล็อค Codex Wrapped ของคุณ!';

  @override
  String get wrappedSwipe => 'ปัด';

  @override
  String wrappedYourYear(int year) {
    return '$year เป็นปีของคุณ!';
  }

  @override
  String get wrappedStoriesRead => 'เรื่องราวที่อ่าน';

  @override
  String get wrappedTopGenre => 'ประเภทยอดนิยม';

  @override
  String get wrappedTopGenreDesc => 'ประเภทที่ขโมยหัวใจของคุณ';

  @override
  String get wrappedReadingTime => 'เวลาอ่านทั้งหมด';

  @override
  String get wrappedReadingTimeDesc => 'ชั่วโมงใช้เวลาดำดิ่งสู่เรื่องราวต่างๆ';

  @override
  String get wrappedWordsRead => 'คำว่ามาราธอน';

  @override
  String get wrappedWordsReadDesc => 'คำที่อ่าน';

  @override
  String get wrappedWriterSoul => 'จิตวิญญาณของนักเขียน';

  @override
  String get wrappedWriterSoulDesc => 'คำที่เขียน';

  @override
  String wrappedPercentile(int percentile) {
    return 'คุณอยู่ในอันดับสูงสุด $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'ในหมู่ผู้อ่าน Codex';

  @override
  String get wrappedLongestStreak => 'สตรีคที่ยาวที่สุด';

  @override
  String get wrappedLongestStreakDesc => 'วันเขียนติดต่อกัน - ยอดเยี่ยมมาก!';

  @override
  String get quizTitle => 'คุณเป็นตัวละครตัวไหน?';

  @override
  String get quizDesc => 'ทำแบบทดสอบบุคลิกภาพ!';

  @override
  String get quizYouAre => 'คุณคือ...';

  @override
  String quizShareText(String name) {
    return 'ฉันได้ $name! คุณเป็นตัวละครตัวไหน? #โคเด็กซ์';
  }

  @override
  String get quizChatBtn => 'แชท';

  @override
  String get quoteStudioTitle => 'บัตรใบเสนอราคา';

  @override
  String get quoteStudioShareBtn => 'แบ่งปัน';

  @override
  String get quoteCardTitle => 'บัตรใบเสนอราคา';

  @override
  String get quoteShare => 'แบ่งปัน';

  @override
  String get challengesTitle => 'ความท้าทายในการอ่าน';

  @override
  String get challengesEmpty => 'ยังไม่มีการตั้งเป้าหมาย';

  @override
  String get challengesEmptyDesc =>
      'ตั้งเป้าหมายการอ่านเพื่อเพิ่มแรงจูงใจของคุณ!';

  @override
  String get challengesAddGoal => 'เพิ่มเป้าหมาย';

  @override
  String get challengesPickGoal => 'เลือกเป้าหมาย';

  @override
  String get challengesSetTarget => 'ตั้งเป้าหมายของคุณ';

  @override
  String challengesGoalSet(int target) {
    return 'เป้าหมายที่ตั้งไว้: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year เป้าหมายการอ่าน';
  }

  @override
  String get challengeGenreExplorer => 'ประเภทนักสำรวจ';

  @override
  String get challengeNewAuthors => 'การค้นพบผู้แต่งใหม่';

  @override
  String get challengeReadingMarathon => 'การอ่านมาราธอน';

  @override
  String get challengeChapterHunter => 'บทที่ฮันเตอร์';

  @override
  String get streakTitle => 'การเขียนแนว';

  @override
  String get streakDaysInRow => 'วันติดต่อกัน';

  @override
  String streakLongest(int days) {
    return 'ยาวที่สุด: $days วัน';
  }

  @override
  String get streakCalendar => 'การเขียนปฏิทิน';

  @override
  String get streakDailyGoal => 'เป้าหมายรายวัน';

  @override
  String get streakRecordStreak => 'บันทึกสตรีค';

  @override
  String get streakFreezing => 'สตรีคค้าง!';

  @override
  String get streakFreezingDesc =>
      'วันนี้คุณไม่ได้เขียน ช่วยชีวิตสตรีคของคุณเพื่อรับ 10 เหรียญ!';

  @override
  String get streakRescue => 'กู้ภัย';

  @override
  String get streakRescued => 'สตรีครอดแล้ว! 🔥';

  @override
  String get streakNotEnoughCoins => 'เหรียญไม่พอ.';

  @override
  String get streakLessLabel => 'น้อยลง';

  @override
  String get streakMoreLabel => 'เพิ่มเติม';

  @override
  String get streakWords => 'คำพูด';

  @override
  String get bookClubTitle => 'ชมรมหนังสือ';

  @override
  String get bookClubDiscover => 'ค้นพบ';

  @override
  String get bookClubMine => 'สโมสรของฉัน';

  @override
  String get bookClubCreate => 'สร้างคลับ';

  @override
  String get bookClubJoin => 'เข้าร่วม';

  @override
  String get bookClubJoined => 'เข้าร่วมคลับแล้ว! 🎉';

  @override
  String get bookClubCreated => 'สโมสรสร้างแล้ว! 🎉';

  @override
  String get bookClubNoClubs => 'ยังไม่มีสโมสร. สร้างอันแรก!';

  @override
  String get bookClubNoJoined => 'คุณยังไม่ได้เข้าร่วมคลับใดๆ';

  @override
  String get bookClubName => 'ชื่อสโมสร';

  @override
  String get bookClubDescription => 'คำอธิบาย';

  @override
  String get bookClubStoryId => 'รหัสเรื่องราว (ไม่บังคับ)';

  @override
  String bookClubMembers(int count) {
    return 'สมาชิก $count';
  }

  @override
  String get liveReadingTitle => 'การอ่านสด';

  @override
  String get liveLabel => 'สด';

  @override
  String get liveListeners => 'ผู้ฟัง';

  @override
  String get liveYouAreReading => 'คุณกำลังอ่าน';

  @override
  String get liveYouAreListening => 'การฟัง';

  @override
  String get liveReading => 'คุณกำลังอ่าน';

  @override
  String get liveListening => 'การฟัง';

  @override
  String get liveWriteMsg => 'เขียนข้อความ...';

  @override
  String get liveChatHint => 'พิมพ์ข้อความ...';

  @override
  String get liveSessionEnded => 'เซสชันสิ้นสุดแล้ว';

  @override
  String get betaReaderTitle => 'เลือกผู้อ่านเบต้า';

  @override
  String get betaReaderInfo =>
      'ผู้อ่านที่ได้รับเลือกสามารถอ่านและแสดงความคิดเห็นในบทก่อนที่จะเผยแพร่ คุณสามารถเลือกได้สูงสุด 5 คน';

  @override
  String betaReaderSend(int count) {
    return 'ส่ง ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'ส่งถึงผู้อ่านเบต้า $count แล้ว! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'ไม่พบผู้ติดตาม';

  @override
  String get betaInviteTitle => '⏩ คำเชิญอ่านเบต้า';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'คุณได้รับเชิญให้อ่าน \"$storyTitle\" — $storyTitle ก่อนที่จะเผยแพร่!';
  }

  @override
  String get marathonTitle => 'การเขียนมาราธอน';

  @override
  String get marathonStyle => 'สไตล์ NaNoWriMo';

  @override
  String get marathonActiveEvents => 'กิจกรรมที่ใช้งานอยู่';

  @override
  String get marathonLeaderboard => '🏆 ลีดเดอร์บอร์ด';

  @override
  String get marathonNoEvents => 'ไม่มีกิจกรรมที่กำลังดำเนินอยู่ในขณะนี้';

  @override
  String get marathonComingSoon => 'บิ๊กมาราธอนเริ่มเดือนพฤศจิกายน!';

  @override
  String get marathonJoin => 'เข้าร่วม';

  @override
  String marathonTargetWords(int target) {
    return 'เป้าหมาย: $target คำ';
  }

  @override
  String get marathonJoined => 'คุณเข้าร่วมการวิ่งมาราธอน! ✍️';

  @override
  String get marathonWords => 'คำพูด';

  @override
  String marathonTarget(int count) {
    return 'เป้าหมาย: $count คำ';
  }

  @override
  String marathonWordCount(int count) {
    return '$count คำ';
  }

  @override
  String get giftChapterTitle => '🎁 ของขวัญตอน!';

  @override
  String get giftChapterPrice => 'สำหรับ 5 เหรียญ';

  @override
  String get giftSearchUser => 'ค้นหาผู้ใช้...';

  @override
  String get giftSendBtn => 'ส่ง🎁';

  @override
  String get giftNotEnoughCoins => 'เหรียญไม่พอ.';

  @override
  String get giftAlreadyOwned => 'ผู้ใช้รายนี้เป็นเจ้าของบทนี้แล้ว';

  @override
  String get giftNotifTitle => '🎁 ของขวัญบท!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender มอบบท \"$sender\" ให้คุณ!';
  }

  @override
  String get audioComments => 'ความคิดเห็นเกี่ยวกับเสียง';

  @override
  String get audioCommentsRecord => 'บันทึก';

  @override
  String get audioCommentsStop => 'หยุด';

  @override
  String get audioCommentsEmpty =>
      'ยังไม่มีความคิดเห็นเกี่ยวกับเสียง เป็นคนแรก! 🎙️';

  @override
  String get audioCommentAdded => 'เพิ่มความคิดเห็นเกี่ยวกับเสียงแล้ว!';

  @override
  String get spoilerLabel => '⚠️ สปอยล์ — แตะเพื่อเปิดเผย';

  @override
  String purchaseBuyAll(int price) {
    return 'ซื้อทั้งหมด ($price เหรียญ)';
  }

  @override
  String get purchaseBuyAllDesc => 'ปลดล็อคบททั้งหมดในครั้งเดียว';

  @override
  String get purchaseBuyAllTitle => 'ซื้อทุกบท';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'ปลดล็อคทุกบทเพื่อรับเหรียญ $price หรือไม่ (ส่วนลด 20%!)';
  }

  @override
  String get purchaseBuyBtn => 'ซื้อ';

  @override
  String get purchaseSuccess => 'ปลดล็อคทุกบทแล้ว! 🎉';

  @override
  String get pdfExportTitle => 'ดาวน์โหลดเป็น PDF';

  @override
  String get pdfExportDesc => 'อ่านเรื่องราวแบบออฟไลน์';

  @override
  String get pdfGenerating => 'กำลังสร้าง PDF...';

  @override
  String get pdfGenerateError => 'ไม่สามารถสร้าง PDF ได้';

  @override
  String get voiceMappingTitle => 'การทำแผนที่เสียง';

  @override
  String get voiceMappingSave => 'บันทึก';

  @override
  String get voiceMappingInfo =>
      'เลือกเสียงที่แตกต่างกันสำหรับตัวละครแต่ละตัว ในระหว่างการอ่าน TTS บทสนทนาจะถูกอ่านด้วยเสียงที่แมปไว้';

  @override
  String get voiceMappingSaved => 'บันทึกการแมปเสียงแล้ว! 🎙️';

  @override
  String get voiceMappingNarrator => 'ผู้บรรยาย';

  @override
  String get fanficLabel => 'แฟนฟิคชั่น';

  @override
  String get fanficOriginalStory => 'เรื่องราวดั้งเดิม';

  @override
  String get fanficBadge => 'แฟนฟิคชั่น';

  @override
  String get fanficCreateLabel => 'นี่มันแฟนฟิคเหรอ?';

  @override
  String get fanficSelectOriginal => 'เลือกเรื่องราวดั้งเดิม';

  @override
  String get storyViews => 'จำนวนการดู';

  @override
  String get storyLikes => 'ชอบ';

  @override
  String get storyStatus => 'สถานะ';

  @override
  String get storyCompleted => 'เสร็จสิ้น';

  @override
  String get storyOngoing => 'กำลังดำเนินการอยู่';

  @override
  String get storyCopyright => 'ลิขสิทธิ์';

  @override
  String get storyAllRightsReserved => 'สงวนลิขสิทธิ์';

  @override
  String get storyTargetAudience => 'กลุ่มเป้าหมาย';

  @override
  String get storyGeneral => 'ทั่วไป';

  @override
  String storyChapter(int num) {
    return 'บทที่ $num';
  }

  @override
  String get settingsLibrary => 'ห้องสมุด';

  @override
  String get editorPicksManagement => 'การจัดการคัดสรรโดยบรรณาธิการ';

  @override
  String get editorPicksAddList => 'เพิ่มรายการ';

  @override
  String get editorPicksCreateNew => 'สร้างใหม่';

  @override
  String get editorPicksShowOnHome => 'แสดงบนหน้าแรก';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'เมื่อปิดฟีเจอร์นี้ รายการที่เลือกจะไม่ปรากฏบนหน้าแรก';

  @override
  String get editorPicksNoneYet => 'ยังไม่มีการคัดสรรของบรรณาธิการ';

  @override
  String get editorPicksGetStarted =>
      'เริ่มต้นด้วย \"เพิ่มรายการ\" หรือ \"สร้างใหม่\"';

  @override
  String get editorPicksUntitled => 'ไม่มีชื่อ';

  @override
  String get editorPicksUnknown => 'ไม่ทราบ';

  @override
  String editorPicksStoryCount(int count) {
    return '$count เรื่องราว';
  }

  @override
  String get editorPicksDeactivate => 'ปิดการใช้งาน';

  @override
  String get editorPicksActivate => 'เปิดใช้งาน';

  @override
  String get editorPicksChangePriority => 'เปลี่ยนลำดับความสำคัญ';

  @override
  String get editorPicksEdit => 'แก้ไข';

  @override
  String get editorPicksDeleteLabel => 'ลบ';

  @override
  String get editorPicksPriorityHint => 'ลำดับความสำคัญ (สูงกว่า = บนสุด)';

  @override
  String get editorPicksCancel => 'ยกเลิก';

  @override
  String get editorPicksSave => 'บันทึก';

  @override
  String get editorPicksDeleteTitle => 'ลบการเลือก';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" จะถูกลบ คุณแน่ใจเหรอ?';
  }

  @override
  String get editorPicksDeleteButton => 'ลบ';

  @override
  String get editorPicksImportPublicLists => 'นำเข้ารายการสาธารณะ';

  @override
  String get editorPicksNoPublicLists => 'ไม่พบรายการเรื่องรออ่านสาธารณะ';

  @override
  String get editorPicksUnnamed => 'ไม่มีชื่อ';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator เรื่องราว';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return 'เพิ่ม \"$title\" ในรายการคัดสรรของบรรณาธิการแล้ว!';
  }

  @override
  String get editorPicksDefaultCurator => 'บรรณาธิการ Codex';

  @override
  String get editorPicksNewPickTitle => 'คัดสรรโดยบรรณาธิการใหม่';

  @override
  String get editorPicksTitleLabel => 'ชื่อเรื่อง';

  @override
  String get editorPicksTitleHint => 'สำหรับวันฝนตก...';

  @override
  String get editorPicksCuratorLabel => 'ชื่อบรรณาธิการ';

  @override
  String get editorPicksCoverUrlLabel => 'URL หน้าปก (ไม่บังคับ)';

  @override
  String get editorPicksTagsLabel => 'แท็ก (คั่นด้วยเครื่องหมายจุลภาค)';

  @override
  String get editorPicksTagsHint => 'โรแมนติกการผจญภัย';

  @override
  String get editorPicksCreateButton => 'สร้าง';

  @override
  String get editorPicksCreatedSuccess => 'สร้างตัวเลือกใหม่แล้ว!';

  @override
  String get editorPicksEditTitle => 'แก้ไขการเลือก';

  @override
  String get editorPicksCoverUrlShort => 'URL หน้าปก';

  @override
  String get editorPicksTagsShortLabel => 'แท็ก (ลูกน้ำ)';

  @override
  String get editorPicksUpdateButton => 'อัปเดต';

  @override
  String get editorPicksSectionTitle => 'คัดสรรโดยบรรณาธิการ';

  @override
  String get storyDnaTitle => 'DNA เรื่องราวของคุณ';

  @override
  String get storyDnaSubtitle => 'นิสัยการอ่านของคุณ';

  @override
  String get writerStories => 'เรื่องราว';

  @override
  String get writerReads => 'อ่าน';

  @override
  String get writerFollowers => 'ผู้ติดตาม';

  @override
  String get searchInStories => 'ค้นหาในเรื่องราว...';

  @override
  String get collaboratorsTab => 'ผู้ทำงานร่วมกัน';

  @override
  String get quickActions => 'การดำเนินการด่วน';

  @override
  String get previewAction => 'ดูตัวอย่าง';

  @override
  String get finishAction => 'เสร็จสิ้น';

  @override
  String get continueAction => 'ดำเนินการต่อ';

  @override
  String get mapTab => 'แผนที่';

  @override
  String get relationsTab => 'ความสัมพันธ์';

  @override
  String get detailedAnalysis => 'การวิเคราะห์โดยละเอียด';

  @override
  String get analyticsSubtitle => 'ค้นพบการแสดงเรื่องราวและผู้ชมของคุณ';

  @override
  String get editMetadata => 'แก้ไขข้อมูลเมตา';

  @override
  String get markAsCompleted => 'ทำเครื่องหมายว่าเสร็จสมบูรณ์';

  @override
  String get markAsOngoing => 'ทำเครื่องหมายว่ากำลังดำเนินอยู่';

  @override
  String get dangerZone => 'โซนอันตราย';

  @override
  String get deleteStoryPermanently => 'ลบเรื่องราวอย่างถาวร';

  @override
  String get globalRanking => 'การจัดอันดับทั่วโลก';

  @override
  String get newAudioChapterTitle => 'บทเสียงใหม่';

  @override
  String get untitledStory => 'ไม่มีชื่อเรื่อง';

  @override
  String get anAuthor => 'ผู้เขียน';

  @override
  String get tapToContinue => 'แตะเพื่อดำเนินการต่อ';

  @override
  String get deleteDraft => 'ลบฉบับร่าง';

  @override
  String get deleteDraftConfirm =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบฉบับร่างนี้อย่างถาวร';

  @override
  String get deleteAction => 'ลบ';

  @override
  String get analysisTab => 'การวิเคราะห์';

  @override
  String get notEnoughChaptersForAnalysis => 'บทวิเคราะห์ไม่เพียงพอ';

  @override
  String get engagementScore => 'คะแนนการมีส่วนร่วม';

  @override
  String get readingConsistency => 'ความสม่ำเสมอในการอ่าน';

  @override
  String get chapterTransitionRate => 'อัตราการเปลี่ยนบท (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'ช$number';
  }

  @override
  String get manageSubscription => 'จัดการการสมัครสมาชิก';

  @override
  String get mySubscribers => 'สมาชิกของฉัน';

  @override
  String get mySubscribersDesc => 'ดูสมาชิกของคุณ';

  @override
  String get appearance => 'ลักษณะที่ปรากฏ';

  @override
  String get mySubscriptionsTitle => 'การสมัครของฉัน';

  @override
  String get webVersionBeta => 'เวอร์ชันเว็บ (เบต้า)';

  @override
  String get webServer => 'เว็บเซิร์ฟเวอร์';

  @override
  String webServerRunning(String url) {
    return 'วิ่ง: $url';
  }

  @override
  String get webServerDesc =>
      'เขียนเรื่องราวของคุณจากเบราว์เซอร์เดสก์ท็อปของคุณ';

  @override
  String get addressCopied => 'คัดลอกที่อยู่ไปยังคลิปบอร์ดแล้ว!';

  @override
  String get webVersionTitle => 'เวอร์ชันเว็บ Codex';

  @override
  String get betaLabel => 'เบต้า';

  @override
  String get webVersionDesc =>
      'เวอร์ชันเว็บ Codex ขณะนี้อยู่ในรุ่นเบต้าและอยู่ระหว่างการพัฒนา คุณลักษณะนี้มีให้สำหรับผู้เขียนที่ใช้แอปเท่านั้น';

  @override
  String get whyWebVersion => 'ทำไมต้องใช้เวอร์ชันเว็บ?';

  @override
  String get webFeature1 =>
      'เขียนได้อย่างสะดวกสบายบนหน้าจอขนาดใหญ่ — ใช้หน้าจอกว้างของเดสก์ท็อปและแป้นพิมพ์แบบเต็มเพื่อเขียนเรื่องราวของคุณได้อย่างมีประสิทธิภาพมากขึ้น';

  @override
  String get webFeature2 =>
      'การซิงโครไนซ์ทันที - ทุกสิ่งที่คุณเขียนบนโทรศัพท์หรือเว็บจะปรากฏบนแพลตฟอร์มอื่นทันที';

  @override
  String get webFeature3 =>
      'ประสบการณ์การเขียนแบบมืออาชีพ — ยกระดับประสบการณ์นักเขียนของคุณไปอีกระดับด้วยตัวแก้ไขที่กว้างขึ้น แถบเครื่องมือขั้นสูง และอินเทอร์เฟซที่ปรับแต่งบนเดสก์ท็อป';

  @override
  String get connectionInfo => 'ข้อมูลการเชื่อมต่อ';

  @override
  String get connectionDesc =>
      'เปิดที่อยู่ด้านบนในเบราว์เซอร์ของคอมพิวเตอร์ของคุณ โทรศัพท์และคอมพิวเตอร์ของคุณต้องอยู่ในเครือข่าย Wi-Fi เดียวกัน';

  @override
  String get betaWarning =>
      'คุณสมบัติบางอย่างอาจถูกจำกัดในช่วงเบต้า หรืออาจเกิดข้อผิดพลาดที่ไม่คาดคิด รองรับ 13 ภาษาที่แตกต่างกัน แต่อาจมีการแปลหายไป ความคิดเห็นของคุณมีค่ามากสำหรับเรา';

  @override
  String get okButton => 'ตกลง';

  @override
  String get themeTitle => 'ธีม';

  @override
  String get themeLight => 'เบา';

  @override
  String get themeDark => 'มืด';

  @override
  String get themeSystem => 'ระบบ';

  @override
  String get chooseTheme => 'เลือกธีม';

  @override
  String get followDeviceSetting => 'ทำตามการตั้งค่าอุปกรณ์';

  @override
  String get brightTheme => 'ธีมที่สดใส';

  @override
  String get darkThemeDesc => 'ธีมสีเข้ม';

  @override
  String get wrappedTotalReadTime => 'เวลาอ่านทั้งหมด';

  @override
  String get wrappedReadHoursDesc => 'ชั่วโมงดำดิ่งสู่เรื่องราว';

  @override
  String get wrappedWordMarathon => 'คำว่ามาราธอน';

  @override
  String get wrappedAuthorSoul => 'ผู้เขียน โซล';

  @override
  String get wrappedWordsWrittenDesc => 'คำที่เขียน';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'สูงสุด $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'ในหมู่ผู้อ่าน Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days วัน';
  }

  @override
  String get wrappedStreakDesc => 'เขียนต่อเนื่อง — น่าทึ่ง!';

  @override
  String get wrappedKeepExploring => 'สำรวจต่อไป!';

  @override
  String get challengeYearlyBooksDesc => 'ปีนี้คุณจะอ่านกี่เรื่อง?';

  @override
  String get challengeMonthlyGenres => 'ประเภทนักสำรวจ';

  @override
  String get challengeMonthlyGenresDesc =>
      'อ่านเรื่องราวประเภทต่างๆ ในเดือนนี้';

  @override
  String get challengeNewAuthorsDesc => 'ค้นพบผู้เขียนใหม่ในปีนี้';

  @override
  String get challengeReadingHours => 'การอ่านมาราธอน';

  @override
  String get challengeReadingHoursDesc => 'ปีนี้คุณจะอ่านกี่ชั่วโมง?';

  @override
  String get challengeChaptersRead => 'บทที่ฮันเตอร์';

  @override
  String get challengeChaptersReadDesc => 'ปีนี้คุณจะอ่านจบกี่บท?';

  @override
  String get challengeTypeTitle1 => 'เป้าหมายการอ่านประจำปี';

  @override
  String get challengeTypeTitle2 => 'ประเภทนักสำรวจ';

  @override
  String get challengeTypeTitle3 => 'การค้นพบผู้แต่งใหม่';

  @override
  String get challengeTypeTitle4 => 'การอ่านมาราธอน';

  @override
  String get challengeTypeTitle5 => 'บทที่ฮันเตอร์';

  @override
  String get challengeTypeDesc1 => 'อ่านเรื่องราว';

  @override
  String get challengeTypeDesc2 => 'ค้นพบแนวเพลงที่แตกต่าง';

  @override
  String get challengeTypeDesc3 => 'ค้นพบผู้เขียนใหม่';

  @override
  String get challengeTypeDesc4 => 'อ่านชั่วโมง';

  @override
  String get challengeTypeDesc5 => 'จบบท';

  @override
  String get bookClubNotStarted => 'ยังไม่ได้เริ่มเลย';

  @override
  String get bookClubDefaultName => 'ชมรมหนังสือ';

  @override
  String get bookClubWeek1 => 'สัปดาห์ที่ 1';

  @override
  String get challengeDefault => 'ความท้าทาย';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'กำลังพิมพ์...';

  @override
  String get startChatConversation => 'ส่งข้อความแรกเพื่อเริ่มการสนทนา';

  @override
  String get chatBubblePost => 'โพสต์';

  @override
  String get chatBubblePostNotFound => 'ไม่พบโพสต์';

  @override
  String get chatBubbleAnonymous => 'ไม่ระบุชื่อ';

  @override
  String get chatBubbleStory => 'เรื่องราว';

  @override
  String get chatBubbleRead => 'อ่าน';

  @override
  String get errorLoadingContent => 'เกิดข้อผิดพลาดในการโหลดเนื้อหา';

  @override
  String get newLikeTitle => 'ใหม่ไลค์!';

  @override
  String chapterWithNumber(int number) {
    return 'บทที่ $number';
  }

  @override
  String get nextChapter => 'บทต่อไป';

  @override
  String get prevChapter => 'บทที่แล้ว';

  @override
  String get shareSelectedText => 'แบ่งปันข้อความที่เลือก';

  @override
  String get selectTextFirst => 'เลือกข้อความก่อน';

  @override
  String get shareAsDiscussionDescription => 'แบ่งปันเป็นโพสต์ในการสนทนา';

  @override
  String get shareStoryToFriendDescription => 'ส่งเรื่องราวเป็นข้อความ';

  @override
  String get selectTextToShare => 'เลือกข้อความที่จะแบ่งปัน';

  @override
  String get autoArrange => 'จัดเรียงอัตโนมัติ';

  @override
  String get factionPowerInfluence => 'ค่าอำนาจและอิทธิพล';

  @override
  String get factionPower => 'พลัง';

  @override
  String get factionInfluence => 'อิทธิพล';

  @override
  String get factionLeader => 'ผู้นำฝ่าย';

  @override
  String get factionLeaderRole => 'ผู้นำ';

  @override
  String get factionNoLeaderSelected => 'ไม่ได้เลือกผู้นำ';

  @override
  String get factionNoLeader => 'ไม่มีผู้นำ';

  @override
  String get factionNoMembers => 'ยังไม่มีสมาชิกในกลุ่มนี้';

  @override
  String factionPowerPercent(String value) {
    return 'พลังฝ่าย: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'อิทธิพล: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'ผู้นำ: $name';
  }

  @override
  String get factionPowerLabel => 'พลัง';

  @override
  String get factionInfluenceLabel => 'อิทธิพล';

  @override
  String get timelineDateLabel => 'วันที่/เวลา';

  @override
  String get mapLoadError => 'ไม่สามารถโหลดแผนที่ได้ (CORS / เครือข่าย)';

  @override
  String get mapCartographyPanel => 'แผงการทำแผนที่';

  @override
  String get mapAllLocations => 'สถานที่ทั้งหมด';

  @override
  String get mapNoLocationsFound => 'ไม่พบสถานที่';

  @override
  String get mapPinLocationType => 'ประเภทสถานที่';

  @override
  String get mapPinDefault => 'จุดมาตรฐาน';

  @override
  String get mapPinCastle => 'ปราสาท/ฐานที่มั่น';

  @override
  String get mapPinCity => 'เมือง / การตั้งถิ่นฐาน';

  @override
  String get mapPinForest => 'ป่าไม้/ภาค';

  @override
  String get mapPinDungeon => 'ดันเจี้ยน / ห้องใต้ดิน';

  @override
  String get mapPinTemple => 'วัด/พื้นที่ศักดิ์สิทธิ์';

  @override
  String get relationTreeView => 'ต้นไม้ครอบครัว';

  @override
  String get relationNetworkView => 'เครือข่ายสัมพันธ์';

  @override
  String generationLevel(int level) {
    return 'รุ่น $level';
  }

  @override
  String get spouse => 'คู่สมรส';

  @override
  String get siblings => 'พี่น้อง';

  @override
  String get descendants => 'ลูกหลาน';

  @override
  String get ancestors => 'บรรพบุรุษ';

  @override
  String get familyTreeTab => 'ต้นไม้ครอบครัว';

  @override
  String get moreFamilyTrees => 'เพิ่มเติม';

  @override
  String get createFamilyTree => 'สร้างแผนภูมิต้นไม้ครอบครัว';

  @override
  String get familyTreeName => 'ชื่อสกุล';

  @override
  String get familyTreeNameHint => 'เช่น ครอบครัวครอว์ลีย์';

  @override
  String get addFamilyMember => 'เพิ่มสมาชิก';

  @override
  String get editFamilyMember => 'แก้ไขสมาชิก';

  @override
  String get memberName => 'ชื่อ';

  @override
  String get memberNameHint => 'ป้อนชื่อบุคคล';

  @override
  String get relatedTo => 'เกี่ยวข้องกับ';

  @override
  String get relationLabelTitle => 'ความสัมพันธ์';

  @override
  String get relationLabelHint => 'เช่น ลูกชาย ลูกสาว คู่สมรส หลาน...';

  @override
  String get familyFounder => 'ผู้ก่อตั้งครอบครัว';

  @override
  String get noFamilyTreesYet => 'ยังไม่มีการสร้างผังครอบครัว';

  @override
  String get noMembersYet =>
      'ยังไม่มีสมาชิกในแผนผังนี้\nเริ่มต้นด้วยการเพิ่มผู้ก่อตั้ง';

  @override
  String get deleteFamilyTree => 'ลบแผนภูมิต้นไม้ครอบครัว';

  @override
  String get deleteMember => 'ลบสมาชิก';

  @override
  String get familyTreeDeleteConfirm =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบแผนภูมิลำดับวงศ์ตระกูลนี้และสมาชิกทั้งหมด';

  @override
  String get memberDeleteConfirm => 'คุณแน่ใจหรือไม่ว่าต้องการลบสมาชิกรายนี้?';

  @override
  String get familyTreeCreated => 'สร้างแผนผังครอบครัวแล้ว';

  @override
  String get selectNone => 'ไม่มี (บรรพบุรุษราก)';

  @override
  String get founderLabel => 'ผู้ก่อตั้ง';

  @override
  String get swipeUpDiscover => 'ปัดขึ้นเพื่อค้นพบ';

  @override
  String get postSaved => 'บันทึกโพสต์แล้ว!';

  @override
  String get postUnsaved => 'โพสต์ถูกลบออกจากที่บันทึกไว้';

  @override
  String dailySwipesRemaining(int count) {
    return 'ปัดไปทางซ้ายทุกวัน: $count';
  }

  @override
  String get matchEveryone => 'ทุกคน';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'ความสนใจร่วมกัน: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'นิยายรสชาติที่ใช้ร่วมกัน ✍️';

  @override
  String get authorCompatibility => 'ความเข้ากันได้ของผู้เขียน ✨';

  @override
  String get itsAMatch => 'มันเป็นการแข่งขัน! 🎉';

  @override
  String get icebreakerPrompt =>
      'เรือตัดน้ำแข็ง: ถามพวกเขาว่า:\n\"อะไรเป็นแรงบันดาลใจให้คุณมากที่สุดเมื่อเขียน?\" ✍️';

  @override
  String get addBook => 'เพิ่มหนังสือ';

  @override
  String get matchProfilePreviewReason => 'ดูตัวอย่างโปรไฟล์ ✨';

  @override
  String get profileDefaultName => 'ชื่อ';

  @override
  String get genrePsychology => 'จิตวิทยา';

  @override
  String get genrePersonalGrowth => 'การเติบโตส่วนบุคคล';

  @override
  String get focusModeTitle => 'โหมดโฟกัส (โพโมโดโร)';

  @override
  String get focusModeTooltip => 'โหมดโฟกัส (โพโมโดโร)';

  @override
  String get focusModeDescription =>
      'ตั้งเวลาอ่านหนังสือและมีสมาธิ คุณจะได้รับ 25 XP เมื่อหมดเวลา!';

  @override
  String get focusModeComplete => 'คุณทำโหมดโฟกัสสำเร็จแล้ว! คุณได้รับ 25 XP';

  @override
  String get focusModeCongrats => 'ขอแสดงความยินดี!';

  @override
  String get focusModeClose => 'ปิด';

  @override
  String get focusModePause => 'หยุดชั่วคราว';

  @override
  String get focusModeResume => 'ดำเนินการต่อ';

  @override
  String get focusModeStop => 'หยุด';

  @override
  String get focusModeTestLabel => '10 วินาที (โหมดทดสอบ)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get messagesTab => 'ข้อความ';

  @override
  String get newDiscussion => 'การอภิปรายใหม่';

  @override
  String get filters => 'ตัวกรอง';

  @override
  String get allPosts => 'โพสต์ทั้งหมด';

  @override
  String get popularTopics => 'หัวข้อยอดนิยม';

  @override
  String get myPosts => 'โพสต์ของฉัน';

  @override
  String get communityFeed => 'ฟีดชุมชน';

  @override
  String get searchDiscussionsHint => 'ค้นหาการสนทนา...';

  @override
  String get popupAnnouncements => 'ประกาศป๊อปอัป';

  @override
  String get popupAnnouncementsDesc =>
      'จัดการป๊อปอัปประกาศที่กำหนดเองที่แสดงต่อผู้ใช้ในแอปและการเปิดตัวเว็บ';

  @override
  String get newPopupAnnouncement => 'ประกาศป๊อปอัปใหม่';

  @override
  String get editPopupAnnouncement => 'แก้ไขประกาศ';

  @override
  String get popupTitle => 'ชื่อประกาศ';

  @override
  String get popupMessage => 'ข้อความประกาศ';

  @override
  String get popupImageUrl => 'URL รูปภาพแบนเนอร์ (ไม่บังคับ)';

  @override
  String get popupButtonText => 'ข้อความของปุ่ม';

  @override
  String get popupActionUrl => 'ลิงก์การดำเนินการ (URL - ไม่บังคับ)';

  @override
  String get popupActiveDays => 'ระยะเวลาการแสดงผล';

  @override
  String get popupPlatform => 'แพลตฟอร์มเป้าหมาย';

  @override
  String get popupAllPlatforms => 'แพลตฟอร์มทั้งหมด';

  @override
  String get popupOnlyMobile => 'เฉพาะมือถือเท่านั้น';

  @override
  String get popupOnlyWeb => 'เฉพาะเว็บเท่านั้น';

  @override
  String get popupPublishNow => 'เผยแพร่ทันที';

  @override
  String get popupAutoTranslateAll => 'แปลเป็นภาษาทั้งหมด';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ แปลอัตโนมัติเป็น 13 ภาษาได้สำเร็จ! ตรวจสอบแท็บเพื่อตรวจสอบ';

  @override
  String get popupPreview => 'ดูตัวอย่าง';

  @override
  String get popupPreviewMode => 'โหมดดูตัวอย่าง (การทดสอบผู้ดูแลระบบ)';

  @override
  String get popupStatistics => 'สถิติ';

  @override
  String get popupViews => 'จำนวนการดู';

  @override
  String get popupClicks => 'จำนวนคลิก';

  @override
  String get popupCtr => 'อัตราการคลิกผ่าน (CTR)';

  @override
  String get popupRemainingDays => 'ระยะเวลาคงเหลือ';

  @override
  String get popupUnlimited => 'ไม่จำกัด/ไม่มีกำหนด';

  @override
  String get popupResetStats => 'รีเซ็ตสถิติ';

  @override
  String get popupDeleteConfirm => 'คุณแน่ใจหรือไม่ว่าต้องการลบประกาศนี้';

  @override
  String get popupResetStatsConfirm =>
      'คุณแน่ใจหรือไม่ว่าต้องการรีเซ็ตตัวนับทางสถิติ';

  @override
  String get popupNoAnnouncements => 'ยังไม่มีประกาศป๊อปอัปเพิ่ม';

  @override
  String get popupInspectNow => 'ตรวจสอบเลย';

  @override
  String get subscriptionMobileOnlyNotice =>
      'หากต้องการสมัครสมาชิกผู้เขียนและเข้าถึงเนื้อหาระดับพรีเมียม โปรดใช้แอปมือถือ Codex';

  @override
  String get subscriptionRequiredNotice =>
      'การสมัครสมัครสมาชิกไม่ได้รับการอนุมัติหรือใช้งานอยู่';

  @override
  String get directMessages => 'ข้อความโดยตรง';

  @override
  String get selectChatToStart => 'เลือกการสนทนาจากรายการเพื่อเริ่มการสนทนา';

  @override
  String get searchChats => 'ค้นหาแชทหรือผู้ใช้...';

  @override
  String get typeYourMessage => 'พิมพ์ข้อความ...';

  @override
  String get onlineNow => 'ออนไลน์';

  @override
  String get adminPortal => 'พอร์ทัลผู้ดูแลระบบ Codex';

  @override
  String get adminPortalSubtitle =>
      'ระบบ เนื้อหา และศูนย์การจัดการผู้ใช้ที่สมบูรณ์';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'ลบเรื่องราว';

  @override
  String get kullanicilarinCihazDilineGore =>
      'โดยจะส่งการแจ้งเตือนดอกไม้อิโมจิตามภาษาของอุปกรณ์ของผู้ใช้';

  @override
  String get profilBasariylaTamamlandi => 'โปรไฟล์เสร็จสมบูรณ์แล้ว!';

  @override
  String get yetkisizErisim => '❌ การเข้าถึงโดยไม่ได้รับอนุญาต';

  @override
  String get yeniHikayeBaslat => 'เริ่มเรื่องใหม่';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'รูปภาพขนาดใหญ่ที่จะปรากฏที่ด้านบนของโปรไฟล์ของคุณ แนะนำ: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ แจ้งเตือนนับจำนวนผู้ใช้แล้ว!';

  @override
  String get buHikayeYetiskinIcerik => 'เรื่องนี้มีเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get gider => 'ค่าใช้จ่าย';

  @override
  String get dugumKaydedildi => 'บันทึกโหนดแล้ว';

  @override
  String get str1Bolum => '1 ตอน';

  @override
  String get yeniBolumYaz => 'เขียนบทใหม่';

  @override
  String get hikayeYayinlansinMi => 'เผยแพร่เรื่องราว?';

  @override
  String get kanalBulunamadi => 'ไม่พบช่อง';

  @override
  String get str7Gun1Hafta => '7 วัน (1 สัปดาห์)';

  @override
  String get hataNexterror => 'ข้อผิดพลาด: next.error';

  @override
  String get paraKazanmaSatinAlma => 'การหาเงิน การจัดซื้อ และความรับผิดชอบ';

  @override
  String get istatistiklerSifirlandi => 'สถิติถูกรีเซ็ตแล้ว';

  @override
  String get henuzYorumYoknilkYorumu =>
      'ยังไม่มีความคิดเห็น\\nแสดงความคิดเห็นเป็นคนแรก!';

  @override
  String get ellerSerbestAkilliKaydirma => 'การเลื่อนอัจฉริยะแบบแฮนด์ฟรี';

  @override
  String get bolumBasligiYazin => 'Write a Section Title...';

  @override
  String get hikayeyiSil1 => 'DELETE STORY';

  @override
  String get bosBolumEkle => 'Add Empty Section';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'คุณไม่สามารถส่งของขวัญให้กับเรื่องราวของคุณเองได้!';

  @override
  String get ortalamaOkumaSuresi => 'เวลาในการอ่านโดยเฉลี่ย';

  @override
  String get kapakFotografiGuncellendi => 'Cover photo updated!';

  @override
  String get buHikayeIcinHediye =>
      'ฟีเจอร์การส่งของขวัญไม่ทำงานสำหรับเรื่องราวนี้';

  @override
  String get henuzTartismaBulunmuyor => 'ยังไม่มีการสนทนา';

  @override
  String get girisYapmalisiniz => 'คุณต้องเข้าสู่ระบบ';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'พ่อมดได้เตรียมการผจญภัยของคุณแล้ว!';

  @override
  String get magazaUrunIdSku => 'Store Product ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ส่งการแจ้งเตือนไปยังผู้ใช้ทุกคน';

  @override
  String get bolumleriYonet => 'Manage Sections';

  @override
  String get girisYapmanizGerekiyor => 'You need to log in';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'เมื่อคุณเพิ่มโหนด แผนที่ถนนจะถูกสร้างขึ้นโดยอัตโนมัติ';

  @override
  String get islemYapiliyor => 'การทำธุรกรรมอยู่ระหว่างดำเนินการ...';

  @override
  String get ulkeDagilimi => '🌍 การกระจายสินค้าในประเทศ';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Text copied';

  @override
  String get secenekI1Orn => 'ตัวเลือก i + 1 (เช่น: เลื่อนไปทางซ้าย)';

  @override
  String get profilFotografi => 'Profile Photo';

  @override
  String get sonGuncellenen => 'อัปเดตล่าสุด';

  @override
  String get sesDosyasiBasariylaYuklendi => 'อัปโหลดไฟล์เสียงสำเร็จแล้ว';

  @override
  String get buyut => 'enlarge';

  @override
  String get hikayeBasariylaSilindi => 'ลบเรื่องราวเรียบร้อยแล้ว';

  @override
  String get henuzKullaniciDilVerisi => 'ยังไม่มีข้อมูลภาษาของผู้ใช้';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 วัน (1 เดือน)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'โปรดเลือกรูปภาพของช่อง';

  @override
  String get coinMiktari => 'จำนวนเหรียญ';

  @override
  String get siralamayiGuncelle => 'Update Ranking';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. สงวนลิขสิทธิ์.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'การลงคะแนนของคุณได้รับการลงทะเบียนเรียบร้อยแล้ว! ชะตากรรมของเรื่องราวกำลังถูกกำหนด';

  @override
  String get gelir => 'INCOME';

  @override
  String get birMesajYazinGondermek =>
      'พิมพ์ข้อความ... (กด Enter เพื่อส่ง, Shift+Enter ขึ้นบรรทัดใหม่)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'จัดการความปลอดภัยของบัญชีของคุณและการตั้งค่าผู้ใช้';

  @override
  String get profilFotografiGuncellendi => 'อัพเดตรูปโปรไฟล์แล้ว!';

  @override
  String get profiliGor => 'ดูโปรไฟล์';

  @override
  String get gelismisOzellikler => 'คุณสมบัติขั้นสูง';

  @override
  String get sekmeBulunamadi => 'ไม่พบแท็บ';

  @override
  String get appleGirisHatasiE => 'ข้อผิดพลาดในการเข้าสู่ระบบ Apple: e';

  @override
  String get profiliGoruntule => 'ดูโปรไฟล์';

  @override
  String get detayIcinTikla => 'คลิกเพื่อดูรายละเอียด';

  @override
  String get yapayZekaOzellikleriniTum =>
      'เปิด/ปิดฟีเจอร์ AI สำหรับผู้ใช้ทุกคน';

  @override
  String get str1BuradanBasla => '1. เริ่มที่นี่';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'คุณแน่ใจหรือไม่ว่าต้องการออกจากระบบบัญชีของคุณ?';

  @override
  String get ornekAlintiEkle => '🎲 เพิ่มใบเสนอราคาตัวอย่าง';

  @override
  String get str3Gun => '3 วัน';

  @override
  String get hikayeDallanmaHaritasi => 'แผนที่แยกเรื่องราว';

  @override
  String get enCokOkunan10 => '10 อันดับเรื่องที่มีผู้อ่านมากที่สุด';

  @override
  String get yazarVeyaKullaniciAra => 'ค้นหาผู้เขียนหรือผู้ใช้...';

  @override
  String get buyuMaceraOkulVe =>
      'เวทมนตร์ การผจญภัย โรงเรียน และจักรวาลอันน่าดื่มด่ำ';

  @override
  String get ornCodex32Buyuk => 'ตัวอย่าง: Codex 3.2 อัปเดตครั้งใหญ่!';

  @override
  String get yeniBolumOlusturVe => 'สร้างและเมานต์พาร์ติชั่นใหม่';

  @override
  String get otomatikTaslakOlusturur => 'สร้างแบบร่างโดยอัตโนมัติ';

  @override
  String get yorumunuzuYazin => 'เขียนความคิดเห็นของคุณ...';

  @override
  String get lutfenBirHikayeSecin => 'กรุณาเลือกเรื่องราว';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'เผยแพร่เป็นเรื่องราวที่ต้องชำระเงิน';

  @override
  String get degistir => 'เปลี่ยน';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ ส่งการแจ้งเตือนเพื่อนับจำนวนผู้ใช้ในภาษา [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'ไม่พบไฟล์ที่จะเล่น';

  @override
  String get yoneticiPaneliniAc => 'เปิดแผงผู้ดูแลระบบ';

  @override
  String get siralama => 'การจัด';

  @override
  String get henuzMesajinizYok => 'คุณยังไม่มีข้อความ';

  @override
  String get str10801620Onerilir => 'แนะนำ 1080×1620';

  @override
  String get okumaHizi => 'ความเร็วในการอ่าน';

  @override
  String get lutfenEnAzBir =>
      'กรุณากรอกชื่อเรื่องและข้อความประกาศอย่างน้อยหนึ่งภาษา';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'ลิงก์ผู้อ้างอิง (URL - ทั่วไปสำหรับทุกภาษา)';

  @override
  String get str14Gun2Hafta => '14 วัน (2 สัปดาห์)';

  @override
  String get str10Bolum => '10 ตอน';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'ยังไม่มีข้อมูลเพศ';

  @override
  String get platformKurallariKullanimKosullari =>
      'กฎแพลตฟอร์ม เงื่อนไขการใช้งาน และนโยบายความเป็นส่วนตัว';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'อวตารแบบวงกลมที่จะปรากฏในเรื่องราวและความคิดเห็นของคุณ';

  @override
  String get sehirDagilimi => '🏙️ การกระจายในเมือง';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'ส่งการแจ้งเตือนไปยังผู้ใช้ทั้งหมด';

  @override
  String get tumHayaletVerileriSiler =>
      'ลบข้อมูลโกสต์ทั้งหมดและซิงค์ตัวนับกับข้อมูลจริง';

  @override
  String get altin => 'ทอง';

  @override
  String get enCokBegenilen => 'ชอบมากที่สุด';

  @override
  String get magazaUrunId => 'รหัสผลิตภัณฑ์ของร้านค้า';

  @override
  String get enFazla2Secenek => 'สูงสุด 2 ตัวเลือก';

  @override
  String get kisaBirAltNot => 'คุณสามารถเพิ่มเชิงอรรถหรือบริบทสั้นๆ ได้';

  @override
  String get kapakResmiSec => 'เลือกภาพปก';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'ข้อความประกาศที่จะแสดงต่อผู้ใช้...';

  @override
  String get buBolumuSilmekIstediginize =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบส่วนนี้ การดำเนินการนี้ไม่สามารถยกเลิกได้';

  @override
  String get nasilYapilir => 'วิธี?';

  @override
  String get dileOzelBildirim => 'ประกาศเฉพาะภาษา';

  @override
  String get fotografYuklenemediE => 'ไม่สามารถโหลดรูปภาพ: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'สร้างและเชื่อมโยงส่วนใหม่แล้ว: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis => 'ยังไม่มีข้อความส่งถึงช่อง';

  @override
  String get ozelBirArkaPlan =>
      'อัปโหลดภาพพื้นหลังที่กำหนดเองหรือปรับแต่งการไล่ระดับสี';

  @override
  String get yeniDuyuru => 'ประกาศใหม่';

  @override
  String get str90Gun3Ay => '90 วัน (3 เดือน)';

  @override
  String get duyuruSilindi => 'ประกาศถูกลบแล้ว';

  @override
  String get hataSnapshoterror => 'ข้อผิดพลาด: snapshot.error';

  @override
  String get yorumGonderilemedi => 'ไม่สามารถส่งความคิดเห็นได้';

  @override
  String get duyuruyuSil => 'ลบประกาศ';

  @override
  String get buHikayeyeIlkYorumu => 'เป็นคนแรกที่แสดงความคิดเห็นในเรื่องนี้!';

  @override
  String get ilkBolumuYaz => 'เขียนบทแรก';

  @override
  String get gelismisDuzenleyici => 'ตัวแก้ไขขั้นสูง';

  @override
  String get bildirimIcerigi => 'เนื้อหาการแจ้งเตือน';

  @override
  String get bolumBasligi => 'ชื่อส่วน...';

  @override
  String get buHikayeninTelifHaklari => 'ลิขสิทธิ์ของเรื่องราวนี้เป็นของฉัน';

  @override
  String get coinMiktari1 => 'จำนวนเหรียญ';

  @override
  String get sesEslemeleriKaydedildi => 'บันทึกการจับคู่เสียงแล้ว!';

  @override
  String get str3YazarNotuAciklama =>
      '3. หมายเหตุผู้เขียน / คำอธิบาย (ไม่บังคับ)';

  @override
  String get kirpBaslangic => 'ตัดแต่งเริ่มต้น';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'หารายได้จากผลงานของคุณ เพิ่มสถานะผู้เขียน และเข้าร่วมกิจกรรมต่างๆ';

  @override
  String get enCokOkunan => 'อ่านมากที่สุด';

  @override
  String get cokDilliPopupDuyuru => '✅ ประกาศป๊อปอัปหลายภาษาเผยแพร่สำเร็จแล้ว!';

  @override
  String get sesliOkumaTts => 'อ่านออกเสียง (TTS)';

  @override
  String get fiyatCurrencysym => 'ราคา (สกุลเงินSym)';

  @override
  String get onizleTest => 'ดูตัวอย่าง (ทดสอบ)';

  @override
  String get ceviriHatasiE => 'ข้อผิดพลาดในการแปล: e';

  @override
  String get hataE => 'ข้อผิดพลาด: e';

  @override
  String get sesDosyasiSecilirkenHata => 'เกิดข้อผิดพลาดในการเลือกไฟล์เสียง: e';

  @override
  String get konumAlinamadiE => 'ไม่สามารถรับตำแหน่ง: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'การซ่อมแซมบันทึกข้อมูลลำดับ';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ส่งมอบให้กับผู้ใช้งานทุกท่านเรียบร้อยแล้ว';

  @override
  String get anaSayfayaDon => 'กลับไปที่หน้าแรก';

  @override
  String get yeniSohbetBaslat => 'เริ่มแชทใหม่';

  @override
  String get satis => 'การขาย';

  @override
  String get vazgec => 'ยกเลิก';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'เขียนประโยคหรือคำพูดที่เจาะลึกที่จะดึงดูดความสนใจของผู้อ่าน';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'อัปเกรดเพื่อรับประสบการณ์แบบไม่มีโฆษณา ตอนพิเศษ และอื่นๆ อีกมากมาย';

  @override
  String get koleksiyonAdi => 'ชื่อคอลเลกชัน...';

  @override
  String get yeniYorum => 'ความคิดเห็นใหม่';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'เรื่องราวของคุณจะปรากฏแก่ผู้อ่าน คุณต้องการดำเนินการต่อหรือไม่?';

  @override
  String get kucult => 'ลด';

  @override
  String get sistemOnarildiResult => '✅ ซ่อมแซมระบบแล้ว: ผลลัพธ์[';

  @override
  String get topluSistemMesaji => 'ข้อความระบบจำนวนมาก';

  @override
  String get str365Gun1Yil => '365 วัน (1 ปี)';

  @override
  String get burasiHenuzBaglanmadi => 'สถานที่แห่งนี้ยังไม่เชื่อมต่อ!';

  @override
  String get dileOzelTopluBildirim => 'การแจ้งเตือนเป็นกลุ่มเฉพาะภาษา';

  @override
  String get mesajIcerigi => 'เนื้อหาข้อความ';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'ตอนต่างๆ ที่คุณสามารถฟังได้จากนักพากย์ระดับปรมาจารย์';

  @override
  String get ayarlarYakindaEklenecek => 'การตั้งค่าจะถูกเพิ่มเร็วๆ นี้';

  @override
  String get simdiYukselt => 'อัปเกรดทันที';

  @override
  String get yorumBegenisi => 'แสดงความคิดเห็น ชอบ';

  @override
  String get oynatmaHatasiE => 'ข้อผิดพลาดในการเล่น: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL รูปภาพ / แบนเนอร์ (ไม่บังคับ - ทั่วไป)';

  @override
  String get hemenBaslayalim => 'มาเริ่มกันเลย!';

  @override
  String get gecersizGorselUrl => '⚠️ URL รูปภาพไม่ถูกต้อง';

  @override
  String get ileri => 'ไปข้างหน้า';

  @override
  String get gumus => 'เงิน';

  @override
  String get yazarlar => 'ผู้เขียน';

  @override
  String get siteyeDon => 'กลับสู่ไซต์';

  @override
  String get destekYaniti => 'การตอบสนองการสนับสนุน';

  @override
  String get kesifAkisindaAlintiPaylasin => 'แบ่งปันคำพูดในฟีดการค้นพบ';

  @override
  String get str1HikayeBaglantisiIstege => '1. ลิงก์เรื่องราว (ไม่บังคับ)';

  @override
  String get usernameStreakGunSeri =>
      '@ชื่อผู้ใช้ • 🔥 ต่อเนื่องวันต่อเนื่อง • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'ต่ออายุอัตโนมัติทุกเดือน';

  @override
  String get ornIncele => 'เช่น: รีวิว';

  @override
  String get yetiskinIcerik18 => 'เนื้อหาสำหรับผู้ใหญ่ (18+)';

  @override
  String get yorumunuzGonderildi => 'ความคิดเห็นของคุณถูกส่งไปแล้ว!';

  @override
  String get baskaBirHikayedenIlham => 'แรงบันดาลใจจากอีกเรื่องหนึ่ง';

  @override
  String get baslikVeIcerikBos => 'ชื่อและเนื้อหาต้องไม่เว้นว่าง!';

  @override
  String get lutfenOnceBirDilde =>
      'โปรดเขียนชื่อและข้อความเป็นภาษาเดียวก่อน จากนั้นจึงแปลอัตโนมัติ';

  @override
  String get herkeseGonder => 'ส่งถึงทุกคน';

  @override
  String get kapakFotografi => 'ภาพปก';

  @override
  String get cikar => 'ดอกเบี้ย';

  @override
  String get henuzYasVerisiBulunmuyor => 'ยังไม่มีข้อมูลอายุ';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'ชื่อเรื่อง (kLanguageNames[selectedLangTab] ?? SelectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'กรุณาใส่คำพูดหรือข้อความทีเซอร์';

  @override
  String get mesajiniz => 'ข้อความของคุณ...';

  @override
  String get hataOlustuE => 'เกิดข้อผิดพลาด: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 กำลังส่งการแจ้งเตือน...';

  @override
  String get yalnizcaCodex => 'โคเด็กซ์เท่านั้น';

  @override
  String get toplulugunEnCokOkudugu =>
      'เรื่องราวที่ชุมชนอ่านและพูดถึงมากที่สุด';

  @override
  String get ortakliktanCikar => 'ออกจากห้างหุ้นส่วน';

  @override
  String get bolumKaydedildi => 'ตอนที่บันทึกไว้';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'เข้าถึงเครื่องมือการดูแลระบบ การกลั่นกรอง การเงิน และเครื่องมือจัดแสดง';

  @override
  String get alintilandi => 'ยกมา';

  @override
  String get dahaFazlaGor => 'ดูเพิ่มเติม';

  @override
  String get sihirbazlaBaslaGiris2 => 'เริ่มต้นด้วย Wizard (บทนำ + 2 ตอนจบ)';

  @override
  String get str1Gun => '1 วัน';

  @override
  String get gorselGonder => 'ส่งภาพ';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'ไม่มีการสมัครสมัครสมาชิกที่รอดำเนินการ';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ เรื่องราวและเสียงบรรยาย';

  @override
  String get bolumSilindi => 'ลบส่วนแล้ว';

  @override
  String get ornHarikaHaber => 'ตัวอย่าง: ข่าวดี! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'รายละเอียดเรื่องราวของคุณและแบ่งปันกับคนทั้งโลก';

  @override
  String get hikayeleriniKesfetYazVe => 'ค้นพบ เขียน และแบ่งปันเรื่องราวของคุณ';

  @override
  String get hikayeyiGoruntule => 'ดูเรื่องราว';

  @override
  String get bildirimBasligi => 'ชื่อการแจ้งเตือน';

  @override
  String get ornYeniBolumYayinlandi =>
      'ตัวอย่าง: ตอนใหม่ออกแล้ว อ่านเลยตอนนี้! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'นักเขียนหน้าใหม่แห่งชุมชน';

  @override
  String get silinecek => 'จะถูกลบทิ้ง';

  @override
  String get buPaneleErismekIcin => 'คุณต้องเข้าสู่ระบบเพื่อเข้าถึงแผงนี้';

  @override
  String get str2AlintiTeaserMetni => '2. ข้อความอ้างอิงและทีเซอร์';

  @override
  String get henuzAktifOkurVerisi => 'ยังไม่มีข้อมูลผู้อ่านที่ใช้งานอยู่';

  @override
  String get tirnakIcineAl => '❝ ใส่ไว้ในเครื่องหมายคำพูด';

  @override
  String get ornBolum4 => 'ตัวอย่าง: บทที่ 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ อัปเดตประกาศหลายภาษาแล้ว!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ นับจำนวนผู้ใช้อัปเดต ซ่อมแซมโปรไฟล์ที่หายไป!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'ไข่มุกที่ซ่อนอยู่ซึ่งมีคะแนนสูงรอการค้นพบ';

  @override
  String get fiyat => 'ราคา (\\)';

  @override
  String get kirpBitisSil => 'ตัดแต่งปลาย (ลบ)';

  @override
  String get kapsamliSistemOnarimi => 'ซ่อมแซมระบบครบวงจร';

  @override
  String get romanVeyaOykuKurgusu => 'สร้างนวนิยายหรือเรื่องสั้น';

  @override
  String get str4GorselDegradeTasarimi => '4. การออกแบบภาพและการไล่ระดับสี';

  @override
  String get henuzBolumEklenmemis => 'ยังไม่มีการเพิ่มบท';

  @override
  String get lutfenBirAlintiVeya1 => 'กรุณาเขียนคำพูดหรือคำโปรย';

  @override
  String get teaserPaylas => 'แบ่งปันทีเซอร์';

  @override
  String get monetizationAndResponsibilities =>
      'การหาเงิน การจัดซื้อ และความรับผิดชอบ';

  @override
  String get voiceMappingsSaved => 'บันทึกการจับคู่เสียงแล้ว!';

  @override
  String get storyLinkOptional => '1. ลิงก์เรื่องราว (ไม่บังคับ)';

  @override
  String get quoteTeaserTextTitle => '2. ข้อความอ้างอิงและทีเซอร์';

  @override
  String get writeCatchySentenceOrQuote =>
      'เขียนประโยคหรือคำพูดที่เจาะลึกที่จะดึงดูดความสนใจของผู้อ่าน';

  @override
  String get authorNoteOptional => '3. หมายเหตุผู้เขียน / คำอธิบาย (ไม่บังคับ)';

  @override
  String get addShortNoteOrContext =>
      'คุณสามารถเพิ่มเชิงอรรถหรือบริบทสั้นๆ ได้';

  @override
  String get imageAndGradientDesign => '4. การออกแบบภาพและการไล่ระดับสี';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'อัปโหลดภาพพื้นหลังที่กำหนดเองหรือปรับแต่งการไล่ระดับสี';

  @override
  String get copyrightBelongsToMe => 'ลิขสิทธิ์ของเรื่องราวนี้เป็นของฉัน';

  @override
  String get matureContent18 => 'เนื้อหาสำหรับผู้ใหญ่ (18+)';

  @override
  String get storyContainsMatureContent => 'เรื่องนี้มีเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'ซีรีส์พิเศษที่คุณสามารถอ่านได้บน Codex เท่านั้น';

  @override
  String get mostReadAndDiscussedStories =>
      'เรื่องราวที่ชุมชนอ่านและพูดถึงมากที่สุด';

  @override
  String get top10ReadStories => '10 อันดับเรื่องที่มีผู้อ่านมากที่สุด';

  @override
  String get audioStoriesAndNarrations => '🎙️ เรื่องราวและเสียงบรรยาย';

  @override
  String get episodesNarratedByMasters =>
      'ตอนต่างๆ ที่คุณสามารถฟังได้จากนักพากย์ระดับปรมาจารย์';

  @override
  String get magicAdventureSchoolUniverses =>
      'เวทมนตร์ การผจญภัย โรงเรียน และจักรวาลอันน่าดื่มด่ำ';

  @override
  String get newShiningAuthorsOfCommunity => 'นักเขียนหน้าใหม่แห่งชุมชน';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'ไข่มุกที่ซ่อนอยู่ซึ่งมีคะแนนสูงรอการค้นพบ';

  @override
  String get manageAccountSecurityPreferences =>
      'จัดการความปลอดภัยของบัญชีของคุณและการตั้งค่าผู้ใช้';

  @override
  String get earnFromWorksAndJoinEvents =>
      'หารายได้จากผลงานของคุณ เพิ่มสถานะผู้เขียน และเข้าร่วมกิจกรรมต่างๆ';

  @override
  String get platformRulesTermsPrivacy =>
      'กฎแพลตฟอร์ม เงื่อนไขการใช้งาน และนโยบายความเป็นส่วนตัว';

  @override
  String get accessAdminToolsAndFinance =>
      'เข้าถึงเครื่องมือการดูแลระบบ การกลั่นกรอง การเงิน และเครื่องมือจัดแสดง';

  @override
  String get startNewStory => 'เริ่มเรื่องใหม่';

  @override
  String get createNovelOrStoryPlot => 'สร้างนวนิยายหรือเรื่องสั้น';

  @override
  String get shareQuoteInExploreFeed => 'แบ่งปันคำพูดในฟีดการค้นพบ';

  @override
  String get supportReply => 'การตอบสนองการสนับสนุน';

  @override
  String get invalidImageUrlWarning => '⚠️ URL รูปภาพไม่ถูกต้อง';

  @override
  String get incomeHeader => 'รายได้';

  @override
  String get expenseHeader => 'ไป';

  @override
  String get salesHeader => 'ลดราคา';

  @override
  String get bulkSystemMessage => 'ข้อความระบบจำนวนมาก';

  @override
  String get sendsNotificationToAllUsers => 'ส่งการแจ้งเตือนไปยังผู้ใช้ทั้งหมด';

  @override
  String get languageSpecificBulkNotification =>
      'การแจ้งเตือนเป็นกลุ่มเฉพาะภาษา';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'โดยจะส่งการแจ้งเตือนดอกไม้อิโมจิตามภาษาของอุปกรณ์ของผู้ใช้';

  @override
  String get updateRankings => 'อัพเดทอันดับ';

  @override
  String get repairsRecordOrderData => 'การซ่อมแซมบันทึกข้อมูลลำดับ';

  @override
  String get comprehensiveSystemRepair => 'ซ่อมแซมระบบครบวงจร';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'ลบข้อมูลโกสต์ทั้งหมดและซิงค์ตัวนับกับข้อมูลจริง';

  @override
  String get coverPhotoLabel => 'ภาพปก';

  @override
  String get coverPhotoDesc =>
      'รูปภาพขนาดใหญ่ที่จะปรากฏที่ด้านบนของโปรไฟล์ของคุณ แนะนำ: 1500x500px';

  @override
  String get profilePhotoLabel => 'รูปโปรไฟล์';

  @override
  String get profilePhotoDesc =>
      'อวตารแบบวงกลมที่จะปรากฏในเรื่องราวและความคิดเห็นของคุณ';

  @override
  String get silverTier => 'เงิน';

  @override
  String get goldTier => 'ทอง';

  @override
  String get payAction => 'จ่าย';

  @override
  String get deleteStoryPermanentlyDesc =>
      'การดำเนินการนี้ไม่สามารถยกเลิกได้ เรื่องราว บท และตัวละครของคุณจะถูกลบออกไปจนหมด';

  @override
  String get sendAction => 'ส่ง';

  @override
  String get quotedLabel => 'ยกมา';

  @override
  String get likesLabel => 'ชอบ';

  @override
  String get commentLikesLabel => 'แสดงความคิดเห็น ชอบ';

  @override
  String get newReplyLabel => 'ตอบกลับใหม่';

  @override
  String get chaptersHeader => 'ส่วนต่างๆ';

  @override
  String get appearanceHeader => 'ดู';

  @override
  String get libraryNav => 'ห้องสมุด';

  @override
  String get evetOkumaEkraninda => 'ใช่! บนหน้าจอการอ่าน';

  @override
  String get epikDunyalar => 'มหากาพย์โลก';

  @override
  String get kaldiginYerdenDevamEt => 'ดำเนินการต่อจากจุดที่คุณค้างไว้';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'เวลาเป็นภาพลวงตา เราคือวิญญาณสองดวงที่สูญหายไปในภาพลวงตานั้น';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'หากต้องการแก้ไขการตั้งค่าราคา คุณต้องเผยแพร่ผลงานต้นฉบับที่ต้องชำระเงินจากพอร์ทัลผู้เขียนก่อน';

  @override
  String get danAlmakGerekebilirVeya =>
      'คุณอาจต้องได้รับจากหรือเพียงแค่ MainScreen';

  @override
  String get sifremiUnuttum => 'ลืมรหัสผ่านของฉัน?';

  @override
  String get kalbimeDanisirim => 'ฉันปรึกษาหัวใจของฉัน';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World เป็นส่วนพิเศษที่ให้คุณให้รายละเอียดเกี่ยวกับจักรวาลของเรื่องราว มี 3 แท็บ:\\n\\n• ตัวละคร: โปรไฟล์ ลักษณะ และความสัมพันธ์ของตัวละครในเรื่อง\\n• โลกและพจนานุกรม: ข้อกำหนด สถานที่ และแนวคิดเฉพาะของเรื่อง\\n• ไทม์ไลน์: ลำดับเหตุการณ์ในเรื่อง\\n\\nในหน้ารายละเอียดเรื่องราว';

  @override
  String get tartismaCodex => 'การสนทนา - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount บทที่';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'ข้อผิดพลาดป้ายผู้แต่ง: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.รหัสผู้ใช้';
  }

  @override
  String get performansMetrikleri => 'ตัวชี้วัดประสิทธิภาพ';

  @override
  String get hikayeDiliniSecin => 'เลือกภาษาของเรื่อง';

  @override
  String get maceraVeKesif => 'การผจญภัยและการสำรวจ';

  @override
  String get baglanmadi => 'ไม่ได้เชื่อมต่อ!';

  @override
  String get islemIptalEdildi => 'ธุรกรรมถูกยกเลิกแล้ว';

  @override
  String get googlePlayStoreGuvenli =>
      'การชำระเงินที่ปลอดภัยของ Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs ผู้ใช้ที่ลงทะเบียน';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'เวลาสิ้นสุดจะต้องมาก่อนการเริ่มต้น!';

  @override
  String get kuslar => 'นก';

  @override
  String get ispanya => 'สเปน';

  @override
  String get ctrOrani => 'อัตรา CTR';

  @override
  String get premium => 'พรีเมี่ยม\\';

  @override
  String get hizliGecildi => 'มันเร็วมาก';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'ปลดล็อคด้วยเหรียญ $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'เพิ่ม: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'ข้อผิดพลาดตัวจัดการข้อความพื้นหลัง: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'ส่วนลดการซื้อจำนวนมาก (ทั้งเล่ม)';

  @override
  String get aytugCan => 'อายทักแคน';

  @override
  String get empatiVeSefkat => 'ความเห็นอกเห็นใจและความเห็นอกเห็นใจ';

  @override
  String get yetersizBakiyeVeyaBir => 'เงินไม่เพียงพอหรือมีข้อผิดพลาดเกิดขึ้น';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'ทำให้ส่วนนี้สำหรับสมาชิกของคุณเท่านั้น';

  @override
  String get codexCoinPackage => 'แพ็คเกจเหรียญ Codex';

  @override
  String get muzikZatenCaliyor => 'เพลงกำลังเล่นอยู่แล้ว';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ดีบัก ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'รายงานการขาย';

  @override
  String get subscriptionpricecoins => 'การสมัครสมาชิก PriceCoins';

  @override
  String get goToProfileSettings =>
      'ไปที่โปรไฟล์ > การตั้งค่า > ภาษา เพื่อสลับระหว่างภาษาตุรกี อังกฤษ และภาษาอื่นๆ ที่รองรับ';

  @override
  String get hakkimizda => 'เกี่ยวกับเรา';

  @override
  String get kategori => 'หมวดหมู่';

  @override
  String get guvendigimInsanlaraSorarim => 'ฉันถามคนที่ฉันไว้วางใจ';

  @override
  String get kalpCarpintisi => 'ใจสั่นหัวใจ';

  @override
  String get sistemTemaAyarlari => 'การตั้งค่าระบบและธีม';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x ความเร็ว';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee เหรียญ';
  }

  @override
  String get butonuylaErisebilirsiniz => 'คุณสามารถเข้าถึงได้ด้วยปุ่ม';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'หากคุณไม่เห็นอีเมลในกล่องจดหมายของคุณ โปรดตรวจสอบโฟลเดอร์ **สแปม** ของคุณ';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg ที่ผ่านมา';
  }

  @override
  String get savastaHangiSilahiSecersin => 'คุณจะเลือกอาวุธใดในการต่อสู้?';

  @override
  String get insanSesiniOnPlana => 'นำเสียงของมนุษย์มาไว้ข้างหน้า';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'เพื่อสร้างเรื่องราวแรกของคุณ';

  @override
  String get aylikAbonelik => 'การสมัครสมาชิกรายเดือน';

  @override
  String get gonderiniYenidenPaylasti => '] แบ่งปันโพสต์ของคุณต่อ';

  @override
  String get elaraYilmaz => 'เอลารา ยิลมาซ';

  @override
  String populerAkisHatasiE(Object e) {
    return 'ข้อผิดพลาดสตรีมยอดนิยม: $e';
  }

  @override
  String get istatistiklerPerformans => 'สถิติและประสิทธิภาพ';

  @override
  String get butonunuKullanin => 'ใช้ปุ่ม';

  @override
  String get morRuya => 'ความฝันสีม่วง';

  @override
  String get ruyalarindaNeGorursun => 'คุณเห็นอะไรในความฝันของคุณ?';

  @override
  String get liderBenYonetirim => 'ผู้นำ - ฉันเป็นผู้นำ';

  @override
  String get studyoYankisi => 'สตูดิโอเอคโค่';

  @override
  String get yazarinMelekYatirimcisiOl => 'มาเป็น Angel Investor ของผู้เขียน';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins เข้าบัญชีของคุณโดยอัตโนมัติทุกเดือน';

  @override
  String get ustCubuktakiZilIkonundan =>
      'คุณสามารถเข้าถึงการแจ้งเตือนได้จากไอคอนกระดิ่งที่แถบด้านบน คุณจะได้รับการแจ้งเตือนกิจกรรมต่างๆ เช่น ผู้ติดตามใหม่ การถูกใจตอน ความคิดเห็น และการแข่งขัน';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'เริ่มเขียนบทของคุณโดยเลือกรูปแบบใดรูปแบบหนึ่ง คุณสามารถจัดรูปแบบข้อความของคุณด้วยโปรแกรมแก้ไข Rich Text ขั้นสูง';

  @override
  String get baskalariniKorumayaCalisirim => 'ฉันพยายามปกป้องผู้อื่น';

  @override
  String get hikayeninBuKisminiHenuz =>
      'คุณยังไม่ได้เขียนเรื่องราวส่วนนี้เลย...';

  @override
  String get digerBelirtilmemis => 'อื่นๆ/ไม่ระบุ';

  @override
  String get hikayeTamamlandiMi => 'เรื่องราวเสร็จสมบูรณ์แล้วหรือยัง?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'เกิดข้อผิดพลาดในการดึงโปรไฟล์: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'คุณสามารถลบบัญชีของคุณอย่างถาวรได้จากโปรไฟล์ > การตั้งค่า > การจัดการบัญชี ต้องมีการตรวจสอบรหัสผ่านจึงจะลบได้ การดำเนินการนี้ไม่สามารถย้อนกลับได้ และเรื่องราว ความคิดเห็น และข้อมูลทั้งหมดของคุณจะถูกลบอย่างถาวร';

  @override
  String get abonelikBasarili => 'สมัครสมาชิกสำเร็จ!';

  @override
  String get esi => 'ภรรยา';

  @override
  String get sirlar => 'ความลับ';

  @override
  String get enKaliteliGorunumIcin =>
      'เพื่อให้ได้มุมมองคุณภาพดีที่สุด เราขอแนะนำให้เลือกรูปภาพที่มีอัตราส่วน 1:1 (สี่เหลี่ยมจัตุรัส) และมีขนาดอย่างน้อย 1080x1080px';

  @override
  String get rusca => '🇷🇺 รัสเซีย (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'คำอธิบายโดยย่อ (เรื่องย่อ / ประกาศแจ้ง)';

  @override
  String get kalkisaSonOnSaniye =>
      'อีกสิบวินาทีจะถึงเครื่องขึ้น ฉันไม่ได้มองย้อนกลับไปจนกระทั่งโลกกลายเป็นจุดสีน้ำเงินเล็กๆ ด้านล่าง เราเป็นคนสุดท้ายที่ยังมีชีวิตอยู่';

  @override
  String get ogle => 'เที่ยง';

  @override
  String get eserUcretlendirmesi => 'ราคางาน';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.วันที่เหลืออยู่';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'ไม่ได้เชื่อมต่อกับที่ใดก็ได้ (แตะเพื่อเลือก)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'นักลงทุนเทวดาแห่งเรื่องราว (กำแพงบอส)';

  @override
  String get yonetimPaneli => 'แผงการบริหาร';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'อีเมลยืนยันถูกส่งไปแล้วอีกครั้ง กรุณาตรวจสอบกล่องจดหมายของคุณ';

  @override
  String get yeniProfilCercevenAktif => 'กรอบโปรไฟล์ใหม่ของคุณใช้งานได้แล้ว!';

  @override
  String get karanlikOrmanaDogruKossun => 'ให้เขาวิ่งไปสู่ป่าอันมืดมิด';

  @override
  String get yasSiniri => 'จำกัดอายุ';

  @override
  String get kategori1 => 'หมวดหมู่ *';

  @override
  String get seftali => '🍑 พีช';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'ประสบความสำเร็จ';

  @override
  String get ispanyolcaEs => 'สเปน (สเปน)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'โฆษณาทั้งหมดจะถูกลบออก ประสบการณ์การอ่านอย่างต่อเนื่อง';

  @override
  String get ortalamaOkunmaHikaye => 'การอ่าน / เรื่องราวโดยเฉลี่ย';

  @override
  String get derinSulardaGecenBir => 'การต่อสู้เพื่อความอยู่รอดในน้ำลึก';

  @override
  String get cevrimici => ') • ออนไลน์';

  @override
  String get gecmistenSil => 'ลบออกจากประวัติ';

  @override
  String get sosyalMedyaBaglantilar => 'โซเชียลมีเดียและลิงก์';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle กำลังถ่ายทอดสด! เริ่มอ่านเลย';
  }

  @override
  String get userProfileSynced => '👤 ซิงค์โปรไฟล์ผู้ใช้แล้ว';

  @override
  String get kapakResmi => 'ภาพปก';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - โปรไฟล์ - Codex';
  }

  @override
  String get yazili => 'เขียน';

  @override
  String get tartismaKonusu => 'หัวข้อสนทนา';

  @override
  String get googlePlayUzerinden => 'ผ่านทาง Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'ฟังจาก $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount ส่วนลดจำนวนมาก';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'ย่อหน้า.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'ชื่อเรื่องราว';

  @override
  String get hizSpeed => 'ความเร็ว';

  @override
  String get yeniMesajYaz => 'เขียนข้อความใหม่';

  @override
  String get yildizTozuGunlukleri => 'สตาร์ดัส พงศาวดาร';

  @override
  String get affederimHerkesHataYapar => 'ฉันขอโทษทุกคนทำผิดพลาด';

  @override
  String get topluBildirimGonder => 'ส่งการแจ้งเตือนจำนวนมาก';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'โปรไฟล์_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'เกาะลึกลับ: ก้าวแรก';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'ขออนุญาตแจ้งแล้ว!';

  @override
  String get magarayaSaklan => 'ซ่อนตัวอยู่ในถ้ำ';

  @override
  String get arabic1 => 'ภาษาอาหรับ';

  @override
  String get kitapOkurArastirmaYaparim => 'ฉันอ่านหนังสือและค้นคว้าข้อมูล';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice เหรียญ / บท';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(การดู) การดู';
  }

  @override
  String get earnedcoins => 'เหรียญที่ได้รับ';

  @override
  String get birHikayeninDetaySayfasinda => 'ในหน้ารายละเอียดของเรื่องราว';

  @override
  String get arkadaslarimlaVakitGeciririm => 'ฉันใช้เวลากับเพื่อนของฉัน';

  @override
  String get geriBildirimlerIletisim => 'ข้อเสนอแนะและการติดต่อ';

  @override
  String get aylikAbonelikUcretiCodex =>
      'ค่าธรรมเนียมการสมัครสมาชิกรายเดือน (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'ข้อผิดพลาดในการลบการแจ้งเตือนจำนวนมาก (บางส่วนอาจถูกลบไปแล้ว): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'คุณสามารถสร้างเรื่องราวใหม่ได้โดยคลิกที่ปุ่ม เพิ่มชื่อเรื่อง ภาพปก หมวดหมู่ แท็ก และข้อมูลตัวละครลงในเรื่องราวของคุณ แล้ว';

  @override
  String get satinAlmalarGeriYukleniyor => 'กำลังคืนค่าการซื้อ...';

  @override
  String get bolumlerHalinde => 'ในส่วนต่างๆ';

  @override
  String get okumaEkranininAltKismindaki =>
      'คุณสามารถแสดงความคิดเห็นในตอนนี้ได้โดยคลิกที่ไอคอนแสดงความคิดเห็นที่ด้านล่างของหน้าจอการอ่าน คุณยังสามารถเลือกย่อหน้าในข้อความและแสดงความคิดเห็นแบบอินไลน์ไปที่ส่วนนั้นได้โดยตรง';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ เกิดข้อผิดพลาดในการซิงค์โปรไฟล์ผู้ใช้: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'ข้อผิดพลาดสถิติการซิงค์แบบเงียบ: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'กระดานผู้นำรายสัปดาห์';

  @override
  String get toplamBegeni => 'ยอดไลค์ทั้งหมด';

  @override
  String get okuyucuSeviyeGruplariRpg => 'กลุ่มระดับผู้อ่าน (RPG)';

  @override
  String get ingilizceEn => 'อังกฤษ (อังกฤษ)';

  @override
  String get dunyayiDegistirenBirBulusla => 'ด้วยสิ่งประดิษฐ์ที่เปลี่ยนแปลงโลก';

  @override
  String get mutluDonus => 'สุขสันต์วันกลับมา';

  @override
  String get terkSayisi => 'จำนวนการออกกลางคัน';

  @override
  String get karanlikSular => 'น่านน้ำมืด';

  @override
  String get studyoMikseri => 'สตูดิโอมิกเซอร์';

  @override
  String get golgeSehir => 'เมืองเงา';

  @override
  String get hikayeBasariylaYayinlandi => 'เผยแพร่เรื่องราวเรียบร้อยแล้ว!';

  @override
  String get zirveOdakClimax => 'การประชุมสุดยอดโฟกัส (ไคลแม็กซ์)';

  @override
  String get okumayaHazirMisin => 'คุณพร้อมที่จะอ่านหรือยัง?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'เพิ่มผู้เขียนร่วมที่คุณสามารถเขียนหรือแก้ไขเรื่องราวของคุณด้วย';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'การเปลี่ยนแปลงชื่อผู้ใช้ถูกจำกัด หลังจาก $days คุณสามารถเลือกชื่อใหม่ได้';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'ฉันกลายเป็น ]! คุณเป็นตัวละครตัวไหน? #โคเด็กซ์';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'เมื่อฉันยืนอยู่บนขอบสุดท้ายของจักรวาล ไม่มีอะไรเหลือให้มองย้อนกลับไป';

  @override
  String get kitaplar => 'หนังสือ';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 แคชโปรไฟล์ผู้ใช้: $cachedUser.ชื่อผู้ใช้';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin เป็นสกุลเงินเสมือนในแอป คุณสามารถสร้างรายได้ด้วยวิธีต่อไปนี้:\\n\\n• เข้าสู่ระบบรายวัน\\n• อ่านเรื่องราว\\n• แสดงความคิดเห็น\\n• รับเหรียญตราความสำเร็จ\\n• มีอันดับสูงบนกระดานผู้นำ\\n\\nรวมถึงร้านเหรียญด้วย\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'คุณสามารถส่งเคล็ดลับเหรียญให้กับผู้เขียนได้โดยคลิกที่ไอคอน เป็นวิธีที่ดีในการสนับสนุนผู้เขียน';

  @override
  String get tumVerileriToplarim => 'ฉันรวบรวมข้อมูลทั้งหมด';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match เป็นฟีเจอร์โซเชียลที่ให้คุณจับคู่กับผู้อ่านคนอื่นๆ ที่มีรสนิยมการอ่านคล้ายกัน คุณสามารถถูกใจหรือส่งต่อผู้ใช้รายอื่นด้วยอินเทอร์เฟซแบบปัดเหมือน Tinder หากมีการถูกใจร่วมกัน คุณจะถูกจับคู่และคุณสามารถเริ่มแชทได้โดยตรง คุณสามารถระบุประเภทและเกณฑ์ภาษาที่คุณต้องการได้ด้วยการตั้งค่าตัวกรอง';

  @override
  String get populer => 'เป็นที่นิยม';

  @override
  String get dunya => 'โลก';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'คุณยังไม่ได้เพิ่มการตัดสินใจของผู้อ่าน\\nคุณสามารถเพิ่มได้สูงสุด 2 วิธี';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'ไม่สามารถสร้าง AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'การสมัครสมาชิกได้รับการจัดการผ่าน Google Play มันจะต่ออายุโดยอัตโนมัติเว้นแต่จะยกเลิกอย่างน้อย 24 ชั่วโมงก่อนวันหมดอายุ';

  @override
  String get buyu => 'มายากล';

  @override
  String get yuksekOnemliBildirimler => 'การแจ้งเตือนที่สำคัญสูง';

  @override
  String get isimsiz => 'ไม่มีชื่อ';

  @override
  String get belcika => 'เบลเยียม';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'อัปเดตราคาสำเร็จแล้ว! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungsลิงก์อีเมล Bitte überprüfen Sie Ihren Postegang (และ Spam-Ordner) และคลิก Sie auf den Link';

  @override
  String get degradeRengiSecin => 'เลือกสีไล่ระดับสี';

  @override
  String get yazardanOzel => '📖 พิเศษจากผู้เขียน';

  @override
  String get ozelLinkUrlHttps => 'URL ลิงก์ที่กำหนดเอง (https://...)';

  @override
  String get etiketler => 'แท็ก';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ ซ่อมแซมระบบแล้ว: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'ฉันจะดำเนินการทันที';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'ข้อผิดพลาดในการค้นหาเรื่องราว: $e';
  }

  @override
  String get bildirim => 'การแจ้งเตือน';

  @override
  String get hayattaEnOnemliDegerin =>
      'คุณค่าที่สำคัญที่สุดในชีวิตของคุณคืออะไร?';

  @override
  String get buBolumSadeceYazarin =>
      'ส่วนนี้เป็นเอกสิทธิ์เฉพาะสมาชิกของผู้เขียนเท่านั้น คุณต้องสมัครสมาชิกผู้เขียนจึงจะอ่านได้';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] ตอบกลับความคิดเห็น: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.โปรไฟล์ผู้ใช้คีย์$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ไอคอนในหน้าจอการอ่านเพื่อส่งปลายเหรียญให้กับผู้เขียน มัน\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'อีเมลยังไม่ได้รับการยืนยัน กรุณาคลิกลิงค์ในกล่องจดหมายของคุณ';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'รายชื่อและจัดการผู้ใช้ที่คุณบล็อก';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'ฉันละสายตาจากเขาไม่ได้เลย ท่ามกลางสายฝนที่มีเพียงเราสองคน ราวกับว่าเวลาหยุดเดิน';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio เป็นเครื่องมือระดับมืออาชีพที่ให้คุณบันทึกเรื่องราวของคุณด้วยเสียง คุณสามารถบันทึกเสียง หยุดชั่วคราว เพิ่มเครื่องหมาย ปรับความเร็ว และแก้ไขการบันทึกของคุณได้ เสียงที่บันทึกไว้สามารถเพิ่มลงในเรื่องราวของคุณเป็นเสียงบรรยายได้';

  @override
  String get sifirlamaMailiGonderilemedi => 'ไม่สามารถส่งอีเมลรีเซ็ตได้:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'ข้อผิดพลาด: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'เสร็จแล้ว!';

  @override
  String get instagramKullaniciAdi => 'ชื่อผู้ใช้อินสตาแกรม';

  @override
  String get reenviarEmailDeVerificaco => 'อีเมล Reenviar ยังยืนยัน';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'ได้รับข้อความในพื้นหลัง: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'ข้อผิดพลาดในการสร้างแชท: ไม่พบข้อมูลผู้ใช้';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- วันเกิด=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'ไม่พบปลั๊กอินเสียงเพียง: $e';
  }

  @override
  String get profildekiKanalAdi => 'ชื่อช่องในโปรไฟล์';

  @override
  String get yonet => 'จัดการ';

  @override
  String get yazarAdiVeyaKullanici => 'ป้อนชื่อผู้เขียนหรือชื่อผู้ใช้';

  @override
  String get hikayeAyarlariMetaVerileri => 'การตั้งค่าเรื่องราวและข้อมูลเมตา';

  @override
  String get toplulukGundemi => 'วาระชุมชน';

  @override
  String get userProfileSynced1 => '✅ ซิงค์โปรไฟล์ผู้ใช้แล้ว';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'ข้อผิดพลาดในการค้นหาอาร์กิวเมนต์: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'หากเรื่องราวของคุณเสร็จสมบูรณ์แล้ว ให้เปิดตัวเลือกนี้';

  @override
  String countKullanici(int count, String pct) {
    return 'ผู้ใช้ $count (%$count)';
  }

  @override
  String get caylak => 'มือใหม่';

  @override
  String get baslangicSecildiIlerletip => 'เริ่มเลือกแล้ว ล่วงหน้า';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'เมื่อคุณยืนยันแล้ว จำนวนเงินที่ระบุจะถูกหักออกจากกระเป๋าเงินของคุณ การสนับสนุนของคุณไปถึงผู้เขียนโดยตรง!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'บริการเพลงไม่พร้อมใช้งาน - ข้ามไป';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'ไม่พบไฟล์อินพุต: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'คุณมีช่องอยู่แล้ว คุณสามารถสร้างได้เพียงช่องเดียวเท่านั้น';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ ผู้ใช้ที่ใช้งานมากที่สุด & เวลาในการอ่าน';

  @override
  String get toplamBolum => 'ส่วนรวม';

  @override
  String get emailAdresineBirDogrulama =>
      'เราได้ส่งลิงก์ยืนยันไปยังอีเมลแล้ว โปรดตรวจสอบกล่องจดหมายของคุณ (และสแปม) และคลิกที่ลิงก์';

  @override
  String get isiHaritasi => 'แผนที่ความร้อน';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'ในเรื่องราวแบบโต้ตอบ ผู้อ่านจะกำหนดแนวทางของเรื่องด้วยตัวเลือกที่พวกเขาเลือก';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'ผู้เขียนสามารถแปลงรายได้เหรียญบางส่วนจากส่วนที่ล็อคไว้เป็นเงินจริง คุณสามารถดูรายได้รวม การหักภาษี และรายได้สุทธิได้บนหน้าจอกระเป๋าเงินของคุณ คุณสามารถสร้างคำขอถอนเงินได้เมื่อคุณถึงจำนวนเงินขั้นต่ำ';

  @override
  String get favoriRepligimOldu => 'มันกลายเป็นแนวโปรดของฉัน';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'ข้อความประกาศ ($kLanguageNames[selectedLangTab] ?? SelectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice เหรียญ';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'อ่านเรื่องราวต้นฉบับนับพัน เขียนโลกของคุณเอง และโต้ตอบกับชุมชนผู้อ่านขนาดใหญ่';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.ในนาทีที่แล้ว';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'โปรไฟล์ผู้ใช้ผิดพลาด: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'ปฏิกิริยาแรกของคุณเมื่อคุณเผชิญกับอันตรายคืออะไร?';

  @override
  String get maincharacters => 'mainCharacters';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ การกระจายเมืองและประเทศ';

  @override
  String get deniseFrancais => 'เดนิส (ฝรั่งเศส)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'เข้าถึงเครื่องมือการดูแลระบบทั้งหมด รวมถึงสถิติ การขาย คำขอถอนเงิน การยืนยันผู้เขียน หน้าร้าน และการตั้งค่าระบบ';

  @override
  String get kelimelerDiplomasiEnIyi => 'คำพูด การทูตเป็นอาวุธที่ดีที่สุด';

  @override
  String get barisGetirenBirLider => 'เป็นผู้นำที่นำสันติสุขมา';

  @override
  String get abonelikBasvurulari => 'การสมัครสมัครสมาชิก';

  @override
  String get icerikBos => 'เนื้อหาว่างเปล่า...';

  @override
  String get silver => 'ซิลเวอร์';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'ผู้ใช้_โปรไฟล์_$userId';
  }

  @override
  String get finansalGelirPipeline => 'ท่อรายได้ทางการเงิน';

  @override
  String get emojiEkleHizliDokun => 'เพิ่มอิโมจิ (แตะด่วน):';

  @override
  String get ortalamaBegeniHikaye => 'ไลค์ / เรื่องราวโดยเฉลี่ย';

  @override
  String get murdum => '🌙 พลัม';

  @override
  String get epostamiDogruladim => 'ฉันยืนยันอีเมลของฉันแล้ว';

  @override
  String get buEserUcretsizdirGelir =>
      'งานนี้ฟรี หากต้องการดูสถิติรายได้คุณต้องทำให้สินค้าพรีเมี่ยม/จ่ายจากแผงการตั้งค่า';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'ปลดล็อคทุกบทเพื่อรับเหรียญ $price หรือไม่ (ส่วนลด 20%!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'ไม่สามารถดึงข้อมูลตัวนับผู้ใช้ใน CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'อยู่ระหว่างการตรวจสอบ';

  @override
  String get premiumUyeliginizAktif => 'สมาชิกพรีเมี่ยมของคุณใช้งานได้แล้ว!';

  @override
  String get enPopuler => 'ยอดนิยมที่สุด';

  @override
  String get ispremium => 'เป็นพรีเมี่ยม';

  @override
  String get bizeUlasin => 'ติดต่อเรา';

  @override
  String get sesiTakipEt => 'ทำตามเสียง';

  @override
  String get startingCharacterSession => '🤖 เริ่มเซสชั่นตัวละคร...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการโหลดโปรไฟล์: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'คุณสามารถแชทแบบตัวต่อตัวกับผู้ใช้รายอื่นผ่านการส่งข้อความในแอป คุณยังสามารถเข้าร่วมการแชทกลุ่มได้ด้วยการเข้าร่วมช่องชุมชน ช่องต่างๆ ได้รับการจัดระเบียบตามหัวข้อเฉพาะ';

  @override
  String get yeniKesifler => '✨ การค้นพบใหม่';

  @override
  String get okumaAlaniGenisligi => 'ความกว้างของพื้นที่การอ่าน';

  @override
  String kesfetHatasiE(Object e) {
    return 'ค้นพบข้อผิดพลาด: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'ลีดเดอร์บอร์ดจัดอันดับผู้เขียนตามตัวชี้วัดต่างๆ:\\n\\n• จำนวนคำ\\n• จำนวนงาน\\n• จำนวนการอ่าน\\n• จำนวนบท\\n• คะแนนบทวิจารณ์\\n• จำนวนความคิดเห็น\\n• จำนวนผู้ติดตาม\\n\\nคุณสามารถกรองได้โดยการเลือกตัวชี้วัดที่แตกต่างกัน ผู้ใช้ 3 อันดับแรกจะได้รับการนำเสนอเป็นพิเศษบนโพเดี้ยม';

  @override
  String get bolumBasinaUcret => 'ราคาต่อตอน';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays วันที่ผ่านมา';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) ร่วมเป็นผู้สนับสนุนด้วย Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'ความคิดเห็นสไตล์ Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'คำเตือน: การเขียนเรื่องราวที่แตกแขนงจะต้องมีการมุ่งเน้นและการวางแผนอย่างจริงจัง มันเป็นสายพันธุ์ที่ยากมาก แนะนำสำหรับนักเขียนที่มีประสบการณ์เท่านั้น';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'คุณสามารถเปิดโหมดการอ่านออกเสียงได้โดยคลิกไอคอนลำโพงในแถบเครื่องมือบนหน้าจอการอ่าน แอปจะอ่านส่วนดังกล่าวให้คุณฟัง คุณสามารถปรับความเร็วและระดับเสียงในการอ่านได้ ความคืบหน้าของคุณจะถูกบันทึกโดยอัตโนมัติ';

  @override
  String get kategoriOlustur => 'สร้างหมวดหมู่';

  @override
  String get premiumexpirydate => 'พรีเมี่ยมวันหมดอายุ';

  @override
  String get premiumSubscriptionProductNot =>
      'ไม่พบผลิตภัณฑ์สมัครสมาชิกแบบพรีเมียม';

  @override
  String get buOzellikSuAn => 'ขณะนี้คุณลักษณะนี้ถูกปิดใช้งานโดยผู้ดูแลระบบ';

  @override
  String get premiumBenefits => 'สิทธิประโยชน์ระดับพรีเมียม';

  @override
  String get katiliSimdiAnladim => 'ฉันเข้าใจฆาตกรแล้ว';

  @override
  String get gemiSeniFarkEtti =>
      'เรือสังเกตเห็นคุณ! คุณกลับมารวมตัวกับครอบครัวและบ้านของคุณอย่างปลอดภัย';

  @override
  String get onceki => 'ก่อนหน้า';

  @override
  String get satirAraligi => 'ระยะห่างระหว่างบรรทัด';

  @override
  String get str0Bolum => '] ?? 0 มาตรา';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'คุณสามารถอัปเดตชื่อผู้ใช้ ประวัติ โปรไฟล์ และรูปภาพปกของคุณได้โดยคลิกที่ปุ่ม';

  @override
  String baslatmaHatasiE(Object e) {
    return 'ข้อผิดพลาดในการเริ่มต้น: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'ไม่สามารถกู้คืนการซื้อได้: $e';
  }

  @override
  String get guncellendi => 'อัปเดตแล้ว';

  @override
  String get ozetBlurb => 'สรุป / ประกาศแจ้ง';

  @override
  String get henuzAktifVeyaKayitli => 'ยังไม่มีประกาศที่ใช้งานหรือลงทะเบียน';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI ช่วยให้คุณแชทโดยขับเคลื่อนด้วย AI พร้อมตัวละครในเรื่องราว โมเดล AI ทำงานบนอุปกรณ์ของคุณโดยตรง (Codex AI 2B) ไม่ต้องใช้อินเทอร์เน็ต และข้อมูลของคุณจะไม่ออกจากอุปกรณ์ของคุณ คุณสามารถเข้าถึงแชทตัวละครได้จากหน้ารายละเอียดเรื่องราว';

  @override
  String get gencKizEdebiyati => 'วรรณกรรมเยาวชนหญิง';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'ส่วนเสียง: $titleController.ข้อความ ($titleController)';
  }

  @override
  String get tumunuGor => 'ดูทั้งหมด >';

  @override
  String get bilgiler => 'ข้อมูล';

  @override
  String get aksam => 'ตอนเย็น';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'ป้อนที่อยู่อีเมลของคุณเพื่อรับลิงค์รีเซ็ตรหัสผ่าน';

  @override
  String bolumlerChapterslength(int count) {
    return 'บท ($count.ความยาว)';
  }

  @override
  String get bilinmiyor => 'ไม่ทราบ';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'ตรวจสอบจำนวนผู้อ่าน การโต้ตอบ และแผนภูมิการเติบโตของเรื่องราวของคุณ';

  @override
  String get kaydirarakHikayeKesfet => 'ค้นพบเรื่องราวด้วยการปัด';

  @override
  String get dil => 'ภาษา *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'ข้อผิดพลาดในการตั้งค่าเสียง: $e';
  }

  @override
  String get estetikOkumaTemalari => 'ธีมการอ่านที่สวยงาม';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] แสดงความคิดเห็นในโพสต์ของเขา: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'โลกดิจิทัลแห่งวรรณกรรมและจินตนาการ';

  @override
  String get vitrinIcerik => 'ตู้โชว์และเนื้อหา';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'ตอนเสียง: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'เมนูการจัดการ';

  @override
  String get ozelKoleksiyonlar => 'คอลเลกชันพิเศษ';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'พิมพ์แท็กและ Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'ข้อผิดพลาดในการรีเซ็ตป้ายสถานะ: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - บทใหม่!';
  }

  @override
  String get characterThoughts => 'ความคิดของตัวละคร';

  @override
  String get userprofilepic => 'โปรไฟล์ผู้ใช้Pic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. บทที่';
  }

  @override
  String hataOlustu(String error) {
    return 'เกิดข้อผิดพลาด: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName การสนทนา - Codex';
  }

  @override
  String get fiyatUsd => 'ราคา (\$ USD)';

  @override
  String get gunBatimi => 'พระอาทิตย์ตก';

  @override
  String get netKazanc => 'กำไรสุทธิ';

  @override
  String get onceAnalizEderim => 'ผมวิเคราะห์ก่อน';

  @override
  String get kapiCalma => 'เคาะประตู';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'เมื่อประตูทุกบานปิดลง ดวงดาวก็เริ่มส่องแสงผ่านหน้าต่าง';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail กรุณาส่งอีเมล์. บิตเต้ อือเบอร์พรูเฟน เซีย อีห์เรน โพสสไตน์กัง';

  @override
  String get str45Yas => 'อายุ 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'ติดตามยอดเงินของคุณและจัดการคำขอการชำระเงินของคุณ';

  @override
  String get kapagiDegistir => 'เปลี่ยนฝาครอบ';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'ข้อผิดพลาดในการเข้าสู่ระบบ Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'เกิดข้อผิดพลาดในการบันทึกโปรไฟล์ที่สมบูรณ์: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [วินิจฉัย] ProfileCheckWrapper -> การส่งคืน AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'สิทธิพิเศษสำหรับผู้สมัครสมาชิก:';

  @override
  String get cinsiyetDagilimi => 'การกระจายเพศ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 ตราบอสพิเศษที่ส่องในความคิดเห็นและโปรไฟล์';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการกำจัดผู้เล่น: $e';
  }

  @override
  String get youCanCreateReading =>
      'คุณสามารถสร้างรายการเรื่องรออ่านได้จากโปรไฟล์ของคุณหรือส่วนสำรวจ สร้างคอลเลกชันที่มีธีมเพื่อแชร์กับผู้ใช้รายอื่น (เช่น';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการโหลดตัวแก้ไข: $e';
  }

  @override
  String get yazarStudyosu => 'สตูดิโอนักเขียน';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'เรียนรู้เกี่ยวกับวิธีการประมวลผลข้อมูลของคุณ';

  @override
  String get yoneticiPaneliCodex => 'แผงผู้ดูแลระบบ - Codex';

  @override
  String get aliciBulunamadi => 'ไม่พบผู้ซื้อ';

  @override
  String get buHikayeyiVeDiger =>
      'หากต้องการอ่านเรื่องราวนี้และบทอื่นๆ โปรดเข้าสู่ระบบบัญชี Codex ของคุณ';

  @override
  String get hikayeSayfasindaki => '👑 ในหน้าสตอรี่';

  @override
  String get epostaniziDogrulayin => 'ยืนยันอีเมลของคุณ';

  @override
  String get yanitAlinamadi => 'ไม่ได้รับการตอบกลับ';

  @override
  String paylasimHatasiE(Object e) {
    return 'ข้อผิดพลาดในการแชร์: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'จัดการการตั้งค่าการสมัครสมาชิก';

  @override
  String bolumI1(Object i) {
    return 'ส่วน $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'โปรแกรมแชทไม่สามารถเริ่มทำงานได้ โปรดลองอีกครั้งโดยปิดและเปิดแอปพลิเคชัน';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ดีบัก ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium มอบสิทธิประโยชน์ต่อไปนี้เมื่อสมัครสมาชิกรายเดือน:\\n\\n• ประสบการณ์แบบไม่มีโฆษณา\\n• 45 เหรียญ Codex ทุกเดือน\\n• ป้ายพรีเมียมพิเศษบนโปรไฟล์และความคิดเห็นของคุณ\\n\\nการสมัครสมาชิกได้รับการจัดการผ่าน Google Play';

  @override
  String get emailDeVerificacoReenviado =>
      'ยืนยันอีเมลอีกครั้ง ตรวจสอบความถูกต้องของ caixa de entrada';

  @override
  String get francais => 'ฝรั่งเศส';

  @override
  String get yetersizCodexCoinBakiyesi => 'ยอดคงเหลือ Codex Coin ไม่เพียงพอ';

  @override
  String get bolumdekiDigerOkurlar => 'ผู้อ่านรายอื่นในส่วน';

  @override
  String get kategorisiz => 'ไม่มีหมวดหมู่';

  @override
  String get yasGruplari => 'กลุ่มอายุ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'ค่าธรรมเนียมการสมัครสมาชิกรายเดือน (Codex Coin):';

  @override
  String get isaret => 'ลงชื่อ';

  @override
  String get parazitFiltresi => 'ตัวกรองสัญญาณรบกวน';

  @override
  String paragrafIndex1(int index) {
    return 'ย่อหน้า #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie เสียชีวิต E-Mail nicht ใน Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**';

  @override
  String get dengeliAkis => '🟢 การไหลที่สมดุล';

  @override
  String get okumaEkranindaBirMetin =>
      'บนหน้าจอการอ่าน ให้เลือกข้อความโดยกดค้างไว้จากนั้น';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'คุณสามารถบันทึกเรื่องราวลงในอุปกรณ์ของคุณได้โดยคลิกปุ่มดาวน์โหลดบนหน้ารายละเอียดเรื่องราว เรื่องราวที่ดาวน์โหลดสามารถอ่านได้โดยไม่ต้องเชื่อมต่ออินเทอร์เน็ต คุณสามารถเข้าถึงเรื่องราวทั้งหมดที่คุณดาวน์โหลดได้จากแท็บไลบรารี > ดาวน์โหลด';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'ติดตามข้อผิดพลาดในการสตรีม: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'ฉันวิเคราะห์สถานการณ์และพยายามทำความเข้าใจว่าทำไม';

  @override
  String get ilkYorumuSenYaz => 'เป็นคนแรกที่แสดงความคิดเห็น! ✨';

  @override
  String get erisimi => 'การเข้าถึง';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'ข้อผิดพลาดในการตรวจสอบสถานะการรับรองความถูกต้อง: $e';
  }

  @override
  String get eBasin => 'กด';

  @override
  String get kaydetVeUygula => 'บันทึกและนำไปใช้';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount ความคิดเห็น';
  }

  @override
  String get biyografiHakkimda => 'ชีวประวัติ / เกี่ยวกับฉัน';

  @override
  String get kararlilikVeGuc => 'ความมุ่งมั่นและความแข็งแกร่ง';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'สนับสนุนเนื้อเรื่องตั้งแต่เนิ่นๆ พร้อมรับสิทธิพิเศษ!';

  @override
  String get characteranalysis => 'การวิเคราะห์ตัวละคร';

  @override
  String get edebiEstetikYaziTipleri => 'แบบอักษรวรรณกรรมและความงาม';

  @override
  String paragraphsidxviews(Object idx) {
    return 'ย่อหน้า.$idx.มุมมอง';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) นาที / ผู้ใช้';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇷สเปน (สเปน)';

  @override
  String get pasif => 'เฉยๆ';

  @override
  String get studyodanCik => 'ออกจากสตูดิโอเหรอ?';

  @override
  String get hedefKitleyiSecin => 'เลือกกลุ่มเป้าหมาย';

  @override
  String get yuzlesirimDogrudanKonusurum => 'ฉันเผชิญหน้าฉันพูดโดยตรง';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.ผลลัพธ์ความยาว)';
  }

  @override
  String get takipEdiliyor => 'กำลังติดตาม';

  @override
  String get premiumAvantajlari => 'สิทธิประโยชน์ระดับพรีเมียม';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'คุณสามารถเริ่มเขียนได้ทันทีโดยแตะสถานที่ที่เราทำเครื่องหมายไว้!';

  @override
  String get isminiSuAnGeri => 'คุณสามารถเรียกชื่อของคุณกลับคืนมาได้ทันที';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(ไลค์) ไลค์';
  }

  @override
  String get henuzYeniBirAktivite => 'ยังไม่มีกิจกรรมใหม่';

  @override
  String get str3544Yas => '35 - 44 ปี';

  @override
  String get francais1 => '🇫🇷ฝรั่งเศส';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'การเผยแพร่บทของคุณเป็นประจำและการตอบกลับความคิดเห็นของผู้อ่านจะช่วยเพิ่มอัตราการค้นพบเรื่องราวของคุณได้ถึง 60%';

  @override
  String get gecersizDugum => 'โหนดไม่ถูกต้อง!';

  @override
  String get okuyucuSayfasi => 'หน้าผู้อ่าน';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ แคชเคลียร์ข้อผิดพลาดทั้งหมด: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'เปลี่ยนชื่อหมวดหมู่';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'ส่งอีเมลยืนยันอีกครั้ง';

  @override
  String get authorispremium => 'ผู้แต่งเป็นพรีเมี่ยม';

  @override
  String get llBeDirectedTo => 'จะถูกส่งไปยังร้านเหรียญ';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'แผงผู้ดูแลระบบใช้ได้เฉพาะกับผู้ดูแลระบบเท่านั้น คุณไม่ได้รับอนุญาตให้เข้าถึงหน้านี้';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'เกิดข้อผิดพลาดในการดึงข้อมูลโพสต์ของผู้ใช้: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 ปีที่แล้ว';
  }

  @override
  String get paragraphindex => 'ดัชนีย่อหน้า';

  @override
  String get yeniPaketEkle => 'เพิ่มแพ็คเกจใหม่';

  @override
  String get coin => 'เหรียญ';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'รับชมและฟังคำพูดและตัวอย่างเสียงที่โดดเด่นที่สุดของเรื่องราวในรูปแบบม้วน';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName เผยแพร่เรื่องใหม่: $authorName';
  }

  @override
  String get buycoins => 'ซื้อเหรียญ';

  @override
  String get henriFrancais => 'อองรี (ฝรั่งเศส)';

  @override
  String get sistemYonetimDenetlemeIstasyonu => 'การจัดการระบบและสถานีควบคุม';

  @override
  String get hikayeBulunamadi => 'ไม่พบเรื่องราว';

  @override
  String get italyancaIt => 'อิตาลี (ไอที)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'เคล็ดลับรายได้: อัตราการแปลงของคุณคือ $conversionRate.toStringAsFixed(1)%! ลองปรับราคาบทจาก 5 เป็น 8 เหรียญเพื่อเพิ่มรายได้สุทธิเกือบ 60%';
  }

  @override
  String get karakterAdiYazipEnter => 'พิมพ์ชื่อตัวละครและ Enter';

  @override
  String get arapca => 'رابية อาหรับ (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'คุณต้องการปลดล็อคทุกบทด้วยเหรียญ $price หรือไม่? (ลด 20%!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'สตูดิโอเขียน - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'ไม่สามารถสร้างรหัสผ่าน: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice เหรียญ / บท';
  }

  @override
  String get bildirimlerCodex => 'การแจ้งเตือน - Codex';

  @override
  String get okumaModuTercihi => 'การตั้งค่าโหมดการอ่าน';

  @override
  String get ilkBolumeTiklaVe => 'คลิกที่บทแรกและเริ่มเล่าเรื่องราวของคุณ';

  @override
  String get istatistik => 'สถิติ';

  @override
  String get suresiDoldu => 'หมดอายุแล้ว';

  @override
  String get epostaGonder => 'ส่งอีเมล์';

  @override
  String get newProfileFrameUnlocked => 'ปลดล็อคกรอบโปรไฟล์ใหม่แล้ว!';

  @override
  String get coinMagazasiCodex => 'ร้านเหรียญ - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length เพิ่มในคอลเลกชันแล้ว';
  }

  @override
  String get sistemDuyurusu => 'ประกาศระบบ';

  @override
  String get hikayeOzeti => 'สรุปเรื่องราว';

  @override
  String get spirituel => 'จิตวิญญาณ';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins จะถูกเพิ่มเข้าบัญชีของคุณโดยอัตโนมัติทุกเดือน';

  @override
  String get henuzCody => 'โคดี้ยัง.';

  @override
  String get sagUstMenudekiCekmece => 'จากเมนูลิ้นชักในเมนูด้านบนขวา';

  @override
  String get oGeceSokakLambalari =>
      'คืนนั้นไฟถนนไม่เคยดับ แต่ความมืดกลับรุนแรงกว่าที่เคย ฉันไม่รู้ว่าอะไรรอฉันอยู่...';

  @override
  String get ingilizceEnglish => 'ประเทศอังกฤษ';

  @override
  String get goToProfileSettings1 =>
      'ไปที่โปรไฟล์ > การตั้งค่า > การจัดการบัญชี เพื่อลบบัญชีของคุณอย่างถาวร จำเป็นต้องมีการยืนยันรหัสผ่าน การดำเนินการนี้ไม่สามารถยกเลิกได้ และจะลบเรื่องราว ความคิดเห็น และข้อมูลทั้งหมดของคุณอย่างถาวร';

  @override
  String get birDildeYazinTek =>
      'เขียนเป็นภาษาเดียวและจะถูกแปลเป็นภาษาทั้งหมดโดยอัตโนมัติเพียงคลิกเดียว';

  @override
  String get yourPremiumMembershipIs => 'สมาชิกพรีเมี่ยมของคุณใช้งานได้แล้ว!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [วินิจฉัย] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'ข้อผิดพลาดในการเลือกรูปโปรไฟล์: $e';
  }

  @override
  String get editorunSeckileri => 'คัดสรรโดยบรรณาธิการ';

  @override
  String get begeniOrani => 'ชอบอัตรา';

  @override
  String get someChaptersInOriginal =>
      'บางบทในเรื่องราวซีรีส์ดั้งเดิมอาจถูกล็อค คุณสามารถปลดล็อคได้โดยใช้เหรียญ เมื่อคุณแตะบทที่ถูกล็อค จำนวนเหรียญที่ต้องการจะปรากฏขึ้น ถ้าคุณไม่ทำ';

  @override
  String get kaderiniSec => 'เลือกชะตากรรมของคุณ';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการบันทึกการแจ้งเตือน: $e';
  }

  @override
  String get yazarBulunamadi => 'ไม่พบผู้เขียน';

  @override
  String get diplomatikBirSekildeCozum => 'ฉันจะหาทางแก้ไขอย่างมีชั้นเชิง';

  @override
  String userProfileSyncError(Object e) {
    return '❌ ข้อผิดพลาดในการซิงค์โปรไฟล์ผู้ใช้: $e';
  }

  @override
  String get hizliEmojiEkle => 'เพิ่มอีโมจิด่วน:';

  @override
  String get latestversion => 'เวอร์ชันล่าสุด';

  @override
  String get buKanalUygulamaIci => 'ช่องนี้มีไว้สำหรับการแจ้งเตือนในแอป';

  @override
  String get kilicDogrudanVeGuclu => 'ดาบ — ตรงและทรงพลัง';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ เกิดข้อผิดพลาดในการโหลดโปรไฟล์ผู้ใช้: $e';
  }

  @override
  String get suresiz => 'อย่างไม่มีกำหนด';

  @override
  String get duyurular => 'ประกาศ';

  @override
  String get bilinmeyenYazar => 'ผู้เขียนที่ไม่รู้จัก';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'คุณสามารถสร้างรายการเรื่องรออ่านได้จากหน้าโปรไฟล์ของคุณหรือส่วนสำรวจ คุณสามารถจัดเตรียมรายการเฉพาะเรื่องและแบ่งปันกับผู้ใช้รายอื่นได้ (เช่น';

  @override
  String get gizliSehir => 'เมืองลับ';

  @override
  String get toUpdateYourUsername =>
      'เพื่ออัปเดตชื่อผู้ใช้ ประวัติ รูปโปรไฟล์ และภาพหน้าปกของคุณ';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount เหรียญ';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'เสียงแปลก ๆ ที่มาจากต้นไม้ทำให้คุณกลัว คุณจะทำอย่างไร?';

  @override
  String get kesfetCodex => 'ค้นพบ - Codex';

  @override
  String get cevriliyor => 'กำลังแปล...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned เหรียญ';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'ราคา ($currencySym)';
  }

  @override
  String get grossCoins => 'เหรียญรวม';

  @override
  String get linkDeRedefinicoEnviado =>
      'ลิงก์สำหรับกำหนดนิยามใหม่ของอีเมล ตรวจสอบหรือสแปม';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'ชีวิตที่สงบสุขกับคนที่รัก';

  @override
  String get immersifKaydirma => 'การเปลี่ยนแปลงที่ดื่มด่ำ';

  @override
  String get platformPayi30 => 'ส่วนแบ่งแพลตฟอร์ม (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return '$currentVersion → $currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.การปรากฏครั้งแรก: $l10n';
  }

  @override
  String get issizSahil => 'ฝั่งร้าง';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'โปรไฟล์_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 กระดาษ';

  @override
  String get ozetHizliAksiyon => 'สรุปและดำเนินการอย่างรวดเร็ว';

  @override
  String get profilEkraninizda => 'บนหน้าจอโปรไฟล์ของคุณ';

  @override
  String get enCokBegeniAlan => 'ผู้เขียนที่ชอบมากที่สุด';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.โปรไฟล์สำคัญ$HiveCacheService';
  }

  @override
  String get topluMesaj => 'ข้อความจำนวนมาก';

  @override
  String get ask => '#รัก';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - จัดการ - Codex';
  }

  @override
  String get silindi => ']!) (ลบแล้ว)';

  @override
  String get etkilesim => 'ปฏิสัมพันธ์';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - ค้นพบ - Codex';
  }

  @override
  String get matchprofile => 'โปรไฟล์การจับคู่';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'คุณไม่มีเรื่องราวที่เผยแพร่ โคดี้ยังเป็นอิสระอีกด้วย';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'คุณสามารถเชิญผู้เขียนคนใดก็ได้ที่คุณต้องการโดยใช้ปุ่ม';

  @override
  String get platformOzeti => 'สรุปแพลตฟอร์ม';

  @override
  String get sessizOkumaOdasiSilent => 'ห้องอ่านหนังสือเงียบ (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'สวัสดี ฉันชื่อ $characterName นี่คือเสียงของฉัน';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'คุณสามารถเปลี่ยนภาษาของแอปพลิเคชันระหว่างภาษาตุรกี อังกฤษ หรือภาษาอื่นๆ ที่รองรับได้ในส่วนโปรไฟล์ > การตั้งค่า > ภาษา';

  @override
  String get kesifAkisi => 'ดิสคัฟเวอรี่สตรีม';

  @override
  String get str14GunlukOkumaGrafigi => 'แผนภูมิการอ่าน 14 วัน';

  @override
  String get marsGunlukleri => 'มาร์ส พงศาวดาร';

  @override
  String get ruscaRu => 'รัสเซีย (RU)';

  @override
  String get str2534Yas => '25 - 34 ปี';

  @override
  String get sikSorulanSorular => 'คำถามที่พบบ่อย';

  @override
  String get sicakKumlarVeUcsuz =>
      'ทรายอุ่นและท้องทะเลที่ไม่มีที่สิ้นสุด... มีเงาอยู่บนขอบฟ้า';

  @override
  String get toplamOkunma => 'การอ่านทั้งหมด';

  @override
  String genderprofiledata(Object profileData) {
    return '- เพศ=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'หากต้องการสมัครสมาชิกผู้เขียน โปรดสมัครสมาชิกผ่านแอปพลิเคชันมือถือ Codex';

  @override
  String get tiktokKullaniciAdi => 'ชื่อผู้ใช้ติ๊กต๊อก';

  @override
  String get kapali => 'ปิดแล้ว';

  @override
  String get kapakResmiIcin169 =>
      'สำหรับภาพหน้าปก ขอแนะนำให้คุณเลือกภาพความละเอียดสูงที่มีอัตราส่วน 16:9 (จอกว้าง) (เช่น 1920x1080px)';

  @override
  String get emelKadin => 'เอเมล (หญิง)';

  @override
  String get esyazar => 'ผู้เขียนร่วม';

  @override
  String get profilepic => 'โปรไฟล์Pic';

  @override
  String failedToUpdateUser(Object e) {
    return 'ไม่สามารถอัปเดตตัวนับผู้ใช้ใน CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'บนหน้าจอโปรไฟล์ของคุณ ให้แตะ';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'คำแนะนำแบบสตรีมมิ่ง: %$completionRate ของผู้อ่านอ่านหนังสือจนจบ คุณสามารถเพิ่มอัตราความตื่นเต้น (องค์ประกอบอยากรู้อยากเห็น) ได้ในบทแรก';
  }

  @override
  String get yeniEklenenler => 'เพิ่มใหม่แล้ว';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de reddefinição.';

  @override
  String get authorsCanConvertA =>
      'ผู้เขียนสามารถเปลี่ยนส่วนแบ่งรายได้เหรียญจากบทที่ถูกล็อคเป็นเงินจริง ในหน้าจอ Wallet คุณสามารถดูรายได้รวม การหักภาษี และรายได้สุทธิ เมื่อคุณถึงเกณฑ์ขั้นต่ำแล้ว คุณสามารถส่งคำขอถอนเงินได้';

  @override
  String get enCokYorumAlan => 'ผู้เขียนที่มีความคิดเห็นมากที่สุด';

  @override
  String get abonelik => 'สมัครสมาชิก';

  @override
  String get tekrarGonderSecondss => 'ส่งอีกครั้ง (วินาที)';

  @override
  String get appleAppStoreGuvenli =>
      'การชำระเงินที่ปลอดภัยของ Apple App Store (StoreKit)';

  @override
  String get cince => '✈️ จีน (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'ขอแสดงความยินดี! คุณได้กลายเป็น Angel Investor อย่างเป็นทางการของ $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'เข้าสู่ระบบเพื่ออ่าน';

  @override
  String get yayindanAl => 'ดึงข้อมูล';

  @override
  String get oglu => 'ลูกชาย';

  @override
  String get stratejikOyunlarOynarim => 'ฉันเล่นเกมเชิงกลยุทธ์';

  @override
  String tokenHatasiE(Object e) {
    return 'โทเค็นผิดพลาด: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'เลือกเสียงที่แตกต่างกันสำหรับตัวละครแต่ละตัว ในระหว่างการอ่าน TTS บทสนทนาจะถูกอ่านโดยอัตโนมัติด้วยเสียงที่จับคู่';

  @override
  String get kizi => 'ลูกสาว';

  @override
  String get hazirDegradeTemalari => 'ธีมไล่ระดับสีพร้อม';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.ความยาวย่อหน้า';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'ข้อผิดพลาดในการดำเนินการห้องสมุด: $e';
  }

  @override
  String get ayarlarCodex => 'การตั้งค่า - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'เพิ่มรายได้สุทธิของคุณ 60% โดยเพิ่มขึ้น';

  @override
  String get telifSecin => 'เลือกลิขสิทธิ์';

  @override
  String get anaKategori => 'หมวดหมู่หลัก';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.มาราธอนคำ';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'ตัวอย่าง: สิทธิ์เข้าถึงตอนใหม่ล่วงหน้า 1 สัปดาห์ สิทธิ์ในการตั้งชื่อตัวละคร...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการถอนอัตราแลกเปลี่ยน: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'ข้อผิดพลาดของแพลตฟอร์ม (เพลง): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: การเริ่มต้นหมดเวลาหลังจาก 15 วินาที';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'ใช้ตัวเลือก ผู้ใช้ที่คุณบล็อกสามารถจัดการได้ในการตั้งค่า > ผู้ใช้ที่ถูกบล็อก';

  @override
  String get okunmaOrani => 'อัตราการอ่าน';

  @override
  String get brutKazanc => 'กำไรขั้นต้น';

  @override
  String get amerikaBirlesikDevletleri => 'สหรัฐอเมริกา';

  @override
  String get kullaniciAdinizi2Haftada =>
      'คุณสามารถเปลี่ยนชื่อผู้ใช้ของคุณทุกๆ 2 สัปดาห์ คุณสามารถเรียกชื่อเดิมกลับมาได้ภายใน 2 สัปดาห์';

  @override
  String get cormorantGaramond => 'นกกาน้ำ Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'ข้อผิดพลาดบริการแจ้งเตือน: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ยืนยันอีเมลเรียบร้อยแล้ว!';

  @override
  String get kufur2 => 'สบถ2';

  @override
  String get telifHakki => 'ลิขสิทธิ์';

  @override
  String get konumSehir => 'ที่ตั้ง / เมือง';

  @override
  String get gorselYuklenemedi => 'โหลดภาพไม่สำเร็จ';

  @override
  String get henuzYayinlanmisVeyaKayitli => 'ยังไม่มีตอนออกหรือบันทึก';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: ข้อกำหนดการตรวจสอบล้มเหลวหรือหมดเวลา: $e';
  }

  @override
  String get tartismalarCodex => 'การสนทนา - Codex';

  @override
  String get yazarlikAraclari => 'เครื่องมือการเขียน';

  @override
  String get kapi => 'ประตู';

  @override
  String get birArkadasinSeniHayal =>
      'เพื่อนคนหนึ่งทำให้คุณผิดหวัง ไม่ว่าคุณจะทำอะไร?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'เขียนตอนจบที่แตกต่างกัน 2 แบบขึ้นอยู่กับการเลือกของผู้อ่าน';

  @override
  String get coinSales => 'เหรียญและการขาย';

  @override
  String get ucretsizEser => 'งานฟรี';

  @override
  String hataOlustuE1(Object e) {
    return 'เกิดข้อผิดพลาด: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'แล้วพบกันใหม่! 😢';

  @override
  String get iletisim => 'ติดต่อ';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการอัปโหลดรูปภาพ: $e';
  }

  @override
  String get telifHakkiLisansi => 'ใบอนุญาตลิขสิทธิ์';

  @override
  String get muzikBittiVeDurdu => 'เพลงจบลงและหยุดลง';

  @override
  String get altMenudeki => 'ในเมนูย่อย';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'เชื่อมโยง zum Zurücksetzen ไปที่อีเมล Bitte Spam-Ordner พรูเฟน';

  @override
  String get bilinmeyenKullanici => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String get seninleEtkilesimeGecti => 'มีปฏิสัมพันธ์กับคุณ';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'วันที่: $formatDate(ข้อมูล[';
  }

  @override
  String get str1317Yas => '13 - 17 ปี';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'คุณสามารถเพิ่มเรื่องราวลงในห้องสมุดของคุณได้โดยคลิกที่ปุ่ม ห้องสมุดของคุณประกอบด้วยสองส่วน: รายการเรื่องรออ่าน (เรื่องราวที่คุณบันทึกไว้) และการดาวน์โหลด (เรื่องราวที่คุณดาวน์โหลดสำหรับการอ่านแบบออฟไลน์)';

  @override
  String get paraCekmeTalepleri => 'คำขอถอนเงิน';

  @override
  String get silver1 => 'เงิน';

  @override
  String get basliksiz => 'ไม่มีชื่อ';

  @override
  String get enCokBegenilenler => 'ชอบมากที่สุด';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'ข้อผิดพลาดของร้านค้า: $response.error';
  }

  @override
  String get tanitimlar => '📷 โปรโมชั่น';

  @override
  String get ortakYazarAraEkle => 'ค้นหาและเพิ่มผู้เขียนร่วม';

  @override
  String get yazarlikStudyosu => 'สตูดิโอเขียน';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'ฉันจะพยายามแก้ไขสถานการณ์อย่างมีชั้นเชิง';

  @override
  String get ozelLinkBasligi => 'ชื่อลิงก์ที่กำหนดเอง';

  @override
  String get okuyucuReaksiyonlariDuygu => 'ปฏิกิริยาของผู้อ่าน (อารมณ์)';

  @override
  String profileInitErrorE(Object e) {
    return 'ข้อผิดพลาดในการเริ่มต้นโปรไฟล์: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'ไม่สามารถดำเนินการกระบวนการสนับสนุนให้เสร็จสิ้นได้ อาจมีเงินทุนไม่เพียงพอ';

  @override
  String get hikayeyiYayinla => 'เผยแพร่เรื่องราว';

  @override
  String durdurmaHatasiE(Object e) {
    return 'หยุดข้อผิดพลาด: $e';
  }

  @override
  String get yazarTavsiyesi => 'คำแนะนำผู้เขียน';

  @override
  String get henuzBirOrtakYazar => 'ยังไม่มีการเพิ่มผู้เขียนร่วม';

  @override
  String get abonelikAppStoreUzerinden =>
      'การสมัครสมาชิกได้รับการจัดการผ่าน App Store มันจะต่ออายุโดยอัตโนมัติเว้นแต่จะยกเลิกอย่างน้อย 24 ชั่วโมงก่อนวันหมดอายุ';

  @override
  String get maraton => 'มาราธอน';

  @override
  String get characterdescription => 'คำอธิบายตัวละคร';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'ตัวละครควรเข้าไปในปราสาทเก่าหรือหนีเข้าไปในป่า?';

  @override
  String get ilkMesajiGondererekSohbeti => 'เริ่มการสนทนาด้วยการส่งข้อความแรก!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'เรื่องราวลึกลับและระทึกขวัญอันน่าดื่มด่ำก่อนนอน';

  @override
  String get yayinlananHikayeler => 'เรื่องราวที่ตีพิมพ์';

  @override
  String get newprofileimage => 'ใหม่โปรไฟล์รูปภาพ';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'ขั้นตอนที่ $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'ใช้ตัวเลือก คำพูดของคุณจะถูกสร้างขึ้นเป็นภาพที่มีสไตล์พร้อมปกเรื่องราว และคุณสามารถแชร์บนโซเชียลมีเดียได้';

  @override
  String get cokDilliDuyuruSistemi => 'ระบบประกาศหลายภาษา';

  @override
  String get okumaDeneyiminiziBirUst =>
      'ยกระดับประสบการณ์การอ่านของคุณไปอีกระดับ';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories เรื่องราว • $stories (ผู้ติดตาม) ผู้ติดตาม';
  }

  @override
  String get hizliAtlanan => '⚡ ข้ามด่วน';

  @override
  String get profilCodex => 'โปรไฟล์ - Codex';

  @override
  String get estetikOkumaTemalariPastel => 'ธีมการอ่านที่สวยงามและโหมดพาสเทล';

  @override
  String usernameprofiledata(Object profileData) {
    return '- ชื่อผู้ใช้=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'การตั้งค่าราคางาน';

  @override
  String get askinBinbirTonu => 'ความรักพันเฉด';

  @override
  String get fransizcaFr => 'ฝรั่งเศส (ฝรั่งเศส)';

  @override
  String get kaldir => 'ลบ';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] ตู้โชว์: $lang / 5';
  }

  @override
  String get premiumprovider => 'พรีเมี่ยมผู้ให้บริการ';

  @override
  String get secenekA => 'ตัวเลือก ก';

  @override
  String get incele => 'รีวิว';

  @override
  String get enviamosUmLinkDe =>
      'ขอลิงค์สำหรับการยืนยันอีเมล Verifique sua caixa de entrada (e พาสต้าเดสแปม) และกลุ่มไม่มีลิงก์';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'การสนทนาเป็นพื้นที่ฟอรัมที่สมาชิกชุมชนสามารถโพสต์เกี่ยวกับเรื่องราวหรือหัวข้อทั่วไปได้ คุณสามารถสร้างโพสต์ แสดงความคิดเห็น กดไลค์ และเข้าร่วมโพสต์ของผู้อื่นได้';

  @override
  String get haftaninEnIyileri => 'ดีที่สุดประจำสัปดาห์';

  @override
  String get acikTema => 'เปิดธีม';

  @override
  String get turkiye => 'ตุรกี';

  @override
  String get sesli => 'ดัง';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'คุณคิดว่าคุณติดกับดัก แต่คุณพบว่าตัวเองอยู่ในเมืองใต้ดินที่ล้ำสมัย...';

  @override
  String get ispremiumonly => 'เป็นพรีเมี่ยมเท่านั้น';

  @override
  String get enAktifAksam => 'ใช้งานมากที่สุด: ตอนเย็น';

  @override
  String get gezinmekIcinYonTuslari => 'ปุ่มลูกศร / Spacebar เพื่อนำทาง';

  @override
  String get narrationBasariylaYuklendi => 'อัปโหลดคำบรรยายสำเร็จแล้ว!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().มิลลิวินาทีSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการเลือกรูปภาพ: $e';
  }

  @override
  String get topluSistemMesaji1 => 'ข้อความระบบจำนวนมาก';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'ย่อหน้า.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'การเดินทางข้ามเวลา';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการกำหนดค่าการฟัง: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'เพิ่มเครื่องหมาย: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [วินิจฉัย] ProfileCheckWrapper -> การส่งคืนโครงการโหลด';

  @override
  String get kullaniciDilDagilimi => '🌐 การกระจายภาษาของผู้ใช้';

  @override
  String get hikayeninBirSonrakiBolumunde => 'จะเกิดอะไรขึ้นต่อไปในเรื่อง?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'คุณสามารถเข้าร่วมระบบสมัครสมาชิกผู้เขียนและส่งใบสมัครของคุณเพื่อรับการสนับสนุนจากผู้อ่านของคุณ ใบสมัครของคุณจะได้รับการตรวจสอบโดยผู้ดูแลระบบ';

  @override
  String get bagimsizCody => 'โคดี้อิสระ';

  @override
  String konumHatasiE(Object e) {
    return 'ข้อผิดพลาดเกี่ยวกับตำแหน่ง: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'ยังไม่มีการเผยแพร่ส่วนสำหรับแผนที่ความร้อน';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'ลิงก์รีเซ็ตรหัสผ่านได้ถูกส่งไปยังอีเมลแล้ว ตรวจสอบกล่องจดหมายและโฟลเดอร์สแปมของคุณ';

  @override
  String get yazmayaDevamEtmekIcin => 'คลิกเพื่อเขียนต่อ';

  @override
  String get yorumunuBegendi => 'ชอบความคิดเห็นของคุณ';

  @override
  String get studyoAraclari => 'เครื่องมือสตูดิโอ';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'ความมืดกำลังจะมา คุณต้องเตรียมพร้อม';

  @override
  String get turkce => '🇹🇷 ตุรกี';

  @override
  String get yeniKoleksiyonOlustur => 'สร้างคอลเลกชันใหม่';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'ขอแสดงความยินดี! คุณพบสมบัติที่สูญหายไปลึกเข้าไปในป่าและร่ำรวยขึ้น';

  @override
  String get yazarAbonesi => 'สมาชิกผู้เขียน';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'ไปที่หน้าโปรไฟล์ของผู้ใช้ที่คุณต้องการบล็อกและจากเมนู';

  @override
  String get ozelLinkUrl => 'URL ลิงก์ที่กำหนดเอง';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'ข้อผิดพลาดในการตรวจสอบไลบรารี: $e';
  }

  @override
  String get str1Bolum1 => 'ส่วนที่ 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'ไม่สามารถเริ่มต้น Firebase - ข้ามการตรวจสอบสิทธิ์';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] อ้างอิงโพสต์ของคุณ: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'คนกลาง - ขอให้ทุกคนมีความสุข';

  @override
  String get turkceAhmetemel => 'ตุรกี (อาห์เม็ต/เอเมล)';

  @override
  String get codexKullanimKosullariVe =>
      'ข้อกำหนดการใช้งาน Codex และแนวทางปฏิบัติของชุมชน';

  @override
  String get coinGelir => 'เหรียญและรายได้';

  @override
  String get devamEtmekIcinRecord => 'บันทึก\\เพื่อดำเนินการต่อ';

  @override
  String get hazirlaniyor => 'เตรียมพร้อม...';

  @override
  String get moderasyonBasvuru => 'การกลั่นกรองและการประยุกต์ใช้';

  @override
  String get codexAiLetsYou =>
      'Codex AI ช่วยให้คุณแชทกับตัวละครในเรื่องราวโดยใช้ปัญญาประดิษฐ์ โมเดล AI (Codex AI 2B) ทำงานบนอุปกรณ์ของคุณทั้งหมด โดยไม่ต้องใช้อินเทอร์เน็ต และข้อมูลของคุณจะไม่มีวันออกจากโทรศัพท์ของคุณ เข้าถึงแชทตัวละครได้จากหน้ารายละเอียดเรื่องราว';

  @override
  String get iniKesfet => 'ค้นพบ';

  @override
  String get platformIstatistikleri => 'สถิติแพลตฟอร์ม';

  @override
  String get charactername => 'ชื่อตัวละคร';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'ลบบัญชีของคุณอย่างถาวร การดำเนินการนี้ไม่สามารถยกเลิกได้';

  @override
  String get sadeceAbonelerIcin => 'สำหรับสมาชิกเท่านั้น';

  @override
  String get buyuBilgiGuctur => 'เวทมนตร์ - ความรู้คือพลัง';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'บางบทในเรื่องราวซีรีส์ต้นฉบับอาจถูกล็อค คุณสามารถเปิดส่วนเหล่านี้ได้โดยใช้เหรียญ เมื่อคุณคลิกที่ส่วนที่ล็อค จำนวนเหรียญที่ต้องการจะปรากฏขึ้น หากคุณมีเงินทุนไม่เพียงพอ ให้ไปที่ Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'ความสนใจและประเภท';

  @override
  String get ozelAbonelikSistemiIle =>
      'เริ่มสร้างรายได้ด้วยระบบสมัครสมาชิกพิเศษ';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — สร้างด้วย Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'รวม $sortedEntries.length ภาษาที่แตกต่างกัน';
  }

  @override
  String get firstappearance => 'การปรากฏตัวครั้งแรก';

  @override
  String get kalabaliklaraIlhamVerdigini => 'สร้างแรงบันดาลใจให้กับฝูงชน';

  @override
  String get toplamOkunma1 => 'อ่านทั้งหมด';

  @override
  String get secenekEklenmemisYolKesik => 'ไม่มีการเพิ่มตัวเลือก (ทางตัน)';

  @override
  String get oGeceSokakLambalari1 =>
      'คืนนั้นไฟถนนไม่เคยดับ แต่ความมืดกลับรุนแรงกว่าที่เคย';

  @override
  String get ask1 => 'รัก';

  @override
  String get hikayenizeCarpiciBirIsim => 'ตั้งชื่อเรื่องราวของคุณให้โดดเด่น';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'ข้อความพิเศษสำหรับ $userName';
  }

  @override
  String get henuzBirBolumYok => 'ยังไม่มีบท';

  @override
  String l10narabic(Object l10n) {
    return '🇮🇱 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'ข้อความ - โคเด็กซ์';

  @override
  String get kullaniciAdiHandle => 'ชื่อผู้ใช้ (@handle)';

  @override
  String get appStoreUzerinden => 'ผ่านทาง App Store';

  @override
  String get anaKarakterler => 'ตัวละครหลัก';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.ต้นทุนเหรียญ';
  }

  @override
  String get baslik => 'ชื่อเรื่อง *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'ผู้เขียนจะเขียนบทต่อไปตามตัวเลือกที่ได้รับคะแนนโหวตมากที่สุด! ($poll.คะแนนโหวตทั้งหมด)';
  }

  @override
  String get efektlerUygulaniyor => 'ใช้เอฟเฟกต์...';

  @override
  String get muzikManuelOlarakDurduruldu => 'เพลงถูกหยุดด้วยตนเอง';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'เขียนคำอธิบายสั้น ๆ ที่จะดึงดูดผู้อ่าน นี่คือข้อความแสดงเรื่องราวของคุณ...';

  @override
  String get hikayeTaslagaAlindi => 'ร่างเรื่องราวแล้ว';

  @override
  String hataEmessage(Object e) {
    return 'ข้อผิดพลาด: $e.ข้อความ';
  }

  @override
  String get motorBaslatilamadi => '(เครื่องยนต์สตาร์ทไม่ติด)';

  @override
  String get icgudumeGuvenirim => 'ฉันเชื่อสัญชาตญาณของฉัน';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'ปลดล็อคด้วยเหรียญ $coinCost';
  }

  @override
  String get kahramaninZihninden => 'จากจิตใจของฮีโร่';

  @override
  String get enCokOkunanlar => 'อ่านมากที่สุด';

  @override
  String get birKullanici => 'ผู้ใช้';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'ใช่! ในฐานะผู้เขียน คุณสามารถเพิ่มบันทึกเสียงลงในบทของคุณได้ ผู้อ่านสามารถฟังบันทึกเสียงของผู้เขียนขณะอ่านบทได้ คุณลักษณะนี้เสริมสร้างความผูกพันระหว่างผู้อ่านและนักเขียน';

  @override
  String get fransizcaFrancais => '🇫🇷 ฝรั่งเศส (ฝรั่งเศส)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการโหลดการกำหนดค่า: $e';
  }

  @override
  String get populerYazarlar => 'นักเขียนยอดนิยม';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'เขียนนิยายใหม่ กำกับบท และเพิ่มจำนวนผู้อ่านของคุณ';

  @override
  String yorumHatasiE(Object e) {
    return 'ข้อผิดพลาดของความคิดเห็น: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'ความรักอันเร่าร้อน การเผชิญหน้าอันน่าจดจำ และอารมณ์อันเข้มข้น';

  @override
  String get premiumOnly => 'พรีเมี่ยมเท่านั้น';

  @override
  String get seniEnIyiTanimlayan =>
      'คุณลักษณะใดที่กำหนดความเป็นคุณได้ดีที่สุด?';

  @override
  String get uyeliginizAktif => 'สมาชิกภาพของคุณเปิดใช้งานอยู่';

  @override
  String get cografiKonum => 'ที่ตั้งทางภูมิศาสตร์';

  @override
  String get kararNoktasi => 'จุดตัดสินใจ';

  @override
  String get example1WeekEarly =>
      'ตัวอย่าง: สิทธิ์ในการเข้าถึงบทต่างๆ ก่อนกำหนด 1 สัปดาห์ สิทธิ์ในการตั้งชื่อตัวละคร...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'ใช้แผงด้านซ้ายเพื่อเริ่มส่งข้อความหรือเปิดการสนทนาใหม่';

  @override
  String get editorunVitrini => 'ตู้โชว์ของบรรณาธิการ';

  @override
  String get paylastiginBirSeyiBegendi => 'ชอบสิ่งที่คุณแบ่งปัน';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'คุณไม่สามารถโต้ตอบกับผู้ใช้รายนี้ได้';

  @override
  String get str0Coin => '] ?? 0 เหรียญ';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return 'ผู้ใช้ $count (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'ขอความช่วยเหลือ';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'อาณาจักรเวทมนตร์ มังกร และการเดินทางในตำนาน';

  @override
  String get bolumBitirmeOrani => 'อัตราการสำเร็จของแผนก';

  @override
  String get yetersiz => 'ไม่เพียงพอ';

  @override
  String get alintiBegeni => 'อ้างอิง / ชอบ';

  @override
  String get sonAktiviteler => 'กิจกรรมล่าสุด';

  @override
  String get codexOrijinal => 'โคเด็กซ์ของแท้';

  @override
  String get ingiltere => 'อังกฤษ';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'เพิ่มความน่าเชื่อถือของคุณโดยรับป้ายผู้เขียนที่ได้รับการยืนยัน';

  @override
  String get gunlukOkuma => 'การอ่านรายวัน';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'ส่งการแจ้งเตือนที่น่าสนใจด้วยอิโมจิเพื่อดึงดูดผู้ใช้มาที่แอป';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'เพิ่มแบบสำรวจในตอนท้ายของส่วนที่ผู้อ่านสามารถลงคะแนนได้';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'ข้อผิดพลาดในการแยกข้อความ: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'ข้อผิดพลาดเอาต์พุต: $e';
  }

  @override
  String get yasDagilimi => '🎂 การกระจายอายุ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'เคล็ดลับรายได้: อัตราการแปลงของคุณอยู่ที่ $conversionRate.toStringAsFixed(1)%! ราคาเหรียญต่อตอน: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'การตรวจสอบสถานะพรีเมียมล้มเหลว: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 การกระจายเพศ';

  @override
  String get birKullanici1 => 'ผู้ใช้';

  @override
  String get henuzBirMesajlasmaGecmisi => 'ยังไม่มีประวัติการส่งข้อความ';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'ข้อผิดพลาดของตัวฟัง FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'ค่าธรรมเนียมส่วนปกติ';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'ยังไม่ได้เพิ่มคำอธิบายเรื่องราว';

  @override
  String get sesNetlestirme => 'การชี้แจงด้วยเสียง';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'ข้อผิดพลาดในการเลือกภาพหน้าปก: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length เพิ่มในคอลเลกชัน';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name ส่งแล้ว!';
  }

  @override
  String get seviyeAtladin => 'คุณเลเวลอัพแล้ว! 🎉';

  @override
  String get birGruptaHangiRolu => 'คุณมีบทบาทอะไรในกลุ่ม?';

  @override
  String get finansMagaza => 'การเงินและร้านค้า';

  @override
  String get sagUstMenudekiCekmece1 =>
      'คุณสามารถสลับระหว่างโหมดกลางคืนและโหมดกลางวันได้โดยใช้สวิตช์สลับธีมจากเมนูลิ้นชักในเมนูด้านบนขวา';

  @override
  String get enCokTakipciliYazarlar => 'ผู้เขียนที่มีผู้ติดตามมากที่สุด';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(บริบท)!.ย่อหน้า $AppLocalizations! + 1 - $AppLocalizations.of(บริบท)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'เขามอบส่วนของเขาให้!';

  @override
  String get firtinaHerSeyiYok =>
      'พายุทำลายทุกสิ่ง ตอนนี้คุณเป็นผู้ปกครองคนใหม่ของเกาะนี้แล้ว...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'อ่านเรื่องราวเชิงโต้ตอบที่ยอดเยี่ยมนี้ในแอป Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'การไหลและการสูญเสีย';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'ข้อผิดพลาดในการดึงข้อมูลเทรนด์: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'ยังไม่มีการเพิ่มชีวประวัติ';

  @override
  String get coinprice => 'ราคาเหรียญ';

  @override
  String get sonYildizGemisi => 'ยานอวกาศลำสุดท้าย';

  @override
  String get iyiBirBaslikVe =>
      'ชื่อและบทสรุปที่ดีดึงดูดผู้อ่านของคุณได้มากกว่า 60% เขียนสั้นและมีส่วนร่วม';

  @override
  String get profileimg => 'โปรไฟล์Img';

  @override
  String get ozgurluk => 'เสรีภาพ';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'หากคุณออก การลงทะเบียนของคุณจะถูกลบ คุณแน่ใจเหรอ?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'ป้ายพรีเมียมพิเศษจะปรากฏบนโปรไฟล์และความคิดเห็นของคุณ';

  @override
  String get isvicre => 'สวิตเซอร์แลนด์';

  @override
  String bolumDocid(Object doc) {
    return 'ส่วน $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'มีผู้แสดงความคิดเห็นมากที่สุด';

  @override
  String get kizilGezegendeYasaminIlk => 'ก้าวแรกของชีวิตบนดาวเคราะห์สีแดง';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüçĞıÖşÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'ข้อผิดพลาดในการสร้างแชท: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'ยังไม่มีพงศาวดารหรือคำอธิบายโดยละเอียดเกี่ยวกับภูมิภาคนี้';

  @override
  String get yukle => 'อัปโหลด';

  @override
  String get efsaneOlarakHatirlananBir => 'โดยมีฮีโร่ที่ถูกจดจำไว้เป็นตำนาน';

  @override
  String get hataOlustu1 => 'เกิดข้อผิดพลาด:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'คุณสามารถเริ่มต้นใหม่ทั้งหมดหรือสร้างเรื่องราวของคุณได้ในไม่กี่วินาทีโดยใช้เทมเพลตสำเร็จรูปของเรา';

  @override
  String get girisYapKayitOl => 'เข้าสู่ระบบ / ลงทะเบียน';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'ได้รับข้อความเบื้องหน้า: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'เปลี่ยนชื่อห้อง';

  @override
  String get onemliBilgilendirme => '⚠️ข้อมูลสำคัญ';

  @override
  String get isimsizDugum => 'โหนดที่ไม่มีชื่อ';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 เดือนที่แล้ว';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'อัปเดตรหัสผ่านบัญชีของคุณอย่างปลอดภัย';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'คุณยังไม่มีประวัติการอ่าน\\nเริ่มอ่านเรื่องราวได้เลย!';

  @override
  String bolumI11(Object i) {
    return 'ส่วน $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'จุดละทิ้งที่มีความเสี่ยง';

  @override
  String get gizliGucSessizceHallederim =>
      'พลังที่ซ่อนอยู่ - ฉันจัดการมันอย่างเงียบ ๆ';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'เมื่อคุณลืมตาขึ้น คุณพบว่าตัวเองอยู่บนเกาะที่ไม่คุ้นเคย มีสองเส้นทางก่อนที่คุณจะ ...';

  @override
  String hosGeldinUsername(String userName) {
    return 'ยินดีต้อนรับ $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'ข้อผิดพลาดในการเข้าสู่ระบบ Google: $e';
  }

  @override
  String get cikVeSil => 'ออกและลบ';

  @override
  String get codexIkiAnaHikaye =>
      'Codex นำเสนอเรื่องราวหลัก 2 รูปแบบ:\\n\\n• เรื่องราวปกติ: การเขียนบทในรูปแบบหนังสือแบบดั้งเดิม\\n• เรื่องราวในแชท: การเล่าเรื่องในรูปแบบข้อความ (บทสนทนาสไตล์ WhatsApp)\\n\\nคุณสามารถเพิ่ม แก้ไข และเผยแพร่บทในทั้งสองรูปแบบ';

  @override
  String get codexPremiumMonthlySubscription =>
      'การสมัครสมาชิก Codex Premium รายเดือนมอบ:\\n\\n• ประสบการณ์แบบไม่มีโฆษณา\\n• 45 Codex Coins ทุกเดือน\\n• ป้ายพรีเมียมสุดพิเศษบนโปรไฟล์และความคิดเห็นของคุณ\\n\\nการสมัครสมาชิกได้รับการจัดการผ่าน Google Play';

  @override
  String get twitterXKullaniciAdi => 'ชื่อผู้ใช้ทวิตเตอร์/X';

  @override
  String get bolumSayisi => 'จำนวนตอน';

  @override
  String get kitaplikta => 'ในห้องสมุด';

  @override
  String get okurunYapabilecegi2Farkli =>
      'ระบุการตัดสินใจที่แตกต่างกัน 2 รายการที่ผู้อ่านสามารถทำได้';

  @override
  String get yazarOnaylariMaviTik => 'การอนุมัติผู้เขียน (ขีดสีน้ำเงิน)';

  @override
  String get yayinlananHikaye => 'เรื่องราวที่เผยแพร่';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'คลิกด้านบนเพื่อแสดงประกาศพิเศษแก่ผู้ใช้ที่เปิดแอปพลิเคชัน';

  @override
  String get yayinlaniyor => 'กำลังเผยแพร่...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price เหรียญ/เดือน';
  }

  @override
  String get farkliHesaplaGirisYap => 'เข้าสู่ระบบ/ออกจากระบบด้วยบัญชีอื่น';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'ข้อความนี้จะถูกส่งไปยังผู้ใช้ทุกคนบนแพลตฟอร์มโดยไม่มีข้อยกเว้น กรุณาใช้อย่างระมัดระวัง';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'เวลากำลังจะหมด เราจะพบความจริงหรือไม่?';

  @override
  String get yazarStudyosu1 => 'สตูดิโอนักเขียน';

  @override
  String get secki => 'การคัดเลือก';

  @override
  String get danismanPlanYaparim => 'ที่ปรึกษา — ฉันวางแผน';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'เมื่อฉันยืนอยู่บนขอบสุดท้ายของจักรวาล ไม่มีอะไรเหลือให้มองย้อนกลับไป มีเพียงเสียงกระซิบและความทรงจำอันสดใส';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'ข้อผิดพลาดในการอัปโหลดบันทึกเสียง: $e';
  }

  @override
  String get herTurluSoruVe => 'สำหรับคำถามและข้อเสนอแนะ';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'ฝนตกปรอยๆ และจังหวะโลฟี่สอดคล้องกับผู้อ่านในห้องที่เงียบสงบ';

  @override
  String get profilCodex1 => '- โปรไฟล์ - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'ข้อผิดพลาดในการเล่นเพลง: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'แตะไอคอนความคิดเห็นที่ด้านล่างของหน้าจอการอ่านเพื่อเขียนความคิดเห็นเกี่ยวกับบทนั้น คุณยังสามารถเลือกย่อหน้าเพื่อแสดงความคิดเห็นแบบอินไลน์ได้โดยตรงในส่วนนั้น';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'เมื่อวาน $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 เครื่องพักสายตา (กรองแสงสีฟ้า)';

  @override
  String get podcastTarzi => 'สไตล์พอดแคสต์';

  @override
  String get tumHikayeler => 'เรื่องราวทั้งหมด';

  @override
  String get baslangic => 'เริ่ม';

  @override
  String get kararAnketiEkle => 'เพิ่มแบบสำรวจการตัดสินใจ';

  @override
  String get buttonInTheBottom =>
      'ปุ่มในเมนูด้านล่างเพื่อสร้างเรื่องราวใหม่ เพิ่มชื่อเรื่อง ภาพปก หมวดหมู่ แท็ก และข้อมูลตัวละคร แล้วเลือกระหว่าง';

  @override
  String get dileGoreBildirimGonder => 'ส่งการแจ้งเตือนตามภาษา';

  @override
  String get anaSayfadaVeyaKesfet =>
      'คลิกเรื่องราวในหน้าแรกหรือในส่วนสำรวจ ในหน้ารายละเอียดเรื่องราว';

  @override
  String get oGeceSokakLambalari2 =>
      'คืนนั้นไฟถนนไม่เคยดับ แต่ความมืดกลับรุนแรงกว่าที่เคย...';

  @override
  String get interaktif => 'โต้ตอบ';

  @override
  String get codexYazari => 'ผู้เขียนโคเด็กซ์';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: เกิดข้อผิดพลาดในการอ่านการปัด (ตรวจสอบกฎ): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'เมื่อสมัครรับข้อมูลผู้เขียนรายนี้ คุณจะสามารถเข้าถึงตอนพิเศษ เนื้อหาเบื้องหลัง และสิทธิพิเศษของชุมชนผู้เขียน';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inชั่วโมงที่แล้ว';
  }

  @override
  String get comez => 'สามเณร';

  @override
  String get introduceTuCorreoPara =>
      'แนะนำ tu correo para recibir un enlace de restablecimiento';

  @override
  String get dileGoreBildirim => 'การแจ้งเตือนตามภาษา';

  @override
  String get topluAlimdaBolumUcreti => 'ค่าธรรมเนียมส่วนสำหรับการซื้อจำนวนมาก';

  @override
  String get fotograf => 'ภาพถ่าย';

  @override
  String get donusumOrani => 'อัตราการแปลง';

  @override
  String get kategoriSecin => 'เลือกหมวดหมู่';

  @override
  String get netGelirYazaraKalan => 'รายได้สุทธิ (ส่วนที่เหลือเป็นของผู้เขียน)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'ในบทที่มีการบรรยายด้วยเสียง เครื่องเล่นเสียงระดับพรีเมียมจะเปิดขึ้น มันมีคุณสมบัติต่างๆ เช่น การติดตามข้อความสไตล์คาราโอเกะ อีควอไลเซอร์ บุ๊กมาร์ก การควบคุมความเร็ว ตัวตั้งเวลาปิดเครื่อง และการดาวน์โหลด';

  @override
  String get geceOkumalari => 'การอ่านตอนกลางคืน';

  @override
  String get ahmetYilmaz => 'อาเหม็ด ยิลมาซ';

  @override
  String get anExclusiveBadgeAppears =>
      'ป้ายสถานะพิเศษจะปรากฏบนโปรไฟล์และความคิดเห็นของคุณ';

  @override
  String get profileimageurl => 'โปรไฟล์ImageUrl';

  @override
  String get thisStoryIsFree =>
      'เรื่องนี้ฟรี เปลี่ยนตัวเลือกการกำหนดราคาในการตั้งค่าเพื่อเริ่มรับเหรียญ';

  @override
  String get kullaniciDuzeltildi => '] ผู้ใช้แก้ไขแล้ว';

  @override
  String get buradaHerSeyGorundugunden =>
      'ทุกอย่างที่นี่แตกต่างไปจากที่คิดไว้มาก...';

  @override
  String get genelBakis => 'ภาพรวม';

  @override
  String countKisi(int count) {
    return '$count คน';
  }

  @override
  String hataE1(Object e) {
    return 'ข้อผิดพลาด: $e';
  }

  @override
  String get secenekB => 'ตัวเลือก ข';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:บอกว่า|เขาถาม|ตะโกน|กระซิบ|พูด)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] เหรียญโคเด็กซ์';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins เป็นสกุลเงินเสมือนในแอป คุณสามารถรับได้โดย:\\n\\n• เข้าสู่ระบบรายวัน\\n• อ่านเรื่องราว\\n• ลาออก\\n• รับป้ายความสำเร็จ\\n• การอยู่ในอันดับสูงบนกระดานผู้นำ\\n\\nคุณสามารถซื้อเหรียญจากร้านเหรียญผ่าน Google Play ได้เช่นกัน';

  @override
  String get yonetDuzenle => 'จัดการและแก้ไข';

  @override
  String get sonSoruSeninHikyen =>
      'คำถามสุดท้าย เรื่องราวของคุณควรจบลงอย่างไร?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'คุณสามารถเริ่มอ่านได้โดยกดปุ่ม คุณสามารถเปลี่ยนขนาดข้อความ แบบอักษร ระยะห่างระหว่างบรรทัด และรูปแบบการอ่าน (สว่าง มืด ซีเปีย กระดาษ) บนหน้าจอการอ่านได้';

  @override
  String get tamamlandi1 => 'เสร็จสิ้น';

  @override
  String get takipciler => 'ผู้ติดตาม';

  @override
  String get dugum => 'โหนด';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'เข้าร่วมกับเราเพื่อเขียนเรื่องราวของคุณเอง พูดคุยกับชุมชน และอื่นๆ อีกมากมาย';

  @override
  String get premiumEserinizBulunmuyor => 'คุณไม่มีงานพิเศษ';

  @override
  String get huzun => '#ความโศกเศร้า';

  @override
  String get buyukSavaslarVeZaferler => 'การต่อสู้และชัยชนะอันยิ่งใหญ่';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [วินิจฉัย] ProfileCheckWrapper -> การส่งคืน CompleteProfileScreen';

  @override
  String get takipEt => 'ติดตาม';

  @override
  String get noPremiumStoriesYet => 'ยังไม่มีเรื่องราวระดับพรีเมียม';

  @override
  String get turkceTr => 'ตุรกี (TR)';

  @override
  String get islemler => 'การทำธุรกรรม';

  @override
  String get dengeliOkuma => 'การอ่านที่สมดุล';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor => 'เงาแห่งอดีตตามเรามา...';

  @override
  String get ortKalmaSuresi => 'เฉลี่ย ระยะเวลาการเข้าพัก';

  @override
  String get kufur1 => 'สบถ1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'ส่วน: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'ช่วยผู้เขียนคนนี้สร้างเรื่องราวที่ดีขึ้นและสร้างโลกใหม่โดยสนับสนุนเขา! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'เชื่อมโยงเรื่องราวของคุณกับเรื่องราวที่เผยแพร่ของคุณ';

  @override
  String get aktifKullanicilarGorecek => 'ใช้งานอยู่ (ผู้ใช้จะเห็น)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders อ่านในส่วนนี้';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - ค้นพบ - Codex';
  }

  @override
  String get butonunaTiklayin => 'คลิกปุ่ม';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'มีความลับสำคัญมาบอก... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount ผู้คนกำลังอ่านเรื่องราวนี้กับคุณ';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - การสนทนา - Codex';
  }

  @override
  String get channelNameOnProfile => 'ชื่อช่องในโปรไฟล์';

  @override
  String initialMessageHatasiE(Object e) {
    return 'ข้อผิดพลาดข้อความเริ่มต้น: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ชั่วโมงการอ่านที่ใช้งานอยู่ของวัน';

  @override
  String get profilimCodex => 'โปรไฟล์ของฉัน - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'เมื่อคลิก คุณจะเห็นเรื่องราวทั้งหมดที่คุณอ่าน ตอนสุดท้ายที่คุณอ่านค้างไว้ และเวลาอ่านของคุณ';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [วินิจฉัย] ProfileCheckWrapper -> การกลับมาหน้าจอหลัก!';

  @override
  String get bunuOkuyanlarSunuDa => 'คนที่อ่านสิ่งนี้ก็อ่านสิ่งนี้ด้วย';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'จัดการประกาศที่ปรากฏขึ้นเมื่อผู้ใช้เปิดแอปพลิเคชันหรือเว็บไซต์ ระยะเวลา และอัตราการดู/คลิกได้ที่นี่';

  @override
  String get banaGercektenGuveniyorMusun => 'คุณเชื่อใจฉันจริงๆเหรอ?';

  @override
  String get yazaski => 'ซัมเมอร์เลิฟ';

  @override
  String get kagit1 => 'กระดาษ';

  @override
  String get chaptersWithAudioNarration =>
      'บทที่มีการบรรยายด้วยเสียงจะเปิดเครื่องเล่นเสียงระดับพรีเมียมที่มีการติดตามข้อความแบบคาราโอเกะ อีควอไลเซอร์ บุ๊กมาร์ก การควบคุมความเร็ว ตัวจับเวลาพักเครื่อง และตัวเลือกการดาวน์โหลด';

  @override
  String get isimsizEser => 'งานที่ไม่มีชื่อ';

  @override
  String get henuzHikayeBulunamadi => 'ยังไม่พบเรื่องราวใดๆ';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - สำรวจ - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'เสียงที่คุณได้ยินเมื่อหลับตา แท้จริงแล้วคือเสียงกรีดร้องอันเงียบงันของอดีต';

  @override
  String get kullaniciYok => 'ไม่มีผู้ใช้!';

  @override
  String get str1824Yas => '18 - 24 ปี';

  @override
  String get yorumOrani => 'อัตราความคิดเห็น';

  @override
  String get isimsizKitap => 'หนังสือไม่มีชื่อ';

  @override
  String get muzikJustaudioIleBaslatildi => 'เพลงเริ่มต้นด้วย just_audio';

  @override
  String get terkNoktasi => '🔴 จุดละทิ้ง';

  @override
  String get italya => 'อิตาลี';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount เหรียญ';
  }

  @override
  String get sistemYapilandirma => 'ระบบและการกำหนดค่า';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes นาทีที่แล้ว';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'คุณทำอะไรในเวลาว่าง?';

  @override
  String get ara => 'ค้นหา...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inชั่วโมงก่อน';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned เหรียญ';
  }

  @override
  String get acilisPopupDuyurulari => 'การเปิดประกาศแบบป๊อปอัป';

  @override
  String get zorBirKararVermek =>
      'คุณต้องตัดสินใจเรื่องที่ยากลำบาก ไม่ว่าคุณจะทำอะไร?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] ชอบสิ่งที่คุณแบ่งปัน';

  @override
  String get profilepicurl => 'โปรไฟล์PicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'ให้เขาเปิดประตูลับในปราสาท';

  @override
  String get sistemMesaji => 'ข้อความระบบ';

  @override
  String get codex => 'โคเด็กซ์ ✨';

  @override
  String get hedefDil => 'ภาษาเป้าหมาย';

  @override
  String get ozet => 'สรุป';

  @override
  String get satislar => 'การขาย';

  @override
  String get odemeler => 'การชำระเงิน';

  @override
  String get magaza => 'ร้านค้า';

  @override
  String get belirtmekIstemiyorum => 'เลือกที่จะไม่พูด';

  @override
  String get sohbetEt => 'แชท';

  @override
  String get begeni => 'ชอบ';

  @override
  String get yeniYanit => 'ตอบกลับใหม่';

  @override
  String get konumIzniReddedildi => 'การอนุญาตตำแหน่งถูกปฏิเสธ';

  @override
  String get harikaBirHikayeYaz => 'เขียนเรื่องราวที่ยอดเยี่ยม!';

  @override
  String get paylas => 'แบ่งปัน';

  @override
  String get yolunSonuBelirsiz => 'ปลายทางของเส้นทางไม่แน่นอน...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'การหารายได้ การจัดซื้อ และความรับผิดชอบ';

  @override
  String get codexWrapped1 => 'ห่อ Codex';

  @override
  String get memberAddedSuccessfully => 'เพิ่มสมาชิกเรียบร้อยแล้ว!';

  @override
  String get addMember => 'เพิ่มสมาชิก';

  @override
  String get searchByUsername => 'ค้นหาด้วยชื่อผู้ใช้...';

  @override
  String get shareChannel => 'แชร์ช่อง';

  @override
  String get addMembers1 => 'เพิ่มสมาชิก';

  @override
  String get editChannel1 => 'แก้ไขช่อง';

  @override
  String get deleteChannel => 'ลบช่อง';

  @override
  String get thisActionCannotBeUndone => 'การดำเนินการนี้ไม่สามารถยกเลิกได้';

  @override
  String get deleteChannel1 => 'ลบช่องใช่ไหม';

  @override
  String get leaveChannel => 'ออกจากช่อง';

  @override
  String get youWillNoLongerReceiveMessages => 'คุณจะไม่ได้รับข้อความอีกต่อไป';

  @override
  String get leaveChannel1 => 'ออกจากช่อง?';

  @override
  String get inviteOthersToJoin => 'เชิญผู้อื่นให้เข้าร่วม';

  @override
  String get channelId => 'รหัสช่อง';

  @override
  String get channelIdCopiedToClipboard => 'คัดลอกรหัสช่องไปยังคลิปบอร์ดแล้ว';

  @override
  String get channelOwner => 'เจ้าของช่อง';

  @override
  String get roomManagement => 'การจัดการห้องพัก';

  @override
  String get changePassword1 => 'เปลี่ยนรหัสผ่าน';

  @override
  String get detayPaneli => 'แผงรายละเอียด';

  @override
  String get dilLanguage => 'ภาษา';

  @override
  String get hedefDil1 => 'เฮเดฟ ดิล:';

  @override
  String get sistemiOnar => 'ระบบซ่อม';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'เขียนประโยคหรือคำพูดที่โดดเด่นเพื่อดึงดูดผู้อ่าน';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'คุณสามารถเพิ่มคำบรรยายหรือบริบทสั้นๆ ได้';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'อัปโหลดภาพพื้นหลังที่กำหนดเองหรือปรับแต่งการไล่ระดับสี';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'ตั้งชื่อเรื่องราวของคุณให้โดดเด่น';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'ฉันเป็นเจ้าของลิขสิทธิ์เรื่องราวนี้';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'เรื่องนี้มีเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get codexOriginals1 => 'ต้นฉบับของ Codex';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'เรื่องราวที่มีการอ่านและพูดคุยกันมากที่สุดโดยชุมชน';

  @override
  String get enCokOkunan10Hikaye => '10 อันดับเรื่องที่มีผู้อ่านมากที่สุด';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'เวทมนตร์ การผจญภัย โรงเรียน และจักรวาลอันน่าดื่มด่ำ';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'อัญมณีที่ซ่อนอยู่ซึ่งมีคะแนนสูงและรอการค้นพบ';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'จัดการความปลอดภัยของบัญชีของคุณและการตั้งค่าผู้ใช้';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'สร้างรายได้จากผลงานของคุณ อัปเกรดสถานะผู้แต่ง และเข้าร่วมกิจกรรม';

  @override
  String get toplulukEtkinlikler => 'ชุมชนและกิจกรรม';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'กฎแพลตฟอร์ม เงื่อนไขการใช้งาน และนโยบายความเป็นส่วนตัว';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'เข้าถึงเครื่องมือการจัดการระบบ การกลั่นกรอง การเงิน และการแสดงผลงาน';

  @override
  String get kutuphane => 'ห้องสมุด';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'สร้างนิยายหรือนิยายเรื่อง';

  @override
  String get bolumHediyesi => '🎁 โบลุม เฮดิเยซี!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'ช่องนี้มีไว้สำหรับการแจ้งเตือนในแอป';

  @override
  String get codexPremium1 => 'โคเด็กซ์ พรีเมียม';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'ส่งการแจ้งเตือนอีโมจิตามภาษาของอุปกรณ์';

  @override
  String get addPeopleToRoom => 'เพิ่มคนเข้าห้อง';

  @override
  String get searchMembers1 => 'ค้นหาสมาชิก';

  @override
  String get noAccessibleMembersFound => 'ไม่พบสมาชิกที่สามารถเข้าถึงได้';

  @override
  String get roomName => 'ชื่อห้อง';

  @override
  String get categoryName => 'ชื่อหมวดหมู่';

  @override
  String get voiceRoomFree => 'ห้องเสียง (ฟรี)';

  @override
  String get imageUrlOptional => 'URL รูปภาพ (ไม่บังคับ)';

  @override
  String get perdePitch => 'สนาม';

  @override
  String get syncStats => 'ซิงค์สถิติ';

  @override
  String get shareToChannel => 'แชร์ลงช่อง';

  @override
  String commentCountYorum(int count) {
    return '$count ความคิดเห็น';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories เรื่องราว • $stories ผู้ติดตาม';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — สร้างด้วย Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price เหรียญ/เดือน';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes นาที';
  }

  @override
  String wordCountKelime(int count) {
    return '$count คำพูด';
  }

  @override
  String durumStatus(String status) {
    return 'สถานะ: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'ขนาดโลโก้: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'วันที่: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'พิมพ์แท็กแล้วกด Enter';

  @override
  String get karakterAdiYazipEnterBasin => 'พิมพ์ชื่อตัวละครแล้วกด Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'ซีรีส์พิเศษที่คุณสามารถอ่านได้บน Codex เท่านั้น';

  @override
  String codexWrappedYear(String year) {
    return 'Codex ห่อ $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 ห่อ Codex $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'เครื่องหมาย $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'ฉัน $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ ซ่อมแซมระบบแล้ว: $result';
  }

  @override
  String get varsayilan => 'ค่าเริ่มต้น';

  @override
  String get ornBolum4tenDiyalog => 'เช่น บทสนทนาที่น่าจดจำจากบทที่ 4...';

  @override
  String get profilFotografiSubtitle =>
      'อวตารแบบวงกลมที่จะปรากฏในเรื่องราวและความคิดเห็นของคุณ';

  @override
  String get kapakFotografiSubtitle =>
      'ภาพกว้างที่จะปรากฏที่ด้านบนของโปรไฟล์ของคุณ แนะนำ: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName มอบบท \"$senderName\" ให้คุณ!';
  }

  @override
  String get birOkur => 'นักอ่าน';

  @override
  String get codysStudyo => 'สตูดิโอของโคดี้';

  @override
  String get yeniCodysTeaserOlustur => 'สร้างทีเซอร์ใหม่ของ Cody';

  @override
  String get codysYayinla => 'เผยแพร่ของโคดี้';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'เผยแพร่ทีเซอร์ของ Cody ใน Explore';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. การเชื่อมต่อเรื่องราว (ไม่บังคับ)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'เชื่อมโยงทีเซอร์ของ Cody กับเรื่องราวที่คุณเผยแพร่';

  @override
  String get alintiTeaserMetni => '2. ข้อความอ้างอิงและทีเซอร์';

  @override
  String get yazarNotuAciklama => '3. หมายเหตุผู้เขียน / คำอธิบาย (ไม่บังคับ)';

  @override
  String get gorselDegradeTasarimi => '4. การออกแบบภาพและการไล่ระดับสี';

  @override
  String get bagimsizCodys => 'โคดี้อิสระ';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'คุณไม่มีเรื่องราวที่เผยแพร่ คุณยังสามารถเผยแพร่ของ Cody ได้อย่างอิสระ';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'คุณต้องเข้าสู่ระบบเพื่อแบ่งปัน Cody\'s';

  @override
  String get codysBasariylaYayinlandi => 'เผยแพร่ Cody สำเร็จแล้ว! 🎉';

  @override
  String get codysOlusturCodex => 'สร้างโคดี้ - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบโหนด \"$title\"';
  }

  @override
  String dugumSilindi(String title) {
    return 'ลบ \"$title\" แล้ว';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'อ่านเรื่องราวเชิงโต้ตอบที่น่าทึ่งนี้บนแอป Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'เขียนคำอธิบายสั้น ๆ เพื่อดึงดูดผู้อ่าน นี่คือข้อความแสดงเรื่องราวของคุณ...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'ไม่สามารถสร้างรหัสผ่านได้: $error';
  }

  @override
  String get buradanBaslaUst => '1. เริ่มที่นี่';

  @override
  String get hikayeSonuUst => 'เรื่องราวจบลง';

  @override
  String get kararNoktasiUst => 'จุดตัดสินใจ';

  @override
  String get son => 'สิ้นสุด';

  @override
  String get eksik => 'หายไป';

  @override
  String get baslikZorunlu => 'ชื่อเรื่อง *';

  @override
  String get kategoriZorunlu => 'หมวดหมู่ *';

  @override
  String get dilZorunlu => 'ภาษา *';

  @override
  String get hedefKitle => 'กลุ่มเป้าหมาย';

  @override
  String get kapakResmiUst => 'ภาพปก';

  @override
  String get orijinal => 'ต้นฉบับ';

  @override
  String get isimsizHikaye => 'เรื่องราวที่ไม่มีชื่อ';

  @override
  String get azOnce => 'แค่ตอนนี้';

  @override
  String get begen => 'ชอบ';

  @override
  String get yorum => 'ความคิดเห็น';

  @override
  String get hediye => 'ของขวัญ';

  @override
  String get geri => 'กลับ';

  @override
  String get yetiskin => 'เป็นผู้ใหญ่';

  @override
  String get karakterler => 'ตัวละคร';

  @override
  String get evet => 'ใช่';

  @override
  String get hayir => 'ไม่';

  @override
  String get genel => 'ทั่วไป';

  @override
  String get detaylar => 'รายละเอียด';

  @override
  String get ayarlar => 'การตั้งค่า';

  @override
  String get yeniHikayeOlustur => 'สร้างเรื่องราวใหม่';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'กำหนดข้อมูลพื้นฐานของเรื่องราวของคุณ';

  @override
  String get anonim => 'ไม่ระบุชื่อ';

  @override
  String get bolumlerUpper => 'บท';

  @override
  String get yazarUpper => 'ผู้เขียน';

  @override
  String get yorumlarUpper => 'ความคิดเห็น';

  @override
  String get duetBadge => 'ดูเอต';

  @override
  String get interaktifUpper => 'โต้ตอบ';

  @override
  String get goruntulenmeStat => 'จำนวนการดู';

  @override
  String get begeniStat => 'ชอบ';

  @override
  String get yorumStat => 'ความคิดเห็น';

  @override
  String get kelimeStat => 'คำพูด';

  @override
  String get okumaStat => 'อ่านเวลา';

  @override
  String get yayinTarihiLabel => 'วันที่เผยแพร่';

  @override
  String get durumLabel => 'สถานะ';

  @override
  String get dilLabel => 'ภาษา';

  @override
  String get telifLabel => 'ลิขสิทธิ์';

  @override
  String get hedefKitleLabel => 'กลุ่มเป้าหมาย';

  @override
  String get kelimeSuffix => 'คำพูด';

  @override
  String get dakikaSuffix => 'นาที';

  @override
  String get saatSuffix => 'ชั่วโมง';

  @override
  String bolumParam(Object number) {
    return 'บทที่ $number';
  }

  @override
  String get badgeOriginal => 'ต้นฉบับ';

  @override
  String get readsCountSuffix => 'อ่าน';

  @override
  String get likesCountSuffix => 'ชอบ';

  @override
  String get collectionNightReadsTitle => 'การอ่านตอนกลางคืน';

  @override
  String get collectionNightReadsSubtitle =>
      'เรื่องราวลึกลับและระทึกขวัญอันน่าดื่มด่ำก่อนนอน';

  @override
  String get collectionEpicWorldsTitle => 'มหากาพย์โลก';

  @override
  String get collectionEpicWorldsSubtitle =>
      'อาณาจักรเวทมนตร์ มังกร และการเดินทางในตำนาน';

  @override
  String get collectionHeartbeatTitle => 'การเต้นของหัวใจ';

  @override
  String get collectionHeartbeatSubtitle =>
      'ความโรแมนติกที่เร่าร้อน การเผชิญหน้าที่น่าจดจำ และอารมณ์อันเข้มข้น';

  @override
  String get tagTrailers => '🎬 ตัวอย่าง';

  @override
  String get tagAudio => '🎙️ เครื่องเสียง';

  @override
  String get tagNewDiscoveries => '✨ การค้นพบใหม่';

  @override
  String get startCodysFeed => 'เริ่มฟีดของ Cody';

  @override
  String get firstChapter => 'บทที่ 1';

  @override
  String get untitledBook => 'หนังสือไม่มีชื่อ';

  @override
  String get tagGlobal => 'ทั่วโลก';

  @override
  String get enYeni => 'ใหม่ล่าสุด';

  @override
  String get sonuc => 'ผลลัพธ์';

  @override
  String get aboutUs => 'เกี่ยวกับเรา';

  @override
  String get rules => 'กฎของชุมชน';

  @override
  String get contact => 'ติดต่อและสนับสนุน';

  @override
  String get legalNotice => 'ประกาศทางกฎหมาย';

  @override
  String get aboutUsTitle => 'เกี่ยวกับ Codex';

  @override
  String get aboutUsContent =>
      'ยินดีต้อนรับสู่ CODEX - อนาคตของการเล่าเรื่องดิจิทัล\n\n1. เราเป็นใคร\nCodex เป็นแพลตฟอร์มการอ่านเรื่องราวแบบโต้ตอบและการเขียนเชิงสร้างสรรค์ยุคใหม่ที่ออกแบบมาสำหรับผู้อ่านและผู้แต่งทั่วโลก เราผสมผสานการออกแบบภาพที่สมจริง กลไกตัวเลือกการเล่าเรื่องตามสาขา การสนทนาของชุมชน และการสร้างรายได้ของผู้สร้าง ให้เป็นประสบการณ์ข้ามแพลตฟอร์มที่ราบรื่นซึ่งพร้อมใช้งานบนเว็บ iOS และ Android\n\n2. ประสบการณ์การอ่านเชิงโต้ตอบ\n- ตัวเลือกของผู้อ่าน: กำหนดโครงเรื่องที่จุดเชื่อมต่อหลักและสำรวจตอนจบแบบอื่น\n- คำคมสั้นๆ ของ Cody: ค้นพบช่วงเวลาของเรื่องราว คำพูด และทีเซอร์ที่น่าดึงดูดใจ ที่สร้างขึ้นด้วยการ์ดไล่ระดับสีแบบกำหนดเอง\n- เสียงและคำบรรยาย: ฟังเรื่องราวด้วยเสียงบรรยายที่เข้มข้นและการเล่นเพลงประกอบที่ดื่มด่ำ\n- การสนทนาสดและความคิดเห็นในบรรทัด: เชื่อมต่อกับเพื่อนผู้อ่านภายในย่อหน้าของบท\n\n3. สำหรับนักเขียนและผู้สร้าง\n- การสร้างรายได้จากผู้สร้าง: รับรายได้จากเรื่องราวของคุณผ่านการล็อคบทแบบพรีเมียม การให้ทิปจากผู้อ่าน และการสมัครสมาชิกผู้เขียนพิเศษ\n- ครีเอเตอร์สตูดิโอ: ร่างเรื่องราว จัดการเอกสารตัวละคร ตั้งค่าโหนดสาขา ติดตามการวิเคราะห์ และปรับแต่งราคาปลดล็อคบท\n- ตราผู้แต่งที่ได้รับการยืนยัน: สร้างชื่อเสียง เพิ่มการค้นพบบนป้ายโฆษณาที่กำลังมาแรง และถอนรายได้เข้าบัญชีธนาคารของคุณโดยตรง\n\n4. การเข้าถึงทั่วโลก\nCodex ได้รับการแปลเป็น 60 ภาษาทั่วโลกพร้อมการแปลทันทีและการออกแบบเว็บไซต์ที่ตอบสนอง เพิ่มขีดความสามารถให้กับนักเล่าเรื่องและผู้อ่านทั่วทุกทวีป\n\nภารกิจ: เพื่อเพิ่มศักยภาพให้กับทุกเสียงในการบอกเล่าเรื่องราวของพวกเขา และมอบโลกที่ดื่มด่ำไร้ขอบเขตให้กับผู้อ่าน';

  @override
  String get communityRulesTitle => 'หลักเกณฑ์ของชุมชนและกฎของเนื้อหา';

  @override
  String get communityRulesContent =>
      'แนวทางชุมชน CODEX และนโยบายเนื้อหา\nอัปเดตล่าสุด: 2026\n\n1. ความเคารพและความปลอดภัย\nCodex เป็นชุมชนที่ยินดีต้อนรับสำหรับการแสดงออกอย่างสร้างสรรค์ เรารักษาความอดทนเป็นศูนย์สำหรับ:\n- การคุกคาม การกลั่นแกล้ง การข่มขู่ หรือคำพูดแสดงความเกลียดชังที่มุ่งเป้าไปที่เชื้อชาติ ชาติพันธุ์ ศาสนา ความทุพพลภาพ เพศ หรือรสนิยมทางเพศ\n- Doxxing แบ่งปันรายละเอียดส่วนบุคคล หรือการแอบอ้างบุคคลอื่นหรือผู้สร้าง\n\n2. ทรัพย์สินทางปัญญาและงานต้นฉบับ\n- คุณรักษาสิทธิ์ในทรัพย์สินทางปัญญาของคุณ 100% สำหรับเรื่องราวต้นฉบับที่เผยแพร่บน Codex\n- ห้ามลอกเลียนแบบ คัดลอก แปลโดยไม่ได้รับอนุญาตอย่างชัดแจ้ง หรืออัปโหลดผลงานที่มีลิขสิทธิ์โดยเด็ดขาด\n- การละเมิดลิขสิทธิ์ซ้ำส่งผลให้มีการระงับบัญชีถาวรและการลบเนื้อหา\n\n3. เนื้อหาสำหรับผู้ใหญ่และละเอียดอ่อน\n- เรื่องที่มีธีมสำหรับผู้ใหญ่ (ความรุนแรง, ความรักที่โจ่งแจ้ง, ระทึกขวัญจิตวิทยา) จะต้องติดแท็กอย่างเหมาะสมด้วยป้ายกำกับ 18+ Mature เมื่อตีพิมพ์\n- เนื้อหาโจ่งแจ้งที่ไม่มีป้ายกำกับหรือเนื้อหาที่เกี่ยวข้องกับอันตรายต่อผู้เยาว์จะถูกลบอย่างถาวรทันที\n\n4. การใช้อย่างยุติธรรมและการปฏิบัติของชุมชน\n- ห้ามสแปมส่วนความคิดเห็น กระดานสนทนา หรือรายการอ่านที่มีลิงก์ส่งเสริมการขายหรือเนื้อหาที่ไม่เกี่ยวข้อง\n- การจัดการการวัดการอ่าน การเพิ่มคะแนนโหวตปลอม หรือบัญชีบอทเป็นสิ่งต้องห้ามโดยเด็ดขาด';

  @override
  String get contactUsTitle => 'ติดต่อและศูนย์ช่วยเหลือ';

  @override
  String get contactUsContent =>
      'ต้องการความช่วยเหลือหรือมีคำถาม? เราอยู่ที่นี่เพื่อคุณ\n\n1. อีเมลสนับสนุนอย่างเป็นทางการ\nสำหรับความช่วยเหลือทางเทคนิค การสอบถามเกี่ยวกับบัญชี คำถามเกี่ยวกับการชำระเงิน/กระเป๋าเงิน หรือข้อเสนอแนะทั่วไป:\n- อีเมล์: hello@codexstories.com\n- เวลาตอบกลับโดยทั่วไป: ภายใน 24-48 ชั่วโมงทำการ\n\n2. การสนับสนุนผู้แต่งและการตรวจสอบ\nหากคุณเป็นนักเขียนที่สมัครขอสถานะป้ายสถานะที่ได้รับการยืนยัน การเป็นพันธมิตรด้านรายได้จากการสมัครสมาชิก หรือการสอบถามเกี่ยวกับสัญญา:\n- คำนำหน้าหัวเรื่อง: [Author Support] หรือ [Verification Request]\n- ส่งไปที่: hello@codexstories.com\n\n3. การแจ้งเกี่ยวกับลิขสิทธิ์และ DMCA การลบออก\nหากคุณเชื่อว่าเนื้อหาใน Codex ละเมิดลิขสิทธิ์ของคุณ โปรดระบุ:\n- การระบุผลงานอันมีลิขสิทธิ์\n- URL/ลิงก์ของเนื้อหาที่ละเมิด\n- หลักฐานการเป็นเจ้าของและข้อมูลการติดต่อ\n- ส่งไปที่: hello@codexstories.com โดยมีหัวเรื่อง [ประกาศ DMCA]\n\n4. สังคมและชุมชน\nติดตามช่องทางอย่างเป็นทางการของเราสำหรับการอัปเดตแพลตฟอร์ม การแข่งขันการเขียน และความท้าทายในการอ่าน';

  @override
  String get legalDisclosureFullContent =>
      'ข้อมูลทางกฎหมาย นโยบายการสร้างรายได้ และข้อจำกัดความรับผิดชอบ\nอัปเดตล่าสุด: 2026\n\n1. เศรษฐกิจเหรียญดิจิทัล\n- เหรียญที่ซื้อภายใน Codex เป็นสินค้าในแอปเสมือนจริงที่ใช้เพื่อปลดล็อกบทพรีเมียม ผู้เขียนทิป และเข้าถึงเนื้อหาพิเศษโดยเฉพาะ\n- เหรียญเสมือนจริงไม่มีมูลค่าเทียบเท่าเงินสด และไม่สามารถขอคืนเงินหรือโอนออกนอกแพลตฟอร์มได้\n\n2. รายได้ของนักเขียนและการถอนเงิน\n- นักเขียนที่ได้รับการตรวจสอบแล้วซึ่งได้รับเหรียญจากบทที่ถูกล็อค บัตรสมาชิก และทิปสามารถขอการจ่ายเงินปกติผ่าน Writer Wallet\n- คำขอจ่ายเงินจะขึ้นอยู่กับเกณฑ์การถอนขั้นต่ำ การตรวจสอบการประมวลผลมาตรฐาน และกฎระเบียบด้านภาษีในภูมิภาค\n\n3. ค่าธรรมเนียมแพลตฟอร์มและต้นทุนการดำเนินงาน\n- Codex คงค่าธรรมเนียมแพลตฟอร์มมาตรฐานไว้เพื่อให้ครอบคลุมโครงสร้างพื้นฐานเซิร์ฟเวอร์ การจัดเก็บข้อมูลบนคลาวด์ ค่าคอมมิชชันของผู้ประมวลผลการชำระเงิน และการบำรุงรักษาคุณสมบัติอย่างต่อเนื่อง\n\n4. การปฏิเสธความรับผิด\n- เรื่องราว ความคิดเห็น และการสนทนาที่ผู้ใช้สร้างขึ้นทั้งหมดเป็นเพียงมุมมองของผู้เขียนที่เกี่ยวข้องเท่านั้น\n- Codex ไม่รับประกันว่าบริการจะไม่หยุดชะงักหรือปราศจากข้อผิดพลาด แต่มุ่งมั่นเพื่อความน่าเชื่อถือและความสมบูรณ์ของข้อมูลสูงสุด';

  @override
  String get webGuestBannerText =>
      'กรุณาเข้าสู่ระบบเพื่ออ่านเรื่องราวและบทต่างๆ บน Codex';

  @override
  String get storyPricingSettings => 'การตั้งค่าราคาเรื่องราว';

  @override
  String get manageStory => 'จัดการ';

  @override
  String get notificationsSeoDesc => 'ศูนย์การแจ้งเตือนและคำติชมของ Codex';

  @override
  String get notificationsSubtitle =>
      'กิจกรรมเกี่ยวกับเรื่องราวของคุณ การโต้ตอบการอ่าน และประกาศของชุมชน';

  @override
  String get markAllReadSuccess =>
      'การแจ้งเตือนทั้งหมดทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get supportAndFeedback => 'การสนับสนุนและข้อเสนอแนะ';

  @override
  String get noNotificationsYet => 'ยังไม่มีการแจ้งเตือน';

  @override
  String get contactCodexTeam => 'ติดต่อทีมงานโคเด็กซ์';

  @override
  String get contactCodexTeamDesc =>
      'แบ่งปันความคิดเห็น แนวคิดเกี่ยวกับคุณลักษณะ หรือปัญหาทางเทคนิคของคุณกับเรา';

  @override
  String get feedbackSentSuccess =>
      'ความคิดเห็นของคุณถูกส่งเรียบร้อยแล้ว ขอบคุณ!';

  @override
  String get loginToViewNotifications => 'เข้าสู่ระบบเพื่อดูการแจ้งเตือนของคุณ';

  @override
  String get leaderboardSeoDesc =>
      'กระดานผู้นำ Codex: นักเขียนอันดับสูงสุด ผลงานที่กำลังมาแรง และผู้อ่านที่กระตือรือร้นมากที่สุด';

  @override
  String get leaderboardSubtitle =>
      'นักเขียนอันดับสูงสุด ผลงานที่กำลังมาแรง และผู้อ่านที่มีการใช้งานมากที่สุดใน Codex';

  @override
  String get metricReads => 'อ่าน';

  @override
  String get liste => 'รายการ';

  @override
  String get alinti => 'อ้าง';

  @override
  String get kategorilerVeKanallar => 'หมวดหมู่และช่อง';

  @override
  String get tartismaBaslatAciklama =>
      'แบ่งปันความคิดของคุณกับชุมชน ถามคำถามหรืออภิปรายทฤษฎี';

  @override
  String get reklamKoduHtmlScript =>
      'โค้ดโฆษณา (HTML / สคริปต์ / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'เพื่อเผยแพร่อย่างรวดเร็ว';

  @override
  String get gundemdekiKonular => 'หัวข้อที่กำลังได้รับความนิยม';

  @override
  String get ilkTartismayiSenBaslat =>
      'ยังไม่มีหัวข้อที่ถูกเปิดที่นี่ เป็นคนแรกที่จะเริ่มการสนทนา!';

  @override
  String get etiketEkleHint => 'เพิ่มแท็ก (เช่น #แฟนตาซี, #ตัวละคร)...';

  @override
  String get tartismaIcerigi => 'เนื้อหาการสนทนา';

  @override
  String get hikayeBagla => 'แนบเรื่องราว';

  @override
  String get reklamKoduHint =>
      'วางโค้ด <script>...</script> หรือ <ins class=\'adsbygoogle\'>...</ins> ที่นี่';

  @override
  String get inceleDetay => 'สำรวจ';

  @override
  String get sohbetlerdeAra => 'ค้นหาในแชท...';

  @override
  String get bannerBaslik => 'ชื่อแบนเนอร์';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'เปิดใช้งานตำแหน่งโฆษณาเนทีฟและสคริปต์ทั่วทั้งเว็บไซต์';

  @override
  String get saatOnce => 'ชั่วโมงที่ผ่านมา';

  @override
  String get lutfenBirBaslikGirin => 'กรุณากรอกชื่อ';

  @override
  String get sponsorlu => 'ได้รับการสนับสนุน';

  @override
  String get sponsorluIcerik => 'เนื้อหาที่ได้รับการสนับสนุน';

  @override
  String get gorsel => 'รูปภาพ';

  @override
  String get kanallardaAra => 'ค้นหาในช่อง...';

  @override
  String get sen => 'คุณ';

  @override
  String get tartismaBasariylaOlusturuldu => 'เผยแพร่การสนทนาสำเร็จแล้ว!';

  @override
  String get oku => 'อ่าน';

  @override
  String get tartismaIcerikHint => 'คุณคิดอย่างไร? เขียนรายละเอียดที่นี่...';

  @override
  String get hikayeSec => 'เลือกเรื่องราว';

  @override
  String get tartismaBasligiHint =>
      'เขียนชื่อเรื่องที่น่าสนใจโดยสรุปหัวข้อหลัก...';

  @override
  String get sponsorluIcerikAciklama =>
      'คำแนะนำที่คัดสรรและประกาศจากผู้จัดพิมพ์สำหรับชุมชนของเรา';

  @override
  String get baglantiPanoyaKopyalandi => 'คัดลอกลิงก์ไปยังคลิปบอร์ดแล้ว!';

  @override
  String get haftaninYazarlari => 'นักเขียนประจำสัปดาห์';

  @override
  String get egik => 'ตัวเอียง';

  @override
  String get birHataOlustu => 'เกิดข้อผิดพลาด';

  @override
  String get teoriVeInceleme => 'ทฤษฎีและการทบทวน';

  @override
  String get yenile => 'รีเฟรช';

  @override
  String get gorselEkle => 'เพิ่มรูปภาพ';

  @override
  String get ayarlarBasariylaKaydedildi => 'บันทึกการตั้งค่าเรียบร้อยแล้ว!';

  @override
  String get lutfenBirIcerikGirin => 'กรุณากรอกเนื้อหาการสนทนา';

  @override
  String get yazarlarYukleniyor => 'กำลังโหลดผู้เขียน...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'การตั้งค่าแบนเนอร์ผู้สนับสนุน / โปรโมชั่นที่กำหนดเอง';

  @override
  String get sonucBulunamadi => 'ไม่พบผลลัพธ์';

  @override
  String get ornekBannerAciklama =>
      'เช่น: ค้นพบซีรี่ส์แฟนตาซีใหม่ของเราตอนนี้!';

  @override
  String get yeniBirTartismaBaslat => 'เริ่มการสนทนาใหม่';

  @override
  String get iptal => 'ยกเลิก';

  @override
  String get dakikaOnce => 'นาทีที่แล้ว';

  @override
  String get mesajlar => 'ข้อความ';

  @override
  String get toplulukKurallariKisa =>
      'ใช้ภาษาที่สุภาพ เตือนเกี่ยวกับการสปอยล์ และเคารพลิขสิทธิ์';

  @override
  String get ornekBannerBaslik => 'เช่น หนังสือเด่นประจำสัปดาห์';

  @override
  String get birKanalSecin => 'เลือกช่อง';

  @override
  String get reklamAyarlariniKaydet => 'บันทึกการตั้งค่าโฆษณา';

  @override
  String get bannerHedefBaglanti => 'ลิงก์เป้าหมายแบนเนอร์ (URL)';

  @override
  String get kanallar => 'ช่อง';

  @override
  String get reklamlariEtkinlestir => 'เปิดใช้งานโฆษณา';

  @override
  String get tartismaBasligi => 'หัวข้อการอภิปราย';

  @override
  String get kalin => 'ตัวหนา';

  @override
  String get hikayeAraHint => 'ค้นหาชื่อเรื่องหรือผู้แต่ง...';

  @override
  String get bagliHikaye => 'เรื่องที่แนบมา';

  @override
  String get yeniBirSohbetBaslatin =>
      'ค้นหาหรือใช้ปุ่มข้อความใหม่เพื่อเริ่มแชทกับผู้อ่านหรือนักเขียน';

  @override
  String get tartismayiYayinla => 'เผยแพร่การสนทนา';

  @override
  String get profil => 'โปรไฟล์';

  @override
  String get yazarlikTavsiyesi => 'คำแนะนำในการเขียน';

  @override
  String get kod => 'รหัส';

  @override
  String get reklamYonetimi => 'การจัดการโฆษณา';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'แบ่งปันความคิด ทฤษฎี หรือคำถามของคุณกับชุมชน...';

  @override
  String get reklamYonetimiAciklama =>
      'กำหนดค่าพื้นที่โฆษณาและผู้สนับสนุนทั่วทั้งเว็บไซต์';

  @override
  String get toplulukKurallari => 'หลักเกณฑ์ของชุมชน';

  @override
  String get hikayeHakkinda => 'เกี่ยวกับเรื่องราว';

  @override
  String get bannerAciklama => 'คำอธิบายแบนเนอร์';

  @override
  String get bannerGorselUrl => 'URL รูปภาพแบนเนอร์';

  @override
  String get direktMesajlar => 'ข้อความโดยตรง';

  @override
  String get kesfet => 'สำรวจ';

  @override
  String get birSohbetSecin => 'เลือกการแชท';

  @override
  String get pulseSixtyLanguagesLiterature => 'วรรณกรรมใน 60 ภาษา';

  @override
  String get pulseAudioStoriesAndNarration => 'เรื่องเล่าเสียงและการบรรยาย';

  @override
  String get pulseInteractiveAndCoAuthored => 'อินเทอร์แอคทีฟและหลายนักเขียน';

  @override
  String get pulseWriterAndReaderClubs => 'ชมรมนักเขียนและนักอ่าน';

  @override
  String get appleSignInAdminTitle => 'ลงชื่อเข้าใช้ด้วย Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'แสดงหรือซ่อนตัวเลือกลงชื่อเข้าใช้ด้วย Apple สำหรับผู้ใช้เว็บและมือถือ';

  @override
  String get secureAuthNote =>
      'เข้าสู่ระบบอย่างปลอดภัยและเข้ารหัส • ความเป็นส่วนตัวของคุณได้รับการปกป้อง';

  @override
  String get kitapKulubu => 'ชมรมหนังสือ';

  @override
  String get yazarlikTavsiyeleri => 'คำแนะนำในการเขียน';

  @override
  String get karakterAnalizi => 'การวิเคราะห์ตัวละคร';

  @override
  String get evrenTasarimi => 'การสร้างโลก';

  @override
  String get sesliHikayeler => 'เรื่องเล่าเสียง';

  @override
  String get codexUyesi => 'สมาชิก Codex';

  @override
  String get tartisma => 'การอภิปราย';

  @override
  String get tumAkis => 'ฟีดทั้งหมด';

  @override
  String get populerVeTrend => 'ยอดนิยม & กำลังมาแรง';

  @override
  String get benimBasliklarim => 'หัวข้อของฉัน';

  @override
  String get okur => 'ผู้อ่าน';

  @override
  String get anladim => 'เข้าใจแล้ว';

  @override
  String get baglantiyiKopyala => 'คัดลอกลิงก์';

  @override
  String get tartisBaglantiKopyalandi =>
      'คัดลอกลิงก์การสนทนาไปยังคลิปบอร์ดแล้ว!';

  @override
  String get buYorumuSilmekIstediginize =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบความคิดเห็นนี้';

  @override
  String get yorumuSil => 'ลบความคิดเห็น';

  @override
  String get userProfileNotFoundDesc =>
      'ไม่พบโปรไฟล์ผู้ใช้ที่คุณกำลังค้นหาหรือถูกลบไปแล้ว';

  @override
  String get accountDeleted => 'ลบบัญชีแล้ว';

  @override
  String get accountDeletedDesc =>
      'ผู้ใช้นี้ได้ลบบัญชีของตนแล้ว หรือบัญชีไม่ได้ใช้งานแล้ว';

  @override
  String get yazaraAboneOl => 'สมัครสมาชิกผู้เขียน';

  @override
  String get jetonPaketleri => 'แพ็กเกจเหรียญ';

  @override
  String get codyBaglantisiKopyalandi =>
      'คัดลอกลิงก์ Cody\'s ไปยังคลิปบอร์ดแล้ว!';

  @override
  String get seckinIcerik => 'เนื้อหาพรีเมียม';

  @override
  String get yazarProfilineGit => 'ไปที่โปรไฟล์';

  @override
  String get kayitliKitaplar => 'เรื่องราวที่บันทึกไว้';

  @override
  String get kutuphanemdeAraHint => 'ค้นหาในห้องสมุด (ชื่อเรื่อง, ผู้เขียน)...';

  @override
  String get sonEklenenler => 'เพิ่มล่าสุด';

  @override
  String get sonOkunanlar => 'อ่านล่าสุด';

  @override
  String get dilVeBolge => 'ภาษาและภูมิภาค';

  @override
  String get gorselIipucu => 'คำแนะนำรูปภาพ';

  @override
  String get galeriyiAc => 'เปิดแกลเลอรี';

  @override
  String get versiyon => 'เวอร์ชัน';

  @override
  String get bugunKatildin => 'เข้าร่วมวันนี้';

  @override
  String get bugunKatildi => 'เข้าร่วมวันนี้';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz => 'คุณยังไม่มีการสมัครสมาชิกใดๆ';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'คุณสามารถสมัครสมาชิกนักเขียนคนโปรดเพื่อสนับสนุนพวกเขาได้';

  @override
  String get toplamAbonelik => 'การสมัครสมาชิกทั้งหมด';

  @override
  String get sizeOzelAvantajlar => 'สิทธิประโยชน์พิเศษของคุณ:';

  @override
  String get bolumOkundu => 'ตอนที่อ่านแล้ว';

  @override
  String get kararSorusu => 'คำถามการตัดสินใจ';

  @override
  String get kararSorusuOrnek => 'เช่น ซาราห์ควรเปิดประตูหรือไม่?';

  @override
  String get henuzAbonenizBulunmuyor => 'คุณยังไม่มีผู้ติดตาม';

  @override
  String get satinAlAction => 'ซื้อ';

  @override
  String get tumunuSatinAl => 'ซื้อทุกตอน';

  @override
  String get tumBolumleriTekSeferdeAc => 'ปลดล็อกทุกตอนในครั้งเดียว';

  @override
  String get tumBolumlerAcildi => 'ปลดล็อกทุกตอนแล้ว! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'อัปเดตราคาสำเร็จแล้ว! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle => 'กำหนดราคาตอนและการปลดล็อกทั้งหมด';

  @override
  String get yetersizBakiyeHata => 'ยอดคงเหลือไม่เพียงพอหรือเกิดข้อผิดพลาด';

  @override
  String get readAction => 'อ่าน';

  @override
  String get inceleAction => 'ดู';

  @override
  String get yeniListeOlustur => 'สร้างรายการใหม่';

  @override
  String get koleksiyonOlusturuldu => 'สร้างคอลเลกชันแล้ว!';

  @override
  String get listeyiSil => 'ลบรายการ';

  @override
  String get listeSilindi => 'ลบรายการแล้ว';

  @override
  String get inLibrary => 'ในห้องสมุด';

  @override
  String get addToLibrary => 'เพิ่มลงห้องสมุด';

  @override
  String get harikaExclamation => 'ยอดเยี่ยม!';

  @override
  String get abonelereSunulanAvantajlar => 'สิทธิประโยชน์สำหรับผู้ติดตาม:';

  @override
  String get toplamAbone => 'ผู้ติดตามทั้งหมด';

  @override
  String get communityNewsHeadline => 'ข่าวสารชุมชน';

  @override
  String get communityLiveBadge => 'สด';

  @override
  String communityUserJoined(String name) {
    return '$name เข้าร่วม Codex แล้ว! ยินดีต้อนรับ! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name ได้ตีพิมพ์หนังสือเล่มแรก: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name ได้แชร์เรื่องราวใหม่: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» กำลังเป็นที่นิยมในขณะนี้! 🔥';
  }

  @override
  String get communityJustNow => 'เมื่อสักครู่';

  @override
  String get communityViewAction => 'ดู';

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
  String get exploreSubtitle => 'ค้นพบเรื่องราว จักรวาล และผู้แต่ง';

  @override
  String get popularGenres => 'แนวเรื่องยอดนิยม';

  @override
  String get genresCountSuffix => 'แนว';

  @override
  String get curatedBadge => 'คัดสรร';

  @override
  String get topTenBadge => '10 อันดับแรก';

  @override
  String get trendingRankBadge => 'กำลังมาแรง';

  @override
  String get storyCountUnit => 'ผลงาน';

  @override
  String get codexOriginalBadge => 'CODEX ดั้งเดิม';

  @override
  String get newReleases => 'เรื่องใหม่มาแรง';

  @override
  String get popularAuthors => 'นักเขียนยอดนิยม';

  @override
  String get anonymousUser => 'ไม่ระบุชื่อ';

  @override
  String get newBadge => 'ใหม่';

  @override
  String get chapterDecisionPoll => 'โพลการตัดสินใจท้ายบท';

  @override
  String get pollClosed => 'ปิดแล้ว';

  @override
  String pollSubtitleDesc(int count) {
    return 'ผู้เขียนอาจดำเนินเรื่องในบทต่อไปตามผลโหวตสูงสุด • $count โหวต';
  }

  @override
  String pollVoteCount(int count) {
    return '$count โหวต';
  }

  @override
  String get endOfChapterPollTitle => 'โพลการตัดสินใจ / คาดเดาท้ายบท';

  @override
  String get addEndOfChapterPoll => 'เพิ่มโพลท้ายบท';

  @override
  String get endOfChapterPollDesc =>
      'ให้นักอ่านโหวตเลือกเส้นทางของเรื่องราวเมื่อจบบท';

  @override
  String get updateChapterAndPollDesc => 'อัปเดตการเปลี่ยนแปลงและการตั้งค่าโพล';

  @override
  String get pollBadge => 'โพล';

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
