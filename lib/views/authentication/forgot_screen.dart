import 'package:fixify/constant/colors.dart';
import 'package:fixify/constant/fontsapp.dart';
import 'package:fixify/controllers/forget_password_controller.dart';
import 'package:fixify/views/coustomeWidgts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  final ForgotPasswordController controller = Get.put(
    ForgotPasswordController(),
  );

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _tokenController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _tokenController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    double scale = width / 390;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,

      appBar: customAppBar(context, title: 'Forgot password'),

      body: SafeArea(
        top: false,

        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20 * scale, 12, 20 * scale, 24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // LOCK ICON
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.mint,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  size: 30,
                  color: AppColors.primaryDark,
                ),
              ),

              const SizedBox(height: 28),

              // HEADING
              const Text(
                'Let’s get you back in.',
                style: TextStyle(
                  fontFamily: AppFonts.headingFont,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Enter your registered email address to reset your password.',
                style: TextStyle(
                  fontFamily: AppFonts.bodyFont,
                  fontSize: 14,
                  color: AppColors.lightTextSecondary,
                ),
              ),

              const SizedBox(height: 28),

              // EMAIL LABEL
              const Text(
                'Email address',
                style: TextStyle(
                  fontFamily: AppFonts.bodyFont,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.lightTextPrimary,
                ),
              ),

              const SizedBox(height: 8),

              // EMAIL FIELD
              Obx(
                () => TextField(
                  textInputAction: TextInputAction.done,
                  controller: _emailController,

                  readOnly:
                      controller.isCodeSent.value || controller.isLoading.value,

                  keyboardType: TextInputType.emailAddress,
                  style: AppFonts.input,

                  decoration: InputDecoration(
                    hintText: 'Enter your email',

                    hintStyle: const TextStyle(
                      fontFamily: AppFonts.bodyFont,
                      fontSize: 13,
                      color: AppColors.lightTextHint,
                    ),

                    filled: true,
                    fillColor: AppColors.lightSurface,

                    prefixIcon: const Icon(
                      Icons.mail_outline_rounded,
                      color: AppColors.lightTextSecondary,
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: AppColors.lightBorder,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // SEND CODE BUTTON
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 52,

                  child: ElevatedButton(
                    onPressed:
                        controller.isLoading.value ||
                            controller.isResetting.value
                        ? null
                        : () {
                            _tokenController.clear();

                            controller.sendCode(_emailController.text);
                          },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      foregroundColor: AppColors.white,
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    child: controller.isLoading.value
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              color: AppColors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Row(
                            children: [
                              Text(
                                controller.isCodeSent.value
                                    ? 'Resend reset code'
                                    : 'Send reset code',

                                style: AppFonts.button.copyWith(
                                  color: AppColors.white,
                                ),
                              ),

                              const Spacer(),

                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: AppColors.mint,
                              ),
                            ],
                          ),
                  ),
                ),
              ),

              // SHOW RESET FORM AFTER API SUCCESS
              Obx(() {
                if (!controller.isCodeSent.value) {
                  return const SizedBox.shrink();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // RESET CODE DISPLAY
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: AppColors.mint,
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: Column(
                        children: [
                          const Text(
                            'Demo verification code',
                            style: TextStyle(
                              fontFamily: AppFonts.bodyFont,
                              fontSize: 13,
                              color: AppColors.primaryDark,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            controller.resetCode.value,
                            style: const TextStyle(
                              fontFamily: AppFonts.headingFont,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 12,
                              color: AppColors.primaryDark,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Check your email for the actual reset token.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // RESET TOKEN
                    const Text(
                      'Email reset token',
                      style: TextStyle(
                        fontFamily: AppFonts.bodyFont,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.lightTextPrimary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller: _tokenController,
                      textInputAction: TextInputAction.next,

                      decoration: InputDecoration(
                        hintText: 'Paste token from email',
                        filled: true,
                        fillColor: AppColors.lightSurface,

                        prefixIcon: const Icon(Icons.pin_outlined),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // NEW PASSWORD
                    const Text(
                      'New password',
                      style: TextStyle(
                        fontFamily: AppFonts.bodyFont,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.lightTextPrimary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      textInputAction: TextInputAction.done,
                      controller: _passwordController,
                      obscureText: controller.hidePassword.value,
                      style: AppFonts.input,

                      decoration: InputDecoration(
                        hintText: 'Enter new password',
                        filled: true,
                        fillColor: AppColors.lightSurface,

                        prefixIcon: const Icon(
                          Icons.lock_outline_rounded,
                          color: AppColors.lightTextSecondary,
                        ),

                        suffixIcon: IconButton(
                          onPressed: () {
                            controller.togglePassword();
                          },

                          icon: Icon(
                            controller.hidePassword.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,

                            color: AppColors.primaryDark,
                          ),
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppColors.lightBorder,
                          ),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // CONFIRM PASSWORD
                    const Text(
                      'Confirm password',
                      style: TextStyle(
                        fontFamily: AppFonts.bodyFont,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.lightTextPrimary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      textInputAction: TextInputAction.done,
                      controller: _confirmPasswordController,
                      obscureText: controller.hidePassword.value,
                      style: AppFonts.input,

                      decoration: InputDecoration(
                        hintText: 'Confirm new password',
                        filled: true,
                        fillColor: AppColors.lightSurface,

                        prefixIcon: const Icon(
                          Icons.lock_outline_rounded,
                          color: AppColors.lightTextSecondary,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppColors.lightBorder,
                          ),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // RESET PASSWORD BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,

                      child: ElevatedButton(
                        onPressed:
                            controller.isResetting.value ||
                                controller.isLoading.value
                            ? null
                            : () async {
                                bool success = await controller.resetPassword(
                                  token: _tokenController.text,
                                  password: _passwordController.text,
                                  confirmPassword:
                                      _confirmPasswordController.text,
                                );

                                if (success && mounted) {
                                  Get.back();

                                  Get.snackbar(
                                    'Password updated',
                                    'Login with your new password',
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: AppColors.primaryDark,
                                    colorText: AppColors.white,
                                  );
                                }
                              },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryDark,
                          foregroundColor: AppColors.white,
                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        child: controller.isResetting.value
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: AppColors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                'Reset password',
                                style: AppFonts.button.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                      ),
                    ),
                  ],
                );
              }),

              // INLINE ERROR MESSAGE
              Obx(
                () => controller.errorMessage.value.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Text(
                          controller.errorMessage.value,
                          style: const TextStyle(
                            fontFamily: AppFonts.bodyFont,
                            fontSize: 12,
                            color: AppColors.error,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
