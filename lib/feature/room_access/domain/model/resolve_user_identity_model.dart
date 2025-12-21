import 'package:rumour/feature/room_access/domain/model/user_identity.dart';

class ResolveUserIdentityModel {
  UserIdentity identity;
  bool localIdentityExists;
  ResolveUserIdentityModel({
    required this.identity,
    required this.localIdentityExists,
  });
}
