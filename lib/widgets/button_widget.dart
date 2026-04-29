import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../values/values/colors.dart';
import '../values/values/style.dart' as AppTextStyle;

class ButtonWidget extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isLoading;

  const ButtonWidget({
    super.key,
    required this.text,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: 50.h,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: LinearGradient(
            colors: [AppColor.primary, AppColor.primaryColorDark],
          ),
        ),
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : Text(
                text,
                style: AppTextStyle.SemiBold.copyWith(color: Colors.white),
              ),
      ),
    );
  }
}
