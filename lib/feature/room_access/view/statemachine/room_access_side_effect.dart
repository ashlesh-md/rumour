import 'package:flutter/widgets.dart';
import 'package:rumour/core/network/api_exception.dart';
import 'package:statemachine/statemachine.dart';

import 'package:rumour/core/navigation/app_screen.dart';
import 'package:rumour/feature/room_access/domain/usecase/resolve_user_identity_usecase.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_event.dart';

sealed class RoomAccessSideEffectAsyncSideEffect extends AsyncSideEffect {}

class FetchAnonymousIdentity extends RoomAccessSideEffectAsyncSideEffect {
  String roomCode;
  FetchAnonymousIdentity({required this.roomCode});
}

class RoomAccessSideEffectAsyncSideEffectHandler
    extends
        AsyncSideEffectHandler<
          RoomAccessEvent,
          RoomAccessSideEffectAsyncSideEffect
        > {
  final ResolveUserIdentityUsecase _resolveUserIdentityUsecase;

  RoomAccessSideEffectAsyncSideEffectHandler({
    required ResolveUserIdentityUsecase resolveUserIdentityUsecase,
  }) : _resolveUserIdentityUsecase = resolveUserIdentityUsecase;

  @override
  void handleSideEffect(
    RoomAccessSideEffectAsyncSideEffect sideEffect,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) async {
    switch (sideEffect) {
      case FetchAnonymousIdentity _:
        {
          if (sideEffect.roomCode.isEmpty) {
            return;
          }
          dispatchEvent(StartedFetching());

          try {
            final model = await _resolveUserIdentityUsecase.execute(
              sideEffect.roomCode,
            );

            if (model.localIdentityExists) {
              dispatchEvent(UserIdentityFound(model.identity));
            } else {
              dispatchEvent(UserIdentityCreated(model.identity));
            }
          } on ApiException catch (exception) {
            switch (exception) {
              case NetworkException _:
                {
                  dispatchEvent(NoInternetFound());
                }
              case TimeoutApiException _:
              case ServerException _:
              case UnknownApiException _:
                {
                  dispatchEvent(FailedToFindUserIdentity(exception.message));
                }
            }
          }
          dispatchEvent(EndedFetching());
        }
    }
  }

  @override
  void dispose() {}
}

sealed class RoomAccessSideEffectUISideEffect extends UISideEffect {}

class NavigateToScreen extends RoomAccessSideEffectUISideEffect {
  AppScreen screen;
  FocusNode focusNode;
  NavigateToScreen({required this.screen, required this.focusNode});
}

class ShowNoInternetPopUp extends RoomAccessSideEffectUISideEffect {}

class ShowSnackbar extends RoomAccessSideEffectUISideEffect {
  String message;
  ShowSnackbar(this.message);
}
