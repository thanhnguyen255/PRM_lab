import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

// ─────────────────────────────────────────────────────────────────────────────
// AuthService
// ─────────────────────────────────────────────────────────────────────────────
// Calls POST /api/auth/login, saves JWT token to local file (dart:io).
// Mirrors the same no-dependency pattern used by BookmarkService.
//
// API spec (from design): POST /api/auth/login
//   Request body : { "email": "...", "password": "..." }
//   Response body: { "token": "..." }
//   Status       : 200 → token saved locally; other → null returned
// ─────────────────────────────────────────────────────────────────────────────

class AuthService {
  AuthService._();

  // Replace with your real backend URL when available.
  static const String _baseUrl = 'https://api.example.com';
  static const String _tokenFileName = 'book_reading_auth_token.txt';

  // ── Login ────────────────────────────────────────────────────────────────

  /// Calls POST /api/auth/login.
  /// Returns the token string on success, null on failure.
  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 10);

      final uri = Uri.parse('$_baseUrl/api/auth/login');
      final request = await client.postUrl(uri);

      request.headers.contentType = ContentType.json;
      final body = json.encode({'email': email, 'password': password});
      request.write(body);

      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();
      client.close();

      if (response.statusCode == 200) {
        final data = json.decode(responseBody) as Map<String, dynamic>;
        final token = data['token'] as String?;
        if (token != null && token.isNotEmpty) {
          await _saveToken(token);
          return token;
        }
      }
      return null;
    } catch (e) {
      // Network error or parse failure
      debugPrint('[AuthService] login error: $e');
      return null;
    }
  }

  // ── Token persistence ────────────────────────────────────────────────────

  /// Saves the token to local storage.
  static Future<void> _saveToken(String token) async {
    if (kIsWeb) return;
    try {
      _tokenFile().writeAsStringSync(token);
    } catch (e) {
      debugPrint('[AuthService] saveToken error: $e');
    }
  }

  /// Reads the saved token. Returns null if no token is stored.
  static Future<String?> getToken() async {
    if (kIsWeb) return null;
    try {
      final file = _tokenFile();
      if (file.existsSync()) {
        final token = file.readAsStringSync().trim();
        return token.isEmpty ? null : token;
      }
    } catch (e) {
      debugPrint('[AuthService] getToken error: $e');
    }
    return null;
  }

  /// Removes the stored token (logout).
  static Future<void> clearToken() async {
    if (kIsWeb) return;
    try {
      final file = _tokenFile();
      if (file.existsSync()) file.deleteSync();
    } catch (e) {
      debugPrint('[AuthService] clearToken error: $e');
    }
  }

  // ── Private helpers ──────────────────────────────────────────────────────

  static File _tokenFile() {
    // Uses system temp directory — same approach as BookmarkService.
    final dir = Directory.systemTemp;
    return File('${dir.path}/$_tokenFileName');
  }
}
