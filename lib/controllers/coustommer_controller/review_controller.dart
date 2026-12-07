import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:fixify/views/nav_bar.dart';
import 'package:get/get.dart';

class ReviewController extends GetxController {
  RxInt selectedRating = 0.obs;

  RxList<String> selectedTags = <String>[].obs;

  RxBool isLoading = false.obs;

  RxBool isSubmitted = false.obs;

  // Change star rating
  void changeRating(int rating) {
    selectedRating.value = rating;
  }

  // Select or remove feedback tag
  void selectTag(String tag) {
    if (selectedTags.contains(tag)) {
      selectedTags.remove(tag);
    } else {
      selectedTags.add(tag);
    }
  }

  // Reset review
  void resetReview() {
    selectedRating.value = 5;
    selectedTags.clear();
    isSubmitted.value = false;
  }

  // Submit review to database
  Future<bool> submitReview({
    required String bookingId,
    required String comment,
  }) async {
    if (isLoading.value || isSubmitted.value) {
      return false;
    }

    if (bookingId.isEmpty || bookingId == 'null') {
      Get.snackbar('Error', 'Booking ID not found');
      return false;
    }

    if (comment.trim().isEmpty) {
      Get.snackbar('Error', 'Please write a review');
      return false;
    }

    if (selectedRating.value < 1 || selectedRating.value > 5) {
      Get.snackbar('Error', 'Please select a valid rating');
      return false;
    }

    isLoading.value = true;

    String feedback = comment.trim();

    if (selectedTags.isNotEmpty) {
      feedback = '$feedback\n${selectedTags.join(', ')}';
    }

    var myBody = {
      'booking': bookingId,
      'rating': selectedRating.value,
      'comment': feedback,
    };

    try {
      var response = await ApiController().post(
        url: ApiConstant.reviews,
        body: myBody,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        isSubmitted.value = true;

        Get.snackbar(
          'Review submitted',
          'Thank you for your feedback',
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAll(() => const Navbar());

        return true;
      } else {
        var data = jsonDecode(response.$2);

        Get.snackbar(
          'Error',
          data['message']?.toString() ?? 'Failed to submit review',
        );

        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');

      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
