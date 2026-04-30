import '../../../../core/api/api_client.dart';
import '../logout_repository.dart';

class logoutRepositoryImpl implements logoutRepository {
  final ApiClient api;

  logoutRepositoryImpl(this.api);

  @override
  Future<void> logout(int userId) async {
    await api.logout({"user_id": 1});
  }
}
