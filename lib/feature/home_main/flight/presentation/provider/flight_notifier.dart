import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../../core/api/api_client.dart';
import '../../data/models/flight_model.dart';
import '../../data/models/flight_search_request.dart';
import '../../data/repository/flight_repository_impl.dart';
import '../../domain/repository/flight_repository.dart';

final flightRepositoryProvider = Provider<FlightRepository>((ref) {
  return FlightRepositoryImpl(ApiClient(Dio()));
});

final flightSearchRequestProvider = StateProvider<FlightSearchRequest?>(
  (ref) => null,
);

final flightNotifierProvider =
    StateNotifierProvider<FlightNotifier, AsyncValue<List<FlightModel>>>((ref) {
      return FlightNotifier(ref.read(flightRepositoryProvider));
    });

class FlightNotifier extends StateNotifier<AsyncValue<List<FlightModel>>> {
  final FlightRepository repo;

  FlightNotifier(this.repo) : super(const AsyncValue.data([]));

  Future<void> search(FlightSearchRequest request) async {
    state = const AsyncValue.loading();

    try {
      final data = await repo.searchFlights(request: request);
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
