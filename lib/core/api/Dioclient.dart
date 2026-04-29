import 'package:dio/dio.dart';
import 'api_client.dart';

class DioClient {
  static ApiClient getClient() {
    final dio = Dio();

    dio.options = BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );

    return ApiClient(dio);
  }
}
