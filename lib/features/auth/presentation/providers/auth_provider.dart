import 'package:flutter/material.dart';
import 'package:freeme/core/network/api_client.dart';

class AuthResult {
  final bool success;
  final bool isOnboarded;
  final bool offlineMode;
  final String? message;

  const AuthResult({
    required this.success,
    this.isOnboarded = false,
    this.offlineMode = false,
    this.message,
  });
}

class AuthProvider extends ChangeNotifier {
  final ApiClient apiClient;

  bool _isLoading = false;
  bool _isAuthenticated = false;
  bool _isOnboarded = false;
  String? _userEmail;

  AuthProvider({ApiClient? apiClient}) : apiClient = apiClient ?? ApiClient();

  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  bool get isOnboarded => _isOnboarded;
  String? get userEmail => _userEmail;

  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final res = await apiClient.post(
        '/auth/login',
        body: {'email': email.trim(), 'password': password},
      );
      final data = res['data'] as Map<String, dynamic>;
      final user = data['user'] as Map<String, dynamic>;

      apiClient.setTokens(
        accessToken: data['accessToken'] as String?,
        refreshToken: data['refreshToken'] as String?,
      );
      _isAuthenticated = true;
      _userEmail = user['email'] as String?;
      _isOnboarded = user['isOnboarded'] == true;

      return AuthResult(success: true, isOnboarded: _isOnboarded);
    } on ApiException catch (e) {
      if (e.code == 'NETWORK_UNREACHABLE' || e.code == 'TIMEOUT') {
        _isAuthenticated = true;
        _userEmail = email.trim().isEmpty ? 'offline@freeme.app' : email.trim();
        return const AuthResult(
          success: true,
          isOnboarded: false,
          offlineMode: true,
          message: 'Backend belum aktif — melanjutkan dalam mode lokal.',
        );
      }
      return AuthResult(success: false, message: e.message);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<AuthResult> signUp({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final res = await apiClient.post(
        '/auth/register',
        body: {'email': email.trim(), 'password': password},
      );
      final data = res['data'] as Map<String, dynamic>;
      final user = data['user'] as Map<String, dynamic>;

      apiClient.setTokens(
        accessToken: data['accessToken'] as String?,
        refreshToken: data['refreshToken'] as String?,
      );
      _isAuthenticated = true;
      _userEmail = user['email'] as String?;
      _isOnboarded = false;

      return const AuthResult(success: true, isOnboarded: false);
    } on ApiException catch (e) {
      if (e.code == 'NETWORK_UNREACHABLE' || e.code == 'TIMEOUT') {
        _isAuthenticated = true;
        _userEmail = email.trim().isEmpty ? 'offline@freeme.app' : email.trim();
        return const AuthResult(
          success: true,
          isOnboarded: false,
          offlineMode: true,
          message: 'Backend belum aktif — melanjutkan dalam mode lokal.',
        );
      }
      return AuthResult(success: false, message: e.message);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> syncDiagnose({
    required String displayName,
    required String gender,
    required String characterId,
    required List<String> selectedReasons,
  }) async {
    _isOnboarded = true;
    notifyListeners();
    if (!apiClient.hasSession) return;
    try {
      await apiClient.post(
        '/diagnose/complete',
        body: {
          'displayName': displayName,
          'gender': gender,
          'characterId': characterId,
          'selectedReasons': selectedReasons,
        },
      );
    } catch (_) {
      // Keep local state working offline
    }
  }

  Future<void> updateProfileName(String displayName) async {
    if (!apiClient.hasSession) return;
    try {
      await apiClient.patch('/profile', body: {'displayName': displayName});
    } catch (_) {
      // Graceful offline fallback
    }
  }

  Future<void> logout() async {
    if (apiClient.hasSession) {
      try {
        await apiClient.post('/auth/logout');
      } catch (_) {}
    }
    apiClient.clearTokens();
    _isAuthenticated = false;
    _isOnboarded = false;
    _userEmail = null;
    notifyListeners();
  }

  Future<void> deleteAccount() async {
    if (apiClient.hasSession) {
      try {
        await apiClient.delete('/account');
      } catch (_) {}
    }
    apiClient.clearTokens();
    _isAuthenticated = false;
    _isOnboarded = false;
    _userEmail = null;
    notifyListeners();
  }
}
