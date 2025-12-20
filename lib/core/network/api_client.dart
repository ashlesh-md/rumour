import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:rumour/core/network/api_exception.dart';
import 'package:rumour/core/network/api_result.dart';

class ApiClient {
  ApiClient._internal(this._client, this._baseUrl);

  static const String _defaultBaseUrl = 'https://randomuser.me';

  static final http.Client _sharedClient = http.Client();

  static final ApiClient _instance = ApiClient._internal(
    _sharedClient,
    _defaultBaseUrl,
  );

  static ApiClient get instance => _instance;

  final http.Client _client;
  final String _baseUrl;

  Future<ApiResult<T>> get<T>(
    String endpoint, {
    required T Function(dynamic json) parser,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _client
          .get(Uri.parse('$_baseUrl$endpoint'), headers: headers)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return Success(parser(jsonDecode(response.body)));
      }

      return Failure(ServerException(response.statusCode));
    } on SocketException {
      return Failure(NetworkException());
    } on TimeoutException {
      return Failure(TimeoutApiException());
    } catch (e) {
      return Failure(UnknownApiException());
    }
  }

  static void dispose() {
    _sharedClient.close();
  }
}
