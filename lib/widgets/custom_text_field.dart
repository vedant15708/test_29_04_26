import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../values/values/colors.dart';
import '../values/values/style.dart' as AppTextStyle;

class CustomAppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final bool obscureText;
  final String? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const CustomAppTextField({
    super.key,
    this.controller,
    this.hintText,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.textfield,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          if (prefixIcon != null) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: SvgPicture.asset(
                prefixIcon!,
                width: 20.w,
                height: 20.h,
                color: Colors.black,
              ),
            ),

            Container(height: 20.h, width: 1, color: Colors.grey.shade400),
          ],

          Expanded(
            child: TextFormField(
              controller: controller,
              obscureText: obscureText,
              validator: validator,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
              style: AppTextStyle.regular,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTextStyle.regular.copyWith(color: AppColor.black),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 14.h,
                ),
              ),
            ),
          ),

          if (suffixIcon != null)
            Padding(
              padding: EdgeInsets.only(right: 10.w),
              child: suffixIcon,
            ),
        ],
      ),
    );
  }
}
