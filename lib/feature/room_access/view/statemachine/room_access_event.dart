import 'package:rumour/core/navigation/app_screen.dart';
import 'package:rumour/feature/room_access/domain/model/user_identity.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_side_effect.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_state.dart';
import 'package:statemachine/statemachine.dart';

sealed class RoomAccessEvent extends Event {
  RoomAccessEvent(super.eventName);
}

class RoomCodeEntered extends RoomAccessEvent {
  RoomCodeEntered() : super("");
}

class UserIdentityFound extends RoomAccessEvent {
  UserIdentity identity;
  UserIdentityFound(this.identity) : super("");
}

class UserIdentityCreated extends RoomAccessEvent {
  UserIdentity identity;
  UserIdentityCreated(this.identity) : super("");
}

class NoInternetFound extends RoomAccessEvent {
  NoInternetFound() : super("");
}

class FailedToFindUserIdentity extends RoomAccessEvent {
  String reason;
  FailedToFindUserIdentity(this.reason) : super("");
}

class ChangeDetected extends RoomAccessEvent {
  ChangeDetected() : super("");
}

class StartedFetching extends RoomAccessEvent {
  StartedFetching() : super("");
}

class EndedFetching extends RoomAccessEvent {
  EndedFetching() : super("");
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
          return Next(
            asyncSideEffect: FetchAnonymousIdentity(roomCode: state.code),
          );
        }
      case UserIdentityFound _:
        {
          return Next(
            state: state..updateFetchingStatus(false),
            uiSideEffect: NavigateToScreen(
              focusNode: state.focusNode,
              screen: ChatRoomScreen(
                identity: event.identity,
                localIdentityExists: true,
                chatRoomCode: state.code,
              ),
            ),
          );
        }
      case UserIdentityCreated _:
        {
          return Next(
            state: state..updateFetchingStatus(false),
            uiSideEffect: NavigateToScreen(
              focusNode: state.focusNode,
              screen: ChatRoomScreen(
                identity: event.identity,
                localIdentityExists: false,
                chatRoomCode: state.code,
              ),
            ),
          );
        }
      case NoInternetFound _:
        {
          return Next(
            state: state..updateFetchingStatus(false),
            uiSideEffect: ShowNoInternetPopUp(),
          );
        }
      case FailedToFindUserIdentity _:
        {
          return Next(
            state: state..updateFetchingStatus(false),
            uiSideEffect: ShowSnackbar(event.reason),
          );
        }
      case ChangeDetected _:
        {
          return Next(state: state);
        }
      case StartedFetching _:
        {
          return Next(state: state..updateFetchingStatus(true));
        }
      case EndedFetching _:
        {
          return Next(
            state: state
              ..updateFetchingStatus(false)
              ..clearText(),
          );
        }
    }
  }
}
