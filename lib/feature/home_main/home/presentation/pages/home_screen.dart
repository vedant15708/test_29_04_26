import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_29_04_26/core/router/app_routes.dart';
import 'package:test_29_04_26/values/values/colors.dart';
import '../../../../../core/router/route_extensions.dart';
import '../../../../../generated/assets.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../values/values/extensions/widget_ext.dart';
import '../../../../auth/logout/provider/logout_provider.dart';
import '../providers/home_notifier.dart';
import '../widgets/category_item.dart';
import '../widgets/destination_card.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeNotifierProvider);

    ref.listen<AsyncValue<void>>(logoutNotifierProvider, (prev, next) {
      if (prev?.isLoading == true && !next.isLoading) {
        if (next.hasError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(next.error.toString())));
        } else {
          context.goTo(AppRoutes.login);
        }
      }
    });

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      bottomNavigationBar: _buildBottomNav(context),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColor.homeGradientStart, AppColor.homeGradientEnd],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: state.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text(e.toString())),

            data: (data) {
              final user = data.data?.user;
              final services = data.data?.services ?? [];
              final explore = data.data?.exploreDestinations ?? [];
              final offers = data.data?.bestOffers ?? [];

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    16.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 22.r,
                              backgroundImage:
                                  user?.avatar != null &&
                                      user!.avatar!.isNotEmpty
                                  ? NetworkImage(user.avatar!)
                                  : null,
                            ),
                            10.horizontalSpace,
                            Text(
                              "Hi, ${user?.name ?? ''}",
                              style: AppTextStyle.SemiBold.copyWith(
                                fontSize: 16.sp,
                              ),
                            ),
                          ],
                        ),
                        const Icon(Icons.notifications_none),
                        // GestureDetector(
                        //   onTap: () {
                        //     ref.read(logoutNotifierProvider.notifier).logout(1);
                        //   },
                        //   child: const Icon(Icons.logout),
                        // ),
                      ],
                    ),

                    20.verticalSpace,

                    Container(
                      height: 180.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        image: DecorationImage(
                          image: AssetImage(Assets.images.backgroundHome.path),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.w),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            S.of(context).discoverCountry,
                            style: AppTextStyle.Bold.copyWith(
                              color: AppColor.hometext,
                              fontSize: 30.sp,
                            ),
                          ),
                        ),
                      ),
                    ),

                    20.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: services.map((e) {
                        return CategoryItem(
                          icon: _mapServiceIcon(e.name ?? ''),
                          title: e.name ?? '',
                        );
                      }).toList(),
                    ),

                    24.verticalSpace,

                    Text(
                      S.of(context).exploreDestination,
                      style: AppTextStyle.SemiBold,
                    ),
                    12.verticalSpace,

                    SizedBox(
                      height: 220.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: explore.length,
                        itemBuilder: (_, i) {
                          final item = explore[i];
                          return DestinationCard(
                            title: item.city ?? '',
                            subtitle: item.country ?? '',
                            image: item.image ?? '',
                            rating: item.rating ?? 0,
                          );
                        },
                      ),
                    ),
                    24.verticalSpace,
                    Text(
                      S.of(context).bestOffers,
                      style: AppTextStyle.SemiBold,
                    ),
                    12.verticalSpace,

                    SizedBox(
                      height: 220.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: offers.length,
                        itemBuilder: (_, i) {
                          final item = offers[i];
                          return DestinationCard(
                            title: item.city ?? '',
                            subtitle: item.country ?? '',
                            image: item.image ?? '',
                            price: "${item.currency ?? ''} ${item.price ?? 0}",
                            isOffer: true,
                          );
                        },
                      ),
                    ),

                    80.verticalSpace,
                  ],
                ),
              );
            },
          ),
        ).wrapPaddingRight(20),
      ),
    );
  }

  String _mapServiceIcon(String name) {
    switch (name.toLowerCase()) {
      case 'flight':
        return Assets.icons.flight.path;
      case 'train':
        return Assets.icons.train.path;
      case 'car':
        return Assets.icons.car.path;
      case 'hotel':
        return Assets.icons.hotel.path;
      default:
        return Assets.icons.flight.path;
    }
  }

  Widget _buildBottomNav(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 75,
            decoration: BoxDecoration(color: AppColor.bottomnav),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Icon(Icons.home, color: Colors.white, size: 28),
                const Icon(
                  Icons.confirmation_num_outlined,
                  color: Colors.white,
                  size: 28,
                ),
                60.horizontalSpace,

                GestureDetector(
                  onTap: () {
                    context.goTo(AppRoutes.book);
                  },
                  child: Transform.rotate(
                    angle: math.pi / 2,
                    child: Icon(Icons.flight, color: Colors.white, size: 28),
                  ),
                ),
                const Icon(Icons.person, color: Colors.white, size: 28),
              ],
            ),
          ),

          Positioned(
            top: 0,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                CustomPaint(size: const Size(60, 75), painter: MapPinPainter()),
                const Positioned(
                  top: 12,
                  child: Icon(
                    Icons.search,
                    color: AppColor.searchIconBlue,
                    size: 32,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MapPinPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path();
    final radius = size.width / 2;
    path.moveTo(size.width / 2, size.height);
    path.quadraticBezierTo(size.width, size.height * 0.7, size.width, radius);
    path.arcToPoint(
      Offset(0, radius),
      radius: Radius.circular(radius),
      clockwise: false,
    );
    path.quadraticBezierTo(0, size.height * 0.7, size.width / 2, size.height);
    canvas.drawShadow(path, Colors.black.withOpacity(0.5), 6.0, false);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
