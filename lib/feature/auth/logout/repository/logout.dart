import 'package:dio/dio.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/exception/app_exception.dart';
import '../../../../core/api/exception/dio_exception_util.dart';
import '../logout_repository.dart';

class logoutRepositoryImpl implements logoutRepository {
  final ApiClient api;

  logoutRepositoryImpl(this.api);

  @override
  Future<void> logout(int userId) async {
    try {
      await api.logout({"user_id": 1});
    } on DioException catch (e) {
      throw DioExceptionUtil.handleError(e);
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
