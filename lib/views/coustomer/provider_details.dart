import 'package:fixify/app/app_theme.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/controllers/coustommer_controller/provider_details_controller.dart';
import 'package:fixify/views/coustomeWidgts/app_bar.dart';
import 'package:fixify/views/coustomer/booking.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProviderDetailsScreen extends StatefulWidget {
  const ProviderDetailsScreen({super.key});

  @override
  State<ProviderDetailsScreen> createState() => _ProviderDetailsScreenState();
}

class _ProviderDetailsScreenState extends State<ProviderDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProviderDetailsController>();

    final textColor = AppTheme.primaryTextColor(context);
    final secondaryTextColor = AppTheme.secondaryTextColor(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor(context),

      // APP BAR
      appBar: customAppBar(context, title: 'Provider details'),

      body: Obx(() {
        // LOADING
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        // EMPTY RESPONSE
        if (controller.providerDetails.isEmpty) {
          return const Center(child: Text('Provider details not found'));
        }

        // API RESPONSE
        final provider = controller.providerDetails;

        final isAvailable = provider['available'] == true;

        final services = [
          {'name': provider['service']?['name']?.toString() ?? ''},
        ];

        return SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),

                      // PROVIDER PROFILE CARD
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: AppColors.primaryDark,
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Icon(
                                  Icons.handyman_outlined,
                                  size: 29,
                                  color: AppColors.mint,
                                ),

                                // AVAILABILITY BADGE
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.mint,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        isAvailable
                                            ? Icons.check_circle_outline
                                            : Icons.schedule_rounded,
                                        size: 13,
                                        color: AppColors.primaryDark,
                                      ),

                                      const SizedBox(width: 4),

                                      Text(
                                        isAvailable
                                            ? 'Available today'
                                            : 'Not available',
                                        style: const TextStyle(
                                          fontFamily: AppFonts.bodyFont,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.primaryDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 15),

                            // BUSINESS NAME
                            Text(
                              provider['name']?.toString() ?? '',
                              style: const TextStyle(
                                fontFamily: AppFonts.headingFont,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // SERVICE NAME AND EXPERIENCE
                            Row(
                              children: [
                                const Icon(
                                  Icons.handyman_outlined,
                                  color: AppColors.white,
                                  size: 13,
                                ),

                                const SizedBox(width: 4),

                                Expanded(
                                  child: Text(
                                    provider['service']?['name']?.toString() ??
                                        '',
                                    style: const TextStyle(
                                      fontFamily: AppFonts.bodyFont,
                                      fontSize: 11,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),

                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Icon(
                                    Icons.circle,
                                    color: AppColors.mint,
                                    size: 4,
                                  ),
                                ),

                                Expanded(
                                  child: Text(
                                    '${provider['experience'] ?? ''} of experience',
                                    style: const TextStyle(
                                      fontFamily: AppFonts.bodyFont,
                                      fontSize: 11,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 13),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // DESCRIPTION HEADING
                      Text(
                        'About provider',
                        style: TextStyle(
                          fontFamily: AppFonts.headingFont,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // PROVIDER DESCRIPTION
                      Text(
                        provider['description']?.toString().trim().isNotEmpty ==
                                true
                            ? provider['description'].toString()
                            : 'No description available',
                        style: TextStyle(
                          fontFamily: AppFonts.bodyFont,
                          fontSize: 12,
                          color: secondaryTextColor,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 27),

                      // SERVICES HEADING
                      Text(
                        'Services available',
                        style: TextStyle(
                          fontFamily: AppFonts.headingFont,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // SERVICES LIST
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: services.length,
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: 8);
                        },
                        itemBuilder: (context, index) {
                          return Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 13,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceColor(context),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    services[index]['name']!,
                                    style: TextStyle(
                                      fontFamily: AppFonts.bodyFont,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 17),

                      // CUSTOMER REVIEWS
                      Text(
                        'Customer reviews',
                        style: TextStyle(
                          fontFamily: AppFonts.headingFont,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Reviews unavailable',
                        style: TextStyle(
                          fontFamily: AppFonts.bodyFont,
                          fontSize: 12,
                          color: secondaryTextColor,
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // SELECT SERVICE BUTTON
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: isAvailable
                        ? () {
                            Get.to(
                              () => BookingsScreen(
                                providerId: provider['_id'].toString(),
                                providerName: provider['name'].toString(),
                                serviceName: provider['service']['name']
                                    .toString(),
                              ),
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      foregroundColor: AppColors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),

                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            isAvailable
                                ? 'Select service'
                                : 'Provider unavailable',
                            style: const TextStyle(
                              fontFamily: AppFonts.headingFont,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                            ),
                          ),
                        ),

                        const Icon(
                          Icons.arrow_forward_rounded,
                          size: 21,
                          color: AppColors.mint,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
