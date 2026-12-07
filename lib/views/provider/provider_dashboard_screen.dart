import 'package:fixify/controllers/auth_controller.dart';
import 'package:fixify/controllers/provider_controller/provider_dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/app/app_theme.dart';
import 'package:get/get.dart';

final authController = Get.put(AuthController());
final ProviderDashboardController dashboardController = Get.put(
  ProviderDashboardController(),
);

class ProviderDashboardScreen extends StatefulWidget {
  const ProviderDashboardScreen({super.key});

  @override
  State<ProviderDashboardScreen> createState() =>
      _ProviderDashboardScreenState();
}

class _ProviderDashboardScreenState extends State<ProviderDashboardScreen> {
  @override
  void initState() {
    super.initState();

    dashboardController.loadDashboard();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    double scale = width / 390;

    final isDark = AppTheme.isDark(context);
    final background = AppTheme.backgroundColor(context);
    final surface = AppTheme.surfaceColor(context);
    final textPrimary = AppTheme.primaryTextColor(context);
    final textSecondary = AppTheme.secondaryTextColor(context);

    final softColor = isDark ? AppColors.darkCard : AppColors.mint;

    final actionColor = isDark ? AppColors.primaryLight : AppColors.primaryDark;

    return Scaffold(
      backgroundColor: background,

      body: Obx(() {
        if (dashboardController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryDark),
          );
        }

        if (dashboardController.errorMessage.value.isNotEmpty) {
          return Center(
            child: Text(
              dashboardController.errorMessage.value,
              style: AppFonts.bodyMedium.copyWith(color: textPrimary),
            ),
          );
        }

        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: 20 * scale,
              vertical: height * 0.025,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ONLINE / OFFLINE STATUS
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16 * scale),
                  decoration: BoxDecoration(
                    color: softColor,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dashboardController.isOnline.value
                                  ? "You're online"
                                  : "You're offline",
                              style: TextStyle(
                                fontFamily: AppFonts.headingFont,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: actionColor,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              dashboardController.isOnline.value
                                  ? "Ready for bookings"
                                  : "You're not accepting bookings",
                              style: TextStyle(
                                fontSize: 11,
                                color: textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 8),

                      // ONLINE / OFFLINE TOGGLE
                      GestureDetector(
                        onTap: () {
                          dashboardController.toggleAvailability();
                        },
                        child: Container(
                          width: 48 * scale,
                          height: 27 * scale,
                          padding: EdgeInsets.all(4 * scale),
                          decoration: BoxDecoration(
                            color: dashboardController.isOnline.value
                                ? AppColors.primaryDark
                                : AppColors.darkTextHint,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisAlignment:
                                dashboardController.isOnline.value
                                ? MainAxisAlignment.end
                                : MainAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 9 * scale,
                                backgroundColor:
                                    dashboardController.isOnline.value
                                    ? AppColors.mint
                                    : AppColors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.03),

                // GREETING SECTION
                Text(
                  'Welcome, ${(authController.logInResponse['user']?['name'] ?? "user").toUpperCase()}',
                  style: TextStyle(
                    fontFamily: AppFonts.headingFont,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  "Let's make someone's day easier.",
                  style: TextStyle(fontSize: 13, color: textSecondary),
                ),

                SizedBox(height: height * 0.025),

                // CUSTOMER RATING AND COMPLETED JOBS
                Row(
                  children: [
                    // CUSTOMER RATING CARD
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          dashboardController.showReviews();
                        },

                        child: Container(
                          height: 110 * scale,
                          padding: EdgeInsets.all(16 * scale),

                          decoration: BoxDecoration(
                            color: AppColors.primaryDark,
                            borderRadius: BorderRadius.circular(18),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'CUSTOMER RATING',
                                      style: TextStyle(
                                        color: AppColors.mint,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),

                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 11,
                                    color: AppColors.mint,
                                  ),
                                ],
                              ),

                              const Spacer(),

                              Text(
                                dashboardController.rating.value,
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.white,
                                ),
                              ),

                              Text(
                                '${dashboardController.reviewCount.value} reviews',
                                style: const TextStyle(
                                  fontSize: 9,
                                  color: AppColors.mint,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // COMPLETED JOBS CARD
                    Expanded(
                      child: Container(
                        height: 110 * scale,
                        padding: EdgeInsets.all(16 * scale),
                        decoration: BoxDecoration(
                          color: surface,
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'JOBS COMPLETED',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: textSecondary,
                              ),
                            ),

                            const Spacer(),

                            Text(
                              dashboardController.completedJobs.value
                                  .toString(),
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: textPrimary,
                              ),
                            ),

                            Text(
                              'Total completed',
                              style: TextStyle(
                                fontSize: 9,
                                color: textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.025),

                // NEXT JOB HEADING
                Text(
                  'Your next job',
                  style: TextStyle(
                    fontFamily: AppFonts.headingFont,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),

                const SizedBox(height: 10),

                // UPCOMING JOB CARD
                if (dashboardController.nextJob.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16 * scale),
                    decoration: BoxDecoration(
                      color: surface,
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // BOOKING STATUS
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: softColor,
                            borderRadius: BorderRadius.circular(8),
                          ),

                          child: Text(
                            dashboardController.jobStatus.value == 'accepted'
                                ? 'ACCEPTED'
                                : 'IN PROGRESS',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: actionColor,
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // SERVICE NAME
                        Text(
                          dashboardController.serviceName.value,
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // BOOKING DATE AND TIME
                        Row(
                          children: [
                            Icon(
                              Icons.schedule_outlined,
                              color: actionColor,
                              size: 18,
                            ),

                            const SizedBox(width: 8),

                            Expanded(
                              child: Text(
                                dashboardController.scheduledTime.value,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // CUSTOMER ADDRESS
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: actionColor,
                              size: 21,
                            ),

                            const SizedBox(width: 8),

                            Expanded(
                              child: Text(
                                dashboardController.address.value,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // START / COMPLETE WORK BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 48 * scale,

                          child: ElevatedButton(
                            onPressed: dashboardController.isUpdating.value
                                ? null
                                : () {
                                    dashboardController.updateJob();
                                  },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  dashboardController.jobStatus.value ==
                                          'accepted'
                                      ? Icons.play_arrow_rounded
                                      : Icons.task_alt,
                                  color: AppColors.white,
                                  size: 20,
                                ),

                                const SizedBox(width: 8),

                                Text(
                                  dashboardController.buttonText.value,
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
                  )
                else
                  // NO UPCOMING JOBS
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20 * scale),
                    decoration: BoxDecoration(
                      color: surface,
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Column(
                      children: [
                        Icon(
                          Icons.handyman_outlined,
                          size: 35 * scale,
                          color: actionColor,
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'No upcoming jobs',
                          style: AppFonts.titleMedium.copyWith(
                            color: textPrimary,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          'Your accepted bookings will appear here.',
                          textAlign: TextAlign.center,
                          style: AppFonts.bodySmall.copyWith(
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      }),
    );
  }
}
