import 'package:rumour/core/navigation/app_router.dart';
import 'package:rumour/feature/room_access/domain/model/user_identity.dart';
import 'package:statemachine/statemachine.dart';

sealed class AppScreen extends Screen {
  AppScreen(super.path);
}

class RoomAccessScreen extends AppScreen {
  RoomAccessScreen() : super(ScreenPaths.access);
}

class ChatRoomScreen extends AppScreen {
  UserIdentity identity;
  String chatRoomCode;
  bool localIdentityExists;
  ChatRoomScreen({
    required this.identity,
    required this.chatRoomCode,
    required this.localIdentityExists,
  }) : super(ScreenPaths.chatRoom);
}
