import 'package:dio/dio.dart';
import 'package:test_29_04_26/core/api/exception/app_exception.dart';
import 'package:test_29_04_26/core/api/exception/dio_exception_util.dart';

import '../../../../../core/api/api_client.dart';
import '../../domain/repositories/auth_repository.dart';
import '../model/login_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient api;

  AuthRepositoryImpl(this.api);

  @override
  Future<LoginModel> login(String mobile, String password) async {
    try {
      return await api.login({"mobile": mobile, "password": password});
    } on DioException catch (e) {
      throw DioExceptionUtil.handleError(e);
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
