import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../values/values/export.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;

class DestinationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final double? rating;
  final String? price;
  final bool isOffer;

  const DestinationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    this.rating,
    this.price,
    this.isOffer = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160.w,
      margin: EdgeInsets.only(right: 12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Colors.white,
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
            child: Image.network(
              image,
              height: 120.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyle.SemiBold),
                Text(subtitle, style: AppTextStyle.regular),

                SizedBox(height: 4.h),

                isOffer
                    ? Text(price ?? "")
                    : Row(
                        children: [
                          Icon(Icons.star, size: 14),
                          Text(rating.toString()),
                        ],
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
