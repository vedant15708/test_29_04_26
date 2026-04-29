import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:test_29_04_26/feature/home_main/home/data/repository/home_repository_impl.dart';
import '../../../../../core/api/Dioclient.dart';
import '../../data/model/home_model.dart';
import '../../domain/repositiories/home_repository.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(DioClient.getClient());
});

final homeNotifierProvider =
    StateNotifierProvider<HomeNotifier, AsyncValue<HomeModel>>((ref) {
      return HomeNotifier(ref.read(homeRepositoryProvider));
    });

class HomeNotifier extends StateNotifier<AsyncValue<HomeModel>> {
  final HomeRepository repo;

  HomeNotifier(this.repo) : super(const AsyncValue.loading()) {
    fetch();
  }

  Future<void> fetch() async {
    try {
      final data = await repo.getHomeData();
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
