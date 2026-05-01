import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:test_29_04_26/core/router/app_routes.dart';
import 'package:test_29_04_26/core/router/route_extensions.dart';

import '../../../../../generated/l10n.dart';
import '../../../../../values/values/colors.dart';
import '../../data/model/boarding_pass_model.dart';
import '../provider/bording_pass_provider.dart';

class BoardingPassScreen extends ConsumerWidget {
  const BoardingPassScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final boardingPassAsync = ref.watch(boardingPassProvider);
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
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => context.goTo(AppRoutes.flight),
                      child: const Icon(Icons.arrow_back),
                    ),
                    const Spacer(),
                    Text(
                      S.of(context).boardingPass,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w900,
                        color: AppColor.black,
                      ),
                    ),
                    const Spacer(),
                    20.horizontalSpace,
                  ],
                ),
              ),

              20.verticalSpace,
              Expanded(
                child: boardingPassAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: AppColor.red,
                              size: 48,
                            ),
                            16.verticalSpace,
                            Text(
                              S.of(context).failedToLoadBoardingPass,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            8.verticalSpace,
                            Text(
                              err.toString(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: AppColor.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  data: (data) => _buildTicket(context, data),
                ),
              ),

              Container(
                margin: EdgeInsets.only(bottom: 20.h, top: 10.h),
                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 16.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  gradient: const LinearGradient(
                    colors: [
                      AppColor.boardingButtonGradientStart,
                      AppColor.boardingButtonGradientEnd,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.black.withOpacity(0.15),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Text(
                  S.of(context).print,
                  style: TextStyle(
                    color: AppColor.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14.sp,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTicket(BuildContext context, BoardingPassModel data) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Center(
        child: PhysicalShape(
          color: AppColor.white,
          clipper: TicketClipper(),
          elevation: 10,
          shadowColor: AppColor.black.withOpacity(0.3),
          child: SizedBox(
            width: 320.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                if (data.airlineLogo != null &&
                                    data.airlineLogo!.startsWith("http"))
                                  Image.network(
                                    data.airlineLogo!,
                                    width: 24.w,
                                    height: 24.w,
                                  )
                                else
                                  Icon(
                                    Icons.flight_takeoff,
                                    color: AppColor.red,
                                    size: 24.w,
                                  ),
                                8.horizontalSpace,
                                Expanded(
                                  child: Text(
                                    data.airline ?? S.of(context).airline,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                      color: AppColor.darkNavy,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            data.flight?.date ?? S.of(context).date,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColor.darkNavy,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),

                      20.verticalSpace,

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _time(
                            data.flight?.departureTime ?? "00:00",
                            data.flight?.from ?? "FROM",
                          ),
                          Column(
                            children: [
                              Transform.rotate(
                                angle: math.pi / 2,
                                child: Icon(
                                  Icons.flight,
                                  color: AppColor.darkNavy,
                                  size: 28.w,
                                ),
                              ),
                              4.verticalSpace,
                              Text(
                                data.flight?.duration ?? S.of(context).duration,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColor.grey600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          _time(
                            data.flight?.arrivalTime ?? "00:00",
                            data.flight?.to ?? "TO",
                          ),
                        ],
                      ),

                      20.verticalSpace,
                      Divider(height: 1, color: AppColor.grey300),
                      20.verticalSpace,

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _info(
                            context,
                            data.flightClass ?? S.of(context).flightClass,
                            S.of(context).flightClass,
                          ),
                          _info(context, data.gate ?? "-", S.of(context).gate),
                          _info(
                            context,
                            data.terminal ?? "-",
                            S.of(context).terminal,
                          ),
                          _info(
                            context,
                            data.flight?.flightNumber ?? "-",
                            S.of(context).flight,
                          ),
                        ],
                      ),

                      20.verticalSpace,

                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20.r,
                            backgroundImage: data.passenger?.avatar != null
                                ? NetworkImage(data.passenger!.avatar!)
                                : const NetworkImage(
                                    "https://icons.veryicon.com/png/o/miscellaneous/standard/avatar-15.png",
                                  ),
                          ),
                          10.horizontalSpace,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.passenger?.name ?? S.of(context).passenger,
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.sp,
                                  color: AppColor.darkNavy,
                                ),
                              ),
                              4.verticalSpace,
                              Text(
                                "${data.passenger?.age ?? '-'} years, ${data.passenger?.gender ?? '-'}",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColor.grey600,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Icon(
                            Icons.event_seat,
                            color: AppColor.darkNavy,
                            size: 24.w,
                          ),
                          8.horizontalSpace,
                          Text(
                            data.seat ?? "-",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                              color: AppColor.darkNavy,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(
                  height: 20.h,
                  width: double.infinity,
                  child: CustomPaint(painter: DashedLinePainter()),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 30.h,
                    horizontal: 20.w,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: QrImageView(
                      data: data.qrCode ?? "No QR Code Data",
                      version: QrVersions.auto,
                      size: 200.w,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _time(String time, String code) {
    return Column(
      children: [
        Text(
          time,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 22.sp,
            color: AppColor.darkNavy,
          ),
        ),
        4.verticalSpace,
        Text(
          code,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14.sp,
            color: AppColor.grey600,
          ),
        ),
      ],
    );
  }

  Widget _info(BuildContext context, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 14.sp,
            color: AppColor.darkNavy,
          ),
        ),
        4.verticalSpace,
        Text(
          label,
          style: TextStyle(
            color: AppColor.grey600,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double dashWidth = 6.w, dashSpace = 4.w, startX = 15.w;
    final paint = Paint()
      ..color = AppColor.grey400
      ..strokeWidth = 1.5;
    while (startX < size.width - 15.w) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dashWidth, size.height / 2),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final cutoutRadius = 12.w;

    final cutoutY = size.height - (60.h + 20.w + 200.w + 10.h);

    path.lineTo(0, cutoutY - cutoutRadius);
    path.arcToPoint(
      Offset(0, cutoutY + cutoutRadius),
      radius: Radius.circular(cutoutRadius),
      clockwise: true,
    );
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, cutoutY + cutoutRadius);
    path.arcToPoint(
      Offset(size.width, cutoutY - cutoutRadius),
      radius: Radius.circular(cutoutRadius),
      clockwise: true,
    );
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
