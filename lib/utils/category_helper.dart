import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class CategoryHelper {
  static final List<String> allCategories = [
    'Aksiyon & Macera',
    'Bilim Kurgu',
    'Distopya',
    'Fantastik',
    'Genç Kurgu',
    'Genç Kız Edebiyatı',
    'Gerilim',
    'Gizem & Polisiye',
    'Korku',
    'Kurt Adam',
    'Kurgu Olmayan',
    'Mizah',
    'Paranormal',
    'Romantik',
    'Spiritüel',
    'Şiir',
    'Tarihi Kurgu',
    'Vampir',
    'Edebi Kurgu',
    'Fan Kurgu',
    'Dram',
    'Fütüristik',
    'Dünya Klasikleri',
    'Biyografi',
    'Felsefe',
    'Novella',
  ];

  static String getTranslatedCategoryWithL10n(
      AppLocalizations l10n, String originalCategory) {
    switch (originalCategory) {
      case 'Aksiyon & Macera':
      case 'Action & Adventure':
      case 'Aksiyon':
      case 'Macera':
      case 'Action':
      case 'Adventure':
        return l10n.catAction;
      case 'Bilim Kurgu':
      case 'Sci-Fi':
      case 'Science Fiction':
        return l10n.catSciFi;
      case 'Distopya':
      case 'Dystopia':
        return l10n.catDystopia;
      case 'Fantastik':
      case 'Fantasy':
        return l10n.catFantasy;
      case 'Genç Kurgu':
      case 'Teen Fiction':
        return l10n.catTeen;
      case 'Genç Kız Edebiyatı':
      case 'ChickLit':
      case 'Chick Lit':
        return l10n.catChickLit;
      case 'Gerilim':
      case 'Thriller':
        return l10n.catThriller;
      case 'Gizem & Polisiye':
      case 'Gizem':
      case 'Polisiye':
      case 'Mystery':
      case 'Mystery & Detective':
        return l10n.catMystery;
      case 'Korku':
      case 'Horror':
      case 'Korku & Gerilim':
        return l10n.catHorror;
      case 'Kurt Adam':
      case 'Werewolf':
        return l10n.catWerewolf;
      case 'Kurgu Olmayan':
      case 'Non-Fiction':
      case 'Non Fiction':
        return l10n.catNonFiction;
      case 'Mizah':
      case 'Humor':
      case 'Comedy':
        return l10n.catHumor;
      case 'Paranormal':
        return l10n.catParanormal;
      case 'Romantik':
      case 'Romantizm':
      case 'Romance':
      case 'Aşk':
        return l10n.catRomance;
      case 'Spiritüel':
      case 'Spiritual':
        return l10n.catSpiritual;
      case 'Şiir':
      case 'Poetry':
      case 'Poems':
        return l10n.catPoetry;
      case 'Tarihi Kurgu':
      case 'Historical Fiction':
      case 'Tarih':
      case 'History':
        return l10n.catHistorical;
      case 'Vampir':
      case 'Vampire':
        return l10n.catVampire;
      case 'Edebi Kurgu':
      case 'Literary Fiction':
        return l10n.catLiterary;
      case 'Fan Kurgu':
      case 'Fan Fiction':
      case 'Fanfic':
        return l10n.catFanfic;
      case 'Dram':
      case 'Drama':
        return l10n.catDrama;
      case 'Fütüristik':
      case 'Futuristic':
        return l10n.catFuturistic;
      case 'Dünya Klasikleri':
      case 'Classics':
      case 'Klasikler':
        return l10n.catClassics;
      case 'Biyografi':
      case 'Biography':
        return l10n.catBiography;
      case 'Felsefe':
      case 'Philosophy':
        return l10n.catPhilosophy;
      case 'Novella':
        return l10n.catNovella;
      case 'Genç Yetişkin':
      case 'Young Adult':
      case 'YA':
        return l10n.youngAdult;
      case 'Yeni Yetişkin':
      case 'New Adult':
        return l10n.newAdult;
      case 'Yetişkin':
      case 'Adult':
      case 'Mature':
        return l10n.adult;
      case 'Genel':
      case 'General':
        return l10n.general;
      case 'Orijinal':
      case 'Original':
      case 'Codex Orijinal':
      case 'Codex Originals':
        return l10n.codexOriginals;
      case 'Sesli':
      case 'Audio':
      case 'Audiobook':
      case 'Sesli Hikaye':
        return l10n.sesli;
      default:
        return originalCategory;
    }
  }

  static String getTranslatedCategory(
      BuildContext context, String originalCategory) {
    final l10n = AppLocalizations.of(context)!;
    return getTranslatedCategoryWithL10n(l10n, originalCategory);
  }

  /// Ruh haline göre kategori önerileri döndürür (Opsiyonel BuildContext veya AppLocalizations ile 13 dile yerelleştirilmiş döner)
  static List<String> getCategoriesByMood(String moodEmoji,
      {BuildContext? context, AppLocalizations? l10n}) {
    final localizations =
        l10n ?? (context != null ? AppLocalizations.of(context) : null);

    List<String> rawCategories;
    switch (moodEmoji) {
      case '❤️': // Aşk / Romantik
        rawCategories = ['Romantik', 'Genç Kız Edebiyatı', 'Şiir'];
        break;
      case '😨': // Korku / Gerilim
        rawCategories = ['Korku', 'Gerilim', 'Paranormal', 'Vampir', 'Kurt Adam'];
        break;
      case '🚀': // Macera / Bilim Kurgu
        rawCategories = ['Bilim Kurgu', 'Aksiyon & Macera', 'Distopya'];
        break;
      case '🧙‍♂️':
      case '🧙♂️': // Fantastik / Büyülü
        rawCategories = ['Fantastik', 'Genç Kurgu', 'Spiritüel'];
        break;
      case '🕵️‍♀️':
      case '🕵️♀️': // Gizem / Merak
        rawCategories = ['Gizem & Polisiye', 'Tarihi Kurgu'];
        break;
      case '😂': // Eğlenceli
        rawCategories = ['Mizah', 'Kurgu Olmayan'];
        break;
      default:
        rawCategories = [];
        break;
    }

    if (localizations != null) {
      return rawCategories
          .map((cat) => getTranslatedCategoryWithL10n(localizations, cat))
          .toList();
    }
    return rawCategories;
  }

  /// Context ile doğrudan yerelleştirilmiş kategori önerileri döndürür
  static List<String> getTranslatedCategoriesByMood(
      BuildContext context, String moodEmoji) {
    return getCategoriesByMood(moodEmoji, context: context);
  }
}
