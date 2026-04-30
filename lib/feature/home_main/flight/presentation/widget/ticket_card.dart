import 'dart:math' as math;
import 'package:flutter/material.dart';

class FlightTicketCard extends StatelessWidget {
  final String? departureTime;
  final String? arrivalTime;
  final String? departureCode;
  final String? arrivalCode;
  final String? duration;
  final String? airline;
  final dynamic price;
  final String? layover;

  const FlightTicketCard({
    super.key,
    this.departureTime,
    this.arrivalTime,
    this.departureCode,
    this.arrivalCode,
    this.duration,
    this.airline,
    this.price,
    this.layover,
  });

  @override
  Widget build(BuildContext context) {
    const Color darkNavy = Color(0xFF1B365D);
    const Color greyText = Color(0xFF757575);

    return ClipPath(
      clipper: TicketClipper(),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _time(
                  departureTime ?? "--",
                  departureCode ?? "--",
                  CrossAxisAlignment.start,
                  darkNavy,
                  greyText,
                ),
                Column(
                  children: [
                    Transform.rotate(
                      angle: math.pi / 2,
                      child: const Icon(
                        Icons.airplanemode_active,
                        color: darkNavy,
                        size: 22,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      duration ?? "--",
                      style: const TextStyle(
                        color: darkNavy,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                _time(
                  arrivalTime ?? "--",
                  arrivalCode ?? "--",
                  CrossAxisAlignment.end,
                  darkNavy,
                  greyText,
                ),
              ],
            ),
            if (layover != null && layover!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                layover!,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
            const SizedBox(height: 24),
            const DashedLine(),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  airline ?? "--",
                  style: const TextStyle(
                    color: darkNavy,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "\$ ${price ?? "--"}",
                  style: const TextStyle(
                    color: darkNavy,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _time(
    String time,
    String code,
    CrossAxisAlignment alignment,
    Color darkNavy,
    Color greyText,
  ) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          time,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 18,
            color: darkNavy,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          code,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: greyText,
          ),
        ),
      ],
    );
  }
}

class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    double radius = 16;
    double notchRadius = 10;
    double notchPosition = 0.75;

    path.lineTo(0, size.height - radius);
    path.quadraticBezierTo(0, size.height, radius, size.height);
    path.lineTo(size.width * notchPosition - notchRadius, size.height);

    path.arcToPoint(
      Offset(size.width * notchPosition + notchRadius, size.height),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    path.lineTo(size.width - radius, size.height);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width,
      size.height - radius,
    );
    path.lineTo(size.width, radius);
    path.quadraticBezierTo(size.width, 0, size.width - radius, 0);
    path.lineTo(radius, 0);
    path.quadraticBezierTo(0, 0, 0, radius);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class DashedLine extends StatelessWidget {
  const DashedLine({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        const dashWidth = 5.0;
        const dashHeight = 1.0;
        final dashCount = (boxWidth / (2 * dashWidth)).floor();
        return Flex(
          children: List.generate(dashCount, (_) {
            return const SizedBox(
              width: dashWidth,
              height: dashHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.grey),
              ),
            );
          }),
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
        );
      },
    );
  }
}
