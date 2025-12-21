import 'package:rumour/feature/chat_room/domain/model/chat_message.dart';

class ChatPage {
  final List<ChatMessage> messages;
  final ChatCursor? nextCursor;
  final bool hasMore;

  const ChatPage({
    required this.messages,
    required this.nextCursor,
    required this.hasMore,
  });
}

class ChatCursor {
  final Object lastDocument;
  ChatCursor(this.lastDocument);
}
