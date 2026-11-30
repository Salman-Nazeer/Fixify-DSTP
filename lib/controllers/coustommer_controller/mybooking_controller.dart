import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookingController extends GetxController {
  final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  Rx<DateTime> selectedDate = DateUtils.dateOnly(DateTime.now()).obs;

  Rx<TimeOfDay> selectedTime = TimeOfDay.now().obs;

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
    DateTime today = DateTime.now();

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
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

  // Booking validation
  bool bookService({required String problem, required String address}) {
    if (problem.trim().isEmpty) {
      Get.snackbar('Error', 'Please describe your problem');
      return false;
    }

    if (address.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your address');
      return false;
    }

    return true;
  }
}
