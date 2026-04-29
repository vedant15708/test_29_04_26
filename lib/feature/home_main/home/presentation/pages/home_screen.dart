import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_29_04_26/values/values/export.dart';
import '../../data/model/home_model.dart';
import '../providers/home_notifier.dart';
import '../widgets/category_item.dart';
import '../widgets/destination_card.dart';
import '../../../../../values/values/style.dart' as AppTextStyle;

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeNotifierProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      bottomNavigationBar: _buildBottomNav(),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE9EEF8), Color(0xFFB7C6E6)],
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
                            ).wrapCenter(),
                          ],
                        ),
                        const Icon(Icons.notifications_none),
                      ],
                    ),

                    20.verticalSpace,

                    Container(
                      height: 180.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        image: const DecorationImage(
                          image: AssetImage(
                            "assets/images/background_home.jpg",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.w),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            "Let’s Discover\nA New Country !",
                            style: AppTextStyle.Bold.copyWith(
                              color: Colors.black,
                              fontSize: 18.sp,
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

                    Text("Explore Destination", style: AppTextStyle.SemiBold),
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
                    Text("Best Offers", style: AppTextStyle.SemiBold),
                    SizedBox(height: 12.h),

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

                    SizedBox(height: 80.h),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  IconData _mapServiceIcon(String name) {
    switch (name.toLowerCase()) {
      case 'flight':
        return Icons.flight;
      case 'train':
        return Icons.train;
      case 'car':
        return Icons.directions_car;
      case 'hotel':
        return Icons.hotel;
      default:
        return Icons.category;
    }
  }

  Widget _buildBottomNav() {
    return Container(
      height: 70.h,
      margin: EdgeInsets.all(12.w),
      decoration: BoxDecoration(color: Color(0xFF17205EA6)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const Icon(Icons.home, color: Colors.white),
          const Icon(Icons.confirmation_num_outlined, color: Colors.white),

          Container(
            height: 60.h,
            width: 60.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: const Icon(Icons.search, color: Colors.blue),
          ),

          const Icon(Icons.flight, color: Colors.white),
          const Icon(Icons.person, color: Colors.white),
        ],
      ),
    );
  }
}
