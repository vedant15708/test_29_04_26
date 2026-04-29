import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:test_29_04_26/core/router/route_extensions.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../values/values/colors.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;
import '../../../../../widgets/button_widget.dart';
import '../provider/auth_notifier.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final passwordController = TextEditingController();

  String phoneNumber = '';
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authNotifierProvider);

    ref.listen(authNotifierProvider, (prev, next) {
      next.whenOrNull(
        data: (_) => context.goTo(AppRoutes.home),
        error: (e, _) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(e.toString())));
        },
      );
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Container(
            height: 280.h,
            width: double.infinity,
            padding: EdgeInsets.only(top: 60.h, left: 16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColor.primary, AppColor.primaryColorDark],
              ),
            ),
            child: Row(
              children: [
                Container(width: 4.w, height: 60.h, color: Colors.white),
                19.horizontalSpace,
                Text(
                  "Hello !",
                  style: AppTextStyle.Bold.copyWith(
                    color: Colors.white,
                    fontSize: 28.sp,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Mobile", style: AppTextStyle.Medium),
                  8.verticalSpace,

                  _inputWrapper(
                    child: IntlPhoneField(
                      initialCountryCode: 'US',
                      showCountryFlag: false,
                      onChanged: (phone) {
                        phoneNumber = "${phone.countryCode} ${phone.number}";
                        print("--->>>$phoneNumber"); //Check?
                        // phone.completeNumber;
                      },
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Enter phone number',
                        counterText: "",
                      ),
                    ),
                  ),

                  16.verticalSpace,

                  Text("Password", style: AppTextStyle.Medium),
                  8.verticalSpace,

                  _inputWrapper(
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: passwordController,
                            obscureText: !isPasswordVisible,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'password',
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                      ],
                    ),
                  ),

                  40.verticalSpace,

                  ButtonWidget(
                    text: "Login",
                    isLoading: state.isLoading,
                    onTap: () {
                      print("phoneNumber==>$phoneNumber");
                      ref
                          .read(authNotifierProvider.notifier)
                          .login(phoneNumber, passwordController.text);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputWrapper({required Widget child}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: child,
    );
  }
}
