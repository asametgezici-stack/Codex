// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appName => 'કોડેક્સ';

  @override
  String get codyTitle => 'કોડીના';

  @override
  String get codySubtitle => 'સ્વાઇપ કરીને નવી વાર્તાઓ શોધો';

  @override
  String get publish => 'પ્રકાશિત કરો';

  @override
  String get selectStoryOptional => '1. વાર્તા પસંદ કરો (વૈકલ્પિક)';

  @override
  String get noStoryNeeded =>
      'તમારે તમારી પોસ્ટને વાર્તા સાથે લિંક કરવાની જરૂર નથી.';

  @override
  String get independentPost => 'સ્વતંત્ર પોસ્ટ';

  @override
  String get selectColor => 'રંગ પસંદ કરો';

  @override
  String get sendMessage => 'સંદેશ તરીકે મોકલો';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nમેં કોડેક્સ એપ્લિકેશન પર આ મહાન કોડીની શોધ કરી! ✨\nહમણાં ડાઉનલોડ કરો: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'કોડી બનાવો';

  @override
  String get livePreview => 'લાઈવ પૂર્વાવલોકન';

  @override
  String get quoteHint => 'અહીં એક આકર્ષક અવતરણ લખો...';

  @override
  String get gradientPresets => 'ગ્રેડિયન્ટ પ્રીસેટ્સ';

  @override
  String get codySuccess => 'કોડી સફળતાપૂર્વક ઉમેરાઈ! 🎉';

  @override
  String get codyEmpty => 'હજુ સુધી કોઈ કોડી નથી.';

  @override
  String get saved => 'સાચવેલ';

  @override
  String get savedTeasersSubtitle => 'તમારી સાચવેલી પોસ્ટ્સ';

  @override
  String get noSavedTeasers => 'તમે હજી સુધી કોઈ પોસ્ટ સાચવી નથી.';

  @override
  String get readingList => 'વાંચન સૂચિ';

  @override
  String get premiumMembership => 'પ્રીમિયમ સભ્યપદ';

  @override
  String get premiumBenefit => 'અમર્યાદિત વાંચન અને લેખન';

  @override
  String get readingHistory => 'વાંચન ઇતિહાસ';

  @override
  String get coinStore => 'સિક્કાની દુકાન';

  @override
  String get dayMode => 'દિવસ મોડ';

  @override
  String get nightMode => 'નાઇટ મોડ';

  @override
  String get helpSupport => 'મદદ અને આધાર';

  @override
  String get shareApp => 'એપ શેર કરો';

  @override
  String get viewProfile => 'પ્રોફાઇલ જુઓ';

  @override
  String get shareAppText =>
      'કોડેક્સ - વાર્તા વાંચન અને લેખન પ્લેટફોર્મ\n\nહજારો વાર્તાઓ શોધો, તમારી પોતાની લખો!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'શોધો';

  @override
  String get noDiscoverContent => 'હજી સુધી શોધવા માટે કોઈ સામગ્રી નથી.';

  @override
  String sharedTeaser(String title) {
    return 'કોડી શેર કરી: $title';
  }

  @override
  String sentTo(String name) {
    return '$name ને મોકલેલ';
  }

  @override
  String get sendToFriend => 'મિત્રને મોકલો';

  @override
  String get searchFriend => 'મિત્રો માટે શોધો...';

  @override
  String get ok => 'ઓકે';

  @override
  String get cancel => 'રદ કરો';

  @override
  String get delete => 'કાઢી નાખો';

  @override
  String error(String errorMessage) {
    return 'ભૂલ: $errorMessage';
  }

  @override
  String get loading => 'લોડ કરી રહ્યું છે...';

  @override
  String get trendingStories => 'ટ્રેન્ડિંગ સ્ટોરીઝ 🔥';

  @override
  String get bestOfWeek => 'અઠવાડિયાનું શ્રેષ્ઠ';

  @override
  String get bestOfWeekDesc => 'આ અઠવાડિયે સૌથી વધુ વાંચ્યું';

  @override
  String get hiddenGems => 'હિડન જેમ્સ';

  @override
  String get hiddenGemsDesc => 'શોધવાની રાહ જોઈ રહ્યા છીએ';

  @override
  String get shortAndSweet => 'શોર્ટ એન્ડ સ્વીટ';

  @override
  String get shortAndSweetDesc => 'વાર્તાઓ તમે એક બેઠકમાં સમાપ્ત કરી શકો છો';

  @override
  String get featuredCollections => 'વૈશિષ્ટિકૃત સંગ્રહો';

  @override
  String get freshAuthors => 'તાજા લેખકો 🌟';

  @override
  String get waitingToBeDiscovered => 'શોધવાની રાહ જોઈ રહ્યા છીએ 💎';

  @override
  String get whatsYourMood => 'તમારો મૂડ શું છે?';

  @override
  String get moodSad => 'ઉદાસ';

  @override
  String get moodExciting => 'ઉત્તેજક';

  @override
  String get moodRomantic => 'રોમેન્ટિક';

  @override
  String get moodScary => 'ડરામણી';

  @override
  String get moodRelaxing => 'હળવાશ';

  @override
  String get moodMysterious => 'રહસ્યમય';

  @override
  String get moodFunny => 'રમુજી';

  @override
  String get processing => 'પ્રક્રિયા કરી રહ્યું છે...';

  @override
  String get save => 'સાચવો';

  @override
  String get update => 'અપડેટ કરો';

  @override
  String get add => 'ઉમેરો';

  @override
  String get close => 'બંધ કરો';

  @override
  String get send => 'મોકલો';

  @override
  String get share => 'શેર કરો';

  @override
  String get message => 'સંદેશ';

  @override
  String get linkCopied => 'લિંક ક્લિપબોર્ડ પર કૉપિ કરી';

  @override
  String get edit => 'સંપાદિત કરો';

  @override
  String get remove => 'દૂર કરો';

  @override
  String get unknown => 'અજ્ઞાત';

  @override
  String get status => 'સ્થિતિ';

  @override
  String get reject => 'અસ્વીકાર કરો';

  @override
  String get pay => 'પે';

  @override
  String get price => 'કિંમત';

  @override
  String get yes => 'હા';

  @override
  String get no => 'ના';

  @override
  String get all => 'બધા';

  @override
  String loginFailed(String error) {
    return 'લૉગિન નિષ્ફળ થયું: $error';
  }

  @override
  String generalError(String message) {
    return 'સામાન્ય ભૂલ: $message';
  }

  @override
  String get googleUser => 'Google વપરાશકર્તા';

  @override
  String get defaultBioReader => 'હેલો, હું નવો વાચક છું!';

  @override
  String get defaultBioWriter => 'હેલો, હું નવો લેખક છું!';

  @override
  String get fillAllFields => 'કૃપા કરીને તમામ ફીલ્ડ ભરો.';

  @override
  String get ageRestrictionError =>
      'આ એપનો ઉપયોગ કરવા માટે તમારી ઉંમર ઓછામાં ઓછી 13 વર્ષની હોવી જોઈએ.';

  @override
  String get unknownError => 'એક ભૂલ આવી, કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get login => 'લૉગિન કરો';

  @override
  String get signup => 'સાઇન અપ કરો';

  @override
  String get email => 'ઈમેલ';

  @override
  String get invalidEmail => 'તમે અમાન્ય ઇમેઇલ સરનામું દાખલ કર્યું છે.';

  @override
  String get username => 'વપરાશકર્તા નામ';

  @override
  String get usernameHint => 'ઉદા: પુસ્તકીય કીડો';

  @override
  String get usernameLengthError => 'ઓછામાં ઓછા 4 અક્ષરો.';

  @override
  String get usernameSpaceError => 'જગ્યાઓ સમાવી શકાતી નથી.';

  @override
  String get password => 'પાસવર્ડ';

  @override
  String get passwordLengthError => 'ઓછામાં ઓછા 6 અક્ષરો.';

  @override
  String get gender => 'જાતિ';

  @override
  String get female => 'સ્ત્રી';

  @override
  String get male => 'પુરુષ';

  @override
  String get preferNotToSay => 'ન કહેવાનું પસંદ કરે છે';

  @override
  String get birthDate => 'જન્મ તારીખ';

  @override
  String get select => 'પસંદ કરો';

  @override
  String get or => 'અથવા';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'ખાતું નથી? સાઇન અપ કરો';

  @override
  String get haveAccountLogin => 'પહેલેથી એકાઉન્ટ છે? લૉગિન કરો';

  @override
  String get oneLastStep => 'એક છેલ્લું પગલું! 🎉';

  @override
  String get completeInfoToContinue =>
      'ચાલુ રાખવા માટે તમારી માહિતી પૂર્ણ કરો.';

  @override
  String get chooseUsername => 'વપરાશકર્તા નામ પસંદ કરો';

  @override
  String get completeRegistration => 'નોંધણી પૂર્ણ કરો';

  @override
  String get loginNeededTitle => 'લોગિન જરૂરી';

  @override
  String get loginNeededSubtitle =>
      'આ ક્રિયા કરવા માટે તમારે લૉગ ઇન કરવાની જરૂર છે.';

  @override
  String get signInWithGoogle => 'Google સાથે સાઇન ઇન કરો';

  @override
  String get signInWithApple => 'Apple સાથે સાઇન ઇન કરો';

  @override
  String get otherLoginOptions => 'અન્ય લોગિન વિકલ્પો';

  @override
  String get writerPortal => 'રાઈટર પોર્ટલ';

  @override
  String get continuingStories => 'ચાલુ છે';

  @override
  String get completedStories => 'પૂર્ણ થયું';

  @override
  String get saving => 'સાચવી રહ્યું છે...';

  @override
  String get storyPublished => 'વાર્તા પ્રકાશિત!';

  @override
  String get draftCreated => 'ડ્રાફ્ટ બનાવ્યો!';

  @override
  String get writeNewStory => 'નવી વાર્તા લખો';

  @override
  String get noCompletedStories => 'તમારી પાસે હજી સુધી કોઈ પૂર્ણ વાર્તાઓ નથી.';

  @override
  String get noStoriesYet => 'તમારી પાસે હજુ સુધી કોઈ વાર્તાઓ નથી.';

  @override
  String get untitled => 'UNTITLE';

  @override
  String get draft => 'ડ્રાફ્ટ';

  @override
  String get createNewStory => 'નવી વાર્તા બનાવો';

  @override
  String get create => 'બનાવો';

  @override
  String get selectCover => 'કવર પસંદ કરો';

  @override
  String get storyTitleLabel => 'વાર્તાનું શીર્ષક';

  @override
  String get categoriesLabel => 'શ્રેણીઓ (ફક્ત 1 પસંદ કરો)';

  @override
  String get selectCategory => 'કેટેગરી પસંદ કરો';

  @override
  String get selectCategorySingle => 'કેટેગરી પસંદ કરો (માત્ર 1)';

  @override
  String get heroes => 'હીરો';

  @override
  String get addCharacterName => 'પાત્રનું નામ ઉમેરો';

  @override
  String get targetAudience => 'લક્ષ્ય પ્રેક્ષક';

  @override
  String get adultLabel => 'પુખ્ત (18+)';

  @override
  String get descriptionIntro => 'વર્ણન / પરિચય';

  @override
  String get writeIntroWithAI => 'AI સાથે પ્રસ્તાવના લખો';

  @override
  String get summaryHint =>
      'એક પ્રસ્તાવના અથવા સારાંશ લખો જે વાચકોને આકર્ષે છે...';

  @override
  String get addTagHint => 'ટેગ ઉમેરો (Enter દબાવો)';

  @override
  String get copyrights => 'કૉપિરાઇટ';

  @override
  String get copyrightType => 'કૉપિરાઇટ પ્રકાર';

  @override
  String get allRightsReserved => 'સર્વાધિકાર સુરક્ષિત';

  @override
  String get allRightsReservedDesc =>
      'લેખક પાસે આ કાર્યના તમામ અધિકારો છે. તેનો કોઈપણ ભાગ પરવાનગી વિના પુનઃઉત્પાદિત કરી શકાશે નહીં.';

  @override
  String get publicDomain => 'સાર્વજનિક ડોમેન';

  @override
  String get publicDomainDesc =>
      'આ કાર્ય કૉપિરાઇટ પ્રતિબંધોથી મુક્ત છે. કોઈપણ તેનો ઉપયોગ, ફેરફાર અને વિતરણ કરી શકે છે.';

  @override
  String get creativeCommonsAttribution => 'ક્રિએટિવ કોમન્સ (એટ્રિબ્યુશન)';

  @override
  String get creativeCommonsAttributionDesc =>
      'જ્યાં સુધી તેઓ લેખકને યોગ્ય શ્રેય આપે ત્યાં સુધી અન્ય લોકો આ કાર્યને શેર અને અનુકૂલન કરી શકે છે.';

  @override
  String get creativeCommonsNonCommercial => 'ક્રિએટિવ કોમન્સ (બિન-વ્યવસાયિક)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'અન્ય લોકો ક્રેડિટ સાથે, ફક્ત બિન-વ્યાવસાયિક હેતુઓ માટે આ કાર્યને શેર અને અનુકૂલિત કરી શકે છે.';

  @override
  String get copyrightAccept =>
      'મેં કૉપિરાઇટ નિયમો વાંચ્યા છે અને હું સંમત છું કે મારી વાર્તા મૂળ છે.';

  @override
  String get aiRequirementWarning =>
      'કૃપા કરીને AI માટે શીર્ષક, શ્રેણી અને ઓછામાં ઓછું એક અક્ષર દાખલ કરો.';

  @override
  String get aiGenerating => 'AI વાર્તાનો પ્રસ્તાવના લખી રહ્યું છે... 🤖';

  @override
  String get introCreated => 'પ્રસ્તાવના બનાવી! ✨';

  @override
  String get aiNoResponse => 'AI જવાબ આપી શક્યું નથી.';

  @override
  String get draftManagement => 'ડ્રાફ્ટ મેનેજમેન્ટ';

  @override
  String get published => 'પ્રકાશિત';

  @override
  String get completed => 'પૂર્ણ થયું';

  @override
  String get storyCompletedMsg =>
      'વાર્તા પૂર્ણ તરીકે ચિહ્નિત કરવામાં આવશે.\nઆ બતાવે છે કે વાર્તા સમાપ્ત થઈ ગઈ છે અને કોઈ નવા પ્રકરણો આવશે નહીં.\n\nવાર્તા \'પૂર્ણ\' ટેબ પર જશે.';

  @override
  String get storyContinuingMsg =>
      'વાર્તા ચાલુ તરીકે ચિહ્નિત કરવામાં આવશે અને \'ચાલુ\' ટેબ પર ખસેડવામાં આવશે.';

  @override
  String get completeStoryQuestion => 'સંપૂર્ણ વાર્તા?';

  @override
  String get continueStoryQuestion => 'વાર્તા ચાલુ રાખીએ?';

  @override
  String get storyCompletedSuccess => 'વાર્તા પૂર્ણ! 🎉';

  @override
  String get storyReactivated => 'વાર્તા ફરી સક્રિય થઈ.';

  @override
  String get editStoryDetails => 'વાર્તાની વિગતો સંપાદિત કરો';

  @override
  String get isStoryPaidQuestion => 'શું આ વાર્તા ચૂકવવામાં આવશે?';

  @override
  String get publishing => 'પ્રકાશિત કરી રહ્યું છે...';

  @override
  String get storyPublishedSuccess => 'વાર્તા પ્રકાશિત!';

  @override
  String get chapterUpdated => 'પ્રકરણ અપડેટ કર્યું!';

  @override
  String get chapterAdded => 'પ્રકરણ ઉમેર્યું';

  @override
  String get wordCountBonus => '🌟 1000+ શબ્દો! પોઈન્ટ્સ મેળવ્યા.';

  @override
  String get chapterDeleted => 'પ્રકરણ કાઢી નાખ્યું.';

  @override
  String get deleteStoryQuestion => 'વાર્તા કાઢી નાખીએ?';

  @override
  String get deleteStoryWarning =>
      'આ ક્રિયા પૂર્વવત્ કરી શકાતી નથી.\n\n- વાર્તા ડેટાબેઝમાંથી કાઢી નાખવામાં આવશે.\n- બધા પ્રકરણો કાઢી નાખવામાં આવશે.\n- તે વાચકોની પુસ્તકાલયોમાંથી દૂર કરવામાં આવશે.\n\nશું તમને ખાતરી છે?';

  @override
  String get yesDelete => 'હા, કાઢી નાખો';

  @override
  String get generalStats => 'સામાન્ય આંકડા';

  @override
  String get totalWords => 'કુલ શબ્દો';

  @override
  String get totalComments => 'કુલ ટિપ્પણીઓ';

  @override
  String get totalLikes => 'કુલ પસંદ';

  @override
  String get readDuration => 'સમયગાળો વાંચો';

  @override
  String get chapterInteractionAnalysis => 'પ્રકરણ ક્રિયાપ્રતિક્રિયા વિશ્લેષણ';

  @override
  String get mostRatedChapter => 'સૌથી વધુ રેટેડ પ્રકરણ';

  @override
  String get mostCommentedChapter => 'સૌથી વધુ ટિપ્પણી કરાયેલ પ્રકરણ';

  @override
  String get scopeAnalysis => 'સ્કોપ એનાલિસિસ';

  @override
  String get longestChapter => 'સૌથી લાંબો પ્રકરણ';

  @override
  String get shortestChapter => 'સૌથી નાનો પ્રકરણ';

  @override
  String get noData => 'કોઈ ડેટા નથી';

  @override
  String get noChaptersAdded => 'હજુ સુધી કોઈ પ્રકરણ ઉમેર્યા નથી.';

  @override
  String get scheduled => 'સુનિશ્ચિત';

  @override
  String get publishToAddChapters =>
      'પ્રકરણો ઉમેરવા માટે પ્રથમ વાર્તા પ્રકાશિત કરો.';

  @override
  String get writeNewChapter => 'નવું પ્રકરણ લખો';

  @override
  String get untitledChapter => 'શીર્ષક વિનાનું પ્રકરણ';

  @override
  String get editorLoadError => 'સંપાદક લોડ ભૂલ';

  @override
  String get chapterUpper => 'પ્રકરણ';

  @override
  String get aiWriterAssistant => '✨ AI લેખક સહાયક';

  @override
  String get continueStory => 'વાર્તા ચાલુ રાખો';

  @override
  String get aiContinueDesc =>
      'અગાઉના પ્રકરણોનું વિશ્લેષણ કરે છે અને ચાલુ રહે છે.';

  @override
  String get createDraftScene => 'ડ્રાફ્ટ / દ્રશ્ય બનાવો';

  @override
  String get aiDraftDesc => 'વિષય અને પાત્રો આપો, દ્રશ્ય બનાવો.';

  @override
  String get fixGrammar => 'વ્યાકરણ અને પ્રવાહને ઠીક કરો';

  @override
  String get aiFixDesc => 'વર્તમાન ટેક્સ્ટને સંપાદિત કરો.';

  @override
  String get sceneCreator => 'દ્રશ્ય સર્જક';

  @override
  String get sceneTopic => 'દ્રશ્ય વિષય / ઘટના';

  @override
  String get sceneTopicHint => 'ઉદા: અહેમદને જૂની છાતી મળી છે...';

  @override
  String get sceneCharacters => 'દ્રશ્યમાં પાત્રો';

  @override
  String get sceneCharactersHint => 'ઉદા: અહેમદ, આયસે...';

  @override
  String get aiReadingHistory => 'ભૂતકાળના પ્રકરણો વાંચો અને ચાલુ રાખો... 📖';

  @override
  String get storyContinued => 'વાર્તા ચાલુ રહી! ✨';

  @override
  String get turkish => 'ટર્કિશ';

  @override
  String get english => 'અંગ્રેજી';

  @override
  String get russian => 'રશિયન';

  @override
  String get german => 'જર્મન';

  @override
  String get french => 'ફ્રેન્ચ';

  @override
  String get spanish => 'સ્પેનિશ';

  @override
  String get italian => 'ઇટાલિયન';

  @override
  String get aiThinking => 'AI વિચારી રહ્યું છે... 🤖';

  @override
  String get added => 'ઉમેર્યું';

  @override
  String get aiResults => 'AI પરિણામો';

  @override
  String get publishingOptions => 'પ્રકાશન વિકલ્પો';

  @override
  String get publishNow => 'હમણાં પ્રકાશિત કરો';

  @override
  String get publishNowDesc => 'પ્રકરણ તરત જ દેખાય છે.';

  @override
  String get schedulePublish => 'શેડ્યૂલ પ્રકાશિત કરો';

  @override
  String get schedulePublishDesc => 'તારીખ અને સમય પસંદ કરવા માટે સ્ક્રોલ કરો.';

  @override
  String get selectDate => 'તારીખ પસંદ કરો';

  @override
  String get deleteChapter => 'પ્રકરણ કાઢી નાખો';

  @override
  String get deleteChapterConfirm =>
      'શું તમે ખરેખર આ પ્રકરણ કાઢી નાખવા માંગો છો?';

  @override
  String get draftSaved => 'ડ્રાફ્ટ સાચવ્યો.';

  @override
  String get editChapter => 'પ્રકરણ સંપાદિત કરો';

  @override
  String get newChapter => 'નવું પ્રકરણ';

  @override
  String get chapterTitleLabel => 'પ્રકરણ શીર્ષક';

  @override
  String wordCount(int count) {
    return '$count શબ્દો';
  }

  @override
  String get attention => 'ધ્યાન આપો!';

  @override
  String get seederWarning =>
      'આ ડેટાબેઝમાં 50 વપરાશકર્તાઓ અને સેંકડો વાર્તાઓ ઉમેરશે. ચાલુ રાખીએ?';

  @override
  String get seederSuccess => 'ટેસ્ટ ડેટા સફળતાપૂર્વક બનાવવામાં આવ્યો!';

  @override
  String get fixingData => 'ડેટા ફિક્સ કરી રહ્યું છે... કૃપા કરીને રાહ જુઓ.';

  @override
  String get dataFixed => 'ડેટા સફળતાપૂર્વક ઠીક થયો! તમે હવે શોધી શકો છો.';

  @override
  String get logoUpdated => 'લોગો અપડેટ કર્યો!';

  @override
  String get logoReset => 'ડિફૉલ્ટ લોગો પર રીસેટ કરો.';

  @override
  String get paymentSuccess => 'ચુકવણી સફળ.';

  @override
  String get requestRejected => 'વિનંતી નકારાઈ';

  @override
  String get userVerified => 'વપરાશકર્તા ચકાસાયેલ! બ્લુ ટીક આપવામાં આવી છે.';

  @override
  String get featuredLimitError =>
      'તમે પ્રદર્શિત કરવા માટે ફક્ત 5 પુસ્તકો ઉમેરી શકો છો.';

  @override
  String get addedToFeatured => 'શોકેસમાં પુસ્તક ઉમેર્યું!';

  @override
  String get removedFromFeatured => 'શોકેસમાંથી પુસ્તક દૂર કરવામાં આવ્યું!';

  @override
  String get addNewPackage => 'નવું પેકેજ ઉમેરો';

  @override
  String get editPackage => 'પેકેજ સંપાદિત કરો';

  @override
  String get coinAmountHint => 'સિક્કાની રકમ (ઉદા.: 100)';

  @override
  String get priceHint => 'કિંમત (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'પુષ્ટિકરણ કાઢી નાખો';

  @override
  String get packageDeleteWarning => 'આ પેકેજ સ્ટોરમાંથી દૂર કરવામાં આવશે.';

  @override
  String get adminPanel => 'એડમિન પેનલ';

  @override
  String get dashboard => 'ડેશબોર્ડ';

  @override
  String get sales => 'વેચાણ';

  @override
  String get payments => 'ચુકવણીઓ';

  @override
  String get approvals => 'મંજૂરીઓ';

  @override
  String get store => 'સ્ટોર';

  @override
  String get showcase => 'શોકેસ';

  @override
  String get settings => 'સેટિંગ્સ';

  @override
  String get generalStatus => 'સામાન્ય સ્થિતિ';

  @override
  String get totalRevenue => 'કુલ આવક';

  @override
  String get totalExpense => 'કુલ ખર્ચ';

  @override
  String get netProfit => 'ચોખ્ખો નફો';

  @override
  String get totalSales => 'કુલ વેચાણ';

  @override
  String get paidRequests => 'ચૂકવેલ વિનંતીઓ';

  @override
  String get databaseTools => 'ડેટાબેઝ સાધનો';

  @override
  String get createTestData => 'ટેસ્ટ ડેટા બનાવો (50 વપરાશકર્તાઓ)';

  @override
  String get fixData => 'હાલના ડેટાને ઠીક કરો (કીવર્ડ્સ ઉમેરો)';

  @override
  String get searchNameOrEmail => 'નામ અથવા ઈમેઈલ શોધો';

  @override
  String get noRecordFound => 'કોઈ રેકોર્ડ મળ્યો નથી.';

  @override
  String get noRequests => 'કોઈ અપીલ નથી.';

  @override
  String get noPendingRequests => 'કોઈ બાકી અપીલ નથી.';

  @override
  String get noEmail => 'કોઈ ઈમેઈલ નથી';

  @override
  String get noPackagesAdd => 'કોઈ પેકેજ નથી. ઉમેરો (+)';

  @override
  String get codexCoin => 'કોડેક્સ સિક્કો';

  @override
  String get searchBookTitle => 'પુસ્તકનું શીર્ષક શોધો...';

  @override
  String get bookNotFound => 'પુસ્તક મળ્યું નથી.';

  @override
  String showcaseNumber(int number) {
    return 'શોકેસ નંબર: $number';
  }

  @override
  String get addToShowcase => 'શોકેસમાં ઉમેરો';

  @override
  String get full5of5 => 'સંપૂર્ણ (5/5)';

  @override
  String get appearanceLogo => 'દેખાવ અને લોગો';

  @override
  String get currentLogo => 'વર્તમાન લોગો';

  @override
  String get uploadLogo => 'લોગો અપલોડ કરો';

  @override
  String get resetToDefault => 'ડિફોલ્ટ પર રીસેટ કરો';

  @override
  String logoSize(int size) {
    return 'લોગોનું કદ: ${size}px';
  }

  @override
  String get themeColors => 'થીમ રંગો';

  @override
  String get primaryColor => 'પ્રાથમિક રંગ';

  @override
  String get backgroundColor => 'પૃષ્ઠભૂમિ રંગ';

  @override
  String get pickColor => 'રંગ ચૂંટો';

  @override
  String get editorsChoice => 'સંપાદકની પસંદગી';

  @override
  String get readNow => 'હમણાં વાંચો';

  @override
  String get storiesOfTheDay => 'દિવસની વાર્તાઓ 📅';

  @override
  String get completedStoriesSection => 'પૂર્ણ વાર્તાઓ ✅';

  @override
  String get codexPicks => 'કોડેક્સ પસંદ ✨';

  @override
  String get immersiveStories => 'ઇમર્સિવ સ્ટોરીઝ 😲';

  @override
  String get codexOriginals => 'કોડેક્સ ઓરિજિનલ';

  @override
  String get popularTrend => 'લોકપ્રિય અને ટ્રેન્ડિંગ';

  @override
  String get browseCategories => 'શ્રેણીઓ બ્રાઉઝ કરો';

  @override
  String get homeTab => 'ઘર';

  @override
  String get exploreTab => 'શોધખોળ કરો';

  @override
  String get writeTab => 'લખો';

  @override
  String get libraryTab => 'પુસ્તકાલય';

  @override
  String get profileTab => 'પ્રોફાઇલ';

  @override
  String get codexAiEnabled => 'કોડેક્સ AI સક્ષમ';

  @override
  String get aiRequirementTitle => '💡 સિસ્ટમ આવશ્યકતાઓ';

  @override
  String get aiRequirementBody =>
      'કોડેક્સ AI એ ઉચ્ચ-પ્રદર્શન બુદ્ધિ છે જે વાર્તાના પાત્રો સાથે રીઅલ-ટાઇમ ક્રિયાપ્રતિક્રિયાની મંજૂરી આપે છે. શ્રેષ્ઠ અનુભવ માટે, અમે નીચેના સ્પેક્સની ભલામણ કરીએ છીએ:';

  @override
  String get aiWarningRisk =>
      '⚠️ ચેતવણી: જરૂરિયાતોથી નીચેના ઉપકરણોમાં વિલંબ અથવા અનપેક્ષિત ક્રેશ થઈ શકે છે.';

  @override
  String get aiMinRam => '• ન્યૂનતમ 4GB RAM (6GB+ ભલામણ કરેલ)';

  @override
  String get aiGpuRequired => '• OpenCL સપોર્ટ સાથે GPU';

  @override
  String get startAiChat => 'AI ચેટ શરૂ કરો';

  @override
  String get writersOfWeek => 'અઠવાડિયાના લેખકો';

  @override
  String get mostActive => 'સૌથી વધુ સક્રિય';

  @override
  String get continueReading => 'વાંચન ચાલુ રાખો';

  @override
  String get whereYouLeftOff => 'જ્યાં તમે છોડી દીધું';

  @override
  String get noStories => 'હજુ સુધી કોઈ વાર્તાઓ નથી.';

  @override
  String get writersFlow => 'લેખકોનો પ્રવાહ';

  @override
  String get storyDownloading => 'વાર્તા ડાઉનલોડ થઈ રહી છે...';

  @override
  String get downloadComplete => 'ડાઉનલોડ પૂર્ણ!';

  @override
  String get deleteConfirmationTitle => 'કાઢી નાખીએ?';

  @override
  String get deleteConfirmationBody =>
      'આ વાર્તા તમારા ઉપકરણમાંથી કાઢી નાખવામાં આવશે.';

  @override
  String get downloadsDeleted => 'ડાઉનલોડ્સ કાઢી નાખ્યા.';

  @override
  String get addedToLibrary => 'લાઇબ્રેરીમાં ઉમેર્યું!';

  @override
  String get removedFromLibrary => 'લાઇબ્રેરીમાંથી કાઢી નાખ્યું.';

  @override
  String get offlineWarning => 'કોઈ ઇન્ટરનેટ અને વાર્તા ડાઉનલોડ નથી.';

  @override
  String get offlineSelectChapter =>
      'ઑફલાઇન મોડ: કૃપા કરીને એક પ્રકરણ પસંદ કરો.';

  @override
  String get noChapters => 'હજુ સુધી કોઈ પ્રકરણો નથી.';

  @override
  String get chapter => 'પ્રકરણ';

  @override
  String get chapters => 'પ્રકરણો';

  @override
  String get chapterNotDownloaded => 'આ પ્રકરણ ડાઉનલોડ થયેલ નથી!';

  @override
  String get lockedChapter => 'લૉક પ્રકરણ';

  @override
  String get lockedContentWarning =>
      'આ કોડેક્સ મૂળ સામગ્રી છે. તમારે વાંચવા માટે અનલૉક કરવું આવશ્યક છે.';

  @override
  String get unlock => 'અનલોક કરો';

  @override
  String get unlockCost => 'કિંમત: 5 સિક્કા';

  @override
  String get chapterUnlockedEnjoy => 'પ્રકરણ અનલોક કર્યું! માણો.';

  @override
  String get insufficientCoins => 'અપૂરતા સિક્કા';

  @override
  String get insufficientCoinsBody =>
      'તમારી પાસે પર્યાપ્ત બેલેન્સ નથી. સ્ટોર પર જાઓ?';

  @override
  String get goToStore => 'સ્ટોર પર જાઓ';

  @override
  String get tipSent => 'ટીપ મોકલી!';

  @override
  String get supportAuthor => 'આધાર લેખક';

  @override
  String get supportAuthorBody =>
      'જો તમને આ વાર્તા ગમતી હોય, તો તમે લેખકને સમર્થન આપવા માટે સિક્કા મોકલી શકો છો.';

  @override
  String get likes => 'પસંદ';

  @override
  String get comments => 'ટિપ્પણીઓ';

  @override
  String get views => 'દૃશ્યો';

  @override
  String get readingTime => 'મિનિટ વાંચો';

  @override
  String get offlineMode => 'ઑફલાઇન મોડ';

  @override
  String get storyDownloadedOfflineMsg =>
      'આ વાર્તા ડાઉનલોડ કરેલ છે. તમે વાંચવાનું શરૂ કરી શકો છો.';

  @override
  String get deleteOfflineData => 'વાર્તા કાઢી નાખો (ઓફલાઇન ડેટા)';

  @override
  String get noInternetOrStoryNotFound => 'કોઈ ઇન્ટરનેટ કે વાર્તા મળી નથી.';

  @override
  String get author => 'લેખક';

  @override
  String get noSummary => 'કોઈ સારાંશ નથી.';

  @override
  String get summary => 'સારાંશ';

  @override
  String get characters => 'હીરો';

  @override
  String get adultWarning => 'પુખ્ત (18+)';

  @override
  String get general => 'જનરલ';

  @override
  String get copyrightUnknown => 'કોપીરાઈટ અજ્ઞાત';

  @override
  String get startReading => 'વાંચવાનું શરૂ કરો';

  @override
  String get youMayAlsoLike => 'તમને પણ ગમશે';

  @override
  String get cost5Coins => 'કિંમત: 5 સિક્કા';

  @override
  String get chapterUnlockedMsg => 'પ્રકરણ અનલોક કર્યું! માણો.';

  @override
  String get tipSentMsg => 'ટીપ મોકલી!';

  @override
  String get downloadCompleteMsg => 'ડાઉનલોડ પૂર્ણ!';

  @override
  String get insufficientBalance => 'અપૂરતું બેલેન્સ';

  @override
  String get tipSentSuccess => 'ટીપ મોકલી! 🎉';

  @override
  String get chapterLockedTitle => 'પ્રકરણ લૉક';

  @override
  String get chapterLockedDesc =>
      'તમારે આ કોડેક્સ ઓરિજિનલ પ્રકરણને વાંચવા માટે અનલૉક કરવું આવશ્યક છે.';

  @override
  String get unlockWith5Coins => '5 સિક્કા વડે અનલૉક કરો';

  @override
  String get addInlineComment => 'ઇનલાઇન ટિપ્પણી ઉમેરો';

  @override
  String get commentedText => 'ટિપ્પણી કરેલ ટેક્સ્ટ:';

  @override
  String get yourComment => 'તમારી ટિપ્પણી:';

  @override
  String get writeYourOpinion => 'તમારો અભિપ્રાય લખો...';

  @override
  String get saveComment => 'ટિપ્પણી સાચવો';

  @override
  String get inlineCommentSaved => 'ઇનલાઇન ટિપ્પણી સાચવી!';

  @override
  String get chapterComments => 'પ્રકરણ ટિપ્પણીઓ';

  @override
  String get inlineComments => 'ઇનલાઇન ટિપ્પણીઓ';

  @override
  String get beFirstToComment => 'ટિપ્પણી કરનાર પ્રથમ બનો!';

  @override
  String get noInlineComments =>
      'હજી સુધી કોઈ ઇનલાઇન ટિપ્પણીઓ નથી. એક ઉમેરવા માટે ટેક્સ્ટ પસંદ કરો!';

  @override
  String get writeChapterComment => 'તમારી ટિપ્પણી લખો...';

  @override
  String get commentSent => 'ટિપ્પણી મોકલી!';

  @override
  String get appearanceSettings => 'દેખાવ સેટિંગ્સ';

  @override
  String get theme => 'થીમ';

  @override
  String get dayTheme => 'દિવસ';

  @override
  String get sepiaTheme => 'સેપિયા';

  @override
  String get nightTheme => 'રાત્રિ';

  @override
  String get fontSize => 'ફોન્ટનું કદ';

  @override
  String get fontType => 'ફોન્ટ પ્રકાર';

  @override
  String get defaultFont => 'ડિફૉલ્ટ';

  @override
  String get serifFont => 'સેરીફ';

  @override
  String get monospaceFont => 'મોનોસ્પેસ';

  @override
  String get supportWriterTitle => 'સપોર્ટ રાઈટર 🎁';

  @override
  String get supportWriterDesc => 'લેખકનો આભાર માનવા માટે સિક્કા મોકલો.';

  @override
  String get editProfile => 'પ્રોફાઇલ સંપાદિત કરો';

  @override
  String get setProfilePic => 'પ્રોફાઇલ ચિત્ર સેટ કરો';

  @override
  String get setCoverPic => 'કવર પિક્ચર સેટ કરો';

  @override
  String get usernameError =>
      'વપરાશકર્તાનામ ઓછામાં ઓછા 4 અક્ષરોનું હોવું જોઈએ અને કોઈ જગ્યાઓ નથી.';

  @override
  String get basicInfo => 'મૂળભૂત માહિતી';

  @override
  String get displayName => 'DISPLAY NAME';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'વિગતો';

  @override
  String get location => 'LOCATION';

  @override
  String get birthDateLabel => 'જન્મ તારીખ (DD-MM-YYYY)';

  @override
  String get writingStyle => 'લેખન શૈલી';

  @override
  String get website => 'વેબસાઇટ';

  @override
  String get favGenre => 'મનપસંદ શૈલી';

  @override
  String get updateFullStory => 'સંપૂર્ણ વાર્તા અપડેટ કરો';

  @override
  String get updated => 'અપડેટ કર્યું!';

  @override
  String get writerWallet => 'લેખક વૉલેટ 💰';

  @override
  String get pleaseLogin => 'કૃપા કરીને લૉગિન કરો.';

  @override
  String get walletNotFound => 'વૉલેટ ડેટા મળ્યો નથી.';

  @override
  String get activateWallet => 'વૉલેટ સક્રિય કરો';

  @override
  String get totalEarnings => 'કુલ કમાણી';

  @override
  String get earned => 'કમાયા';

  @override
  String get commission => 'કમિશન';

  @override
  String get net => 'ચોખ્ખી';

  @override
  String get withdrawMoney => 'પૈસા ઉપાડો';

  @override
  String get lastTransactions => 'છેલ્લા વ્યવહારો';

  @override
  String get noTransactions => 'હજુ સુધી કોઈ વ્યવહારો નથી.';

  @override
  String get boughtChapter => 'એક પ્રકરણ ખરીદ્યું';

  @override
  String get withdrawalRequest => 'ઉપાડની વિનંતી';

  @override
  String withdrawableAmount(double amount) {
    return 'ઉપાડપાત્ર: $amount ₺';
  }

  @override
  String get fullName => 'પૂરું નામ';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'રકમ (TL)';

  @override
  String get submitRequest => 'વિનંતી સબમિટ કરો';

  @override
  String get requestReceived => 'ઉપાડની વિનંતી પ્રાપ્ત થઈ!';

  @override
  String get newFollower => 'નવા અનુયાયી 🎉';

  @override
  String get startedFollowingYou => 'તમને અનુસરવાનું શરૂ કર્યું!';

  @override
  String get unfollow => 'અનફૉલો કરો';

  @override
  String get follow => 'અનુસરો';

  @override
  String get weeklyRank => 'સાપ્તાહિક રેન્ક';

  @override
  String youAreRanked(int rank) {
    return 'તમે #$rank ક્રમાંકિત છો';
  }

  @override
  String get readingStats => 'વાંચન આંકડા';

  @override
  String get words => 'શબ્દો';

  @override
  String get books => 'પુસ્તકો';

  @override
  String get points => 'POINTS';

  @override
  String get streak => 'સ્ટ્રીક';

  @override
  String get badgeCollection => 'બેજ સંગ્રહ';

  @override
  String get favGenres => 'મનપસંદ શૈલીઓ';

  @override
  String get viewTable => 'કોષ્ટક જુઓ';

  @override
  String get stories => 'વાર્તાઓ';

  @override
  String get boards => 'બોર્ડ્સ';

  @override
  String get achievements => 'સિદ્ધિઓ';

  @override
  String get about => 'વિશે';

  @override
  String get addNewPhoto => 'નવો ફોટો ઉમેરો';

  @override
  String get uploading => 'અપલોડ કરી રહ્યું છે...';

  @override
  String get boardEmpty => 'બોર્ડ ખાલી';

  @override
  String get sharePhoto => 'ફોટો શેર કરો';

  @override
  String get writeDescription => 'વર્ણન લખો...';

  @override
  String get fastUploadStarted => 'ઝડપી અપલોડ શરૂ થયું...';

  @override
  String get success => 'સફળતા!';

  @override
  String get deletePhotoWarning =>
      'આ ફોટો તમારા બોર્ડમાંથી કાયમ માટે કાઢી નાખવામાં આવશે.';

  @override
  String get photoDeleted => 'ફોટો કાઢી નાખ્યો.';

  @override
  String get wordHunter => 'શબ્દ શિકારી';

  @override
  String get chapterBeast => 'પ્રકરણ બીસ્ટ';

  @override
  String get masterWriter => 'માસ્ટર રાઈટર';

  @override
  String get wordWizard => 'વર્ડ વિઝાર્ડ';

  @override
  String get commentator => 'કોમેન્ટેટર';

  @override
  String get critic => 'ક્રિટિક';

  @override
  String get phenomenon => 'ઘટના';

  @override
  String get explorer => 'એક્સપ્લોરર';

  @override
  String get streakCatcher => 'સ્ટ્રીક કેચર';

  @override
  String get librarian => 'ગ્રંથપાલ';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' માં કોઈ વાર્તા નથી.';
  }

  @override
  String get messages => 'સંદેશાઓ';

  @override
  String get noMessagesYet => 'હજુ સુધી કોઈ સંદેશા નથી.';

  @override
  String get searchUser => 'વપરાશકર્તા શોધો...';

  @override
  String get userNotFound => 'વપરાશકર્તા મળ્યો નથી';

  @override
  String get noChatHistory => 'કોઈ ઇતિહાસ નથી. હેલો કહો! 👋';

  @override
  String get photoMessage => '📷 ફોટો';

  @override
  String get writeMessage => 'સંદેશ લખો...';

  @override
  String get rooms => 'રૂમ';

  @override
  String get pinnedMessages => 'પિન કરેલા સંદેશા';

  @override
  String slowModeHint(int count) {
    return 'ધીમો મોડ સક્રિય (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName માં સંદેશ...';
  }

  @override
  String get searchMessagesHint => 'સંદેશાઓમાં શોધો...';

  @override
  String get channelType => 'ચેનલ પ્રકાર';

  @override
  String get generalChannel => 'સામાન્ય (દરેક વ્યક્તિ પોસ્ટ કરી શકે છે)';

  @override
  String get announcementChannel => 'જાહેરાત ચેનલ';

  @override
  String get onlyAdminsCanPost => 'ફક્ત એડમિન જ પોસ્ટ કરી શકે છે.';

  @override
  String get channelName => 'ચેનલનું નામ';

  @override
  String get readingBuddy => 'વાંચન બડી';

  @override
  String get matchModeClosed => 'મેચ મોડ બંધ';

  @override
  String get matchModeDesc =>
      'તમારા જેવા જ પુસ્તકો વાંચતા લોકોને મળવા માટે મેચ સિસ્ટમને સક્ષમ કરો.\n\nતમારા ફોટા અને રુચિઓ તમારા કાર્ડ તરીકે કાર્ય કરશે.';

  @override
  String get startMatching => 'મેચિંગ શરૂ કરો';

  @override
  String get whoAreYouLookingFor => 'તમે કોને શોધી રહ્યા છો?';

  @override
  String get everyone => 'દરેકને';

  @override
  String get matchFound => '🔥 મેચ મળી!';

  @override
  String matchedWith(String name) {
    return 'તમે $name સાથે મેળ ખાય છે!';
  }

  @override
  String get startChattingDesc =>
      'તમે Messages સ્ક્રીનમાં ચેટિંગ શરૂ કરી શકો છો.';

  @override
  String get keepSwiping => 'સ્વાઇપ કરતા રહો';

  @override
  String get writeMessageBtn => 'સંદેશ લખો';

  @override
  String get noOneLeft => 'અત્યારે કોઈ મેચ બાકી નથી.';

  @override
  String noOneInCat(String category) {
    return '$category માં કોઈ મળ્યું નથી.';
  }

  @override
  String get resetHistoryRetry => 'ઇતિહાસ રીસેટ કરો અને ફરી પ્રયાસ કરો';

  @override
  String get sameBookReason => 'એ જ પુસ્તક વાંચવું 📖';

  @override
  String get commonInterestsReason => 'સામાન્ય રુચિઓ 🎭';

  @override
  String get discoverNewReason => 'કોઈ નવું શોધો 👋';

  @override
  String get myLibrary => 'મારી લાઇબ્રેરી';

  @override
  String get downloads => 'ડાઉનલોડ કરો';

  @override
  String get libraryEmpty => 'પુસ્તકાલય ખાલી છે.\nઅન્વેષણમાંથી વાર્તાઓ ઉમેરો!';

  @override
  String get downloadsEmpty =>
      'કોઈ ડાઉનલોડ્સ નથી.\nતમે વાર્તાની વિગતોમાંથી ડાઉનલોડ કરી શકો છો.';

  @override
  String get deletingAllNotifications => 'બધી સૂચનાઓ કાઢી નાખી રહ્યાં છીએ...';

  @override
  String get noNotificationsToDelete => 'કાઢી નાખવા માટે કોઈ સૂચનાઓ નથી.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count સૂચનાઓ કાઢી નાખી.';
  }

  @override
  String deleteError(String error) {
    return 'કાઢી નાખવામાં ભૂલ: $error';
  }

  @override
  String get notifications => 'સૂચનાઓ';

  @override
  String get deleteAllConfirm => 'બધા કાઢી નાખો';

  @override
  String get deleteAllWarning =>
      'તમામ સૂચનાઓ કાઢી નાખવામાં આવશે. શું તમને ખાતરી છે?';

  @override
  String get profileInfoMissing => 'પ્રોફાઇલ માહિતી ખૂટે છે. સૂચના નોંધણી ભૂલ.';

  @override
  String get noNotifications => 'હજુ સુધી કોઈ સૂચનાઓ નથી.';

  @override
  String get newChapterPrefix => 'નવું પ્રકરણ:';

  @override
  String get newInlineCommentTitle => 'નવી ઇનલાઇન કોમેન્ટ 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name એ તમારી પસંદગી પર ટિપ્પણી કરી.';
  }

  @override
  String get deleteAccountWarning =>
      'જો તમે 30 દિવસની અંદર લોગિન કરો છો, તો તમે તમારું એકાઉન્ટ પુનઃસ્થાપિત કરી શકો છો.\n30 દિવસ પછી, બધો ડેટા કાયમી ધોરણે કાઢી નાખવામાં આવશે.';

  @override
  String get continueBtn => 'ચાલુ રાખો';

  @override
  String get securityCheck => 'સુરક્ષા તપાસ';

  @override
  String get enterPasswordConfirm =>
      'કૃપા કરીને પુષ્ટિ કરવા માટે પાસવર્ડ દાખલ કરો.';

  @override
  String get verificationRequest => 'ચકાસણી વિનંતી';

  @override
  String get verificationRequestDesc =>
      'શું તમે પુષ્ટિ કરો છો કે તમારું એકાઉન્ટ મૂળ અને નોંધપાત્ર છે?\n\nએડમિન પેનલમાં એક વિનંતી બનાવવામાં આવશે.';

  @override
  String get submitApplication => 'અરજી સબમિટ કરો';

  @override
  String get applicationSent => 'એપ્લિકેશન સફળતાપૂર્વક મોકલી!';

  @override
  String get verifiedAccount => 'ચકાસાયેલ એકાઉન્ટ';

  @override
  String get applicationUnderReview => 'અરજી સમીક્ષા હેઠળ છે';

  @override
  String get requestVerification => 'ચકાસણીની વિનંતી કરો';

  @override
  String get account => 'એકાઉન્ટ';

  @override
  String get logout => 'લોગઆઉટ';

  @override
  String get codexStore => 'કોડેક્સ સ્ટોર 💎';

  @override
  String get webPaymentNotSupported => 'વેબ પેમેન્ટ સપોર્ટેડ નથી';

  @override
  String get useMobileForCoins =>
      'સિક્કા ખરીદવા અથવા જાહેરાતો જોવા માટે કૃપા કરીને અમારી મોબાઇલ એપ્લિકેશનનો ઉપયોગ કરો.';

  @override
  String get paymentFailed => 'ચુકવણી નિષ્ફળ.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'સફળતા! $amount સિક્કા લોડ કર્યા.';
  }

  @override
  String get freeCoin => 'મફત સિક્કો';

  @override
  String get watchAdEarnCoin => 'જાહેરાત જુઓ, 1 સિક્કો કમાઓ!';

  @override
  String get watch => 'જુઓ';

  @override
  String get googlePlayPackages => 'Google Play Packages';

  @override
  String get appStorePackages => 'એપ સ્ટોર પેકેજીસ';

  @override
  String get productNotFound => 'ઉત્પાદન મળ્યું નથી.';

  @override
  String get storeConnectionFailed => 'સ્ટોર કનેક્શન નિષ્ફળ થયું.';

  @override
  String get leaderboard => 'લીડરબોર્ડ 🏆';

  @override
  String get metricWord => 'શબ્દ';

  @override
  String get metricRating => 'રેટિંગ';

  @override
  String get metricFollower => 'અનુયાયી';

  @override
  String shareImageText(String url) {
    return 'કોડેક્સ એપ્લિકેશન પર આ તપાસો: $url';
  }

  @override
  String get ended => 'સમાપ્ત';

  @override
  String get continueReadingBtn => 'વાંચન ચાલુ રાખો';

  @override
  String get newMatchGreeting => 'તે મેચ છે! હેલો કહો 👋';

  @override
  String get ongoing => 'ચાલુ છે';

  @override
  String get newStory => 'નવી વાર્તા';

  @override
  String get categorySelectLabel => 'શ્રેણી પસંદગી';

  @override
  String get youngAdult => 'યુવાન પુખ્ત';

  @override
  String get newAdult => 'નવા પુખ્ત';

  @override
  String get adult => 'પુખ્ત';

  @override
  String get createStoryTitle => 'વાર્તા બનાવો';

  @override
  String get createButton => 'બનાવો';

  @override
  String get coverSelect => 'કવર પસંદ કરો';

  @override
  String get pickCategory => 'કેટેગરી પસંદ કરો';

  @override
  String get addCharacterLabel => 'અક્ષર ઉમેરો';

  @override
  String get targetAudienceLabel => 'લક્ષ્ય પ્રેક્ષકો';

  @override
  String get descriptionIntroLabel => 'પ્રસ્તાવના / વર્ણન';

  @override
  String get aiIntroButton => 'AI સાથે પ્રસ્તાવના લખો';

  @override
  String get introHint => 'ટૂંકમાં તમારી વાર્તાનો પરિચય આપો...';

  @override
  String get addTagLabel => 'ટૅગ ઉમેરો';

  @override
  String get copyrightsLabel => 'કોપીરાઈટ્સ';

  @override
  String get copyrightTypeLabel => 'કૉપિરાઇટ પ્રકાર';

  @override
  String get copyrightAcceptLabel => 'હું કૉપિરાઇટ અને નિયમો સ્વીકારું છું.';

  @override
  String get searchHint => 'પુસ્તક, વિષય અથવા ટેગ શોધો...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName માં શોધો...';
  }

  @override
  String get works => 'કામ કરે છે';

  @override
  String get woman => 'સ્ત્રી';

  @override
  String get man => 'માણસ';

  @override
  String get startChatting => 'ચેટિંગ શરૂ કરો';

  @override
  String get matchScreenTitle => 'મેચ સ્ક્રીન';

  @override
  String get filter => 'ફિલ્ટર કરો';

  @override
  String get noMatchesLeft => 'કોઈ મેચ બાકી નથી';

  @override
  String noMatchesFilter(String gender) {
    return '$gender માં કોઈ મેળ નથી';
  }

  @override
  String get resetHistory => 'ઇતિહાસ રીસેટ કરો';

  @override
  String get notSpecified => 'ઉલ્લેખિત નથી';

  @override
  String get catAction => 'ક્રિયા';

  @override
  String get catSciFi => 'સાય-ફાઇ';

  @override
  String get catDystopia => 'ડાયસ્ટોપિયન';

  @override
  String get catFantasy => 'કાલ્પનિક';

  @override
  String get catTeen => 'ટીન ફિક્શન';

  @override
  String get catChickLit => 'ચિકલિટ';

  @override
  String get catThriller => 'રોમાંચક';

  @override
  String get catMystery => 'રહસ્ય';

  @override
  String get catHorror => 'હોરર';

  @override
  String get catWerewolf => 'વેરવોલ્ફ';

  @override
  String get catNonFiction => 'નોન-ફિક્શન';

  @override
  String get catHumor => 'રમૂજ';

  @override
  String get catParanormal => 'પેરાનોર્મલ';

  @override
  String get catRomance => 'રોમાન્સ';

  @override
  String get catSpiritual => 'આધ્યાત્મિક';

  @override
  String get catPoetry => 'કવિતા';

  @override
  String get catHistorical => 'ઐતિહાસિક સાહિત્ય';

  @override
  String get catVampire => 'વેમ્પાયર';

  @override
  String get catLiterary => 'સાહિત્યિક સાહિત્ય';

  @override
  String get catFanfic => 'ફેનફિક';

  @override
  String get catDrama => 'ડ્રામા';

  @override
  String get catFuturistic => 'ભવિષ્યવાદી';

  @override
  String get catClassics => 'ક્લાસિક્સ';

  @override
  String get catBiography => 'જીવનચરિત્ર';

  @override
  String get catPhilosophy => 'તત્વજ્ઞાન';

  @override
  String get catNovella => 'નવલકથા';

  @override
  String get cantStopReading => 'વાંચવાનું બંધ કરી શકાતું નથી';

  @override
  String get home => 'ઘર';

  @override
  String get explore => 'અન્વેષણ કરો';

  @override
  String get write => 'લખો';

  @override
  String get library => 'પુસ્તકાલય';

  @override
  String get profile => 'પ્રોફાઇલ';

  @override
  String get writersOfTheWeek => 'અઠવાડિયાના લેખકો';

  @override
  String get downloaded => 'ડાઉનલોડ કરેલ';

  @override
  String get emptyLibrary => 'પુસ્તકાલય ખાલી. અન્વેષણમાંથી નવી વાર્તાઓ ઉમેરો.';

  @override
  String get emptyDownloads => 'હજુ સુધી કોઈ વાર્તાઓ ડાઉનલોડ કરી નથી.';

  @override
  String get sendTip => 'ટીપ મોકલો';

  @override
  String get profileTitle => 'પ્રોફાઇલ';

  @override
  String get followers => 'અનુયાયીઓ';

  @override
  String get following => 'અનુસરે છે';

  @override
  String get readingLists => 'સંગ્રહો';

  @override
  String get aboutMe => 'મારા વિશે';

  @override
  String get joined => 'જોડાયા';

  @override
  String get logOut => 'લોગઆઉટ';

  @override
  String get deleteAccount => 'એકાઉન્ટ કાઢી નાખો';

  @override
  String get noWorksYet => 'હજુ સુધી કોઈ કામ શેર કર્યું નથી.';

  @override
  String get noReadingLists => 'હજુ સુધી કોઈ વાંચન યાદીઓ બનાવી નથી.';

  @override
  String get editProfileTitle => 'પ્રોફાઇલ સંપાદિત કરો';

  @override
  String get changeProfilePhoto => 'પ્રોફાઇલ ફોટો બદલો';

  @override
  String get changeCoverPhoto => 'કવર ફોટો બદલો';

  @override
  String get enterUsername => 'વપરાશકર્તા નામ દાખલ કરો';

  @override
  String get bioHint => 'સંક્ષિપ્તમાં તમારું વર્ણન કરો...';

  @override
  String get websiteHint => 'વેબસાઇટ અથવા સોશિયલ મીડિયા લિંક';

  @override
  String get locationHint => 'શહેર, દેશ';

  @override
  String get saveChanges => 'ફેરફારો સાચવો';

  @override
  String get profileUpdated => 'પ્રોફાઇલ સફળતાપૂર્વક અપડેટ થઈ!';

  @override
  String get uploadingImage => 'છબી અપલોડ કરી રહ્યું છે...';

  @override
  String get imageUploadError => 'છબી અપલોડ કરવામાં ભૂલ.';

  @override
  String get enterValidUrl => 'કૃપા કરીને માન્ય URL દાખલ કરો.';

  @override
  String get createdBoards => 'બોર્ડ બનાવ્યા';

  @override
  String get earnedBadges => 'મેળવેલ બેજ';

  @override
  String get totalPoints => 'કુલ પોઈન્ટ';

  @override
  String get userBio => 'વપરાશકર્તા બાયો';

  @override
  String get noBadgesYet => 'હજુ સુધી કોઈ બેજ મેળવ્યા નથી.';

  @override
  String get supportButton => 'આધાર';

  @override
  String get sendGift => 'ભેટ મોકલો';

  @override
  String get gift => 'ભેટ';

  @override
  String get supportConfirmTitle => 'આધાર લેખક';

  @override
  String get supportConfirmMsg =>
      'શું તમે આ વાર્તાને સમર્થન આપવા માટે સિક્કા મોકલવા માંગો છો?';

  @override
  String get giftSentThanks => 'તમારા સમર્થન બદલ આભાર! 🎁';

  @override
  String get onlineStatus => 'ઓનલાઈન';

  @override
  String get offlineStatus => 'ઑફલાઇન';

  @override
  String get typingStatus => 'ટાઇપ કરી રહ્યું છે...';

  @override
  String lastSeen(String time) {
    return 'છેલ્લે જોવાયું: $time';
  }

  @override
  String get typeSomething => 'કંઈક લખો...';

  @override
  String get deleteChatTitle => 'ચેટ કાઢી નાખો';

  @override
  String get deleteChatConfirm =>
      'આ ચેટ કાયમ માટે કાઢી નાખવામાં આવશે. શું તમને ખાતરી છે?';

  @override
  String get blockUserTitle => 'વપરાશકર્તાને અવરોધિત કરો';

  @override
  String get blockUserConfirm =>
      'શું તમે ખરેખર આ વપરાશકર્તાને અવરોધિત કરવા માંગો છો?';

  @override
  String get muteNotifications => 'સૂચનાઓ મ્યૂટ કરો';

  @override
  String get unmuteNotifications => 'સૂચનાઓને અનમ્યૂટ કરો';

  @override
  String get yesterday => 'ગઈકાલે';

  @override
  String get audioMessage => 'ઓડિયો સંદેશ';

  @override
  String get videoMessage => 'વિડિઓ';

  @override
  String get fileMessage => 'ફાઈલ';

  @override
  String get markAllRead => 'બધાને વાંચેલા તરીકે ચિહ્નિત કરો';

  @override
  String get clearAll => 'બધા સાફ કરો';

  @override
  String get notificationSettings => 'સૂચના સેટિંગ્સ';

  @override
  String newFollowerNotif(String name) {
    return '$name એ તમને અનુસરવાનું શરૂ કર્યું.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name ને તમારી વાર્તા ગમી: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name એ તમારી વાર્તા પર ટિપ્પણી કરી.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'નવું પ્રકરણ';
  }

  @override
  String get systemMessage => 'સિસ્ટમ સંદેશ';

  @override
  String get earlier => 'અગાઉ';

  @override
  String get newNotif => 'નવી';

  @override
  String get monthlyRank => 'માસિક રેન્ક';

  @override
  String get allTimeRank => 'બધા સમય';

  @override
  String get topWriters => 'ટોચના લેખકો';

  @override
  String get topReaders => 'ટોચના વાચકો';

  @override
  String get rankColumn => 'રેન્ક';

  @override
  String get scoreColumn => 'સ્કોર';

  @override
  String get userColumn => 'વપરાશકર્તા';

  @override
  String get retention => 'રીટેન્શન';

  @override
  String get audience => 'પ્રેક્ષકો';

  @override
  String get avgReadingTime => 'સરેરાશ વાંચન સમય';

  @override
  String get readerRetention => 'રીડર રીટેન્શન';

  @override
  String get ageGroups => 'વય જૂથો';

  @override
  String get dailyReadsTitle => 'દૈનિક વાંચન (છેલ્લા 14 દિવસ)';

  @override
  String get noDailyData => 'હજી સુધી કોઈ દૈનિક ડેટા નથી.';

  @override
  String get dailyDataDesc =>
      'વાંચન શરૂ થતાં જ તમે અહીં તારીખ-આધારિત ગ્રાફ જોશો.';

  @override
  String get noReadingData => 'હજી સુધી કોઈ વાંચન ડેટા નથી.';

  @override
  String get readingDataDesc => 'વાચકો પ્રકરણો વાંચશે તેમ ગ્રાફ દેખાશે.';

  @override
  String get realReadingStats => 'પ્રકરણ દ્વારા વાસ્તવિક વાંચનના આંકડા';

  @override
  String get noAudienceData => 'પૂરતો પ્રેક્ષક ડેટા નથી.';

  @override
  String get audienceDataDesc => 'પ્રેક્ષકો વધશે તેમ ડેટા દેખાશે.';

  @override
  String get writerSubscription => 'લેખક સબ્સ્ક્રિપ્શન';

  @override
  String get subscribe => 'SUBSCRIBE કરો';

  @override
  String get subscribed => 'સબ્સ્ક્રાઇબ કર્યું';

  @override
  String subscriptionInfo(int amount) {
    return 'સબ્સ્ક્રિપ્શન: $amount સિક્કા / મહિનો';
  }

  @override
  String get subscribeConfirm => 'શું તમે સબ્સ્ક્રાઇબ કરવા માંગો છો?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'માસિક સબ્સ્ક્રાઇબ કરીને લેખક $name ને સપોર્ટ કરો.\n\nકિંમત: $name સિક્કા';
  }

  @override
  String get insufficientCoinsSub => 'અપર્યાપ્ત બેલેન્સ. સ્ટોર પર જાઓ?';

  @override
  String get subscriptionSuccess => 'સફળતાપૂર્વક સબ્સ્ક્રાઇબ કર્યું!';

  @override
  String get subscriptionRevenue => 'આવક લાભથી લાભ થાય';

  @override
  String get shareQuote => 'શેર ભાવ';

  @override
  String get shareAsImage => 'છબી તરીકે શેર કરો';

  @override
  String get shareOnInstagram => 'શેર કરો';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle તરફથી અવતરણ...';
  }

  @override
  String get codexOriginal => 'કોડેક્સ ઓરિજિનલ';

  @override
  String get subscriptionApply => 'સબ્સ્ક્રાઇબર લેખક એપ્લિકેશન';

  @override
  String get subscriptionActive => 'સબ્સ્ક્રિપ્શન સક્રિય';

  @override
  String get subscriptionPending => 'ઉમેદવારી અરજી બાકી છે';

  @override
  String get subscriptionDialogTitle => 'સબ્સ્ક્રિપ્શન એપ્લિકેશન';

  @override
  String get subscriptionRequirementMsg =>
      'આવક મેળવવા અને સબ્સ્ક્રિપ્શન ખોલવા માટે, તમારે મળવું આવશ્યક છે:';

  @override
  String get subscriptionRequirement1 => 'ઓછામાં ઓછું 1 પુસ્તક પ્રકાશિત કરો';

  @override
  String get subscriptionRequirement2 => '10,000 કુલ વાંચન';

  @override
  String get verificationRequirement3 => '1,000 ફોલોઅર્સ';

  @override
  String get verificationRequirementMsg =>
      'ચકાસાયેલ બેજ (બ્લુ ટિક) માટે, તમારે મળવું આવશ્યક છે:';

  @override
  String get verificationApply => 'એકાઉન્ટ વેરિફિકેશન એપ્લિકેશન';

  @override
  String get verificationPending => 'ચકાસણી અરજી બાકી છે';

  @override
  String get verificationActive => 'ચકાસાયેલ એકાઉન્ટ';

  @override
  String get sendApplication => 'અરજી સબમિટ કરો';

  @override
  String get cleanupFeatured => 'અમાન્ય એન્ટ્રીઓને સાફ કરો';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'સાફ કરેલ $count અમાન્ય એન્ટ્રીઓ.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name પર સબ્સ્ક્રાઇબ કરો!';
  }

  @override
  String get subscribeBenefit =>
      'વિશિષ્ટ સામગ્રીને ઍક્સેસ કરો અને તમારા લેખકને સમર્થન આપો.';

  @override
  String get startSubscription => 'સબ્સ્ક્રિપ્શન શરૂ કરો';

  @override
  String get searchPlaceholder => 'પુસ્તક અથવા લેખક શોધો...';

  @override
  String get noResultsFound => 'કોઈ પરિણામો મળ્યા નથી';

  @override
  String get offlineSyncError => 'ઑફલાઇન ડેટા સમન્વયન નિષ્ફળ થયું.';

  @override
  String get minWithdrawLimit => 'લઘુત્તમ ઉપાડ મર્યાદા';

  @override
  String get minWithdrawLimitShort => 'મિનિ. ઉપાડો';

  @override
  String get insufficientLimit => 'અપૂરતી મર્યાદા';

  @override
  String get giftAndSales => 'ભેટ અને પ્રકરણ વેચાણ';

  @override
  String get subscriptionEarnings => 'સબ્સ્ક્રિપ્શન કમાણી';

  @override
  String get grossEarnings => 'કુલ કમાણી:';

  @override
  String get deductionRate => 'કપાત દર:';

  @override
  String get netEarnings => 'ચોખ્ખી કમાણી:';

  @override
  String get subscriptionIncome => 'સબ્સ્ક્રિપ્શન આવક';

  @override
  String get chapterSaleIncome => 'પ્રકરણ વેચાણ આવક';

  @override
  String get unknownReader => 'અજ્ઞાત વાચક';

  @override
  String get globalPaymentInfo => 'સ્વિફ્ટ / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'પ્રાયોજિત જાહેરાત';

  @override
  String get adDescription => 'પ્રીમિયમ મેળવીને જાહેરાતો દૂર કરો!';

  @override
  String get lookNow => 'હવે તપાસો';

  @override
  String crossedPathMsg(String roadName) {
    return 'તમે $roadName પર પાથ ઓળંગ્યા';
  }

  @override
  String get reportUser => 'વપરાશકર્તાની જાણ કરો';

  @override
  String get reportReasonDesc => 'કૃપા કરીને તમારું કારણ જણાવો:';

  @override
  String get reason => 'કારણ...';

  @override
  String get userUnblocked => 'વપરાશકર્તા અનાવરોધિત.';

  @override
  String get youBlockedThisUser =>
      'તમે આ વપરાશકર્તાને અવરોધિત કર્યા છે. સંદેશ મોકલી શકાતો નથી.';

  @override
  String get editMessage => 'સંપાદિત કરો';

  @override
  String get deleteMessage => 'સંદેશ કાઢી નાખો';

  @override
  String get replyMessage => 'જવાબ આપો';

  @override
  String get messageDeleted => 'આ સંદેશ કાઢી નાખવામાં આવ્યો હતો';

  @override
  String get messageEdited => '(સંપાદિત)';

  @override
  String get you => 'તમે';

  @override
  String get privacyPolicyTitle => 'ગોપનીયતા નીતિ';

  @override
  String get termsOfUseTitle => 'ઉપયોગની શરતો';

  @override
  String get privacyPolicyContent =>
      'ગોપનીયતા નીતિ અને ડેટા પ્રોટેક્શન\nછેલ્લું અપડેટ: ડિસેમ્બર 27, 2025\n\n1. પરિચય\nકોડેક્સ (\"એપ્લિકેશન\", \"અમે\"), અમારા વપરાશકર્તાઓ (\"વપરાશકર્તા\", \"તમે\") ની ગોપનીયતાના રક્ષણ માટે પ્રતિબદ્ધ છે. આ ગોપનીયતા નીતિ વિગતવાર સમજાવે છે કે જ્યારે તમે અમારી મોબાઇલ એપ્લિકેશનનો ઉપયોગ કરો છો ત્યારે તમારો વ્યક્તિગત ડેટા કેવી રીતે એકત્રિત, પ્રક્રિયા, સંગ્રહિત અને શેર કરવામાં આવે છે.\n\n2. ડેટા એકત્રિત કર્યો\nઅમારી સેવાઓ પ્રદાન કરવા અને સુધારવા માટે, અમે નીચેના પ્રકારના ડેટા એકત્રિત કરીએ છીએ:\n\nA. તમે પ્રદાન કરો છો તે માહિતી:\n• એકાઉન્ટ માહિતી: ઈમેલ સરનામું, વપરાશકર્તા નામ, પાસવર્ડ (એનક્રિપ્ટેડ), અને પ્રોફાઇલ ફોટો નોંધણી દરમિયાન પ્રદાન કરવામાં આવે છે.\n• વપરાશકર્તા સામગ્રી (UGC): લખેલી વાર્તાઓ, પુસ્તકો, પ્રકરણ સામગ્રી, ટિપ્પણીઓ, ઇનલાઇન ટિપ્પણીઓ અને વાંચન સૂચિઓ બનાવવામાં આવી છે.\n• કોમ્યુનિકેશન: અમારી સપોર્ટ ટીમ સાથે પત્રવ્યવહાર.\n\nB. આપમેળે એકત્રિત માહિતી:\n• ઉપકરણ માહિતી: ઉપકરણ મોડેલ, ઓપરેટિંગ સિસ્ટમ સંસ્કરણ, અનન્ય ઉપકરણ ઓળખકર્તા (ઉપકરણ ID), IP સરનામું.\n• વપરાશ ડેટા: વાંચનનો સમયગાળો, જોવાયેલ પૃષ્ઠો, ક્લિક્સ, ક્રિયાપ્રતિક્રિયાઓ અને એપ્લિકેશનમાં નેવિગેશન ઇતિહાસ.\n• સ્થાન ડેટા: સામાન્ય સ્થાન ડેટા (દેશ/શહેર સ્તર)નો ઉપયોગ વિશ્લેષણ માટે થઈ શકે છે (કોઈ ચોક્કસ GPS ટ્રેકિંગ નથી).\n\n3. ડેટાના ઉપયોગનો હેતુ\nઅમે એકત્રિત ડેટાનો ઉપયોગ નીચેના હેતુઓ માટે કરીએ છીએ:\n• સેવાની જોગવાઈ: મુખ્ય સુવિધાઓ પ્રદાન કરવા (વાંચન/લેખન વાર્તાઓ).\n• વૈયક્તિકરણ: તમારી રુચિઓને અનુરૂપ પુસ્તકોની ભલામણ કરવા અને સંબંધિત જાહેરાતો પ્રદર્શિત કરવા.\n• સુરક્ષા: છેતરપિંડી અટકાવવા, સ્પામ સામગ્રીને અવરોધિત કરવા અને એકાઉન્ટ ઍક્સેસ સુરક્ષિત કરવા.\n• એનાલિટિક્સ: એપ્લિકેશન પ્રદર્શન માપવા અને ભૂલોને ઠીક કરવા.\n• કાનૂની જવાબદારીઓ: કાનૂની વિનંતીઓનો જવાબ આપવા માટે.\n\n4. તૃતીય-પક્ષ સેવાઓ અને શેરિંગ\nએપ્લિકેશન ઓપરેશન માટે તમારો ડેટા નીચેના વિશ્વસનીય તૃતીય-પક્ષ સેવા પ્રદાતાઓ સાથે શેર કરવામાં આવી શકે છે:\n\n• Google Firebase:\n  - પ્રમાણીકરણ: સુરક્ષિત ઓળખ પ્રમાણીકરણ માટે.\n  - ફાયરસ્ટોર અને સ્ટોરેજ: ક્લાઉડમાં તમારો ડેટા અને ઇમેજ સ્ટોર કરવા માટે.\n  - એનાલિટિક્સ: અનામી રીતે ઉપયોગના આંકડાઓનું વિશ્લેષણ કરવા માટે.\n  - ક્રેશલિટીક્સ: એપ્લિકેશન ક્રેશ રિપોર્ટ્સની તપાસ કરવા માટે.\n\n• Google AdMob:\n  - એપ્લિકેશનમાં વ્યક્તિગત જાહેરાતો આપવા માટે ઉપકરણ ઓળખકર્તા (જાહેરાત ID) નો ઉપયોગ કરે છે.\n\n5. ડેટા સુરક્ષા\nતમારો ડેટા ઉદ્યોગ-માનક સુરક્ષા પ્રોટોકોલ્સ (SSL/TLS એન્ક્રિપ્શન) દ્વારા સુરક્ષિત છે અને સુરક્ષિત ફાયરબેઝ સર્વર્સ પર સંગ્રહિત છે. જો કે, ઈન્ટરનેટ પર કોઈ ટ્રાન્સમિશનની 100% સુરક્ષિત ખાતરી આપી શકાતી નથી.\n\n6. બાળકોની ગોપનીયતા\nઅમારી એપ્લિકેશન 13 વર્ષથી ઓછી ઉંમરના બાળકો માટે નથી. જો અમને ખબર પડે કે અમે 13 વર્ષથી ઓછી ઉંમરના બાળક પાસેથી જાણી જોઈને વ્યક્તિગત ડેટા એકત્રિત કર્યો છે, તો અમે તેને તરત જ કાઢી નાખીશું.\n\n7. ડેટા ડિલીશન (એકાઉન્ટ ડિલીશન)\nવપરાશકર્તાઓ સેટિંગ્સમાં \"એકાઉન્ટ કાઢી નાખો\" વિકલ્પનો ઉપયોગ કરીને કોઈપણ સમયે તેમના એકાઉન્ટ અને તમામ વ્યક્તિગત ડેટાને કાયમી ધોરણે કાઢી શકે છે. કાઢી નાખવાની પ્રક્રિયા ઉલટાવી ન શકાય તેવી છે, અને તમામ સામગ્રી (વાર્તાઓ, ટિપ્પણીઓ) ડેટાબેઝમાંથી દૂર કરવામાં આવે છે અથવા અનામી છે.\n\n8. અમારો સંપર્ક કરો\nજો તમને આ નીતિ વિશે પ્રશ્નો હોય, તો કૃપા કરીને અમારો સંપર્ક કરો:\nઇમેઇલ: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'ઉપયોગની શરતો (EULA)\nછેલ્લું અપડેટ: ડિસેમ્બર 27, 2025\n\n1. પક્ષો અને સ્વીકૃતિ\nઆ ઉપયોગની શરતો કોડેક્સ એપ્લિકેશન (\"વપરાશકર્તા\") અને કોડેક્સ (\"કંપની\") ડાઉનલોડ કરે છે અને તેનો ઉપયોગ કરે છે તે કોઈપણ વચ્ચે બંધનકર્તા કરાર છે. એપ્લિકેશનનો ઉપયોગ કરીને, તમે આ શરતો સાથે સંમત થાઓ છો.\n\n2. એકાઉન્ટ સિક્યોરિટી\n• વપરાશકર્તાઓ તેમના ખાતાની સુરક્ષા માટે વ્યક્તિગત રીતે જવાબદાર છે.\n• પાસવર્ડ શેરિંગ સખત પ્રતિબંધિત છે.\n• અન્ય લોકો વતી એકાઉન્ટ્સ બનાવવા અથવા ઢોંગ એકાઉન્ટ્સ કરવાની મંજૂરી નથી.\n\n3. સામગ્રી નીતિ અને વપરાશકર્તા આચાર (UGC)\nકોડેક્સ વપરાશકર્તાઓને સામગ્રી ઉત્પન્ન કરવાની મંજૂરી આપે છે. નીચેની ક્રિયાઓ સખત રીતે પ્રતિબંધિત છે અને તેના પરિણામે ખાતું કાયમી ધોરણે સમાપ્ત થશે (પ્રતિબંધ):\n\nA. પ્રતિબંધિત સામગ્રી:\n• અપ્રિય ભાષણ: જાતિ, ધર્મ, લિંગ, જાતીય અભિગમ અથવા વંશીય મૂળના આધારે ભેદભાવ અને અપમાન.\n• હિંસા અને ધમકાવવું: ધમકીઓ, ઉત્પીડન, આત્મહત્યા માટે પ્રોત્સાહન અથવા ભારે હિંસા ધરાવતા ટેક્સ્ટ.\n• પોર્નોગ્રાફી: સ્પષ્ટ જાતીય સામગ્રી અને બાળ દુર્વ્યવહાર સાથે સંકળાયેલ કોઈપણ સામગ્રી.\n• ગેરકાયદેસર પ્રવૃત્તિઓ: ડ્રગ હેરફેર, શસ્ત્રોનું વેચાણ અથવા ગુના માટે ઉશ્કેરણી.\n\nB. સ્પામ અને મેનીપ્યુલેશન:\n• પુનરાવર્તિત ટિપ્પણીઓ, નકલી વાંચન ગણતરીઓ અથવા સિસ્ટમની હેરફેર.\n\n4. બૌદ્ધિક સંપત્તિ અને કૉપિરાઇટ\n• લેખકના અધિકારો: કોડેક્સ પર લખેલી વાર્તાઓ અને પુસ્તકોના કોપીરાઈટ 100% તમારા માટે છે. કોડેક્સ તમારા કામ પર કોઈ માલિકીનો દાવો કરે છે.\n• લાઇસન્સ ગ્રાન્ટ: એપ્લિકેશન પર સામગ્રી અપલોડ કરીને, તમે કોડેક્સને એપ્લિકેશનમાં આ સામગ્રીને પ્રદર્શિત કરવા, પ્રકાશિત કરવા, પ્રચાર કરવા અને સ્ટોર કરવા માટે વિશ્વવ્યાપી, રોયલ્ટી-મુક્ત લાઇસન્સ આપો છો.\n• કૉપિરાઇટ ઉલ્લંઘન: પરવાનગી વિના અન્ય વ્યક્તિના કાર્યની નકલ કરવી (સાહિત્યચોરી) પ્રતિબંધિત છે. ઉલ્લંઘન કરતી સામગ્રી દૂર કરવામાં આવશે, અને વારંવાર અપરાધીઓના એકાઉન્ટ્સ બંધ કરવામાં આવશે.\n\n5. સબસ્ક્રિપ્શન અને વર્ચ્યુઅલ પ્રોડક્ટ્સ (કોઈન)\n• સિક્કો સિસ્ટમ: એપ્લિકેશનમાં ખરીદેલ \"સિક્કા\" વર્ચ્યુઅલ ઉત્પાદનો છે અને વાસ્તવિક ચલણ નથી.\n• રિફંડ પોલિસી: ડિજિટલ સામાનની પ્રકૃતિને કારણે, સિક્કાની ખરીદીઓ રિફંડપાત્ર નથી.\n• કમાણી મૉડલ: લેખકો કોડેક્સ દ્વારા નિર્ધારિત નિયમો અને થ્રેશોલ્ડની અંદર સબસ્ક્રિપ્શન સિસ્ટમ દ્વારા કમાયેલા પેઆઉટની વિનંતી કરી શકે છે.\n\n6. અસ્વીકરણ\nએપ્લિકેશન \"AS IS\" પ્રદાન કરવામાં આવી છે. કોડેક્સ અવિરત અથવા ભૂલ-મુક્ત કામગીરી અથવા તમામ નુકસાન સામે ડેટા સુરક્ષાની બાંયધરી આપતું નથી. કોડેક્સ વપરાશકર્તા દ્વારા વહેંચાયેલ સામગ્રી માટે જવાબદાર નથી.\n\n7. ફેરફારો\nકોડેક્સ કોઈપણ સમયે આ શરતોને અપડેટ કરવાનો અધિકાર અનામત રાખે છે. એપ્લિકેશનમાં મોટા ફેરફારોની જાણ કરવામાં આવશે.';

  @override
  String get genreTraveler => 'શૈલી પ્રવાસી';

  @override
  String get marathonRunner => 'મેરેથોન દોડવીર';

  @override
  String get speedReader => 'સ્પીડ રીડર';

  @override
  String get libraryWorm => 'પુસ્તકાલય કૃમિ';

  @override
  String get loyalReader => 'વફાદાર વાચક';

  @override
  String get consistencyKing => 'સુસંગતતા રાજા';

  @override
  String get bestSeller => 'બેસ્ટ સેલર';

  @override
  String get lordOfWords => 'શબ્દોનો ભગવાન';

  @override
  String get firstStep => 'પ્રથમ પગલું';

  @override
  String get sharer => 'શેરર';

  @override
  String get patron => 'આશ્રયદાતા';

  @override
  String get founder => 'સ્થાપક સભ્ય';

  @override
  String get level => 'સ્તર';

  @override
  String get locked => 'લૉક';

  @override
  String get writersOfTheDay => 'દિવસના લેખકો';

  @override
  String get noCommentsYet => 'હજુ સુધી કોઈ ટિપ્પણીઓ નથી.';

  @override
  String get storyWorld => 'સ્ટોરી વર્લ્ડ';

  @override
  String get exploreStoryWorld => 'સ્ટોરી વર્લ્ડનું અન્વેષણ કરો';

  @override
  String get worldAndGlossary => 'વિશ્વ અને શબ્દાવલિ';

  @override
  String get timeline => 'સમયરેખા';

  @override
  String get addCharacter => 'અક્ષર ઉમેરો';

  @override
  String get editCharacter => 'પાત્ર સંપાદિત કરો';

  @override
  String get charNameLabel => 'નામ';

  @override
  String get charRoleLabel => 'ભૂમિકા (ઉદા.: નાયક)';

  @override
  String get charDescLabel => 'લક્ષણો/વ્યક્તિત્વ';

  @override
  String get noCharactersYet => 'હજુ સુધી કોઈ અક્ષરો ઉમેર્યા નથી.';

  @override
  String get unnamed => 'અનામી';

  @override
  String get newEntry => 'નવી એન્ટ્રી';

  @override
  String get termNameLabel => 'ટર્મ નામ';

  @override
  String get descriptionLabel => 'વર્ણન';

  @override
  String get typeLocation => 'સ્થાન';

  @override
  String get typeTerm => 'મુદત';

  @override
  String get typeLocationLabel => 'સ્થાન';

  @override
  String get typeTermLabel => 'મુદત';

  @override
  String get typeItem => 'વસ્તુ';

  @override
  String get typeMagic => 'જાદુ';

  @override
  String get noDescription => 'કોઈ વર્ણન નથી.';

  @override
  String get addEvent => 'ઇવેન્ટ ઉમેરો';

  @override
  String get eventHint => 'ઘટના સંકેત';

  @override
  String get addToPlaylist => 'યાદીમાં ઉમેરો';

  @override
  String get createPlaylist => 'નવી યાદી બનાવો';

  @override
  String get playlistNameHint => 'સૂચિનું નામ (ઉદા.: શ્રેષ્ઠ હોરર સ્ટોરીઝ)';

  @override
  String get noPlaylists => 'તમારી પાસે કોઈ સૂચિ નથી.';

  @override
  String get noPublicPlaylists => 'આ વપરાશકર્તા માટે કોઈ સાર્વજનિક સૂચિઓ નથી.';

  @override
  String get addedToPlaylist => 'સૂચિમાં ઉમેર્યું';

  @override
  String get removedFromPlaylist => 'યાદીમાંથી કાઢી નાખ્યું';

  @override
  String get deletePlaylistQuestion =>
      'શું તમે ખરેખર આ સૂચિ કાઢી નાખવા માંગો છો?';

  @override
  String get discussionTitle => 'ચર્ચાઓ';

  @override
  String get discussionPlaceholder => 'તમારા વિચારો શેર કરો...';

  @override
  String get globalFeed => 'વૈશ્વિક';

  @override
  String get followingFeed => 'અનુસરે છે';

  @override
  String get repost => 'ફરીથી પોસ્ટ કરો';

  @override
  String get reply => 'જવાબ આપો';

  @override
  String get loadMore => 'વધુ લોડ કરો';

  @override
  String characterLimit(int count) {
    return 'બાકી: $count';
  }

  @override
  String get reposted => 'ફરીથી પોસ્ટ કર્યું';

  @override
  String get discussionDetailTitle => 'ચર્ચા વિગત';

  @override
  String get discussionDeleted => 'આ ચર્ચા કાઢી નાખવામાં આવી છે.';

  @override
  String get commentsTitle => 'ટિપ્પણીઓ';

  @override
  String get noComments => 'હજુ સુધી કોઈ ટિપ્પણીઓ નથી.';

  @override
  String get writeComment => 'ટિપ્પણી લખો...';

  @override
  String replyingTo(String userName) {
    return '$userName ને જવાબ આપી રહ્યા છીએ';
  }

  @override
  String get hintReply => 'જવાબ લખો...';

  @override
  String get hintComment => 'ટિપ્પણી લખો...';

  @override
  String get selectStory => 'વાર્તા પસંદ કરો';

  @override
  String get searchBook => 'પુસ્તક શોધો...';

  @override
  String get noResults => 'કોઈ પરિણામ નથી.';

  @override
  String get anonymous => 'અનામી';

  @override
  String get emptyFollowing => 'નીચેના ફીડ ખાલી છે.';

  @override
  String get quoteShared => 'ક્વોટ શેર કર્યું!';

  @override
  String get quote => 'ભાવ';

  @override
  String get quoteSubtitle => 'કોમેન્ટ સાથે શેર કરો';

  @override
  String get reportReason => 'કારણની જાણ કરો...';

  @override
  String get writeSomething => 'કંઈક લખો...';

  @override
  String get authorLabel => 'લેખક';

  @override
  String get readButton => 'વાંચો';

  @override
  String shareText(String content) {
    return '$content \n\nકોડેક્સ એપ પર શેર કરેલ.';
  }

  @override
  String get timeJustNow => 'હમણાં જ';

  @override
  String timeMinutes(int count) {
    return '$count મિનિટ પહેલા';
  }

  @override
  String timeHours(int count) {
    return '$count કલાક પહેલા';
  }

  @override
  String timeDays(int count) {
    return '$count દિવસ પહેલા';
  }

  @override
  String get popularSearches => 'લોકપ્રિય શોધ';

  @override
  String get discussionsTab => 'ચર્ચાઓ';

  @override
  String get booksTab => 'પુસ્તકો';

  @override
  String get noDiscussionFound => 'કોઈ મેળ ખાતી ચર્ચા મળી નથી.';

  @override
  String get incomeSection => 'આવક';

  @override
  String get blockUser => 'અવરોધિત વપરાશકર્તાઓ';

  @override
  String get noBlockedUsers => 'કોઈ અવરોધિત વપરાશકર્તાઓ નથી.';

  @override
  String get unblockSuccess => 'વપરાશકર્તા અનાવરોધિત.';

  @override
  String get userBlocked => 'વપરાશકર્તા અવરોધિત';

  @override
  String get reportSent => 'રિપોર્ટ મોકલ્યો.';

  @override
  String get userBlockedDescription =>
      'તમે આ પ્રોફાઇલ જોઈ શકતા નથી કારણ કે તમે આ વપરાશકર્તાને અવરોધિત કર્યા છે.';

  @override
  String get unblockUserCapital => 'અનબ્લૉક કરો';

  @override
  String get addToList => 'યાદીમાં ઉમેરો';

  @override
  String get createNewList => 'નવી યાદી બનાવો';

  @override
  String get listNameHint => 'સૂચિનું નામ (ઉદા.: સેડ સ્ટોરીઝ)';

  @override
  String get noListsYet => 'તમારી પાસે હજી સુધી કોઈ સૂચિ નથી.';

  @override
  String get untitledList => 'શીર્ષક વિનાની સૂચિ';

  @override
  String get seeAll => 'બધા જુઓ';

  @override
  String get noTrendingTags => 'હજુ સુધી કોઈ ટ્રેન્ડિંગ ટૅગ્સ નથી';

  @override
  String get quickSearch => 'ઝડપી શોધ';

  @override
  String get trendingTitle => 'તમારા માટે વલણમાં છે';

  @override
  String get confirmPassword => 'નવા પાસવર્ડની પુષ્ટિ કરો';

  @override
  String get passwordsDoNotMatch => 'પાસવર્ડ મેળ ખાતા નથી.';

  @override
  String get usernameAlreadyExists =>
      'વપરાશકર્તાનામ પહેલેથી જ લેવામાં આવ્યું છે, કૃપા કરીને બીજું પ્રયાસ કરો.';

  @override
  String get googleAccountRestored =>
      'જૂનું એકાઉન્ટ સફળતાપૂર્વક પુનઃસ્થાપિત થયું.';

  @override
  String get ageRequiredForGoogle =>
      'ચાલુ રાખવા માટે કૃપા કરીને જન્મ તારીખ પસંદ કરો.';

  @override
  String get emailAlreadyInUse => 'ઇમેઇલ પહેલેથી ઉપયોગમાં છે.';

  @override
  String get weakPassword => 'પાસવર્ડ ખૂબ નબળો છે.';

  @override
  String get passwordWrong => 'ખોટો પાસવર્ડ';

  @override
  String get logoutConfirmation => 'શું તમે ખરેખર લોગઆઉટ કરવા માંગો છો?';

  @override
  String get pioneerBadge => 'પહેલવાન';

  @override
  String get pioneerBadgeDesc => 'કોડેક્સના પ્રારંભિક સભ્ય';

  @override
  String registrationRank(int rank) {
    return 'નોંધણી રેન્ક: $rank';
  }

  @override
  String get verifiedBadge => 'ચકાસાયેલ';

  @override
  String get verifiedBadgeDesc => 'ચકાસાયેલ લેખક';

  @override
  String get wordHunterDesc => '10,000 શબ્દો મળ્યા';

  @override
  String get chapterBeastDesc => '50 પ્રકરણો વાંચો';

  @override
  String get genreTravelerDesc => '5 વિવિધ શૈલીઓમાં વાંચો';

  @override
  String get marathonRunnerDesc => '3 કલાક નોન-સ્ટોપ વાંચો';

  @override
  String get speedReaderDesc => 'એક જ દિવસમાં પુસ્તક પૂરું કર્યું';

  @override
  String get libraryWormDesc => 'પુસ્તકાલયમાં 20 પુસ્તકો ઉમેર્યા';

  @override
  String get loyalReaderDesc => 'સળંગ 7 દિવસ લૉગ ઇન કર્યું';

  @override
  String get consistencyKingDesc => 'એક મહિના સુધી દરરોજ લખ્યું';

  @override
  String get bestSellerDesc => '1,000 વાચકો સુધી પહોંચ્યા';

  @override
  String get lordOfWordsDesc => '100,000 થી વધુ શબ્દો લખ્યા';

  @override
  String get firstStepDesc => 'પ્રથમ વાર્તા પ્રકાશિત';

  @override
  String get sharerDesc => 'મિત્રો સાથે 10 વાર્તાઓ શેર કરી';

  @override
  String get patronDesc => 'સિક્કાઓ સાથે લેખકને ટેકો આપ્યો';

  @override
  String get founderDesc => 'પ્રથમ 100 સભ્યોમાંથી એક';

  @override
  String get like => 'ગમે છે';

  @override
  String get nope => 'ના';

  @override
  String get superLike => 'સુપર લાઈક';

  @override
  String get swipeLimitReached => 'દૈનિક સ્વાઇપ મર્યાદા સુધી પહોંચી ગયા!';

  @override
  String get hour => 'કલાક';

  @override
  String get minute => 'મિનિટ';

  @override
  String get second => 'સેકન્ડ';

  @override
  String get charImageLabel => 'પાત્રની છબી';

  @override
  String get editEntry => 'એન્ટ્રી સંપાદિત કરો';

  @override
  String get type => 'પ્રકાર';

  @override
  String get noEntriesYet => 'હજુ સુધી કોઈ એન્ટ્રી નથી.';

  @override
  String get editEvent => 'ઇવેન્ટ સંપાદિત કરો';

  @override
  String get noEventsYet => 'હજી સુધી કોઈ ઇવેન્ટ નથી.';

  @override
  String get search => 'શોધો';

  @override
  String get matureContentInfo =>
      'શું આ વાર્તામાં પુખ્ત સામગ્રી (હિંસા, અશિષ્ટ અથવા લૈંગિકતા) છે?';

  @override
  String get freeChaptersCount => 'મફત પ્રકરણોની ગણતરી';

  @override
  String get storyTitleHint => 'તમારી વાર્તાને શીર્ષક આપો...';

  @override
  String get freeChaptersCountLabel => 'મફત પ્રકરણોની ગણતરી';

  @override
  String get storySummaryHint => 'વાચકોને આકર્ષવા માટે ટૂંકો સારાંશ લખો.';

  @override
  String get trending => 'વલણમાં છે';

  @override
  String get newLabel => 'નવું';

  @override
  String get mostPopularWork => 'સૌથી લોકપ્રિય કાર્ય';

  @override
  String get joinedAt => 'ખાતે જોડાયા';

  @override
  String get socialMedia => 'સોશિયલ મીડિયા';

  @override
  String get months => 'મહિનાઓ';

  @override
  String get paymentMethodInfo => 'ચુકવણી પદ્ધતિ માહિતી';

  @override
  String get paymentMethodHint => 'ચુકવણી પદ્ધતિ પસંદ કરો અથવા ઉમેરો';

  @override
  String get systemDeduction => 'સિસ્ટમ કપાત';

  @override
  String get popularFeed => 'લોકપ્રિય ફીડ';

  @override
  String get discussionSearchHint => 'પુસ્તક, વિષય અથવા ટેગ શોધો...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count જવાબો જુઓ',
      one: '1 જવાબ જુઓ',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count વાર્તાઓ',
      one: '1 વાર્તા',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' સૂચિ તપાસો! $name વાર્તાઓ સમાવે છે.';
  }

  @override
  String get sharePost => 'શેર કરો';

  @override
  String get noDiscussions => 'અહીં શાંત. મૌન તોડો!';

  @override
  String get social => 'સામાજિક';

  @override
  String get system => 'સિસ્ટમ';

  @override
  String get notificationsTitle => 'સૂચનાઓ';

  @override
  String get unblockUser => 'અનાવરોધિત કરો';

  @override
  String get charactersLabel => 'પાત્રો';

  @override
  String get today => 'આજે';

  @override
  String get startDiscussion => 'ચર્ચા શરૂ કરો';

  @override
  String get reportPost => 'જાણ કરો';

  @override
  String get legalSection => 'કાનૂની';

  @override
  String get noTrending => 'હજુ સુધી કોઈ વલણ નથી';

  @override
  String get amount => 'રકમ';

  @override
  String get invalidFeaturedCleared => 'અમાન્ય વૈશિષ્ટિકૃત એન્ટ્રી સાફ કરી.';

  @override
  String get blockConfirmation =>
      'શું તમે ખરેખર આ વપરાશકર્તાને અવરોધિત કરવા માંગો છો?';

  @override
  String get recommendationsForYou => 'તમારા માટે ભલામણો';

  @override
  String get noRecommendations => 'હજુ સુધી કોઈ ભલામણો નથી.';

  @override
  String get noStoriesFound => 'કોઈ વાર્તાઓ મળી નથી.';

  @override
  String get users => 'વપરાશકર્તાઓ';

  @override
  String get searchForUsers => 'વપરાશકર્તાઓને શોધવા માટે ટાઇપ કરો...';

  @override
  String get noUsersFound => 'કોઈ વપરાશકર્તાઓ મળ્યા નથી.';

  @override
  String get requests => 'વિનંતીઓ';

  @override
  String get matches => 'મેચ';

  @override
  String get noMatchesYet => 'હજુ સુધી કોઈ મેચ નથી.';

  @override
  String get selected => 'પસંદ કરેલ';

  @override
  String get mostLikedChapter => 'સૌથી વધુ ગમ્યું પ્રકરણ';

  @override
  String get cantMessage => 'સંદેશ મોકલી શકાતો નથી';

  @override
  String get copy => 'નકલ કરો';

  @override
  String get addSection => 'વિભાગ ઉમેરો';

  @override
  String get popularTags => 'લોકપ્રિય ટૅગ્સ';

  @override
  String get writerStats => 'લેખક આંકડા';

  @override
  String get mustLogin => 'તમારે લૉગિન કરવું આવશ્યક છે';

  @override
  String get readyToExploreWorld => 'નવી દુનિયા શોધવા માટે તૈયાર છો?';

  @override
  String get viewWorld => 'વિશ્વ જુઓ';

  @override
  String get resume => 'ફરી શરૂ કરો';

  @override
  String get finish => 'સમાપ્ત કરો';

  @override
  String get tags => 'ટૅગ્સ';

  @override
  String get adultContentWarning => 'પરિપક્વ સામગ્રી ચેતવણી (18+)';

  @override
  String get freeChapters => 'મફત પ્રકરણો';

  @override
  String get codexPremium => 'કોડેક્સ પ્રીમિયમ';

  @override
  String get proLabel => 'પ્રો';

  @override
  String get user => 'વપરાશકર્તા';

  @override
  String get photoSent => '📸 ફોટો મોકલ્યો';

  @override
  String get photoMessage2 => '📸 ફોટો';

  @override
  String get contentLoadError => 'સામગ્રી લોડ કરવામાં ભૂલ.';

  @override
  String get paymentError => 'ચુકવણી ભૂલ';

  @override
  String get errorGeneric => 'ભૂલ';

  @override
  String get storyLanguage => 'વાર્તાની ભાષા';

  @override
  String get contentLanguagePref => 'સામગ્રી ભાષા પસંદગી';

  @override
  String get contentLangDesc =>
      'અન્વેષણ પૃષ્ઠ પર તમે કઈ ભાષાની સામગ્રી જોવા માંગો છો?';

  @override
  String get contentSection => 'સામગ્રી';

  @override
  String get chinese => 'ચાઇનીઝ';

  @override
  String get hindi => 'હિન્દી';

  @override
  String get portuguese => 'પોર્ટુગીઝ';

  @override
  String get japanese => 'જાપાનીઝ';

  @override
  String get arabic => 'અરબી';

  @override
  String get korean => 'કોરિયન';

  @override
  String get sendFeedback => 'પ્રતિસાદ મોકલો';

  @override
  String get feedbackPlaceholder => 'ભૂલ, સૂચન અથવા ફરિયાદ લખો...';

  @override
  String get feedbackSent => 'સંદેશ મોકલ્યો!';

  @override
  String get noFeedback => 'હજુ સુધી કોઈ સંદેશા નથી.';

  @override
  String get writeReply => 'તમારો જવાબ લખો...';

  @override
  String get replySent => 'જવાબ મોકલ્યો!';

  @override
  String get systemAndFeedback => 'સિસ્ટમ';

  @override
  String get signature => 'સહી';

  @override
  String get codexTeam => 'કોડેક્સ ટીમ';

  @override
  String get feedbackTitle => 'પ્રતિસાદ';

  @override
  String get feedbackSubtitle => 'અમે તમારી પાસેથી સાંભળવા માંગીએ છીએ!';

  @override
  String get feedbackHint => 'તમારો પ્રતિભાવ અહીં લખો...';

  @override
  String get feedbackError =>
      'પ્રતિસાદ મોકલી શકાયો નથી. કૃપા કરીને પછીથી ફરી પ્રયાસ કરો.';

  @override
  String get feedbackTypeLabel => 'પ્રતિસાદનો પ્રકાર';

  @override
  String get bugReport => 'બગ રિપોર્ટ';

  @override
  String get featureRequest => 'સુવિધા વિનંતી';

  @override
  String get generalFeedback => 'સામાન્ય પ્રતિસાદ';

  @override
  String get selectFeedbackType => 'પ્રતિસાદનો પ્રકાર પસંદ કરો';

  @override
  String get feedbackTypeRequired => 'પ્રતિસાદ પ્રકાર જરૂરી છે.';

  @override
  String get yourMessage => 'તમારો સંદેશ';

  @override
  String get adminReply => 'એડમિન જવાબ';

  @override
  String get waitingForReply => 'જવાબની રાહ જોઈ રહ્યાં છીએ...';

  @override
  String get updateAvailableTitle => 'નવું અપડેટ ઉપલબ્ધ છે!';

  @override
  String get updateAvailableDesc =>
      'બહેતર અનુભવ અને નવી સુવિધાઓ માટે અપડેટ ડાઉનલોડ કરો.';

  @override
  String get updateRequiredDesc =>
      'એપ્લિકેશનનો ઉપયોગ ચાલુ રાખવા માટે તમારે આ અપડેટ ઇન્સ્ટોલ કરવું આવશ્યક છે.';

  @override
  String get updateNowButton => 'હમણાં અપડેટ કરો';

  @override
  String get updateLaterButton => 'બાદમાં';

  @override
  String get updateRequiredWarning => 'આ અપડેટ જરૂરી છે';

  @override
  String get tutorialHomeWalletTitle => 'વૉલેટ અને સ્ટોર';

  @override
  String get tutorialHomeWalletDesc =>
      'તમારું કોડેક્સ કોઈન બેલેન્સ જુઓ અને સ્ટોરમાંથી નવા સિક્કા ખરીદો.';

  @override
  String get tutorialHomeNotificationsTitle => 'સૂચનાઓ';

  @override
  String get tutorialHomeNotificationsDesc =>
      'તમારી વાર્તાઓ અને નવા અનુયાયીઓ વિશે ત્વરિત સૂચનાઓ મેળવો.';

  @override
  String get tutorialHomeChatTitle => 'સંદેશાઓ';

  @override
  String get tutorialHomeChatDesc => 'અન્ય લેખકો અને વાચકો સાથે સંદેશ.';

  @override
  String get tutorialHomeForumTitle => 'ફોરમ અને ચર્ચા';

  @override
  String get tutorialHomeForumDesc =>
      'સમુદાય સાથે વાર્તાલાપ કરવા અને વિષયોની ચર્ચા કરવા માટે અહીં ઉપયોગ કરો.';

  @override
  String get tutorialHomeWriteTitle => 'વાર્તા લખો';

  @override
  String get tutorialHomeWriteDesc =>
      'તમારી પોતાની વાર્તા બનાવવા અને તેને વિશ્વ સમક્ષ જાહેર કરવા માટે આ બટન પર ક્લિક કરો.';

  @override
  String get tutorialHomeProfileTitle => 'મારી પ્રોફાઇલ';

  @override
  String get tutorialHomeProfileDesc =>
      'તમારી વાર્તાઓ અને પ્રોફાઇલ સેટિંગ્સ મેનેજ કરવા માટે અહીં જાઓ.';

  @override
  String get tutorialHomeMatchTitle => 'લેખક મેચ';

  @override
  String get tutorialHomeMatchDesc =>
      'નવા લેખકોને શોધવા અને તેમની સાથે મેચ કરવા માટે આ બટનનો ઉપયોગ કરો! ચાલો પ્રયત્ન કરીએ.';

  @override
  String get tutorialChatNewMsgTitle => 'નવો સંદેશ';

  @override
  String get tutorialChatNewMsgDesc => 'અહીંથી નવી ચેટ શરૂ કરો.';

  @override
  String get tutorialChatSearchTitle => 'શોધો';

  @override
  String get tutorialChatSearchDesc => 'તમારી હાલની ચેટ્સમાં શોધો.';

  @override
  String get tutorialProfileEditTitle => 'પ્રોફાઇલ સંપાદિત કરો';

  @override
  String get tutorialProfileEditDesc =>
      'તમારું બાયો, યુઝરનેમ અને પ્રોફાઇલ ફોટા અહીં અપડેટ કરો.';

  @override
  String get tutorialProfileSettingsTitle => 'સેટિંગ્સ';

  @override
  String get tutorialProfileSettingsDesc =>
      'અહીં એપ્લિકેશન પસંદગીઓ, ગોપનીયતા સેટિંગ્સ અને થીમ મેનેજ કરો.';

  @override
  String get tutorialSearchTitle => 'વ્યાપક શોધ';

  @override
  String get tutorialSearchDesc =>
      'વાર્તાના નામ, લેખક અથવા કીવર્ડ દ્વારા શોધો.';

  @override
  String get tutorialSearchCategoriesTitle => 'શ્રેણીઓ';

  @override
  String get tutorialSearchCategoriesDesc =>
      'તમને રુચિ હોય તેવી શૈલીઓ પસંદ કરીને વાર્તાઓ ફિલ્ટર કરો.';

  @override
  String get tutorialDiscussionTitle => 'ચર્ચા વિષયો';

  @override
  String get tutorialDiscussionDesc =>
      'વર્તમાન ચર્ચાઓ જુઓ જ્યાં તમે સમુદાય સાથે વાર્તાલાપ કરી શકો છો.';

  @override
  String get tutorialDiscussionAddTitle => 'નવો વિષય ખોલો';

  @override
  String get tutorialDiscussionAddDesc =>
      'તમારા પોતાના ચર્ચા વિષય શરૂ કરવા માટે આ બટનનો ઉપયોગ કરો.';

  @override
  String get tutorialCoinPackagesTitle => 'કોડેક્સ સિક્કા પેકેજો';

  @override
  String get tutorialCoinPackagesDesc =>
      'મૂળ વાર્તાઓ અને લેખકોને સમર્થન આપવા માટે સિક્કા મેળવો.';

  @override
  String get tutorialCoinFreeTitle => 'મફત સિક્કો';

  @override
  String get tutorialCoinFreeDesc =>
      'જાહેરાતો અથવા દૈનિક બોનસ જોઈને મફત સિક્કા કમાઓ.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'રેન્ક ફિલ્ટર્સ';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'સાપ્તાહિક, માસિક અથવા સર્વકાલીન શ્રેષ્ઠ જુઓ.';

  @override
  String get tutorialLeaderboardListTitle => 'પોડિયમ';

  @override
  String get tutorialLeaderboardListDesc =>
      'એપ્લિકેશનના સૌથી લોકપ્રિય લેખકો અને વાર્તાઓ શોધો.';

  @override
  String get tutorialCreateStoryCoverTitle => 'વાર્તા કવર';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'વાચકોને પ્રભાવિત કરવા માટે આકર્ષક કવર ફોટો અપલોડ કરો.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'વાર્તા વિગતો';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'શીર્ષક, સારાંશ અને શૈલીઓ સેટ કરીને તમારી વાર્તાને વ્યાખ્યાયિત કરો.';

  @override
  String get tutorialWriteStatsTitle => 'લેખક આંકડા';

  @override
  String get tutorialWriteStatsDesc =>
      'તમારી વાર્તાઓના કુલ વાંચન, પસંદ અને અનુયાયીઓને અહીં ટ્રૅક કરો.';

  @override
  String get tutorialWriteCreateTitle => 'નવી વાર્તા બનાવો';

  @override
  String get tutorialWriteCreateDesc =>
      'તમારી કલ્પનાને મુક્ત કરો! નવી વાર્તા લખવાનું શરૂ કરવા માટે આ બટનનો ઉપયોગ કરો.';

  @override
  String get tutorialReadingSettingsTitle => 'દેખાવ સેટિંગ્સ';

  @override
  String get tutorialReadingSettingsDesc =>
      'તમને ગમે તે પ્રમાણે ફોન્ટનું કદ, પ્રકાર અને પૃષ્ઠભૂમિ રંગ ગોઠવો.';

  @override
  String get tutorialReadingTtsTitle => 'વૉઇસ વાંચન';

  @override
  String get tutorialReadingTtsDesc =>
      'વાર્તા સાંભળવા માંગો છો? આ બટન વડે વૉઇસ રીડિંગ શરૂ કરો.';

  @override
  String get tutorialReadingLikeTitle => 'લાઈક અને કોમેન્ટ કરો';

  @override
  String get tutorialReadingLikeDesc =>
      'લેખકને સમર્થન આપવા માટે વાર્તાને લાઈક કરો અને ટિપ્પણીઓમાં વિચારો શેર કરો.';

  @override
  String get tutorialMatchCardTitle => 'લેખક કાર્ડ્સ';

  @override
  String get tutorialMatchCardDesc =>
      'લેખકની પ્રોફાઇલ અને લોકપ્રિય વાર્તાઓ અહીં જુઓ.';

  @override
  String get tutorialMatchLikeTitle => 'ગમે છે';

  @override
  String get tutorialMatchLikeDesc =>
      'લેખકને પસંદ કરવા માટે જમણે સ્વાઇપ કરો અથવા આ બટન દબાવો.';

  @override
  String get tutorialMatchDislikeTitle => 'પાસ';

  @override
  String get tutorialMatchDislikeDesc =>
      'જો રસ ન હોય તો ડાબે સ્વાઇપ કરો અથવા આ બટન દબાવો.';

  @override
  String get tutorialMatchSuperLikeTitle => 'સુપર લાઈક';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'ઘણું ગમ્યું? ધ્યાન આકર્ષિત કરવા માટે સુપર લાઇક!';

  @override
  String get tutorialSkip => 'છોડો';

  @override
  String get tutorialContinueReadingTitle => 'વાંચન ચાલુ રાખો';

  @override
  String get tutorialContinueReadingDesc =>
      'તમારી વાર્તાઓ તમે જ્યાંથી છોડી હતી ત્યાંથી ચાલુ રાખો.';

  @override
  String get tutorialStoryCardsTitle => 'સ્ટોરી કાર્ડ્સ';

  @override
  String get tutorialStoryCardsDesc =>
      'વાંચવાનું શરૂ કરવા અથવા વિગતો જોવા માટે ટૅપ કરો.';

  @override
  String get tutorialLibraryTitle => 'તમારી લાઇબ્રેરી';

  @override
  String get tutorialLibraryDesc =>
      'તમારી સાચવેલી વાર્તાઓ, ડાઉનલોડ્સ અને વાંચન યાદીઓ અહીં ઍક્સેસ કરો.';

  @override
  String get tutorialMenuSettingsTitle => 'મેનુ અને સેટિંગ્સ';

  @override
  String get tutorialMenuSettingsDesc =>
      'આ મેનૂમાં સેટિંગ્સ, થીમ વિકલ્પો, લીડરબોર્ડ અને વધુ શોધો.';

  @override
  String get tutorialWelcomeTitle => 'કોડેક્સમાં આપનું સ્વાગત છે!';

  @override
  String get tutorialWelcomeDesc =>
      'ચાલો તમને એપનો પરિચય કરાવીએ. ટૂર ચાલુ રાખવા અથવા છોડવા માટે ગમે ત્યાં ટૅપ કરો.';

  @override
  String get totalLabel => 'કુલ';

  @override
  String get reactionsLabel => 'પ્રતિક્રિયાઓ';

  @override
  String get voiceNotesLabel => 'વૉઇસ નોંધો';

  @override
  String get recordLabel => 'રેકોર્ડ';

  @override
  String get noVoiceNotes => 'હજુ સુધી કોઈ વૉઇસ નોંધ નથી';

  @override
  String get firstVoiceNotePrompt => 'પ્રથમ વૉઇસ નોંધ છોડો!';

  @override
  String get microphonePermissionRequired => 'માઇક્રોફોનની પરવાનગી જરૂરી છે';

  @override
  String get saveVoiceNote => 'વૉઇસ નોટ સાચવો';

  @override
  String paragraphRecordingLabel(int index) {
    return 'ફકરા માટે વૉઇસ રેકોર્ડિંગ $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'મહત્તમ $time';
  }

  @override
  String get startRecordingPrompt => 'રેકોર્ડિંગ શરૂ કરવા માટે બટનને ટેપ કરો';

  @override
  String get voiceNoteUploadError => 'વૉઇસ નોંધ અપલોડ નિષ્ફળ';

  @override
  String get report => 'જાણ કરો';

  @override
  String get podcastStudio => 'પોડકાસ્ટ સ્ટુડિયો';

  @override
  String get soundEffects => 'ધ્વનિ અસરો';

  @override
  String get startNarrationPrompt =>
      'પ્રકરણ વર્ણવવાનું શરૂ કરવા માટે રેકોર્ડ બટનને ટેપ કરો';

  @override
  String get narrationUploading => 'વર્ણન અપલોડ કરી રહ્યું છે...';

  @override
  String get narrationUploadSuccess => 'સફળતાપૂર્વક અપલોડ કર્યું!';

  @override
  String get narrationUploadError => 'અપલોડ નિષ્ફળ થયું';

  @override
  String get selectNarration => 'વર્ણન પસંદ કરો';

  @override
  String narratorLabel(String name) {
    return 'વાર્તાકાર: $name';
  }

  @override
  String get noNarrations => 'હજુ સુધી કોઈ વર્ણન નથી';

  @override
  String get firstNarrationPrompt => 'પ્રથમ ઑડિઓબુક રેકોર્ડ કરો!';

  @override
  String get pendingNarrationsEmpty => 'કોઈ બાકી વર્ણનો નથી';

  @override
  String get approve => 'મંજૂર';

  @override
  String get nowPlaying => 'હવે રમી રહ્યું છે';

  @override
  String get sleepTimer => 'સ્લીપ ટાઈમર';

  @override
  String minutesLabel(int minutes) {
    return '$minutes મિનિટ';
  }

  @override
  String get endOfChapter => 'પ્રકરણનો અંત';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes મિનિટ પછી રોકો';
  }

  @override
  String get newAudioChapter => 'નવું ઓડિયો પ્રકરણ';

  @override
  String get editAudioChapter => 'પ્રકરણ સંપાદિત કરો';

  @override
  String get recordingStatusLabel => 'રેકોર્ડિંગ...';

  @override
  String get recordingCompleteLabel => 'રેકોર્ડિંગ પૂર્ણ';

  @override
  String get rerecordLabel => 'ફરીથી રેકોર્ડ કરો';

  @override
  String get readyToRecordLabel => 'રેકોર્ડ કરવા માટે તૈયાર';

  @override
  String get startRecordingActionLabel =>
      'રેકોર્ડિંગ શરૂ કરવા માટે બટનને ટેપ કરો';

  @override
  String get storyFormat => 'વાર્તા ફોર્મેટ';

  @override
  String get writtenStory => 'લેખિત વાર્તા';

  @override
  String get writeText => 'ટેક્સ્ટ તરીકે લખો';

  @override
  String get audioStory => 'ઓડિયો વાર્તા';

  @override
  String get recordAudio => 'ઓડિયો તરીકે રેકોર્ડ કરો';

  @override
  String get audioStoryInfo =>
      'તમે તમારી વાર્તા ઓડિયો તરીકે રેકોર્ડ કરશો. તમે માઇક્રોફોન વડે દરેક પ્રકરણ વાંચી શકો છો.';

  @override
  String get effectRain => 'વરસાદ';

  @override
  String get effectThunder => 'થંડર';

  @override
  String get effectWind => 'પવન';

  @override
  String get effectFire => 'આગ';

  @override
  String get effectOcean => 'મહાસાગરના મોજા';

  @override
  String get effectBirds => 'પક્ષીઓ';

  @override
  String get effectFootsteps => 'ફૂટસ્ટેપ્સ';

  @override
  String get effectDoor => 'ડોર ઓપનિંગ';

  @override
  String get effectKnock => 'ડોર નોકીંગ';

  @override
  String get effectGlass => 'ગ્લાસ બ્રેકિંગ';

  @override
  String get effectSuspense => 'સસ્પેન્સ';

  @override
  String get effectRomantic => 'રોમેન્ટિક';

  @override
  String get effectHappy => 'ખુશ';

  @override
  String get effectSad => 'ઉદાસ';

  @override
  String get effectHorror => 'હોરર';

  @override
  String get effectCrowd => 'ભીડ';

  @override
  String get effectCity => 'શહેર';

  @override
  String get effectForest => 'વન';

  @override
  String get anonymousLabel => 'અનામી';

  @override
  String get categoryNature => 'કુદરત';

  @override
  String get categoryAction => 'ક્રિયા';

  @override
  String get categoryMusic => 'સંગીત';

  @override
  String get categoryAmbience => 'વાતાવરણ';

  @override
  String get pleaseEnterChapterTitle => 'કૃપા કરીને પ્રકરણનું શીર્ષક દાખલ કરો';

  @override
  String get pleaseRecordAudio => 'કૃપા કરીને ઑડિયો રેકોર્ડ કરો';

  @override
  String get paragraph => 'ફકરો';

  @override
  String get noPendingNarrations => 'કોઈ બાકી વર્ણનો નથી';

  @override
  String effectsCount(int count) {
    return '$count અસરો';
  }

  @override
  String get studioGain => 'ગેઇન';

  @override
  String get studioReverb => 'રેવર્બ';

  @override
  String get studioNoiseReduction => 'અવાજ ઘટાડો';

  @override
  String get micSettings => 'માઇક સેટિંગ્સ';

  @override
  String get waveform => 'વેવફોર્મ';

  @override
  String get fromYourVoice => 'તમારા અવાજમાંથી';

  @override
  String get listenNow => 'હવે સાંભળો';

  @override
  String get minutes => 'મિનિટ';

  @override
  String get effectPiano => 'પિયાનો';

  @override
  String get speed => 'ઝડપ';

  @override
  String get likeVerb => 'ગમે છે';

  @override
  String get studioRecording => 'રેકોર્ડિંગ';

  @override
  String get studioPaused => 'થોભાવ્યું';

  @override
  String get studioResume => 'ફરી શરૂ કરો';

  @override
  String get studioStop => 'રોકો';

  @override
  String get studioTrimStart => 'ટ્રીમ પ્રારંભ';

  @override
  String get studioTrimEnd => 'ટ્રીમ એન્ડ';

  @override
  String get studioDeleteSegment => 'સેગમેન્ટ કાઢી નાખો';

  @override
  String get studioNoiseRemoval => 'અવાજ દૂર';

  @override
  String get studioAudioCleaning => 'ઑડિયો સફાઈ';

  @override
  String get studioEffectsLibrary => 'ઇફેક્ટ્સ લાઇબ્રેરી';

  @override
  String get authorNote => 'લેખકની નોંધ';

  @override
  String get listenAuthorNote => 'લેખકની નોંધ સાંભળો';

  @override
  String get addToCollection => 'સંગ્રહમાં ઉમેરો';

  @override
  String get createCollection => 'સંગ્રહ બનાવો';

  @override
  String get collectionName => 'સંગ્રહનું નામ';

  @override
  String get myCollections => 'મારા સંગ્રહો';

  @override
  String get readyToRecord => 'રેકોર્ડ કરવા માટે તૈયાર';

  @override
  String get script => 'સ્ક્રિપ્ટ';

  @override
  String get autoScroll => 'ઓટો સ્ક્રોલ';

  @override
  String get discardRecordingTitle => 'રેકોર્ડિંગ કાઢી નાખો';

  @override
  String get discardRecordingDesc => 'રેકોર્ડિંગ વર્ણન કાઢી નાખો';

  @override
  String get uploadSuccess => 'અપલોડ સફળ';

  @override
  String uploadFailed(String error) {
    return 'અપલોડ નિષ્ફળ થયું';
  }

  @override
  String get narrationPublishedTitle => 'વર્ણન પ્રકાશિત';

  @override
  String get narrationPublishedDesc => 'વર્ણન પ્રકાશિત વર્ણન';

  @override
  String get micPermissionRequired => 'માઇક્રોફોનની પરવાનગી જરૂરી છે';

  @override
  String get giftLabel => 'ભેટ લેબલ';

  @override
  String get bookmark => 'બુકમાર્ક';

  @override
  String get bookmarkAdded => 'બુકમાર્ક ઉમેર્યો';

  @override
  String get bookmarkRemoved => 'બુકમાર્ક દૂર કર્યો';

  @override
  String get selectGift => 'ભેટ પસંદ કરો';

  @override
  String giftSent(String name) {
    return 'આને ભેટ મોકલવામાં આવી: $name';
  }

  @override
  String get premiumListening => 'પ્રીમિયમ શ્રવણ';

  @override
  String get noCollectionsYet => 'હજુ સુધી કોઈ સંગ્રહ નથી.';

  @override
  String get createFirstCollection => 'તમારો પ્રથમ સંગ્રહ બનાવો!';

  @override
  String storiesCount(int count) {
    return '$count વાર્તાઓ';
  }

  @override
  String get addedToCollection => 'સંગ્રહમાં ઉમેર્યું';

  @override
  String get removedFromCollection => 'સંગ્રહમાંથી દૂર કર્યું';

  @override
  String get reviewRecording => 'સમીક્ષા રેકોર્ડિંગ';

  @override
  String get rerecord => 'ફરીથી રેકોર્ડ કરો';

  @override
  String get exitRecordingTitle => 'રેકોર્ડિંગથી બહાર નીકળો';

  @override
  String get exitRecordingMessage => 'રેકોર્ડિંગ સંદેશમાંથી બહાર નીકળો';

  @override
  String get effectAdded => 'અસર ઉમેરાઈ';

  @override
  String get cutRegions => 'પ્રદેશો કાપો';

  @override
  String get recording => 'રેકોર્ડિંગ';

  @override
  String get ready => 'તૈયાર છે';

  @override
  String get voiceNote => 'વૉઇસ નોંધ';

  @override
  String get ecoCancellation => 'ઇકો કેન્સલેશન';

  @override
  String get audioCompression => 'ઓડિયો કમ્પ્રેશન';

  @override
  String get scriptReading => 'વાંચન';

  @override
  String get scriptWriting => 'લેખન';

  @override
  String get scriptWritingHint => 'સ્ક્રિપ્ટ લેખન સંકેત';

  @override
  String get enterScriptHint => 'સ્ક્રિપ્ટ સંકેત દાખલ કરો';

  @override
  String get audioEditor => 'ઓડિયો એડિટર';

  @override
  String get trimAudio => 'ટ્રિમ ઑડિઓ';

  @override
  String get audioEffects => 'ઑડિયો ઇફેક્ટ્સ';

  @override
  String get fadeEffects => 'ફેડ અસરો';

  @override
  String get backgroundMusic => 'પૃષ્ઠભૂમિ સંગીત';

  @override
  String get noiseReduction => 'અવાજ ઘટાડો';

  @override
  String get bassBoost => 'બાસ બુસ્ટ';

  @override
  String get reverb => 'રેવર્બ';

  @override
  String get duration => 'અવધિ';

  @override
  String get applyChanges => 'ફેરફારો લાગુ કરો';

  @override
  String get bgMusicRain => 'વરસાદ';

  @override
  String get bgMusicForest => 'વન';

  @override
  String get bgMusicPiano => 'પિયાનો';

  @override
  String get bgMusicLofi => 'લોફી';

  @override
  String get bgMusicOcean => 'મહાસાગર';

  @override
  String get bgMusicCafe => 'કાફે';

  @override
  String get equalizer => 'બરાબરી';

  @override
  String get bass => 'બાસ';

  @override
  String get treble => 'ટ્રબલ';

  @override
  String get reset => 'રીસેટ કરો';

  @override
  String get addBookmark => 'બુકમાર્ક ઉમેરો';

  @override
  String get bookmarks => 'બુકમાર્ક્સ';

  @override
  String get noBookmarks => 'હજુ સુધી કોઈ બુકમાર્ક્સ નથી.';

  @override
  String get downloadForOffline => 'ઑફલાઇન ડાઉનલોડ કરો';

  @override
  String get downloading => 'ડાઉનલોડ કરી રહ્યું છે...';

  @override
  String get deleteDownload => 'ડાઉનલોડ કાઢી નાખો';

  @override
  String get deleteDownloadConfirm => 'ડાઉનલોડ કન્ફર્મ કાઢી નાખો';

  @override
  String get shareAtTime => 'સમયે શેર કરો';

  @override
  String get searchWord => 'શબ્દ શોધો';

  @override
  String get chapterTitle => 'પ્રકરણ શીર્ષક';

  @override
  String get apply => 'અરજી કરો';

  @override
  String get maxDistance => 'મહત્તમ અંતર';

  @override
  String get defaultUserName => 'વપરાશકર્તા';

  @override
  String get insufficientCoinsForSuperLike =>
      'સંપાદકની પસંદગી માટે અપૂરતા સિક્કા!';

  @override
  String get km => 'કિમી';

  @override
  String get storyNotFound => 'વાર્તા મળી નથી';

  @override
  String get continueListening => 'સાંભળવાનું ચાલુ રાખો';

  @override
  String get continueReadingPrefix => 'જ્યાં તમે છોડ્યું હતું:';

  @override
  String get startListening => 'સાંભળવાનું શરૂ કરો';

  @override
  String get minutesAbbr => 'મિનિટ';

  @override
  String get audioNote => 'ઓડિયો નોંધ';

  @override
  String get commentAction => 'ટિપ્પણી';

  @override
  String get commentNotificationTitle => 'તમારી વાર્તા પર નવી ટિપ્પણી! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username એ અવતરણ પર ટિપ્પણી કરી: \"$username\"';
  }

  @override
  String get tokenError => 'ટોકન માહિતી અનુપલબ્ધ.';

  @override
  String get socialLikeNotifTitle => 'નવું લાઈક';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name ને તમારી પોસ્ટ પસંદ આવી: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'નવો જવાબ';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name એ તમારી પોસ્ટનો જવાબ આપ્યો: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'અવતરણ';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name એ તમારી પોસ્ટનો ઉલ્લેખ કર્યો: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'ફરીથી પોસ્ટ કર્યું';

  @override
  String socialRepostNotifBody(String name) {
    return '$name એ તમારી પોસ્ટ ફરીથી પોસ્ટ કરી.';
  }

  @override
  String get codexCoinRateTR => '1 કોડેક્સ સિક્કો = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 કોડેક્સ સિક્કો = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'કોડેક્સ સિક્કાની રકમ';
  }

  @override
  String get adminPanelSubtitle => 'સંચાલન અને સેટિંગ્સ';

  @override
  String get loginRequired => 'કૃપા કરીને લૉગિન કરો';

  @override
  String get noDrafts => 'કોઈ ડ્રાફ્ટ્સ મળ્યા નથી.';

  @override
  String get defaultShareText => 'કોડેક્સ વાર્તાઓમાંથી અવતરણ...';

  @override
  String get requiredField => 'આ ક્ષેત્ર જરૂરી છે';

  @override
  String get passwordMismatch => 'પાસવર્ડ મેળ ખાતા નથી';

  @override
  String get other => 'અન્ય';

  @override
  String get postUpdated => 'પોસ્ટ અપડેટ!';

  @override
  String get commentDeleted => 'ટિપ્પણી કાઢી નાખી!';

  @override
  String get editComment => 'ટિપ્પણી સંપાદિત કરો';

  @override
  String get commentUpdated => 'ટિપ્પણી અપડેટ કરી!';

  @override
  String get userBlockedYou => 'આ વપરાશકર્તાએ તમને અવરોધિત કર્યા છે';

  @override
  String get unblock => 'અનાવરોધિત કરો';

  @override
  String get premiumSubscription => 'કોડેક્સ પ્રીમિયમ';

  @override
  String get premiumActive => 'સક્રિય';

  @override
  String get premiumFeatureNoAds => 'જાહેરાત-મુક્ત અનુભવ';

  @override
  String get premiumFeatureMonthlyCoins => 'દર મહિને 45 કોડેક્સ સિક્કા';

  @override
  String get premiumFeatureBadge => 'વિશિષ્ટ પ્રીમિયમ બેજ';

  @override
  String premiumExpiryDate(String date) {
    return 'સમાપ્તિ: $date';
  }

  @override
  String get purchaseButton => 'ખરીદી';

  @override
  String get restorePurchases => 'ખરીદીઓ પુનઃસ્થાપિત કરો';

  @override
  String get coinPackageSubtitle => 'કોડેક્સ સિક્કા પેકેજ';

  @override
  String get premiumActivated => 'પ્રીમિયમ સભ્યપદ સક્રિય! 🎉';

  @override
  String get giftReceivedTitle => 'ભેટ મળી! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName એ તમને \'$senderName\' માટે $senderName સિક્કા મોકલ્યા છે!';
  }

  @override
  String get giftSentTitle => 'ભેટ મોકલેલ ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'તમે લેખક $amount ને $amount સિક્કા મોકલ્યા.';
  }

  @override
  String get premiumActiveTitle => 'પ્રીમિયમ સક્રિય! 🌟';

  @override
  String get premiumActiveBody =>
      'તમારી કોડેક્સ પ્રીમિયમ સદસ્યતા સફળતાપૂર્વક સક્રિય થઈ છે. આભાર!';

  @override
  String get coinsLoadedTitle => 'સિક્કા લોડ 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount સિક્કા તમારા ખાતામાં ઉમેરાયા. ખુશ વાંચન!';
  }

  @override
  String get editorsChoiceDesc => 'અવશ્ય વાંચો, ચોક્કસપણે તપાસો';

  @override
  String get channels => 'ચેનલો';

  @override
  String get createChannel => 'ચેનલ બનાવો';

  @override
  String get channelDesc => 'વર્ણન';

  @override
  String get channelNameHint => 'ઉદા: બુક ક્લબ';

  @override
  String get joinChannel => 'ચેનલમાં જોડાઓ';

  @override
  String get channelMembers => 'સભ્યો';

  @override
  String get noChannels => 'હજુ સુધી કોઈ ચેનલ નથી. એક બનાવો!';

  @override
  String get createChannelTitle => 'ચેનલ બનાવો';

  @override
  String get noPinnedMessages => 'કોઈ પિન કરેલા સંદેશા નથી.';

  @override
  String pinnedBy(String senderName) {
    return '$senderName દ્વારા પિન કરેલ';
  }

  @override
  String slowModeActive(int seconds) {
    return 'ધીમો મોડ સક્રિય. કૃપા કરીને ${seconds}s રાહ જુઓ.';
  }

  @override
  String get uploadingMedia => 'મીડિયા અપલોડ કરી રહ્યું છે...';

  @override
  String get shareImage => 'છબી શેર કરો';

  @override
  String get shareVideo => 'વિડીયો શેર કરો';

  @override
  String get camera => 'કેમેરા';

  @override
  String get moderationSettings => 'મધ્યસ્થતા સેટિંગ્સ';

  @override
  String get slowMode => 'ધીમો મોડ';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'સંદેશાઓ વચ્ચે ${seconds}s રાહ જોવાનો સમય';
  }

  @override
  String get selectDuration => 'સમયગાળો પસંદ કરો';

  @override
  String userMutedFor(String duration) {
    return '$duration માટે વપરાશકર્તા મ્યૂટ';
  }

  @override
  String get myProfile => 'મારી પ્રોફાઇલ';

  @override
  String get promoteToAdmin => 'એડમિન માટે પ્રમોટ કરો';

  @override
  String get demoteAdmin => 'એડમિન દૂર કરો';

  @override
  String get muteUser => 'મ્યૂટ કરો';

  @override
  String get kick => 'લાત';

  @override
  String get ban => 'પ્રતિબંધ';

  @override
  String get unpinMessage => 'સંદેશ અનપિન કરો';

  @override
  String get pinMessage => 'પિન સંદેશ';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName રૂમમાં આપનું સ્વાગત છે!';
  }

  @override
  String get startConversation => 'વાતચીત શરૂ કરો.';

  @override
  String get typeToSearch => 'શોધવા માટે ટાઇપ કરો';

  @override
  String noResultsFor(String query) {
    return '\"$query\" માટે કોઈ પરિણામ નથી';
  }

  @override
  String get changePassword => 'પાસવર્ડ બદલો';

  @override
  String get oldPassword => 'જૂનો પાસવર્ડ';

  @override
  String get newPassword => 'નવો પાસવર્ડ';

  @override
  String get passwordRequired => 'પાસવર્ડ જરૂરી છે';

  @override
  String get incorrectPassword => 'ખોટો પાસવર્ડ';

  @override
  String get passwordUpdated => 'પાસવર્ડ સફળતાપૂર્વક અપડેટ થયો';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName માટે પાસવર્ડ દાખલ કરો';
  }

  @override
  String get textChannels => 'ટેક્સ્ટ ચેનલો';

  @override
  String get createTextChannel => 'ટેક્સ્ટ ચેનલ બનાવો';

  @override
  String get textChannel => 'ટેક્સ્ટ ચેનલ';

  @override
  String get lockedChannel => 'લૉક કરેલ ચૅનલ (એન્ક્રિપ્ટેડ)';

  @override
  String get editChannel => 'ચેનલ સંપાદિત કરો';

  @override
  String get channelDescription => 'ચેનલ વર્ણન';

  @override
  String get members => 'સભ્યો';

  @override
  String get online => 'ઓનલાઈન';

  @override
  String get offline => 'ઑફલાઇન';

  @override
  String get owner => 'માલિક';

  @override
  String get admin => 'એડમિન';

  @override
  String slowModeDesc(int seconds) {
    return 'સભ્યો દર $seconds સેકન્ડે સંદેશ મોકલી શકે છે.';
  }

  @override
  String get channelCreated => 'ચૅનલ સફળતાપૂર્વક બનાવવામાં આવી';

  @override
  String get channelDeleted => 'ચેનલ કાઢી નાખી';

  @override
  String get deleteChannelConfirm =>
      'શું તમે ખરેખર આ ચેનલ કાઢી નાખવા માંગો છો? પૂર્વવત્ કરી શકાતું નથી.';

  @override
  String get leaveChannelConfirm => 'શું તમે ખરેખર આ ચેનલ છોડવા માંગો છો?';

  @override
  String get messagePinned => 'સંદેશ પિન કર્યો';

  @override
  String get messageUnpinned => 'સંદેશ અનપિન કર્યો';

  @override
  String get searchChannels => 'ચેનલો શોધો';

  @override
  String get searchMembers => 'સભ્યો શોધો';

  @override
  String get noMembers => 'કોઈ સભ્યો મળ્યા નથી';

  @override
  String get gallery => 'ગેલેરી';

  @override
  String get copyText => 'ટેક્સ્ટ કૉપિ કરો';

  @override
  String get readingListCreated => 'વાંચન યાદી બનાવી';

  @override
  String get readingListDeleted => 'વાંચન સૂચિ કાઢી નાખી';

  @override
  String get addToReadingList => 'વાંચન સૂચિમાં ઉમેરો';

  @override
  String get createReadingList => 'વાંચન સૂચિ બનાવો';

  @override
  String get publicList => 'જાહેર';

  @override
  String get privateList => 'ખાનગી યાદી';

  @override
  String get emptyReadingList => 'આ વાંચન સૂચિ ખાલી છે';

  @override
  String get join => 'જોડાઓ';

  @override
  String get required => 'જરૂરી છે';

  @override
  String get closeSearch => 'શોધ બંધ કરો';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'મેં કોડેક્સ પર બનાવેલ વાંચન સૂચિ \'$listName\' તપાસો! $listName મહાન વાર્તાઓ સમાવે છે.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'મારી કોડેક્સ વાંચન સૂચિ: $listName';
  }

  @override
  String get noReadingListsCreated => 'તમે હજી સુધી કોઈ સૂચિઓ બનાવી નથી.';

  @override
  String get noPublicReadingLists =>
      'આ વપરાશકર્તા માટે કોઈ સાર્વજનિક સૂચિઓ નથી.';

  @override
  String get untitledCollection => 'શીર્ષક વિનાનો સંગ્રહ';

  @override
  String get shareList => 'શેર યાદી';

  @override
  String get addMembers => 'સભ્યો ઉમેરો';

  @override
  String get broadcastChannel => 'બ્રોડકાસ્ટ ચેનલ';

  @override
  String get broadcastRoom => 'બ્રોડકાસ્ટ રૂમ';

  @override
  String get onlyAdminsCanPostInRoom =>
      'આ રૂમમાં માત્ર એડમિન જ પોસ્ટ કરી શકે છે.';

  @override
  String get roomCapacity => 'રૂમની ક્ષમતા';

  @override
  String get unlimited => 'અમર્યાદિત';

  @override
  String usersCount(int count) {
    return '$count વપરાશકર્તાઓ';
  }

  @override
  String get roomFull => 'રૂમ ફુલ';

  @override
  String get joinRoom => 'રૂમમાં જોડાઓ';

  @override
  String chapterAge(String age) {
    return 'પ્રકરણ $age';
  }

  @override
  String get synopsis => 'સારાંશ';

  @override
  String get nextBook => 'આગામી પુસ્તક';

  @override
  String get currentlyReading => 'હાલમાં વાંચી રહ્યા છીએ';

  @override
  String get editorsChoiceAction => 'સંપાદકની પસંદગી';

  @override
  String matchScore(int score) {
    return '%$score મેચ';
  }

  @override
  String get nearby => 'નજીકમાં';

  @override
  String get editMatchProfile => 'મેચ પ્રોફાઇલ સંપાદિત કરો';

  @override
  String get photosMax5 => 'ફોટા (મહત્તમ 6)';

  @override
  String get booksReadCount => 'પુસ્તકો વાંચો';

  @override
  String get favoriteBook => 'મનપસંદ પુસ્તક';

  @override
  String get top10Books => 'મનપસંદ પુસ્તકો';

  @override
  String get bookLabel => 'પુસ્તક';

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
  String get publishedANewStory => 'નવી વાર્તા પ્રકાશિત કરી';

  @override
  String get publishedANewChapter => 'એક નવો અધ્યાય પ્રકાશિત કર્યો';

  @override
  String get codexChatTitle => 'કોડેક્સ સાથે ચેટ કરો';

  @override
  String get codexChatSubtitle => 'પાત્રો સાથે ચેટ કરો';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'કોડેક્સ તૈયાર કરી રહ્યું છે...';

  @override
  String get codexActivate => 'કોડેક્સ સક્રિય કરો';

  @override
  String get codexLoadingInfo =>
      'કોડેક્સ એન્જિન ડાઉનલોડ કરી રહ્યું છે (~2.5 GB). સંપૂર્ણ ઑફલાઇન ઉપયોગ માટે આ એક વખતની પ્રક્રિયા છે.';

  @override
  String get codexFirstTimeInfo =>
      'આ પાત્ર સાથે ચેટ કરવા માટે, મારે તમારા ફોન (~2.5 GB) પર કોડેક્સ એન્જિન ડાઉનલોડ કરવાની જરૂર છે. એકવાર ડાઉનલોડ થઈ જાય, તે 100% ઑફલાઇન કાર્ય કરે છે.';

  @override
  String get stopDownload => 'ડાઉનલોડ રોકો';

  @override
  String get codexOfflineSupport => 'ડાઉનલોડ કર્યા પછી ઇન્ટરનેટની જરૂર નથી';

  @override
  String get poweredByCodex => 'કોડેક્સ દ્વારા સંચાલિત';

  @override
  String get aboutCodex => 'કોડેક્સ વિશે';

  @override
  String get codexDescription =>
      'કોડેક્સ એ એક માલિકીનું AI એન્જિન છે જે ખાસ કરીને કોડેક્સ સ્ટોરી માટે વિકસાવવામાં આવ્યું છે. બધી પ્રક્રિયા સીધી તમારા ઉપકરણ પર થાય છે.';

  @override
  String get codexLabelEngine => '🚀 એન્જિન';

  @override
  String get codexLabelPrivacy => '🔒 ગોપનીયતા';

  @override
  String get codexLabelInternet => '🌐 ઈન્ટરનેટ';

  @override
  String get codexLabelChat => '💬 ચેટ';

  @override
  String get codexStatusUnlimitedChat => 'અનલિમિટેડ મેસેજિંગ';

  @override
  String get codexStatusPrivacyInfo => 'ડેટા ક્યારેય ઉપકરણ છોડતો નથી';

  @override
  String get codexStatusNoInternet => 'આવશ્યક નથી (સંપૂર્ણ ઑફલાઇન)';

  @override
  String get codexStatusCheckingDevice => 'ઉપકરણ તપાસી રહ્યું છે...';

  @override
  String get codexStatusCheckingModel => 'મોડેલ ફાઇલ તપાસી રહ્યું છે...';

  @override
  String get codexStatusLoadingContext =>
      'પ્રકરણો અને પાત્ર સંદર્ભ લોડ કરી રહ્યું છે...';

  @override
  String get codexStatusStartingSession => 'અક્ષર સત્ર શરૂ કરી રહ્યાં છીએ...';

  @override
  String get codexToChatWith => 'સાથે ચેટ કરવા માટે';

  @override
  String codexChatHint(String characterName) {
    return '$characterName સાથે વાત કરો...';
  }

  @override
  String get codexModelNotReady =>
      'મોડલ ફાઇલ મળી નથી. કૃપા કરીને પહેલા ડાઉનલોડ કરો.';

  @override
  String get storyWorldTitle => 'સ્ટોરી વર્લ્ડ';

  @override
  String get charactersTab => 'પાત્રો';

  @override
  String get glossaryTab => 'શબ્દાવલિ';

  @override
  String get timelineTab => 'સમયરેખા';

  @override
  String get factionsTab => 'જૂથો';

  @override
  String get worldMapTab => 'વિશ્વ નકશો';

  @override
  String get relationMapTab => 'સંબંધ નકશો';

  @override
  String get factionName => 'જૂથનું નામ';

  @override
  String get factionMotto => 'સૂત્ર';

  @override
  String get factionMottoHint => 'ઉદા: એકતા એ તાકાત છે...';

  @override
  String get factionDescription => 'વર્ણન';

  @override
  String get factionColor => 'રંગ';

  @override
  String get factionMembers => 'સભ્યો';

  @override
  String get addFaction => 'જૂથ ઉમેરો';

  @override
  String get editFaction => 'જૂથ સંપાદિત કરો';

  @override
  String get noFactionsYet => 'હજુ સુધી કોઈ જૂથો ઉમેરાયા નથી.';

  @override
  String get selectMembers => 'સભ્યો પસંદ કરો';

  @override
  String memberCount(int count) {
    return '$count સભ્યો';
  }

  @override
  String get addRelation => 'સંબંધ ઉમેરો';

  @override
  String get editRelation => 'સંબંધ સંપાદિત કરો';

  @override
  String get relationType => 'પ્રકાર';

  @override
  String get relationRomantic => '❤️ રોમેન્ટિક';

  @override
  String get relationEnemy => '⚔️ દુશ્મન';

  @override
  String get relationFamily => '👨‍👩‍👧 કુટુંબ';

  @override
  String get relationAlly => '🤝 સાથી';

  @override
  String get relationRival => '🔥 હરીફ';

  @override
  String get relationMentor => '🎓 માર્ગદર્શક';

  @override
  String get relationBetrayal => '💔 વિશ્વાસઘાત';

  @override
  String get relationServant => '🛡️ નોકર';

  @override
  String get relationPolitical => '🏛️ રાજકીય';

  @override
  String get relationMysterious => '❓ રહસ્યમય';

  @override
  String get relationDescription => 'વર્ણન';

  @override
  String get relationStrength => 'રિલેશન સ્ટ્રેન્થ';

  @override
  String get relationDirection => 'દિશા';

  @override
  String get oneWay => 'વન વે';

  @override
  String get twoWay => 'ટુ વે';

  @override
  String get showAll => 'બધા';

  @override
  String get connections => 'જોડાણો';

  @override
  String get noRelationsYet => 'હજી સુધી કોઈ પાત્ર સંબંધો ઉમેર્યા નથી.';

  @override
  String get selectCharacter => 'પાત્ર પસંદ કરો';

  @override
  String get fromCharacter => 'થી';

  @override
  String get toCharacter => 'થી';

  @override
  String get characterStatus => 'સ્થિતિ';

  @override
  String get statusAlive => 'જીવંત';

  @override
  String get statusDead => 'મૃત';

  @override
  String get statusMissing => 'ખૂટે છે';

  @override
  String get statusUnknown => 'અજ્ઞાત';

  @override
  String get firstAppearance => 'પ્રથમ દેખાવ';

  @override
  String get firstAppearanceHint => 'ઉદા: પ્રકરણ 3';

  @override
  String get personalityTraits => 'વ્યક્તિત્વ લક્ષણો';

  @override
  String get addTrait => 'લક્ષણ ઉમેરો';

  @override
  String get traitName => 'લક્ષણ નામ';

  @override
  String get traitNameHint => 'ઉદા: હિંમત';

  @override
  String get traitValue => 'મૂલ્ય (1-10)';

  @override
  String get characterGallery => 'કેરેક્ટર ગેલેરી';

  @override
  String get addImage => 'છબી ઉમેરો';

  @override
  String get characterProfile => 'પાત્ર પ્રોફાઇલ';

  @override
  String get worldMap => 'વિશ્વ નકશો';

  @override
  String get uploadMap => 'નકશો અપલોડ કરો';

  @override
  String get addPin => 'પિન ઉમેરો';

  @override
  String get editPin => 'પિન સંપાદિત કરો';

  @override
  String get pinTitle => 'સ્થાનનું નામ';

  @override
  String get pinDescription => 'સ્થાન વર્ણન';

  @override
  String get noPinsYet => 'હજુ સુધી કોઈ પિન ઉમેર્યા નથી.';

  @override
  String get noMapYet => 'હજી સુધી કોઈ વિશ્વનો નકશો અપલોડ થયો નથી.';

  @override
  String get tapToAddPin => 'પિન ઉમેરવા માટે નકશા પર ટૅપ કરો';

  @override
  String get authorControls => 'લેખક નિયંત્રણો';

  @override
  String get visibilitySettings => 'દૃશ્યતા સેટિંગ્સ';

  @override
  String get hideItem => 'છુપાવો';

  @override
  String get showItem => 'બતાવો';

  @override
  String get spoilerProtection => 'સ્પોઇલર પ્રોટેક્શન';

  @override
  String get visibleAfterChapter => 'પ્રકરણ પછી દૃશ્યમાન';

  @override
  String get worldStats => 'વિશ્વ આંકડા';

  @override
  String get hiddenItems => 'છુપાયેલ વસ્તુઓ';

  @override
  String get visibleItems => 'દૃશ્યમાન વસ્તુઓ';

  @override
  String get exploreWorld => 'વિશ્વનું અન્વેષણ કરો';

  @override
  String get worldBuilding => 'વિશ્વ મકાન';

  @override
  String get noContentYet => 'હજી સુધી કોઈ સામગ્રી ઉમેરવામાં આવી નથી.';

  @override
  String get writeToCreateStory => 'વાર્તા બનાવવા માટે લખો';

  @override
  String get recordToCreateStory => 'વાર્તા બનાવવા માટે રેકોર્ડ કરો';

  @override
  String get voiceNoteManagementDesc =>
      'તમારી વાર્તા સાથે એક વૉઇસ નોંધ જોડાયેલ છે. તમે શું કરવા માંગો છો?';

  @override
  String get draftAutoLoaded => 'ડ્રાફ્ટ સ્વતઃ લોડ થયેલ છે';

  @override
  String get draftFound => 'ડ્રાફ્ટ મળ્યો';

  @override
  String get draftRestoreQuestion =>
      'તમારી પાસે વણસાચવેલ ડ્રાફ્ટ છે. શું તમે તેને લોડ કરવા માંગો છો?';

  @override
  String get noDelete => 'ના, કાઢી નાખો';

  @override
  String get yesLoad => 'હા, લોડ';

  @override
  String get selectHint => 'પસંદ કરો...';

  @override
  String get currentMembers => 'વર્તમાન સભ્યો';

  @override
  String get charactersCount => 'અક્ષરોની ગણતરી કરો';

  @override
  String get wordCountLabel => 'શબ્દો ગણો';

  @override
  String get overview => 'વિહંગાવલોકન';

  @override
  String get analytics => 'એનાલિટિક્સ';

  @override
  String get quickLook => 'ઝડપી દેખાવ';

  @override
  String get likesNoun => 'પસંદ';

  @override
  String get commentsNoun => 'ટિપ્પણીઓ';

  @override
  String get libraryNoun => 'પુસ્તકાલય';

  @override
  String get authorNoteTab => 'લેખકની નોંધ';

  @override
  String get storyTip => 'વાર્તા ટીપ';

  @override
  String get dashboardAuthorNoteDesc =>
      'ખાતરી કરો કે તમારી કવર છબી ઉચ્ચ ગુણવત્તાની છે. વાચકો આકર્ષક કવર પર 40% વધુ ક્લિક કરે છે.';

  @override
  String get formatInteractive => 'ઇન્ટરેક્ટિવ સ્ટોરી';

  @override
  String get formatStandard => 'ધોરણ';

  @override
  String get interactiveStoryDesc =>
      'વાચકની પસંદગીના આધારે બ્રાન્ચિંગ પાથ અને વિવિધ અંત સાથે ઇન્ટરેક્ટિવ ફિક્શન બનાવો.';

  @override
  String get standardStoryDesc =>
      'પરંપરાગત રેખીય વાંચન અનુભવ પ્રકરણ દ્વારા પ્રકરણ લખવામાં આવે છે.';

  @override
  String get nodes => 'ગાંઠો';

  @override
  String get roadmap => 'રોડમેપ';

  @override
  String get howToWriteInteractive => 'ઇન્ટરેક્ટિવ સ્ટોરી કેવી રીતે લખવી?';

  @override
  String get howToWriteStep1Title => 'સ્ટાર્ટ નોડ બનાવો';

  @override
  String get howToWriteStep1Desc =>
      'તમે જે પ્રથમ નોડ ઉમેરો છો તે વાર્તાનો પ્રવેશ બિંદુ બની જાય છે.';

  @override
  String get howToWriteStep2Title => 'વાર્તાનો ટેક્સ્ટ લખો';

  @override
  String get howToWriteStep2Desc => 'નોડની અંદર રીડર જોશે તેવા ફકરા લખો.';

  @override
  String get howToWriteStep3Title => 'નિર્ણય વિકલ્પો ઉમેરો';

  @override
  String get howToWriteStep3Desc =>
      'રીડર માટે \'ડાબે જાઓ\', \'જમણે જાઓ\' જેવા બટનો ઉમેરો.';

  @override
  String get howToWriteStep4Title => 'લિંક નોડ્સ એકસાથે';

  @override
  String get howToWriteStep4Desc =>
      'દરેક નિર્ણય તરફ દોરી જાય છે તે નોડ પસંદ કરો.';

  @override
  String get howToWriteStep5Title => 'અંતિમ બિંદુઓ સેટ કરો';

  @override
  String get howToWriteStep5Desc =>
      'જ્યાં વાર્તાનો અંત \'એન્ડ પોઈન્ટ\' તરીકે થાય છે ત્યાં ગાંઠોને ચિહ્નિત કરો.';

  @override
  String get gotItClose => 'સમજાયું, બંધ કરો';

  @override
  String get totalNodes => 'કુલ ગાંઠો';

  @override
  String get endPoints => 'અંતિમ બિંદુઓ';

  @override
  String get noChoiceNodes => 'કોઈ પસંદગીઓ નથી';

  @override
  String get unlinkedOptions => 'અનલિંક કર્યું';

  @override
  String get fullyLinked => 'સંપૂર્ણપણે લિંક';

  @override
  String get missingLink => 'લિંક ખૂટે છે';

  @override
  String get noOptions => 'કોઈ વિકલ્પો નથી';

  @override
  String get endNode => 'અંત નોડ';

  @override
  String get unlinked => 'અનલિંક કર્યું';

  @override
  String get notSet => 'સેટ નથી';

  @override
  String nodeOptions(int count) {
    return 'વિકલ્પો: $count';
  }

  @override
  String get deleteNodeWarning =>
      'શું તમે ખરેખર આ નોડ અને તેના લિંક કરેલા વિકલ્પોને કાઢી નાખવા માંગો છો?';

  @override
  String get treeStartNode => 'નોડ શરૂ કરો';

  @override
  String get treeNormalNode => 'નિયમિત નોડ';

  @override
  String get treeEndNode => 'અંત નોડ';

  @override
  String get treeWarning => 'ખૂટે છે/ભૂલ';

  @override
  String routeTo(String target) {
    return 'લક્ષ્ય: $target';
  }

  @override
  String get nodeEditor => 'નોડ એડિટર';

  @override
  String get addNode => 'નવો નોડ ઉમેરો';

  @override
  String get editNode => 'નોડ સંપાદિત કરો';

  @override
  String get nodeTitle => 'નોડ શીર્ષક';

  @override
  String get nodeContent => 'વાર્તા સામગ્રી';

  @override
  String get nodeTitleHint => 'ઉદા: ધ ડાર્ક ફોરેસ્ટ';

  @override
  String get nodeContentHint =>
      'વાર્તાના આ ભાગમાં શું થાય છે? દ્રશ્યનું વર્ણન કરો...';

  @override
  String get nodeIsEnd => 'શું આ એક અંતિમ બિંદુ છે?';

  @override
  String get nodeIsEndDesc =>
      'જો પસંદ કરવામાં આવે, તો કોઈ વિકલ્પ આપવામાં આવતો નથી અને વાર્તા અહીં સમાપ્ત થાય છે.';

  @override
  String get options => 'વિકલ્પો';

  @override
  String get addOption => 'વિકલ્પ ઉમેરો';

  @override
  String get optionTextHint => 'ઉદા: જંગલમાં વધુ ઊંડે જાઓ';

  @override
  String get targetNodeNotSet => 'લક્ષ્ય નોડ સેટ નથી';

  @override
  String targetNodeSet(String target) {
    return 'લક્ષ્ય: $target';
  }

  @override
  String get selectTargetNode => 'લક્ષ્ય નોડ પસંદ કરો';

  @override
  String get nodeStartStart => 'સ્ટાર્ટ ઓવર';

  @override
  String nodeTransitions(int count) {
    return 'પગલું $count';
  }

  @override
  String get decisionRequired => 'નિર્ણય જરૂરી:';

  @override
  String get noOptionForReader => 'અહીં રીડર માટે કોઈ વિકલ્પો ઉમેર્યા નથી.';

  @override
  String get optionNotLinked =>
      'આ વિકલ્પ હજુ સુધી કોઈપણ નોડ સાથે લિંક થયેલ નથી!';

  @override
  String get storyEnd => 'અંત';

  @override
  String storyEndSteps(int count) {
    return 'તમે $count પગલામાં આ અંત સુધી પહોંચ્યા છો!';
  }

  @override
  String get storyEndChoices => 'તમારી પસંદગીઓ તમને આ અંત તરફ દોરી ગઈ.';

  @override
  String get playAgainDiff => 'વિવિધ પસંદગીઓ સાથે ફરીથી રમો';

  @override
  String get badgeInteractive => 'ઇન્ટરેક્ટિવ';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'ઑડિયોબુક';

  @override
  String get likeLoginRequired => 'લાઈક કરવા માટે તમારે લોગ ઈન કરવું પડશે.';

  @override
  String get giftLoginRequired =>
      'ભેટ મોકલવા માટે તમારે લૉગ ઇન કરવાની જરૂર છે.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount સિક્કા લેખકને મોકલ્યા! આભાર 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'ભેટ મોકલવામાં નિષ્ફળ: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'એક ભૂલ આવી: $error';
  }

  @override
  String get targetNodeNotFound => 'લક્ષ્ય નોડ મળ્યો નથી.';

  @override
  String get noDataFound => 'કોઈ ડેટા મળ્યો નથી.';

  @override
  String get goBack => 'પાછા જાઓ';

  @override
  String welcomeUser(String name) {
    return 'સ્વાગત છે, $name';
  }

  @override
  String get writeJourneyReady => 'આજે તમે તમારી લેખન યાત્રામાં શું કરી શકો?';

  @override
  String get coAuthors => 'સહ-લેખકો';

  @override
  String get addCoAuthor => 'ઉમેરો';

  @override
  String get noCoAuthorsYet => 'હજુ સુધી કોઈ સહ-લેખકો નથી.';

  @override
  String get searchUserHint => 'વપરાશકર્તાનામ સાથે શોધો...';

  @override
  String get coAuthorInviteTitle => 'સહ-લેખક આમંત્રણ';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName એ તમને વાર્તા \'$senderName\'માં સહ-લેખક તરીકે ઉમેર્યા છે!';
  }

  @override
  String get unnamedStory => 'અનામી વાર્તા';

  @override
  String get anonymousWriter => 'એક લેખક';

  @override
  String currentlyEditing(String name) {
    return 'હાલમાં સંપાદન: $name';
  }

  @override
  String get unnamedCoAuthor => 'સહ-લેખક';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'અમે કોડેક્સ ઓરિજિનલ માટે ઓછામાં ઓછા 3 પ્રકરણો મફત છોડવાની ભલામણ કરીએ છીએ. જો વાચકો પ્રથમ પ્રકરણો માણે છે, તો તેઓ બાકીની વાર્તા ખરીદવા માંગશે.';

  @override
  String get swipeUpForNextCody => 'આગામી કોડી માટે ઉપર સ્વાઇપ કરો';

  @override
  String get featuresSection => 'લક્ષણો';

  @override
  String get codexWrapped => 'કોડેક્સ આવરિત';

  @override
  String get codexWrappedDesc => 'તમારો વાર્ષિક વાંચન સારાંશ';

  @override
  String get readingChallenges => 'વાંચન પડકારો';

  @override
  String get readingChallengesDesc => 'તમારા વાંચન લક્ષ્યો સેટ કરો';

  @override
  String get writingStreak => 'લેખન સ્ટ્રીક';

  @override
  String get writingStreakDesc => 'તમારી દૈનિક લેખનની આદતને ટ્રૅક કરો';

  @override
  String get bookClubs => 'બુક ક્લબ્સ';

  @override
  String get bookClubsDesc => 'સાથે વાંચો અને ચર્ચા કરો';

  @override
  String get writingMarathon => 'મેરેથોન લેખન';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-શૈલીની ઘટનાઓ';

  @override
  String get wrappedLoading => 'તમારા વર્ષનો સારાંશ...';

  @override
  String get wrappedNoData => 'હજી પૂરતો ડેટા નથી';

  @override
  String get wrappedNoDataDesc =>
      'તમારા કોડેક્સ રેપ્ડને અનલૉક કરવા માટે વાંચતા અને લખતા રહો!';

  @override
  String get wrappedSwipe => 'સ્વાઇપ કરો';

  @override
  String wrappedYourYear(int year) {
    return '$year તમારું વર્ષ હતું!';
  }

  @override
  String get wrappedStoriesRead => 'વાર્તાઓ વાંચી';

  @override
  String get wrappedTopGenre => 'ટોચની શૈલી';

  @override
  String get wrappedTopGenreDesc => 'શૈલી કે જે તમારું હૃદય ચોરી કરે છે';

  @override
  String get wrappedReadingTime => 'કુલ વાંચન સમય';

  @override
  String get wrappedReadingTimeDesc => 'કલાકો વાર્તાઓમાં ડૂબકી મારતા';

  @override
  String get wrappedWordsRead => 'વર્ડ મેરેથોન';

  @override
  String get wrappedWordsReadDesc => 'શબ્દો વાંચે છે';

  @override
  String get wrappedWriterSoul => 'લેખકનો આત્મા';

  @override
  String get wrappedWriterSoulDesc => 'લખેલા શબ્દો';

  @override
  String wrappedPercentile(int percentile) {
    return 'તમે ટોચના $percentile% માં છો!';
  }

  @override
  String get wrappedPercentileDesc => 'કોડેક્સ વાચકોમાં';

  @override
  String get wrappedLongestStreak => 'સૌથી લાંબી સ્ટ્રીક';

  @override
  String get wrappedLongestStreakDesc => 'સળંગ લેખન દિવસો — અદ્ભુત!';

  @override
  String get quizTitle => 'તમે કયા પાત્ર છો?';

  @override
  String get quizDesc => 'વ્યક્તિત્વ ક્વિઝ લો!';

  @override
  String get quizYouAre => 'તમે છો...';

  @override
  String quizShareText(String name) {
    return 'મને $name મળ્યો! તમે કયું પાત્ર છો? #કોડેક્સ';
  }

  @override
  String get quizChatBtn => 'ચેટ';

  @override
  String get quoteStudioTitle => 'ક્વોટ કાર્ડ';

  @override
  String get quoteStudioShareBtn => 'શેર કરો';

  @override
  String get quoteCardTitle => 'ક્વોટ કાર્ડ';

  @override
  String get quoteShare => 'શેર કરો';

  @override
  String get challengesTitle => 'વાંચન પડકારો';

  @override
  String get challengesEmpty => 'હજુ સુધી કોઈ ગોલ સેટ કર્યા નથી';

  @override
  String get challengesEmptyDesc =>
      'તમારી પ્રેરણાને વધારવા માટે વાંચનના લક્ષ્યો સેટ કરો!';

  @override
  String get challengesAddGoal => 'ધ્યેય ઉમેરો';

  @override
  String get challengesPickGoal => 'એક ધ્યેય ચૂંટો';

  @override
  String get challengesSetTarget => 'તમારું લક્ષ્ય નક્કી કરો';

  @override
  String challengesGoalSet(int target) {
    return 'લક્ષ્ય સેટ: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year વાંચન ધ્યેય';
  }

  @override
  String get challengeGenreExplorer => 'શૈલી એક્સપ્લોરર';

  @override
  String get challengeNewAuthors => 'નવી લેખક શોધ';

  @override
  String get challengeReadingMarathon => 'મેરેથોન વાંચન';

  @override
  String get challengeChapterHunter => 'ચેપ્ટર હન્ટર';

  @override
  String get streakTitle => 'લેખન સ્ટ્રીક';

  @override
  String get streakDaysInRow => 'સળંગ દિવસો';

  @override
  String streakLongest(int days) {
    return 'સૌથી લાંબો: $days દિવસ';
  }

  @override
  String get streakCalendar => 'કેલેન્ડર લખવાનું';

  @override
  String get streakDailyGoal => 'દૈનિક ધ્યેય';

  @override
  String get streakRecordStreak => 'રેકોર્ડ સ્ટ્રીક';

  @override
  String get streakFreezing => 'સ્ટ્રીક જામી રહી છે!';

  @override
  String get streakFreezingDesc =>
      'તમે આજે લખ્યું નથી. 10 સિક્કા માટે તમારી સ્ટ્રીકને બચાવો!';

  @override
  String get streakRescue => 'બચાવ';

  @override
  String get streakRescued => 'સ્ટ્રીક બચાવી! 🔥';

  @override
  String get streakNotEnoughCoins => 'પૂરતા સિક્કા નથી';

  @override
  String get streakLessLabel => 'ઓછા';

  @override
  String get streakMoreLabel => 'વધુ';

  @override
  String get streakWords => 'શબ્દો';

  @override
  String get bookClubTitle => 'બુક ક્લબ્સ';

  @override
  String get bookClubDiscover => 'શોધો';

  @override
  String get bookClubMine => 'મારી ક્લબ્સ';

  @override
  String get bookClubCreate => 'ક્લબ બનાવો';

  @override
  String get bookClubJoin => 'જોડાઓ';

  @override
  String get bookClubJoined => 'ક્લબમાં જોડાયા! 🎉';

  @override
  String get bookClubCreated => 'ક્લબ બનાવી! 🎉';

  @override
  String get bookClubNoClubs => 'હજુ સુધી કોઈ ક્લબ નથી. પ્રથમ બનાવો!';

  @override
  String get bookClubNoJoined => 'તમે હજુ સુધી કોઈ ક્લબમાં જોડાયા નથી';

  @override
  String get bookClubName => 'ક્લબનું નામ';

  @override
  String get bookClubDescription => 'વર્ણન';

  @override
  String get bookClubStoryId => 'વાર્તા ID (વૈકલ્પિક)';

  @override
  String bookClubMembers(int count) {
    return '$count સભ્યો';
  }

  @override
  String get liveReadingTitle => 'જીવંત વાંચન';

  @override
  String get liveLabel => 'લાઈવ';

  @override
  String get liveListeners => 'શ્રોતાઓ';

  @override
  String get liveYouAreReading => 'તમે વાંચી રહ્યા છો';

  @override
  String get liveYouAreListening => 'શ્રવણ';

  @override
  String get liveReading => 'તમે વાંચી રહ્યા છો';

  @override
  String get liveListening => 'શ્રવણ';

  @override
  String get liveWriteMsg => 'એક સંદેશ લખો...';

  @override
  String get liveChatHint => 'સંદેશ લખો...';

  @override
  String get liveSessionEnded => 'સત્ર સમાપ્ત થયું';

  @override
  String get betaReaderTitle => 'બીટા રીડર્સ પસંદ કરો';

  @override
  String get betaReaderInfo =>
      'પસંદ કરેલા વાચકો પ્રકરણ પ્રકાશિત થાય તે પહેલાં વાંચી અને તેના પર ટિપ્પણી કરી શકે છે. તમે 5 જેટલા લોકોને પસંદ કરી શકો છો.';

  @override
  String betaReaderSend(int count) {
    return 'મોકલો ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count બીટા વાચકોને મોકલેલ! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'કોઈ અનુયાયીઓ મળ્યા નથી';

  @override
  String get betaInviteTitle => '📝 બીટા વાંચન આમંત્રણ';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'તમને તે પ્રકાશિત થાય તે પહેલા \"$storyTitle\" — $storyTitle વાંચવા માટે આમંત્રિત કરવામાં આવ્યા છે!';
  }

  @override
  String get marathonTitle => 'મેરેથોન લેખન';

  @override
  String get marathonStyle => 'NaNoWriMo શૈલી';

  @override
  String get marathonActiveEvents => 'સક્રિય ઘટનાઓ';

  @override
  String get marathonLeaderboard => '🏆 લીડરબોર્ડ';

  @override
  String get marathonNoEvents => 'અત્યારે કોઈ સક્રિય ઇવેન્ટ નથી';

  @override
  String get marathonComingSoon => 'મોટી મેરેથોન નવેમ્બરમાં શરૂ થશે!';

  @override
  String get marathonJoin => 'જોડાઓ';

  @override
  String marathonTargetWords(int target) {
    return 'લક્ષ્ય: $target શબ્દો';
  }

  @override
  String get marathonJoined => 'તમે મેરેથોનમાં જોડાયા છો! ✍️';

  @override
  String get marathonWords => 'શબ્દો';

  @override
  String marathonTarget(int count) {
    return 'લક્ષ્ય: $count શબ્દો';
  }

  @override
  String marathonWordCount(int count) {
    return '$count શબ્દો';
  }

  @override
  String get giftChapterTitle => '🎁 એપિસોડ ભેટ!';

  @override
  String get giftChapterPrice => '5 સિક્કા માટે';

  @override
  String get giftSearchUser => 'વપરાશકર્તા શોધો...';

  @override
  String get giftSendBtn => '🎁 મોકલો';

  @override
  String get giftNotEnoughCoins => 'પૂરતા સિક્કા નથી';

  @override
  String get giftAlreadyOwned =>
      'આ વપરાશકર્તા પહેલેથી જ આ પ્રકરણની માલિકી ધરાવે છે';

  @override
  String get giftNotifTitle => '🎁 પ્રકરણ ભેટ!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender એ તમને \"$sender\" પ્રકરણ ભેટ આપ્યું છે!';
  }

  @override
  String get audioComments => 'ઑડિઓ ટિપ્પણીઓ';

  @override
  String get audioCommentsRecord => 'રેકોર્ડ';

  @override
  String get audioCommentsStop => 'રોકો';

  @override
  String get audioCommentsEmpty =>
      'હજુ સુધી કોઈ ઓડિયો ટિપ્પણીઓ નથી. પ્રથમ બનો! 🎙️';

  @override
  String get audioCommentAdded => 'ઑડિયો ટિપ્પણી ઉમેરાઈ!';

  @override
  String get spoilerLabel => '⚠️ સ્પોઈલર — જાહેર કરવા માટે ટૅપ કરો';

  @override
  String purchaseBuyAll(int price) {
    return 'બધા ખરીદો ($price સિક્કા)';
  }

  @override
  String get purchaseBuyAllDesc => 'એક જ સમયે બધા પ્રકરણો અનલૉક કરો';

  @override
  String get purchaseBuyAllTitle => 'બધા પ્રકરણો ખરીદો';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price સિક્કાઓ માટે તમામ પ્રકરણો અનલૉક કરીએ? (20% ડિસ્કાઉન્ટ!)';
  }

  @override
  String get purchaseBuyBtn => 'ખરીદો';

  @override
  String get purchaseSuccess => 'બધા પ્રકરણો અનલૉક! 🎉';

  @override
  String get pdfExportTitle => 'PDF તરીકે ડાઉનલોડ કરો';

  @override
  String get pdfExportDesc => 'વાર્તા ઑફલાઇન વાંચો';

  @override
  String get pdfGenerating => 'PDF જનરેટ કરી રહ્યું છે...';

  @override
  String get pdfGenerateError => 'PDF જનરેટ કરી શકાયું નથી';

  @override
  String get voiceMappingTitle => 'વૉઇસ મેપિંગ';

  @override
  String get voiceMappingSave => 'સાચવો';

  @override
  String get voiceMappingInfo =>
      'દરેક પાત્ર માટે અલગ અવાજ પસંદ કરો. TTS વાંચન દરમિયાન, સંવાદો મેપ કરેલ અવાજ સાથે વાંચવામાં આવશે.';

  @override
  String get voiceMappingSaved => 'વૉઇસ મેપિંગ્સ સાચવ્યાં! 🎙️';

  @override
  String get voiceMappingNarrator => 'વાર્તાકાર';

  @override
  String get fanficLabel => 'ફેન ફિક્શન';

  @override
  String get fanficOriginalStory => 'મૂળ વાર્તા';

  @override
  String get fanficBadge => 'ફેન ફિકશન';

  @override
  String get fanficCreateLabel => 'શું આ ચાહક સાહિત્ય છે?';

  @override
  String get fanficSelectOriginal => 'મૂળ વાર્તા પસંદ કરો';

  @override
  String get storyViews => 'દૃશ્યો';

  @override
  String get storyLikes => 'પસંદ';

  @override
  String get storyStatus => 'સ્થિતિ';

  @override
  String get storyCompleted => 'પૂર્ણ થયું';

  @override
  String get storyOngoing => 'ચાલુ છે';

  @override
  String get storyCopyright => 'કોપીરાઈટ';

  @override
  String get storyAllRightsReserved => 'સર્વાધિકાર સુરક્ષિત';

  @override
  String get storyTargetAudience => 'લક્ષ્ય પ્રેક્ષકો';

  @override
  String get storyGeneral => 'જનરલ';

  @override
  String storyChapter(int num) {
    return 'પ્રકરણ $num';
  }

  @override
  String get settingsLibrary => 'પુસ્તકાલય';

  @override
  String get editorPicksManagement => 'એડિટર્સ પિક્સ મેનેજમેન્ટ';

  @override
  String get editorPicksAddList => 'યાદી ઉમેરો';

  @override
  String get editorPicksCreateNew => 'નવું બનાવો';

  @override
  String get editorPicksShowOnHome => 'હોમ પર બતાવો';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'જ્યારે આ સુવિધા બંધ હોય, ત્યારે પસંદગી હોમ પેજ પર દેખાશે નહીં.';

  @override
  String get editorPicksNoneYet => 'હજુ સુધી કોઈ સંપાદકની પસંદગી નથી';

  @override
  String get editorPicksGetStarted =>
      '\"સૂચિ ઉમેરો\" અથવા \"નવું બનાવો\" સાથે પ્રારંભ કરો';

  @override
  String get editorPicksUntitled => 'શીર્ષક વિનાનું';

  @override
  String get editorPicksUnknown => 'અજ્ઞાત';

  @override
  String editorPicksStoryCount(int count) {
    return '$count વાર્તાઓ';
  }

  @override
  String get editorPicksDeactivate => 'નિષ્ક્રિય કરો';

  @override
  String get editorPicksActivate => 'સક્રિય કરો';

  @override
  String get editorPicksChangePriority => 'અગ્રતા બદલો';

  @override
  String get editorPicksEdit => 'સંપાદિત કરો';

  @override
  String get editorPicksDeleteLabel => 'કાઢી નાખો';

  @override
  String get editorPicksPriorityHint => 'પ્રાધાન્યતા (ઉચ્ચ = ટોચ)';

  @override
  String get editorPicksCancel => 'રદ કરો';

  @override
  String get editorPicksSave => 'સાચવો';

  @override
  String get editorPicksDeleteTitle => 'પસંદ કાઢી નાખો';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" કાઢી નાખવામાં આવશે. શું તમને ખાતરી છે?';
  }

  @override
  String get editorPicksDeleteButton => 'કાઢી નાખો';

  @override
  String get editorPicksImportPublicLists => 'સાર્વજનિક સૂચિઓ આયાત કરો';

  @override
  String get editorPicksNoPublicLists => 'કોઈ સાર્વજનિક વાંચન સૂચિઓ મળી નથી';

  @override
  String get editorPicksUnnamed => 'અનામી';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator વાર્તાઓ';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" સંપાદકની પસંદગીમાં ઉમેર્યું!';
  }

  @override
  String get editorPicksDefaultCurator => 'કોડેક્સ સંપાદકો';

  @override
  String get editorPicksNewPickTitle => 'નવા સંપાદકની પસંદગી';

  @override
  String get editorPicksTitleLabel => 'શીર્ષક';

  @override
  String get editorPicksTitleHint => 'વરસાદી દિવસો માટે...';

  @override
  String get editorPicksCuratorLabel => 'સંપાદકનું નામ';

  @override
  String get editorPicksCoverUrlLabel => 'કવર URL (વૈકલ્પિક)';

  @override
  String get editorPicksTagsLabel => 'ટૅગ્સ (અલ્પવિરામથી અલગ)';

  @override
  String get editorPicksTagsHint => 'રોમેન્ટિક, સાહસ';

  @override
  String get editorPicksCreateButton => 'બનાવો';

  @override
  String get editorPicksCreatedSuccess => 'નવી પસંદગી બનાવી!';

  @override
  String get editorPicksEditTitle => 'પિક સંપાદિત કરો';

  @override
  String get editorPicksCoverUrlShort => 'કવર URL';

  @override
  String get editorPicksTagsShortLabel => 'ટૅગ્સ (અલ્પવિરામ)';

  @override
  String get editorPicksUpdateButton => 'અપડેટ કરો';

  @override
  String get editorPicksSectionTitle => 'સંપાદકની પસંદગી';

  @override
  String get storyDnaTitle => 'તમારી વાર્તા ડીએનએ';

  @override
  String get storyDnaSubtitle => 'તમારી વાંચવાની ટેવ';

  @override
  String get writerStories => 'વાર્તાઓ';

  @override
  String get writerReads => 'વાંચે છે';

  @override
  String get writerFollowers => 'અનુયાયીઓ';

  @override
  String get searchInStories => 'વાર્તાઓમાં શોધો...';

  @override
  String get collaboratorsTab => 'સહયોગીઓ';

  @override
  String get quickActions => 'ઝડપી ક્રિયાઓ';

  @override
  String get previewAction => 'પૂર્વાવલોકન';

  @override
  String get finishAction => 'સમાપ્ત કરો';

  @override
  String get continueAction => 'ચાલુ રાખો';

  @override
  String get mapTab => 'નકશો';

  @override
  String get relationsTab => 'સંબંધો';

  @override
  String get detailedAnalysis => 'વિગતવાર વિશ્લેષણ';

  @override
  String get analyticsSubtitle => 'તમારી વાર્તા પ્રદર્શન અને પ્રેક્ષકો શોધો.';

  @override
  String get editMetadata => 'મેટાડેટા સંપાદિત કરો';

  @override
  String get markAsCompleted => 'પૂર્ણ તરીકે ચિહ્નિત કરો';

  @override
  String get markAsOngoing => 'ચાલુ તરીકે ચિહ્નિત કરો';

  @override
  String get dangerZone => 'ડેન્જર ઝોન';

  @override
  String get deleteStoryPermanently => 'વાર્તા કાયમ માટે કાઢી નાખો';

  @override
  String get globalRanking => 'વૈશ્વિક રેન્કિંગ';

  @override
  String get newAudioChapterTitle => 'નવું ઓડિયો પ્રકરણ';

  @override
  String get untitledStory => 'શીર્ષક વગરનું';

  @override
  String get anAuthor => 'એક લેખક';

  @override
  String get tapToContinue => 'ચાલુ રાખવા માટે ટૅપ કરો';

  @override
  String get deleteDraft => 'ડ્રાફ્ટ કાઢી નાખો';

  @override
  String get deleteDraftConfirm =>
      'શું તમે ખરેખર આ ડ્રાફ્ટને કાયમ માટે કાઢી નાખવા માંગો છો?';

  @override
  String get deleteAction => 'કાઢી નાખો';

  @override
  String get analysisTab => 'વિશ્લેષણ';

  @override
  String get notEnoughChaptersForAnalysis => 'વિશ્લેષણ માટે પૂરતા પ્રકરણો નથી.';

  @override
  String get engagementScore => 'સગાઈનો સ્કોર';

  @override
  String get readingConsistency => 'વાંચન સુસંગતતા';

  @override
  String get chapterTransitionRate => 'પ્રકરણ સંક્રમણ દર (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'સબ્સ્ક્રિપ્શન મેનેજ કરો';

  @override
  String get mySubscribers => 'મારા સબ્સ્ક્રાઇબર્સ';

  @override
  String get mySubscribersDesc => 'તમારા સબ્સ્ક્રાઇબર્સ જુઓ';

  @override
  String get appearance => 'દેખાવ';

  @override
  String get mySubscriptionsTitle => 'મારા સબ્સ્ક્રિપ્શન્સ';

  @override
  String get webVersionBeta => 'વેબ સંસ્કરણ (બીટા)';

  @override
  String get webServer => 'વેબ સર્વર';

  @override
  String webServerRunning(String url) {
    return 'ચાલી રહેલ: $url';
  }

  @override
  String get webServerDesc => 'તમારા ડેસ્કટોપ બ્રાઉઝરથી તમારી વાર્તાઓ લખો';

  @override
  String get addressCopied => 'સરનામું ક્લિપબોર્ડ પર કૉપિ કર્યું!';

  @override
  String get webVersionTitle => 'કોડેક્સ વેબ સંસ્કરણ';

  @override
  String get betaLabel => 'બીટા';

  @override
  String get webVersionDesc =>
      'કોડેક્સ વેબ સંસ્કરણ હાલમાં બીટામાં છે અને સક્રિય વિકાસ હેઠળ છે. આ સુવિધા એપનો ઉપયોગ કરતા લેખકો માટે જ ઉપલબ્ધ છે.';

  @override
  String get whyWebVersion => 'વેબ સંસ્કરણ શા માટે?';

  @override
  String get webFeature1 =>
      'મોટી સ્ક્રીન પર આરામથી લખો — તમારી વાર્તાઓ વધુ અસરકારક રીતે લખવા માટે તમારા ડેસ્કટોપની પહોળી સ્ક્રીન અને સંપૂર્ણ કીબોર્ડનો ઉપયોગ કરો.';

  @override
  String get webFeature2 =>
      'ત્વરિત સિંક્રનાઇઝેશન — તમે તમારા ફોન અથવા વેબ પર લખો છો તે બધું તરત જ અન્ય પ્લેટફોર્મ પર દેખાય છે.';

  @override
  String get webFeature3 =>
      'વ્યવસાયિક લેખન અનુભવ — વિશાળ સંપાદક, અદ્યતન ટૂલબાર અને ડેસ્કટૉપ-અનુરૂપ ઇન્ટરફેસ સાથે તમારા લેખક અનુભવને આગલા સ્તર પર લઈ જાઓ.';

  @override
  String get connectionInfo => 'કનેક્શન માહિતી';

  @override
  String get connectionDesc =>
      'તમારા કમ્પ્યુટરના બ્રાઉઝરમાં ઉપરનું સરનામું ખોલો. તમારો ફોન અને કમ્પ્યુટર એક જ Wi-Fi નેટવર્ક પર હોવા જોઈએ.';

  @override
  String get betaWarning =>
      'બીટા દરમિયાન કેટલીક સુવિધાઓ મર્યાદિત હોઈ શકે છે અથવા અનપેક્ષિત ભૂલો આવી શકે છે. તે 13 અલગ-અલગ ભાષાઓને સપોર્ટ કરે છે પરંતુ તેમાં ગુમ થયેલ અનુવાદો હોઈ શકે છે. તમારો પ્રતિસાદ અમારા માટે ખૂબ જ મૂલ્યવાન છે.';

  @override
  String get okButton => 'ઓકે';

  @override
  String get themeTitle => 'થીમ';

  @override
  String get themeLight => 'પ્રકાશ';

  @override
  String get themeDark => 'શ્યામ';

  @override
  String get themeSystem => 'સિસ્ટમ';

  @override
  String get chooseTheme => 'થીમ પસંદ કરો';

  @override
  String get followDeviceSetting => 'ઉપકરણ સેટિંગ અનુસરો';

  @override
  String get brightTheme => 'તેજસ્વી થીમ';

  @override
  String get darkThemeDesc => 'ડાર્ક થીમ';

  @override
  String get wrappedTotalReadTime => 'કુલ વાંચન સમય';

  @override
  String get wrappedReadHoursDesc => 'કલાકો વાર્તાઓમાં ડૂબી ગયા';

  @override
  String get wrappedWordMarathon => 'વર્ડ મેરેથોન';

  @override
  String get wrappedAuthorSoul => 'લેખક આત્મા';

  @override
  String get wrappedWordsWrittenDesc => 'લખેલા શબ્દો';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'ટોચના $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'કોડેક્સ વાચકોમાં';

  @override
  String wrappedStreakDays(int days) {
    return '$days દિવસ';
  }

  @override
  String get wrappedStreakDesc => 'સળંગ લખ્યું — અદ્ભુત!';

  @override
  String get wrappedKeepExploring => 'અન્વેષણ કરતા રહો!';

  @override
  String get challengeYearlyBooksDesc => 'આ વર્ષે તમે કેટલી વાર્તાઓ વાંચશો?';

  @override
  String get challengeMonthlyGenres => 'શૈલી એક્સપ્લોરર';

  @override
  String get challengeMonthlyGenresDesc =>
      'આ મહિને વિવિધ શૈલીમાં વાર્તાઓ વાંચો';

  @override
  String get challengeNewAuthorsDesc => 'આ વર્ષે નવા લેખકો શોધો';

  @override
  String get challengeReadingHours => 'મેરેથોન વાંચન';

  @override
  String get challengeReadingHoursDesc => 'આ વર્ષે તમે કેટલા કલાક વાંચશો?';

  @override
  String get challengeChaptersRead => 'ચેપ્ટર હન્ટર';

  @override
  String get challengeChaptersReadDesc =>
      'આ વર્ષે તમે કેટલા પ્રકરણો પૂરા કરશો?';

  @override
  String get challengeTypeTitle1 => 'વાર્ષિક વાંચન ધ્યેય';

  @override
  String get challengeTypeTitle2 => 'શૈલી એક્સપ્લોરર';

  @override
  String get challengeTypeTitle3 => 'નવી લેખક શોધ';

  @override
  String get challengeTypeTitle4 => 'મેરેથોન વાંચન';

  @override
  String get challengeTypeTitle5 => 'ચેપ્ટર હન્ટર';

  @override
  String get challengeTypeDesc1 => 'વાર્તાઓ વાંચો';

  @override
  String get challengeTypeDesc2 => 'વિવિધ શૈલીઓ શોધો';

  @override
  String get challengeTypeDesc3 => 'નવા લેખકો શોધો';

  @override
  String get challengeTypeDesc4 => 'કલાક વાંચો';

  @override
  String get challengeTypeDesc5 => 'પ્રકરણો સમાપ્ત કરો';

  @override
  String get bookClubNotStarted => 'હજુ શરૂ થયું નથી';

  @override
  String get bookClubDefaultName => 'બુક ક્લબ';

  @override
  String get bookClubWeek1 => 'અઠવાડિયું 1';

  @override
  String get challengeDefault => 'પડકાર';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'ટાઇપ કરી રહ્યું છે...';

  @override
  String get startChatConversation => 'વાતચીત શરૂ કરવા માટે પ્રથમ સંદેશ મોકલો.';

  @override
  String get chatBubblePost => 'પોસ્ટ';

  @override
  String get chatBubblePostNotFound => 'પોસ્ટ મળી નથી';

  @override
  String get chatBubbleAnonymous => 'અનામી';

  @override
  String get chatBubbleStory => 'વાર્તા';

  @override
  String get chatBubbleRead => 'વાંચો';

  @override
  String get errorLoadingContent => 'સામગ્રી લોડ કરવામાં ભૂલ.';

  @override
  String get newLikeTitle => 'નવું લાઈક!';

  @override
  String chapterWithNumber(int number) {
    return 'પ્રકરણ $number';
  }

  @override
  String get nextChapter => 'આગલું પ્રકરણ';

  @override
  String get prevChapter => 'પાછલું પ્રકરણ';

  @override
  String get shareSelectedText => 'પસંદ કરેલ ટેક્સ્ટ શેર કરો';

  @override
  String get selectTextFirst => 'પહેલા ટેક્સ્ટ પસંદ કરો';

  @override
  String get shareAsDiscussionDescription => 'ચર્ચામાં પોસ્ટ તરીકે શેર કરો';

  @override
  String get shareStoryToFriendDescription => 'વાર્તાને સંદેશ તરીકે મોકલો';

  @override
  String get selectTextToShare => 'શેર કરવા માટે ટેક્સ્ટ પસંદ કરો';

  @override
  String get autoArrange => 'ઓટો-એરેન્જ';

  @override
  String get factionPowerInfluence => 'શક્તિ અને પ્રભાવ મૂલ્યો';

  @override
  String get factionPower => 'શક્તિ';

  @override
  String get factionInfluence => 'પ્રભાવ';

  @override
  String get factionLeader => 'જૂથના નેતા';

  @override
  String get factionLeaderRole => 'નેતા';

  @override
  String get factionNoLeaderSelected => 'કોઈ નેતા પસંદ કર્યા નથી';

  @override
  String get factionNoLeader => 'કોઈ નેતા નથી';

  @override
  String get factionNoMembers => 'આ જૂથમાં હજી સુધી કોઈ સભ્યો નથી.';

  @override
  String factionPowerPercent(String value) {
    return 'જૂથ શક્તિ: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'પ્રભાવ: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'નેતા: $name';
  }

  @override
  String get factionPowerLabel => 'શક્તિ';

  @override
  String get factionInfluenceLabel => 'પ્રભાવ';

  @override
  String get timelineDateLabel => 'તારીખ / સમય';

  @override
  String get mapLoadError => 'નકશો લોડ કરી શકાયો નથી (CORS / નેટવર્ક)';

  @override
  String get mapCartographyPanel => 'કાર્ટોગ્રાફી પેનલ';

  @override
  String get mapAllLocations => 'બધા સ્થાનો';

  @override
  String get mapNoLocationsFound => 'કોઈ સ્થાનો મળ્યાં નથી.';

  @override
  String get mapPinLocationType => 'સ્થાન પ્રકાર';

  @override
  String get mapPinDefault => 'માનક બિંદુ';

  @override
  String get mapPinCastle => 'કિલ્લો / ગઢ';

  @override
  String get mapPinCity => 'શહેર / વસાહત';

  @override
  String get mapPinForest => 'વન / પ્રદેશ';

  @override
  String get mapPinDungeon => 'અંધારકોટડી / ભોંયરું';

  @override
  String get mapPinTemple => 'મંદિર / પવિત્ર વિસ્તાર';

  @override
  String get relationTreeView => 'કૌટુંબિક વૃક્ષ';

  @override
  String get relationNetworkView => 'રિલેશન નેટવર્ક';

  @override
  String generationLevel(int level) {
    return 'જનરેશન $level';
  }

  @override
  String get spouse => 'જીવનસાથી';

  @override
  String get siblings => 'ભાઈ-બહેન';

  @override
  String get descendants => 'વંશજો';

  @override
  String get ancestors => 'પૂર્વજો';

  @override
  String get familyTreeTab => 'કૌટુંબિક વૃક્ષ';

  @override
  String get moreFamilyTrees => 'વધુ';

  @override
  String get createFamilyTree => 'ફેમિલી ટ્રી બનાવો';

  @override
  String get familyTreeName => 'કુટુંબનું નામ';

  @override
  String get familyTreeNameHint => 'દા.ત. ક્રોલી કુટુંબ';

  @override
  String get addFamilyMember => 'સભ્ય ઉમેરો';

  @override
  String get editFamilyMember => 'સભ્ય સંપાદિત કરો';

  @override
  String get memberName => 'નામ';

  @override
  String get memberNameHint => 'વ્યક્તિનું નામ દાખલ કરો';

  @override
  String get relatedTo => 'થી સંબંધિત';

  @override
  String get relationLabelTitle => 'સંબંધ';

  @override
  String get relationLabelHint => 'દા.ત. પુત્ર, પુત્રી, જીવનસાથી, પૌત્ર...';

  @override
  String get familyFounder => 'કુટુંબ સ્થાપક';

  @override
  String get noFamilyTreesYet => 'હજુ સુધી કોઈ પારિવારિક વૃક્ષો બનાવ્યા નથી.';

  @override
  String get noMembersYet =>
      'આ વૃક્ષમાં હજુ સુધી કોઈ સભ્યો નથી.\nસ્થાપક ઉમેરીને પ્રારંભ કરો.';

  @override
  String get deleteFamilyTree => 'કૌટુંબિક વૃક્ષ કાઢી નાખો';

  @override
  String get deleteMember => 'સભ્યને કાઢી નાખો';

  @override
  String get familyTreeDeleteConfirm =>
      'શું તમે ખરેખર આ કૌટુંબિક વૃક્ષ અને તેના તમામ સભ્યોને કાઢી નાખવા માંગો છો?';

  @override
  String get memberDeleteConfirm =>
      'શું તમે ખરેખર આ સભ્યને કાઢી નાખવા માંગો છો?';

  @override
  String get familyTreeCreated => 'કુટુંબ વૃક્ષ બનાવ્યું.';

  @override
  String get selectNone => 'કોઈ નહીં (મૂળ પૂર્વજ)';

  @override
  String get founderLabel => 'સ્થાપક';

  @override
  String get swipeUpDiscover => 'શોધવા માટે ઉપર સ્વાઇપ કરો';

  @override
  String get postSaved => 'પોસ્ટ સાચવી!';

  @override
  String get postUnsaved => 'સાચવેલમાંથી પોસ્ટ દૂર કરી.';

  @override
  String dailySwipesRemaining(int count) {
    return 'દૈનિક સ્વાઇપ ડાબે: $count';
  }

  @override
  String get matchEveryone => 'દરેકને';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'વહેંચાયેલ રસ: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'શેર કરેલ કાલ્પનિક સ્વાદ ✍️';

  @override
  String get authorCompatibility => 'લેખક સુસંગતતા ✨';

  @override
  String get itsAMatch => 'તે મેચ છે! 🎉';

  @override
  String get icebreakerPrompt =>
      'આઇસબ્રેકર: તેમને પૂછો:\n\"લખતી વખતે તમને સૌથી વધુ શું પ્રેરણા આપે છે?\" ✍️';

  @override
  String get addBook => 'પુસ્તક ઉમેરો';

  @override
  String get matchProfilePreviewReason => 'પ્રોફાઇલ પૂર્વાવલોકન ✨';

  @override
  String get profileDefaultName => 'નામ';

  @override
  String get genrePsychology => 'મનોવિજ્ઞાન';

  @override
  String get genrePersonalGrowth => 'વ્યક્તિગત વૃદ્ધિ';

  @override
  String get focusModeTitle => 'ફોકસ મોડ (પોમોડોરો)';

  @override
  String get focusModeTooltip => 'ફોકસ મોડ (પોમોડોરો)';

  @override
  String get focusModeDescription =>
      'તમારો વાંચન સમય સેટ કરો અને ધ્યાન કેન્દ્રિત રહો. સમય પૂરો થવા પર તમે 25 XP મેળવશો!';

  @override
  String get focusModeComplete =>
      'તમે સફળતાપૂર્વક ફોકસ મોડ પૂર્ણ કર્યો છે! તમે 25 XP કમાયા.';

  @override
  String get focusModeCongrats => 'અભિનંદન!';

  @override
  String get focusModeClose => 'બંધ કરો';

  @override
  String get focusModePause => 'વિરામ';

  @override
  String get focusModeResume => 'ફરી શરૂ કરો';

  @override
  String get focusModeStop => 'રોકો';

  @override
  String get focusModeTestLabel => '10 સેકન્ડ (ટેસ્ટ મોડ)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes મિનિટ';
  }

  @override
  String get messagesTab => 'સંદેશાઓ';

  @override
  String get newDiscussion => 'નવી ચર્ચા';

  @override
  String get filters => 'ફિલ્ટર્સ';

  @override
  String get allPosts => 'બધી પોસ્ટ';

  @override
  String get popularTopics => 'લોકપ્રિય વિષયો';

  @override
  String get myPosts => 'મારી પોસ્ટ્સ';

  @override
  String get communityFeed => 'સમુદાય ફીડ';

  @override
  String get searchDiscussionsHint => 'ચર્ચાઓ શોધો...';

  @override
  String get popupAnnouncements => 'પોપઅપ ઘોષણાઓ';

  @override
  String get popupAnnouncementsDesc =>
      'એપ્લિકેશન અને વેબ લોંચ પર વપરાશકર્તાઓને પ્રદર્શિત કસ્ટમ જાહેરાત પૉપઅપ્સનું સંચાલન કરો.';

  @override
  String get newPopupAnnouncement => 'નવી પોપઅપ જાહેરાત';

  @override
  String get editPopupAnnouncement => 'જાહેરાત સંપાદિત કરો';

  @override
  String get popupTitle => 'જાહેરાત શીર્ષક';

  @override
  String get popupMessage => 'જાહેરાત સંદેશ';

  @override
  String get popupImageUrl => 'બેનર છબી URL (વૈકલ્પિક)';

  @override
  String get popupButtonText => 'બટન ટેક્સ્ટ';

  @override
  String get popupActionUrl => 'ક્રિયા લિંક (URL - વૈકલ્પિક)';

  @override
  String get popupActiveDays => 'ડિસ્પ્લે સમયગાળો';

  @override
  String get popupPlatform => 'લક્ષ્ય પ્લેટફોર્મ';

  @override
  String get popupAllPlatforms => 'બધા પ્લેટફોર્મ';

  @override
  String get popupOnlyMobile => 'માત્ર મોબાઈલ';

  @override
  String get popupOnlyWeb => 'માત્ર વેબ';

  @override
  String get popupPublishNow => 'હમણાં પ્રકાશિત કરો';

  @override
  String get popupAutoTranslateAll => 'બધી ભાષાઓમાં અનુવાદ કરો';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 ભાષાઓમાં સફળતાપૂર્વક સ્વતઃ-અનુવાદ! સમીક્ષા કરવા માટે ટેબ તપાસો.';

  @override
  String get popupPreview => 'પૂર્વાવલોકન';

  @override
  String get popupPreviewMode => 'પૂર્વાવલોકન મોડ (એડમિન ટેસ્ટ)';

  @override
  String get popupStatistics => 'આંકડા';

  @override
  String get popupViews => 'દૃશ્યો';

  @override
  String get popupClicks => 'ક્લિક્સ';

  @override
  String get popupCtr => 'ક્લિક થ્રુ રેટ (CTR)';

  @override
  String get popupRemainingDays => 'બાકીની અવધિ';

  @override
  String get popupUnlimited => 'અમર્યાદિત / અનિશ્ચિત';

  @override
  String get popupResetStats => 'આંકડા રીસેટ કરો';

  @override
  String get popupDeleteConfirm =>
      'શું તમે ખરેખર આ જાહેરાત કાઢી નાખવા માંગો છો?';

  @override
  String get popupResetStatsConfirm =>
      'શું તમે ખરેખર આંકડાકીય કાઉન્ટર્સ રીસેટ કરવા માંગો છો?';

  @override
  String get popupNoAnnouncements =>
      'હજુ સુધી કોઈ પોપઅપ જાહેરાત ઉમેરવામાં આવી નથી.';

  @override
  String get popupInspectNow => 'હવે તપાસો';

  @override
  String get subscriptionMobileOnlyNotice =>
      'લેખકને સબ્સ્ક્રાઇબ કરવા અને પ્રીમિયમ સામગ્રીને ઍક્સેસ કરવા માટે, કૃપા કરીને કોડેક્સ મોબાઇલ એપ્લિકેશનનો ઉપયોગ કરો.';

  @override
  String get subscriptionRequiredNotice =>
      'સબ્સ્ક્રિપ્શન એપ્લિકેશન મંજૂર અથવા સક્રિય નથી.';

  @override
  String get directMessages => 'ડાયરેક્ટ મેસેજીસ';

  @override
  String get selectChatToStart =>
      'ચેટિંગ શરૂ કરવા માટે સૂચિમાંથી વાતચીત પસંદ કરો.';

  @override
  String get searchChats => 'ચેટ્સ અથવા વપરાશકર્તાઓ શોધો...';

  @override
  String get typeYourMessage => 'સંદેશ લખો...';

  @override
  String get onlineNow => 'ઓનલાઈન';

  @override
  String get adminPortal => 'કોડેક્સ એડમિન પોર્ટલ';

  @override
  String get adminPortalSubtitle =>
      'સંપૂર્ણ સિસ્ટમ, સામગ્રી અને વપરાશકર્તા વ્યવસ્થાપન કેન્દ્ર';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'વાર્તા કાઢી નાખો';

  @override
  String get kullanicilarinCihazDilineGore =>
      'તે યુઝર્સની ડિવાઈસ લેંગ્વેજ અનુસાર ઈમોજી ફ્લાવર નોટિફિકેશન મોકલે છે.';

  @override
  String get profilBasariylaTamamlandi => 'પ્રોફાઇલ સફળતાપૂર્વક પૂર્ણ થઈ!';

  @override
  String get yetkisizErisim => '⛔ અનધિકૃત ઍક્સેસ';

  @override
  String get yeniHikayeBaslat => 'નવી વાર્તા શરૂ કરો';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'મોટી છબી જે તમારી પ્રોફાઇલની ટોચ પર દેખાશે. ભલામણ કરેલ: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ વપરાશકર્તાની ગણતરી કરવા માટે સૂચના મોકલવામાં આવી છે!';

  @override
  String get buHikayeYetiskinIcerik => 'આ વાર્તામાં પુખ્ત સામગ્રી છે.';

  @override
  String get gider => 'ખર્ચ';

  @override
  String get dugumKaydedildi => 'નોડ સાચવવામાં આવે છે.';

  @override
  String get str1Bolum => '1 એપિસોડ';

  @override
  String get yeniBolumYaz => 'નવું પ્રકરણ લખો';

  @override
  String get hikayeYayinlansinMi => 'વાર્તા પ્રકાશિત કરીએ?';

  @override
  String get kanalBulunamadi => 'ચેનલ મળી નથી.';

  @override
  String get str7Gun1Hafta => '7 દિવસ (1 અઠવાડિયું)';

  @override
  String get hataNexterror => 'ભૂલ: next.error';

  @override
  String get paraKazanmaSatinAlma => 'કમાણી, ખરીદી અને જવાબદારીઓ';

  @override
  String get istatistiklerSifirlandi => 'આંકડા રીસેટ કરવામાં આવ્યા છે.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'હજુ સુધી કોઈ ટિપ્પણીઓ નથી.\\nટિપ્પણી કરનારા પ્રથમ બનો!';

  @override
  String get ellerSerbestAkilliKaydirma => 'હેન્ડ્સ-ફ્રી સ્માર્ટ સ્ક્રોલિંગ';

  @override
  String get bolumBasligiYazin => 'વિભાગનું શીર્ષક લખો...';

  @override
  String get hikayeyiSil1 => 'વાર્તા કાઢી નાખો';

  @override
  String get bosBolumEkle => 'ખાલી વિભાગ ઉમેરો';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'તમે તમારી પોતાની વાર્તાને ભેટ મોકલી શકતા નથી!';

  @override
  String get ortalamaOkumaSuresi => 'સરેરાશ વાંચન સમય';

  @override
  String get kapakFotografiGuncellendi => 'કવર ફોટો અપડેટ કર્યો!';

  @override
  String get buHikayeIcinHediye =>
      'આ વાર્તા માટે ભેટ મોકલવાની સુવિધા સક્રિય નથી.';

  @override
  String get henuzTartismaBulunmuyor => 'હજુ સુધી કોઈ ચર્ચા નથી.';

  @override
  String get girisYapmalisiniz => 'તમારે લૉગ ઇન કરવું પડશે.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'વિઝાર્ડે તમારું સાહસ તૈયાર કર્યું છે!';

  @override
  String get magazaUrunIdSku => 'સ્ટોર પ્રોડક્ટ ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => 'બધા વપરાશકર્તાઓને સૂચના મોકલો';

  @override
  String get bolumleriYonet => 'વિભાગો મેનેજ કરો';

  @override
  String get girisYapmanizGerekiyor => 'તમારે લૉગ ઇન કરવાની જરૂર છે';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'જેમ તમે નોડ્સ ઉમેરશો, રોડ મેપ આપોઆપ બની જશે.';

  @override
  String get islemYapiliyor => 'વ્યવહાર ચાલુ છે...';

  @override
  String get ulkeDagilimi => '🌍 દેશ વિતરણ';

  @override
  String get tarihformatdatedata => 'તારીખ: _ફોર્મેટ ડેટ(ડેટા[';

  @override
  String get metinKopyalandi => 'ટેક્સ્ટની નકલ કરી';

  @override
  String get secenekI1Orn => 'વિકલ્પ i + 1 (ઉદા.: ડાબે ખસેડો)';

  @override
  String get profilFotografi => 'પ્રોફાઇલ ફોટો';

  @override
  String get sonGuncellenen => 'છેલ્લું અપડેટ';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'ઑડિયો ફાઇલ સફળતાપૂર્વક અપલોડ કરવામાં આવી છે.';

  @override
  String get buyut => 'મોટું કરવું';

  @override
  String get hikayeBasariylaSilindi =>
      'વાર્તા સફળતાપૂર્વક કાઢી નાખવામાં આવી છે.';

  @override
  String get henuzKullaniciDilVerisi =>
      'હજી સુધી કોઈ વપરાશકર્તા ભાષા ડેટા નથી.';

  @override
  String get codexYoneticiKonsolu => 'કોડેક્સ એડમિન કન્સોલ';

  @override
  String get str30Gun1Ay => '30 દિવસ (1 મહિનો)';

  @override
  String get sesEsleme => 'વૉઇસ મેચિંગ';

  @override
  String get pleaseSelectAChannel => 'કૃપા કરીને ચેનલ છબી પસંદ કરો';

  @override
  String get coinMiktari => 'COIN AMOUNT';

  @override
  String get siralamayiGuncelle => 'રેન્કિંગ અપડેટ કરો';

  @override
  String get str2026CodexTumHaklari => '© 2026 કોડેક્સ. સર્વાધિકાર આરક્ષિત.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'તમારો મત સફળતાપૂર્વક નોંધાયેલ છે! વાર્તાનું ભાવિ નક્કી થઈ રહ્યું છે.';

  @override
  String get gelir => 'આવક';

  @override
  String get birMesajYazinGondermek =>
      'સંદેશ લખો... (મોકલવા માટે દાખલ કરો, નવી લાઇન માટે Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'તમારી એકાઉન્ટ સુરક્ષા અને વપરાશકર્તા પસંદગીઓ મેનેજ કરો.';

  @override
  String get profilFotografiGuncellendi => 'પ્રોફાઇલ ફોટો અપડેટ કર્યો!';

  @override
  String get profiliGor => 'પ્રોફાઇલ જુઓ';

  @override
  String get gelismisOzellikler => 'અદ્યતન સુવિધાઓ';

  @override
  String get sekmeBulunamadi => 'ટેબ મળી નથી';

  @override
  String get appleGirisHatasiE => 'Apple લૉગિન ભૂલ: e';

  @override
  String get profiliGoruntule => 'પ્રોફાઇલ જુઓ';

  @override
  String get detayIcinTikla => 'વિગતો માટે ક્લિક કરો';

  @override
  String get yapayZekaOzellikleriniTum =>
      'બધા વપરાશકર્તાઓ માટે AI સુવિધાઓ ચાલુ/બંધ કરો.';

  @override
  String get str1BuradanBasla => '1. અહીં શરૂ કરો';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'શું તમે ખરેખર તમારા એકાઉન્ટમાંથી લોગ આઉટ કરવા માંગો છો?';

  @override
  String get ornekAlintiEkle => '🎲 નમૂના ભાવ ઉમેરો';

  @override
  String get str3Gun => '3 દિવસ';

  @override
  String get hikayeDallanmaHaritasi => 'વાર્તા શાખા નકશો';

  @override
  String get enCokOkunan10 => 'ટોચની 10 સૌથી વધુ વાંચેલી વાર્તાઓ';

  @override
  String get yazarVeyaKullaniciAra => 'લેખક અથવા વપરાશકર્તા માટે શોધો...';

  @override
  String get buyuMaceraOkulVe => 'જાદુ, સાહસ, શાળા અને ઇમર્સિવ બ્રહ્માંડ';

  @override
  String get ornCodex32Buyuk => 'ઉદાહરણ તરીકે: કોડેક્સ 3.2 મુખ્ય અપડેટ!';

  @override
  String get yeniBolumOlusturVe => 'નવું પાર્ટીશન બનાવો અને માઉન્ટ કરો';

  @override
  String get otomatikTaslakOlusturur => 'આપમેળે ડ્રાફ્ટ્સ બનાવે છે';

  @override
  String get yorumunuzuYazin => 'તમારી ટિપ્પણી લખો...';

  @override
  String get lutfenBirHikayeSecin => 'કૃપા કરીને વાર્તા પસંદ કરો.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'પેઇડ વાર્તા તરીકે પ્રકાશિત કરો';

  @override
  String get degistir => 'બદલો';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ યુઝર્સને ભાષાઓમાં ગણવા માટે સૂચના મોકલવામાં આવી છે [પસંદ કરેલી ભાષા]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'ચલાવવા માટે કોઈ ફાઇલો મળી નથી';

  @override
  String get yoneticiPaneliniAc => 'એડમિન પેનલ ખોલો';

  @override
  String get siralama => 'વ્યવસ્થા';

  @override
  String get henuzMesajinizYok => 'તમારી પાસે હજુ સુધી કોઈ સંદેશા નથી';

  @override
  String get str10801620Onerilir => '1080×1620 ભલામણ કરેલ';

  @override
  String get okumaHizi => 'વાંચન ઝડપ';

  @override
  String get lutfenEnAzBir =>
      'કૃપા કરીને ઓછામાં ઓછી એક ભાષામાં શીર્ષક અને જાહેરાત ટેક્સ્ટ ભરો.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'રેફરલ લિંક (URL - બધી ભાષાઓ માટે સામાન્ય)';

  @override
  String get str14Gun2Hafta => '14 દિવસ (2 અઠવાડિયા)';

  @override
  String get str10Bolum => '10 એપિસોડ';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'હજી સુધી કોઈ લિંગ ડેટા નથી.';

  @override
  String get platformKurallariKullanimKosullari =>
      'પ્લેટફોર્મ નિયમો, ઉપયોગની શરતો અને ગોપનીયતા નીતિઓ.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'પરિપત્ર અવતાર જે તમારી વાર્તાઓ અને ટિપ્પણીઓમાં દેખાશે.';

  @override
  String get sehirDagilimi => '🏙️ શહેર વિતરણ';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'બધા વપરાશકર્તાઓને સૂચના મોકલે છે.';

  @override
  String get tumHayaletVerileriSiler =>
      'તમામ ભૂત ડેટા કાઢી નાખે છે અને કાઉન્ટર્સને વાસ્તવિક ડેટા સાથે સમન્વયિત કરે છે.';

  @override
  String get altin => 'સોનું';

  @override
  String get enCokBegenilen => 'સૌથી વધુ ગમ્યું';

  @override
  String get magazaUrunId => 'સ્ટોર ઉત્પાદન ID';

  @override
  String get enFazla2Secenek => 'મહત્તમ 2 વિકલ્પો';

  @override
  String get kisaBirAltNot => 'તમે સંક્ષિપ્ત ફૂટનોટ અથવા સંદર્ભ ઉમેરી શકો છો.';

  @override
  String get kapakResmiSec => 'કવર ઈમેજ પસંદ કરો';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'જાહેરાત ટેક્સ્ટ વપરાશકર્તાઓને બતાવવામાં આવશે...';

  @override
  String get buBolumuSilmekIstediginize =>
      'શું તમે ખરેખર આ વિભાગને કાઢી નાખવા માંગો છો? આ ક્રિયા પૂર્વવત્ કરી શકાતી નથી.';

  @override
  String get nasilYapilir => 'કેવી રીતે?';

  @override
  String get dileOzelBildirim => 'ભાષા વિશેષ સૂચના';

  @override
  String get fotografYuklenemediE => 'ફોટો લોડ કરવામાં નિષ્ફળ: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'નવો વિભાગ બનાવ્યો અને લિંક કર્યો: પ્લેસહોલ્ડરશીર્ષક';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'ચેનલ પર હજુ સુધી કોઈ સંદેશો મોકલવામાં આવ્યો નથી.';

  @override
  String get ozelBirArkaPlan =>
      'કસ્ટમ પૃષ્ઠભૂમિ ફોટો અપલોડ કરો અથવા રંગ ગ્રેડિએન્ટ્સને કસ્ટમાઇઝ કરો.';

  @override
  String get yeniDuyuru => 'નવી જાહેરાત';

  @override
  String get str90Gun3Ay => '90 દિવસ (3 મહિના)';

  @override
  String get duyuruSilindi => 'જાહેરાત કાઢી નાખવામાં આવી છે.';

  @override
  String get hataSnapshoterror => 'ભૂલ: snapshot.error';

  @override
  String get yorumGonderilemedi => 'ટિપ્પણી મોકલી શકાઈ નથી.';

  @override
  String get duyuruyuSil => 'જાહેરાત કાઢી નાખો';

  @override
  String get buHikayeyeIlkYorumu => 'આ વાર્તા પર ટિપ્પણી કરનાર પ્રથમ બનો!';

  @override
  String get ilkBolumuYaz => 'પ્રથમ પ્રકરણ લખો';

  @override
  String get gelismisDuzenleyici => 'અદ્યતન સંપાદક';

  @override
  String get bildirimIcerigi => 'સૂચના સામગ્રી';

  @override
  String get bolumBasligi => 'વિભાગનું શીર્ષક...';

  @override
  String get buHikayeninTelifHaklari => 'આ વાર્તાના કોપીરાઈટ મારા છે.';

  @override
  String get coinMiktari1 => 'સિક્કાની રકમ';

  @override
  String get sesEslemeleriKaydedildi => 'વૉઇસ મેચ રેકોર્ડ કરવામાં આવી છે!';

  @override
  String get str3YazarNotuAciklama => '3. લેખકની નોંધ / વર્ણન (વૈકલ્પિક)';

  @override
  String get kirpBaslangic => 'ટ્રીમ પ્રારંભ';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'તમારા કાર્યોમાંથી પૈસા કમાઓ, તમારી લેખકની સ્થિતિ વધારો અને ઇવેન્ટ્સમાં ભાગ લો.';

  @override
  String get enCokOkunan => 'સૌથી વધુ વાંચો';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ બહુભાષી પૉપ-અપ જાહેરાત સફળતાપૂર્વક પ્રકાશિત થઈ!';

  @override
  String get sesliOkumaTts => 'મોટેથી વાંચો (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (ચલણ સિમ)';

  @override
  String get onizleTest => 'પૂર્વાવલોકન (પરીક્ષણ)';

  @override
  String get ceviriHatasiE => 'અનુવાદ ભૂલ: e';

  @override
  String get hataE => 'ભૂલ: e';

  @override
  String get sesDosyasiSecilirkenHata => 'ઑડિઓ ફાઇલ પસંદ કરવામાં ભૂલ: e';

  @override
  String get konumAlinamadiE => 'સ્થાન મેળવવામાં નિષ્ફળ: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'સમારકામ ક્રમ ડેટા સાચવે છે.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ બધા વપરાશકર્તાઓને સફળતાપૂર્વક વિતરિત.';

  @override
  String get anaSayfayaDon => 'હોમ પેજ પર પાછા ફરો';

  @override
  String get yeniSohbetBaslat => 'નવી ચેટ શરૂ કરો';

  @override
  String get satis => 'વેચાણ';

  @override
  String get vazgec => 'રદ કરો';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'વાચકોનું ધ્યાન ખેંચે તેવું મુક્કી વાક્ય અથવા અવતરણ લખો.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'જાહેરાત-મુક્ત અનુભવ, વિશિષ્ટ એપિસોડ અને વધુ માટે અપગ્રેડ કરો.';

  @override
  String get koleksiyonAdi => 'સંગ્રહનું નામ...';

  @override
  String get yeniYorum => 'નવી ટિપ્પણી';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'તમારી વાર્તા વાચકો માટે દૃશ્યક્ષમ બનશે. શું તમે ચાલુ રાખવા માંગો છો?';

  @override
  String get kucult => 'ઘટાડો';

  @override
  String get sistemOnarildiResult => '✅ સિસ્ટમ સમારકામ: પરિણામ[';

  @override
  String get topluSistemMesaji => 'બલ્ક સિસ્ટમ સંદેશ';

  @override
  String get str365Gun1Yil => '365 દિવસ (1 વર્ષ)';

  @override
  String get burasiHenuzBaglanmadi => 'આ સ્થાન હજુ સુધી કનેક્ટેડ નથી!';

  @override
  String get dileOzelTopluBildirim => 'ભાષા-વિશિષ્ટ બલ્ક સૂચના';

  @override
  String get mesajIcerigi => 'સંદેશ સામગ્રી';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'એપિસોડ્સ તમે માસ્ટર વૉઇસ અભિનેતાઓ પાસેથી સાંભળી શકો છો';

  @override
  String get ayarlarYakindaEklenecek => 'સેટિંગ્સ ટૂંક સમયમાં ઉમેરવામાં આવશે';

  @override
  String get simdiYukselt => 'હમણાં જ અપગ્રેડ કરો';

  @override
  String get yorumBegenisi => 'લાઈક્સ કોમેન્ટ કરો';

  @override
  String get oynatmaHatasiE => 'પ્લેબેક ભૂલ: e';

  @override
  String get gorselAfisUrlIstege => 'છબી / બેનર URL (વૈકલ્પિક - સામાન્ય)';

  @override
  String get hemenBaslayalim => 'ચાલો હવે પ્રારંભ કરીએ!';

  @override
  String get gecersizGorselUrl => '⚠️ અમાન્ય છબી URL';

  @override
  String get ileri => 'આગળ';

  @override
  String get gumus => 'ચાંદી';

  @override
  String get yazarlar => 'લેખકો';

  @override
  String get siteyeDon => 'સાઇટ પર પાછા ફરો';

  @override
  String get destekYaniti => 'આધાર પ્રતિભાવ';

  @override
  String get kesifAkisindaAlintiPaylasin => 'શોધ ફીડમાં અવતરણ શેર કરો';

  @override
  String get str1HikayeBaglantisiIstege => '1. વાર્તાની લિંક (વૈકલ્પિક)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 સ્ટ્રીક ડે સીરીયલ • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'આપમેળે માસિક નવીકરણ';

  @override
  String get ornIncele => 'ઉદા: સમીક્ષા';

  @override
  String get yetiskinIcerik18 => 'પુખ્ત સામગ્રી (18+)';

  @override
  String get yorumunuzGonderildi => 'તમારી ટિપ્પણી મોકલવામાં આવી છે!';

  @override
  String get baskaBirHikayedenIlham => 'બીજી વાર્તાથી પ્રેરિત';

  @override
  String get baslikVeIcerikBos => 'શીર્ષક અને સામગ્રી ખાલી ન હોઈ શકે!';

  @override
  String get lutfenOnceBirDilde =>
      'કૃપા કરીને પહેલા એક ભાષામાં શીર્ષક અને સંદેશ લખો, પછી સ્વતઃ અનુવાદ કરો.';

  @override
  String get herkeseGonder => 'દરેકને મોકલો';

  @override
  String get kapakFotografi => 'કવર ફોટો';

  @override
  String get cikar => 'વ્યાજ';

  @override
  String get henuzYasVerisiBulunmuyor => 'હજુ સુધી કોઈ વય ડેટા નથી.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'શીર્ષક (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'કૃપા કરીને ક્વોટ અથવા ટીઝર ટેક્સ્ટ દાખલ કરો.';

  @override
  String get mesajiniz => 'તમારો સંદેશ...';

  @override
  String get hataOlustuE => 'ભૂલ આવી: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 સૂચનાઓ મોકલવામાં આવી રહી છે...';

  @override
  String get yalnizcaCodex => 'માત્ર કોડેક્સ';

  @override
  String get toplulugunEnCokOkudugu =>
      'સમુદાય જે વાર્તાઓ વાંચે છે અને તેના વિશે સૌથી વધુ ચર્ચા કરે છે';

  @override
  String get ortakliktanCikar => 'ભાગીદારીમાંથી બહાર નીકળો';

  @override
  String get bolumKaydedildi => 'એપિસોડ રેકોર્ડ કર્યો';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'સિસ્ટમ એડમિનિસ્ટ્રેશન, મધ્યસ્થતા, ફાઇનાન્સ અને શોકેસ સાધનોને ઍક્સેસ કરો.';

  @override
  String get alintilandi => 'અવતરણ';

  @override
  String get dahaFazlaGor => 'વધુ જુઓ';

  @override
  String get sihirbazlaBaslaGiris2 => 'વિઝાર્ડથી પ્રારંભ કરો (પરિચય + 2 અંત)';

  @override
  String get str1Gun => '1 દિવસ';

  @override
  String get gorselGonder => 'છબી મોકલો';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'ત્યાં કોઈ બાકી સબસ્ક્રિપ્શન અરજીઓ નથી.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ ઓડિયો વાર્તાઓ અને વર્ણનો';

  @override
  String get bolumSilindi => 'વિભાગ કાઢી નાખ્યો';

  @override
  String get ornHarikaHaber => 'ઉદા: મહાન સમાચાર! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'તમારી વાર્તાની વિગતો આપો અને તેને વિશ્વ સાથે શેર કરો';

  @override
  String get hikayeleriniKesfetYazVe => 'તમારી વાર્તાઓ શોધો, લખો અને શેર કરો.';

  @override
  String get hikayeyiGoruntule => 'વાર્તા જુઓ';

  @override
  String get bildirimBasligi => 'સૂચના શીર્ષક';

  @override
  String get ornYeniBolumYayinlandi =>
      'ઉદા: નવો એપિસોડ રિલીઝ થયો છે, હવે વાંચો! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'સમુદાયના નવા ચમકતા લેખકો';

  @override
  String get silinecek => 'કાઢી નાખવામાં આવશે';

  @override
  String get buPaneleErismekIcin =>
      'આ પેનલને ઍક્સેસ કરવા માટે તમારે લૉગ ઇન કરવું આવશ્યક છે.';

  @override
  String get str2AlintiTeaserMetni => '2. ક્વોટ અને ટીઝર ટેક્સ્ટ';

  @override
  String get henuzAktifOkurVerisi => 'હજી સુધી કોઈ સક્રિય રીડર ડેટા નથી.';

  @override
  String get tirnakIcineAl => '❝ તેને અવતરણમાં બંધ કરો';

  @override
  String get ornBolum4 => 'ઉદા: પ્રકરણ 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ બહુભાષી જાહેરાત અપડેટ કરવામાં આવી!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ કાઉન્ટ યુઝર અપડેટ, ગુમ થયેલ પ્રોફાઈલ રિપેર!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'ઉચ્ચ સ્કોર સાથે છુપાયેલા મોતી શોધવાની રાહ જોઈ રહ્યા છે';

  @override
  String get fiyat => 'કિંમત (\\)';

  @override
  String get kirpBitisSil => 'ટ્રિમ એન્ડ (કાઢી નાખો)';

  @override
  String get kapsamliSistemOnarimi => 'વ્યાપક સિસ્ટમ સમારકામ';

  @override
  String get romanVeyaOykuKurgusu => 'એક નવલકથા અથવા ટૂંકી વાર્તા બનાવો';

  @override
  String get str4GorselDegradeTasarimi => '4. વિઝ્યુઅલ અને ગ્રેડિયન્ટ ડિઝાઇન';

  @override
  String get henuzBolumEklenmemis => 'હજુ સુધી કોઈ પ્રકરણ ઉમેરવામાં આવ્યા નથી.';

  @override
  String get lutfenBirAlintiVeya1 => 'કૃપા કરીને અવતરણ અથવા બ્લર્બ લખો.';

  @override
  String get teaserPaylas => 'ટીઝર શેર કરો';

  @override
  String get monetizationAndResponsibilities => 'કમાણી, ખરીદી અને જવાબદારીઓ';

  @override
  String get voiceMappingsSaved => 'વૉઇસ મેચ રેકોર્ડ કરવામાં આવી છે!';

  @override
  String get storyLinkOptional => '1. વાર્તાની લિંક (વૈકલ્પિક)';

  @override
  String get quoteTeaserTextTitle => '2. ક્વોટ અને ટીઝર ટેક્સ્ટ';

  @override
  String get writeCatchySentenceOrQuote =>
      'વાચકોનું ધ્યાન ખેંચે તેવું મુક્કી વાક્ય અથવા અવતરણ લખો.';

  @override
  String get authorNoteOptional => '3. લેખકની નોંધ / વર્ણન (વૈકલ્પિક)';

  @override
  String get addShortNoteOrContext =>
      'તમે સંક્ષિપ્ત ફૂટનોટ અથવા સંદર્ભ ઉમેરી શકો છો.';

  @override
  String get imageAndGradientDesign => '4. વિઝ્યુઅલ અને ગ્રેડિયન્ટ ડિઝાઇન';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'કસ્ટમ પૃષ્ઠભૂમિ ફોટો અપલોડ કરો અથવા રંગ ગ્રેડિએન્ટ્સને કસ્ટમાઇઝ કરો.';

  @override
  String get copyrightBelongsToMe => 'આ વાર્તાના કોપીરાઈટ મારા છે.';

  @override
  String get matureContent18 => 'પુખ્ત સામગ્રી (18+)';

  @override
  String get storyContainsMatureContent => 'આ વાર્તામાં પુખ્ત સામગ્રી છે.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'વિશિષ્ટ શ્રેણી કે જે તમે ફક્ત કોડેક્સ પર વાંચી શકો છો';

  @override
  String get mostReadAndDiscussedStories =>
      'સમુદાય જે વાર્તાઓ વાંચે છે અને તેના વિશે સૌથી વધુ ચર્ચા કરે છે';

  @override
  String get top10ReadStories => 'ટોચની 10 સૌથી વધુ વાંચેલી વાર્તાઓ';

  @override
  String get audioStoriesAndNarrations => '🎙️ ઓડિયો વાર્તાઓ અને વર્ણનો';

  @override
  String get episodesNarratedByMasters =>
      'એપિસોડ્સ તમે માસ્ટર વૉઇસ અભિનેતાઓ પાસેથી સાંભળી શકો છો';

  @override
  String get magicAdventureSchoolUniverses =>
      'જાદુ, સાહસ, શાળા અને ઇમર્સિવ બ્રહ્માંડ';

  @override
  String get newShiningAuthorsOfCommunity => 'સમુદાયના નવા ચમકતા લેખકો';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'ઉચ્ચ સ્કોર સાથે છુપાયેલા મોતી શોધવાની રાહ જોઈ રહ્યા છે';

  @override
  String get manageAccountSecurityPreferences =>
      'તમારી એકાઉન્ટ સુરક્ષા અને વપરાશકર્તા પસંદગીઓ મેનેજ કરો.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'તમારા કાર્યોમાંથી પૈસા કમાઓ, તમારી લેખકની સ્થિતિ વધારો અને ઇવેન્ટ્સમાં ભાગ લો.';

  @override
  String get platformRulesTermsPrivacy =>
      'પ્લેટફોર્મ નિયમો, ઉપયોગની શરતો અને ગોપનીયતા નીતિઓ.';

  @override
  String get accessAdminToolsAndFinance =>
      'સિસ્ટમ એડમિનિસ્ટ્રેશન, મધ્યસ્થતા, ફાઇનાન્સ અને શોકેસ સાધનોને ઍક્સેસ કરો.';

  @override
  String get startNewStory => 'નવી વાર્તા શરૂ કરો';

  @override
  String get createNovelOrStoryPlot => 'એક નવલકથા અથવા ટૂંકી વાર્તા બનાવો';

  @override
  String get shareQuoteInExploreFeed => 'શોધ ફીડમાં અવતરણ શેર કરો';

  @override
  String get supportReply => 'આધાર પ્રતિભાવ';

  @override
  String get invalidImageUrlWarning => '⚠️ અમાન્ય છબી URL';

  @override
  String get incomeHeader => 'આવક';

  @override
  String get expenseHeader => 'જાય છે';

  @override
  String get salesHeader => 'વેચાણ';

  @override
  String get bulkSystemMessage => 'બલ્ક સિસ્ટમ સંદેશ';

  @override
  String get sendsNotificationToAllUsers => 'બધા વપરાશકર્તાઓને સૂચના મોકલે છે.';

  @override
  String get languageSpecificBulkNotification => 'ભાષા-વિશિષ્ટ બલ્ક સૂચના';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'તે યુઝર્સની ડિવાઈસ લેંગ્વેજ અનુસાર ઈમોજી ફ્લાવર નોટિફિકેશન મોકલે છે.';

  @override
  String get updateRankings => 'રેન્કિંગ અપડેટ કરો';

  @override
  String get repairsRecordOrderData => 'સમારકામ ક્રમ ડેટા સાચવે છે.';

  @override
  String get comprehensiveSystemRepair => 'વ્યાપક સિસ્ટમ સમારકામ';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'તમામ ભૂત ડેટા કાઢી નાખે છે અને કાઉન્ટર્સને વાસ્તવિક ડેટા સાથે સમન્વયિત કરે છે.';

  @override
  String get coverPhotoLabel => 'કવર ફોટો';

  @override
  String get coverPhotoDesc =>
      'મોટી છબી જે તમારી પ્રોફાઇલની ટોચ પર દેખાશે. ભલામણ કરેલ: 1500x500px';

  @override
  String get profilePhotoLabel => 'પ્રોફાઇલ ફોટો';

  @override
  String get profilePhotoDesc =>
      'પરિપત્ર અવતાર જે તમારી વાર્તાઓ અને ટિપ્પણીઓમાં દેખાશે.';

  @override
  String get silverTier => 'ચાંદી';

  @override
  String get goldTier => 'સોનું';

  @override
  String get payAction => 'પે';

  @override
  String get deleteStoryPermanentlyDesc =>
      'આ ક્રિયા પૂર્વવત્ કરી શકાતી નથી. તમારી વાર્તા, તેના પ્રકરણો અને પાત્રો સંપૂર્ણપણે કાઢી નાખવામાં આવ્યા છે.';

  @override
  String get sendAction => 'મોકલો';

  @override
  String get quotedLabel => 'અવતરણ';

  @override
  String get likesLabel => 'જેમ';

  @override
  String get commentLikesLabel => 'લાઈક્સ કોમેન્ટ કરો';

  @override
  String get newReplyLabel => 'નવો જવાબ';

  @override
  String get chaptersHeader => 'વિભાગો';

  @override
  String get appearanceHeader => 'જુઓ';

  @override
  String get libraryNav => 'પુસ્તકાલય';

  @override
  String get evetOkumaEkraninda => 'હા! વાંચન સ્ક્રીન પર';

  @override
  String get epikDunyalar => 'એપિક વર્લ્ડસ';

  @override
  String get kaldiginYerdenDevamEt => 'જ્યાં તમે છોડી દીધું ત્યાં ચાલુ રાખો';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'સમય એક ભ્રમ હતો; એ વહેમમાં ખોવાયેલા અમે બે આત્મા હતા.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'કિંમત સેટિંગ્સને સંપાદિત કરવા માટે, તમારે પહેલા લેખક પોર્ટલમાંથી ચૂકવેલ મૂળ કાર્ય પ્રકાશિત કરવું આવશ્યક છે.';

  @override
  String get danAlmakGerekebilirVeya =>
      'તમારે તેને મેઇનસ્ક્રીનમાંથી અથવા ફક્ત મેઇનસ્ક્રીનમાંથી મેળવવાની જરૂર પડી શકે છે';

  @override
  String get sifremiUnuttum => 'મારો પાસવર્ડ ભૂલી ગયા છો?';

  @override
  String get kalbimeDanisirim => 'હું મારા હૃદયની સલાહ લઉં છું';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'સ્ટોરી વર્લ્ડ એ એક વિશિષ્ટ વિભાગ છે જે તમને વાર્તાના બ્રહ્માંડની વિગતો આપવા દે છે. તેમાં ત્રણ ટેબ છે:\\n\\n• પાત્રો: વાર્તામાંના પાત્રોની પ્રોફાઇલ, લાક્ષણિકતાઓ અને સંબંધો.\\n• વિશ્વ અને શબ્દકોશ: વાર્તા માટે વિશિષ્ટ શરતો, સ્થાનો અને વિભાવનાઓ.\\n• સમયરેખા: વાર્તામાં ઘટનાઓનો કાલક્રમિક ક્રમ.\\n\\nવાર્તાના વિગતવાર પૃષ્ઠ પર.';

  @override
  String get tartismaCodex => 'ચર્ચા - કોડેક્સ';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount પ્રકરણ';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'લેખકત્વ બેજ ભૂલ: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'પર્ફોર્મન્સ મેટ્રિક્સ';

  @override
  String get hikayeDiliniSecin => 'વાર્તાની ભાષા પસંદ કરો';

  @override
  String get maceraVeKesif => 'સાહસ અને સંશોધન';

  @override
  String get baglanmadi => 'જોડાયેલ નથી!';

  @override
  String get islemIptalEdildi => 'વ્યવહાર રદ કરવામાં આવ્યો છે.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store સુરક્ષિત ચુકવણી';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs નોંધાયેલ વપરાશકર્તા';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'સમાપ્તિ સમય શરૂઆતથી આગળ હોવો જોઈએ!';

  @override
  String get kuslar => 'પક્ષીઓ';

  @override
  String get ispanya => 'સ્પેન';

  @override
  String get ctrOrani => 'CTR દર';

  @override
  String get premium => 'પ્રીમિયમ\\';

  @override
  String get hizliGecildi => 'તે ઝડપી હતું';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost સિક્કા વડે અનલોક કરો';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'ઉમેરાયેલ: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'પૃષ્ઠભૂમિ સંદેશ હેન્ડલર ભૂલ: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'જથ્થાબંધ ખરીદી ડિસ્કાઉન્ટ (સમગ્ર પુસ્તક)';

  @override
  String get aytugCan => 'આયુતગ કેન';

  @override
  String get empatiVeSefkat => 'સહાનુભૂતિ અને કરુણા';

  @override
  String get yetersizBakiyeVeyaBir => 'અપૂરતું ભંડોળ અથવા ભૂલ આવી છે.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'આ વિભાગ ફક્ત તમારા સબ્સ્ક્રાઇબર્સ માટે બનાવો.';

  @override
  String get codexCoinPackage => 'કોડેક્સ સિક્કા પેકેજ';

  @override
  String get muzikZatenCaliyor => 'સંગીત પહેલેથી જ ચાલી રહ્યું છે.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 પ્રોફાઇલચેકવ્રેપર ડીબગ: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'વેચાણ અહેવાલો';

  @override
  String get subscriptionpricecoins => 'સબ્સ્ક્રિપ્શનપ્રાઈસકોઈન્સ';

  @override
  String get goToProfileSettings =>
      'ટર્કિશ, અંગ્રેજી અને અન્ય સપોર્ટેડ ભાષાઓ વચ્ચે સ્વિચ કરવા માટે પ્રોફાઇલ > સેટિંગ્સ > ભાષા પર જાઓ.';

  @override
  String get hakkimizda => 'અમારા વિશે';

  @override
  String get kategori => 'શ્રેણી';

  @override
  String get guvendigimInsanlaraSorarim =>
      'હું એવા લોકોને પૂછું છું જેનો મને વિશ્વાસ છે';

  @override
  String get kalpCarpintisi => 'હૃદયના ધબકારા';

  @override
  String get sistemTemaAyarlari => 'સિસ્ટમ અને થીમ સેટિંગ્સ';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x ઝડપ';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee સિક્કા';
  }

  @override
  String get butonuylaErisebilirsiniz => 'તમે તેને બટન વડે ઍક્સેસ કરી શકો છો.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'જો તમને તમારા ઇનબોક્સમાં ઈમેલ દેખાતો નથી, તો કૃપા કરીને તમારું **સ્પામ** ફોલ્ડર તપાસો.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg પહેલા';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'યુદ્ધમાં તમે કયું શસ્ત્ર પસંદ કરશો?';

  @override
  String get insanSesiniOnPlana => 'માનવ અવાજને આગળ લાવે છે';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'તમારી પ્રથમ વાર્તા બનાવવા માટે';

  @override
  String get aylikAbonelik => 'માસિક સબ્સ્ક્રિપ્શન';

  @override
  String get gonderiniYenidenPaylasti => '] એ તમારી પોસ્ટ ફરીથી શેર કરી.';

  @override
  String get elaraYilmaz => 'એલારા યિલમાઝ';

  @override
  String populerAkisHatasiE(Object e) {
    return 'લોકપ્રિય સ્ટ્રીમ ભૂલ: $e';
  }

  @override
  String get istatistiklerPerformans => 'આંકડા અને પ્રદર્શન';

  @override
  String get butonunuKullanin => 'બટનનો ઉપયોગ કરો.';

  @override
  String get morRuya => 'જાંબલી સ્વપ્ન';

  @override
  String get ruyalarindaNeGorursun => 'તમે તમારા સપનામાં શું જુઓ છો?';

  @override
  String get liderBenYonetirim => 'નેતા - હું નેતૃત્વ કરું છું';

  @override
  String get studyoYankisi => 'સ્ટુડિયો ઇકો';

  @override
  String get yazarinMelekYatirimcisiOl => 'લેખકના એન્જલ ઇન્વેસ્ટર બનો';

  @override
  String get str45CodexCoinsCredited =>
      '45 કોડેક્સ સિક્કા દર મહિને આપમેળે તમારા ખાતામાં જમા થાય છે.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'તમે ટોચના બારમાં બેલ આયકનથી તમારી સૂચનાઓને ઍક્સેસ કરી શકો છો. તમને નવા અનુયાયીઓ, એપિસોડ પસંદ, ટિપ્પણીઓ અને મેચો જેવી ઘટનાઓની સૂચનાઓ પ્રાપ્ત થશે.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'ફોર્મેટમાંથી એક પસંદ કરીને તમારા પ્રકરણો લખવાનું શરૂ કરો. તમે એડવાન્સ રિચ ટેક્સ્ટ એડિટર વડે તમારા ટેક્સ્ટને ફોર્મેટ કરી શકો છો.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'હું બીજાને બચાવવાનો પ્રયત્ન કરું છું';

  @override
  String get hikayeninBuKisminiHenuz =>
      'તમે હજુ સુધી વાર્તાનો આ ભાગ લખ્યો નથી...';

  @override
  String get digerBelirtilmemis => 'અન્ય/અનિર્દિષ્ટ';

  @override
  String get hikayeTamamlandiMi => 'શું વાર્તા પૂર્ણ છે?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'પ્રોફાઇલ લાવવામાં ભૂલ: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'તમે પ્રોફાઇલ > સેટિંગ્સ > એકાઉન્ટ મેનેજમેન્ટમાંથી તમારું એકાઉન્ટ કાયમી ધોરણે કાઢી શકો છો. કાઢી નાખવા માટે પાસવર્ડ ચકાસણી જરૂરી છે. આ ક્રિયા બદલી ન શકાય તેવી છે અને તમારી બધી વાર્તાઓ, ટિપ્પણીઓ અને ડેટા કાયમ માટે કાઢી નાખવામાં આવશે.';

  @override
  String get abonelikBasarili => 'સબ્સ્ક્રિપ્શન સફળ!';

  @override
  String get esi => 'પત્ની';

  @override
  String get sirlar => 'રહસ્યો';

  @override
  String get enKaliteliGorunumIcin =>
      'શ્રેષ્ઠ ગુણવત્તાના દૃશ્ય માટે, અમે 1:1 ગુણોત્તર (ચોરસ) અને ઓછામાં ઓછા 1080x1080px કદ સાથેની છબી પસંદ કરવાની ભલામણ કરીએ છીએ.';

  @override
  String get rusca => '🇷🇺 રશિયન (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'સંક્ષિપ્ત વર્ણન (સારાંશ / બ્લર્બ)';

  @override
  String get kalkisaSonOnSaniye =>
      'ટેકઓફ થવામાં દસ સેકન્ડ. જ્યાં સુધી વિશ્વ નીચે થોડું વાદળી બિંદુ બની ગયું ત્યાં સુધી મેં પાછું વળીને જોયું નથી. અમે જીવતા છેલ્લા લોકો હતા.';

  @override
  String get ogle => 'બપોર';

  @override
  String get eserUcretlendirmesi => 'વર્ક પ્રાઇસીંગ';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.બાકીના દિવસો';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'ગમે ત્યાંથી કનેક્ટેડ નથી (પસંદ કરવા માટે ટેપ કરો)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'એન્જલ ઇન્વેસ્ટર્સ ઓફ ધ સ્ટોરી (બોસ વોલ)';

  @override
  String get yonetimPaneli => 'એડમિનિસ્ટ્રેશન પેનલ';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'ચકાસણી ઈમેલ ફરી મોકલવામાં આવ્યો છે. કૃપા કરીને તમારું ઇનબોક્સ તપાસો.';

  @override
  String get yeniProfilCercevenAktif => 'તમારી નવી પ્રોફાઇલ ફ્રેમ સક્રિય છે!';

  @override
  String get karanlikOrmanaDogruKossun => 'તેને ઘેરા જંગલ તરફ દોડવા દો';

  @override
  String get yasSiniri => 'ઉંમર મર્યાદા';

  @override
  String get kategori1 => 'શ્રેણી *';

  @override
  String get seftali => '🍑 પીચ';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'સફળ';

  @override
  String get ispanyolcaEs => 'સ્પેનિશ (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'બધી જાહેરાતો દૂર કરવામાં આવે છે, અવિરત વાંચનનો અનુભવ.';

  @override
  String get ortalamaOkunmaHikaye => 'સરેરાશ વાંચન / વાર્તાઓ';

  @override
  String get derinSulardaGecenBir => 'ઊંડા પાણીમાં અસ્તિત્વ માટે સંઘર્ષ.';

  @override
  String get cevrimici => ') • ઓનલાઈન';

  @override
  String get gecmistenSil => 'ઇતિહાસમાંથી કાઢી નાખો';

  @override
  String get sosyalMedyaBaglantilar => 'સોશિયલ મીડિયા અને લિંક્સ';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle લાઇવ છે! હવે વાંચવાનું શરૂ કરો.';
  }

  @override
  String get userProfileSynced => '👤 વપરાશકર્તા પ્રોફાઇલ સમન્વયિત';

  @override
  String get kapakResmi => 'કવર ઇમેજ';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - પ્રોફાઇલ - કોડેક્સ';
  }

  @override
  String get yazili => 'લખાયેલ';

  @override
  String get tartismaKonusu => 'ચર્ચાનો વિષય';

  @override
  String get googlePlayUzerinden => 'Google Play દ્વારા';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle થી સાંભળો - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount બલ્ક ડિસ્કાઉન્ટ';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'ફકરા.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'વાર્તાનું શીર્ષક';

  @override
  String get hizSpeed => 'ઝડપ';

  @override
  String get yeniMesajYaz => 'નવો સંદેશ લખો';

  @override
  String get yildizTozuGunlukleri => 'સ્ટારડસ્ટ ક્રોનિકલ્સ';

  @override
  String get affederimHerkesHataYapar => 'માફ કરશો, દરેક જણ ભૂલ કરે છે';

  @override
  String get topluBildirimGonder => 'સામૂહિક સૂચના મોકલો';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'પ્રોફાઇલ_પીક_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'રહસ્યમય ટાપુ: પ્રથમ પગલું';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'સૂચના પરવાનગી મંજૂર!';

  @override
  String get magarayaSaklan => 'ગુફામાં છુપાવો';

  @override
  String get arabic1 => 'અરબી';

  @override
  String get kitapOkurArastirmaYaparim =>
      'હું પુસ્તકો વાંચું છું અને સંશોધન કરું છું.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice સિક્કા / પ્રકરણ';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(વ્યૂ) વ્યૂ';
  }

  @override
  String get earnedcoins => 'કમાવ્યા સિક્કા';

  @override
  String get birHikayeninDetaySayfasinda => 'વાર્તાના વિગતવાર પૃષ્ઠ પર';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'હું મારા મિત્રો સાથે સમય પસાર કરું છું';

  @override
  String get geriBildirimlerIletisim => 'પ્રતિસાદ અને સંપર્ક';

  @override
  String get aylikAbonelikUcretiCodex =>
      'માસિક સબ્સ્ક્રિપ્શન ફી (કોડેક્સ સિક્કો):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'જથ્થાબંધ સૂચના કાઢી નાખવાની ભૂલ (કેટલાકને પહેલેથી કાઢી નાખવામાં આવ્યા હોઈ શકે છે): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'તમે બટન પર ક્લિક કરીને નવી વાર્તા બનાવી શકો છો. તમારી વાર્તામાં શીર્ષક, કવર છબી, શ્રેણી, ટૅગ્સ અને પાત્ર માહિતી ઉમેરો. પછી';

  @override
  String get satinAlmalarGeriYukleniyor =>
      'ખરીદીઓ પુનઃસ્થાપિત કરી રહ્યાં છીએ...';

  @override
  String get bolumlerHalinde => 'વિભાગોમાં';

  @override
  String get okumaEkranininAltKismindaki =>
      'તમે રીડિંગ સ્ક્રીનના તળિયે કોમેન્ટ આઇકોન પર ક્લિક કરીને એપિસોડ પર ટિપ્પણી કરી શકો છો. તમે ટેક્સ્ટમાં એક ફકરો પણ પસંદ કરી શકો છો અને સીધા તે વિભાગમાં ઇનલાઇન ટિપ્પણી મૂકી શકો છો.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ વપરાશકર્તા પ્રોફાઇલ સમન્વયિત કરવામાં ભૂલ: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'સાયલન્ટ સિંક આંકડા ભૂલ: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'સાપ્તાહિક લીડરબોર્ડ';

  @override
  String get toplamBegeni => 'કુલ પસંદ';

  @override
  String get okuyucuSeviyeGruplariRpg => 'રીડર લેવલ ગ્રુપ્સ (RPG)';

  @override
  String get ingilizceEn => 'અંગ્રેજી (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'એક એવી શોધ સાથે જેણે દુનિયા બદલી નાખી';

  @override
  String get mutluDonus => 'હેપી રીટર્ન';

  @override
  String get terkSayisi => 'ડ્રોપઆઉટ્સની સંખ્યા';

  @override
  String get karanlikSular => 'ડાર્ક વોટર્સ';

  @override
  String get studyoMikseri => 'સ્ટુડિયો મિક્સર';

  @override
  String get golgeSehir => 'શેડો સિટી';

  @override
  String get hikayeBasariylaYayinlandi => 'વાર્તા સફળતાપૂર્વક પ્રકાશિત થઈ!';

  @override
  String get zirveOdakClimax => 'સમિટ ફોકસ (ક્લાઈમેક્સ)';

  @override
  String get okumayaHazirMisin => 'શું તમે વાંચવા માટે તૈયાર છો?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'સહ-લેખકો ઉમેરો કે જેની સાથે તમે તમારી વાર્તા લખી અથવા સંપાદિત કરી શકો.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'વપરાશકર્તાનામ ફેરફારો પ્રતિબંધિત છે. $days પછી તમે નવું નામ પસંદ કરી શકો છો.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'હું બન્યો]! તમે કયું પાત્ર છો? #કોડેક્સ';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'જ્યારે હું બ્રહ્માંડની છેલ્લી ધાર પર ઉભો હતો, ત્યારે પાછળ જોવા માટે કંઈ બાકી નહોતું.';

  @override
  String get kitaplar => 'પુસ્તકો';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 વપરાશકર્તા પ્રોફાઇલ કેશ્ડ: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'કોડેક્સ સિક્કો એ એપ્લિકેશનમાં વર્ચ્યુઅલ ચલણ છે. તમે નીચેની રીતે કમાણી કરી શકો છો:\\n\\n• દૈનિક લોગિન\\n• વાર્તાઓ વાંચવી\\n• ટિપ્પણી કરવી\\n• સિદ્ધિ બેજેસ કમાવવા\\n• લીડરબોર્ડ પર ઉચ્ચ રેન્કિંગ\\n\\nસિક્કા સ્ટોર પણ\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'તમે આયકન પર ક્લિક કરીને લેખકને સિક્કાની ટીપ મોકલી શકો છો. લેખકને ટેકો આપવાની આ એક સરસ રીત છે.';

  @override
  String get tumVerileriToplarim => 'હું તમામ ડેટા એકત્રિત કરું છું';

  @override
  String get matchBenzerOkumaZevklerine =>
      'મેચ એ એક સામાજિક સુવિધા છે જે તમને સમાન વાંચન રુચિ ધરાવતા અન્ય વાચકો સાથે મેચ કરવા દે છે. તમે ટિન્ડર જેવા સ્વાઇપ ઇન્ટરફેસ સાથે અન્ય વપરાશકર્તાઓને લાઇક અથવા પાસ કરી શકો છો. જો મ્યુચ્યુઅલ લાઈક હોય, તો તમને મેચ કરવામાં આવશે અને તમે સીધી ચેટ શરૂ કરી શકો છો. તમે ફિલ્ટર સેટિંગ્સ સાથે તમારી પસંદગીની શૈલી અને ભાષા માપદંડનો ઉલ્લેખ કરી શકો છો.';

  @override
  String get populer => 'લોકપ્રિય';

  @override
  String get dunya => 'વિશ્વ';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'તમે હજી સુધી રીડર નિર્ણય ઉમેર્યો નથી.\\nતમે વધુમાં વધુ 2 અલગ અલગ રીતે ઉમેરી શકો છો.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer બનાવી શકાયું નથી: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'સબ્સ્ક્રિપ્શન Google Play દ્વારા સંચાલિત થાય છે. સમાપ્તિ તારીખના ઓછામાં ઓછા 24 કલાક પહેલાં રદ કરવામાં ન આવે તો તે આપમેળે રિન્યૂ થશે.';

  @override
  String get buyu => 'જાદુ';

  @override
  String get yuksekOnemliBildirimler => 'ઉચ્ચ મહત્વપૂર્ણ સૂચનાઓ';

  @override
  String get isimsiz => 'શીર્ષક વિનાનું';

  @override
  String get belcika => 'બેલ્જિયમ';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'કિંમત સફળતાપૂર્વક અપડેટ થઈ! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und click Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'ગ્રેડિયન્ટ કલર પસંદ કરો';

  @override
  String get yazardanOzel => '📖 લેખક તરફથી વિશેષ';

  @override
  String get ozelLinkUrlHttps => 'કસ્ટમ લિંક URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ સિસ્ટમ સમારકામ: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'હું તાત્કાલિક પગલાં લઈશ';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'વાર્તા શોધ ભૂલ: $e';
  }

  @override
  String get bildirim => 'સૂચના';

  @override
  String get hayattaEnOnemliDegerin =>
      'જીવનમાં તમારું સૌથી મહત્વનું મૂલ્ય શું છે?';

  @override
  String get buBolumSadeceYazarin =>
      'આ વિભાગ ફક્ત લેખકના સબ્સ્ક્રાઇબર્સ માટે વિશિષ્ટ છે. તમારે તેને વાંચવા માટે લેખકને સબ્સ્ક્રાઇબ કરવું આવશ્યક છે.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] એ ટિપ્પણીનો જવાબ આપ્યો: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'લેખકને સિક્કાની ટીપ મોકલવા માટે વાંચન સ્ક્રીનમાં આયકન. તે\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ઈમેલ હજુ સુધી ચકાસાયેલ નથી. કૃપા કરીને તમારા ઇનબોક્સમાંની લિંક પર ક્લિક કરો.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'તમે અવરોધિત કરેલા વપરાશકર્તાઓની સૂચિ બનાવો અને તેનું સંચાલન કરો.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'હું તેની પાસેથી મારી નજર હટાવી શક્યો નહીં. વરસાદમાં અમે બે જ હતા અને જાણે સમય થંભી ગયો હતો.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'પોડકાસ્ટ સ્ટુડિયો એક વ્યાવસાયિક સાધન છે જે તમને તમારી વાર્તાને ઑડિઓ સાથે રેકોર્ડ કરવાની મંજૂરી આપે છે. તમે ઓડિયો રેકોર્ડ કરી શકો છો, તેને થોભાવી શકો છો, માર્કર્સ ઉમેરી શકો છો, ઝડપને સમાયોજિત કરી શકો છો અને તમારા રેકોર્ડિંગમાં ફેરફાર કરી શકો છો. રેકોર્ડ કરેલા અવાજો તમારી વાર્તાના ભાગોમાં વૉઇસ વર્ણન તરીકે ઉમેરી શકાય છે.';

  @override
  String get sifirlamaMailiGonderilemedi => 'રીસેટ ઇમેઇલ મોકલવામાં નિષ્ફળ:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'ભૂલ: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'થઈ ગયું!';

  @override
  String get instagramKullaniciAdi => 'Instagram વપરાશકર્તા નામ';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar ઈ-મેલ પણ verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'પૃષ્ઠભૂમિમાં સંદેશ પ્રાપ્ત થયો: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'ચેટ બનાવટ ભૂલ: કોઈ વપરાશકર્તા ડેટા મળ્યો નથી';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- જન્મતારીખ=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'માત્ર ઓડિયો પ્લગઇન મળ્યું નથી: $e';
  }

  @override
  String get profildekiKanalAdi => 'પ્રોફાઇલમાં ચેનલનું નામ';

  @override
  String get yonet => 'વ્યવસ્થા કરો';

  @override
  String get yazarAdiVeyaKullanici =>
      'લેખકનું નામ અથવા વપરાશકર્તા નામ દાખલ કરો';

  @override
  String get hikayeAyarlariMetaVerileri => 'સ્ટોરી સેટિંગ્સ અને મેટાડેટા';

  @override
  String get toplulukGundemi => 'સમુદાય કાર્યસૂચિ';

  @override
  String get userProfileSynced1 => '✅ વપરાશકર્તા પ્રોફાઇલ સમન્વયિત';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'દલીલ શોધ ભૂલ: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'જો તમારી વાર્તા પૂર્ણ છે, તો આ વિકલ્પ ચાલુ કરો.';

  @override
  String countKullanici(int count, String pct) {
    return '$count વપરાશકર્તાઓ (%$count)';
  }

  @override
  String get caylak => 'રુકી';

  @override
  String get baslangicSecildiIlerletip => 'પસંદ કરવાનું શરૂ કરો. અગાઉથી';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'એકવાર તમે કન્ફર્મ કરી લો, પછી ઉલ્લેખિત રકમ તમારા વૉલેટમાંથી કાપવામાં આવશે. તમારો આધાર લેખક સુધી સીધો પહોંચે છે!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'સંગીત સેવા અનુપલબ્ધ - છોડ્યું.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'ઇનપુટ ફાઇલ મળી નથી: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'તમારી પાસે પહેલેથી જ એક ચેનલ છે. તમે માત્ર એક ચેનલ બનાવી શકો છો.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ સૌથી વધુ સક્રિય વપરાશકર્તાઓ અને વાંચવાનો સમય';

  @override
  String get toplamBolum => 'કુલ વિભાગ';

  @override
  String get emailAdresineBirDogrulama =>
      'અમે ઇમેઇલ પર ચકાસણી લિંક મોકલી છે. કૃપા કરીને તમારું ઇનબોક્સ (અને સ્પામ) તપાસો અને લિંક પર ક્લિક કરો.';

  @override
  String get isiHaritasi => 'હીટમેપ';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'ઇન્ટરેક્ટિવ વાર્તાઓમાં, વાચકો તેઓ જે પસંદગી કરે છે તેની સાથે વાર્તાનો માર્ગ નક્કી કરે છે.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'લેખકો તેમના લૉક કરેલ વિભાગોમાંથી સિક્કાની કેટલીક આવકને વાસ્તવિક નાણાંમાં રૂપાંતરિત કરી શકે છે. તમે તમારી કુલ કમાણી, કર કપાત અને ચોખ્ખી કમાણી તમારા વૉલેટ સ્ક્રીન પર જોઈ શકો છો. જ્યારે તમે ન્યૂનતમ રકમ પર પહોંચો ત્યારે તમે ઉપાડની વિનંતી બનાવી શકો છો.';

  @override
  String get favoriRepligimOldu => 'તે મારી પ્રિય લાઇન બની ગઈ';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'જાહેરાત ટેક્સ્ટ ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice સિક્કા';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'હજારો મૂળ વાર્તાઓ વાંચો, તમારી પોતાની દુનિયા લખો અને વાચકોના વિશાળ સમુદાય સાથે વાર્તાલાપ કરો.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inમિનિટ પહેલા';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'ભૂલ વપરાશકર્તા પ્રોફાઇલ: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'જ્યારે તમે કોઈ જોખમનો સામનો કરો છો ત્યારે તમારી પ્રથમ પ્રતિક્રિયા શું છે?';

  @override
  String get maincharacters => 'મુખ્ય પાત્રો';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ શહેર અને દેશનું વિતરણ';

  @override
  String get deniseFrancais => 'ડેનિસ (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'આંકડા, વેચાણ, ઉપાડની વિનંતીઓ, લેખકની પુષ્ટિ, સ્ટોરફ્રન્ટ અને સિસ્ટમ સેટિંગ્સ સહિત તમામ વહીવટી સાધનોને ઍક્સેસ કરો.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'શબ્દો - મુત્સદ્દીગીરી એ શ્રેષ્ઠ શસ્ત્ર છે';

  @override
  String get barisGetirenBirLider => 'એક નેતા તરીકે જે શાંતિ લાવે છે';

  @override
  String get abonelikBasvurulari => 'સબ્સ્ક્રિપ્શન એપ્લિકેશન્સ';

  @override
  String get icerikBos => 'સામગ્રી ખાલી છે...';

  @override
  String get silver => 'સિલ્વર';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'વપરાશકર્તા_પ્રોફાઈલ_$userId';
  }

  @override
  String get finansalGelirPipeline => 'નાણાકીય આવક પાઇપલાઇન';

  @override
  String get emojiEkleHizliDokun => 'ઇમોજી ઉમેરો (ક્વિક ટેપ):';

  @override
  String get ortalamaBegeniHikaye => 'સરેરાશ પસંદ / વાર્તાઓ';

  @override
  String get murdum => '🌙 આલુ';

  @override
  String get epostamiDogruladim => 'મેં મારા ઈમેલની ચકાસણી કરી';

  @override
  String get buEserUcretsizdirGelir =>
      'આ કામ મફત છે. આવકના આંકડા જોવા માટે, તમારે સેટિંગ્સ પેનલમાંથી ઉત્પાદન પ્રીમિયમ / ચૂકવણી કરવી આવશ્યક છે.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price સિક્કાઓ માટે તમામ પ્રકરણો અનલૉક કરીએ? (20% ડિસ્કાઉન્ટ!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen માં વપરાશકર્તા કાઉન્ટર લાવવામાં નિષ્ફળ: $e';
  }

  @override
  String get inceleniyor => 'સમીક્ષા હેઠળ';

  @override
  String get premiumUyeliginizAktif => 'તમારી પ્રીમિયમ સભ્યપદ સક્રિય છે!';

  @override
  String get enPopuler => 'સૌથી વધુ લોકપ્રિય';

  @override
  String get ispremium => 'પ્રીમિયમ છે';

  @override
  String get bizeUlasin => 'અમારો સંપર્ક કરો';

  @override
  String get sesiTakipEt => 'અવાજને અનુસરો';

  @override
  String get startingCharacterSession => '🤖 અક્ષર સત્રની શરૂઆત...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'પ્રોફાઇલ લોડ કરવામાં ભૂલ: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'તમે ઇન-એપ મેસેજિંગ દ્વારા અન્ય વપરાશકર્તાઓ સાથે એક પછી એક ચેટ કરી શકો છો. તમે સામુદાયિક ચેનલોમાં જોડાઈને ગ્રૂપ ચેટમાં પણ ભાગ લઈ શકો છો. ચેનલો ચોક્કસ વિષયોની આસપાસ ગોઠવવામાં આવે છે.';

  @override
  String get yeniKesifler => '✨ નવી શોધો';

  @override
  String get okumaAlaniGenisligi => 'વાંચન ક્ષેત્રની પહોળાઈ';

  @override
  String kesfetHatasiE(Object e) {
    return 'ભૂલ શોધો: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'લીડરબોર્ડ લેખકોને વિવિધ મેટ્રિક્સ અનુસાર રેન્ક આપે છે:\\n\\n• શબ્દોની સંખ્યા\\n• કાર્યોની સંખ્યા\\n• વાંચનની સંખ્યા\\n• પ્રકરણોની સંખ્યા\\n• સમીક્ષા સ્કોર\\n• ટિપ્પણીઓની સંખ્યા\\n• અનુયાયીઓની સંખ્યા\\n\\nતમે વિવિધ મેટ્રિક્સ પસંદ કરીને ફિલ્ટર કરી શકો છો. ટોચના 3 વપરાશકર્તાઓ ખાસ પોડિયમ પર દર્શાવવામાં આવ્યા છે.';

  @override
  String get bolumBasinaUcret => 'એપિસોડ દીઠ કિંમત';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.દિવસ પહેલા';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) કોડેક્સ સિક્કા સાથે સમર્થક બનો';
  }

  @override
  String get codexTarziYorumlar => 'કોડેક્સ શૈલી ટિપ્પણીઓ';

  @override
  String get uyariDallananHikayelerYazmak =>
      'ચેતવણી: બ્રાન્ચિંગ વાર્તાઓ લખવા માટે ગંભીર ધ્યાન અને આયોજન જરૂરી છે. તે ખૂબ જ મુશ્કેલ પ્રજાતિ છે. માત્ર અનુભવી લેખકો માટે ભલામણ કરેલ.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'તમે રીડિંગ સ્ક્રીન પર ટૂલબારમાં સ્પીકર આઇકોન પર ક્લિક કરીને વાંચન મોટેથી મોડ ચાલુ કરી શકો છો. એપ્લિકેશન તમને વિભાગને મોટેથી વાંચે છે. તમે વાંચનની ઝડપ અને વોલ્યુમને સમાયોજિત કરી શકો છો. તમારી પ્રગતિ આપોઆપ સાચવવામાં આવે છે.';

  @override
  String get kategoriOlustur => 'શ્રેણી બનાવો';

  @override
  String get premiumexpirydate => 'પ્રીમિયમ સમાપ્તિ તારીખ';

  @override
  String get premiumSubscriptionProductNot =>
      'પ્રીમિયમ સબ્સ્ક્રિપ્શન ઉત્પાદન મળ્યું નથી';

  @override
  String get buOzellikSuAn => 'આ સુવિધા હાલમાં એડમિનિસ્ટ્રેટર દ્વારા અક્ષમ છે.';

  @override
  String get premiumBenefits => 'પ્રીમિયમ લાભો';

  @override
  String get katiliSimdiAnladim => 'હું હવે હત્યારાને સમજું છું';

  @override
  String get gemiSeniFarkEtti =>
      'વહાણ તમને નોંધ્યું! તમે તમારા પરિવાર અને ઘર સાથે સુરક્ષિત રીતે ફરી જોડાયા છો.';

  @override
  String get onceki => 'ગત';

  @override
  String get satirAraligi => 'રેખા અંતર';

  @override
  String get str0Bolum => ']?? 0 વિભાગ';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'તમે બટન પર ક્લિક કરીને તમારું વપરાશકર્તા નામ, જીવનચરિત્ર, પ્રોફાઇલ અને કવર ફોટો અપડેટ કરી શકો છો.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'પ્રારંભિક ભૂલ: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'ખરીદીઓ પુનઃસ્થાપિત કરી શકાઈ નથી: $e';
  }

  @override
  String get guncellendi => 'અપડેટ કરેલ';

  @override
  String get ozetBlurb => 'સારાંશ / બ્લર્બ';

  @override
  String get henuzAktifVeyaKayitli =>
      'હજી સુધી કોઈ સક્રિય અથવા નોંધાયેલ જાહેરાત નથી';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'કોડેક્સ AI તમને વાર્તાના પાત્રો સાથે AI-સંચાલિત ચેટ કરવાની મંજૂરી આપે છે. AI મોડલ તમારા ઉપકરણ (Codex AI 2B) પર સીધું કામ કરે છે, તેને ઇન્ટરનેટની જરૂર નથી અને તમારો ડેટા તમારા ઉપકરણને છોડતો નથી. તમે સ્ટોરી ડિટેલ પેજ પરથી કેરેક્ટર ચેટ એક્સેસ કરી શકો છો.';

  @override
  String get gencKizEdebiyati => 'યંગ ગર્લ્સ લિટરેચર';

  @override
  String get coinbalance => 'સિક્કાનું સંતુલન';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'ઑડિઓ વિભાગ: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'બધા જુઓ >';

  @override
  String get bilgiler => 'માહિતી';

  @override
  String get aksam => 'સાંજ';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'પાસવર્ડ રીસેટ લિંક મેળવવા માટે તમારું ઇમેઇલ સરનામું દાખલ કરો.';

  @override
  String bolumlerChapterslength(int count) {
    return 'પ્રકરણો ($count.length)';
  }

  @override
  String get bilinmiyor => 'અજ્ઞાત';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'તમારા વાચકો, ક્રિયાપ્રતિક્રિયાઓ અને તમારી વાર્તાના વૃદ્ધિ ચાર્ટની તપાસ કરો.';

  @override
  String get kaydirarakHikayeKesfet => 'સ્વાઇપ કરીને વાર્તાઓ શોધો';

  @override
  String get dil => 'ભાષા *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'ઑડિઓ સેટઅપ ભૂલ: $e';
  }

  @override
  String get estetikOkumaTemalari => 'સૌંદર્યલક્ષી વાંચન થીમ્સ';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] એ તેની પોસ્ટ પર ટિપ્પણી કરી: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'સાહિત્ય અને કલ્પનાની ડિજિટલ દુનિયા';

  @override
  String get vitrinIcerik => 'શોકેસ અને સામગ્રી';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'ઓડિયો એપિસોડ: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'મેનેજમેન્ટ મેનુ';

  @override
  String get ozelKoleksiyonlar => 'ખાસ સંગ્રહો';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'ટેગ લખો અને એન્ટર કરો';

  @override
  String badgeResetHatasiE(Object e) {
    return 'બેજ રીસેટ ભૂલ: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - નવું પ્રકરણ!';
  }

  @override
  String get characterThoughts => 'પાત્ર વિચારો';

  @override
  String get userprofilepic => 'વપરાશકર્તા પ્રોફાઇલ પીક';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. પ્રકરણ';
  }

  @override
  String hataOlustu(String error) {
    return 'એક ભૂલ આવી: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName ચર્ચા - કોડેક્સ';
  }

  @override
  String get fiyatUsd => 'કિંમત (\$ USD)';

  @override
  String get gunBatimi => 'સૂર્યાસ્ત';

  @override
  String get netKazanc => 'ચોખ્ખી કમાણી';

  @override
  String get onceAnalizEderim => 'હું પ્રથમ વિશ્લેષણ કરું છું';

  @override
  String get kapiCalma => 'ડોર નોકીંગ';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'જ્યારે બધા દરવાજા બંધ થઈ ગયા, ત્યારે બારીઓમાંથી તારાઓ ચમકવા લાગ્યા.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'ઉંમર 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'તમારા બેલેન્સને ટ્રૅક કરો અને તમારી ચુકવણી વિનંતીઓનું સંચાલન કરો.';

  @override
  String get kapagiDegistir => 'કવર બદલો';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple લૉગિન ભૂલ: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'સંપૂર્ણ પ્રોફાઇલ સાચવવામાં ભૂલ: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ડાયગ્નોસ્ટિક] પ્રોફાઇલચેકવેપર -> રિટર્નિંગ ઑથસ્ક્રીન';

  @override
  String get abonelereOzelAvantajlar => 'સબ્સ્ક્રાઇબર્સ માટે વિશેષ લાભો:';

  @override
  String get cinsiyetDagilimi => 'GENDER ડિસ્ટ્રીબ્યુશન';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 સ્પેશિયલ બોસ બેજ જે કોમેન્ટ અને પ્રોફાઇલમાં ચમકે છે';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'પ્લેયર ડિસ્પોઝ ભૂલ: $e';
  }

  @override
  String get youCanCreateReading =>
      'તમે તમારી પ્રોફાઇલ અથવા અન્વેષણ વિભાગમાંથી વાંચન સૂચિ બનાવી શકો છો. અન્ય વપરાશકર્તાઓ સાથે શેર કરવા માટે થીમ આધારિત સંગ્રહો બનાવો (દા.ત.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'સંપાદક લોડ કરવામાં ભૂલ: $e';
  }

  @override
  String get yazarStudyosu => 'લેખક સ્ટુડિયો';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'તમારા ડેટાની પ્રક્રિયા કેવી રીતે થાય છે તે વિશે જાણો.';

  @override
  String get yoneticiPaneliCodex => 'એડમિન પેનલ - કોડેક્સ';

  @override
  String get aliciBulunamadi => 'ખરીદનાર મળ્યો નથી';

  @override
  String get buHikayeyiVeDiger =>
      'આ વાર્તા અને અન્ય પ્રકરણો વાંચવા માટે, કૃપા કરીને તમારા કોડેક્સ એકાઉન્ટમાં લોગ ઇન કરો.';

  @override
  String get hikayeSayfasindaki => '👑 વાર્તા પૃષ્ઠ પર';

  @override
  String get epostaniziDogrulayin => 'તમારું ઈમેલ ચકાસો';

  @override
  String get yanitAlinamadi => 'કોઈ જવાબ મળ્યો નથી.';

  @override
  String paylasimHatasiE(Object e) {
    return 'શેરિંગ ભૂલ: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'સબ્સ્ક્રિપ્શન સેટિંગ્સ મેનેજ કરો';

  @override
  String bolumI1(Object i) {
    return 'વિભાગ $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'ચેટ એન્જિન શરૂ થવામાં નિષ્ફળ થયું. કૃપા કરીને એપ્લિકેશનને બંધ કરીને અને ખોલીને ફરી પ્રયાસ કરો.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper ડીબગ: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'કોડેક્સ પ્રીમિયમ માસિક સબ્સ્ક્રિપ્શન સાથે નીચેના લાભો પ્રદાન કરે છે:\\n\\n• જાહેરાત-મુક્ત અનુભવ\\n• દર મહિને 45 કોડેક્સ સિક્કા\\n• તમારી પ્રોફાઇલ અને ટિપ્પણીઓ પર વિશેષ પ્રીમિયમ બેજ\\n\\nસબ્સ્ક્રિપ્શનનું સંચાલન Google Play દ્વારા કરવામાં આવે છે.';

  @override
  String get emailDeVerificacoReenviado =>
      'ઈ-મેલની ચકાસણી કરો. વેરિફિક sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'અપર્યાપ્ત કોડેક્સ સિક્કો બેલેન્સ.';

  @override
  String get bolumdekiDigerOkurlar => 'વિભાગમાં અન્ય વાચકો';

  @override
  String get kategorisiz => 'અનવર્ગીકૃત';

  @override
  String get yasGruplari => 'વય જૂથો';

  @override
  String get monthlySubscriptionFeeCodex =>
      'માસિક સબ્સ્ક્રિપ્શન ફી (કોડેક્સ સિક્કો):';

  @override
  String get isaret => 'ચિહ્ન';

  @override
  String get parazitFiltresi => 'અવાજ ફિલ્ટર';

  @override
  String paragrafIndex1(int index) {
    return 'ફકરો #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 સંતુલિત પ્રવાહ';

  @override
  String get okumaEkranindaBirMetin =>
      'રીડિંગ સ્ક્રીન પર, ટેક્સ્ટનો ટુકડો લાંબો સમય દબાવીને પસંદ કરો, પછી';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'તમે વાર્તા વિગતો પૃષ્ઠ પર ડાઉનલોડ બટનને ક્લિક કરીને વાર્તાને તમારા ઉપકરણ પર સાચવી શકો છો. ડાઉનલોડ કરેલી વાર્તાઓ ઇન્ટરનેટ કનેક્શન વિના વાંચી શકાય છે. તમે લાઇબ્રેરી > ડાઉનલોડ્સ ટૅબમાંથી ડાઉનલોડ કરેલી બધી વાર્તાઓને ઍક્સેસ કરી શકો છો.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'સ્ટ્રીમ ભૂલને અનુસરો: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'હું પરિસ્થિતિનું વિશ્લેષણ કરું છું અને શા માટે તે સમજવાનો પ્રયત્ન કરું છું';

  @override
  String get ilkYorumuSenYaz => 'ટિપ્પણી કરનાર પ્રથમ બનો! ✨';

  @override
  String get erisimi => 'ઍક્સેસ';

  @override
  String get codexcoins => 'કોડેક્સકોઇન્સ';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'પ્રમાણીકરણ સ્થિતિ તપાસ ભૂલ: $e';
  }

  @override
  String get eBasin => 'દબાવો.';

  @override
  String get kaydetVeUygula => 'સાચવો અને અરજી કરો';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount ટિપ્પણી';
  }

  @override
  String get biyografiHakkimda => 'જીવનચરિત્ર / મારા વિશે';

  @override
  String get kararlilikVeGuc => 'નિશ્ચય અને શક્તિ';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'પ્રારંભિક તબક્કે વાર્તાને સમર્થન આપો અને વિશેષ વિશેષાધિકારો મેળવો!';

  @override
  String get characteranalysis => 'પાત્ર વિશ્લેષણ';

  @override
  String get edebiEstetikYaziTipleri => 'સાહિત્યિક અને સૌંદર્યલક્ષી ફોન્ટ્સ';

  @override
  String paragraphsidxviews(Object idx) {
    return 'ફકરા.$idx.વ્યુ';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) મિનિટ / વપરાશકર્તા';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 સ્પેનિશ (Español)';

  @override
  String get pasif => 'નિષ્ક્રિય';

  @override
  String get studyodanCik => 'સ્ટુડિયો છોડીએ?';

  @override
  String get hedefKitleyiSecin => 'લક્ષ્ય પ્રેક્ષકો પસંદ કરો';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'હું સામનો કરું છું, હું સીધી વાત કરું છું';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory. લંબાઈ પરિણામ)';
  }

  @override
  String get takipEdiliyor => 'અનુસરવામાં આવી રહ્યું છે';

  @override
  String get premiumAvantajlari => 'પ્રીમિયમ લાભો';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'અમે ચિહ્નિત કરેલ સ્થાનોને સ્પર્શ કરીને તમે તરત જ લખવાનું શરૂ કરી શકો છો!';

  @override
  String get isminiSuAnGeri => 'તમે હમણાં તમારું નામ પાછું મેળવી શકો છો.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(પસંદ) પસંદ';
  }

  @override
  String get henuzYeniBirAktivite => 'હજુ સુધી કોઈ નવી પ્રવૃત્તિઓ નથી.';

  @override
  String get str3544Yas => '35 - 44 વર્ષ';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'તમારા પ્રકરણો નિયમિતપણે પ્રકાશિત કરવા અને તમારા વાચકોની ટિપ્પણીઓને પ્રતિસાદ આપવાથી તમારી વાર્તાનો શોધ દર 60% વધે છે.';

  @override
  String get gecersizDugum => 'અમાન્ય નોડ!';

  @override
  String get okuyucuSayfasi => 'રીડર પેજ';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ કેશ સાફ કરો બધી ભૂલ: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'કેટેગરીનું નામ બદલો';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'ચકાસણી ઇમેઇલ ફરીથી મોકલો';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'સિક્કા સ્ટોર પર નિર્દેશિત કરવામાં આવશે.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'એડમિન પેનલ ફક્ત સિસ્ટમ એડમિનિસ્ટ્રેટર્સ માટે જ ઉપલબ્ધ છે. તમને આ પૃષ્ઠને ઍક્સેસ કરવાની પરવાનગી નથી.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'વપરાશકર્તા પોસ્ટ્સ લાવવામાં ભૂલ: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 વર્ષ પહેલાં';
  }

  @override
  String get paragraphindex => 'ફકરો ઈન્ડેક્સ';

  @override
  String get yeniPaketEkle => 'નવું પેકેજ ઉમેરો';

  @override
  String get coin => 'સિક્કો';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'રીલ્સ ફોર્મેટમાં વાર્તાઓના સૌથી આકર્ષક અવતરણો અને ઑડિઓ ટ્રેલર જુઓ અને સાંભળો.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName એ એક નવી વાર્તા પ્રકાશિત કરી: $authorName';
  }

  @override
  String get buycoins => 'સિક્કા ખરીદો';

  @override
  String get henriFrancais => 'હેનરી (ફ્રાંસી)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'સિસ્ટમ મેનેજમેન્ટ અને કંટ્રોલ સ્ટેશન';

  @override
  String get hikayeBulunamadi => 'કોઈ વાર્તા મળી નથી.';

  @override
  String get italyancaIt => 'ઇટાલિયન (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'આવક ટીપ: તમારો રૂપાંતર દર $conversionRate.toStringAsFixed(1)% છે! ચોખ્ખી આવકમાં લગભગ 60% વધારો કરવા માટે 5 થી 8 સિક્કામાં પ્રકરણના ભાવને સમાયોજિત કરવાનું વિચારો.';
  }

  @override
  String get karakterAdiYazipEnter => 'અક્ષરનું નામ લખો અને એન્ટર કરો';

  @override
  String get arapca => '🇸🇦 અરબી (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'શું તમે બધા પ્રકરણોને $price સિક્કા વડે અનલોક કરવા માંગો છો? (20% છૂટ!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'લેખન સ્ટુડિયો - કોડેક્સ';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'પાસવર્ડ બનાવી શકાયો નથી: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice સિક્કો / પ્રકરણ';
  }

  @override
  String get bildirimlerCodex => 'સૂચનાઓ - કોડેક્સ';

  @override
  String get okumaModuTercihi => 'વાંચન મોડની પસંદગી';

  @override
  String get ilkBolumeTiklaVe =>
      'પ્રથમ પ્રકરણ પર ક્લિક કરો અને તમારી વાર્તા કહેવાનું શરૂ કરો.';

  @override
  String get istatistik => 'આંકડા';

  @override
  String get suresiDoldu => 'સમાપ્ત';

  @override
  String get epostaGonder => 'ઈમેલ મોકલો';

  @override
  String get newProfileFrameUnlocked => 'નવી પ્રોફાઇલ ફ્રેમ અનલૉક!';

  @override
  String get coinMagazasiCodex => 'સિક્કાની દુકાન - કોડેક્સ';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return 'સંગ્રહમાં $selectedCollections.લંબાઈ ઉમેરી';
  }

  @override
  String get sistemDuyurusu => 'સિસ્ટમની જાહેરાત';

  @override
  String get hikayeOzeti => 'વાર્તા સારાંશ';

  @override
  String get spirituel => 'આધ્યાત્મિક';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 કોડેક્સ સિક્કા તમારા ખાતામાં દર મહિને આપમેળે ઉમેરવામાં આવે છે.';

  @override
  String get henuzCody => 'કોડી હજી';

  @override
  String get sagUstMenudekiCekmece => 'ઉપરના જમણા મેનુમાં ડ્રોઅર મેનૂમાંથી';

  @override
  String get oGeceSokakLambalari =>
      'તે રાત્રે સ્ટ્રીટ લાઇટ ક્યારેય ન હતી. પરંતુ અંધકાર પહેલા કરતા વધુ તીવ્ર હતો. મને ખબર ન હતી કે મારી રાહ શું છે...';

  @override
  String get ingilizceEnglish => '🇬🇧 અંગ્રેજી';

  @override
  String get goToProfileSettings1 =>
      'તમારું એકાઉન્ટ કાયમી ધોરણે કાઢી નાખવા માટે પ્રોફાઇલ > સેટિંગ્સ > એકાઉન્ટ મેનેજમેન્ટ પર જાઓ. પાસવર્ડ ચકાસણી જરૂરી છે. આ ક્રિયા પૂર્વવત્ કરી શકાતી નથી અને તે તમારી બધી વાર્તાઓ, ટિપ્પણીઓ અને ડેટાને કાયમ માટે દૂર કરશે.';

  @override
  String get birDildeYazinTek =>
      'એક ભાષામાં લખો અને તે એક ક્લિક સાથે આપમેળે બધી ભાષાઓમાં અનુવાદિત થઈ જશે.';

  @override
  String get yourPremiumMembershipIs => 'તમારી પ્રીમિયમ સભ્યપદ સક્રિય છે!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'પ્રોફાઇલ ચિત્ર પસંદગી ભૂલ: $e';
  }

  @override
  String get editorunSeckileri => 'સંપાદકની પસંદગી';

  @override
  String get begeniOrani => 'લાઈક રેટ';

  @override
  String get someChaptersInOriginal =>
      'મૂળ શ્રેણીની વાર્તાઓમાં કેટલાક પ્રકરણો લૉક થઈ શકે છે. તમે સિક્કા ખર્ચીને તેમને અનલૉક કરી શકો છો. જ્યારે તમે લૉક કરેલા પ્રકરણને ટેપ કરો છો, ત્યારે જરૂરી સિક્કાની રકમ પ્રદર્શિત થાય છે. જો તમે નથી';

  @override
  String get kaderiniSec => 'તમારું ભાગ્ય પસંદ કરો';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'સૂચના સાચવવામાં ભૂલ: $e';
  }

  @override
  String get yazarBulunamadi => 'લેખક મળ્યો નથી.';

  @override
  String get diplomatikBirSekildeCozum => 'હું રાજદ્વારી રીતે ઉકેલ શોધીશ';

  @override
  String userProfileSyncError(Object e) {
    return '❌ વપરાશકર્તા પ્રોફાઇલ સમન્વયન ભૂલ: $e';
  }

  @override
  String get hizliEmojiEkle => 'ઝડપી ઇમોજી ઉમેરો:';

  @override
  String get latestversion => 'નવીનતમ સંસ્કરણ';

  @override
  String get buKanalUygulamaIci => 'આ ચેનલ એપ્લિકેશનમાં ચેતવણીઓ માટે છે.';

  @override
  String get kilicDogrudanVeGuclu => 'તલવાર - સીધી અને શક્તિશાળી';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ વપરાશકર્તા પ્રોફાઇલ લોડ કરવામાં ભૂલ: $e';
  }

  @override
  String get suresiz => 'અનિશ્ચિતપણે';

  @override
  String get duyurular => 'ઘોષણાઓ';

  @override
  String get bilinmeyenYazar => 'અજાણ્યા લેખક';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'તમે તમારા પ્રોફાઇલ પૃષ્ઠ અથવા અન્વેષણ વિભાગમાંથી વાંચન સૂચિ બનાવી શકો છો. તમે વિષયોની સૂચિ તૈયાર કરી શકો છો અને તેને અન્ય વપરાશકર્તાઓ સાથે શેર કરી શકો છો (દા.ત.';

  @override
  String get gizliSehir => 'સિક્રેટ સિટી';

  @override
  String get toUpdateYourUsername =>
      'તમારું વપરાશકર્તા નામ, બાયો, પ્રોફાઇલ ફોટો અને કવર ઇમેજ અપડેટ કરવા.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount સિક્કો';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'ઝાડમાંથી આવતા વિચિત્ર અવાજો તમને ડરાવે છે. તમે શું કરશો?';

  @override
  String get kesfetCodex => 'ડિસ્કવર - કોડેક્સ';

  @override
  String get cevriliyor => 'અનુવાદ કરી રહ્યાં છીએ...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned સિક્કા';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'કિંમત ($currencySym)';
  }

  @override
  String get grossCoins => 'કુલ સિક્કા';

  @override
  String get linkDeRedefinicoEnviado =>
      'ઇમેઇલ માટે ફરીથી વ્યાખ્યાયિત કરવાની લિંક. સ્પામ ચકાસો.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'પ્રિયજનો સાથે શાંતિપૂર્ણ જીવન';

  @override
  String get immersifKaydirma => 'ઇમર્સિવ શિફ્ટ';

  @override
  String get platformPayi30 => 'પ્લેટફોર્મ શેર (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.પ્રથમ દેખાવ: $l10n';
  }

  @override
  String get issizSahil => 'નિર્જન કિનારો';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'પ્રોફાઇલ_પીક_$currentUserId';
  }

  @override
  String get kagit => '📄 કાગળ';

  @override
  String get ozetHizliAksiyon => 'સારાંશ અને ઝડપી ક્રિયા';

  @override
  String get profilEkraninizda => 'તમારી પ્રોફાઇલ સ્ક્રીન પર';

  @override
  String get enCokBegeniAlan => 'સૌથી વધુ પસંદ કરાયેલા લેખકો';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyપ્રોફાઇલ$HiveCacheService';
  }

  @override
  String get topluMesaj => 'બલ્ક સંદેશ';

  @override
  String get ask => '#પ્રેમ';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - મેનેજ કરો - કોડેક્સ';
  }

  @override
  String get silindi => ']!) (કાઢી નાખ્યું)';

  @override
  String get etkilesim => 'ક્રિયાપ્રતિક્રિયા';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - ડિસ્કવર - કોડેક્સ';
  }

  @override
  String get matchprofile => 'મેચ પ્રોફાઇલ';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'તમારી પાસે પ્રકાશિત વાર્તા નથી. કોડી પણ સ્વતંત્ર રીતે';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'તમે બટનનો ઉપયોગ કરીને તમને જોઈતા કોઈપણ લેખકને આમંત્રિત કરી શકો છો.';

  @override
  String get platformOzeti => 'પ્લેટફોર્મ સારાંશ';

  @override
  String get sessizOkumaOdasiSilent => 'સાયલન્ટ રીડિંગ રૂમ (સાયલન્ટ લાઉન્જ)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'હેલો, હું $characterName છું. આ મારો અવાજ છે.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'તમે પ્રોફાઇલ > સેટિંગ્સ > ભાષા વિભાગમાં તુર્કી, અંગ્રેજી અથવા અન્ય સમર્થિત ભાષાઓ વચ્ચે એપ્લિકેશનની ભાષા બદલી શકો છો.';

  @override
  String get kesifAkisi => 'ડિસ્કવરી સ્ટ્રીમ';

  @override
  String get str14GunlukOkumaGrafigi => '14 દિવસ વાંચન ચાર્ટ';

  @override
  String get marsGunlukleri => 'મંગળ ક્રોનિકલ્સ';

  @override
  String get ruscaRu => 'રશિયન (RU)';

  @override
  String get str2534Yas => '25 - 34 વર્ષ';

  @override
  String get sikSorulanSorular => 'વારંવાર પૂછાતા પ્રશ્નો';

  @override
  String get sicakKumlarVeUcsuz =>
      'ગરમ રેતી અને અનંત સમુદ્ર... ક્ષિતિજ પર એક સિલુએટ છે.';

  @override
  String get toplamOkunma => 'કુલ વાંચન';

  @override
  String genderprofiledata(Object profileData) {
    return '- લિંગ=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'લેખકને સબ્સ્ક્રાઇબ કરવા માટે, કૃપા કરીને કોડેક્સ મોબાઇલ એપ્લિકેશન દ્વારા સબ્સ્ક્રાઇબ કરો.';

  @override
  String get tiktokKullaniciAdi => 'TikTok વપરાશકર્તા નામ';

  @override
  String get kapali => 'બંધ';

  @override
  String get kapakResmiIcin169 =>
      'કવર ઇમેજ માટે, એ ભલામણ કરવામાં આવે છે કે તમે 16:9 રેશિયો (વાઇડસ્ક્રીન) (ઉદા: 1920x1080px) સાથે ઉચ્ચ રિઝોલ્યુશન ઇમેજ પસંદ કરો.';

  @override
  String get emelKadin => 'એમેલ (સ્ત્રી)';

  @override
  String get esyazar => 'સહ-લેખક';

  @override
  String get profilepic => 'પ્રોફાઇલ પીક';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen માં વપરાશકર્તા કાઉન્ટર અપડેટ કરવામાં નિષ્ફળ: $e';
  }

  @override
  String get onYourProfileScreen => 'તમારી પ્રોફાઇલ સ્ક્રીન પર, ટેપ કરો';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'સ્ટ્રીમિંગની ભલામણ: %$completionRate વાચકો પુસ્તકને અંત સુધી વાંચે છે. તમે પ્રથમ પ્રકરણોમાં ક્લિફહેંગર (ક્યુરિયોસિટી એલિમેન્ટ) દરોને મજબૂત કરી શકો છો.';
  }

  @override
  String get yeniEklenenler => 'નવા ઉમેરાયેલા';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'લેખકો તેમના લૉક કરેલા પ્રકરણોમાંથી સિક્કાની આવકના હિસ્સાને વાસ્તવિક નાણાંમાં રૂપાંતરિત કરી શકે છે. તમારી વૉલેટ સ્ક્રીનમાં, તમે તમારી કુલ કમાણી, કર કપાત અને ચોખ્ખી કમાણી જોઈ શકો છો. એકવાર તમે ન્યૂનતમ થ્રેશોલ્ડ પર પહોંચી જાઓ, પછી તમે ઉપાડની વિનંતી સબમિટ કરી શકો છો.';

  @override
  String get enCokYorumAlan => 'સૌથી વધુ ટિપ્પણીઓ સાથે લેખકો';

  @override
  String get abonelik => 'સબસ્ક્રિપ્શન';

  @override
  String get tekrarGonderSecondss => 'ફરીથી મોકલો (સેકન્ડ)';

  @override
  String get appleAppStoreGuvenli => 'એપલ એપ સ્ટોર સિક્યોર પેમેન્ટ (સ્ટોરકિટ)';

  @override
  String get cince => '🇨🇳 ચાઈનીઝ (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'અભિનંદન! તમે $widget.storyTitle ના સત્તાવાર એન્જલ રોકાણકાર બની ગયા છો!';
  }

  @override
  String get okumakIcinGirisYapin => 'વાંચવા માટે લૉગિન કરો';

  @override
  String get yayindanAl => 'પુનઃપ્રાપ્ત કરો';

  @override
  String get oglu => 'પુત્ર';

  @override
  String get stratejikOyunlarOynarim => 'હું વ્યૂહાત્મક રમતો રમું છું';

  @override
  String tokenHatasiE(Object e) {
    return 'ટોકન ભૂલ: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'દરેક પાત્ર માટે અલગ અવાજ પસંદ કરો. TTS વાંચન દરમિયાન, સંવાદો જોડી અવાજ સાથે આપમેળે વાંચવામાં આવશે.';

  @override
  String get kizi => 'પુત્રી';

  @override
  String get hazirDegradeTemalari => 'તૈયાર ગ્રેડિયન્ટ થીમ્સ';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.લંબાઈનો ફકરો';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'લાઇબ્રેરી ઓપરેશન ભૂલ: $e';
  }

  @override
  String get ayarlarCodex => 'સેટિંગ્સ - કોડેક્સ';

  @override
  String get eYukselterekNetGelirinizi =>
      'વધારો કરીને તમારી ચોખ્ખી આવકમાં 60% વધારો';

  @override
  String get telifSecin => 'કૉપિરાઇટ પસંદ કરો';

  @override
  String get anaKategori => 'મુખ્ય શ્રેણી';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'ઉદાહરણ: નવા એપિસોડ્સ માટે 1 અઠવાડિયું વહેલું પ્રવેશ, પાત્રને નામ આપવાનો અધિકાર...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'વિનિમય દર ઉપાડની ભૂલ: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'પ્લેટફોર્મ ભૂલ (સંગીત): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: શરૂઆતનો સમય 15s પછી સમાપ્ત થયો';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'વિકલ્પનો ઉપયોગ કરો. તમે જે વપરાશકર્તાઓને અવરોધિત કર્યા છે તેઓને સેટિંગ્સ > અવરોધિત વપરાશકર્તાઓમાં મેનેજ કરી શકાય છે.';

  @override
  String get okunmaOrani => 'વાંચવાનો દર';

  @override
  String get brutKazanc => 'કુલ કમાણી';

  @override
  String get amerikaBirlesikDevletleri => 'યુનાઇટેડ સ્ટેટ્સ';

  @override
  String get kullaniciAdinizi2Haftada =>
      'તમે દર 2 અઠવાડિયે તમારું વપરાશકર્તા નામ બદલી શકો છો. તમે તમારું જૂનું નામ 2 અઠવાડિયાની અંદર પાછું મેળવી શકો છો.';

  @override
  String get cormorantGaramond => 'કોર્મોરન્ટ ગારામોન્ડ';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'સૂચના સેવા ભૂલ: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ઇમેઇલ સફળતાપૂર્વક ચકાસાયેલ!';

  @override
  String get kufur2 => 'શપથ 2';

  @override
  String get telifHakki => 'કૉપિરાઇટ';

  @override
  String get konumSehir => 'સ્થાન / શહેર';

  @override
  String get gorselYuklenemedi => 'છબી લોડ કરવામાં નિષ્ફળ';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'હજી સુધી કોઈ એપિસોડ રીલિઝ થયા નથી અથવા રેકોર્ડ થયા નથી';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: તપાસની આવશ્યકતાઓ નિષ્ફળ થઈ અથવા સમય સમાપ્ત થયો: $e';
  }

  @override
  String get tartismalarCodex => 'ચર્ચાઓ - કોડેક્સ';

  @override
  String get yazarlikAraclari => 'લેખન સાધનો';

  @override
  String get kapi => 'દરવાજો';

  @override
  String get birArkadasinSeniHayal =>
      'મિત્રએ તમને નિરાશ કર્યા. તમે ગમે તે કરો છો?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'વાચકની પસંદગીના આધારે 2 જુદા જુદા અંત લખો.';

  @override
  String get coinSales => 'સિક્કો અને વેચાણ';

  @override
  String get ucretsizEser => 'મફત કામ';

  @override
  String hataOlustuE1(Object e) {
    return 'ભૂલ આવી: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'પછી ફરી મળીશું! 👋';

  @override
  String get iletisim => 'સંપર્ક કરો';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'ફોટો અપલોડ ભૂલ: $e';
  }

  @override
  String get telifHakkiLisansi => 'કોપીરાઈટ લાઇસન્સ';

  @override
  String get muzikBittiVeDurdu => 'સંગીત સમાપ્ત થયું અને બંધ થયું.';

  @override
  String get altMenudeki => 'સબમેનુમાં';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'લિંક zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'અજ્ઞાત વપરાશકર્તા';

  @override
  String get seninleEtkilesimeGecti => 'તમારી સાથે વાતચીત કરી';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'તારીખ: $formatDate(ડેટા[';
  }

  @override
  String get str1317Yas => '13 - 17 વર્ષ';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'તમે બટન પર ક્લિક કરીને તમારી લાઇબ્રેરીમાં વાર્તા ઉમેરી શકો છો. તમારી લાઇબ્રેરીમાં બે ભાગોનો સમાવેશ થાય છે: વાંચન સૂચિ (તમે સાચવેલી વાર્તાઓ) અને ડાઉનલોડ્સ (તમે ઑફલાઇન વાંચન માટે ડાઉનલોડ કરેલી વાર્તાઓ).';

  @override
  String get paraCekmeTalepleri => 'ઉપાડની વિનંતીઓ';

  @override
  String get silver1 => 'ચાંદી';

  @override
  String get basliksiz => 'UNTITLE';

  @override
  String get enCokBegenilenler => 'સૌથી વધુ ગમ્યું';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'સ્ટોર ભૂલ: $response.error';
  }

  @override
  String get tanitimlar => '🎬 પ્રમોશન';

  @override
  String get ortakYazarAraEkle => 'શોધો અને સહ-લેખકો ઉમેરો';

  @override
  String get yazarlikStudyosu => 'લેખન સ્ટુડિયો';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'હું રાજદ્વારી રીતે પરિસ્થિતિનો ઉકેલ લાવવાનો પ્રયાસ કરીશ.';

  @override
  String get ozelLinkBasligi => 'કસ્ટમ લિંક શીર્ષક';

  @override
  String get okuyucuReaksiyonlariDuygu => 'વાચકની પ્રતિક્રિયાઓ (લાગણી)';

  @override
  String profileInitErrorE(Object e) {
    return 'પ્રોફાઇલ ઇનિટ ભૂલ: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'સ્પોન્સરશિપ પ્રક્રિયા પૂર્ણ થઈ શકી નથી. અપૂરતું ભંડોળ હોઈ શકે છે.';

  @override
  String get hikayeyiYayinla => 'વાર્તા પ્રકાશિત કરો';

  @override
  String durdurmaHatasiE(Object e) {
    return 'ભૂલ રોકો: $e';
  }

  @override
  String get yazarTavsiyesi => 'લેખકની ભલામણ';

  @override
  String get henuzBirOrtakYazar => 'હજુ સુધી કોઈ સહ-લેખકો ઉમેરવામાં આવ્યા નથી.';

  @override
  String get abonelikAppStoreUzerinden =>
      'સબ્સ્ક્રિપ્શન એપ સ્ટોર દ્વારા સંચાલિત થાય છે. સમાપ્તિ તારીખના ઓછામાં ઓછા 24 કલાક પહેલાં રદ કરવામાં ન આવે તો તે આપમેળે રિન્યૂ થશે.';

  @override
  String get maraton => 'મેરેથોન';

  @override
  String get characterdescription => 'પાત્ર વર્ણન';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'પાત્રને જૂના કિલ્લામાં પ્રવેશ કરવો જોઈએ કે જંગલમાં ભાગી જવું જોઈએ?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'પ્રથમ સંદેશ મોકલીને વાતચીત શરૂ કરો!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'ઊંઘ પહેલાં ઇમર્સિવ રહસ્ય અને રોમાંચક વાર્તાઓ';

  @override
  String get yayinlananHikayeler => 'પ્રકાશિત વાર્તાઓ';

  @override
  String get newprofileimage => 'નવી પ્રોફાઇલ ઇમેજ';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'પગલું $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'વિકલ્પનો ઉપયોગ કરો. સ્ટોરી કવર સાથે તમારા ક્વોટને સ્ટાઇલિશ વિઝ્યુઅલ તરીકે બનાવવામાં આવશે અને તમે તેને સોશિયલ મીડિયા પર શેર કરી શકો છો.';

  @override
  String get cokDilliDuyuruSistemi => 'બહુભાષી જાહેરાત સિસ્ટમ';

  @override
  String get okumaDeneyiminiziBirUst =>
      'તમારા વાંચન અનુભવને આગલા સ્તર પર લઈ જાઓ';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories વાર્તા • $stories(અનુયાયીઓ) અનુયાયીઓ';
  }

  @override
  String get hizliAtlanan => '⚡ ઝડપી અવગણો';

  @override
  String get profilCodex => 'પ્રોફાઇલ - કોડેક્સ';

  @override
  String get estetikOkumaTemalariPastel =>
      'સૌંદર્યલક્ષી વાંચન થીમ્સ અને પેસ્ટલ મોડ્સ';

  @override
  String usernameprofiledata(Object profileData) {
    return '- વપરાશકર્તાનામ=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'કાર્ય કિંમત સેટિંગ્સ';

  @override
  String get askinBinbirTonu => 'એ થાઉઝન્ડ શેડ્સ ઑફ લવ';

  @override
  String get fransizcaFr => 'ફ્રેન્ચ (FR)';

  @override
  String get kaldir => 'દૂર કરો';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] શોકેસ: $lang / 5';
  }

  @override
  String get premiumprovider => 'પ્રીમિયમ પ્રદાતા';

  @override
  String get secenekA => 'વિકલ્પ A';

  @override
  String get incele => 'સમીક્ષા';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. ચકાસણી કરો sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'ચર્ચાઓ એ ફોરમ વિસ્તાર છે જ્યાં સમુદાયના સભ્યો વાર્તાઓ અથવા સામાન્ય વિષયો વિશે પોસ્ટ કરી શકે છે. તમે પોસ્ટ્સ બનાવી શકો છો, ટિપ્પણી કરી શકો છો, લાઈક કરી શકો છો અને અન્યની પોસ્ટમાં જોડાઈ શકો છો.';

  @override
  String get haftaninEnIyileri => 'અઠવાડિયાનો શ્રેષ્ઠ';

  @override
  String get acikTema => 'થીમ ખોલો';

  @override
  String get turkiye => 'તુર્કી';

  @override
  String get sesli => 'મોટેથી';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'તમે વિચાર્યું કે તમે ફસાઈ ગયા છો, પરંતુ તમે તમારી જાતને એક અદ્યતન ભૂગર્ભ શહેરમાં શોધી કાઢો છો...';

  @override
  String get ispremiumonly => 'માત્ર પ્રીમિયમ છે';

  @override
  String get enAktifAksam => 'સૌથી વધુ સક્રિય: સાંજ';

  @override
  String get gezinmekIcinYonTuslari => 'નેવિગેટ કરવા માટે એરો કી/સ્પેસબાર';

  @override
  String get narrationBasariylaYuklendi => 'વર્ણન સફળતાપૂર્વક અપલોડ થયું!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/${currentUserId_}_P1X__.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'છબી પસંદગી ભૂલ: $e';
  }

  @override
  String get topluSistemMesaji1 => 'બલ્ક સિસ્ટમ સંદેશ';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'ફકરા.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'ટાઈમટ્રાવેલ';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'રૂપરેખા સાંભળવામાં ભૂલ: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'માર્કર ઉમેર્યું: $formatTime(_recordingseconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [નિદાન] પ્રોફાઇલચેકવેપર -> રીટર્નિંગ લોડિંગ સ્કેફોલ્ડ';

  @override
  String get kullaniciDilDagilimi => '🌐 વપરાશકર્તા ભાષા વિતરણ';

  @override
  String get hikayeninBirSonrakiBolumunde => 'વાર્તામાં આગળ શું થાય છે?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'તમે લેખક સબ્સ્ક્રિપ્શન સિસ્ટમમાં જોડાઈ શકો છો અને તમારા વાચકો તરફથી સમર્થન મેળવવા માટે તમારી અરજી સબમિટ કરી શકો છો. તમારી અરજીની એડમિનિસ્ટ્રેટર્સ દ્વારા સમીક્ષા કરવામાં આવશે.';

  @override
  String get bagimsizCody => 'સ્વતંત્ર કોડી';

  @override
  String konumHatasiE(Object e) {
    return 'સ્થાન ભૂલ: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'ગરમીના નકશા માટે હજી સુધી કોઈ વિભાગ પ્રકાશિત થયો નથી.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'પાસવર્ડ રીસેટ લિંક ઇમેઇલ પર મોકલવામાં આવી છે. તમારું ઇનબોક્સ અને સ્પામ ફોલ્ડર તપાસો.';

  @override
  String get yazmayaDevamEtmekIcin => 'લખવાનું ચાલુ રાખવા માટે ક્લિક કરો';

  @override
  String get yorumunuBegendi => 'તમારી ટિપ્પણી ગમ્યું.';

  @override
  String get studyoAraclari => 'સ્ટુડિયો સાધનો';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'અંધકાર આવી રહ્યો છે, તમારે તૈયાર રહેવું જોઈએ.';

  @override
  String get turkce => '🇹🇷 ટર્કિશ';

  @override
  String get yeniKoleksiyonOlustur => 'નવો સંગ્રહ બનાવો';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'અભિનંદન! તમને ખોવાયેલો ખજાનો જંગલમાં ઊંડો મળી ગયો અને તમે સમૃદ્ધ બન્યા.';

  @override
  String get yazarAbonesi => 'લેખક સબ્સ્ક્રાઇબર';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'તમે જે વપરાશકર્તાને અવરોધિત કરવા માંગો છો તેના પ્રોફાઇલ પૃષ્ઠ પર જાઓ અને મેનૂમાંથી';

  @override
  String get ozelLinkUrl => 'કસ્ટમ લિંક URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'લાઇબ્રેરી તપાસ ભૂલ: $e';
  }

  @override
  String get str1Bolum1 => 'ભાગ 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase શરૂ કરવામાં નિષ્ફળ - પ્રમાણીકરણ છોડવું';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] એ તમારી પોસ્ટ ટાંકી: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'મધ્યસ્થી - દરેક જણ ખુશ રહે';

  @override
  String get turkceAhmetemel => 'ટર્કિશ (અહમેટ/એમેલ)';

  @override
  String get codexKullanimKosullariVe =>
      'કોડેક્સ ઉપયોગની શરતો અને સમુદાય માર્ગદર્શિકા.';

  @override
  String get coinGelir => 'સિક્કો અને આવક';

  @override
  String get devamEtmekIcinRecord => 'ચાલુ રાખવા માટે રેકોર્ડ કરો.';

  @override
  String get hazirlaniyor => 'તૈયાર થઈ રહ્યા છીએ...';

  @override
  String get moderasyonBasvuru => 'મધ્યસ્થી અને અરજી';

  @override
  String get codexAiLetsYou =>
      'કોડેક્સ AI તમને આર્ટિફિશિયલ ઇન્ટેલિજન્સનો ઉપયોગ કરીને વાર્તાના પાત્રો સાથે ચેટ કરવા દે છે. AI મોડલ (Codex AI 2B) સંપૂર્ણપણે તમારા ઉપકરણ પર ચાલે છે, તેને ઇન્ટરનેટની જરૂર નથી અને તમારો ડેટા ક્યારેય તમારા ફોનને છોડતો નથી. સ્ટોરી ડિટેલ પેજ પરથી કેરેક્ટર ચેટને ઍક્સેસ કરો.';

  @override
  String get iniKesfet => 'શોધો';

  @override
  String get platformIstatistikleri => 'પ્લેટફોર્મ આંકડા';

  @override
  String get charactername => 'પાત્રનું નામ';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'તમારું એકાઉન્ટ કાયમ માટે કાઢી નાખો. આ ક્રિયા પૂર્વવત્ કરી શકાતી નથી.';

  @override
  String get sadeceAbonelerIcin => 'ફક્ત સબ્સ્ક્રાઇબર્સ માટે';

  @override
  String get buyuBilgiGuctur => 'જાદુ - જ્ઞાન એ શક્તિ છે';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'મૂળ શ્રેણીની વાર્તાઓના કેટલાક પ્રકરણો લૉક થઈ શકે છે. તમે સિક્કા ખર્ચીને આ વિભાગો ખોલી શકો છો. જ્યારે તમે લૉક કરેલ વિભાગ પર ક્લિક કરો છો, ત્યારે સિક્કાની જરૂરી રકમ બતાવવામાં આવે છે. જો તમારી પાસે પૂરતું ભંડોળ ન હોય, તો સિક્કા સ્ટોરની મુલાકાત લો\\';

  @override
  String get ilgiAlanlariTurler => 'રુચિઓ અને શૈલીઓ';

  @override
  String get ozelAbonelikSistemiIle =>
      'વિશેષ સબ્સ્ક્રિપ્શન સિસ્ટમ સાથે આવક મેળવવાનું શરૂ કરો.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — કોડેક્સ સાથે બનાવેલ';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'કુલ $sortedEntries.લંબાઈ વિવિધ ભાષા';
  }

  @override
  String get firstappearance => 'પ્રથમ દેખાવ';

  @override
  String get kalabaliklaraIlhamVerdigini => 'ટોળાને પ્રેરણા આપવી';

  @override
  String get toplamOkunma1 => 'કુલ વાંચો';

  @override
  String get secenekEklenmemisYolKesik => 'કોઈ વિકલ્પો ઉમેર્યા નથી (ડેડ એન્ડ)';

  @override
  String get oGeceSokakLambalari1 =>
      'તે રાત્રે સ્ટ્રીટ લાઇટ ક્યારેય ન હતી. પરંતુ અંધકાર પહેલા કરતા વધુ તીવ્ર હતો.';

  @override
  String get ask1 => 'પ્રેમ';

  @override
  String get hikayenizeCarpiciBirIsim => 'તમારી વાર્તાને આકર્ષક નામ આપો';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName માટે ખાસ સંદેશ';
  }

  @override
  String get henuzBirBolumYok => 'હજુ સુધી કોઈ પ્રકરણો નથી';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.અરબી';
  }

  @override
  String get mesajlarCodex => 'સંદેશાઓ - કોડેક્સ';

  @override
  String get kullaniciAdiHandle => 'વપરાશકર્તા નામ (@હેન્ડલ)';

  @override
  String get appStoreUzerinden => 'એપ સ્ટોર દ્વારા';

  @override
  String get anaKarakterler => 'મુખ્ય પાત્રો';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost સિક્કો';
  }

  @override
  String get baslik => 'શીર્ષક *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'લેખક સૌથી વધુ મતો સાથે વિકલ્પ અનુસાર આગળનું પ્રકરણ લખશે! ($poll.કુલ વોટ પડેલા મત)';
  }

  @override
  String get efektlerUygulaniyor => 'અસરો લાગુ પડે છે...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'સંગીત મેન્યુઅલી બંધ કરવામાં આવ્યું હતું.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'ટૂંકું વર્ણન લખો જે વાચકોને આકર્ષે. આ તમારી વાર્તા માટે શોકેસ ટેક્સ્ટ છે...';

  @override
  String get hikayeTaslagaAlindi => 'વાર્તાનો મુસદ્દો તૈયાર કર્યો';

  @override
  String hataEmessage(Object e) {
    return 'ભૂલ: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(એન્જિન શરૂ થવામાં નિષ્ફળ)';

  @override
  String get icgudumeGuvenirim => 'મને મારી વૃત્તિ પર વિશ્વાસ છે';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost સિક્કા વડે અનલોક કરો';
  }

  @override
  String get kahramaninZihninden => 'હીરોના મનમાંથી';

  @override
  String get enCokOkunanlar => 'સૌથી વધુ વાંચેલ';

  @override
  String get birKullanici => 'એક વપરાશકર્તા';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'હા! લેખક તરીકે, તમે તમારા પ્રકરણોમાં વૉઇસ નોંધ ઉમેરી શકો છો. પ્રકરણ વાંચતી વખતે વાચકો લેખકની વૉઇસ નોટ સાંભળી શકે છે. આ લક્ષણ વાચક-લેખકના બંધનને મજબૂત બનાવે છે.';

  @override
  String get fransizcaFrancais => '🇫🇷 ફ્રેન્ચ (ફ્રાંસી)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'રૂપરેખા લોડ ભૂલ: $e';
  }

  @override
  String get populerYazarlar => 'લોકપ્રિય લેખકો';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'નવી સાહિત્ય, પ્રત્યક્ષ પ્રકરણો લખો અને તમારા વાચકોની સંખ્યામાં વધારો કરો.';

  @override
  String yorumHatasiE(Object e) {
    return 'ટિપ્પણી ભૂલ: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'જુસ્સાદાર પ્રેમ, અનફર્ગેટેબલ એન્કાઉન્ટર્સ અને તીવ્ર લાગણીઓ';

  @override
  String get premiumOnly => 'માત્ર પ્રીમિયમ';

  @override
  String get seniEnIyiTanimlayan =>
      'કયું લક્ષણ તમને શ્રેષ્ઠ રીતે વ્યાખ્યાયિત કરે છે?';

  @override
  String get uyeliginizAktif => 'તમારી સભ્યપદ સક્રિય છે';

  @override
  String get cografiKonum => 'ભૌગોલિક સ્થાન';

  @override
  String get kararNoktasi => 'નિર્ણય બિંદુ';

  @override
  String get example1WeekEarly =>
      'ઉદાહરણ: પ્રકરણો માટે 1 અઠવાડિયું વહેલું પ્રવેશ, પાત્રના નામકરણ અધિકારો...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'મેસેજિંગ શરૂ કરવા અથવા નવી વાતચીત ખોલવા માટે ડાબી પેનલનો ઉપયોગ કરો.';

  @override
  String get editorunVitrini => 'એડિટરનું શોકેસ';

  @override
  String get paylastiginBirSeyiBegendi => 'તમે શેર કરેલ કંઈક ગમ્યું';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'તમે આ વપરાશકર્તા સાથે ક્રિયાપ્રતિક્રિયા કરી શકતા નથી.';

  @override
  String get str0Coin => ']?? 0 COIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count વપરાશકર્તાઓ (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'મદદ માટે કૉલ કરો';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'જાદુઈ સામ્રાજ્યો, ડ્રેગન અને સુપ્રસિદ્ધ પ્રવાસો';

  @override
  String get bolumBitirmeOrani => 'વિભાગ પૂર્ણતા દર';

  @override
  String get yetersiz => 'અપૂરતું';

  @override
  String get alintiBegeni => 'અવતરણ / લાઈક';

  @override
  String get sonAktiviteler => 'નવીનતમ પ્રવૃત્તિઓ';

  @override
  String get codexOrijinal => 'કોડેક્સ ઓરિજિનલ';

  @override
  String get ingiltere => 'ઇંગ્લેન્ડ';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'ચકાસાયેલ લેખક બેજ મેળવીને તમારી વિશ્વસનીયતા વધારો.';

  @override
  String get gunlukOkuma => 'દૈનિક વાંચન';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'વપરાશકર્તાઓને એપ્લિકેશન તરફ આકર્ષવા માટે ઇમોજીસ સાથે આકર્ષક સૂચનાઓ મોકલો.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'વિભાગના અંતે એક મતદાન ઉમેરો જ્યાં વાચકો મત આપી શકે.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'ટેક્સ્ટ નિષ્કર્ષણ ભૂલ: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'આઉટપુટ ભૂલ: $e';
  }

  @override
  String get yasDagilimi => '🎂 વય વિતરણ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'આવક ટીપ: તમારો રૂપાંતર દર $conversionRate.toStringAsFixed(1)% છે! એપિસોડ દીઠ સિક્કાની કિંમત: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'પ્રીમિયમ સ્થિતિ તપાસ નિષ્ફળ: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 GENDER ડિસ્ટ્રીબ્યુશન';

  @override
  String get birKullanici1 => 'એક વપરાશકર્તા';

  @override
  String get henuzBirMesajlasmaGecmisi => 'હજી સુધી કોઈ મેસેજિંગ ઇતિહાસ નથી.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM સાંભળનાર ભૂલ: $e';
  }

  @override
  String get normalBolumUcreti => 'સામાન્ય વિભાગ ફી';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'વાર્તાનું વર્ણન હજી ઉમેરવામાં આવ્યું નથી.';

  @override
  String get sesNetlestirme => 'અવાજ સ્પષ્ટતા';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'કવર છબી પસંદગી ભૂલ: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length સંગ્રહમાં ઉમેરો';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name મોકલ્યું!';
  }

  @override
  String get seviyeAtladin => 'તમે લેવલ અપ કર્યું! 🎉';

  @override
  String get birGruptaHangiRolu => 'તમે જૂથમાં શું ભૂમિકા ભજવો છો?';

  @override
  String get finansMagaza => 'ફાઇનાન્સ અને સ્ટોર';

  @override
  String get sagUstMenudekiCekmece1 =>
      'તમે ઉપરના જમણા મેનૂમાં ડ્રોઅર મેનૂમાંથી થીમ ટૉગલ સ્વિચનો ઉપયોગ કરીને નાઇટ મોડ અને ડે મોડ વચ્ચે સ્વિચ કરી શકો છો.';

  @override
  String get enCokTakipciliYazarlar => 'સૌથી વધુ અનુસરેલા લેખકો';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(સંદર્ભ)!.ફકરો $AppLocalizations! + 1 - $AppLocalizations.of(સંદર્ભ)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'તેણે પોતાનો ભાગ ભેટમાં આપ્યો!';

  @override
  String get firtinaHerSeyiYok =>
      'વાવાઝોડાએ બધું તબાહ કરી નાખ્યું. તમે હવે આ ટાપુના નવા શાસક છો...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'કોડેક્સ એપ્લિકેશનમાં આ મહાન ઇન્ટરેક્ટિવ વાર્તા વાંચો: $storyTitle';
  }

  @override
  String get akisKayip => 'પ્રવાહ અને નુકશાન';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'વલણ આનયન ભૂલ: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'હજુ સુધી કોઈ જીવનચરિત્ર ઉમેરવામાં આવ્યું નથી.';

  @override
  String get coinprice => 'સિક્કાની કિંમત';

  @override
  String get sonYildizGemisi => 'ધ લાસ્ટ સ્ટારશિપ';

  @override
  String get iyiBirBaslikVe =>
      'સારું શીર્ષક અને સારાંશ તમારા વાચકને 60% વધુ આકર્ષે છે. ટૂંકું અને આકર્ષક લખો.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'સ્વતંત્રતા';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'જો તમે છોડો છો, તો તમારી નોંધણી કાઢી નાખવામાં આવશે. શું તમને ખાતરી છે?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'તમારી પ્રોફાઇલ અને ટિપ્પણીઓ પર વિશેષ પ્રીમિયમ બેજ દેખાય છે.';

  @override
  String get isvicre => 'સ્વિત્ઝર્લેન્ડ';

  @override
  String bolumDocid(Object doc) {
    return 'વિભાગ $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'સૌથી વધુ ટિપ્પણી કરેલ';

  @override
  String get kizilGezegendeYasaminIlk => 'લાલ ગ્રહ પર જીવનના પ્રથમ પગલાં.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'ચેટ બનાવવાની ભૂલ: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'આ પ્રદેશ વિશે હજી સુધી કોઈ વિગતવાર ઘટનાક્રમ અથવા સમજૂતી નથી.';

  @override
  String get yukle => 'અપલોડ કરો';

  @override
  String get efsaneOlarakHatirlananBir =>
      'દંતકથા તરીકે યાદ કરવામાં આવેલ હીરો સાથે';

  @override
  String get hataOlustu1 => 'ભૂલ આવી:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'તમે અમારા તૈયાર નમૂનાનો ઉપયોગ કરીને શરૂઆતથી શરૂ કરી શકો છો અથવા સેકન્ડોમાં તમારી વાર્તા સેટ કરી શકો છો.';

  @override
  String get girisYapKayitOl => 'લૉગિન / સાઇન અપ કરો';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'ફોરગ્રાઉન્ડમાં સંદેશ પ્રાપ્ત થયો: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'રૂમનું નામ બદલો';

  @override
  String get onemliBilgilendirme => '⚠️ મહત્વપૂર્ણ માહિતી';

  @override
  String get isimsizDugum => 'શીર્ષક વિનાનું નોડ';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 મહિના પહેલા';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'તમારા એકાઉન્ટનો પાસવર્ડ સુરક્ષિત રીતે અપડેટ કરો.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'તમારી પાસે હજુ સુધી વાંચનનો કોઈ ઇતિહાસ નથી.\\nવાર્તા વાંચવાનું શરૂ કરો!';

  @override
  String bolumI11(Object i) {
    return 'વિભાગ $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'જોખમી ત્યાગ બિંદુ';

  @override
  String get gizliGucSessizceHallederim =>
      'છુપી શક્તિ - હું તેને શાંતિથી સંભાળું છું';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'જ્યારે તમે તમારી આંખો ખોલી, ત્યારે તમે તમારી જાતને એક અજાણ્યા ટાપુ પર જોયો. તમારી સામે બે રસ્તા છે...';

  @override
  String hosGeldinUsername(String userName) {
    return 'સ્વાગત છે, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google લૉગિન ભૂલ: $e';
  }

  @override
  String get cikVeSil => 'છોડો અને કાઢી નાખો';

  @override
  String get codexIkiAnaHikaye =>
      'કોડેક્સ બે મુખ્ય વાર્તા ફોર્મેટ ઓફર કરે છે:\\n\\n• સામાન્ય વાર્તા: પરંપરાગત પુસ્તક શૈલીમાં પ્રકરણો લખવા.\\n• ચેટ સ્ટોરી: મેસેજિંગ ફોર્મેટમાં વાર્તા કહેવા (WhatsApp-શૈલી સંવાદ).\\n\\nતમે બંને ફોર્મેટમાં પ્રકરણો ઉમેરી, સંપાદિત અને પ્રકાશિત કરી શકો છો.';

  @override
  String get codexPremiumMonthlySubscription =>
      'કોડેક્સ પ્રીમિયમ માસિક સબ્સ્ક્રિપ્શન પ્રદાન કરે છે:\\n\\n• જાહેરાત-મુક્ત અનુભવ\\n• દર મહિને 45 કોડેક્સ સિક્કા\\n• તમારી પ્રોફાઇલ અને ટિપ્પણીઓ પર વિશિષ્ટ પ્રીમિયમ બેજ\\n\\nસબ્સ્ક્રિપ્શનનું સંચાલન Google Play દ્વારા કરવામાં આવે છે.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X વપરાશકર્તા નામ';

  @override
  String get bolumSayisi => 'એપિસોડ્સની સંખ્યા';

  @override
  String get kitaplikta => 'પુસ્તકાલયમાં';

  @override
  String get okurunYapabilecegi2Farkli =>
      '2 જુદા જુદા નિર્ણયોની યાદી બનાવો જે વાચક લઈ શકે છે.';

  @override
  String get yazarOnaylariMaviTik => 'લેખકની મંજૂરી (બ્લુ ટિક)';

  @override
  String get yayinlananHikaye => 'પ્રકાશિત વાર્તા';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'એપ્લિકેશન ખોલનારા વપરાશકર્તાઓને વિશેષ જાહેરાત બતાવવા માટે ઉપર ક્લિક કરો.';

  @override
  String get yayinlaniyor => 'પ્રકાશિત કરી રહ્યું છે...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price સિક્કો/મહિનો';
  }

  @override
  String get farkliHesaplaGirisYap => 'અલગ એકાઉન્ટ વડે લોગ ઇન/લોગ આઉટ કરો';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'આ સંદેશ અપવાદ વિના પ્લેટફોર્મ પરના તમામ વપરાશકર્તાઓને મોકલવામાં આવશે. કૃપા કરીને કાળજીપૂર્વક ઉપયોગ કરો.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'સમય ચાલી રહ્યો છે. શું આપણે સત્ય શોધીશું?';

  @override
  String get yazarStudyosu1 => 'લેખક સ્ટુડિયો';

  @override
  String get secki => 'પસંદગી';

  @override
  String get danismanPlanYaparim => 'સલાહકાર - હું યોજનાઓ બનાવું છું';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'જ્યારે હું બ્રહ્માંડની છેલ્લી ધાર પર ઉભો હતો, ત્યારે પાછળ જોવા માટે કંઈ બાકી નહોતું. માત્ર એક વ્હીસ્પર અને ચમકતી સ્મૃતિ.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'વૉઇસ મેમો અપલોડ ભૂલ: $e';
  }

  @override
  String get herTurluSoruVe => 'કોઈપણ પ્રશ્નો અને સૂચનો માટે';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'હળવો વરસાદ અને લોફીની લય શાંત રૂમમાં વાચકો સાથે સુમેળમાં છે';

  @override
  String get profilCodex1 => '- પ્રોફાઇલ - કોડેક્સ';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'સંગીત પ્લેબેક ભૂલ: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'પ્રકરણ વિશે ટિપ્પણી લખવા માટે વાંચન સ્ક્રીનના તળિયે ટિપ્પણી આયકનને ટેપ કરો. તમે તે ચોક્કસ વિભાગ પર સીધી ઇનલાઇન ટિપ્પણી કરવા માટે ફકરો પણ પસંદ કરી શકો છો.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'ગઈકાલે $DateFormat.Hm().ફોર્મેટ(તારીખ)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 આંખનો આરામ (બ્લુ લાઇટ ફિલ્ટર)';

  @override
  String get podcastTarzi => 'પોડકાસ્ટ શૈલી';

  @override
  String get tumHikayeler => 'બધી વાર્તાઓ';

  @override
  String get baslangic => 'શરૂ કરો';

  @override
  String get kararAnketiEkle => 'નિર્ણય સર્વે ઉમેરો';

  @override
  String get buttonInTheBottom =>
      'નવી વાર્તા બનાવવા માટે નીચેના મેનૂમાં બટન. શીર્ષક, કવર ઇમેજ, કેટેગરી, ટૅગ્સ અને પાત્રની માહિતી ઉમેરો. પછી વચ્ચે પસંદ કરો';

  @override
  String get dileGoreBildirimGonder => 'ભાષા દ્વારા સૂચના મોકલો';

  @override
  String get anaSayfadaVeyaKesfet =>
      'હોમ પેજ પર અથવા અન્વેષણ વિભાગમાં વાર્તા પર ક્લિક કરો. વાર્તાના વિગતવાર પૃષ્ઠ પર';

  @override
  String get oGeceSokakLambalari2 =>
      'તે રાત્રે સ્ટ્રીટ લાઇટ ક્યારેય ન હતી. પરંતુ અંધકાર પહેલા કરતા વધુ તીવ્ર હતો ...';

  @override
  String get interaktif => 'ઇન્ટરેક્ટિવ';

  @override
  String get codexYazari => 'કોડેક્સ લેખક';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: સ્વાઇપ વાંચવામાં ભૂલ (નિયમો તપાસો): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'આ લેખકની સબ્સ્ક્રાઇબ કરીને, તમે વિશિષ્ટ એપિસોડ્સ, પડદા પાછળની સામગ્રી અને લેખક સમુદાય વિશેષાધિકારોની ઍક્સેસ મેળવો છો.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.in કલાક પહેલા';
  }

  @override
  String get comez => 'શિખાઉ';

  @override
  String get introduceTuCorreoPara =>
      'tu correo para recibir un enlace de restablecimiento નો પરિચય આપો.';

  @override
  String get dileGoreBildirim => 'ભાષા દ્વારા સૂચના';

  @override
  String get topluAlimdaBolumUcreti => 'બલ્ક ખરીદી માટે વિભાગ ફી';

  @override
  String get fotograf => 'ફોટો';

  @override
  String get donusumOrani => 'રૂપાંતરણ દર';

  @override
  String get kategoriSecin => 'શ્રેણી પસંદ કરો';

  @override
  String get netGelirYazaraKalan => 'ચોખ્ખી આવક (લેખકને બાકી)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'ઓડિયો વર્ણન સાથેના પ્રકરણોમાં, પ્રીમિયમ ઓડિયો પ્લેયર ખુલે છે. તે કરાઓકે-શૈલી ટેક્સ્ટ ટ્રેકિંગ, બરાબરી, બુકમાર્કિંગ, સ્પીડ કંટ્રોલ, સ્લીપ ટાઈમર અને ડાઉનલોડ્સ જેવી સુવિધાઓ પ્રદાન કરે છે.';

  @override
  String get geceOkumalari => 'નાઇટ રીડિંગ્સ';

  @override
  String get ahmetYilmaz => 'અહમેટ યિલમાઝ';

  @override
  String get anExclusiveBadgeAppears =>
      'તમારી પ્રોફાઇલ અને ટિપ્પણીઓ પર એક વિશિષ્ટ બેજ દેખાય છે.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'આ વાર્તા મફત છે. સિક્કા કમાવવાનું શરૂ કરવા માટે સેટિંગ્સમાં કિંમતના વિકલ્પો બદલો.';

  @override
  String get kullaniciDuzeltildi => '] વપરાશકર્તા સુધારેલ.';

  @override
  String get buradaHerSeyGorundugunden =>
      'અહીં બધું લાગે છે તેના કરતાં ઘણું અલગ છે ...';

  @override
  String get genelBakis => 'વિહંગાવલોકન';

  @override
  String countKisi(int count) {
    return '$count લોકો';
  }

  @override
  String hataE1(Object e) {
    return 'ભૂલ: $e';
  }

  @override
  String get secenekB => 'વિકલ્પ B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?: કહ્યું| તેણે પૂછ્યું| બૂમ પાડી';

  @override
  String get codexCoin1 => '] કોડેક્સ સિક્કો';

  @override
  String get codexCoinsAreThe =>
      'કોડેક્સ સિક્કા એ એપ્લિકેશનમાં વર્ચ્યુઅલ ચલણ છે. તમે તેમને આના દ્વારા કમાણી કરી શકો છો:\\n\\n• દૈનિક લોગિન\\n• વાર્તાઓ વાંચીને\\n• છોડીને\\n• સિદ્ધિ બેજ કમાવવા\\n• લીડરબોર્ડ પર ઉચ્ચ રેન્કિંગ\\n\\nતમે Google Play દ્વારા સિક્કા સ્ટોરમાંથી પણ સિક્કા ખરીદી શકો છો.';

  @override
  String get yonetDuzenle => 'મેનેજ કરો અને સંપાદિત કરો';

  @override
  String get sonSoruSeninHikyen =>
      'છેલ્લો પ્રશ્ન: તમારી વાર્તા કેવી રીતે સમાપ્ત થવી જોઈએ?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'તમે બટન દબાવીને વાંચવાનું શરૂ કરી શકો છો. તમે રીડિંગ સ્ક્રીન પર ટેક્સ્ટનું કદ, ફોન્ટ, લાઇન સ્પેસિંગ અને રીડિંગ થીમ (લાઇટ, ડાર્ક, સેપિયા, પેપર) બદલી શકો છો.';

  @override
  String get tamamlandi1 => 'પૂર્ણ';

  @override
  String get takipciler => 'અનુયાયીઓ';

  @override
  String get dugum => 'નોડ';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'તમારી પોતાની વાર્તા લખવા, સમુદાય સાથે ચર્ચા કરવા અને વધુ માટે અમારી સાથે જોડાઓ.';

  @override
  String get premiumEserinizBulunmuyor => 'તમારી પાસે પ્રીમિયમ કામ નથી';

  @override
  String get huzun => '#દુઃખ';

  @override
  String get buyukSavaslarVeZaferler => 'મહાન લડાઈઓ અને જીત';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ડાયગ્નોસ્ટિક] પ્રોફાઇલચેકવ્રેપર -> રિટર્નિંગ કમ્પ્લીટ પ્રોફાઇલસ્ક્રીન';

  @override
  String get takipEt => 'ફોલો કરો';

  @override
  String get noPremiumStoriesYet => 'હજી સુધી કોઈ પ્રીમિયમ વાર્તાઓ નથી';

  @override
  String get turkceTr => 'ટર્કિશ (TR)';

  @override
  String get islemler => 'વ્યવહારો';

  @override
  String get dengeliOkuma => 'સંતુલિત વાંચન';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'ભૂતકાળના પડછાયા અમને અનુસરે છે ...';

  @override
  String get ortKalmaSuresi => 'સરેરાશ રોકાણની લંબાઈ';

  @override
  String get kufur1 => 'શપથ 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'વિભાગ: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'આ લેખકને વધુ સારી વાર્તાઓ બનાવવામાં અને તેને ટેકો આપીને નવી દુનિયા બનાવવામાં સહાય કરો! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'તમારી પ્રકાશિત વાર્તા સાથે તમારી લિંક કરો.';

  @override
  String get aktifKullanicilarGorecek => 'સક્રિય (વપરાશકર્તાઓ જોશે)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders આ વિભાગમાં વાંચે છે';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - ડિસ્કવર - કોડેક્સ';
  }

  @override
  String get butonunaTiklayin => 'બટન પર ક્લિક કરો.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'મારે તમને એક મોટું રહસ્ય જણાવવું છે... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount લોકો હાલમાં તમારી સાથે આ વાર્તા વાંચી રહ્યા છે';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - ચર્ચાઓ - કોડેક્સ';
  }

  @override
  String get channelNameOnProfile => 'પ્રોફાઇલ પર ચેનલનું નામ';

  @override
  String initialMessageHatasiE(Object e) {
    return 'પ્રારંભિક સંદેશ ભૂલ: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'દિવસના સક્રિય વાંચન કલાકો';

  @override
  String get profilimCodex => 'મારી પ્રોફાઇલ - કોડેક્સ';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'ક્લિક કરીને, તમે વાંચેલી બધી વાર્તાઓ, તમે છોડી દીધો છેલ્લો એપિસોડ અને તમારો વાંચવાનો સમય જોઈ શકો છો.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ડાયગ્નોસ્ટિક] પ્રોફાઇલચેકવ્રેપર -> રીટર્નિંગ મેઇનસ્ક્રીન!';

  @override
  String get bunuOkuyanlarSunuDa => 'જે લોકો આ વાંચે છે તે આ પણ વાંચો';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'જ્યારે વપરાશકર્તાઓ એપ્લિકેશન અથવા વેબસાઇટ ખોલે છે ત્યારે દેખાતી જાહેરાતોનું સંચાલન કરો, તેમની અવધિ અને અહીં જુઓ/ક્લિક દરો.';

  @override
  String get banaGercektenGuveniyorMusun =>
      'શું તમે ખરેખર મારા પર વિશ્વાસ કરો છો?';

  @override
  String get yazaski => 'સમર લવ';

  @override
  String get kagit1 => 'કાગળ';

  @override
  String get chaptersWithAudioNarration =>
      'ઓડિયો વર્ણન સાથેના પ્રકરણો એક પ્રીમિયમ ઓડિયો પ્લેયર ખોલે છે જેમાં કરાઓકે-શૈલીના ટેક્સ્ટ ટ્રેકિંગ, એક બરાબરી, બુકમાર્કિંગ, સ્પીડ કંટ્રોલ, સ્લીપ ટાઈમર અને ડાઉનલોડ વિકલ્પો છે.';

  @override
  String get isimsizEser => 'શીર્ષક વિનાનું કાર્ય';

  @override
  String get henuzHikayeBulunamadi => 'હજુ સુધી કોઈ વાર્તાઓ મળી નથી';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - અન્વેષણ કરો - કોડેક્સ';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'જ્યારે તમે તમારી આંખો બંધ કરો છો ત્યારે તમે જે અવાજ સાંભળો છો તે વાસ્તવમાં ભૂતકાળની શાંત ચીસો છે.';

  @override
  String get kullaniciYok => 'કોઈ વપરાશકર્તાઓ નથી!';

  @override
  String get str1824Yas => '18 - 24 વર્ષ';

  @override
  String get yorumOrani => 'ટિપ્પણી દર';

  @override
  String get isimsizKitap => 'શીર્ષક વિનાનું પુસ્તક';

  @override
  String get muzikJustaudioIleBaslatildi => 'સંગીત માત્ર_ઓડિયોથી શરૂ થયું.';

  @override
  String get terkNoktasi => '🔴 ત્યાગ બિંદુ';

  @override
  String get italya => 'ઇટાલી';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount સિક્કા';
  }

  @override
  String get sistemYapilandirma => 'સિસ્ટમ અને રૂપરેખાંકન';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inમિનિટ પહેલા';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'તમે તમારા ફાજલ સમયમાં શું કરો છો?';

  @override
  String get ara => 'શોધો...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.in કલાકો પહેલા';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned સિક્કા';
  }

  @override
  String get acilisPopupDuyurulari => 'પોપ-અપ ઘોષણાઓ ખોલી રહ્યા છીએ';

  @override
  String get zorBirKararVermek =>
      'તમારે મુશ્કેલ નિર્ણય લેવો પડશે. તમે ગમે તે કરો છો?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] તમે શેર કરેલ કંઈક ગમ્યું.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'તેને કિલ્લામાં ગુપ્ત દરવાજો ખોલવા દો';

  @override
  String get sistemMesaji => 'સિસ્ટમ સંદેશ';

  @override
  String get codex => 'કોડેક્સ ✨';

  @override
  String get hedefDil => 'લક્ષ્ય ભાષા';

  @override
  String get ozet => 'સારાંશ';

  @override
  String get satislar => 'વેચાણ';

  @override
  String get odemeler => 'ચુકવણીઓ';

  @override
  String get magaza => 'સ્ટોર';

  @override
  String get belirtmekIstemiyorum => 'પ્રિફર નોટ ટુ સે';

  @override
  String get sohbetEt => 'ચેટ';

  @override
  String get begeni => 'ગમે છે';

  @override
  String get yeniYanit => 'નવો જવાબ';

  @override
  String get konumIzniReddedildi => 'સ્થાનની પરવાનગી નકારી';

  @override
  String get harikaBirHikayeYaz => 'એક મહાન વાર્તા લખો!';

  @override
  String get paylas => 'શેર કરો';

  @override
  String get yolunSonuBelirsiz => 'પાથનો અંત અનિશ્ચિત છે...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'કમાણી, ખરીદી અને જવાબદારીઓ';

  @override
  String get codexWrapped1 => 'કોડેક્સ આવરિત';

  @override
  String get memberAddedSuccessfully => 'સભ્ય સફળતાપૂર્વક ઉમેરાયા!';

  @override
  String get addMember => 'સભ્ય ઉમેરો';

  @override
  String get searchByUsername => 'વપરાશકર્તાનામ દ્વારા શોધો...';

  @override
  String get shareChannel => 'ચેનલ શેર કરો';

  @override
  String get addMembers1 => 'સભ્યો ઉમેરો';

  @override
  String get editChannel1 => 'ચેનલ સંપાદિત કરો';

  @override
  String get deleteChannel => 'ચેનલ કાઢી નાખો';

  @override
  String get thisActionCannotBeUndone => 'આ ક્રિયા પૂર્વવત્ કરી શકાતી નથી';

  @override
  String get deleteChannel1 => 'ચૅનલ કાઢી નાખીએ?';

  @override
  String get leaveChannel => 'ચેનલ છોડો';

  @override
  String get youWillNoLongerReceiveMessages =>
      'તમને હવે સંદેશાઓ પ્રાપ્ત થશે નહીં';

  @override
  String get leaveChannel1 => 'ચેનલ છોડીએ?';

  @override
  String get inviteOthersToJoin => 'અન્ય લોકોને જોડાવા માટે આમંત્રિત કરો';

  @override
  String get channelId => 'ચેનલ ID';

  @override
  String get channelIdCopiedToClipboard => 'ચૅનલ ID ક્લિપબોર્ડ પર કૉપિ કરી';

  @override
  String get channelOwner => 'ચેનલ માલિક';

  @override
  String get roomManagement => 'રૂમ મેનેજમેન્ટ';

  @override
  String get changePassword1 => 'પાસવર્ડ બદલો';

  @override
  String get detayPaneli => 'વિગતવાર પેનલ';

  @override
  String get dilLanguage => 'ભાષા';

  @override
  String get hedefDil1 => 'હેદેફ દિલ:';

  @override
  String get sistemiOnar => 'સમારકામ સિસ્ટમ';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'વાચકોને આકર્ષવા માટે એક આકર્ષક વાક્ય અથવા અવતરણ લખો.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'તમે ટૂંકા ઉપશીર્ષક અથવા સંદર્ભ ઉમેરી શકો છો.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'કસ્ટમ પૃષ્ઠભૂમિ ફોટો અપલોડ કરો અથવા રંગ ગ્રેડિએન્ટ્સને કસ્ટમાઇઝ કરો.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'તમારી વાર્તાને આકર્ષક નામ આપો';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'મારી પાસે આ વાર્તાનો કોપીરાઈટ છે.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'આ વાર્તામાં પુખ્ત સામગ્રી છે.';

  @override
  String get codexOriginals1 => 'કોડેક્સ ઓરિજિનલ્સ';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'સમુદાય દ્વારા સૌથી વધુ વાંચેલી અને ચર્ચા કરવામાં આવેલી વાર્તાઓ';

  @override
  String get enCokOkunan10Hikaye => 'ટોચની 10 સૌથી વધુ વાંચેલી વાર્તાઓ';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'જાદુ, સાહસ, શાળા અને ઇમર્સિવ બ્રહ્માંડ';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'ઉચ્ચ-રેટેડ, છુપાયેલા રત્નો શોધવાની રાહ જોઈ રહ્યા છે';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'તમારી એકાઉન્ટ સુરક્ષા અને વપરાશકર્તા પસંદગીઓ મેનેજ કરો.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'તમારા કાર્યોમાંથી કમાણી કરો, તમારા લેખકની સ્થિતિને અપગ્રેડ કરો અને ઇવેન્ટ્સમાં જોડાઓ.';

  @override
  String get toplulukEtkinlikler => 'સમુદાય અને ઇવેન્ટ્સ';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'પ્લેટફોર્મ નિયમો, ઉપયોગની શરતો અને ગોપનીયતા નીતિઓ.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'સિસ્ટમ મેનેજમેન્ટ, મધ્યસ્થતા, ફાઇનાન્સ અને શોકેસ સાધનોને ઍક્સેસ કરો.';

  @override
  String get kutuphane => 'પુસ્તકાલય';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'એક નવલકથા અથવા વાર્તા સાહિત્ય બનાવો';

  @override
  String get bolumHediyesi => '🎁 બોલ્યુમ હેડિયેસી!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'આ ચેનલ એપ્લિકેશનમાં ચેતવણીઓ માટે છે.';

  @override
  String get codexPremium1 => 'કોડેક્સ પ્રીમિયમ';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'ઉપકરણ ભાષાના આધારે ઇમોજી સૂચનાઓ મોકલે છે.';

  @override
  String get addPeopleToRoom => 'લોકોને રૂમમાં ઉમેરો';

  @override
  String get searchMembers1 => 'સભ્યો શોધો';

  @override
  String get noAccessibleMembersFound => 'કોઈ સુલભ સભ્યો મળ્યા નથી.';

  @override
  String get roomName => 'રૂમનું નામ';

  @override
  String get categoryName => 'શ્રેણીનું નામ';

  @override
  String get voiceRoomFree => 'વૉઇસ રૂમ (મફત)';

  @override
  String get imageUrlOptional => 'છબી URL (વૈકલ્પિક)';

  @override
  String get perdePitch => 'પીચ';

  @override
  String get syncStats => 'સિંક આંકડા';

  @override
  String get shareToChannel => 'ચેનલ પર શેર કરો';

  @override
  String commentCountYorum(int count) {
    return '$count ટિપ્પણીઓ';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories વાર્તાઓ • $stories અનુયાયીઓ';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — કોડેક્સ સાથે બનાવેલ';
  }

  @override
  String priceCoinAy(String price) {
    return '$price સિક્કા/મહિનો';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes મિનિટ';
  }

  @override
  String wordCountKelime(int count) {
    return '$count શબ્દો';
  }

  @override
  String durumStatus(String status) {
    return 'સ્થિતિ: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'લોગોનું કદ: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'તારીખ: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'ટેગ ટાઈપ કરો અને Enter દબાવો';

  @override
  String get karakterAdiYazipEnterBasin => 'અક્ષરનું નામ લખો અને Enter દબાવો';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'વિશિષ્ટ શ્રેણી તમે ફક્ત કોડેક્સ પર જ વાંચી શકો છો';

  @override
  String codexWrappedYear(String year) {
    return 'કોડેક્સ આવરિત $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 કોડેક્સ આવરિત $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'માર્કર $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'હું $name છું! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ સિસ્ટમ સમારકામ: $result';
  }

  @override
  String get varsayilan => 'ડિફોલ્ટ';

  @override
  String get ornBolum4tenDiyalog =>
      'દા.ત., પ્રકરણ 4 માંથી એક અનફર્ગેટેબલ સંવાદ...';

  @override
  String get profilFotografiSubtitle =>
      'પરિપત્ર અવતાર જે તમારી વાર્તાઓ અને ટિપ્પણીઓમાં દેખાશે.';

  @override
  String get kapakFotografiSubtitle =>
      'તમારી પ્રોફાઇલની ટોચ પર દેખાવા માટે વિશાળ વિઝ્યુઅલ. ભલામણ કરેલ: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName એ તમને \"$senderName\" પ્રકરણ ભેટ આપ્યું છે!';
  }

  @override
  String get birOkur => 'એક વાચક';

  @override
  String get codysStudyo => 'કોડીનો સ્ટુડિયો';

  @override
  String get yeniCodysTeaserOlustur => 'નવું કોડીનું ટીઝર બનાવો';

  @override
  String get codysYayinla => 'કોડીઝ પ્રકાશિત કરો';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'અન્વેષણ પર કોડીના ટીઝરને પ્રકાશિત કરો';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. સ્ટોરી કનેક્શન (વૈકલ્પિક)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'તમારા કોડીના ટીઝરને તમારી પ્રકાશિત વાર્તાઓમાંની એક સાથે લિંક કરો.';

  @override
  String get alintiTeaserMetni => '2. ક્વોટ અને ટીઝર ટેક્સ્ટ';

  @override
  String get yazarNotuAciklama => '3. લેખકની નોંધ / વર્ણન (વૈકલ્પિક)';

  @override
  String get gorselDegradeTasarimi => '4. વિઝ્યુઅલ અને ગ્રેડિયન્ટ ડિઝાઇન';

  @override
  String get bagimsizCodys => 'સ્વતંત્ર કોડીના';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'તમારી પાસે કોઈ પ્રકાશિત વાર્તાઓ નથી. તમે કોડીને સ્વતંત્ર રીતે પણ પ્રકાશિત કરી શકો છો.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'કોડી શેર કરવા માટે તમારે લૉગ ઇન કરવું આવશ્યક છે.';

  @override
  String get codysBasariylaYayinlandi =>
      'કોડી સફળતાપૂર્વક પ્રકાશિત થયું છે! 🎉';

  @override
  String get codysOlusturCodex => 'કોડી બનાવો - કોડેક્સ';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'શું તમે ખરેખર \"$title\" નોડ કાઢી નાખવા માંગો છો?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" કાઢી નાખ્યું.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'કોડેક્સ એપ્લિકેશન પર આ અદ્ભુત ઇન્ટરેક્ટિવ વાર્તા વાંચો: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'વાચકોને મોહિત કરવા માટે ટૂંકું વર્ણન લખો. આ તમારી વાર્તા માટે શોકેસ ટેક્સ્ટ છે...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'પાસવર્ડ બનાવી શકાયો નથી: $error';
  }

  @override
  String get buradanBaslaUst => '1. અહીં શરૂ કરો';

  @override
  String get hikayeSonuUst => 'વાર્તાનો અંત';

  @override
  String get kararNoktasiUst => 'નિર્ણય બિંદુ';

  @override
  String get son => 'અંત';

  @override
  String get eksik => 'ખૂટે છે';

  @override
  String get baslikZorunlu => 'શીર્ષક *';

  @override
  String get kategoriZorunlu => 'શ્રેણી *';

  @override
  String get dilZorunlu => 'ભાષા *';

  @override
  String get hedefKitle => 'લક્ષ્ય પ્રેક્ષક';

  @override
  String get kapakResmiUst => 'કવર ઇમેજ';

  @override
  String get orijinal => 'મૂળ';

  @override
  String get isimsizHikaye => 'શીર્ષક વિનાની વાર્તા';

  @override
  String get azOnce => 'હમણાં જ';

  @override
  String get begen => 'ગમે છે';

  @override
  String get yorum => 'ટિપ્પણી';

  @override
  String get hediye => 'ભેટ';

  @override
  String get geri => 'પાછળ';

  @override
  String get yetiskin => 'પરિપક્વ';

  @override
  String get karakterler => 'પાત્રો';

  @override
  String get evet => 'હા';

  @override
  String get hayir => 'ના';

  @override
  String get genel => 'જનરલ';

  @override
  String get detaylar => 'વિગતો';

  @override
  String get ayarlar => 'સેટિંગ્સ';

  @override
  String get yeniHikayeOlustur => 'નવી વાર્તા બનાવો';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'તમારી વાર્તાની મૂળભૂત માહિતીને વ્યાખ્યાયિત કરો';

  @override
  String get anonim => 'અનામી';

  @override
  String get bolumlerUpper => 'પ્રકરણો';

  @override
  String get yazarUpper => 'લેખક';

  @override
  String get yorumlarUpper => 'ટિપ્પણીઓ';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'ઇન્ટરેક્ટિવ';

  @override
  String get goruntulenmeStat => 'દૃશ્યો';

  @override
  String get begeniStat => 'પસંદ';

  @override
  String get yorumStat => 'ટિપ્પણીઓ';

  @override
  String get kelimeStat => 'શબ્દો';

  @override
  String get okumaStat => 'વાંચવાનો સમય';

  @override
  String get yayinTarihiLabel => 'પ્રકાશિત તારીખ';

  @override
  String get durumLabel => 'સ્થિતિ';

  @override
  String get dilLabel => 'ભાષા';

  @override
  String get telifLabel => 'કોપીરાઈટ';

  @override
  String get hedefKitleLabel => 'લક્ષ્ય પ્રેક્ષકો';

  @override
  String get kelimeSuffix => 'શબ્દો';

  @override
  String get dakikaSuffix => 'મિનિટ';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'પ્રકરણ $number';
  }

  @override
  String get badgeOriginal => 'મૂળ';

  @override
  String get readsCountSuffix => 'વાંચે છે';

  @override
  String get likesCountSuffix => 'પસંદ';

  @override
  String get collectionNightReadsTitle => 'નાઇટ રીડ્સ';

  @override
  String get collectionNightReadsSubtitle =>
      'ઊંઘ પહેલાં ઇમર્સિવ રહસ્ય અને રોમાંચક વાર્તાઓ';

  @override
  String get collectionEpicWorldsTitle => 'એપિક વર્લ્ડસ';

  @override
  String get collectionEpicWorldsSubtitle =>
      'જાદુઈ સામ્રાજ્યો, ડ્રેગન અને સુપ્રસિદ્ધ પ્રવાસો';

  @override
  String get collectionHeartbeatTitle => 'ધબકારા';

  @override
  String get collectionHeartbeatSubtitle =>
      'જુસ્સાદાર રોમાંસ, અનફર્ગેટેબલ એન્કાઉન્ટર્સ અને તીવ્ર લાગણીઓ';

  @override
  String get tagTrailers => '🎬 ટ્રેલર્સ';

  @override
  String get tagAudio => '🎙️ ઓડિયો';

  @override
  String get tagNewDiscoveries => '✨ નવી શોધો';

  @override
  String get startCodysFeed => 'કોડી ફીડ શરૂ કરો';

  @override
  String get firstChapter => 'પ્રકરણ 1';

  @override
  String get untitledBook => 'શીર્ષક વિનાનું પુસ્તક';

  @override
  String get tagGlobal => 'વૈશ્વિક';

  @override
  String get enYeni => 'નવીનતમ';

  @override
  String get sonuc => 'પરિણામો';

  @override
  String get aboutUs => 'અમારા વિશે';

  @override
  String get rules => 'સમુદાયના નિયમો';

  @override
  String get contact => 'સંપર્ક અને આધાર';

  @override
  String get legalNotice => 'કાનૂની સૂચના';

  @override
  String get aboutUsTitle => 'કોડેક્સ વિશે';

  @override
  String get aboutUsContent =>
      'કોડેક્સમાં આપનું સ્વાગત છે - ડિજિટલ સ્ટોરીટેલિંગનું ભવિષ્ય\n\n1. આપણે કોણ છીએ\nકોડેક્સ એ આગલી પેઢીનું ઇન્ટરેક્ટિવ વાર્તા વાંચન અને સર્જનાત્મક લેખન પ્લેટફોર્મ છે જે વિશ્વભરના વાચકો અને લેખકો માટે રચાયેલ છે. અમે વેબ, iOS અને Android પર ઉપલબ્ધ સીમલેસ ક્રોસ-પ્લેટફોર્મ અનુભવમાં ઇમર્સિવ વિઝ્યુઅલ ડિઝાઇન, શાખા-આધારિત વર્ણનાત્મક પસંદગી મિકેનિક્સ, સમુદાય ચર્ચાઓ અને નિર્માતા મુદ્રીકરણને મિશ્રિત કરીએ છીએ.\n\n2. ઇન્ટરેક્ટિવ વાંચનનો અનુભવ\n- વાચક પસંદગીઓ: મુખ્ય જંકશન પોઈન્ટ પર વાર્તાને આકાર આપો અને વૈકલ્પિક અંતનું અન્વેષણ કરો.\n- કોડી શોર્ટ ક્વોટ્સ: કસ્ટમ ગ્રેડિયન્ટ કાર્ડ્સ વડે રચાયેલ મનમોહક વાર્તાની ક્ષણો, અવતરણો અને ટીઝર શોધો.\n- ઓડિયો અને કથન: સમૃદ્ધ કથન ઓડિયો અને ઇમર્સિવ સાઉન્ડટ્રેક પ્લેબેક સાથે વાર્તાઓ સાંભળો.\n- લાઇવ ચર્ચાઓ અને ઇન-લાઇન ટિપ્પણીઓ: પ્રકરણ ફકરાઓની અંદર જ સાથી વાચકો સાથે જોડાઓ.\n\n3. લેખકો અને સર્જકો માટે\n- સર્જક મુદ્રીકરણ: પ્રીમિયમ ચેપ્ટર લૉક્સ, રીડર ટિપિંગ અને વિશિષ્ટ લેખક સબ્સ્ક્રિપ્શન્સ દ્વારા તમારી વાર્તાઓમાંથી આવક મેળવો.\n- સર્જક સ્ટુડિયો: ડ્રાફ્ટ વાર્તાઓ, પાત્ર શીટ્સનું સંચાલન કરો, શાખા ગાંઠો સેટ કરો, વિશ્લેષણો ટ્રૅક કરો અને પ્રકરણ અનલૉક કિંમતને કસ્ટમાઇઝ કરો.\n- ચકાસાયેલ લેખક બેજેસ: પ્રતિષ્ઠા બનાવો, ટ્રેન્ડિંગ બિલબોર્ડ્સ પર શોધક્ષમતા મેળવો અને કમાણી સીધી તમારા બેંક ખાતામાં ઉપાડો.\n\n4. વૈશ્વિક ઍક્સેસિબિલિટી\nકોડેક્સ તાત્કાલિક અનુવાદ અને પ્રતિભાવશીલ વેબ ડિઝાઇન સાથે 60 વૈશ્વિક ભાષાઓમાં સ્થાનીકૃત છે, જે દરેક ખંડમાં વાર્તાકારો અને વાચકોને સશક્તિકરણ કરે છે.\n\nમિશન: દરેક અવાજને તેમની વાર્તા કહેવા અને વાચકોને અનહદ નિમજ્જન વિશ્વ પ્રદાન કરવા માટે સશક્ત બનાવવા.';

  @override
  String get communityRulesTitle => 'સમુદાય દિશાનિર્દેશો અને સામગ્રી નિયમો';

  @override
  String get communityRulesContent =>
      'કોડેક્સ સમુદાય માર્ગદર્શિકા અને સામગ્રી નીતિઓ\nછેલ્લું અપડેટ: 2026\n\n1. આદર અને સલામતી\nકોડેક્સ એ સર્જનાત્મક અભિવ્યક્તિ માટે આવકારદાયક સમુદાય છે. અમે આ માટે શૂન્ય સહિષ્ણુતા જાળવીએ છીએ:\n- જાતિ, વંશીયતા, ધર્મ, વિકલાંગતા, લિંગ અથવા લૈંગિક અભિગમને લક્ષ્ય બનાવતી ઉત્પીડન, ગુંડાગીરી, ધમકીઓ અથવા અપ્રિય ભાષણ.\n- ડોક્સિંગ, ખાનગી અંગત વિગતો શેર કરવી અથવા અન્ય વ્યક્તિઓ અથવા સર્જકોનો ઢોંગ કરવો.\n\n2. બૌદ્ધિક સંપત્તિ અને મૂળ કાર્ય\n- કોડેક્સ પર પ્રકાશિત મૂળ વાર્તાઓ માટે તમે તમારા 100% બૌદ્ધિક સંપદા અધિકારો જાળવી રાખો છો.\n- સાહિત્યચોરી, નકલ કરવી, સ્પષ્ટ પરવાનગી વિના ભાષાંતર કરવું અથવા કૉપિરાઇટ કરેલા કાર્યો અપલોડ કરવા સખત પ્રતિબંધિત છે.\n- પુનરાવર્તિત કોપીરાઇટ ઉલ્લંઘનનું પરિણામ કાયમી એકાઉન્ટ સસ્પેન્શન અને સામગ્રી દૂર કરવામાં આવે છે.\n\n3. પરિપક્વ અને સંવેદનશીલ સામગ્રી\n- પરિપક્વ થીમ ધરાવતી વાર્તાઓ (હિંસા, સ્પષ્ટ રોમાંસ, મનોવૈજ્ઞાનિક રોમાંચક) પ્રકાશન પર 18+ પરિપક્વ લેબલ સાથે યોગ્ય રીતે ટેગ કરેલી હોવી જોઈએ.\n- લેબલ વગરની સ્પષ્ટ સામગ્રી અથવા સગીરોને નુકસાન કરતી સામગ્રીને તાત્કાલિક કાયમી ધોરણે કાઢી નાખવામાં આવશે.\n\n4. વાજબી ઉપયોગ અને સમુદાય આચાર\n- પ્રમોશનલ લિંક્સ અથવા અપ્રસ્તુત સામગ્રી સાથે ટિપ્પણી વિભાગો, ચર્ચા બોર્ડ અથવા વાંચન સૂચિઓને સ્પામ કરશો નહીં.\n- મેટ્રિક્સ વાંચવા, કૃત્રિમ વોટ બૂસ્ટિંગ અથવા બોટિંગ એકાઉન્ટ્સમાં હેરફેર પર સખત પ્રતિબંધ છે.';

  @override
  String get contactUsTitle => 'સંપર્ક અને મદદ કેન્દ્ર';

  @override
  String get contactUsContent =>
      'મદદની જરૂર છે કે પ્રશ્નો છે? અમે તમારા માટે અહીં છીએ\n\n1. સત્તાવાર સમર્થન ઇમેઇલ\nતકનીકી સહાયતા માટે, એકાઉન્ટની પૂછપરછ, ચુકવણી/વોલેટ પ્રશ્નો અથવા સામાન્ય પ્રતિસાદ માટે:\n- ઈમેલ: hello@codexstories.com\n- લાક્ષણિક પ્રતિભાવ સમય: 24-48 કામકાજના કલાકોની અંદર.\n\n2. લેખક અને ચકાસણી સપોર્ટ\nજો તમે ચકાસાયેલ બેજ સ્થિતિ, સબ્સ્ક્રિપ્શન આવક ભાગીદારી અથવા કરારની પૂછપરછ માટે અરજી કરતા લેખક છો:\n- વિષય રેખા ઉપસર્ગ: [લેખક સમર્થન] અથવા [ચકાસણી વિનંતી]\n- આના પર મોકલો: hello@codexstories.com\n\n3. કૉપિરાઇટ અને DMCA ટેકડાઉન નોટિસ\nજો તમને લાગે છે કે કોડેક્સ પરની સામગ્રી તમારા કૉપિરાઇટનું ઉલ્લંઘન કરે છે, તો કૃપા કરીને પ્રદાન કરો:\n- કૉપિરાઇટ કરેલા કાર્યની ઓળખ.\n- ઉલ્લંઘન કરતી સામગ્રીની URL/લિંક.\n- માલિકીનો પુરાવો અને સંપર્ક માહિતી.\n- આના પર મોકલો: hello@codexstories.com વિષય [DMCA Notice] સાથે.\n\n4. સામાજિક અને સમુદાય\nપ્લેટફોર્મ અપડેટ્સ, લેખન સ્પર્ધાઓ અને વાંચન પડકારો માટે અમારી સત્તાવાર ચેનલોને અનુસરો.';

  @override
  String get legalDisclosureFullContent =>
      'કાનૂની માહિતી, મુદ્રીકરણ નીતિ અને અસ્વીકરણ\nછેલ્લું અપડેટ: 2026\n\n1. ડિજિટલ સિક્કા અર્થતંત્ર\n- કોડેક્સમાં ખરીદેલા સિક્કા એ વર્ચ્યુઅલ ઇન-એપ માલ છે જેનો ઉપયોગ પ્રીમિયમ પ્રકરણો, ટીપ લેખકો અને વિશિષ્ટ સામગ્રીને ઍક્સેસ કરવા માટે થાય છે.\n- વર્ચ્યુઅલ સિક્કામાં રોકડ સમકક્ષ હોતી નથી અને પ્લેટફોર્મની બહાર રિફંડ કે ટ્રાન્સફર કરી શકાતું નથી.\n\n2. લેખકની કમાણી અને ઉપાડ\n- ચકાસાયેલ લેખકો કે જેઓ લૉક કરેલા પ્રકરણો, સબ્સ્ક્રાઇબર પાસ અને ટિપ્સ દ્વારા સિક્કા કમાય છે તેઓ રાઈટર વૉલેટ દ્વારા ફિયાટ ચૂકવણીની વિનંતી કરી શકે છે.\n- ચુકવણીની વિનંતીઓ લઘુત્તમ ઉપાડ થ્રેશોલ્ડ, પ્રમાણભૂત પ્રક્રિયા ચકાસણી અને પ્રાદેશિક કર નિયમોને આધીન છે.\n\n3. પ્લેટફોર્મ ફી અને ઓપરેટિંગ ખર્ચ\n- કોડેક્સ સર્વર ઈન્ફ્રાસ્ટ્રક્ચર, ક્લાઉડ ડેટા સ્ટોરેજ, પેમેન્ટ પ્રોસેસર કમિશન અને સતત સુવિધા જાળવણીને આવરી લેવા માટે પ્રમાણભૂત પ્લેટફોર્મ ફી જાળવી રાખે છે.\n\n4. જવાબદારીનો અસ્વીકાર\n- બધી વપરાશકર્તા દ્વારા જનરેટ કરેલી વાર્તાઓ, ટિપ્પણીઓ અને ચર્ચાઓ ફક્ત તેમના સંબંધિત લેખકોના મંતવ્યો રજૂ કરે છે.\n- કોડેક્સ ખાતરી આપતું નથી કે સેવા અવિરત અથવા ભૂલ-મુક્ત હશે, પરંતુ મહત્તમ વિશ્વસનીયતા અને ડેટા અખંડિતતા માટે પ્રયત્ન કરે છે.';

  @override
  String get webGuestBannerText =>
      'કોડેક્સ પર વાર્તાઓ અને પ્રકરણો વાંચવા માટે કૃપા કરીને લૉગ ઇન કરો.';

  @override
  String get storyPricingSettings => 'સ્ટોરી પ્રાઇસીંગ સેટિંગ્સ';

  @override
  String get manageStory => 'વ્યવસ્થા કરો';

  @override
  String get notificationsSeoDesc => 'કોડેક્સ સૂચનાઓ અને પ્રતિસાદ કેન્દ્ર.';

  @override
  String get notificationsSubtitle =>
      'તમારી વાર્તાઓ, વાંચન ક્રિયાપ્રતિક્રિયાઓ અને સમુદાય ઘોષણાઓ પરની પ્રવૃત્તિ';

  @override
  String get markAllReadSuccess => 'બધી સૂચનાઓ વાંચેલી તરીકે ચિહ્નિત કરી.';

  @override
  String get supportAndFeedback => 'આધાર અને પ્રતિસાદ';

  @override
  String get noNotificationsYet => 'હજુ સુધી કોઈ સૂચનાઓ નથી.';

  @override
  String get contactCodexTeam => 'કોડેક્સ ટીમનો સંપર્ક કરો';

  @override
  String get contactCodexTeamDesc =>
      'તમારો પ્રતિસાદ, વિશેષતા વિચારો અથવા તકનીકી સમસ્યાઓ અમારી સાથે શેર કરો.';

  @override
  String get feedbackSentSuccess =>
      'તમારો પ્રતિસાદ સફળતાપૂર્વક મોકલવામાં આવ્યો છે. આભાર!';

  @override
  String get loginToViewNotifications => 'તમારી સૂચનાઓ જોવા માટે લોગ ઇન કરો';

  @override
  String get leaderboardSeoDesc =>
      'કોડેક્સ લીડરબોર્ડ: ટોચના રેન્કિંગ લેખકો, ટ્રેન્ડિંગ વર્ક્સ અને સૌથી વધુ સક્રિય વાચકો.';

  @override
  String get leaderboardSubtitle =>
      'ટોચના ક્રમાંકિત લેખકો, ટ્રેન્ડિંગ કાર્યો અને કોડેક્સ પર સૌથી વધુ સક્રિય વાચકો';

  @override
  String get metricReads => 'વાંચે છે';

  @override
  String get liste => 'યાદી';

  @override
  String get alinti => 'ભાવ';

  @override
  String get kategorilerVeKanallar => 'શ્રેણીઓ અને ચેનલો';

  @override
  String get tartismaBaslatAciklama =>
      'તમારા વિચારો સમુદાય સાથે શેર કરો, પ્રશ્નો પૂછો અથવા સિદ્ધાંતોની ચર્ચા કરો.';

  @override
  String get reklamKoduHtmlScript =>
      'જાહેરાત કોડ (HTML / સ્ક્રિપ્ટ / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'ઝડપથી પ્રકાશિત કરવા માટે';

  @override
  String get gundemdekiKonular => 'ટ્રેન્ડિંગ વિષયો';

  @override
  String get ilkTartismayiSenBaslat =>
      'અહીં હજુ સુધી કોઈ વિષયો ખોલવામાં આવ્યા નથી. ચર્ચા શરૂ કરનાર પ્રથમ બનો!';

  @override
  String get etiketEkleHint => 'ટૅગ્સ ઉમેરો (દા.ત. #ફૅન્ટેસી, #અક્ષર)...';

  @override
  String get tartismaIcerigi => 'ચર્ચા સામગ્રી';

  @override
  String get hikayeBagla => 'વાર્તા જોડો';

  @override
  String get reklamKoduHint =>
      'તમારો <script>...</script> અથવા <ins class=\'adsbygoogle\'>...</ins> કોડ અહીં પેસ્ટ કરો';

  @override
  String get inceleDetay => 'અન્વેષણ કરો';

  @override
  String get sohbetlerdeAra => 'ચેટ્સમાં શોધો...';

  @override
  String get bannerBaslik => 'બેનર શીર્ષક';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'સમગ્ર વેબસાઇટ પર નેટિવ અને સ્ક્રિપ્ટ એડ પ્લેસમેન્ટને સક્ષમ કરે છે.';

  @override
  String get saatOnce => 'કલાક પહેલા';

  @override
  String get lutfenBirBaslikGirin => 'કૃપા કરીને એક શીર્ષક દાખલ કરો';

  @override
  String get sponsorlu => 'પ્રાયોજિત';

  @override
  String get sponsorluIcerik => 'પ્રાયોજિત સામગ્રી';

  @override
  String get gorsel => 'છબી';

  @override
  String get kanallardaAra => 'ચેનલોમાં શોધો...';

  @override
  String get sen => 'તમે';

  @override
  String get tartismaBasariylaOlusturuldu => 'ચર્ચા સફળતાપૂર્વક પ્રકાશિત થઈ!';

  @override
  String get oku => 'વાંચો';

  @override
  String get tartismaIcerikHint => 'તમારા વિચારો શું છે? વિગતો અહીં લખો...';

  @override
  String get hikayeSec => 'એક વાર્તા પસંદ કરો';

  @override
  String get tartismaBasligiHint =>
      'મુખ્ય વિષયનો સારાંશ આપતું આકર્ષક શીર્ષક લખો...';

  @override
  String get sponsorluIcerikAciklama =>
      'અમારા સમુદાય માટે ક્યૂરેટ કરેલ ભલામણો અને પ્રકાશકની ઘોષણાઓ.';

  @override
  String get baglantiPanoyaKopyalandi => 'લિંક ક્લિપબોર્ડ પર કૉપિ કરી!';

  @override
  String get haftaninYazarlari => 'અઠવાડિયાના લેખકો';

  @override
  String get egik => 'ત્રાંસી';

  @override
  String get birHataOlustu => 'એક ભૂલ આવી';

  @override
  String get teoriVeInceleme => 'સિદ્ધાંત અને સમીક્ષા';

  @override
  String get yenile => 'તાજું કરો';

  @override
  String get gorselEkle => 'છબી ઉમેરો';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'સેટિંગ્સ સફળતાપૂર્વક સાચવવામાં આવી!';

  @override
  String get lutfenBirIcerikGirin => 'કૃપા કરીને ચર્ચા સામગ્રી દાખલ કરો';

  @override
  String get yazarlarYukleniyor => 'લેખકો લોડ કરી રહ્યાં છીએ...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'કસ્ટમ સ્પોન્સર / પ્રમોશન બેનર સેટિંગ્સ';

  @override
  String get sonucBulunamadi => 'કોઈ પરિણામો મળ્યા નથી';

  @override
  String get ornekBannerAciklama =>
      'દા.ત.: હવે અમારી નવી કાલ્પનિક શ્રેણી શોધો!';

  @override
  String get yeniBirTartismaBaslat => 'નવી ચર્ચા શરૂ કરો';

  @override
  String get iptal => 'રદ કરો';

  @override
  String get dakikaOnce => 'મિનિટ પહેલા';

  @override
  String get mesajlar => 'સંદેશાઓ';

  @override
  String get toplulukKurallariKisa =>
      'આદરપૂર્ણ ભાષાનો ઉપયોગ કરો, બગાડનારાઓ વિશે ચેતવણી આપો અને કૉપિરાઇટનો આદર કરો.';

  @override
  String get ornekBannerBaslik => 'દા.ત.: સપ્તાહનું વૈશિષ્ટિકૃત પુસ્તક';

  @override
  String get birKanalSecin => 'એક ચેનલ પસંદ કરો';

  @override
  String get reklamAyarlariniKaydet => 'જાહેરાત સેટિંગ્સ સાચવો';

  @override
  String get bannerHedefBaglanti => 'બેનર ટાર્ગેટ લિંક (URL)';

  @override
  String get kanallar => 'ચેનલો';

  @override
  String get reklamlariEtkinlestir => 'જાહેરાતો સક્ષમ કરો';

  @override
  String get tartismaBasligi => 'ચર્ચા શીર્ષક';

  @override
  String get kalin => 'બોલ્ડ';

  @override
  String get hikayeAraHint => 'વાર્તાનું શીર્ષક અથવા લેખક શોધો...';

  @override
  String get bagliHikaye => 'જોડાયેલ વાર્તા';

  @override
  String get yeniBirSohbetBaslatin =>
      'વાચક અથવા લેખક સાથે ચેટિંગ શરૂ કરવા માટે નવા સંદેશ બટનને શોધો અથવા તેનો ઉપયોગ કરો.';

  @override
  String get tartismayiYayinla => 'ચર્ચા પ્રકાશિત કરો';

  @override
  String get profil => 'પ્રોફાઇલ';

  @override
  String get yazarlikTavsiyesi => 'લેખન સલાહ';

  @override
  String get kod => 'કોડ';

  @override
  String get reklamYonetimi => 'એડ મેનેજમેન્ટ';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'તમારા વિચારો, સિદ્ધાંતો અથવા પ્રશ્નો સમુદાય સાથે શેર કરો...';

  @override
  String get reklamYonetimiAciklama =>
      'સમગ્ર વેબસાઇટ પર જાહેરાત અને પ્રાયોજક જગ્યાઓ ગોઠવો.';

  @override
  String get toplulukKurallari => 'સમુદાય દિશાનિર્દેશો';

  @override
  String get hikayeHakkinda => 'વાર્તા વિશે';

  @override
  String get bannerAciklama => 'બેનર વર્ણન';

  @override
  String get bannerGorselUrl => 'બેનર છબી URL';

  @override
  String get direktMesajlar => 'ડાયરેક્ટ મેસેજીસ';

  @override
  String get kesfet => 'અન્વેષણ કરો';

  @override
  String get birSohbetSecin => 'ચેટ પસંદ કરો';

  @override
  String get pulseSixtyLanguagesLiterature => '60 ભાષાઓમાં સાહિત્ય';

  @override
  String get pulseAudioStoriesAndNarration => 'ઓડિયો વાર્તાઓ અને વર્ણન';

  @override
  String get pulseInteractiveAndCoAuthored => 'ઇન્ટરેક્ટિવ અને બહુ-લેખક';

  @override
  String get pulseWriterAndReaderClubs => 'લેખક અને વાચક ક્લબ';

  @override
  String get appleSignInAdminTitle => 'Apple સાથે સાઇન ઇન કરો';

  @override
  String get appleSignInAdminSubtitle =>
      'વેબ અને મોબાઇલ વપરાશકર્તાઓ માટે Apple સાથે સાઇન ઇન કરવાનો વિકલ્પ બતાવો અથવા છુપાવો.';

  @override
  String get secureAuthNote =>
      'સુરક્ષિત અને એન્ક્રિપ્ટેડ લૉગિન • તમારી ગોપનીયતા સુરક્ષિત છે';

  @override
  String get kitapKulubu => 'બુક ક્લબ';

  @override
  String get yazarlikTavsiyeleri => 'લેખન સલાહ';

  @override
  String get karakterAnalizi => 'પાત્ર વિશ્લેષણ';

  @override
  String get evrenTasarimi => 'વિશ્વ નિર્માણ';

  @override
  String get sesliHikayeler => 'ઓડિયો વાર્તાઓ';

  @override
  String get codexUyesi => 'Codex સભ્ય';

  @override
  String get tartisma => 'ચર્ચા';

  @override
  String get tumAkis => 'બધી ફીડ્સ';

  @override
  String get populerVeTrend => 'લોકપ્રિય અને ટ્રેન્ડિંગ';

  @override
  String get benimBasliklarim => 'મારા વિષયો';

  @override
  String get okur => 'વાંચક';

  @override
  String get anladim => 'સમજાયું';

  @override
  String get baglantiyiKopyala => 'લિંક કૉપિ કરો';

  @override
  String get tartisBaglantiKopyalandi => 'ચર્ચા લિંક ક્લિપબોર્ડ પર કૉપિ થઈ ગઈ!';

  @override
  String get buYorumuSilmekIstediginize =>
      'શું તમે ખરેખર આ ટિપ્પણી કાઢી નાખવા માંગો છો?';

  @override
  String get yorumuSil => 'ટિપ્પણી કાઢી નાખો';

  @override
  String get userProfileNotFoundDesc =>
      'તમે શોધી રહ્યાં છો તે વપરાશકર્તા પ્રોફાઇલ અસ્તિત્વમાં નથી અથવા કાઢી નાખવામાં આવી છે.';

  @override
  String get accountDeleted => 'ખાતું કાઢી નાખ્યું';

  @override
  String get accountDeletedDesc =>
      'આ વપરાશકર્તાએ તેમનું ખાતું કાઢી નાખ્યું છે અથવા ખાતું હવે સક્રિય નથી.';

  @override
  String get yazaraAboneOl => 'લેખકને સબ્સ્ક્રાઇબ કરો';

  @override
  String get jetonPaketleri => 'સિક્કા પેકેજો';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s લિંક ક્લિપબોર્ડ પર કૉપિ થઈ ગઈ!';

  @override
  String get seckinIcerik => 'પ્રીમિયમ સામગ્રી';

  @override
  String get yazarProfilineGit => 'પ્રોફાઇલ પર જાઓ';

  @override
  String get kayitliKitaplar => 'સાચવેલી વાર્તાઓ';

  @override
  String get kutuphanemdeAraHint => 'લાઇબ્રેરીમાં શોધો (શીર્ષક, લેખક)...';

  @override
  String get sonEklenenler => 'તાજેતરમાં ઉમેરાયેલ';

  @override
  String get sonOkunanlar => 'તાજેતરમાં વાંચેલું';

  @override
  String get dilVeBolge => 'ભાષા અને પ્રદેશ';

  @override
  String get gorselIipucu => 'છબી ટીપ';

  @override
  String get galeriyiAc => 'ગેલેરી ખોલો';

  @override
  String get versiyon => 'આવૃત્તિ';

  @override
  String get bugunKatildin => 'આજે જોડાયા';

  @override
  String get bugunKatildi => 'આજે જોડાયા';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'તમારી પાસે હજી સુધી કોઈ સબ્સ્ક્રિપ્શન્સ નથી.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'તમે તમારા મનપસંદ લેખકોને સમર્થન આપવા માટે તેમને સબ્સ્ક્રાઇબ કરી શકો છો.';

  @override
  String get toplamAbonelik => 'કુલ સબ્સ્ક્રિપ્શન્સ';

  @override
  String get sizeOzelAvantajlar => 'તમારા વિશિષ્ટ લાભો:';

  @override
  String get bolumOkundu => 'પ્રકરણો વાંચ્યા';

  @override
  String get kararSorusu => 'નિર્ણય પ્રશ્ન';

  @override
  String get kararSorusuOrnek => 'દા.ત. શું સારાએ દરવાજો ખોલવો જોઈએ?';

  @override
  String get henuzAbonenizBulunmuyor =>
      'તમારી પાસે હજી સુધી કોઈ સબ્સ્ક્રાઇબર્સ નથી.';

  @override
  String get satinAlAction => 'ખરીદો';

  @override
  String get tumunuSatinAl => 'બધા પ્રકરણો ખરીદો';

  @override
  String get tumBolumleriTekSeferdeAc => 'એક સાથે બધા પ્રકરણો અનલૉક કરો';

  @override
  String get tumBolumlerAcildi => 'બધા પ્રકરણો અનલૉક થઈ ગયા! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'કિંમત સફળતાપૂર્વક અપડેટ થઈ! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'કસ્ટમ પ્રકરણ અને બલ્ક અનલૉક કિંમત સેટ કરો';

  @override
  String get yetersizBakiyeHata => 'અપૂરતું બેલેન્સ અથવા ભૂલ આવી.';

  @override
  String get readAction => 'વાંચો';

  @override
  String get inceleAction => 'જુઓ';

  @override
  String get yeniListeOlustur => 'નવી સૂચિ બનાવો';

  @override
  String get koleksiyonOlusturuldu => 'સંગ્રહ બનાવ્યો!';

  @override
  String get listeyiSil => 'સૂચિ કાઢી નાખો';

  @override
  String get listeSilindi => 'સૂચિ કાઢી નાખી.';

  @override
  String get inLibrary => 'લાઇબ્રેરીમાં';

  @override
  String get addToLibrary => 'લાઇબ્રેરીમાં ઉમેરો';

  @override
  String get harikaExclamation => 'સરસ!';

  @override
  String get abonelereSunulanAvantajlar => 'સબ્સ્ક્રાઇબર્સ માટે લાભો:';

  @override
  String get toplamAbone => 'કુલ સબ્સ્ક્રાઇબર્સ';

  @override
  String get communityNewsHeadline => 'સમુદાય ધબકારા';

  @override
  String get communityLiveBadge => 'લાઇવ';

  @override
  String communityUserJoined(String name) {
    return '$name Codex માં જોડાયા! સ્વાગત છે! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name તેમના પ્રથમ પુસ્તકનું પ્રકાશન કર્યું: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name એક નવી વાર્તા શેર કરી: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» અત્યારે ટ્રેન્ડિંગમાં છે! 🔥';
  }

  @override
  String get communityJustNow => 'હમણાં જ';

  @override
  String get communityViewAction => 'જુઓ';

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
  String get exploreSubtitle => 'વાર્તાઓ, વિશ્વો અને લેખકો શોધો';

  @override
  String get popularGenres => 'લોકપ્રિય શૈલીઓ';

  @override
  String get genresCountSuffix => 'શૈલીઓ';

  @override
  String get curatedBadge => 'પસંદ કરેલ';

  @override
  String get topTenBadge => 'ટોપ ૧૦';

  @override
  String get trendingRankBadge => 'ટ્રેન્ડિંગ';

  @override
  String get storyCountUnit => 'કૃતિઓ';

  @override
  String get codexOriginalBadge => 'CODEX મૂળ';

  @override
  String get newReleases => 'નવી રજૂઆતો';

  @override
  String get popularAuthors => 'લોકપ્રિય લેખકો';

  @override
  String get anonymousUser => 'અનામી';

  @override
  String get newBadge => 'નવું';

  @override
  String get chapterDecisionPoll => 'પ્રકરણના અંતે નિર્ણય પોલ';

  @override
  String get pollClosed => 'સમાપ્ત';

  @override
  String pollSubtitleDesc(int count) {
    return 'લેખક સૌથી વધુ મતોના આધારે આગલું પ્રકરણ લખી શકે છે • $count વોટ';
  }

  @override
  String pollVoteCount(int count) {
    return '$count વોટ';
  }

  @override
  String get endOfChapterPollTitle => 'પ્રકરણના અંતે નિર્ણય / અનુમાન પોલ';

  @override
  String get addEndOfChapterPoll => 'પ્રકરણના અંતે પોલ ઉમેરો';

  @override
  String get endOfChapterPollDesc =>
      'વાચકો પ્રકરણના અંતે વાર્તાના વિકલ્પો પર વોટ કરી શકે છે.';

  @override
  String get updateChapterAndPollDesc => 'ફેરફારો અને પોલ સેટિંગ્સ અપડેટ કરો.';

  @override
  String get pollBadge => 'પોલ';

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
