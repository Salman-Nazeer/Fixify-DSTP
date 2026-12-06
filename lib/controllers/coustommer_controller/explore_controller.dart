import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:get/get.dart';



class ExploreController extends GetxController {
  RxList<Map<String, dynamic>> providers = <Map<String, dynamic>>[].obs;

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getProviders();
  }

  // Get only available providers
  Future<void> getProviders() async {
    isLoading.value = true;

    try {
      var response = await ApiController().get(url: ApiConstant.providers);

      if (response.$1 == 200) {
        List data = jsonDecode(response.$2);

        providers.value = List<Map<String, dynamic>>.from(
          data.where((provider) => provider['available'] == true),
        );
      } else {
        Get.snackbar("Error", "Failed to load providers");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }
}
