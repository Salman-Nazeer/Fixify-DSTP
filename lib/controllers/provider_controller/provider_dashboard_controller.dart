import 'dart:convert';

import 'package:fixify/constant/api_constant.dart';
import 'package:fixify/controllers/api_controller.dart';
import 'package:fixify/views/provider/provider_reviews_screen.dart';
import 'package:get/get.dart';

class ProviderDashboardController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isOnline = false.obs;
  RxBool isUpdating = false.obs;

  RxMap<String, dynamic> profile = <String, dynamic>{}.obs;
  RxMap<String, dynamic> nextJob = <String, dynamic>{}.obs;

  RxString providerName = ''.obs;
  RxString rating = '—'.obs;

  RxInt reviewCount = 0.obs;
  RxInt completedJobs = 0.obs;

  RxString serviceName = ''.obs;
  RxString address = ''.obs;
  RxString scheduledTime = ''.obs;
  RxString jobStatus = ''.obs;
  RxString buttonText = ''.obs;
  RxString errorMessage = ''.obs;

  // Load dashboard
  Future<void> loadDashboard() async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    await getProfile();
    await getStats();
    await getReviews();
    await getBookings();

    isLoading.value = false;
  }

  // Get provider profile
  Future<void> getProfile() async {
    try {
      var response = await ApiController().get(
        url: ApiConstant.providerProfile,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        var data = jsonDecode(response.$2);

        if (data == null) {
          profile.clear();
          errorMessage.value = 'Please create your profile';
          return;
        }

        profile.value = data;

        providerName.value = profile['name'] ?? '';

        isOnline.value = profile['available'] == true;
      } else {
        errorMessage.value = 'Failed to load profile';
      }
    } catch (e) {
      errorMessage.value = 'Something went wrong';
    }
  }

  // Get completed jobs
  Future<void> getStats() async {
    try {
      var response = await ApiController().get(
        url: ApiConstant.providerStats,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        var data = jsonDecode(response.$2);

        completedJobs.value = data['completed'] ?? 0;
      } else {
        Get.snackbar('Error', 'Failed to load statistics');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    }
  }

  // Get provider reviews and rating
  Future<void> getReviews() async {
    if (profile.isEmpty) return;

    try {
      var response = await ApiController().get(
        url: ApiConstant.providerReviews(profile['_id'].toString()),
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        List reviews = jsonDecode(response.$2);

        reviewCount.value = reviews.length;

        double totalRating = 0;

        for (var review in reviews) {
          totalRating = totalRating + review['rating'];
        }

        if (reviews.isNotEmpty) {
          rating.value = (totalRating / reviews.length).toStringAsFixed(1);
        } else {
          rating.value = '—';
        }
      } else {
        Get.snackbar('Error', 'Failed to load reviews');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    }
  }

  // Get provider bookings
  Future<void> getBookings() async {
    try {
      var response = await ApiController().get(
        url: ApiConstant.myBookings,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        List bookings = jsonDecode(response.$2);

        List jobs = bookings.where((booking) {
          return booking['status'] == 'accepted' ||
              booking['status'] == 'in_progress';
        }).toList();

        nextJob.clear();

        serviceName.value = '';
        address.value = '';
        scheduledTime.value = '';
        jobStatus.value = '';
        buttonText.value = '';

        if (jobs.isNotEmpty) {
          // Sort jobs according to scheduled date
          jobs.sort((a, b) {
            return a['scheduledAt'].toString().compareTo(
              b['scheduledAt'].toString(),
            );
          });

          nextJob.value = jobs.first;

          // Give priority to work already in progress
          for (var job in jobs) {
            if (job['status'] == 'in_progress') {
              nextJob.value = job;
              break;
            }
          }

          serviceName.value = nextJob['service']?['name'] ?? '';

          address.value = nextJob['address'] ?? '';

          jobStatus.value = nextJob['status'] ?? '';

          scheduledTime.value = formatDate(nextJob['scheduledAt'].toString());

          if (jobStatus.value == 'accepted') {
            buttonText.value = 'Start work';
          } else {
            buttonText.value = 'Mark work completed';
          }
        }
      } else {
        Get.snackbar('Error', 'Failed to load bookings');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    }
  }

  // Update online/offline availability
  Future<void> toggleAvailability() async {
    if (isUpdating.value || profile.isEmpty) return;

    isUpdating.value = true;

    bool oldStatus = isOnline.value;

    // Update UI immediately
    isOnline.value = !isOnline.value;

    try {
      var myBody = {
        'name': profile['name'],
        'service': profile['service']['_id'],
        'experience': profile['experience'],
        'description': profile['description'] ?? '',
        'available': isOnline.value,
      };

      var response = await ApiController().put(
        url: ApiConstant.providerProfile,
        body: myBody,
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        profile['available'] = isOnline.value;
      } else {
        // Restore previous status if API fails
        isOnline.value = oldStatus;

        Get.snackbar('Error', 'Failed to update availability');
      }
    } catch (e) {
      isOnline.value = oldStatus;

      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isUpdating.value = false;
    }
  }

  // Start or complete work
  Future<void> updateJob() async {
    if (isUpdating.value || nextJob.isEmpty) return;

    String bookingId = nextJob['_id']?.toString() ?? '';

    if (bookingId.isEmpty) return;

    String url = '';

    if (jobStatus.value == 'accepted') {
      url = ApiConstant.startBooking(bookingId);
    } else if (jobStatus.value == 'in_progress') {
      url = ApiConstant.completeBooking(bookingId);
    } else {
      return;
    }

    isUpdating.value = true;

    try {
      var response = await ApiController().patch(
        url: url,
        body: {},
        isToken: true,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        Get.snackbar('Success', 'Booking status updated');

        await getBookings();
        await getStats();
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

    int hour = date.hour;

    String period = hour >= 12 ? 'PM' : 'AM';

    if (hour > 12) {
      hour = hour - 12;
    }

    if (hour == 0) {
      hour = 12;
    }

    String minute = date.minute.toString().padLeft(2, '0');

    return '${date.day}/${date.month}/${date.year}'
        ' · $hour:$minute $period';
  }

  Future<void> showReviews() async {
    String providerId = profile['_id']?.toString() ?? '';

    if (providerId.isEmpty) {
      Get.snackbar('Error', 'Provider ID not found');
      return;
    }

    await Get.to(() => ProviderReviewsScreen(providerId: providerId));

    if (!isClosed) {
      await getReviews();
    }
  }
}
