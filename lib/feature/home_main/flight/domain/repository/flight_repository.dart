import 'package:test_29_04_26/feature/home_main/flight/data/models/flight_search_request.dart';
import '../../data/models/flight_model.dart';

abstract class FlightRepository {
  Future<List<FlightModel>> searchFlights({
    required FlightSearchRequest request,
  });
}
