import 'package:rumour/feature/room_access/domain/model/user_identity.dart';
import 'package:rumour/feature/room_access/domain/repository/user_repository.dart';

class ResolveUserIdentityUsecase {
  final UserRepository _userRepository;

  ResolveUserIdentityUsecase({required UserRepository userRepository})
    : _userRepository = userRepository;

  Future<UserIdentity> execute(String roomCode) async {
    final existingIdentity = await _userRepository.getLocalUserIdentity(
      roomCode,
    );
    if (existingIdentity != null) {
      return existingIdentity;
    }

    final anonymousIdentity = await _userRepository.generateAnonymousUser();
    await _userRepository.saveLocalUserIdentity(roomCode, anonymousIdentity);

    return anonymousIdentity;
  }
}
