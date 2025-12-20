import 'package:rumour/feature/room_access/data/dto/local_user_identity_dto.dart';
import 'package:rumour/feature/room_access/data/dto/user_identity_dto.dart';
import 'package:rumour/feature/room_access/domain/model/user_identity.dart';
import 'package:uuid/uuid.dart';

extension UserIdentityDtoMapper on UserIdentityDto {
  UserIdentity toDomain() {
    return UserIdentity(userId: Uuid().v4(), name: name, avatarUrl: avatarUrl);
  }
}

extension UserIdentityLocalDtoMapper on LocalUserIdentityDto {
  UserIdentity toDomain() {
    return UserIdentity(userId: userId, name: name, avatarUrl: avatarUrl);
  }
}
