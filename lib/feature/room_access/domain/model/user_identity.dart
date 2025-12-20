import 'dart:convert';

class UserIdentity {
  final String userId;
  final String name;
  final String avatarUrl;

  const UserIdentity({
    required this.userId,
    required this.name,
    required this.avatarUrl,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'name': name,
      'avatarUrl': avatarUrl,
    };
  }

  factory UserIdentity.fromMap(Map<String, dynamic> map) {
    return UserIdentity(
      userId: map['userId'] as String,
      name: map['name'] as String,
      avatarUrl: map['avatarUrl'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserIdentity.fromJson(String source) => UserIdentity.fromMap(json.decode(source) as Map<String, dynamic>);
}
