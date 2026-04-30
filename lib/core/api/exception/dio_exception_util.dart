import 'dart:io';
import 'package:dio/dio.dart';
import 'app_exception.dart';

class DioExceptionUtil {
  static AppException handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutExceptionCustom();

      case DioExceptionType.connectionError:
        return NoInternetException();

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;

        if (statusCode == 400) {
          return BadRequestException();
        } else if (statusCode == 401) {
          return UnauthorisedException();
        } else if (statusCode == 404) {
          return BadRequestException("Data not found");
        } else if (statusCode! >= 500) {
          return ServerSideException();
        }

        return AppException("Unexpected error");

      case DioExceptionType.cancel:
        return AppException("Request cancelled");

      default:
        if (error.error is SocketException) {
          return NoInternetException();
        }
        return AppException("Something went wrong");
    }
  }
}
