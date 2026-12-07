import 'dart:async';
import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:fixify/views/coustomer/review_screen.dart';
import 'package:get/get.dart';

class TrackBookingController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool review = false.obs;

  RxMap<String, dynamic> bookingDetails = <String, dynamic>{}.obs;

  RxString serviceName = ''.obs;
  RxString providerName = ''.obs;
  RxString providerExperience = ''.obs;

  RxString status = ''.obs;
  RxString statusMessage = ''.obs;
  RxString lastUpdated = ''.obs;
  RxString errorMessage = ''.obs;

  RxInt currentStep = 0.obs;

  Timer? timer;

  bool isFetching = false;
  bool isTracking = false;

  String bookingId = '';

  // Start tracking
  void startTracking(String id) {
    stopTracking();

    bookingId = id;

    bookingDetails.clear();

    serviceName.value = '';
    providerName.value = '';
    providerExperience.value = '';

    status.value = '';
    statusMessage.value = '';
    lastUpdated.value = '';
    errorMessage.value = '';

    currentStep.value = 0;
    review.value = false;

    if (bookingId.isEmpty) {
      errorMessage.value = 'Booking ID not found';
      return;
    }

    isTracking = true;

    // Hit API immediately
    getBookingDetails(bookingId);

    // Hit API every 30 seconds
    timer = Timer.periodic(const Duration(seconds: 30), (timer) {
      getBookingDetails(bookingId);
    });
  }

  // Get booking details from database
  Future<void> getBookingDetails(String id) async {
    if (isFetching || isClosed || !isTracking) return;

    isFetching = true;

    if (bookingDetails.isEmpty) {
      isLoading.value = true;
    }

    try {
      var response = await ApiController().get(
        url: ApiConstant.booking(id),
        isToken: true,
      );

      if (isClosed || !isTracking || bookingId != id) {
        return;
      }

      if (response.$1 == 200 || response.$1 == 201) {
        bookingDetails.value = jsonDecode(response.$2);

        serviceName.value =
            bookingDetails['service']?['name']?.toString() ?? '';

        providerName.value =
            bookingDetails['provider']?['name']?.toString() ?? '';

        providerExperience.value =
            bookingDetails['provider']?['experience']?.toString() ?? '';

        status.value = bookingDetails['status']?.toString() ?? '';

        errorMessage.value = '';

        updateBookingStatus();

        updateLastTime();

        // Stop API after final booking status
        if (status.value == 'completed' ||
            status.value == 'cancelled' ||
            status.value == 'rejected') {
          stopTracking();
        }
      } else {
        errorMessage.value = 'Failed to load booking: ${response.$1}';
      }
    } catch (e) {
      if (!isClosed && isTracking && bookingId == id) {
        errorMessage.value = 'Something went wrong';
      }
    } finally {
      isFetching = false;

      if (!isClosed) {
        isLoading.value = false;
      }
    }
  }

  // Update booking status
  void updateBookingStatus() {
    // Hide review button until service is completed
    review.value = false;

    switch (status.value) {
      case 'pending':
        statusMessage.value = 'Waiting for provider approval';

        currentStep.value = 1;
        break;

      case 'accepted':
        statusMessage.value = 'Your booking has been accepted';

        currentStep.value = 2;
        break;

      case 'in_progress':
        statusMessage.value = 'Your service is in progress';

        currentStep.value = 3;
        break;

      case 'completed':
        statusMessage.value = 'Your service has been completed';

        currentStep.value = 4;

        // Show review button
        review.value = true;
        break;

      case 'cancelled':
        statusMessage.value = 'Your booking has been cancelled';

        currentStep.value = 1;
        break;

      case 'rejected':
        statusMessage.value = 'Your booking has been rejected';

        currentStep.value = 1;
        break;

      default:
        statusMessage.value = 'Waiting for booking details';

        currentStep.value = 0;
    }
  }

  // Check completed timeline steps
  bool isStepCompleted(int step) {
    return currentStep.value >= step;
  }

  // Update last API response time
  void updateLastTime() {
    DateTime now = DateTime.now();

    int hour = now.hour;

    String period = hour >= 12 ? 'PM' : 'AM';

    if (hour > 12) {
      hour = hour - 12;
    }

    if (hour == 0) {
      hour = 12;
    }

    String minute = now.minute.toString().padLeft(2, '0');

    String second = now.second.toString().padLeft(2, '0');

    lastUpdated.value = '$hour:$minute:$second $period';
  }

  // Navigate to review screen
  Future<void> leaveReview() async {
    if (review.value) {
      var result = await Get.to(
        () => RateYourServiceScreen(
          bookingId: bookingId,
          serviceName: serviceName.value,
          providerName: providerName.value,
        ),
      );

      if (result == true && !isClosed) {
        review.value = false;
      }
    }
  }

  // Stop timer
  void stopTracking() {
    isTracking = false;

    timer?.cancel();

    timer = null;
  }

  @override
  void onClose() {
    stopTracking();

    super.onClose();
  }
}
