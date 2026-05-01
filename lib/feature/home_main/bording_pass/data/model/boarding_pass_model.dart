import 'package:json_annotation/json_annotation.dart';

part 'boarding_pass_model.g.dart';

@JsonSerializable()
class BoardingPassModel {
  @JsonKey(name: 'booking_id')
  final String? bookingId;
  final String? airline;
  @JsonKey(name: 'airline_logo')
  final String? airlineLogo;
  final String? status;
  final PassengerModel? passenger;
  final FlightModel? flight;
  final String? seat;
  @JsonKey(name: 'class')
  final String? flightClass;
  final String? gate;
  final String? terminal;
  @JsonKey(name: 'boarding_time')
  final String? boardingTime;
  @JsonKey(name: 'qr_code')
  final String? qrCode;

  BoardingPassModel({
    this.bookingId,
    this.airline,
    this.airlineLogo,
    this.status,
    this.passenger,
    this.flight,
    this.seat,
    this.flightClass,
    this.gate,
    this.terminal,
    this.boardingTime,
    this.qrCode,
  });

  factory BoardingPassModel.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('data') && json['data'] is Map<String, dynamic>) {
      return _$BoardingPassModelFromJson(json['data'] as Map<String, dynamic>);
    }
    return _$BoardingPassModelFromJson(json);
  }
  Map<String, dynamic> toJson() => _$BoardingPassModelToJson(this);
}

@JsonSerializable()
class PassengerModel {
  final String? name;
  final dynamic age;
  final String? gender;
  final String? avatar;

  PassengerModel({this.name, this.age, this.gender, this.avatar});

  factory PassengerModel.fromJson(Map<String, dynamic> json) =>
      _$PassengerModelFromJson(json);
  Map<String, dynamic> toJson() => _$PassengerModelToJson(this);
}

@JsonSerializable()
class FlightModel {
  final String? from;
  final String? to;
  @JsonKey(name: 'from_city')
  final String? fromCity;
  @JsonKey(name: 'to_city')
  final String? toCity;
  @JsonKey(name: 'departure_time')
  final String? departureTime;
  @JsonKey(name: 'arrival_time')
  final String? arrivalTime;
  final String? date;
  @JsonKey(name: 'flight_number')
  final String? flightNumber;
  final String? duration;
  final dynamic stops;

  FlightModel({
    this.from,
    this.to,
    this.fromCity,
    this.toCity,
    this.departureTime,
    this.arrivalTime,
    this.date,
    this.flightNumber,
    this.duration,
    this.stops,
  });

  factory FlightModel.fromJson(Map<String, dynamic> json) =>
      _$FlightModelFromJson(json);
  Map<String, dynamic> toJson() => _$FlightModelToJson(this);
}
