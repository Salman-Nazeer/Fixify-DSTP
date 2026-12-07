import 'package:fixify/app/app_theme.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/controllers/auth_controller.dart';
import 'package:fixify/views/authentication/create_account.dart';
import 'package:fixify/views/coustomeWidgts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RoleDecide extends StatelessWidget {
  const RoleDecide({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    double width = MediaQuery.of(context).size.width;
    double scale = width / 390;

    // THEME COLORS
    final isDarkMode = AppTheme.isDark(context);
    final backgroundColor = AppTheme.backgroundColor(context);
    final surfaceColor = AppTheme.surfaceColor(context);
    final cardColor = AppTheme.cardColor(context);
    final textColor = AppTheme.primaryTextColor(context);
    final secondaryTextColor = AppTheme.secondaryTextColor(context);
    final borderColor = AppTheme.borderColor(context);

    final primaryColor = isDarkMode
        ? AppColors.primaryLight
        : AppColors.primaryDark;

    final selectedColor = isDarkMode
        ? AppColors.primaryDark.withAlpha(51)
        : AppColors.mint;

    final buttonTextColor = isDarkMode ? AppColors.secondary : AppColors.white;

    // FONT STYLES
    final titleStyle = TextStyle(
      fontFamily: AppFonts.headingFont,
      fontSize: AppFonts.titleMedium.fontSize,
      fontWeight: AppFonts.titleMedium.fontWeight,
      color: textColor,
    );

    final descriptionStyle = TextStyle(
      fontFamily: AppFonts.bodyFont,
      fontSize: AppFonts.bodySmall.fontSize,
      color: secondaryTextColor,
    );

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: customAppBar(context, title: 'Welcome back'),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20 * scale),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // WELCOME BANNER
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20 * scale),

                decoration: BoxDecoration(
                  color: AppColors.primaryDark,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.home_outlined,
                      size: 42 * scale,
                      color: AppColors.mint,
                    ),

                    SizedBox(height: 14 * scale),

                    Text(
                      'Good help.',
                      style: TextStyle(
                        fontFamily: AppFonts.headingFont,
                        fontSize: AppFonts.headlineMedium.fontSize,
                        fontWeight: AppFonts.headlineMedium.fontWeight,
                        color: AppColors.white,
                      ),
                    ),

                    Text(
                      'Right at your doorstep.',
                      style: TextStyle(
                        fontFamily: AppFonts.headingFont,
                        fontSize: AppFonts.headlineSmall.fontSize,
                        fontWeight: AppFonts.headlineSmall.fontWeight,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 28 * scale),

              // HEADING
              Text(
                'How will you use Kaamly?',
                style: TextStyle(
                  fontFamily: AppFonts.headingFont,
                  fontSize: AppFonts.titleLarge.fontSize,
                  fontWeight: AppFonts.titleLarge.fontWeight,
                  color: textColor,
                ),
              ),

              SizedBox(height: 6 * scale),

              Text(
                'One app. A better day for everyone.',
                style: TextStyle(
                  fontFamily: AppFonts.bodyFont,
                  fontSize: AppFonts.bodyMedium.fontSize,
                  color: secondaryTextColor,
                ),
              ),

              SizedBox(height: 20 * scale),

              // CUSTOMER ROLE
              Obx(
                () => GestureDetector(
                  onTap: () {
                    controller.selectRole('Customer');
                  },

                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16 * scale),

                    decoration: BoxDecoration(
                      color: controller.selectedRole.value == 'Customer'
                          ? selectedColor
                          : surfaceColor,

                      borderRadius: BorderRadius.circular(16),

                      border: Border.all(
                        color: controller.selectedRole.value == 'Customer'
                            ? primaryColor
                            : borderColor,
                      ),
                    ),

                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10 * scale),

                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Icon(
                            Icons.home_outlined,
                            size: 24 * scale,
                            color: primaryColor,
                          ),
                        ),

                        SizedBox(width: 14 * scale),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text('Customer', style: titleStyle),

                              SizedBox(height: 4 * scale),

                              Text(
                                'Find trusted help for your home.',
                                style: descriptionStyle,
                              ),
                            ],
                          ),
                        ),

                        Icon(
                          controller.selectedRole.value == 'Customer'
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: primaryColor,
                          size: 24 * scale,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 12 * scale),

              // SERVICE PROVIDER ROLE
              Obx(
                () => GestureDetector(
                  onTap: () {
                    controller.selectRole('Service Provider');
                  },

                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16 * scale),

                    decoration: BoxDecoration(
                      color: controller.selectedRole.value == 'Service Provider'
                          ? selectedColor
                          : surfaceColor,

                      borderRadius: BorderRadius.circular(16),

                      border: Border.all(
                        color:
                            controller.selectedRole.value == 'Service Provider'
                            ? primaryColor
                            : borderColor,
                      ),
                    ),

                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10 * scale),

                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Icon(
                            Icons.handyman_outlined,
                            size: 24 * scale,
                            color: primaryColor,
                          ),
                        ),

                        SizedBox(width: 14 * scale),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text('Service provider', style: titleStyle),

                              SizedBox(height: 4 * scale),

                              Text(
                                'Offer your services to nearby customers.',
                                style: descriptionStyle,
                              ),
                            ],
                          ),
                        ),

                        Icon(
                          controller.selectedRole.value == 'Service Provider'
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: primaryColor,
                          size: 24 * scale,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20 * scale),

              // CONTINUE BUTTON
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 52 * scale,

                  child: ElevatedButton(
                    onPressed: () {
                      Get.to(() => const CreateAccount());
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: buttonTextColor,
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Continue as ${controller.selectedRole.value}',
                            style: AppFonts.button,
                          ),
                        ),

                        const Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 18 * scale),

              // FOOTER
              Center(
                child: Text(
                  'Find trusted services for your home.',

                  style: TextStyle(
                    fontFamily: AppFonts.bodyFont,
                    fontSize: AppFonts.caption.fontSize,
                    color: secondaryTextColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
