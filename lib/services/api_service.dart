import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, {this.statusCode});
  @override
  String toString() => 'ApiException(status:$statusCode, message:$message)';
}

class ApiService {
  final http.Client httpClient;

  ApiService({http.Client? client}) : httpClient = client ?? http.Client();

  Future<dynamic> get(String url) async {
    try {
      final response = await httpClient.get(Uri.parse(url), headers: _defaultHeaders());
      return _processResponse(response);
    } catch (e) {
      throw ApiException('Network error: ${e.toString()}');
    }
  }

  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    try {
      final response = await httpClient.post(
        Uri.parse(url),
        headers: _defaultHeaders(),
        body: json.encode(body),
      );
      return _processResponse(response);
    } catch (e) {
      throw ApiException('Network error: ${e.toString()}');
    }
  }

  Map<String, String> _defaultHeaders() => {
        'Content-Type': 'application/json',
        // Authorization header should be injected by the caller when needed
      };

  dynamic _processResponse(http.Response response) {
    final status = response.statusCode;
    if (status >= 200 && status < 300) {
      if (response.body.isEmpty) return null;
      try {
        return json.decode(response.body);
      } catch (e) {
        // Return raw body if JSON decode fails
        return response.body;
      }
    }

    // Try to decode error body
    String message = 'Request failed with status $status';
    try {
      final body = json.decode(response.body);
      if (body is Map && body['error'] != null) {
        message = body['error'].toString();
      } else if (body is Map && body['message'] != null) {
        message = body['message'].toString();
      }
    } catch (_) {
      // ignore
    }
    throw ApiException(message, statusCode: status);
  }
}
