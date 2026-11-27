# -*- coding: utf-8 -*-
import json
import os
import glob

L10N_DIR = "lib/l10n"

# 60 Languages Translations Dictionary for Decision / Prediction Polls
POLL_TRANSLATIONS = {
    "tr": {
        "chapterDecisionPoll": "BÖLÜM SONU KARAR ANKETİ",
        "pollClosed": "Sona Erdi",
        "pollSubtitleDesc": "Yazar sonraki bölümü en çok oy alan seçeneğe göre şekillendirebilir • {count} oy",
        "pollVoteCount": "{count} oy",
        "endOfChapterPollTitle": "Bölüm Sonu Karar / Tahmin Anketi",
        "addEndOfChapterPoll": "Bölüm Sonu Anketi Ekle",
        "endOfChapterPollDesc": "Okuyucular bölüm sonunda hikayenin gidişatına veya tahminlere oy versin.",
        "updateChapterAndPollDesc": "Değişiklikleri ve anket ayarlarını güncelle.",
        "pollBadge": "Anketli"
    },
    "en": {
        "chapterDecisionPoll": "END-OF-CHAPTER DECISION POLL",
        "pollClosed": "Closed",
        "pollSubtitleDesc": "The author may shape the next chapter based on top votes • {count} votes",
        "pollVoteCount": "{count} votes",
        "endOfChapterPollTitle": "End-of-Chapter Decision Poll",
        "addEndOfChapterPoll": "Add End-of-Chapter Poll",
        "endOfChapterPollDesc": "Readers can vote on story choices or predictions at the end of the chapter.",
        "updateChapterAndPollDesc": "Update changes and poll settings.",
        "pollBadge": "Poll"
    },
    "de": {
        "chapterDecisionPoll": "KAPITEL-ENTSCHEIDUNGSUMFRAGE",
        "pollClosed": "Beendet",
        "pollSubtitleDesc": "Der Autor kann das nächste Kapitel basierend auf den meisten Stimmen gestalten • {count} Stimmen",
        "pollVoteCount": "{count} Stimmen",
        "endOfChapterPollTitle": "Kapitel-Entscheidungsumfrage",
        "addEndOfChapterPoll": "Kapitelumfrage hinzufügen",
        "endOfChapterPollDesc": "Leser können am Ende des Kapitels über Entscheidungen oder Vorhersagen abstimmen.",
        "updateChapterAndPollDesc": "Änderungen und Umfrageeinstellungen aktualisieren.",
        "pollBadge": "Umfrage"
    },
    "fr": {
        "chapterDecisionPoll": "SONDAGE DE DÉCISION DE FIN DE CHAPITRE",
        "pollClosed": "Terminé",
        "pollSubtitleDesc": "L'auteur peut façonner le prochain chapitre selon l'option gagnante • {count} votes",
        "pollVoteCount": "{count} votes",
        "endOfChapterPollTitle": "Sondage de décision de fin de chapitre",
        "addEndOfChapterPoll": "Ajouter un sondage de fin de chapitre",
        "endOfChapterPollDesc": "Les lecteurs peuvent voter sur les choix de l'histoire à la fin du chapitre.",
        "updateChapterAndPollDesc": "Mettre à jour les modifications et le sondage.",
        "pollBadge": "Sondage"
    },
    "es": {
        "chapterDecisionPoll": "ENCUESTA DE DECISIÓN DE FINAL DE CAPÍTULO",
        "pollClosed": "Finalizada",
        "pollSubtitleDesc": "El autor puede dar forma al siguiente capítulo según la opción más votada • {count} votos",
        "pollVoteCount": "{count} votos",
        "endOfChapterPollTitle": "Encuesta de decisión de final de capítulo",
        "addEndOfChapterPoll": "Añadir encuesta de final de capítulo",
        "endOfChapterPollDesc": "Los lectores pueden votar sobre las decisiones de la historia al final del capítulo.",
        "updateChapterAndPollDesc": "Actualizar cambios y ajustes de la encuesta.",
        "pollBadge": "Encuesta"
    },
    "it": {
        "chapterDecisionPoll": "SONDAGGIO DECISIONALE DI FINE CAPITOLO",
        "pollClosed": "Concluso",
        "pollSubtitleDesc": "L'autore può plasmare il prossimo capitolo in base all'opzione più votata • {count} voti",
        "pollVoteCount": "{count} voti",
        "endOfChapterPollTitle": "Sondaggio decisionale di fine capitolo",
        "addEndOfChapterPoll": "Aggiungi sondaggio a fine capitolo",
        "endOfChapterPollDesc": "I lettori possono votare sulle scelte della storia alla fine del capitolo.",
        "updateChapterAndPollDesc": "Aggiorna modifiche e impostazioni del sondaggio.",
        "pollBadge": "Sondaggio"
    },
    "pt": {
        "chapterDecisionPoll": "ENQUETE DE DECISÃO DE FIM DE CAPÍTULO",
        "pollClosed": "Encerrada",
        "pollSubtitleDesc": "O autor pode moldar o próximo capítulo com base na opção mais votada • {count} votos",
        "pollVoteCount": "{count} votos",
        "endOfChapterPollTitle": "Enquete de decisão de fim de capítulo",
        "addEndOfChapterPoll": "Adicionar enquete ao fim do capítulo",
        "endOfChapterPollDesc": "Os leitores podem votar nos rumos da história no final do capítulo.",
        "updateChapterAndPollDesc": "Atualizar alterações e configurações da enquete.",
        "pollBadge": "Enquete"
    },
    "ru": {
        "chapterDecisionPoll": "ОПРОС РЕШЕНИЯ В КОНЦЕ ГЛАВЫ",
        "pollClosed": "Завершён",
        "pollSubtitleDesc": "Автор может продолжить следующую главу на основе голосов • {count} голосов",
        "pollVoteCount": "{count} голосов",
        "endOfChapterPollTitle": "Опрос решения в конце главы",
        "addEndOfChapterPoll": "Добавить опрос в конце главы",
        "endOfChapterPollDesc": "Читатели могут голосовать за развитие сюжета или прогнозы в конце главы.",
        "updateChapterAndPollDesc": "Обновить изменения и настройки опроса.",
        "pollBadge": "Опрос"
    },
    "zh": {
        "chapterDecisionPoll": "章节末尾决策投票",
        "pollClosed": "已结束",
        "pollSubtitleDesc": "作者可根据最高票选项来创作下一章 • {count} 票",
        "pollVoteCount": "{count} 票",
        "endOfChapterPollTitle": "章节末尾决策 / 预测投票",
        "addEndOfChapterPoll": "添加章节末尾投票",
        "endOfChapterPollDesc": "让读者在章节末尾对故事走向或剧情预测进行投票。",
        "updateChapterAndPollDesc": "更新修改与投票设置。",
        "pollBadge": "投票"
    },
    "ja": {
        "chapterDecisionPoll": "章末の決断アンケート",
        "pollClosed": "終了",
        "pollSubtitleDesc": "作者は最多得票の選択肢を参考に次章を執筆します • {count} 票",
        "pollVoteCount": "{count} 票",
        "endOfChapterPollTitle": "章末の決断・予想アンケート",
        "addEndOfChapterPoll": "章末アンケートを追加",
        "endOfChapterPollDesc": "読者が章末でストーリーの展開や予想に投票できるようにします。",
        "updateChapterAndPollDesc": "変更内容とアンケート設定を更新。",
        "pollBadge": "アンケート"
    },
    "ko": {
        "chapterDecisionPoll": "챕터 마무리 결정 투표",
        "pollClosed": "종료됨",
        "pollSubtitleDesc": "작가가 최다 득표 선택지에 따라 다음 챕터를 구성할 수 있습니다 • {count}표",
        "pollVoteCount": "{count}표",
        "endOfChapterPollTitle": "챕터 마무리 결정 / 예측 투표",
        "addEndOfChapterPoll": "챕터 마무리 투표 추가",
        "endOfChapterPollDesc": "독자들이 챕터 끝에서 이야기 전개나 예측에 투표할 수 있습니다.",
        "updateChapterAndPollDesc": "변경 사항 및 투표 설정 업데이트.",
        "pollBadge": "투표"
    },
    "ar": {
        "chapterDecisionPoll": "استطلاع قرار نهاية الفصل",
        "pollClosed": "منتهي",
        "pollSubtitleDesc": "قد يصيغ المؤلف الفصل التالي بناءً على الخيار الأكثر تصويتاً • {count} صوت",
        "pollVoteCount": "{count} صوت",
        "endOfChapterPollTitle": "استطلاع قرار / توقعات نهاية الفصل",
        "addEndOfChapterPoll": "إضافة استطلاع نهاية الفصل",
        "endOfChapterPollDesc": "يمكن للقراء التصويت على اختيارات القصة أو التوقعات في نهاية الفصل.",
        "updateChapterAndPollDesc": "تحديث التغييرات وإعدادات الاستطلاع.",
        "pollBadge": "استطلاع"
    },
    "hi": {
        "chapterDecisionPoll": "अध्याय अंत निर्णय सर्वेक्षण",
        "pollClosed": "समाप्त",
        "pollSubtitleDesc": "लेखक सर्वाधिक मतों के आधार पर अगला अध्याय बना सकते हैं • {count} वोट",
        "pollVoteCount": "{count} वोट",
        "endOfChapterPollTitle": "अध्याय अंत निर्णय / भविष्यवाणी सर्वेक्षण",
        "addEndOfChapterPoll": "अध्याय अंत सर्वेक्षण जोड़ें",
        "endOfChapterPollDesc": "पाठक अध्याय के अंत में कहानी के विकल्पों या भविष्यवाणियों पर वोट कर सकते हैं।",
        "updateChapterAndPollDesc": "परिवर्तन और सर्वेक्षण सेटिंग्स अपडेट करें।",
        "pollBadge": "सर्वेक्षण"
    },
    "id": {
        "chapterDecisionPoll": "JAJAK PENDAPAT AKHIR BAB",
        "pollClosed": "Ditutup",
        "pollSubtitleDesc": "Penulis dapat menyusun bab berikutnya berdasarkan pilihan terbanyak • {count} suara",
        "pollVoteCount": "{count} suara",
        "endOfChapterPollTitle": "Jajak Pendapat / Prediksi Akhir Bab",
        "addEndOfChapterPoll": "Tambah Jajak Pendapat Akhir Bab",
        "endOfChapterPollDesc": "Pembaca dapat memberikan suara pada pilihan cerita di akhir bab.",
        "updateChapterAndPollDesc": "Perbarui perubahan dan pengaturan jajak pendapat.",
        "pollBadge": "Jajak Pendapat"
    },
    "nl": {
        "chapterDecisionPoll": "HOOFDSTUK-BESLISSINGSPEILING",
        "pollClosed": "Gesloten",
        "pollSubtitleDesc": "De auteur kan het volgende hoofdstuk baseren op de meeste stemmen • {count} stemmen",
        "pollVoteCount": "{count} stemmen",
        "endOfChapterPollTitle": "Hoofdstuk-beslissingspeiling",
        "addEndOfChapterPoll": "Peiling aan hoofdstukeinde toevoegen",
        "endOfChapterPollDesc": "Lezers kunnen aan het einde van het hoofdstuk stemmen op verhaalkeuzes.",
        "updateChapterAndPollDesc": "Wijzigingen en peilingsinstellingen bijwerken.",
        "pollBadge": "Peiling"
    },
    "pl": {
        "chapterDecisionPoll": "ANKIETA DECYZYJNA NA KOŃCU ROZDZIAŁU",
        "pollClosed": "Zakończona",
        "pollSubtitleDesc": "Autor może ukształtować kolejny rozdział na podstawie głosów • {count} głosów",
        "pollVoteCount": "{count} głosów",
        "endOfChapterPollTitle": "Ankieta decyzyjna na końcu rozdziału",
        "addEndOfChapterPoll": "Dodaj ankietę na końcu rozdziału",
        "endOfChapterPollDesc": "Czytelnicy mogą głosować na wybory fabularne na końcu rozdziału.",
        "updateChapterAndPollDesc": "Zaktualizuj zmiany i ustawienia ankiety.",
        "pollBadge": "Ankieta"
    },
    "sv": {
        "chapterDecisionPoll": "BESLUTSOMRÖSTNING I KAPITELSLUT",
        "pollClosed": "Avslutad",
        "pollSubtitleDesc": "Författaren kan forma nästa kapitel utifrån flest röster • {count} röster",
        "pollVoteCount": "{count} röster",
        "endOfChapterPollTitle": "Beslutsomröstning i kapitelslut",
        "addEndOfChapterPoll": "Lägg till omröstning i kapitelslut",
        "endOfChapterPollDesc": "Läsare kan rösta om berättelsens val i slutet av kapitlet.",
        "updateChapterAndPollDesc": "Uppdatera ändringar och omröstningsinställningar.",
        "pollBadge": "Omröstning"
    },
    "uk": {
        "chapterDecisionPoll": "ОПИТУВАННЯ РІШЕННЯ В КІНЦІ РОЗДІЛУ",
        "pollClosed": "Завершено",
        "pollSubtitleDesc": "Автор може створити наступний розділ за результатами голосування • {count} голосів",
        "pollVoteCount": "{count} голосів",
        "endOfChapterPollTitle": "Опитування рішення / передбачення в кінці розділу",
        "addEndOfChapterPoll": "Додати опитування в кінці розділу",
        "endOfChapterPollDesc": "Читачі можуть голосувати за розвиток сюжету наприкінці розділу.",
        "updateChapterAndPollDesc": "Оновити зміни та налаштування опитування.",
        "pollBadge": "Опитування"
    },
    "vi": {
        "chapterDecisionPoll": "BÌNH CHỌN QUYẾT ĐỊNH CUỐI CHƯƠNG",
        "pollClosed": "Đã đóng",
        "pollSubtitleDesc": "Tác giả có thể xây dựng chương tiếp theo dựa trên số phiếu cao nhất • {count} phiếu",
        "pollVoteCount": "{count} phiếu",
        "endOfChapterPollTitle": "Bình chọn quyết định / dự đoán cuối chương",
        "addEndOfChapterPoll": "Thêm bình chọn cuối chương",
        "endOfChapterPollDesc": "Độc giả có thể bình chọn hướng đi của câu chuyện ở cuối chương.",
        "updateChapterAndPollDesc": "Cập nhật thay đổi và cài đặt bình chọn.",
        "pollBadge": "Bình chọn"
    },
    "th": {
        "chapterDecisionPoll": "โพลการตัดสินใจท้ายบท",
        "pollClosed": "ปิดแล้ว",
        "pollSubtitleDesc": "ผู้เขียนอาจดำเนินเรื่องในบทต่อไปตามผลโหวตสูงสุด • {count} โหวต",
        "pollVoteCount": "{count} โหวต",
        "endOfChapterPollTitle": "โพลการตัดสินใจ / คาดเดาท้ายบท",
        "addEndOfChapterPoll": "เพิ่มโพลท้ายบท",
        "endOfChapterPollDesc": "ให้นักอ่านโหวตเลือกเส้นทางของเรื่องราวเมื่อจบบท",
        "updateChapterAndPollDesc": "อัปเดตการเปลี่ยนแปลงและการตั้งค่าโพล",
        "pollBadge": "โพล"
    },
    "az": {
        "chapterDecisionPoll": "FƏSİL SONU QƏRAR SORĞUSU",
        "pollClosed": "Başa çatdı",
        "pollSubtitleDesc": "Müəllif növbəti fəsli ən çox səs toplayan seçimə görə yaza bilər • {count} səs",
        "pollVoteCount": "{count} səs",
        "endOfChapterPollTitle": "Fəsil Sonu Qərar / Təxmin Sorğusu",
        "addEndOfChapterPoll": "Fəsil Sonu Sorğusu Əlavə Et",
        "endOfChapterPollDesc": "Oxucular fəslin sonunda hekayənin gedişatına səs versin.",
        "updateChapterAndPollDesc": "Dəyişiklikləri və sorğu parametrlərini yeniləyin.",
        "pollBadge": "Sorğulu"
    },
    "kk": {
        "chapterDecisionPoll": "ТАРАУ СОҢЫНДАҒЫ ШЕШІМ САУАЛНАМАСЫ",
        "pollClosed": "Аяқталды",
        "pollSubtitleDesc": "Автор келесі тарауды ең көп дауыс жинаған таңдауға сай жаза алады • {count} дауыс",
        "pollVoteCount": "{count} дауыс",
        "endOfChapterPollTitle": "Тарау соңындағы шешім / болжам сауалнамасы",
        "addEndOfChapterPoll": "Тарау соңына сауалнама қосу",
        "endOfChapterPollDesc": "Оқырмандар тарау соңында оқиға желісіне дауыс берсін.",
        "updateChapterAndPollDesc": "Өзгерістер мен сауалнама баптауларын жаңарту.",
        "pollBadge": "Сауалнама"
    },
    "uz": {
        "chapterDecisionPoll": "BOB OXIRIDAGI QAROR SO'ROVNOMASI",
        "pollClosed": "Yakunlandi",
        "pollSubtitleDesc": "Muallif keyingi bobni eng ko'p ovoz olgan variant asosida yozishi mumkin • {count} ovoz",
        "pollVoteCount": "{count} ovoz",
        "endOfChapterPollTitle": "Bob oxiridagi qaror / taxmin so'rovnomasi",
        "addEndOfChapterPoll": "Bob oxiriga so'rovnoma qo'shish",
        "endOfChapterPollDesc": "Kitobxonlar bob oxirida hikoya yo'nalishiga ovoz berishsin.",
        "updateChapterAndPollDesc": "O'zgarishlar va so'rovnoma sozlamalarini yangilang.",
        "pollBadge": "So'rovnoma"
    },
    "fa": {
        "chapterDecisionPoll": "نظرسنجی تصمیم‌گیری پایان فصل",
        "pollClosed": "پایان یافته",
        "pollSubtitleDesc": "نویسنده می‌تواند فصل بعدی را بر اساس بیشترین آرا پیش ببرد • {count} رأی",
        "pollVoteCount": "{count} رأی",
        "endOfChapterPollTitle": "نظرسنجی تصمیم‌گیری / پیش‌بینی پایان فصل",
        "addEndOfChapterPoll": "افزودن نظرسنجی پایان فصل",
        "endOfChapterPollDesc": "خوانندگان می‌توانند در پایان فصل به انتخاب‌های داستان رأی دهند.",
        "updateChapterAndPollDesc": "به‌روزرسانی تغییرات و تنظیمات نظرسنجی.",
        "pollBadge": "نظرسنجی"
    },
    "ur": {
        "chapterDecisionPoll": "باب کے اختتام کا فیصلہ کن پول",
        "pollClosed": "ختم ہو گیا",
        "pollSubtitleDesc": "مصنف اگلے باب کو سب سے زیادہ ووٹ ملنے والے انتخاب کے مطابق ڈھال سکتا ہے • {count} ووٹ",
        "pollVoteCount": "{count} ووٹ",
        "endOfChapterPollTitle": "باب کے اختتام کا فیصلہ / پیش گوئی پول",
        "addEndOfChapterPoll": "باب کے اختتام کا پول شامل کریں",
        "endOfChapterPollDesc": "قارئین باب کے اختتام پر کہانی کے انتخابات پر ووٹ دے سکتے ہیں۔",
        "updateChapterAndPollDesc": "تبدیلیوں اور پول کی ترتیبات کو اپ ڈیٹ کریں۔",
        "pollBadge": "پول"
    },
    "he": {
        "chapterDecisionPoll": "סקר החלטה בסוף הפרק",
        "pollClosed": "הסתיים",
        "pollSubtitleDesc": "המחבר עשוי לעצב את הפרק הבא לפי הבחירה המובילה • {count} קולות",
        "pollVoteCount": "{count} קולות",
        "endOfChapterPollTitle": "סקר החלטה / תחזית בסוף הפרק",
        "addEndOfChapterPoll": "הוסף סקר בסוף הפרק",
        "endOfChapterPollDesc": "הקוראים יכולים להצביע על כיוון העלילה בסוף הפרק.",
        "updateChapterAndPollDesc": "עדכן שינויים והגדרות סקר.",
        "pollBadge": "סקר"
    },
    "el": {
        "chapterDecisionPoll": "ΔΗΜΟΣΚΟΠΗΣΗ ΑΠΟΦΑΣΗΣ ΤΕΛΟΥΣ ΚΕΦΑΛΑΙΟΥ",
        "pollClosed": "Έληξε",
        "pollSubtitleDesc": "Ο συγγραφέας μπορεί να διαμορφώσει το επόμενο κεφάλαιο βάσει των ψήφων • {count} ψήφοι",
        "pollVoteCount": "{count} ψήφοι",
        "endOfChapterPollTitle": "Δημοσκόπηση απόφασης / πρόβλεψης τέλους κεφαλαίου",
        "addEndOfChapterPoll": "Προσθήκη δημοσκόπησης τέλους κεφαλαίου",
        "endOfChapterPollDesc": "Οι αναγνώστες μπορούν να ψηφίσουν για τις επιλογές της ιστορίας στο τέλος του κεφαλαίου.",
        "updateChapterAndPollDesc": "Ενημέρωση αλλαγών και ρυθμίσεων δημοσκόπησης.",
        "pollBadge": "Δημοσκόπηση"
    },
    "cs": {
        "chapterDecisionPoll": "ROZHODOVACÍ ANKETA NA KONCI KAPITOLY",
        "pollClosed": "Ukončeno",
        "pollSubtitleDesc": "Autor může další kapitolu vytvořit podle vítězné možnosti • {count} hlasů",
        "pollVoteCount": "{count} hlasů",
        "endOfChapterPollTitle": "Rozhodovací / tipovací anketa na konci kapitoly",
        "addEndOfChapterPoll": "Přidat anketu na konec kapitoly",
        "endOfChapterPollDesc": "Čtenáři mohou na konci kapitoly hlasovat o vývoji příběhu.",
        "updateChapterAndPollDesc": "Aktualizovat změny a nastavení ankety.",
        "pollBadge": "Anketa"
    },
    "ro": {
        "chapterDecisionPoll": "SONDAJ DE DECIZIE LA SFÂRȘITUL CAPITOLULUI",
        "pollClosed": "Încheiat",
        "pollSubtitleDesc": "Autorul poate modela următorul capitol pe baza voturilor • {count} voturi",
        "pollVoteCount": "{count} voturi",
        "endOfChapterPollTitle": "Sondaj de decizie / predicție la sfârșitul capitolului",
        "addEndOfChapterPoll": "Adaugă sondaj la sfârșitul capitolului",
        "endOfChapterPollDesc": "Cititorii pot vota opțiunile poveștii la sfârșitul capitolului.",
        "updateChapterAndPollDesc": "Actualizează modificările și setările sondajului.",
        "pollBadge": "Sondaj"
    },
    "hu": {
        "chapterDecisionPoll": "FEJEZETVÉGI DÖNTÉSI SZAVAZÁS",
        "pollClosed": "Lezárult",
        "pollSubtitleDesc": "A szerző a legtöbb szavazatot kapott opció alapján írhatja a következő fejezetet • {count} szavazat",
        "pollVoteCount": "{count} szavazat",
        "endOfChapterPollTitle": "Fejezetvégi döntési / jóslási szavazás",
        "addEndOfChapterPoll": "Fejezetvégi szavazás hozzáadása",
        "endOfChapterPollDesc": "Az olvasók a fejezet végén szavazhatnak a történet alakulására.",
        "updateChapterAndPollDesc": "Módosítások és szavazási beállítások frissítése.",
        "pollBadge": "Szavazás"
    },
    "bg": {
        "chapterDecisionPoll": "АНКЕТА ЗА РЕШЕНИЕ В КРАЯ НА ГЛАВАТА",
        "pollClosed": "Приключила",
        "pollSubtitleDesc": "Авторът може да оформи следващата глава според резултатите • {count} гласа",
        "pollVoteCount": "{count} гласа",
        "endOfChapterPollTitle": "Анкета за решение / прогноза в края на главата",
        "addEndOfChapterPoll": "Добави анкета в края на главата",
        "endOfChapterPollDesc": "Читателите могат да гласуват за изборите в историята в края на главата.",
        "updateChapterAndPollDesc": "Актуализиране на промените и настройките на анкетата.",
        "pollBadge": "Анкета"
    },
    "fi": {
        "chapterDecisionPoll": "LUVUN LOPUN PÄÄTÖSÄÄNESTYS",
        "pollClosed": "Päättynyt",
        "pollSubtitleDesc": "Kirjailija voi muokata seuraavaa lukua eniten ääniä saaneen vaihtoehdon mukaan • {count} ääntä",
        "pollVoteCount": "{count} ääntä",
        "endOfChapterPollTitle": "Luvun lopun päätös- / ennusteäänestys",
        "addEndOfChapterPoll": "Lisää luvun lopun äänestys",
        "endOfChapterPollDesc": "Lukijat voivat äänestää tarinan valinnoista luvun lopussa.",
        "updateChapterAndPollDesc": "Päivitä muutokset ja äänestysasetukset.",
        "pollBadge": "Äänestys"
    },
    "da": {
        "chapterDecisionPoll": "AFSLUTTENDE BESLUTNINGSAFSTEMNING",
        "pollClosed": "Afsluttet",
        "pollSubtitleDesc": "Forfatteren kan forme næste kapitel efter den mest stemte mulighed • {count} stemmer",
        "pollVoteCount": "{count} stemmer",
        "endOfChapterPollTitle": "Beslutnings- / forudsigelsesafstemning i kapitelslutning",
        "addEndOfChapterPoll": "Tilføj afstemning ved kapitelslut",
        "endOfChapterPollDesc": "Læserne kan stemme om historiens valg ved slutningen af kapitlet.",
        "updateChapterAndPollDesc": "Opdater ændringer og afstemningsindstillinger.",
        "pollBadge": "Afstemning"
    },
    "nb": {
        "chapterDecisionPoll": "AVSLUTTENDE BESLUTNINGSAVSTEMNING",
        "pollClosed": "Avsluttet",
        "pollSubtitleDesc": "Forfatteren kan forme neste kapittel basert på flest stemmer • {count} stemmer",
        "pollVoteCount": "{count} stemmer",
        "endOfChapterPollTitle": "Beslutnings- / spådomsavstemning ved kapittelslutt",
        "addEndOfChapterPoll": "Legg til avstemning ved kapittelslutt",
        "endOfChapterPollDesc": "Leserne kan stemme over historiens valg på slutten av kapittelet.",
        "updateChapterAndPollDesc": "Oppdater endringer og avstemningsinnstillinger.",
        "pollBadge": "Avstemning"
    },
    "sk": {
        "chapterDecisionPoll": "ROZHODOVACIA ANKETA NA KONCI KAPITOLY",
        "pollClosed": "Ukončená",
        "pollSubtitleDesc": "Autor môže ďalšiu kapitolu vytvoriť podľa víťaznej možnosti • {count} hlasov",
        "pollVoteCount": "{count} hlasov",
        "endOfChapterPollTitle": "Rozhodovacia / tipovacia anketa na konci kapitoly",
        "addEndOfChapterPoll": "Pridať anketu na koniec kapitoly",
        "endOfChapterPollDesc": "Čitatelia môžu na konci kapitoly hlasovať o vývoji príbehu.",
        "updateChapterAndPollDesc": "Aktualizovať zmeny a nastavenia ankety.",
        "pollBadge": "Anketa"
    },
    "sl": {
        "chapterDecisionPoll": "ODLOČITVENA ANKETA NA KONCU POGLAVJA",
        "pollClosed": "Zaključeno",
        "pollSubtitleDesc": "Avtor lahko naslednje poglavje oblikuje glede na največ glasov • {count} glasov",
        "pollVoteCount": "{count} glasov",
        "endOfChapterPollTitle": "Odločitvena anketa na koncu poglavja",
        "addEndOfChapterPoll": "Dodaj anketo na koncu poglavja",
        "endOfChapterPollDesc": "Bralci lahko na koncu poglavja glasujejo o odločitvah v zgodbi.",
        "updateChapterAndPollDesc": "Posodobi spremembe in nastavitve ankete.",
        "pollBadge": "Anketa"
    },
    "hr": {
        "chapterDecisionPoll": "ANKETA ODLUKE NA KRAJU POGLAVLJA",
        "pollClosed": "Završeno",
        "pollSubtitleDesc": "Autor može oblikovati sljedeće poglavlje prema najviše glasova • {count} glasova",
        "pollVoteCount": "{count} glasova",
        "endOfChapterPollTitle": "Anketa odluke / predviđanja na kraju poglavlja",
        "addEndOfChapterPoll": "Dodaj anketu na kraju poglavlja",
        "endOfChapterPollDesc": "Čitatelji mogu glasati o izborima u priči na kraju poglavlja.",
        "updateChapterAndPollDesc": "Ažuriraj promjene i postavke ankete.",
        "pollBadge": "Anketa"
    },
    "bs": {
        "chapterDecisionPoll": "ANKETA ODLUKE NA KRAJU POGLAVLJA",
        "pollClosed": "Završeno",
        "pollSubtitleDesc": "Autor može oblikovati sljedeće poglavlje prema najviše glasova • {count} glasova",
        "pollVoteCount": "{count} glasova",
        "endOfChapterPollTitle": "Anketa odluke / predviđanja na kraju poglavlja",
        "addEndOfChapterPoll": "Dodaj anketu na kraju poglavlja",
        "endOfChapterPollDesc": "Čitaoci mogu glasati o izborima u priči na kraju poglavlja.",
        "updateChapterAndPollDesc": "Ažuriraj promjene i postavke ankete.",
        "pollBadge": "Anketa"
    },
    "sr": {
        "chapterDecisionPoll": "АНКЕТА ОДЛУКЕ НА КРАЈУ ПОГЛАВЉА",
        "pollClosed": "Завршено",
        "pollSubtitleDesc": "Аутор може обликовати следеће поглавље према највише гласова • {count} гласова",
        "pollVoteCount": "{count} гласова",
        "endOfChapterPollTitle": "Анкета одлуке / предвиђања на крају поглавља",
        "addEndOfChapterPoll": "Додај анкету на крају поглавља",
        "endOfChapterPollDesc": "Читаоци могу гласати о изборима у причи на крају поглавља.",
        "updateChapterAndPollDesc": "Ажурирај промене и подешавања анкете.",
        "pollBadge": "Анкета"
    },
    "sq": {
        "chapterDecisionPoll": "SONDAZH VENDIMMARRJE NË FUND TË KREUT",
        "pollClosed": "Përfunduar",
        "pollSubtitleDesc": "Autori mund të formësojë kreun tjetër sipas votave kryesore • {count} vota",
        "pollVoteCount": "{count} vota",
        "endOfChapterPollTitle": "Sondazh vendimmarrje / parashikimi në fund të kreut",
        "addEndOfChapterPoll": "Shto sondazh në fund të kreut",
        "endOfChapterPollDesc": "Lexuesit mund të votojnë për zgjedhjet e historisë në fund të kreut.",
        "updateChapterAndPollDesc": "Përditëso ndryshimet dhe cilësimet e sondazhit.",
        "pollBadge": "Sondazh"
    },
    "bn": {
        "chapterDecisionPoll": "অধ্যায়ের শেষের সিদ্ধান্ত সমীক্ষা",
        "pollClosed": "সমাপ্ত",
        "pollSubtitleDesc": "লেখক সর্বাধিক ভোটের ভিত্তিতে পরবর্তী অধ্যায় তৈরি করতে পারেন • {count} ভোট",
        "pollVoteCount": "{count} ভোট",
        "endOfChapterPollTitle": "অধ্যায়ের শেষের সিদ্ধান্ত / ভবিষ্যদ্বাণী সমীক্ষা",
        "addEndOfChapterPoll": "অধ্যায়ের শেষে সমীক্ষা যোগ করুন",
        "endOfChapterPollDesc": "পাঠকরা অধ্যায়ের শেষে গল্পের পছন্দের উপর ভোট দিতে পারেন।",
        "updateChapterAndPollDesc": "পরিবর্তন এবং সমীক্ষা সেটিংস আপডেট করুন।",
        "pollBadge": "সমীক্ষা"
    },
    "ta": {
        "chapterDecisionPoll": "அத்தியாய முடிவின் தீர்மான வாக்கெடுப்பு",
        "pollClosed": "முடிவடைந்தது",
        "pollSubtitleDesc": "அதிக வாக்குகளின் அடிப்படையில் ஆசிரியர் அடுத்த அத்தியாயத்தை எழுதலாம் • {count} வாக்குகள்",
        "pollVoteCount": "{count} வாக்குகள்",
        "endOfChapterPollTitle": "அத்தியாய முடிவின் தீர்மானம் / கணிப்பு வாக்கெடுப்பு",
        "addEndOfChapterPoll": "அத்தியாய இறுதியில் வாக்கெடுப்பைச் சேர்க்கவும்",
        "endOfChapterPollDesc": "வாசகர்கள் அத்தியாயத்தின் முடிவில் கதையின் தேர்வுகளுக்கு வாக்களிக்கலாம்.",
        "updateChapterAndPollDesc": "மாற்றங்கள் மற்றும் வாக்கெடுப்பு அமைப்புகளைப் புதுப்பிக்கவும்.",
        "pollBadge": "வாக்கெடுப்பு"
    },
    "te": {
        "chapterDecisionPoll": "అధ్యాయం ముగింపు నిర్ణయ పోల్",
        "pollClosed": "ముగిసింది",
        "pollSubtitleDesc": "ఎక్కువ ఓట్ల ఆధారంగా రచయిత తదుపరి అధ్యాయాన్ని రూపొందించవచ్చు • {count} ఓట్లు",
        "pollVoteCount": "{count} ఓట్లు",
        "endOfChapterPollTitle": "అధ్యాయం ముగింపు నిర్ణయం / అంచనా పోల్",
        "addEndOfChapterPoll": "అధ్యాయం ముగింపులో పోల్‌ను జోడించండి",
        "endOfChapterPollDesc": "పాఠకులు అధ్యాయం చివరలో కథ ఎంపికలపై ఓటు వేయవచ్చు.",
        "updateChapterAndPollDesc": "మార్పులు మరియు పోల్ సెట్టింగ్‌లను నవీకరించండి.",
        "pollBadge": "పోల్"
    },
    "mr": {
        "chapterDecisionPoll": "प्रकरणाच्या शेवटी निर्णय मतदान",
        "pollClosed": "समाप्त",
        "pollSubtitleDesc": "सर्वाधिक मतांच्या आधारे लेखक पुढील प्रकरण लिहू शकतात • {count} मते",
        "pollVoteCount": "{count} मते",
        "endOfChapterPollTitle": "प्रकरणाच्या शेवटी निर्णय / अंदाज मतदान",
        "addEndOfChapterPoll": "प्रकरणाच्या शेवटी मतदान जोडा",
        "endOfChapterPollDesc": "वाचक प्रकरणाच्या शेवटी कथेच्या पर्यायांवर मतदान करू शकतात.",
        "updateChapterAndPollDesc": "बदल आणि मतदान सेटिंग्ज अपडेट करा.",
        "pollBadge": "मतदान"
    },
    "gu": {
        "chapterDecisionPoll": "પ્રકરણના અંતે નિર્ણય પોલ",
        "pollClosed": "સમાપ્ત",
        "pollSubtitleDesc": "લેખક સૌથી વધુ મતોના આધારે આગલું પ્રકરણ લખી શકે છે • {count} વોટ",
        "pollVoteCount": "{count} વોટ",
        "endOfChapterPollTitle": "પ્રકરણના અંતે નિર્ણય / અનુમાન પોલ",
        "addEndOfChapterPoll": "પ્રકરણના અંતે પોલ ઉમેરો",
        "endOfChapterPollDesc": "વાચકો પ્રકરણના અંતે વાર્તાના વિકલ્પો પર વોટ કરી શકે છે.",
        "updateChapterAndPollDesc": "ફેરફારો અને પોલ સેટિંગ્સ અપડેટ કરો.",
        "pollBadge": "પોલ"
    },
    "kn": {
        "chapterDecisionPoll": "ಅಧ್ಯಾಯದ ಅಂತ್ಯದ ನಿರ್ಧಾರ ಸಮೀಕ್ಷೆ",
        "pollClosed": "ಮುಕ್ತಾಯಗೊಂಡಿದೆ",
        "pollSubtitleDesc": "ಹೆಚ್ಚು ಮತಗಳ ಆಧಾರದ ಮೇಲೆ ಲೇಖಕರು ಮುಂದಿನ ಅಧ್ಯಾಯವನ್ನು ರಚಿಸಬಹುದು • {count} ಮತಗಳು",
        "pollVoteCount": "{count} ಮತಗಳು",
        "endOfChapterPollTitle": "ಅಧ್ಯಾಯದ ಅಂತ್ಯದ ನಿರ್ಧಾರ / ಭವಿಷ್ಯ ಸಮೀಕ್ಷೆ",
        "addEndOfChapterPoll": "ಅಧ್ಯಾಯದ ಕೊನೆಯಲ್ಲಿ ಸಮೀಕ್ಷೆ ಸೇರಿಸಿ",
        "endOfChapterPollDesc": "ಓದುಗರು ಅಧ್ಯಾಯದ ಕೊನೆಯಲ್ಲಿ ಕಥೆಯ ಆಯ್ಕೆಗಳಿಗೆ ಮತ ಚಲಾಯಿಸಬಹುದು.",
        "updateChapterAndPollDesc": "ಬದಲಾವಣೆಗಳು ಮತ್ತು ಸಮೀಕ್ಷೆ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ನವೀಕರಿಸಿ.",
        "pollBadge": "ಸಮೀಕ್ಷೆ"
    },
    "ml": {
        "chapterDecisionPoll": "അധ്യായത്തിന്റെ അവസാനത്തിലെ തീരുമാന വോട്ടെടുപ്പ്",
        "pollClosed": "അവസാനിച്ചു",
        "pollSubtitleDesc": "കൂടുതൽ വോട്ടുകളുടെ അടിസ്ഥാനത്തിൽ രചയിതാവിന് അടുത്ത അധ്യായം രൂപപ്പെടുത്താം • {count} വോട്ടുകൾ",
        "pollVoteCount": "{count} വോട്ടുകൾ",
        "endOfChapterPollTitle": "അധ്യായത്തിന്റെ അവസാനത്തിലെ തീരുമാന / പ്രവചന വോട്ടെടുപ്പ്",
        "addEndOfChapterPoll": "അധ്യായത്തിന്റെ അവസാനം വോട്ടെടുപ്പ് ചേർക്കുക",
        "endOfChapterPollDesc": "വായനക്കാർക്ക് അധ്യായത്തിന്റെ അവസാനം കഥാ തെരഞ്ഞെടുപ്പുകളിൽ വോട്ട് ചെയ്യാം.",
        "updateChapterAndPollDesc": "മാറ്റങ്ങളും വോട്ടെടുപ്പ് ക്രമീകരണങ്ങളും പുതുക്കുക.",
        "pollBadge": "വോട്ടെടുപ്പ്"
    },
    "pa": {
        "chapterDecisionPoll": "ਅਧਿਆਇ ਦੇ ਅੰਤ ਦਾ ਫੈਸਲਾ ਪੋਲ",
        "pollClosed": "ਸਮਾਪਤ",
        "pollSubtitleDesc": "ਲੇਖਕ ਸਭ ਤੋਂ ਵੱਧ ਵੋਟਾਂ ਦੇ ਆਧਾਰ 'ਤੇ ਅਗਲਾ ਅਧਿਆਇ ਤਿਆਰ ਕਰ ਸਕਦਾ ਹੈ • {count} ਵੋਟਾਂ",
        "pollVoteCount": "{count} ਵੋਟਾਂ",
        "endOfChapterPollTitle": "ਅਧਿਆਇ ਦੇ ਅੰਤ ਦਾ ਫੈਸਲਾ / ਭਵਿੱਖਬਾਣੀ ਪੋਲ",
        "addEndOfChapterPoll": "ਅਧਿਆਇ ਦੇ ਅੰਤ ਵਿੱਚ ਪੋਲ ਸ਼ਾਮਲ ਕਰੋ",
        "endOfChapterPollDesc": "ਪਾਠਕ ਅਧਿਆਇ ਦੇ ਅੰਤ ਵਿੱਚ ਕਹਾਣੀ ਦੇ ਵਿਕਲਪਾਂ 'ਤੇ ਵੋਟ ਕਰ ਸਕਦੇ ਹਨ।",
        "updateChapterAndPollDesc": "ਤਬਦੀਲੀਆਂ ਅਤੇ ਪੋਲ ਸੈਟਿੰਗਾਂ ਨੂੰ ਅੱਪਡੇਟ ਕਰੋ।",
        "pollBadge": "ਪੋਲ"
    },
    "my": {
        "chapterDecisionPoll": "အခန်းဆုံး ဆုံးဖြတ်ချက် မဲဆန္ဒခံယူပွဲ",
        "pollClosed": "ပိတ်ပါပြီ",
        "pollSubtitleDesc": "စာရေးသူသည် မဲအများဆုံးရွေးချယ်မှုအပေါ် မူတည်၍ နောက်အခန်းကို ရေးသားနိုင်သည် • {count} မဲ",
        "pollVoteCount": "{count} မဲ",
        "endOfChapterPollTitle": "အခန်းဆုံး ဆုံးဖြတ်ချက် / ခန့်မှန်းချက် မဲဆန္ဒ",
        "addEndOfChapterPoll": "အခန်းဆုံးတွင် မဲကောက်ယူမှု ထည့်ပါ",
        "endOfChapterPollDesc": "စာဖတ်သူများသည် အခန်းအဆုံးတွင် ဇာတ်လမ်းရွေးချယ်မှုများကို မဲပေးနိုင်ပါသည်။",
        "updateChapterAndPollDesc": "အပြောင်းအလဲများနှင့် မဲဆန္ဒဆက်တင်များကို အပ်ဒိတ်လုပ်ပါ။",
        "pollBadge": "မဲဆန္ဒ"
    },
    "km": {
        "chapterDecisionPoll": "ការស្ទង់មតិការសម្រេចចិត្តចុងជំពូក",
        "pollClosed": "បានបិទ",
        "pollSubtitleDesc": "អ្នកនិពន្ធអាចកំណត់ជំពូកបន្ទាប់តាមការបោះឆ្នោតច្រើនជាងគេ • {count} សំឡេង",
        "pollVoteCount": "{count} សំឡេង",
        "endOfChapterPollTitle": "ការស្ទង់មតិការសម្រេចចិត្ត / ការទស្សន៍ទាយចុងជំពូក",
        "addEndOfChapterPoll": "បន្ថែមការស្ទង់មតិនៅចុងជំពូក",
        "endOfChapterPollDesc": "អ្នកអានអាចបោះឆ្នោតលើជម្រើសរឿងនៅចុងបញ្ចប់នៃជំពូក។",
        "updateChapterAndPollDesc": "ធ្វើបច្ចុប្បន្នភាពការផ្លាស់ប្តូរ និងការកំណត់ស្ទង់មតិ។",
        "pollBadge": "ការស្ទង់មតិ"
    },
    "ka": {
        "chapterDecisionPoll": "თავის ბოლოს გადაწყვეტილების გამოკითხვა",
        "pollClosed": "დასრულდა",
        "pollSubtitleDesc": "ავტორს შეუძლია შემდეგი თავი უმრავლესობის არჩევანზე დააფუძნოს • {count} ხმა",
        "pollVoteCount": "{count} ხმა",
        "endOfChapterPollTitle": "თავის ბოლოს გადაწყვეტილების / პროგნოზის გამოკითხვა",
        "addEndOfChapterPoll": "თავის ბოლოს გამოკითხვის დამატება",
        "endOfChapterPollDesc": "მკითხველს შეუძლია თავის ბოლოს სიუჟეტის არჩევანს ხმა მისცეს.",
        "updateChapterAndPollDesc": "ცვლილებებისა და გამოკითხვის პარამეტრების განახლება.",
        "pollBadge": "გამოკითხვა"
    },
    "am": {
        "chapterDecisionPoll": "የምዕራፍ መጨረሻ ውሳኔ የሕዝብ አስተያየት መስጫ",
        "pollClosed": "ተዘግቷል",
        "pollSubtitleDesc": "ደራሲው በአብላጫ ድምፅ መሠረት ቀጣዩን ምዕራፍ ሊያዘጋጅ ይችላል • {count} ድምጾች",
        "pollVoteCount": "{count} ድምጾች",
        "endOfChapterPollTitle": "የምዕራፍ መጨረሻ ውሳኔ / ትንበያ አስተያየት መስጫ",
        "addEndOfChapterPoll": "የምዕራፍ መጨረሻ የሕዝብ አስተያየት መስጫ አክል",
        "endOfChapterPollDesc": "አንባቢዎች በምዕራፉ መጨረሻ በታሪኩ ምርጫዎች ላይ ድምጽ መስጠት ይችላሉ።",
        "updateChapterAndPollDesc": "ለውጦችን እና የሕዝብ አስተያየት ቅንብሮችን ያዘምኑ።",
        "pollBadge": "ድምጽ መስጫ"
    },
    "sw": {
        "chapterDecisionPoll": "KURA YA MAAMUZI YA MWISHO WA SURA",
        "pollClosed": "Imefungwa",
        "pollSubtitleDesc": "Mwandishi anaweza kuunda sura inayofuata kulingana na kura nyingi • kura {count}",
        "pollVoteCount": "kura {count}",
        "endOfChapterPollTitle": "Kura ya Maamuzi / Utabiri ya Mwisho wa Sura",
        "addEndOfChapterPoll": "Weka Kura ya Mwisho wa Sura",
        "endOfChapterPollDesc": "Wasomaji wanaweza kupiga kura kuhusu machaguo ya hadithi mwishoni mwa sura.",
        "updateChapterAndPollDesc": "Sasisha mabadiliko na mipangilio ya kura.",
        "pollBadge": "Kura"
    },
    "ha": {
        "chapterDecisionPoll": "KURI'AR YANKE SHAWRA TA KARSASHEN BABI",
        "pollClosed": "An Rufe",
        "pollSubtitleDesc": "Marubuci na iya tsara babi na gaba bisa mafi yawan kuri'u • kuri'u {count}",
        "pollVoteCount": "kuri'u {count}",
        "endOfChapterPollTitle": "Kuri'ar Yanke Shawara / Hasashe ta Karshen Babi",
        "addEndOfChapterPoll": "Sanya Kuri'ar Karshen Babi",
        "endOfChapterPollDesc": "Masu karatu na iya kada kuri'a kan zabin labari a karshen babi.",
        "updateChapterAndPollDesc": "Sabunta canje-canje da saitunan kuri'a.",
        "pollBadge": "Kuri'a"
    },
    "yo": {
        "chapterDecisionPoll": "IBÒ ÌPÈNÍYÀ GÚNLÈ ORÍ",
        "pollClosed": "Ti Parí",
        "pollSubtitleDesc": "Onkọ̀wé lè kọ orí tí ó tẹ̀lé e lórí àwọn ibò tó pọ̀ jù • ibò {count}",
        "pollVoteCount": "ibò {count}",
        "endOfChapterPollTitle": "Ibò Ìpèníyà / Àsọtẹ́lẹ̀ Gúnlẹ̀ Orí",
        "addEndOfChapterPoll": "Fi Ibò Gúnlẹ̀ Orí Kún Un",
        "endOfChapterPollDesc": "Àwọn olùkà lè dìbò lórí àwọn àṣàyàn ìtàn ní ìparí orí náà.",
        "updateChapterAndPollDesc": "Ṣe àfikún àwọn àyípadà àti ètò ibò.",
        "pollBadge": "Ibò"
    },
    "af": {
        "chapterDecisionPoll": "HOOFSTUK-BESLUITPEILING",
        "pollClosed": "Gesluit",
        "pollSubtitleDesc": "Die skrywer kan die volgende hoofstuk vorm volgens die meeste stemme • {count} stemme",
        "pollVoteCount": "{count} stemme",
        "endOfChapterPollTitle": "Hoofstuk-besluit / voorspellingspeiling",
        "addEndOfChapterPoll": "Voeg peiling by hoofstukeinde",
        "endOfChapterPollDesc": "Lesers kan stem oor storiekeuses aan die einde van die hoofstuk.",
        "updateChapterAndPollDesc": "Dateer veranderinge en peilingsinstellings op.",
        "pollBadge": "Peiling"
    },
    "fil": {
        "chapterDecisionPoll": "POLL NG PAGPAPASYA SA DULO NG KABANATA",
        "pollClosed": "Nagsara na",
        "pollSubtitleDesc": "Maaaring buuin ng may-akda ang susunod na kabanata ayon sa may pinakamaraming boto • {count} boto",
        "pollVoteCount": "{count} boto",
        "endOfChapterPollTitle": "Poll ng Pagpapasya / Hula sa Dulo ng Kabanata",
        "addEndOfChapterPoll": "Magdagdag ng Poll sa Dulo ng Kabanata",
        "endOfChapterPollDesc": "Maaaring bumoto ang mga mambabasa sa mga pagpipilian ng kwento sa dulo ng kabanata.",
        "updateChapterAndPollDesc": "I-update ang mga pagbabago at setting ng poll.",
        "pollBadge": "Poll"
    },
    "ms": {
        "chapterDecisionPoll": "TINJAUAN KEPUTUSAN AKHIR BAB",
        "pollClosed": "Ditutup",
        "pollSubtitleDesc": "Pengarang boleh membentuk bab seterusnya berdasarkan undian terbanyak • {count} undi",
        "pollVoteCount": "{count} undi",
        "endOfChapterPollTitle": "Tinjauan Keputusan / Ramalan Akhir Bab",
        "addEndOfChapterPoll": "Tambah Tinjauan Akhir Bab",
        "endOfChapterPollDesc": "Pembaca boleh mengundi pilihan cerita pada akhir bab.",
        "updateChapterAndPollDesc": "Kemas kini perubahan dan tetapan tinjauan.",
        "pollBadge": "Tinjauan"
    },
    "ky": {
        "chapterDecisionPoll": "БАПТЫН АЯГЫНДАГЫ ЧЕЧИМ СУРАМЖЫЛООСУ",
        "pollClosed": "Аяктады",
        "pollSubtitleDesc": "Автор кийинки бапты эң көп добуш алган тандоого жараша жаза алат • {count} добуш",
        "pollVoteCount": "{count} добуш",
        "endOfChapterPollTitle": "Баптын аягындагы чечим / болжолдоо сурамжылоосу",
        "addEndOfChapterPoll": "Баптын аягына сурамжылоо кошуу",
        "endOfChapterPollDesc": "Окурмандар баптын аягында окуянын жүрүшүнө добуш бере алышат.",
        "updateChapterAndPollDesc": "Өзгөртүүлөрдү жана сурамжылоо жөндөөлөрүн жаңыртуу.",
        "pollBadge": "Сурамжылоо"
    },
    "tk": {
        "chapterDecisionPoll": "BAP SOҢUNDAKY KARAR SORAGNAMASY",
        "pollClosed": "Tamamlandy",
        "pollSubtitleDesc": "Awtor indiki baby iň köp ses alan wariant esasynda ýazyp biler • {count} ses",
        "pollVoteCount": "{count} ses",
        "endOfChapterPollTitle": "Bap soňundaky karar / çaklama soragnamasy",
        "addEndOfChapterPoll": "Bap soňuna soragnama goş",
        "endOfChapterPollDesc": "Okyjylar babyň ahyrynda hekaýanyň ugruna ses berip bilerler.",
        "updateChapterAndPollDesc": "Üýtgeşmeleri we soragnama sazlamalaryny täzeläň.",
        "pollBadge": "Soragnama"
    }
}

