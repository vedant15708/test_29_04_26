import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
      width: 150.w,
      margin: EdgeInsets.only(right: 16.w, bottom: 4.h, top: 4.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColor.grey.withOpacity(0.08), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                child: Image.network(
                  image,
                  height: 124.h,
                  width: 152.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 124.h,
                    color: Colors.grey.shade200,
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 8.h,
                right: 8.w,
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                    size: 22.sp,
                  ),
                ),
              ),
            ],
          ),
          10.verticalSpace,
          Row(
            children: [
              Icon(
                Icons.location_on,
                color: const Color(0xFF326AD2),
                size: 26.sp,
              ),
              6.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.Bold.copyWith(
                        color: AppColor.black,
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.regular.copyWith(
                        color: Colors.grey.shade600,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              4.horizontalSpace,
              if (isOffer)
                Text(
                  price ?? "",
                  style: AppTextStyle.Bold.copyWith(
                    color: AppColor.black,
                    fontSize: 14.sp,
                  ),
                )
              else
                Row(
                  children: [
                    Text(
                      rating?.toString() ?? "0.0",
                      style: AppTextStyle.Bold.copyWith(
                        color: AppColor.black,
                        fontSize: 14.sp,
                      ),
                    ),
                    4.horizontalSpace,
                    Icon(Icons.star, color: Colors.black, size: 16.sp),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
