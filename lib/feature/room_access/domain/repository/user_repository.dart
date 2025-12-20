import 'package:rumour/feature/room_access/domain/model/user_identity.dart';

abstract class UserRepository {
  Future<UserIdentity> generateAnonymousUser();
  Future<UserIdentity?> getLocalUserIdentity(String roomCode);
  Future<void> saveLocalUserIdentity(String roomCode, UserIdentity identity);
}