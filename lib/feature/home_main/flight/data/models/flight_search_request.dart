import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class FlightSearchRequest {
  String? from;
  String? to;
  String? departure;
  String? returnDate;
  int? passengers;
  String? tripType;

  FlightSearchRequest({
    this.from,
    this.to,
    this.departure,
    this.returnDate,
    this.passengers,
    this.tripType,
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      "from": from,
      "to": to,
      "departure": departure,
      "passengers": passengers,
      "trip_type": tripType,
    };

    if (tripType == "round_trip" && returnDate != null) {
      data["return_date"] = returnDate;
    }

    return data;
  }
}
