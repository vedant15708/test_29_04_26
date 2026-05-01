import 'dart:math';

import 'package:dio/dio.dart';

import '../../../../../core/api/api_client.dart';
import '../../../../../core/api/exception/app_exception.dart';
import '../../../../../core/api/exception/dio_exception_util.dart';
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
    try {
      final res = await api.searchFlights(request.toJson());

      final data = res['data'];
      if (data == null || data['flights'] == null) {
        return [];
      }

      final List flights = data['flights'];

      return flights
          .map((e) => FlightModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw DioExceptionUtil.handleError(e);
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
