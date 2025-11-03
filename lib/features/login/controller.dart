import 'package:flutter/material.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/jsonrpc_request.dart';

class LoginController with ChangeNotifier {
  final ApiClient _apiClient = ApiClient(baseUrl: ApiEndpoints.baseUrl);

  bool isLoading = false;
  String? errorMessage;

  Future<bool> login(String username, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final requestPayload = JsonRpcRequest(
        method: 'login.identity.check',
        params: {
          'username': username,
          'password': password,
          'timezone': '+05:30',
          'channel': 'web',
        },
        id: DateTime.now().millisecondsSinceEpoch,
      );
      // print(requestPayload.toJson());
      final response = await _apiClient.post(ApiEndpoints.login, body: requestPayload.toJson());

      // Handle JSON-RPC style response
      if (response == null) {
        errorMessage = 'No response from server';
        return false;
      } else if (response['result'] != null && response['result'] is Map) {
        return true;
      } else if (response['error'] != null &&
          response['error'] is Map &&
          response['error']['message'] != null) {
        errorMessage = response['error']['message'];
        return false;
      } else {
        errorMessage = 'Invalid response format';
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
