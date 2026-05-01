import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../../../core/network/connectivity/connectivity.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../core/router/route_extensions.dart';
import '../../../../../generated/assets.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;
import '../../../../../values/values/export.dart';
import '../../../../../widgets/button_widget.dart';
import '../../../../../widgets/custom_text_field.dart';
import '../providers/signup_provider.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});
  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final FullName = TextEditingController();
  final email = TextEditingController();
  final passwordController = TextEditingController();
  final mobileController = TextEditingController();
  String mobile = '';
  bool isPasswordVisible = false;
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signupProvider);
    ref.listen(signupProvider, (prev, next) {
      next.whenOrNull(
        data: (_) => context.goTo(AppRoutes.login),
        error: (e, _) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(e.toString())));
        },
      );
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16.h,
                left: 16.w,
                right: 16.w,
                bottom: 60.h,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColor.primary, AppColor.primaryColorDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  20.verticalSpace,

                  Row(
                    children: [
                      Container(width: 4.w, height: 60.h, color: Colors.white),
                      12.horizontalSpace,
                      Text(
                        S.of(context).createAccount,
                        style: AppTextStyle.Bold.copyWith(
                          color: Colors.white,
                          fontSize: 22.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                padding: EdgeInsets.all(16.w),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label("Full Name"),
                      CustomAppTextField(
                        controller: FullName,
                        hintText: "Jessica Roy",
                        prefixIcon: Assets.icons.person.path,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Full Name is required";
                          }
                          return null;
                        },
                      ),

                      _label("Email"),
                      CustomAppTextField(
                        controller: email,
                        hintText: "jessicaroy123@gmail.com",
                        prefixIcon: Assets.icons.email.path,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Email is required";
                          final bool emailValid = RegExp(
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                          ).hasMatch(value);
                          return emailValid
                              ? null
                              : "Enter a valid email address";
                        },
                      ),

                      _label("Mobile"),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColor.textfield,
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.w),
                              child: Icon(
                                Icons.phone,
                                size: 20.sp,
                                color: AppColor.black,
                              ),
                            ),
                            Container(
                              height: 20.h,
                              width: 1,
                              color: AppColor.grey400,
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12.w),
                                child: IntlPhoneField(
                                  initialCountryCode: 'US',
                                  showCountryFlag: false,
                                  onChanged: (phone) {
                                    mobileController.text =
                                        phone.completeNumber;
                                  },
                                  validator: (phone) {
                                    if (phone == null || phone.number.isEmpty) {
                                      return 'Mobile number is required';
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    hintText: '314-749-2453',
                                    hintStyle: AppTextStyle.regular.copyWith(
                                      color: AppColor.black,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 14.h,
                                    ),
                                    counterText: "",
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      _label("Password"),
                      CustomAppTextField(
                        controller: passwordController,
                        obscureText: !isPasswordVisible,
                        prefixIcon: Assets.icons.lock.path,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          return null;
                        },
                        suffixIcon: IconButton(
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                        ),
                      ),

                      _label("Password"),
                      CustomAppTextField(
                        obscureText: !isPasswordVisible,
                        prefixIcon: Assets.icons.lock.path,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please confirm your password";
                          }
                          if (value != passwordController.text) {
                            return "Passwords do not match";
                          }
                          return null;
                        },
                        suffixIcon: IconButton(
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                        ),
                      ),

                      10.verticalSpace,

                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isChecked = !isChecked;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: 22.w,
                              height: 22.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6.r),
                                gradient: isChecked
                                    ? const LinearGradient(
                                        colors: [
                                          AppColor.primary,
                                          AppColor.primaryColorDark,
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      )
                                    : null,
                                color: isChecked ? null : Colors.transparent,
                                border: Border.all(
                                  color: isChecked
                                      ? Colors.transparent
                                      : AppColor.grey400,
                                  width: 1.5,
                                ),
                              ),
                              child: isChecked
                                  ? const Icon(
                                      Icons.check,
                                      size: 16,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                          ),
                          12.horizontalSpace,
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                text: S.of(context).term1,
                                children: [
                                  TextSpan(
                                    text: S.of(context).term2,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(text: S.of(context).term3),
                                  TextSpan(
                                    text: S.of(context).PrivacyPolicy,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      20.verticalSpace,

                      ButtonWidget(
                        text: S.of(context).signup,
                        isLoading: state.isLoading,
                        onTap: () async {
                          if (_formKey.currentState!.validate()) {
                            if (!isChecked) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Please accept the Terms & Conditions",
                                  ),
                                ),
                              );
                              return;
                            }

                            bool isConnected = await checkInternet();
                            if (!isConnected) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("No internet connection"),
                                ),
                              );
                              return;
                            }

                            ref
                                .read(signupProvider.notifier)
                                .register(
                                  full_name: FullName.text,
                                  email: email.text,
                                  mobile: mobileController.text,
                                  password: passwordController.text,
                                );
                          }
                        },
                      ),

                      20.verticalSpace,

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already have an account? "),
                          GestureDetector(
                            onTap: () {
                              context.goTo(AppRoutes.login);
                            },
                            child: const Text(
                              "Log in",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h, top: 10.h),
      child: Text(text),
    );
  }
}
