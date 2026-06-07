import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // TODO: Replace with your real API base URL
  static const String _baseUrl = 'https://api.example.com';
  static const String _tokenKey = 'auth_token';

  /// Calls POST /api/auth/login with email & password.
  /// Falls back to mock authentication if the server is unreachable (demo mode).
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/api/auth/login'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({'email': email, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final token =
            data['token'] ?? data['access_token'] ?? data['data']?['token'];
        if (token != null) {
          await saveToken(token.toString());
          return {'success': true, 'token': token};
        }
        return {'success': false, 'message': 'Token không hợp lệ từ server'};
      } else if (response.statusCode == 401) {
        return {'success': false, 'message': 'Email hoặc mật khẩu không đúng'};
      } else {
        return {
          'success': false,
          'message': 'Lỗi server: ${response.statusCode}',
        };
      }
    } catch (_) {
      // ── Demo / Mock mode ──────────────────────────────────────────────────
      // Server unreachable → simulate a successful login for demonstration.
      await Future.delayed(const Duration(milliseconds: 1200));

      if (email.trim().isEmpty) {
        return {'success': false, 'message': 'Vui lòng nhập email'};
      }
      if (password.length < 6) {
        return {
          'success': false,
          'message': 'Mật khẩu phải có ít nhất 6 ký tự',
        };
      }

      final mockToken =
          'mock_token_${DateTime.now().millisecondsSinceEpoch}';
      await saveToken(mockToken);
      return {'success': true, 'token': mockToken};
    }
  }

  /// Persists [token] to SharedPreferences.
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  /// Returns the stored token, or null if none.
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  /// Returns true if a non-empty token is stored locally.
  static Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Clears the stored token (logout).
  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }
}
