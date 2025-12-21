import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_message.dart';

class ChatMessageModel extends ChatMessage {
  ChatMessageModel({
    required super.id,
    required super.text,
    required super.userId,
    required super.userName,
    required super.avatarUrl,
    required super.createdAt,
  });

  factory ChatMessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    final createdAtRaw = data['createdAt'];

    return ChatMessageModel(
      id: doc.id,
      text: data['text'] ?? '',
      userId: data['userId'] ?? '',
      userName: data['userName'] ?? '',
      avatarUrl: data['avatarUrl'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAtRaw),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'text': text,
      'userId': userId,
      'userName': userName,
      'avatarUrl': avatarUrl,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
