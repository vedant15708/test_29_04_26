import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:test_29_04_26/core/router/route_extensions.dart';
import '../../../../../core/router/app_routes.dart';
import '../../../../../generated/assets.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../values/values/export.dart';
import '../../../flight/data/models/flight_search_request.dart';
import '../../../flight/presentation/provider/flight_notifier.dart';
import '../../domain/trip_type.dart';
import '../provider/book_provider.dart';
import '../widget/toggle_widget.dart';

class BookScreen extends ConsumerStatefulWidget {
  const BookScreen({super.key});

  @override
  ConsumerState<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends ConsumerState<BookScreen> {
  final locationController = TextEditingController();
  final destinationController = TextEditingController();
  final departureController = TextEditingController();
  final returnController = TextEditingController();
  final passengerController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    locationController.dispose();
    destinationController.dispose();
    departureController.dispose();
    returnController.dispose();
    passengerController.dispose();
    super.dispose();
  }

  Future<bool> _checkInternet() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.none)) {
      return false;
    }
    return true;
  }

  Future<void> _selectDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      controller.text =
          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }

  @override
  Widget build(BuildContext context) {
    final tripType = ref.watch(bookProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColor.bookGradient1,
              AppColor.bookGradient2,
              AppColor.bookGradient3,
            ],
            stops: [0.0, 0.4, 1.0],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => context.goTo(AppRoutes.home),
                      child: const Icon(Icons.arrow_back_ios_new, size: 20),
                    ),
                    Text(
                      S.of(context).bookYourFlight,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w900,
                        color: AppColor.black,
                      ),
                    ),
                    20.horizontalSpace,
                  ],
                ),
              ),

              10.verticalSpace,
              Image.asset(Assets.images.flight.path, height: 160.h),

              10.verticalSpace,

              TripToggle(tripType: tripType),

              20.verticalSpace,

              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 24.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.bookFormBackground,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  _field(
                                    S.of(context).location,
                                    "Montreal, Canada",
                                    locationController,
                                  ),
                                  _field(
                                    S.of(context).destination,
                                    "Tokyo, Japan",
                                    destinationController,
                                  ),
                                  if (tripType == TripType.roundTrip)
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _field(
                                            S.of(context).departure,
                                            S.of(context).selectDate,
                                            departureController,
                                            showBottomSpace: false,
                                            readOnly: true,
                                            onTap: () => _selectDate(
                                              context,
                                              departureController,
                                            ),
                                          ),
                                        ),
                                        16.horizontalSpace,
                                        Expanded(
                                          child: _field(
                                            S.of(context).returnDate,
                                            S.of(context).selectDate,
                                            returnController,
                                            showBottomSpace: false,
                                            readOnly: true,
                                            onTap: () => _selectDate(
                                              context,
                                              returnController,
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  else
                                    _field(
                                      S.of(context).departure,
                                      S.of(context).selectDate,
                                      departureController,
                                      showBottomSpace: false,
                                      readOnly: true,
                                      onTap: () => _selectDate(
                                        context,
                                        departureController,
                                      ),
                                    ),

                                  16.verticalSpace,

                                  _field(
                                    S.of(context).passenger,
                                    "",
                                    passengerController,
                                  ),

                                  const Spacer(),

                                  20.verticalSpace,

                                  GestureDetector(
                                    onTap: () async {
                                      if (_formKey.currentState!.validate()) {
                                        bool isConnected =
                                            await _checkInternet();
                                        if (!isConnected) {
                                          if (!context.mounted) return;
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                "No internet connection",
                                              ),
                                            ),
                                          );
                                          return;
                                        }

                                        final tripType = ref.read(bookProvider);
                                        final request = FlightSearchRequest(
                                          from: locationController.text,
                                          to: destinationController.text,
                                          departure: departureController.text,
                                          returnDate:
                                              tripType == TripType.roundTrip
                                              ? returnController.text
                                              : null,
                                          passengers:
                                              int.tryParse(
                                                passengerController.text
                                                    .replaceAll(
                                                      RegExp(r'[^0-9]'),
                                                      '',
                                                    ),
                                              ) ??
                                              1,
                                          tripType:
                                              tripType == TripType.roundTrip
                                              ? "round_trip"
                                              : "one_way",
                                        );

                                        await ref
                                            .read(
                                              flightNotifierProvider.notifier,
                                            )
                                            .search(request);
                                        ref
                                                .read(
                                                  flightSearchRequestProvider
                                                      .notifier,
                                                )
                                                .state =
                                            request;
                                        context.goTo(AppRoutes.flight);
                                      }
                                    },
                                    child: Container(
                                      width: 220.w,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16.h,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          30.r,
                                        ),
                                        gradient: const LinearGradient(
                                          colors: [
                                            AppColor.bookButtonGradientStart,
                                            AppColor.bookButtonGradientEnd,
                                          ],
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColor.black.withOpacity(
                                              0.15,
                                            ),
                                            blurRadius: 15,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Text(
                                          S
                                              .of(context)
                                              .searchFlights
                                              .toUpperCase(),
                                          style: TextStyle(
                                            color: AppColor.white,
                                            fontWeight: FontWeight.w900,
                                            fontSize: 14.sp,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  10.verticalSpace,
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    String title,
    String hint,
    TextEditingController controller, {
    bool showBottomSpace = true,
    VoidCallback? onTap,
    bool readOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColor.darkNavy,
            fontWeight: FontWeight.w800,
            fontSize: 13.sp,
          ),
        ),
        6.verticalSpace,
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "This field is required";
            }
            return null;
          },
          style: TextStyle(
            color: AppColor.black87,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: AppColor.black87.withOpacity(0.5),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: AppColor.inputFill,
            isDense: true,
          ),
        ),
        if (showBottomSpace) 16.verticalSpace,
      ],
    );
  }
}
