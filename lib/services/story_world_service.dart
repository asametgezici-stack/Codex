import 'package:cloud_firestore/cloud_firestore.dart';

class StoryWorldService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- Characters ---
  Stream<QuerySnapshot> getCharacters(String storyId, {int limit = 100}) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('characters')
        .limit(limit)
        .snapshots();
  }

  Future<void> saveCharacter(String storyId, String? characterId, Map<String, dynamic> data) async {
    if (characterId == null) {
      await _db.collection('stories').doc(storyId).collection('characters').add(data);
    } else {
      await _db.collection('stories').doc(storyId).collection('characters').doc(characterId).set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteCharacter(String storyId, String characterId) async {
    await _db.collection('stories').doc(storyId).collection('characters').doc(characterId).delete();
  }

  // --- Glossary ---
  Stream<QuerySnapshot> getGlossary(String storyId, {int limit = 150}) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('glossary')
        .orderBy('term')
        .limit(limit)
        .snapshots();
  }

  Future<void> saveGlossaryTerm(String storyId, String? termId, Map<String, dynamic> data) async {
    if (termId == null) {
      await _db.collection('stories').doc(storyId).collection('glossary').add(data);
    } else {
      await _db.collection('stories').doc(storyId).collection('glossary').doc(termId).set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteGlossaryTerm(String storyId, String termId) async {
    await _db.collection('stories').doc(storyId).collection('glossary').doc(termId).delete();
  }

  // --- Timeline ---
  Stream<QuerySnapshot> getTimeline(String storyId, {int limit = 100}) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('timeline')
        .orderBy('order')
        .limit(limit)
        .snapshots();
  }

  Future<void> saveTimelineEvent(String storyId, String? eventId, Map<String, dynamic> data) async {
    if (eventId == null) {
      final countSnap = await _db
          .collection('stories')
          .doc(storyId)
          .collection('timeline')
          .count()
          .get();
      data['order'] = countSnap.count ?? 0;
      await _db.collection('stories').doc(storyId).collection('timeline').add(data);
    } else {
      await _db.collection('stories').doc(storyId).collection('timeline').doc(eventId).set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteTimelineEvent(String storyId, String eventId) async {
    await _db.collection('stories').doc(storyId).collection('timeline').doc(eventId).delete();
  }

  Future<void> reorderTimeline(String storyId, List<DocumentSnapshot> docs) async {
    final batch = _db.batch();
    for (int i = 0; i < docs.length; i++) {
      batch.update(docs[i].reference, {'order': i});
    }
    await batch.commit();
  }

  // ═══════════════════════════════════════════════
  // ─── Factions ──────────────────────────────────
  // ═══════════════════════════════════════════════
  Stream<QuerySnapshot> getFactions(String storyId) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('factions')
        .orderBy('name')
        .snapshots();
  }

  Future<void> saveFaction(
      String storyId, String? factionId, Map<String, dynamic> data) async {
    if (factionId == null) {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('factions')
          .add(data);
    } else {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('factions')
          .doc(factionId)
          .set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteFaction(String storyId, String factionId) async {
    await _db
        .collection('stories')
        .doc(storyId)
        .collection('factions')
        .doc(factionId)
        .delete();
  }

  // ═══════════════════════════════════════════════
  // ─── Character Relations ───────────────────────
  // ═══════════════════════════════════════════════
  Stream<QuerySnapshot> getCharacterRelations(String storyId) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('character_relations')
        .snapshots();
  }

  Future<void> saveCharacterRelation(
      String storyId, String? relationId, Map<String, dynamic> data) async {
    if (relationId == null) {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('character_relations')
          .add(data);
    } else {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('character_relations')
          .doc(relationId)
          .set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteCharacterRelation(
      String storyId, String relationId) async {
    await _db
        .collection('stories')
        .doc(storyId)
        .collection('character_relations')
        .doc(relationId)
        .delete();
  }

  // ═══════════════════════════════════════════════
  // ─── Family Trees ──────────────────────────────
  // ═══════════════════════════════════════════════
  Stream<QuerySnapshot> getFamilyTrees(String storyId) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('family_trees')
        .orderBy('createdAt', descending: false)
        .snapshots();
  }

  Future<DocumentReference> saveFamilyTree(
      String storyId, String? treeId, Map<String, dynamic> data) async {
    if (treeId == null) {
      data['createdAt'] = FieldValue.serverTimestamp();
      return await _db
          .collection('stories')
          .doc(storyId)
          .collection('family_trees')
          .add(data);
    } else {
      final ref = _db
          .collection('stories')
          .doc(storyId)
          .collection('family_trees')
          .doc(treeId);
      await ref.set(data, SetOptions(merge: true));
      return ref;
    }
  }

  Future<void> deleteFamilyTree(String storyId, String treeId) async {
    // Delete all members first
    final members = await _db
        .collection('stories')
        .doc(storyId)
        .collection('family_trees')
        .doc(treeId)
        .collection('members')
        .get();
    final batch = _db.batch();
    for (final doc in members.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
    // Then delete tree
    await _db
        .collection('stories')
        .doc(storyId)
        .collection('family_trees')
        .doc(treeId)
        .delete();
  }

  Stream<QuerySnapshot> getFamilyMembers(
      String storyId, String treeId, {int limit = 100}) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('family_trees')
        .doc(treeId)
        .collection('members')
        .orderBy('order')
        .limit(limit)
        .snapshots();
  }

  Future<void> saveFamilyMember(
      String storyId, String treeId, String? memberId, Map<String, dynamic> data) async {
    if (memberId == null) {
      final countSnap = await _db
          .collection('stories')
          .doc(storyId)
          .collection('family_trees')
          .doc(treeId)
          .collection('members')
          .count()
          .get();
      data['order'] = countSnap.count ?? 0;
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('family_trees')
          .doc(treeId)
          .collection('members')
          .add(data);
    } else {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('family_trees')
          .doc(treeId)
          .collection('members')
          .doc(memberId)
          .set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteFamilyMember(
      String storyId, String treeId, String memberId) async {
    await _db
        .collection('stories')
        .doc(storyId)
        .collection('family_trees')
        .doc(treeId)
        .collection('members')
        .doc(memberId)
        .delete();
  }

  // ═══════════════════════════════════════════════
  // ─── Map Pins ──────────────────────────────────
  // ═══════════════════════════════════════════════
  Stream<QuerySnapshot> getMapPins(String storyId) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('map_pins')
        .snapshots();
  }

  Future<void> saveMapPin(
      String storyId, String? pinId, Map<String, dynamic> data) async {
    if (pinId == null) {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('map_pins')
          .add(data);
    } else {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('map_pins')
          .doc(pinId)
          .set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteMapPin(String storyId, String pinId) async {
    await _db
        .collection('stories')
        .doc(storyId)
        .collection('map_pins')
        .doc(pinId)
        .delete();
  }

  // ─── World Map URL ────────────────────────────
  Future<void> saveWorldMapUrl(String storyId, String url) async {
    await _db.collection('stories').doc(storyId).set(
      {'worldMapUrl': url},
      SetOptions(merge: true),
    );
  }
}
