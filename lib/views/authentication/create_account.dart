import 'package:fixify/app/app_theme.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/controllers/auth_controller.dart';
import 'package:fixify/controllers/theme_controller.dart';
import 'package:fixify/views/coustomeWidgts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final AuthController controller = Get.find<AuthController>();
  final ThemeController themeController = Get.find<ThemeController>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double scale = width / 390;

    return Obx(() {
      final isDarkMode = themeController.isDarkMode.value;

      return Theme(
        data: isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme,

        child: Builder(
          builder: (context) {
            // THEME COLORS
            final backgroundColor = AppTheme.backgroundColor(context);
            final surfaceColor = AppTheme.surfaceColor(context);
            final textColor = AppTheme.primaryTextColor(context);
            final secondaryTextColor = AppTheme.secondaryTextColor(context);
            final hintColor = AppTheme.hintColor(context);
            final borderColor = AppTheme.borderColor(context);

            final primaryColor = isDarkMode
                ? AppColors.primaryLight
                : AppColors.primaryDark;

            final buttonTextColor = isDarkMode
                ? AppColors.secondary
                : AppColors.white;

            // FONT STYLES
            final labelStyle = TextStyle(
              fontFamily: AppFonts.bodyFont,
              fontSize: AppFonts.labelMedium.fontSize,
              fontWeight: AppFonts.labelMedium.fontWeight,
              color: textColor,
            );

            final inputStyle = TextStyle(
              fontFamily: AppFonts.bodyFont,
              fontSize: AppFonts.input.fontSize,
              color: textColor,
            );

            final hintStyle = TextStyle(
              fontFamily: AppFonts.bodyFont,
              fontSize: AppFonts.hint.fontSize,
              color: hintColor,
            );

            final captionStyle = TextStyle(
              fontFamily: AppFonts.bodyFont,
              fontSize: AppFonts.caption.fontSize,
              color: secondaryTextColor,
            );

            return Scaffold(
              backgroundColor: backgroundColor,

              appBar: customAppBar(context, title: 'Create account'),

              body: SafeArea(
                top: false,
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20 * scale,
                    vertical: 12 * scale,
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // SELECTED ROLE
                      Obx(
                        () => Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12 * scale,
                            vertical: 8 * scale,
                          ),

                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? AppColors.darkCard
                                : AppColors.mint,
                            borderRadius: BorderRadius.circular(8),
                          ),

                          child: Text(
                            controller.selectedRole.value.toUpperCase(),

                            style: TextStyle(
                              fontFamily: AppFonts.bodyFont,
                              fontSize: AppFonts.labelMedium.fontSize,
                              fontWeight: AppFonts.labelMedium.fontWeight,
                              color: primaryColor,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20 * scale),

                      // HEADING
                      Text(
                        'A little about you',

                        style: TextStyle(
                          fontFamily: AppFonts.headingFont,
                          fontSize: AppFonts.headlineLarge.fontSize,
                          fontWeight: AppFonts.headlineLarge.fontWeight,
                          color: primaryColor,
                        ),
                      ),

                      SizedBox(height: 6 * scale),

                      Text(
                        'Trusted local services start here.',

                        style: TextStyle(
                          fontFamily: AppFonts.bodyFont,
                          fontSize: AppFonts.bodyMedium.fontSize,
                          color: secondaryTextColor,
                        ),
                      ),

                      SizedBox(height: 24 * scale),

                      // FULL NAME
                      Text('Full name', style: labelStyle),

                      SizedBox(height: 8 * scale),

                      TextField(
                        controller: _nameController,
                        textInputAction: TextInputAction.next,
                        cursorColor: primaryColor,
                        style: inputStyle,

                        decoration: InputDecoration(
                          hintText: 'Aarav Sharma',
                          hintStyle: hintStyle,

                          filled: true,
                          fillColor: surfaceColor,

                          prefixIcon: Icon(
                            Icons.person_outline_rounded,
                            color: secondaryTextColor,
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: borderColor),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: primaryColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 16 * scale),

                      // EMAIL ADDRESS
                      Text('Email address', style: labelStyle),

                      SizedBox(height: 8 * scale),

                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        cursorColor: primaryColor,
                        style: inputStyle,

                        decoration: InputDecoration(
                          hintText: 'aarav.sharma@gmail.com',
                          hintStyle: hintStyle,

                          filled: true,
                          fillColor: surfaceColor,

                          prefixIcon: Icon(
                            Icons.mail_outline_rounded,
                            color: secondaryTextColor,
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: borderColor),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: primaryColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 16 * scale),

                      // PHONE NUMBER
                      Text('Phone number', style: labelStyle),

                      SizedBox(height: 8 * scale),

                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.next,
                        cursorColor: primaryColor,
                        style: inputStyle,

                        decoration: InputDecoration(
                          hintText: '+92 331 5839202',
                          hintStyle: hintStyle,

                          filled: true,
                          fillColor: surfaceColor,

                          prefixIcon: Icon(
                            Icons.phone_outlined,
                            color: secondaryTextColor,
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: borderColor),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: primaryColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 16 * scale),

                      // PASSWORD
                      Text('Password', style: labelStyle),

                      SizedBox(height: 8 * scale),

                      Obx(
                        () => TextField(
                          controller: _passwordController,
                          textInputAction: TextInputAction.send,
                          obscureText: controller.isObscured.value,
                          cursorColor: primaryColor,
                          style: inputStyle,

                          decoration: InputDecoration(
                            hintText: 'Enter password',
                            hintStyle: hintStyle,

                            filled: true,
                            fillColor: surfaceColor,

                            prefixIcon: Icon(
                              Icons.lock_outline_rounded,
                              color: secondaryTextColor,
                            ),

                            suffixIcon: IconButton(
                              onPressed: () {
                                controller.changeObscured();
                              },

                              icon: Icon(
                                controller.isObscured.value
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: secondaryTextColor,
                              ),
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: borderColor),
                            ),

                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: primaryColor,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 18 * scale),

                      // TERMS AND PRIVACY POLICY
                      Text(
                        'By signing up, you agree to our Terms & Privacy Policy.',
                        style: captionStyle,
                      ),

                      SizedBox(height: 18 * scale),

                      // CREATE ACCOUNT BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 52 * scale,

                        child: ElevatedButton(
                          onPressed: () {
                            controller.signUp(
                              email: _emailController.text,
                              name: _nameController.text,
                              password: _passwordController.text,
                              phoneno: _phoneController.text,
                              role: controller.selectedRole.value,
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: buttonTextColor,
                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),

                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Create account', style: AppFonts.button),

                              Icon(Icons.arrow_forward_rounded),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 24 * scale),

                      // FOOTER
                      Center(
                        child: Text(
                          'Your account information is private.',
                          style: captionStyle,
                        ),
                      ),

                      SizedBox(height: 12 * scale),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
