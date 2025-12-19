abstract class ApiException implements Exception {
  final String message;
  const ApiException(this.message);
}

class NetworkException extends ApiException {
  const NetworkException() : super('No internet');
}

class TimeoutApiException extends ApiException {
  const TimeoutApiException() : super('Request timeout');
}

class ServerException extends ApiException {
  final int code;
  const ServerException(this.code) : super('Server error: $code');
}

class UnknownApiException extends ApiException {
  const UnknownApiException() : super('Unknown error');
}
