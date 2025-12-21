import 'package:cloud_firestore/cloud_firestore.dart';

class ChatFirestoreDataSource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Query _baseQuery(String roomCode, int limit) {
    return firestore
        .collection('rooms')
        .doc(roomCode)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .limit(limit);
  }

  Future<void> ensureRoomExists(String roomCode) async {
    final roomRef = firestore.collection('rooms').doc(roomCode);

    try {
      final snap = await roomRef.get(const GetOptions(source: Source.cache));

      if (snap.exists) return;
    } catch (_) {}

    await roomRef.set({
      'roomCode': roomCode,
      'createdAt': Timestamp.fromDate(DateTime.now()),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<QuerySnapshot> fetchInitial(String roomCode, int limit) async {
    await ensureRoomExists(roomCode);

    try {
      final cached = await _baseQuery(
        roomCode,
        limit,
      ).get(const GetOptions(source: Source.cache));

      if (cached.docs.isNotEmpty) return cached;
    } catch (_) {}

    return _baseQuery(
      roomCode,
      limit,
    ).get(const GetOptions(source: Source.server));
  }

  Future<QuerySnapshot> fetchMore(
    String roomCode,
    DocumentSnapshot lastDoc,
    int limit,
  ) async {
    try {
      final cached = await _baseQuery(
        roomCode,
        limit,
      ).startAfterDocument(lastDoc).get(const GetOptions(source: Source.cache));

      if (cached.docs.isNotEmpty) return cached;
    } catch (_) {}

    return _baseQuery(
      roomCode,
      limit,
    ).startAfterDocument(lastDoc).get(const GetOptions(source: Source.server));
  }

  Stream<QuerySnapshot> listenLatest(String roomCode) {
    return firestore
        .collection('rooms')
        .doc(roomCode)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .limit(1)
        .snapshots(includeMetadataChanges: true);
  }

  Future<void> sendMessage(String roomCode, Map<String, dynamic> data) {
    final now = Timestamp.fromDate(DateTime.now());

    return firestore
        .collection('rooms')
        .doc(roomCode)
        .collection('messages')
        .add({
          ...data,
          'createdAt': data['createdAt'] ?? now,
          'serverCreatedAt': FieldValue.serverTimestamp(),
        });
  }

  Stream<int> streamUniqueUserCount(String roomCode) {
    return FirebaseFirestore.instance
        .collection('rooms')
        .doc(roomCode)
        .collection('messages')
        .snapshots(includeMetadataChanges: true)
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => doc.data()['userId'] as String?)
              .whereType<String>()
              .toSet()
              .length;
        });
  }
}
