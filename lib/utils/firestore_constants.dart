/// Firestore pagination and limit constants used throughout the app.
/// Centralizing these values ensures consistency and makes tuning easier.
class FirestoreConstants {
  // Pagination limits
  static const int defaultPageSize = 20;
  static const int searchLimit = 40;
  static const int feedPageSize = 10;
  static const int trendingLimit = 6;
  static const int followingChunkSize = 10;

  // Default placeholder images (empty strings trigger local fallback widgets)
  static const String defaultProfilePic = '';
  static const String defaultCoverPic = '';
  static const String placeholderImage = '';

  // Default values
  static const String defaultUsername = '@new_user';
  static const String defaultBio = '';
  static const String defaultLocation = '';
  static const List<String> defaultGenres = ['General'];
}
