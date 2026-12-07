import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiController {
  // Save Access Token
  Future<bool> saveToken({required String token}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString('token', token);
  }

  // Retrieve Access Token
  Future<String> reteriveToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') ?? '';
  }

  // Save Refresh Token
  Future<bool> saveRefreshToken({required String token}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString('refreshToken', token);
  }

  // Retrieve Refresh Token
  Future<String> reteriveRefreshToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('refreshToken') ?? '';
  }

  // Remove Tokens
  Future<void> removeToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('refreshToken');
  }

  // ************************** POST
  Future<(int, String)> post({
    required String url,
    required Map<String, dynamic> body,
    bool isToken = false,
  }) async {
    try {
      var myheader = {'Content-Type': 'application/json'};

      if (isToken) {
        String token = await reteriveToken();

        myheader.addAll({'Authorization': 'Bearer $token'});
      }

      var myBody = jsonEncode(body);

      Uri uri = Uri.parse(url);

      var response = await http.post(uri, headers: myheader, body: myBody);

      return (response.statusCode, response.body);
    } catch (e) {
      return (600, jsonEncode({'message': 'Something went wrong'}));
    }
  }

  // ************************** GET
  Future<(int, String)> get({
    required String url,
    bool isToken = false,
    Map<String, String>? queryParams,
  }) async {
    try {
      Map<String, String> myheader = {'Content-Type': 'application/json'};

      if (isToken) {
        String token = await reteriveToken();

        myheader.addAll({'Authorization': 'Bearer $token'});
      }

      Uri uri = Uri.parse(url);

      if (queryParams != null) {
        uri = uri.replace(queryParameters: queryParams);
      }

      var response = await http.get(uri, headers: myheader);

      return (response.statusCode, response.body);
    } catch (e) {
      return (600, jsonEncode({'message': 'Something went wrong'}));
    }
  }

  Future<(int, String)> request(
    String method,
    String url, {
    Map<String, dynamic>? body,
    bool isToken = false,
    Map<String, String>? queryParams,
  }) async {
    try {
      var uri = Uri.parse(url);
      if (queryParams != null) uri = uri.replace(queryParameters: queryParams);
      final req = http.Request(method, uri);
      req.headers['Content-Type'] = 'application/json';
      if (isToken) {
        req.headers['Authorization'] = 'Bearer ${await reteriveToken()}';
      }
      if (body != null) req.body = jsonEncode(body);
      final response = await http.Response.fromStream(await req.send())
          .timeout(const Duration(seconds: 20));
      return (response.statusCode, response.body);
    } catch (_) {
      return (600, jsonEncode({'message': 'Network request failed'}));
    }
  }

  Future<(int, String)> patch({
    required String url,
    Map<String, dynamic>? body,
    bool isToken = true,
  }) => request('PATCH', url, body: body, isToken: isToken);
  Future<(int, String)> put({
    required String url,
    required Map<String, dynamic> body,
    bool isToken = true,
  }) => request('PUT', url, body: body, isToken: isToken);
}
