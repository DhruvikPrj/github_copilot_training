import 'dart:convert';

import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:copilot_week5/services/api_service.dart';

class _FakeClient implements http.Client {
  final http.Response response;
  _FakeClient(this.response);
  @override
  Future<http.Response> get(Uri url, {Map<String, String>? headers}) async => response;
  @override
  Future<http.Response> post(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) async => response;
  // Unused methods
  @override
  void close() {}
  @override
  Future<http.Response> head(Uri url, {Map<String, String>? headers}) async => response;
  @override
  Future<http.Response> delete(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) async => response;
  @override
  Future<http.Response> put(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) async => response;
  @override
  Future<String> read(Uri url, {Map<String, String>? headers}) async => response.body;
  @override
  Future<Uint8List> readBytes(Uri url, {Map<String, String>? headers}) async => Uint8List.fromList(response.bodyBytes);
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    // Minimal implementation for send; convert stored response to StreamedResponse
    final stream = Stream.fromIterable([response.bodyBytes]);
    return http.StreamedResponse(stream, response.statusCode);
  }
  @override
  Future<http.Response> patch(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) async => response;
}

void main() {
  test('ApiService processes 200 JSON response for get', () async {
    final body = json.encode({'ok': true});
    final fake = _FakeClient(http.Response(body, 200));
    final api = ApiService(client: fake);
    final resp = await api.get('https://example.com/test');
    expect(resp, isA<Map>());
    expect(resp['ok'], isTrue);
  });

  test('ApiService throws ApiException on non-200', () async {
    final fake = _FakeClient(http.Response('Not Found', 404));
    final api = ApiService(client: fake);
    expect(() async => await api.get('https://example.com/notfound'), throwsA(isA<ApiException>()));
  });
}
