import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:fixify/controllers/coustommer_controller/explore_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookingController extends GetxController {
  final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  Rx<DateTime> selectedDate = DateUtils.dateOnly(DateTime.now()).obs;

  Rx<TimeOfDay> selectedTime = TimeOfDay.now().obs;

  RxBool isLoading = false.obs;

  RxBool isBooked = false.obs;

  Map<String, dynamic> bookingResponse = {};

  // Display selected time
  String get displayTime {
    final time = selectedTime.value;
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';

    return '$hour:$minute $period';
  }

  // Change selected date
  void changeDate(DateTime date) {
    selectedDate.value = date;
  }

  // Select date from calendar
  Future<void> selectDate(BuildContext context) async {
    DateTime today = DateUtils.dateOnly(DateTime.now());

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate.value.isBefore(today)
          ? today
          : selectedDate.value,
      firstDate: today,
      lastDate: DateTime(today.year + 1, 12, 31),
    );

    if (pickedDate != null) {
      selectedDate.value = DateUtils.dateOnly(pickedDate);
    }
  }

  // Select booking time
  Future<void> selectTime(BuildContext context) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime.value,
    );

    if (pickedTime != null) {
      selectedTime.value = pickedTime;
    }
  }

  // Reset for new booking
  void resetBooking() {
    if (isLoading.value) return;

    isBooked.value = false;
    bookingResponse.clear();

    selectedDate.value = DateUtils.dateOnly(DateTime.now());
    selectedTime.value = TimeOfDay.now();
  }

  // Booking API
  Future<bool> bookService({
    required String providerId,
    required String problem,
    required String address,
  }) async {
    // Prevent multiple API hits
    if (isLoading.value || isBooked.value) {
      return false;
    }

    // Booking validation
    if (providerId.isEmpty) {
      Get.snackbar('Error', 'Please select a provider');
      return false;
    }

    if (problem.trim().isEmpty) {
      Get.snackbar('Error', 'Please describe your problem');
      return false;
    }

    if (address.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your address');
      return false;
    }

    // Combine selected date and time
    DateTime scheduledAt = DateTime(
      selectedDate.value.year,
      selectedDate.value.month,
      selectedDate.value.day,
      selectedTime.value.hour,
      selectedTime.value.minute,
    );

    // Validate date and time
    if (!scheduledAt.isAfter(DateTime.now())) {
      Get.snackbar('Error', 'Please select a future date and time');
      return false;
    }

    isLoading.value = true;

    var myBody = {
      'provider': providerId,
      'problem': problem.trim(),
      'address': address.trim(),
      'scheduledAt': '${scheduledAt.toString().replaceFirst(' ', 'T')}+05:00',
    };

    try {
      var response = await ApiController().post(
        url: ApiConstant.bookings,
        body: myBody,
        isToken: true,
      );

      if (response.$1 == 201 || response.$1 == 200) {
        bookingResponse = jsonDecode(response.$2);

        // Prevent another booking request
        isBooked.value = true;

        // Remove booked provider from Explore screen
        if (Get.isRegistered<ExploreController>()) {
          Get.find<ExploreController>().removeBookedProvider(providerId);
        }

        Get.snackbar('Success', 'Service booked successfully');

        return true;
      } else {
        var errorResponse = jsonDecode(response.$2);

        Get.snackbar('Error', errorResponse['message'] ?? 'Booking failed');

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
