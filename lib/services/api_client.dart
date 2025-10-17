// Deprecated compatibility wrapper. Use ApiService instead.
import 'api_service.dart';

class ApiClient {
  final ApiService _api = ApiService();

  Future<Map<String, dynamic>> getRequest(String url) async {
    final res = await _api.get(url);
    if (res is Map<String, dynamic>) return res;
    return {'data': res};
  }

  Future<Map<String, dynamic>> postRequest(
    String url,
    Map<String, dynamic> body,
  ) async {
    final res = await _api.post(url, body);
    if (res is Map<String, dynamic>) return res;
    return {'data': res};
  }
}
