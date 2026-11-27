import 'package:hive/hive.dart';
import 'cached_story.dart';
import 'cached_chapter.dart';
import 'cached_user.dart';
import 'sync_status.dart';

class CachedStoryAdapter extends TypeAdapter<CachedStory> {
  @override
  final int typeId = 0;

  @override
  CachedStory read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CachedStory(
      id: fields[0] as String,
      title: fields[1] as String,
      summary: fields[2] as String,
      coverUrl: fields[3] as String,
      authorId: fields[4] as String,
      authorName: fields[5] as String,
      categories: (fields[6] as List).cast<String>(),
      tags: (fields[7] as List).cast<String>(),
      language: fields[8] as String,
      isOriginal: fields[9] as bool,
      isMature: fields[10] as bool,
      isCompleted: fields[11] as bool,
      freeChapters: fields[12] as int,
      stats: Map<String, dynamic>.from(fields[13] as Map),
      publishedDate: fields[14] as DateTime,
      cachedAt: fields[15] as DateTime,
      lastSyncedAt: fields[16] as DateTime?,
      coAuthorIds: (fields[17] as List?)?.cast<String>() ?? [],
      coAuthorNames: (fields[18] as List?)?.cast<String>() ?? [],
    );
  }

  @override
  void write(BinaryWriter writer, CachedStory obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.summary)
      ..writeByte(3)
      ..write(obj.coverUrl)
      ..writeByte(4)
      ..write(obj.authorId)
      ..writeByte(5)
      ..write(obj.authorName)
      ..writeByte(6)
      ..write(obj.categories)
      ..writeByte(7)
      ..write(obj.tags)
      ..writeByte(8)
      ..write(obj.language)
      ..writeByte(9)
      ..write(obj.isOriginal)
      ..writeByte(10)
      ..write(obj.isMature)
      ..writeByte(11)
      ..write(obj.isCompleted)
      ..writeByte(12)
      ..write(obj.freeChapters)
      ..writeByte(13)
      ..write(obj.stats)
      ..writeByte(14)
      ..write(obj.publishedDate)
      ..writeByte(15)
      ..write(obj.cachedAt)
      ..writeByte(16)
      ..write(obj.lastSyncedAt)
      ..writeByte(17)
      ..write(obj.coAuthorIds)
      ..writeByte(18)
      ..write(obj.coAuthorNames);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CachedStoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CachedChapterAdapter extends TypeAdapter<CachedChapter> {
  @override
  final int typeId = 1;

  @override
  CachedChapter read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CachedChapter(
      id: fields[0] as String,
      storyId: fields[1] as String,
      title: fields[2] as String,
      content: fields[3] as String,
      chapterNumber: fields[4] as int,
      isLocked: fields[5] as bool,
      coinPrice: fields[6] as int?,
      publishedDate: fields[7] as DateTime?,
      cachedAt: fields[8] as DateTime,
      lastSyncedAt: fields[9] as DateTime?,
      stats: fields[10] != null
          ? Map<String, dynamic>.from(fields[10] as Map)
          : null,
    );
  }

  @override
  void write(BinaryWriter writer, CachedChapter obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.storyId)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.content)
      ..writeByte(4)
      ..write(obj.chapterNumber)
      ..writeByte(5)
      ..write(obj.isLocked)
      ..writeByte(6)
      ..write(obj.coinPrice)
      ..writeByte(7)
      ..write(obj.publishedDate)
      ..writeByte(8)
      ..write(obj.cachedAt)
      ..writeByte(9)
      ..write(obj.lastSyncedAt)
      ..writeByte(10)
      ..write(obj.stats);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CachedChapterAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CachedUserAdapter extends TypeAdapter<CachedUser> {
  @override
  final int typeId = 2;

  @override
  CachedUser read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CachedUser(
      uid: fields[0] as String,
      username: fields[1] as String,
      displayName: fields[2] as String?,
      photoURL: fields[3] as String?,
      bio: fields[4] as String?,
      email: fields[5] as String?,
      isPremium: fields[6] as bool,
      isVerified: fields[7] as bool,
      role: fields[8] as String?,
      stats: fields[9] != null
          ? Map<String, dynamic>.from(fields[9] as Map)
          : null,
      coinBalance: fields[10] as int?,
      cachedAt: fields[11] as DateTime,
      lastSyncedAt: fields[12] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, CachedUser obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.uid)
      ..writeByte(1)
      ..write(obj.username)
      ..writeByte(2)
      ..write(obj.displayName)
      ..writeByte(3)
      ..write(obj.photoURL)
      ..writeByte(4)
      ..write(obj.bio)
      ..writeByte(5)
      ..write(obj.email)
      ..writeByte(6)
      ..write(obj.isPremium)
      ..writeByte(7)
      ..write(obj.isVerified)
      ..writeByte(8)
      ..write(obj.role)
      ..writeByte(9)
      ..write(obj.stats)
      ..writeByte(10)
      ..write(obj.coinBalance)
      ..writeByte(11)
      ..write(obj.cachedAt)
      ..writeByte(12)
      ..write(obj.lastSyncedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CachedUserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SyncStatusAdapter extends TypeAdapter<SyncStatus> {
  @override
  final int typeId = 3;

  @override
  SyncStatus read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SyncStatus(
      collectionName: fields[0] as String,
      lastSyncTime: fields[1] as DateTime,
      itemsSynced: fields[2] as int,
      isFullSync: fields[3] as bool,
      errorMessage: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, SyncStatus obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.collectionName)
      ..writeByte(1)
      ..write(obj.lastSyncTime)
      ..writeByte(2)
      ..write(obj.itemsSynced)
      ..writeByte(3)
      ..write(obj.isFullSync)
      ..writeByte(4)
      ..write(obj.errorMessage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SyncStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
