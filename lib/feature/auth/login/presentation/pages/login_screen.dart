import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:test_29_04_26/core/router/route_extensions.dart';
import '../../../../../core/network/connectivity/connectivity.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../generated/l10n.dart';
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
  final _formKey = GlobalKey<FormState>();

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
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16.h,
              left: 16.w,
              right: 16.w,
              bottom: 20.h,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColor.primary, AppColor.primaryColorDark],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => context.goTo(AppRoutes.register),
                  child: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                20.verticalSpace,

                Row(
                  children: [
                    Container(width: 4.w, height: 60.h, color: Colors.white),
                    19.horizontalSpace,
                    Text(
                      S.of(context).hello,
                      style: AppTextStyle.Bold.copyWith(
                        color: Colors.white,
                        fontSize: 28.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: Form(
              key: _formKey,
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30.r),
                  ),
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
                          phoneNumber = phone.completeNumber;
                        },
                        validator: (phone) {
                          if (phone == null || phone.number.isEmpty) {
                            return 'Phone number is required';
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Enter phone number',
                          counterText: "",
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),

                    16.verticalSpace,

                    Text(S.of(context).password, style: AppTextStyle.Medium),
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
                      text: S.of(context).login,
                      isLoading: state.isLoading,
                      onTap: () async {
                        if (_formKey.currentState!.validate()) {
                          bool isConnected = await checkInternet();
                          if (!isConnected) {
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("No internet connection"),
                              ),
                            );
                            return;
                          }
                          ref
                              .read(authNotifierProvider.notifier)
                              .login(phoneNumber, passwordController.text);
                        }
                      },
                    ),
                  ],
                ),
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
