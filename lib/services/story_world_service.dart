import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';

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
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('deleteStoryCharacter')
          .call({'storyId': storyId, 'characterId': characterId});
    } catch (_) {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('characters')
          .doc(characterId)
          .delete();
    }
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
  Stream<QuerySnapshot> getFactions(String storyId, {int limit = 80}) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('factions')
        .orderBy('name')
        .limit(limit)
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
  Stream<QuerySnapshot> getCharacterRelations(String storyId, {int limit = 120}) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('character_relations')
        .limit(limit)
        .snapshots();
  }

  Future<void> saveCharacterRelation(
      String storyId, String? relationId, Map<String, dynamic> data) async {
    final payload = Map<String, dynamic>.from(data);
    final src = (payload['sourceId'] ?? payload['fromId'] ?? '').toString();
    final dst = (payload['targetId'] ?? payload['toId'] ?? '').toString();
    if (src.isNotEmpty) {
      payload['sourceId'] = src;
      payload['fromId'] = src;
    }
    if (dst.isNotEmpty) {
      payload['targetId'] = dst;
      payload['toId'] = dst;
    }
    if (relationId == null) {
      payload['createdAt'] ??= FieldValue.serverTimestamp();
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('character_relations')
          .add(payload);
    } else {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('character_relations')
          .doc(relationId)
          .set(payload, SetOptions(merge: true));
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
  Stream<QuerySnapshot> getFamilyTrees(String storyId, {int limit = 30}) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('family_trees')
        .orderBy('createdAt', descending: false)
        .limit(limit)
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

  // ═══════════════════════════════════════════════
  // ─── Bonus Lore (Server-Gated Subcollection) ───
  // ═══════════════════════════════════════════════
  Stream<QuerySnapshot> getBonusLore(String storyId, {int limit = 60}) {
    return _db
        .collection('stories')
        .doc(storyId)
        .collection('bonus_lore')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots();
  }

  Future<void> saveBonusLore(
      String storyId, String? loreId, Map<String, dynamic> data) async {
    final payload = Map<String, dynamic>.from(data);
    payload['updatedAt'] = FieldValue.serverTimestamp();
    if (loreId == null) {
      payload['createdAt'] = FieldValue.serverTimestamp();
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('bonus_lore')
          .add(payload);
    } else {
      await _db
          .collection('stories')
          .doc(storyId)
          .collection('bonus_lore')
          .doc(loreId)
          .set(payload, SetOptions(merge: true));
    }
  }

  Future<void> deleteBonusLore(String storyId, String loreId) async {
    await _db
        .collection('stories')
        .doc(storyId)
        .collection('bonus_lore')
        .doc(loreId)
        .delete();
  }

  /// Checks whether [uid] currently satisfies `isSubscriberOrPro(storyId)` in firestore.rules
  /// (Admin / Codex PRO / Story Lore Pass / Active Writer Subscription).
  Future<bool> hasBonusLoreAccess({
    required String storyId,
    required String uid,
    String? authorId,
  }) async {
    if (uid.isEmpty) return false;
    try {
      final userRef = _db.collection('users').doc(uid);
      final futures = <Future<DocumentSnapshot>>[
        userRef.get(),
        userRef.collection('unlocked_lore').doc(storyId).get(),
        if (authorId != null && authorId.isNotEmpty)
          userRef.collection('activeSubscriptions').doc(authorId).get(),
      ];
      final snaps = await Future.wait(futures);
      final userDoc = snaps[0];
      if (userDoc.exists) {
        final u = userDoc.data() as Map<String, dynamic>? ?? {};
        if (u['isAdmin'] == true || u['role'] == 'admin') return true;
        if (u['isPremium'] == true) {
          final exp = u['premiumExpiryDate'];
          if (exp == null) return true;
          if (exp is Timestamp && exp.toDate().isAfter(DateTime.now())) {
            return true;
          }
        }
      }
      if (snaps[1].exists) return true;
      if (snaps.length > 2 && snaps[2].exists) {
        final sub = snaps[2].data() as Map<String, dynamic>? ?? {};
        final exp = sub['expiryDate'];
        if (exp is Timestamp && exp.toDate().isAfter(DateTime.now())) {
          return true;
        }
      }
    } catch (_) {}
    return false;
  }

  /// Purchases a permanent Lore Pass for [storyId] via Cloud Function `purchaseGrowthItem`.
  Future<Map<String, dynamic>> unlockLorePass(
    String storyId, {
    int price = 10,
  }) async {
    final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('purchaseGrowthItem')
        .call({
      'itemType': 'lore_pass',
      'itemId': storyId,
      'storyId': storyId,
      'price': price,
    });
    if (res.data is Map) {
      return Map<String, dynamic>.from(res.data as Map);
    }
    return const {'success': false};
  }
}
