import 'package:flutter_riverpod/legacy.dart';
import '../../domain/trip_type.dart';

final bookProvider = StateNotifierProvider<BookNotifier, TripType>((ref) {
  return BookNotifier();
});

class BookNotifier extends StateNotifier<TripType> {
  BookNotifier() : super(TripType.roundTrip);

  void changeType(TripType type) {
    state = type;
  }
}
