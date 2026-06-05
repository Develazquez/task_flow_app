import 'dart:convert';
import 'package:http/http.dart' as http;
import '../storage/token_storage.dart';
import '../errors/failures.dart';

class HttpClient {
  final http.Client _client;
  final TokenStorage _tokenStorage;

  HttpClient(this._client, this._tokenStorage);

  Future<Map<String, String>> _getHeaders() async {
    final token = await _tokenStorage.getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<http.Response> get(Uri url) async {
    final headers = await _getHeaders();
    final response = await _client.get(url, headers: headers);
    return _handleResponse(response);
  }

  Future<http.Response> post(Uri url, {Map<String, dynamic>? body}) async {
    final headers = await _getHeaders();
    final response = await _client.post(url, headers: headers, body: body != null ? jsonEncode(body) : null);
    return _handleResponse(response);
  }

  Future<http.Response> put(Uri url, {Map<String, dynamic>? body}) async {
    final headers = await _getHeaders();
    final response = await _client.put(url, headers: headers, body: body != null ? jsonEncode(body) : null);
    return _handleResponse(response);
  }

  Future<http.Response> patch(Uri url, {Map<String, dynamic>? body}) async {
    final headers = await _getHeaders();
    final response = await _client.patch(url, headers: headers, body: body != null ? jsonEncode(body) : null);
    return _handleResponse(response);
  }

  Future<http.Response> delete(Uri url) async {
    final headers = await _getHeaders();
    final response = await _client.delete(url, headers: headers);
    return _handleResponse(response);
  }

  http.Response _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response;
    }

    String errorMessage = '';
    try {
      final body = jsonDecode(response.body);
      errorMessage = body['error'] ?? body['message'] ?? '';
    } catch (_) {
    }

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw AuthException(errorMessage.isNotEmpty ? errorMessage : 'No autorizado');
    } else if (response.statusCode == 400 || response.statusCode == 422) {
      throw ValidationException(errorMessage.isNotEmpty ? errorMessage : 'Error de validación');
    } else {
      throw ServerException(errorMessage.isNotEmpty ? errorMessage : 'Error del servidor: ${response.statusCode}');
    }
  }
}
