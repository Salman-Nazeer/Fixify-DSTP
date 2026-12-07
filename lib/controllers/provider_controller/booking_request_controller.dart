import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:get/get.dart';

class BookingRequestController extends GetxController {
  RxList requests = [].obs;

  RxInt pendingCount = 0.obs;

  RxBool isLoading = false.obs;
  RxBool isUpdating = false.obs;

  RxString errorMessage = ''.obs;

  // Get all booking requests
  Future<void> getBookings() async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      var response = await ApiController().get(
        url: ApiConstant.myBookings,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        requests.value = jsonDecode(response.$2);

        pendingCount.value = requests.where((item) {
          return item['status'] == 'pending';
        }).length;
      } else {
        errorMessage.value = 'Failed to load bookings';
      }
    } catch (e) {
      errorMessage.value = 'Something went wrong';
    } finally {
      isLoading.value = false;
    }
  }

  // Accept booking
  Future<void> acceptBooking(String id) async {
    await updateBooking(ApiConstant.acceptBooking(id));
  }

  // Reject booking
  Future<void> rejectBooking(String id) async {
    await updateBooking(ApiConstant.rejectBooking(id));
  }

  // Update booking status
  Future<void> updateBooking(String url) async {
    if (isUpdating.value) return;

    isUpdating.value = true;

    try {
      var response = await ApiController().patch(
        url: url,
        body: {},
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        await getBookings();

        Get.snackbar('Success', 'Booking status updated');
      } else {
        Get.snackbar('Error', 'Failed to update booking');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isUpdating.value = false;
    }
  }

  // Format booking date and time
  String formatDate(String value) {
    DateTime? date = DateTime.tryParse(value);

    if (date == null) return '';

    date = date.toLocal();

    int hour = date.hour > 12 ? date.hour - 12 : date.hour;

    if (hour == 0) {
      hour = 12;
    }

    String minute = date.minute.toString().padLeft(2, '0');

    String period = date.hour >= 12 ? 'PM' : 'AM';

    return '${date.day}/${date.month}/${date.year}'
        ' · $hour:$minute $period';
  }

  // Booking status
  String getStatus(String status) {
    switch (status) {
      case 'pending':
        return 'NEW REQUEST';

      case 'accepted':
        return 'Booking accepted';

      case 'rejected':
        return 'Booking rejected';

      case 'in_progress':
        return 'Service in progress';

      case 'completed':
        return 'Service completed';

      case 'cancelled':
        return 'Booking cancelled';

      default:
        return status;
    }
  }
}
