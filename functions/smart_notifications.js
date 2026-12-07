/**
 * Multilingual Smart Curiosity Notification Engine for Codex.
 * Generates high-CTR, curiosity-provoking, non-spammy story discovery push copy
 * across 16 primary languages (+ English fallback for all 60 app locales).
 */

const DEFAULT_TZ_OFFSET_BY_LANG = {
  tr: 180,
  az: 240,
  de: 60,
  fr: 60,
  es: 60,
  it: 60,
  nl: 60,
  pl: 60,
  ru: 180,
  ar: 180,
  pt: -180,
  id: 420,
  hi: 330,
  ja: 540,
  ko: 540,
  en: -300,
};

const TEMPLATES = {
  tr: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Hızla yükseliyor: «{title}»",
        body: "İlk bölümü açanlar elinden bırakamıyor — {author} kaleminden bu yeni hikayeye göz attın mı?",
      },
      {
        key: "mystery_hook",
        title: "🌙 «{title}» hikayesinde işler beklenmedik bir hal aldı...",
        body: "Okurlar son satırlarda şaşkına döndü. 3 dakikanı ayırıp ilk sayfasına bakmaya ne dersin?",
      },
      {
        key: "hidden_gem",
        title: "💎 Herkes keşfetmeden yakala: «{title}»",
        body: "Codex okurlarının gizli favorisi haline gelen bu yeni eseri henüz görmedin mi?",
      },
      {
        key: "fresh_drop",
        title: "⚡ Taze hikaye yayında: «{title}»",
        body: "{category} tutkunlarının yeni gözdesi! Bir kahve molasında bambaşka bir dünyaya dal.",
      },
      {
        key: "trending_buzz",
        title: "🔥 Bugün en çok «{title}» konuşuluyor",
        body: "Herkesin kütüphanesine eklediği bu hikayede seni bekleyen sürprizi keşfet.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Bazı hikayeler sadece sessizlikte okunur...",
        body: "Codex'te bugün yeni yazarlar ve merak uyandıran bölümler seni bekliyor.",
      },
      {
        title: "✨ Yeni bir dünya sadece tek dokunuş uzağında",
        body: "Bugün yayınlanan taze hikayelere göz at, yeni favorini ilk keşfeden sen ol.",
      },
      {
        title: "📖 Kısa bir mola, unutulmaz bir bölüm",
        body: "Okuma serini canlı tut — Codex'te sürükleyici yeni hikayeler eklendi.",
      },
    ],
  },
  en: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Rising fast on Codex: “{title}”",
        body: "Readers can't put chapter one down — have you discovered this new story by {author} yet?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Things just took an unexpected turn in “{title}”...",
        body: "Readers did not see that twist coming. Spare 3 minutes to peek at the opening lines?",
      },
      {
        key: "hidden_gem",
        title: "💎 Catch it before everyone else: “{title}”",
        body: "A hidden gem quietly becoming a reader favorite on Codex. Don't miss it.",
      },
      {
        key: "fresh_drop",
        title: "⚡ Fresh story just landed: “{title}”",
        body: "A brand-new pick for {category} fans — escape into another world on your next break.",
      },
      {
        key: "trending_buzz",
        title: "🔥 Everyone is talking about “{title}” today",
        body: "See why readers are adding this gripping story to their library right now.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Some stories are meant to be read after dusk...",
        body: "Fresh voices and gripping new chapters just arrived on Codex.",
      },
      {
        title: "✨ A brand-new world is one tap away",
        body: "Explore today's newest stories and be the first to find your next obsession.",
      },
      {
        title: "📖 A 5-minute break, an unforgettable chapter",
        body: "Keep your reading spark alive — new stories are waiting for you on Codex.",
      },
    ],
  },
  de: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Steigt rasant auf Codex: „{title}“",
        body: "Wer Kapitel 1 beginnt, kann nicht mehr aufhören — kennst du diese neue Geschichte von {author} schon?",
      },
      {
        key: "mystery_hook",
        title: "🌙 In „{title}“ nimmt alles eine unerwartete Wendung...",
        body: "Mit diesem Twist hat niemand gerechnet. 3 Minuten Zeit für die ersten Zeilen?",
      },
      {
        key: "hidden_gem",
        title: "💎 Entdecke es vor allen anderen: „{title}“",
        body: "Ein Geheimtipp, der gerade zum Liebling der Codex-Leser wird.",
      },
      {
        key: "fresh_drop",
        title: "⚡ Frisch erschienen: „{title}“",
        body: "Der neue Favorit für {category}-Fans — tauche in deiner Pause in eine neue Welt ein.",
      },
      {
        key: "trending_buzz",
        title: "🔥 Heute sprechen alle über „{title}“",
        body: "Entdecke, warum so viele Leser diese Geschichte gerade ihrer Bibliothek hinzufügen.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Manche Geschichten entfalten erst am Abend ihren Zauber...",
        body: "Neue Autoren und fesselnde Kapitel warten heute auf Codex auf dich.",
      },
      {
        title: "✨ Eine neue Welt ist nur einen Tipp entfernt",
        body: "Entdecke die frischesten Geschichten des Tages auf Codex.",
      },
    ],
  },
  es: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Subiendo como espuma: «{title}»",
        body: "Quienes abren el primer capítulo no pueden parar — ¿ya leíste lo nuevo de {author}?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Todo dio un giro inesperado en «{title}»...",
        body: "Los lectores quedaron sin palabras. ¿Tienes 3 minutos para descubrir por qué?",
      },
      {
        key: "hidden_gem",
        title: "💎 Descúbrela antes que nadie: «{title}»",
        body: "Una joya oculta que se está convirtiendo en la favorita de Codex.",
      },
      {
        key: "fresh_drop",
        title: "⚡ Nueva historia recién llegada: «{title}»",
        body: "Ideal para fans de {category}. Escapa a otro mundo en tu próximo descanso.",
      },
      {
        key: "trending_buzz",
        title: "🔥 Hoy todos hablan de «{title}»",
        body: "Descubre qué esconde la historia que todos están guardando en su biblioteca.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Hay historias que te atrapan desde la primera línea...",
        body: "Nuevos autores y capítulos llenos de misterio te esperan hoy en Codex.",
      },
      {
        title: "✨ Tu próxima lectura inolvidable ya está aquí",
        body: "Explora las historias recién publicadas hoy en Codex.",
      },
    ],
  },
  fr: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ En pleine ascension : « {title} »",
        body: "Impossible de lâcher le premier chapitre — as-tu découvert cette histoire de {author} ?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Rebondissement inattendu dans « {title} »...",
        body: "Les lecteurs ne l'ont pas vu venir. 3 minutes pour lire les premières lignes ?",
      },
      {
        key: "hidden_gem",
        title: "💎 À découvrir avant tout le monde : « {title} »",
        body: "Une pépite qui devient discrètement le coup de cœur des lecteurs de Codex.",
      },
      {
        key: "fresh_drop",
        title: "⚡ Nouvelle histoire disponible : « {title} »",
        body: "Un incontournable pour les fans de {category}. Évade-toi le temps d'une pause.",
      },
      {
        key: "trending_buzz",
        title: "🔥 Tout le monde parle de « {title} » aujourd'hui",
        body: "Découvre pourquoi cette histoire captive autant les lecteurs sur Codex.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Certaines histoires ne se lisent qu'à la tombée du jour...",
        body: "De nouvelles plumes et des chapitres captivants t'attendent sur Codex.",
      },
      {
        title: "✨ Un nouvel univers à portée de main",
        body: "Explore les nouveautés du jour et trouve ton prochain coup de cœur.",
      },
    ],
  },
  ar: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ قصة تصعد بسرعة: «{title}»",
        body: "من يبدأ الفصل الأول لا يستطيع التوقف — هل قرأت هذه القصة الجديدة من {author}؟",
      },
      {
        key: "mystery_hook",
        title: "🌙 حدث تحول غير متوقع في «{title}»...",
        body: "القراء تفاجؤوا بالنهاية! هل لديك 3 دقائق لاكتشاف السر؟",
      },
      {
        key: "hidden_gem",
        title: "💎 اكتشفها قبل الجميع: «{title}»",
        body: "جوهرة خفية أصبحت المفضلة لدى قراء Codex اليوم.",
      },
      {
        key: "fresh_drop",
        title: "⚡ قصة جديدة وصلت للتو: «{title}»",
        body: "اختيار رائع لعشاق {category} — انغمس في عالم جديد الآن.",
      },
      {
        key: "trending_buzz",
        title: "🔥 الجميع يتحدث عن «{title}» اليوم",
        body: "اكتشف لماذا يضيف القراء هذه القصة إلى مكتباتهم الآن.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ بعض القصص لا تُقرأ إلا في هدوء الليل...",
        body: "قصص جديدة وفصول مشوقة بانتظارك اليوم على Codex.",
      },
      {
        title: "✨ عالم جديد على بُعد لمسة واحدة",
        body: "تصفح أحدث القصص المنشورة اليوم واكتشف قصتك المفضلة القادمة.",
      },
    ],
  },
  ru: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Стремительно набирает популярность: «{title}»",
        body: "От первой главы невозможно оторваться — вы уже читали новинку от {author}?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Неожиданный поворот в истории «{title}»...",
        body: "Читатели не ожидали такой развязки. Заглянете на пару минут?",
      },
      {
        key: "hidden_gem",
        title: "💎 Успейте прочитать раньше всех: «{title}»",
        body: "Скрытая жемчужина, которая быстро становится любимицей читателей Codex.",
      },
      {
        key: "fresh_drop",
        title: "⚡ Свежая история уже на Codex: «{title}»",
        body: "Отличный выбор для любителей жанра {category}. Окунитесь в новый мир!",
      },
      {
        key: "trending_buzz",
        title: "🔥 Сегодня все обсуждают «{title}»",
        body: "Узнайте, почему эту историю прямо сейчас добавляют в библиотеки.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Есть истории, которые затягивают с первой строчки...",
        body: "Новые авторы и захватывающие главы уже ждут вас на Codex.",
      },
      {
        title: "✨ Новый мир в одном касании",
        body: "Откройте свежие истории дня и найдите своего нового фаворита.",
      },
    ],
  },
  pt: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Subindo rápido no Codex: “{title}”",
        body: "Quem abre o primeiro capítulo não consegue parar — já leu essa novidade de {author}?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Uma reviravolta inesperada em “{title}”...",
        body: "Os leitores ficaram chocados com o final. Tem 3 minutos para espiar?",
      },
      {
        key: "hidden_gem",
        title: "💎 Descubra antes de todo mundo: “{title}”",
        body: "Uma joia escondida que está conquistando os leitores do Codex.",
      },
      {
        key: "fresh_drop",
        title: "⚡ Nova história no ar: “{title}”",
        body: "Perfeita para fãs de {category} — mergulhe em outro mundo agora.",
      },
      {
        key: "trending_buzz",
        title: "🔥 Todo mundo está falando de “{title}” hoje",
        body: "Veja por que tantos leitores estão salvando essa história na biblioteca.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Algumas histórias prendem você desde a primeira frase...",
        body: "Novos autores e capítulos envolventes esperam por você hoje no Codex.",
      },
    ],
  },
  it: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ In rapida ascesa su Codex: «{title}»",
        body: "Chi inizia il primo capitolo non riesce a smettere — hai già letto questa storia di {author}?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Colpo di scena inatteso in «{title}»...",
        body: "I lettori sono rimasti senza fiato. Hai 3 minuti per leggere le prime righe?",
      },
      {
        key: "hidden_gem",
        title: "💎 Scoprila prima di tutti: «{title}»",
        body: "Una perla nascosta che sta conquistando i lettori di Codex.",
      },
      {
        key: "trending_buzz",
        title: "🔥 Oggi tutti parlano di «{title}»",
        body: "Scopri perché questa storia sta entrando in tantissime librerie.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Alcune storie ti catturano fin dalla prima pagina...",
        body: "Nuovi autori e capitoli avvincenti ti aspettano oggi su Codex.",
      },
    ],
  },
  az: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Sürətlə yüksəlir: «{title}»",
        body: "İlk bölümü açanlar əlindən buraxa bilmir — {author} qələmindən bu yeni hekayəyə baxdın?",
      },
      {
        key: "mystery_hook",
        title: "🌙 «{title}» hekayəsində gözlənilməz dönüş...",
        body: "Oxucular son sətirlərdə təəccübləndi. 3 dəqiqə ayırıb ilk səhifəyə baxmağa nə deyirsən?",
      },
      {
        key: "hidden_gem",
        title: "💎 Hamıdan əvvəl kəşf et: «{title}»",
        body: "Codex oxucularının gizli favorisinə çevrilən bu yeni əsəri qaçırma.",
      },
      {
        key: "trending_buzz",
        title: "🔥 Bu gün ən çox «{title}» danışılır",
        body: "Hər kəsin kitabxanasına əlavə etdiyi bu hekayədəki sirri kəşf et.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Bəzi hekayələr yalnız səssizlikdə oxunur...",
        body: "Codex-də bu gün yeni müəlliflər və maraqlı bölümlər səni gözləyir.",
      },
    ],
  },
  id: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Sedang naik daun di Codex: “{title}”",
        body: "Pembaca tidak bisa berhenti sejak bab pertama — sudah baca karya baru {author} ini?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Kejutan tak terduga di “{title}”...",
        body: "Plot twist-nya bikin pembaca terpana. Luangkan 3 menit untuk mengintip bab awalnya?",
      },
      {
        key: "hidden_gem",
        title: "💎 Temukan sebelum viral: “{title}”",
        body: "Cerita baru yang diam-diam jadi favorit pembaca Codex hari ini.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Ada cerita yang membuatmu lupa waktu...",
        body: "Penulis baru dan bab seru sudah menantimu hari ini di Codex.",
      },
    ],
  },
  ja: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ 今急上昇中の作品：『{title}』",
        body: "第1話から止まらないと話題 — {author}の最新ストーリーをチェックしましたか？",
      },
      {
        key: "mystery_hook",
        title: "🌙 『{title}』で予想外の展開が…",
        body: "読者を驚かせたラスト。3分だけ最初のページを覗いてみませんか？",
      },
      {
        key: "hidden_gem",
        title: "💎 話題になる前に先取り：『{title}』",
        body: "Codex読者の間で密かに人気が広がっている新作をお見逃しなく。",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ 静かな夜に読みたくなる物語があります…",
        body: "新しい作家と心躍る最新話がCodexに届いています。",
      },
    ],
  },
  ko: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ 지금 급상승 중인 이야기: 〈{title}〉",
        body: "첫 화부터 손에서 놓을 수 없대요 — {author} 작가의 신작을 확인해 보셨나요?",
      },
      {
        key: "mystery_hook",
        title: "🌙 〈{title}〉에서 예상치 못한 반전이...",
        body: "독자들을 놀라게 한 전개! 잠깐 3분만 첫 페이지를 열어볼까요?",
      },
      {
        key: "hidden_gem",
        title: "💎 모두가 알기 전에 먼저 만나보세요: 〈{title}〉",
        body: "Codex 독자들 사이에서 조용히 입소문 난 숨은 명작입니다.",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ 첫 문장부터 빠져드는 새로운 이야기가 도착했어요",
        body: "오늘 Codex에 올라온 신선한 작품과 흥미진진한 에피소드를 만나보세요.",
      },
    ],
  },
  hi: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Codex पर तेज़ी से लोकप्रिय हो रही है: “{title}”",
        body: "पहला अध्याय पढ़ते ही रुकना मुश्किल है — क्या आपने {author} की यह नई कहानी पढ़ी?",
      },
      {
        key: "mystery_hook",
        title: "🌙 “{title}” में आया एक चौंकाने वाला मोड़...",
        body: "पाठक हैरान रह गए! क्या आप 3 मिनट निकालकर पहली झलक देखना चाहेंगे?",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ कुछ कहानियाँ पहली ही पंक्ति से बांध लेती हैं...",
        body: "Codex पर आज नए लेखक और रोमांचक अध्याय आपका इंतज़ार कर रहे हैं।",
      },
    ],
  },
  nl: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Snel stijgend op Codex: ‘{title}’",
        body: "Lezers kunnen hoofdstuk één niet wegleggen — heb je dit nieuwe verhaal van {author} al ontdekt?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Onverwachte wending in ‘{title}’...",
        body: "Die plotwending zag niemand aankomen. 3 minuten voor de eerste pagina?",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Sommige verhalen grijpen je vanaf de eerste zin...",
        body: "Nieuwe auteurs en meeslepende hoofdstukken wachten vandaag op je op Codex.",
      },
    ],
  },
  pl: {
    storyHooks: [
      {
        key: "rising_story",
        title: "✨ Szybko zyskuje popularność: „{title}”",
        body: "Od pierwszego rozdziału nie można się oderwać — znasz już tę nową historię od {author}?",
      },
      {
        key: "mystery_hook",
        title: "🌙 Nieoczekiwany zwrot akcji w „{title}”...",
        body: "Czytelnicy byli w szoku. Masz 3 minuty na pierwsze strony?",
      },
    ],
    generalHooks: [
      {
        title: "🕯️ Są historie, które wciągają od pierwszego zdania...",
        body: "Nowi autorzy i wciągające rozdziały czekają dziś na Ciebie na Codex.",
      },
    ],
  },
};

