import 'package:rumour/feature/room_access/domain/model/resolve_user_identity_model.dart';
import 'package:rumour/feature/room_access/domain/repository/user_repository.dart';

class ResolveUserIdentityUsecase {
  final UserRepository _userRepository;

  ResolveUserIdentityUsecase({required UserRepository userRepository})
    : _userRepository = userRepository;

  Future<ResolveUserIdentityModel> execute(String roomCode) async {
    final existingIdentity = await _userRepository.getLocalUserIdentity(
      roomCode,
    );
    if (existingIdentity != null) {
      return ResolveUserIdentityModel(
        identity: existingIdentity,
        localIdentityExists: true,
      );
    }

    final anonymousIdentity = await _userRepository.generateAnonymousUser();
    await _userRepository.saveLocalUserIdentity(roomCode, anonymousIdentity);

    return ResolveUserIdentityModel(
      identity: anonymousIdentity,
      localIdentityExists: false,
    );
  }
}
