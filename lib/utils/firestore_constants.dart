/// Firestore pagination and limit constants used throughout the app.
/// Centralizing these values ensures consistency and makes tuning easier.
class FirestoreConstants {
  // Pagination limits
  static const int defaultPageSize = 20;
  static const int searchLimit = 40;
  static const int feedPageSize = 10;
  static const int trendingLimit = 6;
  static const int followingChunkSize = 10;

  // Default placeholder images
  static const String defaultProfilePic = 'https://picsum.photos/150';
  static const String defaultCoverPic = 'https://picsum.photos/600/300?blur=2';
  static const String placeholderImage = 'https://picsum.photos/150';

  // Default values
  static const String defaultUsername = '@new_user';
  static const String defaultBio = '';
  static const String defaultLocation = '';
  static const List<String> defaultGenres = ['General'];
}
