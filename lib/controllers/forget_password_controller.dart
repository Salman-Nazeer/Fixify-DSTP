import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isCodeSent = false.obs;
  RxBool isResetting = false.obs;
  RxBool hidePassword = true.obs;

  RxString resetCode = ''.obs;
  RxString errorMessage = ''.obs;

  // Send reset code
  Future<void> sendCode(String email) async {
    if (isLoading.value) return;

    errorMessage.value = '';
    isCodeSent.value = false;

    if (!GetUtils.isEmail(email.trim())) {
      errorMessage.value = 'Please enter a valid email';
      return;
    }

    isLoading.value = true;

    try {
      var myBody = {'email': email.trim()};

      var response = await ApiController().post(
        url: ApiConstant.forgotPassword,
        body: myBody,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        resetCode.value = '0000';
        isCodeSent.value = true;
      } else {
        var data = jsonDecode(response.$2);

        errorMessage.value = data['message'] ?? 'Failed to send reset code';
      }
    } catch (e) {
      errorMessage.value = 'Something went wrong';
    } finally {
      isLoading.value = false;
    }
  }

  // Show or hide password
  void togglePassword() {
    hidePassword.value = !hidePassword.value;
  }

  // Reset password
  Future<bool> resetPassword({
    required String token,
    required String password,
    required String confirmPassword,
  }) async {
    if (isResetting.value) return false;

    errorMessage.value = '';

    if (token.trim().isEmpty || token.trim() == '0000') {
      errorMessage.value = 'Please enter the reset token received by email';
      return false;
    }

    if (password.length < 8) {
      errorMessage.value = 'Password must contain at least 8 characters';
      return false;
    }

    if (password != confirmPassword) {
      errorMessage.value = 'Passwords do not match';
      return false;
    }

    isResetting.value = true;

    try {
      var myBody = {'token': token.trim(), 'password': password};

      var response = await ApiController().post(
        url: ApiConstant.resetPassword,
        body: myBody,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        return true;
      } else {
        var data = jsonDecode(response.$2);

        errorMessage.value = data['message'] ?? 'Failed to reset password';

        return false;
      }
    } catch (e) {
      errorMessage.value = 'Something went wrong';
      return false;
    } finally {
      isResetting.value = false;
    }
  }
}
