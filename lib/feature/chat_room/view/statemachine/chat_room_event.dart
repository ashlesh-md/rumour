import 'package:rumour/feature/chat_room/view/statemachine/chat_room_side_effect.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_state.dart';
import 'package:statemachine/statemachine.dart';

sealed class ChatRoomEvent extends Event {
  ChatRoomEvent(super.eventName);
}

class ChatRoomEventHandler
    extends
        EventHandler<
          ChatRoomEvent,
          ChatRoomState,
          ChatRoomAsyncSideEffect,
          ChatRoomUISideEffect
        > {
  @override
  Next<ChatRoomState?, ChatRoomAsyncSideEffect?, ChatRoomUISideEffect?>
  handleEvent(ChatRoomEvent event, ChatRoomState state) {
    switch (event) {}
  }
}
