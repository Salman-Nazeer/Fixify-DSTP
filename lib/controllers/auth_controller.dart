import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:fixify/views/authentication/log_in.dart';
import 'package:fixify/views/nav_bar.dart';
import 'package:fixify/views/provider/become_provider_screen.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final RxString selectedRole = 'Customer'.obs;
  final RxBool isObscured = true.obs;

  void selectRole(String role) {
    selectedRole.value = role;
  }

  void changeObscured() {
    isObscured.value = !isObscured.value;
  }

  @override
  void onReady() {
    screenLoader();
    // TODO: implement onReady
    super.onReady();
  }

  //  ************************** Log In Screen
  Map<String, dynamic> logInResponse = {};
  RxBool isLoading = false.obs;

  Future<void> logIn({
    required String emailAddress,
    required String password,
  }) async {
    isLoading.value = true;
    update();

    var myBody = {'email': emailAddress, 'password': password};

    try {
      var response = await ApiController().post(
        url: ApiConstant.login,
        body: myBody,
      );

      if (response.$1 == 201 || response.$1 == 200) {
        logInResponse = jsonDecode(response.$2);

        String token = logInResponse['token'];
        String role = logInResponse['user']['role'];

        // Set role according to database
        if (role == 'customer') {
          selectRole('Customer');
        } else if (role == 'provider') {
          selectRole('Service Provider');
        } else {
          Get.snackbar("Error", "Unsupported user role");
          return;
        }

        // Save token
        await ApiController().saveToken(token: token);

        // Navigate to Navbar
        Get.offAll(() => const Navbar());
      } else {
        var loginResponse = jsonDecode(response.$2);

        Get.snackbar("Error", "${loginResponse['message'] ?? 'Login failed'}");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  //**************************** */ Sign Up Screen
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String phoneno,
    required String role,
  }) async {
    if (isLoading.value) return;

    if (name.trim().isEmpty ||
        email.trim().isEmpty ||
        password.isEmpty ||
        phoneno.trim().isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    if (password.length < 8) {
      Get.snackbar("Error", "Password must be at least 8 characters");
      return;
    }

    isLoading.value = true;

    try {
      var myBody = {
        'name': name.trim(),
        'email': email.trim(),
        'password': password,
        'phone': phoneno.trim(),
        'role': role.toLowerCase(),
      };

      var response = await ApiController().post(
        url: ApiConstant.register,
        body: myBody,
      );

      if (response.$1 == 201 || response.$1 == 200) {
        logInResponse = jsonDecode(response.$2);

        String token = logInResponse['token'];
        String userRole = logInResponse['user']['role'];

        // Check role
        if (userRole == 'customer') {
          selectRole('Customer');
        } else if (userRole == 'provider') {
          selectRole('Service Provider');
        } else {
          Get.snackbar("Error", "Unsupported user role");
          return;
        }

        // Save tokens
        await ApiController().saveToken(token: token);

        await ApiController().saveRefreshToken(
          token: logInResponse['refreshToken'],
        );

        Get.snackbar("Welcome", "Your Account Is Registered");

        // Navigate according to role
        if (userRole == 'customer') {
          Get.offAll(() => const Navbar());
        } else if (userRole == 'provider') {
          Get.offAll(() => const BecomeProviderScreen());
        }
      } else {
        var signUpResponse = jsonDecode(response.$2);

        Get.snackbar(
          "Error",
          "${signUpResponse['message'] ?? 'Registration failed'}",
        );
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  //**************************** */ Logout Screen
  Future<void> logOut() async {
    isLoading.value = true;

    try {
      String refreshToken = await ApiController().reteriveToken();

      if (refreshToken.isEmpty) {
        Get.snackbar("Error", "Refresh token not found");
        return;
      }

      var myBody = {'refreshToken': refreshToken};

      var response = await ApiController().post(
        url: ApiConstant.logout,
        body: myBody,
      );

      if (response.$1 == 200) {
        await ApiController().removeToken();

        logInResponse.clear();

        Get.offAll(() => const LogIn());

        Get.snackbar("Success", "Logged out successfully");
      } else {
        Get.snackbar("Error", "Logout failed: ${response.$1}");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }

  //***************************** */ Splash Screen
  Future<void> screenLoader() async {
    try {
      var response = await ApiController().get(
        url: ApiConstant.authme,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        // Store user data again
        logInResponse = jsonDecode(response.$2);

        // Get user role
        String role = logInResponse['user']['role'];

        // Restore user role
        if (role == 'customer') {
          selectRole('Customer');
        } else if (role == 'provider') {
          selectRole('Service Provider');
        } else {
          Get.offAll(() => const LogIn());
          return;
        }

        update();

        await Future.delayed(const Duration(seconds: 2));

        Get.offAll(() => const Navbar());
      } else {
        Get.offAll(() => const LogIn());
      }
    } catch (e) {
      Get.offAll(() => const LogIn());
    }
  }
}
