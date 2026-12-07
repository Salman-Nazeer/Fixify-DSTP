import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:get/get.dart';

class ProviderReviewsController extends GetxController {
  RxList reviews = [].obs;

  RxBool isLoading = false.obs;

  RxString averageRating = '0.0'.obs;

  RxInt totalReviews = 0.obs;

  RxString errorMessage = ''.obs;

  // Get all reviews of provider
  Future<void> getReviews(String providerId) async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      var response = await ApiController().get(
        url: ApiConstant.providerReviews(providerId),
        isToken: true,
      );

      if (isClosed) return;

      if (response.$1 == 200 || response.$1 == 201) {
        reviews.value = jsonDecode(response.$2);

        totalReviews.value = reviews.length;

        calculateRating();
      } else {
        errorMessage.value = 'Failed to load reviews';
      }
    } catch (e) {
      if (!isClosed) {
        errorMessage.value = 'Something went wrong';
      }
    } finally {
      if (!isClosed) {
        isLoading.value = false;
      }
    }
  }

  // Calculate average rating
  void calculateRating() {
    double total = 0;

    for (var review in reviews) {
      total = total + review['rating'];
    }

    if (reviews.isNotEmpty) {
      averageRating.value =
          (total / reviews.length).toStringAsFixed(1);
    } else {
      averageRating.value = '0.0';
    }
  }

  // Format review date
  String formatDate(String value) {
    DateTime? date = DateTime.tryParse(value);

    if (date == null) return '';

    date = date.toLocal();

    return '${date.day}/${date.month}/${date.year}';
  }
}