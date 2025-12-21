import 'dart:async';

import 'package:rumour/feature/chat_room/domain/model/chat_message.dart';
import 'package:rumour/feature/chat_room/domain/repository/chat_repository.dart';
import 'package:statemachine/statemachine.dart';

import 'package:rumour/feature/chat_room/domain/model/chat_page.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_event.dart';

sealed class ChatRoomAsyncSideEffect extends AsyncSideEffect {}

class LoadMoreChats extends ChatRoomAsyncSideEffect {
  String roomCode;
  ChatCursor cursor;
  LoadMoreChats({required this.roomCode, required this.cursor});
}

class LoadInitialMessages extends ChatRoomAsyncSideEffect {
  String roomCode;
  LoadInitialMessages({required this.roomCode});
}

class SendNewMessage extends ChatRoomAsyncSideEffect {
  String roomCode;
  ChatMessage message;
  SendNewMessage({required this.roomCode, required this.message});
}

class ChatRoomAsyncSideEffectHandler
    extends AsyncSideEffectHandler<ChatRoomEvent, ChatRoomAsyncSideEffect> {
  final ChatRepository _chatRepository;

  ChatRoomAsyncSideEffectHandler({required ChatRepository chatRepository})
    : _chatRepository = chatRepository;

  StreamSubscription? _newMessageSubscription;
  StreamSubscription? _membersCountSubscription;

  @override
  void handleSideEffect(
    ChatRoomAsyncSideEffect sideEffect,
    DispatchEvent<ChatRoomEvent> dispatchEvent,
  ) async {
    switch (sideEffect) {
      case LoadInitialMessages _:
        {
          final chatPage = await _chatRepository.loadInitial(
            sideEffect.roomCode,
          );

          dispatchEvent(ChatMessagesFetched(chatPage));

          final newMessageStream = _chatRepository.listenLatest(
            sideEffect.roomCode,
          );

          _newMessageSubscription = newMessageStream.listen((event) {
            dispatchEvent(NewMessageReceived(event));
          });

          final membersCountStream = _chatRepository.watchMembersCount(
            sideEffect.roomCode,
          );

          _membersCountSubscription = membersCountStream.listen((count) {
            dispatchEvent(UpdateMembersCount(count));
          });
        }
      case LoadMoreChats _:
        {
          final chatPage = await _chatRepository.loadMore(
            sideEffect.roomCode,
            sideEffect.cursor,
          );

          dispatchEvent(ChatMessagesFetched(chatPage));
        }
      case SendNewMessage _:
        {
          if (sideEffect.message.text.isEmpty) {
            return;
          }
          await _chatRepository.sendMessage(
            sideEffect.roomCode,
            sideEffect.message,
          );
        }
    }
  }

  @override
  void dispose() {
    _newMessageSubscription?.cancel();
    _membersCountSubscription?.cancel();
  }
}

sealed class ChatRoomUISideEffect extends UISideEffect {}
