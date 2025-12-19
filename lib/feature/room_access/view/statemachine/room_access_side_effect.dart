import 'package:rumour/core/navigation/app_screen.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_event.dart';
import 'package:statemachine/statemachine.dart';

sealed class RoomAccessSideEffectAsyncSideEffect extends AsyncSideEffect {}

sealed class RoomAccessSideEffectUISideEffect extends UISideEffect {}

class NavigateToScreen extends RoomAccessSideEffectUISideEffect {
  AppScreen screen;
  NavigateToScreen({required this.screen});
}

class RoomAccessSideEffectAsyncSideEffectHandler
    extends
        AsyncSideEffectHandler<
          RoomAccessEvent,
          RoomAccessSideEffectAsyncSideEffect
        > {
  @override
  void handleSideEffect(
    RoomAccessSideEffectAsyncSideEffect sideEffect,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) {
    switch (sideEffect) {}
  }

  @override
  void dispose() {}
}
