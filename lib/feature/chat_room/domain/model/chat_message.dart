import 'dart:convert';

class ChatMessage {
  final String id;
  final String text;
  final String userId;
  final String userName;
  final String avatarUrl;
  final DateTime createdAt;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.userId,
    required this.userName,
    required this.avatarUrl,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'text': text,
      'userId': userId,
      'userName': userName,
      'avatarUrl': avatarUrl,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] as String,
      text: map['text'] as String,
      userId: map['userId'] as String,
      userName: map['userName'] as String,
      avatarUrl: map['avatarUrl'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory ChatMessage.fromJson(String source) =>
      ChatMessage.fromMap(json.decode(source) as Map<String, dynamic>);
}
