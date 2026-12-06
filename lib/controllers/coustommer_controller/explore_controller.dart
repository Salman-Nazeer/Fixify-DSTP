import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExploreController extends GetxController {
  RxList<Map<String, dynamic>> providers = <Map<String, dynamic>>[].obs;

  RxList<Map<String, dynamic>> allProviders = <Map<String, dynamic>>[].obs;

  RxBool isLoading = false.obs;

  TextEditingController searchController = TextEditingController();

  // Load selected service from dashboard
  void loadService({String serviceId = '', String serviceName = ''}) {
    searchController.text = serviceName;

    getProviders();
  }

  // Get providers from database
  Future<void> getProviders() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      var response = await ApiController().get(
        url: ApiConstant.providers,
        isToken: true,
      );
      print("Provider Status Code: ${response.$1}");
      print("Provider Response: ${response.$2}");

      if (response.$1 == 200 || response.$1 == 201) {
        List data = jsonDecode(response.$2);

        allProviders.value = List<Map<String, dynamic>>.from(data);

        searchProviders(searchController.text);
      } else {
        Get.snackbar('Error', 'Failed to load providers');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  // Search providers
  void searchProviders(String value) {
    String search = value.toLowerCase().trim();

    providers.value = allProviders.where((provider) {
      String providerName = provider['name'].toString().toLowerCase();

      String serviceName = (provider['service']?['name'] ?? '')
          .toString()
          .toLowerCase();

      return providerName.contains(search) || serviceName.contains(search);
    }).toList();
  }

  // Clear search
  void clearSearch() {
    searchController.clear();

    providers.value = allProviders.toList();
  }

  // Remove booked provider
  void removeBookedProvider(String providerId) {
    allProviders.removeWhere(
      (provider) => provider['_id'].toString() == providerId,
    );

    searchProviders(searchController.text);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
