import 'flight_model.dart';

class FlightResponseModel {
  final String? code;
  final String? message;
  final FlightData? data;

  FlightResponseModel({this.code, this.message, this.data});

  factory FlightResponseModel.fromJson(Map<String, dynamic> json) {
    return FlightResponseModel(
      code: json['code'],
      message: json['message'],
      data: json['data'] != null ? FlightData.fromJson(json['data']) : null,
    );
  }
}

class FlightData {
  final List<FlightModel> flights;

  FlightData({required this.flights});

  factory FlightData.fromJson(Map<String, dynamic> json) {
    final list = json['flights'] as List? ?? [];

    return FlightData(
      flights: list.map((e) => FlightModel.fromJson(e)).toList(),
    );
  }
}
