import 'package:rumour/feature/chat_room/view/statemachine/chat_room_event.dart';
import 'package:statemachine/statemachine.dart';

sealed class ChatRoomAsyncSideEffect extends AsyncSideEffect {}

sealed class ChatRoomUISideEffect extends UISideEffect {}

class ChatRoomAsyncSideEffectHandler
    extends AsyncSideEffectHandler<ChatRoomEvent, ChatRoomAsyncSideEffect> {
  @override
  void handleSideEffect(
    ChatRoomAsyncSideEffect sideEffect,
    DispatchEvent<ChatRoomEvent> dispatchEvent,
  ) {
    switch (sideEffect) {}
  }

  @override
  void dispose() {}
}
