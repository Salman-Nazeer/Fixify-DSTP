import 'package:fixify/app/app_theme.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/controllers/coustommer_controller/explore_controller.dart';
import 'package:fixify/controllers/coustommer_controller/provider_details_controller.dart';
import 'package:fixify/views/coustomer/provider_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExploreServicesScreen extends StatefulWidget {
  final String serviceId;
  final String serviceName;

  const ExploreServicesScreen({
    super.key,
    this.serviceId = '',
    this.serviceName = '',
  });

  @override
  State<ExploreServicesScreen> createState() => _ExploreServicesScreenState();
}

class _ExploreServicesScreenState extends State<ExploreServicesScreen> {
  
  final providerDetailsController = Get.put(ProviderDetailsController());
  final exploreController = Get.put(ExploreController());

  @override
  void initState() {
    super.initState();

    exploreController.loadService(
      serviceId: widget.serviceId,
      serviceName: widget.serviceName,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isSmallScreen = size.width < 360;
    final isDarkMode = AppTheme.isDark(context);
    final textColor = AppTheme.primaryTextColor(context);
    final secondaryTextColor = AppTheme.secondaryTextColor(context);
    final surfaceColor = AppTheme.surfaceColor(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor(context),

      // APP BAR
      appBar: AppBar(
        toolbarHeight: 76,
        backgroundColor: AppTheme.backgroundColor(context),
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        titleSpacing: 20,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'EXPLORE',
              style: const TextStyle(
                fontFamily: AppFonts.bodyFont,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryDark,
              ),
            ),
            Text(
              'Find a provider',
              style: const TextStyle(
                fontFamily: AppFonts.headingFont,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          size.width * 0.045,
          8,
          size.width * 0.045,
          20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SEARCH BAR
            SizedBox(
              height: 48,
              child: TextField(
                controller: exploreController.searchController,

                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(
                  fontFamily: AppFonts.bodyFont,
                  fontSize: 14,
                  color: textColor,
                ),
                decoration: InputDecoration(
                  hintText: 'Search service or provider',
                  hintStyle: TextStyle(
                    fontFamily: AppFonts.bodyFont,
                    fontSize: 13,
                    color: AppTheme.hintColor(context),
                  ),
                  prefixIcon: const SizedBox(
                    width: 46,
                    height: 48,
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
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),

                onChanged: (value) {
                  exploreController.searchProviders(value);
                },
              ),
            ),

            const SizedBox(height: 24),

            // RESULTS HEADER
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Obx(
                    () => Text(
                      '${exploreController.providers.length} available providers',
                      style: TextStyle(
                        fontFamily: AppFonts.headingFont,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isDarkMode ? AppColors.darkCard : AppColors.mint,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'AVAILABLE',
                    style: TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode
                          ? AppColors.primaryLight
                          : AppColors.primaryDark,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            Text(
              'Available service providers',
              style: TextStyle(
                fontFamily: AppFonts.bodyFont,
                fontSize: 12,
                color: secondaryTextColor,
              ),
            ),

            const SizedBox(height: 16),

            // PROVIDER CARDS LIST
            Obx(() {
              // Loading
              if (exploreController.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              }

              // Empty list
              if (exploreController.providers.isEmpty) {
                return Center(
                  child: Text(
                    'No available providers found',
                    style: TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: 14,
                      color: secondaryTextColor,
                    ),
                  ),
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: exploreController.providers.length,
                itemBuilder: (context, index) {
                  final provider = exploreController.providers[index];

                  final isAvailableToday = provider['available'] == true;

                  return GestureDetector(
                    onTap: () {
                      providerDetailsController.getProviderDetails(
                        provider['_id'].toString(),
                      );

                      Get.to(() => const ProviderDetailsScreen());
                    },

                    child: Container(
                      margin: const EdgeInsets.only(top: 14),
                      padding: EdgeInsets.all(isSmallScreen ? 14 : 16),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: AppTheme.borderColor(context),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.secondary.withValues(alpha: 0.035),
                            blurRadius: 16,
                          ),
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              // PROVIDER ICON
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: isDarkMode
                                      ? AppColors.darkSurface
                                      : AppColors.mint,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: const Icon(
                                  Icons.handyman_outlined,
                                  color: AppColors.primaryDark,
                                  size: 23,
                                ),
                              ),

                              const SizedBox(width: 13),

                              // PROVIDER DETAILS
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Business name
                                    Text(
                                      provider['name']?.toString() ?? '',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: AppFonts.headingFont,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: textColor,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    // Service name
                                    Text(
                                      provider['service']?['name']
                                              ?.toString() ??
                                          '',
                                      style: TextStyle(
                                        fontFamily: AppFonts.bodyFont,
                                        fontSize: 12,
                                        color: secondaryTextColor,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    // Experience
                                    Text(
                                      provider['experience']?.toString() ?? '',
                                      style: TextStyle(
                                        fontFamily: AppFonts.bodyFont,
                                        fontSize: 11,
                                        color: secondaryTextColor,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    // Rating
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.star_rounded,
                                          size: 15,
                                          color: AppColors.warning,
                                        ),

                                        const SizedBox(width: 3),

                                        Text(
                                          provider['rating']?.toString() ??
                                              'Rating unavailable',
                                          style: TextStyle(
                                            fontFamily: AppFonts.bodyFont,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: textColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 15,
                                color: AppTheme.hintColor(context),
                              ),
                            ],
                          ),

                          // AVAILABILITY STATUS
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: isDarkMode
                                      ? AppColors.darkSurface
                                      : isAvailableToday
                                      ? AppColors.successLight
                                      : AppColors.mint,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isAvailableToday
                                          ? Icons.check_circle_outline_rounded
                                          : Icons.schedule_rounded,
                                      size: 13,
                                      color: isAvailableToday
                                          ? AppColors.success
                                          : AppColors.primaryDark,
                                    ),

                                    const SizedBox(width: 4),

                                    Text(
                                      isAvailableToday
                                          ? 'Available today'
                                          : 'Not available',
                                      style: TextStyle(
                                        fontFamily: AppFonts.bodyFont,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                        color: isAvailableToday
                                            ? AppColors.success
                                            : AppColors.primaryDark,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
