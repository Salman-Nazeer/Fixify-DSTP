import 'package:get/get.dart';

class TrackBookingController extends GetxController {
  final RxBool review = true.obs;

  void submitReview() {
    review.value = false;
    Get.back();
    Get.snackbar(
      'Thank you',
      'Your feedback has been received.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}