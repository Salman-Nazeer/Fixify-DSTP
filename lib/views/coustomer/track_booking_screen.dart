import 'package:fixify/app/app_theme.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/controllers/coustommer_controller/trackbooking_controller.dart';
import 'package:fixify/views/coustomeWidgts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrackBookingScreen extends StatefulWidget {
  final String bookingId;

  const TrackBookingScreen({super.key, required this.bookingId});

  @override
  State<TrackBookingScreen> createState() => _TrackBookingScreenState();
}

class _TrackBookingScreenState extends State<TrackBookingScreen> {
  final TrackBookingController trackBookingController = Get.put(
    TrackBookingController(),
  );

  final List<String> bookingSteps = [
    'Booking requested',
    'Accepted by provider',
    'Service in progress',
    'Service completed',
  ];

  @override
  void initState() {
    super.initState();

    trackBookingController.startTracking(widget.bookingId);
  }

  @override
  void dispose() {
    trackBookingController.stopTracking();
    Get.delete<TrackBookingController>();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double scale = screenWidth / 390;

    final textColor = AppTheme.primaryTextColor(context);
    final secondaryTextColor = AppTheme.secondaryTextColor(context);
    final surfaceColor = AppTheme.surfaceColor(context);
    final borderColor = AppTheme.borderColor(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor(context),

      appBar: customAppBar(context, title: 'Track booking'),

      body: Obx(() {
        if (trackBookingController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryDark),
          );
        }

        if (trackBookingController.bookingDetails.isEmpty) {
          return Center(
            child: Text(
              trackBookingController.errorMessage.value,
              style: AppFonts.bodyMedium.copyWith(color: textColor),
            ),
          );
        }

        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20 * scale,
                vertical: 12 * scale,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LIVE UPDATE CARD
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(17 * scale),
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10 * scale,
                            vertical: 6 * scale,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.mint,
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.circle,
                                size: 8 * scale,
                                color: AppColors.primaryDark,
                              ),

                              SizedBox(width: 6 * scale),

                              Text(
                                trackBookingController.status.value ==
                                            'completed' ||
                                        trackBookingController.status.value ==
                                            'cancelled' ||
                                        trackBookingController.status.value ==
                                            'rejected'
                                    ? 'FINAL STATUS'
                                    : 'LIVE UPDATE',
                                style: AppFonts.labelSmall.copyWith(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 17 * scale),

                        Text(
                          trackBookingController.statusMessage.value,
                          style: AppFonts.titleLarge.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8 * scale),

                        Text(
                          trackBookingController.errorMessage.value.isNotEmpty
                              ? trackBookingController.errorMessage.value
                              : 'Last updated: ${trackBookingController.lastUpdated.value}',
                          style: AppFonts.bodySmall.copyWith(
                            color: AppColors.mint,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 23 * scale),

                  // SERVICE NAME
                  Text(
                    trackBookingController.serviceName.value,
                    style: AppFonts.titleMedium.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 27 * scale),

                  // BOOKING TIMELINE
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: bookingSteps.length,
                    itemBuilder: (context, index) {
                      return Obx(() {
                        bool isCompleted = trackBookingController
                            .isStepCompleted(index + 1);

                        bool isEnded =
                            trackBookingController.status.value ==
                                'cancelled' ||
                            trackBookingController.status.value == 'rejected';

                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 20 * scale,
                              child: Column(
                                children: [
                                  Container(
                                    width: 20 * scale,
                                    height: 20 * scale,
                                    decoration: BoxDecoration(
                                      color: isCompleted
                                          ? AppColors.primaryDark
                                          : surfaceColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      isCompleted
                                          ? Icons.check
                                          : Icons.access_time,
                                      size: 13 * scale,
                                      color: isCompleted
                                          ? AppColors.white
                                          : secondaryTextColor,
                                    ),
                                  ),

                                  if (index < bookingSteps.length - 1)
                                    Container(
                                      width: 2 * scale,
                                      height: 35 * scale,
                                      color:
                                          trackBookingController
                                              .isStepCompleted(index + 2)
                                          ? AppColors.primaryDark
                                          : borderColor,
                                    ),
                                ],
                              ),
                            ),

                            SizedBox(width: 13 * scale),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    bookingSteps[index],
                                    style: AppFonts.titleSmall.copyWith(
                                      color: isCompleted
                                          ? textColor
                                          : secondaryTextColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  SizedBox(height: 5 * scale),

                                  Text(
                                    isCompleted
                                        ? 'Confirmed'
                                        : isEnded
                                        ? 'Not tracked'
                                        : 'Waiting',
                                    style: AppFonts.bodySmall.copyWith(
                                      color: secondaryTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      });
                    },
                  ),

                  SizedBox(height: 32 * scale),

                  // PROVIDER DETAILS
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 15 * scale,
                      vertical: 17 * scale,
                    ),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: borderColor),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.handyman_outlined,
                          color: AppColors.primaryDark,
                          size: 26 * scale,
                        ),

                        SizedBox(width: 13 * scale),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                trackBookingController.providerName.value,
                                style: AppFonts.titleSmall.copyWith(
                                  color: textColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 6 * scale),

                              Text(
                                trackBookingController.providerExperience.value,
                                style: AppFonts.bodySmall.copyWith(
                                  color: secondaryTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16 * scale),

                  // REVIEW BUTTON
                  if (trackBookingController.review.value)
                    SizedBox(
                      width: double.infinity,
                      height: 52 * scale,
                      child: ElevatedButton(
                        onPressed: () {
                          trackBookingController.leaveReview();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryDark,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 20 * scale,
                              color: AppColors.white,
                            ),

                            SizedBox(width: 8 * scale),

                            Text(
                              'Leave a Review',
                              style: AppFonts.button.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
