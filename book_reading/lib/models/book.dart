// ─────────────────────────────────────────────────────────────────────────────
// Models: Book, Chapter, Bookmark
// ─────────────────────────────────────────────────────────────────────────────

class Chapter {
  final int index;
  final String title;
  final String content;

  const Chapter({
    required this.index,
    required this.title,
    required this.content,
  });
}

class Book {
  final String id;
  final String title;
  final String author;
  final String genre;
  final String description;
  final String coverEmoji;
  final List<String> coverColors; // gradient colors
  final List<Chapter> chapters;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.description,
    required this.coverEmoji,
    required this.coverColors,
    required this.chapters,
  });

  int get totalChapters => chapters.length;
}

class Bookmark {
  final String bookId;
  final int chapterIndex;
  final String bookTitle;
  final String chapterTitle;
  final DateTime savedAt;

  const Bookmark({
    required this.bookId,
    required this.chapterIndex,
    required this.bookTitle,
    required this.chapterTitle,
    required this.savedAt,
  });

  String toStorageKey() => '$bookId:$chapterIndex';

  Map<String, dynamic> toJson() => {
        'bookId': bookId,
        'chapterIndex': chapterIndex,
        'bookTitle': bookTitle,
        'chapterTitle': chapterTitle,
        'savedAt': savedAt.toIso8601String(),
      };

  factory Bookmark.fromJson(Map<String, dynamic> json) => Bookmark(
        bookId: json['bookId'] as String,
        chapterIndex: json['chapterIndex'] as int,
        bookTitle: json['bookTitle'] as String,
        chapterTitle: json['chapterTitle'] as String,
        savedAt: DateTime.parse(json['savedAt'] as String),
      );
}
