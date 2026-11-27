import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter_web_plugins/url_strategy.dart';

class WebUrlHelper {
  static String _initialFullPath = '';

  static void initUrlStrategy() {
    try {
      _initialFullPath = getCurrentFullPath();
      usePathUrlStrategy();
    } catch (_) {}
  }

  static String getInitialFullPath() {
    if (_initialFullPath.isNotEmpty && _initialFullPath != '/') {
      return _initialFullPath;
    }
    return getCurrentFullPath();
  }

  static void setUrl(String path) {
    try {
      final current = getCurrentFullPath();
      if (current == path) return;
      html.window.history.pushState(null, '', path);
    } catch (_) {}
  }

  static void replaceUrl(String path) {
    try {
      html.window.history.replaceState(null, '', path);
    } catch (_) {}
  }

  static String getCurrentPath() {
    try {
      final path = html.window.location.pathname ?? '';
      final hash = html.window.location.hash;
      if (hash.isNotEmpty) {
        return hash.replaceFirst('#', '');
      }
      return path.isEmpty ? '/' : path;
    } catch (_) {
      return '/';
    }
  }

  static String getCurrentFullPath() {
    try {
      final pathname = html.window.location.pathname ?? '/';
      final search = html.window.location.search ?? '';
      final hash = html.window.location.hash;
      if (hash.isNotEmpty) {
        return hash.replaceFirst('#', '');
      }
      return '$pathname$search';
    } catch (_) {
      return '/';
    }
  }

  static Map<String, String> getQueryParams() {
    try {
      final uri = Uri.parse(html.window.location.href);
      return uri.queryParameters;
    } catch (_) {
      return {};
    }
  }

  static void onPopState(void Function(String path) callback) {
    try {
      html.window.onPopState.listen((event) {
        callback(getCurrentFullPath());
      });
    } catch (_) {}
  }

  static void goBack() {
    try {
      html.window.history.back();
    } catch (_) {}
  }

  static void setTitle(String title) {
    try {
      final formattedTitle = title.isEmpty
          ? "Codex - Global Story & Novel Platform"
          : (title.contains("Codex") ? title : "$title - Codex");
      html.document.title = formattedTitle;
      _setMetaProperty('og:title', formattedTitle);
      _setMetaName('twitter:title', formattedTitle);
    } catch (_) {}
  }

  static void updateLocale(String langCode) {
    try {
      final lower = langCode.toLowerCase().trim();
      html.document.documentElement?.setAttribute('lang', lower);
      _setMetaProperty('og:locale', '${lower}_${lower.toUpperCase()}');
    } catch (_) {}
  }

  static void setCanonical(String url) {
    try {
      var el = html.document.querySelector('link[rel="canonical"]');
      if (el == null) {
        el = html.LinkElement()..setAttribute('rel', 'canonical');
        html.document.head?.append(el);
      }
      el.setAttribute('href', url);
    } catch (_) {}
  }

  static void setStructuredData(Map<String, dynamic> jsonLd) {
    try {
      var el = html.document.getElementById('dynamic-jsonld');
      if (el == null) {
        el = html.ScriptElement()
          ..id = 'dynamic-jsonld'
          ..type = 'application/ld+json';
        html.document.head?.append(el);
      }
      el.text = jsonEncode(jsonLd);
    } catch (_) {}
  }

  static void setSeo({
    required String title,
    required String description,
    List<String>? keywords,
    String? path,
    String? imageUrl,
    String? type,
    String? langCode,
    Map<String, dynamic>? structuredData,
  }) {
    try {
      setTitle(title);

      if (description.isNotEmpty) {
        _setMetaName('description', description);
        _setMetaProperty('og:description', description);
        _setMetaName('twitter:description', description);
      }

      if (keywords != null && keywords.isNotEmpty) {
        _setMetaName('keywords', keywords.join(', '));
      }

      if (path != null && path.isNotEmpty) {
        final fullUrl = path.startsWith('http')
            ? path
            : 'https://codexstories.com${path.startsWith('/') ? path : '/$path'}';
        _setMetaProperty('og:url', fullUrl);
        _setMetaName('twitter:url', fullUrl);
        setCanonical(fullUrl);
      }

      if (imageUrl != null && imageUrl.isNotEmpty) {
        _setMetaProperty('og:image', imageUrl);
        _setMetaName('twitter:image', imageUrl);
      }

      if (type != null && type.isNotEmpty) {
        _setMetaProperty('og:type', type);
      }

      if (langCode != null && langCode.isNotEmpty) {
        updateLocale(langCode);
      }

      if (structuredData != null) {
        setStructuredData(structuredData);
      }
    } catch (_) {}
  }

