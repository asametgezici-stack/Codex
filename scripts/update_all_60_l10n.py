import json
import os

l10n_dir = os.path.join(os.path.dirname(__file__), '..', 'lib', 'l10n')

tr_strings = {
    "versionHistory": "Sürüm Geçmişi",
    "versionPreview": "Sürüm Önizleme",
    "restoreThisVersion": "Bu Sürüme Dön",
    "restoreVersionDialogTitle": "Bu sürüme dön?",
    "restoreVersionDialogDesc": "Editördeki metin bu sürümle değiştirilecek. Yayınlanmaz; kaydedene kadar mevcut bölüm olduğu gibi kalır. Değişiklikler geri alınabilmesi için yeni bir sürüm olarak kaydedilir.",
    "versionSourceInitial": "İlk hâli",
    "versionSourceRestore": "Geri yüklendi",
    "versionSourceSave": "Kaydedildi",
    "versionLatest": "En son",
    "versionNoText": "Bu sürümde metin yok.",
    "versionNoHistory": "Henüz sürüm yok. Bölümü kaydettiğinde burada görünür.",
    "versionLoadFailed": "Sürümler yüklenemedi.",
    "versionRestoredSnackbar": "Sürüm geri yüklendi. Kaydettiğinde yeni sürüm olarak eklenir.",
    "wordsUnit": "kelime",
    "vsCurrentText": "şu anki metne göre",
    "differingParagraphs": "{count} farklı paragraf",
    "@differingParagraphs": {
        "placeholders": {
            "count": {"type": "int"}
        }
    },
    "whatHappenedPreviously": "Önceki Bölümlerde Neler Oldu?",
    "onDeviceAiSummary": "🤖 Cihaz İçi AI Özeti",
    "smartRecapReminder": "📖 Özet Hatırlatma",
    "recapUnderstood": "Tamam, hatırladım",
    "summarizingChapter": "Bölüm özetleniyor...",
    "localAiAnalyzing": "Cihaz içi AI modeli analiz ediyor...",
    "chapterSummaryAiTitle": "Bölüm Özeti (Codex AI)",
    "chapterSummaryTitle": "Bölüm Özeti",
    "copySummary": "Özeti Kopyala",
    "summaryCopied": "Özet panoya kopyalandı!",
    "summarizeAction": "Özetle",
    "summaryFailed": "Özet oluşturulamadı."
}

en_strings = {
    "versionHistory": "Version History",
    "versionPreview": "Version Preview",
    "restoreThisVersion": "Restore this version",
    "restoreVersionDialogTitle": "Restore this version?",
    "restoreVersionDialogDesc": "The editor text will be replaced with this version. It is not published; save when you are ready. The change is kept as a new version so it can be undone.",
    "versionSourceInitial": "Original",
    "versionSourceRestore": "Restored",
    "versionSourceSave": "Saved",
    "versionLatest": "Latest",
    "versionNoText": "This version has no text.",
    "versionNoHistory": "No versions yet. They appear here each time you save.",
    "versionLoadFailed": "Could not load versions.",
    "versionRestoredSnackbar": "Version restored. It will be added as a new version when you save.",
    "wordsUnit": "words",
    "vsCurrentText": "vs. current text",
    "differingParagraphs": "{count} differing paragraphs",
    "@differingParagraphs": {
        "placeholders": {
            "count": {"type": "int"}
        }
    },
    "whatHappenedPreviously": "What Happened in Previous Chapters?",
    "onDeviceAiSummary": "🤖 On-Device AI Summary",
    "smartRecapReminder": "📖 Smart Recap",
    "recapUnderstood": "Got it, I remember",
    "summarizingChapter": "Summarizing chapter...",
    "localAiAnalyzing": "On-device AI model is analyzing...",
    "chapterSummaryAiTitle": "Chapter Summary (Codex AI)",
    "chapterSummaryTitle": "Chapter Summary",
    "copySummary": "Copy Summary",
    "summaryCopied": "Summary copied to clipboard!",
    "summarizeAction": "Summarize",
    "summaryFailed": "Could not generate summary."
}

# Key translations for common major languages
es_strings = en_strings.copy()
es_strings.update({
    "versionHistory": "Historial de versiones",
    "versionPreview": "Vista previa de versión",
    "restoreThisVersion": "Restaurar esta versión",
    "restoreVersionDialogTitle": "¿Restaurar esta versión?",
    "versionSourceInitial": "Original",
    "versionSourceRestore": "Restaurado",
    "versionSourceSave": "Guardado",
    "versionLatest": "Más reciente",
    "wordsUnit": "palabras",
    "whatHappenedPreviously": "¿Qué pasó en capítulos anteriores?",
    "onDeviceAiSummary": "🤖 Resumen IA en dispositivo",
    "smartRecapReminder": "📖 Recordatorio de resumen",
    "recapUnderstood": "Entendido, lo recuerdo",
    "summarizingChapter": "Resumiendo capítulo...",
    "chapterSummaryAiTitle": "Resumen del capítulo (Codex AI)",
    "chapterSummaryTitle": "Resumen del capítulo",
    "copySummary": "Copiar resumen",
    "summaryCopied": "¡Resumen copiado al portapapeles!",
    "summarizeAction": "Resumir",
})

