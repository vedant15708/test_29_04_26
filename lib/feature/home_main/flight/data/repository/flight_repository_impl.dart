import 'dart:math';

import '../../../../../core/api/api_client.dart';
import '../../domain/repository/flight_repository.dart';
import '../models/flight_model.dart';
import '../models/flight_search_request.dart';

class FlightRepositoryImpl implements FlightRepository {
  final ApiClient api;

  FlightRepositoryImpl(this.api);

  @override
  Future<List<FlightModel>> searchFlights({
    required FlightSearchRequest request,
  }) async {
    final res = await api.searchFlights(request.toJson());

    final data = res['data'];
    if (data == null || data['flights'] == null) {
      return [];
    }

    final List flights = data['flights'];

    return flights
        .map((e) => FlightModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
