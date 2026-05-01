// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'boarding_pass_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BoardingPassModel _$BoardingPassModelFromJson(Map<String, dynamic> json) =>
    BoardingPassModel(
      bookingId: json['booking_id'] as String?,
      airline: json['airline'] as String?,
      airlineLogo: json['airline_logo'] as String?,
      status: json['status'] as String?,
      passenger: json['passenger'] == null
          ? null
          : PassengerModel.fromJson(json['passenger'] as Map<String, dynamic>),
      flight: json['flight'] == null
          ? null
          : FlightModel.fromJson(json['flight'] as Map<String, dynamic>),
      seat: json['seat'] as String?,
      flightClass: json['class'] as String?,
      gate: json['gate'] as String?,
      terminal: json['terminal'] as String?,
      boardingTime: json['boarding_time'] as String?,
      qrCode: json['qr_code'] as String?,
    );

Map<String, dynamic> _$BoardingPassModelToJson(BoardingPassModel instance) =>
    <String, dynamic>{
      'booking_id': instance.bookingId,
      'airline': instance.airline,
      'airline_logo': instance.airlineLogo,
      'status': instance.status,
      'passenger': instance.passenger,
      'flight': instance.flight,
      'seat': instance.seat,
      'class': instance.flightClass,
      'gate': instance.gate,
      'terminal': instance.terminal,
      'boarding_time': instance.boardingTime,
      'qr_code': instance.qrCode,
    };

PassengerModel _$PassengerModelFromJson(Map<String, dynamic> json) =>
    PassengerModel(
      name: json['name'] as String?,
      age: json['age'],
      gender: json['gender'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$PassengerModelToJson(PassengerModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'age': instance.age,
      'gender': instance.gender,
      'avatar': instance.avatar,
    };

FlightModel _$FlightModelFromJson(Map<String, dynamic> json) => FlightModel(
  from: json['from'] as String?,
  to: json['to'] as String?,
  fromCity: json['from_city'] as String?,
  toCity: json['to_city'] as String?,
  departureTime: json['departure_time'] as String?,
  arrivalTime: json['arrival_time'] as String?,
  date: json['date'] as String?,
  flightNumber: json['flight_number'] as String?,
  duration: json['duration'] as String?,
  stops: json['stops'],
);

Map<String, dynamic> _$FlightModelToJson(FlightModel instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'from_city': instance.fromCity,
      'to_city': instance.toCity,
      'departure_time': instance.departureTime,
      'arrival_time': instance.arrivalTime,
      'date': instance.date,
      'flight_number': instance.flightNumber,
      'duration': instance.duration,
      'stops': instance.stops,
    };