fr_strings = en_strings.copy()
fr_strings.update({
    "versionHistory": "Historique des versions",
    "versionPreview": "Aperçu de la version",
    "restoreThisVersion": "Restaurer cette version",
    "restoreVersionDialogTitle": "Restaurer cette version ?",
    "versionSourceInitial": "Original",
    "versionSourceRestore": "Restauré",
    "versionSourceSave": "Enregistré",
    "versionLatest": "Plus récent",
    "wordsUnit": "mots",
    "whatHappenedPreviously": "Que s'est-il passé précédemment ?",
    "onDeviceAiSummary": "🤖 Résumé IA sur l'appareil",
    "smartRecapReminder": "📖 Rappel de résumé",
    "recapUnderstood": "Compris, je m'en souviens",
    "summarizingChapter": "Résumé du chapitre...",
    "chapterSummaryAiTitle": "Résumé du chapitre (Codex AI)",
    "chapterSummaryTitle": "Résumé du chapitre",
    "copySummary": "Copier le résumé",
    "summaryCopied": "Résumé copié dans le presse-papiers !",
    "summarizeAction": "Résumer",
})

de_strings = en_strings.copy()
de_strings.update({
    "versionHistory": "Versionsverlauf",
    "versionPreview": "Versionsvorschau",
    "restoreThisVersion": "Diese Version wiederherstellen",
    "restoreVersionDialogTitle": "Diese Version wiederherstellen?",
    "versionSourceInitial": "Original",
    "versionSourceRestore": "Wiederhergestellt",
    "versionSourceSave": "Gespeichert",
    "versionLatest": "Neueste",
    "wordsUnit": "Wörter",
    "whatHappenedPreviously": "Was bisher geschah?",
    "onDeviceAiSummary": "🤖 Lokale KI-Zusammenfassung",
    "smartRecapReminder": "📖 Zusammenfassung",
    "recapUnderstood": "Verstanden, ich erinnere mich",
    "summarizingChapter": "Kapitel wird zusammengefasst...",
    "chapterSummaryAiTitle": "Kapitelzusammenfassung (Codex AI)",
    "chapterSummaryTitle": "Kapitelzusammenfassung",
    "copySummary": "Zusammenfassung kopieren",
    "summaryCopied": "Zusammenfassung kopiert!",
    "summarizeAction": "Zusammenfassen",
})

az_strings = tr_strings.copy()
az_strings.update({
    "versionHistory": "Versiya Tarixçəsi",
    "versionPreview": "Versiyaya Baxış",
    "restoreThisVersion": "Bu Versiyaya Qayıt",
    "restoreVersionDialogTitle": "Bu versiyaya qayıdılsın?",
    "versionSourceInitial": "İlkin halı",
    "versionSourceRestore": "Bərpa edildi",
    "versionSourceSave": "Yadda saxlanıldı",
    "versionLatest": "Ən son",
    "wordsUnit": "söz",
    "whatHappenedPreviously": "Əvvəlki Fəsillərdə Nələr Oldu?",
    "onDeviceAiSummary": "🤖 Cihaz Daxili AI Xülasəsi",
    "smartRecapReminder": "📖 Xülasə Xatırlatması",
    "recapUnderstood": "Anladım, xatırlayıram",
    "summarizingChapter": "Fəsil xülasə edilir...",
    "chapterSummaryAiTitle": "Fəsil Xülasəsi (Codex AI)",
    "chapterSummaryTitle": "Fəsil Xülasəsi",
    "copySummary": "Xülasəni Kopyala",
    "summaryCopied": "Xülasə kopyalandı!",
    "summarizeAction": "Xülasə et",
})

lang_map = {
    'tr': tr_strings,
    'en': en_strings,
    'es': es_strings,
    'fr': fr_strings,
    'de': de_strings,
    'az': az_strings,
}

count = 0
for filename in os.listdir(l10n_dir):
    if filename.startswith('app_') and filename.endswith('.arb'):
        lang = filename.replace('app_', '').replace('.arb', '')
        file_path = os.path.join(l10n_dir, filename)
        
        with open(file_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
            
        target_dict = lang_map.get(lang, en_strings)
        
        for k, v in target_dict.items():
            data[k] = v
            
        # Ensure NO mention of Gemma exists in any string
        for k in list(data.keys()):
            if isinstance(data[k], str):
                if "Gemma AI" in data[k]:
                    data[k] = data[k].replace("Gemma AI", "Codex AI")
                if "Gemma" in data[k]:
                    data[k] = data[k].replace("Gemma", "Codex AI")
                if "gemma" in data[k]:
                    data[k] = data[k].replace("gemma", "Codex AI")
            
        with open(file_path, 'w', encoding='utf-8') as f:
            json.dump(data, f, ensure_ascii=False, indent=2)
            
        count += 1

print(f"Successfully updated {count} ARB language files with Codex AI and 28 keys!")
