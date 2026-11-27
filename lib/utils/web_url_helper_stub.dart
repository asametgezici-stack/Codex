class WebUrlHelper {
  static void initUrlStrategy() {}
  static void setUrl(String path) {}
  static void replaceUrl(String path) {}
  static String getCurrentPath() => '/';
  static String getCurrentFullPath() => '/';
  static String getInitialFullPath() => '/';
  static Map<String, String> getQueryParams() => {};
  static void onPopState(void Function(String path) callback) {}
  static void setTitle(String title) {}
  static void goBack() {}
  
  static void updateLocale(String langCode) {}
  static void setCanonical(String url) {}
  static void setStructuredData(Map<String, dynamic> jsonLd) {}
  static void setSeo({
    required String title,
    required String description,
    List<String>? keywords,
    String? path,
    String? imageUrl,
    String? type,
    String? langCode,
    Map<String, dynamic>? structuredData,
  }) {}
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
  }) {}
  static void setDiscussionSeo({
    required String title,
    required String content,
    required String author,
    String? postId,
    String? langCode,
  }) {}
  static void setProfileSeo({
    required String name,
    required String bio,
    String? avatarUrl,
    String? userId,
    String? langCode,
  }) {}
}
