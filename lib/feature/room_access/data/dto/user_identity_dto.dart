class UserIdentityDto {
  final String name;
  final String avatarUrl;

  const UserIdentityDto({required this.name, required this.avatarUrl});

  factory UserIdentityDto.fromJson(Map<String, dynamic> json) {
    final user = (json['results'] as List).first;

    final firstName = user['name']['first'] as String;
    final lastName = user['name']['last'] as String;

    return UserIdentityDto(
      name: '$firstName $lastName',
      avatarUrl: user['picture']['medium'] as String,
    );
  }
}
