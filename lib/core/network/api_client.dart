import 'dart:async';
import 'dart:convert';
import 'dart:io';

class ApiException implements Exception {
  final int statusCode;
  final String code;
  final String message;

  const ApiException({
    required this.statusCode,
    required this.code,
    required this.message,
  });

  @override
  String toString() => message;
}

class ApiClient {
  static const String _envBaseUrl = String.fromEnvironment('API_BASE_URL');

  static String get defaultBaseUrl {
    if (_envBaseUrl.isNotEmpty) return _envBaseUrl;
    if (Platform.isAndroid) return 'http://10.0.2.2:3000/v1';
    return 'http://localhost:3000/v1';
  }

  final String baseUrl;
  String? _accessToken;
  String? _refreshToken;

  ApiClient({String? baseUrl}) : baseUrl = baseUrl ?? defaultBaseUrl;

  String? get accessToken => _accessToken;
  bool get hasSession => _accessToken != null && _accessToken!.isNotEmpty;

  void setTokens({String? accessToken, String? refreshToken}) {
    _accessToken = accessToken;
    _refreshToken = refreshToken;
  }

  void clearTokens() {
    _accessToken = null;
    _refreshToken = null;
  }

  Future<Map<String, dynamic>> get(String path) => _request('GET', path);

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
  }) =>
      _request('POST', path, body: body);

  Future<Map<String, dynamic>> patch(
    String path, {
    Map<String, dynamic>? body,
  }) =>
      _request('PATCH', path, body: body);

  Future<Map<String, dynamic>> delete(String path) => _request('DELETE', path);

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    bool allowRefresh = true,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);

    try {
      final request = await client.openUrl(method, uri);
      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      if (_accessToken != null && _accessToken!.isNotEmpty) {
        request.headers
            .set(HttpHeaders.authorizationHeader, 'Bearer $_accessToken');
      }

      if (body != null) {
        request.add(utf8.encode(jsonEncode(body)));
      }

      final response = await request.close().timeout(const Duration(seconds: 8));
      final rawBody = await response.transform(utf8.decoder).join();
      final decoded = rawBody.isNotEmpty
          ? jsonDecode(rawBody) as Map<String, dynamic>
          : <String, dynamic>{};

      if (response.statusCode == 401 &&
          allowRefresh &&
          _refreshToken != null &&
          path != '/auth/refresh') {
        final refreshed = await _tryRefreshToken();
        if (refreshed) {
          return await _request(method, path, body: body, allowRefresh: false);
        }
      }

      if (response.statusCode < 200 || response.statusCode >= 300) {
        final error = decoded['error'] as Map<String, dynamic>?;
        throw ApiException(
          statusCode: response.statusCode,
          code: error?['code']?.toString() ?? 'HTTP_${response.statusCode}',
          message:
              error?['message']?.toString() ?? 'Permintaan ke server gagal.',
        );
      }

      return decoded;
    } on SocketException {
      throw const ApiException(
        statusCode: 0,
        code: 'NETWORK_UNREACHABLE',
        message: 'Server backend tidak terjangkau (mode lokal aktif).',
      );
    } on TimeoutException {
      throw const ApiException(
        statusCode: 0,
        code: 'TIMEOUT',
        message: 'Koneksi ke server melebihi batas waktu.',
      );
    } finally {
      client.close(force: true);
    }
  }

  Future<bool> _tryRefreshToken() async {
    if (_refreshToken == null) return false;
    try {
      final res = await _request(
        'POST',
        '/auth/refresh',
        body: {'refreshToken': _refreshToken},
        allowRefresh: false,
      );
      final data = res['data'] as Map<String, dynamic>?;
      if (data != null && data['accessToken'] != null) {
        _accessToken = data['accessToken'] as String;
        _refreshToken = data['refreshToken'] as String?;
        return true;
      }
      return false;
    } catch (_) {
      clearTokens();
      return false;
    }
  }
}
