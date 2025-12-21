import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rumour/core/injection/injection.dart';
import 'package:rumour/core/navigation/app_router.dart';
import 'package:rumour/core/theme/text_styles.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_message.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_analytics_handler.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_event.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_side_effect.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_state.dart';
import 'package:rumour/feature/chat_room/view/widget/anonymous_identity_view.dart';
import 'package:rumour/utils/date_time_utils.dart';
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
  void init(ChatRoomState state, DispatchEvent<ChatRoomEvent> dispatchEvent) {
    dispatchEvent(Initialize());

    state.scrollController.addListener(() {
      final pos = state.scrollController.position;
      if (pos.pixels >= pos.maxScrollExtent - 100) {
        dispatchEvent(LoadOlderMessages());
      }
    });

    super.init(state, dispatchEvent);
  }

  @override
  Widget buildLayout(
    ChatRoomState state,
    DispatchEvent<ChatRoomEvent> dispatchEvent,
  ) {
    final colors = Theme.of(globalNavigatorKey.currentContext!).colorScheme;

    if (state.showUserDetails) {
      return AnonymousIdentityView(
        alias: state.identity?.name ?? '',
        onContinue: () {
          dispatchEvent(AcknowledgeClicked());
        },
      );
    }
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            child: _buildMessageList(colors, state),
          ),
        ),
        _buildInputBar(colors, state, dispatchEvent),
      ],
    );
  }

  Widget _buildMessageList(ColorScheme colors, ChatRoomState state) {
    final messages = state.messages;

    return ListView.builder(
      controller: state.scrollController,
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];
        final widgets = <Widget>[];

        if (_isNewDay(index, messages)) {
          widgets.add(_dateSeparator(colors, message.createdAt));
        }

        widgets.add(_buildMessageItem(colors, message, state, index, messages));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: widgets,
        );
      },
    );
  }

  Widget _dateSeparator(ColorScheme colors, DateTime date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: colors.surfaceBright,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            DateTimeUtils.formatDate(date),
            style: const TextStyle(fontSize: 12),
          ),
        ),
      ),
    );
  }

  bool _isNewDay(int index, List<ChatMessage> messages) {
    if (index == messages.length - 1) return true;

    final current = messages[index].createdAt;
    final next = messages[index + 1].createdAt;

    return !DateUtils.isSameDay(current, next);
  }

  Widget _buildMessageItem(
    ColorScheme colors,
    ChatMessage message,
    ChatRoomState state,
    int index,
    List<ChatMessage> messages,
  ) {
    final isMine = state.isMine(message.userId);
    final showSender = _shouldShowSender(index, messages, state);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: isMine
          ? _buildOutgoingMessage(colors, message, showSender)
          : _buildIncomingMessage(colors, message, showSender),
    );
  }

  bool _shouldShowSender(
    int index,
    List<ChatMessage> messages,
    ChatRoomState state,
  ) {
    if (index == messages.length - 1) return true;

    final current = messages[index];
    final next = messages[index + 1];

    return current.userId != next.userId;
  }

  Widget _buildIncomingMessage(
    ColorScheme colors,
    ChatMessage message,
    bool showSender,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showSender)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              "@${message.userName.replaceAll(' ', '')}",
              style: CustomTextStyles.m3LabelMedium.copyWith(
                color: colors.onSurface,
              ),
            ),
          ),
        _buildBubble(
          colors: colors,
          textColor: colors.onSurface,
          text: message.text,
          time: message.createdAt,
          isMine: false,
        ),
      ],
    );
  }

  Widget _buildOutgoingMessage(
    ColorScheme colors,
    ChatMessage message,
    bool showSender,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (showSender)
          Padding(
            padding: EdgeInsets.only(bottom: 4),
            child: Text(
              "You",
              style: CustomTextStyles.m3LabelSmall.copyWith(
                color: colors.onSurface,
              ),
            ),
          ),
        _buildBubble(
          colors: colors,
          textColor: colors.onPrimary,
          text: message.text,
          time: message.createdAt,
          isMine: true,
        ),
      ],
    );
  }

  Widget _buildBubble({
    required ColorScheme colors,
    required Color textColor,
    required String text,
    required DateTime time,
    required bool isMine,
  }) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 280),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: isMine ? colors.primary : colors.surfaceDim,
        borderRadius: BorderRadius.only(
          topLeft: isMine ? const Radius.circular(12) : Radius.zero,
          topRight: isMine ? Radius.zero : const Radius.circular(12),
          bottomLeft: const Radius.circular(12),
          bottomRight: const Radius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: isMine
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Container(
                padding: EdgeInsets.only(bottom: 16.0),
                constraints: BoxConstraints(minWidth: 40),
                child: Text(
                  text,
                  textAlign: TextAlign.left,
                  style: CustomTextStyles.m3LabelLarge.copyWith(
                    color: textColor,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Text(
                  DateTimeUtils.formatTime(time),
                  style: CustomTextStyles.m3LabelExtraSmall.copyWith(
                    color: isMine ? colors.outline : colors.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar(
    ColorScheme colors,
    ChatRoomState state,
    DispatchEvent<ChatRoomEvent> dispatchEvent,
  ) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Row(
          children: [
            Expanded(child: _buildTextInput(colors, state)),
            const SizedBox(width: 12),
            _buildSendButton(colors, dispatchEvent),
          ],
        ),
      ),
    );
  }

  Widget _buildTextInput(ColorScheme colors, ChatRoomState state) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(color: colors.surfaceDim),
        child: TextField(
          controller: state.inputController,
          minLines: 1,
          maxLines: 4,
          inputFormatters: [LengthLimitingTextInputFormatter(256)],
          textInputAction: TextInputAction.send,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.zero,
            hintText: 'Type a message',
            hintStyle: TextStyle(color: colors.onSurfaceVariant),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            filled: false,
          ),
          cursorColor: colors.primary,
        ),
      ),
    );
  }

  Widget _buildSendButton(
    ColorScheme colors,
    DispatchEvent<ChatRoomEvent> dispatchEvent,
  ) {
    return GestureDetector(
      onTap: () => dispatchEvent(SendMessagePressed()),
      child: Container(
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: colors.primary,
          shape: BoxShape.circle,
        ),
        child: Image.asset('assets/icons/ic_send.png', height: 20, width: 20),
      ),
    );
  }

  @override
  AppBar? getAppBar(
    ChatRoomState state,
    DispatchEvent<ChatRoomEvent> dispatchEvent,
  ) {
    return _buildAppBar(state, globalNavigatorKey.currentContext!);
  }

  AppBar _buildAppBar(ChatRoomState state, BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AppBar(
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: EdgeInsets.only(left: 16),
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.surfaceBright,
          ),
          child: const Icon(Icons.arrow_back_ios_new, size: 18),
        ),
      ),
      title: Column(
        children: [
          Text(
            'Room #${state.roomCode}',
            style: TextStyle(
              color: colors.onSurface,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${state.membersCount} ${state.membersCount == 1 ? 'member' : 'members'}',
            style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12),
          ),
        ],
      ),
      centerTitle: true,
      actions: const [SizedBox(width: 48)],
    );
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
      ChatRoomAsyncSideEffectHandler(chatRepository: mainModule()),
      ChatRoomAnalyticsHandler(),
    );
  }
}
