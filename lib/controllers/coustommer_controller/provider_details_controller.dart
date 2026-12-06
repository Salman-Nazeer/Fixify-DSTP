import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:get/get.dart';

class ProviderDetailsController extends GetxController {
  RxMap<String, dynamic> providerDetails =
      <String, dynamic>{}.obs;

  RxBool isLoading = false.obs;

  Future<void> getProviderDetails(String id) async {
    isLoading.value = true;
    providerDetails.clear();

    try {
      var response = await ApiController().get(
        url: ApiConstant.provider(id),
      );

      print("Response: ${response.$2}");

      if (response.$1 == 200) {
        providerDetails.value = jsonDecode(response.$2);
      } else {
        Get.snackbar("Error", "Failed to load provider details");
      }
    } catch (e) {
      print(e);
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }
}