function normalizeLang(rawLang) {
  const clean = String(rawLang || "tr").trim().toLowerCase().split(/[-_]/)[0];
  return clean || "tr";
}

function getTemplatePack(rawLang) {
  const lang = normalizeLang(rawLang);
  return {
    lang,
    pack: TEMPLATES[lang] || TEMPLATES.en,
  };
}

/**
 * Estimates user's local hour (0-23) using stored timezoneOffsetMinutes or language fallback.
 * Note: Dart's DateTime.now().timeZoneOffset.inMinutes is positive east of UTC (e.g. TR = +180).
 */
function getUserLocalHour(userData, nowMs = Date.now()) {
  const lang = normalizeLang(userData?.deviceLanguage || userData?.language || "tr");
  let offsetMin = Number(userData?.timezoneOffsetMinutes);
  if (!Number.isFinite(offsetMin) || offsetMin < -720 || offsetMin > 840) {
    offsetMin = DEFAULT_TZ_OFFSET_BY_LANG[lang] ?? 0;
  }
  const localDate = new Date(nowMs + offsetMin * 60 * 1000);
  return localDate.getUTCHours();
}

function isWithinPrimeWindow(localHour) {
  return localHour >= 11 && localHour <= 22;
}

/**
 * Picks a fresh, curiosity-inducing story & localized copy for a specific user.
 * @param {object} params Selection inputs.
 * @return {object} Ready notification payload.
 */
