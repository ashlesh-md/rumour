import 'package:flutter/cupertino.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_analytics_handler.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_event.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_side_effect.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_state.dart';
import 'package:statemachine/statemachine.dart';

class ChatRoomView
    extends
        StateMachineWidget<
          ChatRoomEvent,
          ChatRoomState,
          ChatRoomAsyncSideEffect,
          ChatRoomUISideEffect
        > {
  const ChatRoomView({super.key});

  @override
  Widget buildLayout(
    ChatRoomState state,
    DispatchEvent<ChatRoomEvent> dispatchEvent,
  ) {
    return GestureDetector(child: Center(child: Text('Chat Room')));
  }

  @override
  void handleUISideEffect(
    BuildContext context,
    ChatRoomUISideEffect sideEffect,
    DispatchEvent<ChatRoomEvent> dispatchEvent,
  ) {
    switch (sideEffect) {}
  }

  @override
  StateMachine<
    ChatRoomEvent,
    ChatRoomState,
    ChatRoomAsyncSideEffect,
    ChatRoomUISideEffect
  >
  injectStateMachine() {
    return StateMachineImpl(
      ChatRoomState(),
      ChatRoomEventHandler(),
      ChatRoomAsyncSideEffectHandler(),
      ChatRoomAnalyticsHandler(),
    );
  }
}
