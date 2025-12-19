import 'package:rumour/core/navigation/app_screen.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_side_effect.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_state.dart';
import 'package:statemachine/statemachine.dart';

sealed class RoomAccessEvent extends Event {
  RoomAccessEvent(super.eventName);
}

class RoomCodeEntered extends RoomAccessEvent {
  RoomCodeEntered() : super("");
}

class RoomAccessEventHandler
    extends
        EventHandler<
          RoomAccessEvent,
          RoomAccessState,
          RoomAccessSideEffectAsyncSideEffect,
          RoomAccessSideEffectUISideEffect
        > {
  @override
  Next<
    RoomAccessState?,
    RoomAccessSideEffectAsyncSideEffect?,
    RoomAccessSideEffectUISideEffect?
  >
  handleEvent(RoomAccessEvent event, RoomAccessState state) {
    switch (event) {
      case RoomCodeEntered _:
      {
        return Next(uiSideEffect: NavigateToScreen(screen: ChatRoomScreen()));
      }
    }
  }
}
