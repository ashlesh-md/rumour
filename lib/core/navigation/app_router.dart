import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_view.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_view.dart';

class ScreenPaths {
  static const String access = '/access';
  static const String chatRoom = '/chat_room';
}

final GlobalKey<NavigatorState> globalNavigatorKey =
    GlobalKey<NavigatorState>();

class AppRouter {
  static final GoRouter routerConfig = GoRouter(
    navigatorKey: globalNavigatorKey,
    initialLocation: ScreenPaths.access,
    routes: [
      GoRoute(
        path: ScreenPaths.access,
        builder: (context, state) => const RoomAccessView(),
      ),
      GoRoute(
        path: ScreenPaths.chatRoom,
        builder: (context, state) => const ChatRoomView(),
      ),
    ],
  );
}
