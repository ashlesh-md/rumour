import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rumour/feature/chat_room/data/datasource/chat_firestore_datasource.dart';
import 'package:rumour/feature/chat_room/data/dto/chat_message_model.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_message.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_page.dart';
import 'package:rumour/feature/chat_room/domain/repository/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatFirestoreDataSource ds;

  ChatRepositoryImpl(this.ds);

  @override
  Future<ChatPage> loadInitial(String roomCode) async {
    final snapshot = await ds.fetchInitial(roomCode, limit);

    final messages = snapshot.docs.map(ChatMessageModel.fromFirestore).toList();

    final lastDoc = snapshot.docs.isNotEmpty ? snapshot.docs.last : null;

    return ChatPage(
      messages: messages,
      nextCursor: lastDoc != null ? ChatCursor(lastDoc) : null,
      hasMore: snapshot.docs.length == limit,
    );
  }

  @override
  Future<ChatPage> loadMore(String roomCode, ChatCursor cursor) async {
    final snapshot = await ds.fetchMore(
      roomCode,
      cursor.lastDocument as DocumentSnapshot,
      limit,
    );

    final messages = snapshot.docs.map(ChatMessageModel.fromFirestore).toList();

    final lastDoc = snapshot.docs.isNotEmpty ? snapshot.docs.last : null;

    return ChatPage(
      messages: messages,
      nextCursor: lastDoc != null ? ChatCursor(lastDoc) : null,
      hasMore: snapshot.docs.length == limit,
    );
  }

  @override
  Stream<ChatMessage?> listenLatest(String roomCode) {
    return ds.listenLatest(roomCode).map((snap) {
      final firstSnap = snap.docs.firstOrNull;
      if (firstSnap == null) {
        return null;
      }
      return ChatMessageModel.fromFirestore(firstSnap);
    });
  }

  @override
  Future<void> sendMessage(String roomCode, ChatMessage message) async {
    await ds.sendMessage(roomCode, message.toMap());
  }

  @override
  Stream<int> watchMembersCount(String roomCode) {
    return ds.streamUniqueUserCount(roomCode);
  }

  @override
  int get limit => 30;
}