function buildSmartNotificationForUser({
  uid,
  userData,
  candidateStories = [],
  seedNumber = 0,
}) {
  const rawLang = userData?.deviceLanguage || userData?.language || "tr";
  const {lang, pack} = getTemplatePack(rawLang);
  const seenIds = new Set(
      Array.isArray(userData?.lastSmartPushStoryIds) ?
        userData.lastSmartPushStoryIds.map((x) => String(x)) :
        [],
  );

  // Filter out user's own stories and recently pitched stories
  const eligible = candidateStories.filter((s) => {
    if (!s || !s.id || !s.title) return false;
    if (s.authorId && s.authorId === uid) return false;
    return !seenIds.has(String(s.id));
  });

  // Fallback to non-own stories if user has seen all current candidates
  const pool = eligible.length > 0 ?
    eligible :
    candidateStories.filter((s) => s && s.id && s.title && s.authorId !== uid);

  // Deterministic pseudo-random per user + wave so users don't all get identical text
  let hash = Math.abs(Number(seedNumber) || 0);
  for (let i = 0; i < uid.length; i++) {
    hash = ((hash << 5) - hash + uid.charCodeAt(i)) | 0;
  }
  const positiveHash = Math.abs(hash);

  if (pool.length > 0) {
    const story = pool[positiveHash % pool.length];
    const hooks = pack.storyHooks || TEMPLATES.en.storyHooks;
    const hook = hooks[(positiveHash >> 3) % hooks.length];

    const safeTitle = String(story.title || "").trim().slice(0, 68);
    const safeAuthor = String(story.authorName || "Codex").trim().slice(0, 36) || "Codex";
    const safeCategory = Array.isArray(story.categories) && story.categories.length > 0 ?
      String(story.categories[0]).trim() :
      (lang === "tr" ? "Kurgu" : "Fiction");

    const title = hook.title
        .replace(/\{title\}/g, safeTitle)
        .replace(/\{author\}/g, safeAuthor)
        .replace(/\{category\}/g, safeCategory);
    const body = hook.body
        .replace(/\{title\}/g, safeTitle)
        .replace(/\{author\}/g, safeAuthor)
        .replace(/\{category\}/g, safeCategory);

    return {
      lang,
      templateKey: hook.key,
      type: "smart_discovery",
      title,
      body,
      storyId: String(story.id),
      storyTitle: safeTitle,
      storyImg: String(story.coverUrl || story.imageUrl || ""),
    };
  }

  const generalHooks = pack.generalHooks || TEMPLATES.en.generalHooks;
  const general = generalHooks[positiveHash % generalHooks.length];
  return {
    lang,
    templateKey: "general_curiosity",
    type: "smart_discovery",
    title: general.title,
    body: general.body,
    storyId: "",
    storyTitle: "",
    storyImg: "",
  };
}

module.exports = {
  normalizeLang,
  getTemplatePack,
  getUserLocalHour,
  isWithinPrimeWindow,
  buildSmartNotificationForUser,
};
