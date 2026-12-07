import 'package:fixify/app/app_theme.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/views/coustomeWidgts/app_bar.dart';
import 'package:fixify/views/provider/provider_reviews_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final ProviderReviewsController controller = Get.put(
  ProviderReviewsController(),
);

class ProviderReviewsScreen extends StatefulWidget {
  final String providerId;

  const ProviderReviewsScreen({super.key, required this.providerId});

  @override
  State<ProviderReviewsScreen> createState() => _ProviderReviewsScreenState();
}

class _ProviderReviewsScreenState extends State<ProviderReviewsScreen> {
  @override
  void initState() {
    super.initState();

    controller.getReviews(widget.providerId);
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    double scale = width / 390;

    final background = AppTheme.backgroundColor(context);
    final surface = AppTheme.surfaceColor(context);
    final textPrimary = AppTheme.primaryTextColor(context);
    final textSecondary = AppTheme.secondaryTextColor(context);
    final borderColor = AppTheme.borderColor(context);

    final isDark = AppTheme.isDark(context);

    final softColor = isDark ? AppColors.darkCard : AppColors.mint;

    final actionColor = isDark ? AppColors.primaryLight : AppColors.primaryDark;

    return Scaffold(
      backgroundColor: background,

      appBar: customAppBar(context, title: 'Customer reviews'),

      body: Obx(() {
        // LOADING
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryDark),
          );
        }

        // ERROR MESSAGE
        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  controller.errorMessage.value,
                  style: AppFonts.bodyMedium.copyWith(color: textPrimary),
                ),

                const SizedBox(height: 10),

                TextButton(
                  onPressed: () {
                    controller.getReviews(widget.providerId);
                  },
                  child: const Text('Try again'),
                ),
              ],
            ),
          );
        }

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20 * scale),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // RATING SUMMARY CARD
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20 * scale),
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark,
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'OVERALL CUSTOMER RATING',
                        style: TextStyle(
                          fontFamily: AppFonts.bodyFont,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.mint,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        controller.averageRating.value,
                        style: TextStyle(
                          fontFamily: AppFonts.headingFont,
                          fontSize: 42 * scale,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),

                      const SizedBox(height: 6),

                      // OVERALL STARS
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          return Icon(
                            index <
                                    double.parse(controller.averageRating.value)
                                        .round()
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: AppColors.warning,
                            size: 25 * scale,
                          );
                        }),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        'Based on ${controller.totalReviews.value} reviews',
                        style: const TextStyle(
                          fontFamily: AppFonts.bodyFont,
                          fontSize: 12,
                          color: AppColors.mint,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // REVIEWS HEADING
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Customer feedback',
                        style: TextStyle(
                          fontFamily: AppFonts.headingFont,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: textPrimary,
                        ),
                      ),
                    ),

                    Text(
                      '${controller.totalReviews.value} reviews',
                      style: AppFonts.bodySmall.copyWith(color: textSecondary),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // REVIEWS LIST
                Expanded(
                  child: controller.reviews.isEmpty
                      // EMPTY STATE
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 35,
                                backgroundColor: softColor,
                                child: Icon(
                                  Icons.star_outline_rounded,
                                  size: 35,
                                  color: actionColor,
                                ),
                              ),

                              const SizedBox(height: 16),

                              Text(
                                'No reviews yet',
                                style: AppFonts.titleMedium.copyWith(
                                  color: textPrimary,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                'Customer reviews will appear here.',
                                textAlign: TextAlign.center,
                                style: AppFonts.bodySmall.copyWith(
                                  color: textSecondary,
                                ),
                              ),
                            ],
                          ),
                        )
                      // CUSTOMER REVIEW CARDS
                      : ListView.separated(
                          itemCount: controller.reviews.length,

                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 12);
                          },

                          itemBuilder: (context, index) {
                            var review = controller.reviews[index];

                            String customerName =
                                review['customer']?['name']?.toString() ??
                                'Customer';

                            int rating = review['rating'] ?? 0;

                            return Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(15 * scale),

                              decoration: BoxDecoration(
                                color: surface,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: borderColor),
                              ),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // CUSTOMER DETAILS
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 22 * scale,
                                        backgroundColor: softColor,
                                        child: Icon(
                                          Icons.person_outline,
                                          color: actionColor,
                                          size: 23,
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              customerName,
                                              style: TextStyle(
                                                fontFamily:
                                                    AppFonts.headingFont,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                color: textPrimary,
                                              ),
                                            ),

                                            const SizedBox(height: 5),

                                            Text(
                                              controller.formatDate(
                                                review['createdAt'].toString(),
                                              ),
                                              style: AppFonts.bodySmall
                                                  .copyWith(
                                                    color: textSecondary,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // RATING BADGE
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 9,
                                          vertical: 6,
                                        ),

                                        decoration: BoxDecoration(
                                          color: softColor,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),

                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.star_rounded,
                                              color: AppColors.warning,
                                              size: 16,
                                            ),

                                            const SizedBox(width: 4),

                                            Text(
                                              '$rating.0',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                color: actionColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 14),

                                  // CUSTOMER STARS
                                  Row(
                                    children: List.generate(5, (starIndex) {
                                      return Icon(
                                        starIndex < rating
                                            ? Icons.star_rounded
                                            : Icons.star_outline_rounded,
                                        color: AppColors.warning,
                                        size: 19,
                                      );
                                    }),
                                  ),

                                  const SizedBox(height: 10),

                                  // REVIEW COMMENT
                                  Text(
                                    review['comment']?.toString() ?? '',
                                    style: TextStyle(
                                      fontFamily: AppFonts.bodyFont,
                                      fontSize: 13,
                                      height: 1.5,
                                      color: textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
