import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:fixify/views/nav_bar.dart';
import 'package:get/get.dart';

class ProviderRegistrationController extends GetxController {
  RxBool isLoading = false.obs;
  RxList servicesList = [].obs;
  RxString businessName = ''.obs;
  RxString serviceName = ''.obs;
  RxString experience = ''.obs;
  RxBool isAvailable = true.obs;
  RxBool isUpdatingAvailability = false.obs;

  Map<String, dynamic> providerResponse = {};

  RxString selectedService = ''.obs;

  void selectService(String value) {
    selectedService.value = value;
  }

  @override
  void onInit() {
    super.onInit();
    getServices();
  }

  // Get services from database
  Future<bool> getServices() async {
    var response = await ApiController().get(url: ApiConstant.services);

    if (response.$1 == 200) {
      servicesList.value = jsonDecode(response.$2);
      return true;
    }

    Get.snackbar("Error", "Failed to load services");
    return false;
  }

  // Find service ID using service name
  String getServiceId(String serviceName) {
    for (var service in servicesList) {
      if (service['name'].toString().toLowerCase().trim() ==
          serviceName.toLowerCase().trim()) {
        return service['_id'].toString();
      }
    }

    return '';
  }

  // Create provider profile
  Future<void> registerProvider({
    required String name,
    required String service,
    required String experience,
  }) async {
    if (isLoading.value) return;

    if (name.trim().isEmpty ||
        service.trim().isEmpty ||
        experience.trim().isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    isLoading.value = true;

    try {
      bool success = await getServices();

      if (!success) return;

      String serviceId = getServiceId(service);

      if (serviceId.isEmpty) {
        Get.snackbar("Error", "Please enter a valid service name");
        return;
      }

      var myBody = {
        'name': name.trim(),
        'service': serviceId,
        'experience': experience.trim(),
        'description': '',
        'available': true,
      };

      var response = await ApiController().put(
        url: ApiConstant.providerProfile,
        body: myBody,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        providerResponse = jsonDecode(response.$2);

        Get.snackbar("Success", "Provider profile created successfully");

        Get.offAll(() => const Navbar());
      } else {
        var errorResponse = jsonDecode(response.$2);

        Get.snackbar(
          "Error",
          errorResponse['message'] ?? "Registration failed",
        );
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }

  // Get provider profile from database
  Future<void> getProviderProfile() async {
    try {
      var response = await ApiController().get(
        url: ApiConstant.providerProfile,
        isToken: true,
      );

      if (response.$1 == 200) {
        var data = jsonDecode(response.$2);

        if (data != null) {
          providerResponse = data;

          isAvailable.value = providerResponse['available'] == true;

          businessName.value = providerResponse['name'] ?? '';

          serviceName.value = providerResponse['service']?['name'] ?? '';

          experience.value = providerResponse['experience'] ?? '';
        } else {
          providerResponse.clear();
          businessName.value = '';
          serviceName.value = '';
          experience.value = '';
        }
      } else {
        Get.snackbar("Error", "Failed to load profile");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    }
  }

  Future<void> updateAvailability(bool value) async {
    if (isUpdatingAvailability.value || providerResponse.isEmpty) {
      return;
    }

    isUpdatingAvailability.value = true;

    try {
      var myBody = {
        'name': providerResponse['name'],
        'service': providerResponse['service'] is Map
            ? providerResponse['service']['_id']
            : providerResponse['service'],
        'experience': providerResponse['experience'],
        'description': providerResponse['description'] ?? '',
        'available': value,
      };

      var response = await ApiController().put(
        url: ApiConstant.providerProfile,
        body: myBody,
        isToken: true,
      );

      if (response.$1 == 200) {
        isAvailable.value = value;
        providerResponse['available'] = value;

        Get.snackbar(
          "Success",
          value
              ? "You are now accepting bookings"
              : "Bookings paused successfully",
        );
      } else {
        Get.snackbar("Error", "Failed to update availability");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isUpdatingAvailability.value = false;
    }
  }
}
