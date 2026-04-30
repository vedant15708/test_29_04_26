import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:test_29_04_26/core/api/Dioclient.dart';
import 'package:test_29_04_26/feature/auth/register/data/model/reigster_model.dart';
import 'package:test_29_04_26/feature/auth/register/data/repository/register_repository_impl.dart';
import 'package:test_29_04_26/feature/auth/register/domain/repository/register_repository.dart';

final registerRepositoryProvider = Provider<RegisterRepository>((ref) {
  return RegisterRepositoryImpl(DioClient.getClient());
});

final signupProvider =
    StateNotifierProvider<RegisterNotifier, AsyncValue<RegisterModel?>>((ref) {
      return RegisterNotifier(ref.read(registerRepositoryProvider));
    });

class RegisterNotifier extends StateNotifier<AsyncValue<RegisterModel?>> {
  final RegisterRepository repo;

  RegisterNotifier(this.repo) : super(const AsyncValue.data(null));

  Future<void> register({
    required full_name,
    required email,
    required mobile,
    required password,
  }) async {
    state = const AsyncValue.loading();

    try {
      final res = await repo.register(full_name, email, mobile, password);

      state = AsyncValue.data(res);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
