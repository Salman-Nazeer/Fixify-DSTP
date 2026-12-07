import 'package:fixify/app/app_theme.dart';
import 'package:fixify/controllers/coustommer_controller/review_controller.dart';
import 'package:fixify/views/coustomeWidgts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:get/get.dart';

final ReviewController controller = Get.put(ReviewController());

class RateYourServiceScreen extends StatefulWidget {
  final String bookingId;
  final String serviceName;
  final String providerName;

  const RateYourServiceScreen({
    super.key,
    required this.bookingId,
    required this.serviceName,
    required this.providerName,
  });

  @override
  State<RateYourServiceScreen> createState() => _RateYourServiceScreenState();
}

class _RateYourServiceScreenState extends State<RateYourServiceScreen> {
  final TextEditingController reviewController = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller.resetReview();
  }

  @override
  void dispose() {
    reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double width = size.width;

    final bool isSmall = width < 360;

    final double horizontalPadding = (width * 0.055)
        .clamp(16.0, 28.0)
        .toDouble();
    final Color textColor = AppTheme.primaryTextColor(context);
    final Color secondaryTextColor = AppTheme.secondaryTextColor(context);
    final Color surfaceColor = AppTheme.surfaceColor(context);
    final Color borderColor = AppTheme.borderColor(context);
    final Color accentColor = AppTheme.isDark(context)
        ? AppColors.primaryLight
        : AppColors.primaryDark;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor(context),
      resizeToAvoidBottomInset: true,

      // ---------------- APP BAR ----------------
      appBar: customAppBar(context, title: 'Rate your service'),

      // ---------------- BODY ----------------
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Center(
          child: SizedBox(
            width: width < 540 ? width : 540,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                14,
                horizontalPadding,
                25,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // -------- SERVICE COMPLETED BADGE --------
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.mint,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_rounded,
                          color: AppColors.primaryDark,
                          size: 13,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'SERVICE COMPLETED',
                          style: TextStyle(
                            fontFamily: AppFonts.bodyFont,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // -------- MAIN HEADING --------
                  Text(
                    'How did we do?',
                    style: TextStyle(
                      fontFamily: AppFonts.headingFont,
                      fontSize: isSmall ? 25 : 28,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),

                  const SizedBox(height: 9),

                  Text(
                    '${widget.serviceName} · ${widget.providerName}',
                    style: TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: isSmall ? 12 : 14,
                      color: secondaryTextColor,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // ---------------- STAR RATING ----------------
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        for (var index = 0; index < 5; index++)
                          InkWell(
                            onTap: () {
                              controller.changeRating(index + 1);
                            },
                            customBorder: const CircleBorder(),
                            child: SizedBox(
                              width: 42,
                              height: 42,
                              child: Center(
                                child: Icon(
                                  index < controller.selectedRating.value
                                      ? Icons.star_rounded
                                      : Icons.star_outline_rounded,
                                  size: isSmall ? 31 : 35,
                                  color: accentColor,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 31),

                  // ---------------- FEEDBACK TAGS ----------------
                  Text(
                    'What went well?',
                    style: TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: isSmall ? 12 : 14,
                      fontWeight: FontWeight.w500,
                      color: secondaryTextColor,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Obx(
                    () => Row(
                      children: [
                        // -------- ON TIME --------
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              controller.selectTag('On time');
                            },
                            child: Container(
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color:
                                    controller.selectedTags.contains('On time')
                                    ? AppColors.mint
                                    : surfaceColor,
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(color: borderColor),
                              ),
                              child: Text(
                                'On time',
                                style: TextStyle(
                                  fontFamily: AppFonts.bodyFont,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      controller.selectedTags.contains(
                                        'On time',
                                      )
                                      ? AppColors.primaryDark
                                      : textColor,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        // -------- PROFESSIONAL --------
                        Expanded(
                          flex: 2,
                          child: GestureDetector(
                            onTap: () {
                              controller.selectTag('Professional');
                            },
                            child: Container(
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color:
                                    controller.selectedTags.contains(
                                      'Professional',
                                    )
                                    ? AppColors.mint
                                    : surfaceColor,
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(color: borderColor),
                              ),
                              child: Text(
                                'Professional',
                                style: TextStyle(
                                  fontFamily: AppFonts.bodyFont,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      controller.selectedTags.contains(
                                        'Professional',
                                      )
                                      ? AppColors.primaryDark
                                      : textColor,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        // -------- TIDY WORK --------
                        Expanded(
                          flex: 2,
                          child: GestureDetector(
                            onTap: () {
                              controller.selectTag('Tidy work');
                            },
                            child: Container(
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color:
                                    controller.selectedTags.contains(
                                      'Tidy work',
                                    )
                                    ? AppColors.mint
                                    : surfaceColor,
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(color: borderColor),
                              ),
                              child: Text(
                                'Tidy work',
                                style: TextStyle(
                                  fontFamily: AppFonts.bodyFont,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      controller.selectedTags.contains(
                                        'Tidy work',
                                      )
                                      ? AppColors.primaryDark
                                      : textColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),

                  // ---------------- REVIEW FIELD ----------------
                  Text(
                    'Write a review',
                    style: TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: isSmall ? 12 : 14,
                      fontWeight: FontWeight.w500,
                      color: secondaryTextColor,
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    controller: reviewController,
                    textAlignVertical: TextAlignVertical.center,
                    maxLines: 3,
                    minLines: 3,
                    maxLength: 500,
                    onChanged: (value) {},
                    style: TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: isSmall ? 13 : 14,
                      height: 1.4,
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: borderColor, width: 1),
                      ),
                      contentPadding: EdgeInsets.fromLTRB(15, 16, 15, 4),
                      hintText: 'Share your experience...',
                      hintStyle: TextStyle(
                        fontFamily: AppFonts.bodyFont,
                        fontSize: isSmall ? 13 : 14,
                        height: 1.4,
                        color: AppTheme.hintColor(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // ---------------- BOTTOM AREA ----------------
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // -------- SUBMIT BUTTON --------
          Container(
            color: AppTheme.backgroundColor(context),
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              8,
              horizontalPadding,
              17,
            ),
            child: Center(
              child: SizedBox(
                width: width - 2 * horizontalPadding < 540
                    ? width - 2 * horizontalPadding
                    : 540,
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: Obx(
                    () => ElevatedButton(
                      onPressed:
                          controller.isLoading.value ||
                              controller.isSubmitted.value
                          ? null
                          : () async {
                              bool isSuccess = await controller.submitReview(
                                bookingId: widget.bookingId,
                                comment: reviewController.text,
                              );

                              if (isSuccess && mounted) {
                                Get.back(result: true);
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryDark,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: controller.isLoading.value
                          ? const Center(
                              child: SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: AppColors.white,
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Submit review & feedback',
                                  style: TextStyle(
                                    fontFamily: AppFonts.headingFont,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 21,
                                  color: AppColors.mint,
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
