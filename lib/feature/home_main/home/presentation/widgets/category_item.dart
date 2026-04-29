import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;
import '../../../../../values/values/export.dart';

class CategoryItem extends StatelessWidget {
  final IconData icon;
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
            color: Colors.white,
          ),
          child: Icon(icon, color: AppColor.primaryColorDark),
        ),
        SizedBox(height: 6.h),
        Text(title, style: AppTextStyle.regular),
      ],
    );
  }
}
