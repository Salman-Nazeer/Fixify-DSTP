import 'package:fixify/app/app_theme.dart';
import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/controllers/auth_controller.dart';
import 'package:fixify/views/authentication/forgot_screen.dart';
import 'package:fixify/views/authentication/role_decide.dart';
import 'package:fixify/views/coustomeWidgts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  final AuthController authController = Get.find<AuthController>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double scale = width / 390;

    // THEME COLORS
    final isDarkMode = AppTheme.isDark(context);
    final backgroundColor = AppTheme.backgroundColor(context);
    final surfaceColor = AppTheme.surfaceColor(context);
    final textColor = AppTheme.primaryTextColor(context);
    final secondaryTextColor = AppTheme.secondaryTextColor(context);
    final hintColor = AppTheme.hintColor(context);
    final borderColor = AppTheme.borderColor(context);

    final primaryColor = isDarkMode
        ? AppColors.primaryLight
        : AppColors.primaryDark;

    final dividerColor = isDarkMode
        ? AppColors.darkDivider
        : AppColors.lightDivider;

    final buttonTextColor = isDarkMode ? AppColors.secondary : AppColors.white;

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: customAppBar(
        context,
        title: 'Welcome back',
        showBackButton: false,
      ),

      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20 * scale,
            12 * scale,
            20 * scale,
            24 * scale,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADING
              Text(
                'Your home.',
                style: TextStyle(
                  fontFamily: AppFonts.headingFont,
                  fontSize: AppFonts.displaySmall.fontSize,
                  fontWeight: AppFonts.displaySmall.fontWeight,
                  color: primaryColor,
                ),
              ),

              Text(
                'In good hands.',
                style: TextStyle(
                  fontFamily: AppFonts.headingFont,
                  fontSize: AppFonts.displaySmall.fontSize,
                  fontWeight: AppFonts.displaySmall.fontWeight,
                  color: primaryColor,
                ),
              ),

              SizedBox(height: 40 * scale),

              // EMAIL
              Text(
                'Email or phone number',
                style: TextStyle(
                  fontFamily: AppFonts.bodyFont,
                  fontSize: AppFonts.labelMedium.fontSize,
                  fontWeight: AppFonts.labelMedium.fontWeight,
                  color: textColor,
                ),
              ),

              SizedBox(height: 8 * scale),

              TextField(
                controller: _emailController,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
                cursorColor: primaryColor,

                style: TextStyle(
                  fontFamily: AppFonts.bodyFont,
                  fontSize: AppFonts.input.fontSize,
                  color: textColor,
                ),

                decoration: InputDecoration(
                  hintText: 'aarav.sharma@gmail.com',

                  hintStyle: TextStyle(
                    fontFamily: AppFonts.bodyFont,
                    fontSize: AppFonts.hint.fontSize,
                    color: hintColor,
                  ),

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
                    borderSide: BorderSide(color: primaryColor, width: 1.5),
                  ),
                ),
              ),

              SizedBox(height: 18 * scale),

              // PASSWORD
              Text(
                'Password',
                style: TextStyle(
                  fontFamily: AppFonts.bodyFont,
                  fontSize: AppFonts.labelMedium.fontSize,
                  fontWeight: AppFonts.labelMedium.fontWeight,
                  color: textColor,
                ),
              ),

              SizedBox(height: 8 * scale),

              Obx(
                () => TextField(
                  controller: _passwordController,
                  textInputAction: TextInputAction.send,
                  obscureText: authController.isObscured.value,
                  cursorColor: primaryColor,

                  style: TextStyle(
                    fontFamily: AppFonts.bodyFont,
                    fontSize: AppFonts.input.fontSize,
                    color: textColor,
                  ),

                  decoration: InputDecoration(
                    hintText: 'Enter password',

                    hintStyle: TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: AppFonts.hint.fontSize,
                      color: hintColor,
                    ),

                    filled: true,
                    fillColor: surfaceColor,

                    prefixIcon: Icon(
                      Icons.lock_outline_rounded,
                      color: secondaryTextColor,
                    ),

                    suffixIcon: IconButton(
                      onPressed: authController.changeObscured,
                      icon: Icon(
                        authController.isObscured.value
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
                      borderSide: BorderSide(color: primaryColor, width: 1.5),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10 * scale),

              // FORGOT PASSWORD
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Get.to(() => const ForgotScreen());
                    },

                    child: Text(
                      'Forgot password?',
                      style: TextStyle(
                        fontFamily: AppFonts.bodyFont,
                        fontSize: AppFonts.labelMedium.fontSize,
                        fontWeight: AppFonts.labelMedium.fontWeight,
                        color: primaryColor,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12 * scale),

              // SIGN IN BUTTON
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 52 * scale,

                  child: ElevatedButton(
                    onPressed: authController.isLoading.value
                        ? null
                        : () {
                            authController.logIn(
                              emailAddress: _emailController.text.trim(),
                              password: _passwordController.text.trim(),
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

                    child: Row(
                      children: [
                        Text(
                          authController.isLoading.value
                              ? 'Signing in...'
                              : 'Sign in',
                          style: AppFonts.button,
                        ),

                        const Spacer(),

                        const Icon(Icons.arrow_forward_rounded),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24 * scale),

              // DIVIDER
              Row(
                children: [
                  Expanded(child: Container(height: 1, color: dividerColor)),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12 * scale),

                    child: Text(
                      'or continue with',
                      style: TextStyle(
                        fontFamily: AppFonts.bodyFont,
                        fontSize: AppFonts.caption.fontSize,
                        color: secondaryTextColor,
                      ),
                    ),
                  ),

                  Expanded(child: Container(height: 1, color: dividerColor)),
                ],
              ),

              SizedBox(height: 20 * scale),

              // GOOGLE SIGN IN
              SizedBox(
                width: double.infinity,
                height: 52 * scale,

                child: ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: surfaceColor,
                    foregroundColor: primaryColor,
                    elevation: 0,

                    side: BorderSide(color: borderColor),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.g_mobiledata_rounded, size: 28 * scale),

                      SizedBox(width: 8 * scale),

                      const Text('Google sign in', style: AppFonts.button),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20 * scale),

              // CREATE ACCOUNT
              Center(
                child: TextButton(
                  onPressed: () {
                    Get.to(() => const RoleDecide());
                  },

                  child: Text.rich(
                    TextSpan(
                      text: 'New here?  ',

                      style: TextStyle(
                        fontFamily: AppFonts.bodyFont,
                        fontSize: AppFonts.bodySmall.fontSize,
                        color: secondaryTextColor,
                      ),

                      children: [
                        TextSpan(
                          text: 'Create an account',

                          style: TextStyle(
                            fontFamily: AppFonts.bodyFont,
                            fontSize: AppFonts.labelMedium.fontSize,
                            fontWeight: AppFonts.labelMedium.fontWeight,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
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
