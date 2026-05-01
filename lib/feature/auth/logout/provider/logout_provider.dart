import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../core/api/Dioclient.dart';
import '../repository/logout.dart';
import '../logout_repository.dart';

final logoutRepositoryProvider = Provider<logoutRepository>((ref) {
  return logoutRepositoryImpl(DioClient.getClient());
});

final logoutNotifierProvider =
    StateNotifierProvider<LogoutNotifier, AsyncValue<void>>((ref) {
      return LogoutNotifier(ref.read(logoutRepositoryProvider));
    });

class LogoutNotifier extends StateNotifier<AsyncValue<void>> {
  final logoutRepository repo;

  LogoutNotifier(this.repo) : super(const AsyncValue.data(null));

  Future<void> logout(int userId) async {
    state = const AsyncValue.loading();
    try {
      await repo.logout(userId);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
