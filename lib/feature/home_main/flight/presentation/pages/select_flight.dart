import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_29_04_26/core/router/app_routes.dart';
import 'package:test_29_04_26/core/router/route_extensions.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../values/values/colors.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;
import '../../../book/domain/trip_type.dart';
import '../../data/models/flight_search_request.dart';
import '../provider/flight_notifier.dart';
import '../widget/ticket_card.dart';

class SelectFlightScreen extends ConsumerWidget {
  final TripType tripType;
  const SelectFlightScreen({super.key, required this.tripType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(flightNotifierProvider);
    final request = ref.watch(flightSearchRequestProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColor.boardingGradientStart,
              AppColor.boardingGradientEnd,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _header(context),
              10.verticalSpace,
              if (request != null) _routeUI(request),
              10.verticalSpace,
              if (request != null) _topInfo(context, tripType, request),
              10.verticalSpace,
              _economyButton(context),
              10.verticalSpace,

              Expanded(
                child: state.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),

                  error: (e, _) => Center(child: Text(e.toString())),

                  data: (flights) {
                    if (flights.isEmpty) {
                      return Center(child: Text(S.of(context).noFlightsFound));
                    }

                    return ListView.builder(
                      padding: EdgeInsets.all(16.w),
                      itemCount: flights.length,
                      itemBuilder: (_, i) {
                        final f = flights[i];
                        return GestureDetector(
                          onTap: () {
                            context.pushTo(AppRoutes.boardingPass);
                          },
                          child: FlightTicketCard(
                            departureTime: f.departureTime,
                            arrivalTime: f.arrivalTime,
                            departureCode: f.from,
                            arrivalCode: f.to,
                            duration: f.duration,
                            airline: f.airline,
                            price: "${f.currency}  ${f.price}",
                            layover: f.stops == 0
                                ? S.of(context).nonStop
                                : S.of(context).stopsCount(f.stops ?? 0),
                          ),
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
        Text(S.of(context).selectYourFlight, style: AppTextStyle.SemiBold),
        const Spacer(),
      ],
    ),
  );
}

Widget _routeUI(FlightSearchRequest request) {
  return SizedBox(
    height: 80,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(child: CustomPaint(painter: CurvedDashedLinePainter())),

        Positioned(
          top: 10,
          child: Transform.rotate(
            angle: -math.pi / 2,
            child: const Icon(Icons.flight, size: 22),
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _circle(request.from ?? "YUL"),
            _circle(request.to ?? "NRT"),
          ],
        ),
      ],
    ),
  );
}

class CurvedDashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final path = Path();

    path.moveTo(0, size.height * 0.6);
    path.quadraticBezierTo(
      size.width / 2,
      size.height * 0.2,
      size.width,
      size.height * 0.6,
    );

    const dashWidth = 6;
    const dashSpace = 4;
    final metrics = path.computeMetrics().first;
    double distance = 0;

    while (distance < metrics.length) {
      final segment = metrics.extractPath(distance, distance + dashWidth);
      canvas.drawPath(segment, paint);
      distance += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

Widget _circle(String text) {
  return Container(
    padding: EdgeInsets.all(10.w),
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      color: AppColor.white,
    ),
    child: Text(text),
  );
}

Widget _topInfo(
  BuildContext context,
  TripType type,
  FlightSearchRequest request,
) {
  if (type == TripType.roundTrip) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _chip(Icons.calendar_today, request.departure ?? "Dec 16th"),
        10.horizontalSpace,
        _chip(Icons.calendar_today, request.returnDate ?? "Dec 20th"),
      ],
    );
  } else {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _chip(Icons.calendar_today, request.departure ?? "Dec 16th"),
        10.horizontalSpace,
        _chip(
          Icons.person,
          S.of(context).passengersCount(request.passengers ?? 1),
        ),
      ],
    );
  }
}

Widget _chip(IconData icon, String text) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20.r),
      color: AppColor.white,
    ),
    child: Row(children: [Icon(icon, size: 14), 6.horizontalSpace, Text(text)]),
  );
}

Widget _economyButton(BuildContext context) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 16.w),
    padding: EdgeInsets.all(12.h),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20.r),
      gradient: LinearGradient(
        colors: [AppColor.primary, AppColor.primaryColorDark],
      ),
    ),
    child: Center(child: Text(S.of(context).economy)),
  );
}
