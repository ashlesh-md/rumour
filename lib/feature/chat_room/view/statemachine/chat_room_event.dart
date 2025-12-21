import 'package:rumour/core/navigation/app_screen.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_message.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_page.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_side_effect.dart';
import 'package:rumour/feature/chat_room/view/statemachine/chat_room_state.dart';
import 'package:statemachine/statemachine.dart';

sealed class ChatRoomEvent extends Event {
  ChatRoomEvent(super.eventName);
}

class Initialize extends ChatRoomEvent {
  Initialize() : super("");
}

class LoadOlderMessages extends ChatRoomEvent {
  LoadOlderMessages() : super("");
}

class NewMessageReceived extends ChatRoomEvent {
  final ChatMessage? message;
  NewMessageReceived(this.message) : super("");
}

class SendMessagePressed extends ChatRoomEvent {
  SendMessagePressed() : super("");
}

class ChatMessagesFetched extends ChatRoomEvent {
  ChatPage chatPage;
  ChatMessagesFetched(this.chatPage) : super("");
}

class UpdateMembersCount extends ChatRoomEvent {
  int count;
  UpdateMembersCount(this.count) : super("");
}

class AcknowledgeClicked extends ChatRoomEvent {
  AcknowledgeClicked() : super("");
}

class ChatRoomEventHandler
    extends
        EventHandler<
          ChatRoomEvent,
          ChatRoomState,
          ChatRoomAsyncSideEffect,
          ChatRoomUISideEffect
        > {
  @override
  Next<ChatRoomState?, ChatRoomAsyncSideEffect?, ChatRoomUISideEffect?>
  handleEvent(ChatRoomEvent event, ChatRoomState state) {
    switch (event) {
      case Initialize _:
        {
          if (state.extra is ChatRoomScreen) {
            final extra = (state.extra as ChatRoomScreen);

            return Next(
              state: state
                ..updateRoomCode(extra.chatRoomCode)
                ..updateUserIdentity(extra.identity)
                ..updateShowUserDetailsStatus(!extra.localIdentityExists),
              asyncSideEffect: LoadInitialMessages(roomCode: state.roomCode),
            );
          }
          return Next();
        }
      case LoadOlderMessages _:
        {
          if (!state.hasMore || state.isLoadingMore || state.cursor == null) {
            return Next();
          }

          return Next(
            state: state..updateLoadingMoreStatus(true),
            asyncSideEffect: LoadMoreChats(
              roomCode: state.roomCode,
              cursor: state.cursor!,
            ),
          );
        }
      case NewMessageReceived _:
        {
          return Next(state: state..addNewMessage(event.message));
        }
      case SendMessagePressed _:
        {
          return Next(
            asyncSideEffect: SendNewMessage(
              roomCode: state.roomCode,
              message: state.getNewMessage(),
            ),
          );
        }
      case ChatMessagesFetched _:
        {
          return Next(state: state..insertLoadedMessages(event.chatPage));
        }
      case UpdateMembersCount _:
        {
          return Next(state: state..updateMembersCount(event.count));
        }
      case AcknowledgeClicked _:
      {
        return Next(state: state..updateShowUserDetailsStatus(false));
      }
    }
  }
}
