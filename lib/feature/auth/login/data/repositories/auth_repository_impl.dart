import '../../../../../core/api/api_client.dart';
import '../../domain/repositories/auth_repository.dart';
import '../model/login_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient api;

  AuthRepositoryImpl(this.api);

  @override
  Future<LoginModel> login(String mobile, String password) async {
    return await api.login({"mobile": mobile, "password": password});
  }
}
