import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '../../../../../values/values/export.dart';
import '../../domain/trip_type.dart';
import '../provider/book_provider.dart';

class TripToggle extends ConsumerWidget {
  final TripType tripType;

  const TripToggle({required this.tripType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _item(ref, TripType.roundTrip, "Round trip"),
        _item(ref, TripType.multiCity, "Multi City"),
        _item(ref, TripType.oneWay, "One way"),
      ],
    );
  }

  Widget _item(WidgetRef ref, TripType type, String text) {
    final isSelected = ref.watch(bookProvider) == type;

    IconData iconData;
    switch (type) {
      case TripType.roundTrip:
        iconData = Icons.cached;
        break;
      case TripType.multiCity:
        iconData = Icons.recycling_sharp;
        break;
      case TripType.oneWay:
        iconData = Icons.arrow_right_alt;
        break;
    }

    return GestureDetector(
      onTap: () {
        ref.read(bookProvider.notifier).changeType(type);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          gradient: isSelected
              ? LinearGradient(
                  colors: [AppColor.primary, AppColor.primaryColorDark],
                )
              : null,
          color: isSelected ? null : Colors.white,
          border: isSelected
              ? null
              : Border.all(color: AppColor.grey.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(4.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? Colors.white.withOpacity(0.2)
                    : AppColor.primary.withOpacity(0.1),
              ),
              child: Icon(
                iconData,
                size: 14.r,
                color: isSelected ? Colors.white : AppColor.primary,
              ),
            ),
            6.horizontalSpace,
            Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
