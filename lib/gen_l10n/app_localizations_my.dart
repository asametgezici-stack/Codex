// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Cody ရဲ့';

  @override
  String get codySubtitle => 'ပွတ်ဆွဲခြင်းဖြင့် ဇာတ်လမ်းအသစ်များကို ရှာဖွေပါ။';

  @override
  String get publish => 'ထုတ်ဝေသည်။';

  @override
  String get selectStoryOptional => '1. Story ကို ရွေးပါ (ချန်လှပ်ထားနိုင်သည်)';

  @override
  String get noStoryNeeded =>
      'သင့်ပို့စ်ကို ဇာတ်လမ်းတစ်ခုနှင့် လင့်ခ်ချိတ်ရန် မလိုအပ်ပါ။';

  @override
  String get independentPost => 'လွတ်လပ်သောပို့စ်';

  @override
  String get selectColor => 'အရောင်ကို ရွေးပါ။';

  @override
  String get sendMessage => 'Message အဖြစ် ပေးပို့ပါ။';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nဒီ Cody ကြီးကို Codex အက်ပ်မှာ ရှာတွေ့ခဲ့တယ်။ ✨\nယခုဒေါင်းလုဒ်လုပ်ပါ- play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Cody ဖန်တီးပါ။';

  @override
  String get livePreview => 'တိုက်ရိုက်အကြိုသုံးသပ်ချက်';

  @override
  String get quoteHint => 'ဤနေရာတွင် ထင်ရှားသော ကိုးကားချက်ကို ရေးပါ...';

  @override
  String get gradientPresets => 'Gradient ကြိုတင်သတ်မှတ်မှုများ';

  @override
  String get codySuccess => 'Cody ကို အောင်မြင်စွာ ထည့်သွင်းခဲ့သည်။ 🎉';

  @override
  String get codyEmpty => 'Codys မရှိသေးပါ။';

  @override
  String get saved => 'သိမ်းဆည်းထားသည်။';

  @override
  String get savedTeasersSubtitle => 'သင်၏သိမ်းဆည်းထားသော ပို့စ်များ';

  @override
  String get noSavedTeasers => 'သင်သည် မည်သည့်ပို့စ်ကိုမျှ မသိမ်းဆည်းရသေးပါ။';

  @override
  String get readingList => 'ဖတ်ရန်စာရင်း';

  @override
  String get premiumMembership => 'ပရီမီယံအသင်းဝင်ခြင်း။';

  @override
  String get premiumBenefit => 'အကန့်အသတ်မရှိဖတ်ခြင်းနှင့်စာရေး';

  @override
  String get readingHistory => 'သမိုင်းဖတ်ခြင်း။';

  @override
  String get coinStore => 'အကြွေစေ့အရောင်းဆိုင်';

  @override
  String get dayMode => 'နေ့မုဒ်';

  @override
  String get nightMode => 'ညမုဒ်';

  @override
  String get helpSupport => 'အကူအညီ & ပံ့ပိုးမှု';

  @override
  String get shareApp => 'အက်ပ်ကို မျှဝေပါ။';

  @override
  String get viewProfile => 'ပရိုဖိုင်ကိုကြည့်ရှုပါ။';

  @override
  String get shareAppText =>
      'Codex - Story Reading & Writing Platform\n\nထောင်ပေါင်းများစွာသော ဇာတ်လမ်းများကို ရှာဖွေပါ၊ သင့်ကိုယ်ပိုင် ရေးပါ။\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'ရှာဖွေပါ။';

  @override
  String get noDiscoverContent => 'ရှာဖွေတွေ့ရှိရန် အကြောင်းအရာမရှိသေးပါ။';

  @override
  String sharedTeaser(String title) {
    return 'Cody ကို မျှဝေထားသည်- $title';
  }

  @override
  String sentTo(String name) {
    return '$name သို့ ပို့သည်';
  }

  @override
  String get sendToFriend => 'သူငယ်ချင်းထံ ပို့ပါ။';

  @override
  String get searchFriend => 'သူငယ်ချင်းရှာပါ...';

  @override
  String get ok => 'အိုကေ';

  @override
  String get cancel => 'မလုပ်တော့';

  @override
  String get delete => 'ဖျက်ပါ။';

  @override
  String error(String errorMessage) {
    return 'အမှား- $errorMessage';
  }

  @override
  String get loading => 'ဖွင့်နေသည်...';

  @override
  String get trendingStories => 'ခေတ်စားနေသော ဇာတ်လမ်းများ 🔥';

  @override
  String get bestOfWeek => 'တစ်ပတ်တာအကောင်းဆုံး';

  @override
  String get bestOfWeekDesc => 'ဒီတစ်ပတ်မှာ အများဆုံးဖတ်တယ်။';

  @override
  String get hiddenGems => 'ဝှက်ထားသော ကျောက်မျက်ရတနာများ';

  @override
  String get hiddenGemsDesc => 'ဖော်ထုတ်ဖို့ စောင့်နေပါတယ်။';

  @override
  String get shortAndSweet => 'တိုတိုနှင့် ချောသည်။';

  @override
  String get shortAndSweetDesc => 'တစ်ထိုင်တည်းနဲ့ ပြီးနိုင်တဲ့ ဇာတ်လမ်းတွေပါ။';

  @override
  String get featuredCollections => 'အထူးအသားပေး စုစည်းမှုများ';

  @override
  String get freshAuthors => '🌟 လတ်ဆတ်သောစာရေးဆရာများ';

  @override
  String get waitingToBeDiscovered =>
      '💎 ရှာဖွေတွေ့ရှိရန် စောင့်မျှော်နေပါသည်။';

  @override
  String get whatsYourMood => 'မင်းရဲ့ စိတ်ဓာတ်က ဘယ်လိုလဲ။';

  @override
  String get moodSad => 'ဝမ်းနည်းစရာ';

  @override
  String get moodExciting => 'စိတ်လှုပ်ရှားစရာ';

  @override
  String get moodRomantic => 'အချစ်ရေး';

  @override
  String get moodScary => 'ကြောက်စရာ';

  @override
  String get moodRelaxing => 'စိတ်လျှော့ပါ။';

  @override
  String get moodMysterious => 'ဆန်းကြယ်သည်။';

  @override
  String get moodFunny => 'ရယ်စရာ';

  @override
  String get processing => 'လုပ်ဆောင်နေသည်...';

  @override
  String get save => 'သိမ်းဆည်းပါ။';

  @override
  String get update => 'မွမ်းမံ';

  @override
  String get add => 'ထည့်ပါ။';

  @override
  String get close => 'ပိတ်လိုက်';

  @override
  String get send => 'ပို့ပါ။';

  @override
  String get share => 'မျှဝေပါ။';

  @override
  String get message => 'မက်ဆေ့ချ်';

  @override
  String get linkCopied => 'လင့်ခ်ကို ကလစ်ဘုတ်သို့ ကူးယူထားသည်။';

  @override
  String get edit => 'တည်းဖြတ်ပါ။';

  @override
  String get remove => 'ဖယ်ရှားပါ။';

  @override
  String get unknown => 'မသိ';

  @override
  String get status => 'အဆင့်အတန်း';

  @override
  String get reject => 'ငြင်းပယ်ပါ။';

  @override
  String get pay => 'ပေးဆပ်ပါ။';

  @override
  String get price => 'စျေးနှုန်း';

  @override
  String get yes => 'ဟုတ်ကဲ့';

  @override
  String get no => 'မရှိ';

  @override
  String get all => 'အားလုံး';

  @override
  String loginFailed(String error) {
    return 'အကောင့်ဝင်ခြင်း မအောင်မြင်ပါ- $error';
  }

  @override
  String generalError(String message) {
    return 'အထွေထွေအမှား- $message';
  }

  @override
  String get googleUser => 'Google အသုံးပြုသူ';

  @override
  String get defaultBioReader => 'မင်္ဂလာပါ၊ ကျွန်ုပ်သည် စာဖတ်သူအသစ်ဖြစ်ပါသည်။';

  @override
  String get defaultBioWriter => 'မင်္ဂလာပါ၊ ငါက စာရေးဆရာအသစ်ပါ။';

  @override
  String get fillAllFields => 'ကွက်လပ်အားလုံးကို ဖြည့်ပါ။';

  @override
  String get ageRestrictionError =>
      'ဤအက်ပ်ကိုအသုံးပြုရန် သင်သည် အနည်းဆုံး အသက် 13 နှစ်ရှိရမည်။';

  @override
  String get unknownError => 'အမှားဖြစ်သွားသည်၊ ကျေးဇူးပြု၍ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get login => 'ဝင်မည်။';

  @override
  String get signup => 'စာရင်းသွင်းပါ။';

  @override
  String get email => 'အီးမေးလ်';

  @override
  String get invalidEmail =>
      'သင်သည် မမှန်ကန်သော အီးမေးလ်လိပ်စာကို ထည့်သွင်းခဲ့သည်။';

  @override
  String get username => 'အသုံးပြုသူအမည်';

  @override
  String get usernameHint => 'ဥပမာ- စာအုပ်ပိုး';

  @override
  String get usernameLengthError => 'အနည်းဆုံး စာလုံး 4 လုံး။';

  @override
  String get usernameSpaceError => 'နေရာလွတ်များ မပါဝင်နိုင်ပါ။';

  @override
  String get password => 'စကားဝှက်';

  @override
  String get passwordLengthError => 'အနည်းဆုံး စာလုံး 6 လုံး။';

  @override
  String get gender => 'ကျား၊';

  @override
  String get female => 'အပျို';

  @override
  String get male => 'အထီး';

  @override
  String get preferNotToSay => 'မပြောလိုပါ။';

  @override
  String get birthDate => 'မွေးရက်';

  @override
  String get select => 'ရွေးချယ်ပါ။';

  @override
  String get or => 'သို့မဟုတ်';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'အကောင့်မရှိဘူးလား။ စာရင်းသွင်းပါ။';

  @override
  String get haveAccountLogin => 'အကောင့်ရှိပြီးသားလား။ ဝင်မည်။';

  @override
  String get oneLastStep => 'နောက်ဆုံးအဆင့်တစ်ခု။ 🎉';

  @override
  String get completeInfoToContinue => 'ရှေ့ဆက်ရန် သင့်အချက်အလက်ကို ဖြည့်ပါ။';

  @override
  String get chooseUsername => 'အသုံးပြုသူအမည်ကို ရွေးပါ။';

  @override
  String get completeRegistration => 'မှတ်ပုံတင်ခြင်းအပြည့်အစုံ';

  @override
  String get loginNeededTitle => 'အကောင့်ဝင်ရန် လိုအပ်ပါသည်။';

  @override
  String get loginNeededSubtitle =>
      'ဤလုပ်ဆောင်ချက်ကိုလုပ်ဆောင်ရန် သင်သည် လော့ဂ်အင်ဝင်ရန် လိုအပ်သည်။';

  @override
  String get signInWithGoogle => 'Google ဖြင့် အကောင့်ဝင်ပါ။';

  @override
  String get signInWithApple => 'Apple ဖြင့် ဝင်ရောက်ပါ။';

  @override
  String get otherLoginOptions => 'အခြား Login Options များ';

  @override
  String get writerPortal => 'စာရေးဆရာ ပေါ်တယ်';

  @override
  String get continuingStories => 'ဆောင်ရွက်ဆဲ';

  @override
  String get completedStories => 'ပြီးပါပြီ။';

  @override
  String get saving => 'သိမ်းဆည်းနေသည်...';

  @override
  String get storyPublished => 'ဇာတ်လမ်း ထုတ်ဝေပြီးပါပြီ။';

  @override
  String get draftCreated => 'မူကြမ်းကို ဖန်တီးထားသည်။';

  @override
  String get writeNewStory => 'ဇာတ်လမ်းအသစ်ရေးပါ။';

  @override
  String get noCompletedStories =>
      'သင့်တွင် ပြီးပြည့်စုံသော ဇာတ်လမ်းများ မရှိသေးပါ။';

  @override
  String get noStoriesYet => 'သင့်တွင် ဇာတ်လမ်းများ မရှိသေးပါ။';

  @override
  String get untitled => 'ခေါင်းစဉ်တပ်မထား';

  @override
  String get draft => 'ကြမ်း';

  @override
  String get createNewStory => 'ဇာတ်လမ်းအသစ်ဖန်တီးပါ။';

  @override
  String get create => 'ဖန်တီးပါ။';

  @override
  String get selectCover => 'မျက်နှာဖုံးကို ရွေးပါ။';

  @override
  String get storyTitleLabel => 'ဇာတ်လမ်းခေါင်းစဉ်';

  @override
  String get categoriesLabel => 'အမျိုးအစားများ (၁ ခုသာ ရွေးပါ)';

  @override
  String get selectCategory => 'အမျိုးအစားကို ရွေးပါ။';

  @override
  String get selectCategorySingle => 'အမျိုးအစားကို ရွေးပါ (1 သာ)';

  @override
  String get heroes => 'သူရဲကောင်းများ';

  @override
  String get addCharacterName => 'ဇာတ်ကောင်အမည်ထည့်ပါ။';

  @override
  String get targetAudience => 'ပစ်မှတ်ထား ပရိသတ်';

  @override
  String get adultLabel => 'အရွယ်ရောက်ပြီးသူ (18+)';

  @override
  String get descriptionIntro => 'ဖော်ပြချက် / INTRO';

  @override
  String get writeIntroWithAI => 'AI ဖြင့် Intro ရေးပါ။';

  @override
  String get summaryHint =>
      'စာဖတ်သူများကို ဆွဲဆောင်နိုင်သော နိဒါန်း သို့မဟုတ် အကျဉ်းချုပ် ရေးပါ...';

  @override
  String get addTagHint => 'Tag ထည့်ပါ (Enter နှိပ်ပါ)';

  @override
  String get copyrights => 'မူပိုင်ခွင့်များ';

  @override
  String get copyrightType => 'မူပိုင်ခွင့်အမျိုးအစား';

  @override
  String get allRightsReserved => 'ရပိုင်ခွင့်များ';

  @override
  String get allRightsReservedDesc =>
      'စာရေးသူသည် ဤလုပ်ငန်းအတွက် လုပ်ပိုင်ခွင့်အားလုံးကို ပိုင်ဆိုင်သည်။ မည်သည့်အပိုင်းကိုမျှ ခွင့်ပြုချက်မရှိဘဲ ပြန်လည်ထုတ်လုပ်ခြင်းမပြုရ။';

  @override
  String get publicDomain => 'Public Domain';

  @override
  String get publicDomainDesc =>
      'ဤအလုပ်သည် မူပိုင်ခွင့် ကန့်သတ်ချက်များ ကင်းပါသည်။ မည်သူမဆို ၎င်းကို အသုံးပြုခြင်း၊ ပြင်ဆင်ခြင်းနှင့် ဖြန့်ဝေနိုင်သည်။';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (ရည်ညွှန်းချက်)';

  @override
  String get creativeCommonsAttributionDesc =>
      'အခြားသူများက စာရေးသူအား သင့်လျော်သော ခရက်ဒစ်ပေးသရွေ့ ဤအလုပ်ကို မျှဝေပြီး ပြုပြင်ပြောင်းလဲနိုင်ပါသည်။';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (စီးပွားရေးမဟုတ်သော)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'အခြားသူများသည် ခရက်ဒစ်ဖြင့်သာ ဤအလုပ်ကို စီးပွားဖြစ်မဟုတ်သော ရည်ရွယ်ချက်များအတွက်သာ မျှဝေနိုင်ပြီး ပြုပြင်ပြောင်းလဲနိုင်ပါသည်။';

  @override
  String get copyrightAccept =>
      'မူပိုင်ခွင့်စည်းမျဉ်းများကို ကျွန်ုပ်ဖတ်ပြီးသည်နှင့် ကျွန်ုပ်၏ဇာတ်လမ်းသည် မူရင်းဖြစ်ကြောင်း သဘောတူပါသည်။';

  @override
  String get aiRequirementWarning =>
      'ကျေးဇူးပြု၍ AI အတွက် ခေါင်းစဉ်၊ အမျိုးအစားနှင့် အနည်းဆုံး ဇာတ်ကောင်တစ်ခု ထည့်သွင်းပါ။';

  @override
  String get aiGenerating => 'AI က ဇာတ်လမ်းကို နိဒါန်းရေးနေတယ်... 🤖';

  @override
  String get introCreated => 'မိတ်ဆက်ခြင်း ပြုလုပ်ခဲ့သည်။ ✨';

  @override
  String get aiNoResponse => 'AI က မတုံ့ပြန်နိုင်ခဲ့ပါဘူး။';

  @override
  String get draftManagement => 'Draft Management';

  @override
  String get published => 'ထုတ်ဝေခဲ့သည်။';

  @override
  String get completed => 'ပြီးပါပြီ။';

  @override
  String get storyCompletedMsg =>
      'ဇာတ်လမ်းကို ပြီးစီးပြီဟု အမှတ်အသားပြုပါမည်။\nဒီဇာတ်လမ်းက ပြီးသွားတော့ အပိုင်းအသစ်တွေ ထပ်လာမှာ မဟုတ်ဘူး။\n\nဇာတ်လမ်းသည် \'ပြီးမြောက်သည်\' တဘ်သို့ ရွှေ့ပါမည်။';

  @override
  String get storyContinuingMsg =>
      'ဇာတ်လမ်းကို စဉ်ဆက်မပြတ်အဖြစ် အမှတ်အသားပြုပြီး \'လုပ်ဆောင်ဆဲ\' တက်ဘ်သို့ ရွှေ့ပါမည်။';

  @override
  String get completeStoryQuestion => 'ဇာတ်လမ်းအပြည့်အစုံ';

  @override
  String get continueStoryQuestion => 'ဇာတ်လမ်းကို ဆက်မလား။';

  @override
  String get storyCompletedSuccess => 'ဇာတ်လမ်းပြီးပါပြီ။ 🎉';

  @override
  String get storyReactivated => 'ဇာတ်လမ်းကို ပြန်လည်အသက်သွင်းခဲ့သည်။';

  @override
  String get editStoryDetails => 'ဇာတ်လမ်းအသေးစိတ်ကို တည်းဖြတ်ပါ။';

  @override
  String get isStoryPaidQuestion => 'ဒီဇာတ်လမ်းကို ပေးချေမှာလား။';

  @override
  String get publishing => 'ထုတ်ဝေနေသည်...';

  @override
  String get storyPublishedSuccess => 'ဇာတ်လမ်းကို ထုတ်ဝေခဲ့သည်။';

  @override
  String get chapterUpdated => 'အခန်းကို အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get chapterAdded => 'အခန်းထည့်ထားသည်။';

  @override
  String get wordCountBonus => '🌟 စကားလုံး 1000+ အမှတ်များ ရရှိခဲ့သည်။';

  @override
  String get chapterDeleted => 'အခန်းကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get deleteStoryQuestion => 'ဇာတ်လမ်းကို ဖျက်မလား။';

  @override
  String get deleteStoryWarning =>
      'ဤလုပ်ဆောင်ချက်ကို ပြန်ပြင်၍မရပါ။\n\n- ဒေတာဘေ့စ်မှဇာတ်လမ်းကိုဖျက်ပစ်လိမ့်မည်။\n- အခန်းများအားလုံး ဖျက်လိုက်ပါမည်။\n- ၎င်းကို စာဖတ်သူများ၏ စာကြည့်တိုက်များမှ ဖယ်ရှားပါမည်။\n\nသေချာလား?';

  @override
  String get yesDelete => 'ဟုတ်ကဲ့၊ ဖျက်ပါ။';

  @override
  String get generalStats => 'အထွေထွေစာရင်းအင်းများ';

  @override
  String get totalWords => 'စုစုပေါင်းစကားလုံးများ';

  @override
  String get totalComments => 'စုစုပေါင်း မှတ်ချက်များ';

  @override
  String get totalLikes => 'စုစုပေါင်း လိုက်ခ်များ';

  @override
  String get readDuration => 'DURATION ကိုဖတ်ပါ။';

  @override
  String get chapterInteractionAnalysis =>
      'အခန်းအပြန်အလှန် ခွဲခြမ်းစိတ်ဖြာခြင်း။';

  @override
  String get mostRatedChapter => 'အဆင့်သတ်မှတ်ခံရဆုံးအခန်း';

  @override
  String get mostCommentedChapter => 'မှတ်ချက်အများဆုံးအခန်း';

  @override
  String get scopeAnalysis => 'နယ်ပယ်ခွဲခြမ်းစိတ်ဖြာခြင်း။';

  @override
  String get longestChapter => 'အရှည်ဆုံးအခန်း';

  @override
  String get shortestChapter => 'အတိုဆုံးအခန်း';

  @override
  String get noData => 'ဒေတာမရှိပါ။';

  @override
  String get noChaptersAdded => 'အခန်းများ မထည့်ရသေးပါ။';

  @override
  String get scheduled => 'စီစဉ်ထားသည်။';

  @override
  String get publishToAddChapters =>
      'အခန်းများထည့်ရန် ဇာတ်လမ်းကို အရင်ထုတ်ဝေပါ။';

  @override
  String get writeNewChapter => 'အခန်းအသစ်ကိုရေးပါ။';

  @override
  String get untitledChapter => 'ခေါင်းစဉ်မဲ့ အခန်း';

  @override
  String get editorLoadError => 'တည်းဖြတ်သူ မှားယွင်းမှု';

  @override
  String get chapterUpper => 'အခန်း';

  @override
  String get aiWriterAssistant => '✨ AI စာရေးဆရာလက်ထောက်';

  @override
  String get continueStory => 'ဇာတ်လမ်းကို ဆက်ရန်';

  @override
  String get aiContinueDesc =>
      'ယခင်အခန်းများကို ပိုင်းခြားစိတ်ဖြာပြီး ဆက်လက်လုပ်ဆောင်ပါ။';

  @override
  String get createDraftScene => 'Draft / Scene ဖန်တီးပါ။';

  @override
  String get aiDraftDesc =>
      'အကြောင်းအရာနှင့် ဇာတ်ကောင်များကို ပေး၍ မြင်ကွင်းကို ဖန်တီးပါ။';

  @override
  String get fixGrammar => 'Grammar & Flow ကိုပြင်ပါ။';

  @override
  String get aiFixDesc => 'လက်ရှိစာသားကို တည်းဖြတ်ပါ။';

  @override
  String get sceneCreator => 'မြင်ကွင်းဖန်တီးသူ';

  @override
  String get sceneTopic => 'မြင်ကွင်းအကြောင်းအရာ/ဖြစ်ရပ်';

  @override
  String get sceneTopicHint => 'ဥပမာ- Ahmed က ရင်ဘတ်ဟောင်းကို ရှာတွေ့တယ်...';

  @override
  String get sceneCharacters => 'အခင်းအကျင်းရှိ ဇာတ်ကောင်များ';

  @override
  String get sceneCharactersHint => 'ဥပမာ- Ahmed၊ Ayse...';

  @override
  String get aiReadingHistory => 'ယခင်အခန်းများကို ဖတ်ရှုပြီး ဆက်ရန်... 📖';

  @override
  String get storyContinued => 'ဇာတ်လမ်းဆက်။ ✨';

  @override
  String get turkish => 'တူရကီ';

  @override
  String get english => 'အင်္ဂလိပ်စာ';

  @override
  String get russian => 'ရုရှ';

  @override
  String get german => 'ဂျာမန်';

  @override
  String get french => 'ပြင်သစ်';

  @override
  String get spanish => 'ငပိ';

  @override
  String get italian => 'အီတလီ';

  @override
  String get aiThinking => 'AI က စဉ်းစားနေတယ်... 🤖';

  @override
  String get added => 'ထပ်ပြောပါသည်။';

  @override
  String get aiResults => 'AI ရလဒ်များ';

  @override
  String get publishingOptions => 'ထုတ်ဝေခြင်း ရွေးချယ်စရာများ';

  @override
  String get publishNow => 'ယခုထုတ်ဝေပါ။';

  @override
  String get publishNowDesc => 'အခန်းကို ချက်ချင်းမြင်ရသည်။';

  @override
  String get schedulePublish => 'ထုတ်ဝေရန်အချိန်ဇယား';

  @override
  String get schedulePublishDesc =>
      'ရက်စွဲနှင့် အချိန်ကို ရွေးချယ်ရန် ရွှေ့ပါ။';

  @override
  String get selectDate => 'ရက်စွဲကို ရွေးပါ။';

  @override
  String get deleteChapter => 'အခန်းကိုဖျက်ပါ။';

  @override
  String get deleteChapterConfirm => 'ဤအခန်းကို ဖျက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get draftSaved => 'မူကြမ်းကို သိမ်းဆည်းပြီးပါပြီ။';

  @override
  String get editChapter => 'အခန်းကို တည်းဖြတ်ပါ။';

  @override
  String get newChapter => 'အခန်းသစ်';

  @override
  String get chapterTitleLabel => 'အခန်းခေါင်းစဉ်';

  @override
  String wordCount(int count) {
    return '$count စကားလုံးများ';
  }

  @override
  String get attention => 'သတိထား။';

  @override
  String get seederWarning =>
      '၎င်းသည် အသုံးပြုသူ 50 ဦးနှင့် ဒေတာဘေ့စ်သို့ ရာပေါင်းများစွာသော ဇာတ်လမ်းများကို ပေါင်းထည့်မည်ဖြစ်သည်။ ဆက်မလား။';

  @override
  String get seederSuccess => 'စမ်းသပ်ဒေတာကို အောင်မြင်စွာ ဖန်တီးပြီးပါပြီ။';

  @override
  String get fixingData => 'ဒေတာပြင်ဆင်နေသည်... ကျေးဇူးပြု၍ ခဏစောင့်ပါ။';

  @override
  String get dataFixed =>
      'ဒေတာကို အောင်မြင်စွာ ပြင်ဆင်ပြီးပါပြီ။ သင်ယခုရှာဖွေနိုင်သည်။';

  @override
  String get logoUpdated => 'လိုဂိုကို အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get logoReset => 'မူရင်းလိုဂိုသို့ ပြန်လည်သတ်မှတ်ပါ။';

  @override
  String get paymentSuccess => 'ငွေပေးချေမှု အောင်မြင်ပါသည်။';

  @override
  String get requestRejected => 'တောင်းဆိုချက်ကို ပယ်ချခဲ့သည်။';

  @override
  String get userVerified =>
      'အသုံးပြုသူ အတည်ပြုပြီးပါပြီ။ အပြာရောင် အမှတ်အသားကို အကြောင်းမဲ့။';

  @override
  String get featuredLimitError => 'ပြခန်းတွင် စာအုပ် ၅ အုပ်သာ ထည့်နိုင်သည်။';

  @override
  String get addedToFeatured => 'SHOWCASE တွင်ထည့်ထားသောစာအုပ်။';

  @override
  String get removedFromFeatured => 'စာအုပ်ကို ShowCASE မှ ဖယ်ရှားလိုက်ပါပြီ။';

  @override
  String get addNewPackage => 'ပက်ကေ့ဂျ်အသစ်ထည့်ပါ။';

  @override
  String get editPackage => 'ပက်ကေ့ဂျ်ကို တည်းဖြတ်ပါ။';

  @override
  String get coinAmountHint => 'အကြွေစေ့ပမာဏ (EX: 100)';

  @override
  String get priceHint => 'စျေးနှုန်း (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'အတည်ပြုချက်ကို ဖျက်ပါ။';

  @override
  String get packageDeleteWarning => 'ဤပက်ကေ့ဂျ်ကို စတိုးဆိုင်မှ ဖယ်ရှားပါမည်။';

  @override
  String get adminPanel => 'စီမံခန့်ခွဲသူ';

  @override
  String get dashboard => 'ဒိုင်ခွက်';

  @override
  String get sales => 'အရောင်း';

  @override
  String get payments => 'ငွေပေးချေမှုများ';

  @override
  String get approvals => 'အတည်ပြုချက်များ';

  @override
  String get store => 'စတိုးဆိုင်';

  @override
  String get showcase => 'ပြခန်း';

  @override
  String get settings => 'ဆက်တင်များ';

  @override
  String get generalStatus => 'အထွေထွေအခြေအနေ';

  @override
  String get totalRevenue => 'စုစုပေါင်းဝင်ငွေ';

  @override
  String get totalExpense => 'စုစုပေါင်းကုန်ကျစရိတ်';

  @override
  String get netProfit => 'အသားတင်အမြတ်';

  @override
  String get totalSales => 'စုစုပေါင်းရောင်းချမှု';

  @override
  String get paidRequests => 'အခကြေးငွေတောင်းခံမှုများ';

  @override
  String get databaseTools => 'ဒေတာဘေ့စ် ကိရိယာများ';

  @override
  String get createTestData => 'စမ်းသပ်ဒေတာကို ဖန်တီးပါ (အသုံးပြုသူ ၅၀)';

  @override
  String get fixData => 'လက်ရှိဒေတာကိုပြင်ပါ (သော့ချက်စာလုံးများထည့်ပါ)';

  @override
  String get searchNameOrEmail => 'အမည် သို့မဟုတ် အီးမေးလ်ကို ရှာဖွေပါ။';

  @override
  String get noRecordFound => 'မှတ်တမ်းမတွေ့ပါ။';

  @override
  String get noRequests => 'အယူခံများမရှိပါ။';

  @override
  String get noPendingRequests => 'ဆိုင်းငံ့ထားသော အယူခံများ မရှိပါ။';

  @override
  String get noEmail => 'အီးမေးလ်မရှိပါ။';

  @override
  String get noPackagesAdd => 'ပက်ကေ့ခ်ျများ မရှိပါ။ ထည့်ပါ (+)';

  @override
  String get codexCoin => 'CODEX အကြွေစေ့';

  @override
  String get searchBookTitle => 'ရှာဖွေရန် စာအုပ် ခေါင်းစဉ်...';

  @override
  String get bookNotFound => 'စာအုပ်ကို ရှာမတွေ့ပါ။';

  @override
  String showcaseNumber(int number) {
    return 'ပြခန်းနံပါတ်- $number';
  }

  @override
  String get addToShowcase => 'ပြခန်းသို့ထည့်ပါ။';

  @override
  String get full5of5 => 'အပြည့်အစုံ (၅/၅)';

  @override
  String get appearanceLogo => 'ပုံပန်းသဏ္ဍာန်နှင့် လိုဂို';

  @override
  String get currentLogo => 'လက်ရှိ လိုဂို';

  @override
  String get uploadLogo => 'လိုဂိုကို အပ်လုဒ်လုပ်ပါ။';

  @override
  String get resetToDefault => 'မူရင်းအတိုင်း ပြန်သတ်မှတ်ပါ။';

  @override
  String logoSize(int size) {
    return 'လိုဂို SIZE- ${size}px';
  }

  @override
  String get themeColors => 'အပြင်အဆင် အရောင်များ';

  @override
  String get primaryColor => 'မူလအရောင်';

  @override
  String get backgroundColor => 'နောက်ခံအရောင်';

  @override
  String get pickColor => 'အရောင်ရွေးပါ။';

  @override
  String get editorsChoice => 'တည်းဖြတ်သူ၏ရွေးချယ်မှု';

  @override
  String get readNow => 'ယခုဖတ်ပါ။';

  @override
  String get storiesOfTheDay => '📅 နေ့၏ပုံပြင်များ';

  @override
  String get completedStoriesSection => '✅ ပြီးပြည့်စုံသော ဇာတ်လမ်းများ';

  @override
  String get codexPicks => 'CODEX ရွေးချယ်မှုများ ✨';

  @override
  String get immersiveStories => 'နှစ်မြှုပ်ဇာတ်လမ်း 😲';

  @override
  String get codexOriginals => 'CODEX မူရင်းများ';

  @override
  String get popularTrend => 'လူကြိုက်များပြီး ခေတ်စားနေသည်။';

  @override
  String get browseCategories => 'အမျိုးအစားများကို ရှာဖွေပါ။';

  @override
  String get homeTab => 'အိမ်';

  @override
  String get exploreTab => 'စူးစမ်းပါ။';

  @override
  String get writeTab => 'ရေးပါ။';

  @override
  String get libraryTab => 'စာကြည့်တိုက်';

  @override
  String get profileTab => 'ကိုယ်ရေးအကျဉ်း';

  @override
  String get codexAiEnabled => 'CODEX AI ကို ဖွင့်ထားသည်။';

  @override
  String get aiRequirementTitle => '💡စနစ်လိုအပ်ချက်များ';

  @override
  String get aiRequirementBody =>
      'Codex AI သည် ဇာတ်လမ်းဇာတ်ကောင်များနှင့် အချိန်နှင့်တစ်ပြေးညီ အပြန်အလှန်ဆက်သွယ်နိုင်စေသည့် စွမ်းဆောင်ရည်မြင့် ထောက်လှမ်းရေးတစ်ခုဖြစ်သည်။ အကောင်းဆုံးအတွေ့အကြုံအတွက်၊ ကျွန်ုပ်တို့သည် အောက်ပါ specs များကို အကြံပြုပါသည်-';

  @override
  String get aiWarningRisk =>
      '⚠️ သတိပေးချက်- လိုအပ်ချက်များအောက်ရှိ စက်များသည် နောက်ကျခြင်း သို့မဟုတ် မမျှော်လင့်ထားသော ပျက်စီးမှုများ ကြုံတွေ့ရနိုင်သည်။';

  @override
  String get aiMinRam => '• အနည်းဆုံး 4GB RAM (6GB+ အကြံပြုထားသည်)';

  @override
  String get aiGpuRequired => '• OpenCL ပံ့ပိုးမှုဖြင့် GPU';

  @override
  String get startAiChat => 'AI Chat ကို စတင်ပါ။';

  @override
  String get writersOfWeek => 'အပတ်စဉ်စာရေးဆရာများ';

  @override
  String get mostActive => 'အတက်ကြွဆုံး';

  @override
  String get continueReading => 'ဆက်ဖတ်ရန်';

  @override
  String get whereYouLeftOff => 'မင်းဘယ်မှာထားခဲ့လဲ။';

  @override
  String get noStories => 'ဇာတ်လမ်းများ မရှိသေးပါ။';

  @override
  String get writersFlow => 'Writers\' Flow';

  @override
  String get storyDownloading => 'ဇာတ်လမ်းဒေါင်းလုဒ်လုပ်နေသည်...';

  @override
  String get downloadComplete => 'ဒေါင်းလုဒ် ပြီးပါပြီ။';

  @override
  String get deleteConfirmationTitle => 'ဖျက်မလား။';

  @override
  String get deleteConfirmationBody => 'ဤဇာတ်လမ်းကို သင့်စက်မှ ဖျက်လိုက်ပါမည်။';

  @override
  String get downloadsDeleted => 'ဒေါင်းလုဒ်များကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get addedToLibrary => 'ဒစ်ဂျစ်တိုက်သို့ ထည့်ခဲ့သည်။';

  @override
  String get removedFromLibrary => 'စာကြည့်တိုက်မှ ဖယ်ရှားခဲ့သည်။';

  @override
  String get offlineWarning => 'အင်တာနက်နှင့် ဇာတ်လမ်းကို ဒေါင်းလုဒ်မလုပ်ပါ။';

  @override
  String get offlineSelectChapter =>
      'အော့ဖ်လိုင်းမုဒ်- အခန်းတစ်ခန်းကို ရွေးပါ။';

  @override
  String get noChapters => 'အခန်းမရသေးပါ။';

  @override
  String get chapter => 'အခန်း';

  @override
  String get chapters => 'အခန်းများ';

  @override
  String get chapterNotDownloaded => 'ဤအခန်းကို ဒေါင်းလုဒ်မလုပ်ပါ။';

  @override
  String get lockedChapter => 'သော့ခတ်ထားသော အခန်း';

  @override
  String get lockedContentWarning =>
      '၎င်းသည် Codex မူရင်းအကြောင်းအရာဖြစ်သည်။ ဖတ်ရန် လော့ခ်ဖွင့်ရပါမည်။';

  @override
  String get unlock => 'သော့ဖွင့်ပါ။';

  @override
  String get unlockCost => 'ကုန်ကျစရိတ်- 5 ဒင်္ဂါးပြား';

  @override
  String get chapterUnlockedEnjoy => 'အခန်းလော့ခ်ဖွင့်ပြီး။ ငရုတ်သီးစိမ်း။';

  @override
  String get insufficientCoins => 'ဒင်္ဂါးပြား မလုံလောက်ပါ။';

  @override
  String get insufficientCoinsBody =>
      'သင့်တွင် လက်ကျန်ငွေ မလုံလောက်ပါ။ စတိုးဆိုင်ကို သွားမလား။';

  @override
  String get goToStore => 'Store သို့သွားပါ။';

  @override
  String get tipSent => 'အကြံပြုချက် ပို့ပြီးပါပြီ။';

  @override
  String get supportAuthor => 'ထောက်ခံစာရေးသူ';

  @override
  String get supportAuthorBody =>
      'ဤဇာတ်လမ်းကို ကြိုက်နှစ်သက်ပါက စာရေးသူကို ကူညီရန် Coins ပေးပို့နိုင်ပါသည်။';

  @override
  String get likes => 'အကြိုက်များ';

  @override
  String get comments => 'မှတ်ချက်များ';

  @override
  String get views => 'အမြင်များ';

  @override
  String get readingTime => 'မိနစ်ဖတ်ပါ။';

  @override
  String get offlineMode => 'အော့ဖ်လိုင်းမုဒ်';

  @override
  String get storyDownloadedOfflineMsg =>
      'ဤဇာတ်လမ်းကို ဒေါင်းလုဒ်လုပ်ထားသည်။ စတင်ဖတ်ရှုနိုင်ပါသည်။';

  @override
  String get deleteOfflineData => 'ဇာတ်လမ်းကို ဖျက်ပါ (အော့ဖ်လိုင်းဒေတာ)';

  @override
  String get noInternetOrStoryNotFound =>
      'အင်တာနက် သို့မဟုတ် ဇာတ်လမ်းကို ရှာမတွေ့ပါ။';

  @override
  String get author => 'စာရေးသူ';

  @override
  String get noSummary => 'အနှစ်ချုပ်မရှိပါ။';

  @override
  String get summary => 'အကျဉ်းချုပ်';

  @override
  String get characters => 'သူရဲကောင်းများ';

  @override
  String get adultWarning => 'အရွယ်ရောက်ပြီးသူ (18+)';

  @override
  String get general => 'အထွေထွေ';

  @override
  String get copyrightUnknown => 'မူပိုင်ခွင့် မသိပါ။';

  @override
  String get startReading => 'စတင်ဖတ်ပါ။';

  @override
  String get youMayAlsoLike => 'သင်လည်း ကြိုက်နိုင်ပါသည်။';

  @override
  String get cost5Coins => 'ကုန်ကျစရိတ်- 5 ဒင်္ဂါးပြား';

  @override
  String get chapterUnlockedMsg => 'အခန်းလော့ခ်ဖွင့်ပြီး။ ငရုတ်သီးစိမ်း။';

  @override
  String get tipSentMsg => 'အကြံပြုချက် ပို့ပြီးပါပြီ။';

  @override
  String get downloadCompleteMsg => 'ဒေါင်းလုဒ် ပြီးပါပြီ။';

  @override
  String get insufficientBalance => 'မလုံလောက်သော လက်ကျန်';

  @override
  String get tipSentSuccess => 'အကြံပြုချက် ပေးပို့ခဲ့သည်။ 🎉';

  @override
  String get chapterLockedTitle => 'အခန်းသော့ခတ်ထားသည်။';

  @override
  String get chapterLockedDesc =>
      'ဖတ်ရန် ဤ Codex မူရင်းအခန်းကို သင်သော့ဖွင့်ရပါမည်။';

  @override
  String get unlockWith5Coins => '5 Coins ဖြင့်သော့ဖွင့်ပါ။';

  @override
  String get addInlineComment => 'Inline မှတ်ချက်ထည့်ပါ။';

  @override
  String get commentedText => 'မှတ်ချက်ပေးထားသော စာသား-';

  @override
  String get yourComment => 'သင့်မှတ်ချက်-';

  @override
  String get writeYourOpinion => 'မင်းထင်မြင်ချက်ကိုရေးပါ...';

  @override
  String get saveComment => 'မှတ်ချက်သိမ်းဆည်းပါ။';

  @override
  String get inlineCommentSaved => 'Inline မှတ်ချက်ကို သိမ်းဆည်းပြီးပါပြီ။';

  @override
  String get chapterComments => 'အခန်းမှတ်ချက်များ';

  @override
  String get inlineComments => 'အတွင်းပိုင်းမှတ်ချက်များ';

  @override
  String get beFirstToComment => 'မှတ်ချက်ပေးသူ ပထမဆုံးဖြစ်ပါစေ။';

  @override
  String get noInlineComments =>
      'inline မှတ်ချက်များ မရှိသေးပါ။ တစ်ခုထည့်ရန် စာသားကို ရွေးပါ။';

  @override
  String get writeChapterComment => 'မင်းရဲ့မှတ်ချက်ရေးပါ...';

  @override
  String get commentSent => 'မှတ်ချက် ပေးပို့ခဲ့သည်။';

  @override
  String get appearanceSettings => 'အသွင်အပြင် ဆက်တင်များ';

  @override
  String get theme => 'အပြင်အဆင်';

  @override
  String get dayTheme => 'နေ့';

  @override
  String get sepiaTheme => 'နီညိုရောင်';

  @override
  String get nightTheme => 'ည';

  @override
  String get fontSize => 'ဖောင့်အရွယ်အစား';

  @override
  String get fontType => 'ဖောင့်အမျိုးအစား';

  @override
  String get defaultFont => 'ပုံသေ';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'မိုနိုစပေ့';

  @override
  String get supportWriterTitle => 'ပံ့ပိုးရေးဆရာ 🎁';

  @override
  String get supportWriterDesc =>
      'စာရေးဆရာကို ကျေးဇူးတင်ရန် ဒင်္ဂါးပြားများ ပေးပို့ပါ။';

  @override
  String get editProfile => 'ကိုယ်ရေးအကျဉ်းကို တည်းဖြတ်ပါ။';

  @override
  String get setProfilePic => 'Profile Picture ကို သတ်မှတ်ပါ။';

  @override
  String get setCoverPic => 'အဖုံးပုံသတ်မှတ်ပါ။';

  @override
  String get usernameError =>
      'အသုံးပြုသူအမည်သည် အနည်းဆုံး အက္ခရာ 4 လုံးရှိရမည်ဖြစ်ပြီး နေရာလွတ်မရှိပါ။';

  @override
  String get basicInfo => 'အခြေခံအချက်အလက်';

  @override
  String get displayName => 'DISPLAY NAME';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'အသေးစိတ်အချက်အလက်များ';

  @override
  String get location => 'တည်နေရာ';

  @override
  String get birthDateLabel => 'မွေးရက် (DD-MM-YYYY)';

  @override
  String get writingStyle => 'စာရေးနည်း';

  @override
  String get website => 'ဝဘ်ဆိုက်';

  @override
  String get favGenre => 'အကြိုက်ဆုံးအမျိုးအစား';

  @override
  String get updateFullStory => 'သတင်းအပြည့်အစုံကို အပ်ဒိတ်လုပ်ပါ။';

  @override
  String get updated => 'အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get writerWallet => 'စာရေးဆရာ ပိုက်ဆံအိတ် 💰';

  @override
  String get pleaseLogin => 'ကျေးဇူးပြု၍ ဝင်ရောက်ပါ။';

  @override
  String get walletNotFound => 'ပိုက်ဆံအိတ်ဒေတာကို ရှာမတွေ့ပါ။';

  @override
  String get activateWallet => 'Wallet ကို အသက်သွင်းပါ။';

  @override
  String get totalEarnings => 'စုစုပေါင်းရရှိငွေ';

  @override
  String get earned => 'ရရှိခဲ့သည်။';

  @override
  String get commission => 'ကော်မရှင်';

  @override
  String get net => 'အသားတင်';

  @override
  String get withdrawMoney => 'ငွေထုတ်ပါ။';

  @override
  String get lastTransactions => 'နောက်ဆုံး ငွေလွှဲမှုများ';

  @override
  String get noTransactions => 'အရောင်းအဝယ် မရှိသေးပါ။';

  @override
  String get boughtChapter => 'အခန်းတစ်ခန်းဝယ်ခဲ့သည်။';

  @override
  String get withdrawalRequest => 'ငွေထုတ်ရန်တောင်းဆိုခြင်း။';

  @override
  String withdrawableAmount(double amount) {
    return 'ထုတ်ယူနိုင်သော- $amount ₺';
  }

  @override
  String get fullName => 'နာမည်အပြည့်အစုံ';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'ပမာဏ (TL)';

  @override
  String get submitRequest => 'တောင်းဆိုချက်ကို တင်ပြပါ။';

  @override
  String get requestReceived => 'ငွေထုတ်ရန် တောင်းဆိုချက်ကို လက်ခံရရှိခဲ့သည်။';

  @override
  String get newFollower => 'Follower အသစ် 🎉';

  @override
  String get startedFollowingYou => 'မင်းနောက်ကို လိုက်လာတယ်!';

  @override
  String get unfollow => 'လိုက်နာပါ။';

  @override
  String get follow => 'လိုက်နာပါ။';

  @override
  String get weeklyRank => 'အပတ်စဉ် အဆင့်';

  @override
  String youAreRanked(int rank) {
    return 'သင် #$rank အဆင့်သတ်မှတ်ခံရသည်';
  }

  @override
  String get readingStats => 'စာရင်းအင်းများဖတ်ခြင်း။';

  @override
  String get words => 'စကားများ';

  @override
  String get books => 'စာအုပ်များ';

  @override
  String get points => 'အမှတ်များ';

  @override
  String get streak => 'စထရိ';

  @override
  String get badgeCollection => 'တံဆိပ်စုဆောင်းခြင်း။';

  @override
  String get favGenres => 'အကြိုက်ဆုံးအမျိုးအစားများ';

  @override
  String get viewTable => 'ဇယားကိုကြည့်ပါ။';

  @override
  String get stories => 'ပုံပြင်များ';

  @override
  String get boards => 'ဘုတ်များ';

  @override
  String get achievements => 'အောင်မြင်မှုများ';

  @override
  String get about => 'အကြောင်းစုံ';

  @override
  String get addNewPhoto => 'ဓာတ်ပုံအသစ်ထည့်ပါ။';

  @override
  String get uploading => 'အပ်လုဒ်လုပ်နေသည်...';

  @override
  String get boardEmpty => 'ဘုတ်အလွတ်';

  @override
  String get sharePhoto => 'ဓာတ်ပုံကို မျှဝေပါ။';

  @override
  String get writeDescription => 'ဖော်ပြချက်ရေးပါ...';

  @override
  String get fastUploadStarted => 'လျင်မြန်စွာ အပ်လုဒ်စတင်ပါပြီ...';

  @override
  String get success => 'အောင်မြင်မှု။';

  @override
  String get deletePhotoWarning =>
      'ဤဓာတ်ပုံကို သင့်ဘုတ်အဖွဲ့မှ အပြီးအပိုင် ဖျက်လိုက်ပါမည်။';

  @override
  String get photoDeleted => 'ဓာတ်ပုံ ဖျက်လိုက်ပါပြီ။';

  @override
  String get wordHunter => 'WORD HUNTER';

  @override
  String get chapterBeast => 'အခန်း သားရဲ';

  @override
  String get masterWriter => 'ဆရာကြီး စာရေးဆရာ';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'ဝေဖန်သူ';

  @override
  String get critic => 'ဝေဖန်ပါ။';

  @override
  String get phenomenon => 'ဖြစ်ရပ်ဆန်း';

  @override
  String get explorer => 'ရှာဖွေသူ';

  @override
  String get streakCatcher => 'STREAK CATCHER';

  @override
  String get librarian => 'စာကြည့်တိုက်မှူး';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' တွင် ဇာတ်လမ်းများ မရှိပါ။';
  }

  @override
  String get messages => 'စာတို';

  @override
  String get noMessagesYet => 'မက်ဆေ့ချ်များ မရှိသေးပါ။';

  @override
  String get searchUser => 'အသုံးပြုသူကို ရှာပါ...';

  @override
  String get userNotFound => 'အသုံးပြုသူကို ရှာမတွေ့ပါ။';

  @override
  String get noChatHistory => 'သမိုင်းမရှိပါ။ နှုတ်ဆက်ပါ။ 👋';

  @override
  String get photoMessage => '📷 ဓာတ်ပုံ';

  @override
  String get writeMessage => 'စာရေးပါ...';

  @override
  String get rooms => 'အခန်းများ';

  @override
  String get pinnedMessages => 'ပင်ထိုးထားသော မက်ဆေ့ဂျ်များ';

  @override
  String slowModeHint(int count) {
    return 'အနှေးမုဒ် အသုံးပြုနေသည် (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName တွင် မက်ဆေ့ချ်...';
  }

  @override
  String get searchMessagesHint => 'မက်ဆေ့ချ်များတွင် ရှာဖွေပါ...';

  @override
  String get channelType => 'ချန်နယ်အမျိုးအစား';

  @override
  String get generalChannel => 'အထွေထွေ (လူတိုင်းတင်နိုင်သည်)';

  @override
  String get announcementChannel => 'ကြေငြာချက်ချန်နယ်';

  @override
  String get onlyAdminsCanPost => 'စီမံခန့်ခွဲသူများသာ ပို့စ်တင်နိုင်ပါသည်။';

  @override
  String get channelName => 'ချန်နယ်အမည်';

  @override
  String get readingBuddy => 'အပေါင်းအသင်းများ စာဖတ်ခြင်း။';

  @override
  String get matchModeClosed => 'ပွဲစဉ်မုဒ်ကို ပိတ်ထားသည်။';

  @override
  String get matchModeDesc =>
      'သင်နှင့်တူသောစာအုပ်များကိုဖတ်နေသူများနှင့်တွေ့ဆုံရန် ဂိမ်းစနစ်ကိုဖွင့်ပါ။\n\nသင့်ဓာတ်ပုံများနှင့် စိတ်ဝင်စားမှုများသည် သင့်ကတ်အဖြစ် လုပ်ဆောင်မည်ဖြစ်သည်။';

  @override
  String get startMatching => 'စတင်တွဲဖက်ပါ။';

  @override
  String get whoAreYouLookingFor => 'မင်းဘယ်သူကိုရှာနေတာလဲ။';

  @override
  String get everyone => 'လူတိုင်း';

  @override
  String get matchFound => '🔥 ပွဲတွေ့ပြီ';

  @override
  String matchedWith(String name) {
    return 'သင် $name နှင့် လိုက်ဖက်ပါသည်။';
  }

  @override
  String get startChattingDesc =>
      'Messages ဖန်သားပြင်တွင် သင် စတင်စကားပြောနိုင်သည်။';

  @override
  String get keepSwiping => 'ဆက်လက်ပွတ်ဆွဲပါ။';

  @override
  String get writeMessageBtn => 'Message ရေးပါ။';

  @override
  String get noOneLeft => 'လောလောဆယ် ပွဲမကျန်တော့ဘူး။';

  @override
  String noOneInCat(String category) {
    return '$category တွင် မည်သူမျှ မတွေ့ပါ။';
  }

  @override
  String get resetHistoryRetry =>
      'မှတ်တမ်းကို ပြန်လည်သတ်မှတ်ပြီး ထပ်စမ်းကြည့်ပါ။';

  @override
  String get sameBookReason => '📖 စာအုပ်အတူတူဖတ်ခြင်း။';

  @override
  String get commonInterestsReason => 'ဘုံအကျိုးစီးပွား🎭';

  @override
  String get discoverNewReason => '👋တစ်စုံတစ်ယောက်အသစ်ကိုရှာဖွေပါ။';

  @override
  String get myLibrary => 'ကျွန်ုပ်၏စာကြည့်တိုက်';

  @override
  String get downloads => 'ဒေါင်းလုဒ်များ';

  @override
  String get libraryEmpty =>
      'စာကြည့်တိုက်သည် ဗလာဖြစ်နေသည်။\nExplore မှ ဇာတ်လမ်းများ ထည့်ပါ။';

  @override
  String get downloadsEmpty =>
      'ဒေါင်းလုဒ်များမရှိပါ။\nဇာတ်လမ်းအသေးစိတ်ကနေ ဒေါင်းလုဒ်ဆွဲနိုင်ပါတယ်။';

  @override
  String get deletingAllNotifications =>
      'အကြောင်းကြားချက်အားလုံးကို ဖျက်နေသည်...';

  @override
  String get noNotificationsToDelete => 'ဖျက်ရန် အကြောင်းကြားချက်များ မရှိပါ။';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count အသိပေးချက်များကို ဖျက်လိုက်ပါပြီ။';
  }

  @override
  String deleteError(String error) {
    return 'ဖျက်ခြင်းအမှား- $error';
  }

  @override
  String get notifications => 'အသိပေးချက်များ';

  @override
  String get deleteAllConfirm => 'အားလုံးကို ဖျက်ပါ။';

  @override
  String get deleteAllWarning =>
      'အကြောင်းကြားချက်အားလုံးကို ဖျက်လိုက်ပါမည်။ သေချာလား?';

  @override
  String get profileInfoMissing =>
      'ပရိုဖိုင်အချက်အလက် ပျောက်ဆုံးနေသည်။ အကြောင်းကြားချက် မှတ်ပုံတင်ခြင်း မှားယွင်းခြင်း။';

  @override
  String get noNotifications => 'အကြောင်းကြားချက်များ မရှိသေးပါ။';

  @override
  String get newChapterPrefix => 'အခန်းအသစ်-';

  @override
  String get newInlineCommentTitle => 'Inline Comment အသစ် 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name သင့်ရွေးချယ်မှုအပေါ် မှတ်ချက်ပေးခဲ့သည်။';
  }

  @override
  String get deleteAccountWarning =>
      'ရက်ပေါင်း 30 အတွင်း အကောင့်ဝင်ပါက သင့်အကောင့်ကို ပြန်လည်ရယူနိုင်သည်။\nရက် 30 ပြီးနောက်၊ ဒေတာအားလုံးကို အပြီးအပိုင် ဖျက်လိုက်ပါမည်။';

  @override
  String get continueBtn => 'ဆက်ရန်';

  @override
  String get securityCheck => 'လုံခြုံရေးစစ်ဆေးခြင်း။';

  @override
  String get enterPasswordConfirm => 'အတည်ပြုရန် စကားဝှက်ကို ထည့်သွင်းပါ။';

  @override
  String get verificationRequest => 'အတည်ပြုချက်တောင်းခံခြင်း။';

  @override
  String get verificationRequestDesc =>
      'သင့်အကောင့်သည် မူရင်းဖြစ်ပြီး မှတ်သားဖွယ်ဖြစ်ကြောင်း အတည်ပြုပါသလား။\n\nတောင်းဆိုချက်ကို စီမံခန့်ခွဲသူအကန့်တွင် ဖန်တီးပါမည်။';

  @override
  String get submitApplication => 'လျှောက်လွှာတင်ပါ။';

  @override
  String get applicationSent => 'လျှောက်လွှာကို အောင်မြင်စွာ ပို့လိုက်ပါပြီ။';

  @override
  String get verifiedAccount => 'အတည်ပြုထားသောအကောင့်';

  @override
  String get applicationUnderReview => 'သုံးသပ်ချက်အောက်တွင် လျှောက်လွှာ';

  @override
  String get requestVerification => 'အတည်ပြုချက်တောင်းခံပါ။';

  @override
  String get account => 'အကောင့်';

  @override
  String get logout => 'ထွက်ခွာပါ။';

  @override
  String get codexStore => 'Codex စတိုး 💎';

  @override
  String get webPaymentNotSupported => 'ဝဘ်ငွေပေးချေမှုကို မပံ့ပိုးပါ။';

  @override
  String get useMobileForCoins =>
      'ဒင်္ဂါးပြားများဝယ်ယူရန် သို့မဟုတ် ကြော်ငြာများကြည့်ရှုရန် ကျွန်ုပ်တို့၏မိုဘိုင်းအက်ပ်ကို အသုံးပြုပါ။';

  @override
  String get paymentFailed => 'ငွေပေးချေမှု မအောင်မြင်ပါ။';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'အောင်မြင် $amount ဒင်္ဂါးပြားများ တင်ထားသည်။';
  }

  @override
  String get freeCoin => 'အခမဲ့အကြွေစေ့';

  @override
  String get watchAdEarnCoin => 'ကြော်ငြာကိုကြည့်ပါ၊ 1 Coin ရယူပါ။';

  @override
  String get watch => 'စောင့်ကြည့်ပါ။';

  @override
  String get googlePlayPackages => 'Google Play Packages';

  @override
  String get appStorePackages => 'App Store Packages များ';

  @override
  String get productNotFound => 'ထုတ်ကုန်မတွေ့ပါ။';

  @override
  String get storeConnectionFailed => 'စတိုးချိတ်ဆက်မှု မအောင်မြင်ပါ။';

  @override
  String get leaderboard => 'ဦးဆောင်ဘုတ် 🏆';

  @override
  String get metricWord => 'စကား';

  @override
  String get metricRating => 'အဆင့်သတ်မှတ်ချက်';

  @override
  String get metricFollower => 'နောက်လိုက်';

  @override
  String shareImageText(String url) {
    return 'ဒါကို Codex အက်ပ်တွင် စစ်ဆေးကြည့်ပါ- $url';
  }

  @override
  String get ended => 'ပြီးပြီ။';

  @override
  String get continueReadingBtn => 'ဆက်ဖတ်ရန်';

  @override
  String get newMatchGreeting => 'ပွဲစဉ်တစ်ခုပါ။ Hello ပြောပါ 👋';

  @override
  String get ongoing => 'လုပ်ဆောင်ဆဲ';

  @override
  String get newStory => 'ဇာတ်လမ်းအသစ်';

  @override
  String get categorySelectLabel => 'အမျိုးအစားရွေးချယ်ခြင်း။';

  @override
  String get youngAdult => 'လူငယ်လူရွယ်';

  @override
  String get newAdult => 'လူကြီးအသစ်';

  @override
  String get adult => 'လူကြီး';

  @override
  String get createStoryTitle => 'ဇာတ်လမ်းဖန်တီးပါ။';

  @override
  String get createButton => 'ဖန်တီးပါ။';

  @override
  String get coverSelect => 'Cover ကို ရွေးပါ။';

  @override
  String get pickCategory => 'အမျိုးအစားကို ရွေးပါ။';

  @override
  String get addCharacterLabel => 'Character ထည့်ပါ။';

  @override
  String get targetAudienceLabel => 'ပစ်မှတ်ပရိသတ်';

  @override
  String get descriptionIntroLabel => 'မိတ်ဆက်/ဖော်ပြချက်';

  @override
  String get aiIntroButton => 'AI ဖြင့် Intro ရေးပါ။';

  @override
  String get introHint =>
      'မင်းရဲ့ ဇာတ်လမ်းလေးကို အကျဉ်းချုံးပြီး မိတ်ဆက်ပေးပါရစေ...';

  @override
  String get addTagLabel => 'Tag ထည့်ပါ။';

  @override
  String get copyrightsLabel => 'မူပိုင်ခွင့်များ';

  @override
  String get copyrightTypeLabel => 'မူပိုင်ခွင့် အမျိုးအစား';

  @override
  String get copyrightAcceptLabel =>
      'မူပိုင်ခွင့်များနှင့် စည်းမျဉ်းများကို ကျွန်ုပ်လက်ခံပါသည်။';

  @override
  String get searchHint => 'စာအုပ်၊ အကြောင်းအရာ သို့မဟုတ် တဂ်ကို ရှာပါ...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName တွင် ရှာပါ...';
  }

  @override
  String get works => 'အကျင့်';

  @override
  String get woman => 'မိန်းမ';

  @override
  String get man => 'လူ';

  @override
  String get startChatting => 'Chatting စတင်ပါ။';

  @override
  String get matchScreenTitle => 'ကိုက်ညီသောမျက်နှာပြင်';

  @override
  String get filter => 'ဇကာ';

  @override
  String get noMatchesLeft => 'ပွဲစဉ်များ မကျန်တော့ပါ။';

  @override
  String noMatchesFilter(String gender) {
    return '$gender တွင် ကိုက်ညီမှုမရှိပါ';
  }

  @override
  String get resetHistory => 'မှတ်တမ်းကို ပြန်လည်သတ်မှတ်ပါ။';

  @override
  String get notSpecified => 'သတ်မှတ်မထားပါ။';

  @override
  String get catAction => 'အက်ရှင်';

  @override
  String get catSciFi => 'သိပ္ပံပညာ';

  @override
  String get catDystopia => 'Dystopian';

  @override
  String get catFantasy => 'စိတ်ကူးယဉ်တယ်။';

  @override
  String get catTeen => 'ဆယ်ကျော်သက် စိတ်ကူးယဉ်';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'သည်းထိတ်ရင်ဖိုစရာ';

  @override
  String get catMystery => 'ဆန်းကြယ်သည်။';

  @override
  String get catHorror => 'ထိတ်လန့်စရာ';

  @override
  String get catWerewolf => 'ဝံပုလွေ';

  @override
  String get catNonFiction => 'စိတ်ကူးယဉ်မဟုတ်သော';

  @override
  String get catHumor => 'ဟာသ';

  @override
  String get catParanormal => 'လျှို့ဝှက်ဆန်းကြယ်';

  @override
  String get catRomance => 'အချစ်ဇာတ်လမ်း';

  @override
  String get catSpiritual => 'ဝိညာဏ';

  @override
  String get catPoetry => 'ကဗျာ';

  @override
  String get catHistorical => 'သမိုင်းစိတ်ကူးယဉ်';

  @override
  String get catVampire => 'သွေးစုပ်ဖုတ်ကောင်';

  @override
  String get catLiterary => 'ရသစာပေ';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'ဒရာမာ';

  @override
  String get catFuturistic => 'အနာဂတ်';

  @override
  String get catClassics => 'ဂန္တဝင်';

  @override
  String get catBiography => 'အတ္ထုပ္ပတ္တိ';

  @override
  String get catPhilosophy => 'ဒဿန';

  @override
  String get catNovella => 'ဝတ္ထု';

  @override
  String get cantStopReading => 'စာဖတ်ခြင်းကို မရပ်တန့်နိုင်ပါ။';

  @override
  String get home => 'အိမ်';

  @override
  String get explore => 'စူးစမ်းပါ။';

  @override
  String get write => 'ရေးပါ။';

  @override
  String get library => 'စာကြည့်တိုက်';

  @override
  String get profile => 'ကိုယ်ရေးအကျဉ်း';

  @override
  String get writersOfTheWeek => 'ရက်သတ္တပတ်စာရေးဆရာများ';

  @override
  String get downloaded => 'ဒေါင်းလုဒ်လုပ်ထားသည်။';

  @override
  String get emptyLibrary =>
      'စာကြည့်တိုက် ဗလာ။ Explore မှ ဇာတ်လမ်းအသစ်များ ထည့်ပါ။';

  @override
  String get emptyDownloads => 'ဇာတ်လမ်းများကို ဒေါင်းလုဒ်မလုပ်ရသေးပါ။';

  @override
  String get sendTip => 'အကြံပြုချက်ပေးပို့ပါ။';

  @override
  String get profileTitle => 'ကိုယ်ရေးအကျဉ်း';

  @override
  String get followers => 'ဖော်လိုဝါများ';

  @override
  String get following => 'လိုက်နေသည်။';

  @override
  String get readingLists => 'စုဆောင်းမှုများ';

  @override
  String get aboutMe => 'ငါ့အကြောင်း';

  @override
  String get joined => 'မှီဝဲ';

  @override
  String get logOut => 'ထွက်ခွာပါ။';

  @override
  String get deleteAccount => 'အကောင့်ဖျက်ပါ။';

  @override
  String get noWorksYet => 'မျှဝေထားသော အလုပ်များမရှိသေးပါ။';

  @override
  String get noReadingLists => 'ဖတ်ရန်စာရင်းများကို မဖန်တီးရသေးပါ။';

  @override
  String get editProfileTitle => 'Profile ကို တည်းဖြတ်ပါ။';

  @override
  String get changeProfilePhoto => 'ပရိုဖိုင်ဓာတ်ပုံကို ပြောင်းပါ။';

  @override
  String get changeCoverPhoto => 'မျက်နှာဖုံးဓာတ်ပုံကို ပြောင်းပါ။';

  @override
  String get enterUsername => 'အသုံးပြုသူအမည်ထည့်ပါ။';

  @override
  String get bioHint => 'သင့်ကိုယ်သင် အကျဉ်းချုံးဖော်ပြပါ...';

  @override
  String get websiteHint => 'ဝဘ်ဆိုဒ် သို့မဟုတ် ဆိုရှယ်မီဒီယာလင့်ခ်';

  @override
  String get locationHint => 'မြို့၊ နိုင်ငံ';

  @override
  String get saveChanges => 'အပြောင်းအလဲများကို သိမ်းဆည်းပါ။';

  @override
  String get profileUpdated => 'ပရိုဖိုင်ကို အောင်မြင်စွာ အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get uploadingImage => 'ပုံအပ်လုဒ်လုပ်နေသည်...';

  @override
  String get imageUploadError => 'ပုံတင်ရာတွင် အမှားအယွင်းရှိနေသည်။';

  @override
  String get enterValidUrl => 'ကျေးဇူးပြု၍ တရားဝင် URL ကိုထည့်ပါ။';

  @override
  String get createdBoards => 'ဘုတ်များဖန်တီးထားသည်။';

  @override
  String get earnedBadges => 'ရရှိထားသော တံဆိပ်များ';

  @override
  String get totalPoints => 'စုစုပေါင်းအမှတ်များ';

  @override
  String get userBio => 'အသုံးပြုသူ Bio';

  @override
  String get noBadgesYet => 'တံဆိပ်များ မရရှိသေးပါ။';

  @override
  String get supportButton => 'အထောက်အပံ့';

  @override
  String get sendGift => 'လက်ဆောင်ပို့ပါ။';

  @override
  String get gift => 'လက်ဆောင်';

  @override
  String get supportConfirmTitle => 'ထောက်ခံစာရေးဆရာ';

  @override
  String get supportConfirmMsg =>
      'ဤဇာတ်လမ်းကို ပံ့ပိုးရန် Coins ပေးပို့လိုပါသလား။';

  @override
  String get giftSentThanks => 'သင်၏ပံ့ပိုးမှုအတွက် ကျေးဇူးတင်ပါသည်။ 🎁';

  @override
  String get onlineStatus => 'အွန်လိုင်း';

  @override
  String get offlineStatus => 'အော့ဖ်လိုင်း';

  @override
  String get typingStatus => 'စာရိုက်နေသည်...';

  @override
  String lastSeen(String time) {
    return 'နောက်ဆုံးတွေ့ခဲ့သည်- $time';
  }

  @override
  String get typeSomething => 'တစ်ခုခုရိုက်ပါ...';

  @override
  String get deleteChatTitle => 'Chat ကိုဖျက်ပါ။';

  @override
  String get deleteChatConfirm => 'ဤချတ်ကို အပြီးတိုင်ဖျက်ပါမည်။ သေချာလား?';

  @override
  String get blockUserTitle => 'အသုံးပြုသူကို ပိတ်ဆို့ပါ။';

  @override
  String get blockUserConfirm =>
      'ဤအသုံးပြုသူကို ပိတ်ဆို့လိုသည်မှာ သေချာပါသလား။';

  @override
  String get muteNotifications => 'အကြောင်းကြားချက်များကို အသံတိတ်ပါ။';

  @override
  String get unmuteNotifications => 'အကြောင်းကြားချက်များကို အသံတိတ်ပါ။';

  @override
  String get yesterday => 'မနေ့က';

  @override
  String get audioMessage => 'အသံမက်ဆေ့ချ်';

  @override
  String get videoMessage => 'ဗီဒီယို';

  @override
  String get fileMessage => 'ဖို';

  @override
  String get markAllRead => 'အားလုံးကို ဖတ်ပြီးကြောင်း အမှတ်အသားပြုပါ။';

  @override
  String get clearAll => 'အားလုံးကို ရှင်းလင်းပါ။';

  @override
  String get notificationSettings => 'အကြောင်းကြားချက် ဆက်တင်များ';

  @override
  String newFollowerNotif(String name) {
    return '$name မင်းနောက်ကို လိုက်လာခဲ့တယ်။';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name သင့်ဇာတ်လမ်းကို သဘောကျခဲ့သည်- $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name သင့်ဇာတ်လမ်းအတွက် မှတ်ချက်ပေးခဲ့သည်။';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'အခန်းသစ်';
  }

  @override
  String get systemMessage => 'စနစ်မက်ဆေ့ခ်ျ';

  @override
  String get earlier => 'စောစောက';

  @override
  String get newNotif => 'အသစ်';

  @override
  String get monthlyRank => 'လစဉ် Rank';

  @override
  String get allTimeRank => 'အချိန်တိုင်း';

  @override
  String get topWriters => 'ထိပ်တန်းစာရေးဆရာများ';

  @override
  String get topReaders => 'ထိပ်တန်းစာဖတ်သူများ';

  @override
  String get rankColumn => 'ရာထူးအဆင့်';

  @override
  String get scoreColumn => 'ရမှတ်';

  @override
  String get userColumn => 'အသုံးပြုသူ';

  @override
  String get retention => 'ထိန်းထား';

  @override
  String get audience => 'ပရိသတ်';

  @override
  String get avgReadingTime => 'ပျမ်းမျှ စာဖတ်ချိန်';

  @override
  String get readerRetention => 'စာဖတ်သူအား ထိန်းသိမ်းခြင်း။';

  @override
  String get ageGroups => 'ခေတ်အုပ်စုများ';

  @override
  String get dailyReadsTitle => 'နေ့စဉ်ဖတ်ရှုမှုများ (နောက်ဆုံး 14 ရက်)';

  @override
  String get noDailyData => 'နေ့စဉ်ဒေတာမရသေးပါ။';

  @override
  String get dailyDataDesc =>
      'စတင်ဖတ်သည်နှင့် ဤနေရာတွင် ရက်စွဲအခြေခံဂရပ်ကို တွေ့ရပါမည်။';

  @override
  String get noReadingData => 'ဒေတာမဖတ်ရသေးဘူး။';

  @override
  String get readingDataDesc =>
      'အပိုင်းများကို စာဖတ်သူများ ဖတ်သည့်အခါ ဂရပ် ပေါ်လာပါမည်။';

  @override
  String get realReadingStats => 'အခန်းအလိုက် မှန်ကန်သော ကိန်းဂဏန်းများ';

  @override
  String get noAudienceData => 'ပရိသတ်ဒေတာ မလုံလောက်ပါ။';

  @override
  String get audienceDataDesc =>
      'ပရိတ်သတ်တိုးပွားလာသည်နှင့်အမျှ ဒေတာပေါ်လာပါမည်။';

  @override
  String get writerSubscription => 'စာရေးဆရာ စာရင်းသွင်းခြင်း။';

  @override
  String get subscribe => 'SUBSCRIBE လုပ်ပါ။';

  @override
  String get subscribed => 'စာရင်းသွင်းထားသည်။';

  @override
  String subscriptionInfo(int amount) {
    return 'စာရင်းသွင်းမှု- $amount ဒင်္ဂါးပြား / လ';
  }

  @override
  String get subscribeConfirm => 'စာရင်းသွင်းလိုပါသလား။';

  @override
  String subscribeDesc(String name, int amount) {
    return 'လစဉ်စာရင်းသွင်းခြင်းဖြင့် စာရေးသူ $name ကို ပံ့ပိုးကူညီပါ။\n\nကုန်ကျစရိတ်- $name ဒင်္ဂါးပြားများ';
  }

  @override
  String get insufficientCoinsSub =>
      'လက်ကျန်ငွေ မလုံလောက်ခြင်း။ စတိုးဆိုင်ကို သွားမလား။';

  @override
  String get subscriptionSuccess => 'စာရင်းသွင်းပြီးပါပြီ။';

  @override
  String get subscriptionRevenue => 'ဝင်ငွေ အားသာချက်ကနေ အမြတ်ထုတ်မယ်။';

  @override
  String get shareQuote => 'မျှဝေကိုးကား';

  @override
  String get shareAsImage => 'ပုံအဖြစ်မျှဝေပါ။';

  @override
  String get shareOnInstagram => 'မျှဝေပါ။';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle မှကိုးကား...';
  }

  @override
  String get codexOriginal => 'CODEX မူရင်း';

  @override
  String get subscriptionApply => 'စာရင်းသွင်းသူ စာရေးသူလျှောက်လွှာ';

  @override
  String get subscriptionActive => 'စာရင်းသွင်းမှု အသက်ဝင်သည်။';

  @override
  String get subscriptionPending =>
      'စာရင်းသွင်းလျှောက်လွှာကို ဆိုင်းငံ့ထားသည်။';

  @override
  String get subscriptionDialogTitle => 'စာရင်းသွင်းခြင်း လျှောက်လွှာ';

  @override
  String get subscriptionRequirementMsg =>
      'ဝင်ငွေရရှိရန်နှင့် စာရင်းသွင်းမှုများဖွင့်ရန်၊ သင်သည် တွေ့ဆုံရမည်-';

  @override
  String get subscriptionRequirement1 => 'အနည်းဆုံး စာအုပ် 1 အုပ်ထုတ်ဝေပါ။';

  @override
  String get subscriptionRequirement2 => 'စုစုပေါင်းဖတ်ရှုမှု 10,000';

  @override
  String get verificationRequirement3 => 'Followers 1,000';

  @override
  String get verificationRequirementMsg =>
      'Verified Badge (အပြာရောင် Tick) အတွက် သင်သည် အောက်ပါတို့ကို ဖြည့်ဆည်းပေးရမည်-';

  @override
  String get verificationApply => 'အကောင့်အတည်ပြုခြင်းလျှောက်လွှာ';

  @override
  String get verificationPending => 'အတည်ပြုလျှောက်လွှာကို ဆိုင်းငံ့ထားသည်။';

  @override
  String get verificationActive => 'အတည်ပြုထားသောအကောင့်';

  @override
  String get sendApplication => 'လျှောက်လွှာတင်ပါ။';

  @override
  String get cleanupFeatured => 'မမှန်ကန်သော အကြောင်းအရာများကို ဖယ်ရှားပါ။';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count မမှန်ကန်သော ထည့်သွင်းမှုများကို ဖယ်ရှားခဲ့သည်။';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name သို့ စာရင်းသွင်းပါ။';
  }

  @override
  String get subscribeBenefit =>
      'သီးသန့်အကြောင်းအရာကို ဝင်ရောက်ကြည့်ရှုပြီး သင့်စာရေးသူကို ပံ့ပိုးပါ။';

  @override
  String get startSubscription => 'စာရင်းသွင်းမှု စတင်ပါ။';

  @override
  String get searchPlaceholder => 'စာအုပ် သို့မဟုတ် စာရေးဆရာကို ရှာပါ...';

  @override
  String get noResultsFound => 'ရလဒ်များမတွေ့ပါ။';

  @override
  String get offlineSyncError =>
      'အော့ဖ်လိုင်းဒေတာ စင့်ခ်လုပ်ခြင်း မအောင်မြင်ပါ။';

  @override
  String get minWithdrawLimit => 'အနိမ့်ဆုံး ကန့်သတ်ချက် ရုပ်သိမ်းပါ။';

  @override
  String get minWithdrawLimitShort => 'မင်း ငွေထုတ်ပါ။';

  @override
  String get insufficientLimit => 'ကန့်သတ်ချက် မလုံလောက်ပါ။';

  @override
  String get giftAndSales => 'လက်ဆောင်များနှင့် အခန်းအရောင်း';

  @override
  String get subscriptionEarnings => 'စာရင်းသွင်းမှု ဝင်ငွေများ';

  @override
  String get grossEarnings => 'စုစုပေါင်းရရှိငွေ-';

  @override
  String get deductionRate => 'နုတ်ယူနှုန်း-';

  @override
  String get netEarnings => 'အသားတင်ဝင်ငွေများ-';

  @override
  String get subscriptionIncome => 'စာရင်းသွင်းခြင်းဝင်ငွေ';

  @override
  String get chapterSaleIncome => 'အခန်းရောင်းခွန်';

  @override
  String get unknownReader => 'အမည်မသိစာဖတ်သူ';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'စပွန်ဆာကြော်ငြာ';

  @override
  String get adDescription =>
      'Premium ရယူခြင်းဖြင့် ကြော်ငြာများကို ဖယ်ရှားပါ။';

  @override
  String get lookNow => 'ယခုစစ်ဆေးပါ။';

  @override
  String crossedPathMsg(String roadName) {
    return 'သင် $roadName တွင် လမ်းများကို ဖြတ်ကျော်ခဲ့သည်';
  }

  @override
  String get reportUser => 'အသုံးပြုသူကို သတင်းပို့ပါ။';

  @override
  String get reportReasonDesc => 'သင့်အကြောင်းပြချက်ကို ဖော်ပြပါ-';

  @override
  String get reason => 'အကြောင်းပြချက်...';

  @override
  String get userUnblocked => 'အသုံးပြုသူကို ပြန်ဖွင့်လိုက်ပါပြီ။';

  @override
  String get youBlockedThisUser =>
      'သင်သည် ဤအသုံးပြုသူကို ပိတ်ဆို့ထားသည်။ မက်ဆေ့ချ် မပို့နိုင်ပါ။';

  @override
  String get editMessage => 'တည်းဖြတ်ပါ။';

  @override
  String get deleteMessage => 'မက်ဆေ့ချ်ကို ဖျက်ပါ။';

  @override
  String get replyMessage => 'အကြောင်းပြန်တယ်။';

  @override
  String get messageDeleted => 'ဤစာကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get messageEdited => '(တည်းဖြတ်)';

  @override
  String get you => 'မင်း';

  @override
  String get privacyPolicyTitle => 'ကိုယ်ရေးကိုယ်တာမူဝါဒ';

  @override
  String get termsOfUseTitle => 'အသုံးပြုမှုစည်းမျဉ်းများ';

  @override
  String get privacyPolicyContent =>
      'ကိုယ်ရေးကိုယ်တာ မူဝါဒနှင့် ဒေတာ ကာကွယ်ရေး\nနောက်ဆုံးမွမ်းမံမှု- ဒီဇင်ဘာ ၂၇၊ ၂၀၂၅\n\n1. နိဒါန်း\nCodex (\"Application\", \"We\") သည် ကျွန်ုပ်တို့၏အသုံးပြုသူများ (\"User\", \"You\") ၏ လျှို့ဝှက်ရေးကို ကာကွယ်ရန် ကတိပြုပါသည်။ ကျွန်ုပ်တို့၏မိုဘိုင်းအပလီကေးရှင်းကို သင်အသုံးပြုသောအခါတွင် သင့်ကိုယ်ရေးကိုယ်တာအချက်အလက်များကို စုဆောင်းခြင်း၊ စီမံဆောင်ရွက်ခြင်း၊ သိမ်းဆည်းခြင်းနှင့် မျှဝေခြင်းတို့ကို ဤကိုယ်ရေးကိုယ်တာမူဝါဒတွင် အသေးစိတ်ရှင်းပြထားသည်။\n\n2. ဒေတာစုဆောင်း\nကျွန်ုပ်တို့၏ဝန်ဆောင်မှုများကို ပေးဆောင်ရန်နှင့် တိုးတက်စေရန်အတွက်၊ ကျွန်ုပ်တို့သည် အောက်ပါဒေတာအမျိုးအစားများကို စုဆောင်းပါသည်-\n\nA. သင်ပေးသော အချက်အလက်-\n• အကောင့်အချက်အလက်- အီးမေးလ်လိပ်စာ၊ အသုံးပြုသူအမည်၊ စကားဝှက် (ကုဒ်ဝှက်ထားသော) နှင့် ပရိုဖိုင်ဓာတ်ပုံကို စာရင်းသွင်းစဉ်တွင် ပေးထားသည်။\n• အသုံးပြုသူအကြောင်းအရာ (UGC)- ရေးထားသော ဇာတ်လမ်းများ၊ စာအုပ်များ၊ အခန်းအကြောင်းအရာ၊ မှတ်ချက်များ၊ inline မှတ်ချက်များနှင့် စာဖတ်ခြင်းစာရင်းများကို ဖန်တီးထားသည်။\n• ဆက်သွယ်မှု- ကျွန်ုပ်တို့၏ ပံ့ပိုးကူညီမှုအဖွဲ့နှင့် စာပေးစာယူ။\n\nB. အလိုအလျောက် စုဆောင်းထားသော အချက်အလက်-\n• စက်ပစ္စည်းအချက်အလက်- စက်ပစ္စည်းမော်ဒယ်၊ လည်ပတ်မှုစနစ်ဗားရှင်း၊ ထူးခြားသောစက်ပစ္စည်းအမှတ်အသားများ (စက်ပစ္စည်း ID)၊ IP လိပ်စာ။\n• အသုံးပြုမှုဒေတာ- ဖတ်ချိန်ကြာချိန်၊ ကြည့်ရှုထားသည့် စာမျက်နှာများ၊ နှိပ်မှုများ၊ အပြန်အလှန်တုံ့ပြန်မှုများနှင့် အက်ပ်အတွင်း လမ်းညွှန်မှုမှတ်တမ်း။\n• တည်နေရာဒေတာ- အထွေထွေတည်နေရာဒေတာ (နိုင်ငံ/မြို့အဆင့်) ကို ခွဲခြမ်းစိတ်ဖြာမှုများအတွက် (တိကျသော GPS ခြေရာခံခြင်း မရှိပါ) ကို အသုံးပြုနိုင်ပါသည်။\n\n3. ဒေတာအသုံးပြုမှုရည်ရွယ်ချက်\nကျွန်ုပ်တို့သည် အောက်ပါရည်ရွယ်ချက်များအတွက် စုဆောင်းထားသောဒေတာကို အသုံးပြုသည်-\n• ဝန်ဆောင်မှုပေးမှု- အဓိကအင်္ဂါရပ်များ (ဖတ်ရှုခြင်း/ရေးခြင်းဇာတ်လမ်းများ) ပံ့ပိုးပေးရန်။\n• စိတ်ကြိုက်ပြင်ဆင်ခြင်း- သင့်စိတ်ဝင်စားမှုနှင့် ကိုက်ညီသော စာအုပ်များကို အကြံပြုရန်နှင့် သက်ဆိုင်ရာ ကြော်ငြာများကို ပြသရန်။\n• လုံခြုံရေး- လိမ်လည်မှုကို ကာကွယ်ရန်၊ spam အကြောင်းအရာများကို ပိတ်ဆို့ရန်နှင့် အကောင့်ဝင်ရောက်ခွင့်ကို လုံခြုံစေပါသည်။\n• ပိုင်းခြားစိတ်ဖြာချက်- အပလီကေးရှင်းစွမ်းဆောင်ရည်ကို တိုင်းတာရန်နှင့် ချွတ်ယွင်းချက်များကို ပြင်ဆင်ရန်။\n• တရားဝင်ဝတ္တရားများ- တရားဝင်တောင်းဆိုမှုများကို တုံ့ပြန်ရန်။\n\n4. Third-party ဝန်ဆောင်မှုများ & မျှဝေခြင်း။\nအပလီကေးရှင်း လည်ပတ်မှုအတွက် သင့်ဒေတာကို အောက်ပါ ယုံကြည်စိတ်ချရသော ပြင်ပဝန်ဆောင်မှုပေးသူများထံ မျှဝေနိုင်သည်-\n\n• Google Firebase-\n  - စစ်မှန်ကြောင်းအထောက်အထားပြခြင်း- လုံခြုံသောအထောက်အထားစစ်မှန်ကြောင်းအထောက်အထားအတွက်။\n  - Firestore နှင့် Storage - သင့်ဒေတာနှင့် ပုံများကို cloud တွင်သိမ်းဆည်းရန်။\n  - ပိုင်းခြားစိတ်ဖြာချက်- အသုံးပြုမှုစာရင်းအင်းများကို အမည်မသိခွဲခြမ်းစိတ်ဖြာရန်။\n  - Crashlytics - လျှောက်လွှာပျက်စီးမှုအစီရင်ခံစာများကိုစစ်ဆေးရန်။\n\n• Google AdMob-\n  - အက်ပ်အတွင်း စိတ်ကြိုက်ပြင်ဆင်ထားသော ကြော်ငြာများကို ဝန်ဆောင်မှုပေးရန်အတွက် စက်ပစ္စည်းအမှတ်အသားများ (ကြော်ငြာ ID) ကို အသုံးပြုပါ။\n\n5. ဒေတာလုံခြုံရေး\nသင့်ဒေတာကို လုပ်ငန်းအဆင့်မီ လုံခြုံရေးပရိုတိုကောများ (SSL/TLS ကုဒ်ဝှက်ခြင်း) ဖြင့် ကာကွယ်ထားပြီး လုံခြုံသော Firebase ဆာဗာများတွင် သိမ်းဆည်းထားသည်။ သို့သော်လည်း အင်တာနက်မှ ထုတ်လွှင့်ခြင်းမျိုး 100% လုံခြုံသည်ဟု အာမခံနိုင်ပါသည်။\n\n6. ကလေးများ၏ ကိုယ်ရေးကိုယ်တာ\nကျွန်ုပ်တို့၏လျှောက်လွှာသည် အသက် 13 နှစ်အောက်ကလေးများအတွက် ရည်ရွယ်ခြင်းမဟုတ်ပါ။ ကျွန်ုပ်တို့သည် အသက် 13 နှစ်အောက်ကလေးထံမှ ကိုယ်ရေးကိုယ်တာအချက်အလက်များကို သိသိကြီးစုဆောင်းထားသည်ကို တွေ့ရှိပါက ၎င်းကို ချက်ချင်းဖျက်ပါမည်။\n\n7. ဒေတာ ဖျက်ခြင်း (အကောင့် ဖျက်ခြင်း)\nအသုံးပြုသူများသည် ဆက်တင်များရှိ \"အကောင့်ဖျက်မည်\" ရွေးချယ်မှုကို အသုံးပြု၍ ၎င်းတို့၏အကောင့်နှင့် ကိုယ်ရေးကိုယ်တာဒေတာအားလုံးကို အချိန်မရွေး အပြီးဖျက်နိုင်ပါသည်။ ဖျက်ခြင်းလုပ်ငန်းစဉ်သည် နောက်ပြန်လှည့်၍မရသည့်အပြင် အကြောင်းအရာ (ဇာတ်လမ်းများ၊ မှတ်ချက်များ) အားလုံးကို ဒေတာဘေ့စ်မှ ဖယ်ရှားခြင်း သို့မဟုတ် အမည်ဝှက်ထားခြင်းဖြစ်သည်။\n\n8. ကျွန်ုပ်တို့ထံ ဆက်သွယ်ပါ။\nဤမူဝါဒနှင့်ပတ်သက်၍ သင့်တွင်မေးခွန်းများရှိပါက ကျွန်ုပ်တို့ထံ ဆက်သွယ်ပါ-\nအီးမေးလ်- hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'အသုံးပြုမှုစည်းမျဉ်းများ (EULA)\nနောက်ဆုံးမွမ်းမံမှု- ဒီဇင်ဘာ ၂၇၊ ၂၀၂၅\n\n1. ပါတီများနှင့် လက်ခံမှု\nဤအသုံးပြုမှုစည်းမျဉ်းများသည် Codex အပလီကေးရှင်း (\"အသုံးပြုသူ\") နှင့် Codex (\"ကုမ္ပဏီ\") တို့ကို ဒေါင်းလုဒ်လုပ်ကာ အသုံးပြုသူတိုင်းကြားတွင် စည်းနှောင်ထားသော စာချုပ်ဖြစ်သည်။ အပလီကေးရှင်းကို အသုံးပြုခြင်းဖြင့် သင်သည် ဤစည်းကမ်းချက်များကို သဘောတူပါသည်။\n\n2. အကောင့်လုံခြုံရေး\n• အသုံးပြုသူများသည် ၎င်းတို့၏ အကောင့်လုံခြုံရေးအတွက် ပုဂ္ဂိုလ်ရေးအရ တာဝန်ရှိပါသည်။\n• စကားဝှက်မျှဝေခြင်းကို တင်းကြပ်စွာတားမြစ်ထားသည်။\n• အခြားသူများကိုယ်စား အကောင့်ဖန်တီးခြင်း သို့မဟုတ် အယောင်ဆောင်ထားသော အကောင့်များကို ခွင့်မပြုပါ။\n\n3. အကြောင်းအရာမူဝါဒနှင့် အသုံးပြုသူကျင့်ဝတ် (UGC)\nCodex သည် အသုံးပြုသူများအား အကြောင်းအရာများ ထုတ်လုပ်ရန် ခွင့်ပြုသည်။ အောက်ပါလုပ်ဆောင်ချက်များသည် တင်းကျပ်စွာတားမြစ်ထားပြီး အမြဲတမ်းအကောင့်ပိတ်ခြင်း (ပိတ်ပင်မှု) ကို ဖြစ်ပေါ်စေသည်-\n\nA. တားမြစ်ထားသော အကြောင်းအရာ-\n• အမုန်းစကား- လူမျိုး၊ ဘာသာ၊ ကျား၊ မ၊ လိင်စိတ်တိမ်းညွှတ်မှု သို့မဟုတ် လူမျိုးစုဇစ်မြစ်အပေါ် အခြေခံ၍ ခွဲခြားဆက်ဆံခြင်းနှင့် စော်ကားခြင်း။\n• အကြမ်းဖက်မှုနှင့် အနိုင်ကျင့်ခြင်း- ခြိမ်းခြောက်မှု၊ နှောင့်ယှက်မှု၊ သတ်သေရန် အားပေးမှု၊ သို့မဟုတ် အလွန်အမင်း အကြမ်းဖက်မှုများပါဝင်သော စာသားများ။\n• ညစ်ညမ်းရုပ်ပုံ- ညစ်ညမ်းသောလိင်ပိုင်းဆိုင်ရာပစ္စည်းများနှင့် ကလေးအလွဲသုံးစားပြုမှုများ ပါ၀င်သည့် အကြောင်းအရာမှန်သမျှ။\n• တရားမ၀င် လှုပ်ရှားမှုများ- မူးယစ်ဆေးဝါး ရောင်းဝယ်မှု၊ လက်နက်ရောင်းချမှု၊ သို့မဟုတ် ရာဇ၀တ်မှုများကို လှုံ့ဆော်မှု။\n\nB. Spam & Manipulation-\n• ထပ်တလဲလဲ မှတ်ချက်များ၊ အတုအယောင် အရေအတွက်များ သို့မဟုတ် စနစ်ခြယ်လှယ်ခြင်း။\n\n4. ဉာဏပစ္စည်းနှင့် မူပိုင်ခွင့်\n• စာရေးဆရာအခွင့်အရေး- Codex တွင် ရေးသားထားသော ဇာတ်လမ်းများနှင့် စာအုပ်များ၏ မူပိုင်ခွင့်သည် သင့်အတွက် 100% ဖြစ်သည်။ Codex သည် သင့်အလုပ်အပေါ် ပိုင်ဆိုင်မှုမရှိဟု တောင်းဆိုထားသည်။\n• လိုင်စင်ပေးအပ်ခြင်း- အက်ပ်သို့ အကြောင်းအရာကို အပ်လုဒ်တင်ခြင်းဖြင့်၊ သင်သည် Codex ကို ကမ္ဘာတစ်ဝှမ်းတွင် ပြသရန်၊ ထုတ်ဝေရန်၊ မြှင့်တင်ရန်နှင့် ဤအကြောင်းအရာကို အက်ပ်အတွင်းတွင် သိမ်းဆည်းရန်၊ အခွင့်အာဏာအခမဲ့လိုင်စင်ကို သင်ပေးပါသည်။\n• မူပိုင်ခွင့်ချိုးဖောက်မှု- ခွင့်ပြုချက်မရှိဘဲ အခြားသူတစ်ဦး၏အလုပ်ကို ကူးယူခြင်း (ခိုးကူးခြင်း) ကို တားမြစ်ထားသည်။ ချိုးဖောက်သည့်အကြောင်းအရာကို ဖယ်ရှားမည်ဖြစ်ပြီး ထပ်ခါတလဲလဲ ပြစ်မှုကျူးလွန်သူများ၏အကောင့်များကို ပိတ်ပါမည်။\n\n5. စာရင်းသွင်းခြင်းနှင့် အတုအယောင် ထုတ်ကုန်များ (ဒင်္ဂါးပြား)\n• အကြွေစေ့စနစ်- အက်ပ်တွင်ဝယ်ယူသော \"ဒင်္ဂါးပြားများ\" သည် ပကတိထုတ်ကုန်များဖြစ်ပြီး တကယ့်ငွေကြေးမဟုတ်ပါ။\n• ပြန်အမ်းငွေမူဝါဒ- ဒစ်ဂျစ်တယ်ကုန်ပစ္စည်းများ၏ သဘောသဘာဝကြောင့်၊ Coin ဝယ်ယူမှုများသည် ပြန်အမ်း၍မရပါ။\n• ဝင်ငွေပုံစံ- စာရေးဆရာများသည် Codex မှသတ်မှတ်ထားသော စည်းမျဉ်းများနှင့် သတ်မှတ်ချက်များအတွင်း စာရင်းသွင်းစနစ်မှတစ်ဆင့် ရရှိသောပေးချေမှုများကို တောင်းဆိုနိုင်သည်။\n\n6. ငြင်းဆိုချက်\nလျှောက်လွှာကို \"AS IS\" ပေးထားသည်။ Codex သည် အနှောက်အယှက်ကင်းသော သို့မဟုတ် အမှားအယွင်းမရှိ လည်ပတ်မှု သို့မဟုတ် ဆုံးရှုံးမှုအားလုံးမှ ဒေတာကာကွယ်မှုကို အာမခံမည်မဟုတ်ပါ။ Codex သည် အသုံးပြုသူမျှဝေထားသော အကြောင်းအရာအတွက် တာဝန်မရှိပါ။\n\n7. အပြောင်းအလဲများ\nCodex သည် ဤစည်းကမ်းချက်များကို အချိန်မရွေး အပ်ဒိတ်လုပ်ပိုင်ခွင့်ရှိသည်။ အက်ပလီကေးရှင်းအတွင်း ကြီးမားသောပြောင်းလဲမှုများကို အကြောင်းကြားပါမည်။';

  @override
  String get genreTraveler => 'ခရီးသွားအမျိုးအစား';

  @override
  String get marathonRunner => 'မာရသွန်အပြေးသမား';

  @override
  String get speedReader => 'Speed Reader';

  @override
  String get libraryWorm => 'Library Worm';

  @override
  String get loyalReader => 'သစ္စာရှိစာဖတ်သူ';

  @override
  String get consistencyKing => 'ညီညွတ်သောဘုရင်';

  @override
  String get bestSeller => 'အရောင်းရဆုံး';

  @override
  String get lordOfWords => 'စကား၏သခင်';

  @override
  String get firstStep => 'ပထမအဆင့်';

  @override
  String get sharer => 'မျှဝေသူ';

  @override
  String get patron => 'နာယကကြီး';

  @override
  String get founder => 'တည်ထောင်သူ အဖွဲ့ဝင်';

  @override
  String get level => 'အဆင့်';

  @override
  String get locked => 'သော့ခတ်ထားသည်။';

  @override
  String get writersOfTheDay => 'စာရေးဆရာများနေ့';

  @override
  String get noCommentsYet => 'မှတ်ချက်များ မရသေးပါ။';

  @override
  String get storyWorld => 'ဇာတ်လမ်းကမ္ဘာ';

  @override
  String get exploreStoryWorld => 'Story World ကိုစူးစမ်းပါ။';

  @override
  String get worldAndGlossary => 'ကမ္ဘာနှင့် ဝေါဟာရ';

  @override
  String get timeline => 'အချိန်ဇယား';

  @override
  String get addCharacter => 'Character ထည့်ပါ။';

  @override
  String get editCharacter => 'ဇာတ်ကောင်ကို တည်းဖြတ်ပါ။';

  @override
  String get charNameLabel => 'နာမည်';

  @override
  String get charRoleLabel => 'အခန်းကဏ္ဍ (ဥပမာ- ဇာတ်ဆောင်)';

  @override
  String get charDescLabel => 'စရိုက်/ကိုယ်ရည်ကိုယ်သွေး';

  @override
  String get noCharactersYet => 'စာလုံးမထည့်ရသေးပါ။';

  @override
  String get unnamed => 'အမည်မဖော်လိုသူ';

  @override
  String get newEntry => 'ဝင်ခွင့်အသစ်';

  @override
  String get termNameLabel => 'ဝေါဟာရအမည်';

  @override
  String get descriptionLabel => 'ဖော်ပြချက်';

  @override
  String get typeLocation => 'တည်နေရာ';

  @override
  String get typeTerm => 'ဖိုးသူတော်';

  @override
  String get typeLocationLabel => 'တည်နေရာ';

  @override
  String get typeTermLabel => 'ဖိုးသူတော်';

  @override
  String get typeItem => 'ကုသိုလ်ကံ';

  @override
  String get typeMagic => 'မျက်လှည့်';

  @override
  String get noDescription => 'ဖော်ပြချက်မရှိပါ။';

  @override
  String get addEvent => 'ပွဲထည့်ပါ။';

  @override
  String get eventHint => 'ပွဲအရိပ်အမြွက်';

  @override
  String get addToPlaylist => 'စာရင်းထဲသို့ထည့်ပါ။';

  @override
  String get createPlaylist => 'စာရင်းအသစ်ဖန်တီးပါ။';

  @override
  String get playlistNameHint =>
      'စာရင်းအမည် (ဥပမာ- အကောင်းဆုံး ထိတ်လန့်စရာ ဇာတ်လမ်းများ)';

  @override
  String get noPlaylists => 'သင့်တွင် စာရင်းမရှိပါ။';

  @override
  String get noPublicPlaylists => 'ဤအသုံးပြုသူအတွက် အများသူငှာစာရင်းမရှိပါ။';

  @override
  String get addedToPlaylist => 'စာရင်းသို့ ထည့်ခဲ့သည်။';

  @override
  String get removedFromPlaylist => 'စာရင်းမှ ဖယ်ရှားခဲ့သည်။';

  @override
  String get deletePlaylistQuestion => 'ဤစာရင်းကို ဖျက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get discussionTitle => 'ဆွေးနွေးချက်များ';

  @override
  String get discussionPlaceholder => 'အတွေးအမြင်တွေကို မျှဝေပါ...';

  @override
  String get globalFeed => 'ကမ္ဘာလုံးဆိုင်ရာ';

  @override
  String get followingFeed => 'လိုက်နေသည်။';

  @override
  String get repost => 'ပြန်တင်သည်။';

  @override
  String get reply => 'အကြောင်းပြန်တယ်။';

  @override
  String get loadMore => 'နောက်ထပ် တင်ပါ။';

  @override
  String characterLimit(int count) {
    return 'လက်ကျန်- $count';
  }

  @override
  String get reposted => 'ပြန်တင်ထားသည်။';

  @override
  String get discussionDetailTitle => 'ဆွေးနွေးချက်အသေးစိတ်';

  @override
  String get discussionDeleted => 'ဤဆွေးနွေးချက်ကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get commentsTitle => 'မှတ်ချက်များ';

  @override
  String get noComments => 'မှတ်ချက်များ မရသေးပါ။';

  @override
  String get writeComment => 'မှတ်ချက်ရေးပါ...';

  @override
  String replyingTo(String userName) {
    return '$userName သို့ အကြောင်းပြန်သည်';
  }

  @override
  String get hintReply => 'စာပြန်ရေးပါ...';

  @override
  String get hintComment => 'မှတ်ချက်ရေးပါ...';

  @override
  String get selectStory => 'Story ကို ရွေးပါ။';

  @override
  String get searchBook => 'စာအုပ်ရှာရန်...';

  @override
  String get noResults => 'ရလဒ်မရှိပါ။';

  @override
  String get anonymous => 'အမည်မသိ';

  @override
  String get emptyFollowing => 'လိုက်ကြည့်နေသည့် ဖိဒ်သည် ဗလာဖြစ်နေသည်။';

  @override
  String get quoteShared => 'ကိုးကားမျှဝေသည်။';

  @override
  String get quote => 'ကိုးကား';

  @override
  String get quoteSubtitle => 'မှတ်ချက်ဖြင့်မျှဝေပါ။';

  @override
  String get reportReason => 'အကြောင်းပြချက် တိုင်ကြားပါ...';

  @override
  String get writeSomething => 'တစ်ခုခုရေးပါ...';

  @override
  String get authorLabel => 'စာရေးသူ';

  @override
  String get readButton => 'ဖတ်ရန်';

  @override
  String shareText(String content) {
    return '$content \n\nCodex အက်ပ်တွင် မျှဝေထားသည်။';
  }

  @override
  String get timeJustNow => 'အခုပဲ';

  @override
  String timeMinutes(int count) {
    return '$count မိနစ်က';
  }

  @override
  String timeHours(int count) {
    return '$count နာရီက';
  }

  @override
  String timeDays(int count) {
    return '$count လွန်ခဲ့သည့်ရက်များ';
  }

  @override
  String get popularSearches => 'လူကြိုက်များသော ရှာဖွေမှုများ';

  @override
  String get discussionsTab => 'ဆွေးနွေးချက်များ';

  @override
  String get booksTab => 'စာအုပ်များ';

  @override
  String get noDiscussionFound => 'ကိုက်ညီသော ဆွေးနွေးမှု မတွေ့ပါ။';

  @override
  String get incomeSection => 'ဝင်ငွေ';

  @override
  String get blockUser => 'ပိတ်ထားသော အသုံးပြုသူများ';

  @override
  String get noBlockedUsers => 'ပိတ်ဆို့ထားသော အသုံးပြုသူများ မရှိပါ။';

  @override
  String get unblockSuccess => 'အသုံးပြုသူကို ပြန်ဖွင့်လိုက်ပါပြီ။';

  @override
  String get userBlocked => 'အသုံးပြုသူကို ပိတ်ဆို့ထားသည်။';

  @override
  String get reportSent => 'ပေးပို့တိုင်ကြားထားသည်။';

  @override
  String get userBlockedDescription =>
      'ဤအသုံးပြုသူကို သင်ပိတ်ဆို့ထားသောကြောင့် ဤပရိုဖိုင်ကို သင်ကြည့်ရှု၍မရပါ။';

  @override
  String get unblockUserCapital => 'ပြန်ဖွင့်ပါ။';

  @override
  String get addToList => 'စာရင်းထဲသို့ထည့်ပါ။';

  @override
  String get createNewList => 'စာရင်းအသစ်ဖန်တီးပါ။';

  @override
  String get listNameHint => 'စာရင်းအမည် (ဥပမာ- ဝမ်းနည်းဖွယ်ဇာတ်လမ်းများ)';

  @override
  String get noListsYet => 'သင့်တွင် စာရင်းမရှိသေးပါ။';

  @override
  String get untitledList => 'ခေါင်းစဉ်မဲ့စာရင်း';

  @override
  String get seeAll => 'အားလုံးကြည့်ပါ။';

  @override
  String get noTrendingTags => 'ခေတ်စားနေသော တဂ်များ မရှိသေးပါ။';

  @override
  String get quickSearch => 'အမြန်ရှာဖွေပါ။';

  @override
  String get trendingTitle => 'သင့်အတွက် ခေတ်စားနေသည်။';

  @override
  String get confirmPassword => 'စကားဝှက်အသစ်ကို အတည်ပြုပါ။';

  @override
  String get passwordsDoNotMatch => 'စကားဝှက်များ မတိုက်ဆိုင်ပါ။';

  @override
  String get usernameAlreadyExists =>
      'အသုံးပြုသူအမည်ကို ယူထားပြီး၊ ကျေးဇူးပြု၍ အခြားတစ်ခုကို စမ်းကြည့်ပါ။';

  @override
  String get googleAccountRestored =>
      'အကောင့်ဟောင်းကို အောင်မြင်စွာ ပြန်လည်ရယူနိုင်ပါပြီ။';

  @override
  String get ageRequiredForGoogle => 'ရှေ့ဆက်ရန် မွေးနေ့ရက်စွဲကို ရွေးပါ။';

  @override
  String get emailAlreadyInUse => 'အီးမေးလ်ကို အသုံးပြုနေပြီဖြစ်သည်။';

  @override
  String get weakPassword => 'Password အရမ်းအားနည်းတယ်။';

  @override
  String get passwordWrong => 'စကားဝှက် မမှန်ပါ။';

  @override
  String get logoutConfirmation => 'ထွက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get pioneerBadge => 'ရှေ့ဆောင်';

  @override
  String get pioneerBadgeDesc => 'Codex ၏အစောပိုင်းအဖွဲ့ဝင်';

  @override
  String registrationRank(int rank) {
    return 'မှတ်ပုံတင်ခြင်း အဆင့်- $rank';
  }

  @override
  String get verifiedBadge => 'စိစစ်ပြီး';

  @override
  String get verifiedBadgeDesc => 'စိစစ်ပြီး စာရေးဆရာ';

  @override
  String get wordHunterDesc => 'စာလုံးပေါင်း 10,000 တွေ့တယ်။';

  @override
  String get chapterBeastDesc => 'အခန်း 50 ကိုဖတ်ပါ။';

  @override
  String get genreTravelerDesc => 'အမျိုးအစား 5 မျိုးဖြင့်ဖတ်ပါ။';

  @override
  String get marathonRunnerDesc => '၃ နာရီ မရပ်မနားဖတ်ပါ။';

  @override
  String get speedReaderDesc => 'တစ်နေ့မှာ စာအုပ်တစ်အုပ်ပြီးသွားတယ်။';

  @override
  String get libraryWormDesc => 'စာကြည့်တိုက်သို့ စာအုပ် ၂၀ ပေါင်းထည့်ထားသည်။';

  @override
  String get loyalReaderDesc => '7 ရက်ဆက်တိုက်ဝင်ရောက်ခဲ့သည်။';

  @override
  String get consistencyKingDesc => 'နေ့တိုင်း တစ်လလောက်ရေးတယ်။';

  @override
  String get bestSellerDesc => 'စာဖတ်သူ 1,000 သို့ရောက်ရှိခဲ့သည်။';

  @override
  String get lordOfWordsDesc => 'စာလုံးရေ 100,000 ကျော်ရေးခဲ့ပါတယ်။';

  @override
  String get firstStepDesc => 'ပထမဆုံး ဇာတ်လမ်းကို ထုတ်ဝေခဲ့သည်။';

  @override
  String get sharerDesc => 'သူငယ်ချင်းများနှင့် ဇာတ်လမ်း 10 ခု မျှဝေခဲ့သည်။';

  @override
  String get patronDesc => 'ဒင်္ဂါးပြားများဖြင့် စာရေးဆရာကို ပံ့ပိုးခဲ့သည်။';

  @override
  String get founderDesc => 'ပထမဆုံး အဖွဲ့ဝင် 100 ထဲက တစ်ယောက်ပါ။';

  @override
  String get like => 'ကြိုက်တယ်။';

  @override
  String get nope => 'မဟုတ်ဘူး';

  @override
  String get superLike => 'စူပါကြိုက်တယ်။';

  @override
  String get swipeLimitReached =>
      'နေ့စဉ် ပွတ်ဆွဲခြင်း ကန့်သတ်ချက် ပြည့်သွားပါပြီ။';

  @override
  String get hour => 'နာရီ';

  @override
  String get minute => 'မိ';

  @override
  String get second => 'စက္ကန့်';

  @override
  String get charImageLabel => 'ဇာတ်ကောင်ပုံ';

  @override
  String get editEntry => 'ထည့်သွင်းမှုကို တည်းဖြတ်ပါ။';

  @override
  String get type => 'ရိုက်ပါ။';

  @override
  String get noEntriesYet => 'ထည့်သွင်းမှုများ မရှိသေးပါ။';

  @override
  String get editEvent => 'ဖြစ်ရပ်ကို တည်းဖြတ်ပါ။';

  @override
  String get noEventsYet => 'ပွဲမရှိသေးပါဘူး။';

  @override
  String get search => 'ရှာရန်';

  @override
  String get matureContentInfo =>
      'ဤဇာတ်လမ်းတွင် ရင့်ကျက်သောအကြောင်းအရာ (အကြမ်းဖက်မှု၊ ဘန်းစကား သို့မဟုတ် လိင်ပိုင်းဆိုင်ရာ) ပါဝင်ပါသလား။';

  @override
  String get freeChaptersCount => 'အခမဲ့အခန်းများအရေအတွက်';

  @override
  String get storyTitleHint => 'မင်းဇာတ်လမ်းကို ခေါင်းစဉ်ပေး...';

  @override
  String get freeChaptersCountLabel => 'အခမဲ့အခန်းများအရေအတွက်';

  @override
  String get storySummaryHint => 'စာဖတ်သူများကို အတိုချုံးရေးပါ။';

  @override
  String get trending => 'ခေတ်စားနေသည်။';

  @override
  String get newLabel => 'အသစ်';

  @override
  String get mostPopularWork => 'လူကြိုက်အများဆုံးအလုပ်';

  @override
  String get joinedAt => 'တွင်ဝင်ရောက်ခဲ့သည်။';

  @override
  String get socialMedia => 'ဆိုရှယ်မီဒီယာ';

  @override
  String get months => 'လ';

  @override
  String get paymentMethodInfo => 'ငွေပေးချေမှုနည်းလမ်း အချက်အလက်';

  @override
  String get paymentMethodHint =>
      'ငွေပေးချေမှုနည်းလမ်းကို ရွေးပါ သို့မဟုတ် ထည့်ပါ။';

  @override
  String get systemDeduction => 'System Deduction';

  @override
  String get popularFeed => 'လူကြိုက်များသော Feed';

  @override
  String get discussionSearchHint =>
      'စာအုပ်၊ အကြောင်းအရာ သို့မဟုတ် တဂ်ကို ရှာပါ...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အကြောင်းပြန်ချက် $count ခုကြည့်ပါ',
      one: 'အကြောင်းပြန်ချက် ၁ ခုကြည့်ပါ',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ဇာတ်လမ်း $count ပုဒ်',
      one: 'ဇာတ်လမ်း ၁ ပုဒ်',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' စာရင်းကို စစ်ဆေးပါ။ $name ဇာတ်လမ်းများ ပါရှိသည်။';
  }

  @override
  String get sharePost => 'မျှဝေပါ။';

  @override
  String get noDiscussions => 'ဒီမှာ တိတ်တိတ်။ တိတ်ဆိတ်မှုကို ချိုးဖျက်ပါ။';

  @override
  String get social => 'လူမှုရေး';

  @override
  String get system => 'စနစ်';

  @override
  String get notificationsTitle => 'အသိပေးချက်များ';

  @override
  String get unblockUser => 'ပြန်ဖွင့်ပါ။';

  @override
  String get charactersLabel => 'ဇာတ်ကောင်များ';

  @override
  String get today => 'ဒီနေ့';

  @override
  String get startDiscussion => 'စတင်ဆွေးနွေးပါ။';

  @override
  String get reportPost => 'သတင်းပို့တယ်။';

  @override
  String get legalSection => 'ဥပဒေရေးရာ';

  @override
  String get noTrending => 'ရေပန်းစားတာတော့ မရှိသေးပါဘူး။';

  @override
  String get amount => 'ပမာဏ';

  @override
  String get invalidFeaturedCleared =>
      'မမှန်ကန်သော အထူးအသားပေး ထည့်သွင်းမှုများကို ဖယ်ရှားပြီးပါပြီ။';

  @override
  String get blockConfirmation =>
      'ဤအသုံးပြုသူကို ပိတ်ဆို့လိုသည်မှာ သေချာပါသလား။';

  @override
  String get recommendationsForYou => 'သင့်အတွက် အကြံပြုချက်များ';

  @override
  String get noRecommendations => 'အကြံပြုချက်များ မရှိသေးပါ။';

  @override
  String get noStoriesFound => 'ဇာတ်လမ်းများ မတွေ့ပါ။';

  @override
  String get users => 'အသုံးပြုသူများ';

  @override
  String get searchForUsers => 'အသုံးပြုသူများကို ရှာဖွေရန် စာရိုက်ပါ...';

  @override
  String get noUsersFound => 'အသုံးပြုသူများ မတွေ့ပါ။';

  @override
  String get requests => 'တောင်းဆိုချက်များ';

  @override
  String get matches => 'ဟုတ်လား။';

  @override
  String get noMatchesYet => 'တိုက်ဆိုင်မှု မရှိသေးပါ။';

  @override
  String get selected => 'ရွေးချယ်ခဲ့သည်။';

  @override
  String get mostLikedChapter => 'အကြိုက်ဆုံးအခန်း';

  @override
  String get cantMessage => 'မက်ဆေ့ချ် မပို့နိုင်ပါ။';

  @override
  String get copy => 'ကော်ပီ';

  @override
  String get addSection => 'အပိုင်းထည့်ပါ။';

  @override
  String get popularTags => 'လူကြိုက်များသော Tag';

  @override
  String get writerStats => 'စာရေးဆရာ အခြေနေ';

  @override
  String get mustLogin => 'သင်ဝင်ရောက်ရပါမည်။';

  @override
  String get readyToExploreWorld =>
      'ကမ္ဘာသစ်များကို စူးစမ်းရန် အဆင်သင့်ဖြစ်ပြီလား။';

  @override
  String get viewWorld => 'ကမ္ဘာကိုကြည့်ပါ။';

  @override
  String get resume => 'ကိုယ်ရေးရာဇဝင်';

  @override
  String get finish => 'ပြီးအောင်';

  @override
  String get tags => 'တဂ်';

  @override
  String get adultContentWarning =>
      'အရွယ်ရောက်ပြီးသား အကြောင်းအရာ သတိပေးချက် (18+)';

  @override
  String get freeChapters => 'အခမဲ့အခန်းများ';

  @override
  String get codexPremium => 'CODEX ပရီမီယံ';

  @override
  String get proLabel => 'ပရို';

  @override
  String get user => 'အသုံးပြုသူ';

  @override
  String get photoSent => '📸 ဓါတ်ပုံ ပေးပို့ ထားပါတယ်';

  @override
  String get photoMessage2 => '📸 ဓာတ်ပုံ';

  @override
  String get contentLoadError => 'အကြောင်းအရာကို တင်ရာတွင် အမှားအယွင်းရှိသည်။';

  @override
  String get paymentError => 'ငွေပေးချေမှု အမှားအယွင်း';

  @override
  String get errorGeneric => 'အမှား';

  @override
  String get storyLanguage => 'ပုံပြင်ဘာသာစကား';

  @override
  String get contentLanguagePref => 'အကြောင်းအရာ ဘာသာစကား ဦးစားပေး';

  @override
  String get contentLangDesc =>
      'Explore စာမျက်နှာတွင် မည်သည့်ဘာသာစကားအကြောင်းအရာကို သင်တွေ့လိုသနည်း။';

  @override
  String get contentSection => 'အကြောင်းအရာ';

  @override
  String get chinese => 'တရုတ်';

  @override
  String get hindi => 'ဟိန္ဒီ';

  @override
  String get portuguese => 'ပေါ်တူဂီ';

  @override
  String get japanese => 'ဂျပန်';

  @override
  String get arabic => 'အာရဗီ';

  @override
  String get korean => 'ကိုးရီးယား';

  @override
  String get sendFeedback => 'တုံ့ပြန်ချက်ပေးပို့ပါ။';

  @override
  String get feedbackPlaceholder =>
      'အမှား၊ အကြံပြုချက် သို့မဟုတ် တိုင်ကြားချက်ရေးပါ...';

  @override
  String get feedbackSent => 'မက်ဆေ့ချ်ပို့ပြီးပါပြီ။';

  @override
  String get noFeedback => 'မက်ဆေ့ချ်များ မရှိသေးပါ။';

  @override
  String get writeReply => 'သင့်အဖြေကိုရေးပါ...';

  @override
  String get replySent => 'အကြောင်းပြန်ပေးလိုက်ပါပြီ။';

  @override
  String get systemAndFeedback => 'စနစ်';

  @override
  String get signature => 'လက်မှတ်';

  @override
  String get codexTeam => 'CODEX အဖွဲ့';

  @override
  String get feedbackTitle => 'တုံ့ပြန်ချက်';

  @override
  String get feedbackSubtitle => 'သင့်ထံမှ ကျွန်ုပ်တို့ ကြားလိုပါသည်။';

  @override
  String get feedbackHint => 'မင်းရဲ့ အကြံပြုချက်ကို ဒီမှာ ရေးပါ...';

  @override
  String get feedbackError =>
      'တုံ့ပြန်ချက် မပို့နိုင်ခဲ့ပါ။ နောက်မှ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get feedbackTypeLabel => 'တုံ့ပြန်ချက် အမျိုးအစား';

  @override
  String get bugReport => 'ချွတ်ယွင်းချက်အစီရင်ခံစာ';

  @override
  String get featureRequest => 'အင်္ဂါရပ်တောင်းဆိုမှု';

  @override
  String get generalFeedback => 'အထွေထွေတုံ့ပြန်ချက်';

  @override
  String get selectFeedbackType => 'တုံ့ပြန်ချက်အမျိုးအစားကို ရွေးပါ။';

  @override
  String get feedbackTypeRequired => 'တုံ့ပြန်ချက်အမျိုးအစား လိုအပ်သည်။';

  @override
  String get yourMessage => 'မင်းရဲ့ Message';

  @override
  String get adminReply => 'Admin အကြောင်းပြန်မယ်။';

  @override
  String get waitingForReply => 'အဖြေကိုစောင့်နေသည်...';

  @override
  String get updateAvailableTitle => 'အပ်ဒိတ်အသစ် ရနိုင်ပါပြီ။';

  @override
  String get updateAvailableDesc =>
      'ပိုမိုကောင်းမွန်သောအတွေ့အကြုံနှင့် ဝန်ဆောင်မှုအသစ်များအတွက် အပ်ဒိတ်ကို ဒေါင်းလုဒ်လုပ်ပါ။';

  @override
  String get updateRequiredDesc =>
      'အက်ပ်ကို ဆက်လက်အသုံးပြုရန် သင်သည် ဤအပ်ဒိတ်ကို ထည့်သွင်းရပါမည်။';

  @override
  String get updateNowButton => 'ယခု အပ်ဒိတ်လုပ်ပါ။';

  @override
  String get updateLaterButton => 'နောက်တော့';

  @override
  String get updateRequiredWarning => 'ဤအပ်ဒိတ် လိုအပ်ပါသည်။';

  @override
  String get tutorialHomeWalletTitle => 'ပိုက်ဆံအိတ်နှင့် စတိုး';

  @override
  String get tutorialHomeWalletDesc =>
      'သင်၏ Codex Coin လက်ကျန်ငွေကို ကြည့်ရှုပြီး စတိုးဆိုင်မှ ဒင်္ဂါးအသစ်များကို ဝယ်ယူပါ။';

  @override
  String get tutorialHomeNotificationsTitle => 'အသိပေးချက်များ';

  @override
  String get tutorialHomeNotificationsDesc =>
      'သင့်ဇာတ်လမ်းများနှင့် နောက်လိုက်အသစ်များအကြောင်း ချက်ချင်းအကြောင်းကြားချက်များကို ရယူပါ။';

  @override
  String get tutorialHomeChatTitle => 'စာတို';

  @override
  String get tutorialHomeChatDesc =>
      'အခြားစာရေးဆရာများနှင့် စာဖတ်သူများထံ ပေးပို့ပါ။';

  @override
  String get tutorialHomeForumTitle => 'ဖိုရမ်နှင့် ဆွေးနွေးခြင်း။';

  @override
  String get tutorialHomeForumDesc =>
      'အသိုင်းအဝိုင်းနှင့် အပြန်အလှန်ဆက်သွယ်ပြီး အကြောင်းအရာများကို ဆွေးနွေးရန် ဤနေရာကို အသုံးပြုပါ။';

  @override
  String get tutorialHomeWriteTitle => 'ဇာတ်လမ်းရေးပါ။';

  @override
  String get tutorialHomeWriteDesc =>
      'သင့်ကိုယ်ပိုင်ဇာတ်လမ်းကို ဖန်တီးပြီး ကမ္ဘာသို့ကြေညာရန် ဤခလုတ်ကိုနှိပ်ပါ။';

  @override
  String get tutorialHomeProfileTitle => 'ကျွန်တော့် Profile';

  @override
  String get tutorialHomeProfileDesc =>
      'သင့်ဇာတ်လမ်းများနှင့် ပရိုဖိုင်ဆက်တင်များကို စီမံခန့်ခွဲရန် ဤနေရာကိုသွားပါ။';

  @override
  String get tutorialHomeMatchTitle => 'စာရေးဆရာပွဲ';

  @override
  String get tutorialHomeMatchDesc =>
      'စာရေးဆရာအသစ်များနှင့် ကိုက်ညီရန် ဤခလုတ်ကို အသုံးပြုပါ။ စမ်းကြည့်ရအောင်။';

  @override
  String get tutorialChatNewMsgTitle => 'Message အသစ်';

  @override
  String get tutorialChatNewMsgDesc => 'ဤနေရာမှ ချတ်အသစ်တစ်ခု စတင်ပါ။';

  @override
  String get tutorialChatSearchTitle => 'ရှာရန်';

  @override
  String get tutorialChatSearchDesc =>
      'သင့်ရှိပြီးသား ချတ်များအတွင်း ရှာဖွေပါ။';

  @override
  String get tutorialProfileEditTitle => 'Profile ကို တည်းဖြတ်ပါ။';

  @override
  String get tutorialProfileEditDesc =>
      'သင့်ကိုယ်ရေးအချက်အလက်၊ အသုံးပြုသူအမည်နှင့် ပရိုဖိုင်ဓာတ်ပုံများကို ဤနေရာတွင် အပ်ဒိတ်လုပ်ပါ။';

  @override
  String get tutorialProfileSettingsTitle => 'ဆက်တင်များ';

  @override
  String get tutorialProfileSettingsDesc =>
      'အက်ပ်ရွေးချယ်မှုများ၊ ကိုယ်ရေးကိုယ်တာဆက်တင်များနှင့် အပြင်အဆင်များကို ဤနေရာတွင် စီမံပါ။';

  @override
  String get tutorialSearchTitle => 'ဘက်စုံရှာဖွေမှု';

  @override
  String get tutorialSearchDesc =>
      'ဇာတ်လမ်းအမည်၊ စာရေးဆရာ သို့မဟုတ် အဓိကစကားလုံးများဖြင့် ရှာဖွေပါ။';

  @override
  String get tutorialSearchCategoriesTitle => 'အမျိုးအစားများ';

  @override
  String get tutorialSearchCategoriesDesc =>
      'သင်စိတ်ဝင်စားသောအမျိုးအစားများကို ရွေးချယ်ခြင်းဖြင့် ဇာတ်လမ်းများကို စစ်ထုတ်ပါ။';

  @override
  String get tutorialDiscussionTitle => 'ဆွေးနွေးပွဲအကြောင်းအရာများ';

  @override
  String get tutorialDiscussionDesc =>
      'ရပ်ရွာနှင့် ထိတွေ့ဆက်ဆံနိုင်သည့် လက်ရှိ ဆွေးနွေးမှုများကို ကြည့်ပါ။';

  @override
  String get tutorialDiscussionAddTitle => 'ခေါင်းစဉ်အသစ်ကိုဖွင့်ပါ။';

  @override
  String get tutorialDiscussionAddDesc =>
      'သင့်ကိုယ်ပိုင် ဆွေးနွေးချက်ခေါင်းစဉ်ကို စတင်ရန် ဤခလုတ်ကို အသုံးပြုပါ။';

  @override
  String get tutorialCoinPackagesTitle => 'Codex Coin အထုပ်များ';

  @override
  String get tutorialCoinPackagesDesc =>
      'မူရင်းဇာတ်လမ်းများနှင့် စာရေးဆရာများကို ပံ့ပိုးကူညီရန် ဒင်္ဂါးပြားများ ရယူပါ။';

  @override
  String get tutorialCoinFreeTitle => 'အခမဲ့အကြွေစေ့';

  @override
  String get tutorialCoinFreeDesc =>
      'ကြော်ငြာများကြည့်ရှုခြင်း သို့မဟုတ် နေ့စဥ်ဆုကြေးငွေများဖြင့် အခမဲ့ဒင်္ဂါးပြားများရယူပါ။';

  @override
  String get tutorialLeaderboardFiltersTitle => 'အဆင့်စိစစ်မှုများ';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'အပတ်စဉ်၊ လစဉ် သို့မဟုတ် အချိန်တိုင်း အကောင်းဆုံးများကို ကြည့်ပါ။';

  @override
  String get tutorialLeaderboardListTitle => 'စင်ပေါ်တက်';

  @override
  String get tutorialLeaderboardListDesc =>
      'အက်ပ်၏ လူကြိုက်အများဆုံး စာရေးဆရာများနှင့် ဇာတ်လမ်းများကို ရှာဖွေပါ။';

  @override
  String get tutorialCreateStoryCoverTitle => 'ဇာတ်လမ်းအဖုံး';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'စာဖတ်သူများကို အထင်ကြီးစေရန် အမိုက်စား မျက်နှာဖုံးဓာတ်ပုံကို အပ်လုဒ်လုပ်ပါ။';

  @override
  String get tutorialCreateStoryDetailsTitle => 'ဇာတ်လမ်းအသေးစိတ်';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'ခေါင်းစဉ်၊ အကျဉ်းချုပ်နှင့် အမျိုးအစားများကို သတ်မှတ်ခြင်းဖြင့် သင့်ဇာတ်လမ်းကို သတ်မှတ်ပါ။';

  @override
  String get tutorialWriteStatsTitle => 'စာရေးဆရာ အခြေနေ';

  @override
  String get tutorialWriteStatsDesc =>
      'သင့်ဇာတ်လမ်းများ၏ စုစုပေါင်းဖတ်ရှုမှု၊ ကြိုက်နှစ်သက်မှုနှင့် နောက်လိုက်များကို ဤနေရာတွင် ခြေရာခံပါ။';

  @override
  String get tutorialWriteCreateTitle => 'ဇာတ်လမ်းအသစ်ဖန်တီးပါ။';

  @override
  String get tutorialWriteCreateDesc =>
      'မင်းရဲ့ စိတ်ကူးတွေကို ထုတ်ဖော်လိုက်ပါ။ ဇာတ်လမ်းအသစ်ကို စတင်ရေးသားရန် ဤခလုတ်ကို အသုံးပြုပါ။';

  @override
  String get tutorialReadingSettingsTitle => 'အသွင်အပြင် ဆက်တင်များ';

  @override
  String get tutorialReadingSettingsDesc =>
      'ဖောင့်အရွယ်အစား၊ အမျိုးအစားနှင့် နောက်ခံအရောင်ကို သင်နှစ်သက်သလို ချိန်ညှိပါ။';

  @override
  String get tutorialReadingTtsTitle => 'အသံဖတ်ခြင်း။';

  @override
  String get tutorialReadingTtsDesc =>
      'ဇာတ်လမ်းကို နားထောင်ချင်လား။ ဤခလုတ်ဖြင့် အသံဖတ်ခြင်းကို စတင်ပါ။';

  @override
  String get tutorialReadingLikeTitle => 'Like and Comment ပေးပါ။';

  @override
  String get tutorialReadingLikeDesc =>
      'စာရေးဆရာကို အားပေးကူညီရန်နှင့် မှတ်ချက်များတွင် အတွေးအမြင်များမျှဝေရန် ဇာတ်လမ်းကို ကြိုက်နှစ်သက်ပါ။';

  @override
  String get tutorialMatchCardTitle => 'စာရေးဆရာကတ်များ';

  @override
  String get tutorialMatchCardDesc =>
      'စာရေးဆရာ ပရိုဖိုင်များနှင့် လူကြိုက်များသော ဇာတ်လမ်းများကို ဤနေရာတွင် ကြည့်ပါ။';

  @override
  String get tutorialMatchLikeTitle => 'ကြိုက်တယ်။';

  @override
  String get tutorialMatchLikeDesc =>
      'စာရေးဆရာကို ကြိုက်နှစ်သက်ရန် ညာဘက်သို့ ပွတ်ဆွဲပါ သို့မဟုတ် ဤခလုတ်ကို နှိပ်ပါ။';

  @override
  String get tutorialMatchDislikeTitle => 'သည်း';

  @override
  String get tutorialMatchDislikeDesc =>
      'စိတ်မဝင်စားပါက ဘယ်ဘက်သို့ ပွတ်ဆွဲပါ သို့မဟုတ် ဤခလုတ်ကို နှိပ်ပါ။';

  @override
  String get tutorialMatchSuperLikeTitle => 'စူပါကြိုက်တယ်။';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'အများကြီး ကြိုက်ခဲ့တာလား? အာရုံစူးစိုက်မှုရရှိရန် Super Like';

  @override
  String get tutorialSkip => 'ကျော်လိုက်ပါ။';

  @override
  String get tutorialContinueReadingTitle => 'ဆက်ဖတ်ရန်';

  @override
  String get tutorialContinueReadingDesc =>
      'သင်ထွက်ခွာသွားသည့်နေရာမှ သင့်ဇာတ်လမ်းများကို ဆက်လုပ်ပါ။';

  @override
  String get tutorialStoryCardsTitle => 'ဇာတ်လမ်းကတ်များ';

  @override
  String get tutorialStoryCardsDesc =>
      'စတင်ဖတ်ရှုရန် သို့မဟုတ် အသေးစိတ်ကြည့်ရှုရန် တို့ပါ။';

  @override
  String get tutorialLibraryTitle => 'သင်၏စာကြည့်တိုက်';

  @override
  String get tutorialLibraryDesc =>
      'သင်သိမ်းဆည်းထားသော သတင်းများ၊ ဒေါင်းလုဒ်များနှင့် ဖတ်ရှုခြင်းစာရင်းများကို ဤနေရာတွင် ဝင်ရောက်ကြည့်ရှုပါ။';

  @override
  String get tutorialMenuSettingsTitle => 'မီနူးနှင့် ဆက်တင်များ';

  @override
  String get tutorialMenuSettingsDesc =>
      'ဆက်တင်များ၊ အပြင်အဆင်ရွေးချယ်မှုများ၊ ဦးဆောင်သူစာရင်းနှင့် အခြားအရာများကို ဤမီနူးတွင် ရှာပါ။';

  @override
  String get tutorialWelcomeTitle => 'Codex မှကြိုဆိုပါတယ်။';

  @override
  String get tutorialWelcomeDesc =>
      'App ကိုမိတ်ဆက်ပေးပါရစေ။ ဆက်လုပ်ရန် သို့မဟုတ် ခရီးစဉ်ကို ကျော်ရန် မည်သည့်နေရာတွင်မဆို နှိပ်ပါ။';

  @override
  String get totalLabel => 'စုစုပေါင်း';

  @override
  String get reactionsLabel => 'တုံ့ပြန်မှုများ';

  @override
  String get voiceNotesLabel => 'အသံမှတ်စုများ';

  @override
  String get recordLabel => 'မှတ်တမ်း';

  @override
  String get noVoiceNotes => 'အသံမှတ်စုများ မရှိသေးပါ။';

  @override
  String get firstVoiceNotePrompt => 'ပထမဆုံး အသံမှတ်စုကို ထားခဲ့ပါ။';

  @override
  String get microphonePermissionRequired =>
      'မိုက်ခရိုဖုန်း ခွင့်ပြုချက် လိုအပ်သည်။';

  @override
  String get saveVoiceNote => 'Voice Note ကို သိမ်းဆည်းပါ။';

  @override
  String paragraphRecordingLabel(int index) {
    return 'စာပိုဒ် $index အတွက် အသံသွင်းခြင်း';
  }

  @override
  String maxRecordingTime(String time) {
    return 'အများဆုံး $time';
  }

  @override
  String get startRecordingPrompt => 'စတင်ရိုက်ကူးရန် ခလုတ်ကိုနှိပ်ပါ။';

  @override
  String get voiceNoteUploadError => 'အသံမှတ်စုကို အပ်လုဒ်လုပ်၍ မရပါ။';

  @override
  String get report => 'သတင်းပို့တယ်။';

  @override
  String get podcastStudio => 'Podcast စတူဒီယို';

  @override
  String get soundEffects => 'အသံသက်ရောက်မှုများ';

  @override
  String get startNarrationPrompt =>
      'အပိုင်းကို စတင်ရန် မှတ်တမ်းခလုတ်ကို နှိပ်ပါ။';

  @override
  String get narrationUploading => 'ဇာတ်ကြောင်းကို တင်နေသည်...';

  @override
  String get narrationUploadSuccess => 'အောင်မြင်စွာ အပ်လုဒ်လုပ်ပါ။';

  @override
  String get narrationUploadError => 'အပ်လုဒ် မအောင်မြင်ပါ။';

  @override
  String get selectNarration => 'ဇာတ်ကြောင်းကို ရွေးပါ။';

  @override
  String narratorLabel(String name) {
    return 'ဇာတ်ကြောင်းပြောသူ- $name';
  }

  @override
  String get noNarrations => 'ဇာတ်ကြောင်းများ မရှိသေးပါ။';

  @override
  String get firstNarrationPrompt =>
      'ပထမဆုံး အော်ဒီယိုစာအုပ်ကို မှတ်တမ်းတင်ပါ။';

  @override
  String get pendingNarrationsEmpty =>
      'ဆိုင်းငံ့ထားသော နောက်ခံစကားများ မရှိပါ။';

  @override
  String get approve => 'လက်မခံပါ။';

  @override
  String get nowPlaying => 'ယခု ကစားနေသည်။';

  @override
  String get sleepTimer => 'အိပ်ချိန်ချိန်စက်';

  @override
  String minutesLabel(int minutes) {
    return '$minutes မိနစ်';
  }

  @override
  String get endOfChapter => 'အခန်းအဆုံး';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes မိနစ်အကြာတွင် ရပ်ပါ။';
  }

  @override
  String get newAudioChapter => 'အသံအပိုင်းအသစ်';

  @override
  String get editAudioChapter => 'အခန်းကို တည်းဖြတ်ပါ။';

  @override
  String get recordingStatusLabel => 'ရိုက်ကူးနေသည်...';

  @override
  String get recordingCompleteLabel => 'မှတ်တမ်းတင်ခြင်း ပြီးပါပြီ။';

  @override
  String get rerecordLabel => 'ပြန်လည်မှတ်တမ်းတင်ခြင်း။';

  @override
  String get readyToRecordLabel => 'မှတ်တမ်းတင်ရန်အဆင်သင့်';

  @override
  String get startRecordingActionLabel => 'စတင်ရိုက်ကူးရန် ခလုတ်ကိုနှိပ်ပါ။';

  @override
  String get storyFormat => 'ဇာတ်လမ်းပုံစံ';

  @override
  String get writtenStory => 'ရေးထားတဲ့ ဇာတ်လမ်း';

  @override
  String get writeText => 'စာသားအဖြစ်ရေးပါ။';

  @override
  String get audioStory => 'အသံဇာတ်လမ်း';

  @override
  String get recordAudio => 'အသံအဖြစ် အသံသွင်းပါ။';

  @override
  String get audioStoryInfo =>
      'သင့်ဇာတ်လမ်းကို အသံအဖြစ် မှတ်တမ်းတင်ပါမည်။ အခန်းတိုင်းကို မိုက်ခရိုဖုန်းဖြင့် ဖတ်နိုင်သည်။';

  @override
  String get effectRain => 'မိုး';

  @override
  String get effectThunder => 'မိုးကြိုး';

  @override
  String get effectWind => 'လေတိုက်သည်။';

  @override
  String get effectFire => 'မီး';

  @override
  String get effectOcean => 'သမုဒ္ဒရာလှိုင်းများ';

  @override
  String get effectBirds => 'ငှက်များ';

  @override
  String get effectFootsteps => 'ခြေရာတွေ';

  @override
  String get effectDoor => 'တံခါးဖွင့်ခြင်း။';

  @override
  String get effectKnock => 'တံခါးခေါက်ခြင်း။';

  @override
  String get effectGlass => 'Glass Breaking';

  @override
  String get effectSuspense => 'သည်းထိတ်ရင်ဖိုစရာ';

  @override
  String get effectRomantic => 'အချစ်ရေး';

  @override
  String get effectHappy => 'ပျော်တယ်။';

  @override
  String get effectSad => 'ဝမ်းနည်းစရာ';

  @override
  String get effectHorror => 'ထိတ်လန့်စရာ';

  @override
  String get effectCrowd => 'လူစုလူဝေး';

  @override
  String get effectCity => 'မြို';

  @override
  String get effectForest => 'သစ်တော';

  @override
  String get anonymousLabel => 'အမည်မသိ';

  @override
  String get categoryNature => 'သဘာဝတရား';

  @override
  String get categoryAction => 'အက်ရှင်';

  @override
  String get categoryMusic => 'ဂီတ';

  @override
  String get categoryAmbience => 'ပတ်ဝန်းကျင်';

  @override
  String get pleaseEnterChapterTitle => 'ကျေးဇူးပြု၍ အခန်းခေါင်းစဉ်ထည့်ပါ။';

  @override
  String get pleaseRecordAudio => 'ကျေးဇူးပြု၍ အသံဖမ်းပါ။';

  @override
  String get paragraph => 'စာပိုဒ်';

  @override
  String get noPendingNarrations => 'ဆိုင်းငံ့ထားသော နောက်ခံစကားများ မရှိပါ။';

  @override
  String effectsCount(int count) {
    return '$count အကျိုးသက်ရောက်မှုများ';
  }

  @override
  String get studioGain => 'အမြတ်';

  @override
  String get studioReverb => 'စကားပြန်';

  @override
  String get studioNoiseReduction => 'ဆူညံသံလျှော့ချရေး';

  @override
  String get micSettings => 'မိုက် ဆက်တင်များ';

  @override
  String get waveform => 'လှိုင်းပုံစံ';

  @override
  String get fromYourVoice => 'သင့်အသံမှ';

  @override
  String get listenNow => 'ယခု နားထောင်ပါ။';

  @override
  String get minutes => 'မိနစ်';

  @override
  String get effectPiano => 'စန္ဒယား';

  @override
  String get speed => 'အရှိန်';

  @override
  String get likeVerb => 'ကြိုက်တယ်။';

  @override
  String get studioRecording => 'မှတ်တမ်းတင်ခြင်း။';

  @override
  String get studioPaused => 'ရပ်ထားသည်။';

  @override
  String get studioResume => 'ကိုယ်ရေးရာဇဝင်';

  @override
  String get studioStop => 'ရပ်လိုက်ပါ။';

  @override
  String get studioTrimStart => 'စတင်ချုံ့ပါ။';

  @override
  String get studioTrimEnd => 'အဆုံးသတ်ပါ။';

  @override
  String get studioDeleteSegment => 'အပိုင်းကို ဖျက်ပါ။';

  @override
  String get studioNoiseRemoval => 'ဆူညံသံဖယ်ရှားခြင်း။';

  @override
  String get studioAudioCleaning => 'အသံသန့်ရှင်းရေး';

  @override
  String get studioEffectsLibrary => 'အကျိုးသက်ရောက်မှု စာကြည့်တိုက်';

  @override
  String get authorNote => 'စာရေးသူမှတ်စု';

  @override
  String get listenAuthorNote => 'စာရေးသူမှတ်စုကို နားထောင်ပါ။';

  @override
  String get addToCollection => 'စုစည်းမှုသို့ထည့်ပါ။';

  @override
  String get createCollection => 'စုစည်းမှုကို ဖန်တီးပါ။';

  @override
  String get collectionName => 'စုစည်းမှုအမည်';

  @override
  String get myCollections => 'ကျွန်ုပ်၏ စုစည်းမှုများ';

  @override
  String get readyToRecord => 'မှတ်တမ်းတင်ရန်အဆင်သင့်';

  @override
  String get script => 'ဇာတ်ညွှန်း';

  @override
  String get autoScroll => 'Auto Scroll';

  @override
  String get discardRecordingTitle => 'မှတ်တမ်းတင်ခြင်းကို ဖျက်သိမ်းပါ။';

  @override
  String get discardRecordingDesc =>
      'မှတ်တမ်းတင်ခြင်းဖော်ပြချက်ကို ဖျက်သိမ်းပါ။';

  @override
  String get uploadSuccess => 'Upload အောင်မြင်ပါသည်။';

  @override
  String uploadFailed(String error) {
    return 'အပ်လုဒ် မအောင်မြင်ပါ။';
  }

  @override
  String get narrationPublishedTitle => 'ဇာတ်ကြောင်းကို ထုတ်ဝေခဲ့သည်။';

  @override
  String get narrationPublishedDesc => 'ဇာတ်ကြောင်းပြောပြချက် ဖော်ပြချက်';

  @override
  String get micPermissionRequired => 'မိုက်ခရိုဖုန်း ခွင့်ပြုချက် လိုအပ်သည်။';

  @override
  String get giftLabel => 'လက်ဆောင်တံဆိပ်';

  @override
  String get bookmark => 'ညှပ်';

  @override
  String get bookmarkAdded => 'ညှပ်ထည့်ထားသည်။';

  @override
  String get bookmarkRemoved => 'စာညှပ်ကို ဖယ်ရှားခဲ့သည်။';

  @override
  String get selectGift => 'လက်ဆောင်ကို ရွေးပါ။';

  @override
  String giftSent(String name) {
    return 'လက်ဆောင်ပေးပို့ခဲ့သည်- $name';
  }

  @override
  String get premiumListening => 'ပရီမီယံ နားထောင်ခြင်း။';

  @override
  String get noCollectionsYet => 'စုစည်းမှုမရှိသေးပါ။';

  @override
  String get createFirstCollection => 'သင်၏ပထမဆုံးစုစည်းမှုကို ဖန်တီးပါ။';

  @override
  String storiesCount(int count) {
    return '$count ဇာတ်လမ်းများ';
  }

  @override
  String get addedToCollection => 'စုစည်းမှုသို့ ထည့်ခဲ့သည်။';

  @override
  String get removedFromCollection => 'စုစည်းမှုမှ ဖယ်ရှားခဲ့သည်။';

  @override
  String get reviewRecording => 'မှတ်တမ်းတင်ခြင်းကို ပြန်လည်သုံးသပ်ပါ။';

  @override
  String get rerecord => 'မှတ်တမ်း';

  @override
  String get exitRecordingTitle => 'အသံသွင်းခြင်းမှ ထွက်ပါ။';

  @override
  String get exitRecordingMessage => 'အသံသွင်းခြင်း Message မှထွက်ပါ။';

  @override
  String get effectAdded => 'အကျိုးသက်ရောက်မှုကို ထည့်သွင်းထားသည်။';

  @override
  String get cutRegions => 'ဝါးတားဖြတ်';

  @override
  String get recording => 'မှတ်တမ်းတင်ခြင်း။';

  @override
  String get ready => 'အဆင်သင့်';

  @override
  String get voiceNote => 'အသံမှတ်စု';

  @override
  String get ecoCancellation => 'Eco Cancellation';

  @override
  String get audioCompression => 'Audio Compression';

  @override
  String get scriptReading => 'စာဖတ်ခြင်း။';

  @override
  String get scriptWriting => 'အရေးအသား';

  @override
  String get scriptWritingHint => 'ဇာတ်ညွှန်းရေးသားခြင်း အရိပ်အမြွက်';

  @override
  String get enterScriptHint => 'Script Hint ကိုရိုက်ထည့်ပါ။';

  @override
  String get audioEditor => 'အသံတည်းဖြတ်သူ';

  @override
  String get trimAudio => 'အသံကို ချုံ့ပါ။';

  @override
  String get audioEffects => 'အသံသက်ရောက်မှုများ';

  @override
  String get fadeEffects => 'အရောင်မှိန်သောအကျိုးသက်ရောက်မှုများ';

  @override
  String get backgroundMusic => 'နောက်ခံဂီတ';

  @override
  String get noiseReduction => 'ဆူညံသံလျှော့ချရေး';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'စကားပြန်';

  @override
  String get duration => 'သင်တန်းကာလ';

  @override
  String get applyChanges => 'အပြောင်းအလဲများကို အသုံးပြုပါ။';

  @override
  String get bgMusicRain => 'မိုး';

  @override
  String get bgMusicForest => 'သစ်တော';

  @override
  String get bgMusicPiano => 'စန္ဒယား';

  @override
  String get bgMusicLofi => 'လိုဖီ';

  @override
  String get bgMusicOcean => 'သမုဒ္ဒရာ';

  @override
  String get bgMusicCafe => 'ကဖေး';

  @override
  String get equalizer => 'ချေပသည်။';

  @override
  String get bass => 'ဘေ့စ်';

  @override
  String get treble => 'အသံကြီး';

  @override
  String get reset => 'ပြန်လည်သတ်မှတ်ပါ။';

  @override
  String get addBookmark => 'လိပ်စာထည့်ပါ။';

  @override
  String get bookmarks => 'ညှပ်';

  @override
  String get noBookmarks => 'စာညှပ်များ မရှိသေးပါ။';

  @override
  String get downloadForOffline => 'အော့ဖ်လိုင်းဒေါင်းလုဒ်လုပ်ပါ။';

  @override
  String get downloading => 'ဒေါင်းလုဒ်လုပ်နေသည်...';

  @override
  String get deleteDownload => 'ဒေါင်းလုဒ်ကိုဖျက်ပါ။';

  @override
  String get deleteDownloadConfirm => 'ဒေါင်းလုဒ်အတည်ပြုခြင်းကိုဖျက်ပါ။';

  @override
  String get shareAtTime => 'အချိန်နှင့်အမျှမျှဝေပါ။';

  @override
  String get searchWord => 'စကားလုံးရှာပါ။';

  @override
  String get chapterTitle => 'အခန်းခေါင်းစဉ်';

  @override
  String get apply => 'လျှောက်ထားပါ။';

  @override
  String get maxDistance => 'အများဆုံးအကွာအဝေး';

  @override
  String get defaultUserName => 'အသုံးပြုသူ';

  @override
  String get insufficientCoinsForSuperLike =>
      'Editor\'s Choice အတွက် အကြွေစေ့များ မလုံလောက်ပါ။';

  @override
  String get km => 'ကီလိုမီတာ';

  @override
  String get storyNotFound => 'ဇာတ်လမ်းကို ရှာမတွေ့ပါ။';

  @override
  String get continueListening => 'ဆက်လက်နားထောင်ပါ။';

  @override
  String get continueReadingPrefix => 'မင်းဘယ်မှာထားခဲ့လဲ';

  @override
  String get startListening => 'စတင်နားထောင်ပါ။';

  @override
  String get minutesAbbr => 'မိ';

  @override
  String get audioNote => 'အသံမှတ်စု';

  @override
  String get commentAction => 'မှတ်ချက်';

  @override
  String get commentNotificationTitle => 'သင့်ဇာတ်လမ်းအတွက် မှတ်ချက်အသစ်။ ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username ကိုးကားချက်ကို မှတ်ချက်ပေးသည်- \"$username\"';
  }

  @override
  String get tokenError => 'တိုကင်အချက်အလက် မရရှိနိုင်ပါ။';

  @override
  String get socialLikeNotifTitle => 'Like အသစ်';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name သင့်ပို့စ်ကို လိုက်ခ်လုပ်ထားသည်- \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'အသစ်ပြန်မည်။';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name သည် သင့်ပို့စ်အား ပြန်ကြားခဲ့သည်- \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'ကိုးကား';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name သင့်ပို့စ်ကို ကိုးကားထားသည်- \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'ပြန်တင်ထားသည်။';

  @override
  String socialRepostNotifBody(String name) {
    return '$name သည် သင့်ပို့စ်ကို ပြန်လည်တင်ထားသည်။';
  }

  @override
  String get codexCoinRateTR => '1 Codex Coin = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'CODEX COIN ပမာဏ';
  }

  @override
  String get adminPanelSubtitle => 'စီမံခန့်ခွဲမှုနှင့် ဆက်တင်များ';

  @override
  String get loginRequired => 'ကျေးဇူးပြု၍ ဝင်ရောက်ပါ။';

  @override
  String get noDrafts => 'မူကြမ်းမတွေ့ပါ။';

  @override
  String get defaultShareText => 'Codex ပုံပြင်များမှကိုးကား ...';

  @override
  String get requiredField => 'ဤအကွက် လိုအပ်သည်။';

  @override
  String get passwordMismatch => 'စကားဝှက်များ မတိုက်ဆိုင်ပါ။';

  @override
  String get other => 'တခြား';

  @override
  String get postUpdated => 'ပို့စ်ကို အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get commentDeleted => 'မှတ်ချက်ကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get editComment => 'မှတ်ချက်ကို တည်းဖြတ်ပါ။';

  @override
  String get commentUpdated => 'မှတ်ချက်ကို အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get userBlockedYou => 'ဤအသုံးပြုသူက သင့်ကို ပိတ်ဆို့ထားသည်။';

  @override
  String get unblock => 'ပြန်ဖွင့်ပါ။';

  @override
  String get premiumSubscription => 'Codex ပရီမီယံ';

  @override
  String get premiumActive => 'အသက်ဝင်သည်။';

  @override
  String get premiumFeatureNoAds => 'ကြော်ငြာမဲ့ အတွေ့အကြုံ';

  @override
  String get premiumFeatureMonthlyCoins => 'လစဉ် 45 Codex ဒင်္ဂါးပြားများ';

  @override
  String get premiumFeatureBadge => 'သီးသန့် ပရီမီယံတံဆိပ်';

  @override
  String premiumExpiryDate(String date) {
    return 'သက်တမ်းကုန်ဆုံးသည်- $date';
  }

  @override
  String get purchaseButton => 'ဝယ်ယူပါ။';

  @override
  String get restorePurchases => 'ဝယ်ယူမှုများကို ပြန်လည်ရယူပါ။';

  @override
  String get coinPackageSubtitle => 'Codex Coin Package';

  @override
  String get premiumActivated => 'ပရီမီယံအဖွဲ့ဝင်ခြင်းကို စတင်လိုက်ပါပြီ။ 🎉';

  @override
  String get giftReceivedTitle => 'လက်ဆောင်လက်ခံရရှိသည်။ 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName သည် သင့်အား \'$senderName\' အတွက် $senderName ဒင်္ဂါးပြားများ ပေးပို့ခဲ့သည်။';
  }

  @override
  String get giftSentTitle => '✅ လက်​​ဆောင်​ပို့​ပေးပါတယ်​';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'သင်သည် $amount ဒင်္ဂါးပြားများကို စာရေးသူ $amount သို့ ပေးပို့ခဲ့သည်။';
  }

  @override
  String get premiumActiveTitle => 'ပရီမီယံ အသုံးပြုမှု။ 🌟';

  @override
  String get premiumActiveBody =>
      'သင်၏ Codex Premium အဖွဲ့ဝင်ခြင်းကို အောင်မြင်စွာ အသက်သွင်းနိုင်ပါပြီ။ ကျေးဇူးတင်ပါတယ်!';

  @override
  String get coinsLoadedTitle => 'ဒင်္ဂါးပြားများတင်ပြီး 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount ဒင်္ဂါးပြားများကို သင့်အကောင့်သို့ ထည့်ထားသည်။ ပျော်ရွှင်စွာဖတ်ပါ။';
  }

  @override
  String get editorsChoiceDesc => 'သေချာဖတ်ကြည့်သင့်တယ်။';

  @override
  String get channels => 'ချန်နယ်များ';

  @override
  String get createChannel => 'ချန်နယ်ဖန်တီးပါ။';

  @override
  String get channelDesc => 'ဖော်ပြချက်';

  @override
  String get channelNameHint => 'ဥပမာ- စာအုပ်ကလပ်';

  @override
  String get joinChannel => 'ချန်နယ်သို့ ချိတ်ဆက်ပါ။';

  @override
  String get channelMembers => 'အဖွဲ့ဝင်များ';

  @override
  String get noChannels => 'ချန်နယ်များ မရှိသေးပါ။ တစ်ခုဖန်တီးပါ။';

  @override
  String get createChannelTitle => 'ချန်နယ်ဖန်တီးပါ။';

  @override
  String get noPinnedMessages => 'ပင်ထိုးထားသော မက်ဆေ့ချ်များ မရှိပါ။';

  @override
  String pinnedBy(String senderName) {
    return '$senderName မှ ပင်ထိုးထားသည်';
  }

  @override
  String slowModeActive(int seconds) {
    return 'အနှေးမုဒ် အသက်ဝင်သည်။ ကျေးဇူးပြု၍ ${seconds}s စောင့်ပါ။';
  }

  @override
  String get uploadingMedia => 'မီဒီယာကို အပ်လုဒ်လုပ်နေသည်...';

  @override
  String get shareImage => 'ပုံကိုမျှဝေပါ။';

  @override
  String get shareVideo => 'ဗီဒီယိုကို မျှဝေပါ။';

  @override
  String get camera => 'ကင်မရာ';

  @override
  String get moderationSettings => 'ထိန်းချုပ်မှု ဆက်တင်များ';

  @override
  String get slowMode => 'အနှေးမုဒ်';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'မက်ဆေ့ချ်များကြားတွင် ${seconds}s စောင့်ဆိုင်းချိန်';
  }

  @override
  String get selectDuration => 'ကြာချိန်ကို ရွေးပါ။';

  @override
  String userMutedFor(String duration) {
    return 'အသုံးပြုသူ $duration အတွက် အသံတိတ်ထားသည်';
  }

  @override
  String get myProfile => 'ကျွန်တော့် Profile';

  @override
  String get promoteToAdmin => 'Admin သို့ မြှင့်တင်ပါ။';

  @override
  String get demoteAdmin => 'စီမံခန့်ခွဲသူကို ဖယ်ရှားပါ။';

  @override
  String get muteUser => 'အသံတိတ်';

  @override
  String get kick => 'ကန်တယ်။';

  @override
  String get ban => 'တားမြစ်သည်။';

  @override
  String get unpinMessage => 'မက်ဆေ့ဂျ်ကို ပင်ဖြုတ်ပါ။';

  @override
  String get pinMessage => 'မက်ဆေ့ဂျ်ကို ပင်ထိုးပါ။';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName အခန်းမှ ကြိုဆိုပါတယ်။';
  }

  @override
  String get startConversation => 'စကားဝိုင်းကို စတင်ပါ။';

  @override
  String get typeToSearch => 'ရှာဖွေရန် ရိုက်ထည့်ပါ။';

  @override
  String noResultsFor(String query) {
    return '\"$query\" အတွက် ရလဒ်များ မရှိပါ';
  }

  @override
  String get changePassword => 'စကားဝှက်ကိုပြောင်းပါ။';

  @override
  String get oldPassword => 'စကားဝှက်ဟောင်း';

  @override
  String get newPassword => 'စကားဝှက်အသစ်';

  @override
  String get passwordRequired => 'စကားဝှက် လိုအပ်သည်။';

  @override
  String get incorrectPassword => 'စကားဝှက် မမှန်ပါ။';

  @override
  String get passwordUpdated => 'စကားဝှက်ကို အောင်မြင်စွာ မွမ်းမံပြီးပါပြီ။';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName အတွက် စကားဝှက် ထည့်ပါ';
  }

  @override
  String get textChannels => 'စာသားချန်နယ်များ';

  @override
  String get createTextChannel => 'စာသားချန်နယ် ဖန်တီးပါ။';

  @override
  String get textChannel => 'စာသားချန်နယ်';

  @override
  String get lockedChannel => 'လော့ခ်ချထားသောချန်နယ် (ကုဒ်ဝှက်ထားသည်)';

  @override
  String get editChannel => 'ချန်နယ်ကို တည်းဖြတ်ပါ။';

  @override
  String get channelDescription => 'ချန်နယ်ဖော်ပြချက်';

  @override
  String get members => 'အဖွဲ့ဝင်များ';

  @override
  String get online => 'အွန်လိုင်း';

  @override
  String get offline => 'အော့ဖ်လိုင်း';

  @override
  String get owner => 'ပိုင်ရှင်';

  @override
  String get admin => 'အက်မင်';

  @override
  String slowModeDesc(int seconds) {
    return 'အဖွဲ့ဝင်များသည် $seconds စက္ကန့်တိုင်း မက်ဆေ့ခ်ျပို့နိုင်သည်။';
  }

  @override
  String get channelCreated => 'ချန်နယ်ကို အောင်မြင်စွာ ဖန်တီးခဲ့သည်။';

  @override
  String get channelDeleted => 'ချန်နယ်ကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get deleteChannelConfirm =>
      'ဤချန်နယ်ကို ဖျက်လိုသည်မှာ သေချာပါသလား။ ပြန်ပြင်၍မရပါ။';

  @override
  String get leaveChannelConfirm => 'ဤချန်နယ်မှ ထွက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get messagePinned => 'မက်ဆေ့ချ်ကို ပင်ထိုးထားသည်။';

  @override
  String get messageUnpinned => 'မက်ဆေ့ဂျ်ကို ပင်ဖြုတ်ထားသည်။';

  @override
  String get searchChannels => 'ချန်နယ်များကို ရှာဖွေပါ။';

  @override
  String get searchMembers => 'အဖွဲ့ဝင်များကို ရှာဖွေပါ။';

  @override
  String get noMembers => 'အဖွဲ့ဝင် မတွေ့ပါ။';

  @override
  String get gallery => 'ပြခန်း';

  @override
  String get copyText => 'စာသားကိုကူးယူပါ။';

  @override
  String get readingListCreated => 'ဖတ်ရန်စာရင်းဖန်တီးထားသည်။';

  @override
  String get readingListDeleted => 'ဖတ်ရန်စာရင်းကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get addToReadingList => 'Reading List ထဲသို့ ထည့်ပါ။';

  @override
  String get createReadingList => 'Reading List ဖန်တီးပါ။';

  @override
  String get publicList => 'အများသူငှာ';

  @override
  String get privateList => 'သီးသန့်စာရင်း';

  @override
  String get emptyReadingList => 'ဤစာဖတ်ခြင်းစာရင်းသည် ဗလာဖြစ်နေသည်။';

  @override
  String get join => 'ပူးပေါင်းပါ။';

  @override
  String get required => 'လိုအပ်သည်။';

  @override
  String get closeSearch => 'ရှာဖွေမှုကို ပိတ်ပါ။';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Codex တွင် ကျွန်ုပ်ပြုလုပ်ခဲ့သော \'$listName\' ဖတ်ရှုခြင်းစာရင်းကို စစ်ဆေးပါ။ $listName ဇာတ်လမ်းကောင်းများ ပါရှိသည်။';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'ကျွန်ုပ်၏ Codex ဖတ်ခြင်းစာရင်း- $listName';
  }

  @override
  String get noReadingListsCreated =>
      'သင်သည် မည်သည့်စာရင်းကိုမျှ မဖန်တီးရသေးပါ။';

  @override
  String get noPublicReadingLists => 'ဤအသုံးပြုသူအတွက် အများသူငှာစာရင်းမရှိပါ။';

  @override
  String get untitledCollection => 'ခေါင်းစဉ်မဲ့ စုစည်းမှု';

  @override
  String get shareList => 'မျှဝေစာရင်း';

  @override
  String get addMembers => 'အဖွဲ့ဝင်များထည့်ပါ။';

  @override
  String get broadcastChannel => 'အသံလွှင့်ချန်နယ်';

  @override
  String get broadcastRoom => 'အသံလွှင့်ခန်း';

  @override
  String get onlyAdminsCanPostInRoom =>
      'စီမံခန့်ခွဲသူများသာ ဤအခန်းတွင် ပို့စ်တင်နိုင်ပါသည်။';

  @override
  String get roomCapacity => 'အခန်းစွမ်းရည်';

  @override
  String get unlimited => 'အကန့်အသတ်';

  @override
  String usersCount(int count) {
    return '$count အသုံးပြုသူများ';
  }

  @override
  String get roomFull => 'အခန်းပြည့်';

  @override
  String get joinRoom => 'အခန်းထဲဝင်ပါ။';

  @override
  String chapterAge(String age) {
    return 'အခန်း $age';
  }

  @override
  String get synopsis => 'အကျဉ်းချုပ်';

  @override
  String get nextBook => 'နောက်စာအုပ်';

  @override
  String get currentlyReading => 'လောလောဆယ် စာဖတ်နေပါတယ်။';

  @override
  String get editorsChoiceAction => 'အယ်ဒီတာရွေးချယ်မှု';

  @override
  String matchScore(int score) {
    return '%$score ကိုက်ညီမှု';
  }

  @override
  String get nearby => 'အနီးနား';

  @override
  String get editMatchProfile => 'ကိုက်ညီမှုပရိုဖိုင်ကို တည်းဖြတ်ပါ။';

  @override
  String get photosMax5 => 'ဓာတ်ပုံများ (အများဆုံး 6)';

  @override
  String get booksReadCount => 'စာအုပ်တွေဖတ်တယ်။';

  @override
  String get favoriteBook => 'အကြိုက်ဆုံးစာအုပ်';

  @override
  String get top10Books => 'အကြိုက်ဆုံးစာအုပ်များ';

  @override
  String get bookLabel => 'စာအုပ်';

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
  String get publishedANewStory => 'ဇာတ်လမ်းအသစ်ကို ထုတ်ဝေခဲ့သည်။';

  @override
  String get publishedANewChapter => 'စာမျက်နှာသစ်ကို ထုတ်ဝေခဲ့သည်။';

  @override
  String get codexChatTitle => 'Codex နှင့် စကားပြောပါ။';

  @override
  String get codexChatSubtitle => 'ဇာတ်ကောင်များနှင့် စကားပြောပါ။';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Codex ကို ပြင်ဆင်နေသည်...';

  @override
  String get codexActivate => 'Codex ကို အသက်သွင်းပါ။';

  @override
  String get codexLoadingInfo =>
      'Codex အင်ဂျင် (~2.5 GB) ကို ဒေါင်းလုဒ်လုပ်နေသည်။ ၎င်းသည် အပြည့်အဝ အော့ဖ်လိုင်းအသုံးပြုမှုအတွက် တစ်ကြိမ်တည်းလုပ်ဆောင်ခြင်း ဖြစ်သည်။';

  @override
  String get codexFirstTimeInfo =>
      'ဤဇာတ်ကောင်နှင့် စကားပြောရန်၊ ကျွန်ုပ်သည် သင့်ဖုန်းတွင် Codex အင်ဂျင်ကို ဒေါင်းလုဒ်လုပ်ရန် လိုအပ်သည် (~2.5 GB)။ ဒေါင်းလုဒ်လုပ်ပြီးသည်နှင့် ၎င်းသည် 100% အော့ဖ်လိုင်းအလုပ်လုပ်သည်။';

  @override
  String get stopDownload => 'ဒေါင်းလုဒ်ကို ရပ်လိုက်ပါ။';

  @override
  String get codexOfflineSupport => 'ဒေါင်းလုဒ်လုပ်ပြီးရင် အင်တာနက်မလိုပါဘူး။';

  @override
  String get poweredByCodex => 'Codex မှ ပံ့ပိုးပေးသည်။';

  @override
  String get aboutCodex => 'Codex အကြောင်း';

  @override
  String get codexDescription =>
      'Codex သည် Codex Story အတွက် အထူးထုတ်လုပ်ထားသော မူပိုင် AI အင်ဂျင်ဖြစ်သည်။ လုပ်ဆောင်မှုအားလုံးသည် သင့်စက်ပစ္စည်းပေါ်တွင် တိုက်ရိုက်ဖြစ်ပေါ်ပါသည်။';

  @override
  String get codexLabelEngine => '🚀 အင်ဂျင်';

  @override
  String get codexLabelPrivacy => '🔒 ကိုယ်ရေးကိုယ်တာ';

  @override
  String get codexLabelInternet => '🌐 အင်တာနက်';

  @override
  String get codexLabelChat => '💬 စကားပြောခန်း';

  @override
  String get codexStatusUnlimitedChat => 'အကန့်အသတ်မရှိ စာတိုပေးပို့ခြင်း။';

  @override
  String get codexStatusPrivacyInfo =>
      'ဒေတာသည် စက်ပစ္စည်းကို ဘယ်တော့မှ မချန်ထားပါ။';

  @override
  String get codexStatusNoInternet => 'မလိုအပ်ပါ (လုံးဝ အော့ဖ်လိုင်း)';

  @override
  String get codexStatusCheckingDevice => 'စက်ပစ္စည်းကို စစ်ဆေးနေသည်...';

  @override
  String get codexStatusCheckingModel => 'မော်ဒယ်ဖိုင်ကို စစ်ဆေးနေသည်...';

  @override
  String get codexStatusLoadingContext =>
      'အခန်းများနှင့် ဇာတ်ကောင်အကြောင်းအရာကို ဖွင့်နေသည်...';

  @override
  String get codexStatusStartingSession => 'ဇာတ်ကောင်ကဏ္ဍကို စတင်နေသည်...';

  @override
  String get codexToChatWith => 'စကားပြောရန်';

  @override
  String codexChatHint(String characterName) {
    return '$characterName နဲ့ စကားပြောပါ...';
  }

  @override
  String get codexModelNotReady =>
      'မော်ဒယ်ဖိုင်ကို ရှာမတွေ့ပါ။ အရင်ဆုံးဒေါင်းပါ။';

  @override
  String get storyWorldTitle => 'ဇာတ်လမ်းကမ္ဘာ';

  @override
  String get charactersTab => 'ဇာတ်ကောင်များ';

  @override
  String get glossaryTab => 'ဝေါဟာရ';

  @override
  String get timelineTab => 'အချိန်ဇယား';

  @override
  String get factionsTab => 'ဂိုဏ်းကွဲများ';

  @override
  String get worldMapTab => 'ကမ္ဘာ့မြေပုံ';

  @override
  String get relationMapTab => 'ဆက်စပ်မြေပုံ';

  @override
  String get factionName => 'အဖွဲ့ခွဲအမည်';

  @override
  String get factionMotto => 'ဆောင်ပုဒ်';

  @override
  String get factionMottoHint => 'ဥပမာ- စည်းလုံးခြင်းသည် အင်အား...';

  @override
  String get factionDescription => 'ဖော်ပြချက်';

  @override
  String get factionColor => 'အရောင်';

  @override
  String get factionMembers => 'အဖွဲ့ဝင်များ';

  @override
  String get addFaction => 'ဂိုဏ်းခွဲထည့်ပါ။';

  @override
  String get editFaction => 'အဖွဲ့ခွဲကို တည်းဖြတ်ပါ။';

  @override
  String get noFactionsYet => 'ဂိုဏ်းခွဲတွေ မထည့်ရသေးဘူး။';

  @override
  String get selectMembers => 'အဖွဲ့ဝင်များကို ရွေးချယ်ပါ။';

  @override
  String memberCount(int count) {
    return '$count အဖွဲ့ဝင်များ';
  }

  @override
  String get addRelation => 'ဆက်စပ်မှုထည့်ပါ။';

  @override
  String get editRelation => 'ဆက်ဆံရေးကို တည်းဖြတ်ပါ။';

  @override
  String get relationType => 'ရိုက်ပါ။';

  @override
  String get relationRomantic => '❤️ ရိုမန်းတစ်';

  @override
  String get relationEnemy => '⚔️ ရန်သူ';

  @override
  String get relationFamily => '👨‍👩‍👧 မိသားစု';

  @override
  String get relationAlly => '🤝 မဟာမိတ်';

  @override
  String get relationRival => '🔥 ပြိုင်ဘက်';

  @override
  String get relationMentor => '🎓 နည်းပြ';

  @override
  String get relationBetrayal => '💔 သစ္စာဖောက်ခြင်း။';

  @override
  String get relationServant => '🛡️ ကျွန်';

  @override
  String get relationPolitical => '🏛️ နိုင်ငံရေး';

  @override
  String get relationMysterious => '❓ ဆန်းကြယ်တယ်။';

  @override
  String get relationDescription => 'ဖော်ပြချက်';

  @override
  String get relationStrength => 'ဆက်ဆံရေးခိုင်မာမှု';

  @override
  String get relationDirection => 'ဦးတည်ချက်';

  @override
  String get oneWay => 'One Way ပါ။';

  @override
  String get twoWay => 'နှစ်လမ်း';

  @override
  String get showAll => 'အားလုံး';

  @override
  String get connections => 'ဆက်သွယ်မှုများ';

  @override
  String get noRelationsYet => 'ဇာတ်ကောင် ဆက်ဆံရေး မထည့်ရသေးဘူး။';

  @override
  String get selectCharacter => 'Character ကို ရွေးပါ။';

  @override
  String get fromCharacter => 'ထံမှ';

  @override
  String get toCharacter => 'ရန်';

  @override
  String get characterStatus => 'အဆင့်အတန်း';

  @override
  String get statusAlive => 'အသက်ရှင်လျက်';

  @override
  String get statusDead => 'သေပြီ။';

  @override
  String get statusMissing => 'ပျောက်နေသည်။';

  @override
  String get statusUnknown => 'မသိ';

  @override
  String get firstAppearance => 'ပထမပုံပန်းသဏ္ဍာန်';

  @override
  String get firstAppearanceHint => 'ဥပမာ- အခန်း ၃';

  @override
  String get personalityTraits => 'ပင်ကိုယ်စရိုက်များ';

  @override
  String get addTrait => 'Trait ထည့်ပါ။';

  @override
  String get traitName => 'လက္ခဏာအမည်';

  @override
  String get traitNameHint => 'ဥပမာ- သတ္တိ';

  @override
  String get traitValue => 'တန်ဖိုး (၁-၁၀)၊';

  @override
  String get characterGallery => 'ဇာတ်ကောင်ပြခန်း';

  @override
  String get addImage => 'ပုံထည့်ပါ။';

  @override
  String get characterProfile => 'ဇာတ်ကောင်ကိုယ်ရေးအကျဉ်း';

  @override
  String get worldMap => 'ကမ္ဘာ့မြေပုံ';

  @override
  String get uploadMap => 'မြေပုံကို တင်ပါ။';

  @override
  String get addPin => 'Pin ထည့်ပါ။';

  @override
  String get editPin => 'Pin ကို တည်းဖြတ်ပါ။';

  @override
  String get pinTitle => 'တည်နေရာအမည်';

  @override
  String get pinDescription => 'တည်နေရာဖော်ပြချက်';

  @override
  String get noPinsYet => 'ပင်နံပါတ်များ မထည့်ရသေးပါ။';

  @override
  String get noMapYet => 'ကမ္ဘာ့မြေပုံ မတင်ရသေးပါ။';

  @override
  String get tapToAddPin => 'ပင်နံပါတ်ထည့်ရန် မြေပုံပေါ်တွင် တို့ပါ။';

  @override
  String get authorControls => 'စာရေးသူ ထိန်းချုပ်မှုများ';

  @override
  String get visibilitySettings => 'မြင်နိုင်မှု ဆက်တင်များ';

  @override
  String get hideItem => 'ဖျောက်ပါ။';

  @override
  String get showItem => 'ရှိုး';

  @override
  String get spoilerProtection => 'Spoiler ကာကွယ်ရေး';

  @override
  String get visibleAfterChapter => 'အခန်းနောက်တွင် မြင်နိုင်သည်။';

  @override
  String get worldStats => 'ကမ္ဘာ့အခြေနေ';

  @override
  String get hiddenItems => 'ဝှက်ထားသော အရာများ';

  @override
  String get visibleItems => 'မြင်နိုင်သောအရာများ';

  @override
  String get exploreWorld => 'ကမ္ဘာကို စူးစမ်းပါ။';

  @override
  String get worldBuilding => 'ကမ္ဘာ့အဆောက်အဦး';

  @override
  String get noContentYet => 'အကြောင်းအရာ မထည့်ရသေးပါ။';

  @override
  String get writeToCreateStory => 'ဇာတ်လမ်းဖန်တီးရန် စာရေးပါ။';

  @override
  String get recordToCreateStory => 'ဇာတ်လမ်းဖန်တီးရန် မှတ်တမ်းတင်ပါ။';

  @override
  String get voiceNoteManagementDesc =>
      'သင့်ဇာတ်လမ်းတွင် အသံမှတ်စုတစ်ခုပါရှိသည်။ မင်းဘာလုပ်ချင်လဲ။';

  @override
  String get draftAutoLoaded => 'မူကြမ်းကို အလိုအလျောက် တင်ထားသည်။';

  @override
  String get draftFound => 'အကြမ်းတွေ့သည်။';

  @override
  String get draftRestoreQuestion =>
      'သင့်တွင် မသိမ်းဆည်းရသေးသော မူကြမ်းတစ်ခု ရှိသည်။ ၎င်းကို တင်လိုပါသလား။';

  @override
  String get noDelete => 'မဟုတ်ပါ၊ ဖျက်ပါ။';

  @override
  String get yesLoad => 'ဟုတ်ကဲ့၊ တင်ပါ။';

  @override
  String get selectHint => 'ရွေးပါ...';

  @override
  String get currentMembers => 'လက်ရှိအသင်းဝင်များ';

  @override
  String get charactersCount => 'စာလုံးရေတွက်ပါ။';

  @override
  String get wordCountLabel => 'စကားလုံးများကိုရေတွက်ပါ။';

  @override
  String get overview => 'ခြုံငုံသုံးသပ်ချက်';

  @override
  String get analytics => 'ပိုင်းခြားစိတ်ဖြာပါ။';

  @override
  String get quickLook => 'အမြန်ကြည့်';

  @override
  String get likesNoun => 'အကြိုက်များ';

  @override
  String get commentsNoun => 'မှတ်ချက်များ';

  @override
  String get libraryNoun => 'စာကြည့်တိုက်';

  @override
  String get authorNoteTab => 'စာရေးသူမှတ်စု';

  @override
  String get storyTip => 'Story Tip';

  @override
  String get dashboardAuthorNoteDesc =>
      'သင့်မျက်နှာဖုံးပုံသည် အရည်အသွေးမြင့်ကြောင်း သေချာပါစေ။ ဆွဲဆောင်မှုအဖုံးများပေါ်တွင်ကလစ်နှိပ်ပါ 40% စာဖတ်သူများပိုမို။';

  @override
  String get formatInteractive => 'အပြန်အလှန်အကျိုးသက်ရောက်မှုဇာတ်လမ်း';

  @override
  String get formatStandard => 'စံ';

  @override
  String get interactiveStoryDesc =>
      'စာဖတ်သူရွေးချယ်မှုများအပေါ်အခြေခံ၍ အကိုင်းအခက်လမ်းကြောင်းများနှင့် မတူညီသောအဆုံးသတ်များဖြင့် အပြန်အလှန်အကျိုးသက်ရောက်စေမည့် စိတ်ကူးယဉ်ဇာတ်လမ်းကို ဖန်တီးပါ။';

  @override
  String get standardStoryDesc =>
      'သမားရိုးကျ linear reading အတွေ့အကြုံကို အခန်းတိုင်း အခန်းတိုင်းရေးထားသည်။';

  @override
  String get nodes => 'ဆုံမှတ်များ';

  @override
  String get roadmap => 'လမ်းပြမြေပုံ';

  @override
  String get howToWriteInteractive =>
      'အပြန်အလှန်အကျိုးသက်ရောက်သောဇာတ်လမ်းကိုမည်သို့ရေးမည်နည်း။';

  @override
  String get howToWriteStep1Title => 'Start Node ကိုဖန်တီးပါ။';

  @override
  String get howToWriteStep1Desc =>
      'သင်ထည့်လိုက်သော ပထမဦးဆုံး node သည် ဇာတ်လမ်း၏ ဝင်ခွင့်အမှတ် ဖြစ်လာသည်။';

  @override
  String get howToWriteStep2Title => 'Story Text ရေးပါ။';

  @override
  String get howToWriteStep2Desc =>
      'Node အတွင်းမှာ စာဖတ်သူမြင်ရမယ့် စာပိုဒ်တွေကို ရေးပါ။';

  @override
  String get howToWriteStep3Title => 'ဆုံးဖြတ်ချက်ရွေးချယ်စရာများ ထည့်ပါ။';

  @override
  String get howToWriteStep3Desc =>
      'စာဖတ်သူအတွက် \'ဘယ်ဘက်သို့သွားပါ\'၊ \'ညာဘက်သို့သွားပါ\' ကဲ့သို့သော ခလုတ်များကို ထည့်ပါ။';

  @override
  String get howToWriteStep4Title => 'Nodes များကို ချိတ်ဆက်ပါ။';

  @override
  String get howToWriteStep4Desc =>
      'ဆုံးဖြတ်ချက်တစ်ခုစီသို့ ဦးတည်မည့် Node ကိုရွေးချယ်ပါ။';

  @override
  String get howToWriteStep5Title => 'အဆုံးမှတ်များ သတ်မှတ်ပါ။';

  @override
  String get howToWriteStep5Desc =>
      'ဇာတ်လမ်းပြီးဆုံးသည့်နေရာတွင် \'အဆုံးမှတ်\' အဖြစ် အမှတ်အသားပြုပါ။';

  @override
  String get gotItClose => 'ရပါပြီ၊ ပိတ်ပါ။';

  @override
  String get totalNodes => 'စုစုပေါင်း Nodes';

  @override
  String get endPoints => 'အဆုံးမှတ်များ';

  @override
  String get noChoiceNodes => 'ရွေးချယ်စရာ မရှိပါ။';

  @override
  String get unlinkedOptions => 'လင့်ခ်ဖြုတ်ထားသည်။';

  @override
  String get fullyLinked => 'အပြည့်အဝချိတ်ဆက်ထားသည်။';

  @override
  String get missingLink => 'လင့်ခ်ပျောက်နေသည်။';

  @override
  String get noOptions => 'ရွေးချယ်စရာများ မရှိပါ။';

  @override
  String get endNode => 'End Node';

  @override
  String get unlinked => 'လင့်ခ်ဖြုတ်ထားသည်။';

  @override
  String get notSet => 'မသတ်မှတ်ပါ။';

  @override
  String nodeOptions(int count) {
    return 'ရွေးချယ်စရာများ- $count';
  }

  @override
  String get deleteNodeWarning =>
      'ဤ node နှင့် ၎င်း၏လင့်ခ်ချိတ်ထားသော ရွေးစရာများကို ဖျက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get treeStartNode => 'Node ကို စတင်ပါ။';

  @override
  String get treeNormalNode => 'ပုံမှန် Node';

  @override
  String get treeEndNode => 'End Node';

  @override
  String get treeWarning => 'ပျောက်ဆုံး/အမှား';

  @override
  String routeTo(String target) {
    return 'ပစ်မှတ်- $target';
  }

  @override
  String get nodeEditor => 'Node တည်းဖြတ်သူ';

  @override
  String get addNode => 'Node အသစ်ထည့်ပါ။';

  @override
  String get editNode => 'Node ကို တည်းဖြတ်ပါ။';

  @override
  String get nodeTitle => 'Node ခေါင်းစဉ်';

  @override
  String get nodeContent => 'ဇာတ်လမ်းအကြောင်းအရာ';

  @override
  String get nodeTitleHint => 'ဥပမာ- အမှောင် သစ်တော';

  @override
  String get nodeContentHint =>
      'ဇာတ်လမ်းရဲ့ ဒီအပိုင်းမှာ ဘာတွေဖြစ်မလဲ။ မြင်ကွင်းကို ဖော်ပြပါ...';

  @override
  String get nodeIsEnd => 'ဒါက အဆုံးမှတ်လား။';

  @override
  String get nodeIsEndDesc =>
      'ရွေးချယ်ပါက၊ ရွေးချယ်စရာများ မပေးဘဲ ဇာတ်လမ်းသည် ဤနေရာတွင် ပြီးဆုံးပါသည်။';

  @override
  String get options => 'ရွေးချယ်မှုများ';

  @override
  String get addOption => 'Option ကိုထည့်ပါ။';

  @override
  String get optionTextHint => 'ဥပမာ- တောနက်ထဲကို သွားပါ။';

  @override
  String get targetNodeNotSet => 'Target node မသတ်မှတ်ထားပါဘူး။';

  @override
  String targetNodeSet(String target) {
    return 'ပစ်မှတ်- $target';
  }

  @override
  String get selectTargetNode => 'Target Node ကို ရွေးပါ။';

  @override
  String get nodeStartStart => 'စတင်ပါ။';

  @override
  String nodeTransitions(int count) {
    return 'အဆင့် $count';
  }

  @override
  String get decisionRequired => 'ဆုံးဖြတ်ချက် လိုအပ်သည်-';

  @override
  String get noOptionForReader =>
      'ဤနေရာတွင် စာဖတ်သူအတွက် ရွေးချယ်စရာများ ထည့်မထားပါ။';

  @override
  String get optionNotLinked =>
      'ဤရွေးချယ်မှုသည် မည်သည့် node နှင့်မျှ မချိတ်ဆက်ရသေးပါ။';

  @override
  String get storyEnd => 'အဆုံး';

  @override
  String storyEndSteps(int count) {
    return 'သင်သည် $count အဆင့်များဖြင့် ဤအဆုံးသတ်သို့ ရောက်ရှိသွားပါပြီ။';
  }

  @override
  String get storyEndChoices =>
      'မင်းရဲ့ရွေးချယ်မှုတွေက မင်းကို ဒီအဆုံးသတ်ဆီ ပို့ဆောင်ပေးတယ်။';

  @override
  String get playAgainDiff => 'မတူညီသောရွေးချယ်မှုများဖြင့် ထပ်မံကစားပါ။';

  @override
  String get badgeInteractive => 'အပြန်အလှန်ဆက်သွယ်မှု';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'အသံစာအုပ်';

  @override
  String get likeLoginRequired =>
      'ကြိုက်နှစ်သက်ရန် လော့ဂ်အင်ဝင်ရန် လိုအပ်ပါသည်။';

  @override
  String get giftLoginRequired =>
      'လက်ဆောင်တစ်ခုပေးပို့ရန် အကောင့်ဝင်ရန် လိုအပ်ပါသည်။';

  @override
  String giftSentSuccess(int amount) {
    return '$amount ဒင်္ဂါးပြားများကို စာရေးသူထံ ပို့လိုက်သည် ။ 🎉 ကျေးဇူးတင်ပါတယ်';
  }

  @override
  String giftSentError(String error) {
    return 'လက်ဆောင်ပေးပို့ရန် မအောင်မြင်ပါ- $error';
  }

  @override
  String errorOccurred(String error) {
    return 'အမှားဖြစ်သွားသည်- $error';
  }

  @override
  String get targetNodeNotFound => 'ပစ်မှတ်အမှတ်အသားကို ရှာမတွေ့ပါ။';

  @override
  String get noDataFound => 'ဒေတာမတွေ့ပါ။';

  @override
  String get goBack => 'ပြန်သွားပါ။';

  @override
  String welcomeUser(String name) {
    return 'ကြိုဆိုပါတယ် $name';
  }

  @override
  String get writeJourneyReady =>
      'ဒီနေ့ မင်းရဲ့ စာရေးဆရာခရီးမှာ မင်းဘာလုပ်နိုင်လဲ။';

  @override
  String get coAuthors => 'ပူးတွဲရေးသားသူများ';

  @override
  String get addCoAuthor => 'ထည့်ပါ။';

  @override
  String get noCoAuthorsYet => 'တွဲဖက်ရေးသားသူများ မရှိသေးပါ။';

  @override
  String get searchUserHint => 'အသုံးပြုသူအမည်ဖြင့် ရှာဖွေပါ...';

  @override
  String get coAuthorInviteTitle => 'ပူးတွဲရေးသားသူ ဖိတ်ကြားခြင်း။';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName သည် သင့်ကို \'$senderName\' ဇာတ်လမ်းတွင် ပူးတွဲရေးသားသူအဖြစ် ထည့်ထားသည်။';
  }

  @override
  String get unnamedStory => 'အမည်မဖော်လိုသူ ဇာတ်လမ်း';

  @override
  String get anonymousWriter => 'စာရေးဆရာ';

  @override
  String currentlyEditing(String name) {
    return 'လက်ရှိတည်းဖြတ်နေသည်- $name';
  }

  @override
  String get unnamedCoAuthor => 'ပူးတွဲရေးသားသူ';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Codex Originals အတွက် အနည်းဆုံး အခန်း ၃ ခန်း အခမဲ့ ချန်ထားရန် အကြံပြုအပ်ပါသည်။ စာဖတ်သူများသည် ပထမအခန်းများကို နှစ်သက်ပါက ကျန်ဇာတ်လမ်းများကို ဝယ်ယူလိုကြမည်ဖြစ်သည်။';

  @override
  String get swipeUpForNextCody => 'နောက် Cody\'s အတွက် အပေါ်သို့ ပွတ်ဆွဲပါ။';

  @override
  String get featuresSection => 'အင်္ဂါရပ်များ';

  @override
  String get codexWrapped => 'Codex ထုပ်ပိုးထားသည်။';

  @override
  String get codexWrappedDesc => 'သင်၏နှစ်စဉ်ဖတ်ရှုခြင်းအကျဉ်းချုပ်';

  @override
  String get readingChallenges => 'စာဖတ်ခြင်းစိန်ခေါ်မှုများ';

  @override
  String get readingChallengesDesc => 'သင်၏စာဖတ်ခြင်းပန်းတိုင်ကို သတ်မှတ်ပါ။';

  @override
  String get writingStreak => 'စာရေးနည်း';

  @override
  String get writingStreakDesc => 'သင်၏နေ့စဉ်စာအရေးအသားအလေ့အကျင့်ကိုခြေရာခံပါ။';

  @override
  String get bookClubs => 'ဘွတ် ဒုတ်';

  @override
  String get bookClubsDesc => 'အတူတူဖတ်ပြီး ဆွေးနွေးပါ။';

  @override
  String get writingMarathon => 'မာရသွန်စာရေး';

  @override
  String get writingMarathonDesc => 'NaNoWriMo စတိုင်ဖြစ်ရပ်များ';

  @override
  String get wrappedLoading => 'သင့်နှစ်ကို အကျဉ်းချုပ်ပါ...';

  @override
  String get wrappedNoData => 'ဒေတာမလုံလောက်သေးဘူး။';

  @override
  String get wrappedNoDataDesc =>
      'သင်၏ Codex Wrapped ကိုသော့ဖွင့်ရန်ဆက်လက်ဖတ်ရှုခြင်းနှင့်စာရေးပါ။';

  @override
  String get wrappedSwipe => 'ပွတ်ဆွဲပါ။';

  @override
  String wrappedYourYear(int year) {
    return '$year မင်းရဲ့နှစ်ပဲလား။';
  }

  @override
  String get wrappedStoriesRead => 'ဇာတ်လမ်းတွေဖတ်တယ်။';

  @override
  String get wrappedTopGenre => 'ထိပ်တန်းအမျိုးအစား';

  @override
  String get wrappedTopGenreDesc => 'မင်းနှလုံးသားကို ခိုးယူသွားတဲ့ အမျိုးအစား';

  @override
  String get wrappedReadingTime => 'စုစုပေါင်း စာဖတ်ချိန်';

  @override
  String get wrappedReadingTimeDesc =>
      'နာရီပေါင်းများစွာ ပုံပြင်တွေထဲ နစ်မြှုပ်နေခဲ့တယ်။';

  @override
  String get wrappedWordsRead => 'စကားလုံးမာရသွန်';

  @override
  String get wrappedWordsReadDesc => 'စကားလုံးတွေဖတ်တယ်။';

  @override
  String get wrappedWriterSoul => 'စာရေးဆရာရဲ့ဝိညာဉ်';

  @override
  String get wrappedWriterSoulDesc => 'ရေးထားသောစကားလုံးများ';

  @override
  String wrappedPercentile(int percentile) {
    return 'သင်သည် $percentile% တွင် ထိပ်ဆုံးတွင် ရှိနေပါသည်။';
  }

  @override
  String get wrappedPercentileDesc => 'Codex စာဖတ်သူများအကြား';

  @override
  String get wrappedLongestStreak => 'အရှည်ဆုံး Streak';

  @override
  String get wrappedLongestStreakDesc => 'စာရေးရက်များ ဆက်တိုက် - အံ့မခန်း။';

  @override
  String get quizTitle => 'သင်က ဘယ်ဇာတ်ကောင်လဲ။';

  @override
  String get quizDesc => 'ကိုယ်ရည်ကိုယ်သွေးဆိုင်ရာ ပဟေဠိကို ဖြေဆိုပါ။';

  @override
  String get quizYouAre => 'မင်းဟာ...';

  @override
  String quizShareText(String name) {
    return 'ငါရပြီ $name! သင်က ဘယ်ဇာတ်ကောင်လဲ။ #Codex';
  }

  @override
  String get quizChatBtn => 'စကားစမြည်';

  @override
  String get quoteStudioTitle => 'ကိုးကားကတ်';

  @override
  String get quoteStudioShareBtn => 'မျှဝေပါ။';

  @override
  String get quoteCardTitle => 'ကိုးကားကတ်';

  @override
  String get quoteShare => 'မျှဝေပါ။';

  @override
  String get challengesTitle => 'စာဖတ်ခြင်းစိန်ခေါ်မှုများ';

  @override
  String get challengesEmpty => 'ပန်းတိုင် မရောက်သေးဘူး။';

  @override
  String get challengesEmptyDesc =>
      'သင်၏စိတ်အားထက်သန်မှုကို မြှင့်တင်ရန် စာဖတ်ခြင်းပန်းတိုင်များကို သတ်မှတ်ပါ။';

  @override
  String get challengesAddGoal => 'ဂိုးထည့်ပါ။';

  @override
  String get challengesPickGoal => 'ပန်းတိုင်တစ်ခုကို ရွေးပါ။';

  @override
  String get challengesSetTarget => 'သင်၏ပစ်မှတ်ကိုသတ်မှတ်ပါ။';

  @override
  String challengesGoalSet(int target) {
    return 'ပန်းတိုင်- $target။';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year စာဖတ်ခြင်းပန်းတိုင်';
  }

  @override
  String get challengeGenreExplorer => 'အမျိုးအစား Explorer';

  @override
  String get challengeNewAuthors => 'စာရေးသူ ရှာဖွေတွေ့ရှိမှုအသစ်';

  @override
  String get challengeReadingMarathon => 'မာရသွန်စာဖတ်ခြင်း။';

  @override
  String get challengeChapterHunter => 'Chapter Hunter';

  @override
  String get streakTitle => 'စာရေးနည်း';

  @override
  String get streakDaysInRow => 'ရက်ဆက်တိုက်';

  @override
  String streakLongest(int days) {
    return 'အရှည်ဆုံး- $days ရက်';
  }

  @override
  String get streakCalendar => 'ပြက္ခဒိန်ရေးခြင်း။';

  @override
  String get streakDailyGoal => 'နေ့စဉ်ပန်းတိုင်';

  @override
  String get streakRecordStreak => 'Record Streak ပါ။';

  @override
  String get streakFreezing => 'Streak သည် အေးခဲနေသည်။';

  @override
  String get streakFreezingDesc =>
      'မင်းဒီနေ့မရေးထားဘူး။ အကြွေစေ့ 10 ပြားအတွက် သင်၏စထရိကို ကယ်တင်ပါ။';

  @override
  String get streakRescue => 'ကယ်ဆယ်ပါ။';

  @override
  String get streakRescued => 'Streak ကို ကယ်တင်နိုင်ခဲ့သည်။ 🔥';

  @override
  String get streakNotEnoughCoins => 'အကြွေမလောက်ဘူး။';

  @override
  String get streakLessLabel => 'သက်သာတယ်။';

  @override
  String get streakMoreLabel => 'ပို';

  @override
  String get streakWords => 'စကား';

  @override
  String get bookClubTitle => 'ဘွတ် ဒုတ်';

  @override
  String get bookClubDiscover => 'ရှာဖွေပါ။';

  @override
  String get bookClubMine => 'ငါ့ဒုတ်';

  @override
  String get bookClubCreate => 'ကလပ်ကိုဖန်တီးပါ။';

  @override
  String get bookClubJoin => 'ပူးပေါင်းပါ။';

  @override
  String get bookClubJoined => 'ကလပ်သို့ ဝင်လာခဲ့သည်။ 🎉';

  @override
  String get bookClubCreated => 'ကလပ်ကို ဖန်တီးခဲ့သည်။ 🎉';

  @override
  String get bookClubNoClubs => 'ကလပ်တွေမရှိသေးဘူး။ ပထမဆုံးတစ်ခုကို ဖန်တီးပါ။';

  @override
  String get bookClubNoJoined => 'သင်သည် မည်သည့်ကလပ်ကိုမှ မပါဝင်ရသေးပါ။';

  @override
  String get bookClubName => 'ကလပ်အမည်';

  @override
  String get bookClubDescription => 'ဖော်ပြချက်';

  @override
  String get bookClubStoryId => 'ဇာတ်လမ်း ID (ချန်လှပ်ထားနိုင်သည်)';

  @override
  String bookClubMembers(int count) {
    return '$count အဖွဲ့ဝင်များ';
  }

  @override
  String get liveReadingTitle => 'တိုက်ရိုက်စာဖတ်ခြင်း။';

  @override
  String get liveLabel => 'တိုက်ရိုက်လွှင့်';

  @override
  String get liveListeners => 'နားထောင်သူများ';

  @override
  String get liveYouAreReading => 'မင်းစာဖတ်နေတယ်။';

  @override
  String get liveYouAreListening => 'နားထောင်ခြင်း။';

  @override
  String get liveReading => 'မင်းစာဖတ်နေတယ်။';

  @override
  String get liveListening => 'နားထောင်ခြင်း။';

  @override
  String get liveWriteMsg => 'စာတစ်စောင်ရေးပါ...';

  @override
  String get liveChatHint => 'မက်ဆေ့ခ်ျရိုက်ပါ...';

  @override
  String get liveSessionEnded => 'Session ပြီးသွားပါပြီ။';

  @override
  String get betaReaderTitle => 'Beta Readers ကို ရွေးပါ။';

  @override
  String get betaReaderInfo =>
      'ရွေးချယ်ထားသောစာဖတ်သူများသည် ၎င်းကိုမထုတ်ဝေမီ အပိုင်းကိုဖတ်ရှုပြီး မှတ်ချက်ပေးနိုင်ပါသည်။ လူ 5 ဦးအထိ သင်ရွေးချယ်နိုင်သည်။';

  @override
  String betaReaderSend(int count) {
    return 'ပို့ပါ ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count ဘီတာစာဖတ်သူများထံ ပို့လိုက်သည်။ 📬';
  }

  @override
  String get betaReaderNoFollowers => 'နောက်လိုက် မတွေ့ပါ။';

  @override
  String get betaInviteTitle => '📝 Beta Reading ဖိတ်ကြားချက်';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'မထုတ်ဝေမီ \"$storyTitle\" — $storyTitle ဖတ်ရန် သင့်ကို ဖိတ်ကြားထားသည်။';
  }

  @override
  String get marathonTitle => 'မာရသွန်စာရေး';

  @override
  String get marathonStyle => 'NaNoWriMo စတိုင်';

  @override
  String get marathonActiveEvents => 'တက်ကြွသောပွဲများ';

  @override
  String get marathonLeaderboard => '🏆 ဦးဆောင်သူစာရင်း';

  @override
  String get marathonNoEvents => 'ယခုအချိန်တွင် အသက်ဝင်သော ပွဲများမရှိပါ။';

  @override
  String get marathonComingSoon =>
      'မာရသွန်ပြိုင်ပွဲကြီးသည် နိုဝင်ဘာလတွင် စတင်မည်ဖြစ်သည်။';

  @override
  String get marathonJoin => 'ပူးပေါင်းပါ။';

  @override
  String marathonTargetWords(int target) {
    return 'ပစ်မှတ်- $target စကားလုံးများ';
  }

  @override
  String get marathonJoined => 'သင်သည် မာရသွန်ပြိုင်ပွဲတွင် ပါဝင်ခဲ့သည်။ ✍️';

  @override
  String get marathonWords => 'စကားလုံးများ';

  @override
  String marathonTarget(int count) {
    return 'ပစ်မှတ်- $count စကားလုံးများ';
  }

  @override
  String marathonWordCount(int count) {
    return '$count စကား';
  }

  @override
  String get giftChapterTitle => '🎁 အပိုင်းလက်ဆောင်။';

  @override
  String get giftChapterPrice => '၅ ဒင်္ဂါးပြားအတွက်';

  @override
  String get giftSearchUser => 'အသုံးပြုသူကို ရှာပါ...';

  @override
  String get giftSendBtn => '🎁 ပို့ပါ။';

  @override
  String get giftNotEnoughCoins => 'အကြွေမလောက်ဘူး။';

  @override
  String get giftAlreadyOwned =>
      'ဤအသုံးပြုသူသည် ဤအခန်းကို ပိုင်ဆိုင်ထားပြီးဖြစ်သည်။';

  @override
  String get giftNotifTitle => '🎁 အခန်းလက်ဆောင်။';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender အခန်း \"$sender\" ကို သင့်အား လက်ဆောင်ပေးခဲ့သည်။';
  }

  @override
  String get audioComments => 'အသံမှတ်ချက်များ';

  @override
  String get audioCommentsRecord => 'မှတ်တမ်း';

  @override
  String get audioCommentsStop => 'ရပ်လိုက်ပါ။';

  @override
  String get audioCommentsEmpty =>
      'အသံမှတ်ချက်များ မရှိသေးပါ။ ပထမဆုံးဖြစ်ပါစေ။ 🎙️';

  @override
  String get audioCommentAdded => 'အသံမှတ်ချက်ကို ထည့်ထားသည်။';

  @override
  String get spoilerLabel => '⚠️ Spoiler — ဖော်ပြရန် တို့ပါ။';

  @override
  String purchaseBuyAll(int price) {
    return '($price ဒင်္ဂါးများ) အားလုံးကို ဝယ်ပါ';
  }

  @override
  String get purchaseBuyAllDesc =>
      'အခန်းအားလုံးကို တစ်ပြိုင်နက် လော့ခ်ဖွင့်ပါ။';

  @override
  String get purchaseBuyAllTitle => 'အခန်းအားလုံးဝယ်ပါ။';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price ဒင်္ဂါးများအတွက် အခန်းအားလုံးကို လော့ခ်ဖွင့်မလား။ (20% လျှော့စျေး!)';
  }

  @override
  String get purchaseBuyBtn => 'ဝယ်ပါ။';

  @override
  String get purchaseSuccess => 'အခန်းအားလုံး လော့ခ်ဖွင့်ပါပြီ။ 🎉';

  @override
  String get pdfExportTitle => 'PDF အဖြစ် ဒေါင်းလုဒ်လုပ်ပါ။';

  @override
  String get pdfExportDesc => 'ဇာတ်လမ်းကို အော့ဖ်လိုင်းဖတ်ပါ။';

  @override
  String get pdfGenerating => 'PDF ထုတ်ပေးနေသည်...';

  @override
  String get pdfGenerateError => 'PDF မထုတ်ပေးနိုင်ပါ။';

  @override
  String get voiceMappingTitle => 'Voice Mapping';

  @override
  String get voiceMappingSave => 'သိမ်းဆည်းပါ။';

  @override
  String get voiceMappingInfo =>
      'ဇာတ်ကောင်တစ်ခုစီအတွက် မတူညီသောအသံကို ရွေးချယ်ပါ။ TTS ဖတ်ရှုနေစဉ်အတွင်း၊ ဆွေးနွေးမှုများကို ပုံဖော်ထားသော အသံဖြင့် ဖတ်ပါမည်။';

  @override
  String get voiceMappingSaved => 'အသံမြေပုံများ သိမ်းဆည်းပြီးပါပြီ။ 🎙️';

  @override
  String get voiceMappingNarrator => 'ညီမလေးရေ';

  @override
  String get fanficLabel => 'ဝါသနာရှင် ထူးအိမ်သင်';

  @override
  String get fanficOriginalStory => 'မူရင်းဇာတ်လမ်း';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'ဒါက fan fiction လား။';

  @override
  String get fanficSelectOriginal => 'မူရင်းဇာတ်လမ်းကို ရွေးပါ။';

  @override
  String get storyViews => 'ရှုခင်းများ';

  @override
  String get storyLikes => 'အကြိုက်များ';

  @override
  String get storyStatus => 'အဆင့်အတန်း';

  @override
  String get storyCompleted => 'ပြီးသွားပြီ';

  @override
  String get storyOngoing => 'လုပ်ဆောင်ဆဲ';

  @override
  String get storyCopyright => 'မူပိုင်ခွင့်';

  @override
  String get storyAllRightsReserved => 'ရပိုင်ခွင့်များ';

  @override
  String get storyTargetAudience => 'ပစ်မှတ်ပရိသတ်';

  @override
  String get storyGeneral => 'အထွေထွေ';

  @override
  String storyChapter(int num) {
    return 'အခန်း $num';
  }

  @override
  String get settingsLibrary => 'စာကြည့်တိုက်';

  @override
  String get editorPicksManagement => 'အယ်ဒီတာရွေးချယ်မှုများ စီမံခန့်ခွဲမှု';

  @override
  String get editorPicksAddList => 'စာရင်းထည့်ပါ။';

  @override
  String get editorPicksCreateNew => 'အသစ်ဖန်တီးပါ။';

  @override
  String get editorPicksShowOnHome => 'ပင်မတွင်ပြသပါ။';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'ဤအင်္ဂါရပ်ကို ပိတ်ထားသည့်အခါ ရွေးချယ်မှုများသည် ပင်မစာမျက်နှာတွင် ပေါ်မည်မဟုတ်ပါ။';

  @override
  String get editorPicksNoneYet => 'တည်းဖြတ်သူ မရွေးရသေးပါ။';

  @override
  String get editorPicksGetStarted =>
      '\"စာရင်းထည့်ရန်\" သို့မဟုတ် \"အသစ်ဖန်တီးပါ\" ဖြင့် စတင်လိုက်ပါ။';

  @override
  String get editorPicksUntitled => 'ခေါင်းစဉ်မဲ့';

  @override
  String get editorPicksUnknown => 'မသိ';

  @override
  String editorPicksStoryCount(int count) {
    return '$count ဇာတ်လမ်းများ';
  }

  @override
  String get editorPicksDeactivate => 'ပိတ်လိုက်ပါ။';

  @override
  String get editorPicksActivate => 'အသက်သွင်းပါ။';

  @override
  String get editorPicksChangePriority => 'ဦးစားပေးပြောင်းပါ။';

  @override
  String get editorPicksEdit => 'တည်းဖြတ်ပါ။';

  @override
  String get editorPicksDeleteLabel => 'ဖျက်ပါ။';

  @override
  String get editorPicksPriorityHint => 'ဦးစားပေး (ပိုမိုမြင့်မား = ထိပ်ဆုံး)';

  @override
  String get editorPicksCancel => 'မလုပ်တော့ပါ။';

  @override
  String get editorPicksSave => 'သိမ်းဆည်းပါ။';

  @override
  String get editorPicksDeleteTitle => 'Pick ကိုဖျက်ပါ။';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" ကို ဖျက်လိုက်ပါမည်။ သေချာလား?';
  }

  @override
  String get editorPicksDeleteButton => 'ဖျက်ပါ။';

  @override
  String get editorPicksImportPublicLists =>
      'အများသူငှာ စာရင်းများကို တင်သွင်းပါ။';

  @override
  String get editorPicksNoPublicLists =>
      'အများသူငှာ စာဖတ်သည့်စာရင်းကို ရှာမတွေ့ပါ။';

  @override
  String get editorPicksUnnamed => 'အမည်မဖော်လိုသူ';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator ဇာတ်လမ်းများ';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" ကို တည်းဖြတ်သူ၏ ရွေးချယ်မှုများတွင် ထည့်သွင်းခဲ့သည်။';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex တည်းဖြတ်သူများ';

  @override
  String get editorPicksNewPickTitle => 'အယ်ဒီတာအသစ် ရွေးချယ်မှု';

  @override
  String get editorPicksTitleLabel => 'ခေါင်းစဉ်';

  @override
  String get editorPicksTitleHint => 'မိုးရာသီအတွက်...';

  @override
  String get editorPicksCuratorLabel => 'အယ်ဒီတာအမည်';

  @override
  String get editorPicksCoverUrlLabel => 'အဖုံး URL (ချန်လှပ်ထားနိုင်သည်)';

  @override
  String get editorPicksTagsLabel => 'တဂ်များ (ကော်မာ ခြားထားသည်)';

  @override
  String get editorPicksTagsHint => 'အချစ်ရေး၊ စွန့်စားမှု';

  @override
  String get editorPicksCreateButton => 'ဖန်တီးပါ။';

  @override
  String get editorPicksCreatedSuccess => 'ရွေးချယ်မှုအသစ် ဖန်တီးခဲ့သည်။';

  @override
  String get editorPicksEditTitle => 'တည်းဖြတ်ရွေးချယ်ပါ။';

  @override
  String get editorPicksCoverUrlShort => 'ကာဗာ URL';

  @override
  String get editorPicksTagsShortLabel => 'တဂ်များ (ကော်မာ)';

  @override
  String get editorPicksUpdateButton => 'အပ်ဒိတ်လုပ်ပါ။';

  @override
  String get editorPicksSectionTitle => 'အယ်ဒီတာရွေးချယ်မှုများ';

  @override
  String get storyDnaTitle => 'မင်းရဲ့ဇာတ်လမ်း DNA';

  @override
  String get storyDnaSubtitle => 'သင့်ရဲ့စာဖတ်ခြင်းအလေ့အကျင့်';

  @override
  String get writerStories => 'ပုံပြင်များ';

  @override
  String get writerReads => 'ဖတ်တယ်။';

  @override
  String get writerFollowers => 'နောက်လိုက်များ';

  @override
  String get searchInStories => 'ဇာတ်လမ်းများတွင် ရှာဖွေပါ...';

  @override
  String get collaboratorsTab => 'ပူးပေါင်းဆောင်ရွက်သူများ';

  @override
  String get quickActions => 'အမြန်လုပ်ဆောင်မှုများ';

  @override
  String get previewAction => 'စမ်းကြည့်ပါ။';

  @override
  String get finishAction => 'ပြီးအောင်';

  @override
  String get continueAction => 'ဆက်ရန်';

  @override
  String get mapTab => 'မြေပုံ';

  @override
  String get relationsTab => 'ဆက်ဆံရေး';

  @override
  String get detailedAnalysis => 'အသေးစိတ်လေ့လာသုံးသပ်ခြင်း။';

  @override
  String get analyticsSubtitle =>
      'သင့်ဇာတ်လမ်းတင်ဆက်မှုနှင့် ပရိသတ်ကို ရှာဖွေပါ။';

  @override
  String get editMetadata => 'မက်တာဒေတာကို တည်းဖြတ်ပါ။';

  @override
  String get markAsCompleted => 'ပြီးစီးကြောင်း အမှတ်အသားပြုပါ။';

  @override
  String get markAsOngoing => 'လုပ်ဆောင်ဆဲအဖြစ် အမှတ်အသားပြုပါ။';

  @override
  String get dangerZone => 'အန္တရာယ်ဇုန်';

  @override
  String get deleteStoryPermanently => 'ဇာတ်လမ်းကို အပြီးတိုင်ဖျက်ပါ။';

  @override
  String get globalRanking => 'ကမ္ဘာ့အဆင့်သတ်မှတ်ချက်';

  @override
  String get newAudioChapterTitle => 'အသံအပိုင်းအသစ်';

  @override
  String get untitledStory => 'ခေါင်းစဉ်မဲ့';

  @override
  String get anAuthor => 'စာရေးသူတစ်ဦး';

  @override
  String get tapToContinue => 'ဆက်လုပ်ရန် တို့ပါ။';

  @override
  String get deleteDraft => 'Draft ကို ဖျက်ပါ။';

  @override
  String get deleteDraftConfirm =>
      'ဤမူကြမ်းကို အပြီးတိုင်ဖျက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get deleteAction => 'ဖျက်ပါ။';

  @override
  String get analysisTab => 'ခွဲခြမ်းစိတ်ဖြာခြင်း။';

  @override
  String get notEnoughChaptersForAnalysis =>
      'ခွဲခြမ်းစိတ်ဖြာရန် အခန်းများ မလုံလောက်ပါ။';

  @override
  String get engagementScore => 'ထိတွေ့ဆက်ဆံမှုရမှတ်';

  @override
  String get readingConsistency => 'စာဖတ်ခြင်း ညီညွတ်မှု';

  @override
  String get chapterTransitionRate => 'အခန်းကူးပြောင်းမှုနှုန်း (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'စာရင်းသွင်းမှုကို စီမံပါ။';

  @override
  String get mySubscribers => 'ကျွန်ုပ်၏ စာရင်းသွင်းသူများ';

  @override
  String get mySubscribersDesc => 'သင့်စာရင်းသွင်းသူများကို ကြည့်ရှုပါ။';

  @override
  String get appearance => 'အသွင်အပြင်';

  @override
  String get mySubscriptionsTitle => 'ကျွန်ုပ်၏ စာရင်းသွင်းမှုများ';

  @override
  String get webVersionBeta => 'ဝဘ်ဗားရှင်း (ဘီတာ)';

  @override
  String get webServer => 'ဝဘ်ဆာဗာ';

  @override
  String webServerRunning(String url) {
    return 'လည်ပတ်နေသည်- $url';
  }

  @override
  String get webServerDesc =>
      'သင့်ဒက်စ်တော့ဘရောက်ဆာမှ သင့်ဇာတ်လမ်းများကို ရေးပါ။';

  @override
  String get addressCopied => 'လိပ်စာကို ကလစ်ဘုတ်သို့ ကူးယူထားသည်။';

  @override
  String get webVersionTitle => 'Codex ဝဘ်ဗားရှင်း';

  @override
  String get betaLabel => 'ဘီတာ';

  @override
  String get webVersionDesc =>
      'Codex ဝဘ်ဗားရှင်းသည် လက်ရှိတွင် beta တွင်ရှိပြီး တက်ကြွစွာ ဖွံ့ဖြိုးဆဲဖြစ်သည်။ ဤအင်္ဂါရပ်သည် အက်ပ်ကိုအသုံးပြုသည့် စာရေးဆရာများအတွက် သီးသန့်ရရှိနိုင်သည်။';

  @override
  String get whyWebVersion => 'Web Version အဘယ်ကြောင့်နည်း။';

  @override
  String get webFeature1 =>
      'ကြီးမားသောစခရင်ပေါ်တွင် သက်တောင့်သက်သာရေးပါ — သင့်ဇာတ်လမ်းများကို ပိုမိုထိရောက်စွာရေးရန် သင့်ဒက်စ်တော့၏ ကျယ်ပြန့်သောစခရင်နှင့် ကီးဘုတ်အပြည့်အစုံကို အသုံးပြုပါ။';

  @override
  String get webFeature2 =>
      'လက်ငင်းထပ်တူပြုခြင်း — သင့်ဖုန်း သို့မဟုတ် ဝဘ်ပေါ်တွင် သင်ရေးထားသမျှသည် အခြားပလပ်ဖောင်းပေါ်တွင် ချက်ချင်းပေါ်လာသည်။';

  @override
  String get webFeature3 =>
      'ပရော်ဖက်ရှင်နယ် အရေးအသားအတွေ့အကြုံ— ပိုမိုကျယ်ပြန့်သော တည်းဖြတ်မှု၊ အဆင့်မြင့် ကိရိယာဘား နှင့် ဒက်စ်တော့-အံဝင်ခွင်ကျရှိသော အင်တာဖေ့စ်ဖြင့် သင့်စာရေးဆရာအတွေ့အကြုံကို နောက်တစ်ဆင့်သို့ ယူဆောင်သွားပါ။';

  @override
  String get connectionInfo => 'ချိတ်ဆက်မှုအချက်အလက်';

  @override
  String get connectionDesc =>
      'အထက်ဖော်ပြပါလိပ်စာကို သင့်ကွန်ပျူတာ၏ဘရောက်ဆာတွင် ဖွင့်ပါ။ သင့်ဖုန်းနှင့် ကွန်ပျူတာသည် တူညီသော Wi-Fi ကွန်ရက်တွင် ရှိနေရပါမည်။';

  @override
  String get betaWarning =>
      'စမ်းသပ်ဆော့ဖ်ဝဲအတွင်း အချို့သောအင်္ဂါရပ်များကို ကန့်သတ်ထားနိုင်သည်၊ သို့မဟုတ် မမျှော်လင့်ထားသော အမှားအယွင်းများ ဖြစ်ပေါ်နိုင်သည်။ ၎င်းသည် မတူညီသောဘာသာစကား 13 ခုကို ပံ့ပိုးပေးသော်လည်း ဘာသာပြန်ဆိုမှုများ ပျောက်ဆုံးနေနိုင်သည်။ သင့်အကြံပြုချက်သည် ကျွန်ုပ်တို့အတွက် အလွန်တန်ဖိုးရှိပါသည်။';

  @override
  String get okButton => 'အိုကေ';

  @override
  String get themeTitle => 'အပြင်အဆင်';

  @override
  String get themeLight => 'အလင်း';

  @override
  String get themeDark => 'အမှောင်';

  @override
  String get themeSystem => 'စနစ်';

  @override
  String get chooseTheme => 'အပြင်အဆင်ကို ရွေးပါ။';

  @override
  String get followDeviceSetting => 'စက်ပစ္စည်းဆက်တင်ကို လိုက်နာပါ။';

  @override
  String get brightTheme => 'တောက်ပသော အပြင်အဆင်';

  @override
  String get darkThemeDesc => 'အမှောင် အပြင်အဆင်';

  @override
  String get wrappedTotalReadTime => 'စုစုပေါင်းဖတ်ချိန်';

  @override
  String get wrappedReadHoursDesc =>
      'နာရီများသည် ဇာတ်လမ်းများအဖြစ်သို့ ပြောင်းလဲသွားသည်။';

  @override
  String get wrappedWordMarathon => 'စကားလုံးမာရသွန်';

  @override
  String get wrappedAuthorSoul => 'စာရေးသူ Soul';

  @override
  String get wrappedWordsWrittenDesc => 'ရေးထားသောစကားလုံးများ';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'ထိပ်တန်း $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Codex စာဖတ်သူများအကြား';

  @override
  String wrappedStreakDays(int days) {
    return '$days ရက်';
  }

  @override
  String get wrappedStreakDesc => 'ရှေ့ဆင့်နောက်ဆင့် ရေးသားခဲ့သည် — အံ့သြဖွယ်။';

  @override
  String get wrappedKeepExploring => 'ဆက်လေ့လာပါ။';

  @override
  String get challengeYearlyBooksDesc => 'ဒီနှစ်မှာ ဇာတ်လမ်းဘယ်နှစ်ပုဒ်ဖတ်မလဲ။';

  @override
  String get challengeMonthlyGenres => 'အမျိုးအစား Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'ဤလတွင် အမျိုးအစားအမျိုးမျိုးဖြင့် ဇာတ်လမ်းများကို ဖတ်ပါ။';

  @override
  String get challengeNewAuthorsDesc =>
      'ယခုနှစ်တွင် စာရေးဆရာအသစ်များကို ရှာဖွေပါ။';

  @override
  String get challengeReadingHours => 'မာရသွန်စာဖတ်ခြင်း။';

  @override
  String get challengeReadingHoursDesc => 'ဒီနှစ်မှာ ဘယ်နှစ်နာရီဖတ်မလဲ။';

  @override
  String get challengeChaptersRead => 'Chapter Hunter';

  @override
  String get challengeChaptersReadDesc => 'ဒီနှစ်မှာ အခန်းဘယ်နှစ်ခန်းပြီးမလဲ။';

  @override
  String get challengeTypeTitle1 => 'နှစ်အလိုက် စာဖတ်ခြင်းပန်းတိုင်';

  @override
  String get challengeTypeTitle2 => 'အမျိုးအစား Explorer';

  @override
  String get challengeTypeTitle3 => 'စာရေးသူ ရှာဖွေတွေ့ရှိမှုအသစ်';

  @override
  String get challengeTypeTitle4 => 'မာရသွန်စာဖတ်ခြင်း။';

  @override
  String get challengeTypeTitle5 => 'Chapter Hunter';

  @override
  String get challengeTypeDesc1 => 'ပုံပြင်များဖတ်ပါ။';

  @override
  String get challengeTypeDesc2 => 'မတူညီသောအမျိုးအစားများကိုရှာဖွေပါ။';

  @override
  String get challengeTypeDesc3 => 'စာရေးဆရာအသစ်များကိုရှာဖွေပါ။';

  @override
  String get challengeTypeDesc4 => 'နာရီဖတ်ပါ။';

  @override
  String get challengeTypeDesc5 => 'အခန်းများကို အပြီးသတ်ပါ။';

  @override
  String get bookClubNotStarted => 'မစတင်သေးပါ။';

  @override
  String get bookClubDefaultName => 'စာအုပ်ကလပ်';

  @override
  String get bookClubWeek1 => 'ရက်သတ္တပတ် ၁';

  @override
  String get challengeDefault => 'စိန်ခေါ်မှု';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'စာရိုက်နေသည်...';

  @override
  String get startChatConversation =>
      'စကားဝိုင်းကို စတင်ရန် ပထမဆုံး မက်ဆေ့ချ် ပို့ပါ။';

  @override
  String get chatBubblePost => 'ပို့စ်';

  @override
  String get chatBubblePostNotFound => 'ပို့စ်မတွေ့ပါ။';

  @override
  String get chatBubbleAnonymous => 'အမည်မသိ';

  @override
  String get chatBubbleStory => 'ဇာတ်လမ်း';

  @override
  String get chatBubbleRead => 'ဖတ်ပါ။';

  @override
  String get errorLoadingContent =>
      'အကြောင်းအရာကို တင်ရာတွင် အမှားအယွင်းရှိသည်။';

  @override
  String get newLikeTitle => 'လိုက်ခ်အသစ်။';

  @override
  String chapterWithNumber(int number) {
    return 'အခန်း $number';
  }

  @override
  String get nextChapter => 'နောက်အခန်း';

  @override
  String get prevChapter => 'ယခင်အခန်း';

  @override
  String get shareSelectedText => 'ရွေးချယ်ထားသော စာသားကို မျှဝေပါ။';

  @override
  String get selectTextFirst => 'စာသားကို အရင်ရွေးပါ။';

  @override
  String get shareAsDiscussionDescription =>
      'ဆွေးနွေးမှုများတွင် ပို့စ်တစ်ခုအနေဖြင့် မျှဝေပါ။';

  @override
  String get shareStoryToFriendDescription =>
      'ဇာတ်လမ်းကို သတင်းစကားအဖြစ် ပေးပို့ပါ။';

  @override
  String get selectTextToShare => 'မျှဝေရန် စာသားကို ရွေးပါ။';

  @override
  String get autoArrange => 'အလိုအလျောက် စီစဉ်ပေးခြင်း';

  @override
  String get factionPowerInfluence => 'ပါဝါနှင့် သြဇာတန်ဖိုးများ';

  @override
  String get factionPower => 'ပါဝါ';

  @override
  String get factionInfluence => 'လွှမ်းမိုးမှု';

  @override
  String get factionLeader => 'ဂိုဏ်းခွဲခေါင်းဆောင်';

  @override
  String get factionLeaderRole => 'ခေါင်းဆောင်';

  @override
  String get factionNoLeaderSelected => 'ဘယ်ခေါင်းဆောင်မှ မရွေးချယ်ဘူး။';

  @override
  String get factionNoLeader => 'ခေါင်းဆောင်မရှိ။';

  @override
  String get factionNoMembers => 'ဒီအဖွဲ့မှာ အဖွဲ့ဝင်တွေ မရှိသေးဘူး။';

  @override
  String factionPowerPercent(String value) {
    return 'အဖွဲ့ခွဲပါဝါ- $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'လွှမ်းမိုးမှု- $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'ခေါင်းဆောင်- $name';
  }

  @override
  String get factionPowerLabel => 'ပါဝါ';

  @override
  String get factionInfluenceLabel => 'လွှမ်းမိုးမှု';

  @override
  String get timelineDateLabel => 'နေ့စွဲ/အချိန်';

  @override
  String get mapLoadError => 'မြေပုံကို တင်၍မရပါ (CORS / Network)';

  @override
  String get mapCartographyPanel => 'ပုံတူပန်းချီ အကန့်';

  @override
  String get mapAllLocations => 'နေရာအားလုံး';

  @override
  String get mapNoLocationsFound => 'တည်နေရာမတွေ့ပါ။';

  @override
  String get mapPinLocationType => 'တည်နေရာအမျိုးအစား';

  @override
  String get mapPinDefault => 'စံအမှတ်';

  @override
  String get mapPinCastle => 'ရဲတိုက် / အမာခံ';

  @override
  String get mapPinCity => 'မြို့/အခြေချ';

  @override
  String get mapPinForest => 'သစ်တော/ဒေသ';

  @override
  String get mapPinDungeon => 'Dungeon / Cellar';

  @override
  String get mapPinTemple => 'ဘုရားကျောင်း / မြင့်မြတ်သောနယ်မြေ';

  @override
  String get relationTreeView => 'ဆွေစဉ်မျိုးဆက်';

  @override
  String get relationNetworkView => 'ဆက်ဆံရေးကွန်ရက်';

  @override
  String generationLevel(int level) {
    return 'မျိုးဆက် $level';
  }

  @override
  String get spouse => 'အိမ်ထောင်ဖက်';

  @override
  String get siblings => 'မွေးချင်းများ';

  @override
  String get descendants => 'သားစဉ်မြေးဆက်';

  @override
  String get ancestors => 'ဘိုးဘေးဘီဘင်များ';

  @override
  String get familyTreeTab => 'ဆွေစဉ်မျိုးဆက်';

  @override
  String get moreFamilyTrees => 'ပို';

  @override
  String get createFamilyTree => 'Family Tree ဖန်တီးပါ။';

  @override
  String get familyTreeName => 'မိသားစုအမည်';

  @override
  String get familyTreeNameHint => 'ဥပမာ Crawley မိသားစု';

  @override
  String get addFamilyMember => 'အဖွဲ့ဝင်ထည့်ပါ။';

  @override
  String get editFamilyMember => 'အဖွဲ့ဝင်ကို တည်းဖြတ်ပါ။';

  @override
  String get memberName => 'နာမည်';

  @override
  String get memberNameHint => 'လူ၏အမည်ကိုထည့်ပါ။';

  @override
  String get relatedTo => 'ဆက်စပ်ရန်';

  @override
  String get relationLabelTitle => 'ဆက်ဆံရေး';

  @override
  String get relationLabelHint => 'ဥပမာ သား၊ သမီး၊ အိမ်ထောင်ဖက်၊ မြေး...';

  @override
  String get familyFounder => 'မိသားစုတည်ထောင်သူ';

  @override
  String get noFamilyTreesYet => 'မိသားစုသစ်ပင်များ မဖန်တီးရသေးပါ။';

  @override
  String get noMembersYet =>
      'ဤသစ်ပင်တွင် အဖွဲ့ဝင်များ မရှိသေးပါ။\nတည်ထောင်သူကို ထည့်ခြင်းဖြင့် စတင်ပါ။';

  @override
  String get deleteFamilyTree => 'Family Tree ကို ဖျက်ပါ။';

  @override
  String get deleteMember => 'အဖွဲ့ဝင်ကိုဖျက်ပါ။';

  @override
  String get familyTreeDeleteConfirm =>
      'ဤမိသားစုသစ်ပင်နှင့် ၎င်း၏အဖွဲ့ဝင်အားလုံးကို ဖျက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get memberDeleteConfirm => 'ဤအဖွဲ့ဝင်ကို ဖျက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get familyTreeCreated => 'မိသားစုသစ်ပင်ကို ဖန်တီးခဲ့သည်။';

  @override
  String get selectNone => 'အဘယ်သူမျှမ (အမြစ်ဘိုးဘေး)';

  @override
  String get founderLabel => 'တည်ထောင်သူ';

  @override
  String get swipeUpDiscover => 'ရှာဖွေတွေ့ရှိရန် အပေါ်သို့ ပွတ်ဆွဲပါ။';

  @override
  String get postSaved => 'ပို့စ်ကို သိမ်းဆည်းပြီးပါပြီ။';

  @override
  String get postUnsaved => 'သိမ်းဆည်းထားသော ပို့စ်မှ ဖယ်ရှားခဲ့သည်။';

  @override
  String dailySwipesRemaining(int count) {
    return 'ဘယ်ဘက်သို့ နေ့စဉ် ပွတ်ဆွဲပါ- $count';
  }

  @override
  String get matchEveryone => 'လူတိုင်း';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'မျှဝေထားသော စိတ်ဝင်စားမှု- $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'စိတ်ကူးယဉ်အရသာ ✍️ မျှဝေခဲ့သည်။';

  @override
  String get authorCompatibility => 'စာရေးသူနှင့် လိုက်ဖက်မှု ✨';

  @override
  String get itsAMatch => 'ပွဲစဉ်တစ်ခုပါ။ 🎉';

  @override
  String get icebreakerPrompt =>
      'ရေခဲခွဲသမား- သူတို့ကို မေးကြည့်ပါ-\n\"စာရေးတဲ့အခါ ဘယ်အရာက မင်းကို စိတ်အချရဆုံးလဲ။\" ✍️';

  @override
  String get addBook => 'စာအုပ်ထည့်ပါ။';

  @override
  String get matchProfilePreviewReason => 'ပရိုဖိုင် အစမ်းကြည့်ခြင်း ✨';

  @override
  String get profileDefaultName => 'နာမည်';

  @override
  String get genrePsychology => 'စိတ်ပညာ';

  @override
  String get genrePersonalGrowth => 'ကိုယ်ပိုင်တိုးတက်မှု';

  @override
  String get focusModeTitle => 'အာရုံစိုက်မုဒ် ( Pomodoro )';

  @override
  String get focusModeTooltip => 'အာရုံစိုက်မုဒ် ( Pomodoro )';

  @override
  String get focusModeDescription =>
      'စာဖတ်ချိန်ကို သတ်မှတ်ပြီး အာရုံစိုက်ထားပါ။ အချိန်ပြည့်သောအခါ သင်သည် 25 XP ကိုရရှိမည်ဖြစ်သည်။';

  @override
  String get focusModeComplete =>
      'သင်သည် Focus Mode ကို အောင်မြင်စွာ ပြီးမြောက်သွားပါပြီ။ သင်သည် 25 XP ကို ​​ရရှိခဲ့သည်။';

  @override
  String get focusModeCongrats => 'ဂုဏ်ယူပါသည်။';

  @override
  String get focusModeClose => 'ပိတ်လိုက်';

  @override
  String get focusModePause => 'ခဏရပ်ပါ။';

  @override
  String get focusModeResume => 'ကိုယ်ရေးရာဇဝင်';

  @override
  String get focusModeStop => 'ရပ်လိုက်ပါ။';

  @override
  String get focusModeTestLabel => '10 စက္ကန့် (စမ်းသပ်မုဒ်)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes မင်း';
  }

  @override
  String get messagesTab => 'စာတို';

  @override
  String get newDiscussion => 'ဆွေးနွေးချက်အသစ်';

  @override
  String get filters => 'စစ်ထုတ်မှုများ';

  @override
  String get allPosts => 'ပို့စ်အားလုံး';

  @override
  String get popularTopics => 'လူကြိုက်များသော အကြောင်းအရာများ';

  @override
  String get myPosts => 'ကျွန်ုပ်၏ ပို့စ်များ';

  @override
  String get communityFeed => 'Community Feed';

  @override
  String get searchDiscussionsHint => 'ဆွေးနွေးမှုများကို ရှာဖွေပါ...';

  @override
  String get popupAnnouncements => 'ပေါ်လာသော ကြေငြာချက်များ';

  @override
  String get popupAnnouncementsDesc =>
      'အက်ပ်နှင့် ဝဘ်စတင်ခြင်းတွင် အသုံးပြုသူများပြသသည့် စိတ်ကြိုက်ကြေငြာ ပေါ့ပ်အပ်များကို စီမံပါ။';

  @override
  String get newPopupAnnouncement => 'ပေါ့ပ်အပ် ကြေငြာချက်အသစ်';

  @override
  String get editPopupAnnouncement => 'ကြေငြာချက်ကို တည်းဖြတ်ပါ။';

  @override
  String get popupTitle => 'ကြေငြာချက်ခေါင်းစဉ်';

  @override
  String get popupMessage => 'ကြေငြာစာ';

  @override
  String get popupImageUrl => 'နဖူးစည်းပုံ URL (ချန်လှပ်ထားနိုင်သည်)';

  @override
  String get popupButtonText => 'ခလုတ်စာသား';

  @override
  String get popupActionUrl => 'လုပ်ဆောင်ချက်လင့်ခ် (URL - ရွေးချယ်နိုင်သည်)';

  @override
  String get popupActiveDays => 'ပြသမှုကြာချိန်';

  @override
  String get popupPlatform => 'ပစ်မှတ်ပလပ်ဖောင်း';

  @override
  String get popupAllPlatforms => 'ပလပ်ဖောင်းအားလုံး';

  @override
  String get popupOnlyMobile => 'မိုဘိုင်းလ်သာ';

  @override
  String get popupOnlyWeb => 'Web များသာဖြစ်သည်။';

  @override
  String get popupPublishNow => 'ယခုထုတ်ဝေပါ။';

  @override
  String get popupAutoTranslateAll => 'ဘာသာစကားအားလုံးသို့ ဘာသာပြန်ပါ။';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ ဘာသာစကား 13 မျိုးသို့ အောင်မြင်စွာ အလိုအလျောက် ဘာသာပြန်ပါသည်။ ပြန်လည်သုံးသပ်ရန် တက်ဘ်များကို စစ်ဆေးပါ။';

  @override
  String get popupPreview => 'စမ်းကြည့်ပါ။';

  @override
  String get popupPreviewMode => 'အစမ်းကြည့်မုဒ် (စီမံခန့်ခွဲသူ စမ်းသပ်မှု)';

  @override
  String get popupStatistics => 'စာရင်းအင်းများ';

  @override
  String get popupViews => 'ရှုခင်းများ';

  @override
  String get popupClicks => 'နှိပ်ပါ။';

  @override
  String get popupCtr => 'ကလစ်နှိပ်ခြင်းနှုန်း (CTR)';

  @override
  String get popupRemainingDays => 'လက်ကျန်ကြာချိန်';

  @override
  String get popupUnlimited => 'အကန့်အသတ်မရှိ / Indefinite';

  @override
  String get popupResetStats => 'စာရင်းအင်းများကို ပြန်လည်သတ်မှတ်ပါ။';

  @override
  String get popupDeleteConfirm => 'ဤကြေငြာချက်ကို ဖျက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get popupResetStatsConfirm =>
      'စာရင်းအင်းကောင်တာများကို ပြန်လည်သတ်မှတ်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get popupNoAnnouncements => 'ပေါ့ပ်အပ် ကြေညာချက်များ မထည့်ရသေးပါ။';

  @override
  String get popupInspectNow => 'ယခုစစ်ဆေးပါ။';

  @override
  String get subscriptionMobileOnlyNotice =>
      'စာရေးဆရာထံ စာရင်းသွင်းပြီး ပရီမီယံအကြောင်းအရာကို ဝင်ရောက်ကြည့်ရှုရန်၊ Codex မိုဘိုင်းအက်ပ်ကို အသုံးပြုပါ။';

  @override
  String get subscriptionRequiredNotice =>
      'စာရင်းသွင်းခြင်း လျှောက်လွှာကို အတည်ပြုခြင်း သို့မဟုတ် အသက်ဝင်ခြင်း မရှိပါ။';

  @override
  String get directMessages => 'တိုက်ရိုက်မက်ဆေ့ခ်ျများ';

  @override
  String get selectChatToStart =>
      'ချတ်စတင်ရန် စာရင်းမှ စကားဝိုင်းတစ်ခုကို ရွေးပါ။';

  @override
  String get searchChats => 'ချတ်များ သို့မဟုတ် အသုံးပြုသူများကို ရှာဖွေပါ...';

  @override
  String get typeYourMessage => 'မက်ဆေ့ခ်ျရိုက်ပါ...';

  @override
  String get onlineNow => 'အွန်လိုင်း';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'စနစ်၊ အကြောင်းအရာနှင့် အသုံးပြုသူစီမံခန့်ခွဲမှုစင်တာကို ပြီးပြည့်စုံအောင် လုပ်ဆောင်ပါ။';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'ဇာတ်လမ်းကိုဖျက်ပါ။';

  @override
  String get kullanicilarinCihazDilineGore =>
      '၎င်းသည် သုံးစွဲသူများ၏ စက်ဘာသာစကားအရ အီမိုဂျီပန်းပွင့်သတိပေးချက်များကို ပေးပို့သည်။';

  @override
  String get profilBasariylaTamamlandi =>
      'ပရိုဖိုင်ကို အောင်မြင်စွာ ပြီးမြောက်ပါပြီ။';

  @override
  String get yetkisizErisim => '⛔ ခွင့်ပြုချက်မရှိဘဲ ဝင်ရောက်ခွင့်';

  @override
  String get yeniHikayeBaslat => 'ဇာတ်လမ်းသစ် စတင်ပါ။';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'သင့်ပရိုဖိုင်၏ထိပ်တွင် ပေါ်လာမည့် ကြီးမားသောပုံ။ အကြံပြုထားသည်- 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ အသုံးပြုသူရေတွက်ရန် အကြောင်းကြားချက် ပေးပို့ခဲ့သည်။';

  @override
  String get buHikayeYetiskinIcerik =>
      'ဤဇာတ်လမ်းတွင် အရွယ်ရောက်ပြီးသူ အကြောင်းအရာများ ပါဝင်သည်။';

  @override
  String get gider => 'အသုံးစရိတ်';

  @override
  String get dugumKaydedildi => 'node ကို သိမ်းထားသည်။';

  @override
  String get str1Bolum => 'အပိုင်း ၁ ပိုင်း';

  @override
  String get yeniBolumYaz => 'အခန်းသစ်တစ်ခုရေးပါ။';

  @override
  String get hikayeYayinlansinMi => 'ဇာတ်လမ်းကို ထုတ်ဝေမလား။';

  @override
  String get kanalBulunamadi => 'ချန်နယ်ကို ရှာမတွေ့ပါ။';

  @override
  String get str7Gun1Hafta => '7 ရက် (1 ပတ်)';

  @override
  String get hataNexterror => 'အမှား- next.error';

  @override
  String get paraKazanmaSatinAlma => 'ငွေရှာခြင်း၊ ဝယ်ယူခြင်းနှင့်တာဝန်များ';

  @override
  String get istatistiklerSifirlandi =>
      'စာရင်းအင်းများကို ပြန်လည်သတ်မှတ်ထားပါသည်။';

  @override
  String get henuzYorumYoknilkYorumu =>
      'မှတ်ချက်များ မရှိသေးပါ။\\nမှတ်ချက်ပေးရန် ဦးစွာဆောင်ရွက်ပါ။';

  @override
  String get ellerSerbestAkilliKaydirma => 'Hands-Free Smart Scrolling';

  @override
  String get bolumBasligiYazin => 'အပိုင်းခေါင်းစဉ်တစ်ခုရေးပါ...';

  @override
  String get hikayeyiSil1 => 'ဇာတ်လမ်းကို ဖျက်ပါ။';

  @override
  String get bosBolumEkle => 'Empty Section ကိုထည့်ပါ။';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'သင့်ကိုယ်ပိုင်ဇာတ်လမ်းသို့ လက်ဆောင်များ ပေးပို့၍မရပါ။';

  @override
  String get ortalamaOkumaSuresi => 'ပျမ်းမျှ စာဖတ်ချိန်';

  @override
  String get kapakFotografiGuncellendi =>
      'မျက်နှာဖုံးဓာတ်ပုံကို အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get buHikayeIcinHediye =>
      'လက်ဆောင်ပေးပို့ခြင်းအင်္ဂါရပ်သည် ဤဇာတ်လမ်းအတွက် အသက်မဝင်ပါ။';

  @override
  String get henuzTartismaBulunmuyor => 'ဆွေးနွေးတာတွေတော့ မရှိသေးပါဘူး။';

  @override
  String get girisYapmalisiniz => 'သင်ဝင်ရောက်ရပါမည်။';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'မှော်ဆရာသည် သင်၏စွန့်စားခန်းကို ပြင်ဆင်ထားသည်။';

  @override
  String get magazaUrunIdSku => 'စတိုးထုတ်ကုန် ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'အသုံးပြုသူများအားလုံးကို အသိပေးချက် ပေးပို့ပါ။';

  @override
  String get bolumleriYonet => 'အပိုင်းများကို စီမံပါ။';

  @override
  String get girisYapmanizGerekiyor => 'သင်ဝင်ရောက်ရန်လိုအပ်သည်။';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'သင် node များကိုထည့်သည့်အခါ၊ လမ်းပြမြေပုံကို အလိုအလျောက်ဖန်တီးပေးမည်ဖြစ်သည်။';

  @override
  String get islemYapiliyor => 'ငွေပေးငွေယူ ဆောင်ရွက်ဆဲ...';

  @override
  String get ulkeDagilimi => '🌍 နိုင်ငံဖြန့်ဝေမှု';

  @override
  String get tarihformatdatedata => 'DATE- _format ရက်စွဲ(ဒေတာ[';

  @override
  String get metinKopyalandi => 'စာသားကို ကူးယူထားသည်။';

  @override
  String get secenekI1Orn => 'ရွေးချယ်စရာ i + 1 (ဥပမာ- ဘယ်ဘက်သို့ ရွှေ့ပါ)';

  @override
  String get profilFotografi => 'ပရိုဖိုင်ဓာတ်ပုံ';

  @override
  String get sonGuncellenen => 'နောက်ဆုံးအပ်ဒိတ်';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'အသံဖိုင်ကို အောင်မြင်စွာ အပ်လုဒ်တင်ပြီးပါပြီ။';

  @override
  String get buyut => 'ချဲ့ပါ။';

  @override
  String get hikayeBasariylaSilindi =>
      'ဇာတ်လမ်းကို အောင်မြင်စွာ ဖျက်လိုက်ပါပြီ။';

  @override
  String get henuzKullaniciDilVerisi => 'အသုံးပြုသူ ဘာသာစကားဒေတာ မရှိသေးပါ။';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => 'ရက် 30 (1 လ)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'ကျေးဇူးပြု၍ ချန်နယ်ပုံတစ်ပုံကို ရွေးပါ။';

  @override
  String get coinMiktari => 'အကြွေစေ့ပမာဏ';

  @override
  String get siralamayiGuncelle => 'အဆင့်မြှင့်တင်ခြင်း။';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex။ မူပိုင်ခွင့်များ။';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'သင်၏မဲကို အောင်မြင်စွာ စာရင်းသွင်းပြီးပါပြီ။ ဇာတ်လမ်း၏ ကံကြမ္မာကို အဆုံးအဖြတ်ပေးနေသည်။';

  @override
  String get gelir => 'ဝင်ငွေ';

  @override
  String get birMesajYazinGondermek =>
      'မက်ဆေ့ချ်ကို ရိုက်ထည့်ပါ... (ပို့ရန် ရိုက်ထည့်ပါ၊ လိုင်းအသစ်အတွက် Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'သင့်အကောင့်လုံခြုံရေးနှင့် အသုံးပြုသူစိတ်ကြိုက်ရွေးချယ်မှုများကို စီမံပါ။';

  @override
  String get profilFotografiGuncellendi =>
      'ပရိုဖိုင်ဓာတ်ပုံကို အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get profiliGor => 'Profile ကို ကြည့်ပါ။';

  @override
  String get gelismisOzellikler => 'အဆင့်မြင့်အင်္ဂါရပ်များ';

  @override
  String get sekmeBulunamadi => 'တက်ဘ်ကို ရှာမတွေ့ပါ။';

  @override
  String get appleGirisHatasiE => 'Apple Login အမှား- e';

  @override
  String get profiliGoruntule => 'ပရိုဖိုင်ကိုကြည့်ရှုပါ။';

  @override
  String get detayIcinTikla => 'အသေးစိတ်ကို နှိပ်ပါ။';

  @override
  String get yapayZekaOzellikleriniTum =>
      'အသုံးပြုသူအားလုံးအတွက် AI ဝန်ဆောင်မှုများကို အဖွင့်/အပိတ် ပြုလုပ်ပါ။';

  @override
  String get str1BuradanBasla => '1. ဤနေရာတွင် စတင်ပါ။';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'သင့်အကောင့်မှ ထွက်လိုသည်မှာ သေချာပါသလား။';

  @override
  String get ornekAlintiEkle => '🎲 နမူနာကိုးကားထည့်ပါ။';

  @override
  String get str3Gun => '၃ ရက်';

  @override
  String get hikayeDallanmaHaritasi => 'ဇာတ်လမ်းအကိုင်းအခက်မြေပုံ';

  @override
  String get enCokOkunan10 => 'ထိပ်တန်း 10 ဖတ်အများဆုံးပုံပြင်';

  @override
  String get yazarVeyaKullaniciAra =>
      'စာရေးသူ သို့မဟုတ် အသုံးပြုသူကို ရှာပါ...';

  @override
  String get buyuMaceraOkulVe =>
      'မှော်ပညာ၊ စွန့်စားမှု၊ ကျောင်းနှင့် နှစ်မြှုပ်စကြာဝဠာများ';

  @override
  String get ornCodex32Buyuk => 'ဥပမာ- Codex 3.2 အဓိက အပ်ဒိတ်။';

  @override
  String get yeniBolumOlusturVe => 'Partition အသစ်ကိုဖန်တီးပြီး Mount လုပ်ပါ။';

  @override
  String get otomatikTaslakOlusturur =>
      'မူကြမ်းများကို အလိုအလျောက် ဖန်တီးပေးသည်။';

  @override
  String get yorumunuzuYazin => 'မင်းရဲ့မှတ်ချက်ရေးပါ...';

  @override
  String get lutfenBirHikayeSecin => 'ကျေးဇူးပြု၍ ဇာတ်လမ်းကို ရွေးပါ။';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'အခပေးဇာတ်လမ်းအဖြစ် ထုတ်ဝေပါ။';

  @override
  String get degistir => 'ပြောင်းလဲပါ။';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ ဘာသာစကားများဖြင့် အသုံးပြုသူရေတွက်ရန် အကြောင်းကြားချက်ပေးပို့ခြင်း[ရွေးချယ်ထားသောဘာသာစကား]။';

  @override
  String get oynatilacakDosyaBulunamadi => 'ဖွင့်ရန်ဖိုင်များမတွေ့ပါ။';

  @override
  String get yoneticiPaneliniAc => 'Admin Panel ကိုဖွင့်ပါ။';

  @override
  String get siralama => 'စီစဉ်ပေးခြင်း';

  @override
  String get henuzMesajinizYok => 'သင့်တွင် မက်ဆေ့ချ်များ မရှိသေးပါ။';

  @override
  String get str10801620Onerilir => '1080×1620 အကြံပြုထားသည်။';

  @override
  String get okumaHizi => 'စာဖတ်ခြင်းအရှိန်';

  @override
  String get lutfenEnAzBir =>
      'ကျေးဇူးပြု၍ ခေါင်းစဉ်နှင့် ကြေငြာစာသားကို အနည်းဆုံးဘာသာစကားတစ်ခုဖြင့် ဖြည့်ပါ။';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'ရည်ညွှန်းလင့်ခ် (URL - ဘာသာစကားအားလုံးအတွက် အသုံးများ)';

  @override
  String get str14Gun2Hafta => '၁၄ ရက် (၂ ပတ်)';

  @override
  String get str10Bolum => 'အပိုင်း ၁၀ ပိုင်း';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'ကျား၊မ အချက်အလက် မရှိသေးပါ။';

  @override
  String get platformKurallariKullanimKosullari =>
      'ပလပ်ဖောင်းစည်းမျဉ်းများ၊ အသုံးပြုမှုစည်းမျဉ်းများနှင့် ကိုယ်ရေးကိုယ်တာမူဝါဒများ။';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'သင့်ဇာတ်လမ်းများနှင့် မှတ်ချက်များတွင် ပေါ်လာမည့် စက်ဝိုင်းကိုယ်ပွား။';

  @override
  String get sehirDagilimi => '🏙️ မြို့တွင်းဖြန့်ဝေခြင်း။';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'သုံးစွဲသူအားလုံးထံ အကြောင်းကြားချက် ပေးပို့သည်။';

  @override
  String get tumHayaletVerileriSiler =>
      'တစ္ဆေဒေတာအားလုံးကို ဖျက်ပြီး ကောင်တာများကို တကယ့်ဒေတာသို့ ထပ်တူပြုပါသည်။';

  @override
  String get altin => 'ရွှေ';

  @override
  String get enCokBegenilen => 'လူကြိုက်အများဆုံး';

  @override
  String get magazaUrunId => 'ထုတ်ကုန် ID ကို သိမ်းဆည်းပါ။';

  @override
  String get enFazla2Secenek => 'အများဆုံး ရွေးချယ်စရာ 2 ခု';

  @override
  String get kisaBirAltNot =>
      'အောက်ခြေမှတ်စု သို့မဟုတ် အကြောင်းအရာအကျဉ်းကို သင်ထည့်နိုင်သည်။';

  @override
  String get kapakResmiSec => 'Cover Image ကို ရွေးပါ။';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'အသုံးပြုသူများအား ပြသမည့် ကြေငြာချက်စာသား...';

  @override
  String get buBolumuSilmekIstediginize =>
      'ဤကဏ္ဍကို ဖျက်လိုသည်မှာ သေချာပါသလား။ ဤလုပ်ဆောင်ချက်ကို ပြန်ပြင်၍မရပါ။';

  @override
  String get nasilYapilir => 'ဘယ်လိုလုပ်မလဲ?';

  @override
  String get dileOzelBildirim => 'ဘာသာစကား အထူးသတိပေးချက်';

  @override
  String get fotografYuklenemediE => 'ဓာတ်ပုံကို တင်ရန် မအောင်မြင်ပါ- e';

  @override
  String get yeniBolumOlusturulduVe =>
      'ကဏ္ဍအသစ်ကို ဖန်တီးပြီး လင့်ခ်ချိတ်ထားသည်- placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'ချန်နယ်သို့ မက်ဆေ့ချ်များ မပို့ရသေးပါ။';

  @override
  String get ozelBirArkaPlan =>
      'စိတ်ကြိုက် နောက်ခံဓာတ်ပုံကို အပ်လုဒ်လုပ်ပါ သို့မဟုတ် အရောင်အဆင့်များကို စိတ်ကြိုက်ပြင်ဆင်ပါ။';

  @override
  String get yeniDuyuru => 'ကြေငြာချက်အသစ်';

  @override
  String get str90Gun3Ay => 'ရက် 90 (3 လ)';

  @override
  String get duyuruSilindi => 'ကြေညာချက်ကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get hataSnapshoterror => 'အမှား- snapshot.error';

  @override
  String get yorumGonderilemedi => 'မှတ်ချက်မပို့နိုင်ခဲ့ပါ။';

  @override
  String get duyuruyuSil => 'ကြေငြာချက်ကို ဖျက်ပါ။';

  @override
  String get buHikayeyeIlkYorumu =>
      'ဤဇာတ်လမ်းအတွက် ပထမဆုံးမှတ်ချက်ပေးသူဖြစ်ပါ။';

  @override
  String get ilkBolumuYaz => 'ပထမအခန်းကိုရေးပါ။';

  @override
  String get gelismisDuzenleyici => 'အဆင့်မြင့် တည်းဖြတ်သူ';

  @override
  String get bildirimIcerigi => 'အသိပေးချက် အကြောင်းအရာ';

  @override
  String get bolumBasligi => 'ကဏ္ဍခေါင်းစဉ်...';

  @override
  String get buHikayeninTelifHaklari =>
      'ဒီဇာတ်လမ်းရဲ့ မူပိုင်ခွင့်ကို ကျွန်တော်ပိုင်တယ်။';

  @override
  String get coinMiktari1 => 'ဒင်္ဂါးပြားပမာဏ';

  @override
  String get sesEslemeleriKaydedildi =>
      'အသံကိုက်ညီမှုများကို မှတ်တမ်းတင်ထားသည်။';

  @override
  String get str3YazarNotuAciklama =>
      '3. စာရေးသူ၏ မှတ်စု/ဖော်ပြချက် (ရွေးချယ်နိုင်သည်)';

  @override
  String get kirpBaslangic => 'စတင်ချုံ့ပါ။';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'သင့်လက်ရာများမှ ငွေရှာပါ၊ သင့်စာရေးဆရာအဆင့်အတန်းကို မြှင့်တင်ကာ ပွဲများတွင် ပါဝင်ပါ။';

  @override
  String get enCokOkunan => 'အများဆုံးဖတ်သည်။';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ ဘာသာစကားပေါင်းစုံ ပေါ့ပ်အပ်ကြေညာချက်ကို အောင်မြင်စွာ လွှင့်တင်လိုက်ပါ။';

  @override
  String get sesliOkumaTts => 'ကျယ်လောင်စွာဖတ်ပါ (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'အစမ်းကြည့်ရှုခြင်း (စမ်းသပ်မှု)';

  @override
  String get ceviriHatasiE => 'ဘာသာပြန်အမှား- e';

  @override
  String get hataE => 'အမှား- အီး';

  @override
  String get sesDosyasiSecilirkenHata =>
      'အသံဖိုင်ကို ရွေးချယ်ရာတွင် အမှားအယွင်းရှိသည်- e';

  @override
  String get konumAlinamadiE => 'တည်နေရာရယူရန် မအောင်မြင်ပါ- e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'ပြုပြင်မှုများသည် sequence data ကိုသိမ်းဆည်းသည်။';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ အသုံးပြုသူအားလုံးကို အောင်မြင်စွာ ပို့ဆောင်ပေးပါသည်။';

  @override
  String get anaSayfayaDon => 'ပင်မစာမျက်နှာသို့ ပြန်သွားရန်';

  @override
  String get yeniSohbetBaslat => 'Chat အသစ်ကို စတင်ပါ။';

  @override
  String get satis => 'အရောင်း';

  @override
  String get vazgec => 'မလုပ်တော့';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'စာဖတ်သူများ၏အာရုံကို ဖမ်းစားနိုင်စေမည့် အမိုက်စားဝါကျ သို့မဟုတ် ကိုးကားချက်တစ်ခု ရေးပါ။';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'ကြော်ငြာမပါသော အတွေ့အကြုံ၊ သီးသန့်အပိုင်းများနှင့် အခြားအရာများအတွက် အဆင့်မြှင့်ပါ။';

  @override
  String get koleksiyonAdi => 'စုစည်းမှုအမည်...';

  @override
  String get yeniYorum => 'မှတ်ချက်အသစ်';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'သင့်ဇာတ်လမ်းကို စာဖတ်သူများ မြင်နိုင်ပါမည်။ ဆက်လုပ်လိုပါသလား။';

  @override
  String get kucult => 'လျှော့ချပါ။';

  @override
  String get sistemOnarildiResult => '✅ စနစ်ပြုပြင်ခြင်း- ရလဒ်[';

  @override
  String get topluSistemMesaji => 'အစုလိုက်စနစ် မက်ဆေ့ချ်';

  @override
  String get str365Gun1Yil => '၃၆၅ ရက် (၁ နှစ်)';

  @override
  String get burasiHenuzBaglanmadi => 'ဤနေရာသည် မချိတ်ဆက်ရသေးပါ။';

  @override
  String get dileOzelTopluBildirim => 'ဘာသာစကားအလိုက် အစုလိုက် အသိပေးချက်';

  @override
  String get mesajIcerigi => 'မက်ဆေ့ချ် အကြောင်းအရာ';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'ကျွမ်းကျင်သော အသံသရုပ်ဆောင်များထံမှ နားဆင်နိုင်သော အပိုင်းများ';

  @override
  String get ayarlarYakindaEklenecek => 'ဆက်တင်များကို မကြာမီ ထည့်သွင်းပါမည်။';

  @override
  String get simdiYukselt => 'ယခု အဆင့်မြှင့်ပါ။';

  @override
  String get yorumBegenisi => 'Comment Likes များ';

  @override
  String get oynatmaHatasiE => 'ပြန်ဖွင့်ခြင်း အမှား- e';

  @override
  String get gorselAfisUrlIstege =>
      'ပုံ/နဖူးစည်း URL (ချန်လှပ်ထားနိုင်သည် - ဘုံ)';

  @override
  String get hemenBaslayalim => 'အခုပဲ စတင်လိုက်ရအောင်။';

  @override
  String get gecersizGorselUrl => '⚠️ ပုံ URL မမှန်ကန်ပါ။';

  @override
  String get ileri => 'ရှေ့သို့';

  @override
  String get gumus => 'ငွေရောင်';

  @override
  String get yazarlar => 'စာရေးသူများ';

  @override
  String get siteyeDon => 'Site သို့ ပြန်သွားရန်';

  @override
  String get destekYaniti => 'တုံ့ပြန်မှုပံ့ပိုးမှု';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'ရှာဖွေမှုဖိဒ်တွင် ကိုးကားချက်များကို မျှဝေပါ။';

  @override
  String get str1HikayeBaglantisiIstege =>
      '1. Story Link (ချန်လှပ်ထားနိုင်သည်)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 streak day အမှတ်စဉ် • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'လစဉ် အလိုအလျောက် သက်တမ်းတိုးသည်။';

  @override
  String get ornIncele => 'ဥပမာ- သုံးသပ်ချက်';

  @override
  String get yetiskinIcerik18 => 'အရွယ်ရောက်ပြီးသူ အကြောင်းအရာ (18+)';

  @override
  String get yorumunuzGonderildi => 'သင့်မှတ်ချက်ကို ပို့ပြီးပါပြီ။';

  @override
  String get baskaBirHikayedenIlham => 'အခြားဇာတ်လမ်းက လှုံ့ဆော်မှု';

  @override
  String get baslikVeIcerikBos => 'ခေါင်းစဉ်နှင့် အကြောင်းအရာကို ဗလာမဖြစ်ရပါ။';

  @override
  String get lutfenOnceBirDilde =>
      'ကျေးဇူးပြု၍ ခေါင်းစဉ်နှင့် မက်ဆေ့ချ်ကို ဘာသာစကားတစ်ခုတည်းဖြင့် ဦးစွာရေးပါ၊ ထို့နောက် အလိုအလျောက် ဘာသာပြန်ပါ။';

  @override
  String get herkeseGonder => 'လူတိုင်းထံ ပေးပို့ပါ။';

  @override
  String get kapakFotografi => 'မျက်နှာဖုံးဓာတ်ပုံ';

  @override
  String get cikar => 'စိတ်ဝင်စားမှု';

  @override
  String get henuzYasVerisiBulunmuyor => 'အသက်အရွယ် အချက်အလက် မရှိသေးပါ။';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'ခေါင်းစဉ် (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'ကျေးဇူးပြု၍ ကိုးကားချက် သို့မဟုတ် ကြော်ငြာစာသားကို ထည့်ပါ။';

  @override
  String get mesajiniz => 'မင်းရဲ့စာ...';

  @override
  String get hataOlustuE => 'အမှားဖြစ်သွားသည်- e';

  @override
  String get bildirimlerGonderiliyor =>
      '🚀 အကြောင်းကြားချက်များ ပေးပို့နေပါသည်...';

  @override
  String get yalnizcaCodex => 'Codex သာ';

  @override
  String get toplulugunEnCokOkudugu =>
      'အသိုင်းအဝန်းက အများဆုံးဖတ်ပြီး ပြောဆိုကြတဲ့ ဇာတ်လမ်းတွေပါ။';

  @override
  String get ortakliktanCikar => 'လက်တွဲမှုမှ ထွက်ပါ။';

  @override
  String get bolumKaydedildi => 'အပိုင်းကို မှတ်တမ်းတင်ထားသည်။';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'စနစ်စီမံခန့်ခွဲမှု၊ ထိန်းညှိမှု၊ ဘဏ္ဍာရေးနှင့် ပြပွဲကိရိယာများကို ဝင်ရောက်ကြည့်ရှုပါ။';

  @override
  String get alintilandi => 'ကိုးကား';

  @override
  String get dahaFazlaGor => 'See More';

  @override
  String get sihirbazlaBaslaGiris2 => 'Wizard ဖြင့် စတင်ပါ (Intro + 2 Endings)';

  @override
  String get str1Gun => '၁ ရက်';

  @override
  String get gorselGonder => 'ပုံပို့ပါ။';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'ဆိုင်းငံ့စာရင်းသွင်းခြင်း လျှောက်လွှာများ မရှိပါ။';

  @override
  String get sesliHikayelerAnlatilar =>
      '🎙️ အသံဇာတ်လမ်းများနှင့် ဇာတ်ကြောင်းများ';

  @override
  String get bolumSilindi => 'ပုဒ်မကို ဖျက်လိုက်ပါပြီ။';

  @override
  String get ornHarikaHaber => 'ဥပမာ- သတင်းကောင်း။ 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'သင့်ဇာတ်လမ်းကို အသေးစိတ်ဖော်ပြပြီး ကမ္ဘာကိုမျှဝေပါ။';

  @override
  String get hikayeleriniKesfetYazVe =>
      'သင့်ဇာတ်လမ်းများကို ရှာဖွေပါ၊ ရေးသားပြီး မျှဝေပါ။';

  @override
  String get hikayeyiGoruntule => 'ဇာတ်လမ်းကိုကြည့်ပါ။';

  @override
  String get bildirimBasligi => 'အသိပေးချက်ခေါင်းစဉ်';

  @override
  String get ornYeniBolumYayinlandi =>
      'ဥပမာ- အပိုင်းသစ်ထွက်ပြီးပါပြီ၊ အခုပဲဖတ်ကြည့်လိုက်ပါ။ 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'အသိုင်းအဝိုင်း၏ ထွန်းလင်းသော စာရေးဆရာအသစ်များ';

  @override
  String get silinecek => 'ဖျက်ပစ်မယ်။';

  @override
  String get buPaneleErismekIcin =>
      'ဤအကန့်သို့ဝင်ရောက်ရန် သင်သည် လော့ဂ်အင်ဝင်ရပါမည်။';

  @override
  String get str2AlintiTeaserMetni => '2. Quote & Teaser စာသား';

  @override
  String get henuzAktifOkurVerisi => 'လက်ရှိ စာဖတ်သူဒေတာ မရှိသေးပါ။';

  @override
  String get tirnakIcineAl => '❝ ၎င်းကို ကိုးကားချက်များတွင် ထည့်သွင်းပါ။';

  @override
  String get ornBolum4 => 'ဥပမာ- အခန်း ၄';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ ဘာသာစကားမျိုးစုံ ကြေညာချက်ကို အပ်ဒိတ်လုပ်ထားသည်။';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ အသုံးပြုသူ အပ်ဒိတ်လုပ်ထားသော ရေတွက်၊ ပျောက်ဆုံးနေသော ပရိုဖိုင်ကို ပြုပြင်ထားသည်။';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'ရှာဖွေတွေ့ရှိရန် စောင့်ဆိုင်းနေသည့် ရမှတ်များမြင့်သည့် ပုလဲများ';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'အဆုံးသတ် (ဖျက်ရန်)';

  @override
  String get kapsamliSistemOnarimi => 'ဘက်စုံစနစ် ပြုပြင်ခြင်း။';

  @override
  String get romanVeyaOykuKurgusu => 'ဝတ္ထု သို့မဟုတ် ဇာတ်လမ်းတို ဖန်တီးပါ။';

  @override
  String get str4GorselDegradeTasarimi => '4. Visual & Gradient ဒီဇိုင်း';

  @override
  String get henuzBolumEklenmemis => 'အခန်းများကို မထည့်ရသေးပါ။';

  @override
  String get lutfenBirAlintiVeya1 =>
      'ကျေးဇူးပြု၍ ကိုးကား သို့မဟုတ် မှုန်ဝါးဝါးရေးပါ။';

  @override
  String get teaserPaylas => 'Teaser မျှဝေပါ။';

  @override
  String get monetizationAndResponsibilities =>
      'ငွေရှာခြင်း၊ ဝယ်ယူခြင်းနှင့်တာဝန်များ';

  @override
  String get voiceMappingsSaved => 'အသံကိုက်ညီမှုများကို မှတ်တမ်းတင်ထားသည်။';

  @override
  String get storyLinkOptional => '1. Story Link (ချန်လှပ်ထားနိုင်သည်)';

  @override
  String get quoteTeaserTextTitle => '2. Quote & Teaser စာသား';

  @override
  String get writeCatchySentenceOrQuote =>
      'စာဖတ်သူများ၏အာရုံကို ဖမ်းစားနိုင်စေမည့် အမိုက်စားဝါကျ သို့မဟုတ် ကိုးကားချက်တစ်ခု ရေးပါ။';

  @override
  String get authorNoteOptional =>
      '3. စာရေးသူ၏ မှတ်စု/ဖော်ပြချက် (ရွေးချယ်နိုင်သည်)';

  @override
  String get addShortNoteOrContext =>
      'အောက်ခြေမှတ်စု သို့မဟုတ် အကြောင်းအရာအကျဉ်းကို သင်ထည့်နိုင်သည်။';

  @override
  String get imageAndGradientDesign => '4. Visual & Gradient ဒီဇိုင်း';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'စိတ်ကြိုက် နောက်ခံဓာတ်ပုံကို အပ်လုဒ်လုပ်ပါ သို့မဟုတ် အရောင်အဆင့်များကို စိတ်ကြိုက်ပြင်ဆင်ပါ။';

  @override
  String get copyrightBelongsToMe =>
      'ဒီဇာတ်လမ်းရဲ့ မူပိုင်ခွင့်ကို ကျွန်တော်ပိုင်တယ်။';

  @override
  String get matureContent18 => 'အရွယ်ရောက်ပြီးသူ အကြောင်းအရာ (18+)';

  @override
  String get storyContainsMatureContent =>
      'ဤဇာတ်လမ်းတွင် အရွယ်ရောက်ပြီးသူ အကြောင်းအရာများ ပါဝင်သည်။';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Codex တွင်သာ သင်ဖတ်နိုင်သော သီးသန့်စီးရီး';

  @override
  String get mostReadAndDiscussedStories =>
      'အသိုင်းအဝန်းက အများဆုံးဖတ်ပြီး ပြောဆိုကြတဲ့ ဇာတ်လမ်းတွေပါ။';

  @override
  String get top10ReadStories => 'ထိပ်တန်း 10 ဖတ်အများဆုံးပုံပြင်';

  @override
  String get audioStoriesAndNarrations =>
      '🎙️ အသံဇာတ်လမ်းများနှင့် ဇာတ်ကြောင်းများ';

  @override
  String get episodesNarratedByMasters =>
      'ကျွမ်းကျင်သော အသံသရုပ်ဆောင်များထံမှ နားဆင်နိုင်သော အပိုင်းများ';

  @override
  String get magicAdventureSchoolUniverses =>
      'မှော်ပညာ၊ စွန့်စားမှု၊ ကျောင်းနှင့် နှစ်မြှုပ်စကြာဝဠာများ';

  @override
  String get newShiningAuthorsOfCommunity =>
      'အသိုင်းအဝိုင်း၏ ထွန်းလင်းသော စာရေးဆရာအသစ်များ';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'ရှာဖွေတွေ့ရှိရန် စောင့်ဆိုင်းနေသည့် ရမှတ်များမြင့်သည့် ပုလဲများ';

  @override
  String get manageAccountSecurityPreferences =>
      'သင့်အကောင့်လုံခြုံရေးနှင့် အသုံးပြုသူစိတ်ကြိုက်ရွေးချယ်မှုများကို စီမံပါ။';

  @override
  String get earnFromWorksAndJoinEvents =>
      'သင့်လက်ရာများမှ ငွေရှာပါ၊ သင့်စာရေးဆရာအဆင့်အတန်းကို မြှင့်တင်ကာ ပွဲများတွင် ပါဝင်ပါ။';

  @override
  String get platformRulesTermsPrivacy =>
      'ပလပ်ဖောင်းစည်းမျဉ်းများ၊ အသုံးပြုမှုစည်းမျဉ်းများနှင့် ကိုယ်ရေးကိုယ်တာမူဝါဒများ။';

  @override
  String get accessAdminToolsAndFinance =>
      'စနစ်စီမံခန့်ခွဲမှု၊ ထိန်းညှိမှု၊ ဘဏ္ဍာရေးနှင့် ပြပွဲကိရိယာများကို ဝင်ရောက်ကြည့်ရှုပါ။';

  @override
  String get startNewStory => 'ဇာတ်လမ်းသစ် စတင်ပါ။';

  @override
  String get createNovelOrStoryPlot => 'ဝတ္ထု သို့မဟုတ် ဇာတ်လမ်းတို ဖန်တီးပါ။';

  @override
  String get shareQuoteInExploreFeed =>
      'ရှာဖွေမှုဖိဒ်တွင် ကိုးကားချက်များကို မျှဝေပါ။';

  @override
  String get supportReply => 'တုံ့ပြန်မှုပံ့ပိုးမှု';

  @override
  String get invalidImageUrlWarning => '⚠️ ပုံ URL မမှန်ကန်ပါ။';

  @override
  String get incomeHeader => 'ဝင်ငွေ';

  @override
  String get expenseHeader => 'သွားသည်';

  @override
  String get salesHeader => 'ရောင်းရန်';

  @override
  String get bulkSystemMessage => 'အစုလိုက်စနစ် မက်ဆေ့ချ်';

  @override
  String get sendsNotificationToAllUsers =>
      'သုံးစွဲသူအားလုံးထံ အကြောင်းကြားချက် ပေးပို့သည်။';

  @override
  String get languageSpecificBulkNotification =>
      'ဘာသာစကားအလိုက် အစုလိုက် အသိပေးချက်';

  @override
  String get sendsDecoratedNotificationsByLang =>
      '၎င်းသည် သုံးစွဲသူများ၏ စက်ဘာသာစကားအရ အီမိုဂျီပန်းပွင့်သတိပေးချက်များကို ပေးပို့သည်။';

  @override
  String get updateRankings => 'အဆင့်မြှင့်တင်ခြင်း။';

  @override
  String get repairsRecordOrderData =>
      'ပြုပြင်မှုများသည် sequence data ကိုသိမ်းဆည်းသည်။';

  @override
  String get comprehensiveSystemRepair => 'ဘက်စုံစနစ် ပြုပြင်ခြင်း။';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'တစ္ဆေဒေတာအားလုံးကို ဖျက်ပြီး ကောင်တာများကို တကယ့်ဒေတာသို့ ထပ်တူပြုပါသည်။';

  @override
  String get coverPhotoLabel => 'မျက်နှာဖုံးဓာတ်ပုံ';

  @override
  String get coverPhotoDesc =>
      'သင့်ပရိုဖိုင်၏ထိပ်တွင် ပေါ်လာမည့် ကြီးမားသောပုံ။ အကြံပြုထားသည်- 1500x500px';

  @override
  String get profilePhotoLabel => 'ပရိုဖိုင်ဓာတ်ပုံ';

  @override
  String get profilePhotoDesc =>
      'သင့်ဇာတ်လမ်းများနှင့် မှတ်ချက်များတွင် ပေါ်လာမည့် စက်ဝိုင်းကိုယ်ပွား။';

  @override
  String get silverTier => 'ငွေ';

  @override
  String get goldTier => 'ရွှေ';

  @override
  String get payAction => 'ငွေပေးချေပါ။';

  @override
  String get deleteStoryPermanentlyDesc =>
      'ဤလုပ်ဆောင်ချက်ကို ပြန်ပြင်၍မရပါ။ သင့်ဇာတ်လမ်း၊ ၎င်း၏အခန်းများနှင့် ဇာတ်ကောင်များကို လုံးဝဖျက်ပစ်လိုက်သည်။';

  @override
  String get sendAction => 'ပို့ပါ။';

  @override
  String get quotedLabel => 'ကိုးကား';

  @override
  String get likesLabel => 'ကြိုက်တယ်။';

  @override
  String get commentLikesLabel => 'Comment Likes များ';

  @override
  String get newReplyLabel => 'အသစ်ပြန်မည်။';

  @override
  String get chaptersHeader => 'ကဏ္ဍများ';

  @override
  String get appearanceHeader => 'အမြင်';

  @override
  String get libraryNav => 'စာကြည့်တိုက်';

  @override
  String get evetOkumaEkraninda => 'ဟုတ်တယ်! စာဖတ်ခြင်းစခရင်ပေါ်တွင်';

  @override
  String get epikDunyalar => 'Epic Worlds';

  @override
  String get kaldiginYerdenDevamEt => 'သင်ထွက်ခွာခဲ့သည့်နေရာကို ဆက်သွားပါ။';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'အချိန်သည် ထင်ယောင်ထင်မှားဖြစ်ခဲ့သည်။ ထိုထင်ယောင်ထင်မှားတွင် ကျွန်ုပ်တို့သည် ဝိညာဉ်နှစ်ပါး ဆုံးရှုံးခဲ့ရသည်။';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'စျေးနှုန်းဆက်တင်များကို တည်းဖြတ်ရန်၊ စာရေးသူပေါ်တယ်မှ အခပေး မူရင်းလက်ရာကို ဦးစွာထုတ်ဝေရပါမည်။';

  @override
  String get danAlmakGerekebilirVeya =>
      '၎င်းကို MainScreen မှ ရယူရန် လိုအပ်နိုင်သည်။';

  @override
  String get sifremiUnuttum => 'ကျွန်ုပ်၏ စကားဝှက်ကို မေ့နေပါသလား။';

  @override
  String get kalbimeDanisirim => 'ငါ့နှလုံးသားကို ငါတိုင်ပင်တယ်။';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World သည် ဇာတ်လမ်းတစ်ခု၏ စကြဝဠာကို အသေးစိတ်ဖော်ပြနိုင်စေမည့် အထူးကဏ္ဍတစ်ခုဖြစ်သည်။ ၎င်းတွင် တဘ်သုံးမျိုး ရှိသည်-\\n\\n• ဇာတ်ကောင်များ- ဇာတ်လမ်းရှိ ဇာတ်ကောင်များ၏ ပရိုဖိုင်များ၊ လက္ခဏာများနှင့် ဆက်ဆံရေးများ။\\n• ကမ္ဘာနှင့် အဘိဓာန်- စည်းမျဥ်းများ၊ နေရာများနှင့် သဘောတရားများ။\\n• အချိန်ဇယား- ဇာတ်လမ်းရှိ အဖြစ်အပျက်များ၏ အချိန်နှင့်တပြေးညီ အစဉ်လိုက်။\\n\\nဇာတ်လမ်းအသေးစိတ် စာမျက်နှာတွင်။';

  @override
  String get tartismaCodex => 'ဆွေးနွေးချက် - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount အခန်း';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'စာရေးဆရာတံဆိပ် အမှား- $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'စွမ်းဆောင်ရည် မက်ထရစ်များ';

  @override
  String get hikayeDiliniSecin => 'ဇာတ်လမ်းဘာသာစကားကို ရွေးချယ်ပါ။';

  @override
  String get maceraVeKesif => 'စွန့်စားမှုနှင့်ရှာဖွေရေး';

  @override
  String get baglanmadi => 'မချိတ်ဆက်ပါ။';

  @override
  String get islemIptalEdildi => 'ငွေပေးငွေယူကို ပယ်ဖျက်လိုက်ပါပြီ။';

  @override
  String get googlePlayStoreGuvenli =>
      'Google Play Store လုံခြုံသောငွေပေးချေမှု';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs မှတ်ပုံတင်ထားသော အသုံးပြုသူ';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'ပြီးဆုံးချိန်သည် စတင်ချိန်မတိုင်မီ ဖြစ်ရပါမည်။';

  @override
  String get kuslar => 'ငှက်များ';

  @override
  String get ispanya => 'စပိန်';

  @override
  String get ctrOrani => 'CTR အဆင့်';

  @override
  String get premium => 'ပရီမီယံ\\';

  @override
  String get hizliGecildi => 'မြန်ခဲ့တယ်။';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost ဒင်္ဂါးပြားများဖြင့်သော့ဖွင့်ပါ။';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'ထည့်ထားသည်- $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'နောက်ခံမက်ဆေ့ချ်ကိုင်တွယ်သူ အမှား- $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'အစုလိုက်ဝယ်ယူမှုလျှော့စျေး (စာအုပ်တစ်ခုလုံး)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'စာနာမှုနှင့် ကရုဏာ';

  @override
  String get yetersizBakiyeVeyaBir =>
      'ရန်ပုံငွေမလုံလောက်ခြင်း သို့မဟုတ် အမှားအယွင်းတစ်ခု ဖြစ်ပွားခဲ့သည်။';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'ဤကဏ္ဍကို သင့်စာရင်းသွင်းသူများအတွက်သာ ပြုလုပ်ပါ။';

  @override
  String get codexCoinPackage => 'Codex Coin Package';

  @override
  String get muzikZatenCaliyor => 'သီချင်းက တီးနေပြီ။';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper အမှားအယွင်း- uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'အရောင်းအစီရင်ခံစာများ';

  @override
  String get subscriptionpricecoins => 'စာရင်းသွင်းမှုPriceCoins';

  @override
  String get goToProfileSettings =>
      'တူရကီ၊ အင်္ဂလိပ်နှင့် အခြားပံ့ပိုးပေးထားသော ဘာသာစကားများအကြား ပြောင်းရန် ပရိုဖိုင် > ဆက်တင်များ > ဘာသာစကားသို့ သွားပါ။';

  @override
  String get hakkimizda => 'ငါတို့အကြောင်း';

  @override
  String get kategori => 'အမျိုးအစား';

  @override
  String get guvendigimInsanlaraSorarim => 'ကိုယ်ယုံတဲ့လူတွေကို မေးတယ်။';

  @override
  String get kalpCarpintisi => 'နှလုံးတုန်ခြင်း။';

  @override
  String get sistemTemaAyarlari => 'စနစ်နှင့် အပြင်အဆင် ဆက်တင်များ';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x မြန်နှုန်း';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee ဒင်္ဂါးပြားများ';
  }

  @override
  String get butonuylaErisebilirsiniz => 'ခလုတ်ဖြင့် သင်ဝင်ရောက်နိုင်သည်။';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'သင့်ဝင်စာပုံးတွင် အီးမေးလ်ကို မတွေ့ပါက၊ သင်၏ **စပမ်း** ဖိုင်တွဲကို စစ်ဆေးပါ။';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg လွန်ခဲ့သော';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'တိုက်ပွဲတွင် မည်သည့်လက်နက်ကို သင်ရွေးချယ်မည်နည်း။';

  @override
  String get insanSesiniOnPlana => 'လူ့အသံကို ရှေ့တန်းတင်သည်။';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'မင်းရဲ့ပထမဆုံးဇာတ်လမ်းကိုဖန်တီးဖို့';

  @override
  String get aylikAbonelik => 'လစဉ်စာရင်းသွင်းခြင်း။';

  @override
  String get gonderiniYenidenPaylasti => '] သင့်ပို့စ်ကို ပြန်လည်မျှဝေခဲ့သည်။';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'လူကြိုက်များသော တိုက်ရိုက်ထုတ်လွှင့်မှု အမှား- $e';
  }

  @override
  String get istatistiklerPerformans => 'စာရင်းအင်းနှင့် စွမ်းဆောင်ရည်';

  @override
  String get butonunuKullanin => 'ခလုတ်ကိုသုံးပါ။';

  @override
  String get morRuya => 'ခရမ်းရောင်အိပ်မက်';

  @override
  String get ruyalarindaNeGorursun => 'မင်းအိပ်မက်ထဲမှာ ဘာမြင်လဲ';

  @override
  String get liderBenYonetirim => 'ခေါင်းဆောင် - ကျွန်တော် ဦးဆောင်တယ်။';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'စာရေးသူ၏ Angel Investor ဖြစ်လာပါ။';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex ဒင်္ဂါးပြားများကို သင့်အကောင့်သို့ လစဉ် အလိုအလျောက် စာရင်းသွင်းပါသည်။';

  @override
  String get ustCubuktakiZilIkonundan =>
      'ထိပ်ဘားရှိ ခေါင်းလောင်းသင်္ကေတမှ သင့်အကြောင်းကြားချက်များကို သင်ဝင်ရောက်နိုင်သည်။ နောက်လိုက်အသစ်များ၊ အပိုင်းလိုက်ခ်များ၊ မှတ်ချက်များနှင့် ကိုက်ညီမှုများကဲ့သို့သော ဖြစ်ရပ်များ၏ အကြောင်းကြားချက်များကို သင်လက်ခံရရှိမည်ဖြစ်သည်။';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'ဖော်မတ်များထဲမှ တစ်ခုကို ရွေးချယ်ခြင်းဖြင့် သင့်အခန်းများကို စတင်ရေးသားပါ။ သင့်စာသားကို အဆင့်မြင့် ကြွယ်ဝသော စာသားတည်းဖြတ်စနစ်ဖြင့် ဖော်မတ်လုပ်နိုင်သည်။';

  @override
  String get baskalariniKorumayaCalisirim =>
      'တခြားသူတွေကို ကာကွယ်ဖို့ ကြိုးစားတယ်။';

  @override
  String get hikayeninBuKisminiHenuz =>
      'ဒီဇာတ်လမ်းရဲ့ အပိုင်းကို မင်းမရေးသေးဘူး...';

  @override
  String get digerBelirtilmemis => 'အခြား/မဖော်ပြပါ။';

  @override
  String get hikayeTamamlandiMi => 'ဇာတ်လမ်း ပြီးပြီလား';

  @override
  String errorFetchingProfileE(Object e) {
    return 'ပရိုဖိုင်ရယူရာတွင် အမှားအယွင်းရှိသည်- $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'သင့်အကောင့်ကို Profile > Settings > Account Management မှ အပြီးအပိုင် ဖျက်နိုင်ပါသည်။ ဖျက်ရန်အတွက် စကားဝှက်အတည်ပြုရန် လိုအပ်ပါသည်။ ဤလုပ်ဆောင်ချက်သည် နောက်ပြန်လှည့်၍မရပါ၊ သင်၏ဇာတ်လမ်းများ၊ မှတ်ချက်များနှင့် ဒေတာအားလုံးကို အပြီးအပိုင်ဖျက်လိုက်ပါမည်။';

  @override
  String get abonelikBasarili => 'စာရင်းသွင်းမှု အောင်မြင်ပါပြီ။';

  @override
  String get esi => 'မယား';

  @override
  String get sirlar => 'လျှို့ဝှက်ချက်များ';

  @override
  String get enKaliteliGorunumIcin =>
      'အကောင်းဆုံး အရည်အသွေး မြင်ကွင်းအတွက်၊ 1:1 အချိုး (စတုရန်း) နှင့် အနည်းဆုံး 1080x1080px အရွယ်အစားရှိသော ရုပ်ပုံတစ်ပုံကို ရွေးချယ်ရန် အကြံပြုအပ်ပါသည်။';

  @override
  String get rusca => '🇷🇺 ရုရှား (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'အတိုချုံးဖော်ပြချက် (အတိုချုပ် / အကျဉ်းချုပ်)';

  @override
  String get kalkisaSonOnSaniye =>
      'ပျံတက်ချိန်အထိ ဆယ်စက္ကန့်။ ကမ္ဘာကြီးအောက်က အပြာရောင်အစက်လေးတွေဖြစ်လာတဲ့အထိ ငါပြန်မကြည့်တော့ဘူး။ ကျွန်ုပ်တို့သည် နောက်ဆုံးလူများဖြစ်ခဲ့သည်။';

  @override
  String get ogle => 'နေ့လည်';

  @override
  String get eserUcretlendirmesi => 'အလုပ်စျေးနှုန်း';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.ကျန်ရက်များ';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'မည်သည့်နေရာသို့ ချိတ်ဆက်မထားပါ (ရွေးချယ်ရန် တို့ပါ)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'အုပ်ချုပ်ရေးအဖွဲ့';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'အတည်ပြုအီးမေးလ်ကို ထပ်မံပေးပို့လိုက်ပါပြီ။ သင့်ဝင်စာပုံးကို စစ်ဆေးပါ။';

  @override
  String get yeniProfilCercevenAktif =>
      'သင့်ပရိုဖိုင်ဘောင်အသစ်သည် အသက်ဝင်ပါသည်။';

  @override
  String get karanlikOrmanaDogruKossun => 'အမှောင်တောထဲသို့ ပြေးပါစေ။';

  @override
  String get yasSiniri => 'အသက်ကန့်သတ်ချက်';

  @override
  String get kategori1 => 'အမျိုးအစား *';

  @override
  String get seftali => '🍑 မက်မွန်သီး';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'အောင်မြင်သည်။';

  @override
  String get ispanyolcaEs => 'စပိန် (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'ကြော်ငြာအားလုံးကို ဖယ်ရှားလိုက်သည်၊ အနှောင့်အယှက်ကင်းစွာ ဖတ်ရှုခြင်းအတွေ့အကြုံ။';

  @override
  String get ortalamaOkunmaHikaye => 'ပျမ်းမျှဖတ်ရှုမှု / ပုံပြင်များ';

  @override
  String get derinSulardaGecenBir =>
      'နက်ရှိုင်းသောရေထဲတွင် အသက်ရှင်ရပ်တည်ရေးအတွက် ရုန်းကန်မှုတစ်ခု။';

  @override
  String get cevrimici => ') • အွန်လိုင်း';

  @override
  String get gecmistenSil => 'မှတ်တမ်းမှ ဖျက်ပါ။';

  @override
  String get sosyalMedyaBaglantilar => 'ဆိုရှယ်မီဒီယာနှင့် လင့်ခ်များ';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle တိုက်ရိုက်ထုတ်လွှင့်နေသည်။ ယခုစတင်ဖတ်ပါ။';
  }

  @override
  String get userProfileSynced => '👤 အသုံးပြုသူပရိုဖိုင်ကို စင့်ခ်လုပ်ထားသည်။';

  @override
  String get kapakResmi => 'မျက်နှာဖုံးပုံ';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profile - Codex';
  }

  @override
  String get yazili => 'ရေးသားခဲ့သည်။';

  @override
  String get tartismaKonusu => 'ဆွေးနွေးပွဲအကြောင်းအရာ';

  @override
  String get googlePlayUzerinden => 'Google Play မှတဆင့်';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget မှ နားဆင်ပါ';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount အစုလိုက် လျှော့စျေး';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'စာပိုဒ်.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'ဇာတ်လမ်းခေါင်းစဉ်';

  @override
  String get hizSpeed => 'အရှိန်';

  @override
  String get yeniMesajYaz => 'Message အသစ်ရေးပါ။';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar =>
      'တောင်းပန်ပါတယ်၊ လူတိုင်းအမှားလုပ်မိလို့ပါ။';

  @override
  String get topluBildirimGonder => 'အများအပြားသတိပေးချက်ပေးပို့ပါ။';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'ပရိုဖိုင်_ပုံ_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'လျှို့ဝှက်ဆန်းကြယ်ကျွန်း- ပထမအဆင့်';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'အကြောင်းကြားချက် ခွင့်ပြုချက် ပေးထားသည်။';

  @override
  String get magarayaSaklan => 'ဂူထဲမှာပုန်း';

  @override
  String get arabic1 => 'အာရဗီ';

  @override
  String get kitapOkurArastirmaYaparim => 'စာအုပ်တွေဖတ်ပြီး သုတေသနလုပ်တယ်။';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice ဒင်္ဂါးပြား / အခန်း';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(အမြင်များ) မြင်ကွင်းများ';
  }

  @override
  String get earnedcoins => 'ရရှိထားသောCoins';

  @override
  String get birHikayeninDetaySayfasinda => 'ဇာတ်လမ်း၏အသေးစိတ်စာမျက်နှာတွင်';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'သူငယ်ချင်းတွေနဲ့ အချိန်ဖြုန်းတယ်။';

  @override
  String get geriBildirimlerIletisim => 'တုံ့ပြန်ချက်နှင့် ဆက်သွယ်ရန်';

  @override
  String get aylikAbonelikUcretiCodex => 'လစဉ်စာရင်းသွင်းခ (Codex Coin)-';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'အစုလိုက် အကြောင်းကြားချက် ဖျက်ခြင်း အမှား (အချို့ကို ဖျက်ပြီးဖြစ်နိုင်သည်): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'ခလုတ်ကိုနှိပ်ခြင်းဖြင့် ဇာတ်လမ်းအသစ်ကို ဖန်တီးနိုင်သည်။ သင့်ဇာတ်လမ်းတွင် ခေါင်းစဉ်၊ အဖုံးပုံ၊ အမျိုးအစား၊ တဂ်များနှင့် ဇာတ်ကောင်အချက်အလက်များကို ထည့်ပါ။ ပြီးတော့';

  @override
  String get satinAlmalarGeriYukleniyor => 'ဝယ်ယူမှုများကို ပြန်လည်ရယူနေသည်...';

  @override
  String get bolumlerHalinde => 'အပိုင်းများတွင်';

  @override
  String get okumaEkranininAltKismindaki =>
      'ဖတ်ရှုခြင်းစခရင်၏အောက်ခြေရှိ မှတ်ချက်သင်္ကေတကို နှိပ်ခြင်းဖြင့် ဇာတ်လမ်းတွဲကို မှတ်ချက်ပေးနိုင်ပါသည်။ သင်သည် စာသားရှိ စာပိုဒ်တစ်ခုကိုလည်း ရွေးချယ်နိုင်ပြီး ထိုကဏ္ဍသို့ တိုက်ရိုက်မှတ်ချက်တစ်ခု ချန်ထားခဲ့နိုင်ပါသည်။';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ အသုံးပြုသူပရိုဖိုင်ကို စင့်ခ်လုပ်ရာတွင် အမှားအယွင်းရှိသည်- $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'အသံတိတ် စင့်ခ်လုပ်ခြင်း ကိန်းဂဏာန်း အမှား- $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'အပတ်စဉ် ဦးဆောင်ဘုတ်အဖွဲ့';

  @override
  String get toplamBegeni => 'စုစုပေါင်း လိုက်ခ်များ';

  @override
  String get okuyucuSeviyeGruplariRpg => 'စာဖတ်သူအဆင့် အုပ်စုများ (RPG)';

  @override
  String get ingilizceEn => 'အင်္ဂလိပ် (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'ကမ္ဘာကြီးကို ပြောင်းလဲစေသော တီထွင်မှုဖြင့်';

  @override
  String get mutluDonus => 'ပျော်ရွှင်စွာ ပြန်လာပါ။';

  @override
  String get terkSayisi => 'ကျောင်းထွက် အရေအတွက်';

  @override
  String get karanlikSular => 'မှောင်သောရေများ';

  @override
  String get studyoMikseri => 'Studio Mixer';

  @override
  String get golgeSehir => 'အရိပ်မြို';

  @override
  String get hikayeBasariylaYayinlandi =>
      'ဇာတ်လမ်းကို အောင်မြင်စွာ ထုတ်ပြန်ခဲ့သည်။';

  @override
  String get zirveOdakClimax => 'ထိပ်သီးအစည်းအဝေး (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'စာဖတ်ဖို့ အဆင်သင့်ဖြစ်ပြီလား။';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'သင့်ဇာတ်လမ်းကို သင်ရေးနိုင် သို့မဟုတ် တည်းဖြတ်နိုင်သော တွဲဖက်စာရေးဆရာများကို ပေါင်းထည့်ပါ။';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'အသုံးပြုသူအမည် အပြောင်းအလဲများကို ကန့်သတ်ထားသည်။ $days ပြီးနောက် သင်အမည်အသစ်တစ်ခုကို ရွေးချယ်နိုင်ပါသည်။';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'ငါဖြစ်လာတယ် ]! သင်က ဘယ်ဇာတ်ကောင်လဲ။ #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'စကြဝဠာရဲ့ နောက်ဆုံးအစွန်းမှာ ကျွန်တော်ရပ်နေချိန်မှာ နောက်ပြန်ကြည့်စရာ ဘာတစ်ခုမှ မကျန်တော့ဘူး။';

  @override
  String get kitaplar => 'စာအုပ်များ';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 အသုံးပြုသူပရိုဖိုင်ကို သိမ်းဆည်းထားသည်- $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin သည် အက်ပ်အတွင်းမှ virtual ငွေကြေးတစ်ခုဖြစ်သည်။ အောက်ပါနည်းလမ်းများဖြင့် ဝင်ငွေရှာနိုင်သည်-\\n\\n• နေ့စဉ်ဝင်ရောက်ခြင်း\\n• ဇာတ်လမ်းများဖတ်ခြင်း\\n• မှတ်ချက်ပေးခြင်း\\n• ဝင်ငွေရရှိခြင်း တံဆိပ်များ\\n• ဦးဆောင်သူစာရင်းတွင် အမြင့်ဆုံးအဆင့်\\n\\nအကြွေစေ့စတိုးလည်းပါ\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'အိုင်ကွန်ကိုနှိပ်ခြင်းဖြင့် စာရေးဆရာထံ အကြွေစေ့အကြံပြုချက်တစ်ခု ပေးပို့နိုင်ပါသည်။ စာရေးဆရာကို ပံ့ပိုးဖို့ နည်းလမ်းကောင်းတစ်ခုပါပဲ။';

  @override
  String get tumVerileriToplarim => 'ငါဒေတာအားလုံးကိုစုဆောင်း';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match သည် အခြားစာဖတ်သူများနှင့် အလားတူစာဖတ်ခြင်းအရသာရှိစေသော လူမှုရေးအင်္ဂါရပ်တစ်ခုဖြစ်သည်။ Tinder-like swipe interface ဖြင့် အခြားအသုံးပြုသူများကို သင် ကြိုက် သို့မဟုတ် ကျော်နိုင်သည်။ နှစ်ဦးနှစ်ဖက် ကြိုက်နှစ်သက်မှုရှိပါက၊ သင် လိုက်ဖက်ညီပြီး တိုက်ရိုက်စကားပြောခန်းကို စတင်နိုင်ပါသည်။ စစ်ထုတ်မှု ဆက်တင်များဖြင့် သင်နှစ်သက်သော အမျိုးအစားနှင့် ဘာသာစကား စံနှုန်းများကို သတ်မှတ်နိုင်သည်။';

  @override
  String get populer => 'လူကြိုက်များသည်။';

  @override
  String get dunya => 'ကမ္ဘာ';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'စာဖတ်သူ၏ဆုံးဖြတ်ချက်ကို သင်မထည့်ရသေးပါ။\\nအများဆုံး မတူညီသောနည်းလမ်း 2 ခုကို သင်ထည့်နိုင်သည်။';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer ကို ဖန်တီး၍မရပါ- $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'စာရင်းသွင်းမှုကို Google Play မှတစ်ဆင့် စီမံခန့်ခွဲပါသည်။ သက်တမ်းကုန်ဆုံးရက်မတိုင်မီ အနည်းဆုံး 24 နာရီ မပယ်ဖျက်ပါက ၎င်းသည် အလိုအလျောက်သက်တမ်းတိုးမည်ဖြစ်သည်။';

  @override
  String get buyu => 'မှော်';

  @override
  String get yuksekOnemliBildirimler => 'မြင့်မားသောအရေးကြီးသောသတိပေးချက်များ';

  @override
  String get isimsiz => 'ခေါင်းစဉ်မဲ့';

  @override
  String get belcika => 'ဘယ်လ်ဂျီယံ';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'စျေးနှုန်းကို အောင်မြင်စွာ မွမ်းမံပြီးပါပြီ။ 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink အီးမေးလ် gesendet ။ Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und ကလစ်ကင် Sie auf den Link ။';

  @override
  String get degradeRengiSecin => 'Gradient Color ကို ရွေးပါ။';

  @override
  String get yazardanOzel => '📖 စာရေးသူ၏ အထူး';

  @override
  String get ozelLinkUrlHttps => 'စိတ်ကြိုက်လင့်ခ် URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ စနစ်ပြုပြင်ခြင်း- $result[';
  }

  @override
  String get hemenHareketeGecerim => 'ငါချက်ချင်းအရေးယူမယ်။';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'ဇာတ်လမ်းရှာဖွေမှု အမှား- $e';
  }

  @override
  String get bildirim => 'အသိပေးချက်';

  @override
  String get hayattaEnOnemliDegerin => 'မင်းဘဝရဲ့ အရေးကြီးဆုံးတန်ဖိုးကဘာလဲ။';

  @override
  String get buBolumSadeceYazarin =>
      'ဤကဏ္ဍသည် စာရေးသူ၏ စာရင်းသွင်းသူများအတွက်သာ သီးသန့်ဖြစ်သည်။ ဖတ်ရှုရန် စာရေးဆရာထံ စာရင်းပေးသွင်းရပါမည်။';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] မှတ်ချက်ကို ပြန်ကြားခဲ့သည်- $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'စာရေးဆရာထံ ဒင်္ဂါးပြားတစ်ပြားကို ပေးပို့ရန် စာဖတ်စခရင်ရှိ အိုင်ကွန်။ အဲဒါ\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'အီးမေးလ်ကို အတည်မပြုရသေးပါ။ သင့်ဝင်စာပုံးရှိ လင့်ခ်ကို နှိပ်ပါ။';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'သင်ပိတ်ဆို့ထားသော သုံးစွဲသူများကို စာရင်းပြုစုပြီး စီမံခန့်ခွဲပါ။';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'ကျွန်တော် သူ့ကို မျက်လုံးမှ မခွာနိုင်။ မိုးရေထဲမှာ ငါတို့နှစ်ယောက်ပဲ အချိန်တွေ ရပ်သွားသလိုပဲ။';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio သည် သင့်ဇာတ်လမ်းကို အသံဖြင့် မှတ်တမ်းတင်နိုင်စေမည့် ပရော်ဖက်ရှင်နယ်ကိရိယာတစ်ခုဖြစ်သည်။ အသံကို မှတ်တမ်းတင်ခြင်း၊ ခေတ္တရပ်ခြင်း၊ အမှတ်အသားများထည့်ခြင်း၊ အမြန်နှုန်းကို ချိန်ညှိပြီး သင့်အသံသွင်းခြင်းကို တည်းဖြတ်နိုင်သည်။ အသံသွင်းထားသော အသံများကို သင့်ဇာတ်လမ်း၏ အစိတ်အပိုင်းများသို့ အသံ ဇာတ်ကြောင်းပြောပြမှုအဖြစ် ထည့်သွင်းနိုင်သည်။';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'ပြန်လည်သတ်မှတ်အီးမေးလ်ကို ပေးပို့ရန် မအောင်မြင်ပါ';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'အမှား- $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'ပြီးပြီ။';

  @override
  String get instagramKullaniciAdi => 'Instagram အသုံးပြုသူအမည်';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar အီးမေးလ်ကိုလည်း verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'နောက်ခံတွင် လက်ခံရရှိထားသော မက်ဆေ့ဂျ်- $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'ချတ်ဖန်တီးမှု အမှားအယွင်း- အသုံးပြုသူဒေတာ မတွေ့ပါ။';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- မွေးသက္ကရာဇ်=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'အသံပလပ်အင်တစ်ခုမျှ မတွေ့ပါ- $e';
  }

  @override
  String get profildekiKanalAdi => 'ပရိုဖိုင်ရှိ ချန်နယ်အမည်';

  @override
  String get yonet => 'စီမံပါ။';

  @override
  String get yazarAdiVeyaKullanici =>
      'စာရေးသူအမည် သို့မဟုတ် အသုံးပြုသူအမည်ကို ထည့်သွင်းပါ။';

  @override
  String get hikayeAyarlariMetaVerileri => 'ဇာတ်လမ်းဆက်တင်များနှင့် မက်တာဒေတာ';

  @override
  String get toplulukGundemi => 'လူထုအစီအစဉ်';

  @override
  String get userProfileSynced1 => '✅ အသုံးပြုသူပရိုဖိုင်ကို စင့်ခ်လုပ်ထားသည်။';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'အငြင်းအခုံရှာဖွေမှု အမှား- $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'သင့်ဇာတ်လမ်းပြီးပါက ဤရွေးချယ်မှုကို ဖွင့်ပါ။';

  @override
  String countKullanici(int count, String pct) {
    return '$count အသုံးပြုသူများ (%$count)';
  }

  @override
  String get caylak => 'လူသစ်';

  @override
  String get baslangicSecildiIlerletip => 'စတင်ရွေးချယ်လိုက်ပါ။ ကြိုတင်';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'သင်အတည်ပြုပြီးသည်နှင့်၊ သတ်မှတ်ထားသောပမာဏကို သင့်ပိုက်ဆံအိတ်မှ နုတ်ယူမည်ဖြစ်သည်။ သင်၏ပံ့ပိုးမှုသည် စာရေးသူထံ တိုက်ရိုက်ရောက်ရှိပါသည်။';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'ဂီတဝန်ဆောင်မှုကို မရရှိနိုင်ပါ - ကျော်သွားပါပြီ။';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'ထည့်သွင်းဖိုင်ကို ရှာမတွေ့ပါ- $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'သင့်တွင် ချန်နယ်တစ်ခု ရှိနှင့်ပြီးဖြစ်သည်။ သင်သည် ချန်နယ်တစ်ခုသာ ဖန်တီးနိုင်သည်။';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ အတက်ကြွဆုံးအသုံးပြုသူများနှင့် စာဖတ်ချိန်';

  @override
  String get toplamBolum => 'စုစုပေါင်းအပိုင်း';

  @override
  String get emailAdresineBirDogrulama =>
      'ကျွန်ုပ်တို့သည် အတည်ပြုခြင်းလင့်ခ်ကို အီးမေးလ်သို့ ပေးပို့ထားပါသည်။ သင့်ဝင်စာပုံး (နှင့် spam) ကိုစစ်ဆေးပြီး လင့်ခ်ကိုနှိပ်ပါ။';

  @override
  String get isiHaritasi => 'အပူမြေပုံ';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'အပြန်အလှန်အကျိုးပြုသောဇာတ်လမ်းများတွင် စာဖတ်သူများသည် ၎င်းတို့ရွေးချယ်မှုများဖြင့် ဇာတ်လမ်း၏လမ်းကြောင်းကို ဆုံးဖြတ်သည်။';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'စာရေးဆရာများသည် ၎င်းတို့၏သော့ခတ်ထားသောအပိုင်းများမှ အကြွေစေ့ဝင်ငွေအချို့ကို တကယ့်ပိုက်ဆံအဖြစ်သို့ ပြောင်းလဲနိုင်သည်။ သင့်ပိုက်ဆံအိတ်စခရင်ပေါ်တွင် သင့်စုစုပေါင်းဝင်ငွေများ၊ အခွန်နုတ်ယူမှုများနှင့် အသားတင်ဝင်ငွေများကို သင်တွေ့မြင်နိုင်ပါသည်။ အနိမ့်ဆုံးပမာဏသို့ရောက်ရှိသောအခါ ငွေထုတ်ရန်တောင်းဆိုမှုကို ဖန်တီးနိုင်သည်။';

  @override
  String get favoriRepligimOldu => 'ကျွန်တော်အကြိုက်ဆုံးလိုင်းဖြစ်လာတယ်။';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'ကြေငြာချက်စာသား ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice ဒင်္ဂါးပြားများ';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'ထောင်ပေါင်းများစွာသော မူရင်းပုံပြင်များကိုဖတ်ပါ၊ သင့်ကိုယ်ပိုင်ကမ္ဘာကိုရေးပါ၊ စာဖတ်သူများ၏ကြီးမားသောအသိုင်းအဝိုင်းနှင့်အပြန်အလှန်ဆက်ဆံပါ။';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.in Minutesmin လွန်ခဲ့သော';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'အသုံးပြုသူပရိုဖိုင် အမှားအယွင်း- $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'အန္တရာယ်တစ်ခုကြုံရတဲ့အခါ မင်းရဲ့ပထမဆုံးတုံ့ပြန်မှုက ဘာလဲ။';

  @override
  String get maincharacters => 'အဓိကဇာတ်ကောင်များ';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ မြို့နှင့်နိုင်ငံ ဖြန့်ဖြူးခြင်း။';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'စာရင်းအင်းများ၊ အရောင်း၊ ငွေထုတ်ရန် တောင်းဆိုမှုများ၊ စာရေးသူ အတည်ပြုချက်များ၊ စတိုးမျက်နှာစာနှင့် စနစ်ဆက်တင်များ အပါအဝင် စီမံခန့်ခွဲရေး ကိရိယာအားလုံးကို ဝင်ရောက်ကြည့်ရှုပါ။';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'စကားလုံးများ - သံခင်းတမန်ခင်းသည် အကောင်းဆုံးလက်နက်ဖြစ်သည်။';

  @override
  String get barisGetirenBirLider =>
      'ငြိမ်းချမ်းရေးကို ယူဆောင်လာတဲ့ ခေါင်းဆောင်တစ်ယောက်အနေနဲ့';

  @override
  String get abonelikBasvurulari => 'စာရင်းသွင်းခြင်း လျှောက်လွှာများ';

  @override
  String get icerikBos => 'အကြောင်းအရာသည် ဗလာဖြစ်သည်...';

  @override
  String get silver => 'ငွေရောင်';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'အသုံးပြုသူ_ပရိုဖိုင်_$userId';
  }

  @override
  String get finansalGelirPipeline => 'ငွေရေးကြေးရေး ဝင်ငွေပိုက်လိုင်း';

  @override
  String get emojiEkleHizliDokun => 'အီမိုဂျီထည့်ပါ (အမြန်နှိပ်ပါ)';

  @override
  String get ortalamaBegeniHikaye => 'ပျမ်းမျှအကြိုက်များ/ဇာတ်လမ်းများ';

  @override
  String get murdum => '🌙 ဇီးသီး';

  @override
  String get epostamiDogruladim => 'ကျွန်ုပ်၏အီးမေးလ်ကို အတည်ပြုပြီးပါပြီ။';

  @override
  String get buEserUcretsizdirGelir =>
      'ဤအလုပ်သည် အခမဲ့ဖြစ်သည်။ ဝင်ငွေစာရင်းအင်းများကို ကြည့်ရန်အတွက်၊ သင်သည် ထုတ်ကုန်ပရီမီယံ/ပေးချေမှုကို ဆက်တင်အကန့်မှ ပြုလုပ်ရပါမည်။';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price ဒင်္ဂါးများအတွက် အခန်းအားလုံးကို လော့ခ်ဖွင့်မလား။ (20% လျှော့စျေး!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen တွင် အသုံးပြုသူကောင်တာအား ရယူရန် မအောင်မြင်ပါ- $e';
  }

  @override
  String get inceleniyor => 'သုံးသပ်ချက်အောက်တွင်';

  @override
  String get premiumUyeliginizAktif =>
      'သင်၏ ပရီမီယံအဖွဲ့ဝင်ခြင်းမှာ အသက်ဝင်ပါသည်။';

  @override
  String get enPopuler => 'လူကြိုက်အများဆုံး';

  @override
  String get ispremium => 'ပရီမီယံ';

  @override
  String get bizeUlasin => 'ကျွန်ုပ်တို့ကို ဆက်သွယ်ပါ။';

  @override
  String get sesiTakipEt => 'အသံကိုလိုက်နာပါ။';

  @override
  String get startingCharacterSession => '🤖 ဇာတ်ကောင်ကဏ္ဍ စတင်နေသည်...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'ပရိုဖိုင်တင်ရာတွင် အမှားအယွင်း- $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'အက်ပ်အတွင်း စာတိုပေးပို့ခြင်းမှတစ်ဆင့် အခြားအသုံးပြုသူများနှင့် တစ်ဦးချင်းစကားပြောနိုင်သည်။ ကွန်မြူနတီချန်နယ်များကို ပါဝင်ခြင်းဖြင့် အဖွဲ့ချတ်များတွင်လည်း ပါဝင်နိုင်ပါသည်။ ချန်နယ်များကို သီးခြားအကြောင်းအရာများအနီးတွင် စုစည်းထားသည်။';

  @override
  String get yeniKesifler => '✨ ရှာဖွေတွေ့ရှိမှုအသစ်များ';

  @override
  String get okumaAlaniGenisligi => 'စာဖတ်ဧရိယာအကျယ်';

  @override
  String kesfetHatasiE(Object e) {
    return 'Discover Error- $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Leaderboard သည် အမျိုးမျိုးသော မက်ထရစ်များအလိုက် စာရေးဆရာများကို အဆင့်သတ်မှတ်သည်-\\n\\n• Word count\\n• အလုပ်အရေအတွက်\\n• ဖတ်သူအရေအတွက်\\n• အခန်းအရေအတွက်\\n• ပြန်လည်သုံးသပ်ရမှတ်\\n• မှတ်ချက်အရေအတွက်\\n• နောက်လိုက်အရေအတွက်\\n\\nမတူညီသော မက်ထရစ်များကို ရွေးချယ်ခြင်းဖြင့် စစ်ထုတ်နိုင်ပါသည်။ ထိပ်တန်းအသုံးပြုသူ 3 ဦးကို စင်မြင့်ပေါ်တွင် အထူးပြသထားသည်။';

  @override
  String get bolumBasinaUcret => 'အပိုင်းတစ်ခုစီ၏စျေးနှုန်း';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.ပြီးခဲ့သောရက်များအတွင်း';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Codex Coin ဖြင့် ပံ့ပိုးသူဖြစ်လာပါ။';
  }

  @override
  String get codexTarziYorumlar => 'Codex စတိုင် မှတ်ချက်များ';

  @override
  String get uyariDallananHikayelerYazmak =>
      'သတိပေးချက်- အကိုင်းအခက်ဇာတ်လမ်းများကို ရေးသားခြင်းသည် လေးနက်သောအာရုံစူးစိုက်မှုနှင့် စီစဉ်မှုလိုအပ်သည်။ အလွန်ခက်ခဲသောမျိုးစိတ်ဖြစ်သည်။ အတွေ့အကြုံရှိ စာရေးဆရာများအတွက်သာ အကြံပြုထားသည်။';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'စာဖတ်ခြင်းစခရင်ရှိ ကိရိယာဘားရှိ စပီကာအိုင်ကွန်ကို နှိပ်ခြင်းဖြင့် သင်သည် ကျယ်လောင်စွာဖတ်ခြင်းမုဒ်ကို ဖွင့်နိုင်သည်။ အက်ပ်သည် အပိုင်းကို သင့်အား အသံထွက်ဖတ်သည်။ စာဖတ်နှုန်းနှင့် အသံအတိုးအကျယ်ကို သင်ချိန်ညှိနိုင်သည်။ သင်၏တိုးတက်မှုကို အလိုအလျောက်သိမ်းဆည်းထားသည်။';

  @override
  String get kategoriOlustur => 'အမျိုးအစားဖန်တီးပါ။';

  @override
  String get premiumexpirydate => 'premium ExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'ပရီမီယံ စာရင်းသွင်းခြင်း ထုတ်ကုန်ကို ရှာမတွေ့ပါ။';

  @override
  String get buOzellikSuAn =>
      'ဤအင်္ဂါရပ်ကို စီမံခန့်ခွဲသူက လောလောဆယ် ပိတ်ထားသည်။';

  @override
  String get premiumBenefits => 'ပရီမီယံ အကျိုးကျေးဇူးများ';

  @override
  String get katiliSimdiAnladim => 'လူသတ်သမားကို အခုမှ နားလည်တယ်။';

  @override
  String get gemiSeniFarkEtti =>
      'သင်္ဘောက မင်းကို သတိထားမိတယ်။ သင့်မိသားစုနှင့် အိမ်ဘေးကင်းစွာ ပြန်လည်ဆုံတွေ့နိုင်ပါစေ။';

  @override
  String get onceki => 'အရင်';

  @override
  String get satirAraligi => 'လိုင်းအကွာအဝေး';

  @override
  String get str0Bolum => ']?? တရားမ၀င် ပုဒ်မ';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'ခလုတ်ကိုနှိပ်ခြင်းဖြင့် သင့်အသုံးပြုသူအမည်၊ အတ္ထုပ္ပတ္တိ၊ ပရိုဖိုင်နှင့် မျက်နှာဖုံးဓာတ်ပုံတို့ကို အပ်ဒိတ်လုပ်နိုင်ပါသည်။';

  @override
  String baslatmaHatasiE(Object e) {
    return 'အစပြုခြင်း အမှား- $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'ဝယ်ယူမှုများကို ပြန်မရနိုင်ပါ- $e';
  }

  @override
  String get guncellendi => 'မွမ်းမံထားသည်။';

  @override
  String get ozetBlurb => 'အနှစ်ချုပ် / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'အသက်ဝင်သော သို့မဟုတ် မှတ်ပုံတင်ထားသော ကြေညာချက်များ မရှိသေးပါ။';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI သည် သင့်အား AI-စွမ်းအားဖြင့် ဇာတ်လမ်းဇာတ်ကောင်များနှင့် စကားပြောရန် ခွင့်ပြုသည်။ AI မော်ဒယ်သည် သင့်စက် (Codex AI 2B) တွင် တိုက်ရိုက်အလုပ်လုပ်သည်၊ အင်တာနက်မလိုအပ်ဘဲ သင့်ဒေတာသည် သင့်စက်ပစ္စည်းကို ချန်ထားမည်မဟုတ်ပါ။ ဇာတ်လမ်းအသေးစိတ်စာမျက်နှာမှ ဇာတ်ကောင်စကားပြောခန်းကို သင် ဝင်ရောက်ကြည့်ရှုနိုင်ပါသည်။';

  @override
  String get gencKizEdebiyati => 'မိန်းကလေးစာပေ';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'အသံအပိုင်း- $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'အားလုံးကို ကြည့်ပါ။';

  @override
  String get bilgiler => 'အချက်အလက်';

  @override
  String get aksam => 'ညနေ';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'စကားဝှက်ပြန်လည်သတ်မှတ်ခြင်းလင့်ခ်ကို လက်ခံရရှိရန် သင့်အီးမေးလ်လိပ်စာကို ထည့်သွင်းပါ။';

  @override
  String bolumlerChapterslength(int count) {
    return 'အခန်းများ ($count. အရှည်)';
  }

  @override
  String get bilinmiyor => 'မသိပါ။';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'သင်၏စာဖတ်သူ၊ အပြန်အလှန်ဆက်သွယ်မှုများနှင့် သင့်ဇာတ်လမ်း၏တိုးတက်မှုဇယားကို ဆန်းစစ်ပါ။';

  @override
  String get kaydirarakHikayeKesfet =>
      'ပွတ်ဆွဲခြင်းဖြင့် ဇာတ်လမ်းများကို ရှာဖွေပါ။';

  @override
  String get dil => 'ဘာသာစကား *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'အသံစနစ်ထည့်သွင်းမှု အမှားအယွင်း- $e';
  }

  @override
  String get estetikOkumaTemalari => 'Aesthetic Reading Themes';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] သူ၏ပို့စ်တွင် မှတ်ချက်ပေးသည်- $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'စာပေနှင့် စိတ်ကူးစိတ်သန်း၏ ဒစ်ဂျစ်တယ်ကမ္ဘာ';

  @override
  String get vitrinIcerik => 'ပြခန်းနှင့် အကြောင်းအရာ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'အသံအပိုင်း- $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'စီမံခန့်ခွဲမှု မီနူး';

  @override
  String get ozelKoleksiyonlar => 'အထူးစုစည်းမှုများ';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Tag တစ်ခုရိုက်ပြီး Enter ခေါက်ပါ။';

  @override
  String badgeResetHatasiE(Object e) {
    return 'တံဆိပ်ပြန်လည်သတ်မှတ်ခြင်း အမှား- $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - အခန်းသစ်။';
  }

  @override
  String get characterThoughts => 'ဇာတ်ကောင် အတွေးများ';

  @override
  String get userprofilepic => 'အသုံးပြုသူပရိုဖိုင်ပုံ';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. အခန်း';
  }

  @override
  String hataOlustu(String error) {
    return 'အမှားဖြစ်သွားသည်- $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName ဆွေးနွေးချက် - Codex';
  }

  @override
  String get fiyatUsd => 'ဈေးနှုန်း (\$ USD)';

  @override
  String get gunBatimi => 'နေဝင်ချိန်';

  @override
  String get netKazanc => 'အသားတင်ဝင်ငွေများ';

  @override
  String get onceAnalizEderim => 'ငါအရင်ဆုံးခွဲခြမ်းစိတ်ဖြာတယ်။';

  @override
  String get kapiCalma => 'တံခါးခေါက်ခြင်း။';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'တံခါးများအားလုံးပိတ်သွားသောအခါ ပြတင်းပေါက်များမှ ကြယ်များ လင်းလက်လာသည်။';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet။ Bitte überprüfen Sie Ihren Posteingang။';

  @override
  String get str45Yas => 'အသက် 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'သင့်လက်ကျန်ငွေကို ခြေရာခံပြီး သင့်ငွေပေးချေမှုတောင်းဆိုချက်များကို စီမံပါ။';

  @override
  String get kapagiDegistir => 'အဖုံးကို အစားထိုးပါ။';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple အကောင့်ဝင်ခြင်း အမှား- $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'ပရိုဖိုင် အပြည့်အစုံကို သိမ်းဆည်းရာတွင် အမှားအယွင်းရှိနေသည်- $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> AuthScreen ပြန်ပို့ခြင်း';

  @override
  String get abonelereOzelAvantajlar =>
      'စာရင်းသွင်းသူများအတွက် အထူးအားသာချက်များ';

  @override
  String get cinsiyetDagilimi => 'GENDER ဖြန့်ဝေခြင်း။';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎မှတ်ချက်များနှင့်ပရိုဖိုင်တွင်တောက်ပသောအထူး Boss တံဆိပ်';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'ကစားသမားဖယ်ရှားမှု အမှား- $e';
  }

  @override
  String get youCanCreateReading =>
      'သင့်ပရိုဖိုင် သို့မဟုတ် စူးစမ်းလေ့လာရေးကဏ္ဍမှ စာဖတ်စာရင်းများကို ဖန်တီးနိုင်သည်။ အခြားအသုံးပြုသူများနှင့် မျှဝေရန် ဆောင်ပုဒ်စုစည်းမှုများကို တည်ဆောက်ပါ (ဥပမာ၊';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'တည်းဖြတ်သူအား တင်ရာတွင် အမှားအယွင်း- $e';
  }

  @override
  String get yazarStudyosu => 'စာရေးဆရာ စတူဒီယို';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'သင့်ဒေတာကို မည်ကဲ့သို့ လုပ်ဆောင်ကြောင်း လေ့လာပါ။';

  @override
  String get yoneticiPaneliCodex => 'စီမံခန့်ခွဲရေးအဖွဲ့ - Codex';

  @override
  String get aliciBulunamadi => 'ဝယ်သူကိုမတွေ့ပါ။';

  @override
  String get buHikayeyiVeDiger =>
      'ဤဇာတ်လမ်းနှင့် အခြားအခန်းများကို ဖတ်ရန်၊ သင်၏ Codex အကောင့်သို့ ဝင်ရောက်ပါ။';

  @override
  String get hikayeSayfasindaki => '👑 ဇာတ်လမ်းစာမျက်နှာတွင်';

  @override
  String get epostaniziDogrulayin => 'သင်၏အီးမေးလ်ကိုအတည်ပြုပါ။';

  @override
  String get yanitAlinamadi => 'တုံ့ပြန်မှု မရရှိခဲ့ပါ။';

  @override
  String paylasimHatasiE(Object e) {
    return 'မျှဝေမှု အမှား- $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'စာရင်းသွင်းမှု ဆက်တင်များကို စီမံပါ။';

  @override
  String bolumI1(Object i) {
    return 'အပိုင်း $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'ချတ်အင်ဂျင်ကို စတင်၍မရပါ။ ကျေးဇူးပြု၍ အပလီကေးရှင်းကိုပိတ်ပြီး ဖွင့်ခြင်းဖြင့် ထပ်စမ်းကြည့်ပါ။';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug- providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium သည် လစဉ်စာရင်းသွင်းခြင်းဖြင့် အောက်ပါအကျိုးကျေးဇူးများကို ပေးဆောင်သည်-\\n\\n• ကြော်ငြာမပါသော အတွေ့အကြုံ\\n• 45 Codex Coins လစဉ်\\n• သင့်ပရိုဖိုင်နှင့် မှတ်ချက်များရှိ အထူးပရီမီယံတံဆိပ်\\n\\nစာရင်းသွင်းမှုကို Google Play မှတဆင့် စီမံခန့်ခွဲပါသည်။';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado အီးမေးလ်။ စစ်ဆေးရန် ဆူ caixa de entrada';

  @override
  String get francais => 'ပြင်သစ်';

  @override
  String get yetersizCodexCoinBakiyesi => 'Codex Coin လက်ကျန်ငွေ မလုံလောက်ပါ။';

  @override
  String get bolumdekiDigerOkurlar => 'အပိုင်းရှိ အခြားစာဖတ်သူများ';

  @override
  String get kategorisiz => 'အမျိုးအစားခွဲခြားထားခြင်းမရှိပါ။';

  @override
  String get yasGruplari => 'အသက်အရွယ်အုပ်စုများ';

  @override
  String get monthlySubscriptionFeeCodex => 'လစဉ်စာရင်းသွင်းခ (Codex Coin)-';

  @override
  String get isaret => 'လက္ခဏာ';

  @override
  String get parazitFiltresi => 'Noise Filter';

  @override
  String paragrafIndex1(int index) {
    return 'စာပိုဒ် #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wen Sie သည် Ihrem Posteingang sehen ရှိ E-Mail nicht သေဆုံးသည်၊ überprüfen Sie သည် Ihren **Spam/Junk-Ordner** ကို ကိုက်သည်။';

  @override
  String get dengeliAkis => '🟢 Balanced Flow';

  @override
  String get okumaEkranindaBirMetin =>
      'စာဖတ်ခြင်းစခရင်တွင်၊ ၎င်းကို ကြာရှည်စွာနှိပ်ခြင်းဖြင့် စာသားတစ်ပိုင်းကို ရွေးပါ။';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'ဇာတ်လမ်းအသေးစိတ်စာမျက်နှာရှိ ဒေါင်းလုဒ်ခလုတ်ကို နှိပ်ခြင်းဖြင့် ဇာတ်လမ်းကို သင့်စက်ပစ္စည်းတွင် သိမ်းဆည်းနိုင်ပါသည်။ ဒေါင်းလုဒ်လုပ်ထားသော ဇာတ်လမ်းများကို အင်တာနက်ချိတ်ဆက်မှုမရှိဘဲ ဖတ်နိုင်သည်။ စာကြည့်တိုက် > ဒေါင်းလုဒ်များ တက်ဘ်မှ သင်ဒေါင်းလုဒ်လုပ်ထားသော ဇာတ်လမ်းများအားလုံးကို သင် ဝင်ရောက်ကြည့်ရှုနိုင်ပါသည်။';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'တိုက်ရိုက်ထုတ်လွှင့်မှု အမှားကို လိုက်နာပါ- $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'အခြေအနေကို ခွဲခြမ်းစိတ်ဖြာပြီး ဘာကြောင့်လဲဆိုတာ နားလည်အောင် ကြိုးစားပါ။';

  @override
  String get ilkYorumuSenYaz => 'မှတ်ချက်ပေးသူ ပထမဆုံးဖြစ်ပါစေ။ ✨';

  @override
  String get erisimi => 'ဝင်ရောက်ခွင့်';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'အထောက်အထားစစ်ဆေးခြင်း အမှား- $e';
  }

  @override
  String get eBasin => 'နှိပ်ပါ။';

  @override
  String get kaydetVeUygula => 'သိမ်းဆည်းပြီး အသုံးချပါ။';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount မှတ်ချက်';
  }

  @override
  String get biyografiHakkimda => 'အတ္ထုပ္ပတ္တိ / ငါ့အကြောင်း';

  @override
  String get kararlilikVeGuc => 'ဆုံးဖြတ်ချက်နှင့် ခွန်အား';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'ဇာတ်လမ်းကို အစောပိုင်းအဆင့်တွင် ပံ့ပိုးပြီး အထူးအခွင့်အရေးများ ရယူလိုက်ပါ။';

  @override
  String get characteranalysis => 'characterAnalysis';

  @override
  String get edebiEstetikYaziTipleri => 'စာပေနှင့် အလှအပဆိုင်ရာ ဖောင့်များ';

  @override
  String paragraphsidxviews(Object idx) {
    return 'စာပိုဒ်.$idx.အမြင်များ';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) မိနစ် / အသုံးပြုသူ';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 စပိန် (Español)';

  @override
  String get pasif => 'Passive';

  @override
  String get studyodanCik => 'Studio မှ ထွက်မလား။';

  @override
  String get hedefKitleyiSecin => 'ပစ်မှတ်ပရိသတ်ကို ရွေးချယ်ပါ။';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'ထိပ်တိုက်ရင်ဆိုင်တယ်၊ တိုက်ရိုက်စကားပြောတယ်။';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory. အရှည်ရလဒ်)';
  }

  @override
  String get takipEdiliyor => 'လိုက်နာနေပါသည်။';

  @override
  String get premiumAvantajlari => 'ပရီမီယံ အကျိုးကျေးဇူးများ';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'ကျွန်ုပ်တို့ အမှတ်အသားပြုထားသော နေရာများကို နှိပ်ခြင်းဖြင့် သင်ချက်ချင်း စတင်ရေးသားနိုင်ပါသည်။';

  @override
  String get isminiSuAnGeri => 'မင်းနာမည်ကို အခုချက်ချင်းပြန်ရနိုင်တယ်။';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(အကြိုက်များ) အကြိုက်များ';
  }

  @override
  String get henuzYeniBirAktivite => 'လှုပ်ရှားမှုအသစ်တွေတော့ မရှိသေးပါဘူး။';

  @override
  String get str3544Yas => '၃၅ - ၄၄ နှစ်';

  @override
  String get francais1 => '🇫🇷 Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'သင့်အခန်းများကို ပုံမှန်ထုတ်ဝေခြင်းနှင့် သင့်စာဖတ်သူများ၏မှတ်ချက်များကို တုံ့ပြန်ခြင်းသည် သင့်ဇာတ်လမ်း၏ရှာဖွေတွေ့ရှိမှုနှုန်းကို 60% တိုးစေသည်။';

  @override
  String get gecersizDugum => 'မမှန်ကန်သော Node';

  @override
  String get okuyucuSayfasi => 'စာဖတ်သူ စာမျက်နှာ';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll error: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'အမျိုးအစားအမည်ပြောင်းပါ။';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'အတည်ပြုအီးမေးလ်ကို ပြန်ပို့ပါ။';

  @override
  String get authorispremium => 'စာရေးသူIsPremium';

  @override
  String get llBeDirectedTo => 'Coin Store သို့ ညွှန်ပြပါမည်။';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'စီမံခန့်ခွဲသူအကန့်ကို စနစ်စီမံခန့်ခွဲသူများသာ ရနိုင်ပါသည်။ ဤစာမျက်နှာကို ဝင်ရောက်ကြည့်ရှုရန် သင့်တွင် ခွင့်ပြုချက်မရှိပါ။';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'အသုံးပြုသူပို့စ်များကို ရယူရာတွင် အမှားအယွင်းရှိသည်- $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ လွန်ခဲ့သော ၃၆၅ နှစ်';
  }

  @override
  String get paragraphindex => 'စာပိုဒ်အညွှန်း';

  @override
  String get yeniPaketEkle => 'ပက်ကေ့ခ်ျအသစ်ထည့်ပါ။';

  @override
  String get coin => 'အကြွေစေ့';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'reels ဖော်မတ်ဖြင့် ဇာတ်လမ်းများ၏ အထူးခြားဆုံး ကိုးကားချက်များနှင့် အသံနမူနာများကို ကြည့်ရှုနားဆင်ပါ။';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName သည် ဇာတ်လမ်းအသစ်ကို ထုတ်ဝေခဲ့သည်- $authorName';
  }

  @override
  String get buycoins => 'Coins ဝယ်ပါ။';

  @override
  String get henriFrancais => 'ဟင်နရီ (ဖရန်စစ်)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'စနစ်စီမံခန့်ခွဲမှုနှင့် ထိန်းချုပ်ရေးစခန်း';

  @override
  String get hikayeBulunamadi => 'ဇာတ်လမ်းမတွေ့ပါ။';

  @override
  String get italyancaIt => 'အီတလီ (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'ဝင်ငွေ အကြံပြုချက်- သင်၏ ပြောင်းလဲနှုန်းသည် $conversionRate.toStringAsFixed(1)% ဖြစ်သည်။ အသားတင်ဝင်ငွေ 60% နီးပါးမြှင့်တင်ရန် အခန်းစျေးနှုန်းကို 5 မှ 8 ဒင်္ဂါးပြားမှ ချိန်ညှိရန် စဉ်းစားပါ။';
  }

  @override
  String get karakterAdiYazipEnter =>
      'စာလုံးအမည်ကို ရိုက်ထည့်ပြီး Enter ခေါက်ပါ။';

  @override
  String get arapca => '🇸🇦 အာရဗီ (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return '$price ဒင်္ဂါးများဖြင့် အခန်းများအားလုံးကို လော့ခ်ဖွင့်လိုပါသလား။ (20% လျှော့စျေး!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'စတူဒီယို - Codex ရေးသားခြင်း။';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'စကားဝှက်ကို ဖန်တီး၍မရပါ- $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice အကြွေစေ့/အခန်း';
  }

  @override
  String get bildirimlerCodex => 'အသိပေးချက်များ - Codex';

  @override
  String get okumaModuTercihi => 'စာဖတ်ခြင်းမုဒ် ဦးစားပေး';

  @override
  String get ilkBolumeTiklaVe =>
      'ပထမအခန်းကို နှိပ်ပြီး သင့်ဇာတ်လမ်းကို စတင်ပြောပြပါ။';

  @override
  String get istatistik => 'စာရင်းအင်းများ';

  @override
  String get suresiDoldu => 'သက်တမ်းကုန်သွားပြီ';

  @override
  String get epostaGonder => 'အီးမေးလ်ပို့ပါ။';

  @override
  String get newProfileFrameUnlocked =>
      'ပရိုဖိုင်ဘောင်အသစ်ကို လော့ခ်ဖွင့်လိုက်ပါပြီ။';

  @override
  String get coinMagazasiCodex => 'အကြွေစေ့အရောင်းဆိုင် - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.အရှည်ကို စုစည်းမှုတွင် ထည့်ထားသည်။';
  }

  @override
  String get sistemDuyurusu => 'စနစ်ကြေငြာချက်';

  @override
  String get hikayeOzeti => 'ဇာတ်လမ်းအကျဉ်းချုပ်';

  @override
  String get spirituel => 'ဝိညာဉ်ရေးရာ';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex ဒင်္ဂါးပြားများကို သင့်အကောင့်သို့ လစဉ် အလိုအလျောက် ပေါင်းထည့်ပါသည်။';

  @override
  String get henuzCody => 'Cody မဟုတ်သေးဘူး။';

  @override
  String get sagUstMenudekiCekmece => 'ညာဘက်အပေါ်ထောင့်ရှိ အံဆွဲမီနူးမှ';

  @override
  String get oGeceSokakLambalari =>
      'အဲဒီညက လမ်းမီးတွေ ဘယ်တော့မှ မထွက်ဘူး။ ဒါပေမယ့် အမှောင်ထုက အရင်ကထက် ပိုပြင်းထန်လာတယ်။ ဘာကိုစောင့်နေမှန်းမသိဘူး...';

  @override
  String get ingilizceEnglish => '🇬🇧 အင်္ဂလိပ်';

  @override
  String get goToProfileSettings1 =>
      'သင့်အကောင့်ကို အပြီးတိုင်ဖျက်ရန် ပရိုဖိုင် > ဆက်တင်များ > အကောင့်စီမံခန့်ခွဲမှုသို့ သွားပါ။ စကားဝှက်ကို အတည်ပြုရန် လိုအပ်ပါသည်။ ဤလုပ်ဆောင်ချက်ကို ပြန်ပြင်၍မရပါ၊ သင်၏ဇာတ်လမ်းများ၊ မှတ်ချက်များနှင့် ဒေတာအားလုံးကို အပြီးအပိုင် ဖယ်ရှားပါမည်။';

  @override
  String get birDildeYazinTek =>
      'ဘာသာစကားတစ်ခုတည်းဖြင့် ရေးသားပြီး ကလစ်တစ်ချက်နှိပ်ရုံဖြင့် ဘာသာစကားအားလုံးသို့ အလိုအလျောက်ပြန်ဆိုပါမည်။';

  @override
  String get yourPremiumMembershipIs =>
      'သင်၏ ပရီမီယံအဖွဲ့ဝင်ခြင်းမှာ အသက်ဝင်ပါသည်။';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'ပရိုဖိုင်ပုံရွေးချယ်မှု အမှား- $e';
  }

  @override
  String get editorunSeckileri => 'အယ်ဒီတာရွေးချယ်မှုများ';

  @override
  String get begeniOrani => 'ကြိုက်သလို အဆင့်သတ်မှတ်ပါ။';

  @override
  String get someChaptersInOriginal =>
      'မူရင်းစီးရီးဇာတ်လမ်းများတွင် အချို့အခန်းများကို လော့ခ်ချနိုင်သည်။ အကြွေစေ့များကို သုံးစွဲခြင်းဖြင့် ၎င်းတို့ကို လော့ခ်ဖွင့်နိုင်ပါသည်။ လော့ခ်ချထားသောအခန်းကို နှိပ်သောအခါ လိုအပ်သော အကြွေစေ့ပမာဏကို ပြသသည်။ မင်းမလုပ်ရင်';

  @override
  String get kaderiniSec => 'သင့်ကံကြမ္မာကို ရွေးချယ်ပါ။';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'အကြောင်းကြားချက်သိမ်းဆည်းမှု အမှား- $e';
  }

  @override
  String get yazarBulunamadi => 'စာရေးသူ မတွေ့ပါ။';

  @override
  String get diplomatikBirSekildeCozum => 'သံတမန်နည်းအရ အဖြေရှာမယ်။';

  @override
  String userProfileSyncError(Object e) {
    return '❌ အသုံးပြုသူပရိုဖိုင် စင့်ခ်လုပ်ခြင်း အမှား- $e';
  }

  @override
  String get hizliEmojiEkle => 'အမြန် အီမိုဂျီ ထည့်ပါ';

  @override
  String get latestversion => 'နောက်ဆုံးထွက်ဗားရှင်း';

  @override
  String get buKanalUygulamaIci =>
      'ဤချန်နယ်သည် အက်ပ်အတွင်းသတိပေးချက်များအတွက်ဖြစ်သည်။';

  @override
  String get kilicDogrudanVeGuclu => 'ဓား - တိုက်ရိုက်နှင့် အစွမ်းထက်သည်။';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ အသုံးပြုသူပရိုဖိုင်ကို ဖွင့်ရာတွင် အမှားအယွင်းရှိသည်- $e';
  }

  @override
  String get suresiz => 'အကန့်အသတ်မရှိ';

  @override
  String get duyurular => 'ကြေညာချက်များ';

  @override
  String get bilinmeyenYazar => 'အမည်မသိ စာရေးသူ';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'သင့်ပရိုဖိုင်စာမျက်နှာ သို့မဟုတ် စူးစမ်းလေ့လာရေးကဏ္ဍမှ စာဖတ်စာရင်းများကို ဖန်တီးနိုင်သည်။ အကြောင်းအရာအလိုက် စာရင်းများကို သင်ပြင်ဆင်နိုင်ပြီး ၎င်းတို့ကို အခြားအသုံးပြုသူများနှင့် မျှဝေနိုင်သည် (ဥပမာ။';

  @override
  String get gizliSehir => 'လျှို့ဝှက်မြို့';

  @override
  String get toUpdateYourUsername =>
      'သင်၏အသုံးပြုသူအမည်၊ ကိုယ်ရေးအကျဉ်း၊ ပရိုဖိုင်ဓာတ်ပုံနှင့် မျက်နှာဖုံးပုံတို့ကို အပ်ဒိတ်လုပ်ရန်။';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount အကြွေစေ့';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'သစ်ပင်တွေဆီက ထူးဆန်းတဲ့အသံတွေက မင်းကို ကြောက်လန့်စေတယ်။ မင်းဘာလုပ်မှာလဲ။';

  @override
  String get kesfetCodex => 'ရှာဖွေပါ - Codex';

  @override
  String get cevriliyor => 'ဘာသာပြန်နေသည်...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned ဒင်္ဂါးပြားများ';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'ဈေးနှုန်း ($currencySym)';
  }

  @override
  String get grossCoins => 'စုစုပေါင်းဒင်္ဂါးပြားများ';

  @override
  String get linkDeRedefinicoEnviado =>
      'အီးမေးလ်ကို အဓိပ္ပါယ်ဖွင့်ဆိုရန် လင့်ခ်။ စစ်မှန်ကြောင်း o spam ။';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'ချစ်ခင်ရသူတွေနဲ့ အေးချမ်းတဲ့ဘဝ';

  @override
  String get immersifKaydirma => 'ရေမြုပ် Shift';

  @override
  String get platformPayi30 => 'ပလပ်ဖောင်းမျှဝေမှု (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.ပထမ အသွင်အပြင်- $l10n';
  }

  @override
  String get issizSahil => 'သဲကန္တာရ';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'ပရိုဖိုင်_ပုံ_$currentUserId';
  }

  @override
  String get kagit => '📄 စက္ကူ';

  @override
  String get ozetHizliAksiyon => 'အကျဉ်းချုပ်နှင့် မြန်ဆန်သောလုပ်ဆောင်ချက်';

  @override
  String get profilEkraninizda => 'သင့်ပရိုဖိုင်မျက်နှာပြင်ပေါ်တွင်';

  @override
  String get enCokBegeniAlan => 'အနှစ်သက်ဆုံး စာရေးဆရာများ';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'အစုလိုက် မက်ဆေ့ချ်';

  @override
  String get ask => '#အချစ်';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - စီမံပါ - Codex';
  }

  @override
  String get silindi => ']!) (ဖျက်ထားသည်)';

  @override
  String get etkilesim => 'အပြန်အလှန်ဆက်သွယ်မှု';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'သင့်တွင် ထုတ်ဝေထားသော သတင်းတစ်ပုဒ် မရှိပါ။ Cody လည်း အမှီအခိုကင်းပါတယ်။';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'ခလုတ်ကို အသုံးပြု၍ သင်အလိုရှိသော မည်သည့်စာရေးဆရာကိုမဆို ဖိတ်ကြားနိုင်ပါသည်။';

  @override
  String get platformOzeti => 'ပလပ်ဖောင်းအကျဉ်းချုပ်';

  @override
  String get sessizOkumaOdasiSilent => 'အသံတိတ်စာဖတ်ခန်း (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'မင်္ဂလာပါ၊ ငါ $characterName ပါ။ ဒါ ငါ့အသံ။';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'ပရိုဖိုင် > ဆက်တင်များ > ဘာသာစကား ကဏ္ဍတွင် တူရကီ၊ အင်္ဂလိပ် သို့မဟုတ် အခြား ပံ့ပိုးပေးထားသော ဘာသာစကားများကြားတွင် အပလီကေးရှင်းဘာသာစကားကို သင်ပြောင်းနိုင်သည်။';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 ရက်စာဖတ်ခြင်းဇယား';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'ရုရှား (RU)';

  @override
  String get str2534Yas => '25 - 34 နှစ်';

  @override
  String get sikSorulanSorular => 'အမေးများသောမေးခွန်းများ';

  @override
  String get sicakKumlarVeUcsuz =>
      'ပူနွေးသောသဲများနှင့် အဆုံးမဲ့ပင်လယ်... မိုးကုပ်စက်ဝိုင်းပေါ်တွင် ပုံသဏ္ဌန်တစ်ခုရှိသည်။';

  @override
  String get toplamOkunma => 'စုစုပေါင်းဖတ်ရှုမှု';

  @override
  String genderprofiledata(Object profileData) {
    return '- လိင်=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'စာရေးဆရာထံ စာရင်းသွင်းရန်၊ Codex မိုဘိုင်းအက်ပ်မှတစ်ဆင့် စာရင်းသွင်းပါ။';

  @override
  String get tiktokKullaniciAdi => 'TikTok အသုံးပြုသူအမည်';

  @override
  String get kapali => 'ပိတ်ထားသည်။';

  @override
  String get kapakResmiIcin169 =>
      'မျက်နှာဖုံးပုံအတွက်၊ 16:9 အချိုး (Widescreen) (ဥပမာ 1920x1080px) ဖြင့် မြင့်မားသော resolution ရုပ်ပုံတစ်ပုံကို ရွေးချယ်ရန် အကြံပြုအပ်ပါသည်။';

  @override
  String get emelKadin => 'Emel (အမျိုးသမီး)';

  @override
  String get esyazar => 'ပူးတွဲရေးသားသူ';

  @override
  String get profilepic => 'ပရိုဖိုင်ပုံ';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen တွင် အသုံးပြုသူကောင်တာကို အပ်ဒိတ်လုပ်ရန် မအောင်မြင်ပါ- $e';
  }

  @override
  String get onYourProfileScreen => 'သင့်ပရိုဖိုင်မျက်နှာပြင်တွင်၊ နှိပ်ပါ။';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'ထုတ်လွှင့်မှု အကြံပြုချက်- စာဖတ်သူများ၏ %$completionRate သည် စာအုပ်ကို အဆုံးအထိ ဖတ်သည်။ ပထမအခန်းများတွင် သင် cliffhanger (စူးစမ်းလိုစိတ်ရှိမှုဒြပ်စင်) နှုန်းများကို အားကောင်းစေနိုင်သည်။';
  }

  @override
  String get yeniEklenenler => 'အသစ်ထည့်ထားသည်။';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu အီးမေး para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'စာရေးဆရာများသည် ၎င်းတို့၏သော့ခတ်ထားသောအခန်းများမှ အကြွေစေ့ဝင်ငွေဝေစုကို ငွေအစစ်အဖြစ်သို့ ပြောင်းလဲနိုင်သည်။ သင့် Wallet ဖန်သားပြင်တွင်၊ သင့်စုစုပေါင်းဝင်ငွေများ၊ အခွန်နုတ်ယူမှုများနှင့် အသားတင်ဝင်ငွေများကို သင်တွေ့မြင်နိုင်ပါသည်။ အနိမ့်ဆုံးအဆင့်သို့ ရောက်သည်နှင့် သင်သည် ငွေထုတ်ရန် တောင်းဆိုချက်ကို တင်သွင်းနိုင်သည်။';

  @override
  String get enCokYorumAlan => 'မှတ်ချက်အများစုရှိသော စာရေးဆရာများ';

  @override
  String get abonelik => 'စာရင်းသွင်းခြင်း။';

  @override
  String get tekrarGonderSecondss => 'ပြန်ပို့ပါ (စက္ကန့်ပိုင်း)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store မှ လုံခြုံသောငွေပေးချေမှု (StoreKit)';

  @override
  String get cince => '🇨🇳 တရုတ် (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'ဂုဏ်ယူပါသည်။ သင်သည် $widget.storyTitle ၏တရားဝင် Angel Investor ဖြစ်လာပါပြီ။';
  }

  @override
  String get okumakIcinGirisYapin => 'ဝင်ရောက်ဖတ်ရန်';

  @override
  String get yayindanAl => 'ပြန်လည်ရယူပါ။';

  @override
  String get oglu => 'သား';

  @override
  String get stratejikOyunlarOynarim => 'ဗျူဟာဂိမ်းတွေ ကစားတယ်။';

  @override
  String tokenHatasiE(Object e) {
    return 'တိုကင်အမှား- $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'ဇာတ်ကောင်တစ်ခုစီအတွက် မတူညီသောအသံကို ရွေးချယ်ပါ။ TTS ကိုဖတ်နေစဉ်အတွင်း၊ တွဲထားသောအသံဖြင့် ဒိုင်ယာလော့များကို အလိုအလျောက်ဖတ်ပါမည်။';

  @override
  String get kizi => 'သမီး';

  @override
  String get hazirDegradeTemalari => 'Gradient အပြင်အဆင်အဆင်သင့်';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.အရှည်စာပိုဒ်';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'စာကြည့်တိုက်လည်ပတ်မှု အမှား- $e';
  }

  @override
  String get ayarlarCodex => 'ဆက်တင်များ - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'တိုးမြှင့်ခြင်းဖြင့် သင့်အသားတင်ဝင်ငွေကို 60% တိုးပေးပါ။';

  @override
  String get telifSecin => 'မူပိုင်ခွင့်ကို ရွေးပါ။';

  @override
  String get anaKategori => 'ပင်မအမျိုးအစား';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'ဥပမာ- အပိုင်းသစ်များကို 1 ပတ် စောစီးစွာ ဝင်ရောက်ကြည့်ရှုခွင့်၊ ဇာတ်ကောင်အမည်ပေးပိုင်ခွင့်...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'ငွေလဲနှုန်း ထုတ်ယူမှု အမှား- $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'ပလပ်ဖောင်း အမှားအယွင်း (ဂီတ): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper- စတင်ခြင်း 15s ပြီးနောက် အချိန်ကုန်သွားသည်။';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'option ကိုသုံးပါ။ သင်ပိတ်ဆို့ထားသော အသုံးပြုသူများကို ဆက်တင်များ > ပိတ်ဆို့ထားသော အသုံးပြုသူများတွင် စီမံခန့်ခွဲနိုင်ပါသည်။';

  @override
  String get okunmaOrani => 'စာဖတ်နှုန်း';

  @override
  String get brutKazanc => 'စုစုပေါင်းဝင်ငွေများ';

  @override
  String get amerikaBirlesikDevletleri => 'ယူအက်စ်';

  @override
  String get kullaniciAdinizi2Haftada =>
      'သင့်အသုံးပြုသူအမည်ကို 2 ပတ်တစ်ကြိမ် ပြောင်းလဲနိုင်ပါသည်။ သင့်နာမည်ဟောင်းကို ၂ ပတ်အတွင်း ပြန်ရနိုင်ပါတယ်။';

  @override
  String get cormorantGaramond => 'Cormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'အကြောင်းကြားချက် ဝန်ဆောင်မှု အမှား- $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'အီးမေးလ်ကို အောင်မြင်စွာ အတည်ပြုပြီးပါပြီ။';

  @override
  String get kufur2 => 'ကတိသစ္စာ ၂';

  @override
  String get telifHakki => 'မူပိုင်ခွင့်';

  @override
  String get konumSehir => 'တည်နေရာ/မြို့';

  @override
  String get gorselYuklenemedi => 'ပုံအား တင်ရန် မအောင်မြင်ပါ။';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'အပိုင်းများထွက်ရှိခြင်း သို့မဟုတ် မှတ်တမ်းတင်ထားခြင်းမရှိသေးပါ။';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen- စစ်ဆေးရန် လိုအပ်ချက်များ မအောင်မြင်ပါ သို့မဟုတ် အချိန်ကုန်သွားသည်- $e';
  }

  @override
  String get tartismalarCodex => 'ဆွေးနွေးချက်များ - Codex';

  @override
  String get yazarlikAraclari => 'စာရေးကိရိယာများ';

  @override
  String get kapi => 'တံခါး';

  @override
  String get birArkadasinSeniHayal =>
      'သူငယ်ချင်းတစ်ယောက်က သင့်ကို စိတ်ပျက်စေတယ်။ ဘာပဲလုပ်လုပ်';

  @override
  String get okurunSecimineGoreVaracagi =>
      'စာဖတ်သူ၏ရွေးချယ်မှုအပေါ် မူတည်၍ မတူညီသောအဆုံးသတ် 2 ခုရေးပါ။';

  @override
  String get coinSales => 'Coin & အရောင်း';

  @override
  String get ucretsizEser => 'အခမဲ့အလုပ်';

  @override
  String hataOlustuE1(Object e) {
    return 'အမှားဖြစ်သွားသည်- $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'နောက်မှပြန်တွေ့မယ်။ 👋';

  @override
  String get iletisim => 'ဆက်သွယ်ရန်';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'ဓာတ်ပုံ အပ်လုဒ် အမှားအယွင်း- $e';
  }

  @override
  String get telifHakkiLisansi => 'မူပိုင်ခွင့်လိုင်စင်';

  @override
  String get muzikBittiVeDurdu => 'သီချင်းက ပြီးပြီး ရပ်သွားတယ်။';

  @override
  String get altMenudeki => 'submenu ထဲမှာ';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'zum Zurücksetzen အီးမေးလ် gesendet ကို လင့်ခ်ချိတ်ပါ။ Bitte Spam-Ordner prüfen။';

  @override
  String get bilinmeyenKullanici => 'အမည်မသိအသုံးပြုသူ';

  @override
  String get seninleEtkilesimeGecti => 'သင်နှင့် ဆက်ဆံခဲ့သည်။';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATE- $formatDate(ဒေတာ[';
  }

  @override
  String get str1317Yas => '၁၃ - ၁၇ နှစ်';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'ခလုတ်ကိုနှိပ်ခြင်းဖြင့် ဇာတ်လမ်းကို သင့်ဒစ်ဂျစ်တိုက်သို့ ထည့်နိုင်သည်။ သင့်စာကြည့်တိုက်တွင် အပိုင်းနှစ်ပိုင်းပါဝင်သည်- Reading List (သင်သိမ်းဆည်းထားသည့် ဇာတ်လမ်းများ) နှင့် ဒေါင်းလုဒ်များ (အော့ဖ်လိုင်းဖတ်ရန်အတွက် သင်ဒေါင်းလုဒ်လုပ်ထားသည့် ဇာတ်လမ်းများ)။';

  @override
  String get paraCekmeTalepleri => 'ငွေထုတ်ရန်တောင်းဆိုမှုများ';

  @override
  String get silver1 => 'ငွေရောင်';

  @override
  String get basliksiz => 'ခေါင်းစဉ်တပ်မထား';

  @override
  String get enCokBegenilenler => 'အကြိုက်ဆုံး';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'စတိုးဆိုင် အမှား- $response.error';
  }

  @override
  String get tanitimlar => '🎬 ပရိုမိုးရှင်း';

  @override
  String get ortakYazarAraEkle => 'ပူးတွဲရေးသားသူများကို ရှာဖွေပြီး ထည့်ပါ။';

  @override
  String get yazarlikStudyosu => 'စာရေးခြင်းစတူဒီယို';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'အခြေအနေကို သံတမန်နည်းအရ ဖြေရှင်းဖို့ ကြိုးစားမယ်။';

  @override
  String get ozelLinkBasligi => 'စိတ်ကြိုက်လင့်ခ်ခေါင်းစဉ်';

  @override
  String get okuyucuReaksiyonlariDuygu => 'စာဖတ်သူ၏ တုံ့ပြန်မှုများ (EMOTION)';

  @override
  String profileInitErrorE(Object e) {
    return 'ပရိုဖိုင် init အမှား- $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'ပံ့ပိုးကူညီမှု လုပ်ငန်းစဉ် မပြီးမြောက်နိုင်ပါ။ ဘဏ္ဍာငွေ မလုံလောက်မှု ရှိနိုင်သည်။';

  @override
  String get hikayeyiYayinla => 'ဇာတ်လမ်းကိုထုတ်ဝေပါ။';

  @override
  String durdurmaHatasiE(Object e) {
    return 'ရပ်ရန် အမှား- $e';
  }

  @override
  String get yazarTavsiyesi => 'စာရေးသူ ထောက်ခံချက်';

  @override
  String get henuzBirOrtakYazar => 'တွဲဖက်စာရေးဆရာများ မထည့်ရသေးပါ။';

  @override
  String get abonelikAppStoreUzerinden =>
      'စာရင်းသွင်းမှုကို App Store မှတဆင့် စီမံခန့်ခွဲပါသည်။ သက်တမ်းကုန်ဆုံးရက်မတိုင်မီ အနည်းဆုံး 24 နာရီ မပယ်ဖျက်ပါက ၎င်းသည် အလိုအလျောက်သက်တမ်းတိုးမည်ဖြစ်သည်။';

  @override
  String get maraton => 'မာရသွန်';

  @override
  String get characterdescription => 'အက္ခရာဖော်ပြချက်';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'ဇာတ်ကောင်သည် ရဲတိုက်ဟောင်းထဲသို့ ဝင်သင့်သလား သို့မဟုတ် တောထဲသို့ လွတ်မြောက်သင့်သလား။';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'ပထမဆုံး မက်ဆေ့ခ်ျပို့ခြင်းဖြင့် စကားဝိုင်းကို စတင်ပါ။';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'မအိပ်ခင် လျှို့ဝှက်ဆန်းကြယ် နှင့် သည်းထိတ်ရင်ဖိုဇာတ်လမ်းများ';

  @override
  String get yayinlananHikayeler => 'ထုတ်ဝေထားသော ဇာတ်လမ်းများ';

  @override
  String get newprofileimage => 'ပရိုဖိုင်ပုံအသစ်';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'အဆင့် $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'option ကိုသုံးပါ။ သင့်ကိုးကားချက်ကို ဇာတ်လမ်းအဖုံးဖြင့် စတိုင်ကျသော ရုပ်ပုံအဖြစ် ဖန်တီးမည်ဖြစ်ပြီး ၎င်းကို ဆိုရှယ်မီဒီယာတွင် မျှဝေနိုင်ပါသည်။';

  @override
  String get cokDilliDuyuruSistemi => 'ဘာသာစကားမျိုးစုံ ကြေငြာချက်စနစ်';

  @override
  String get okumaDeneyiminiziBirUst =>
      'သင်၏စာဖတ်ခြင်းအတွေ့အကြုံကို နောက်တစ်ဆင့်သို့ ယူဆောင်သွားပါ။';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories ဇာတ်လမ်း • $stories(နောက်လိုက်များ) Followers';
  }

  @override
  String get hizliAtlanan => '⚡ အမြန်ကျော်ပါ။';

  @override
  String get profilCodex => 'ကိုယ်ရေးအကျဉ်း - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Aesthetic Reading Themes နှင့် Pastel မုဒ်များ';

  @override
  String usernameprofiledata(Object profileData) {
    return '- အသုံးပြုသူအမည်=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'အလုပ်စျေးနှုန်း ဆက်တင်များ';

  @override
  String get askinBinbirTonu => 'အချစ်အရိပ်တစ်ထောင်';

  @override
  String get fransizcaFr => 'ပြင်သစ် (FR)';

  @override
  String get kaldir => 'ဖယ်ရှားပါ။';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] ရှိုးကေ့စ်- $lang / ၅';
  }

  @override
  String get premiumprovider => 'ပရီမီယံဝန်ဆောင်မှုပေးသူ';

  @override
  String get secenekA => 'ရွေးချယ်စရာ A';

  @override
  String get incele => 'သုံးသပ်ချက်';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para အီးမေးလ်။ Verifique sua caixa de entrada (e pasta de spam) e clique no link';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'ဆွေးနွေးမှုများသည် ရပ်ရွာအဖွဲ့ဝင်များအကြောင်း ဇာတ်လမ်းများ သို့မဟုတ် အထွေထွေအကြောင်းအရာများကို ပို့စ်တင်နိုင်သည့် ဖိုရမ်နယ်မြေဖြစ်သည်။ သင်သည် ပို့စ်များကို ဖန်တီးခြင်း၊ မှတ်ချက်ပေးခြင်း၊ ကြိုက်နှစ်သက်ခြင်းနှင့် အခြားသူများ၏ ပို့စ်များတွင် ပါဝင်နိုင်ပါသည်။';

  @override
  String get haftaninEnIyileri => 'အပတ်၏အကောင်းဆုံး';

  @override
  String get acikTema => 'အပြင်အဆင်ကိုဖွင့်ပါ။';

  @override
  String get turkiye => 'တူရကီ';

  @override
  String get sesli => 'အသံကျယ်တယ်။';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'မင်း ပိတ်မိနေတယ်လို့ မင်းထင်ခဲ့ပေမဲ့ အဆင့်မြင့် မြေအောက်မြို့တော်တစ်ခုမှာ မင်းကိုယ်မင်း တွေ့ခဲ့တယ်...';

  @override
  String get ispremiumonly => 'ပရီမီယံသာဖြစ်သည်။';

  @override
  String get enAktifAksam => 'အတက်ကြွဆုံး- ညနေ';

  @override
  String get gezinmekIcinYonTuslari => 'လမ်းညွှန်ရန် Arrow Keys/Spacebar';

  @override
  String get narrationBasariylaYuklendi =>
      'ဇာတ်ကြောင်းကို အောင်မြင်စွာ အပ်လုဒ်လုပ်ပါ။';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now(.millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'ပုံရွေးချယ်မှု အမှား- $e';
  }

  @override
  String get topluSistemMesaji1 => 'အစုလိုက်စနစ် မက်ဆေ့ဂျ်';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'စာပိုဒ်များ.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'နားထောင်မှု အမှားပြင်ဆင်သတ်မှတ်ခြင်း- $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'အမှတ်အသား ထည့်ထားသည်- $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Scaffold Loading Returning';

  @override
  String get kullaniciDilDagilimi => '🌐 အသုံးပြုသူဘာသာစကား ဖြန့်ဝေခြင်း။';

  @override
  String get hikayeninBirSonrakiBolumunde => 'ဇာတ်လမ်းမှာ ဘာတွေဆက်ဖြစ်မလဲ။';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'သင်သည် စာရေးဆရာ စာရင်းသွင်းစနစ်တွင် ပါဝင်နိုင်ပြီး သင့်စာဖတ်သူများထံမှ ပံ့ပိုးကူညီမှုရယူရန် သင့်လျှောက်လွှာကို တင်သွင်းနိုင်သည်။ သင်၏လျှောက်လွှာကို စီမံခန့်ခွဲသူများမှ ပြန်လည်စစ်ဆေးမည်ဖြစ်သည်။';

  @override
  String get bagimsizCody => 'လွတ်လပ်သော Cody';

  @override
  String konumHatasiE(Object e) {
    return 'တည်နေရာအမှား- $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'အပူမြေပုံအတွက် အပိုင်းကို ထုတ်ပြန်ခြင်းမရှိသေးပါ။';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'စကားဝှက်ပြန်လည်သတ်မှတ်ခြင်းလင့်ခ်ကို အီးမေးလ်သို့ ပေးပို့လိုက်ပါပြီ။ သင့်ဝင်စာပုံးနှင့် စပမ်းဖိုင်တွဲကို စစ်ဆေးပါ။';

  @override
  String get yazmayaDevamEtmekIcin => 'ဆက်လက်ရေးသားရန် နှိပ်ပါ။';

  @override
  String get yorumunuBegendi => 'မင်းရဲ့မှတ်ချက်ကို သဘောကျတယ်။';

  @override
  String get studyoAraclari => 'စတူဒီယိုတူးလ်များ';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'အမှောင်ကျလာပြီ၊ ပြင်ဆင်ထားရမယ်။';

  @override
  String get turkce => '🇹🇷 တူရကီ';

  @override
  String get yeniKoleksiyonOlustur => 'စုစည်းမှုအသစ် ဖန်တီးပါ။';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'ဂုဏ်ယူပါသည်။ တောနက်ထဲမှာ ပျောက်ဆုံးသွားတဲ့ ရတနာကို တွေ့ပြီး ချမ်းသာလာခဲ့တယ်။';

  @override
  String get yazarAbonesi => 'စာရေးသူ စာရင်းသွင်းသူ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'သင်ပိတ်ဆို့လိုသောအသုံးပြုသူ၏ပရိုဖိုင်စာမျက်နှာသို့သွားပါနှင့်မီနူးမှ';

  @override
  String get ozelLinkUrl => 'စိတ်ကြိုက်လင့်ခ် URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'စာကြည့်တိုက်စစ်ဆေးခြင်း အမှား- $e';
  }

  @override
  String get str1Bolum1 => 'အပိုင်း ၁';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase ကို စတင်ရန် မအောင်မြင်ပါ - အထောက်အထားကို ကျော်သွားခြင်း။';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] သင့်ပို့စ်ကို ကိုးကားထားသည်- $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'ဖျန်ဖြေသူ - အားလုံး ပျော်ရွှင်ကြပါစေ';

  @override
  String get turkceAhmetemel => 'တူရကီ (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex အသုံးပြုမှုစည်းမျဉ်းများနှင့် အသိုင်းအဝိုင်းလမ်းညွှန်ချက်များ။';

  @override
  String get coinGelir => 'အကြွေစေ့နှင့် ၀င်ငွေ';

  @override
  String get devamEtmekIcinRecord => 'ဆက်ရန်\\မှတ်တမ်း။';

  @override
  String get hazirlaniyor => 'ပြင်ဆင်နေသည်...';

  @override
  String get moderasyonBasvuru => 'MODERATION နှင့် APPLICATION';

  @override
  String get codexAiLetsYou =>
      'Codex AI သည် ဥာဏ်ရည်တုကို အသုံးပြု၍ ဇာတ်လမ်းဇာတ်ကောင်များနှင့် စကားပြောနိုင်စေပါသည်။ AI မော်ဒယ် (Codex AI 2B) သည် သင့်စက်ပေါ်တွင် လုံးလုံးလျားလျား အလုပ်လုပ်သည်၊ အင်တာနက် မလိုအပ်ဘဲ၊ သင့်ဒေတာသည် သင့်ဖုန်းကို ဘယ်တော့မှ မထားပါ။ ဇာတ်လမ်းအသေးစိတ်စာမျက်နှာမှ ဇာတ်ကောင်စကားပြောခန်းကို ဝင်ရောက်ကြည့်ရှုပါ။';

  @override
  String get iniKesfet => 'ရှာဖွေပါ။';

  @override
  String get platformIstatistikleri => 'ပလပ်ဖောင်းစာရင်းအင်းများ';

  @override
  String get charactername => 'ဇာတ်ကောင်အမည်';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'သင့်အကောင့်ကို အပြီးဖျက်ပါ။ ဤလုပ်ဆောင်ချက်ကို ပြန်ပြင်၍မရပါ။';

  @override
  String get sadeceAbonelerIcin => 'စာရင်းသွင်းသူများအတွက်သာ';

  @override
  String get buyuBilgiGuctur => 'မှော်ပညာသည် စွမ်းအားဖြစ်သည်။';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'မူရင်းစီးရီးဇာတ်လမ်းများတွင် အချို့အခန်းများကို လော့ခ်ချနိုင်သည်။ အကြွေစေ့များကို သုံးစွဲခြင်းဖြင့် ဤကဏ္ဍများကို သင်ဖွင့်နိုင်သည်။ သော့ခတ်ထားသောအပိုင်းကို နှိပ်လိုက်သောအခါ လိုအပ်သော အကြွေစေ့ပမာဏကို ပြသသည်။ သင့်တွင် ငွေအလုံအလောက်မရှိပါက Coin Store\\ သို့သွားရောက်ကြည့်ရှုပါ။';

  @override
  String get ilgiAlanlariTurler => 'စိတ်ဝင်စားမှုများနှင့် အမျိုးအစားများ';

  @override
  String get ozelAbonelikSistemiIle =>
      'အထူးစာရင်းသွင်းစနစ်ဖြင့် ဝင်ငွေစတင်ရယူပါ။';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Codex ဖြင့် ဖန်တီးထားသည်။';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'စုစုပေါင်း $sortedEntries.အရှည် မတူညီသော ဘာသာစကား';
  }

  @override
  String get firstappearance => 'ပထမအသွင်အပြင်';

  @override
  String get kalabaliklaraIlhamVerdigini => 'လူအုပ်ကို လှုံ့ဆော်ပေးတယ်။';

  @override
  String get toplamOkunma1 => 'စုစုပေါင်းဖတ်သည်။';

  @override
  String get secenekEklenmemisYolKesik => 'ရွေးစရာများ ထည့်မထားပါ (Dead End)';

  @override
  String get oGeceSokakLambalari1 =>
      'အဲဒီညက လမ်းမီးတွေ ဘယ်တော့မှ မထွက်ဘူး။ ဒါပေမယ့် အမှောင်ထုက အရင်ကထက် ပိုပြင်းထန်လာတယ်။';

  @override
  String get ask1 => 'အချစ်';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'သင့်ဇာတ်လမ်းကို ထူးထူးခြားခြား နာမည်ပေးလိုက်ပါ။';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName အတွက် အထူးသတင်းစကား';
  }

  @override
  String get henuzBirBolumYok => 'အခန်းများ မရှိသေးပါ။';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.အာရဗီ';
  }

  @override
  String get mesajlarCodex => 'မက်ဆေ့ချ်များ - Codex';

  @override
  String get kullaniciAdiHandle => 'အသုံးပြုသူအမည် (@handle)';

  @override
  String get appStoreUzerinden => 'App Store မှတဆင့်';

  @override
  String get anaKarakterler => 'အဓိကဇာတ်ကောင်များ';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.coin အကြွေစေ့';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'စာရေးသူသည် မဲအများဆုံးရထားသော ရွေးချယ်မှုအရ နောက်အခန်းကို ရေးပါမည်။ ($poll.totalVotes မဲများ ချလိုက်သည်)';
  }

  @override
  String get efektlerUygulaniyor => 'သက်ရောက်မှုများကို အသုံးချသည်...';

  @override
  String get muzikManuelOlarakDurduruldu => 'ဂီတကို ကိုယ်တိုင် ရပ်တန့်ခဲ့သည်။';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'စာဖတ်သူများကို ဆွဲဆောင်နိုင်စေမည့် ဖော်ပြချက်တိုတိုကို ရေးပါ။ ဒါက မင်းရဲ့ဇာတ်လမ်းအတွက် ပြခန်းစာသားပါ...';

  @override
  String get hikayeTaslagaAlindi => 'ဇာတ်လမ်းရေးဆွဲခဲ့သည်။';

  @override
  String hataEmessage(Object e) {
    return 'အမှား- $e.message';
  }

  @override
  String get motorBaslatilamadi => '(အင်ဂျင်စတင်မအောင်မြင်ပါ)';

  @override
  String get icgudumeGuvenirim => 'ငါ့ဗီဇကို ငါယုံတယ်။';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost အကြွေစေ့ဖြင့်သော့ဖွင့်ပါ။';
  }

  @override
  String get kahramaninZihninden => 'သူရဲကောင်း၏စိတ်ထဲမှ';

  @override
  String get enCokOkunanlar => 'အများဆုံးဖတ်သည်။';

  @override
  String get birKullanici => 'အသုံးပြုသူတစ်ဦး';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'ဟုတ်တယ်! စာရေးဆရာအနေဖြင့် သင့်အခန်းများတွင် အသံမှတ်စုများ ထည့်နိုင်သည်။ စာရှုသူသည် အခန်းကိုဖတ်နေစဉ် စာရေးဆရာ၏ အသံကို နားထောင်နိုင်သည်။ ဤအင်္ဂါရပ်သည် စာဖတ်သူ-စာရေးဆရာ နှောင်ကြိုးကို ခိုင်ခံ့စေသည်။';

  @override
  String get fransizcaFrancais => '🇫🇷 ပြင်သစ် (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'ပြင်ဆင်သတ်မှတ်မှု အမှားအယွင်း- $e';
  }

  @override
  String get populerYazarlar => 'နာမည်ကြီးစာရေးဆရာများ';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'ရသစာပေအသစ်များ ရေးပါ၊ တိုက်ရိုက် အခန်းများကို ရေးပါ၊ သင်၏ စာဖတ်သူ တိုးပွားစေပါသည်။';

  @override
  String yorumHatasiE(Object e) {
    return 'မှတ်ချက်အမှား- $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'ပြင်းပြသော အချစ်များ၊ မမေ့နိုင်သော တွေ့ကြုံမှုများနှင့် ပြင်းထန်သော ခံစားချက်များ';

  @override
  String get premiumOnly => 'ပရီမီယံသာ';

  @override
  String get seniEnIyiTanimlayan =>
      'မည်သည့်အင်္ဂါရပ်က သင့်အား အကောင်းဆုံးသတ်မှတ်ပေးသနည်း။';

  @override
  String get uyeliginizAktif => 'သင်၏အသင်းဝင်မှုသည် အသက်ဝင်ပါသည်။';

  @override
  String get cografiKonum => 'ပထဝီဝင်တည်နေရာ';

  @override
  String get kararNoktasi => 'ဆုံးဖြတ်ချက်အမှတ်';

  @override
  String get example1WeekEarly =>
      'ဥပမာ- အခန်းများဆီသို့ 1 ပတ် စောစီးစွာဝင်ရောက်ခွင့်၊ ဇာတ်ကောင်အမည်ပေးပိုင်ခွင့်...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'စာတိုပေးပို့ခြင်း စတင်ရန် သို့မဟုတ် စကားဝိုင်းအသစ်တစ်ခုဖွင့်ရန် ဘယ်ဘက်ဘောင်ကို အသုံးပြုပါ။';

  @override
  String get editorunVitrini => 'တည်းဖြတ်သူ၏ ပြခန်း';

  @override
  String get paylastiginBirSeyiBegendi =>
      'သင်မျှဝေထားသည့်အရာတစ်ခုကို သဘောကျခဲ့သည်။';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'သင်သည် ဤအသုံးပြုသူနှင့် တုံ့ပြန်၍မရပါ။';

  @override
  String get str0Coin => ']?? ၀င်ငွေ';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count အသုံးပြုသူများ (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'အကူအညီတောင်းပါ။';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'မှော်နိုင်ငံများ၊ နဂါးများနှင့် ဒဏ္ဍာရီခရီးသွားများ';

  @override
  String get bolumBitirmeOrani => 'ဌာနပြီးစီးမှုနှုန်း';

  @override
  String get yetersiz => 'မလုံလောက်ပါ။';

  @override
  String get alintiBegeni => 'ကိုးကား / Like';

  @override
  String get sonAktiviteler => 'နောက်ဆုံးပေါ် လှုပ်ရှားမှုများ';

  @override
  String get codexOrijinal => 'CODEX မူရင်း';

  @override
  String get ingiltere => 'အင်္ဂလန်';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'အတည်ပြုထားသော စာရေးဆရာတံဆိပ်ကို ရယူခြင်းဖြင့် သင်၏ယုံကြည်ကိုးစားမှုကို မြှင့်တင်ပါ။';

  @override
  String get gunlukOkuma => 'နေ့စဉ် စာဖတ်ခြင်း။';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'သုံးစွဲသူများကို အက်ပ်သို့ ဆွဲဆောင်ရန် emojis များဖြင့် ဆွဲဆောင်မှုရှိသော သတိပေးချက်များကို ပေးပို့ပါ။';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'စာဖတ်သူများ မဲပေးနိုင်သည့် ကဏ္ဍအဆုံးတွင် စစ်တမ်းတစ်ခု ထည့်ပါ။';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'စာသားထုတ်ယူမှု အမှား- $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'အထွက် အမှား- $e';
  }

  @override
  String get yasDagilimi => '🎂 အသက်အရွယ် ဖြန့်ဝေမှု';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'ဝင်ငွေ အကြံပြုချက်- သင်၏ ပြောင်းလဲမှုနှုန်းသည် $conversionRate.toStringAsFixed(1)% ဖြစ်သည်။ အပိုင်းတစ်ပိုင်းလျှင် အကြွေစေ့တန်ဖိုး- ၅';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'ပရီမီယံအခြေအနေစစ်ဆေးခြင်း မအောင်မြင်ပါ- $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 GENDER ဖြန့်ဝေခြင်း။';

  @override
  String get birKullanici1 => 'အသုံးပြုသူတစ်ဦး';

  @override
  String get henuzBirMesajlasmaGecmisi => 'မက်ဆေ့ဂျ်မှတ်တမ်း မရှိသေးပါ။';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM နားဆင်သူ အမှား- $e';
  }

  @override
  String get normalBolumUcreti => 'ပုံမှန်အပိုင်းကြေး';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'ဇာတ်လမ်းဖော်ပြချက်ကို မထည့်ရသေးပါ။';

  @override
  String get sesNetlestirme => 'အသံရှင်းလင်းချက်';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'မျက်နှာဖုံးပုံရွေးချယ်မှု အမှားအယွင်း- $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.အရှည် စုစည်းမှုသို့ ထည့်ပါ။';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name ပို့ပြီးပါပြီ။';
  }

  @override
  String get seviyeAtladin => 'သင် အဆင့်တက်သွားပြီ။ 🎉';

  @override
  String get birGruptaHangiRolu =>
      'အဖွဲ့တစ်ဖွဲ့တွင် သင်မည်သည့်အခန်းကဏ္ဍမှ ပါဝင်သနည်း။';

  @override
  String get finansMagaza => 'ဘဏ္ဍာရေးနှင့်စတိုးဆိုင်';

  @override
  String get sagUstMenudekiCekmece1 =>
      'ညာဘက်အပေါ်ထောင့်ရှိ အံဆွဲမီနူးမှ အပြင်အဆင်ခလုတ်ခလုတ်ကို အသုံးပြု၍ ညမုဒ်နှင့် နေ့မုဒ်အကြား ပြောင်းနိုင်သည်။';

  @override
  String get enCokTakipciliYazarlar => 'Follow အများဆုံးစာရေးဆရာများ';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.စာပိုဒ် $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'သူ့အပိုင်းကို လက်ဆောင်ပေးတယ်။';

  @override
  String get firtinaHerSeyiYok =>
      'မုန်တိုင်းက အရာအားလုံးကို ပျက်စီးစေတယ်။ မင်းက အခု ဒီကျွန်းရဲ့ အုပ်စိုးရှင်အသစ်ဖြစ်နေပြီ...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Codex အက်ပ်တွင် ဤကောင်းမွန်သော အပြန်အလှန်တုံ့ပြန်မှုဇာတ်လမ်းကို ဖတ်ပါ- $storyTitle';
  }

  @override
  String get akisKayip => 'စီးဆင်းမှုနှင့်ဆုံးရှုံးမှု';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trend Fetch အမှား- $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'အတ္ထုပ္ပတ္တိ မထည့်ရသေးပါ။';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'နောက်ဆုံးကြယ်စင်';

  @override
  String get iyiBirBaslikVe =>
      'ခေါင်းစဉ်ကောင်းနှင့် အနှစ်ချုပ်သည် သင်၏စာဖတ်သူကို 60% ပိုမိုဆွဲဆောင်သည်။ အတိုချုံးပြီး ရေးပါ ။';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'လွတ်လပ်မှု';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'သင်ထွက်သွားပါက သင်၏မှတ်ပုံတင်ခြင်းကို ဖျက်ပစ်ပါမည်။ သေချာလား?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'အထူးပရီမီယံတံဆိပ်သည် သင့်ပရိုဖိုင်နှင့် မှတ်ချက်များပေါ်တွင် ပေါ်နေပါသည်။';

  @override
  String get isvicre => 'ဆွစ်ဇာလန်';

  @override
  String bolumDocid(Object doc) {
    return 'အပိုင်း $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'မှတ်ချက်အများဆုံး';

  @override
  String get kizilGezegendeYasaminIlk =>
      'အနီရောင်ဂြိုလ်ပေါ်မှာ သက်ရှိတွေရဲ့ ပထမဆုံးခြေလှမ်း။';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'ချတ်ဖန်တီးမှု အမှား- $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'ဤဒေသနှင့်ပတ်သက်ပြီး အသေးစိတ် မှတ်တမ်း သို့မဟုတ် ရှင်းလင်းချက် မရှိသေးပါ။';

  @override
  String get yukle => 'တင်သည်။';

  @override
  String get efsaneOlarakHatirlananBir =>
      'ဒဏ္ဍာရီအဖြစ် မှတ်သားထားတဲ့ သူရဲကောင်းတစ်ဦးပါ။';

  @override
  String get hataOlustu1 => 'အမှားဖြစ်သွားသည်-';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'ကျွန်ုပ်တို့၏အဆင်သင့်လုပ်ထားသောပုံစံကို အသုံးပြု၍ သင့်ဇာတ်လမ်းကို အစမှစတင်နိုင်သည် သို့မဟုတ် စက္ကန့်ပိုင်းအတွင်း စတင်နိုင်ပါသည်။';

  @override
  String get girisYapKayitOl => 'အကောင့်ဝင်/ အကောင့်ဖွင့်ပါ။';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'ရှေ့ဘက်တွင် လက်ခံရရှိထားသော မက်ဆေ့ဂျ်- $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'အခန်းအမည်ပြောင်းပါ။';

  @override
  String get onemliBilgilendirme => '⚠️ အရေးကြီးသော အချက်အလက်';

  @override
  String get isimsizDugum => 'Untitled Node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ လွန်ခဲ့သော လ 30 က';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'သင့်အကောင့် စကားဝှက်ကို လုံခြုံစွာ အပ်ဒိတ်လုပ်ပါ။';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'သင့်တွင် မည်သည့်ဖတ်ရှုမှုမှတ်တမ်းမှ မရှိသေးပါ။\\nဇာတ်လမ်းကို စတင်ဖတ်ပါ။';

  @override
  String bolumI11(Object i) {
    return 'အပိုင်း $i + ၁';
  }

  @override
  String get riskliTerkNoktasi => 'အန္တရာယ်ရှိသော စွန့်ပစ်မှုအမှတ်';

  @override
  String get gizliGucSessizceHallederim =>
      'Hidden power - ငါ အဲဒါကို တိတ်တဆိတ် ကိုင်တွယ်တယ်။';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'မျက်လုံးဖွင့်ကြည့်လိုက်တော့ လူမသိသေးတဲ့ ကျွန်းလေးတစ်ကျွန်းမှာ ကိုယ့်ကိုယ်ကို တွေ့လိုက်ရတယ်။ မင်းရှေ့မှာ လမ်းနှစ်လမ်းရှိတယ်...';

  @override
  String hosGeldinUsername(String userName) {
    return 'ကြိုဆိုပါတယ် $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google အကောင့်ဝင်ရောက်မှု အမှား- $e';
  }

  @override
  String get cikVeSil => 'ထွက်ပြီး ဖျက်ပါ။';

  @override
  String get codexIkiAnaHikaye =>
      'Codex တွင် အဓိက ဇာတ်လမ်းဖော်မတ် နှစ်ခုကို ပံ့ပိုးပေးသည်-\\n\\n• ပုံမှန်ဇာတ်လမ်း- ရိုးရာစာအုပ်ပုံစံဖြင့် အခန်းများကို ရေးသားခြင်း။\\n• Chat Story- ဇာတ်လမ်းကို စာတိုပေးပို့ခြင်း ဖော်မတ် (WhatsApp စတိုင် ဆွေးနွေးမှု)။\\n\\nဖော်မတ်နှစ်ခုလုံးတွင် အခန်းများကို ထည့်သွင်းခြင်း၊ တည်းဖြတ်ခြင်းနှင့် ထုတ်ဝေခြင်းတို့ ပြုလုပ်နိုင်ပါသည်။';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium လစဉ်စာရင်းသွင်းမှုတွင်-\\n\\n• ကြော်ငြာမပါသော အတွေ့အကြုံ\\n• လစဉ် 45 Codex Coins\\n• သင့်ပရိုဖိုင်နှင့် မှတ်ချက်များရှိ သီးသန့်တံဆိပ်ပါ\\n\\nစာရင်းသွင်းမှုကို Google Play မှတစ်ဆင့် စီမံခန့်ခွဲပါသည်။';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X အသုံးပြုသူအမည်';

  @override
  String get bolumSayisi => 'အပိုင်းအရေအတွက်';

  @override
  String get kitaplikta => 'စာကြည့်တိုက်ထဲမှာ';

  @override
  String get okurunYapabilecegi2Farkli =>
      'စာဖတ်သူလုပ်နိုင်တဲ့ မတူညီတဲ့ ဆုံးဖြတ်ချက် ၂ ခုကို စာရင်းပြုစုပါ။';

  @override
  String get yazarOnaylariMaviTik => 'စာရေးသူခွင့်ပြုချက် (အပြာရောင်အမှတ်အသား)';

  @override
  String get yayinlananHikaye => 'ထုတ်ဝေထားသော ဇာတ်လမ်း';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'အပလီကေးရှင်းကိုဖွင့်သောအသုံးပြုသူများအတွက် အထူးကြေငြာချက်ကိုပြသရန် အပေါ်ကိုနှိပ်ပါ။';

  @override
  String get yayinlaniyor => 'ထုတ်ဝေနေသည်...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price အကြွေစေ့/လ';
  }

  @override
  String get farkliHesaplaGirisYap => 'မတူညီသောအကောင့်ဖြင့် အကောင့်ဝင်/ထွက်ပါ။';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'ချွင်းချက်မရှိဘဲ ပလပ်ဖောင်းပေါ်ရှိ အသုံးပြုသူအားလုံးထံ ဤမက်ဆေ့ချ်ကို ပေးပို့ပါမည်။ ဂရုတစိုက်အသုံးပြုပါ။';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'အချိန်ကုန်သွားပြီ။ အမှန်တရားကို ငါတို့ရှာတွေ့မှာလား။';

  @override
  String get yazarStudyosu1 => 'စာရေးဆရာ စတူဒီယို';

  @override
  String get secki => 'ရွေးချယ်မှု';

  @override
  String get danismanPlanYaparim => 'အတိုင်ပင်ခံ - ကျွန်တော် အစီအစဉ်ဆွဲတယ်။';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'စကြဝဠာရဲ့ နောက်ဆုံးအစွန်းမှာ ကျွန်တော်ရပ်နေချိန်မှာ နောက်ပြန်ကြည့်စရာ ဘာတစ်ခုမှ မကျန်တော့ဘူး။ အသံတိုးတိုးလေးနဲ့ တောက်ပတဲ့ မှတ်ဉာဏ်တစ်ခုသာ။';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'အသံမှတ်စုတို အပ်လုဒ်အမှား- $e';
  }

  @override
  String get herTurluSoruVe =>
      'မည်သည့်မေးခွန်းများနှင့် အကြံပြုချက်များအတွက်မဆို';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'တိတ်ဆိတ်သောအခန်းရှိ စာဖတ်သူများနှင့် မိုးဖွဲဖွဲလေးနှင့် lofi ရစ်သမ်ကို ထပ်တူကျစေသည်။';

  @override
  String get profilCodex1 => '- Profile - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'တေးဂီတဖွင့်ခြင်း အမှား- $e';
  }

  @override
  String get tapTheCommentIcon =>
      'အခန်းနှင့်ပတ်သက်၍ မှတ်ချက်ရေးရန် စာဖတ်စခရင်၏အောက်ခြေရှိ မှတ်ချက်အိုင်ကွန်ကို တို့ပါ။ အဆိုပါ သီးခြားကဏ္ဍတွင် တိုက်ရိုက်မှတ်ချက်တစ်ခုချန်ထားရန် စာပိုဒ်တစ်ခုကိုလည်း သင်ရွေးချယ်နိုင်သည်။';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'မနေ့က $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 မျက်လုံးအနားယူခြင်း (အပြာရောင်အလင်းစစ်ထုတ်ခြင်း)';

  @override
  String get podcastTarzi => 'ပေါ့တ်ကာစ်စတိုင်';

  @override
  String get tumHikayeler => 'ဇာတ်လမ်းအားလုံး';

  @override
  String get baslangic => 'စတင်ပါ။';

  @override
  String get kararAnketiEkle => 'ဆုံးဖြတ်ချက်စစ်တမ်းကို ထည့်ပါ။';

  @override
  String get buttonInTheBottom =>
      'ဇာတ်လမ်းအသစ်ဖန်တီးရန် အောက်ခြေမီနူးရှိ ခလုတ်။ ခေါင်းစဉ်၊ အဖုံးပုံ၊ အမျိုးအစား၊ တဂ်များနှင့် ဇာတ်ကောင်အချက်အလက်ကို ထည့်ပါ။ ထို့နောက်အကြားကိုရွေးချယ်ပါ။';

  @override
  String get dileGoreBildirimGonder =>
      'ဘာသာစကားဖြင့် အကြောင်းကြားချက် ပေးပို့ပါ။';

  @override
  String get anaSayfadaVeyaKesfet =>
      'ပင်မစာမျက်နှာ သို့မဟုတ် စူးစမ်းလေ့လာရေးကဏ္ဍတွင် ဇာတ်လမ်းတစ်ပုဒ်ကို နှိပ်ပါ။ ဇာတ်လမ်းအသေးစိတ်စာမျက်နှာတွင်';

  @override
  String get oGeceSokakLambalari2 =>
      'အဲဒီညက လမ်းမီးတွေ ဘယ်တော့မှ မထွက်ဘူး။ ဒါပေမယ့် အမှောင်ထုက အရင်ကထက် ပိုပြင်းထန်လာတယ်..။';

  @override
  String get interaktif => 'အပြန်အလှန်အကျိုးသက်ရောက်မှု';

  @override
  String get codexYazari => 'Codex ရေးသားသူ';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService- ပွတ်ဆွဲဖတ်ခြင်း အမှားအယွင်း (စစ်ဆေးရန် စည်းကမ်းများ)- $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'ဤစာရေးဆရာကို စာရင်းသွင်းခြင်းဖြင့် သင်သည် သီးသန့်ဇာတ်လမ်းပိုင်းများ၊ နောက်ကွယ်မှ အကြောင်းအရာများနှင့် စာရေးဆရာအသိုင်းအဝိုင်းဆိုင်ရာ အထူးအခွင့်အရေးများကို သင်ဝင်ရောက်ခွင့်ရရှိမည်ဖြစ်သည်။';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.ပြီးခဲ့သော နာရီပိုင်းအတွင်း';
  }

  @override
  String get comez => 'သာမဏေ';

  @override
  String get introduceTuCorreoPara =>
      'tu correo para recibir un enlace de restablecimiento မိတ်ဆက်။';

  @override
  String get dileGoreBildirim => 'ဘာသာစကားအလိုက် အသိပေးချက်';

  @override
  String get topluAlimdaBolumUcreti => 'အစုလိုက်ဝယ်ယူမှုအတွက် အပိုင်းအခကြေးငွေ';

  @override
  String get fotograf => 'ဓာတ်ပုံ';

  @override
  String get donusumOrani => 'ကူးပြောင်းမှုနှုန်း';

  @override
  String get kategoriSecin => 'အမျိုးအစားကို ရွေးပါ။';

  @override
  String get netGelirYazaraKalan => 'အသားတင် ၀င်ငွေ (စာရေးသူထံ လက်ကျန်)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'အသံဇာတ်ကြောင်းပြောသည့်အခန်းများတွင်၊ ပရီမီယံအသံဖွင့်စက်တစ်ခုဖွင့်သည်။ ၎င်းတွင် ကာရာအိုကေပုံစံ စာသားခြေရာခံခြင်း၊ ချေဖျက်ခြင်း၊ စာညှပ်ခြင်း၊ အမြန်နှုန်းထိန်းချုပ်ခြင်း၊ အိပ်ချိန်ချိန်စက်နှင့် ဒေါင်းလုဒ်များ ကဲ့သို့သော အင်္ဂါရပ်များ ပါဝင်သည်။';

  @override
  String get geceOkumalari => 'ညစာဖတ်ခြင်း။';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'သင့်ပရိုဖိုင်နှင့် မှတ်ချက်များပေါ်တွင် သီးသန့်တံဆိပ်တစ်ခု ပေါ်လာသည်။';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'ဤဇာတ်လမ်းသည်အခမဲ့ဖြစ်သည်။ ဒင်္ဂါးများစတင်ရရှိရန် ဆက်တင်များတွင် စျေးနှုန်းရွေးချယ်မှုများကို ပြောင်းလဲပါ။';

  @override
  String get kullaniciDuzeltildi => '] အသုံးပြုသူကို ပြုပြင်ထားသည်။';

  @override
  String get buradaHerSeyGorundugunden =>
      'ဒီမှာ အားလုံးက ထင်တာထက် အများကြီး ကွဲပြားတယ်...';

  @override
  String get genelBakis => 'ခြုံငုံသုံးသပ်ချက်';

  @override
  String countKisi(int count) {
    return '$count လူတွေ';
  }

  @override
  String hataE1(Object e) {
    return 'အမှား- $e';
  }

  @override
  String get secenekB => 'ရွေးချယ်မှု B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:ပြော|မေးတယ်|အော်|တိုးတိုး|ပြော)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX အကြွေစေ့';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins များသည် app အတွင်းရှိ virtual ငွေကြေးဖြစ်သည်။ ၎င်းတို့ကို-\\n\\n• နေ့စဉ်ဝင်ရောက်ခြင်း\\n• ဇာတ်လမ်းများဖတ်ခြင်း\\n• ထွက်ခြင်း\\n• ဝင်ငွေရရှိခြင်း တံဆိပ်များ\\n• Leaderboard တွင် အဆင့်သတ်မှတ်ခြင်း\\n\\nGoogle Play မှတစ်ဆင့် Coin Store မှ ဒင်္ဂါးများကိုလည်း ဝယ်ယူနိုင်ပါသည်။';

  @override
  String get yonetDuzenle => 'စီမံ & တည်းဖြတ်ပါ။';

  @override
  String get sonSoruSeninHikyen =>
      'နောက်ဆုံးမေးခွန်း- မင်းဇာတ်လမ်း ဘယ်လိုအဆုံးသတ်သင့်လဲ။';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'ခလုတ်ကိုနှိပ်ခြင်းဖြင့် စတင်ဖတ်ရှုနိုင်ပါသည်။ စာဖတ်ခြင်းစခရင်တွင် စာသားအရွယ်အစား၊ ဖောင့်၊ လိုင်းအကွာနှင့် စာဖတ်ခြင်းအပြင်အဆင် (အလင်း၊ အမှောင်၊ နီညိုရောင်၊ စက္ကူ) ကို ပြောင်းလဲနိုင်သည်။';

  @override
  String get tamamlandi1 => 'ပြီးပါပြီ။';

  @override
  String get takipciler => 'နောက်လိုက်များ';

  @override
  String get dugum => 'Node';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'သင်၏ကိုယ်ပိုင်ဇာတ်လမ်းကိုရေးရန်၊ အသိုင်းအဝိုင်းနှင့်ဆွေးနွေးရန်နှင့်အခြားအရာများပြုလုပ်ရန်ကျွန်ုပ်တို့ကိုပူးပေါင်းပါ။';

  @override
  String get premiumEserinizBulunmuyor => 'သင့်တွင် ပရီမီယံအလုပ် မရှိပါ။';

  @override
  String get huzun => '#ဝမ်းနည်းမှု';

  @override
  String get buyukSavaslarVeZaferler =>
      'ကြီးမားသောတိုက်ပွဲများနှင့်အောင်ပွဲများ';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> CompleteProfileScreen ပြန်ပို့ခြင်း';

  @override
  String get takipEt => 'လိုက်နာပါ။';

  @override
  String get noPremiumStoriesYet => 'ပရီမီယံပုံပြင်များ မရှိသေးပါ။';

  @override
  String get turkceTr => 'တူရကီ (TR)';

  @override
  String get islemler => 'ငွေပေးငွေယူ';

  @override
  String get dengeliOkuma => 'ဟန်ချက်ညီစွာ စာဖတ်ခြင်း။';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'အတိတ်ရဲ့ အရိပ်တွေက ငါတို့နောက်ကို လိုက်နေတယ်...';

  @override
  String get ortKalmaSuresi => 'ပျမ်းမျှ နေထိုင်မှု အရှည်';

  @override
  String get kufur1 => 'ကတိသစ္စာ ၁';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'အပိုင်း- $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'ဤစာရေးဆရာအား ပိုမိုကောင်းမွန်သော ဇာတ်လမ်းများ ဖန်တီးပြီး သူ့ကို ပံ့ပိုးခြင်းဖြင့် ကမ္ဘာသစ်များ ဖန်တီးပါ။ 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'သင့်အကြောင်းအရာကို သင်ထုတ်ဝေထားသော သတင်းတစ်ပုဒ်နှင့် ချိတ်ဆက်ပါ။';

  @override
  String get aktifKullanicilarGorecek => 'Active (အသုံးပြုသူများ မြင်တွေ့ရမည်)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders ဤကဏ္ဍတွင် ဖတ်သည်။';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - ရှာဖွေပါ - Codex';
  }

  @override
  String get butonunaTiklayin => 'ခလုတ်ကိုနှိပ်ပါ။';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'ငါ့မှာ လျှို့ဝှက်ချက်ကြီးတစ်ခုရှိတယ်... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.reader သင်နှင့်အတူ လက်ရှိ ဤဇာတ်လမ်းကို ဖတ်နေသူများ အရေအတွက်';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - ဆွေးနွေးချက်များ - Codex';
  }

  @override
  String get channelNameOnProfile => 'Profile ရှိ ချန်နယ်အမည်';

  @override
  String initialMessageHatasiE(Object e) {
    return 'ကနဦး မက်ဆေ့ချ် အမှား- $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'တစ်နေ့တာ၏ တက်ကြွသော စာဖတ်ချိန်များ';

  @override
  String get profilimCodex => 'ကျွန်ုပ်၏ ပရိုဖိုင် - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'နှိပ်ခြင်းဖြင့် သင်ဖတ်ပြီးသော ဇာတ်လမ်းများ၊ သင်ချန်ထားခဲ့သော နောက်ဆုံးအပိုင်းနှင့် သင့်ဖတ်ချိန်အားလုံးကို သင်တွေ့မြင်နိုင်ပါသည်။';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> ပင်မစခရင်ကို ပြန်ပေးသည်။';

  @override
  String get bunuOkuyanlarSunuDa => 'ဒီစာကိုဖတ်တဲ့သူတွေလည်း ဖတ်တယ်။';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'အသုံးပြုသူများသည် အပလီကေးရှင်း သို့မဟုတ် ဝဘ်ဆိုက်ကိုဖွင့်သည့်အခါ၊ ၎င်းတို့၏ကြာချိန်နှင့် ကြည့်ရှုမှု/ကလစ်နှုန်းများကို ဤနေရာတွင် စီမံပါ။';

  @override
  String get banaGercektenGuveniyorMusun => 'မင်းငါ့ကိုတကယ်ယုံလား';

  @override
  String get yazaski => 'နွေရာသီအချစ်';

  @override
  String get kagit1 => 'စာရွက်';

  @override
  String get chaptersWithAudioNarration =>
      'အသံဇာတ်ကြောင်းပြောပြချက်ပါရှိသော အခန်းများသည် ကာရာအိုကေပုံစံ စာသားခြေရာခံခြင်း၊ ချေဖျက်ခြင်း၊ စာညှပ်ခြင်း၊ မြန်နှုန်းထိန်းချုပ်ခြင်း၊ အိပ်ချိန်ချိန်စက်နှင့် ဒေါင်းလုဒ်ရွေးချယ်မှုများပါရှိသော ပရီမီယံအသံဖွင့်စက်ကို ဖွင့်သည်။';

  @override
  String get isimsizEser => 'ခေါင်းစဉ်မဲ့ အလုပ်';

  @override
  String get henuzHikayeBulunamadi => 'ဇာတ်လမ်းတွေ မတွေ့သေးဘူး။';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - စူးစမ်းလေ့လာပါ - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'မျက်လုံးမှိတ်လိုက်တဲ့အခါ ကြားလိုက်ရတဲ့အသံဟာ တကယ်တော့ အတိတ်က အသံတိတ်အော်သံပါ။';

  @override
  String get kullaniciYok => 'အသုံးပြုသူများမရှိပါ';

  @override
  String get str1824Yas => '18 - 24 နှစ်';

  @override
  String get yorumOrani => 'မှတ်ချက်အဆင့်';

  @override
  String get isimsizKitap => 'ခေါင်းစဉ်မဲ့ စာအုပ်';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'ဂီတသည် just_audio ဖြင့် စတင်ခဲ့သည်။';

  @override
  String get terkNoktasi => '🔴 စွန့်လွှတ်မှုအမှတ်';

  @override
  String get italya => 'အီတလီ';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount ဒင်္ဂါးပြားများ';
  }

  @override
  String get sistemYapilandirma => 'စနစ်နှင့် ဖွဲ့စည်းမှု';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.in မိနစ်အနည်းငယ်က';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'အားလပ်ချိန်တွေမှာ သင်ဘာလုပ်မလဲ။';

  @override
  String get ara => 'ရှာဖွေပါ...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.ပြီးခဲ့သော နာရီပိုင်းအတွင်း';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned ဒင်္ဂါးပြားများ';
  }

  @override
  String get acilisPopupDuyurulari => 'Pop-up ကြေငြာချက်များကို ဖွင့်ခြင်း။';

  @override
  String get zorBirKararVermek =>
      'ခက်ခဲတဲ့ ဆုံးဖြတ်ချက်တစ်ခု ချရမယ်။ ဘာပဲလုပ်လုပ်';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] သင်မျှဝေထားသည့်အရာတစ်ခုကို သဘောကျခဲ့သည်။';

  @override
  String get profilepicurl => 'ပရိုဖိုင်PicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'ရဲတိုက်ထဲမှာ လျှို့ဝှက်တံခါးကို ဖွင့်ပေးလိုက်ပါ။';

  @override
  String get sistemMesaji => 'စနစ်မက်ဆေ့ခ်ျ';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'ပစ်မှတ်ဘာသာစကား';

  @override
  String get ozet => 'အနှစ်ချုပ်';

  @override
  String get satislar => 'အရောင်း';

  @override
  String get odemeler => 'ငွေပေးချေမှုများ';

  @override
  String get magaza => 'စတိုးဆိုင်';

  @override
  String get belirtmekIstemiyorum => 'မပြောလိုပါ။';

  @override
  String get sohbetEt => 'စကားစမြည်';

  @override
  String get begeni => 'ကြိုက်တယ်။';

  @override
  String get yeniYanit => 'အသစ်ပြန်မည်။';

  @override
  String get konumIzniReddedildi => 'တည်နေရာခွင့်ပြုချက်ကို ငြင်းဆိုထားသည်။';

  @override
  String get harikaBirHikayeYaz => 'ဇာတ်လမ်းကောင်းတစ်ပုဒ်ရေးပါ။';

  @override
  String get paylas => 'မျှဝေပါ။';

  @override
  String get yolunSonuBelirsiz => 'လမ်းရဲ့အဆုံးက မသေချာဘူး...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'ဝင်ငွေ၊ ဝယ်ယူမှုနှင့် တာဝန်များ';

  @override
  String get codexWrapped1 => 'Codex ထုပ်ပိုးထားသည်။';

  @override
  String get memberAddedSuccessfully =>
      'အဖွဲ့ဝင်ကို အောင်မြင်စွာ ထည့်သွင်းခဲ့သည်။';

  @override
  String get addMember => 'အဖွဲ့ဝင်ထည့်ပါ။';

  @override
  String get searchByUsername => 'အသုံးပြုသူအမည်ဖြင့် ရှာဖွေပါ...';

  @override
  String get shareChannel => 'ချန်နယ်ကို မျှဝေပါ။';

  @override
  String get addMembers1 => 'အဖွဲ့ဝင်များထည့်ပါ။';

  @override
  String get editChannel1 => 'ချန်နယ်ကို တည်းဖြတ်ပါ။';

  @override
  String get deleteChannel => 'ချန်နယ်ကို ဖျက်ပါ။';

  @override
  String get thisActionCannotBeUndone => 'ဤလုပ်ဆောင်ချက်ကို ပြန်ပြင်၍မရပါ။';

  @override
  String get deleteChannel1 => 'ချန်နယ်ကို ဖျက်မလား။';

  @override
  String get leaveChannel => 'ချန်နယ်မှ ထွက်ခွာပါ။';

  @override
  String get youWillNoLongerReceiveMessages =>
      'သင်သည် မက်ဆေ့ချ်များကို လက်ခံရရှိတော့မည်မဟုတ်ပါ။';

  @override
  String get leaveChannel1 => 'ချန်နယ်မှ ထွက်မလား။';

  @override
  String get inviteOthersToJoin => 'ပါဝင်ရန် အခြားသူများကို ဖိတ်ကြားပါ။';

  @override
  String get channelId => 'ချန်နယ် ID';

  @override
  String get channelIdCopiedToClipboard =>
      'ချန်နယ် ID ကို ကလစ်ဘုတ်သို့ ကူးယူထားသည်။';

  @override
  String get channelOwner => 'CHANNEL ပိုင်ရှင်';

  @override
  String get roomManagement => 'အခန်းစီမံခန့်ခွဲမှု';

  @override
  String get changePassword1 => 'စကားဝှက်ကိုပြောင်းပါ။';

  @override
  String get detayPaneli => 'အသေးစိတ် ဘောင်';

  @override
  String get dilLanguage => 'ဘာသာစကား';

  @override
  String get hedefDil1 => 'Hedef Dil-';

  @override
  String get sistemiOnar => 'ပြုပြင်ခြင်းစနစ်';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'စာဖတ်သူများကို ဆွဲဆောင်ရန် ထင်ရှားသောဝါကျ သို့မဟုတ် ကိုးကားချက်တစ်ခု ရေးပါ။';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'စာတန်းတို သို့မဟုတ် အကြောင်းအရာတစ်ခုကို သင်ထည့်နိုင်သည်။';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'စိတ်ကြိုက် နောက်ခံဓာတ်ပုံကို အပ်လုဒ်လုပ်ပါ သို့မဟုတ် အရောင်အဆင့်များကို စိတ်ကြိုက်ပြင်ဆင်ပါ။';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'သင့်ဇာတ်လမ်းကို ထူးထူးခြားခြား နာမည်ပေးလိုက်ပါ။';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'ဤဇာတ်လမ်း၏ မူပိုင်ခွင့်ကို ကျွန်ုပ်ပိုင်ဆိုင်ပါသည်။';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'ဤဇာတ်လမ်းတွင် အရွယ်ရောက်ပြီးသူ အကြောင်းအရာများ ပါဝင်သည်။';

  @override
  String get codexOriginals1 => 'Codex မူရင်းများ';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'အသိုင်းအဝိုင်းက ဖတ်ပြီး ဆွေးနွေးကြသည့် ဇာတ်လမ်းများ အများစု';

  @override
  String get enCokOkunan10Hikaye => 'ထိပ်တန်း 10 ဖတ်အများဆုံးပုံပြင်';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'မှော်ပညာ၊ စွန့်စားမှု၊ ကျောင်းနှင့် နှစ်မြှုပ်စကြာဝဠာများ';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'ရှာဖွေတွေ့ရှိရန် စောင့်ဆိုင်းနေသည့် အဆင့်မြင့် လျှို့ဝှက်ကျောက်မျက်များ';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'သင့်အကောင့်လုံခြုံရေးနှင့် အသုံးပြုသူစိတ်ကြိုက်ရွေးချယ်မှုများကို စီမံပါ။';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'သင့်လက်ရာများမှ ဝင်ငွေရယူပါ၊ သင့်စာရေးဆရာ အဆင့်အတန်းကို အဆင့်မြှင့်ပြီး ပွဲများကို ပါဝင်လိုက်ပါ။';

  @override
  String get toplulukEtkinlikler => 'အသိုင်းအဝိုင်းနှင့် ပွဲများ';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'ပလပ်ဖောင်းစည်းမျဉ်းများ၊ အသုံးပြုမှုစည်းမျဉ်းများနှင့် ကိုယ်ရေးကိုယ်တာမူဝါဒများ။';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'စနစ်စီမံခန့်ခွဲမှု၊ ထိန်းညှိမှု၊ ငွေကြေးနှင့် ပြပွဲကိရိယာများကို ဝင်ရောက်ကြည့်ရှုပါ။';

  @override
  String get kutuphane => 'စာကြည့်တိုက်';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'ဝတ္ထု သို့မဟုတ် ဝတ္ထုဇာတ်လမ်းကို ဖန်တီးပါ။';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'ဤချန်နယ်သည် အက်ပ်အတွင်းသတိပေးချက်များအတွက်ဖြစ်သည်။';

  @override
  String get codexPremium1 => 'Codex ပရီမီယံ';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'စက်ဘာသာစကားအပေါ်အခြေခံ၍ အီမိုဂျီသတိပေးချက်များကို ပေးပို့သည်။';

  @override
  String get addPeopleToRoom => 'အခန်းထဲသို့ လူများထည့်ပါ။';

  @override
  String get searchMembers1 => 'အဖွဲ့ဝင်များကို ရှာဖွေပါ။';

  @override
  String get noAccessibleMembersFound => 'ဝင်သုံးနိုင်သော အဖွဲ့ဝင် မတွေ့ပါ။';

  @override
  String get roomName => 'အခန်းအမည်';

  @override
  String get categoryName => 'အမျိုးအစားအမည်';

  @override
  String get voiceRoomFree => 'အသံအခန်း (အခမဲ့)';

  @override
  String get imageUrlOptional => 'ပုံ URL (ချန်လှပ်ထားနိုင်သည်)';

  @override
  String get perdePitch => 'သံပေါက်';

  @override
  String get syncStats => 'စင့်ခ်အခြေနေ';

  @override
  String get shareToChannel => 'ချန်နယ်သို့ မျှဝေပါ။';

  @override
  String commentCountYorum(int count) {
    return '$count မှတ်ချက်များ';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories ဇာတ်လမ်းများ • $stories Followers';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Codex ဖြင့် ဖန်တီးထားသည်။';
  }

  @override
  String priceCoinAy(String price) {
    return '$price ဒင်္ဂါးပြား/လ';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes မိနစ်';
  }

  @override
  String wordCountKelime(int count) {
    return '$count စကားလုံးများ';
  }

  @override
  String durumStatus(String status) {
    return 'အခြေအနေ- $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'လိုဂို SIZE- ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATE- $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Tag တစ်ခုရိုက်ပြီး Enter နှိပ်ပါ။';

  @override
  String get karakterAdiYazipEnterBasin =>
      'ဇာတ်ကောင်အမည်ကို ရိုက်ထည့်ပြီး Enter နှိပ်ပါ။';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Codex တွင်သာ သင်ဖတ်နိုင်သော သီးသန့်စီးရီး';

  @override
  String codexWrappedYear(String year) {
    return 'Codex ထုပ်ပိုးထားသော $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex ထုပ် $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'အမှတ်အသား $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'ငါ $name ! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ စနစ်ပြုပြင်ခြင်း- $result';
  }

  @override
  String get varsayilan => 'ပုံသေ';

  @override
  String get ornBolum4tenDiyalog =>
      'ဥပမာ၊ အခန်း ၄ မှ မမေ့နိုင်သော ဆွေးနွေးမှုတစ်ခု...';

  @override
  String get profilFotografiSubtitle =>
      'သင့်ဇာတ်လမ်းများနှင့် မှတ်ချက်များတွင် ပေါ်လာမည့် စက်ဝိုင်းကိုယ်ပွား။';

  @override
  String get kapakFotografiSubtitle =>
      'သင့်ပရိုဖိုင်၏ထိပ်တွင် ပေါ်လာရန် ကျယ်ပြန့်သော မြင်ကွင်း။ အကြံပြုထားသည်- 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName အခန်း \"$senderName\" ကို သင့်အား လက်ဆောင်ပေးခဲ့သည်။';
  }

  @override
  String get birOkur => 'စာဖတ်သူ';

  @override
  String get codysStudyo => 'CODY ၏ စတူဒီယို';

  @override
  String get yeniCodysTeaserOlustur => 'Cody ၏ Teaser အသစ်ကို ဖန်တီးပါ။';

  @override
  String get codysYayinla => 'Cody\'s ကိုထုတ်ဝေပါ။';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Explore တွင် Cody\'s Teaser ကိုထုတ်ဝေပါ။';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. ဇာတ်လမ်းချိတ်ဆက်မှု (ချန်လှပ်ထားနိုင်သည်)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'သင်၏ Cody ၏ ပဟေဠိကို သင်ထုတ်ဝေထားသော ဇာတ်လမ်းများထဲမှ တစ်ခုကို ချိတ်ဆက်ပါ။';

  @override
  String get alintiTeaserMetni => '2. Quote & Teaser စာသား';

  @override
  String get yazarNotuAciklama =>
      '3. စာရေးသူ မှတ်ချက်/ဖော်ပြချက် (ရွေးချယ်နိုင်သည်)';

  @override
  String get gorselDegradeTasarimi => '4. Visual & Gradient ဒီဇိုင်း';

  @override
  String get bagimsizCodys => 'လွတ်လပ်သော Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'သင့်တွင်ထုတ်ဝေသည့် ဇာတ်လမ်းများ မရှိပါ။ Cody\'s ကို လွတ်လပ်စွာ ထုတ်ဝေနိုင်သည်။';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Cody\'s ကိုမျှဝေရန် သင်သည် လော့ဂ်အင်ဝင်ရပါမည်။';

  @override
  String get codysBasariylaYayinlandi =>
      'Cody ကို အောင်မြင်စွာ ထုတ်ဝေခဲ့သည်။ 🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s - Codex ဖန်တီးပါ။';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'node \"$title\" ကို ဖျက်လိုသည်မှာ သေချာပါသလား။';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" ကို ဖျက်လိုက်ပါပြီ။';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Codex အက်ပ်တွင် ဤအံ့သြဖွယ်ကောင်းသော အပြန်အလှန်တုံ့ပြန်မှုဇာတ်လမ်းကို ဖတ်ရှုပါ- $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'စာဖတ်သူများကို စွဲဆောင်ရန် အတိုချုံးရေးပါ။ ဒါက မင်းရဲ့ဇာတ်လမ်းအတွက် ပြခန်းစာသားပါ...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'စကားဝှက်ကို ဖန်တီး၍မရပါ- $error';
  }

  @override
  String get buradanBaslaUst => '1. ဤနေရာတွင် စတင်ပါ။';

  @override
  String get hikayeSonuUst => 'ဇာတ်လမ်းအဆုံးသတ်';

  @override
  String get kararNoktasiUst => 'ဆုံးဖြတ်ချက်အမှတ်';

  @override
  String get son => 'အဆုံး';

  @override
  String get eksik => 'ပျောက်နေသည်။';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'အမျိုးအစား *';

  @override
  String get dilZorunlu => 'ဘာသာစကား *';

  @override
  String get hedefKitle => 'ပစ်မှတ်ထား ပရိသတ်';

  @override
  String get kapakResmiUst => 'မျက်နှာဖုံးပုံ';

  @override
  String get orijinal => 'မူရင်း';

  @override
  String get isimsizHikaye => 'ခေါင်းစဉ်မဲ့ဇာတ်လမ်း';

  @override
  String get azOnce => 'အခုပဲ';

  @override
  String get begen => 'ကြိုက်တယ်။';

  @override
  String get yorum => 'မှတ်ချက်';

  @override
  String get hediye => 'လက်ဆောင်';

  @override
  String get geri => 'ကျော';

  @override
  String get yetiskin => 'ရင့်ကျက်တယ်။';

  @override
  String get karakterler => 'ဇာတ်ကောင်များ';

  @override
  String get evet => 'ဟုတ်ကဲ့';

  @override
  String get hayir => 'မရှိ';

  @override
  String get genel => 'အထွေထွေ';

  @override
  String get detaylar => 'အသေးစိတ်';

  @override
  String get ayarlar => 'ဆက်တင်များ';

  @override
  String get yeniHikayeOlustur => 'ဇာတ်လမ်းအသစ်ဖန်တီးပါ။';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'သင့်ဇာတ်လမ်း၏ အခြေခံအချက်အလက်များကို သတ်မှတ်ပါ။';

  @override
  String get anonim => 'အမည်မသိ';

  @override
  String get bolumlerUpper => 'အခန်းများ';

  @override
  String get yazarUpper => 'စာရေးသူ';

  @override
  String get yorumlarUpper => 'မှတ်ချက်များ';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'အပြန်အလှန်ဆက်သွယ်မှု';

  @override
  String get goruntulenmeStat => 'ရှုခင်းများ';

  @override
  String get begeniStat => 'အကြိုက်များ';

  @override
  String get yorumStat => 'မှတ်ချက်များ';

  @override
  String get kelimeStat => 'စကား';

  @override
  String get okumaStat => 'စာဖတ်ချိန်';

  @override
  String get yayinTarihiLabel => 'ထုတ်ပြန်သည့်နေ့စွဲ';

  @override
  String get durumLabel => 'အဆင့်အတန်း';

  @override
  String get dilLabel => 'ဘာသာစကား';

  @override
  String get telifLabel => 'မူပိုင်ခွင့်';

  @override
  String get hedefKitleLabel => 'ပစ်မှတ်ပရိသတ်';

  @override
  String get kelimeSuffix => 'စကားလုံးများ';

  @override
  String get dakikaSuffix => 'မိ';

  @override
  String get saatSuffix => 'ဇ';

  @override
  String bolumParam(Object number) {
    return 'အခန်း $number';
  }

  @override
  String get badgeOriginal => 'မူရင်း';

  @override
  String get readsCountSuffix => 'ဖတ်တယ်။';

  @override
  String get likesCountSuffix => 'အကြိုက်များ';

  @override
  String get collectionNightReadsTitle => 'ညစာဖတ်သည်။';

  @override
  String get collectionNightReadsSubtitle =>
      'မအိပ်ခင် လျှို့ဝှက်ဆန်းကြယ် နှင့် သည်းထိတ်ရင်ဖိုဇာတ်လမ်းများ';

  @override
  String get collectionEpicWorldsTitle => 'Epic Worlds';

  @override
  String get collectionEpicWorldsSubtitle =>
      'မှော်နိုင်ငံများ၊ နဂါးများနှင့် ဒဏ္ဍာရီခရီးသွားများ';

  @override
  String get collectionHeartbeatTitle => 'နှလုံးခုန်သံ';

  @override
  String get collectionHeartbeatSubtitle =>
      'စိတ်အားထက်သန်သော အချစ်ဇာတ်လမ်းများ၊ မမေ့နိုင်သော တွေ့ကြုံမှုများနှင့် ပြင်းထန်သောခံစားချက်များ';

  @override
  String get tagTrailers => '🎬 ဇာတ်ကားများ';

  @override
  String get tagAudio => '🎙️ အသံ';

  @override
  String get tagNewDiscoveries => '✨ ရှာဖွေတွေ့ရှိမှုအသစ်များ';

  @override
  String get startCodysFeed => 'Cody\'s Feed ကို စတင်ပါ။';

  @override
  String get firstChapter => 'အခန်း ၁';

  @override
  String get untitledBook => 'ခေါင်းစဉ်မဲ့ စာအုပ်';

  @override
  String get tagGlobal => 'ကမ္ဘာလုံးဆိုင်ရာ';

  @override
  String get enYeni => 'အသစ်ဆုံး';

  @override
  String get sonuc => 'ရလဒ်များ';

  @override
  String get aboutUs => 'ကျွန်ုပ်တို့အကြောင်း';

  @override
  String get rules => 'ရပ်ရွာစည်းကမ်းများ';

  @override
  String get contact => 'ဆက်သွယ်ရန် & အကူအညီ';

  @override
  String get legalNotice => 'ဥပဒေသတိပေးချက်';

  @override
  String get aboutUsTitle => 'Codex အကြောင်း';

  @override
  String get aboutUsContent =>
      'CODEX မှကြိုဆိုပါတယ် - ဒစ်ဂျစ်တယ်ပုံပြင်ပြောခြင်း၏အနာဂတ်\n\n1. ငါတို့က ဘယ်သူလဲ။\nCodex သည် ကမ္ဘာတစ်ဝှမ်းရှိ စာဖတ်သူများနှင့် စာရေးဆရာများအတွက် ဒီဇိုင်းထုတ်ထားသော မျိုးဆက်သစ် အပြန်အလှန်အကျိုးသက်ရောက်သော ဇာတ်လမ်းဖတ်ခြင်းနှင့် ဖန်တီးမှုဆိုင်ရာ အရေးအသားပလက်ဖောင်းတစ်ခုဖြစ်သည်။ ကျွန်ုပ်တို့သည် စွဲမက်ဖွယ်ကောင်းသော ရုပ်ပုံဒီဇိုင်း၊ ဌာနခွဲအခြေပြု ဇာတ်ကြောင်းရွေးချယ်မှု စက်ပြင်များ၊ အသိုင်းအဝိုင်း ဆွေးနွေးမှုများနှင့် ဖန်တီးရှင် ငွေရှာခြင်းတို့ကို ဝဘ်၊ iOS နှင့် Android တို့တွင် ရရှိနိုင်သော ချောမွေ့သော အပြန်အလှန် ပလပ်ဖောင်းအတွေ့အကြုံအဖြစ် ပေါင်းစပ်ထားပါသည်။\n\n2. အပြန်အလှန် ဖတ်ရှုခြင်း အတွေ့အကြုံ\n- စာဖတ်သူရွေးချယ်မှုများ- အဓိကလမ်းဆုံအမှတ်များတွင် ဇာတ်လမ်းကိုပုံဖော်ပြီး ဇာတ်သိမ်းပိုင်းကို စူးစမ်းပါ။\n- Cody Short Quotes- စွဲမက်ဖွယ်ကောင်းသော ဇာတ်လမ်းအခိုက်အတန့်များ၊ ကိုးကားချက်များနှင့် စိတ်ကြိုက်အရောင်ခြယ်ကတ်များဖြင့် ဖန်တီးထားသော အမြည်းများကို ရှာဖွေပါ။\n- အသံနှင့် ဇာတ်ကြောင်းပြောခြင်း- ကြွယ်ဝသော ဇာတ်ကြောင်းပြောအသံနှင့် စွဲမက်ဖွယ်ကောင်းသော တေးသွားပြန်ဖွင့်ခြင်းတို့ဖြင့် ဇာတ်လမ်းများကို နားထောင်ပါ။\n- တိုက်ရိုက်ဆွေးနွေးမှုများနှင့် လိုင်းတွင်းမှတ်ချက်များ- အခန်းအပိုဒ်များအတွင်းတွင် အခြားစာဖတ်သူများနှင့် ချိတ်ဆက်ပါ။\n\n3. စာရေးဆရာများနှင့် ဖန်တီးသူများအတွက်\n- ဖန်တီးရှင်ငွေရှာခြင်း- ပရီမီယံအခန်းလော့ခ်ချမှုများ၊ စာဖတ်သူအကြံပြုချက်များနှင့် သီးသန့်စာရေးဆရာစာရင်းသွင်းမှုများမှတစ်ဆင့် သင့်ဇာတ်လမ်းများမှ ဝင်ငွေရယူပါ။\n- ဖန်တီးသူစတူဒီယို- မူကြမ်းဇာတ်လမ်းများ၊ ဇာတ်ကောင်စာရွက်များကို စီမံခန့်ခွဲခြင်း၊ ဌာနခွဲဆုံမှတ်များသတ်မှတ်ခြင်း၊ ခွဲခြမ်းစိတ်ဖြာမှုများကို ခြေရာခံခြင်းနှင့် အခန်းသော့ဖွင့်ခြင်းစျေးနှုန်းကို စိတ်ကြိုက်ပြင်ဆင်ပါ။\n- အတည်ပြုထားသော စာရေးဆရာတံဆိပ်များ- နာမည်ဂုဏ်သတင်းကို တည်ဆောက်ပါ၊ ခေတ်စားနေသော ကြော်ငြာဘုတ်များတွင် ရှာဖွေတွေ့ရှိနိုင်မှုနှင့် သင်၏ဘဏ်အကောင့်သို့ တိုက်ရိုက်ဝင်ငွေများကို ထုတ်ယူပါ။\n\n4. ကမ္ဘာလုံးဆိုင်ရာ သုံးစွဲနိုင်မှု\nCodex ကို ချက်ခြင်းဘာသာပြန်ပြီး တုံ့ပြန်မှုရှိသော ဝဘ်ဒီဇိုင်းဖြင့် တိုက်ကြီးတိုင်းရှိ ပုံပြင်ပြောသူများနှင့် စာဖတ်သူများကို စွမ်းအားမြှင့်တင်ပေးသည့် ကမ္ဘာလုံးဆိုင်ရာ ဘာသာစကား 60 သို့ ဘာသာပြန်ဆိုထားပါသည်။\n\nမစ်ရှင်- ၎င်းတို့၏ ဇာတ်လမ်းကို ပြောပြရန် အသံတိုင်းကို ခွန်အားပေးရန်နှင့် စာဖတ်သူများကို အကန့်အသတ်မရှိ နစ်မြှုပ်နေသော ကမ္ဘာများကို ပေးဆောင်ရန်။';

  @override
  String get communityRulesTitle =>
      'အသိုင်းအဝိုင်း လမ်းညွှန်ချက်များနှင့် အကြောင်းအရာ စည်းကမ်းများ';

  @override
  String get communityRulesContent =>
      'CODEX ကွန်မြူနတီလမ်းညွှန်ချက်များနှင့် အကြောင်းအရာမူဝါဒများ\nနောက်ဆုံးမွမ်းမံမှု- 2026\n\n1. လေးစားမှုနှင့် ဘေးကင်းရေး\nCodex သည် တီထွင်ဖန်တီးမှုဆိုင်ရာ ထုတ်ဖော်ပြောဆိုမှုအတွက် ကြိုဆိုသောအသိုက်အဝန်းတစ်ခုဖြစ်သည်။ ကျွန်ုပ်တို့သည် အောက်ပါတို့အတွက် လုံးဝသည်းခံမှုကို ထိန်းသိမ်းထားပါသည်။\n- နှောင့်ယှက်မှု၊ အနိုင်ကျင့်မှု၊ ခြိမ်းခြောက်မှုများ၊ သို့မဟုတ် လူမျိုး၊ လူမျိုး၊ ဘာသာရေး၊ မသန်စွမ်းမှု၊ ကျား၊ မ သို့မဟုတ် လိင်စိတ်တိမ်းညွှတ်မှုကို ပစ်မှတ်ထားသည့် အမုန်းစကား။\n- Doxxing၊ လျှို့ဝှက်ကိုယ်ရေးကိုယ်တာအသေးစိတ်အချက်အလက်များကို မျှဝေခြင်း သို့မဟုတ် အခြားပုဂ္ဂိုလ်များ သို့မဟုတ် ဖန်တီးသူများ အယောင်ဆောင်ခြင်း။\n\n2. ဉာဏပစ္စည်းနှင့် မူရင်းအလုပ်\n- Codex တွင်ထုတ်ဝေသော မူရင်းဇာတ်လမ်းများအတွက် သင်သည် သင်၏ဉာဏမူပိုင်ခွင့်အခွင့်အရေးများ၏ 100% ကို ထိန်းသိမ်းထားသည်။\n- ခိုးယူမှု၊ ကူးယူမှု၊ ဘာသာပြန်ဆိုမှု၊ သို့မဟုတ် မူပိုင်ခွင့်ရထားသော လက်ရာများကို အပ်လုဒ်တင်ခြင်းကို တင်းတင်းကျပ်ကျပ် တားမြစ်ထားသည်။\n- မူပိုင်ခွင့်ချိုးဖောက်မှုကို ထပ်ခါတလဲလဲ ပြုလုပ်ခြင်းသည် အကောင့်ကို ဆိုင်းငံ့ထားခြင်းနှင့် အကြောင်းအရာကို ဖယ်ရှားခြင်းတို့ကို ဖြစ်ပေါ်စေပါသည်။\n\n3. ရင့်ကျက်ပြီး ထိလွယ်ရှလွယ်သော အကြောင်းအရာ\n- ရင့်ကျက်သောအကြောင်းအရာများ (အကြမ်းဖက်မှု၊ ပြတ်သားသောအချစ်ဇာတ်လမ်း၊ စိတ်ပိုင်းဆိုင်ရာသည်းထိတ်ရင်ဖိုစရာများ) ပါဝင်သော ဇာတ်လမ်းများကို ထုတ်ဝေပြီးနောက် 18+ ရင့်ကျက်သောအညွှန်းဖြင့် မှန်ကန်စွာတဂ်လုပ်ရပါမည်။\n- အရွယ်မရောက်သေးသူများကို အန္တရာယ်ပြုစေသော အကြောင်းအရာ သို့မဟုတ် တံဆိပ်တပ်မထားသော အကြောင်းအရာများကို အပြီးအပိုင် ဖျက်လိုက်ပါမည်။\n\n4. တရားမျှတသောအသုံးပြုမှုနှင့် ရပ်ရွာအမူအကျင့်\n- မှတ်ချက်ကဏ္ဍများ၊ ဆွေးနွေးမှုဘုတ်များ၊ သို့မဟုတ် ပရိုမိုးရှင်းလင့်ခ်များ သို့မဟုတ် မသက်ဆိုင်သောအကြောင်းအရာများပါရှိသော ဖတ်ရှုခြင်းစာရင်းများကို စပမ်းမတင်ပါနှင့်။\n- စာဖတ်မက်ထရစ်များကို ခြယ်လှယ်ခြင်း၊ မဲအတုပြုလုပ်ခြင်း သို့မဟုတ် botting အကောင့်များကို တင်းတင်းကျပ်ကျပ် တားမြစ်ထားသည်။';

  @override
  String get contactUsTitle => 'ဆက်သွယ်ရန် & အကူအညီစင်တာ';

  @override
  String get contactUsContent =>
      'အကူအညီလိုပါသလား သို့မဟုတ် မေးစရာများ ရှိပါသလား။ ကျွန်ုပ်တို့သည် သင့်အတွက် ဤနေရာတွင်ရှိပါသည်။\n\n1. တရားဝင် ပံ့ပိုးကူညီမှု အီးမေးလ်\nနည်းပညာအကူအညီအတွက်၊ အကောင့်စုံစမ်းမေးမြန်းမှုများ၊ ငွေပေးချေမှု/ပိုက်ဆံအိတ်မေးခွန်းများ သို့မဟုတ် အထွေထွေတုံ့ပြန်ချက်အတွက်-\n- အီးမေးလ်: hello@codexstories.com\n- ပုံမှန်တုံ့ပြန်ချိန်- အလုပ်ချိန် 24-48 အတွင်း။\n\n2. စာရေးသူနှင့် အတည်ပြုခြင်း ပံ့ပိုးကူညီမှု\nအကယ်၍ သင်သည် အတည်ပြုထားသော တံဆိပ်အခြေအနေ၊ စာရင်းသွင်းမှု ဝင်ငွေ ပူးပေါင်းဆောင်ရွက်မှု သို့မဟုတ် စာချုပ်ဆိုင်ရာ စုံစမ်းမေးမြန်းမှုများကို လျှောက်ထားသည့် စာရေးဆရာဖြစ်ပါက-\n- ဘာသာရပ်စာကြောင်းရှေ့ဆက်- [စာရေးသူပံ့ပိုးကူညီမှု] သို့မဟုတ် [အတည်ပြုခြင်းတောင်းဆိုချက်]\n- hello@codexstories.com သို့ ပေးပို့ပါ။\n\n3. မူပိုင်ခွင့်နှင့် DMCA အသိအမှတ်ပြု သတိပေးချက်များ\nCodex ရှိ အကြောင်းအရာသည် သင့်မူပိုင်ခွင့်ကို ချိုးဖောက်သည်ဟု သင်ယုံကြည်ပါက၊ ကျေးဇူးပြု၍ ပေးဆောင်ပါ-\n- မူပိုင်ခွင့်ရထားသောအလုပ်ကို ဖော်ထုတ်ခြင်း။\n- ချိုးဖောက်နေသောအကြောင်းအရာ၏ URL/လင့်ခ်။\n- ပိုင်ဆိုင်မှုအထောက်အထားနှင့် ဆက်သွယ်ရန်အချက်အလက်။\n- အကြောင်းအရာ [DMCA အသိပေးချက်] ဖြင့် hello@codexstories.com သို့ ပေးပို့ပါ။\n\n4. လူမှုရေးနှင့် အသိုင်းအဝိုင်း\nပလက်ဖောင်းအပ်ဒိတ်များ၊ စာရေးပြိုင်ပွဲများနှင့် စာဖတ်ခြင်းစိန်ခေါ်မှုများအတွက် ကျွန်ုပ်တို့၏တရားဝင်ချန်နယ်များကို လိုက်နာပါ။';

  @override
  String get legalDisclosureFullContent =>
      'ဥပဒေအချက်အလက်၊ ငွေရှာခြင်းမူဝါဒနှင့် ငြင်းဆိုချက်\nနောက်ဆုံးမွမ်းမံမှု- 2026\n\n1. ဒစ်ဂျစ်တယ်ဒင်္ဂါးပြားစီးပွားရေး\n- Codex တွင်ဝယ်ယူသည့်ဒင်္ဂါးများသည် ပရီမီယံအခန်းများ၊ အကြံပြုချက်ရေးသားသူများနှင့် သီးသန့်အကြောင်းအရာများကို ဝင်ရောက်ကြည့်ရှုရန် သီးသန့်အသုံးပြုသည့် virtual in-app ကုန်ပစ္စည်းများဖြစ်သည်။\n- အကြွေစေ့အတုများသည် ငွေသားနှင့်ညီမျှသောငွေကို မကိုင်ဆောင်ဘဲ ပလက်ဖောင်းပြင်ပသို့ ပြန်အမ်းခြင်း သို့မဟုတ် လွှဲပြောင်းခြင်းမပြုနိုင်ပါ။\n\n2. စာရေးဆရာများ၏ ဝင်ငွေများ နှင့် ထုတ်ယူခွင့်များ\n- သော့ခတ်ထားသောအခန်းများ၊ စာရင်းသွင်းသူဖြတ်သန်းခွင့်များနှင့် အကြံပြုချက်များမှတစ်ဆင့် အကြွေစေ့များရရှိသော စိစစ်ပြီးသောစာရေးဆရာများသည် Writer Wallet မှတစ်ဆင့် fiat ပေးချေမှုများကို တောင်းဆိုနိုင်သည်။\n- ပေးချေမှုတောင်းဆိုချက်များသည် အနိမ့်ဆုံး ငွေထုတ်ရမည့် သတ်မှတ်ချက်များ၊ စံလုပ်ဆောင်နေမှုများကို စိစစ်ခြင်းနှင့် ဒေသဆိုင်ရာ အခွန်စည်းမျဉ်းများ နှင့် သက်ဆိုင်ပါသည်။\n\n3. ပလပ်ဖောင်း အခကြေးငွေနှင့် လုပ်ငန်းလည်ပတ်မှု ကုန်ကျစရိတ်များ\n- Codex သည် ဆာဗာအခြေခံအဆောက်အအုံ၊ cloud ဒေတာသိုလှောင်မှု၊ ငွေပေးချေမှုပရိုဆက်ဆာကော်မရှင်များနှင့် စဉ်ဆက်မပြတ်အင်္ဂါရပ်များကို ပြုပြင်ထိန်းသိမ်းရန်အတွက် စံပလက်ဖောင်းအခကြေးငွေကို ဆက်လက်ထိန်းသိမ်းထားသည်။\n\n4. တာဝန်ဝတ္တရား၏ ငြင်းဆိုချက်\n- အသုံးပြုသူဖန်တီးထားသော ဇာတ်လမ်းများ၊ မှတ်ချက်များနှင့် ဆွေးနွေးမှုများအားလုံးသည် ၎င်းတို့၏ သက်ဆိုင်ရာ စာရေးသူများ၏ အမြင်များကိုသာ ကိုယ်စားပြုပါသည်။\n- Codex သည် ဝန်ဆောင်မှုကို အနှောက်အယှက်မရှိ သို့မဟုတ် အမှားအယွင်းမရှိဖြစ်မည်ဟု အာမမခံနိုင်သော်လည်း အမြင့်ဆုံးယုံကြည်စိတ်ချရမှုနှင့် ဒေတာခိုင်မာမှုအတွက် ကြိုးပမ်းသည်။';

  @override
  String get webGuestBannerText =>
      'Codex ရှိ ဇာတ်လမ်းများနှင့် အခန်းများကို ဖတ်ရှုရန် ကျေးဇူးပြု၍ ဝင်ရောက်ပါ။';

  @override
  String get storyPricingSettings => 'ဇာတ်လမ်းစျေးနှုန်း ဆက်တင်များ';

  @override
  String get manageStory => 'စီမံပါ။';

  @override
  String get notificationsSeoDesc => 'Codex အသိပေးချက်နှင့် တုံ့ပြန်ချက်စင်တာ။';

  @override
  String get notificationsSubtitle =>
      'သင့်ဇာတ်လမ်းများ၊ ဖတ်ရှုခြင်း အပြန်အလှန်တုံ့ပြန်မှုများနှင့် အသိုင်းအဝိုင်းဆိုင်ရာ ကြေညာချက်များဆိုင်ရာ လုပ်ဆောင်ချက်';

  @override
  String get markAllReadSuccess =>
      'အကြောင်းကြားချက်အားလုံးကို ဖတ်ပြီးကြောင်း အမှတ်အသားပြုထားသည်။';

  @override
  String get supportAndFeedback => 'ပံ့ပိုးမှုနှင့် တုံ့ပြန်ချက်';

  @override
  String get noNotificationsYet => 'အကြောင်းကြားချက်များ မရှိသေးပါ။';

  @override
  String get contactCodexTeam => 'Codex အဖွဲ့ကို ဆက်သွယ်ပါ။';

  @override
  String get contactCodexTeamDesc =>
      'သင်၏ အကြံပြုချက်၊ လုပ်ဆောင်ချက် အကြံဉာဏ်များ သို့မဟုတ် နည်းပညာဆိုင်ရာ ပြဿနာများကို ကျွန်ုပ်တို့နှင့် မျှဝေပါ။';

  @override
  String get feedbackSentSuccess =>
      'သင့်အကြံပြုချက်ကို အောင်မြင်စွာ ပေးပို့ပြီးပါပြီ။ ကျေးဇူးတင်ပါသည်!';

  @override
  String get loginToViewNotifications =>
      'သင့်အကြောင်းကြားချက်များကို ကြည့်ရှုရန် အကောင့်ဝင်ပါ။';

  @override
  String get leaderboardSeoDesc =>
      'Codex ဦးဆောင်ဘုတ်- ထိပ်တန်းအဆင့် စာရေးဆရာများ၊ ခေတ်စားနေသော လက်ရာများနှင့် အတက်ကြွဆုံး စာဖတ်သူများ။';

  @override
  String get leaderboardSubtitle =>
      'ထိပ်တန်းအဆင့် စာရေးဆရာများ၊ ခေတ်စားနေသော လက်ရာများနှင့် Codex ရှိ အတက်ကြွဆုံး စာဖတ်သူများ';

  @override
  String get metricReads => 'ဖတ်တယ်။';

  @override
  String get liste => 'စာရင်း';

  @override
  String get alinti => 'ကိုးကား';

  @override
  String get kategorilerVeKanallar => 'အမျိုးအစားများနှင့် ချန်နယ်များ';

  @override
  String get tartismaBaslatAciklama =>
      'သင့်အတွေးအမြင်များကို အသိုင်းအဝိုင်းနှင့် မျှဝေပါ၊ မေးခွန်းများမေးပါ သို့မဟုတ် သီအိုရီများကို ဆွေးနွေးပါ။';

  @override
  String get reklamKoduHtmlScript =>
      'ကြော်ငြာကုဒ် (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'အမြန်ထုတ်ဝေရန်';

  @override
  String get gundemdekiKonular => 'ခေတ်စားနေသော အကြောင်းအရာများ';

  @override
  String get ilkTartismayiSenBaslat =>
      'ဤနေရာတွင် မည်သည့်အကြောင်းအရာကိုမျှ မဖွင့်ရသေးပါ။ ဆွေးနွေးမှုတစ်ခုစတင်ရန် ပထမဆုံးဖြစ်ပါ။';

  @override
  String get etiketEkleHint => 'တဂ်များထည့်ပါ (ဥပမာ #fantasy၊ #characters)...';

  @override
  String get tartismaIcerigi => 'ဆွေးနွေးချက် အကြောင်းအရာ';

  @override
  String get hikayeBagla => 'ဇာတ်လမ်းတွဲ';

  @override
  String get reklamKoduHint =>
      'သင်၏ <script>...</script> သို့မဟုတ် <ins class=\'adsbygoogle\'>...</ins> ကုဒ်ကို ဤနေရာတွင် ကူးထည့်ပါ။';

  @override
  String get inceleDetay => 'စူးစမ်းပါ။';

  @override
  String get sohbetlerdeAra => 'ချတ်များတွင် ရှာပါ...';

  @override
  String get bannerBaslik => 'ဆိုင်းဘုတ် ခေါင်းစဉ်';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'ဝဘ်ဆိုက်တစ်လျှောက် မူရင်းနှင့် ဇာတ်ညွှန်းကြော်ငြာနေရာချထားမှုများကို ဖွင့်ပါ။';

  @override
  String get saatOnce => 'လွန်ခဲ့သော နာရီပိုင်း';

  @override
  String get lutfenBirBaslikGirin => 'ခေါင်းစဉ်တစ်ခုထည့်ပါ။';

  @override
  String get sponsorlu => 'စပွန်ဆာ';

  @override
  String get sponsorluIcerik => 'ပံ့ပိုးပေးထားသော အကြောင်းအရာ';

  @override
  String get gorsel => 'ပုံ';

  @override
  String get kanallardaAra => 'ချန်နယ်များတွင် ရှာဖွေပါ...';

  @override
  String get sen => 'မင်း';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'ဆွေးနွေးချက်ကို အောင်မြင်စွာ ထုတ်ပြန်လိုက်ပါပြီ။';

  @override
  String get oku => 'ဖတ်ပါ။';

  @override
  String get tartismaIcerikHint =>
      'မင်းရဲ့ အတွေးတွေက ဘာလဲ။ အသေးစိတ်ကို ဒီမှာရေးပါ...';

  @override
  String get hikayeSec => 'ဇာတ်လမ်းကို ရွေးပါ။';

  @override
  String get tartismaBasligiHint =>
      'အဓိကအကြောင်းအရာကို အကျဉ်းချုံးပြီး ဆွဲဆောင်မှုရှိတဲ့ ခေါင်းစဉ်တစ်ခုရေးပါ...';

  @override
  String get sponsorluIcerikAciklama =>
      'ကျွန်ုပ်တို့၏အသိုင်းအဝိုင်းအတွက် ရွေးချယ်ထားသော အကြံပြုချက်များနှင့် ထုတ်ဝေသူကြေညာချက်များ။';

  @override
  String get baglantiPanoyaKopyalandi => 'လင့်ခ်ကို ကလစ်ဘုတ်သို့ ကူးယူထားသည်။';

  @override
  String get haftaninYazarlari => 'ရက်သတ္တပတ်စာရေးဆရာများ';

  @override
  String get egik => 'စာလုံးစောင်း';

  @override
  String get birHataOlustu => 'အမှားအယွင်းတစ်ခု ဖြစ်ပွားခဲ့သည်။';

  @override
  String get teoriVeInceleme => 'သီအိုရီနှင့် သုံးသပ်ချက်';

  @override
  String get yenile => 'ပြန်လည်စတင်ပါ။';

  @override
  String get gorselEkle => 'ပုံထည့်ပါ။';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'ဆက်တင်များကို အောင်မြင်စွာ သိမ်းဆည်းပြီးပါပြီ။';

  @override
  String get lutfenBirIcerikGirin =>
      'ကျေးဇူးပြု၍ ဆွေးနွေးထားသော အကြောင်းအရာကို ထည့်သွင်းပါ။';

  @override
  String get yazarlarYukleniyor => 'စာရေးဆရာများကို ဖွင့်နေသည်...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'စိတ်ကြိုက်စပွန်ဆာ/ပရိုမိုးရှင်းနဖူးစည်းများ ဆက်တင်များ';

  @override
  String get sonucBulunamadi => 'ရလဒ်များမတွေ့ပါ။';

  @override
  String get ornekBannerAciklama =>
      'ဥပမာ- ကျွန်ုပ်တို့၏စိတ်ကူးယဉ်စီးရီးအသစ်ကို ယခုရှာဖွေလိုက်ပါ။';

  @override
  String get yeniBirTartismaBaslat => 'ဆွေးနွေးပွဲအသစ်တစ်ခု စတင်ပါ။';

  @override
  String get iptal => 'မလုပ်တော့';

  @override
  String get dakikaOnce => 'မိနစ်အကြာ';

  @override
  String get mesajlar => 'စာတို';

  @override
  String get toplulukKurallariKisa =>
      'လေးစားဖွယ်ဘာသာစကားကို အသုံးပြုပါ၊ နှောင့်ယှက်သူများအကြောင်း သတိပေးပါ၊ မူပိုင်ခွင့်ကို လေးစားပါ။';

  @override
  String get ornekBannerBaslik => 'ဥပမာ- ရက်သတ္တပတ်၏ အထူးအသားပေးစာအုပ်';

  @override
  String get birKanalSecin => 'ချန်နယ်တစ်ခုကို ရွေးပါ။';

  @override
  String get reklamAyarlariniKaydet => 'ကြော်ငြာဆက်တင်များကို သိမ်းဆည်းပါ။';

  @override
  String get bannerHedefBaglanti => 'ဆိုင်းဘုတ်ပစ်မှတ်လင့်ခ် (URL)';

  @override
  String get kanallar => 'ချန်နယ်များ';

  @override
  String get reklamlariEtkinlestir => 'ကြော်ငြာများကိုဖွင့်ပါ။';

  @override
  String get tartismaBasligi => 'ဆွေးနွေးချက်ခေါင်းစဉ်';

  @override
  String get kalin => 'ရဲရင့်သည်။';

  @override
  String get hikayeAraHint =>
      'ဇာတ်လမ်းခေါင်းစဉ် သို့မဟုတ် စာရေးသူကို ရှာဖွေပါ...';

  @override
  String get bagliHikaye => 'ပူးတွဲဇာတ်လမ်း';

  @override
  String get yeniBirSohbetBaslatin =>
      'စာဖတ်သူ သို့မဟုတ် စာရေးဆရာနှင့် စကားစမြည်ပြောရန် မက်ဆေ့ဂျ်အသစ်ကို ရှာဖွေပါ သို့မဟုတ် အသုံးပြုပါ။';

  @override
  String get tartismayiYayinla => 'ဆွေးနွေးချက်ထုတ်ပြန်ခြင်း။';

  @override
  String get profil => 'ကိုယ်ရေးအကျဉ်း';

  @override
  String get yazarlikTavsiyesi => 'အကြံဉာဏ်များရေးသားခြင်း။';

  @override
  String get kod => 'ကုတ်';

  @override
  String get reklamYonetimi => 'ကြော်ငြာစီမံခန့်ခွဲမှု';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'သင့်အတွေးအမြင်များ၊ သီအိုရီများ သို့မဟုတ် မေးခွန်းများကို အသိုင်းအဝိုင်းနှင့် မျှဝေပါ...';

  @override
  String get reklamYonetimiAciklama =>
      'ဝဘ်ဆိုက်တစ်လျှောက် ကြော်ငြာနှင့် ပံ့ပိုးပေးသည့်နေရာများကို စီစဉ်သတ်မှတ်ပါ။';

  @override
  String get toplulukKurallari => 'လူထုလမ်းညွှန်ချက်များ';

  @override
  String get hikayeHakkinda => 'ဇာတ်လမ်းအကြောင်း';

  @override
  String get bannerAciklama => 'ဆိုင်းဘုတ်ဖော်ပြချက်';

  @override
  String get bannerGorselUrl => 'နဖူးစည်းပုံ URL';

  @override
  String get direktMesajlar => 'တိုက်ရိုက်မက်ဆေ့ခ်ျများ';

  @override
  String get kesfet => 'စူးစမ်းပါ။';

  @override
  String get birSohbetSecin => 'Chat တစ်ခုကို ရွေးပါ။';

  @override
  String get pulseSixtyLanguagesLiterature => 'ဘာသာစကား ၆၀ ဖြင့် စာပေ';

  @override
  String get pulseAudioStoriesAndNarration =>
      'အသံဇာတ်လမ်းများနှင့် ဇာတ်ကြောင်းပြောပြခြင်း';

  @override
  String get pulseInteractiveAndCoAuthored =>
      'အပြန်အလှန်တုံ့ပြန်မှုနှင့် စာရေးဆရာပေါင်းစုံ';

  @override
  String get pulseWriterAndReaderClubs => 'စာရေးဆရာနှင့် စာဖတ်သူကလပ်များ';

  @override
  String get appleSignInAdminTitle => 'Apple ဖြင့် အကောင့်ဝင်ပါ';

  @override
  String get appleSignInAdminSubtitle =>
      'ဝဘ်နှင့် မိုဘိုင်းအသုံးပြုသူများအတွက် Apple ဖြင့် အကောင့်ဝင်ရန် ရွေးချယ်ခွင့်ကို ပြပါ သို့မဟုတ် ဝှက်ပါ။';

  @override
  String get secureAuthNote =>
      'လုံခြုံပြီး ကုဒ်ဝှက်ထားသော အကောင့်ဝင်ခြင်း • သင့်ကိုယ်ရေးကိုယ်တာကို ကာကွယ်ထားပါသည်';

  @override
  String get kitapKulubu => 'စာဖတ်အသင်း';

  @override
  String get yazarlikTavsiyeleri => 'စာရေးနည်း အကြံပြုချက်များ';

  @override
  String get karakterAnalizi => 'ဇာတ်ကောင် ခွဲခြမ်းစိတ်ဖြာမှု';

  @override
  String get evrenTasarimi => 'ကမ္ဘာတည်ဆောက်ခြင်း';

  @override
  String get sesliHikayeler => 'အသံထွက် ဇာတ်လမ်းများ';

  @override
  String get codexUyesi => 'Codex အဖွဲ့ဝင်';

  @override
  String get tartisma => 'ဆွေးနွေးချက်';

  @override
  String get tumAkis => 'ဖိဒ်အားလုံး';

  @override
  String get populerVeTrend => 'လူကြိုက်များ & ခေတ်စားနေသော';

  @override
  String get benimBasliklarim => 'ကျွန်ုပ်၏ ခေါင်းစဉ်များ';

  @override
  String get okur => 'စာဖတ်သူ';

  @override
  String get anladim => 'GOT IT';

  @override
  String get baglantiyiKopyala => 'Copy Link';

  @override
  String get tartisBaglantiKopyalandi => 'Discussion link copied to clipboard!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Are you sure you want to delete this comment?';

  @override
  String get yorumuSil => 'Delete Comment';

  @override
  String get userProfileNotFoundDesc =>
      'The user profile you are looking for does not exist or has been deleted.';

  @override
  String get accountDeleted => 'Account Deleted';

  @override
  String get accountDeletedDesc =>
      'This user has deleted their account or the account is no longer active.';

  @override
  String get yazaraAboneOl => 'Subscribe to Author';

  @override
  String get jetonPaketleri => 'Coin Packages';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s link copied to clipboard!';

  @override
  String get seckinIcerik => 'Premium Content';

  @override
  String get yazarProfilineGit => 'GO TO PROFILE';

  @override
  String get kayitliKitaplar => 'Saved Stories';

  @override
  String get kutuphanemdeAraHint => 'Search in library (title, author)...';

  @override
  String get sonEklenenler => 'Recently Added';

  @override
  String get sonOkunanlar => 'Recently Read';

  @override
  String get dilVeBolge => 'Language & Region';

  @override
  String get gorselIipucu => 'Image Tip';

  @override
  String get galeriyiAc => 'Open Gallery';

  @override
  String get versiyon => 'Version';

  @override
  String get bugunKatildin => 'Joined today';

  @override
  String get bugunKatildi => 'Joined today';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'You have no subscriptions yet.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'You can subscribe to your favorite writers to support them.';

  @override
  String get toplamAbonelik => 'Total Subscriptions';

  @override
  String get sizeOzelAvantajlar => 'Your Exclusive Benefits:';

  @override
  String get bolumOkundu => 'ch. read';

  @override
  String get kararSorusu => 'Decision Question';

  @override
  String get kararSorusuOrnek => 'e.g. Should Sarah open the door?';

  @override
  String get henuzAbonenizBulunmuyor => 'You have no subscribers yet.';

  @override
  String get satinAlAction => 'BUY';

  @override
  String get tumunuSatinAl => 'Buy All Chapters';

  @override
  String get tumBolumleriTekSeferdeAc => 'Unlock all chapters at once';

  @override
  String get tumBolumlerAcildi => 'All chapters unlocked! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Pricing updated successfully! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Set custom chapter and bulk unlock pricing';

  @override
  String get yetersizBakiyeHata => 'Insufficient balance or an error occurred.';

  @override
  String get readAction => 'Read';

  @override
  String get inceleAction => 'View';

  @override
  String get yeniListeOlustur => 'Create New List';

  @override
  String get koleksiyonOlusturuldu => 'Collection created!';

  @override
  String get listeyiSil => 'Delete List';

  @override
  String get listeSilindi => 'List deleted.';

  @override
  String get inLibrary => 'In Library';

  @override
  String get addToLibrary => 'Add to Library';

  @override
  String get harikaExclamation => 'Awesome!';

  @override
  String get abonelereSunulanAvantajlar => 'Benefits for Subscribers:';

  @override
  String get toplamAbone => 'Total Subscribers';

  @override
  String get communityNewsHeadline => 'ကွန်မြူနတီ လှုပ်ရှားမှု';

  @override
  String get communityLiveBadge => 'တိုက်ရိုက်';

  @override
  String communityUserJoined(String name) {
    return '$name သည် Codex သို့ ဝင်ရောက်ခဲ့သည်! ကြိုဆိုပါသည်! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name သည် ပထမဆုံး စာအုပ်ကို ထုတ်ဝေခဲ့သည်- «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name သည် ဇာတ်လမ်းအသစ်ကို မျှဝေခဲ့သည်- «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» သည် ယခု ခေတ်စားနေသည်! 🔥';
  }

  @override
  String get communityJustNow => 'ယခုလေးတင်';

  @override
  String get communityViewAction => 'ကြည့်ရှုရန်';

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
  String get exploreSubtitle =>
      'ဇာတ်လမ်းများ၊ စကြဝဠာများနှင့် စာရေးဆရာများကို ရှာဖွေပါ';

  @override
  String get popularGenres => 'လူကြိုက်များသော အမျိုးအစားများ';

  @override
  String get genresCountSuffix => 'အမျိုးအစားများ';

  @override
  String get curatedBadge => 'ရွေးချယ်ထားသော';

  @override
  String get topTenBadge => 'ထိပ်တန်း ၁၀';

  @override
  String get trendingRankBadge => 'ခေတ်စားနေသော';

  @override
  String get storyCountUnit => 'လက်ရာများ';

  @override
  String get codexOriginalBadge => 'CODEX မူရင်း';

  @override
  String get newReleases => 'အသစ်ထွက်ရှိမှုများ';

  @override
  String get popularAuthors => 'လူကြိုက်များသော စာရေးဆရာများ';

  @override
  String get anonymousUser => 'အမည်မဖော်လိုသူ';

  @override
  String get newBadge => 'အသစ်';

  @override
  String get chapterDecisionPoll => 'အခန်းဆုံး ဆုံးဖြတ်ချက် မဲဆန္ဒခံယူပွဲ';

  @override
  String get pollClosed => 'ပိတ်ပါပြီ';

  @override
  String pollSubtitleDesc(int count) {
    return 'စာရေးသူသည် မဲအများဆုံးရွေးချယ်မှုအပေါ် မူတည်၍ နောက်အခန်းကို ရေးသားနိုင်သည် • $count မဲ';
  }

  @override
  String pollVoteCount(int count) {
    return '$count မဲ';
  }

  @override
  String get endOfChapterPollTitle =>
      'အခန်းဆုံး ဆုံးဖြတ်ချက် / ခန့်မှန်းချက် မဲဆန္ဒ';

  @override
  String get addEndOfChapterPoll => 'အခန်းဆုံးတွင် မဲကောက်ယူမှု ထည့်ပါ';

  @override
  String get endOfChapterPollDesc =>
      'စာဖတ်သူများသည် အခန်းအဆုံးတွင် ဇာတ်လမ်းရွေးချယ်မှုများကို မဲပေးနိုင်ပါသည်။';

  @override
  String get updateChapterAndPollDesc =>
      'အပြောင်းအလဲများနှင့် မဲဆန္ဒဆက်တင်များကို အပ်ဒိတ်လုပ်ပါ။';

  @override
  String get pollBadge => 'မဲဆန္ဒ';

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
