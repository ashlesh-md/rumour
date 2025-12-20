class LocalUserIdentityDto {
  final String userId;
  final String name;
  final String avatarUrl;

  const LocalUserIdentityDto({
    required this.userId,
    required this.name,
    required this.avatarUrl,
  });

  factory LocalUserIdentityDto.fromJson(Map<String, dynamic> json) {
    return LocalUserIdentityDto(
      userId: json['userId'] as String,
      name: json['name'] as String,
      avatarUrl: json['avatarUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'avatarUrl': avatarUrl,
    };
  }
}
