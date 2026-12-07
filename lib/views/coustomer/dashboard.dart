import 'package:fixify/app/app_theme.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/controllers/theme_controller.dart';
import 'package:fixify/controllers/coustommer_controller/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final dashboardController = Get.put(DashboardController());

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    dashboardController.loadDashboard();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;
    final isDarkMode = AppTheme.isDark(context);
    final backgroundColor = AppTheme.backgroundColor(context);
    final surfaceColor = AppTheme.surfaceColor(context);
    final textColor = AppTheme.primaryTextColor(context);
    final secondaryTextColor = AppTheme.secondaryTextColor(context);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.045,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'YOUR HOME, SORTED',
                          style: const TextStyle(
                            fontFamily: AppFonts.bodyFont,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryDark,
                          ),
                        ),
                        Text(
                          'Kaamly',
                          style: const TextStyle(
                            fontFamily: AppFonts.headingFont,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => themeController.toggleTheme(!isDarkMode),
                    icon: Icon(
                      isDarkMode
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // SEARCH BAR
              SizedBox(
                height: 46,
                child: TextField(
                  onChanged: dashboardController.searchServices,
                  textAlignVertical: TextAlignVertical.center,
                  style: TextStyle(
                    fontFamily: AppFonts.bodyFont,
                    fontSize: 14,
                    color: textColor,
                  ),
                  decoration: InputDecoration(
                    hintText: 'What can we help with?',
                    hintStyle: TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: 13,
                      color: AppTheme.hintColor(context),
                    ),
                    prefixIcon: const SizedBox(
                      width: 44,
                      height: 46,
                      child: Center(
                        child: Icon(
                          Icons.search_rounded,
                          color: AppColors.primaryDark,
                          size: 20,
                        ),
                      ),
                    ),
                    filled: true,
                    fillColor: surfaceColor,
                    contentPadding: const EdgeInsets.only(right: 14),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // PROMOTIONAL BANNER
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(size.width * 0.045),
                decoration: BoxDecoration(
                  color: AppColors.primaryDark,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.mint,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        'TRUSTED LOCAL HELP',
                        style: const TextStyle(
                          fontFamily: AppFonts.bodyFont,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Less to do.\nMore living.',
                          style: const TextStyle(
                            fontFamily: AppFonts.headingFont,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          'Book reliable experts right in your neighborhood.',
                          style: const TextStyle(
                            fontFamily: AppFonts.bodyFont,
                            fontSize: 12,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // SERVICES HEADING
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Explore services',
                    style: TextStyle(
                      fontFamily: AppFonts.headingFont,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // SERVICES GRID
              Obx(() {
                if (dashboardController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                final services = dashboardController.filteredServices;
                if (services.isEmpty) {
                  return Center(
                    child: Text(
                      'No services found',
                      style: TextStyle(color: textColor),
                    ),
                  );
                }
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: services.length,

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 9,
                    mainAxisSpacing: 9,
                    mainAxisExtent: isSmallScreen ? 88 : 96,
                  ),

                  itemBuilder: (context, index) {
                    final service = services[index];

                    return GestureDetector(
                      onTap: () {
                        dashboardController.showServiceDetails(service);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              dashboardController.getServiceIcon(
                                service['name'].toString(),
                              ),
                              size: isSmallScreen ? 19 : 22,
                              color: AppColors.primaryDark,
                            ),

                            const SizedBox(height: 7),

                            Text(
                              service['name'] as String,
                              textAlign: TextAlign.center,
                              style: AppFonts.labelMedium.copyWith(
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),

              const SizedBox(height: 16),

              // MY BOOKINGS
              Text(
                'My bookings',
                style: TextStyle(
                  fontFamily: AppFonts.headingFont,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 10),
              Obx(() {
                if (dashboardController.isBookingLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (dashboardController.bookings.isEmpty) {
                  return Text(
                    'No bookings found',
                    style: TextStyle(color: secondaryTextColor),
                  );
                }
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dashboardController.bookings.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final booking = dashboardController.bookings[index];
                    final status = booking['status']?.toString() ?? '';
                    final date = booking['scheduledAt']?.toString() ?? '';
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.handyman_outlined,
                                color: AppColors.primaryDark,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  booking['service']?['name']?.toString() ??
                                      'Service',
                                  style: AppFonts.labelMedium.copyWith(
                                    color: textColor,
                                  ),
                                ),
                              ),
                              Text(
                                dashboardController.getStatus(status),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: dashboardController.getStatusColor(
                                    status,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            booking['provider']?['name']?.toString() ??
                                'Provider unavailable',
                            style: TextStyle(color: textColor, fontSize: 13),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${dashboardController.getBookingDate(date)} · ${dashboardController.getBookingTime(date)}',
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            booking['address']?.toString() ?? '',
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: isSmallScreen ? 6 : 8),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () {
                                dashboardController.trackBookings(
                                  booking['_id'].toString(),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryDark,
                                foregroundColor: AppColors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Track Booking',
                                    style: AppFonts.button.copyWith(
                                      color: AppColors.white,
                                    ),
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_rounded,
                                    color: AppColors.mint,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
