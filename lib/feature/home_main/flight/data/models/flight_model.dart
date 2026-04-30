import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class FlightModel {
  final String? airline;
  final String? from;
  final String? to;
  final String? departureTime;
  final String? arrivalTime;
  final String? duration;
  final int? price;
  final String? currency;
  final int? stops;

  FlightModel({
    this.airline,
    this.from,
    this.to,
    this.departureTime,
    this.arrivalTime,
    this.duration,
    this.price,
    this.currency,
    this.stops,
  });

  factory FlightModel.fromJson(Map<String, dynamic> json) {
    return FlightModel(
      airline: json['airline'],
      from: json['from'],
      to: json['to'],
      departureTime: json['departure_time'],
      arrivalTime: json['arrival_time'],
      duration: json['duration'],
      price: json['price'],
      currency: json['currency'],
      stops: json['stops'],
    );
  }
}