METADATA = {
    "@pollSubtitleDesc": {
        "description": "Subtitle on poll card showing total votes and author notice",
        "placeholders": {
            "count": {
                "type": "int"
            }
        }
    },
    "@pollVoteCount": {
        "description": "Vote count for an option",
        "placeholders": {
            "count": {
                "type": "int"
            }
        }
    }
}

def main():
    arb_files = glob.glob(os.path.join(L10N_DIR, "app_*.arb"))
    print(f"Total ARB files found: {len(arb_files)}")
    
    updated_count = 0
    for path in arb_files:
        filename = os.path.basename(path)
        lang = filename.replace("app_", "").replace(".arb", "")
        
        try:
            with open(path, "r", encoding="utf-8") as f:
                data = json.load(f)
        except Exception as e:
            print(f"Error reading {path}: {e}")
            continue

        translations = POLL_TRANSLATIONS.get(lang, POLL_TRANSLATIONS["en"])
        
        for k, v in translations.items():
            data[k] = v
            
        # Add metadata only to app_en.arb (template)
        if lang == "en":
            for mk, mv in METADATA.items():
                data[mk] = mv
                
        with open(path, "w", encoding="utf-8") as f:
            json.dump(data, f, ensure_ascii=False, indent=2)
            
        updated_count += 1

    print(f"Successfully updated {updated_count} ARB files with poll translations.")

if __name__ == "__main__":
    main()
