import 'dart:convert';

import 'package:rumour/core/network/api_client.dart';
import 'package:rumour/core/network/api_result.dart';
import 'package:rumour/core/preferences/app_preferences.dart';
import 'package:rumour/feature/room_access/data/dto/user_identity_dto.dart';
import 'package:rumour/feature/room_access/data/mapper/user_identity_mapper.dart';
import 'package:rumour/feature/room_access/domain/model/user_identity.dart';
import 'package:rumour/feature/room_access/domain/repository/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final AppPreferences _appPreferences;

  UserRepositoryImpl({required AppPreferences appPreferences})
    : _appPreferences = appPreferences;

  @override
  Future<UserIdentity> generateAnonymousUser() async {
    final result = await ApiClient.instance.get(
      '', // update if required
      parser: (json) {
        return UserIdentityDto.fromJson(json);
      },
    );

    switch (result) {
      case Success<UserIdentityDto> _:
        {
          return result.data.toDomain();
        }
      case Failure<UserIdentityDto> _:
        {
          throw result.exception;
        }
    }
  }

  @override
  Future<UserIdentity?> getLocalUserIdentity(String roomCode) async {
    final existingIdentityJson = await _appPreferences.getString(roomCode);

    if (existingIdentityJson == null) {
      return null;
    }
    try {
      final decodedIdentity = jsonDecode(existingIdentityJson);
      return UserIdentity.fromJson(decodedIdentity);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveLocalUserIdentity(
    String roomCode,
    UserIdentity identity,
  ) async {
    await _appPreferences.setString(roomCode, jsonEncode(identity));
  }
}
