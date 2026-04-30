class AppException implements Exception {
  final String? message;
  final String? prefix;

  AppException([this.message, this.prefix]);

  @override
  String toString() => "$message";
}

class NoInternetException extends AppException {
  NoInternetException([String? message])
    : super(message ?? "No internet connection");
}

class ServerSideException extends AppException {
  ServerSideException([String? message])
    : super(message ?? "Server error occurred");
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message ?? "Invalid request");
}

class UnauthorisedException extends AppException {
  UnauthorisedException([String? message])
    : super(message ?? "Unauthorized access");
}

class TimeoutExceptionCustom extends AppException {
  TimeoutExceptionCustom([String? message])
    : super(message ?? "Request timed out");
}
