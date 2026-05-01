import 'package:dio/dio.dart';

import '../../../../../core/api/api_client.dart';
import '../../../../../core/api/exception/app_exception.dart';
import '../../../../../core/api/exception/dio_exception_util.dart';
import '../../domain/repositiories/home_repository.dart';
import '../model/home_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final ApiClient api;

  HomeRepositoryImpl(this.api);

  @override
  Future<HomeModel> getHomeData() async {
    try {
      return await api.home();
    } on DioException catch (e) {
      throw DioExceptionUtil.handleError(e);
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
