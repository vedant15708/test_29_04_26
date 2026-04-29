import '../../data/model/login_model.dart';

abstract class AuthRepository {
  Future<LoginModel> login(String mobile, String password);
}
