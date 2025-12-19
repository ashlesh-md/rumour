import 'package:rumour/core/navigation/app_router.dart';
import 'package:statemachine/statemachine.dart';

sealed class AppScreen extends Screen {
  AppScreen(super.path);
}

class RoomAccessScreen extends AppScreen {
  RoomAccessScreen() : super(ScreenPaths.access);
}

class ChatRoomScreen extends AppScreen {
  ChatRoomScreen() : super(ScreenPaths.chatRoom);
}
