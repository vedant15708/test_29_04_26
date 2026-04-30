import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_29_04_26/core/router/app_routes.dart';
import 'package:test_29_04_26/core/router/route_extensions.dart';
import '../../../../../values/values/colors.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;
import '../../../book/domain/trip_type.dart';
import '../provider/flight_notifier.dart';
import '../widget/ticket_card.dart';

class SelectFlightScreen extends ConsumerWidget {
  final TripType tripType;
  const SelectFlightScreen({super.key, required this.tripType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(flightNotifierProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEEDBD2), Color(0xFF7FA8C9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _header(context),
              10.verticalSpace,
              _routeUI(),
              10.verticalSpace,
              _topInfo(tripType),
              10.verticalSpace,
              _economyButton(),
              10.verticalSpace,

              Expanded(
                child: state.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),

                  error: (e, _) => Center(child: Text(e.toString())),

                  data: (flights) {
                    if (flights.isEmpty) {
                      return const Center(child: Text("No flights found"));
                    }

                    return ListView.builder(
                      padding: EdgeInsets.all(16.w),
                      itemCount: flights.length,
                      itemBuilder: (_, i) {
                        final f = flights[i];
                        return FlightTicketCard(
                          departureTime: f.departureTime,
                          arrivalTime: f.arrivalTime,
                          departureCode: f.from,
                          arrivalCode: f.to,
                          duration: f.duration,
                          airline: f.airline,
                          price: "${f.currency}  ${f.price}",
                          layover: f.stops == 0
                              ? "Non-stop"
                              : "${f.stops} stops(s)",
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _header(BuildContext context) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w),
    child: Row(
      children: [
        GestureDetector(
          onTap: () => context.goTo(AppRoutes.book),
          child: const Icon(Icons.arrow_back),
        ),
        const Spacer(),
        Text("Select Your Flight", style: AppTextStyle.SemiBold),
        const Spacer(),
      ],
    ),
  );
}

Widget _routeUI() {
  return Column(
    children: [
      const Icon(Icons.flight, size: 30),
      6.verticalSpace,
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [_circle("YUL"), _circle("NRT")],
      ),
    ],
  );
}

Widget _circle(String text) {
  return Container(
    padding: EdgeInsets.all(10.w),
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
    ),
    child: Text(text),
  );
}

Widget _topInfo(TripType type) {
  if (type == TripType.roundTrip) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _chip(Icons.calendar_today, "Dec 16th 2022"),
        10.horizontalSpace,
        _chip(Icons.calendar_today, "Dec 20th 2022"),
      ],
    );
  } else {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _chip(Icons.calendar_today, "Dec 16th 2022"),
        10.horizontalSpace,
        _chip(Icons.person, "1 passenger"),
      ],
    );
  }
}

Widget _chip(IconData icon, String text) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20.r),
      color: Colors.white,
    ),
    child: Row(children: [Icon(icon, size: 14), 6.horizontalSpace, Text(text)]),
  );
}

Widget _economyButton() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 16.w),
    padding: EdgeInsets.all(12.h),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20.r),
      gradient: LinearGradient(
        colors: [AppColor.primary, AppColor.primaryColorDark],
      ),
    ),
    child: const Center(child: Text("Economy")),
  );
}
