import '../../../../../core/api/api_client.dart';
import '../../domain/repositiories/home_repository.dart';
import '../model/home_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final ApiClient api;

  HomeRepositoryImpl(this.api);

  @override
  Future<HomeModel> getHomeData() async {
    return await api.home();
  }
}
