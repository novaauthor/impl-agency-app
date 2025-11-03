import 'package:flutter/material.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';

class LoginController with ChangeNotifier {
  final ApiClient _apiClient = ApiClient(baseUrl: ApiEndpoints.baseUrl);

  bool isLoading = false;
  String? errorMessage;

  Future<bool> login(String username, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiClient.post(
        ApiEndpoints.login,
        body: {'username': username, 'password': password},
      );

      if (response?['status'] == 'success') {
        // Example: save token here or handle user data
        return true;
      } else {
        errorMessage = response?['message'] ?? 'Invalid credentials';
        return false;
      }
    } catch (e) {
      errorMessage = 'Network error: $e';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
