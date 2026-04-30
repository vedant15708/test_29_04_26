import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_29_04_26/core/router/route_extensions.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../generated/assets.dart';
import '../../../../../values/values/export.dart';
import '../../../flight/data/models/flight_search_request.dart';
import '../../../flight/presentation/provider/flight_notifier.dart';
import '../../domain/trip_type.dart';
import '../provider/book_provider.dart';
import '../widget/toggle_widget.dart';

class BookScreen extends ConsumerWidget {
  const BookScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripType = ref.watch(bookProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFCEAE3), Color(0xFFC0D6E4), Color(0xFF679BCA)],
            stops: [0.0, 0.4, 1.0],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios_new, size: 20),
                    ),
                    Text(
                      "Book Your Flight",
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                      ),
                    ),
                    20.horizontalSpace,
                  ],
                ),
              ),

              10.verticalSpace,
              Image.asset(Assets.images.flight.path, height: 160.h),

              10.verticalSpace,

              TripToggle(tripType: tripType),

              20.verticalSpace,

              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 24.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5EEF5),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Column(
                    children: [
                      _field("Location", "Montreal, Canada"),
                      _field("Destination", "Tokyo, Japan"),
                      if (tripType == TripType.roundTrip)
                        Row(
                          children: [
                            Expanded(
                              child: _field(
                                "Departure",
                                "Dec 16th, 2022",
                                showBottomSpace: false,
                              ),
                            ),
                            16.horizontalSpace,
                            Expanded(
                              child: _field(
                                "Return",
                                "Jan 6th, 2023",
                                showBottomSpace: false,
                              ),
                            ),
                          ],
                        )
                      else
                        _field(
                          "Departure",
                          "Dec 16th, 2022",
                          showBottomSpace: false,
                        ),

                      16.verticalSpace,

                      _field("Passenger", "1 passenger"),

                      const Spacer(),
                      GestureDetector(
                        onTap: () async {
                          final tripType = ref.read(bookProvider);
                          final request = FlightSearchRequest(
                            from: "YUL",
                            to: "NRT",
                            departure: "2026-12-16",
                            returnDate: tripType == TripType.roundTrip
                                ? "2026-12-23"
                                : null,
                            passengers: 1,
                            tripType: tripType == TripType.roundTrip
                                ? "round_trip"
                                : "one_way",
                          );

                          await ref
                              .read(flightNotifierProvider.notifier)
                              .search(request);
                          context.goTo(AppRoutes.flight);
                        },

                        child: Container(
                          width: 220.w,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.r),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF75A9ED), Color(0xFF3872DA)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              "SEARCH FLIGHTS",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 14.sp,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),

                      20.verticalSpace,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String title, String value, {bool showBottomSpace = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: const Color(0xFF1B365D),
            fontWeight: FontWeight.w800,
            fontSize: 13.sp,
          ),
        ),
        6.verticalSpace,
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: const Color(0xFFC6D6E5),
          ),
          child: Text(
            value,
            style: TextStyle(
              color: Colors.black87,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        if (showBottomSpace) 16.verticalSpace,
      ],
    );
  }
}
