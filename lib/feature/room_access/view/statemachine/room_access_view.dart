import 'package:flutter/cupertino.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_analytics_handler.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_event.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_side_effect.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_state.dart';
import 'package:statemachine/statemachine.dart';

class RoomAccessView
    extends
        StateMachineWidget<
          RoomAccessEvent,
          RoomAccessState,
          RoomAccessSideEffectAsyncSideEffect,
          RoomAccessSideEffectUISideEffect
        > {
  const RoomAccessView({super.key});

  @override
  Widget buildLayout(
    RoomAccessState state,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) {
    return GestureDetector(
      onTap: () => dispatchEvent(RoomCodeEntered()),
      child: Center(child: Text('Access View')),
    );
  }

  @override
  void handleUISideEffect(
    BuildContext context,
    RoomAccessSideEffectUISideEffect sideEffect,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) {
    switch (sideEffect) {
      case NavigateToScreen _:
        {
          push(context, sideEffect.screen, extra: sideEffect.screen);
        }
    }
  }

  @override
  StateMachine<
    RoomAccessEvent,
    RoomAccessState,
    RoomAccessSideEffectAsyncSideEffect,
    RoomAccessSideEffectUISideEffect
  >
  injectStateMachine() {
    return StateMachineImpl(
      RoomAccessState(),
      RoomAccessEventHandler(),
      RoomAccessSideEffectAsyncSideEffectHandler(),
      RoomAccessAnalyticsHandler(),
    );
  }
}
