/// Data model for a Trailer linked to a Movie.
class Trailer {
  final String id;
  final String name;
  final String youtubeKey; // YouTube video key (e.g., "dQw4w9WgXcQ")
  final String type; // e.g., "Trailer", "Teaser", "Clip"

  const Trailer({
    required this.id,
    required this.name,
    required this.youtubeKey,
    required this.type,
  });

  /// Thumbnail URL derived from the YouTube key.
  String get thumbnailUrl =>
      'https://img.youtube.com/vi/$youtubeKey/hqdefault.jpg';
}

/// Data model representing a Movie entity.
class Movie {
  final int id;
  final String title;
  final String posterUrl;  // Full URL to movie poster image
  final String backdropUrl; // Full URL to backdrop/banner image
  final String overview;
  final List<String> genres;
  final double rating;       // IMDb-style rating out of 10
  final int year;
  final int durationMinutes;
  final List<Trailer> trailers;

  const Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.backdropUrl,
    required this.overview,
    required this.genres,
    required this.rating,
    required this.year,
    required this.durationMinutes,
    required this.trailers,
  });
}
