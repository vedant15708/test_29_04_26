import 'package:test_29_04_26/feature/auth/register/data/model/reigster_model.dart';
import 'package:test_29_04_26/feature/auth/register/domain/repository/register_repository.dart';

import '../../../../../core/api/api_client.dart';

class RegisterRepositoryImpl extends RegisterRepository {
  final ApiClient api;

  RegisterRepositoryImpl(this.api);
  @override
  Future<RegisterModel> register(
    String full_name,
    String email,
    String mobile,
    String password,
  ) async {
    return await api.register({
      "full_name": full_name,
      "email": email,
      "mobile": mobile,
      "password": password,
    });
  }
}
