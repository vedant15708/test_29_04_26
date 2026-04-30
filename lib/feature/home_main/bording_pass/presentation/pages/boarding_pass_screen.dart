import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BoardingPassScreen extends StatelessWidget {
  const BoardingPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEEDBD2), Color(0xFF7FA8C9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back),
                    ),
                    const Spacer(),
                    Text(
                      "Boarding Pass",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),

              20.verticalSpace,
              Expanded(
                child: Center(
                  child: Container(
                    width: 300.w,
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text("Air Canada"),
                            Text("December 16th, 2022"),
                          ],
                        ),

                        12.verticalSpace,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _time("07h05", "YUL"),
                            Column(
                              children: const [
                                Icon(Icons.flight),
                                Text("13h00"),
                              ],
                            ),
                            _time("20h05", "NRT"),
                          ],
                        ),

                        Divider(height: 20.h),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            _info("Economy", "Class"),
                            _info("8", "Gate"),
                            _info("3", "Terminal"),
                            _info("AC006", "Flight"),
                          ],
                        ),
                        16.verticalSpace,
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: NetworkImage(
                                "https://i.pravatar.cc/150",
                              ),
                            ),
                            10.horizontalSpace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text("Kate Dior"),
                                Text("24 years, Female"),
                              ],
                            ),
                            const Spacer(),
                            const Icon(Icons.event_seat),
                            4.horizontalSpace,
                            const Text("29A"),
                          ],
                        ),

                        16.verticalSpace,
                      ],
                    ),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.only(bottom: 20.h),
                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 12.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7FB3FF), Color(0xFF2D6CDF)],
                  ),
                ),
                child: const Text(
                  "PRINT",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _time(String time, String code) {
    return Column(
      children: [
        Text(time, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(code),
      ],
    );
  }
}

class _info extends StatelessWidget {
  final String value;
  final String label;

  const _info(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
