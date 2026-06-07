import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import '../models/book.dart';

// ─────────────────────────────────────────────────────────────────────────────
// BookmarkService
// ─────────────────────────────────────────────────────────────────────────────
// Uses dart:io + dart:convert (both built-in, zero third-party dependencies).
// Data is stored in the system temp directory for simplicity. On Android/iOS
// use getApplicationDocumentsDirectory from path_provider if needed.
// ─────────────────────────────────────────────────────────────────────────────

class BookmarkService {
  BookmarkService._();
  static final _instance = BookmarkService._();

  final List<Bookmark> _bookmarks = [];
  bool _loaded = false;

  // ── Static convenience API ───────────────────────────────────────────────

  static Future<List<Bookmark>> getBookmarks() async {
    await _instance._ensureLoaded();
    final list = List<Bookmark>.from(_instance._bookmarks);
    list.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    return list;
  }

  static Future<bool> isBookmarked(String bookId, int chapterIndex) async {
    await _instance._ensureLoaded();
    return _instance._bookmarks
        .any((b) => b.bookId == bookId && b.chapterIndex == chapterIndex);
  }

  /// Returns true if bookmark was ADDED, false if it was REMOVED.
  static Future<bool> toggleBookmark(Bookmark bookmark) async {
    await _instance._ensureLoaded();
    final idx = _instance._bookmarks.indexWhere(
      (b) =>
          b.bookId == bookmark.bookId &&
          b.chapterIndex == bookmark.chapterIndex,
    );
    if (idx >= 0) {
      _instance._bookmarks.removeAt(idx);
      _instance._save();
      return false;
    } else {
      _instance._bookmarks.add(bookmark);
      _instance._save();
      return true;
    }
  }

  static Future<void> removeBookmark(String bookId, int chapterIndex) async {
    await _instance._ensureLoaded();
    _instance._bookmarks.removeWhere(
      (b) => b.bookId == bookId && b.chapterIndex == chapterIndex,
    );
    _instance._save();
  }

  static Future<void> clearAll() async {
    await _instance._ensureLoaded();
    _instance._bookmarks.clear();
    _instance._save();
  }

  // ── Private helpers ──────────────────────────────────────────────────────

  Future<void> _ensureLoaded() async {
    if (_loaded) return;
    _loaded = true;
    if (kIsWeb) return; // skip file I/O on web
    try {
      final file = _bookmarkFile();
      if (file.existsSync()) {
        final raw = file.readAsStringSync();
        final list = json.decode(raw) as List<dynamic>;
        _bookmarks.addAll(
          list.map((e) => Bookmark.fromJson(e as Map<String, dynamic>)),
        );
      }
    } catch (_) {
      // Corrupt/missing file — start fresh
    }
  }

  void _save() {
    if (kIsWeb) return;
    try {
      final file = _bookmarkFile();
      file.writeAsStringSync(
        json.encode(_bookmarks.map((b) => b.toJson()).toList()),
      );
    } catch (_) {
      // Ignore write errors
    }
  }

  File _bookmarkFile() {
    // Use system temp as fallback (works cross-platform without path_provider)
    final dir = Directory.systemTemp;
    return File('${dir.path}/book_reading_bookmarks.json');
  }
}
