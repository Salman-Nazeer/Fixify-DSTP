class ApiConstant {
  static const String baseUrl =
      'https://sporty-scribe-doorstep.ngrok-free.dev/api';

  static const register = '$baseUrl/auth/register'; // POST
  static const login = '$baseUrl/auth/login'; // POST
  static const authme = '$baseUrl/auth/me'; // GET
  static const refreshToken = '$baseUrl/auth/refresh-token'; // POST
  static const logout = '$baseUrl/auth/logout'; // POST
  static const forgotPassword = '$baseUrl/auth/forgot-password'; // POST
  static const resetPassword = '$baseUrl/auth/reset-password'; // POST
  
  static const profile = '$baseUrl/users/profile'; // GET, PATCH
  static const services = '$baseUrl/services'; // GET
  static const providers = '$baseUrl/providers'; // GET

  static String provider(String id) => '$providers/$id'; // GET

  static const providerProfile = '$providers/profile'; // GET, PUT
  static const providerStats = '$providers/dashboard/stats'; // GET
  static const bookings = '$baseUrl/bookings'; // POST
  static const myBookings = '$bookings/my-bookings'; // GET

  static String booking(String id) => '$bookings/$id'; // GET
  static String acceptBooking(String id) => '${booking(id)}/accept'; // PATCH
  static String rejectBooking(String id) => '${booking(id)}/reject'; // PATCH
  static String startBooking(String id) => '${booking(id)}/start'; // PATCH
  static String completeBooking(String id) =>
      '${booking(id)}/complete'; // PATCH
  static String cancelBooking(String id) => '${booking(id)}/cancel'; // PATCH
  static const reviews = '$baseUrl/reviews'; // POST
  static String providerReviews(String id) => '$reviews/provider/$id'; // GET
  static const notifications = '$baseUrl/notifications'; // GET
  static String readNotification(String id) =>
      '$notifications/$id/read'; // PATCH
  static const adminUsers = '$baseUrl/admin/users'; // GET
  static const adminProviders = '$baseUrl/admin/providers'; // GET
  static String verifyProvider(String id) =>
      '$adminProviders/$id/verify'; // PATCH

  static const adminServices = '$baseUrl/admin/services'; // POST
  static const adminDashboard = '$baseUrl/admin/dashboard'; // GET
}