  static void setStorySeo({
    required String title,
    required String description,
    required String author,
    required String genre,
    String? coverUrl,
    String? storyId,
    String? langCode,
    num? rating,
    int? readCount,
  }) {
    final path = storyId != null ? '/story?id=$storyId' : '/explore';
    final structuredData = {
      "@context": "https://schema.org",
      "@type": "Book",
      "name": title,
      "description": description,
      "author": {
        "@type": "Person",
        "name": author,
      },
      "genre": genre,
      "inLanguage": langCode ?? "tr",
      "image": coverUrl ?? "https://codexstories.com/icons/Icon-512.png",
      "url": "https://codexstories.com$path",
      if (rating != null && rating > 0)
        "aggregateRating": {
          "@type": "AggregateRating",
          "ratingValue": rating.toStringAsFixed(1),
          "ratingCount": (readCount != null && readCount > 0) ? readCount : 1,
        },
    };

    setSeo(
      title: "$title - $author",
      description: description,
      keywords: [title, author, genre, "roman", "hikaye", "oku", "novel", "online book", "chapter"],
      path: path,
      imageUrl: coverUrl,
      type: "article",
      langCode: langCode,
      structuredData: structuredData,
    );
  }

  static void setDiscussionSeo({
    required String title,
    required String content,
    required String author,
    String? postId,
    String? langCode,
  }) {
    final path = postId != null ? '/discussion?id=$postId' : '/discussions';
    final structuredData = {
      "@context": "https://schema.org",
      "@type": "DiscussionForumPosting",
      "headline": title,
      "articleBody": content,
      "author": {
        "@type": "Person",
        "name": author,
      },
      "inLanguage": langCode ?? "tr",
      "url": "https://codexstories.com$path",
    };

    setSeo(
      title: title,
      description: content.length > 160 ? "${content.substring(0, 157)}..." : content,
      keywords: ["forum", "tartışma", "kitap kulübü", "edebiyat", "yorum", "discussion", "community"],
      path: path,
      type: "article",
      langCode: langCode,
      structuredData: structuredData,
    );
  }

  static void setProfileSeo({
    required String name,
    required String bio,
    String? avatarUrl,
    String? userId,
    String? langCode,
  }) {
    final path = userId != null ? '/user?id=$userId' : '/profile';
    final structuredData = {
      "@context": "https://schema.org",
      "@type": "ProfilePage",
      "mainEntity": {
        "@type": "Person",
        "name": name,
        "description": bio,
        "image": avatarUrl,
        "url": "https://codexstories.com$path",
      }
    };

    setSeo(
      title: "$name - Profil",
      description: bio.isNotEmpty ? bio : "$name adlı yazarın Codex profili, hikayeleri ve okuma listeleri.",
      keywords: [name, "yazar", "profil", "author", "user profile", "kitaplar"],
      path: path,
      imageUrl: avatarUrl,
      type: "profile",
      langCode: langCode,
      structuredData: structuredData,
    );
  }

  static void _setMetaProperty(String property, String content) {
    try {
      var el = html.document.querySelector('meta[property="$property"]');
      if (el == null) {
        el = html.MetaElement()..setAttribute('property', property);
        html.document.head?.append(el);
      }
      el.setAttribute('content', content);
    } catch (_) {}
  }

  static void _setMetaName(String name, String content) {
    try {
      var el = html.document.querySelector('meta[name="$name"]');
      if (el == null) {
        el = html.MetaElement()..setAttribute('name', name);
        html.document.head?.append(el);
      }
      el.setAttribute('content', content);
    } catch (_) {}
  }
}
