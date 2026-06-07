import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../screens/detail_screen.dart';

/// A card widget that displays a movie's poster, title, and rating.
/// Tapping the card navigates to the [MovieDetailScreen] for that movie.
class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to detail screen passing the selected movie object
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E2E),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // ── Poster ──────────────────────────────────────────────────────
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Hero(
                tag: 'poster-${movie.id}',
                child: Image.network(
                  movie.posterUrl,
                  width: 100,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => Container(
                    width: 100,
                    height: 150,
                    color: const Color(0xFF313244),
                    child: const Icon(
                      Icons.movie,
                      color: Color(0xFF89B4FA),
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),

            // ── Info ─────────────────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      movie.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Outfit',
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),

                    // Year & duration
                    Text(
                      '${movie.year}  •  ${movie.durationMinutes} min',
                      style: const TextStyle(
                        color: Color(0xFF6C7086),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Genre chips (first two)
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: movie.genres
                          .take(2)
                          .map(
                            (g) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFF313244),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                g,
                                style: const TextStyle(
                                  color: Color(0xFF89B4FA),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 10),

                    // Star rating
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Color(0xFFF9E2AF), size: 16),
                        const SizedBox(width: 4),
                        Text(
                          movie.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Color(0xFFF9E2AF),
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Text(
                          ' / 10',
                          style: TextStyle(
                            color: Color(0xFF6C7086),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Arrow indicator
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF6C7086),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
