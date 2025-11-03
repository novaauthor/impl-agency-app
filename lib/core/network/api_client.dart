import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final String baseUrl;

  ApiClient({required this.baseUrl});

  Future<Map<String, dynamic>?> post(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json', ...?headers},
      body: jsonEncode(body ?? {}),
    );

    if ((response.statusCode >= 200 && response.statusCode < 300)) {
      return jsonDecode(response.body);
    } else if (response.body.isNotEmpty) {
      try {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } catch (_) {
        // If it's not JSON (like HTML error), wrap in a map
        return {
          'error': 'Invalid JSON response',
          'statusCode': response.statusCode,
          'body': response.body,
        };
      }
    } else {
      throw Exception('POST ${url.path} failed (${response.statusCode}): ${response.body}');
    }
  }

  Future<Map<String, dynamic>?> get(String endpoint, {Map<String, String>? headers}) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.get(url, headers: headers);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception('GET ${url.path} failed: ${response.body}');
    }
  }
}
