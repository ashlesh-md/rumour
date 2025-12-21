import 'package:flutter/material.dart';
import 'package:statemachine/statemachine.dart';

class RoomAccessState extends BaseState {
  final int _codeLength = 6;
  int get codeLength => _codeLength;

  final TextEditingController _controller = TextEditingController();
  TextEditingController get controller => _controller;

  final FocusNode _focusNode = FocusNode();
  FocusNode get focusNode => _focusNode;

  String get code => _controller.text;

  bool _isFetching = false;
  bool get isFetching => _isFetching;

  void updateFetchingStatus(bool value) {
    _isFetching = value;
  }

  void clearText() {
    _controller.clear();
    _focusNode.unfocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}
