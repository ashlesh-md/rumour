import 'package:rumour/feature/chat_room/view/statemachine/chat_room_event.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_state.dart';
import 'package:statemachine/statemachine.dart';

class ChatRoomAnalyticsHandler
    extends AnalyticsEventHandler<ChatRoomEvent, ChatRoomState> {
  @override
  Map<String, dynamic>? getEventParams(
    ChatRoomEvent event,
    ChatRoomState state,
  ) {
    return null;
  }

  @override
  void sendEvent(ChatRoomEvent event, ChatRoomState state) {}
}
