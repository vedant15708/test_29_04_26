import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;
import '../../../../../values/values/export.dart';

class CategoryItem extends StatelessWidget {
  final dynamic icon;
  final String title;

  const CategoryItem({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 60.h,
          width: 60.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColor.white,
          ),
          child: icon is IconData
              ? Icon(icon as IconData, color: AppColor.primaryColorDark)
              : icon is String
              ? (icon.startsWith('http') || icon.startsWith('https'))
                    ? icon.endsWith('.svg')
                          ? Padding(
                              padding: EdgeInsets.all(12.r),
                              child: SvgPicture.network(
                                icon as String,
                                fit: BoxFit.contain,
                              ),
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(30.r),
                              child: Image.network(
                                icon as String,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.category,
                                      color: AppColor.primaryColorDark,
                                    ),
                              ),
                            )
                    : icon.endsWith('.svg')
                    ? Padding(
                        padding: EdgeInsets.all(12.r),
                        child: SvgPicture.asset(
                          icon as String,
                          fit: BoxFit.contain,
                        ),
                      )
                    : Image.asset(
                        icon as String,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.category,
                              color: AppColor.primaryColorDark,
                            ),
                      )
              : const Icon(Icons.category, color: AppColor.primaryColorDark),
        ),
        6.verticalSpace,
        Text(title, style: AppTextStyle.regular),
      ],
    );
  }
}
