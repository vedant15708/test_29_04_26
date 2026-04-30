import 'package:test_29_04_26/feature/auth/register/data/model/reigster_model.dart';

abstract class RegisterRepository {
  Future<RegisterModel> register(
    String full_name,
    String email,
    String mobile,
    String password,
  );
}
