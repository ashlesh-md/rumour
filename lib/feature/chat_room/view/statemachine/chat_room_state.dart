import 'package:flutter/material.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_message.dart';
import 'package:rumour/feature/chat_room/domain/model/chat_page.dart';
import 'package:rumour/feature/room_access/domain/model/user_identity.dart';
import 'package:statemachine/statemachine.dart';
import 'package:uuid/uuid.dart';

class ChatRoomState extends BaseState {
  UserIdentity? _identity;
  UserIdentity? get identity => _identity;

  String? _roomCode;
  String get roomCode => _roomCode ?? '';

  final TextEditingController _inputController = TextEditingController();
  TextEditingController get inputController => _inputController;

  final ScrollController _scrollController = ScrollController();
  ScrollController get scrollController => _scrollController;

  final List<ChatMessage> _messages = [];
  List<ChatMessage> get messages => _messages;

  ChatCursor? _cursor;
  ChatCursor? get cursor => _cursor;

  bool _hasMore = true;
  bool get hasMore => _hasMore;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  bool _showUserDetails = false;
  bool get showUserDetails => _showUserDetails;

  int _membersCount = 1;
  int get membersCount => _membersCount;

  bool isMine(String messageOwnerId) {
    return _identity?.userId == messageOwnerId;
  }

  void updateRoomCode(String code) {
    _roomCode = code;
  }

  void updateUserIdentity(UserIdentity identity) {
    _identity = identity;
  }

  void insertLoadedMessages(ChatPage page) {
    _messages.addAll(page.messages);
    _cursor = page.nextCursor;
    _hasMore = page.hasMore;
    _isLoadingMore = false;
  }

  void addNewMessage(ChatMessage? message) {
    if (message == null || _messages.firstOrNull?.id == message.id) {
      return;
    }
    _messages.insert(0, message);
    _inputController.clear();
  }

  void updateShowUserDetailsStatus(bool value) {
    _showUserDetails = value;
  }

  ChatMessage getNewMessage() {
    return ChatMessage(
      id: Uuid().v4(),
      text: _inputController.text.trim(),
      userId: _identity!.userId,
      userName: _identity!.name,
      avatarUrl: _identity!.avatarUrl,
      createdAt: DateTime.now(),
    );
  }

  void updateLoadingMoreStatus(bool value) {
    _isLoadingMore = value;
  }

  void updateMembersCount(int count) {
    if (count == 0) {
      return;
    }
    _membersCount = count;
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
