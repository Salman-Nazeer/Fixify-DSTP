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

    print('Email: $emailAddress, Password: $password');

    var myBody = {'email': emailAddress, 'password': password};

    var response = await ApiController().post(
      url: ApiConstant.login,
      body: myBody,
    );

    if (response.$1 == 201 || response.$1 == 200) {
      logInResponse = jsonDecode(response.$2);
      print('logInResponse: $logInResponse');
      print('logInResponseTOKEN21: ${logInResponse['token']}');
      String token = logInResponse['token'];
      print('token: $token');
      ApiController().saveToken(token: token);
      // Get.snackbar("Welcome To", "${logInResponse["user"]["name"]}");
      Get.offAll(() => Navbar());
      isLoading.value = false;
    } else {
      var loginRespose = jsonDecode(response.$2);
      Get.snackbar("Error", "${loginRespose['message'] ?? 'Login failed'}");
      isLoading.value = false;
    }
  }

  // // Sign Up Screen
  void signUp() {
    if (selectedRole.value == 'Customer') {
      Get.offAll(() => const LogIn());
    } else if (selectedRole.value == 'Service Provider') {
      Get.to(() => const BecomeProviderScreen());
    }
    // Future<void> signUp({
    //   required String name,
    //   required String email,
    //   required String password,
    // }) async {
    //   isLoading.value = true;
    //   var myBody = {'name': name, 'email': email, 'password': password};

    //   var response = await ApiController().post(
    //     url: ApiConstant.registerApi,
    //     body: myBody,
    //   );

    //   await Future.delayed(Duration(seconds: 2));
    //   isLoading.value = false;

    //   if (response.$1 == 201 || response.$1 == 200) {
    //     Get.snackbar("Welcome", "Your Account Is Registered");
    //     Get.to(() => LogInPage());
    // } else {
    //   var loginRespose = jsonDecode(response.$2);
    //   Get.snackbar("Error", '${loginRespose['message'] ?? 'Login failed'}');

    //   }
    // }
  }

  // Splash Screen
  Future<void> screenLoader() async {
    await Future.delayed(Duration(seconds: 1));
    Get.offAll(() => LogIn());

    // var response = await ApiController().get(
    //   url: ApiConstant.rememberMeApi,
    //   isToken: true,
    // );
    // if (response.$1 == 201 || response.$1 == 200) {
    //   Get.offAll(() => Navbar());
    // } else {
    //   Get.offAll(() => LogInPage());
    // }
  }
}
