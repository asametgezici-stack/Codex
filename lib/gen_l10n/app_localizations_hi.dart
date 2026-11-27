// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'ज़ाब्ता';

  @override
  String get codyTitle => 'कोड़ी का';

  @override
  String get codySubtitle => 'स्वाइप करके नई कहानियाँ खोजें';

  @override
  String get publish => 'प्रकाशित करना';

  @override
  String get selectStoryOptional => '1. कहानी चुनें (वैकल्पिक)';

  @override
  String get noStoryNeeded =>
      'आपको अपनी पोस्ट को किसी कहानी से लिंक करने की ज़रूरत नहीं है.';

  @override
  String get independentPost => 'स्वतंत्र पोस्ट';

  @override
  String get selectColor => 'रंग चुनो';

  @override
  String get sendMessage => 'संदेश के रूप में भेजें';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nमैंने इस बेहतरीन कोडी को कोडेक्स ऐप पर खोजा! ✨\nअभी डाउनलोड करें: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'कोडी बनाएँ';

  @override
  String get livePreview => 'लाइव पूर्वावलोकन';

  @override
  String get quoteHint => 'यहां एक उल्लेखनीय उद्धरण लिखें...';

  @override
  String get gradientPresets => 'ग्रेडियेंट प्रीसेट';

  @override
  String get codySuccess => 'कोडी सफलतापूर्वक जोड़ा गया! 🎉';

  @override
  String get codyEmpty => 'अभी तक कोई कोडीज़ नहीं.';

  @override
  String get saved => 'सहेजा गया';

  @override
  String get savedTeasersSubtitle => 'आपकी सहेजी गई पोस्टें';

  @override
  String get noSavedTeasers => 'आपने अभी तक कोई पोस्ट सहेजी नहीं है.';

  @override
  String get readingList => 'पढ़ने की सूची';

  @override
  String get premiumMembership => 'प्रीमियम सदस्यता';

  @override
  String get premiumBenefit => 'असीमित पढ़ना और लिखना';

  @override
  String get readingHistory => 'इतिहास पढ़ना';

  @override
  String get coinStore => 'सिक्के की दुकान';

  @override
  String get dayMode => 'दिन का तरीका';

  @override
  String get nightMode => 'रात का मोड';

  @override
  String get helpSupport => 'सहायता एवं सहायता';

  @override
  String get shareApp => 'ऐप साझा करें';

  @override
  String get viewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get shareAppText =>
      'कोडेक्स - कहानी पढ़ने और लिखने का मंच\n\nहज़ारों कहानियाँ खोजें, अपनी कहानियाँ लिखें!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'डिस्कवर';

  @override
  String get noDiscoverContent => 'अभी तक खोजने के लिए कोई सामग्री नहीं है.';

  @override
  String sharedTeaser(String title) {
    return 'एक कोडी साझा की गई: $title';
  }

  @override
  String sentTo(String name) {
    return '$name पर भेजा गया';
  }

  @override
  String get sendToFriend => 'अपने दोस्त को भेजें';

  @override
  String get searchFriend => 'मित्रों को खोजें...';

  @override
  String get ok => 'ठीक है';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'हटाएं';

  @override
  String error(String errorMessage) {
    return 'त्रुटि: $errorMessage';
  }

  @override
  String get loading => 'लोड हो रहा है...';

  @override
  String get trendingStories => 'ट्रेंडिंग कहानियाँ 🔥';

  @override
  String get bestOfWeek => 'सप्ताह का सर्वश्रेष्ठ';

  @override
  String get bestOfWeekDesc => 'इस सप्ताह सबसे अधिक पढ़ी गई';

  @override
  String get hiddenGems => 'छिपे हुए रत्न';

  @override
  String get hiddenGemsDesc => 'खोजे जाने की प्रतीक्षा में';

  @override
  String get shortAndSweet => 'छोटी और प्यारी';

  @override
  String get shortAndSweetDesc => 'कहानियाँ जिन्हें आप एक बार में पढ़ सकते हैं';

  @override
  String get featuredCollections => 'चुनिंदा संग्रह';

  @override
  String get freshAuthors => 'नए लेखक 🌟';

  @override
  String get waitingToBeDiscovered => 'खोजे जाने की प्रतीक्षा 💎';

  @override
  String get whatsYourMood => 'आज आपका मूड कैसा है?';

  @override
  String get moodSad => 'उदास';

  @override
  String get moodExciting => 'रोमांचक';

  @override
  String get moodRomantic => 'रोमांटिक';

  @override
  String get moodScary => 'डरावना';

  @override
  String get moodRelaxing => 'सुकून देने वाला';

  @override
  String get moodMysterious => 'रहस्यमयी';

  @override
  String get moodFunny => 'मजेदार';

  @override
  String get processing => 'प्रसंस्करण हो रहा है...';

  @override
  String get save => 'सहेजें';

  @override
  String get update => 'अपडेट करें';

  @override
  String get add => 'जोड़ें';

  @override
  String get close => 'बंद करें';

  @override
  String get send => 'भेजें';

  @override
  String get share => 'साझा करें';

  @override
  String get message => 'संदेश';

  @override
  String get linkCopied => 'लिंक को क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get edit => 'संपादित करें';

  @override
  String get remove => 'निकालें';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get status => 'स्थिति';

  @override
  String get reject => 'अस्वीकार करें';

  @override
  String get pay => 'भुगतान करें';

  @override
  String get price => 'कीमत';

  @override
  String get yes => 'हाँ';

  @override
  String get no => 'नहीं';

  @override
  String get all => 'सभी';

  @override
  String loginFailed(String error) {
    return 'लॉगिन विफल: $error';
  }

  @override
  String generalError(String message) {
    return 'सामान्य त्रुटि: $message';
  }

  @override
  String get googleUser => 'गूगल उपयोगकर्ता';

  @override
  String get defaultBioReader => 'नमस्ते, मैं एक नया पाठक हूँ!';

  @override
  String get defaultBioWriter => 'नमस्ते, मैं एक नया लेखक हूँ!';

  @override
  String get fillAllFields => 'कृपया सभी फ़ील्ड भरें।';

  @override
  String get ageRestrictionError =>
      'ऐप का उपयोग करने के लिए आपकी आयु कम से कम 13 वर्ष होनी चाहिए।';

  @override
  String get unknownError => 'एक त्रुटि हुई, कृपया पुनः प्रयास करें।';

  @override
  String get login => 'लॉगिन करें';

  @override
  String get signup => 'साइन अप करें';

  @override
  String get email => 'ईमेल';

  @override
  String get invalidEmail => 'आपने एक अमान्य ईमेल पता दर्ज किया है।';

  @override
  String get username => 'उपयोगकर्ता नाम';

  @override
  String get usernameHint => 'उदा: किताबकीड़ा';

  @override
  String get usernameLengthError => 'कम से कम 4 अक्षर।';

  @override
  String get usernameSpaceError => 'स्पेस नहीं हो सकता।';

  @override
  String get password => 'पासवर्ड';

  @override
  String get passwordLengthError => 'कम से कम 6 अक्षर।';

  @override
  String get gender => 'लिंग';

  @override
  String get female => 'महिला';

  @override
  String get male => 'पुरुष';

  @override
  String get preferNotToSay => 'बताना नहीं चाहता';

  @override
  String get birthDate => 'जन्म तिथि';

  @override
  String get select => 'चुनें';

  @override
  String get or => 'या';

  @override
  String get google => 'गूगल';

  @override
  String get noAccountSignup => 'खाता नहीं है? साइन अप करें';

  @override
  String get haveAccountLogin => 'पहले से खाता है? लॉगिन करें';

  @override
  String get oneLastStep => 'एक आखिरी कदम! 🎉';

  @override
  String get completeInfoToContinue =>
      'जारी रखने के लिए अपनी जानकारी पूरी करें।';

  @override
  String get chooseUsername => 'उपयोगकर्ता नाम चुनें';

  @override
  String get completeRegistration => 'पंजीकरण पूरा करें';

  @override
  String get loginNeededTitle => 'लॉगिन आवश्यक';

  @override
  String get loginNeededSubtitle =>
      'इस क्रिया को करने के लिए आपको लॉग इन करना होगा.';

  @override
  String get signInWithGoogle => 'Google से साइन इन करें';

  @override
  String get signInWithApple => 'Apple के साथ साइन इन करें';

  @override
  String get otherLoginOptions => 'अन्य लॉगिन विकल्प';

  @override
  String get writerPortal => 'लेखक पोर्टल';

  @override
  String get continuingStories => 'जारी';

  @override
  String get completedStories => 'पूर्ण';

  @override
  String get saving => 'सहेज रहा है...';

  @override
  String get storyPublished => 'कहानी प्रकाशित!';

  @override
  String get draftCreated => 'ड्राफ्ट बनाया गया!';

  @override
  String get writeNewStory => 'नई कहानी लिखें';

  @override
  String get noCompletedStories => 'अभी तक कोई पूर्ण कहानी नहीं है।';

  @override
  String get noStoriesYet => 'अभी तक कोई कहानी नहीं है।';

  @override
  String get untitled => 'बिना शीर्षक';

  @override
  String get draft => 'ड्राफ्ट';

  @override
  String get createNewStory => 'नई कहानी बनाएं';

  @override
  String get create => 'बनाएं';

  @override
  String get selectCover => 'कवर चुनें';

  @override
  String get storyTitleLabel => 'कहानी का शीर्षक';

  @override
  String get categoriesLabel => 'श्रेणियां (केवल 1 चुनें)';

  @override
  String get selectCategory => 'श्रेणी चुनें';

  @override
  String get selectCategorySingle => 'श्रेणी चुनें (केवल 1)';

  @override
  String get heroes => 'नायक';

  @override
  String get addCharacterName => 'पात्र का नाम जोड़ें';

  @override
  String get targetAudience => 'लक्षित दर्शक';

  @override
  String get adultLabel => 'वयस्क (18+)';

  @override
  String get descriptionIntro => 'विवरण / परिचय';

  @override
  String get writeIntroWithAI => 'AI के साथ परिचय लिखें';

  @override
  String get summaryHint =>
      'ऐसा परिचय या सारांश लिखें जो पाठकों को आकर्षित करे...';

  @override
  String get addTagHint => 'टैग जोड़ें (Enter दबाएं)';

  @override
  String get copyrights => 'कॉपीराइट';

  @override
  String get copyrightType => 'कॉपीराइट प्रकार';

  @override
  String get allRightsReserved => 'सर्वाधिकार सुरक्षित';

  @override
  String get allRightsReservedDesc =>
      'इस कार्य के सभी अधिकार लेखक के पास हैं। इसका कोई भी भाग बिना अनुमति के पुनरुत्पादित नहीं किया जा सकता।';

  @override
  String get publicDomain => 'पब्लिक डोमेन';

  @override
  String get publicDomainDesc =>
      'यह कार्य कॉपीराइट प्रतिबंधों से मुक्त है. कोई भी इसका उपयोग, संशोधन और वितरण कर सकता है।';

  @override
  String get creativeCommonsAttribution => 'सामान्य आरोप बनाएं)';

  @override
  String get creativeCommonsAttributionDesc =>
      'अन्य लोग इस कार्य को तब तक साझा और अनुकूलित कर सकते हैं जब तक वे लेखक को उचित श्रेय देते हैं।';

  @override
  String get creativeCommonsNonCommercial => 'क्रिएटिव कॉमन्स (गैर-वाणिज्यिक)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'अन्य लोग क्रेडिट के साथ इस कार्य को केवल गैर-व्यावसायिक उद्देश्यों के लिए साझा और अनुकूलित कर सकते हैं।';

  @override
  String get copyrightAccept =>
      'मैंने कॉपीराइट नियम पढ़ लिए हैं और स्वीकार करता हूँ कि मेरी कहानी मौलिक है।';

  @override
  String get aiRequirementWarning =>
      'AI के लिए कृपया शीर्षक, श्रेणी और कम से कम एक पात्र दर्ज करें।';

  @override
  String get aiGenerating => 'AI कहानी का परिचय लिख रहा है... 🤖';

  @override
  String get introCreated => 'परिचय बनाया गया! ✨';

  @override
  String get aiNoResponse => 'AI उत्तर नहीं दे सका।';

  @override
  String get draftManagement => 'ड्राफ्ट प्रबंधन';

  @override
  String get published => 'प्रकाशित';

  @override
  String get completed => 'पूर्ण';

  @override
  String get storyCompletedMsg =>
      'कहानी को पूर्ण के रूप में चिह्नित किया जाएगा। इसका मतलब है कि कहानी समाप्त हो गई है और कोई नया अध्याय नहीं आएगा।';

  @override
  String get storyContinuingMsg =>
      'कहानी फिर से जारी के रूप में चिह्नित की जाएगी।';

  @override
  String get completeStoryQuestion => 'कहानी पूरी करें?';

  @override
  String get continueStoryQuestion => 'कहानी जारी रखें?';

  @override
  String get storyCompletedSuccess => 'कहानी पूरी हुई! 🎉';

  @override
  String get storyReactivated => 'कहानी फिर से सक्रिय की गई।';

  @override
  String get editStoryDetails => 'कहानी का विवरण संपादित करें';

  @override
  String get isStoryPaidQuestion => 'क्या यह कहानी सशुल्क होगी?';

  @override
  String get publishing => 'प्रकाशित हो रहा है...';

  @override
  String get storyPublishedSuccess => 'कहानी प्रकाशित हुई!';

  @override
  String get chapterUpdated => 'अध्याय अपडेट किया गया!';

  @override
  String get chapterAdded => 'अध्याय जोड़ा गया';

  @override
  String get wordCountBonus => '🌟 1000+ शब्द! अंक अर्जित किए।';

  @override
  String get chapterDeleted => 'अध्याय हटा दिया गया।';

  @override
  String get deleteStoryQuestion => 'कहानी हटाएं?';

  @override
  String get deleteStoryWarning =>
      'यह कार्रवाई वापस नहीं ली जा सकती। कहानी और सभी अध्याय हटा दिए जाएंगे। क्या आप सुनिश्चित हैं?';

  @override
  String get yesDelete => 'हाँ, हटाएं';

  @override
  String get generalStats => 'सामान्य आँकड़े';

  @override
  String get totalWords => 'कुल शब्द';

  @override
  String get totalComments => 'कुल टिप्पणियाँ';

  @override
  String get totalLikes => 'कुल पसंद';

  @override
  String get readDuration => 'पढ़ने की अवधि';

  @override
  String get chapterInteractionAnalysis => 'अध्याय सहभागिता विश्लेषण';

  @override
  String get mostRatedChapter => 'सबसे अधिक रेटेड अध्याय';

  @override
  String get mostCommentedChapter => 'सबसे अधिक टिप्पणी वाला अध्याय';

  @override
  String get scopeAnalysis => 'दायरा विश्लेषण';

  @override
  String get longestChapter => 'सबसे लंबा अध्याय';

  @override
  String get shortestChapter => 'सबसे छोटा अध्याय';

  @override
  String get noData => 'कोई डेटा नहीं';

  @override
  String get noChaptersAdded => 'अभी तक कोई अध्याय नहीं जोड़ा गया।';

  @override
  String get scheduled => 'निर्धारित';

  @override
  String get publishToAddChapters =>
      'अध्याय जोड़ने के लिए पहले कहानी प्रकाशित करें।';

  @override
  String get writeNewChapter => 'नया अध्याय लिखें';

  @override
  String get untitledChapter => 'बिना शीर्षक वाला अध्याय';

  @override
  String get editorLoadError => 'संपादक लोड करने में त्रुटि';

  @override
  String get chapterUpper => 'अध्याय';

  @override
  String get aiWriterAssistant => '✨ AI लेखक सहायक';

  @override
  String get continueStory => 'कहानी जारी रखें';

  @override
  String get aiContinueDesc => 'पिछले अध्यायों का विश्लेषण करके आगे लिखता है।';

  @override
  String get createDraftScene => 'ड्राफ्ट / दृश्य बनाएं';

  @override
  String get aiDraftDesc => 'विषय और पात्र दें, दृश्य तैयार करें।';

  @override
  String get fixGrammar => 'व्याकरण और प्रवाह ठीक करें';

  @override
  String get aiFixDesc => 'मौजूदा पाठ को संपादित करता है।';

  @override
  String get sceneCreator => 'दृश्य निर्माता';

  @override
  String get sceneTopic => 'दृश्य का विषय / घटना';

  @override
  String get sceneTopicHint => 'उदा: अहमद को एक पुराना संदूक मिलता है...';

  @override
  String get sceneCharacters => 'दृश्य में पात्र';

  @override
  String get sceneCharactersHint => 'उदा: अहमद, आयशा...';

  @override
  String get aiReadingHistory => 'पिछले अध्यायों को पढ़ना और जारी रखना... 📖';

  @override
  String get storyContinued => 'कहानी जारी रखी गई! ✨';

  @override
  String get turkish => 'तुर्की';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get russian => 'रूसी';

  @override
  String get german => 'जर्मन';

  @override
  String get french => 'फ़्रेंच';

  @override
  String get spanish => 'स्पेनिश';

  @override
  String get italian => 'इतालवी';

  @override
  String get aiThinking => 'AI सोच रहा है... 🤖';

  @override
  String get added => 'जोड़ा गया';

  @override
  String get aiResults => 'AI परिणाम';

  @override
  String get publishingOptions => 'प्रकाशन विकल्प';

  @override
  String get publishNow => 'अभी प्रकाशित करें';

  @override
  String get publishNowDesc => 'अध्याय तुरंत दिखाई देगा।';

  @override
  String get schedulePublish => 'प्रकाशन निर्धारित करें';

  @override
  String get schedulePublishDesc => 'तिथि और समय चुनने के लिए स्क्रॉल करें।';

  @override
  String get selectDate => 'तारीख चुनें';

  @override
  String get deleteChapter => 'अध्याय हटाएं';

  @override
  String get deleteChapterConfirm =>
      'यह अध्याय स्थायी रूप से हटा दिया जाएगा। क्या आप सुनिश्चित हैं?';

  @override
  String get draftSaved => 'ड्राफ्ट सहेजा गया।';

  @override
  String get editChapter => 'अध्याय संपादित करें';

  @override
  String get newChapter => 'नया अध्याय';

  @override
  String get chapterTitleLabel => 'अध्याय का शीर्षक';

  @override
  String wordCount(int count) {
    return 'शब्द संख्या: $count';
  }

  @override
  String get attention => 'ध्यान दें!';

  @override
  String get seederWarning =>
      'यह डेटाबेस में 50 उपयोगकर्ता और सैकड़ों कहानियाँ जोड़ देगा। जारी रखें?';

  @override
  String get seederSuccess => 'परीक्षण डेटा सफलतापूर्वक बनाया गया!';

  @override
  String get fixingData => 'डेटा ठीक किया जा रहा है...';

  @override
  String get dataFixed => 'डेटा सफलतापूर्वक ठीक किया गया! अब आप खोज सकते हैं।';

  @override
  String get logoUpdated => 'लोगो अपडेट किया गया!';

  @override
  String get logoReset => 'डिफ़ॉल्ट लोगो पर वापस लाया गया।';

  @override
  String get paymentSuccess => 'भुगतान सफल रहा।';

  @override
  String get requestRejected => 'अनुरोध अस्वीकार कर दिया गया';

  @override
  String get userVerified => 'उपयोगकर्ता सत्यापित! ब्लू टिक दिया गया।';

  @override
  String get featuredLimitError =>
      'आप शोकेस में अधिकतम 5 पुस्तकें जोड़ सकते हैं।';

  @override
  String get addedToFeatured => 'पुस्तक शोकेस में जोड़ी गई!';

  @override
  String get removedFromFeatured => 'पुस्तक शोकेस से हटाई गई!';

  @override
  String get addNewPackage => 'नया पैकेज जोड़ें';

  @override
  String get editPackage => 'पैकेज संपादित करें';

  @override
  String get coinAmountHint => 'सिक्कों की मात्रा (उदा: 100)';

  @override
  String get priceHint => 'कीमत (उदा: 39.99)';

  @override
  String get deleteConfirmation => 'हटाने की पुष्टि';

  @override
  String get packageDeleteWarning => 'यह पैकेज स्टोर से हटा दिया जाएगा।';

  @override
  String get adminPanel => 'एडमिन पैनल';

  @override
  String get dashboard => 'डैशबोर्ड';

  @override
  String get sales => 'बिक्री';

  @override
  String get payments => 'भुगतान';

  @override
  String get approvals => 'अनुमोदन';

  @override
  String get store => 'स्टोर';

  @override
  String get showcase => 'शोकेस';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get generalStatus => 'सामान्य स्थिति';

  @override
  String get totalRevenue => 'कुल राजस्व';

  @override
  String get totalExpense => 'कुल व्यय';

  @override
  String get netProfit => 'शुद्ध लाभ';

  @override
  String get totalSales => 'कुल बिक्री';

  @override
  String get paidRequests => 'भुगतान किए गए अनुरोध';

  @override
  String get databaseTools => 'डेटाबेस उपकरण';

  @override
  String get createTestData => 'परीक्षण डेटा बनाएं (50 उपयोगकर्ता)';

  @override
  String get fixData => 'मौजूदा डेटा ठीक करें (कीवर्ड जोड़ें)';

  @override
  String get searchNameOrEmail => 'नाम या ईमेल खोजें';

  @override
  String get noRecordFound => 'कोई रिकॉर्ड नहीं मिला।';

  @override
  String get noRequests => 'कोई अपील नहीं।';

  @override
  String get noPendingRequests => 'कोई लंबित अपील नहीं।';

  @override
  String get noEmail => 'कोई ईमेल नहीं';

  @override
  String get noPackagesAdd => 'कोई पैकेज नहीं। (+) जोड़ें';

  @override
  String get codexCoin => 'CODEX कॉइन';

  @override
  String get searchBookTitle => 'पुस्तक का शीर्षक खोजें...';

  @override
  String get bookNotFound => 'पुस्तक नहीं मिली।';

  @override
  String showcaseNumber(int number) {
    return 'शोकेस नंबर: $number';
  }

  @override
  String get addToShowcase => 'शोकेस में जोड़ें';

  @override
  String get full5of5 => 'पूर्ण (5/5)';

  @override
  String get appearanceLogo => 'दिखावट और लोगो';

  @override
  String get currentLogo => 'वर्तमान लोगो';

  @override
  String get uploadLogo => 'लोगो अपलोड करें';

  @override
  String get resetToDefault => 'डिफ़ॉल्ट पर सेट करें';

  @override
  String logoSize(int size) {
    return 'लोगो का आकार: ${size}px';
  }

  @override
  String get themeColors => 'थीम रंग';

  @override
  String get primaryColor => 'प्राथमिक रंग';

  @override
  String get backgroundColor => 'पृष्ठभूमि का रंग';

  @override
  String get pickColor => 'रंग चुनें';

  @override
  String get editorsChoice => 'संपादक की पसंद';

  @override
  String get readNow => 'अभी पढ़ें';

  @override
  String get storiesOfTheDay => 'आज की कहानियाँ 📅';

  @override
  String get completedStoriesSection => 'पूर्ण कहानियाँ ✅';

  @override
  String get codexPicks => 'Codex की पसंद ✨';

  @override
  String get immersiveStories => 'मग्न कर देने वाली कहानियाँ 😲';

  @override
  String get codexOriginals => 'Codex ओरिजिनल्स';

  @override
  String get popularTrend => 'लोकप्रिय और ट्रेंडिंग';

  @override
  String get browseCategories => 'श्रेणियां ब्राउज़ करें';

  @override
  String get homeTab => 'होम';

  @override
  String get exploreTab => 'एक्सप्लोर';

  @override
  String get writeTab => 'लिखें';

  @override
  String get libraryTab => 'लाइब्रेरी';

  @override
  String get profileTab => 'प्रोफ़ाइल';

  @override
  String get codexAiEnabled => 'कोडेक्स एआई सक्षम';

  @override
  String get aiRequirementTitle => '💡 सिस्टम आवश्यकताएँ';

  @override
  String get aiRequirementBody =>
      'कोडेक्स एआई एक उच्च प्रदर्शन वाली बुद्धिमत्ता है जो कहानी के पात्रों के साथ वास्तविक समय में बातचीत की अनुमति देती है। सर्वोत्तम अनुभव के लिए, हम निम्नलिखित विशिष्टताएँ सुझाते हैं:';

  @override
  String get aiWarningRisk =>
      '⚠️ चेतावनी: आवश्यकताओं से नीचे के उपकरणों में अंतराल या अप्रत्याशित क्रैश का अनुभव हो सकता है।';

  @override
  String get aiMinRam => '• न्यूनतम 4GB रैम (6GB+ अनुशंसित)';

  @override
  String get aiGpuRequired => '• ओपनसीएल समर्थन के साथ जीपीयू';

  @override
  String get startAiChat => 'एआई चैट प्रारंभ करें';

  @override
  String get writersOfWeek => 'सप्ताह के लेखक';

  @override
  String get mostActive => 'सबसे सक्रिय';

  @override
  String get continueReading => 'पढ़ना जारी रखें';

  @override
  String get whereYouLeftOff => 'जहाँ आपने छोड़ा था';

  @override
  String get noStories => 'अभी तक कोई कहानी नहीं है।';

  @override
  String get writersFlow => 'लेखक प्रवाह';

  @override
  String get storyDownloading => 'कहानी डाउनलोड हो रही है...';

  @override
  String get downloadComplete => 'डाउनलोड पूरा हुआ!';

  @override
  String get deleteConfirmationTitle => 'हटाएं?';

  @override
  String get deleteConfirmationBody => 'यह कहानी आपके डिवाइस से हटा दी जाएगी।';

  @override
  String get downloadsDeleted => 'डाउनलोड हटा दिए गए।';

  @override
  String get addedToLibrary => 'लाइब्रेरी में जोड़ा गया!';

  @override
  String get removedFromLibrary => 'लाइब्रेरी से हटाया गया।';

  @override
  String get offlineWarning => 'इंटरनेट नहीं है और कहानी डाउनलोड नहीं हुई है।';

  @override
  String get offlineSelectChapter => 'ऑफ़लाइन मोड: कृपया एक अध्याय चुनें।';

  @override
  String get noChapters => 'अभी तक कोई अध्याय नहीं है।';

  @override
  String get chapter => 'अध्याय';

  @override
  String get chapters => 'अध्याय';

  @override
  String get chapterNotDownloaded => 'यह अध्याय डाउनलोड नहीं हुआ है!';

  @override
  String get lockedChapter => 'लॉक किया गया अध्याय';

  @override
  String get lockedContentWarning =>
      'यह Codex ओरिजिनल सामग्री है। पढ़ने के लिए अनलॉक करें।';

  @override
  String get unlock => 'अनलॉक करें';

  @override
  String get unlockCost => 'लागत: 5 कॉइन';

  @override
  String get chapterUnlockedEnjoy => 'अध्याय अनलॉक! आनंद लें।';

  @override
  String get insufficientCoins => 'अपर्याप्त कॉइन';

  @override
  String get insufficientCoinsBody =>
      'आपके पास पर्याप्त बैलेंस नहीं है। स्टोर पर जाएं?';

  @override
  String get goToStore => 'स्टोर पर जाएं';

  @override
  String get tipSent => 'टिप भेजी गई!';

  @override
  String get supportAuthor => 'लेखक का समर्थन करें';

  @override
  String get supportAuthorBody =>
      'यदि आपको यह कहानी पसंद आई है, तो आप लेखक को कॉइन भेज सकते हैं।';

  @override
  String get likes => 'पसंद';

  @override
  String get comments => 'टिप्पणियाँ';

  @override
  String get views => 'दृश्य';

  @override
  String get readingTime => 'पढ़ने का समय';

  @override
  String get offlineMode => 'ऑफ़लाइन मोड';

  @override
  String get storyDownloadedOfflineMsg =>
      'यह कहानी डाउनलोड हो गई है। आप पढ़ना शुरू कर सकते हैं।';

  @override
  String get deleteOfflineData => 'कहानी हटाएं (ऑफ़लाइन डेटा)';

  @override
  String get noInternetOrStoryNotFound =>
      'कोई इंटरनेट नहीं या कहानी नहीं मिली।';

  @override
  String get author => 'लेखक';

  @override
  String get noSummary => 'कोई सारांश नहीं।';

  @override
  String get summary => 'सारांश';

  @override
  String get characters => 'पात्र';

  @override
  String get adultWarning => 'वयस्क (18+)';

  @override
  String get general => 'सामान्य';

  @override
  String get copyrightUnknown => 'कॉपीराइट अज्ञात';

  @override
  String get startReading => 'पढ़ना शुरू करें';

  @override
  String get youMayAlsoLike => 'आपको यह भी पसंद आ सकता है';

  @override
  String get cost5Coins => 'लागत: 5 कॉइन';

  @override
  String get chapterUnlockedMsg => 'अध्याय अनलॉक! आनंद लें।';

  @override
  String get tipSentMsg => 'टिप भेजी गई!';

  @override
  String get downloadCompleteMsg => 'डाउनलोड पूरा हुआ!';

  @override
  String get insufficientBalance => 'अपर्याप्त बैलेंस';

  @override
  String get tipSentSuccess => 'टिप भेजी गई! 🎉';

  @override
  String get chapterLockedTitle => 'अध्याय लॉक है';

  @override
  String get chapterLockedDesc =>
      'पढ़ने के लिए आपको इस Codex ओरिजिनल अध्याय को अनलॉक करना होगा।';

  @override
  String get unlockWith5Coins => '5 कॉइन के साथ अनलॉक करें';

  @override
  String get addInlineComment => 'इनलाइन टिप्पणी जोड़ें';

  @override
  String get commentedText => 'टिप्पणी किया गया पाठ:';

  @override
  String get yourComment => 'आपकी टिप्पणी:';

  @override
  String get writeYourOpinion => 'अपनी राय लिखें...';

  @override
  String get saveComment => 'टिप्पणी सहेजें';

  @override
  String get inlineCommentSaved => 'इनलाइन टिप्पणी सहेजी गई!';

  @override
  String get chapterComments => 'अध्याय की टिप्पणियाँ';

  @override
  String get inlineComments => 'इनलाइन टिप्पणियाँ';

  @override
  String get beFirstToComment => 'सबसे पहले टिप्पणी करें!';

  @override
  String get noInlineComments =>
      'अभी तक कोई इनलाइन टिप्पणी नहीं है। पाठ चुनें और जोड़ें!';

  @override
  String get writeChapterComment => 'अपनी टिप्पणी लिखें...';

  @override
  String get commentSent => 'टिप्पणी भेजी गई!';

  @override
  String get appearanceSettings => 'दिखावट सेटिंग्स';

  @override
  String get theme => 'थीम';

  @override
  String get dayTheme => 'दिन';

  @override
  String get sepiaTheme => 'सेपिया';

  @override
  String get nightTheme => 'रात';

  @override
  String get fontSize => 'फ़ॉन्ट आकार';

  @override
  String get fontType => 'फ़ॉन्ट प्रकार';

  @override
  String get defaultFont => 'डिफ़ॉल्ट';

  @override
  String get serifFont => 'सेरिफ़';

  @override
  String get monospaceFont => 'मोनोस्पेस';

  @override
  String get supportWriterTitle => 'लेखक का समर्थन 🎁';

  @override
  String get supportWriterDesc => 'लेखक को धन्यवाद देने के लिए कॉइन भेजें।';

  @override
  String get editProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get setProfilePic => 'प्रोफ़ाइल चित्र सेट करें';

  @override
  String get setCoverPic => 'कवर चित्र सेट करें';

  @override
  String get usernameError =>
      'उपयोगकर्ता नाम कम से कम 4 अक्षरों का और बिना स्पेस के होना चाहिए।';

  @override
  String get basicInfo => 'बुनियादी जानकारी';

  @override
  String get displayName => 'प्रदर्शित नाम';

  @override
  String get usernameLabel => 'उपयोगकर्ता नाम';

  @override
  String get bioLabel => 'बायो';

  @override
  String get details => 'विवरण';

  @override
  String get location => 'स्थान';

  @override
  String get birthDateLabel => 'जन्म तिथि (DD-MM-YYYY)';

  @override
  String get writingStyle => 'लेखन शैली';

  @override
  String get website => 'वेबसाइट';

  @override
  String get favGenre => 'पसंदीदा श्रेणी';

  @override
  String get updateFullStory => 'पूरी कहानी अपडेट करें';

  @override
  String get updated => 'अपडेट किया गया!';

  @override
  String get writerWallet => 'लेखक वॉलेट 💰';

  @override
  String get pleaseLogin => 'कृपया लॉगिन करें।';

  @override
  String get walletNotFound => 'वॉलेट डेटा नहीं मिला।';

  @override
  String get activateWallet => 'वॉलेट सक्रिय करें';

  @override
  String get totalEarnings => 'कुल कमाई';

  @override
  String get earned => 'अर्जित';

  @override
  String get commission => 'कमीशन';

  @override
  String get net => 'शुद्ध';

  @override
  String get withdrawMoney => 'पैसे निकालें';

  @override
  String get lastTransactions => 'पिछले लेनदेन';

  @override
  String get noTransactions => 'अभी तक कोई लेनदेन नहीं।';

  @override
  String get boughtChapter => 'ने एक अध्याय खरीदा';

  @override
  String get withdrawalRequest => 'निकासी अनुरोध';

  @override
  String withdrawableAmount(double amount) {
    return 'निकासी योग्य: $amount ₺';
  }

  @override
  String get fullName => 'पूरा नाम';

  @override
  String get iban => 'आईबीएएन';

  @override
  String get amountTL => 'राशि (TL)';

  @override
  String get submitRequest => 'अनुरोध जमा करें';

  @override
  String get requestReceived => 'निकासी अनुरोध प्राप्त हुआ!';

  @override
  String get newFollower => 'नया फ़ॉलोअर 🎉';

  @override
  String get startedFollowingYou => 'ने आपको फ़ॉलो करना शुरू किया!';

  @override
  String get unfollow => 'अनफ़ॉलो करें';

  @override
  String get follow => 'फ़ॉलो करें';

  @override
  String get weeklyRank => 'साप्ताहिक रैंक';

  @override
  String youAreRanked(int rank) {
    return 'आपकी रैंक #$rank है';
  }

  @override
  String get readingStats => 'पढ़ने के आँकड़े';

  @override
  String get words => 'शब्द';

  @override
  String get books => 'पुस्तकें';

  @override
  String get points => 'अंक';

  @override
  String get streak => 'स्ट्रीक';

  @override
  String get badgeCollection => 'बैज संग्रह';

  @override
  String get favGenres => 'पसंदीदा श्रेणियां';

  @override
  String get viewTable => 'तालिका देखें';

  @override
  String get stories => 'कहानियाँ';

  @override
  String get boards => 'बोर्ड';

  @override
  String get achievements => 'उपलब्धियां';

  @override
  String get about => 'के बारे में';

  @override
  String get addNewPhoto => 'नई फ़ोटो जोड़ें';

  @override
  String get uploading => 'अपलोड हो रहा है...';

  @override
  String get boardEmpty => 'बोर्ड खाली है';

  @override
  String get sharePhoto => 'फ़ोटो साझा करें';

  @override
  String get writeDescription => 'विवरण लिखें...';

  @override
  String get fastUploadStarted => 'फास्ट अपलोड शुरू हुआ...';

  @override
  String get success => 'सफलता!';

  @override
  String get deletePhotoWarning =>
      'यह फ़ोटो आपके बोर्ड से स्थायी रूप से हटा दी जाएगी।';

  @override
  String get photoDeleted => 'फ़ोटो हटा दी गई।';

  @override
  String get wordHunter => 'शब्द शिकारी';

  @override
  String get chapterBeast => 'अध्याय विशेषज्ञ';

  @override
  String get masterWriter => 'मास्टर लेखक';

  @override
  String get wordWizard => 'शब्द जादूगर';

  @override
  String get commentator => 'टीकाकार';

  @override
  String get critic => 'आलोचक';

  @override
  String get phenomenon => 'असाधारण';

  @override
  String get explorer => 'खोजकर्ता';

  @override
  String get streakCatcher => 'स्ट्रीक कैचर';

  @override
  String get librarian => 'पुस्तकालय अध्यक्ष';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' में कोई कहानी नहीं है।';
  }

  @override
  String get messages => 'संदेश';

  @override
  String get noMessagesYet => 'अभी तक कोई संदेश नहीं है।';

  @override
  String get searchUser => 'उपयोगकर्ता खोजें...';

  @override
  String get userNotFound => 'उपयोगकर्ता नहीं मिला';

  @override
  String get noChatHistory => 'कोई इतिहास नहीं। नमस्ते कहें! 👋';

  @override
  String get photoMessage => '📷 फ़ोटो';

  @override
  String get writeMessage => 'संदेश लिखें...';

  @override
  String get rooms => 'कमरे';

  @override
  String get pinnedMessages => 'पिन किए गए संदेश';

  @override
  String slowModeHint(int count) {
    return 'स्लो मोड सक्रिय (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName में संदेश भेजें...';
  }

  @override
  String get searchMessagesHint => 'संदेशों में खोजें...';

  @override
  String get channelType => 'चैनल प्रकार';

  @override
  String get generalChannel => 'सामान्य (हर कोई पोस्ट कर सकता है)';

  @override
  String get announcementChannel => 'घोषणा चैनल';

  @override
  String get onlyAdminsCanPost => 'केवल एडमिन पोस्ट कर सकते हैं।';

  @override
  String get channelName => 'चैनल का नाम';

  @override
  String get readingBuddy => 'रीडिंग बडी';

  @override
  String get matchModeClosed => 'मैच मोड बंद';

  @override
  String get matchModeDesc =>
      'मैच सिस्टम को सक्रिय करें ताकि आप उन लोगों से मिल सकें जो आपकी तरह किताबें पढ़ते हैं।';

  @override
  String get startMatching => 'मैचिंग शुरू करें';

  @override
  String get whoAreYouLookingFor => 'आप किसे ढूंढ रहे हैं?';

  @override
  String get everyone => 'सभी';

  @override
  String get matchFound => '🔥 मैच मिल गया!';

  @override
  String matchedWith(String name) {
    return 'आपका $name के साथ मैच हुआ!';
  }

  @override
  String get startChattingDesc => 'आप संदेश स्क्रीन में चैट शुरू कर सकते हैं।';

  @override
  String get keepSwiping => 'स्वाइप जारी रखें';

  @override
  String get writeMessageBtn => 'संदेश लिखें';

  @override
  String get noOneLeft => 'अभी कोई मैच नहीं बचा है।';

  @override
  String noOneInCat(String category) {
    return '$category में कोई नहीं मिला।';
  }

  @override
  String get resetHistoryRetry => 'इतिहास रीसेट करें और पुनः प्रयास करें';

  @override
  String get sameBookReason => 'वही पुस्तक पढ़ रहे हैं 📖';

  @override
  String get commonInterestsReason => 'सामान्य रुचियां 🎭';

  @override
  String get discoverNewReason => 'किसी नए को खोजें 👋';

  @override
  String get myLibrary => 'मेरी लाइब्रेरी';

  @override
  String get downloads => 'डाउनलोड';

  @override
  String get libraryEmpty => 'लाइब्रेरी खाली है। एक्सप्लोर से कहानियाँ जोड़ें!';

  @override
  String get downloadsEmpty => 'कोई डाउनलोड नहीं। कहानी विवरण से डाउनलोड करें।';

  @override
  String get deletingAllNotifications => 'सभी सूचनाएं हटाई जा रही हैं...';

  @override
  String get noNotificationsToDelete => 'हटाने के लिए कोई सूचना नहीं है।';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count सूचनाएं हटा दी गईं।';
  }

  @override
  String deleteError(String error) {
    return 'हटाने में त्रुटि: $error';
  }

  @override
  String get notifications => 'सूचनाएं';

  @override
  String get deleteAllConfirm => 'सभी हटाएं';

  @override
  String get deleteAllWarning =>
      'सभी सूचनाएं हटा दी जाएंगी। क्या आप सुनिश्चित हैं?';

  @override
  String get profileInfoMissing => 'प्रोफ़ाइल जानकारी गायब है।';

  @override
  String get noNotifications => 'अभी तक कोई सूचना नहीं है।';

  @override
  String get newChapterPrefix => 'नया अध्याय: ';

  @override
  String get newInlineCommentTitle => 'नई इनलाइन टिप्पणी 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name ने आपके चयन पर टिप्पणी की।';
  }

  @override
  String get deleteAccountWarning =>
      'यदि आप 30 दिनों के भीतर लॉगिन करते हैं, तो आप अपना खाता बहाल कर सकते हैं। उसके बाद डेटा स्थायी रूप से हटा दिया जाएगा।';

  @override
  String get continueBtn => 'जारी रखें';

  @override
  String get securityCheck => 'सुरक्षा जाँच';

  @override
  String get enterPasswordConfirm => 'पुष्टि के लिए कृपया पासवर्ड दर्ज करें।';

  @override
  String get verificationRequest => 'सत्यापन अनुरोध';

  @override
  String get verificationRequestDesc =>
      'क्या आप पुष्टि करते हैं कि आपका खाता मौलिक और उल्लेखनीय है?';

  @override
  String get submitApplication => 'अनुरोध जमा करें';

  @override
  String get applicationSent => 'अनुरोध सफलतापूर्वक भेजा गया!';

  @override
  String get verifiedAccount => 'सत्यापित खाता';

  @override
  String get applicationUnderReview => 'समीक्षाधीन';

  @override
  String get requestVerification => 'सत्यापन का अनुरोध करें';

  @override
  String get account => 'खाता';

  @override
  String get logout => 'लॉगआउट';

  @override
  String get codexStore => 'Codex स्टोर 💎';

  @override
  String get webPaymentNotSupported => 'वेब भुगतान समर्थित नहीं है';

  @override
  String get useMobileForCoins =>
      'कॉइन खरीदने या विज्ञापन देखने के लिए कृपया हमारे मोबाइल ऐप का उपयोग करें।';

  @override
  String get paymentFailed => 'भुगतान विफल रहा।';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'सफलता! $amount कॉइन लोड किए गए।';
  }

  @override
  String get freeCoin => 'मुफ़्त कॉइन';

  @override
  String get watchAdEarnCoin => 'विज्ञापन देखें, 1 कॉइन कमाएं!';

  @override
  String get watch => 'देखें';

  @override
  String get googlePlayPackages => 'गूगल प्ले पैकेज';

  @override
  String get appStorePackages => 'ऐप स्टोर पैकेज';

  @override
  String get productNotFound => 'उत्पाद नहीं मिला।';

  @override
  String get storeConnectionFailed => 'स्टोर कनेक्शन विफल रहा।';

  @override
  String get leaderboard => 'लीडरबोर्ड 🏆';

  @override
  String get metricWord => 'शब्द';

  @override
  String get metricRating => 'रेटिंग';

  @override
  String get metricFollower => 'फ़ॉलोअर';

  @override
  String shareImageText(String url) {
    return 'Codex ऐप पर इसे देखें: $url';
  }

  @override
  String get ended => 'पूर्ण';

  @override
  String get continueReadingBtn => 'पढ़ना जारी रखें';

  @override
  String get newMatchGreeting => 'मैच हुआ! नमस्ते कहें 👋';

  @override
  String get ongoing => 'जारी';

  @override
  String get newStory => 'नई कहानी';

  @override
  String get categorySelectLabel => 'श्रेणी चयन';

  @override
  String get youngAdult => 'युवा वयस्क';

  @override
  String get newAdult => 'नया वयस्क';

  @override
  String get adult => 'वयस्क';

  @override
  String get createStoryTitle => 'कहानी बनाएं';

  @override
  String get createButton => 'बनाएं';

  @override
  String get coverSelect => 'कवर चुनें';

  @override
  String get pickCategory => 'श्रेणी चुनें';

  @override
  String get addCharacterLabel => 'पात्र जोड़ें';

  @override
  String get targetAudienceLabel => 'लक्षित दर्शक';

  @override
  String get descriptionIntroLabel => 'परिचय / विवरण';

  @override
  String get aiIntroButton => 'AI के साथ परिचय लिखें';

  @override
  String get introHint => 'अपनी कहानी का संक्षिप्त परिचय दें...';

  @override
  String get addTagLabel => 'टैग जोड़ें';

  @override
  String get copyrightsLabel => 'कॉपीराइट';

  @override
  String get copyrightTypeLabel => 'कॉपीराइट प्रकार';

  @override
  String get copyrightAcceptLabel =>
      'मैं कॉपीराइट और नियमों को स्वीकार करता हूँ।';

  @override
  String get searchHint => 'पुस्तक, विषय या टैग खोजें...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName में खोजें...';
  }

  @override
  String get works => 'कृतियाँ';

  @override
  String get woman => 'महिला';

  @override
  String get man => 'पुरुष';

  @override
  String get startChatting => 'चैट शुरू करें';

  @override
  String get matchScreenTitle => 'मैच स्क्रीन';

  @override
  String get filter => 'फ़िल्टर';

  @override
  String get noMatchesLeft => 'कोई मैच नहीं बचा';

  @override
  String noMatchesFilter(String gender) {
    return '$gender में कोई मैच नहीं';
  }

  @override
  String get resetHistory => 'इतिहास रीसेट करें';

  @override
  String get notSpecified => 'निर्दिष्ट नहीं';

  @override
  String get catAction => 'एक्शन';

  @override
  String get catSciFi => 'विज्ञान कथा';

  @override
  String get catDystopia => 'डिस्टोपियन';

  @override
  String get catFantasy => 'फंतासी';

  @override
  String get catTeen => 'किशोर कथा';

  @override
  String get catChickLit => 'चिकलिट';

  @override
  String get catThriller => 'थ्रिलर';

  @override
  String get catMystery => 'रहस्य';

  @override
  String get catHorror => 'डरावनी';

  @override
  String get catWerewolf => 'वेयरवोल्फ';

  @override
  String get catNonFiction => 'गैर-कथा';

  @override
  String get catHumor => 'हास्य';

  @override
  String get catParanormal => 'पैरानॉर्मल';

  @override
  String get catRomance => 'रोमांस';

  @override
  String get catSpiritual => 'आध्यात्मिक';

  @override
  String get catPoetry => 'कविता';

  @override
  String get catHistorical => 'ऐतिहासिक कथा';

  @override
  String get catVampire => 'पिशाच';

  @override
  String get catLiterary => 'साहित्यिक कथा';

  @override
  String get catFanfic => 'फैनफ़िक';

  @override
  String get catDrama => 'नाटक';

  @override
  String get catFuturistic => 'भविष्यवादी';

  @override
  String get catClassics => 'क्लासिक्स';

  @override
  String get catBiography => 'जीवनी';

  @override
  String get catPhilosophy => 'दर्शन';

  @override
  String get catNovella => 'उपन्यास';

  @override
  String get cantStopReading => 'पढ़ना बंद नहीं कर पाएंगे';

  @override
  String get home => 'होम';

  @override
  String get explore => 'एक्सप्लोर';

  @override
  String get write => 'लिखें';

  @override
  String get library => 'लाइब्रेरी';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get writersOfTheWeek => 'सप्ताह के लेखक';

  @override
  String get downloaded => 'डाउनलोड किया गया';

  @override
  String get emptyLibrary =>
      'लाइब्रेरी खाली है। एक्सप्लोर से नई कहानियाँ जोड़ें।';

  @override
  String get emptyDownloads => 'अभी तक कोई कहानी डाउनलोड नहीं हुई है।';

  @override
  String get sendTip => 'टिप भेजें';

  @override
  String get profileTitle => 'प्रोफ़ाइल';

  @override
  String get followers => 'फ़ॉलोअर्स';

  @override
  String get following => 'फ़ॉलो कर रहे हैं';

  @override
  String get readingLists => 'संग्रह';

  @override
  String get aboutMe => 'मेरे बारे में';

  @override
  String get joined => 'शामिल हुए';

  @override
  String get logOut => 'लॉगआउट';

  @override
  String get deleteAccount => 'खाता हटाएं';

  @override
  String get noWorksYet => 'अभी तक कोई कृति साझा नहीं की गई है।';

  @override
  String get noReadingLists => 'अभी तक कोई पढ़ने की सूची नहीं बनाई गई है।';

  @override
  String get editProfileTitle => 'प्रोफ़ाइल संपादित करें';

  @override
  String get changeProfilePhoto => 'प्रोफ़ाइल फ़ोटो बदलें';

  @override
  String get changeCoverPhoto => 'कवर फ़ोटो बदलें';

  @override
  String get enterUsername => 'उपयोगकर्ता नाम दर्ज करें';

  @override
  String get bioHint => 'अपने बारे में संक्षेप में बताएं...';

  @override
  String get websiteHint => 'वेबसाइट या सोशल मीडिया लिंक';

  @override
  String get locationHint => 'शहर, देश';

  @override
  String get saveChanges => 'परिवर्तन सहेजें';

  @override
  String get profileUpdated => 'प्रोफ़ाइल सफलतापूर्वक अपडेट की गई!';

  @override
  String get uploadingImage => 'छवि अपलोड हो रही है...';

  @override
  String get imageUploadError => 'छवि अपलोड करने में त्रुटि।';

  @override
  String get enterValidUrl => 'कृपया एक मान्य URL दर्ज करें।';

  @override
  String get createdBoards => 'बनाए गए बोर्ड';

  @override
  String get earnedBadges => 'अर्जित बैज';

  @override
  String get totalPoints => 'कुल अंक';

  @override
  String get userBio => 'उपयोगकर्ता बायो';

  @override
  String get noBadgesYet => 'अभी तक कोई बैज नहीं मिला।';

  @override
  String get supportButton => 'समर्थन';

  @override
  String get sendGift => 'उपहार भेजें';

  @override
  String get gift => 'उपहार';

  @override
  String get supportConfirmTitle => 'लेखक का समर्थन';

  @override
  String get supportConfirmMsg =>
      'क्या आप इस कहानी का समर्थन करने के लिए कॉइन भेजना चाहते हैं?';

  @override
  String get giftSentThanks => 'आपके समर्थन के लिए धन्यवाद! 🎁';

  @override
  String get onlineStatus => 'ऑनलाइन';

  @override
  String get offlineStatus => 'ऑफ़लाइन';

  @override
  String get typingStatus => 'लिख रहे हैं...';

  @override
  String lastSeen(String time) {
    return 'अंतिम बार देखा गया: $time';
  }

  @override
  String get typeSomething => 'कुछ लिखें...';

  @override
  String get deleteChatTitle => 'चैट हटाएं';

  @override
  String get deleteChatConfirm =>
      'यह चैट स्थायी रूप से हटा दी जाएगी। क्या आप सुनिश्चित हैं?';

  @override
  String get blockUserTitle => 'उपयोगकर्ता को ब्लॉक करें';

  @override
  String get blockUserConfirm =>
      'क्या आप सुनिश्चित हैं कि आप इस उपयोगकर्ता को ब्लॉक करना चाहते हैं?';

  @override
  String get muteNotifications => 'सूचनाएं म्यूट करें';

  @override
  String get unmuteNotifications => 'म्यूट हटाएं';

  @override
  String get yesterday => 'कल';

  @override
  String get audioMessage => 'ऑडियो संदेश';

  @override
  String get videoMessage => 'वीडियो';

  @override
  String get fileMessage => 'फ़ाइल';

  @override
  String get markAllRead => 'सभी को पढ़ा हुआ चिह्नित करें';

  @override
  String get clearAll => 'सभी साफ़ करें';

  @override
  String get notificationSettings => 'सूचना सेटिंग';

  @override
  String newFollowerNotif(String name) {
    return '$name ने आपको फ़ॉलो करना शुरू किया।';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name ने आपकी कहानी पसंद की: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name ने आपकी कहानी पर टिप्पणी की।';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return '\"$storyTitle\" में नया अध्याय प्रकाशित हुआ!';
  }

  @override
  String get systemMessage => 'सिस्टम संदेश';

  @override
  String get earlier => 'पहले';

  @override
  String get newNotif => 'नया';

  @override
  String get monthlyRank => 'मासिक रैंक';

  @override
  String get allTimeRank => 'सर्वकालिक';

  @override
  String get topWriters => 'शीर्ष लेखक';

  @override
  String get topReaders => 'शीर्ष पाठक';

  @override
  String get rankColumn => 'रैंक';

  @override
  String get scoreColumn => 'स्कोर';

  @override
  String get userColumn => 'उपयोगकर्ता';

  @override
  String get retention => 'अवधारण';

  @override
  String get audience => 'दर्शक';

  @override
  String get avgReadingTime => 'औसत पढ़ने का समय';

  @override
  String get readerRetention => 'पाठक अवधारण';

  @override
  String get ageGroups => 'आयु समूह';

  @override
  String get dailyReadsTitle => 'दैनिक पाठ (पिछले 14 दिन)';

  @override
  String get noDailyData => 'अभी कोई दैनिक डेटा नहीं है।';

  @override
  String get dailyDataDesc =>
      'जैसे ही पढ़ना शुरू होगा, आप यहाँ तिथि-आधारित ग्राफ़ देखेंगे।';

  @override
  String get noReadingData => 'अभी कोई पढ़ने का डेटा नहीं है।';

  @override
  String get readingDataDesc =>
      'जैसे-जैसे पाठक अध्याय पढ़ेंगे, ग्राफ़ दिखाई देगा।';

  @override
  String get realReadingStats => 'अध्याय के अनुसार वास्तविक पठन संख्या';

  @override
  String get noAudienceData => 'अपर्याप्त दर्शक डेटा।';

  @override
  String get audienceDataDesc =>
      'जैसे-जैसे आपके दर्शक बढ़ेंगे, डेटा दिखाई देगा।';

  @override
  String get writerSubscription => 'लेखक सदस्यता';

  @override
  String get subscribe => 'सदस्यता लें';

  @override
  String get subscribed => 'सदस्यता ली';

  @override
  String subscriptionInfo(int amount) {
    return 'सदस्यता: $amount कॉइन / माह';
  }

  @override
  String get subscribeConfirm => 'क्या आप सदस्यता लेना चाहते हैं?';

  @override
  String subscribeDesc(String name, int amount) {
    return '$name की मासिक सदस्यता लेकर उनका समर्थन करें।\n\nलागत: $amount कॉइन';
  }

  @override
  String get insufficientCoinsSub => 'अपर्याप्त बैलेंस। स्टोर पर जाएं?';

  @override
  String get subscriptionSuccess => 'सफलतापूर्वक सदस्यता ली गई!';

  @override
  String get subscriptionRevenue => 'सदस्यता राजस्व';

  @override
  String get shareQuote => 'कोट साझा करें';

  @override
  String get shareAsImage => 'छवि के रूप में साझा करें';

  @override
  String get shareOnInstagram => 'साझा करें';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle से एक कोट...';
  }

  @override
  String get codexOriginal => 'CODEX ओरिजिनल';

  @override
  String get subscriptionApply => 'सदस्यता के लिए आवेदन करें';

  @override
  String get subscriptionActive => 'सदस्यता सक्रिय';

  @override
  String get subscriptionPending => 'सदस्यता लंबित';

  @override
  String get subscriptionDialogTitle => 'सदस्यता आवेदन';

  @override
  String get subscriptionRequirementMsg =>
      'आय अर्जित करने और सदस्यता शुरू करने के लिए शर्तें:';

  @override
  String get subscriptionRequirement1 => 'कम से कम 1 पुस्तक प्रकाशित करें';

  @override
  String get subscriptionRequirement2 => '10,000 कुल पाठ';

  @override
  String get verificationRequirement3 => '1,000 फ़ॉलोअर्स';

  @override
  String get verificationRequirementMsg =>
      'सत्यापित बैज (ब्लू टिक) के लिए शर्तें:';

  @override
  String get verificationApply => 'सत्यापन का अनुरोध करें';

  @override
  String get verificationPending => 'सत्यापन लंबित';

  @override
  String get verificationActive => 'सत्यापित खाता';

  @override
  String get sendApplication => 'आवेदन भेजें';

  @override
  String get cleanupFeatured => 'अमान्य प्रविष्टियां साफ़ करें';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'शोकेस से $count अमान्य प्रविष्टियां साफ़ की गईं।';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name की सदस्यता लें!';
  }

  @override
  String get subscribeBenefit =>
      'विशेष सामग्री तक पहुँचें और लेखक का समर्थन करें।';

  @override
  String get startSubscription => 'सदस्यता शुरू करें';

  @override
  String get searchPlaceholder => 'पुस्तक या लेखक खोजें...';

  @override
  String get noResultsFound => 'कोई परिणाम नहीं मिला।';

  @override
  String get offlineSyncError => 'ऑफ़लाइन डेटा सिंक विफल रहा।';

  @override
  String get minWithdrawLimit => 'न्यूनतम निकासी सीमा';

  @override
  String get minWithdrawLimitShort => 'न्यूनतम निकासी';

  @override
  String get insufficientLimit => 'अपर्याप्त सीमा';

  @override
  String get giftAndSales => 'उपहार और अध्याय बिक्री';

  @override
  String get subscriptionEarnings => 'सदस्यता कमाई';

  @override
  String get grossEarnings => 'सकल कमाई:';

  @override
  String get deductionRate => 'कटौती दर:';

  @override
  String get netEarnings => 'शुद्ध कमाई:';

  @override
  String get subscriptionIncome => 'सदस्यता आय';

  @override
  String get chapterSaleIncome => 'अध्याय बिक्री आय';

  @override
  String get unknownReader => 'अज्ञात पाठक';

  @override
  String get globalPaymentInfo => 'स्विफ्ट / पायोनियर / वॉलेट आईडी';

  @override
  String get sponsoredAd => 'प्रायोजित विज्ञापन';

  @override
  String get adDescription => 'प्रीमियम लेकर विज्ञापन हटाएं!';

  @override
  String get lookNow => 'अभी देखें';

  @override
  String crossedPathMsg(String roadName) {
    return 'आप $roadName पर मिले';
  }

  @override
  String get reportUser => 'उपयोगकर्ता की रिपोर्ट करें';

  @override
  String get reportReasonDesc => 'कृपया कारण बताएं:';

  @override
  String get reason => 'कारण...';

  @override
  String get userUnblocked => 'उपयोगकर्ता अनब्लॉक।';

  @override
  String get youBlockedThisUser => 'आपने इस उपयोगकर्ता को ब्लॉक किया है।';

  @override
  String get editMessage => 'संपादित करें';

  @override
  String get deleteMessage => 'संदेश हटाएं';

  @override
  String get replyMessage => 'उत्तर दें';

  @override
  String get messageDeleted => 'यह संदेश हटा दिया गया';

  @override
  String get messageEdited => '(संपादित)';

  @override
  String get you => 'आप';

  @override
  String get privacyPolicyTitle => 'गोपनीयता नीति';

  @override
  String get termsOfUseTitle => 'उपयोग की शर्तें';

  @override
  String get privacyPolicyContent => 'गोपनीयता नीति की सामग्री यहाँ आएगी...';

  @override
  String get termsOfUseContent => 'उपयोग की शर्तों की सामग्री यहाँ आएगी...';

  @override
  String get genreTraveler => 'श्रेणी यात्री';

  @override
  String get marathonRunner => 'मैराथन धावक';

  @override
  String get speedReader => 'स्पीड रीडर';

  @override
  String get libraryWorm => 'पुस्तकालय प्रेमी';

  @override
  String get loyalReader => 'वफादार पाठक';

  @override
  String get consistencyKing => 'निरंतरता का राजा';

  @override
  String get bestSeller => 'बेस्ट सेलर';

  @override
  String get lordOfWords => 'शब्दों का स्वामी';

  @override
  String get firstStep => 'पहला कदम';

  @override
  String get sharer => 'साझा करने वाला';

  @override
  String get patron => 'संरक्षक';

  @override
  String get founder => 'संस्थापक सदस्य';

  @override
  String get level => 'स्तर';

  @override
  String get locked => 'बंद';

  @override
  String get writersOfTheDay => 'आज के लेखक';

  @override
  String get noCommentsYet => 'अभी तक कोई टिप्पणी नहीं है।';

  @override
  String get storyWorld => 'कहानी की दुनिया';

  @override
  String get exploreStoryWorld => 'कहानी की दुनिया एक्सप्लोर करें';

  @override
  String get worldAndGlossary => 'दुनिया और शब्दावली';

  @override
  String get timeline => 'समयरेखा';

  @override
  String get addCharacter => 'पात्र जोड़ें';

  @override
  String get editCharacter => 'पात्र संपादित करें';

  @override
  String get charNameLabel => 'नाम';

  @override
  String get charRoleLabel => 'भूमिका';

  @override
  String get charDescLabel => 'विशेषताएं/व्यक्तित्व';

  @override
  String get noCharactersYet => 'अभी तक कोई पात्र नहीं जोड़ा गया।';

  @override
  String get unnamed => 'बिना नाम का';

  @override
  String get newEntry => 'नई प्रविष्टि';

  @override
  String get termNameLabel => 'टर्म का नाम';

  @override
  String get descriptionLabel => 'विवरण';

  @override
  String get typeLocation => 'स्थान';

  @override
  String get typeTerm => 'टर्म';

  @override
  String get typeLocationLabel => 'स्थान';

  @override
  String get typeTermLabel => 'टर्म';

  @override
  String get typeItem => 'वस्तु';

  @override
  String get typeMagic => 'जादू';

  @override
  String get noDescription => 'कोई विवरण नहीं।';

  @override
  String get addEvent => 'घटना जोड़ें';

  @override
  String get eventHint => 'घटना संकेत';

  @override
  String get addToPlaylist => 'सूची में जोड़ें';

  @override
  String get createPlaylist => 'नई सूची बनाएं';

  @override
  String get playlistNameHint => 'सूची का नाम';

  @override
  String get noPlaylists => 'आपकी कोई सूची नहीं है।';

  @override
  String get noPublicPlaylists => 'कोई सार्वजनिक सूची नहीं।';

  @override
  String get addedToPlaylist => 'सूची में जोड़ा गया';

  @override
  String get removedFromPlaylist => 'सूची से हटाया गया';

  @override
  String get deletePlaylistQuestion => 'क्या आप सूची हटाना चाहते हैं?';

  @override
  String get discussionTitle => 'चर्चा';

  @override
  String get discussionPlaceholder => 'अपने विचार साझा करें...';

  @override
  String get globalFeed => 'वैश्विक';

  @override
  String get followingFeed => 'फ़ॉलो कर रहे हैं';

  @override
  String get repost => 'रीपोस्ट';

  @override
  String get reply => 'उत्तर';

  @override
  String get loadMore => 'और लोड करें';

  @override
  String characterLimit(int count) {
    return 'शेष: $count';
  }

  @override
  String get reposted => 'रीपोस्ट किया गया';

  @override
  String get discussionDetailTitle => 'चर्चा विवरण';

  @override
  String get discussionDeleted => 'यह चर्चा हटा दी गई है।';

  @override
  String get commentsTitle => 'टिप्पणियाँ';

  @override
  String get noComments => 'कोई टिप्पणी नहीं।';

  @override
  String get writeComment => 'टिप्पणी लिखें...';

  @override
  String replyingTo(String userName) {
    return '$userName को उत्तर दे रहे हैं';
  }

  @override
  String get hintReply => 'उत्तर लिखें...';

  @override
  String get hintComment => 'टिप्पणी लिखें...';

  @override
  String get selectStory => 'कहानी चुनें';

  @override
  String get searchBook => 'पुस्तक खोजें...';

  @override
  String get noResults => 'कोई परिणाम नहीं।';

  @override
  String get anonymous => 'गुमनाम';

  @override
  String get emptyFollowing => 'फ़ॉलोइंग फ़ीड खाली है।';

  @override
  String get quoteShared => 'कोट साझा किया गया!';

  @override
  String get quote => 'कोट';

  @override
  String get quoteSubtitle => 'टिप्पणी के साथ साझा करें';

  @override
  String get reportReason => 'रिपोर्ट का कारण...';

  @override
  String get writeSomething => 'कुछ लिखें...';

  @override
  String get authorLabel => 'लेखक';

  @override
  String get readButton => 'पढ़ें';

  @override
  String shareText(String content) {
    return '$content \n\nCodex ऐप पर साझा किया गया।';
  }

  @override
  String get timeJustNow => 'अभी';

  @override
  String timeMinutes(int count) {
    return '$count मिनट पहले';
  }

  @override
  String timeHours(int count) {
    return '$count घंटे पहले';
  }

  @override
  String timeDays(int count) {
    return '$count दिन पहले';
  }

  @override
  String get popularSearches => 'लोकप्रिय खोजें';

  @override
  String get discussionsTab => 'चर्चाएँ';

  @override
  String get booksTab => 'पुस्तकें';

  @override
  String get noDiscussionFound => 'कोई चर्चा नहीं मिली।';

  @override
  String get incomeSection => 'आय और आवेदन';

  @override
  String get blockUser => 'ब्लॉक किए गए उपयोगकर्ता';

  @override
  String get noBlockedUsers => 'कोई ब्लॉक नहीं।';

  @override
  String get unblockSuccess => 'उपयोगकर्ता अनब्लॉक।';

  @override
  String get userBlocked => 'उपयोगकर्ता ब्लॉक है';

  @override
  String get reportSent => 'रिपोर्ट भेजी गई।';

  @override
  String get userBlockedDescription =>
      'आप इस प्रोफ़ाइल को नहीं देख सकते क्योंकि आपने इसे ब्लॉक किया है।';

  @override
  String get unblockUserCapital => 'अनब्लॉक करें';

  @override
  String get addToList => 'सूची में जोड़ें';

  @override
  String get createNewList => 'नई सूची बनाएं';

  @override
  String get listNameHint => 'सूची का नाम';

  @override
  String get noListsYet => 'अभी कोई सूची नहीं है।';

  @override
  String get untitledList => 'बिना शीर्षक वाली सूची';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get noTrendingTags => 'कोई ट्रेंडिंग टैग नहीं';

  @override
  String get quickSearch => 'त्वरित खोज';

  @override
  String get trendingTitle => 'आपके लिए ट्रेंडिंग';

  @override
  String get confirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get usernameAlreadyExists => 'उपयोगकर्ता नाम पहले से मौजूद है।';

  @override
  String get googleAccountRestored => 'खाता बहाल किया गया।';

  @override
  String get ageRequiredForGoogle => 'जारी रखने के लिए जन्म तिथि चुनें।';

  @override
  String get emailAlreadyInUse => 'ईमेल पहले से उपयोग में है।';

  @override
  String get weakPassword => 'पासवर्ड कमजोर है।';

  @override
  String get passwordWrong => 'गलत पासवर्ड।';

  @override
  String get logoutConfirmation => 'क्या आप लॉगआउट करना चाहते हैं?';

  @override
  String get pioneerBadge => 'अग्रणी';

  @override
  String get pioneerBadgeDesc => 'Codex के शुरुआती सदस्य';

  @override
  String registrationRank(int rank) {
    return 'पंजीकरण रैंक: $rank';
  }

  @override
  String get verifiedBadge => 'सत्यापित';

  @override
  String get verifiedBadgeDesc => 'सत्यापित लेखक';

  @override
  String get wordHunterDesc => '10,000 शब्द मिले';

  @override
  String get chapterBeastDesc => '50 अध्याय पढ़े';

  @override
  String get genreTravelerDesc => '5 अलग-अलग श्रेणियों में पढ़ा';

  @override
  String get marathonRunnerDesc => 'लगातार 3 घंटे पढ़ा';

  @override
  String get speedReaderDesc => 'एक दिन में पुस्तक पूरी की';

  @override
  String get libraryWormDesc => 'लाइब्रेरी में 20 पुस्तकें जोड़ीं';

  @override
  String get loyalReaderDesc => 'लगातार 7 दिन लॉगिन किया';

  @override
  String get consistencyKingDesc => 'एक महीने तक हर दिन लिखा';

  @override
  String get bestSellerDesc => '1,000 पाठकों तक पहुँचे';

  @override
  String get lordOfWordsDesc => '100,000 से अधिक शब्द लिखे';

  @override
  String get firstStepDesc => 'पहली कहानी प्रकाशित की';

  @override
  String get sharerDesc => 'दोस्तों के साथ 10 कहानियाँ साझा कीं';

  @override
  String get patronDesc => 'कॉइन के साथ लेखक का समर्थन किया';

  @override
  String get founderDesc => 'पहले 100 सदस्यों में से एक';

  @override
  String get like => 'लाइक';

  @override
  String get nope => 'छोड़ें';

  @override
  String get superLike => 'सुपर लाइक';

  @override
  String get swipeLimitReached =>
      'स्वाइप सीमा समाप्त! बाद में पुनः प्रयास करें।';

  @override
  String get hour => 'घंटा';

  @override
  String get minute => 'मिनट';

  @override
  String get second => 'सेकंड';

  @override
  String get charImageLabel => 'पात्र की छवि';

  @override
  String get editEntry => 'प्रविष्टि संपादित करें';

  @override
  String get type => 'प्रकार';

  @override
  String get noEntriesYet => 'अभी कोई प्रविष्टि नहीं है।';

  @override
  String get editEvent => 'घटना संपादित करें';

  @override
  String get noEventsYet => 'अभी कोई घटना नहीं है।';

  @override
  String get search => 'खोजें';

  @override
  String get matureContentInfo => 'क्या इस कहानी में वयस्क सामग्री है?';

  @override
  String get freeChaptersCount => 'मुफ़्त अध्यायों की संख्या';

  @override
  String get storyTitleHint => 'कहानी को शीर्षक दें...';

  @override
  String get freeChaptersCountLabel => 'मुफ़्त अध्याय';

  @override
  String get storySummaryHint => 'छोटा सारांश लिखें।';

  @override
  String get trending => 'ट्रेंडिंग';

  @override
  String get newLabel => 'नया';

  @override
  String get mostPopularWork => 'सबसे लोकप्रिय कृति';

  @override
  String get joinedAt => 'शामिल होने की तिथि';

  @override
  String get socialMedia => 'सोशल मीडिया';

  @override
  String get months => 'महीने';

  @override
  String get paymentMethodInfo => 'भुगतान विधि जानकारी';

  @override
  String get paymentMethodHint => 'चुनें या जोड़ें';

  @override
  String get systemDeduction => 'सिस्टम कटौती';

  @override
  String get popularFeed => 'लोकप्रिय फ़ीड';

  @override
  String get discussionSearchHint => 'खोजें...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उत्तर देखें',
      one: '1 उत्तर देखें',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कहानियाँ',
      one: '1 कहानी',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' सूची देखें! इसमें $count कहानियाँ हैं।';
  }

  @override
  String get sharePost => 'साझा करें';

  @override
  String get noDiscussions => 'यहाँ शांति है। चर्चा शुरू करें!';

  @override
  String get social => 'सामाजिक';

  @override
  String get system => 'सिस्टम';

  @override
  String get notificationsTitle => 'सूचनाएं';

  @override
  String get unblockUser => 'अनब्लॉक';

  @override
  String get charactersLabel => 'पात्र';

  @override
  String get today => 'आज';

  @override
  String get startDiscussion => 'चर्चा शुरू करें';

  @override
  String get reportPost => 'रिपोर्ट करें';

  @override
  String get legalSection => 'कानूनी';

  @override
  String get noTrending => 'अभी कुछ नहीं';

  @override
  String get amount => 'राशि';

  @override
  String get invalidFeaturedCleared => 'अमान्य चुनिंदा प्रविष्टियां हटाई गईं।';

  @override
  String get blockConfirmation => 'क्या आप ब्लॉक करना चाहते हैं?';

  @override
  String get recommendationsForYou => 'आपके लिए सिफारिशें';

  @override
  String get noRecommendations => 'अभी कोई सिफारिश नहीं है।';

  @override
  String get noStoriesFound => 'कोई कहानी नहीं मिली।';

  @override
  String get users => 'उपयोगकर्ताओं';

  @override
  String get searchForUsers => 'उपयोगकर्ताओं को खोजने के लिए टाइप करें...';

  @override
  String get noUsersFound => 'कोई उपयोगकर्ता नहीं मिला.';

  @override
  String get requests => 'अनुरोध';

  @override
  String get matches => 'माचिस';

  @override
  String get noMatchesYet => 'अभी तक कोई मैच नहीं.';

  @override
  String get selected => 'चयनित';

  @override
  String get mostLikedChapter => 'सर्वाधिक पसंद किया जाने वाला अध्याय';

  @override
  String get cantMessage => 'संदेश नहीं भेज सकते';

  @override
  String get copy => 'प्रतिलिपि';

  @override
  String get addSection => 'अनुभाग जोड़ें';

  @override
  String get popularTags => 'लोकप्रिय टैग';

  @override
  String get writerStats => 'लेखक आँकड़े';

  @override
  String get mustLogin => 'आपको लॉग इन करना होगा';

  @override
  String get readyToExploreWorld => 'नई दुनिया तलाशने के लिए तैयार हैं?';

  @override
  String get viewWorld => 'विश्व देखें';

  @override
  String get resume => 'फिर शुरू करना';

  @override
  String get finish => 'खत्म करना';

  @override
  String get tags => 'टैग';

  @override
  String get adultContentWarning => 'परिपक्व सामग्री चेतावनी (18+)';

  @override
  String get freeChapters => 'निःशुल्क अध्याय';

  @override
  String get codexPremium => 'कोडेक्स प्रीमियम';

  @override
  String get proLabel => 'प्रो';

  @override
  String get user => 'उपयोगकर्ता';

  @override
  String get photoSent => '📸 फ़ोटो भेजी';

  @override
  String get photoMessage2 => '📸 फ़ोटो';

  @override
  String get contentLoadError => 'सामग्री लोड करने में त्रुटि।';

  @override
  String get paymentError => 'भुगतान त्रुटि';

  @override
  String get errorGeneric => 'त्रुटि';

  @override
  String get storyLanguage => 'कहानी की भाषा';

  @override
  String get contentLanguagePref => 'सामग्री भाषा प्राथमिकता';

  @override
  String get contentLangDesc => 'आप किन भाषाओं में कहानियाँ देखना चाहते हैं?';

  @override
  String get contentSection => 'सामग्री';

  @override
  String get chinese => 'चीनी';

  @override
  String get hindi => 'हिन्दी';

  @override
  String get portuguese => 'पुर्तगाली';

  @override
  String get japanese => 'जापानी';

  @override
  String get arabic => 'अरबी';

  @override
  String get korean => 'कोरियाई';

  @override
  String get sendFeedback => 'फ़ीडबैक भेजें';

  @override
  String get feedbackPlaceholder => 'त्रुटि, सुझाव या शिकायत लिखें...';

  @override
  String get feedbackSent => 'संदेश भेजा गया!';

  @override
  String get noFeedback => 'अभी कोई संदेश नहीं है।';

  @override
  String get writeReply => 'उत्तर लिखें...';

  @override
  String get replySent => 'उत्तर भेजा गया!';

  @override
  String get systemAndFeedback => 'सिस्टम';

  @override
  String get signature => 'हस्ताक्षर';

  @override
  String get codexTeam => 'CODEX टीम';

  @override
  String get feedbackTitle => 'फ़ीडबैक';

  @override
  String get feedbackSubtitle => 'हमें आपकी राय जानकर खुशी होगी!';

  @override
  String get feedbackHint => 'अपना फ़ीडबैक यहाँ लिखें...';

  @override
  String get feedbackError => 'फ़ीडबैक नहीं भेजा जा सका। बाद में प्रयास करें।';

  @override
  String get feedbackTypeLabel => 'फ़ीडबैक प्रकार';

  @override
  String get bugReport => 'बग रिपोर्ट';

  @override
  String get featureRequest => 'सुविधा अनुरोध';

  @override
  String get generalFeedback => 'सामान्य फ़ीडबैक';

  @override
  String get selectFeedbackType => 'फ़ीडबैक प्रकार चुनें';

  @override
  String get feedbackTypeRequired => 'फ़ीडबैक प्रकार आवश्यक है।';

  @override
  String get yourMessage => 'आपका संदेश';

  @override
  String get adminReply => 'एडमिन उत्तर';

  @override
  String get waitingForReply => 'उत्तर की प्रतीक्षा...';

  @override
  String get updateAvailableTitle => 'नया अपडेट उपलब्ध!';

  @override
  String get updateAvailableDesc =>
      'बेहतर अनुभव और नई सुविधाओं के लिए अपडेट डाउनलोड करें।';

  @override
  String get updateRequiredDesc =>
      'ऐप का उपयोग जारी रखने के लिए आपको यह अपडेट इंस्टॉल करना होगा।';

  @override
  String get updateNowButton => 'अभी अपडेट करें';

  @override
  String get updateLaterButton => 'बाद में';

  @override
  String get updateRequiredWarning => 'यह अपडेट आवश्यक है';

  @override
  String get tutorialHomeWalletTitle => 'वॉलेट और स्टोर';

  @override
  String get tutorialHomeWalletDesc =>
      'अपना कॉइन बैलेंस देखें और स्टोर से नए कॉइन खरीदें।';

  @override
  String get tutorialHomeNotificationsTitle => 'सूचनाएं';

  @override
  String get tutorialHomeNotificationsDesc =>
      'अपनी कहानियों और नए फ़ॉलोअर्स के बारे में सूचनाएं प्राप्त करें।';

  @override
  String get tutorialHomeChatTitle => 'संदेश';

  @override
  String get tutorialHomeChatDesc =>
      'अन्य लेखकों और पाठकों के साथ संदेश भेजें।';

  @override
  String get tutorialHomeForumTitle => 'फ़ोरम और चर्चा';

  @override
  String get tutorialHomeForumDesc =>
      'समुदाय के साथ बातचीत करने के लिए यहाँ उपयोग करें।';

  @override
  String get tutorialHomeWriteTitle => 'कहानी लिखें';

  @override
  String get tutorialHomeWriteDesc =>
      'अपनी कहानी बनाने के लिए इस बटन पर क्लिक करें।';

  @override
  String get tutorialHomeProfileTitle => 'मेरी प्रोफ़ाइल';

  @override
  String get tutorialHomeProfileDesc =>
      'अपनी कहानियों और प्रोफ़ाइल सेटिंग्स को यहाँ प्रबंधित करें।';

  @override
  String get tutorialHomeMatchTitle => 'लेखक मैच';

  @override
  String get tutorialHomeMatchDesc =>
      'नए लेखकों को खोजने के लिए इस बटन का उपयोग करें।';

  @override
  String get tutorialChatNewMsgTitle => 'नया संदेश';

  @override
  String get tutorialChatNewMsgDesc => 'यहाँ से एक नई चैट शुरू करें।';

  @override
  String get tutorialChatSearchTitle => 'खोज';

  @override
  String get tutorialChatSearchDesc => 'अपनी चैट में खोजें।';

  @override
  String get tutorialProfileEditTitle => 'प्रोफ़ाइल संपादित करें';

  @override
  String get tutorialProfileEditDesc => 'अपना बायो, नाम और फ़ोटो अपडेट करें।';

  @override
  String get tutorialProfileSettingsTitle => 'सेटिंग्स';

  @override
  String get tutorialProfileSettingsDesc =>
      'ऐप की पसंद, गोपनीयता और थीम प्रबंधित करें।';

  @override
  String get tutorialSearchTitle => 'व्यापक खोज';

  @override
  String get tutorialSearchDesc => 'नाम, लेखक या कीवर्ड द्वारा खोजें।';

  @override
  String get tutorialSearchCategoriesTitle => 'श्रेणियां';

  @override
  String get tutorialSearchCategoriesDesc =>
      'पसंदीदा शैलियों का चयन करके कहानियों को फ़िल्टर करें।';

  @override
  String get tutorialDiscussionTitle => 'चर्चा के विषय';

  @override
  String get tutorialDiscussionDesc =>
      'वर्तमान चर्चाएं देखें जहाँ आप समुदाय के साथ बातचीत कर सकते हैं।';

  @override
  String get tutorialDiscussionAddTitle => 'नया विषय शुरू करें';

  @override
  String get tutorialDiscussionAddDesc =>
      'अपना चर्चा विषय शुरू करने के लिए इस बटन का उपयोग करें।';

  @override
  String get tutorialCoinPackagesTitle => 'कॉइन पैकेज';

  @override
  String get tutorialCoinPackagesDesc =>
      'लेखकों का समर्थन करने के लिए कॉइन प्राप्त करें।';

  @override
  String get tutorialCoinFreeTitle => 'मुफ़्त कॉइन';

  @override
  String get tutorialCoinFreeDesc => 'विज्ञापन देखकर मुफ़्त कॉइन कमाएं।';

  @override
  String get tutorialLeaderboardFiltersTitle => 'रैंक फ़िल्टर';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'साप्ताहिक, मासिक या सर्वकालिक सर्वश्रेष्ठ देखें।';

  @override
  String get tutorialLeaderboardListTitle => 'पोडियम';

  @override
  String get tutorialLeaderboardListDesc =>
      'ऐप के सबसे लोकप्रिय लेखकों की खोज करें।';

  @override
  String get tutorialCreateStoryCoverTitle => 'कहानी कवर';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'पाठकों को प्रभावित करने के लिए कवर फोटो अपलोड करें।';

  @override
  String get tutorialCreateStoryDetailsTitle => 'कहानी विवरण';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'शीर्षक, सारांश और शैलियाँ सेट करें।';

  @override
  String get tutorialWriteStatsTitle => 'लेखक आँकड़े';

  @override
  String get tutorialWriteStatsDesc =>
      'अपनी कहानियों के पठन, लाइक और फ़ॉलोअर्स ट्रैक करें।';

  @override
  String get tutorialWriteCreateTitle => 'नई कहानी बनाएं';

  @override
  String get tutorialWriteCreateDesc =>
      'नई कहानी लिखना शुरू करने के लिए बटन का उपयोग करें।';

  @override
  String get tutorialReadingSettingsTitle => 'Lectura Settings';

  @override
  String get tutorialReadingSettingsDesc =>
      'फ़ॉन्ट और रंग को अपनी पसंद के अनुसार समायोजित करें।';

  @override
  String get tutorialReadingTtsTitle => 'वॉइस रीडिंग';

  @override
  String get tutorialReadingTtsDesc =>
      'कहानी सुनना चाहते हैं? वॉइस रीडिंग शुरू करें।';

  @override
  String get tutorialReadingLikeTitle => 'फ़ीडबैक';

  @override
  String get tutorialReadingLikeDesc =>
      'लेखक का समर्थन करने के लिए कहानी को लाइक करें।';

  @override
  String get tutorialMatchCardTitle => 'लेखक कार्ड';

  @override
  String get tutorialMatchCardDesc =>
      'लेखक प्रोफ़ाइल और लोकप्रिय कहानियाँ यहाँ देखें।';

  @override
  String get tutorialMatchLikeTitle => 'लाइक';

  @override
  String get tutorialMatchLikeDesc =>
      'लेखक को लाइक करने के लिए राइट स्वाइप करें।';

  @override
  String get tutorialMatchDislikeTitle => 'छोड़ें';

  @override
  String get tutorialMatchDislikeDesc => 'रुचि नहीं है? लेफ्ट स्वाइप करें।';

  @override
  String get tutorialMatchSuperLikeTitle => 'सुपर लाइक';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'सुपर लाइक के साथ ध्यान आकर्षित करें!';

  @override
  String get tutorialSkip => 'छोड़ें';

  @override
  String get tutorialContinueReadingTitle => 'पढ़ना जारी रखें';

  @override
  String get tutorialContinueReadingDesc =>
      'जहाँ आपने छोड़ा था, वहीं से शुरू करें।';

  @override
  String get tutorialStoryCardsTitle => 'कहानी कार्ड';

  @override
  String get tutorialStoryCardsDesc => 'पढ़ने के लिए टैप करें।';

  @override
  String get tutorialLibraryTitle => 'लाइब्रेरी';

  @override
  String get tutorialLibraryDesc => 'अपनी सहेजी गई कहानियों तक पहुँचें।';

  @override
  String get tutorialMenuSettingsTitle => 'मेनू';

  @override
  String get tutorialMenuSettingsDesc => 'सेटिंग्स और थीम यहाँ खोजें।';

  @override
  String get tutorialWelcomeTitle => 'Codex में आपका स्वागत है!';

  @override
  String get tutorialWelcomeDesc => 'आइए हम आपको ऐप से परिचित कराते हैं।';

  @override
  String get totalLabel => 'कुल';

  @override
  String get reactionsLabel => 'प्रतिक्रियाएं';

  @override
  String get voiceNotesLabel => 'वॉइस नोट्स';

  @override
  String get recordLabel => 'रिकॉर्ड';

  @override
  String get noVoiceNotes => 'अभी कोई वॉइस नोट नहीं है';

  @override
  String get firstVoiceNotePrompt => 'पहला वॉइस नोट छोड़ें!';

  @override
  String get microphonePermissionRequired => 'माइक्रोफ़ोन अनुमति आवश्यक';

  @override
  String get saveVoiceNote => 'वॉइस नोट सहेजें';

  @override
  String paragraphRecordingLabel(int index) {
    return 'पैराग्राफ $index के लिए रिकॉर्डिंग';
  }

  @override
  String maxRecordingTime(String time) {
    return 'अधिकतम $time';
  }

  @override
  String get startRecordingPrompt => 'रिकॉर्डिंग शुरू करने के लिए टैप करें';

  @override
  String get voiceNoteUploadError => 'वॉइस नोट अपलोड विफल';

  @override
  String get report => 'रिपोर्ट';

  @override
  String get podcastStudio => 'पॉडकास्ट स्टूडियो';

  @override
  String get soundEffects => 'ध्वनि प्रभाव';

  @override
  String get startNarrationPrompt => 'कथन शुरू करने के लिए टैप करें';

  @override
  String get narrationUploading => 'अपलोड हो रहा है...';

  @override
  String get narrationUploadSuccess => 'सफलतापूर्वक अपलोड!';

  @override
  String get narrationUploadError => 'अपलोड विफल';

  @override
  String get selectNarration => 'कथन चुनें';

  @override
  String narratorLabel(String name) {
    return 'कथाकार: $name';
  }

  @override
  String get noNarrations => 'अभी कुछ नहीं है';

  @override
  String get firstNarrationPrompt => 'पहली ऑडियोबुक रिकॉर्ड करें!';

  @override
  String get pendingNarrationsEmpty => 'कोई लंबित कथन नहीं';

  @override
  String get approve => 'अनुमोदित करें';

  @override
  String get nowPlaying => 'अभी चल रहा है';

  @override
  String get sleepTimer => 'स्लीप टाइमर';

  @override
  String minutesLabel(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get endOfChapter => 'अध्याय के अंत में';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes मिनट बाद रुक जाएगा';
  }

  @override
  String get newAudioChapter => 'नया ऑडियो अध्याय';

  @override
  String get editAudioChapter => 'अध्याय संपादित करें';

  @override
  String get recordingStatusLabel => 'रिकॉर्डिंग हो रही है...';

  @override
  String get recordingCompleteLabel => 'रिकॉर्डिंग पूर्ण';

  @override
  String get rerecordLabel => 'पुनः रिकॉर्ड करें';

  @override
  String get readyToRecordLabel => 'रिकॉर्ड के लिए तैयार';

  @override
  String get startRecordingActionLabel =>
      'रिकॉर्डिंग शुरू करने के लिए टैप करें';

  @override
  String get storyFormat => 'कहानी प्रारूप';

  @override
  String get writtenStory => 'लिखित कहानी';

  @override
  String get writeText => 'पाठ के रूप में लिखें';

  @override
  String get audioStory => 'ऑडियो कहानी';

  @override
  String get recordAudio => 'ऑडियो रिकॉर्ड करें';

  @override
  String get audioStoryInfo =>
      'ऑडियो कहानी मोड में, आप प्रत्येक अध्याय के लिए अपनी आवाज़ रिकॉर्ड कर सकते हैं।';

  @override
  String get effectRain => 'बारिश';

  @override
  String get effectThunder => 'गरज';

  @override
  String get effectWind => 'हवा';

  @override
  String get effectFire => 'आग';

  @override
  String get effectOcean => 'समुद्र की लहरें';

  @override
  String get effectBirds => 'पक्षी';

  @override
  String get effectFootsteps => 'कदम';

  @override
  String get effectDoor => 'दरवाजा';

  @override
  String get effectKnock => 'दस्तक';

  @override
  String get effectGlass => 'कांच';

  @override
  String get effectSuspense => 'सस्पेंस';

  @override
  String get effectRomantic => 'रोमांटिक';

  @override
  String get effectHappy => 'खुश';

  @override
  String get effectSad => 'उदास';

  @override
  String get effectHorror => 'डरावना';

  @override
  String get effectCrowd => 'भीड़';

  @override
  String get effectCity => 'शहर';

  @override
  String get effectForest => 'जंगल';

  @override
  String get anonymousLabel => 'अनाम';

  @override
  String get categoryNature => 'प्रकृति';

  @override
  String get categoryAction => 'एक्शन';

  @override
  String get categoryMusic => 'संगीत';

  @override
  String get categoryAmbience => 'माहौल';

  @override
  String get pleaseEnterChapterTitle => 'अध्याय का शीर्षक दर्ज करें';

  @override
  String get pleaseRecordAudio => 'कृपया ऑडियो रिकॉर्ड करें';

  @override
  String get paragraph => 'पैराग्राफ';

  @override
  String get noPendingNarrations => 'कोई लंबित रिकॉर्डिंग नहीं';

  @override
  String effectsCount(int count) {
    return '$count प्रभाव';
  }

  @override
  String get studioGain => 'गेन';

  @override
  String get studioReverb => 'रिवर्ब';

  @override
  String get studioNoiseReduction => 'शोर कम करना';

  @override
  String get micSettings => 'माइक सेटिंग्स';

  @override
  String get waveform => 'वेवफॉर्म';

  @override
  String get fromYourVoice => 'आपकी आवाज़ से';

  @override
  String get listenNow => 'अभी सुनें';

  @override
  String get minutes => 'मिनट';

  @override
  String get effectPiano => 'पियानो';

  @override
  String get speed => 'गति';

  @override
  String get likeVerb => 'लाइक';

  @override
  String get studioRecording => 'रिकॉर्डिंग';

  @override
  String get studioPaused => 'रुका हुआ';

  @override
  String get studioResume => 'जारी रखें';

  @override
  String get studioStop => 'रोकें';

  @override
  String get studioTrimStart => 'शुरुआत ट्रिम करें';

  @override
  String get studioTrimEnd => 'अंत ट्रिम करें';

  @override
  String get studioDeleteSegment => 'खंड हटाएं';

  @override
  String get studioNoiseRemoval => 'शोर हटाना';

  @override
  String get studioAudioCleaning => 'ऑडियो सफाई';

  @override
  String get studioEffectsLibrary => 'प्रभाव लाइब्रेरी';

  @override
  String get authorNote => 'लेखक का नोट';

  @override
  String get listenAuthorNote => 'लेखक का नोट सुनें';

  @override
  String get addToCollection => 'संग्रह में जोड़ें';

  @override
  String get createCollection => 'संग्रह बनाएं';

  @override
  String get collectionName => 'संग्रह का नाम';

  @override
  String get myCollections => 'मेरे संग्रह';

  @override
  String get readyToRecord => 'रिकॉर्ड के लिए तैयार';

  @override
  String get script => 'स्क्रिप्ट';

  @override
  String get autoScroll => 'ऑटो स्क्रॉल';

  @override
  String get discardRecordingTitle => 'रिकॉर्डिंग हटाएं';

  @override
  String get discardRecordingDesc => 'रिकॉर्डिंग हटाने का विवरण';

  @override
  String get uploadSuccess => 'अपलोड सफल';

  @override
  String uploadFailed(String error) {
    return 'अपलोड विफल';
  }

  @override
  String get narrationPublishedTitle => 'कथन प्रकाशित';

  @override
  String get narrationPublishedDesc => 'कथन प्रकाशन विवरण';

  @override
  String get micPermissionRequired => 'माइक अनुमति आवश्यक';

  @override
  String get giftLabel => 'उपहार लेबल';

  @override
  String get bookmark => 'बुकमार्क';

  @override
  String get bookmarkAdded => 'बुकमार्क जोड़ा गया';

  @override
  String get bookmarkRemoved => 'बुकमार्क हटाया गया';

  @override
  String get selectGift => 'उपहार चुनें';

  @override
  String giftSent(String name) {
    return 'उपहार भेजा गया!';
  }

  @override
  String get premiumListening => 'प्रीमियम सुनना';

  @override
  String get noCollectionsYet => 'अभी कोई संग्रह नहीं है।';

  @override
  String get createFirstCollection => 'अपना पहला संग्रह बनाएं!';

  @override
  String storiesCount(int count) {
    return '$count कहानियाँ';
  }

  @override
  String get addedToCollection => 'संग्रह में जोड़ा गया';

  @override
  String get removedFromCollection => 'संग्रह से हटाया गया';

  @override
  String get reviewRecording => 'रिकॉर्डिंग की समीक्षा करें';

  @override
  String get rerecord => 'पुनः रिकॉर्ड करें';

  @override
  String get exitRecordingTitle => 'रिकॉर्डिंग से बाहर निकलें';

  @override
  String get exitRecordingMessage => 'रिकॉर्डिंग से बाहर निकलने का संदेश';

  @override
  String get effectAdded => 'प्रभाव जोड़ा गया';

  @override
  String get cutRegions => 'कटे हुए क्षेत्र';

  @override
  String get recording => 'रिकॉर्डिंग';

  @override
  String get ready => 'तैयार';

  @override
  String get voiceNote => 'वॉइस नोट';

  @override
  String get ecoCancellation => 'इको कैंसलेशन';

  @override
  String get audioCompression => 'ऑडियो कम्प्रेशन';

  @override
  String get scriptReading => 'पढ़ना';

  @override
  String get scriptWriting => 'लिखना';

  @override
  String get scriptWritingHint => 'स्क्रिप्ट लेखन संकेत';

  @override
  String get enterScriptHint => 'स्क्रिप्ट संकेत दर्ज करें';

  @override
  String get audioEditor => 'ऑडियो संपादक';

  @override
  String get trimAudio => 'ऑडियो ट्रिम करें';

  @override
  String get audioEffects => 'ऑडियो प्रभाव';

  @override
  String get fadeEffects => 'फ़ेड प्रभाव';

  @override
  String get backgroundMusic => 'पृष्ठभूमि संगीत';

  @override
  String get noiseReduction => 'शोर कम करना';

  @override
  String get bassBoost => 'बास बूस्ट';

  @override
  String get reverb => 'रिवर्ब';

  @override
  String get duration => 'अवधि';

  @override
  String get applyChanges => 'परिवर्तन लागू करें';

  @override
  String get bgMusicRain => 'बारिश';

  @override
  String get bgMusicForest => 'जंगल';

  @override
  String get bgMusicPiano => 'पियानो';

  @override
  String get bgMusicLofi => 'लोफी';

  @override
  String get bgMusicOcean => 'समुद्र';

  @override
  String get bgMusicCafe => 'कैफे';

  @override
  String get equalizer => 'इक्वलाइज़र';

  @override
  String get bass => 'बास';

  @override
  String get treble => 'ट्रेबल';

  @override
  String get reset => 'रीसेट';

  @override
  String get addBookmark => 'बुकमार्क जोड़ें';

  @override
  String get bookmarks => 'बुकमार्क';

  @override
  String get noBookmarks => 'अभी कोई बुकमार्क नहीं है।';

  @override
  String get downloadForOffline => 'ऑफ़लाइन के लिए डाउनलोड करें';

  @override
  String get downloading => 'डाउनलोड हो रहा है...';

  @override
  String get deleteDownload => 'डाउनलोड हटाएं';

  @override
  String get deleteDownloadConfirm => 'डाउनलोड हटाने की पुष्टि';

  @override
  String get shareAtTime => 'समय पर साझा करें';

  @override
  String get searchWord => 'शब्द खोजें';

  @override
  String get chapterTitle => 'अध्याय का शीर्षक';

  @override
  String get apply => 'लागू करें';

  @override
  String get maxDistance => 'अधिकतम दूरी';

  @override
  String get defaultUserName => 'उपयोगकर्ता';

  @override
  String get insufficientCoinsForSuperLike =>
      'सुपर लाइक के लिए पर्याप्त कॉइन नहीं हैं!';

  @override
  String get km => 'किमी';

  @override
  String get storyNotFound => 'कहानी नहीं मिली';

  @override
  String get continueListening => 'सुनना जारी रखें';

  @override
  String get continueReadingPrefix => 'जहाँ छोड़ा था: ';

  @override
  String get startListening => 'सुनना शुरू करें';

  @override
  String get minutesAbbr => 'मिनट';

  @override
  String get audioNote => 'ऑडियो नोट';

  @override
  String get commentAction => 'टिप्पणी';

  @override
  String get commentNotificationTitle => 'आपकी कहानी पर नई टिप्पणी! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username ने एक कोट पर टिप्पणी की: \"$comment\"';
  }

  @override
  String get tokenError => 'टोकन जानकारी अनुपलब्ध।';

  @override
  String get socialLikeNotifTitle => 'नया लाइक';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name ने आपकी पोस्ट पसंद की: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'नया उत्तर';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name ने आपकी पोस्ट पर उत्तर दिया: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'कोट किया गया';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name ने आपकी पोस्ट को कोट किया: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'रीपोस्ट किया गया';

  @override
  String socialRepostNotifBody(String name) {
    return '$name ने आपकी पोस्ट रीपोस्ट की।';
  }

  @override
  String get codexCoinRateTR => '1 Codex कॉइन = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex कॉइन = 0.20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEX कॉइन';
  }

  @override
  String get adminPanelSubtitle => 'सिस्टम प्रबंधन और आँकड़े';

  @override
  String get loginRequired => 'कृपया लॉगिन करें';

  @override
  String get noDrafts => 'कोई ड्राफ्ट नहीं मिला.';

  @override
  String get defaultShareText => 'Codex कहानियों से एक कोट...';

  @override
  String get requiredField => 'यह फ़ील्ड आवश्यक है';

  @override
  String get passwordMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get other => 'अन्य';

  @override
  String get postUpdated => 'पोस्ट अपडेट की गई!';

  @override
  String get commentDeleted => 'टिप्पणी हटा दी गई!';

  @override
  String get editComment => 'टिप्पणी संपादित करें';

  @override
  String get commentUpdated => 'टिप्पणी अपडेट की गई!';

  @override
  String get userBlockedYou => 'इस उपयोगकर्ता ने आपको ब्लॉक किया है';

  @override
  String get unblock => 'अनब्लॉक करें';

  @override
  String get premiumSubscription => 'Codex प्रीमियम';

  @override
  String get premiumActive => 'सक्रिय';

  @override
  String get premiumFeatureNoAds => 'विज्ञापन-मुक्त अनुभव';

  @override
  String get premiumFeatureMonthlyCoins => 'हर महीने 45 Codex कॉइन';

  @override
  String get premiumFeatureBadge => 'विशेष प्रीमियम बैज';

  @override
  String premiumExpiryDate(String date) {
    return 'समाप्ति: $date';
  }

  @override
  String get purchaseButton => 'खरीदें';

  @override
  String get restorePurchases => 'खरीद बहाल करें';

  @override
  String get coinPackageSubtitle => 'Codex कॉइन पैकेज';

  @override
  String get premiumActivated => 'प्रीमियम सदस्यता सक्रिय! 🎉';

  @override
  String get giftReceivedTitle => 'उपहार मिला! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName ने आपको \'$storyTitle\' के लिए $amount कॉइन भेजे हैं!';
  }

  @override
  String get giftSentTitle => 'उपहार भेजा गया ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'आपने लेखक $authorName को $amount कॉइन उपहार में दिए।';
  }

  @override
  String get premiumActiveTitle => 'प्रीमियम सक्रिय! 🌟';

  @override
  String get premiumActiveBody =>
      'आपकी Codex प्रीमियम सदस्यता शुरू हो गई है। धन्यवाद!';

  @override
  String get coinsLoadedTitle => 'कॉइन लोड हुए 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount कॉइन आपके खाते में जोड़ दिए गए हैं।';
  }

  @override
  String get editorsChoiceDesc => 'अवश्य पढ़ें, निश्चित रूप से देखें';

  @override
  String get channels => 'चैनल';

  @override
  String get createChannel => 'चैनल बनाएं';

  @override
  String get channelDesc => 'विवरण';

  @override
  String get channelNameHint => 'उदा: पुस्तक क्लब';

  @override
  String get joinChannel => 'चैनल में शामिल हों';

  @override
  String get channelMembers => 'सदस्य';

  @override
  String get noChannels => 'अभी कोई चैनल नहीं है। एक बनाएं!';

  @override
  String get createChannelTitle => 'चैनल बनाएं';

  @override
  String get noPinnedMessages => 'अभी कोई पिन किया हुआ संदेश नहीं है';

  @override
  String pinnedBy(String senderName) {
    return '$senderName द्वारा पिन किया गया';
  }

  @override
  String slowModeActive(int seconds) {
    return 'स्लो मोड सक्रिय। कृपया ${seconds}s प्रतीक्षा करें।';
  }

  @override
  String get uploadingMedia => 'मीडिया अपलोड हो रहा है...';

  @override
  String get shareImage => 'छवि साझा करें';

  @override
  String get shareVideo => 'वीडियो साझा करें';

  @override
  String get camera => 'कैमरा';

  @override
  String get moderationSettings => 'मॉडरेशन सेटिंग्स';

  @override
  String get slowMode => 'स्लो मोड';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'संदेशों के बीच ${seconds}s प्रतीक्षा समय';
  }

  @override
  String get selectDuration => 'अवधि चुनें';

  @override
  String userMutedFor(String duration) {
    return 'उपयोगकर्ता को $duration के लिए म्यूट किया गया';
  }

  @override
  String get myProfile => 'मेरी प्रोफ़ाइल';

  @override
  String get promoteToAdmin => 'एडमिन बनाएं';

  @override
  String get demoteAdmin => 'एडमिन पद से हटाएं';

  @override
  String get muteUser => 'म्यूट करें';

  @override
  String get kick => 'किक करें';

  @override
  String get ban => 'बैन करें';

  @override
  String get unpinMessage => 'अनपिन करें';

  @override
  String get pinMessage => 'संदेश पिन करें';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName कमरे में आपका स्वागत है!';
  }

  @override
  String get startConversation => 'बातचीत शुरू करें।';

  @override
  String get typeToSearch => 'खोजने के लिए लिखें';

  @override
  String noResultsFor(String query) {
    return '\"$query\" के लिए कोई परिणाम नहीं';
  }

  @override
  String get changePassword => 'पासवर्ड बदलें';

  @override
  String get oldPassword => 'पुराना पासवर्ड';

  @override
  String get newPassword => 'नया पासवर्ड';

  @override
  String get passwordRequired => 'पासवर्ड आवश्यक है';

  @override
  String get incorrectPassword => 'गलत पासवर्ड';

  @override
  String get passwordUpdated => 'पासवर्ड सफलतापूर्वक अपडेट किया गया';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName के लिए पासवर्ड दर्ज करें';
  }

  @override
  String get textChannels => 'टेक्स्ट चैनल';

  @override
  String get createTextChannel => 'टेक्स्ट चैनल बनाएं';

  @override
  String get textChannel => 'टेक्स्ट चैनल';

  @override
  String get lockedChannel => 'लॉक चैनल (एन्क्रिप्टेड)';

  @override
  String get editChannel => 'चैनल संपादित करें';

  @override
  String get channelDescription => 'चैनल विवरण';

  @override
  String get members => 'सदस्य';

  @override
  String get online => 'ऑनलाइन';

  @override
  String get offline => 'ऑफ़लाइन';

  @override
  String get owner => 'स्वामी';

  @override
  String get admin => 'एडमिन';

  @override
  String slowModeDesc(int seconds) {
    return 'सदस्य हर $seconds सेकंड में संदेश भेज सकते हैं।';
  }

  @override
  String get channelCreated => 'चैनल सफलतापूर्वक बनाया गया';

  @override
  String get channelDeleted => 'चैनल हटा दिया गया';

  @override
  String get deleteChannelConfirm =>
      'क्या आप सुनिश्चित हैं कि आप इस चैनल को हटाना चाहते हैं?';

  @override
  String get leaveChannelConfirm => 'क्या आप इस चैनल को छोड़ना चाहते हैं?';

  @override
  String get messagePinned => 'संदेश पिन किया गया';

  @override
  String get messageUnpinned => 'संदेश अनपिन किया गया';

  @override
  String get searchChannels => 'चैनल खोजें';

  @override
  String get searchMembers => 'सदस्य खोजें';

  @override
  String get noMembers => 'कोई सदस्य नहीं मिला';

  @override
  String get gallery => 'गैलरी';

  @override
  String get copyText => 'टेक्स्ट कॉपी करें';

  @override
  String get readingListCreated => 'पढ़ने की सूची बनाई गई';

  @override
  String get readingListDeleted => 'पढ़ने की सूची हटा दी गई';

  @override
  String get addToReadingList => 'पढ़ने की सूची में जोड़ें';

  @override
  String get createReadingList => 'पढ़ने की सूची बनाएं';

  @override
  String get publicList => 'सार्वजनिक';

  @override
  String get privateList => 'निजी सूची';

  @override
  String get emptyReadingList => 'यह पढ़ने की सूची खाली है';

  @override
  String get join => 'शामिल हों';

  @override
  String get required => 'आवश्यक';

  @override
  String get closeSearch => 'खोज बंद करें';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Codex पर \'$listName\' पढ़ने की सूची देखें! इसमें $count बेहतरीन कहानियाँ हैं।';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'मेरी Codex पठन सूची: $listName';
  }

  @override
  String get noReadingListsCreated => 'आपने अभी तक कोई सूची नहीं बनाई है।';

  @override
  String get noPublicReadingLists =>
      'इस उपयोगकर्ता के लिए कोई सार्वजनिक सूची नहीं है।';

  @override
  String get untitledCollection => 'बिना शीर्षक वाला संग्रह';

  @override
  String get shareList => 'सूची साझा करें';

  @override
  String get addMembers => 'सदस्य जोड़ें';

  @override
  String get broadcastChannel => 'ब्रॉडकास्ट चैनल';

  @override
  String get broadcastRoom => 'ब्रॉडकास्ट रूम';

  @override
  String get onlyAdminsCanPostInRoom => 'इस कमरे में केवल एडमिन पोस्ट कर सकते।';

  @override
  String get roomCapacity => 'कमरे की क्षमता';

  @override
  String get unlimited => 'असीमित';

  @override
  String usersCount(int count) {
    return '$count उपयोगकर्ता';
  }

  @override
  String get roomFull => 'कमरा भरा हुआ है';

  @override
  String get joinRoom => 'कमरे में शामिल हों';

  @override
  String chapterAge(String age) {
    return 'अध्याय $age';
  }

  @override
  String get synopsis => 'सारांश';

  @override
  String get nextBook => 'अगली पुस्तक';

  @override
  String get currentlyReading => 'अभी पढ़ रहे हैं';

  @override
  String get editorsChoiceAction => 'संपादक की पसंद';

  @override
  String matchScore(int score) {
    return '%$score मैच';
  }

  @override
  String get nearby => 'निकटतम';

  @override
  String get editMatchProfile => 'मैच प्रोफ़ाइल संपादित करें';

  @override
  String get photosMax5 => 'फ़ोटो (अधिकतम 5)';

  @override
  String get booksReadCount => 'पढ़ी गई पुस्तकें';

  @override
  String get favoriteBook => 'पसंदीदा पुस्तक';

  @override
  String get top10Books => 'टॉप 10 पुस्तकें';

  @override
  String get bookLabel => 'पुस्तक';

  @override
  String get favGenresMax5 => 'पसंदीदा श्रेणियां (अधिकतम 5)';

  @override
  String get max5GenresError => 'आप अधिकतम 5 श्रेणियां चुन सकते हैं';

  @override
  String get matchBio => 'मैच बायो';

  @override
  String get matchBioHint =>
      'आप यहाँ जो लिखेंगे वह आपके मैच कार्ड पर दिखाई देगा...';

  @override
  String get uploadAtLeastOnePhoto => 'आपको कम से कम 1 फ़ोटो अपलोड करनी होगी';

  @override
  String get profileSavedSuccess => 'प्रोफ़ाइल सफलतापूर्वक सहेजी गई';

  @override
  String get favoriteBooks => 'पसंदीदा पुस्तकें';

  @override
  String get removeAdsDescription =>
      'विज्ञापन हटाने के लिए प्रीमियम प्राप्त करें!';

  @override
  String get premiumCTA => 'इसे देखें';

  @override
  String get reasonSameFavBook => 'वही पसंदीदा पुस्तक! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'सामान्य पुस्तकें: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'सामान्य श्रेणियां: $genres';
  }

  @override
  String get reasonReadingSameBook => 'वही पुस्तक पढ़ रहे हैं 📖';

  @override
  String get reasonNewDiscovery => 'किसी नए को खोजें 👋';

  @override
  String matchScoreCommon(String common) {
    return 'सामान्य: $common';
  }

  @override
  String get initialMatchMessage => 'मैच हुआ! नमस्ते कहें 👋';

  @override
  String get legalDisclosureTitle => 'कानूनी जानकारी और अस्वीकरण';

  @override
  String get legalHeaderWarning =>
      'कोडेक्स प्लेटफ़ॉर्म का उपयोग करने से पहले कृपया इस कानूनी जानकारी को ध्यान से पढ़ें। मंच पर मुद्रीकरण, उपहार देने, खरीदारी और सदस्यता गतिविधियों में शामिल होने से पहले सुनिश्चित करें कि आप अपने सभी अधिकारों और जिम्मेदारियों को समझते हैं।';

  @override
  String get legalTableOfContents => 'विषयसूची';

  @override
  String get legalEarningMechTitle => 'कमाई का तंत्र';

  @override
  String get legalEarningMechContent =>
      '1. लेखकों के लिए कमाई का मॉडल\n\nकोडेक्स प्लेटफ़ॉर्म पर एक लेखक के रूप में, आप निम्नलिखित तरीकों से राजस्व कमा सकते हैं:\n\n• लॉक किए गए अध्याय: आप अपनी कहानी के कुछ अध्यायों को प्रीमियम सामग्री के रूप में चिह्नित कर सकते हैं। पाठक इन अध्यायों को पढ़ने के लिए सिक्कों का भुगतान करते हैं।\n\n• युक्तियाँ/उपहार: यदि पाठक आपकी कहानी का आनंद लेते हैं तो वे आपको सीधे सिक्के भेज सकते हैं।\n\n• सदस्यता राजस्व: कोडेक्स सब्सक्राइबर लेखक विशेष लाभ का आनंद लेते हैं और राजस्व का एक बड़ा हिस्सा प्राप्त करते हैं।\n\n2. महत्वपूर्ण सूचना\n\n• आपकी कमाई की गणना प्लेटफ़ॉर्म कमीशन में कटौती के बाद की जाती है।\n• न्यूनतम निकासी राशि (सेटिंग्स अनुभाग जांचें) है।\n• भुगतान अनुरोध 7-14 व्यावसायिक दिनों के भीतर संसाधित किए जाते हैं।\n• प्लेटफ़ॉर्म प्रबंधन अनुमोदन की आवश्यकता हो सकती है.\n\n3. कानूनी जिम्मेदारी\n\n• आप अपनी अर्जित आय के लिए जिम्मेदार हैं।\n• आपको अपने कर दायित्वों को पूरा करना होगा।\n• कोडेक्स केवल एक मध्यस्थ मंच के रूप में कार्य करता है।';

  @override
  String get legalGiftSystemTitle => 'उपहार और टिपिंग प्रणाली';

  @override
  String get legalGiftSystemContent =>
      '1. उपहार प्रणाली कैसे काम करती है\n\nपाठक सिक्के भेजकर अपने पसंदीदा लेखकों का समर्थन कर सकते हैं:\n\n• न्यूनतम 1 सिक्का भेजा जा सकता है।\n• उपहार की कोई अधिकतम सीमा नहीं है।\n• भेजे गए उपहार वापसी योग्य नहीं हैं।\n\n2. लेखकों के लिए\n\n• आपको मिलने वाले उपहारों से 30% प्लेटफ़ॉर्म कमीशन काटा जाता है।\n• शेष राशि आपके वॉलेट में जमा कर दी जाती है।\n• आप अपने वॉलेट से निकासी शुरू कर सकते हैं।\n\n3. पाठकों के लिए\n\n• उपहार भेजने के बाद सिक्का रिफंड नहीं किया जा सकता।\n• यदि आप गलत व्यक्ति को उपहार भेजते हैं, तो प्लेटफ़ॉर्म ज़िम्मेदार नहीं है।\n• उपहार लेनदेन तुरंत संसाधित होते हैं।\n\n4. मंच की जिम्मेदारी\n\n• कोडेक्स उपयोगकर्ताओं के बीच उपहार लेनदेन में केवल मध्यस्थ के रूप में कार्य करता है।\n• यदि उपहार भेजने के बाद कोई तकनीकी त्रुटि होती है तो सहायता टीम से संपर्क करें।\n• प्लेटफ़ॉर्म किसी भी परिस्थिति में उपहार वापसी की गारंटी नहीं देता है।';

  @override
  String get legalLockedContentTitle => 'लॉक की गई सामग्री और खरीद नीति';

  @override
  String get legalLockedContentContent =>
      '1. लॉक्ड सामग्री क्या है?\n\nलेखक अपनी कहानियों के कुछ अध्यायों को \'कोडेक्स ओरिजिनल\' के रूप में चिह्नित कर सकते हैं। ये अध्याय:\n\n• पाठकों को अनलॉक करने के लिए सिक्कों का भुगतान करना आवश्यक है।\n• आमतौर पर प्रति अध्याय 5 सिक्के खर्च होते हैं (लेखक समायोजित कर सकता है)।\n• अनलॉक होने के बाद स्थायी रूप से पहुंच योग्य हैं।\n\n2. खरीद नियम\n\n• लॉक किए गए अध्यायों को खरीद के बाद वापस नहीं किया जा सकता।\n• आपके पास सामग्री तक असीमित पहुंच है।\n• यदि आप तकनीकी समस्याओं का अनुभव करते हैं तो सहायता टीम से संपर्क करें।\n\n3. सिक्के का उपयोग\n\n• खरीद लेनदेन तुरंत आपके कॉइन बैलेंस से काट लिया जाता है।\n• अपर्याप्त शेष होने पर लेनदेन पूरा नहीं होगा।\n• सिक्के खरीदने के लिए आप स्टोर अनुभाग का उपयोग कर सकते हैं।\n\n4. सामग्री की गुणवत्ता और जिम्मेदारी\n\n• कोडेक्स लेखकों द्वारा उत्पादित सामग्री की गुणवत्ता के लिए जिम्मेदार नहीं है।\n• आप सामग्री संबंधी शिकायतों की रिपोर्ट सहायता टीम को कर सकते हैं।\n• प्लेटफ़ॉर्म अनुचित सामग्री को हटाने का अधिकार सुरक्षित रखता है।';

  @override
  String get legalSubscriptionTitle => 'सदस्यता और सिक्का प्रणाली';

  @override
  String get legalSubscriptionContent =>
      '1. कोडेक्स सिक्का प्रणाली\n\nकॉइन कोडेक्स प्लेटफ़ॉर्म की आभासी मुद्रा है:\n\n• असली पैसे से खरीदा गया।\n• लॉक की गई सामग्री को अनलॉक करने के लिए उपयोग किया जाता है।\n• लेखकों को टिप्स भेजने के लिए उपयोग किया जाता है।\n• सिक्के की खरीदारी गैर-वापसीयोग्य है।\n\n2. सिक्के खरीदना\n\n• Google Play Store या App Store के माध्यम से खरीदा गया।\n• मोबाइल भुगतान, क्रेडिट कार्ड, या अन्य भुगतान विधियों का उपयोग किया जा सकता है।\n• खरीदे गए सिक्के तुरंत आपके खाते में लोड कर दिए जाते हैं।\n\n3. सदस्यता प्रणाली (लेखकों के लिए)\n\nलेखक \'कोडेक्स सब्सक्राइबर लेखक\' बनने के लिए आवेदन कर सकते हैं:\n\n• प्लेटफ़ॉर्म प्रबंधन अनुमोदन आवश्यक है.\n• सब्सक्राइबर लेखकों को कम कमीशन दरों से लाभ होता है।\n• विशेष बैज और दृश्यता लाभ प्रदान करता है।\n\n4. महत्वपूर्ण चेतावनियाँ\n\n• सिक्कों को वास्तविक धन में परिवर्तित नहीं किया जा सकता (केवल लेखकों की कमाई निकाली जा सकती है)।\n• यदि आप अपना खाता हटाते हैं, तो अप्रयुक्त सिक्के वापस नहीं किए जाएंगे।\n• आपके कॉइन बैलेंस की कोई समाप्ति तिथि नहीं है।';

  @override
  String get legalCommissionTitle => 'प्लेटफ़ॉर्म कमीशन';

  @override
  String get legalCommissionContent =>
      '1. कमीशन दरें\n\nकोडेक्स प्लेटफ़ॉर्म निम्नलिखित लेनदेन से कमीशन लेता है:\n\n• लॉक चैप्टर बिक्री से: 30%\n• टिप्स/उपहार राजस्व से: 30%\n• ये दरें बदल सकती हैं (उपयोगकर्ताओं को पहले से सूचित किया जाएगा)।\n\n2. कमीशन गणना\n\nउदाहरण:\n• एक पाठक टिप के रूप में 10 सिक्के भेजता है।\n• प्लेटफ़ॉर्म कमीशन: 3 सिक्के (30%)\n• लेखक के बटुए में जमा: 7 सिक्के\n\n3. कमीशन क्यों लिया जाता है?\n\n• सर्वर लागत\n• अनुप्रयोग विकास और रखरखाव\n• भुगतान प्रसंस्करण शुल्क\n• ग्राहक सहायता और मॉडरेशन\n• सुरक्षा और डेटा सुरक्षा\n\n4. सदस्यता लाभ\n\nकोडेक्स सब्सक्राइबर लेखकों के लिए कमीशन दरें कम हैं:\n\n• मानक कमीशन: 30%\n• सब्सक्राइबर लेखक कमीशन: 20% (आवेदन के बाद निर्धारित किया जा सकता है)\n\n5. पारदर्शिता\n\n• आप अपने वॉलेट स्क्रीन से कमीशन विवरण देख सकते हैं।\n• प्रत्येक लेनदेन के लिए शुद्ध कमाई की राशि दिखाई गई है।';

  @override
  String get legalDisclaimerTitle => 'अस्वीकरण';

  @override
  String get legalDisclaimerContent =>
      '1. मंच की जिम्मेदारी\n\nकोडेक्स प्लेटफ़ॉर्म:\n\n• उपयोगकर्ताओं के बीच केवल एक मध्यस्थ मंच के रूप में कार्य करता है।\n• उपयोगकर्ताओं द्वारा उत्पादित सामग्री के लिए ज़िम्मेदार नहीं है।\n• केवल उपयोगकर्ताओं के बीच वित्तीय लेनदेन के लिए तकनीकी बुनियादी ढांचा प्रदान करता है।\n\n2. सामग्री जिम्मेदारी\n\n• लेखक घोषणा करते हैं कि उनके द्वारा उत्पादित सामग्री के कॉपीराइट उनके पास हैं।\n• कॉपीराइट-उल्लंघनकारी सामग्री के लिए कोडेक्स जिम्मेदार नहीं है।\n• रिपोर्ट की गई सामग्री की समीक्षा की जाती है और यदि आवश्यक हो तो उसे हटा दिया जाता है।\n\n3. भुगतान और वित्तीय जिम्मेदारी\n\n• प्लेटफ़ॉर्म भुगतान लेनदेन (Google Play, App Store) के लिए तृतीय-पक्ष सेवाओं का उपयोग करता है।\n• इन सेवाओं के नियम और शर्तें लागू होती हैं।\n• भुगतान लेनदेन के दौरान तकनीकी त्रुटियों के लिए कोडेक्स जिम्मेदार नहीं है (लेकिन सहायता प्रदान करता है)।\n\n4. सेवा में रुकावट\n\n• रखरखाव या आपात स्थिति के कारण प्लेटफ़ॉर्म अस्थायी रूप से सेवा से बाहर हो सकता है।\n• संभव होने पर उपयोगकर्ताओं को पहले से सूचित किया जाएगा।\n• सेवा रुकावटों के कारण होने वाले नुकसान के लिए प्लेटफ़ॉर्म ज़िम्मेदार नहीं है।\n\n5. उपयोगकर्ता जिम्मेदारियाँ\n\n• आप अपने खाते की सुरक्षा के लिए जिम्मेदार हैं।\n• अपना पासवर्ड किसी के साथ साझा न करें.\n• अनधिकृत पहुंच के मामले में तुरंत सहायता टीम से संपर्क करें।\n\n6. कानूनी चेतावनियाँ\n\n• प्लेटफ़ॉर्म का उपयोग पूरी तरह से उपयोगकर्ता के अपने जोखिम पर है।\n• कोडेक्स कोई गारंटी नहीं देता (सेवा गारंटी, कमाई की गारंटी, आदि)।\n• प्लेटफ़ॉर्म कानूनी नियमों के अनुसार परिवर्तन करने का अधिकार सुरक्षित रखता है।';

  @override
  String get legalTaxTitle => 'कर उत्तरदायित्व';

  @override
  String get legalTaxContent =>
      '1. उपयोगकर्ता कर उत्तरदायित्व\n\n⚠️ महत्वपूर्ण: कोडेक्स प्लेटफ़ॉर्म के माध्यम से अर्जित सभी आय के लिए कर की जिम्मेदारी आपकी है।\n\n• प्लेटफ़ॉर्म आपकी ओर से टैक्स रिटर्न दाखिल नहीं करता है।\n• आपको अपने स्थानीय कर कानून के अनुसार अपनी कमाई घोषित करनी होगी।\n• कोडेक्स कर परामर्श सेवाएँ प्रदान नहीं करता है।\n\n2. आय दस्तावेज़\n\n• आप अपने वॉलेट स्क्रीन से अपना लेनदेन इतिहास डाउनलोड कर सकते हैं।\n• इन दस्तावेज़ों का उपयोग आपकी कर घोषणा के लिए किया जा सकता है।\n• अधिक विस्तृत दस्तावेज़ अनुरोधों के लिए सहायता टीम से संपर्क करें।\n\n3. अंतर्राष्ट्रीय उपयोगकर्ता\n\n• आप अपने देश के कर कानूनों का अनुपालन करने के लिए बाध्य हैं।\n• कोडेक्स अंतरराष्ट्रीय कर नियमों के लिए ज़िम्मेदार नहीं है।\n• आपको उस देश के कानून के अनुसार करों का भुगतान करना पड़ सकता है जहां आप आय अर्जित करते हैं।\n\n4. कर दायित्व\n\n• जब आप एक निश्चित आय सीमा से अधिक हो जाते हैं तो आपको करदाता बनने की आवश्यकता हो सकती है।\n• हम इस मामले पर अपने स्थानीय कर कार्यालय या वित्तीय सलाहकार से परामर्श करने की सलाह देते हैं।\n\n5. प्लेटफार्म रिकॉर्ड\n\n• कानूनी रूप से आवश्यक होने पर कोडेक्स कर अधिकारियों के साथ जानकारी साझा कर सकता है।\n• आपके सभी लेनदेन रिकॉर्ड किए जाते हैं।\n• पारदर्शी और कानूनी लेन-देन की पुरजोर अनुशंसा की जाती है।\n\n6. सिफ़ारिशें\n\n• नियमित आय-व्यय का रिकॉर्ड रखें।\n• अपनी कमाई को एक अलग खाते में ट्रैक करें।\n• कर मामलों पर पेशेवर सहायता प्राप्त करें।\n• अपने कानूनी दायित्वों को समय पर पूरा करें।';

  @override
  String get legalRefundTitle => 'भुगतान वापसी की नीति';

  @override
  String get legalRefundContent =>
      '1. सामान्य धनवापसी नीति\n\n⚠️ बहुत महत्वपूर्ण: कोडेक्स प्लेटफॉर्म पर खरीदे गए सिक्के और डिजिटल सामग्री वापसी योग्य नहीं है।\n\nकारण:\n• डिजिटल सामग्री की त्वरित डिलीवरी\n• उपभोग की गई सामग्री वापस नहीं की जा सकती\n• प्लेटफ़ॉर्म परिचालन स्थिरता\n\n2. गैर-वापसीयोग्य उत्पाद\n\n• सिक्का पैकेज खरीदा\n• कहानी के खुले अध्याय\n• युक्तियाँ/उपहार भेजे गए\n• प्रीमियम सुविधाओं का उपयोग किया गया\n\n3. असाधारण मामले\n\nआप केवल निम्नलिखित स्थितियों में धनवापसी का अनुरोध कर सकते हैं:\n\n• यदि तकनीकी त्रुटि के कारण दोहरा भुगतान किया गया हो\n• यदि खरीद लेनदेन पूरा हो गया है लेकिन सामग्री वितरित नहीं हुई है\n• यदि अनधिकृत पहुंच के कारण आपके खाते से अनधिकृत लेनदेन किया गया है\n\n4. धनवापसी अनुरोध प्रक्रिया\n\nयदि आपके पास असाधारण स्थिति है:\n\n• सहायता टीम से संपर्क करें\n• लेन-देन विवरण (दिनांक, राशि, लेन-देन आईडी) प्रदान करें\n• स्क्रीनशॉट और सबूत भेजें\n• 7-14 व्यावसायिक दिनों के भीतर प्रतिक्रिया\n\n5. ऐप स्टोर/गूगल प्ले रिफंड\n\n• सिक्का खरीद के लिए धनवापसी अनुरोध संबंधित स्टोर (ऐप स्टोर या Google Play) पर किया जाना चाहिए।\n• कोडेक्स इन दुकानों की धनवापसी नीतियों के अधीन है।\n• स्टोर नीतियां भिन्न हो सकती हैं।\n\n6. हमारी चेतावनी\n\nखरीदारी करने से पहले:\n• आप जो खरीद रहे हैं उसे ध्यान से जांचें\n• सिक्के की मात्रा और कीमत सत्यापित करें\n• याद रखें कि रिफंड नहीं किया जा सकता\n• यदि आपके कोई प्रश्न हों तो पहले सहायता टीम से संपर्क करें';

  @override
  String get legalUserRightsTitle => 'उपयोगकर्ता अधिकार और डेटा गोपनीयता';

  @override
  String get legalUserRightsContent =>
      '1. केवीकेके और डेटा गोपनीयता\n\nकोडेक्स KVKK (पर्सनल डेटा प्रोटेक्शन लॉ) और जीडीपीआर (यूरोपीय जनरल डेटा प्रोटेक्शन रेगुलेशन) के तहत उपयोगकर्ता डेटा की सुरक्षा करता है।\n\n• आपका व्यक्तिगत डेटा एन्क्रिप्ट किया गया है\n• बिना अनुमति के तीसरे पक्ष के साथ साझा नहीं किया जाएगा\n• सुरक्षित सर्वर पर संग्रहीत\n\n2. उपयोगकर्ता अधिकार\n\nउपयोगकर्ताओं के रूप में आपके अधिकार:\n\n• अपने डेटा तक पहुंचने का अधिकार\n• डेटा में सुधार का अनुरोध करने का अधिकार\n• डेटा हटाने का अनुरोध करने का अधिकार (\"भूल जाने का अधिकार\")\n• डेटा पोर्टेबिलिटी का अधिकार\n• स्वचालित निर्णय लेने की प्रक्रियाओं पर आपत्ति करने का अधिकार\n\n3. डेटा संग्रह और उपयोग\n\nकोडेक्स निम्नलिखित डेटा एकत्र करता है:\n\n• खाता जानकारी (ईमेल, उपयोगकर्ता नाम)\n• प्रोफ़ाइल जानकारी (जीवनी, फोटो)\n• उपयोग डेटा (पढ़ने की आदतें, पसंद)\n• लेन-देन इतिहास (खरीदारी, कमाई)\n\nइस डेटा का उपयोग इसके लिए किया जाता है:\n• सेवा प्रावधान और सुधार\n• वैयक्तिकृत अनुशंसा प्रणाली\n• सुरक्षा और धोखाधड़ी की रोकथाम\n• कानूनी दायित्वों को पूरा करना\n\n4. कुकीज़\n\n• प्लेटफ़ॉर्म उपयोगकर्ता अनुभव को बेहतर बनाने के लिए कुकीज़ का उपयोग करता है\n• आवश्यक कुकीज़: एप्लिकेशन कार्यक्षमता के लिए आवश्यक\n• एनालिटिक्स कुकीज़: उपयोग आंकड़ों के लिए उपयोग किया जाता है\n• आप सेटिंग्स से कुकी प्राथमिकताएं प्रबंधित कर सकते हैं\n\n5. खाता हटाना\n\nआप किसी भी समय अपना खाता हटा सकते हैं:\n\n• सेटिंग्स > डिलीट अकाउंट विकल्प का उपयोग करें\n• 30 दिनों के अंदर रिकवरी संभव\n• आपका सारा डेटा 30 दिनों के बाद स्थायी रूप से हटा दिया जाता है\n• अप्रयुक्त सिक्का शेष वापस नहीं किया जाता है\n\n6. डेटा सुरक्षा\n\nकोडेक्स आपके डेटा की सुरक्षा इस प्रकार करता है:\n\n• एसएसएल/टीएलएस एन्क्रिप्शन का उपयोग करना\n• नियमित सुरक्षा ऑडिट आयोजित करना\n• अनधिकृत पहुंच की निगरानी करना और उसे रोकना\n• नियमित रूप से सुरक्षा अद्यतन लागू करना\n\n7. सहायता के लिए हमसे संपर्क करें\n\nडेटा गोपनीयता या आपके उपयोगकर्ता अधिकारों के बारे में प्रश्नों के लिए:\n• इन-ऐप समर्थन प्रणाली\n• ईमेल: support@codexapp.com\n• गोपनीयता नीति के लिए: सेटिंग्स > गोपनीयता नीति\n\n8. नीति परिवर्तन\n\n• कोडेक्स इस कानूनी जानकारी को अद्यतन करने का अधिकार सुरक्षित रखता है\n• उपयोगकर्ताओं को महत्वपूर्ण परिवर्तनों के बारे में सूचित किया जाएगा\n• इस पृष्ठ की नियमित समीक्षा की अनुशंसा की जाती है';

  @override
  String get legalFooterText =>
      'यह कानूनी जानकारी कोडेक्स प्लेटफ़ॉर्म का उपयोग करते समय आपके और प्लेटफ़ॉर्म के अधिकारों और जिम्मेदारियों को बताती है। यदि आपका कोई प्रश्न या चिंता है, तो कृपया हमारी सहायता टीम से संपर्क करें।';

  @override
  String get legalLastUpdated => 'अंतिम अद्यतन: फरवरी 2026';

  @override
  String get legalAndDisclaimer => 'कानूनी और अस्वीकरण';

  @override
  String get noBioYet => 'अभी तक कोई जीवनी नहीं जोड़ी गई.';

  @override
  String get currentPassword => 'वर्तमान पासवर्ड';

  @override
  String get wrongPassword => 'वर्तमान पासवर्ड ग़लत है.';

  @override
  String get likedYourPost => 'आपकी पोस्ट पसंद आयी';

  @override
  String get commentedOnYourPost => 'आपकी पोस्ट पर टिप्पणी की';

  @override
  String get repliedToYourLine => 'आपकी पंक्ति का उत्तर दिया';

  @override
  String get sentYouAGift => 'तुम्हें एक उपहार भेजा है';

  @override
  String get repostedYourPost => 'आपकी पोस्ट पुनः पोस्ट की गई';

  @override
  String get repliedToYourPost => 'आपकी पोस्ट का उत्तर दिया';

  @override
  String get mentionedYou => 'आपका उल्लेख किया';

  @override
  String get publishedANewStory => 'एक नई कहानी प्रकाशित की';

  @override
  String get publishedANewChapter => 'एक नया अध्याय प्रकाशित किया';

  @override
  String get codexChatTitle => 'Codex के साथ बात करें';

  @override
  String get codexChatSubtitle => 'पात्रों के साथ चैट करें';

  @override
  String get codexChatBadge => 'ऐ';

  @override
  String get codexPreparing => 'Codex तैयार किया जा रहा है...';

  @override
  String get codexActivate => 'Codex सक्रिय करें';

  @override
  String get codexLoadingInfo =>
      'Codex इंजन लोड हो रहा है। यह केवल एक बार होता है।';

  @override
  String get codexFirstTimeInfo =>
      'पात्र चैट के लिए मुझे आपके फोन पर Codex इंजन (~2.5 GB) डाउनलोड करना होगा। यह एक बार डाउनलोड होता है और पूरी तरह से ऑफलाइन काम करता है।';

  @override
  String get stopDownload => 'डाउनलोड रोकें';

  @override
  String get codexOfflineSupport => 'डाउनलोड के बाद इंटरनेट की आवश्यकता नहीं';

  @override
  String get poweredByCodex => 'Codex द्वारा संचालित';

  @override
  String get aboutCodex => 'Codex के बारे में';

  @override
  String get codexDescription =>
      'Codex एक मालिकाना AI इंजन है जिसे विशेष रूप से Codex Story के लिए विकसित किया गया है। सभी प्रोसेसिंग सीधे आपके डिवाइस पर होती है।';

  @override
  String get codexLabelEngine => '🚀 इंजन';

  @override
  String get codexLabelPrivacy => '🔒 गोपनीयता';

  @override
  String get codexLabelInternet => '🌐 इंटरनेट';

  @override
  String get codexLabelChat => '💬 चैट';

  @override
  String get codexStatusUnlimitedChat => 'असीमित संदेश';

  @override
  String get codexStatusPrivacyInfo => 'डेटा डिवाइस से बाहर कभी नहीं जाता';

  @override
  String get codexStatusNoInternet => 'आवश्यक नहीं (पूरी तरह से ऑफलाइन)';

  @override
  String get codexStatusCheckingDevice => 'डिवाइस की जाँच हो रही है...';

  @override
  String get codexStatusCheckingModel => 'मॉडल फ़ाइल की जाँच हो रही है...';

  @override
  String get codexStatusLoadingContext =>
      'अध्याय और पात्र संदर्भ लोड हो रहे हैं...';

  @override
  String get codexStatusStartingSession => 'पात्र सत्र शुरू हो रहा है...';

  @override
  String get codexToChatWith => 'के साथ चैट करने के लिए';

  @override
  String codexChatHint(String characterName) {
    return '$characterName के साथ बात करें...';
  }

  @override
  String get codexModelNotReady =>
      'मॉडल फ़ाइल नहीं मिली। कृपया पहले डाउनलोड करें।';

  @override
  String get storyWorldTitle => 'कहानी की दुनिया';

  @override
  String get charactersTab => 'अक्षर';

  @override
  String get glossaryTab => 'शब्दकोष';

  @override
  String get timelineTab => 'समय';

  @override
  String get factionsTab => 'गुटों';

  @override
  String get worldMapTab => 'विश्व मानचित्र';

  @override
  String get relationMapTab => 'संबंध मानचित्र';

  @override
  String get factionName => 'गुट का नाम';

  @override
  String get factionMotto => 'सिद्धांत';

  @override
  String get factionMottoHint => 'उदाहरण: एकता ही ताकत है...';

  @override
  String get factionDescription => 'विवरण';

  @override
  String get factionColor => 'रंग';

  @override
  String get factionMembers => 'सदस्यों';

  @override
  String get addFaction => 'गुट जोड़ें';

  @override
  String get editFaction => 'गुट संपादित करें';

  @override
  String get noFactionsYet => 'अभी तक कोई गुट नहीं जोड़ा गया.';

  @override
  String get selectMembers => 'सदस्यों का चयन करें';

  @override
  String memberCount(int count) {
    return '$count सदस्य';
  }

  @override
  String get addRelation => 'संबंध जोड़ें';

  @override
  String get editRelation => 'संबंध संपादित करें';

  @override
  String get relationType => 'प्रकार';

  @override
  String get relationRomantic => '❤️ रोमांटिक';

  @override
  String get relationEnemy => '⚔️ शत्रु';

  @override
  String get relationFamily => '👨‍👩‍👧 परिवार';

  @override
  String get relationAlly => '🤝 सहयोगी';

  @override
  String get relationRival => '🔥प्रतिद्वंद्वी';

  @override
  String get relationMentor => '🎓 गुरु';

  @override
  String get relationBetrayal => '💔विश्वासघात';

  @override
  String get relationServant => '🛡️ नौकर';

  @override
  String get relationPolitical => '🏛️राजनीतिक';

  @override
  String get relationMysterious => '❓ रहस्यमय';

  @override
  String get relationDescription => 'विवरण';

  @override
  String get relationStrength => 'संबंध मजबूती';

  @override
  String get relationDirection => 'दिशा';

  @override
  String get oneWay => 'एक तरफ़ा रास्ता';

  @override
  String get twoWay => 'दोतरफा';

  @override
  String get showAll => 'सभी';

  @override
  String get connections => 'कनेक्शन';

  @override
  String get noRelationsYet => 'अभी तक कोई चरित्र संबंध नहीं जोड़ा गया.';

  @override
  String get selectCharacter => 'चरित्र का चयन करें';

  @override
  String get fromCharacter => 'से';

  @override
  String get toCharacter => 'को';

  @override
  String get characterStatus => 'स्थिति';

  @override
  String get statusAlive => 'जीवित';

  @override
  String get statusDead => 'मृत';

  @override
  String get statusMissing => 'गुम';

  @override
  String get statusUnknown => 'अज्ञात';

  @override
  String get firstAppearance => 'पहली प्रकटन';

  @override
  String get firstAppearanceHint => 'उदाहरण: अध्याय 3';

  @override
  String get personalityTraits => 'व्यक्तिगत खासियतें';

  @override
  String get addTrait => 'गुण जोड़ें';

  @override
  String get traitName => 'गुण नाम';

  @override
  String get traitNameHint => 'उदाहरणार्थ: साहस';

  @override
  String get traitValue => 'मान (1-10)';

  @override
  String get characterGallery => 'चरित्र गैलरी';

  @override
  String get addImage => 'छवि जोड़ें';

  @override
  String get characterProfile => 'चरित्र प्रोफ़ाइल';

  @override
  String get worldMap => 'विश्व मानचित्र';

  @override
  String get uploadMap => 'मानचित्र अपलोड करें';

  @override
  String get addPin => 'पिन जोड़ें';

  @override
  String get editPin => 'पिन संपादित करें';

  @override
  String get pinTitle => 'स्थान का नाम';

  @override
  String get pinDescription => 'स्थान विवरण';

  @override
  String get noPinsYet => 'अभी तक कोई पिन नहीं जोड़ा गया.';

  @override
  String get noMapYet => 'अभी तक कोई विश्व मानचित्र अपलोड नहीं किया गया है.';

  @override
  String get tapToAddPin => 'पिन जोड़ने के लिए मानचित्र पर टैप करें';

  @override
  String get authorControls => 'लेखक नियंत्रण';

  @override
  String get visibilitySettings => 'दृश्यता सेटिंग्स';

  @override
  String get hideItem => 'छिपाना';

  @override
  String get showItem => 'दिखाओ';

  @override
  String get spoilerProtection => 'स्पॉइलर सुरक्षा';

  @override
  String get visibleAfterChapter => 'अध्याय के बाद दृश्यमान';

  @override
  String get worldStats => 'विश्व आँकड़े';

  @override
  String get hiddenItems => 'छुपे हुए आइटम';

  @override
  String get visibleItems => 'दर्शनीय वस्तुएँ';

  @override
  String get exploreWorld => 'विश्व का अन्वेषण करें';

  @override
  String get worldBuilding => 'विश्व निर्माण';

  @override
  String get noContentYet => 'अभी तक कोई सामग्री नहीं जोड़ी गई.';

  @override
  String get writeToCreateStory => 'कहानी बनाने के लिए लिखें';

  @override
  String get recordToCreateStory => 'कहानी बनाने के लिए रिकॉर्ड करें';

  @override
  String get voiceNoteManagementDesc =>
      'आपकी कहानी के साथ एक वॉयस नोट संलग्न है। आप क्या करना चाहेंगे?';

  @override
  String get draftAutoLoaded => 'ड्राफ्ट स्वतः लोड हो गया';

  @override
  String get draftFound => 'ड्राफ्ट मिला';

  @override
  String get draftRestoreQuestion =>
      'आपके पास एक सहेजा न गया ड्राफ्ट है. क्या आप इसे लोड करना चाहेंगे?';

  @override
  String get noDelete => 'नहीं, हटाएं';

  @override
  String get yesLoad => 'हाँ, लोड करें';

  @override
  String get selectHint => 'चुनना...';

  @override
  String get currentMembers => 'वर्तमान सदस्य';

  @override
  String get charactersCount => 'count वर्ण';

  @override
  String get wordCountLabel => 'count शब्द';

  @override
  String get overview => 'सिंहावलोकन';

  @override
  String get analytics => 'एनालिटिक्स';

  @override
  String get quickLook => 'त्वरित दृष्टि';

  @override
  String get likesNoun => 'पसंद है';

  @override
  String get commentsNoun => 'टिप्पणियाँ';

  @override
  String get libraryNoun => 'पुस्तकालय';

  @override
  String get authorNoteTab => 'लेखक का नोट';

  @override
  String get storyTip => 'कहानी युक्ति';

  @override
  String get dashboardAuthorNoteDesc =>
      'सुनिश्चित करें कि आपकी कवर छवि उच्च गुणवत्ता वाली है। पाठक आकर्षक कवर पर 40% अधिक क्लिक करते हैं।';

  @override
  String get formatInteractive => 'इंटरैक्टिव कहानी';

  @override
  String get formatStandard => 'मानक';

  @override
  String get interactiveStoryDesc =>
      'पाठक की पसंद के आधार पर शाखा पथों और अलग-अलग अंत के साथ एक इंटरैक्टिव फिक्शन बनाएं।';

  @override
  String get standardStoryDesc =>
      'अध्याय दर अध्याय लिखित पारंपरिक रैखिक पढ़ने का अनुभव।';

  @override
  String get nodes => 'नोड्स';

  @override
  String get roadmap => 'रोडमैप';

  @override
  String get howToWriteInteractive => 'इंटरैक्टिव कहानी कैसे लिखें?';

  @override
  String get howToWriteStep1Title => 'स्टार्ट नोड बनाएं';

  @override
  String get howToWriteStep1Desc =>
      'आपके द्वारा जोड़ा गया पहला नोड कहानी का प्रवेश बिंदु बन जाता है।';

  @override
  String get howToWriteStep2Title => 'कहानी का पाठ लिखें';

  @override
  String get howToWriteStep2Desc =>
      'वे पैराग्राफ लिखें जिन्हें पाठक नोड के अंदर देखेंगे।';

  @override
  String get howToWriteStep3Title => 'निर्णय विकल्प जोड़ें';

  @override
  String get howToWriteStep3Desc =>
      'पाठक के लिए \'बाएं जाएं\', \'दाएं जाएं\' जैसे बटन जोड़ें।';

  @override
  String get howToWriteStep4Title => 'नोड्स को एक साथ लिंक करें';

  @override
  String get howToWriteStep4Desc =>
      'चुनें कि प्रत्येक निर्णय किस नोड की ओर ले जाता है।';

  @override
  String get howToWriteStep5Title => 'अंतिम बिंदु सेट करें';

  @override
  String get howToWriteStep5Desc =>
      'जहां कहानी समाप्त होती है वहां नोड्स को \'अंत बिंदु\' के रूप में चिह्नित करें।';

  @override
  String get gotItClose => 'समझ गया, बंद करो';

  @override
  String get totalNodes => 'कुल नोड्स';

  @override
  String get endPoints => 'अंत बिंदु';

  @override
  String get noChoiceNodes => 'कोई विकल्प नहीं';

  @override
  String get unlinkedOptions => 'अनलिंक';

  @override
  String get fullyLinked => 'पूरी तरह से जुड़ा हुआ';

  @override
  String get missingLink => 'संपर्क टूट गया';

  @override
  String get noOptions => 'कोई विकल्प नहीं';

  @override
  String get endNode => 'अंत नोड';

  @override
  String get unlinked => 'अनलिंक';

  @override
  String get notSet => 'सेट नहीं';

  @override
  String nodeOptions(int count) {
    return 'विकल्प: $count';
  }

  @override
  String get deleteNodeWarning =>
      'क्या आप वाकई इस नोड और इसके लिंक किए गए विकल्पों को हटाना चाहते हैं?';

  @override
  String get treeStartNode => 'नोड प्रारंभ करें';

  @override
  String get treeNormalNode => 'नियमित नोड';

  @override
  String get treeEndNode => 'अंत नोड';

  @override
  String get treeWarning => 'गुम/त्रुटि';

  @override
  String routeTo(String target) {
    return 'लक्ष्य: $target';
  }

  @override
  String get nodeEditor => 'नोड संपादक';

  @override
  String get addNode => 'नया नोड जोड़ें';

  @override
  String get editNode => 'नोड संपादित करें';

  @override
  String get nodeTitle => 'नोड शीर्षक';

  @override
  String get nodeContent => 'कहानी सामग्री';

  @override
  String get nodeTitleHint => 'उदाहरणार्थ: अँधेरा जंगल';

  @override
  String get nodeContentHint =>
      'कहानी के इस भाग में क्या होता है? दृश्य का वर्णन करें...';

  @override
  String get nodeIsEnd => 'क्या यह एक अंतिम बिंदु है?';

  @override
  String get nodeIsEndDesc =>
      'यदि चुना जाता है, तो कोई विकल्प नहीं दिया जाता है और कहानी यहीं समाप्त हो जाती है।';

  @override
  String get options => 'विकल्प';

  @override
  String get addOption => 'विकल्प जोड़ें';

  @override
  String get optionTextHint => 'उदाहरणार्थ: जंगल में अधिक गहराई तक जाना';

  @override
  String get targetNodeNotSet => 'लक्ष्य नोड सेट नहीं है';

  @override
  String targetNodeSet(String target) {
    return 'लक्ष्य: $target';
  }

  @override
  String get selectTargetNode => 'लक्ष्य नोड का चयन करें';

  @override
  String get nodeStartStart => 'प्रारंभ करें';

  @override
  String nodeTransitions(int count) {
    return 'चरण $count';
  }

  @override
  String get decisionRequired => 'निर्णय आवश्यक:';

  @override
  String get noOptionForReader =>
      'यहां पाठक के लिए कोई विकल्प नहीं जोड़ा गया है।';

  @override
  String get optionNotLinked => 'यह विकल्प अभी तक किसी भी नोड से लिंक नहीं है!';

  @override
  String get storyEnd => 'अंत';

  @override
  String storyEndSteps(int count) {
    return 'आप $count चरणों में इस अंत तक पहुँचे!';
  }

  @override
  String get storyEndChoices => 'आपकी पसंद आपको इस अंत तक ले गई।';

  @override
  String get playAgainDiff => 'विभिन्न विकल्पों के साथ फिर से खेलें';

  @override
  String get badgeInteractive => 'इंटरैक्टिव';

  @override
  String get badgeDuet => 'युगल';

  @override
  String get badgeAudioBook => 'ऑडियोबुक';

  @override
  String get likeLoginRequired => 'पसंद करने के लिए आपको लॉग इन करना होगा.';

  @override
  String get giftLoginRequired => 'उपहार भेजने के लिए आपको लॉग इन करना होगा.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount सिक्के लेखक को भेजे गए! धन्यवाद 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'उपहार भेजने में विफल: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'एक त्रुटि हुई: $error';
  }

  @override
  String get targetNodeNotFound => 'लक्ष्य नोड नहीं मिला.';

  @override
  String get noDataFound => 'डाटा प्राप्त नहीं हुआ।';

  @override
  String get goBack => 'वापस जाओ';

  @override
  String welcomeUser(String name) {
    return 'स्वागत है, $name';
  }

  @override
  String get writeJourneyReady =>
      'आज आप अपनी लेखकीय यात्रा पर क्या कर सकते हैं?';

  @override
  String get coAuthors => 'सह लेखक';

  @override
  String get addCoAuthor => 'जोड़ना';

  @override
  String get noCoAuthorsYet => 'अभी तक कोई सह-लेखक नहीं है.';

  @override
  String get searchUserHint => 'उपयोगकर्ता नाम से खोजें...';

  @override
  String get coAuthorInviteTitle => 'सह-लेखक आमंत्रण';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => 'अनाम कहानी';

  @override
  String get anonymousWriter => 'एक लेखक';

  @override
  String currentlyEditing(String name) {
    return 'वर्तमान में संपादन: $name';
  }

  @override
  String get unnamedCoAuthor => 'सह-लेखक';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'हम कोडेक्स ओरिजिनल के लिए कम से कम 3 अध्याय निःशुल्क छोड़ने की अनुशंसा करते हैं। यदि पाठक पहले अध्याय का आनंद लेते हैं, तो वे शेष कहानी खरीदना चाहेंगे।';

  @override
  String get swipeUpForNextCody => 'अगले कोडी के लिए ऊपर स्वाइप करें';

  @override
  String get featuresSection => 'विशेषताएँ';

  @override
  String get codexWrapped => 'कोडेक्स लपेटा हुआ';

  @override
  String get codexWrappedDesc => 'आपका वार्षिक पठन सारांश';

  @override
  String get readingChallenges => 'पढ़ने की चुनौतियाँ';

  @override
  String get readingChallengesDesc => 'अपने पढ़ने के लक्ष्य निर्धारित करें';

  @override
  String get writingStreak => 'लेखन का सिलसिला';

  @override
  String get writingStreakDesc => 'अपनी दैनिक लेखन आदत पर नज़र रखें';

  @override
  String get bookClubs => 'पुस्तक क्लब';

  @override
  String get bookClubsDesc => 'साथ मिलकर पढ़ें और चर्चा करें';

  @override
  String get writingMarathon => 'मैराथन लेखन';

  @override
  String get writingMarathonDesc => 'NaNoWriMo शैली की घटनाएँ';

  @override
  String get wrappedLoading => 'आपके वर्ष का सारांश...';

  @override
  String get wrappedNoData => 'अभी पर्याप्त डेटा नहीं है';

  @override
  String get wrappedNoDataDesc =>
      'अपने कोडेक्स रैप्ड को अनलॉक करने के लिए पढ़ते और लिखते रहें!';

  @override
  String get wrappedSwipe => 'कड़ी चोट';

  @override
  String wrappedYourYear(int year) {
    return '$year आपका वर्ष था!';
  }

  @override
  String get wrappedStoriesRead => 'कहानियां पढ़ीं';

  @override
  String get wrappedTopGenre => 'शीर्ष शैली';

  @override
  String get wrappedTopGenreDesc => 'वह शैली जिसने आपका दिल चुरा लिया';

  @override
  String get wrappedReadingTime => 'कुल पढ़ने का समय';

  @override
  String get wrappedReadingTimeDesc =>
      'कहानियों में गोता लगाते हुए घंटों बिताए';

  @override
  String get wrappedWordsRead => 'शब्द मैराथन';

  @override
  String get wrappedWordsReadDesc => 'शब्द पढ़े';

  @override
  String get wrappedWriterSoul => 'लेखक की आत्मा';

  @override
  String get wrappedWriterSoulDesc => 'शब्द लिखे गए';

  @override
  String wrappedPercentile(int percentile) {
    return 'आप शीर्ष $percentile% में हैं!';
  }

  @override
  String get wrappedPercentileDesc => 'कोडेक्स पाठकों के बीच';

  @override
  String get wrappedLongestStreak => 'सबसे लंबी लकीर';

  @override
  String get wrappedLongestStreakDesc => 'लगातार लेखन दिवस - अद्भुत!';

  @override
  String get quizTitle => 'आप कौन से पात्र हैं?';

  @override
  String get quizDesc => 'व्यक्तित्व प्रश्नोत्तरी लें!';

  @override
  String get quizYouAre => 'तुम हो...';

  @override
  String quizShareText(String name) {
    return 'मुझे $name मिला! आप कौन से पात्र हैं? #कोडेक्स';
  }

  @override
  String get quizChatBtn => 'बात करना';

  @override
  String get quoteStudioTitle => 'उद्धरण कार्ड';

  @override
  String get quoteStudioShareBtn => 'शेयर करना';

  @override
  String get quoteCardTitle => 'उद्धरण कार्ड';

  @override
  String get quoteShare => 'शेयर करना';

  @override
  String get challengesTitle => 'पढ़ने की चुनौतियाँ';

  @override
  String get challengesEmpty => 'अभी तक कोई लक्ष्य निर्धारित नहीं है';

  @override
  String get challengesEmptyDesc =>
      'अपनी प्रेरणा बढ़ाने के लिए पढ़ने का लक्ष्य निर्धारित करें!';

  @override
  String get challengesAddGoal => 'लक्ष्य जोड़ें';

  @override
  String get challengesPickGoal => 'एक लक्ष्य चुनें';

  @override
  String get challengesSetTarget => 'अपना लक्ष्य निर्धारित करें';

  @override
  String challengesGoalSet(int target) {
    return 'लक्ष्य निर्धारित: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year पढ़ने का लक्ष्य';
  }

  @override
  String get challengeGenreExplorer => 'शैली अन्वेषक';

  @override
  String get challengeNewAuthors => 'नये लेखक की खोज';

  @override
  String get challengeReadingMarathon => 'मैराथन पढ़ना';

  @override
  String get challengeChapterHunter => 'अध्याय शिकारी';

  @override
  String get streakTitle => 'लेखन का सिलसिला';

  @override
  String get streakDaysInRow => 'कई दिन लगातार';

  @override
  String streakLongest(int days) {
    return 'सबसे लंबा: $days दिन';
  }

  @override
  String get streakCalendar => 'कैलेंडर लिखना';

  @override
  String get streakDailyGoal => 'दैनिक लक्ष्य';

  @override
  String get streakRecordStreak => 'रिकार्ड स्ट्रीक';

  @override
  String get streakFreezing => 'धारियाँ जम रही हैं!';

  @override
  String get streakFreezingDesc =>
      'आपने आज नहीं लिखा. 10 सिक्कों के लिए अपनी स्ट्रीक बचाएं!';

  @override
  String get streakRescue => 'बचाव';

  @override
  String get streakRescued => 'स्ट्रीक बचाया गया! 🔥';

  @override
  String get streakNotEnoughCoins => 'पर्याप्त सिक्के नहीं';

  @override
  String get streakLessLabel => 'कम';

  @override
  String get streakMoreLabel => 'अधिक';

  @override
  String get streakWords => 'शब्द';

  @override
  String get bookClubTitle => 'पुस्तक क्लब';

  @override
  String get bookClubDiscover => 'खोज करना';

  @override
  String get bookClubMine => 'मेरे क्लब';

  @override
  String get bookClubCreate => 'क्लब बनाएं';

  @override
  String get bookClubJoin => 'जोड़ना';

  @override
  String get bookClubJoined => 'क्लब में शामिल हो गए! 🎉';

  @override
  String get bookClubCreated => 'क्लब बनाया गया! 🎉';

  @override
  String get bookClubNoClubs => 'अभी तक कोई क्लब नहीं. पहला बनाएं!';

  @override
  String get bookClubNoJoined => 'आप अभी तक किसी क्लब में शामिल नहीं हुए हैं';

  @override
  String get bookClubName => 'क्लब का नाम';

  @override
  String get bookClubDescription => 'विवरण';

  @override
  String get bookClubStoryId => 'स्टोरी आईडी (वैकल्पिक)';

  @override
  String bookClubMembers(int count) {
    return '$count सदस्य';
  }

  @override
  String get liveReadingTitle => 'लाइव रीडिंग';

  @override
  String get liveLabel => 'रहना';

  @override
  String get liveListeners => 'श्रोता';

  @override
  String get liveYouAreReading => 'आप पढ़ रहे हैं';

  @override
  String get liveYouAreListening => 'सुनना';

  @override
  String get liveReading => 'आप पढ़ रहे हैं';

  @override
  String get liveListening => 'सुनना';

  @override
  String get liveWriteMsg => 'एक सन्देश लिखिए...';

  @override
  String get liveChatHint => 'एक संदेश टाइप करें...';

  @override
  String get liveSessionEnded => 'सत्र ख़त्म हुआ';

  @override
  String get betaReaderTitle => 'बीटा रीडर्स का चयन करें';

  @override
  String get betaReaderInfo =>
      'चयनित पाठक अध्याय के प्रकाशित होने से पहले उसे पढ़ सकते हैं और उस पर टिप्पणी कर सकते हैं। आप अधिकतम 5 लोगों का चयन कर सकते हैं.';

  @override
  String betaReaderSend(int count) {
    return 'भेजें ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count बीटा पाठकों को भेजा गया! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'कोई अनुयायी नहीं मिला';

  @override
  String get betaInviteTitle => '📝 बीटा रीडिंग आमंत्रण';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => 'मैराथन लेखन';

  @override
  String get marathonStyle => 'NaNoWriMo शैली';

  @override
  String get marathonActiveEvents => 'सक्रिय घटनाएँ';

  @override
  String get marathonLeaderboard => '🏆 लीडरबोर्ड';

  @override
  String get marathonNoEvents => 'अभी कोई सक्रिय ईवेंट नहीं';

  @override
  String get marathonComingSoon => 'नवंबर में शुरू होगी बड़ी मैराथन!';

  @override
  String get marathonJoin => 'जोड़ना';

  @override
  String marathonTargetWords(int target) {
    return 'लक्ष्य: $target शब्द';
  }

  @override
  String get marathonJoined => 'आप मैराथन में शामिल हुए! ✍️';

  @override
  String get marathonWords => 'शब्द';

  @override
  String marathonTarget(int count) {
    return 'लक्ष्य: $count शब्द';
  }

  @override
  String marathonWordCount(int count) {
    return '$count शब्द';
  }

  @override
  String get giftChapterTitle => '🎁एपिसोड उपहार!';

  @override
  String get giftChapterPrice => '5 सिक्कों के लिए';

  @override
  String get giftSearchUser => 'उपयोगकर्ता खोजें...';

  @override
  String get giftSendBtn => 'भेजें 🎁';

  @override
  String get giftNotEnoughCoins => 'पर्याप्त सिक्के नहीं';

  @override
  String get giftAlreadyOwned =>
      'यह उपयोगकर्ता पहले से ही इस अध्याय का स्वामी है';

  @override
  String get giftNotifTitle => '🎁अध्याय उपहार!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => 'ऑडियो टिप्पणियाँ';

  @override
  String get audioCommentsRecord => 'अभिलेख';

  @override
  String get audioCommentsStop => 'रुकना';

  @override
  String get audioCommentsEmpty =>
      'अभी तक कोई ऑडियो टिप्पणी नहीं. पहले बनें! 🎙️';

  @override
  String get audioCommentAdded => 'ऑडियो टिप्पणी जोड़ी गई!';

  @override
  String get spoilerLabel => '⚠️ स्पॉइलर - प्रकट करने के लिए टैप करें';

  @override
  String purchaseBuyAll(int price) {
    return 'सभी खरीदें ($price सिक्के)';
  }

  @override
  String get purchaseBuyAllDesc => 'सभी अध्यायों को एक साथ अनलॉक करें';

  @override
  String get purchaseBuyAllTitle => 'सभी अध्याय खरीदें';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price सिक्कों के लिए सभी अध्याय अनलॉक करें? (20% छूट!)';
  }

  @override
  String get purchaseBuyBtn => 'खरीदना';

  @override
  String get purchaseSuccess => 'सभी अध्याय अनलॉक! 🎉';

  @override
  String get pdfExportTitle => 'पीडीएफ के रूप में डाउनलोड करें';

  @override
  String get pdfExportDesc => 'कहानी ऑफ़लाइन पढ़ें';

  @override
  String get pdfGenerating => 'पीडीएफ उत्पन्न हो रहा है...';

  @override
  String get pdfGenerateError => 'पीडीएफ जनरेट नहीं किया जा सका';

  @override
  String get voiceMappingTitle => 'वॉयस मैपिंग';

  @override
  String get voiceMappingSave => 'बचाना';

  @override
  String get voiceMappingInfo =>
      'प्रत्येक पात्र के लिए एक अलग आवाज चुनें। टीटीएस रीडिंग के दौरान मैप की गई आवाज के साथ संवाद पढ़े जाएंगे।';

  @override
  String get voiceMappingSaved => 'वॉइस मैपिंग सहेजी गई! 🎙️';

  @override
  String get voiceMappingNarrator => 'कथावाचक';

  @override
  String get fanficLabel => 'फैन फिक्शन';

  @override
  String get fanficOriginalStory => 'मूल कहानी';

  @override
  String get fanficBadge => 'फैन फिक्शन';

  @override
  String get fanficCreateLabel => 'क्या यह एक फैन फिक्शन है?';

  @override
  String get fanficSelectOriginal => 'मूल कहानी का चयन करें';

  @override
  String get storyViews => 'दृश्य';

  @override
  String get storyLikes => 'पसंद है';

  @override
  String get storyStatus => 'स्थिति';

  @override
  String get storyCompleted => 'पुरा होना।';

  @override
  String get storyOngoing => 'चल रहे';

  @override
  String get storyCopyright => 'कॉपीराइट';

  @override
  String get storyAllRightsReserved => 'सर्वाधिकार सुरक्षित';

  @override
  String get storyTargetAudience => 'लक्षित दर्शक';

  @override
  String get storyGeneral => 'सामान्य';

  @override
  String storyChapter(int num) {
    return 'अध्याय $num';
  }

  @override
  String get settingsLibrary => 'पुस्तकालय';

  @override
  String get editorPicksManagement => 'संपादक की पसंद प्रबंधन';

  @override
  String get editorPicksAddList => 'सूची में जोड़ने';

  @override
  String get editorPicksCreateNew => 'नया निर्माण';

  @override
  String get editorPicksShowOnHome => 'होम पर दिखाएँ';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'जब यह सुविधा बंद हो जाती है, तो होम पेज पर चयन दिखाई नहीं देंगे।';

  @override
  String get editorPicksNoneYet => 'अभी तक किसी संपादक की पसंद नहीं है';

  @override
  String get editorPicksGetStarted =>
      '\"सूची जोड़ें\" या \"नया बनाएं\" से आरंभ करें';

  @override
  String get editorPicksUntitled => 'शीर्षकहीन';

  @override
  String get editorPicksUnknown => 'अज्ञात';

  @override
  String editorPicksStoryCount(int count) {
    return '$count कहानियाँ';
  }

  @override
  String get editorPicksDeactivate => 'निष्क्रिय करें';

  @override
  String get editorPicksActivate => 'सक्रिय करें';

  @override
  String get editorPicksChangePriority => 'प्राथमिकता बदलें';

  @override
  String get editorPicksEdit => 'संपादन करना';

  @override
  String get editorPicksDeleteLabel => 'मिटाना';

  @override
  String get editorPicksPriorityHint => 'प्राथमिकता (उच्च = शीर्ष)';

  @override
  String get editorPicksCancel => 'रद्द करना';

  @override
  String get editorPicksSave => 'बचाना';

  @override
  String get editorPicksDeleteTitle => 'चयन हटाएँ';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" हटा दिया जाएगा. क्या आपको यकीन है?';
  }

  @override
  String get editorPicksDeleteButton => 'मिटाना';

  @override
  String get editorPicksImportPublicLists => 'सार्वजनिक सूचियाँ आयात करें';

  @override
  String get editorPicksNoPublicLists => 'कोई सार्वजनिक पठन सूची नहीं मिली';

  @override
  String get editorPicksUnnamed => 'अज्ञात';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return 'संपादक की पसंद में \"$title\" जोड़ा गया!';
  }

  @override
  String get editorPicksDefaultCurator => 'कोडेक्स संपादक';

  @override
  String get editorPicksNewPickTitle => 'नये संपादक की पसंद';

  @override
  String get editorPicksTitleLabel => 'शीर्षक';

  @override
  String get editorPicksTitleHint => 'बरसात के दिनों के लिए...';

  @override
  String get editorPicksCuratorLabel => 'संपादक का नाम';

  @override
  String get editorPicksCoverUrlLabel => 'कवर यूआरएल (वैकल्पिक)';

  @override
  String get editorPicksTagsLabel => 'टैग (कॉमा लगाकर अलग किए हुए)';

  @override
  String get editorPicksTagsHint => 'रोमांटिक, साहसिक';

  @override
  String get editorPicksCreateButton => 'बनाएं';

  @override
  String get editorPicksCreatedSuccess => 'नया चयन बनाया गया!';

  @override
  String get editorPicksEditTitle => 'चयन संपादित करें';

  @override
  String get editorPicksCoverUrlShort => 'कवर यूआरएल';

  @override
  String get editorPicksTagsShortLabel => 'टैग (अल्पविराम)';

  @override
  String get editorPicksUpdateButton => 'अद्यतन';

  @override
  String get editorPicksSectionTitle => 'संपादक की पसंद';

  @override
  String get storyDnaTitle => 'आपकी कहानी डीएनए';

  @override
  String get storyDnaSubtitle => 'आपकी पढ़ने की आदतें';

  @override
  String get writerStories => 'कहानियां';

  @override
  String get writerReads => 'पुस्तकें';

  @override
  String get writerFollowers => 'समर्थक';

  @override
  String get searchInStories => 'कहानियों में खोजें...';

  @override
  String get collaboratorsTab => 'सहयोगियों';

  @override
  String get quickActions => 'त्वरित कार्रवाई';

  @override
  String get previewAction => 'पूर्व दर्शन';

  @override
  String get finishAction => 'खत्म करना';

  @override
  String get continueAction => 'जारी रखना';

  @override
  String get mapTab => 'मानचित्र';

  @override
  String get relationsTab => 'संबंध';

  @override
  String get detailedAnalysis => 'विस्तृत विश्लेषण';

  @override
  String get analyticsSubtitle =>
      'अपनी कहानी के प्रदर्शन और दर्शकों का पता लगाएं।';

  @override
  String get editMetadata => 'मेटाडेटा संपादित करें';

  @override
  String get markAsCompleted => 'पूर्ण के रूप में चिह्नित करें';

  @override
  String get markAsOngoing => 'चालू के रूप में चिह्नित करें';

  @override
  String get dangerZone => 'खतरा क्षेत्र';

  @override
  String get deleteStoryPermanently => 'कहानी को स्थायी रूप से हटाएँ';

  @override
  String get globalRanking => 'वैश्विक रैंकिंग';

  @override
  String get newAudioChapterTitle => 'नया ऑडियो अध्याय';

  @override
  String get untitledStory => 'शीर्षकहीन';

  @override
  String get anAuthor => 'एक लेखक';

  @override
  String get tapToContinue => 'जारी रखने के लिए टैप करें';

  @override
  String get deleteDraft => 'ड्राफ्ट हटाएं';

  @override
  String get deleteDraftConfirm =>
      'क्या आप वाकई इस ड्राफ्ट को स्थायी रूप से हटाना चाहते हैं?';

  @override
  String get deleteAction => 'मिटाना';

  @override
  String get analysisTab => 'विश्लेषण';

  @override
  String get notEnoughChaptersForAnalysis =>
      'विश्लेषण के लिए पर्याप्त अध्याय नहीं.';

  @override
  String get engagementScore => 'सगाई स्कोर';

  @override
  String get readingConsistency => 'पढ़ने की संगति';

  @override
  String get chapterTransitionRate => 'अध्याय संक्रमण दर (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'सदस्यता प्रबंधित करें';

  @override
  String get mySubscribers => 'मेरे सदस्य';

  @override
  String get mySubscribersDesc => 'अपने सब्सक्राइबर देखें';

  @override
  String get appearance => 'उपस्थिति';

  @override
  String get mySubscriptionsTitle => 'मेरी सदस्यताएँ';

  @override
  String get webVersionBeta => 'वेब संस्करण (बीटा)';

  @override
  String get webServer => 'वेब सर्वर';

  @override
  String webServerRunning(String url) {
    return 'चल रहा है: $url';
  }

  @override
  String get webServerDesc => 'अपने डेस्कटॉप ब्राउज़र से अपनी कहानियाँ लिखें';

  @override
  String get addressCopied => 'पता क्लिपबोर्ड पर कॉपी किया गया!';

  @override
  String get webVersionTitle => 'कोडेक्स वेब संस्करण';

  @override
  String get betaLabel => 'बीटा';

  @override
  String get webVersionDesc =>
      'कोडेक्स वेब संस्करण वर्तमान में बीटा में है और सक्रिय विकास के तहत है। यह सुविधा विशेष रूप से ऐप का उपयोग करने वाले लेखकों के लिए उपलब्ध है।';

  @override
  String get whyWebVersion => 'वेब संस्करण क्यों?';

  @override
  String get webFeature1 =>
      'बड़ी स्क्रीन पर आराम से लिखें - अपनी कहानियों को अधिक कुशलता से लिखने के लिए अपने डेस्कटॉप की चौड़ी स्क्रीन और पूर्ण कीबोर्ड का उपयोग करें।';

  @override
  String get webFeature2 =>
      'त्वरित सिंक्रनाइज़ेशन - आप अपने फ़ोन या वेब पर जो कुछ भी लिखते हैं वह तुरंत दूसरे प्लेटफ़ॉर्म पर दिखाई देता है।';

  @override
  String get webFeature3 =>
      'पेशेवर लेखन अनुभव - एक व्यापक संपादक, उन्नत टूलबार और डेस्कटॉप-अनुरूप इंटरफ़ेस के साथ अपने लेखक अनुभव को अगले स्तर पर ले जाएं।';

  @override
  String get connectionInfo => 'कनेक्शन जानकारी';

  @override
  String get connectionDesc =>
      'अपने कंप्यूटर के ब्राउज़र में उपरोक्त पता खोलें. आपका फ़ोन और कंप्यूटर एक ही वाई-फ़ाई नेटवर्क पर होने चाहिए.';

  @override
  String get betaWarning =>
      'बीटा के दौरान कुछ सुविधाएँ सीमित हो सकती हैं, या अप्रत्याशित त्रुटियाँ हो सकती हैं। यह 13 अलग-अलग भाषाओं का समर्थन करता है लेकिन इसमें अनुवाद गायब हो सकते हैं। आपकी प्रतिक्रिया हमारे लिए बहुत मूल्यवान है.';

  @override
  String get okButton => 'ठीक है';

  @override
  String get themeTitle => 'विषय';

  @override
  String get themeLight => 'रोशनी';

  @override
  String get themeDark => 'अँधेरा';

  @override
  String get themeSystem => 'प्रणाली';

  @override
  String get chooseTheme => 'थीम चुनें';

  @override
  String get followDeviceSetting => 'डिवाइस सेटिंग का पालन करें';

  @override
  String get brightTheme => 'उज्ज्वल विषय';

  @override
  String get darkThemeDesc => 'डार्क थीम';

  @override
  String get wrappedTotalReadTime => 'कुल पढ़ने का समय';

  @override
  String get wrappedReadHoursDesc => 'घंटों कहानियों में डूबे रहे';

  @override
  String get wrappedWordMarathon => 'शब्द मैराथन';

  @override
  String get wrappedAuthorSoul => 'लेखक आत्मा';

  @override
  String get wrappedWordsWrittenDesc => 'शब्द लिखे गए';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'शीर्ष $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'कोडेक्स पाठकों के बीच';

  @override
  String wrappedStreakDays(int days) {
    return '$days दिन';
  }

  @override
  String get wrappedStreakDesc => 'लगातार लिखा- अद्भुत!';

  @override
  String get wrappedKeepExploring => 'अन्वेषण करते रहें!';

  @override
  String get challengeYearlyBooksDesc => 'इस वर्ष आप कितनी कहानियाँ पढ़ेंगे?';

  @override
  String get challengeMonthlyGenres => 'शैली अन्वेषक';

  @override
  String get challengeMonthlyGenresDesc =>
      'इस माह विभिन्न विधाओं में कहानियाँ पढ़ें';

  @override
  String get challengeNewAuthorsDesc => 'इस वर्ष नए लेखकों की खोज करें';

  @override
  String get challengeReadingHours => 'मैराथन पढ़ना';

  @override
  String get challengeReadingHoursDesc => 'इस वर्ष आप कितने घंटे पढ़ेंगे?';

  @override
  String get challengeChaptersRead => 'अध्याय शिकारी';

  @override
  String get challengeChaptersReadDesc =>
      'इस वर्ष आप कितने अध्याय समाप्त करेंगे?';

  @override
  String get challengeTypeTitle1 => 'वार्षिक पढ़ने का लक्ष्य';

  @override
  String get challengeTypeTitle2 => 'शैली अन्वेषक';

  @override
  String get challengeTypeTitle3 => 'नये लेखक की खोज';

  @override
  String get challengeTypeTitle4 => 'मैराथन पढ़ना';

  @override
  String get challengeTypeTitle5 => 'अध्याय शिकारी';

  @override
  String get challengeTypeDesc1 => 'कहानियाँ पढ़ें';

  @override
  String get challengeTypeDesc2 => 'विभिन्न शैलियों की खोज करें';

  @override
  String get challengeTypeDesc3 => 'नए लेखकों की खोज करें';

  @override
  String get challengeTypeDesc4 => 'घंटे पढ़ें';

  @override
  String get challengeTypeDesc5 => 'अध्याय समाप्त करें';

  @override
  String get bookClubNotStarted => 'अभी तक शुरू नहीं हुआ';

  @override
  String get bookClubDefaultName => 'पुस्तक क्लब';

  @override
  String get bookClubWeek1 => 'सप्ताह 1';

  @override
  String get challengeDefault => 'चुनौती';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'टाइपिंग...';

  @override
  String get startChatConversation =>
      'बातचीत शुरू करने के लिए पहला संदेश भेजें.';

  @override
  String get chatBubblePost => 'डाक';

  @override
  String get chatBubblePostNotFound => 'पोस्ट नहीं मिली';

  @override
  String get chatBubbleAnonymous => 'गुमनाम';

  @override
  String get chatBubbleStory => 'कहानी';

  @override
  String get chatBubbleRead => 'पढ़ना';

  @override
  String get errorLoadingContent => 'सामग्री लोड करने में त्रुटि.';

  @override
  String get newLikeTitle => 'नया पसंद!';

  @override
  String chapterWithNumber(int number) {
    return 'अध्याय $number';
  }

  @override
  String get nextChapter => 'अगला अध्याय';

  @override
  String get prevChapter => 'पिछला अध्याय';

  @override
  String get shareSelectedText => 'चयनित पाठ साझा करें';

  @override
  String get selectTextFirst => 'पहले टेक्स्ट चुनें';

  @override
  String get shareAsDiscussionDescription =>
      'चर्चाओं में पोस्ट के रूप में साझा करें';

  @override
  String get shareStoryToFriendDescription => 'कहानी को संदेश के रूप में भेजें';

  @override
  String get selectTextToShare => 'साझा करने के लिए टेक्स्ट चुनें';

  @override
  String get autoArrange => 'स्वतः व्यवस्थित करें';

  @override
  String get factionPowerInfluence => 'शक्ति एवं प्रभाव मूल्य';

  @override
  String get factionPower => 'शक्ति';

  @override
  String get factionInfluence => 'प्रभाव';

  @override
  String get factionLeader => 'गुट नेता';

  @override
  String get factionLeaderRole => 'नेता';

  @override
  String get factionNoLeaderSelected => 'कोई नेता चयनित नहीं';

  @override
  String get factionNoLeader => 'कोई नेता नहीं';

  @override
  String get factionNoMembers => 'इस गुट में अभी तक कोई सदस्य नहीं है.';

  @override
  String factionPowerPercent(String value) {
    return 'गुट शक्ति: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'प्रभाव: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'नेता: $name';
  }

  @override
  String get factionPowerLabel => 'शक्ति';

  @override
  String get factionInfluenceLabel => 'प्रभाव';

  @override
  String get timelineDateLabel => 'दिनांक समय';

  @override
  String get mapLoadError => 'मानचित्र लोड नहीं किया जा सका (सीओआरएस/नेटवर्क)';

  @override
  String get mapCartographyPanel => 'कार्टोग्राफी पैनल';

  @override
  String get mapAllLocations => 'सभी स्थान';

  @override
  String get mapNoLocationsFound => 'कोई स्थान नहीं मिला.';

  @override
  String get mapPinLocationType => 'स्थान प्रकार';

  @override
  String get mapPinDefault => 'मानक बिंदु';

  @override
  String get mapPinCastle => 'महल/गढ़';

  @override
  String get mapPinCity => 'शहर/बस्ती';

  @override
  String get mapPinForest => 'वन/क्षेत्र';

  @override
  String get mapPinDungeon => 'कालकोठरी/तहखाने';

  @override
  String get mapPinTemple => 'मंदिर/पवित्र क्षेत्र';

  @override
  String get relationTreeView => 'वंश - वृक्ष';

  @override
  String get relationNetworkView => 'रिलेशन नेटवर्क';

  @override
  String generationLevel(int level) {
    return 'पीढ़ी $level';
  }

  @override
  String get spouse => 'जीवनसाथी';

  @override
  String get siblings => 'भाई-बहन';

  @override
  String get descendants => 'वंशज';

  @override
  String get ancestors => 'पूर्वज';

  @override
  String get familyTreeTab => 'वंश - वृक्ष';

  @override
  String get moreFamilyTrees => 'अधिक';

  @override
  String get createFamilyTree => 'फैमिली ट्री बनाएं';

  @override
  String get familyTreeName => 'पारिवारिक नाम';

  @override
  String get familyTreeNameHint => 'जैसे क्रॉली परिवार';

  @override
  String get addFamilyMember => 'सदस्य जोड़ें';

  @override
  String get editFamilyMember => 'सदस्य संपादित करें';

  @override
  String get memberName => 'नाम';

  @override
  String get memberNameHint => 'व्यक्ति का नाम दर्ज करें';

  @override
  String get relatedTo => 'संदर्भ के';

  @override
  String get relationLabelTitle => 'संबंध';

  @override
  String get relationLabelHint => 'जैसे बेटा, बेटी, जीवनसाथी, पोता...';

  @override
  String get familyFounder => 'परिवार संस्थापक';

  @override
  String get noFamilyTreesYet => 'अभी तक कोई पारिवारिक वृक्ष नहीं बनाया गया.';

  @override
  String get noMembersYet =>
      'इस पेड़ में अभी तक कोई सदस्य नहीं है.\nसंस्थापक को जोड़कर प्रारंभ करें.';

  @override
  String get deleteFamilyTree => 'पारिवारिक वृक्ष हटाएँ';

  @override
  String get deleteMember => 'सदस्य हटाएँ';

  @override
  String get familyTreeDeleteConfirm =>
      'क्या आप वाकई इस परिवार वृक्ष और इसके सभी सदस्यों को हटाना चाहते हैं?';

  @override
  String get memberDeleteConfirm => 'क्या आप वाकई इस सदस्य को हटाना चाहते हैं?';

  @override
  String get familyTreeCreated => 'वंश वृक्ष बनाया गया.';

  @override
  String get selectNone => 'कोई नहीं (मूल पूर्वज)';

  @override
  String get founderLabel => 'संस्थापक';

  @override
  String get swipeUpDiscover => 'खोजने के लिए ऊपर स्वाइप करें';

  @override
  String get postSaved => 'पोस्ट सहेजा गया!';

  @override
  String get postUnsaved => 'पोस्ट को सहेजा गया से हटा दिया गया.';

  @override
  String dailySwipesRemaining(int count) {
    return 'दैनिक स्वाइप बाएं: $count';
  }

  @override
  String get matchEveryone => 'सब लोग';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'साझा फिक्शन स्वाद ✍️';

  @override
  String get authorCompatibility => 'लेखक अनुकूलता ✨';

  @override
  String get itsAMatch => 'यह एक मैच है! 🎉';

  @override
  String get icebreakerPrompt =>
      'आइसब्रेकर: उनसे पूछें:\n\"लिखते समय आपको सबसे अधिक प्रेरणा किस चीज़ से मिलती है?\" ✍️';

  @override
  String get addBook => 'पुस्तक जोड़ें';

  @override
  String get matchProfilePreviewReason => 'प्रोफ़ाइल पूर्वावलोकन ✨';

  @override
  String get profileDefaultName => 'नाम';

  @override
  String get genrePsychology => 'मनोविज्ञान';

  @override
  String get genrePersonalGrowth => 'व्यक्तिगत विकास';

  @override
  String get focusModeTitle => 'फोकस मोड (पोमोडोरो)';

  @override
  String get focusModeTooltip => 'फोकस मोड (पोमोडोरो)';

  @override
  String get focusModeDescription =>
      'अपना पढ़ने का समय सेट करें और केंद्रित रहें। समय पूरा होने पर आपको 25 XP मिलेगा!';

  @override
  String get focusModeComplete =>
      'आपने फोकस मोड सफलतापूर्वक पूरा किया! आपने 25 XP अर्जित किया।';

  @override
  String get focusModeCongrats => 'बधाई हो!';

  @override
  String get focusModeClose => 'बंद करें';

  @override
  String get focusModePause => 'रोकें';

  @override
  String get focusModeResume => 'जारी रखें';

  @override
  String get focusModeStop => 'समाप्त करें';

  @override
  String get focusModeTestLabel => '10 सेकंड (टेस्ट मोड)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get messagesTab => 'संदेशों';

  @override
  String get newDiscussion => 'नई चर्चा';

  @override
  String get filters => 'फिल्टर';

  @override
  String get allPosts => 'सभी पद';

  @override
  String get popularTopics => 'लोकप्रिय विषय';

  @override
  String get myPosts => 'मेरी पोस्ट';

  @override
  String get communityFeed => 'सामुदायिक फ़ीड';

  @override
  String get searchDiscussionsHint => 'चर्चाएँ खोजें...';

  @override
  String get popupAnnouncements => 'पॉपअप घोषणाएँ';

  @override
  String get popupAnnouncementsDesc =>
      'ऐप और वेब लॉन्च पर उपयोगकर्ताओं को प्रदर्शित कस्टम घोषणा पॉपअप प्रबंधित करें।';

  @override
  String get newPopupAnnouncement => 'नई पॉपअप घोषणा';

  @override
  String get editPopupAnnouncement => 'घोषणा संपादित करें';

  @override
  String get popupTitle => 'घोषणा शीर्षक';

  @override
  String get popupMessage => 'घोषणा संदेश';

  @override
  String get popupImageUrl => 'बैनर छवि URL (वैकल्पिक)';

  @override
  String get popupButtonText => 'बटन पाठ';

  @override
  String get popupActionUrl => 'कार्रवाई लिंक (यूआरएल - वैकल्पिक)';

  @override
  String get popupActiveDays => 'प्रदर्शन अवधि';

  @override
  String get popupPlatform => 'लक्ष्य मंच';

  @override
  String get popupAllPlatforms => 'सभी प्लेटफार्म';

  @override
  String get popupOnlyMobile => 'केवल मोबाइल';

  @override
  String get popupOnlyWeb => 'केवल वेब';

  @override
  String get popupPublishNow => 'अब प्रकाशित करें';

  @override
  String get popupAutoTranslateAll => 'सभी भाषाओं में अनुवाद करें';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 भाषाओं में सफलतापूर्वक स्वचालित अनुवाद! समीक्षा करने के लिए टैब जांचें.';

  @override
  String get popupPreview => 'पूर्व दर्शन';

  @override
  String get popupPreviewMode => 'पूर्वावलोकन मोड (व्यवस्थापक परीक्षण)';

  @override
  String get popupStatistics => 'आंकड़े';

  @override
  String get popupViews => 'दृश्य';

  @override
  String get popupClicks => 'क्लिक्स';

  @override
  String get popupCtr => 'क्लिक-थ्रू दर (सीटीआर)';

  @override
  String get popupRemainingDays => 'शेष अवधि';

  @override
  String get popupUnlimited => 'असीमित/अनिश्चित';

  @override
  String get popupResetStats => 'सांख्यिकीय को रीसेट करें';

  @override
  String get popupDeleteConfirm =>
      'क्या आप निश्चित हैं कि आपकी इस घोषणा को हटाने की इच्छा है?';

  @override
  String get popupResetStatsConfirm =>
      'क्या आप वाकई सांख्यिकीय काउंटर रीसेट करना चाहते हैं?';

  @override
  String get popupNoAnnouncements => 'अभी तक कोई पॉपअप घोषणा नहीं जोड़ी गई।';

  @override
  String get popupInspectNow => 'अभी निरीक्षण करें';

  @override
  String get subscriptionMobileOnlyNotice =>
      'लेखक की सदस्यता लेने और प्रीमियम सामग्री तक पहुंचने के लिए, कृपया कोडेक्स मोबाइल ऐप का उपयोग करें।';

  @override
  String get subscriptionRequiredNotice =>
      'सदस्यता आवेदन स्वीकृत या सक्रिय नहीं है.';

  @override
  String get directMessages => 'सीधे संदेश';

  @override
  String get selectChatToStart =>
      'चैटिंग शुरू करने के लिए सूची से एक वार्तालाप चुनें।';

  @override
  String get searchChats => 'चैट या उपयोगकर्ता खोजें...';

  @override
  String get typeYourMessage => 'एक संदेश टाइप करें...';

  @override
  String get onlineNow => 'ऑनलाइन';

  @override
  String get adminPortal => 'कोडेक्स एडमिन पोर्टल';

  @override
  String get adminPortalSubtitle =>
      'संपूर्ण सिस्टम, सामग्री और उपयोगकर्ता प्रबंधन केंद्र';

  @override
  String get creativeCommons => 'क्रिएटिव कॉमन्स (श्रेय)';

  @override
  String get hikayeyiSil => 'कहानी हटाएँ';

  @override
  String get kullanicilarinCihazDilineGore =>
      'यह यूजर्स की डिवाइस लैंग्वेज के मुताबिक इमोजी फ्लावर नोटिफिकेशन भेजता है।';

  @override
  String get profilBasariylaTamamlandi => 'प्रोफ़ाइल सफलतापूर्वक पूर्ण हुई!';

  @override
  String get yetkisizErisim => '⛔ अनधिकृत पहुंच';

  @override
  String get yeniHikayeBaslat => 'नई कहानी शुरू करें';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'बड़ी छवि जो आपकी प्रोफ़ाइल के शीर्ष पर दिखाई देगी. अनुशंसित: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ उपयोगकर्ता की गिनती के लिए अधिसूचना भेजी गई!';

  @override
  String get buHikayeYetiskinIcerik => 'इस कहानी में वयस्क सामग्री है.';

  @override
  String get gider => 'जाता है';

  @override
  String get dugumKaydedildi => 'नोड सहेजा गया है.';

  @override
  String get str1Bolum => '1 एपिसोड';

  @override
  String get yeniBolumYaz => 'एक नया अध्याय लिखें';

  @override
  String get hikayeYayinlansinMi => 'कहानी प्रकाशित करें?';

  @override
  String get kanalBulunamadi => 'चैनल नहीं मिला.';

  @override
  String get str7Gun1Hafta => '7 दिन (1 सप्ताह)';

  @override
  String get hataNexterror => 'त्रुटि: अगला.त्रुटि';

  @override
  String get paraKazanmaSatinAlma => 'पैसा कमाना, खरीदारी और ज़िम्मेदारियाँ';

  @override
  String get istatistiklerSifirlandi => 'आँकड़े रीसेट कर दिए गए हैं.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'अभी तक कोई टिप्पणी नहीं।\\nटिप्पणी करने वाले पहले व्यक्ति बनें!';

  @override
  String get ellerSerbestAkilliKaydirma => 'हैंड्स-फ़्री स्मार्ट स्क्रॉलिंग';

  @override
  String get bolumBasligiYazin => 'एक अनुभाग शीर्षक लिखें...';

  @override
  String get hikayeyiSil1 => 'कहानी हटाएँ';

  @override
  String get bosBolumEkle => 'ख़ाली अनुभाग जोड़ें';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'आप अपनी कहानी के लिए उपहार नहीं भेज सकते!';

  @override
  String get ortalamaOkumaSuresi => 'पढ़ने का औसत समय';

  @override
  String get kapakFotografiGuncellendi => 'कवर फ़ोटो अपडेट किया गया!';

  @override
  String get buHikayeIcinHediye =>
      'इस कहानी के लिए उपहार भेजने की सुविधा सक्रिय नहीं है।';

  @override
  String get henuzTartismaBulunmuyor => 'अभी तक कोई चर्चा नहीं हुई है.';

  @override
  String get girisYapmalisiniz => 'आपको लॉग इन करना होगा.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'जादूगर ने आपका साहसिक कार्य तैयार कर लिया है!';

  @override
  String get magazaUrunIdSku => 'स्टोर उत्पाद आईडी (एसकेयू)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'सभी उपयोगकर्ताओं को सूचना भेजें';

  @override
  String get bolumleriYonet => 'अनुभाग प्रबंधित करें';

  @override
  String get girisYapmanizGerekiyor => 'आपको लॉग इन करना होगा';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'जैसे ही आप नोड जोड़ेंगे, रोड मैप स्वचालित रूप से बन जाएगा।';

  @override
  String get islemYapiliyor => 'लेन-देन प्रगति पर है...';

  @override
  String get ulkeDagilimi => '🌍देश वितरण';

  @override
  String get tarihformatdatedata => 'दिनांक: _प्रारूप दिनांक(डेटा[';

  @override
  String get metinKopyalandi => 'पाठ कॉपी किया गया';

  @override
  String get secenekI1Orn => 'विकल्प i + 1 (उदा: बाएँ जाएँ)';

  @override
  String get profilFotografi => 'प्रोफ़ाइल फ़ोटो';

  @override
  String get sonGuncellenen => 'अंतिम अद्यतन';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'ऑडियो फ़ाइल सफलतापूर्वक अपलोड कर दी गई है.';

  @override
  String get buyut => 'बड़ा करना';

  @override
  String get hikayeBasariylaSilindi => 'कहानी सफलतापूर्वक हटा दी गई है.';

  @override
  String get henuzKullaniciDilVerisi =>
      'अभी तक कोई उपयोगकर्ता भाषा डेटा नहीं है.';

  @override
  String get codexYoneticiKonsolu => 'कोडेक्स एडमिन कंसोल';

  @override
  String get str30Gun1Ay => '30 दिन (1 महीना)';

  @override
  String get sesEsleme => 'आवाज मिलान';

  @override
  String get pleaseSelectAChannel => 'कृपया एक चैनल छवि चुनें';

  @override
  String get coinMiktari => 'सिक्का राशि';

  @override
  String get siralamayiGuncelle => 'रैंकिंग अपडेट करें';

  @override
  String get str2026CodexTumHaklari => '© 2026 कोडेक्स। सर्वाधिकार सुरक्षित।';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'आपका वोट सफलतापूर्वक पंजीकृत हो गया है! कहानी का भाग्य निर्धारित किया जा रहा है।';

  @override
  String get gelir => 'आय';

  @override
  String get birMesajYazinGondermek =>
      'एक संदेश टाइप करें... (भेजने के लिए एंटर करें, नई लाइन के लिए Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'अपने खाते की सुरक्षा और उपयोगकर्ता प्राथमिकताएँ प्रबंधित करें।';

  @override
  String get profilFotografiGuncellendi => 'प्रोफ़ाइल फ़ोटो अपडेट की गई!';

  @override
  String get profiliGor => 'प्रोफ़ाइल देखें';

  @override
  String get gelismisOzellikler => 'उन्नत सुविधाएँ';

  @override
  String get sekmeBulunamadi => 'टैब नहीं मिला';

  @override
  String get appleGirisHatasiE => 'Apple लॉगिन त्रुटि: e';

  @override
  String get profiliGoruntule => 'प्रोफ़ाइल देखें';

  @override
  String get detayIcinTikla => 'विवरण के लिए क्लिक करें';

  @override
  String get yapayZekaOzellikleriniTum =>
      'सभी उपयोगकर्ताओं के लिए AI सुविधाएँ चालू/बंद करें।';

  @override
  String get str1BuradanBasla => '1. यहां से प्रारंभ करें';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'क्या आप वाकई अपने खाते से लॉग आउट करना चाहते हैं?';

  @override
  String get ornekAlintiEkle => '🎲 नमूना उद्धरण जोड़ें';

  @override
  String get str3Gun => '3 दिन';

  @override
  String get hikayeDallanmaHaritasi => 'कहानी शाखा मानचित्र';

  @override
  String get enCokOkunan10 => 'शीर्ष 10 सर्वाधिक पढ़ी गई कहानियाँ';

  @override
  String get yazarVeyaKullaniciAra => 'लेखक या उपयोगकर्ता खोजें...';

  @override
  String get buyuMaceraOkulVe => 'जादू, रोमांच, स्कूल और गहन ब्रह्मांड';

  @override
  String get ornCodex32Buyuk => 'उदाहरण: कोडेक्स 3.2 प्रमुख अद्यतन!';

  @override
  String get yeniBolumOlusturVe => 'नया विभाजन बनाएं और माउंट करें';

  @override
  String get otomatikTaslakOlusturur => 'स्वचालित रूप से ड्राफ्ट बनाता है';

  @override
  String get yorumunuzuYazin => 'अपनी टिप्पणी लिखें...';

  @override
  String get lutfenBirHikayeSecin => 'कृपया एक कहानी चुनें.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'सशुल्क कहानी के रूप में प्रकाशित करें';

  @override
  String get degistir => 'परिवर्तन';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ उपयोगकर्ताओं को भाषाओं में गिनने के लिए अधिसूचना भेजी गई[चयनित भाषा]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'चलाने के लिए कोई फ़ाइल नहीं मिली';

  @override
  String get yoneticiPaneliniAc => 'एडमिन पैनल खोलें';

  @override
  String get siralama => 'क्रमबद्ध करें';

  @override
  String get henuzMesajinizYok => 'आपके पास अभी तक कोई संदेश नहीं है';

  @override
  String get str10801620Onerilir => '1080×1620 अनुशंसित';

  @override
  String get okumaHizi => 'पढ़ने की गति';

  @override
  String get lutfenEnAzBir =>
      'कृपया शीर्षक और घोषणा पाठ कम से कम एक भाषा में भरें।';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'रेफरल लिंक (यूआरएल - सभी भाषाओं के लिए सामान्य)';

  @override
  String get str14Gun2Hafta => '14 दिन (2 सप्ताह)';

  @override
  String get str10Bolum => '10 एपिसोड';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'अभी तक कोई लिंग डेटा नहीं है.';

  @override
  String get platformKurallariKullanimKosullari =>
      'प्लेटफ़ॉर्म नियम, उपयोग की शर्तें और गोपनीयता नीतियां।';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'गोलाकार अवतार जो आपकी कहानियों और टिप्पणियों में दिखाई देगा।';

  @override
  String get sehirDagilimi => '🏙️शहर वितरण';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'सभी उपयोगकर्ताओं को सूचना भेजता है.';

  @override
  String get tumHayaletVerileriSiler =>
      'सभी भूत डेटा को हटा देता है और काउंटरों को वास्तविक डेटा के साथ समन्वयित करता है।';

  @override
  String get altin => 'सोना';

  @override
  String get enCokBegenilen => 'सर्वाधिक पसंद किया गया';

  @override
  String get magazaUrunId => 'स्टोर उत्पाद आईडी';

  @override
  String get enFazla2Secenek => 'अधिकतम 2 विकल्प';

  @override
  String get kisaBirAltNot =>
      'आप एक संक्षिप्त फ़ुटनोट या संदर्भ जोड़ सकते हैं.';

  @override
  String get kapakResmiSec => 'कवर छवि का चयन करें';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'उपयोगकर्ताओं को दिखाया जाने वाला घोषणा पाठ...';

  @override
  String get buBolumuSilmekIstediginize =>
      'क्या आप वाकई इस अनुभाग को हटाना चाहते हैं? इस एक्शन को वापस नहीं किया जा सकता।';

  @override
  String get nasilYapilir => 'कैसे करें?';

  @override
  String get dileOzelBildirim => 'भाषा विशिष्ट सूचना';

  @override
  String get fotografYuklenemediE => 'फ़ोटो लोड करने में विफल: ई';

  @override
  String get yeniBolumOlusturulduVe =>
      'नया अनुभाग बनाया और लिंक किया गया: प्लेसहोल्डर शीर्षक';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'चैनल को अभी तक कोई संदेश नहीं भेजा गया है.';

  @override
  String get ozelBirArkaPlan =>
      'एक कस्टम पृष्ठभूमि फ़ोटो अपलोड करें या रंग ग्रेडिएंट कस्टमाइज़ करें।';

  @override
  String get yeniDuyuru => 'नई घोषणा';

  @override
  String get str90Gun3Ay => '90 दिन (3 महीने)';

  @override
  String get duyuruSilindi => 'घोषणा हटा दी गई है.';

  @override
  String get hataSnapshoterror => 'त्रुटि: स्नैपशॉट.त्रुटि';

  @override
  String get yorumGonderilemedi => 'टिप्पणी नहीं भेजी जा सकी.';

  @override
  String get duyuruyuSil => 'घोषणा हटाएँ';

  @override
  String get buHikayeyeIlkYorumu =>
      'इस कहानी पर टिप्पणी करने वाले पहले व्यक्ति बनें!';

  @override
  String get ilkBolumuYaz => 'पहला अध्याय लिखें';

  @override
  String get gelismisDuzenleyici => 'उन्नत संपादक';

  @override
  String get bildirimIcerigi => 'अधिसूचना सामग्री';

  @override
  String get bolumBasligi => 'अनुभाग शीर्षक...';

  @override
  String get buHikayeninTelifHaklari => 'इस कहानी का कॉपीराइट मेरा है.';

  @override
  String get coinMiktari1 => 'सिक्कों की मात्रा';

  @override
  String get sesEslemeleriKaydedildi => 'वॉयस मैच रिकॉर्ड किया गया!';

  @override
  String get str3YazarNotuAciklama => '3. लेखक का नोट/विवरण (वैकल्पिक)';

  @override
  String get kirpBaslangic => 'ट्रिम प्रारंभ';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'अपने कार्यों से पैसे कमाएँ, अपने लेखक का दर्जा बढ़ाएँ और कार्यक्रमों में भाग लें।';

  @override
  String get enCokOkunan => 'सर्वाधिक पढ़ा गया';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ बहुभाषी पॉप-अप घोषणा सफलतापूर्वक प्रकाशित!';

  @override
  String get sesliOkumaTts => 'जोर से पढ़ें (टीटीएस)';

  @override
  String get fiyatCurrencysym => 'कीमत (मुद्रा सिम)';

  @override
  String get onizleTest => 'पूर्वावलोकन (परीक्षण)';

  @override
  String get ceviriHatasiE => 'अनुवाद त्रुटि: ई';

  @override
  String get hataE => 'त्रुटि: ई';

  @override
  String get sesDosyasiSecilirkenHata => 'ऑडियो फ़ाइल चुनने में त्रुटि: e';

  @override
  String get konumAlinamadiE => 'स्थान प्राप्त करने में विफल: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'मरम्मत अनुक्रम डेटा सहेजें।';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ सभी उपयोगकर्ताओं तक सफलतापूर्वक पहुंचाया गया।';

  @override
  String get anaSayfayaDon => 'होम पेज पर लौटें';

  @override
  String get yeniSohbetBaslat => 'नई चैट प्रारंभ करें';

  @override
  String get satis => 'बिक्री';

  @override
  String get vazgec => 'रद्द करें';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'एक प्रभावशाली वाक्य या उद्धरण लिखें जो पाठकों का ध्यान आकर्षित करेगा।';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'विज्ञापन-मुक्त अनुभव, विशेष एपिसोड और बहुत कुछ के लिए अपग्रेड करें।';

  @override
  String get koleksiyonAdi => 'संग्रह का नाम...';

  @override
  String get yeniYorum => 'नई टिप्पणी';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'आपकी कहानी पाठकों को दिखाई देगी. क्या आप जारी रखना चाहते हैं?';

  @override
  String get kucult => 'कम करें';

  @override
  String get sistemOnarildiResult => '✅ सिस्टम की मरम्मत: परिणाम[';

  @override
  String get topluSistemMesaji => 'थोक सिस्टम संदेश';

  @override
  String get str365Gun1Yil => '365 दिन (1 वर्ष)';

  @override
  String get burasiHenuzBaglanmadi => 'यह स्थान अभी तक कनेक्टेड नहीं है!';

  @override
  String get dileOzelTopluBildirim => 'भाषा-विशिष्ट थोक अधिसूचना';

  @override
  String get mesajIcerigi => 'संदेश सामग्री';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'एपिसोड आप मास्टर वॉयस अभिनेताओं से सुन सकते हैं';

  @override
  String get ayarlarYakindaEklenecek => 'सेटिंग्स जल्द ही जोड़ दी जाएंगी';

  @override
  String get simdiYukselt => 'अभी अपग्रेड करें';

  @override
  String get yorumBegenisi => 'टिप्पणी पसंद है';

  @override
  String get oynatmaHatasiE => 'प्लेबैक त्रुटि: ई';

  @override
  String get gorselAfisUrlIstege => 'छवि/बैनर यूआरएल (वैकल्पिक - सामान्य)';

  @override
  String get hemenBaslayalim => 'आइए अब आरंभ करें!';

  @override
  String get gecersizGorselUrl => '⚠️अमान्य छवि URL';

  @override
  String get ileri => 'अगला';

  @override
  String get gumus => 'चाँदी';

  @override
  String get yazarlar => 'लेखक';

  @override
  String get siteyeDon => 'साइट पर लौटें';

  @override
  String get destekYaniti => 'समर्थन प्रतिक्रिया';

  @override
  String get kesifAkisindaAlintiPaylasin => 'खोज फ़ीड में उद्धरण साझा करें';

  @override
  String get str1HikayeBaglantisiIstege => '1. कहानी लिंक (वैकल्पिक)';

  @override
  String get usernameStreakGunSeri =>
      '@उपयोगकर्ता नाम • 🔥 स्ट्रीक डे सीरियल • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'मासिक रूप से स्वचालित रूप से नवीनीकृत';

  @override
  String get ornIncele => 'उदाहरणार्थ: समीक्षा';

  @override
  String get yetiskinIcerik18 => 'वयस्क सामग्री (18+)';

  @override
  String get yorumunuzGonderildi => 'आपकी टिप्पणी भेज दी गई है!';

  @override
  String get baskaBirHikayedenIlham => 'एक और कहानी से प्रेरित';

  @override
  String get baslikVeIcerikBos => 'शीर्षक और सामग्री खाली नहीं हो सकती!';

  @override
  String get lutfenOnceBirDilde =>
      'कृपया पहले शीर्षक और संदेश एक भाषा में लिखें, फिर स्वतः अनुवाद करें।';

  @override
  String get herkeseGonder => 'सभी को भेजें';

  @override
  String get kapakFotografi => 'कवर फ़ोटो';

  @override
  String get cikar => 'हटाएँ';

  @override
  String get henuzYasVerisiBulunmuyor => 'अभी तक कोई आयु डेटा नहीं है.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'शीर्षक (kभाषानाम[चयनितLangTab] ?? चयनितLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'कृपया एक उद्धरण या टीज़र टेक्स्ट दर्ज करें।';

  @override
  String get mesajiniz => 'आपका संदेश...';

  @override
  String get hataOlustuE => 'त्रुटि हुई: ई';

  @override
  String get bildirimlerGonderiliyor => '🚀 सूचनाएं भेजी जा रही हैं...';

  @override
  String get yalnizcaCodex => 'केवल कोडेक्स';

  @override
  String get toplulugunEnCokOkudugu =>
      'वे कहानियाँ जो समुदाय सबसे अधिक पढ़ता और चर्चा करता है';

  @override
  String get ortakliktanCikar => 'साझेदारी से बाहर निकलें';

  @override
  String get bolumKaydedildi => 'एपिसोड रिकॉर्ड किया गया';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'एक्सेस सिस्टम प्रशासन, मॉडरेशन, वित्त और शोकेस टूल।';

  @override
  String get alintilandi => 'उद्धृत';

  @override
  String get dahaFazlaGor => 'और देखें';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'विज़ार्ड से प्रारंभ करें (परिचय + 2 अंत)';

  @override
  String get str1Gun => '1 दिन';

  @override
  String get gorselGonder => 'छवि भेजें';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'कोई भी सदस्यता आवेदन लंबित नहीं है।';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ ऑडियो कहानियां और आख्यान';

  @override
  String get bolumSilindi => 'अनुभाग हटा दिया गया';

  @override
  String get ornHarikaHaber => 'उदाहरणार्थ: बढ़िया समाचार! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'अपनी कहानी विस्तृत करें और इसे दुनिया के साथ साझा करें';

  @override
  String get hikayeleriniKesfetYazVe =>
      'अपनी कहानियाँ खोजें, लिखें और साझा करें।';

  @override
  String get hikayeyiGoruntule => 'कहानी देखें';

  @override
  String get bildirimBasligi => 'अधिसूचना शीर्षक';

  @override
  String get ornYeniBolumYayinlandi =>
      'उदाहरण: नया एपिसोड जारी हो गया है, इसे अभी पढ़ें! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'समाज के नए चमकते लेखक';

  @override
  String get silinecek => 'हटा दिया जाएगा';

  @override
  String get buPaneleErismekIcin =>
      'इस पैनल तक पहुंचने के लिए आपको लॉग इन करना होगा।';

  @override
  String get str2AlintiTeaserMetni => '2. उद्धरण एवं टीज़र पाठ';

  @override
  String get henuzAktifOkurVerisi => 'अभी तक कोई सक्रिय पाठक डेटा नहीं है.';

  @override
  String get tirnakIcineAl => '❝ इसे उद्धरण चिह्नों में संलग्न करें';

  @override
  String get ornBolum4 => 'उदाहरण: अध्याय 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ बहुभाषी घोषणा अपडेट की गई!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ उपयोगकर्ता की गिनती अपडेट की गई, गुम प्रोफ़ाइल की मरम्मत की गई!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'उच्च अंक वाले छिपे हुए मोती खोजे जाने की प्रतीक्षा में हैं';

  @override
  String get fiyat => 'कीमत (\\)';

  @override
  String get kirpBitisSil => 'ट्रिम अंत (हटाएं)';

  @override
  String get kapsamliSistemOnarimi => 'व्यापक सिस्टम मरम्मत';

  @override
  String get romanVeyaOykuKurgusu => 'एक उपन्यास या लघु कहानी बनाएँ';

  @override
  String get str4GorselDegradeTasarimi => '4. दृश्य और ग्रेडिएंट डिज़ाइन';

  @override
  String get henuzBolumEklenmemis => 'अभी तक कोई अध्याय नहीं जोड़ा गया है.';

  @override
  String get lutfenBirAlintiVeya1 => 'कृपया एक उद्धरण या ब्लर्ब लिखें।';

  @override
  String get teaserPaylas => 'टीज़र साझा करें';

  @override
  String get monetizationAndResponsibilities =>
      'पैसा कमाना, खरीदारी और ज़िम्मेदारियाँ';

  @override
  String get voiceMappingsSaved => 'वॉयस मैच रिकॉर्ड किया गया!';

  @override
  String get storyLinkOptional => '1. कहानी लिंक (वैकल्पिक)';

  @override
  String get quoteTeaserTextTitle => '2. उद्धरण एवं टीज़र पाठ';

  @override
  String get writeCatchySentenceOrQuote =>
      'एक प्रभावशाली वाक्य या उद्धरण लिखें जो पाठकों का ध्यान आकर्षित करेगा।';

  @override
  String get authorNoteOptional => '3. लेखक का नोट/विवरण (वैकल्पिक)';

  @override
  String get addShortNoteOrContext =>
      'आप एक संक्षिप्त फ़ुटनोट या संदर्भ जोड़ सकते हैं.';

  @override
  String get imageAndGradientDesign => '4. दृश्य और ग्रेडिएंट डिज़ाइन';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'एक कस्टम पृष्ठभूमि फ़ोटो अपलोड करें या रंग ग्रेडिएंट कस्टमाइज़ करें।';

  @override
  String get copyrightBelongsToMe => 'इस कहानी का कॉपीराइट मेरा है.';

  @override
  String get matureContent18 => 'वयस्क सामग्री (18+)';

  @override
  String get storyContainsMatureContent => 'इस कहानी में वयस्क सामग्री है.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'विशेष श्रृंखला जिसे आप केवल कोडेक्स पर पढ़ सकते हैं';

  @override
  String get mostReadAndDiscussedStories =>
      'वे कहानियाँ जो समुदाय सबसे अधिक पढ़ता और चर्चा करता है';

  @override
  String get top10ReadStories => 'शीर्ष 10 सर्वाधिक पढ़ी गई कहानियाँ';

  @override
  String get audioStoriesAndNarrations => '🎙️ ऑडियो कहानियां और आख्यान';

  @override
  String get episodesNarratedByMasters =>
      'एपिसोड आप मास्टर वॉयस अभिनेताओं से सुन सकते हैं';

  @override
  String get magicAdventureSchoolUniverses =>
      'जादू, रोमांच, स्कूल और गहन ब्रह्मांड';

  @override
  String get newShiningAuthorsOfCommunity => 'समाज के नए चमकते लेखक';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'उच्च अंक वाले छिपे हुए मोती खोजे जाने की प्रतीक्षा में हैं';

  @override
  String get manageAccountSecurityPreferences =>
      'अपने खाते की सुरक्षा और उपयोगकर्ता प्राथमिकताएँ प्रबंधित करें।';

  @override
  String get earnFromWorksAndJoinEvents =>
      'अपने कार्यों से पैसे कमाएँ, अपने लेखक का दर्जा बढ़ाएँ और कार्यक्रमों में भाग लें।';

  @override
  String get platformRulesTermsPrivacy =>
      'प्लेटफ़ॉर्म नियम, उपयोग की शर्तें और गोपनीयता नीतियां।';

  @override
  String get accessAdminToolsAndFinance =>
      'एक्सेस सिस्टम प्रशासन, मॉडरेशन, वित्त और शोकेस टूल।';

  @override
  String get startNewStory => 'नई कहानी शुरू करें';

  @override
  String get createNovelOrStoryPlot => 'एक उपन्यास या लघु कहानी बनाएँ';

  @override
  String get shareQuoteInExploreFeed => 'खोज फ़ीड में उद्धरण साझा करें';

  @override
  String get supportReply => 'समर्थन प्रतिक्रिया';

  @override
  String get invalidImageUrlWarning => '⚠️अमान्य छवि URL';

  @override
  String get incomeHeader => 'आय';

  @override
  String get expenseHeader => 'जाता है';

  @override
  String get salesHeader => 'बिक्री';

  @override
  String get bulkSystemMessage => 'थोक सिस्टम संदेश';

  @override
  String get sendsNotificationToAllUsers =>
      'सभी उपयोगकर्ताओं को सूचना भेजता है.';

  @override
  String get languageSpecificBulkNotification => 'भाषा-विशिष्ट थोक अधिसूचना';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'यह यूजर्स की डिवाइस लैंग्वेज के मुताबिक इमोजी फ्लावर नोटिफिकेशन भेजता है।';

  @override
  String get updateRankings => 'रैंकिंग अपडेट करें';

  @override
  String get repairsRecordOrderData => 'मरम्मत अनुक्रम डेटा सहेजें।';

  @override
  String get comprehensiveSystemRepair => 'व्यापक सिस्टम मरम्मत';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'सभी भूत डेटा को हटा देता है और काउंटरों को वास्तविक डेटा के साथ समन्वयित करता है।';

  @override
  String get coverPhotoLabel => 'कवर फ़ोटो';

  @override
  String get coverPhotoDesc =>
      'बड़ी छवि जो आपकी प्रोफ़ाइल के शीर्ष पर दिखाई देगी. अनुशंसित: 1500x500px';

  @override
  String get profilePhotoLabel => 'प्रोफ़ाइल फ़ोटो';

  @override
  String get profilePhotoDesc =>
      'गोलाकार अवतार जो आपकी कहानियों और टिप्पणियों में दिखाई देगा।';

  @override
  String get silverTier => 'चाँदी';

  @override
  String get goldTier => 'सोना';

  @override
  String get payAction => 'भुगतान करें';

  @override
  String get deleteStoryPermanentlyDesc =>
      'इस एक्शन को वापस नहीं किया जा सकता। आपकी कहानी, उसके अध्याय और पात्र पूरी तरह से हटा दिए गए हैं।';

  @override
  String get sendAction => 'भेजें';

  @override
  String get quotedLabel => 'उद्धृत';

  @override
  String get likesLabel => 'जैसे';

  @override
  String get commentLikesLabel => 'टिप्पणी पसंद है';

  @override
  String get newReplyLabel => 'नया उत्तर';

  @override
  String get chaptersHeader => 'अनुभाग';

  @override
  String get appearanceHeader => 'देखें';

  @override
  String get libraryNav => 'पुस्तकालय';

  @override
  String get evetOkumaEkraninda => 'हाँ! पढ़ने वाली स्क्रीन पर';

  @override
  String get epikDunyalar => 'महाकाव्य संसार';

  @override
  String get kaldiginYerdenDevamEt => 'जहाँ आपने छोड़ा था वहाँ जारी रखें';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'समय एक भ्रम था; हम दो आत्माएं थीं जो उस भ्रम में खोई हुई थीं।';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'मूल्य निर्धारण सेटिंग संपादित करने के लिए, आपको पहले लेखक पोर्टल से एक सशुल्क मूल कार्य प्रकाशित करना होगा।';

  @override
  String get danAlmakGerekebilirVeya =>
      'आपको इसे मेनस्क्रीन या केवल मेनस्क्रीन से प्राप्त करने की आवश्यकता हो सकती है';

  @override
  String get sifremiUnuttum => 'अपना पासवर्ड भूल गये?';

  @override
  String get kalbimeDanisirim => 'मैं अपने दिल से सलाह लेता हूं';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'स्टोरी वर्ल्ड एक विशेष खंड है जो आपको कहानी के ब्रह्मांड का विवरण देने की अनुमति देता है। इसमें तीन टैब हैं:\\n\\n• पात्र: कहानी में पात्रों की प्रोफ़ाइल, विशेषताएं और रिश्ते।\\n• दुनिया और शब्दकोश: कहानी के लिए विशिष्ट शब्द, स्थान और अवधारणाएं।\\n• समयरेखा: कहानी में घटनाओं का कालानुक्रमिक क्रम।\\n\\nकहानी विवरण पृष्ठ पर।';

  @override
  String get tartismaCodex => 'चर्चा - कोडेक्स';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '\$अध्यायगणना अध्याय';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'लेखकत्व बैज त्रुटि: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'प्रदर्शन मेट्रिक्स';

  @override
  String get hikayeDiliniSecin => 'कहानी की भाषा चुनें';

  @override
  String get maceraVeKesif => 'साहसिक कार्य और अन्वेषण';

  @override
  String get baglanmadi => 'जुड़ा नहीं!';

  @override
  String get islemIptalEdildi => 'लेन-देन रद्द कर दिया गया है.';

  @override
  String get googlePlayStoreGuvenli => 'गूगल प्ले स्टोर सुरक्षित भुगतान';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs पंजीकृत उपयोगकर्ता';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'अंत समय प्रारंभ से पहले होना चाहिए!';

  @override
  String get kuslar => 'पक्षी';

  @override
  String get ispanya => 'स्पेन';

  @override
  String get ctrOrani => 'सीटीआर दर';

  @override
  String get premium => 'प्रीमियम\\';

  @override
  String get hizliGecildi => 'यह तेज़ था';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost सिक्कों के साथ अनलॉक करें';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'जोड़ा गया: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'पृष्ठभूमि संदेश हैंडलर त्रुटि: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'थोक खरीद छूट (संपूर्ण पुस्तक)';

  @override
  String get aytugCan => 'आयटग कैन';

  @override
  String get empatiVeSefkat => 'सहानुभूति और करुणा';

  @override
  String get yetersizBakiyeVeyaBir => 'अपर्याप्त धनराशि या कोई त्रुटि हुई है.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'यह अनुभाग केवल अपने ग्राहकों के लिए बनाएं.';

  @override
  String get codexCoinPackage => 'कोडेक्स सिक्का पैकेज';

  @override
  String get muzikZatenCaliyor => 'संगीत पहले से ही बज रहा है.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍ProfileCheckWrapper डिबग: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'बिक्री रिपोर्ट';

  @override
  String get subscriptionpricecoins => 'सदस्यता मूल्य सिक्के';

  @override
  String get goToProfileSettings =>
      'तुर्की, अंग्रेजी और अन्य समर्थित भाषाओं के बीच स्विच करने के लिए प्रोफ़ाइल > सेटिंग्स > भाषा पर जाएँ।';

  @override
  String get hakkimizda => 'हमारे बारे में';

  @override
  String get kategori => 'श्रेणी';

  @override
  String get guvendigimInsanlaraSorarim =>
      'मैं उन लोगों से पूछता हूं जिन पर मुझे भरोसा है';

  @override
  String get kalpCarpintisi => 'दिल की धड़कन';

  @override
  String get sistemTemaAyarlari => 'सिस्टम और थीम सेटिंग्स';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x स्पीड';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-\$प्लेटफॉर्म शुल्क सिक्के';
  }

  @override
  String get butonuylaErisebilirsiniz => 'आप इसे बटन से एक्सेस कर सकते हैं।';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'यदि आपको अपने इनबॉक्स में ईमेल नहीं दिखता है, तो कृपया अपना **स्पैम** फ़ोल्डर जांचें।';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg पहले';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'आप युद्ध में कौन सा हथियार चुनेंगे?';

  @override
  String get insanSesiniOnPlana => 'मानवीय आवाज़ को सामने लाता है';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'अपनी पहली कहानी बनाने के लिए';

  @override
  String get aylikAbonelik => 'मासिक सदस्यता';

  @override
  String get gonderiniYenidenPaylasti => '] आपकी पोस्ट पुनः साझा की गई.';

  @override
  String get elaraYilmaz => 'एलारा यिलमाज़';

  @override
  String populerAkisHatasiE(Object e) {
    return 'लोकप्रिय स्ट्रीम त्रुटि: $e';
  }

  @override
  String get istatistiklerPerformans => 'सांख्यिकी एवं प्रदर्शन';

  @override
  String get butonunuKullanin => 'बटन का प्रयोग करें.';

  @override
  String get morRuya => 'बैंगनी सपना';

  @override
  String get ruyalarindaNeGorursun => 'आप सपने में क्या देखते हैं?';

  @override
  String get liderBenYonetirim => 'नेता - मैं नेतृत्व करता हूं';

  @override
  String get studyoYankisi => 'स्टूडियो इको';

  @override
  String get yazarinMelekYatirimcisiOl => 'लेखक के देवदूत निवेशक बनें';

  @override
  String get str45CodexCoinsCredited =>
      'हर महीने आपके खाते में 45 कोडेक्स सिक्के स्वचालित रूप से जमा हो जाते हैं।';

  @override
  String get ustCubuktakiZilIkonundan =>
      'आप शीर्ष बार में घंटी आइकन से अपनी सूचनाओं तक पहुंच सकते हैं। आपको नए फॉलोअर्स, एपिसोड लाइक, कमेंट और मैच जैसी घटनाओं की सूचनाएं प्राप्त होंगी।';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'किसी एक प्रारूप को चुनकर अपने अध्याय लिखना शुरू करें। आप उन्नत रिच टेक्स्ट एडिटर के साथ अपने टेक्स्ट को प्रारूपित कर सकते हैं।';

  @override
  String get baskalariniKorumayaCalisirim =>
      'मैं दूसरों की रक्षा करने का प्रयास करता हूं';

  @override
  String get hikayeninBuKisminiHenuz =>
      'आपने कहानी का यह भाग अभी तक नहीं लिखा है...';

  @override
  String get digerBelirtilmemis => 'अन्य/अनिर्दिष्ट';

  @override
  String get hikayeTamamlandiMi => 'क्या कहानी पूरी हो गई है?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'प्रोफ़ाइल लाने में त्रुटि: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'आप प्रोफ़ाइल > सेटिंग्स > खाता प्रबंधन से अपना खाता स्थायी रूप से हटा सकते हैं। हटाने के लिए पासवर्ड सत्यापन आवश्यक है. यह क्रिया अपरिवर्तनीय है और आपकी सभी कहानियाँ, टिप्पणियाँ और डेटा स्थायी रूप से हटा दिए जाएंगे।';

  @override
  String get abonelikBasarili => 'सदस्यता सफल!';

  @override
  String get esi => 'पत्नी';

  @override
  String get sirlar => 'रहस्य';

  @override
  String get enKaliteliGorunumIcin =>
      'सर्वोत्तम गुणवत्ता वाले दृश्य के लिए, हम 1:1 अनुपात (वर्ग) और कम से कम 1080x1080px आकार वाली छवि चुनने की सलाह देते हैं।';

  @override
  String get rusca => '🇷🇺 रूसी (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'संक्षिप्त विवरण (सारांश/ब्लर्ब)';

  @override
  String get kalkisaSonOnSaniye =>
      'टेकऑफ़ तक दस सेकंड। मैंने तब तक पीछे मुड़कर नहीं देखा जब तक दुनिया नीचे एक छोटा सा नीला बिंदु नहीं बन गई। हम जीवित आखिरी लोग थे।';

  @override
  String get ogle => 'दोपहर';

  @override
  String get eserUcretlendirmesi => 'कार्य मूल्य निर्धारण';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays दिन';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'कहीं भी कनेक्ट नहीं है (चयन करने के लिए टैप करें)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'कहानी के एंजल इन्वेस्टर्स (बॉस वॉल)';

  @override
  String get yonetimPaneli => 'प्रशासन पैनल';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'सत्यापन ईमेल दोबारा भेजा गया है. कृपया अपना इनबॉक्स जांचें.';

  @override
  String get yeniProfilCercevenAktif => 'आपका नया प्रोफ़ाइल फ़्रेम सक्रिय है!';

  @override
  String get karanlikOrmanaDogruKossun => 'उसे अँधेरे जंगल की ओर भागने दो';

  @override
  String get yasSiniri => 'आयु सीमा';

  @override
  String get kategori1 => 'श्रेणी*';

  @override
  String get seftali => '🍑 आड़ू';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$सिक्के';
  }

  @override
  String get basarili => 'सफल';

  @override
  String get ispanyolcaEs => 'स्पैनिश (ईएस)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'सभी विज्ञापन हटा दिए गए, निर्बाध पढ़ने का अनुभव।';

  @override
  String get ortalamaOkunmaHikaye => 'औसत पठन/कहानियाँ';

  @override
  String get derinSulardaGecenBir => 'गहरे पानी में जीवित रहने का संघर्ष।';

  @override
  String get cevrimici => ') • ऑनलाइन';

  @override
  String get gecmistenSil => 'इतिहास से हटाएँ';

  @override
  String get sosyalMedyaBaglantilar => 'सोशल मीडिया और लिंक';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '\$अध्यायशीर्षक लाइव है! अभी पढ़ना शुरू करें.';
  }

  @override
  String get userProfileSynced => '👤 उपयोगकर्ता प्रोफ़ाइल समन्वयित';

  @override
  String get kapakResmi => 'कवर छवि';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '\$नाम - प्रोफ़ाइल - कोडेक्स';
  }

  @override
  String get yazili => 'लिखा हुआ';

  @override
  String get tartismaKonusu => 'चर्चा का विषय';

  @override
  String get googlePlayUzerinden => 'गूगल प्ले के माध्यम से';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle से सुनें - $widget.chapterTitle\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%\$छूट थोक छूट';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'पैराग्राफ.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'कहानी का शीर्षक';

  @override
  String get hizSpeed => 'गति';

  @override
  String get yeniMesajYaz => 'नया संदेश लिखें';

  @override
  String get yildizTozuGunlukleri => 'स्टारडस्ट क्रॉनिकल्स';

  @override
  String get affederimHerkesHataYapar =>
      'मुझे क्षमा करें, हर कोई गलतियाँ करता है';

  @override
  String get topluBildirimGonder => 'सामूहिक सूचना भेजें';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'प्रोफ़ाइल_तस्वीर_\$उपयोगकर्ताआईडी';
  }

  @override
  String get gizemliAdaIlkAdim => 'रहस्यमय द्वीप: पहला कदम';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'अधिसूचना की अनुमति दी गई!';

  @override
  String get magarayaSaklan => 'गुफा में छिप जाओ';

  @override
  String get arabic1 => 'अरबी';

  @override
  String get kitapOkurArastirmaYaparim =>
      'मैं किताबें पढ़ता हूं और शोध करता हूं।';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPriceूल्य सिक्के / अध्याय';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) दृश्य';
  }

  @override
  String get earnedcoins => 'अर्जित सिक्के';

  @override
  String get birHikayeninDetaySayfasinda => 'किसी कहानी के विस्तृत पृष्ठ पर';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'मैं अपने दोस्तों के साथ समय बिताता हूं';

  @override
  String get geriBildirimlerIletisim => 'प्रतिक्रिया एवं संपर्क';

  @override
  String get aylikAbonelikUcretiCodex =>
      'मासिक सदस्यता शुल्क (कोडेक्स सिक्का):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'थोक अधिसूचना हटाने में त्रुटि (कुछ पहले ही हटा दी गई होंगी): \\\$ई';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'आप बटन पर क्लिक करके एक नई कहानी बना सकते हैं। अपनी कहानी में शीर्षक, कवर छवि, श्रेणी, टैग और चरित्र जानकारी जोड़ें। फिर';

  @override
  String get satinAlmalarGeriYukleniyor => 'खरीदारी बहाल की जा रही है...';

  @override
  String get bolumlerHalinde => 'अनुभागों में';

  @override
  String get okumaEkranininAltKismindaki =>
      'आप रीडिंग स्क्रीन के नीचे टिप्पणी आइकन पर क्लिक करके एपिसोड पर टिप्पणी कर सकते हैं। आप पाठ में एक अनुच्छेद भी चुन सकते हैं और सीधे उस अनुभाग पर एक इनलाइन टिप्पणी छोड़ सकते हैं।';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ उपयोगकर्ता प्रोफ़ाइल समन्वयित करने में त्रुटि: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'साइलेंट सिंक आँकड़े त्रुटि: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'साप्ताहिक लीडरबोर्ड';

  @override
  String get toplamBegeni => 'कुल पसंद';

  @override
  String get okuyucuSeviyeGruplariRpg => 'पाठक स्तर समूह (आरपीजी)';

  @override
  String get ingilizceEn => 'अंग्रेजी (एन)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'एक ऐसे आविष्कार के साथ जिसने दुनिया बदल दी';

  @override
  String get mutluDonus => 'शुभ वापसी';

  @override
  String get terkSayisi => 'ड्रॉपआउट्स की संख्या';

  @override
  String get karanlikSular => 'डार्क वाटर्स';

  @override
  String get studyoMikseri => 'स्टूडियो मिक्सर';

  @override
  String get golgeSehir => 'छाया शहर';

  @override
  String get hikayeBasariylaYayinlandi => 'कहानी सफलतापूर्वक प्रकाशित!';

  @override
  String get zirveOdakClimax => 'शिखर सम्मेलन फोकस (चरमोत्कर्ष)';

  @override
  String get okumayaHazirMisin => 'क्या आप पढ़ने के लिए तैयार हैं?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'ऐसे सह-लेखक जोड़ें जिनके साथ आप अपनी कहानी लिख या संपादित कर सकें।';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'उपयोगकर्ता नाम परिवर्तन प्रतिबंधित हैं. \$दिनों के बाद आप नया नाम चुन सकते हैं.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'मैं बन गया ]! आप कौन से पात्र हैं? #कोडेक्स';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'जब मैं ब्रह्मांड के आखिरी किनारे पर खड़ा था, तो पीछे मुड़कर देखने के लिए कुछ भी नहीं बचा था।';

  @override
  String get kitaplar => 'किताबें';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 उपयोगकर्ता प्रोफ़ाइल कैश्ड: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'कोडेक्स कॉइन एक इन-ऐप आभासी मुद्रा है। आप निम्नलिखित तरीकों से कमाई कर सकते हैं:\\n\\n• दैनिक लॉगिन\\n• कहानियां पढ़ना\\n• टिप्पणी करना\\n• उपलब्धि बैज अर्जित करना\\n• लीडरबोर्ड पर उच्च रैंकिंग\\n\\nइसके अलावा कॉइन स्टोर\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'आप आइकन पर क्लिक करके लेखक को सिक्के की टिप भेज सकते हैं। यह लेखक का समर्थन करने का एक शानदार तरीका है।';

  @override
  String get tumVerileriToplarim => 'मैं सारा डेटा एकत्र करता हूं';

  @override
  String get matchBenzerOkumaZevklerine =>
      'मैच एक सामाजिक सुविधा है जो आपको समान पढ़ने की रुचि वाले अन्य पाठकों के साथ मेल खाने की सुविधा देती है। आप टिंडर जैसे स्वाइप इंटरफ़ेस के साथ अन्य उपयोगकर्ताओं को पसंद या पास कर सकते हैं। यदि कोई आपसी पसंद है, तो आपका मिलान किया जाएगा और आप सीधे चैट शुरू कर सकते हैं। आप फ़िल्टर सेटिंग्स के साथ अपनी पसंदीदा शैली और भाषा मानदंड निर्दिष्ट कर सकते हैं।';

  @override
  String get populer => 'लोकप्रिय';

  @override
  String get dunya => 'दुनिया';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'आपने अभी तक पाठक निर्णय नहीं जोड़ा है।\\nआप अधिकतम 2 अलग-अलग तरीकों से जोड़ सकते हैं।';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'ऑडियोप्लेयर नहीं बना सका: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'सदस्यता Google Play के माध्यम से प्रबंधित की जाती है। समाप्ति तिथि से कम से कम 24 घंटे पहले रद्द किए जाने तक यह स्वचालित रूप से नवीनीकृत हो जाएगा।';

  @override
  String get buyu => 'जादू';

  @override
  String get yuksekOnemliBildirimler => 'उच्च महत्वपूर्ण सूचनाएं';

  @override
  String get isimsiz => 'शीर्षकहीन';

  @override
  String get belcika => 'बेल्जियम';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'मूल्य निर्धारण सफलतापूर्वक अपडेट किया गया! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'आपने एक ईमेल संदेश भेजा है। अपने ईमेल पोस्टिंग (और स्पैम-ऑर्डनर) पर क्लिक करें और लिंक पर क्लिक करें।';

  @override
  String get degradeRengiSecin => 'ग्रेडिएंट रंग चुनें';

  @override
  String get yazardanOzel => '📖लेखक की ओर से विशेष';

  @override
  String get ozelLinkUrlHttps => 'कस्टम लिंक यूआरएल (https://...)';

  @override
  String get etiketler => 'टैग';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ सिस्टम की मरम्मत: \$परिणाम[';
  }

  @override
  String get hemenHareketeGecerim => 'मैं तुरंत कार्रवाई करूंगा';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'कहानी खोज त्रुटि: $e';
  }

  @override
  String get bildirim => 'अधिसूचना';

  @override
  String get hayattaEnOnemliDegerin =>
      'जीवन में आपका सबसे महत्वपूर्ण मूल्य क्या है?';

  @override
  String get buBolumSadeceYazarin =>
      'यह अनुभाग केवल लेखक के ग्राहकों के लिए विशिष्ट है। इसे पढ़ने के लिए आपको लेखक की सदस्यता लेनी होगी।';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] टिप्पणी का उत्तर दिया: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'लेखक को सिक्का टिप भेजने के लिए रीडिंग स्क्रीन में आइकन। यह\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ईमेल अभी तक सत्यापित नहीं किया गया है. कृपया अपने इनबॉक्स में लिंक पर क्लिक करें।';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'आपके द्वारा अवरोधित किए गए उपयोगकर्ताओं को सूचीबद्ध करें और प्रबंधित करें।';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'मैं उससे अपनी नजरें नहीं हटा पा रहा था. बारिश में सिर्फ हम दोनों थे और ऐसा लग रहा था जैसे समय रुक गया हो।';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'पॉडकास्ट स्टूडियो एक पेशेवर उपकरण है जो आपको अपनी कहानी को ऑडियो के साथ रिकॉर्ड करने की अनुमति देता है। आप ऑडियो रिकॉर्ड कर सकते हैं, उसे रोक सकते हैं, मार्कर जोड़ सकते हैं, गति समायोजित कर सकते हैं और अपनी रिकॉर्डिंग संपादित कर सकते हैं। रिकॉर्ड की गई ध्वनियों को आपकी कहानी के कुछ हिस्सों में ध्वनि कथन के रूप में जोड़ा जा सकता है।';

  @override
  String get sifirlamaMailiGonderilemedi => 'रीसेट ईमेल भेजने में विफल:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'त्रुटि: \$लॉग\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'हो गया!';

  @override
  String get instagramKullaniciAdi => 'इंस्टाग्राम उपयोगकर्ता नाम';

  @override
  String get reenviarEmailDeVerificaco => 'पुनः ई-मेल का सत्यापन भी करें';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'पृष्ठभूमि में प्राप्त संदेश: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'चैट निर्माण त्रुटि: कोई उपयोगकर्ता डेटा नहीं मिला';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- जन्मतिथि=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'बस ऑडियो प्लगइन नहीं मिला: $e';
  }

  @override
  String get profildekiKanalAdi => 'प्रोफ़ाइल में चैनल का नाम';

  @override
  String get yonet => 'प्रबंधित करें';

  @override
  String get yazarAdiVeyaKullanici => 'लेखक का नाम या उपयोगकर्ता नाम दर्ज करें';

  @override
  String get hikayeAyarlariMetaVerileri => 'कहानी सेटिंग्स और मेटाडेटा';

  @override
  String get toplulukGundemi => 'सामुदायिक एजेंडा';

  @override
  String get userProfileSynced1 => '✅ उपयोगकर्ता प्रोफ़ाइल समन्वयित';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'तर्क खोज त्रुटि: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'यदि आपकी कहानी पूरी हो गई है, तो इस विकल्प को चालू करें।';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'नौसिखिया';

  @override
  String get baslangicSecildiIlerletip => 'प्रारंभ चयनित. अग्रिम';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'एक बार पुष्टि करने के बाद, निर्दिष्ट राशि आपके वॉलेट से काट ली जाएगी। आपका समर्थन सीधे लेखक तक पहुंचता है!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'संगीत सेवा अनुपलब्ध - छोड़ दी गई।';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'इनपुट फ़ाइल नहीं मिली: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'आपके पास पहले से ही एक चैनल है. आप केवल एक चैनल बना सकते हैं.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ सर्वाधिक सक्रिय उपयोगकर्ता और पढ़ने का समय';

  @override
  String get toplamBolum => 'कुल अनुभाग';

  @override
  String get emailAdresineBirDogrulama =>
      'हमने ईमेल पर एक सत्यापन लिंक भेजा है। कृपया अपना इनबॉक्स (और स्पैम) जांचें और लिंक पर क्लिक करें।';

  @override
  String get isiHaritasi => 'हीटमैप';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'इंटरैक्टिव कहानियों में, पाठक अपनी पसंद से कहानी की दिशा निर्धारित करते हैं।';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'लेखक अपने बंद अनुभागों से सिक्के की कुछ आय को वास्तविक धन में परिवर्तित कर सकते हैं। आप अपनी वॉलेट स्क्रीन पर अपनी सकल कमाई, कर कटौती और शुद्ध कमाई देख सकते हैं। न्यूनतम राशि तक पहुंचने पर आप निकासी अनुरोध बना सकते हैं।';

  @override
  String get favoriRepligimOldu => 'यह मेरी पसंदीदा लाइन बन गई';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'घोषणा पाठ ($kLanguageNamesाषानाम[चयनितLangTab] ?? चयनितLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice सिक्के';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'हज़ारों मूल कहानियाँ पढ़ें, अपनी दुनिया लिखें और पाठकों के एक बड़े समुदाय के साथ बातचीत करें।';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesमिनट पहले';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'त्रुटि उपयोगकर्ता प्रोफ़ाइल: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'जब आप किसी खतरे का सामना करते हैं तो आपकी पहली प्रतिक्रिया क्या होती है?';

  @override
  String get maincharacters => 'मुख्य पात्र';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ शहर और देश वितरण';

  @override
  String get deniseFrancais => 'डेनिस (फ़्रांसीसी)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'सांख्यिकी, बिक्री, निकासी अनुरोध, लेखक पुष्टिकरण, स्टोरफ्रंट और सिस्टम सेटिंग्स सहित सभी प्रशासनिक उपकरणों तक पहुंचें।';

  @override
  String get kelimelerDiplomasiEnIyi => 'शब्द - कूटनीति सबसे अच्छा हथियार है';

  @override
  String get barisGetirenBirLider => 'एक ऐसे नेता के रूप में जो शांति लाता है';

  @override
  String get abonelikBasvurulari => 'सदस्यता आवेदन';

  @override
  String get icerikBos => 'सामग्री खाली है...';

  @override
  String get silver => 'चाँदी';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'उपयोगकर्ता_प्रोफ़ाइल_$userId';
  }

  @override
  String get finansalGelirPipeline => 'वित्तीय आय पाइपलाइन';

  @override
  String get emojiEkleHizliDokun => 'इमोजी जोड़ें (त्वरित टैप):';

  @override
  String get ortalamaBegeniHikaye => 'औसत पसंद/कहानियाँ';

  @override
  String get murdum => '🌙बेर';

  @override
  String get epostamiDogruladim => 'मैंने अपना ईमेल सत्यापित किया';

  @override
  String get buEserUcretsizdirGelir =>
      'यह कार्य निःशुल्क है. राजस्व आँकड़े देखने के लिए, आपको सेटिंग पैनल से उत्पाद को प्रीमियम/भुगतान करना होगा।';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price सिक्कों के लिए सभी अध्याय अनलॉक करें? (20% छूट!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'कंप्लीटप्रोफ़ाइलस्क्रीन में उपयोगकर्ता काउंटर लाने में विफल: $e';
  }

  @override
  String get inceleniyor => 'समीक्षाधीन';

  @override
  String get premiumUyeliginizAktif => 'आपकी प्रीमियम सदस्यता सक्रिय है!';

  @override
  String get enPopuler => 'सर्वाधिक लोकप्रिय';

  @override
  String get ispremium => 'प्रीमियम है';

  @override
  String get bizeUlasin => 'हमसे संपर्क करें';

  @override
  String get sesiTakipEt => 'आवाज का पालन करें';

  @override
  String get startingCharacterSession => '🤖 चरित्र सत्र प्रारंभ...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'प्रोफ़ाइल लोड करने में त्रुटि: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'आप इन-ऐप मैसेजिंग के माध्यम से अन्य उपयोगकर्ताओं के साथ एक-पर-एक चैट कर सकते हैं। आप सामुदायिक चैनलों से जुड़कर समूह चैट में भी भाग ले सकते हैं। चैनल विशिष्ट विषयों के इर्द-गिर्द व्यवस्थित किए जाते हैं।';

  @override
  String get yeniKesifler => '✨ नई खोजें';

  @override
  String get okumaAlaniGenisligi => 'पढ़ने के क्षेत्र की चौड़ाई';

  @override
  String kesfetHatasiE(Object e) {
    return 'त्रुटि खोजें: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'लीडरबोर्ड विभिन्न मेट्रिक्स के अनुसार लेखकों को रैंक करता है:\\n\\n• शब्द गणना\\n• कार्यों की संख्या\\n• पढ़ने की संख्या\\n• अध्यायों की संख्या\\n• समीक्षा स्कोर\\n• टिप्पणियों की संख्या\\n• अनुयायियों की संख्या\\n\\nआप विभिन्न मेट्रिक्स का चयन करके फ़िल्टर कर सकते हैं। शीर्ष 3 उपयोगकर्ताओं को विशेष रूप से पोडियम पर प्रदर्शित किया जाता है।';

  @override
  String get bolumBasinaUcret => 'प्रति एपिसोड कीमत';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays दिन पहले';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) कोडेक्स कॉइन के साथ एक समर्थक बनें';
  }

  @override
  String get codexTarziYorumlar => 'कोडेक्स शैली टिप्पणियाँ';

  @override
  String get uyariDallananHikayelerYazmak =>
      'चेतावनी: शाखाओं वाली कहानियाँ लिखने के लिए गंभीर फोकस और योजना की आवश्यकता होती है। यह एक बहुत ही कठिन प्रजाति है. केवल अनुभवी लेखकों के लिए अनुशंसित।';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'आप रीडिंग स्क्रीन पर टूलबार में स्पीकर आइकन पर क्लिक करके रीडिंग अलाउड मोड को चालू कर सकते हैं। ऐप आपको अनुभाग को ज़ोर से पढ़कर सुनाता है। आप पढ़ने की गति और वॉल्यूम को समायोजित कर सकते हैं। आपकी प्रगति स्वचालित रूप से सहेजी जाती है.';

  @override
  String get kategoriOlustur => 'श्रेणी बनाएं';

  @override
  String get premiumexpirydate => 'प्रीमियमसमाप्ति तिथि';

  @override
  String get premiumSubscriptionProductNot =>
      'प्रीमियम सदस्यता उत्पाद नहीं मिला';

  @override
  String get buOzellikSuAn =>
      'यह सुविधा वर्तमान में व्यवस्थापक द्वारा अक्षम कर दी गई है.';

  @override
  String get premiumBenefits => 'प्रीमियम लाभ';

  @override
  String get katiliSimdiAnladim => 'मैं अब हत्यारे को समझ गया हूं';

  @override
  String get gemiSeniFarkEtti =>
      'जहाज़ ने तुम्हें देखा! आप सुरक्षित रूप से अपने परिवार और घर से मिल गए।';

  @override
  String get onceki => 'पिछला';

  @override
  String get satirAraligi => 'पंक्ति रिक्ति';

  @override
  String get str0Bolum => '] ?? 0 धारा';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'आप बटन पर क्लिक करके अपना उपयोगकर्ता नाम, जीवनी, प्रोफ़ाइल और कवर फ़ोटो अपडेट कर सकते हैं।';

  @override
  String baslatmaHatasiE(Object e) {
    return 'आरंभीकरण त्रुटि: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'खरीदारी बहाल नहीं की जा सकी: $e';
  }

  @override
  String get guncellendi => 'अद्यतन किया गया';

  @override
  String get ozetBlurb => 'सारांश / ब्लर्ब';

  @override
  String get henuzAktifVeyaKayitli =>
      'अभी तक कोई सक्रिय या पंजीकृत घोषणा नहीं है';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'कोडेक्स एआई आपको कहानी के पात्रों के साथ एआई-संचालित चैट करने की अनुमति देता है। एआई मॉडल सीधे आपके डिवाइस (जेम्मा 2बी) पर काम करता है, इसके लिए इंटरनेट की आवश्यकता नहीं होती है और आपका डेटा आपके डिवाइस से बाहर नहीं जाता है। आप कहानी विवरण पृष्ठ से चरित्र चैट तक पहुंच सकते हैं।';

  @override
  String get gencKizEdebiyati => 'युवा लड़कियों का साहित्य';

  @override
  String get coinbalance => 'सिक्का संतुलन';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'ऑडियो अनुभाग: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'सभी देखें >';

  @override
  String get bilgiler => 'सूचना';

  @override
  String get aksam => 'शाम';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'पासवर्ड रीसेट लिंक प्राप्त करने के लिए अपना ईमेल पता दर्ज करें।';

  @override
  String bolumlerChapterslength(int count) {
    return 'अध्याय ($count\$अध्याय.लंबाई)';
  }

  @override
  String get bilinmiyor => 'अज्ञात';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'अपने पाठकों, इंटरैक्शन और अपनी कहानी के विकास चार्ट की जांच करें।';

  @override
  String get kaydirarakHikayeKesfet => 'स्वाइप करके कहानियाँ खोजें';

  @override
  String get dil => 'भाषा*';

  @override
  String audioSetupHatasiE(Object e) {
    return 'ऑडियो सेटअप त्रुटि: $e';
  }

  @override
  String get estetikOkumaTemalari => 'सौंदर्यपरक पठन विषय-वस्तु';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] ने उनकी पोस्ट पर टिप्पणी की: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'साहित्य और कल्पना की डिजिटल दुनिया';

  @override
  String get vitrinIcerik => 'शोकेस और सामग्री';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'ऑडियो एपिसोड: \$अध्यायशीर्षक ??';
  }

  @override
  String get yonetimMenusu => 'प्रबंधन मेनू';

  @override
  String get ozelKoleksiyonlar => 'विशेष संग्रह';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'एक टैग टाइप करें और एंटर करें';

  @override
  String badgeResetHatasiE(Object e) {
    return 'बैज रीसेट त्रुटि: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '\$कहानीशीर्षक - नया अध्याय!';
  }

  @override
  String get characterThoughts => 'चरित्र विचार';

  @override
  String get userprofilepic => 'उपयोगकर्ता प्रोफ़ाइल चित्र';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. अध्याय';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName चर्चा - कोडेक्स';
  }

  @override
  String get fiyatUsd => 'कीमत (\$ USD)';

  @override
  String get gunBatimi => 'सूर्यास्त';

  @override
  String get netKazanc => 'शुद्ध कमाई';

  @override
  String get onceAnalizEderim => 'मैं पहले विश्लेषण करता हूं';

  @override
  String get kapiCalma => 'दरवाज़ा खटखटाना';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'जब सारे दरवाज़े बंद हो गए तो खिड़कियों से तारे चमकने लगे।';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'बेस्टएटिगुंग्स-ई-मेल एरन्यूट गेसेंडेट। बिटे उबरप्रुफेन सी इह्रेन पोस्टिंगैंग।';

  @override
  String get str45Yas => 'उम्र 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'अपना शेष ट्रैक करें और अपने भुगतान अनुरोध प्रबंधित करें।';

  @override
  String get kapagiDegistir => 'कवर बदलें';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple लॉगिन त्रुटि: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'संपूर्ण प्रोफ़ाइल सहेजने में त्रुटि: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [डायग्नोस्टिक] प्रोफाइलचेकरैपर -> रिटर्निंग ऑथस्क्रीन';

  @override
  String get abonelereOzelAvantajlar => 'सब्सक्राइबर्स के लिए विशेष लाभ:';

  @override
  String get cinsiyetDagilimi => 'लिंग वितरण';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 विशेष बॉस बैज जो टिप्पणियों और प्रोफ़ाइल में चमकता है';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'प्लेयर डिस्पोज़ एरर: $e';
  }

  @override
  String get youCanCreateReading =>
      'आप अपनी प्रोफ़ाइल या एक्सप्लोर अनुभाग से पठन सूचियाँ बना सकते हैं। अन्य उपयोगकर्ताओं के साथ साझा करने के लिए थीम आधारित संग्रह बनाएं (उदाहरण के लिए,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'संपादक लोडिंग त्रुटि: $e';
  }

  @override
  String get yazarStudyosu => 'लेखक स्टूडियो';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'इस बारे में जानें कि आपका डेटा कैसे संसाधित किया जाता है।';

  @override
  String get yoneticiPaneliCodex => 'एडमिन पैनल - कोडेक्स';

  @override
  String get aliciBulunamadi => 'खरीदार नहीं मिला';

  @override
  String get buHikayeyiVeDiger =>
      'इस कहानी और अन्य अध्यायों को पढ़ने के लिए, कृपया अपने कोडेक्स खाते में लॉग इन करें।';

  @override
  String get hikayeSayfasindaki => '👑 कहानी पृष्ठ पर';

  @override
  String get epostaniziDogrulayin => 'अपना ईमेल सत्यापित करें';

  @override
  String get yanitAlinamadi => 'कोई प्रतिक्रिया नहीं मिली.';

  @override
  String paylasimHatasiE(Object e) {
    return 'साझा करने में त्रुटि: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'सदस्यता सेटिंग प्रबंधित करें';

  @override
  String bolumI1(Object i) {
    return 'अनुभाग $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'चैट इंजन प्रारंभ होने में विफल रहा. कृपया एप्लिकेशन को बंद करके और खोलकर पुनः प्रयास करें।';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 प्रोफाइलचेकवापर डीबग: प्रदाताडेटा=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'कोडेक्स प्रीमियम मासिक सदस्यता के साथ निम्नलिखित लाभ प्रदान करता है:\\n\\n• विज्ञापन-मुक्त अनुभव\\n• हर महीने 45 कोडेक्स सिक्के\\n• आपकी प्रोफ़ाइल और टिप्पणियों पर विशेष प्रीमियम बैज\\n\\nसदस्यता Google Play के माध्यम से प्रबंधित की जाती है।';

  @override
  String get emailDeVerificacoReenviado =>
      'पुनः प्राप्त ईमेल सत्यापन. प्रवेश द्वार की जाँच करें.';

  @override
  String get francais => 'फ़्रेंच';

  @override
  String get yetersizCodexCoinBakiyesi => 'अपर्याप्त कोडेक्स सिक्का संतुलन।';

  @override
  String get bolumdekiDigerOkurlar => 'अनुभाग में अन्य पाठक';

  @override
  String get kategorisiz => 'अवर्गीकृत';

  @override
  String get yasGruplari => 'आयु समूह';

  @override
  String get monthlySubscriptionFeeCodex =>
      'मासिक सदस्यता शुल्क (कोडेक्स सिक्का):';

  @override
  String get isaret => 'संकेत';

  @override
  String get parazitFiltresi => 'शोर फ़िल्टर';

  @override
  String paragrafIndex1(int index) {
    return 'पैराग्राफ #$index';
  }

  @override
  String get wennSieDieEmail =>
      'यदि आपके ईमेल पोस्टिंग में कोई ई-मेल नहीं है, तो आपको केवल **स्पैम/जंक-ऑर्डनर** प्राप्त करना होगा।';

  @override
  String get dengeliAkis => '🟢संतुलित प्रवाह';

  @override
  String get okumaEkranindaBirMetin =>
      'रीडिंग स्क्रीन पर, टेक्स्ट के एक टुकड़े को लंबे समय तक दबाकर उसका चयन करें';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'आप कहानी विवरण पृष्ठ पर डाउनलोड बटन पर क्लिक करके कहानी को अपने डिवाइस में सहेज सकते हैं। डाउनलोड की गई कहानियाँ बिना इंटरनेट कनेक्शन के पढ़ी जा सकती हैं। आप लाइब्रेरी > डाउनलोड टैब से डाउनलोड की गई सभी कहानियों तक पहुंच सकते हैं।';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'स्ट्रीम का अनुसरण करें त्रुटि: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'मैं स्थिति का विश्लेषण करता हूं और यह समझने की कोशिश करता हूं कि ऐसा क्यों है';

  @override
  String get ilkYorumuSenYaz => 'टिप्पणी करने वाले पहले व्यक्ति बनें! ✨';

  @override
  String get erisimi => 'पहुंच';

  @override
  String get codexcoins => 'कोडेक्स सिक्के';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'प्रामाणिक स्थिति जाँच त्रुटि: $e';
  }

  @override
  String get eBasin => 'दबाएँ.';

  @override
  String get kaydetVeUygula => 'सहेजें और लागू करें';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '\$टिप्पणीगिनती टिप्पणी';
  }

  @override
  String get biyografiHakkimda => 'जीवनी / मेरे बारे में';

  @override
  String get kararlilikVeGuc => 'दृढ़ संकल्प और शक्ति';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'प्रारंभिक चरण में कहानी का समर्थन करें और विशेष विशेषाधिकार प्राप्त करें!';

  @override
  String get characteranalysis => 'चरित्रविश्लेषण';

  @override
  String get edebiEstetikYaziTipleri => 'साहित्यिक एवं सौन्दर्यपरक फ़ॉन्ट्स';

  @override
  String paragraphsidxviews(Object idx) {
    return 'पैराग्राफ.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) मिनट / उपयोगकर्ता';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸स्पेनिश (एस्पैनॉल)';

  @override
  String get pasif => 'निष्क्रिय';

  @override
  String get studyodanCik => 'स्टूडियो छोड़ें?';

  @override
  String get hedefKitleyiSecin => 'लक्षित दर्शक चुनें';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'मैं मुकाबला करता हूं, सीधे बोलता हूं';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory्रेणी ($stories.length परिणाम)';
  }

  @override
  String get takipEdiliyor => 'अनुसरण किया जा रहा है';

  @override
  String get premiumAvantajlari => 'प्रीमियम लाभ';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'हमारे द्वारा चिह्नित स्थानों को छूकर आप तुरंत लिखना शुरू कर सकते हैं!';

  @override
  String get isminiSuAnGeri => 'आप अभी अपना नाम वापस पा सकते हैं।';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(पसंद) पसंद';
  }

  @override
  String get henuzYeniBirAktivite => 'अभी तक कोई नई गतिविधियाँ नहीं हैं।';

  @override
  String get str3544Yas => '35 - 44 वर्ष';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'अपने अध्यायों को नियमित रूप से प्रकाशित करने और अपने पाठकों की टिप्पणियों का जवाब देने से आपकी कहानी की खोज दर 60% बढ़ जाती है।';

  @override
  String get gecersizDugum => 'अमान्य नोड!';

  @override
  String get okuyucuSayfasi => 'पाठक पृष्ठ';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ कैश क्लियरऑल त्रुटि: $e';
  }

  @override
  String get isprofilesetupdone => 'प्रोफ़ाइलसेटअप हो गया है';

  @override
  String get kategoriyiYenidenAdlandir => 'श्रेणी का नाम बदलें';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'सत्यापन ईमेल पुनः भेजें';

  @override
  String get authorispremium => 'लेखकप्रीमियम है';

  @override
  String get llBeDirectedTo => 'कॉइन स्टोर की ओर निर्देशित किया जाएगा।';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'एडमिन पैनल केवल सिस्टम प्रशासकों के लिए उपलब्ध है। आपको इस पेज को एक्सेस करने की अनुमति नहीं है।';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'उपयोगकर्ता पोस्ट लाने में त्रुटि: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 वर्ष पहले';
  }

  @override
  String get paragraphindex => 'पैराग्राफ इंडेक्स';

  @override
  String get yeniPaketEkle => 'नया पैकेज जोड़ें';

  @override
  String get coin => 'सिक्का';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'रीलों प्रारूप में कहानियों के सबसे आकर्षक उद्धरण और ऑडियो ट्रेलर देखें और सुनें।';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName ने एक नई कहानी प्रकाशित की: $storyTitle';
  }

  @override
  String get buycoins => 'सिक्के खरीदें';

  @override
  String get henriFrancais => 'हेनरी (फ़्रांसीसी)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'सिस्टम प्रबंधन एवं नियंत्रण स्टेशन';

  @override
  String get hikayeBulunamadi => 'कोई कहानी नहीं मिली.';

  @override
  String get italyancaIt => 'इतालवी (आईटी)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'राजस्व टिप: आपकी रूपांतरण दर $conversionRate.toStringAsFixed(1)% है! शुद्ध आय को लगभग 60% तक बढ़ाने के लिए अध्याय मूल्य निर्धारण को 5 से 8 सिक्कों तक समायोजित करने पर विचार करें।';
  }

  @override
  String get karakterAdiYazipEnter => 'कैरेक्टर का नाम टाइप करें और एंटर करें';

  @override
  String get arapca => '🇸🇦 अरबी (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'क्या आप $price सिक्कों के साथ सभी अध्यायों को अनलॉक करना चाहते हैं? (20% छूट!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'लेखन स्टूडियो - कोडेक्स';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'पासवर्ड नहीं बनाया जा सका: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice सिक्का / अध्याय';
  }

  @override
  String get bildirimlerCodex => 'सूचनाएं - कोडेक्स';

  @override
  String get okumaModuTercihi => 'रीडिंग मोड वरीयता';

  @override
  String get ilkBolumeTiklaVe =>
      'पहले अध्याय पर क्लिक करें और अपनी कहानी बताना शुरू करें।';

  @override
  String get istatistik => 'सांख्यिकी';

  @override
  String get suresiDoldu => 'समाप्त हो गया';

  @override
  String get epostaGonder => 'ईमेल भेजें';

  @override
  String get newProfileFrameUnlocked => 'नया प्रोफ़ाइल फ़्रेम अनलॉक किया गया!';

  @override
  String get coinMagazasiCodex => 'सिक्का भंडार - कोडेक्स';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length को संग्रह में जोड़ा गया';
  }

  @override
  String get sistemDuyurusu => 'सिस्टम घोषणा';

  @override
  String get hikayeOzeti => 'कहानी सारांश';

  @override
  String get spirituel => 'आध्यात्मिक';

  @override
  String get herAyHesabinizaOtomatik =>
      'हर महीने आपके खाते में 45 कोडेक्स सिक्के स्वचालित रूप से जुड़ जाते हैं।';

  @override
  String get henuzCody => 'कोड़ी अभी तक';

  @override
  String get sagUstMenudekiCekmece => 'शीर्ष दाएँ मेनू में दराज मेनू से';

  @override
  String get oGeceSokakLambalari =>
      'उस रात स्ट्रीट लाइटें कभी नहीं बुझीं। लेकिन अँधेरा पहले से कहीं अधिक गहरा था। मुझे नहीं पता था कि मेरा क्या इंतज़ार कर रहा है...';

  @override
  String get ingilizceEnglish => '🇬🇧अंग्रेजी';

  @override
  String get goToProfileSettings1 =>
      'अपने खाते को स्थायी रूप से हटाने के लिए प्रोफ़ाइल > सेटिंग्स > खाता प्रबंधन पर जाएँ। पासवर्ड सत्यापन आवश्यक है. इस कार्रवाई को पूर्ववत नहीं किया जा सकता और यह आपकी सभी कहानियों, टिप्पणियों और डेटा को स्थायी रूप से हटा देगा।';

  @override
  String get birDildeYazinTek =>
      'एक भाषा में लिखें और एक क्लिक से इसका स्वचालित रूप से सभी भाषाओं में अनुवाद हो जाएगा।';

  @override
  String get yourPremiumMembershipIs => 'आपकी प्रीमियम सदस्यता सक्रिय है!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [डायग्नोस्टिक] प्रोफाइलचेकवापर.बिल्ड: उपयोगकर्ता=\$उपयोगकर्ता?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'प्रोफ़ाइल चित्र चयन त्रुटि: $e';
  }

  @override
  String get editorunSeckileri => 'संपादक की पसंद';

  @override
  String get begeniOrani => 'दर की तरह';

  @override
  String get someChaptersInOriginal =>
      'मूल श्रृंखला की कहानियों में कुछ अध्याय लॉक हो सकते हैं। आप सिक्के खर्च करके उन्हें अनलॉक कर सकते हैं। जब आप किसी बंद अध्याय पर टैप करते हैं, तो आवश्यक सिक्के की राशि प्रदर्शित होती है। यदि आप नहीं करते';

  @override
  String get kaderiniSec => 'अपना भाग्य चुनें';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'अधिसूचना सहेजने में त्रुटि: $e';
  }

  @override
  String get yazarBulunamadi => 'लेखक नहीं मिला.';

  @override
  String get diplomatikBirSekildeCozum =>
      'मैं कूटनीतिक तरीके से समाधान निकालूंगा.\'';

  @override
  String userProfileSyncError(Object e) {
    return '❌ उपयोगकर्ता प्रोफ़ाइल सिंक त्रुटि: $e';
  }

  @override
  String get hizliEmojiEkle => 'त्वरित इमोजी जोड़ें:';

  @override
  String get latestversion => 'नवीनतम संस्करण';

  @override
  String get buKanalUygulamaIci => 'यह चैनल इन-ऐप अलर्ट के लिए है।';

  @override
  String get kilicDogrudanVeGuclu => 'तलवार - सीधी और शक्तिशाली';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ उपयोगकर्ता प्रोफ़ाइल लोड करने में त्रुटि: $e';
  }

  @override
  String get suresiz => 'अनिश्चित काल तक';

  @override
  String get duyurular => 'घोषणाएँ';

  @override
  String get bilinmeyenYazar => 'अज्ञात लेखक';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'आप अपने प्रोफ़ाइल पृष्ठ या एक्सप्लोर अनुभाग से पठन सूचियाँ बना सकते हैं। आप विषयगत सूचियाँ तैयार कर सकते हैं और उन्हें अन्य उपयोगकर्ताओं (जैसे) के साथ साझा कर सकते हैं।';

  @override
  String get gizliSehir => 'गुप्त शहर';

  @override
  String get toUpdateYourUsername =>
      'अपना उपयोगकर्ता नाम, जीवनी, प्रोफ़ाइल फ़ोटो और कवर छवि अपडेट करने के लिए।';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount सिक्का';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'पेड़ों से आती अजीब सी आवाजें आपको डरा देती हैं। आप क्या करेंगे?';

  @override
  String get kesfetCodex => 'डिस्कवर - कोडेक्स';

  @override
  String get cevriliyor => 'अनुवाद हो रहा है...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned्जित सिक्के';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'कीमत ($currencySym)';
  }

  @override
  String get grossCoins => 'सकल सिक्के';

  @override
  String get linkDeRedefinicoEnviado =>
      'ईमेल के लिए पुनः परिभाषा लिंक करें। स्पैम का सत्यापन.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'प्रियजनों के साथ शांतिपूर्ण जीवन';

  @override
  String get immersifKaydirma => 'इमर्सिव शिफ्ट';

  @override
  String get platformPayi30 => 'प्लेटफ़ॉर्म शेयर (30%)';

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
  String get issizSahil => 'सुनसान किनारा';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'प्रोफ़ाइल_तस्वीर_$currentUserId';
  }

  @override
  String get kagit => '📄कागज़';

  @override
  String get ozetHizliAksiyon => 'सारांश एवं त्वरित कार्रवाई';

  @override
  String get profilEkraninizda => 'आपकी प्रोफ़ाइल स्क्रीन पर';

  @override
  String get enCokBegeniAlan => 'सर्वाधिक पसंदीदा लेखक';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'थोक संदेश';

  @override
  String get ask => '#प्यार';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '\$शीर्षक - प्रबंधित करें - कोडेक्स';
  }

  @override
  String get silindi => ']!) (हटाया गया)';

  @override
  String get etkilesim => 'बातचीत';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - डिस्कवर - कोडेक्स';
  }

  @override
  String get matchprofile => 'मिलान प्रोफ़ाइल';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'आपके पास कोई प्रकाशित कहानी नहीं है. कोड़ी भी स्वतंत्र रूप से';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'आप बटन का उपयोग करके अपने इच्छित किसी भी लेखक को आमंत्रित कर सकते हैं।';

  @override
  String get platformOzeti => 'मंच सारांश';

  @override
  String get sessizOkumaOdasiSilent => 'साइलेंट रीडिंग रूम (साइलेंट लाउंज)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'नमस्ते, मैं $characterName हूँ। यह मेरी आवाज है.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'आप प्रोफ़ाइल > सेटिंग्स > भाषा अनुभाग में तुर्की, अंग्रेजी या अन्य समर्थित भाषाओं के बीच एप्लिकेशन भाषा बदल सकते हैं।';

  @override
  String get kesifAkisi => 'डिस्कवरी स्ट्रीम';

  @override
  String get str14GunlukOkumaGrafigi => '14 दिन का पठन चार्ट';

  @override
  String get marsGunlukleri => 'मंगल इतिहास';

  @override
  String get ruscaRu => 'रूसी (आरयू)';

  @override
  String get str2534Yas => '25 - 34 वर्ष';

  @override
  String get sikSorulanSorular => 'अक्सर पूछे जाने वाले प्रश्न';

  @override
  String get sicakKumlarVeUcsuz =>
      'गर्म रेत और अंतहीन समुद्र... क्षितिज पर एक छाया है।';

  @override
  String get toplamOkunma => 'कुल पढ़ा गया';

  @override
  String genderprofiledata(Object profileData) {
    return '- लिंग=\$_प्रोफ़ाइलडेटा![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'लेखक की सदस्यता लेने के लिए, कृपया कोडेक्स मोबाइल एप्लिकेशन के माध्यम से सदस्यता लें।';

  @override
  String get tiktokKullaniciAdi => 'टिकटॉक उपयोगकर्ता नाम';

  @override
  String get kapali => 'बंद';

  @override
  String get kapakResmiIcin169 =>
      'कवर छवि के लिए, यह अनुशंसा की जाती है कि आप 16:9 अनुपात (वाइडस्क्रीन) (उदाहरण: 1920x1080px) के साथ एक उच्च रिज़ॉल्यूशन वाली छवि चुनें।';

  @override
  String get emelKadin => 'एमेल (महिला)';

  @override
  String get esyazar => 'सह-लेखक';

  @override
  String get profilepic => 'प्रोफ़ाइल चित्र';

  @override
  String failedToUpdateUser(Object e) {
    return 'कंप्लीटप्रोफ़ाइलस्क्रीन में उपयोगकर्ता काउंटर को अपडेट करने में विफल: $e';
  }

  @override
  String get onYourProfileScreen => 'अपनी प्रोफ़ाइल स्क्रीन पर, टैप करें';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'स्ट्रीमिंग अनुशंसा: %$completionRateाठकों द्वारा पुस्तक को अंत तक पढ़ने की दर। आप पहले अध्यायों में क्लिफहेंजर (जिज्ञासा तत्व) दरों को मजबूत कर सकते हैं।';
  }

  @override
  String get yeniEklenenler => 'नया जोड़ा गया';

  @override
  String get insiraSeuEmailPara =>
      'पुनर्परिभाषित लिंक के माध्यम से प्राप्तकर्ता को ईमेल भेजें।';

  @override
  String get authorsCanConvertA =>
      'लेखक अपने बंद अध्यायों से सिक्के के राजस्व के एक हिस्से को वास्तविक धन में परिवर्तित कर सकते हैं। अपनी वॉलेट स्क्रीन में, आप अपनी सकल कमाई, कर कटौती और शुद्ध कमाई देख सकते हैं। एक बार जब आप न्यूनतम सीमा तक पहुँच जाते हैं, तो आप निकासी अनुरोध सबमिट कर सकते हैं।';

  @override
  String get enCokYorumAlan => 'सर्वाधिक टिप्पणियाँ वाले लेखक';

  @override
  String get abonelik => 'सदस्यता';

  @override
  String get tekrarGonderSecondss => 'पुनः भेजें (सेकेंड्स)';

  @override
  String get appleAppStoreGuvenli =>
      'ऐप्पल ऐप स्टोर सुरक्षित भुगतान (स्टोरकिट)';

  @override
  String get cince => '🇨🇳 चीनी (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'बधाई हो! आप $widget.storyTitle के आधिकारिक एंजेल निवेशक बन गए हैं!';
  }

  @override
  String get okumakIcinGirisYapin => 'पढ़ने के लिए लॉग इन करें';

  @override
  String get yayindanAl => 'पुनर्प्राप्त करें';

  @override
  String get oglu => 'बेटा';

  @override
  String get stratejikOyunlarOynarim => 'मैं रणनीतिक खेल खेलता हूं';

  @override
  String tokenHatasiE(Object e) {
    return 'टोकन त्रुटि: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$सिक्के';
  }

  @override
  String get herKarakterIcinFarkli =>
      'प्रत्येक पात्र के लिए एक अलग आवाज़ चुनें। टीटीएस रीडिंग के दौरान, जोड़ी गई आवाज के साथ संवाद स्वचालित रूप से पढ़े जाएंगे।';

  @override
  String get kizi => 'बेटी';

  @override
  String get hazirDegradeTemalari => 'तैयार ग्रेडिएंट थीम्स';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length अनुच्छेद';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'लाइब्रेरी ऑपरेशन त्रुटि: $e';
  }

  @override
  String get ayarlarCodex => 'सेटिंग्स - कोडेक्स';

  @override
  String get eYukselterekNetGelirinizi => 'अपनी शुद्ध आय को बढ़ाकर 60% बढ़ाएं';

  @override
  String get telifSecin => 'कॉपीराइट का चयन करें';

  @override
  String get anaKategori => 'मुख्य श्रेणी';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.मैराथनवर्ड्स';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'उदाहरण: नए एपिसोड तक 1 सप्ताह पहले पहुंच, चरित्र का नाम रखने का अधिकार...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'विनिमय दर निकासी त्रुटि: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'प्लेटफ़ॉर्म त्रुटि (संगीत): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ प्रोफाइलचेकवापर: 15 के बाद आरंभीकरण का समय समाप्त हो गया';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'विकल्प का प्रयोग करें. जिन उपयोगकर्ताओं को आपने ब्लॉक किया है उन्हें सेटिंग्स > ब्लॉक किए गए उपयोगकर्ताओं में प्रबंधित किया जा सकता है।';

  @override
  String get okunmaOrani => 'दर पढ़ें';

  @override
  String get brutKazanc => 'सकल कमाई';

  @override
  String get amerikaBirlesikDevletleri => 'संयुक्त राज्य अमेरिका';

  @override
  String get kullaniciAdinizi2Haftada =>
      'आप हर 2 सप्ताह में अपना उपयोगकर्ता नाम बदल सकते हैं. आप 2 हफ्ते के अंदर अपना पुराना नाम वापस पा सकते हैं.';

  @override
  String get cormorantGaramond => 'जलकाग गारमोंड';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'अधिसूचना सेवा त्रुटि: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ईमेल सफलतापूर्वक सत्यापित!';

  @override
  String get kufur2 => 'शपथ 2';

  @override
  String get telifHakki => 'कॉपीराइट';

  @override
  String get konumSehir => 'स्थान/शहर';

  @override
  String get gorselYuklenemedi => 'छवि लोड होने में विफल';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'अभी तक कोई एपिसोड जारी या रिकॉर्ड नहीं किया गया है';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ कंप्लीटप्रोफ़ाइलस्क्रीन: जाँच आवश्यकताएँ विफल या समयबाह्य: $e';
  }

  @override
  String get tartismalarCodex => 'चर्चाएँ - कोडेक्स';

  @override
  String get yazarlikAraclari => 'लेखन उपकरण';

  @override
  String get kapi => 'दरवाज़ा';

  @override
  String get birArkadasinSeniHayal =>
      'एक मित्र ने आपको निराश किया. आप जो भी करें?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'पाठक की पसंद के आधार पर 2 अलग-अलग अंत लिखें।';

  @override
  String get coinSales => 'सिक्का एवं बिक्री';

  @override
  String get ucretsizEser => 'मुफ़्त काम';

  @override
  String hataOlustuE1(Object e) {
    return 'त्रुटि हुई: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'बाद में फिर मिलेंगे! 👋';

  @override
  String get iletisim => 'संपर्क करें';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'फ़ोटो अपलोड करने में त्रुटि: $e';
  }

  @override
  String get telifHakkiLisansi => 'कॉपीराइट लाइसेंस';

  @override
  String get muzikBittiVeDurdu => 'संगीत समाप्त हो गया और रुक गया।';

  @override
  String get altMenudeki => 'सबमेनू में';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'हीरो_प्रीमियम_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'एक ईमेल पते पर संपर्क करें। बिट स्पैम-ऑर्डनर प्रुफेन।';

  @override
  String get bilinmeyenKullanici => 'अज्ञात उपयोगकर्ता';

  @override
  String get seninleEtkilesimeGecti => 'आपसे बातचीत की';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'दिनांक: $formatDate(डेटा[';
  }

  @override
  String get str1317Yas => '13 - 17 वर्ष';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'आप बटन पर क्लिक करके कहानी को अपनी लाइब्रेरी में जोड़ सकते हैं। आपकी लाइब्रेरी में दो भाग होते हैं: पठन सूची (वे कहानियाँ जो आपने सहेजी हैं) और डाउनलोड (वे कहानियाँ जो आपने ऑफ़लाइन पढ़ने के लिए डाउनलोड की हैं)।';

  @override
  String get paraCekmeTalepleri => 'निकासी अनुरोध';

  @override
  String get silver1 => 'चाँदी';

  @override
  String get basliksiz => 'शीर्षकहीन';

  @override
  String get enCokBegenilenler => 'सर्वाधिक पसंद किया गया';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'स्टोर त्रुटि: $response.error';
  }

  @override
  String get tanitimlar => '🎬 प्रमोशन';

  @override
  String get ortakYazarAraEkle => 'सह-लेखक खोजें और जोड़ें';

  @override
  String get yazarlikStudyosu => 'लेखन स्टूडियो';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'मैं कूटनीतिक तरीके से स्थिति को सुलझाने की कोशिश करूंगा.';

  @override
  String get ozelLinkBasligi => 'कस्टम लिंक शीर्षक';

  @override
  String get okuyucuReaksiyonlariDuygu => 'पाठक प्रतिक्रियाएँ (भावना)';

  @override
  String profileInitErrorE(Object e) {
    return 'प्रोफ़ाइल init त्रुटि: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'प्रायोजन प्रक्रिया पूरी नहीं हो सकी. अपर्याप्त धन हो सकता है.';

  @override
  String get hikayeyiYayinla => 'कहानी प्रकाशित करें';

  @override
  String durdurmaHatasiE(Object e) {
    return 'त्रुटि रोकें: $e';
  }

  @override
  String get yazarTavsiyesi => 'लेखक की सिफ़ारिश';

  @override
  String get henuzBirOrtakYazar => 'अभी तक कोई सह-लेखक नहीं जोड़ा गया है.';

  @override
  String get abonelikAppStoreUzerinden =>
      'सदस्यता का प्रबंधन ऐप स्टोर के माध्यम से किया जाता है। समाप्ति तिथि से कम से कम 24 घंटे पहले रद्द किए जाने तक यह स्वचालित रूप से नवीनीकृत हो जाएगा।';

  @override
  String get maraton => 'मैराथन';

  @override
  String get characterdescription => 'चरित्रविवरण';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'क्या पात्र को पुराने महल में प्रवेश करना चाहिए या जंगल में भाग जाना चाहिए?';

  @override
  String get ilkMesajiGondererekSohbeti => 'पहला संदेश भेजकर बातचीत शुरू करें!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'सोने से पहले गहन रहस्य और रोमांचकारी कहानियाँ';

  @override
  String get yayinlananHikayeler => 'प्रकाशित कहानियाँ';

  @override
  String get newprofileimage => 'नई प्रोफ़ाइल छवि';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'चरण $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'विकल्प का प्रयोग करें. आपका उद्धरण कहानी के कवर के साथ एक स्टाइलिश दृश्य के रूप में बनाया जाएगा और आप इसे सोशल मीडिया पर साझा कर सकते हैं।';

  @override
  String get cokDilliDuyuruSistemi => 'बहुभाषी घोषणा प्रणाली';

  @override
  String get okumaDeneyiminiziBirUst =>
      'अपने पढ़ने के अनुभव को अगले स्तर पर ले जाएं';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '\$कहानियाँ कहानी • $fmt(followers) अनुयायी';
  }

  @override
  String get hizliAtlanan => '⚡ त्वरित छोड़ें';

  @override
  String get profilCodex => 'प्रोफ़ाइल - कोडेक्स';

  @override
  String get estetikOkumaTemalariPastel => 'सौंदर्यपरक पठन थीम और पेस्टल मोड';

  @override
  String usernameprofiledata(Object profileData) {
    return '- उपयोक्तानाम=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'कार्य मूल्य निर्धारण सेटिंग';

  @override
  String get askinBinbirTonu => 'प्यार के हजारों रंग';

  @override
  String get fransizcaFr => 'फ्रेंच (एफआर)';

  @override
  String get kaldir => 'हटाओ';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'प्रीमियम प्रदाता';

  @override
  String get secenekA => 'विकल्प ए';

  @override
  String get incele => 'समीक्षा';

  @override
  String get enviamosUmLinkDe =>
      'ईमेल के लिए सत्यापन लिंक प्राप्त करें। सत्यापित करें कि आपके ईमेल पते पर कोई लिंक नहीं है (स्पैम पर क्लिक करें)।';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'चर्चाएँ एक मंच क्षेत्र है जहाँ समुदाय के सदस्य कहानियों या सामान्य विषयों के बारे में पोस्ट कर सकते हैं। आप पोस्ट बना सकते हैं, टिप्पणी कर सकते हैं, लाइक कर सकते हैं और दूसरों की पोस्ट में शामिल हो सकते हैं।';

  @override
  String get haftaninEnIyileri => 'सप्ताह का सर्वश्रेष्ठ';

  @override
  String get acikTema => 'थीम खोलें';

  @override
  String get turkiye => 'टर्की';

  @override
  String get sesli => 'जोर से';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'आपने सोचा था कि आप फंस गए हैं, लेकिन आपने खुद को एक उन्नत भूमिगत शहर में पाया...';

  @override
  String get ispremiumonly => 'केवल प्रीमियम है';

  @override
  String get enAktifAksam => 'सर्वाधिक सक्रिय: शाम';

  @override
  String get gezinmekIcinYonTuslari => 'नेविगेट करने के लिए एरो कुंजी/स्पेसबार';

  @override
  String get narrationBasariylaYuklendi => 'वर्णन सफलतापूर्वक अपलोड किया गया!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().milliseasonsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'छवि चयन त्रुटि: $e';
  }

  @override
  String get topluSistemMesaji1 => 'थोक सिस्टम संदेश';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'पैराग्राफ.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'समययात्रा';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'कॉन्फ़िग सुनने में त्रुटि: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'मार्कर जोड़ा गया: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [डायग्नोस्टिक] प्रोफाइलचेकरैपर -> रिटर्निंग लोडिंग स्कैफोल्ड';

  @override
  String get kullaniciDilDagilimi => '🌐 उपयोक्ता भाषा वितरण';

  @override
  String get hikayeninBirSonrakiBolumunde => 'कहानी में आगे क्या होता है?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'आप लेखक सदस्यता प्रणाली से जुड़ सकते हैं और अपने पाठकों से समर्थन प्राप्त करने के लिए अपना आवेदन जमा कर सकते हैं। आपके आवेदन की प्रशासकों द्वारा समीक्षा की जाएगी.';

  @override
  String get bagimsizCody => 'स्वतंत्र कोडी';

  @override
  String konumHatasiE(Object e) {
    return 'स्थान त्रुटि: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'हीट मैप के लिए अभी तक कोई अनुभाग प्रकाशित नहीं किया गया है।';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'पासवर्ड रीसेट लिंक ईमेल पर भेज दिया गया है। अपना इनबॉक्स और स्पैम फ़ोल्डर जांचें.';

  @override
  String get yazmayaDevamEtmekIcin => 'लिखना जारी रखने के लिए क्लिक करें';

  @override
  String get yorumunuBegendi => 'आपकी टिप्पणी पसंद आयी.';

  @override
  String get studyoAraclari => 'स्टूडियो उपकरण';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'अँधेरा आ रहा है, तुम्हें तैयार रहना चाहिए।';

  @override
  String get turkce => '🇹🇷तुर्की';

  @override
  String get yeniKoleksiyonOlustur => 'नया संग्रह बनाएं';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'बधाई हो! आपको जंगल के अंदर खोया हुआ खजाना मिल गया और आप अमीर बन गये।';

  @override
  String get yazarAbonesi => 'लेखक ग्राहक';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'उस उपयोगकर्ता के प्रोफ़ाइल पृष्ठ पर जाएँ जिसे आप ब्लॉक करना चाहते हैं और मेनू से';

  @override
  String get ozelLinkUrl => 'कस्टम लिंक यूआरएल';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'लाइब्रेरी जाँच त्रुटि: $e';
  }

  @override
  String get str1Bolum1 => 'भाग 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'फ़ायरबेस प्रारंभ करने में विफल - प्रमाणीकरण छोड़ दिया गया';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] ने आपकी पोस्ट उद्धृत की: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'मध्यस्थ - सभी खुश रहें';

  @override
  String get turkceAhmetemel => 'तुर्की (अहमत/एमेल)';

  @override
  String get codexKullanimKosullariVe =>
      'कोडेक्स उपयोग की शर्तें और सामुदायिक दिशानिर्देश।';

  @override
  String get coinGelir => 'सिक्का और आय';

  @override
  String get devamEtmekIcinRecord => 'जारी रखने के लिए रिकॉर्ड करें।';

  @override
  String get hazirlaniyor => 'तैयार हो रहे हैं...';

  @override
  String get moderasyonBasvuru => 'मॉडरेशन एवं अनुप्रयोग';

  @override
  String get codexAiLetsYou =>
      'कोडेक्स एआई आपको कृत्रिम बुद्धिमत्ता का उपयोग करके कहानी के पात्रों के साथ चैट करने की सुविधा देता है। एआई मॉडल (जेम्मा 2बी) पूरी तरह से आपके डिवाइस पर चलता है, इसके लिए किसी इंटरनेट की आवश्यकता नहीं होती है, और आपका डेटा कभी भी आपका फोन नहीं छोड़ता है। कहानी विवरण पृष्ठ से चरित्र चैट तक पहुंचें।';

  @override
  String get iniKesfet => 'खोजें';

  @override
  String get platformIstatistikleri => 'प्लेटफार्म सांख्यिकी';

  @override
  String get charactername => 'चरित्रनाम';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'अपना खाता स्थायी रूप से हटाएं. इस एक्शन को वापस नहीं किया जा सकता।';

  @override
  String get sadeceAbonelerIcin => 'केवल सब्सक्राइबर्स के लिए';

  @override
  String get buyuBilgiGuctur => 'जादू - ज्ञान ही शक्ति है';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'मूल श्रृंखला की कहानियों में कुछ अध्याय लॉक हो सकते हैं। आप सिक्के खर्च करके इन अनुभागों को खोल सकते हैं। जब आप लॉक किए गए अनुभाग पर क्लिक करते हैं, तो सिक्कों की आवश्यक मात्रा दिखाई जाती है। यदि आपके पास पर्याप्त धनराशि नहीं है, तो कॉइन स्टोर पर जाएँ\\';

  @override
  String get ilgiAlanlariTurler => 'रुचियां एवं शैलियां';

  @override
  String get ozelAbonelikSistemiIle =>
      'एक विशेष सदस्यता प्रणाली के साथ आय अर्जित करना प्रारंभ करें।';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle - कोडेक्स के साथ बनाया गया';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'कुल $sortedEntries.length भिन्न भाषा';
  }

  @override
  String get firstappearance => 'पहली उपस्थिति';

  @override
  String get kalabaliklaraIlhamVerdigini => 'भीड़ को प्रेरित करना';

  @override
  String get toplamOkunma1 => 'कुल पढ़ा गया';

  @override
  String get secenekEklenmemisYolKesik =>
      'कोई विकल्प नहीं जोड़ा गया (रास्ता बंद)';

  @override
  String get oGeceSokakLambalari1 =>
      'उस रात स्ट्रीट लाइटें कभी नहीं बुझीं। लेकिन अँधेरा पहले से कहीं अधिक गहरा था।';

  @override
  String get ask1 => 'प्यार';

  @override
  String get hikayenizeCarpiciBirIsim => 'अपनी कहानी को एक आकर्षक नाम दें';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '\$उपयोगकर्ता नाम के लिए विशेष संदेश';
  }

  @override
  String get henuzBirBolumYok => 'अभी तक कोई अध्याय नहीं है';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.अरबी';
  }

  @override
  String get mesajlarCodex => 'संदेश - कोडेक्स';

  @override
  String get kullaniciAdiHandle => 'उपयोगकर्ता नाम (@हैंडल)';

  @override
  String get appStoreUzerinden => 'ऐप स्टोर के माध्यम से';

  @override
  String get anaKarakterler => 'मुख्य पात्र';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost सिक्का';
  }

  @override
  String get baslik => 'शीर्षक*';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'लेखक सबसे अधिक वोट वाले विकल्प के अनुसार अगला अध्याय लिखेगा! ($poll.totalVotes वोट पड़े)';
  }

  @override
  String get efektlerUygulaniyor => 'प्रभाव लागू होते हैं...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'संगीत मैन्युअल रूप से बंद कर दिया गया था.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'एक संक्षिप्त विवरण लिखें जो पाठकों को आकर्षित करेगा। यह आपकी कहानी का शोकेस टेक्स्ट है...';

  @override
  String get hikayeTaslagaAlindi => 'कहानी का मसौदा तैयार किया गया';

  @override
  String hataEmessage(Object e) {
    return 'त्रुटि: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(इंजन स्टार्ट नहीं हो सका)';

  @override
  String get icgudumeGuvenirim => 'मुझे अपनी अंतरात्मा पर भरोसा है';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost कॉइन के साथ अनलॉक करें';
  }

  @override
  String get kahramaninZihninden => 'नायक के मन से';

  @override
  String get enCokOkunanlar => 'सर्वाधिक पढ़ा गया';

  @override
  String get birKullanici => 'एक उपयोगकर्ता';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'हाँ! एक लेखक के रूप में, आप अपने अध्यायों में ध्वनि नोट्स जोड़ सकते हैं। अध्याय पढ़ते समय पाठक लेखक की आवाज़ सुन सकते हैं। यह सुविधा पाठक-लेखक बंधन को मजबूत करती है।';

  @override
  String get fransizcaFrancais => '🇫🇷 फ़्रेंच (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'कॉन्फ़िगरेशन लोड त्रुटि: $e';
  }

  @override
  String get populerYazarlar => 'लोकप्रिय लेखक';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'नए उपन्यास लिखें, सीधे अध्याय लिखें और अपने पाठकों की संख्या बढ़ाएं।';

  @override
  String yorumHatasiE(Object e) {
    return 'टिप्पणी त्रुटि: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'भावुक प्रेम, अविस्मरणीय मुलाकातें और तीव्र भावनाएँ';

  @override
  String get premiumOnly => 'केवल प्रीमियम';

  @override
  String get seniEnIyiTanimlayan =>
      'कौन सी विशेषता आपको सर्वश्रेष्ठ परिभाषित करती है?';

  @override
  String get uyeliginizAktif => 'आपकी सदस्यता सक्रिय है';

  @override
  String get cografiKonum => 'भौगोलिक स्थिति';

  @override
  String get kararNoktasi => 'निर्णय बिंदु';

  @override
  String get example1WeekEarly =>
      'उदाहरण: अध्यायों तक 1 सप्ताह पहले पहुंच, चरित्र नामकरण अधिकार...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'मैसेजिंग शुरू करने या नई बातचीत खोलने के लिए बाएं पैनल का उपयोग करें।';

  @override
  String get editorunVitrini => 'संपादक का शोकेस';

  @override
  String get paylastiginBirSeyiBegendi =>
      'आपके द्वारा साझा की गई कोई बात पसंद आई';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'आप इस उपयोगकर्ता के साथ बातचीत नहीं कर सकते.';

  @override
  String get str0Coin => '] ?? 0 सिक्का';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '\$गिनती उपयोगकर्ता (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'मदद के लिए बुलाओ';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'जादुई साम्राज्य, ड्रेगन और पौराणिक यात्राएँ';

  @override
  String get bolumBitirmeOrani => 'विभाग पूर्णता दर';

  @override
  String get yetersiz => 'अपर्याप्त';

  @override
  String get alintiBegeni => 'उद्धरण/पसंद';

  @override
  String get sonAktiviteler => 'नवीनतम गतिविधियाँ';

  @override
  String get codexOrijinal => 'कोडेक्स मूल';

  @override
  String get ingiltere => 'इंग्लैंड';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'सत्यापित लेखक बैज प्राप्त करके अपनी विश्वसनीयता बढ़ाएँ।';

  @override
  String get gunlukOkuma => 'दैनिक पढ़ना';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'उपयोगकर्ताओं को ऐप की ओर आकर्षित करने के लिए इमोजी के साथ आकर्षक सूचनाएं भेजें।';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'अनुभाग के अंत में एक जनमत जोड़ें जहां पाठक मतदान कर सकें।';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'पाठ निष्कर्षण त्रुटि: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'आउटपुट त्रुटि: $e';
  }

  @override
  String get yasDagilimi => '🎂आयु वितरण';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'आय टिप: आपकी रूपांतरण दर $conversionRate.toStringAsFixed(1)% है! प्रति एपिसोड सिक्का लागत: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'प्रीमियम स्थिति की जाँच विफल: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 लिंग वितरण';

  @override
  String get birKullanici1 => 'एक उपयोगकर्ता';

  @override
  String get henuzBirMesajlasmaGecmisi => 'अभी तक कोई मैसेजिंग इतिहास नहीं है.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM श्रोता त्रुटि: $e';
  }

  @override
  String get normalBolumUcreti => 'सामान्य अनुभाग शुल्क';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'कहानी का विवरण अभी तक नहीं जोड़ा गया है.';

  @override
  String get sesNetlestirme => 'आवाज स्पष्टीकरण';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'कवर छवि चयन त्रुटि: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length संग्रह में जोड़ें';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name भेजा गया!';
  }

  @override
  String get seviyeAtladin => 'आपने स्तर बढ़ा दिया! 🎉';

  @override
  String get birGruptaHangiRolu => 'आप किसी समूह में क्या भूमिका निभाते हैं?';

  @override
  String get finansMagaza => 'वित्त एवं भंडार';

  @override
  String get sagUstMenudekiCekmece1 =>
      'आप शीर्ष दाएं मेनू में ड्रॉअर मेनू से थीम टॉगल स्विच का उपयोग करके नाइट मोड और डे मोड के बीच स्विच कर सकते हैं।';

  @override
  String get enCokTakipciliYazarlar => 'सर्वाधिक फ़ॉलो किए जाने वाले लेखक';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'उसने अपना हिस्सा उपहार में दे दिया!';

  @override
  String get firtinaHerSeyiYok =>
      'तूफ़ान ने सब कुछ तबाह कर दिया. अब आप इस द्वीप के नये शासक हैं...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'कोडेक्स ऐप में इस बेहतरीन इंटरैक्टिव कहानी को पढ़ें: $storyTitle';
  }

  @override
  String get akisKayip => 'प्रवाह एवं हानि';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'ट्रेंड फ़ेच त्रुटि: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'अभी तक कोई जीवनी नहीं जोड़ी गई है.';

  @override
  String get coinprice => 'सिक्का मूल्य';

  @override
  String get sonYildizGemisi => 'द लास्ट स्टारशिप';

  @override
  String get iyiBirBaslikVe =>
      'एक अच्छा शीर्षक और सारांश आपके पाठक को 60% अधिक आकर्षित करता है। संक्षिप्त और आकर्षक लिखें.';

  @override
  String get profileimg => 'प्रोफ़ाइलImg';

  @override
  String get ozgurluk => 'आज़ादी';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'यदि आप चले गए तो आपका पंजीकरण हटा दिया जाएगा। क्या आपको यकीन है?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'आपकी प्रोफ़ाइल और टिप्पणियों पर विशेष प्रीमियम बैज दिखाई देता है।';

  @override
  String get isvicre => 'स्विट्जरलैंड';

  @override
  String bolumDocid(Object doc) {
    return 'अनुभाग $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'सर्वाधिक टिप्पणी की गई';

  @override
  String get kizilGezegendeYasaminIlk => 'लाल ग्रह पर जीवन का पहला चरण।';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'चैट निर्माण त्रुटि: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'इस क्षेत्र के बारे में अभी तक कोई विस्तृत इतिहास या विवरण उपलब्ध नहीं है।';

  @override
  String get yukle => 'अपलोड करें';

  @override
  String get efsaneOlarakHatirlananBir =>
      'एक नायक के साथ जिसे एक किंवदंती के रूप में याद किया जाता है';

  @override
  String get hataOlustu1 => 'त्रुटि हुई:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'आप हमारे तैयार टेम्पलेट का उपयोग करके शुरुआत से शुरू कर सकते हैं या कुछ ही सेकंड में अपनी कहानी तैयार कर सकते हैं।';

  @override
  String get girisYapKayitOl => 'लॉगइन/साइन अप करें';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'अग्रभूमि में प्राप्त संदेश: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'कक्ष का नाम बदलें';

  @override
  String get onemliBilgilendirme => '⚠️महत्वपूर्ण जानकारी';

  @override
  String get isimsizDugum => 'शीर्षकहीन नोड';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 महीने पहले';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'अपने खाते का पासवर्ड सुरक्षित रूप से अपडेट करें।';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'आपके पास अभी तक पढ़ने का कोई इतिहास नहीं है.\\nएक कहानी पढ़ना शुरू करें!';

  @override
  String bolumI11(Object i) {
    return 'अनुभाग $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'जोखिम भरा परित्याग बिंदु';

  @override
  String get gizliGucSessizceHallederim =>
      'छिपी हुई शक्ति - मैं इसे चुपचाप संभाल लेता हूं';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'जब आपकी आंखें खुलीं तो आपने खुद को एक अपरिचित द्वीप पर पाया। आपके सामने दो रास्ते हैं...';

  @override
  String hosGeldinUsername(String userName) {
    return 'स्वागत है, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google लॉगिन त्रुटि: $e';
  }

  @override
  String get cikVeSil => 'छोड़ें और हटाएं';

  @override
  String get codexIkiAnaHikaye =>
      'कोडेक्स दो मुख्य कहानी प्रारूप प्रदान करता है:\\n\\n• सामान्य कहानी: पारंपरिक पुस्तक शैली में अध्याय लिखना।\\n• चैट स्टोरी: मैसेजिंग प्रारूप में कहानी सुनाना (व्हाट्सएप-शैली संवाद)।\\n\\nआप दोनों प्रारूपों में अध्याय जोड़, संपादित और प्रकाशित कर सकते हैं।';

  @override
  String get codexPremiumMonthlySubscription =>
      'कोडेक्स प्रीमियम मासिक सदस्यता प्रदान करती है:\\n\\n• विज्ञापन-मुक्त अनुभव\\n• हर महीने 45 कोडेक्स सिक्के\\n• आपकी प्रोफ़ाइल और टिप्पणियों पर विशेष प्रीमियम बैज\\n\\nसदस्यता Google Play के माध्यम से प्रबंधित की जाती है।';

  @override
  String get twitterXKullaniciAdi => 'ट्विटर/एक्स उपयोगकर्ता नाम';

  @override
  String get bolumSayisi => 'एपिसोड की संख्या';

  @override
  String get kitaplikta => 'पुस्तकालय में';

  @override
  String get okurunYapabilecegi2Farkli =>
      'पाठक द्वारा लिए जा सकने वाले 2 विभिन्न निर्णयों की सूची बनाएं।';

  @override
  String get yazarOnaylariMaviTik => 'लेखक की स्वीकृति (नीला टिक)';

  @override
  String get yayinlananHikaye => 'प्रकाशित कहानी';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'एप्लिकेशन खोलने वाले उपयोगकर्ताओं को एक विशेष घोषणा दिखाने के लिए ऊपर क्लिक करें।';

  @override
  String get yayinlaniyor => 'प्रकाशन...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '\$कीमत सिक्का/महीना';
  }

  @override
  String get farkliHesaplaGirisYap => 'भिन्न खाते से लॉग इन/लॉग आउट करें';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'यह संदेश बिना किसी अपवाद के प्लेटफ़ॉर्म पर सभी उपयोगकर्ताओं को भेजा जाएगा। कृपया सावधानी से उपयोग करें.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'समय ख़त्म होता जा रहा है. क्या हमें सच्चाई मिलेगी?';

  @override
  String get yazarStudyosu1 => 'लेखक स्टूडियो';

  @override
  String get secki => 'चयन';

  @override
  String get danismanPlanYaparim => 'सलाहकार- मैं योजनाएँ बनाता हूँ';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'जब मैं ब्रह्मांड के आखिरी किनारे पर खड़ा था, तो पीछे मुड़कर देखने के लिए कुछ भी नहीं बचा था। बस एक फुसफुसाहट और एक चमकती याद।';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'वॉइस मेमो अपलोड त्रुटि: $e';
  }

  @override
  String get herTurluSoruVe => 'किसी भी प्रश्न और सुझाव के लिए';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'शांत कमरे में पाठकों के साथ हल्की बारिश और लोफी लय का तालमेल';

  @override
  String get profilCodex1 => ' - प्रोफ़ाइल - कोडेक्स';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'संगीत प्लेबैक त्रुटि: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'अध्याय के बारे में टिप्पणी लिखने के लिए रीडिंग स्क्रीन के नीचे टिप्पणी आइकन पर टैप करें। आप उस विशिष्ट अनुभाग पर सीधे इनलाइन टिप्पणी छोड़ने के लिए एक पैराग्राफ का चयन भी कर सकते हैं।';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'कल $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁आंखों को आराम (ब्लू लाइट फ़िल्टर)';

  @override
  String get podcastTarzi => 'पॉडकास्ट शैली';

  @override
  String get tumHikayeler => 'सभी कहानियाँ';

  @override
  String get baslangic => 'प्रारंभ';

  @override
  String get kararAnketiEkle => 'निर्णय सर्वेक्षण जोड़ें';

  @override
  String get buttonInTheBottom =>
      'नई कहानी बनाने के लिए निचले मेनू में बटन। एक शीर्षक, कवर छवि, श्रेणी, टैग और चरित्र जानकारी जोड़ें। फिर इनमें से चुनें';

  @override
  String get dileGoreBildirimGonder => 'भाषा के अनुसार अधिसूचना भेजें';

  @override
  String get anaSayfadaVeyaKesfet =>
      'होम पेज पर या एक्सप्लोर अनुभाग में एक कहानी पर क्लिक करें। कहानी विवरण पृष्ठ पर';

  @override
  String get oGeceSokakLambalari2 =>
      'उस रात स्ट्रीट लाइटें कभी नहीं बुझीं। लेकिन अँधेरा पहले से कहीं ज्यादा गहरा था...';

  @override
  String get interaktif => 'इंटरैक्टिव';

  @override
  String get codexYazari => 'कोडेक्स लेखक';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'मैचसर्विस: स्वाइप पढ़ने में त्रुटि (नियम जांचें): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'इस लेखक की सदस्यता लेने से, आपको विशेष एपिसोड, पर्दे के पीछे की सामग्री और लेखक समुदाय के विशेषाधिकारों तक पहुंच मिलती है।';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss पहले';
  }

  @override
  String get comez => 'नौसिखिया';

  @override
  String get introduceTuCorreoPara =>
      'अपने कोरेओ पैरा रेसिबिर और एन्लेस डी रीस्टेबलसिमिएंटो का परिचय दें।';

  @override
  String get dileGoreBildirim => 'भाषा द्वारा अधिसूचना';

  @override
  String get topluAlimdaBolumUcreti => 'थोक खरीद के लिए अनुभाग शुल्क';

  @override
  String get fotograf => 'फोटो';

  @override
  String get donusumOrani => 'रूपांतरण दर';

  @override
  String get kategoriSecin => 'श्रेणी चुनें';

  @override
  String get netGelirYazaraKalan => 'शुद्ध आय (शेष लेखक को)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'ऑडियो कथन वाले अध्यायों में, एक प्रीमियम ऑडियो प्लेयर खुलता है। यह कराओके-शैली टेक्स्ट ट्रैकिंग, इक्वलाइज़र, बुकमार्किंग, स्पीड कंट्रोल, स्लीप टाइमर और डाउनलोड जैसी सुविधाएँ प्रदान करता है।';

  @override
  String get geceOkumalari => 'रात्रि वाचन';

  @override
  String get ahmetYilmaz => 'अहमत यिलमाज़';

  @override
  String get anExclusiveBadgeAppears =>
      'आपकी प्रोफ़ाइल और टिप्पणियों पर एक विशेष बैज दिखाई देता है।';

  @override
  String get profileimageurl => 'प्रोफ़ाइलछवियूआरएल';

  @override
  String get thisStoryIsFree =>
      'यह कहानी निःशुल्क है. सिक्के कमाना शुरू करने के लिए सेटिंग्स में मूल्य निर्धारण विकल्प बदलें।';

  @override
  String get kullaniciDuzeltildi => '] उपयोगकर्ता ने सही किया.';

  @override
  String get buradaHerSeyGorundugunden =>
      'यहां सब कुछ जितना दिखता है उससे कहीं ज्यादा अलग है...';

  @override
  String get genelBakis => 'सिंहावलोकन';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'त्रुटि: $e';
  }

  @override
  String get secenekB => 'विकल्प बी';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:कहा|उसने पूछा|चिल्लाया|फुसफुसाया|कहा)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] कोडेक्स सिक्का';

  @override
  String get codexCoinsAreThe =>
      'कोडेक्स सिक्के इन-ऐप आभासी मुद्रा हैं। आप इन्हें निम्न प्रकार से अर्जित कर सकते हैं:\\n\\n• दैनिक लॉगिन\\n• कहानियाँ पढ़ना\\n• छोड़कर\\n• उपलब्धि बैज अर्जित करना\\n• लीडरबोर्ड पर उच्च रैंकिंग\\n\\nआप Google Play के माध्यम से कॉइन स्टोर से सिक्के भी खरीद सकते हैं।';

  @override
  String get yonetDuzenle => 'प्रबंधित एवं संपादित करें';

  @override
  String get sonSoruSeninHikyen =>
      'आखिरी सवाल: आपकी कहानी का अंत कैसे होना चाहिए?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'आप बटन दबाकर पढ़ना शुरू कर सकते हैं. आप रीडिंग स्क्रीन पर टेक्स्ट का आकार, फ़ॉन्ट, लाइन स्पेसिंग और रीडिंग थीम (लाइट, डार्क, सेपिया, पेपर) बदल सकते हैं।';

  @override
  String get tamamlandi1 => 'पूरा हुआ';

  @override
  String get takipciler => 'अनुयायी';

  @override
  String get dugum => 'नोड';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'अपनी कहानी लिखने, समुदाय के साथ चर्चा करने आदि के लिए हमसे जुड़ें।';

  @override
  String get premiumEserinizBulunmuyor => 'आपके पास कोई प्रीमियम कार्य नहीं है';

  @override
  String get huzun => '#दुःख';

  @override
  String get buyukSavaslarVeZaferler => 'महान लड़ाइयाँ और जीतें';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [डायग्नोस्टिक] प्रोफाइलचेकरैपर -> कंप्लीटप्रोफाइलस्क्रीन लौटा रहा है';

  @override
  String get takipEt => 'अनुसरण करें';

  @override
  String get noPremiumStoriesYet => 'अभी तक कोई प्रीमियम कहानियाँ नहीं';

  @override
  String get turkceTr => 'तुर्की (टीआर)';

  @override
  String get islemler => 'लेन-देन';

  @override
  String get dengeliOkuma => 'संतुलित पढ़ना';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'अतीत की परछाइयाँ हमारा पीछा करती हैं...';

  @override
  String get ortKalmaSuresi => 'औसत ठहरने की अवधि';

  @override
  String get kufur1 => 'शपथ 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'अनुभाग: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'इस लेखक का समर्थन करके उसे बेहतर कहानियाँ बनाने और नई दुनिया बनाने में मदद करें! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'अपनी प्रकाशित कहानी को अपनी किसी प्रकाशित कहानी से लिंक करें।';

  @override
  String get aktifKullanicilarGorecek => 'सक्रिय (उपयोगकर्ता देखेंगे)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders इस अनुभाग में पढ़ता है';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '\$क्वेरी - डिस्कवर - कोडेक्स';
  }

  @override
  String get butonunaTiklayin => 'बटन क्लिक करें.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'मुझे तुम्हें एक बड़ा रहस्य बताना है... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount लोग इस समय आपके साथ यह कहानी पढ़ रहे हैं';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '\$शीर्षक - चर्चाएँ - कोडेक्स';
  }

  @override
  String get channelNameOnProfile => 'प्रोफ़ाइल पर चैनल का नाम';

  @override
  String initialMessageHatasiE(Object e) {
    return 'प्रारंभिक संदेश त्रुटि: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'दिन के सक्रिय पढ़ने के घंटे';

  @override
  String get profilimCodex => 'मेरी प्रोफ़ाइल - कोडेक्स';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'क्लिक करके, आप अपने द्वारा पढ़ी गई सभी कहानियाँ, आपके द्वारा छोड़ा गया अंतिम एपिसोड और अपने पढ़ने का समय देख सकते हैं।';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [डायग्नोस्टिक] प्रोफाइलचेकरैपर -> मेनस्क्रीन लौट रहा है!';

  @override
  String get bunuOkuyanlarSunuDa => 'जो लोग इसे पढ़ते हैं वे इसे भी पढ़ें';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'उपयोगकर्ताओं द्वारा एप्लिकेशन या वेबसाइट खोलने पर दिखाई देने वाली घोषणाओं, उनकी अवधि और देखने/क्लिक करने की दरों को यहां प्रबंधित करें।';

  @override
  String get banaGercektenGuveniyorMusun =>
      'क्या तुम्हें सच में मुझ पर भरोसा है?';

  @override
  String get yazaski => 'समर लव';

  @override
  String get kagit1 => 'कागज';

  @override
  String get chaptersWithAudioNarration =>
      'ऑडियो कथन वाले अध्याय एक प्रीमियम ऑडियो प्लेयर खोलते हैं जिसमें कराओके-शैली टेक्स्ट ट्रैकिंग, एक इक्वलाइज़र, बुकमार्किंग, गति नियंत्रण, स्लीप टाइमर और डाउनलोड विकल्प शामिल हैं।';

  @override
  String get isimsizEser => 'शीर्षक रहित कार्य';

  @override
  String get henuzHikayeBulunamadi => 'अभी तक कोई कहानियाँ नहीं मिलीं';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '\$श्रेणी - अन्वेषण - कोडेक्स';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'जब आप अपनी आँखें बंद करते हैं तो जो ध्वनि आप सुनते हैं वह वास्तव में अतीत की मूक चीख है।';

  @override
  String get kullaniciYok => 'कोई उपयोगकर्ता नहीं!';

  @override
  String get str1824Yas => '18 - 24 वर्ष';

  @override
  String get yorumOrani => 'टिप्पणी दर';

  @override
  String get isimsizKitap => 'शीर्षक रहित पुस्तक';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'संगीत की शुरुआत just_audio से हुई।';

  @override
  String get terkNoktasi => '🔴 परित्याग बिंदु';

  @override
  String get italya => 'इटली';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount सिक्के';
  }

  @override
  String get sistemYapilandirma => 'सिस्टम और कॉन्फ़िगरेशन';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes मिनट पहले';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'आप अपने खाली समय में क्या करते हैं?';

  @override
  String get ara => 'खोजें...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours घंटे पहले';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '\$नेटअर्जित सिक्के';
  }

  @override
  String get acilisPopupDuyurulari => 'पॉप-अप घोषणाएँ खुल रही हैं';

  @override
  String get zorBirKararVermek =>
      'आपको एक कठिन निर्णय लेना होगा. आप जो भी करें?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] आपके द्वारा साझा की गई कोई बात पसंद आई।';

  @override
  String get profilepicurl => 'प्रोफ़ाइलPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'उसे महल का गुप्त दरवाजा खोलने दो';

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
  String get ornBolum4tenDiyalog => 'उदा.: अध्याय 4 से एक अविस्मरणीय संवाद...';

  @override
  String get profilFotografiSubtitle =>
      'गोलाकार अवतार जो आपकी कहानियों और टिप्पणियों में दिखाई देगा।';

  @override
  String get kapakFotografiSubtitle =>
      'आपकी प्रोफ़ाइल के शीर्ष पर प्रदर्शित होने वाली चौड़ी छवि। अनुशंसित: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ने आपको \"$chapterTitle\" अध्याय उपहार में दिया!';
  }

  @override
  String get birOkur => 'एक पाठक';

  @override
  String get codysStudyo => 'कोडीज़ स्टूडियो';

  @override
  String get yeniCodysTeaserOlustur => 'नया कोडीज़ टीज़र बनाएं';

  @override
  String get codysYayinla => 'कोडीज़ प्रकाशित करें';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'एक्सप्लोर पर कोडीज़ टीज़र प्रकाशित करें';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. कहानी का संबंध (वैकल्पिक)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'अपने कोडीज़ टीज़र को अपनी प्रकाशित कहानियों में से किसी एक से लिंक करें।';

  @override
  String get alintiTeaserMetni => '2. उद्धरण और टीज़र टेक्स्ट';

  @override
  String get yazarNotuAciklama => '3. लेखक की टिप्पणी / विवरण (वैकल्पिक)';

  @override
  String get gorselDegradeTasarimi => '4. विज़ुअल और ग्रेडिएंट डिज़ाइन';

  @override
  String get bagimsizCodys => 'स्वतंत्र कोडीज़';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'आपकी कोई प्रकाशित कहानी नहीं है। आप स्वतंत्र रूप से भी कोडीज़ प्रकाशित कर सकते हैं।';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'कोडीज़ साझा करने के लिए आपको लॉग इन करना होगा।';

  @override
  String get codysBasariylaYayinlandi => 'कोडीज़ सफलतापूर्वक प्रकाशित हुआ! 🎉';

  @override
  String get codysOlusturCodex => 'कोडीज़ बनाएं - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'क्या आप वाकई \"$title\" नोड को हटाना चाहते हैं?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" हटा दिया गया।';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Codex ऐप पर यह शानदार इंटरैक्टिव कहानी पढ़ें: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'पाठकों को आकर्षित करने के लिए एक संक्षिप्त विवरण लिखें। यह आपकी कहानी का प्रदर्शन टेक्स्ट है...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'पासवर्ड नहीं बनाया जा सका: $error';
  }

  @override
  String get buradanBaslaUst => '1. यहाँ से शुरू करें';

  @override
  String get hikayeSonuUst => 'कहानी का अंत';

  @override
  String get kararNoktasiUst => 'निर्णय बिंदु';

  @override
  String get son => 'अंत';

  @override
  String get eksik => 'लापता';

  @override
  String get baslikZorunlu => 'शीर्षक *';

  @override
  String get kategoriZorunlu => 'श्रेणी *';

  @override
  String get dilZorunlu => 'भाषा *';

  @override
  String get hedefKitle => 'लक्षित दर्शक';

  @override
  String get kapakResmiUst => 'कवर छवि';

  @override
  String get orijinal => 'मूल';

  @override
  String get isimsizHikaye => 'शीर्षकहीन कहानी';

  @override
  String get azOnce => 'अभी-अभी';

  @override
  String get begen => 'पसंद';

  @override
  String get yorum => 'टिप्पणी';

  @override
  String get hediye => 'उपहार';

  @override
  String get geri => 'पीछे';

  @override
  String get yetiskin => 'वयस्क';

  @override
  String get karakterler => 'पात्र';

  @override
  String get evet => 'हाँ';

  @override
  String get hayir => 'नहीं';

  @override
  String get genel => 'सामान्य';

  @override
  String get detaylar => 'विवरण';

  @override
  String get ayarlar => 'सेटिंग्स';

  @override
  String get yeniHikayeOlustur => 'नई कहानी बनाएं';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'अपनी कहानी की बुनियादी जानकारी निर्धारित करें';

  @override
  String get anonim => 'अनाम';

  @override
  String get bolumlerUpper => 'अध्याय';

  @override
  String get yazarUpper => 'लेखक';

  @override
  String get yorumlarUpper => 'टिप्पणियाँ';

  @override
  String get duetBadge => 'युगलबंदी';

  @override
  String get interaktifUpper => 'इंटरएक्टिव';

  @override
  String get goruntulenmeStat => 'देखे जाने की संख्या';

  @override
  String get begeniStat => 'पसंद';

  @override
  String get yorumStat => 'टिप्पणियाँ';

  @override
  String get kelimeStat => 'शब्द';

  @override
  String get okumaStat => 'पढ़ने का समय';

  @override
  String get yayinTarihiLabel => 'प्रकाशन तिथि';

  @override
  String get durumLabel => 'स्थिति';

  @override
  String get dilLabel => 'भाषा';

  @override
  String get telifLabel => 'कॉपीराइट';

  @override
  String get hedefKitleLabel => 'लक्षित दर्शक';

  @override
  String get kelimeSuffix => 'शब्द';

  @override
  String get dakikaSuffix => 'मिनट';

  @override
  String get saatSuffix => 'घंटे';

  @override
  String bolumParam(Object number) {
    return 'अध्याय $number';
  }

  @override
  String get badgeOriginal => 'ओरिजिनल';

  @override
  String get readsCountSuffix => 'बार पढ़ा गया';

  @override
  String get likesCountSuffix => 'पसंद';

  @override
  String get collectionNightReadsTitle => 'रात के पाठ';

  @override
  String get collectionNightReadsSubtitle =>
      'सोने से पहले सम्मोहक रहस्य और रोमांचक कहानियाँ';

  @override
  String get collectionEpicWorldsTitle => 'महाकाव्य दुनिया';

  @override
  String get collectionEpicWorldsSubtitle =>
      'जादुई साम्राज्य, ड्रेगन और पौराणिक यात्राएं';

  @override
  String get collectionHeartbeatTitle => 'दिल की धड़कन';

  @override
  String get collectionHeartbeatSubtitle =>
      'जुनूनी प्यार, अविस्मरणीय मुलाकातें और तीव्र भावनाएं';

  @override
  String get tagTrailers => '🎬 ट्रेलर';

  @override
  String get tagAudio => '🎙️ ऑडियो';

  @override
  String get tagNewDiscoveries => '✨ नई खोजें';

  @override
  String get startCodysFeed => 'Cody\'s फ़ीड शुरू करें';

  @override
  String get firstChapter => 'अध्याय 1';

  @override
  String get untitledBook => 'अनाम पुस्तक';

  @override
  String get tagGlobal => 'वैश्विक';

  @override
  String get enYeni => 'नवीनतम';

  @override
  String get sonuc => 'परिणाम';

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
      'कृपया कोडेक्स पर कहानियाँ और अध्याय पढ़ने के लिए लॉग इन करें।';

  @override
  String get storyPricingSettings => 'कहानी मूल्य निर्धारण सेटिंग्स';

  @override
  String get manageStory => 'प्रबंधित करना';

  @override
  String get notificationsSeoDesc =>
      'कोडेक्स अधिसूचनाएँ और प्रतिक्रिया केंद्र।';

  @override
  String get notificationsSubtitle =>
      'आपकी कहानियों पर गतिविधि, पढ़ने की बातचीत और सामुदायिक घोषणाएँ';

  @override
  String get markAllReadSuccess =>
      'सभी सूचनाओं को पठित के रूप में चिह्नित किया गया।';

  @override
  String get supportAndFeedback => 'समर्थन एवं प्रतिक्रिया';

  @override
  String get noNotificationsYet => 'अभी तक कोई सूचना नहीं.';

  @override
  String get contactCodexTeam => 'कोडेक्स टीम से संपर्क करें';

  @override
  String get contactCodexTeamDesc =>
      'अपनी प्रतिक्रिया, फीचर विचार या तकनीकी मुद्दे हमारे साथ साझा करें।';

  @override
  String get feedbackSentSuccess =>
      'आपकी प्रतिक्रिया सफलतापूर्वक भेज दी गई है. धन्यवाद!';

  @override
  String get loginToViewNotifications =>
      'अपनी सूचनाएं देखने के लिए लॉग इन करें';

  @override
  String get leaderboardSeoDesc =>
      'कोडेक्स लीडरबोर्ड: शीर्ष रैंकिंग वाले लेखक, ट्रेंडिंग कार्य और सबसे सक्रिय पाठक।';

  @override
  String get leaderboardSubtitle =>
      'कोडेक्स पर शीर्ष रैंकिंग वाले लेखक, ट्रेंडिंग कार्य और सबसे सक्रिय पाठक';

  @override
  String get metricReads => 'पुस्तकें';

  @override
  String get liste => 'सूची';

  @override
  String get alinti => 'उद्धरण';

  @override
  String get kategorilerVeKanallar => 'श्रेणियाँ और चैनल';

  @override
  String get tartismaBaslatAciklama =>
      'समुदाय के साथ अपने विचार साझा करें, प्रश्न पूछें या सिद्धांतों पर चर्चा करें।';

  @override
  String get reklamKoduHtmlScript =>
      'विज्ञापन कोड (HTML / स्क्रिप्ट / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'जल्दी से प्रकाशित करने के लिए';

  @override
  String get gundemdekiKonular => 'ट्रेंडिंग टॉपिक्स';

  @override
  String get ilkTartismayiSenBaslat =>
      'यहां अभी तक कोई विषय नहीं खोला गया है. एक चर्चा शुरू करने वाले प्रथम बनिए!';

  @override
  String get etiketEkleHint => 'टैग जोड़ें (जैसे #फंतासी, #अक्षर)...';

  @override
  String get tartismaIcerigi => 'चर्चा सामग्री';

  @override
  String get hikayeBagla => 'कहानी संलग्न करें';

  @override
  String get reklamKoduHint =>
      'अपना <script>...</script> या <ins class=\'adsbygoogle\'>...</ins> कोड यहां पेस्ट करें';

  @override
  String get inceleDetay => 'अन्वेषण करें';

  @override
  String get sohbetlerdeAra => 'चैट में खोजें...';

  @override
  String get bannerBaslik => 'बैनर शीर्षक';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'वेबसाइट पर मूल और स्क्रिप्ट विज्ञापन प्लेसमेंट सक्षम करता है।';

  @override
  String get saatOnce => 'घंटे पहले';

  @override
  String get lutfenBirBaslikGirin => 'कृपया एक शीर्षक दर्ज करें';

  @override
  String get sponsorlu => 'प्रायोजित';

  @override
  String get sponsorluIcerik => 'प्रायोजित सामग्री';

  @override
  String get gorsel => 'छवि';

  @override
  String get kanallardaAra => 'चैनलों में खोजें...';

  @override
  String get sen => 'आप';

  @override
  String get tartismaBasariylaOlusturuldu => 'चर्चा सफलतापूर्वक प्रकाशित!';

  @override
  String get oku => 'पढ़ें';

  @override
  String get tartismaIcerikHint => 'आपके क्या विचार हैं? विवरण यहां लिखें...';

  @override
  String get hikayeSec => 'एक कहानी चुनें';

  @override
  String get tartismaBasligiHint =>
      'मुख्य विषय का सारांश देते हुए एक आकर्षक शीर्षक लिखें...';

  @override
  String get sponsorluIcerikAciklama =>
      'हमारे समुदाय के लिए क्यूरेटेड अनुशंसाएँ और प्रकाशक घोषणाएँ।';

  @override
  String get baglantiPanoyaKopyalandi => 'लिंक क्लिपबोर्ड पर कॉपी किया गया!';

  @override
  String get haftaninYazarlari => 'सप्ताह के लेखक';

  @override
  String get egik => 'इटैलिक';

  @override
  String get birHataOlustu => 'एक त्रुटि हुई';

  @override
  String get teoriVeInceleme => 'सिद्धांत एवं समीक्षा';

  @override
  String get yenile => 'ताज़ा करें';

  @override
  String get gorselEkle => 'छवि जोड़ें';

  @override
  String get ayarlarBasariylaKaydedildi => 'सेटिंग्स सफलतापूर्वक सहेजी गईं!';

  @override
  String get lutfenBirIcerikGirin => 'कृपया चर्चा सामग्री दर्ज करें';

  @override
  String get yazarlarYukleniyor => 'लेखक लोड हो रहे हैं...';

  @override
  String get ozelSponsorBannerAyarlari => 'कस्टम प्रायोजक/प्रचार बैनर सेटिंग्स';

  @override
  String get sonucBulunamadi => 'कोई परिणाम नहीं मिला';

  @override
  String get ornekBannerAciklama =>
      'उदाहरण के लिए: अभी हमारी नई फंतासी श्रृंखला खोजें!';

  @override
  String get yeniBirTartismaBaslat => 'एक नई चर्चा शुरू करें';

  @override
  String get iptal => 'रद्द करें';

  @override
  String get dakikaOnce => 'मिनट पहले';

  @override
  String get mesajlar => 'संदेश';

  @override
  String get toplulukKurallariKisa =>
      'सम्मानजनक भाषा का प्रयोग करें, बिगाड़ने वालों के बारे में चेतावनी दें और कॉपीराइट का सम्मान करें।';

  @override
  String get ornekBannerBaslik => 'उदाहरण के लिए: सप्ताह की विशेष पुस्तक';

  @override
  String get birKanalSecin => 'एक चैनल चुनें';

  @override
  String get reklamAyarlariniKaydet => 'विज्ञापन सेटिंग सहेजें';

  @override
  String get bannerHedefBaglanti => 'बैनर लक्ष्य लिंक (यूआरएल)';

  @override
  String get kanallar => 'चैनल';

  @override
  String get reklamlariEtkinlestir => 'विज्ञापन सक्षम करें';

  @override
  String get tartismaBasligi => 'चर्चा शीर्षक';

  @override
  String get kalin => 'साहसी';

  @override
  String get hikayeAraHint => 'कहानी का शीर्षक या लेखक खोजें...';

  @override
  String get bagliHikaye => 'संलग्न कहानी';

  @override
  String get yeniBirSohbetBaslatin =>
      'किसी पाठक या लेखक के साथ बातचीत शुरू करने के लिए नया संदेश बटन खोजें या उसका उपयोग करें।';

  @override
  String get tartismayiYayinla => 'चर्चा प्रकाशित करें';

  @override
  String get profil => 'प्रोफाइल';

  @override
  String get yazarlikTavsiyesi => 'लेखन सलाह';

  @override
  String get kod => 'कोड';

  @override
  String get reklamYonetimi => 'विज्ञापन प्रबंधन';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'समुदाय के साथ अपने विचार, सिद्धांत या प्रश्न साझा करें...';

  @override
  String get reklamYonetimiAciklama =>
      'वेबसाइट पर विज्ञापन और प्रायोजक स्थान कॉन्फ़िगर करें।';

  @override
  String get toplulukKurallari => 'सामुदायिक दिशानिर्देश';

  @override
  String get hikayeHakkinda => 'कहानी के बारे में';

  @override
  String get bannerAciklama => 'बैनर विवरण';

  @override
  String get bannerGorselUrl => 'बैनर छवि यूआरएल';

  @override
  String get direktMesajlar => 'सीधे संदेश';

  @override
  String get kesfet => 'अन्वेषण करें';

  @override
  String get birSohbetSecin => 'एक चैट चुनें';

  @override
  String get pulseSixtyLanguagesLiterature => '60 भाषाओं में साहित्य';

  @override
  String get pulseAudioStoriesAndNarration => 'ऑडियो कहानियां और वर्णन';

  @override
  String get pulseInteractiveAndCoAuthored => 'इंटरैक्टिव और बहु-लेखक';

  @override
  String get pulseWriterAndReaderClubs => 'लेखक और पाठक क्लब';

  @override
  String get appleSignInAdminTitle => 'Apple के साथ साइन इन करें';

  @override
  String get appleSignInAdminSubtitle =>
      'वेब और मोबाइल उपयोगकर्ताओं के लिए Apple के साथ साइन इन विकल्प दिखाएं या छुपाएं।';

  @override
  String get secureAuthNote =>
      'सुरक्षित और एन्क्रिप्टेड लॉगिन • आपकी गोपनीयता सुरक्षित है';

  @override
  String get kitapKulubu => 'बुक क्लब';

  @override
  String get yazarlikTavsiyeleri => 'लेखन सलाह';

  @override
  String get karakterAnalizi => 'पात्र विश्लेषण';

  @override
  String get evrenTasarimi => 'विश्व निर्माण';

  @override
  String get sesliHikayeler => 'ऑडियो कहानियां';

  @override
  String get codexUyesi => 'Codex सदस्य';

  @override
  String get tartisma => 'चर्चा';

  @override
  String get tumAkis => 'सभी फ़ीड';

  @override
  String get populerVeTrend => 'लोकप्रिय और ट्रेंडिंग';

  @override
  String get benimBasliklarim => 'मेरे विषय';

  @override
  String get okur => 'पाठक';

  @override
  String get anladim => 'समझ गया';

  @override
  String get baglantiyiKopyala => 'लिंक कॉपी करें';

  @override
  String get tartisBaglantiKopyalandi =>
      'चर्चा का लिंक क्लिपबोर्ड पर कॉपी हो गया!';

  @override
  String get buYorumuSilmekIstediginize =>
      'क्या आप वाकई इस टिप्पणी को हटाना चाहते हैं?';

  @override
  String get yorumuSil => 'टिप्पणी हटाएं';

  @override
  String get userProfileNotFoundDesc =>
      'आप जिस उपयोगकर्ता प्रोफ़ाइल की तलाश कर रहे हैं वह मौजूद नहीं है या हटा दी गई है।';

  @override
  String get accountDeleted => 'खाता हटा दिया गया';

  @override
  String get accountDeletedDesc =>
      'इस उपयोगकर्ता ने अपना खाता हटा दिया है या खाता अब सक्रिय नहीं है।';

  @override
  String get yazaraAboneOl => 'लेखक की सदस्यता लें';

  @override
  String get jetonPaketleri => 'सिक्का पैकेज';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s लिंक क्लिपबोर्ड पर कॉपी हो गया!';

  @override
  String get seckinIcerik => 'प्रीमियम सामग्री';

  @override
  String get yazarProfilineGit => 'प्रोफ़ाइल पर जाएं';

  @override
  String get kayitliKitaplar => 'सहेजी गई कहानियाँ';

  @override
  String get kutuphanemdeAraHint => 'पुस्तकालय में खोजें (शीर्षक, लेखक)...';

  @override
  String get sonEklenenler => 'हाल ही में जोड़े गए';

  @override
  String get sonOkunanlar => 'हाल ही में पढ़ा गया';

  @override
  String get dilVeBolge => 'भाषा और क्षेत्र';

  @override
  String get gorselIipucu => 'छवि युक्ति';

  @override
  String get galeriyiAc => 'गैलरी खोलें';

  @override
  String get versiyon => 'संस्करण';

  @override
  String get bugunKatildin => 'आज शामिल हुए';

  @override
  String get bugunKatildi => 'आज शामिल हुए';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'आपकी अभी तक कोई सदस्यता नहीं है।';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'आप अपने पसंदीदा लेखकों का समर्थन करने के लिए उनकी सदस्यता ले सकते हैं।';

  @override
  String get toplamAbonelik => 'कुल सदस्यताएँ';

  @override
  String get sizeOzelAvantajlar => 'आपके विशेष लाभ:';

  @override
  String get bolumOkundu => 'अध्याय पढ़े गए';

  @override
  String get kararSorusu => 'निर्णय प्रश्न';

  @override
  String get kararSorusuOrnek => 'उदा. क्या सारा को दरवाजा खोलना चाहिए?';

  @override
  String get henuzAbonenizBulunmuyor => 'आपके अभी तक कोई ग्राहक नहीं हैं।';

  @override
  String get satinAlAction => 'खरीदें';

  @override
  String get tumunuSatinAl => 'सभी अध्याय खरीदें';

  @override
  String get tumBolumleriTekSeferdeAc => 'एक बार में सभी अध्याय अनलॉक करें';

  @override
  String get tumBolumlerAcildi => 'सभी अध्याय अनलॉक हो गए! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'मूल्य निर्धारण सफलतापूर्वक अपडेट किया गया! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'कस्टम अध्याय और थोक अनलॉक मूल्य निर्धारण सेट करें';

  @override
  String get yetersizBakiyeHata => 'अपर्याप्त शेष राशि या कोई त्रुटि हुई।';

  @override
  String get readAction => 'पढ़ें';

  @override
  String get inceleAction => 'देखें';

  @override
  String get yeniListeOlustur => 'नई सूची बनाएं';

  @override
  String get koleksiyonOlusturuldu => 'संग्रह बनाया गया!';

  @override
  String get listeyiSil => 'सूची हटाएं';

  @override
  String get listeSilindi => 'सूची हटा दी गई।';

  @override
  String get inLibrary => 'पुस्तकालय में';

  @override
  String get addToLibrary => 'पुस्तकालय में जोड़ें';

  @override
  String get harikaExclamation => 'शानदार!';

  @override
  String get abonelereSunulanAvantajlar => 'ग्राहकों के लिए लाभ:';

  @override
  String get toplamAbone => 'कुल ग्राहक';

  @override
  String get communityNewsHeadline => 'समुदाय हलचल';

  @override
  String get communityLiveBadge => 'लाइव';

  @override
  String communityUserJoined(String name) {
    return '$name Codex से जुड़े! स्वागत है! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name ने अपनी पहली पुस्तक प्रकाशित की: \"$title\" 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name ने एक नई कहानी साझा की: \"$title\" ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '\"$title\" अब ट्रेंड कर रही है! 🔥';
  }

  @override
  String get communityJustNow => 'अभी-अभी';

  @override
  String get communityViewAction => 'देखें';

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
  String get exploreSubtitle => 'कहानियां, ब्रह्मांड और लेखक खोजें';

  @override
  String get popularGenres => 'लोकप्रिय शैलियाँ';

  @override
  String get genresCountSuffix => 'शैलियाँ';

  @override
  String get curatedBadge => 'क्यूरेटेड';

  @override
  String get topTenBadge => 'शीर्ष 10';

  @override
  String get trendingRankBadge => 'ट्रेंडिंग';

  @override
  String get storyCountUnit => 'कृतियाँ';

  @override
  String get codexOriginalBadge => 'CODEX मूल';

  @override
  String get newReleases => 'नई रिलीज';

  @override
  String get popularAuthors => 'लोकप्रिय लेखक';

  @override
  String get anonymousUser => 'अनाम';

  @override
  String get newBadge => 'नया';

  @override
  String get chapterDecisionPoll => 'अध्याय अंत निर्णय सर्वेक्षण';

  @override
  String get pollClosed => 'समाप्त';

  @override
  String pollSubtitleDesc(int count) {
    return 'लेखक सर्वाधिक मतों के आधार पर अगला अध्याय बना सकते हैं • $count वोट';
  }

  @override
  String pollVoteCount(int count) {
    return '$count वोट';
  }

  @override
  String get endOfChapterPollTitle =>
      'अध्याय अंत निर्णय / भविष्यवाणी सर्वेक्षण';

  @override
  String get addEndOfChapterPoll => 'अध्याय अंत सर्वेक्षण जोड़ें';

  @override
  String get endOfChapterPollDesc =>
      'पाठक अध्याय के अंत में कहानी के विकल्पों या भविष्यवाणियों पर वोट कर सकते हैं।';

  @override
  String get updateChapterAndPollDesc =>
      'परिवर्तन और सर्वेक्षण सेटिंग्स अपडेट करें।';

  @override
  String get pollBadge => 'सर्वेक्षण';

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
