import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:fixify/views/coustomer/explor.dart';
import 'package:fixify/views/coustomer/track_booking_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  RxList services = [].obs;

  RxList filteredServices = [].obs;

  RxList bookings = [].obs;

  RxBool isLoading = false.obs;

  RxBool isBookingLoading = false.obs;

  // Load dashboard data
  Future<void> loadDashboard() async {
    await getServices();
    await getBookings();
  }

  // Get services from database
  Future<void> getServices() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      var response = await ApiController().get(url: ApiConstant.services);

      if (response.$1 == 200 || response.$1 == 201) {
        services.value = jsonDecode(response.$2);

        filteredServices.value = services.toList();
      } else {
        Get.snackbar('Error', 'Failed to load services');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  // Search services
  void searchServices(String value) {
    filteredServices.value = services.where((service) {
      return service['name'].toString().toLowerCase().contains(
        value.toLowerCase().trim(),
      );
    }).toList();
  }

  // Get customer bookings
  Future<void> getBookings() async {
    if (isBookingLoading.value) return;

    isBookingLoading.value = true;

    try {
      var response = await ApiController().get(
        url: ApiConstant.myBookings,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        bookings.value = jsonDecode(response.$2);
      } else {
        Get.snackbar('Error', 'Failed to load bookings');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isBookingLoading.value = false;
    }
  }

  // Service icons
  IconData getServiceIcon(String name) {
    name = name.toLowerCase();

    if (name.contains('plumb')) {
      return Icons.water_drop_outlined;
    } else if (name.contains('electric')) {
      return Icons.electric_bolt_outlined;
    } else if (name.contains('clean')) {
      return Icons.cleaning_services_outlined;
    } else if (name.contains('ac repair')) {
      return Icons.ac_unit_outlined;
    } else if (name.contains('appliance')) {
      return Icons.grid_view_rounded;
    } else if (name.contains('carpent')) {
      return Icons.handyman_outlined;
    } else if (name.contains('paint')) {
      return Icons.format_paint_outlined;
    } else if (name.contains('garden')) {
      return Icons.yard_outlined;
    } else {
      return Icons.build_outlined;
    }
  }

  // Booking status text
  String getStatus(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';

      case 'accepted':
        return 'Accepted';

      case 'in_progress':
        return 'In progress';

      case 'completed':
        return 'Completed';

      case 'cancelled':
        return 'Cancelled';

      case 'rejected':
        return 'Rejected';

      default:
        return status;
    }
  }

  // Booking status color
  Color getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;

      case 'accepted':
        return Colors.blue;

      case 'in_progress':
        return Colors.teal;

      case 'completed':
        return Colors.green;

      case 'cancelled':
      case 'rejected':
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  // Booking date and time
  String getBookingDate(String value) {
    DateTime? date = DateTime.tryParse(value);

    if (date == null) return '';

    date = date.toLocal();

    return '${date.day}/${date.month}/${date.year}';
  }

  String getBookingTime(String value) {
    DateTime? date = DateTime.tryParse(value);

    if (date == null) return '';

    date = date.toLocal();

    int hour = date.hour > 12 ? date.hour - 12 : date.hour;

    if (hour == 0) hour = 12;

    String minute = date.minute.toString().padLeft(2, '0');

    String period = date.hour >= 12 ? 'PM' : 'AM';

    return '$hour:$minute $period';
  }

  // Show service details
  RxBool isCheckingService = false.obs;

  Future<void> showServiceDetails(Map service) async {
    if (isCheckingService.value) return;

    isCheckingService.value = true;

    try {
      var response = await ApiController().get(
        url: ApiConstant.providers,
        isToken: true,
        queryParams: {'service': service['_id'].toString()},
      );

      if (response.$1 == 200) {
        List providers = jsonDecode(response.$2);

        if (providers.isNotEmpty) {
          Get.to(
            () => ExploreServicesScreen(
              serviceId: service['_id'].toString(),
              serviceName: service['name'].toString(),
            ),
          );
        } else {
          Get.defaultDialog(
            title: 'Service unavailable',
            middleText: 'Service is not available right now',
            textConfirm: 'OK',
            confirmTextColor: Colors.white,
            onConfirm: () {
              Get.back();
            },
          );
        }
      } else {
        Get.snackbar('Error', 'Failed to check service');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isCheckingService.value = false;
    }
  }

  // Navigate to tracking screen
  Future<void> trackBookings(String bookingId) async {
    if (bookingId.isEmpty || bookingId == 'null') {
      Get.snackbar('Error', 'Booking ID not found');
      return;
    }

    await Get.to(() => TrackBookingScreen(bookingId: bookingId));

    await getBookings();
  }
}
