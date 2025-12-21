import 'package:rumour/feature/chat_room/domain/model/chat_message.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_page.dart';

abstract class ChatRepository {
  Future<ChatPage> loadInitial(String roomCode);

  Future<ChatPage> loadMore(String roomCode, ChatCursor cursor);

  Stream<ChatMessage?> listenLatest(String roomCode);

  Future<void> sendMessage(String roomCode, ChatMessage message);

  Stream<int> watchMembersCount(String roomCode);

  int get limit;
}
