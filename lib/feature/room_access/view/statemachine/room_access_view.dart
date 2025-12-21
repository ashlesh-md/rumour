import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:rumour/core/injection/injection.dart';
import 'package:rumour/core/navigation/app_router.dart';
import 'package:rumour/core/theme/text_styles.dart';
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
  void init(
    RoomAccessState state,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => state.focusNode.requestFocus(),
    );

    state.controller.addListener(() => dispatchEvent(ChangeDetected()));
    super.init(state, dispatchEvent);
  }

  @override
  Widget buildLayout(
    RoomAccessState state,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) {
    final colors = Theme.of(globalNavigatorKey.currentContext!).colorScheme;

    if (state.isFetching) {
      return Center(child: Lottie.asset('assets/lotties/loading.zip'));
    }
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 48),
          _buildIcon(colors),
          const SizedBox(height: 24),
          Expanded(
            child: GestureDetector(
              onTap: () => state.focusNode.requestFocus(),
              behavior: HitTestBehavior.translucent,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom,
                    ),
                    physics: const ClampingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Padding(
                          padding: const EdgeInsets.all(36),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildTitle(colors),
                              const SizedBox(height: 8),
                              _buildSubtitle(colors),
                              const SizedBox(height: 32),
                              _buildCodeInput(colors, state, dispatchEvent),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 54),
        ],
      ),
    );
  }

  Widget _buildIcon(ColorScheme colors) {
    return Container(
      height: 64,
      width: 64,
      padding: EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.onPrimary,
      ),
      child: Image.asset('assets/icons/ic_key.png'),
    );
  }

  Widget _buildTitle(ColorScheme colors) {
    return Text(
      'Join A Room',
      style: CustomTextStyles.m3DisplaySmall.copyWith(color: colors.onSurface),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildSubtitle(ColorScheme colors) {
    return Text(
      'Enter the code to join the anon chat room',
      style: CustomTextStyles.m3BodyLarge.copyWith(
        color: colors.onSurfaceVariant,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildCodeInput(
    ColorScheme colors,
    RoomAccessState state,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) {
    return Stack(
      alignment: Alignment.center,
      children: [
        GestureDetector(
          onTap: () => state.focusNode.requestFocus(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            decoration: BoxDecoration(
              color: colors.onPrimary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                state.codeLength,
                (index) => _buildCodeSlot(colors, index, state),
              ),
            ),
          ),
        ),
        _buildHiddenTextField(state, dispatchEvent),
      ],
    );
  }

  Widget _buildHiddenTextField(
    RoomAccessState state,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) {
    return Opacity(
      opacity: 0,
      child: TextField(
        controller: state.controller,
        focusNode: state.focusNode,
        maxLength: state.codeLength,
        keyboardType: TextInputType.text,
        textCapitalization: TextCapitalization.characters,
        enableSuggestions: false,
        autocorrect: false,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp('[A-Z0-9]')),
        ],
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        onEditingComplete: () {
          if (state.code.length != state.codeLength) {
            return;
          }
          dispatchEvent(RoomCodeEntered());
        },
      ),
    );
  }

  Widget _buildCodeSlot(ColorScheme colors, int index, RoomAccessState state) {
    final bool isFilled = index < state.code.length;
    final String char = isFilled ? state.code[index] : '–';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      width: 36,
      child: Transform.translate(
        offset: Offset(0, isFilled ? 0 : 4),
        child: Text(
          char,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  @override
  Future<void> handleUISideEffect(
    BuildContext context,
    RoomAccessSideEffectUISideEffect sideEffect,
    DispatchEvent<RoomAccessEvent> dispatchEvent,
  ) async {
    switch (sideEffect) {
      case NavigateToScreen _:
        {
          await pushForResult(
            context,
            sideEffect.screen,
            extra: sideEffect.screen,
          );
          sideEffect.focusNode.requestFocus();
        }
      case ShowNoInternetPopUp _:
        {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text('No Internet Found'),
                content: Text('Please try again later'),
                actions: [
                  TextButton(
                    onPressed: () => context.pop(),
                    child: Text('Okay'),
                  ),
                ],
              );
            },
          );
        }
      case ShowSnackbar _:
        {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(sideEffect.message)));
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
      RoomAccessSideEffectAsyncSideEffectHandler(
        resolveUserIdentityUsecase: mainModule(),
      ),
      RoomAccessAnalyticsHandler(),
    );
  }
}
