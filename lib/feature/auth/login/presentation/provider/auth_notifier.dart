import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:test_29_04_26/core/api/Dioclient.dart';
import 'package:test_29_04_26/feature/auth/login/data/repositories/auth_repository_impl.dart';
import 'package:test_29_04_26/feature/auth/login/domain/repositories/auth_repository.dart';

import '../../data/model/login_model.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(DioClient.getClient());
});

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<LoginModel?>>((ref) {
      return AuthNotifier(ref.read(authRepositoryProvider));
    });

class AuthNotifier extends StateNotifier<AsyncValue<LoginModel?>> {
  final AuthRepository repo;

  AuthNotifier(this.repo) : super(const AsyncValue.data(null));

  Future<void> login(String phone, String password) async {
    state = const AsyncValue.loading();

    try {
      final res = await repo.login(phone, password);

      state = AsyncValue.data(res);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
