import 'package:flutter/material.dart';
import '../models/movie.dart';

/// The Movie Detail Screen showing full information about a selected [movie].
///
/// Features:
///   • Hero banner (Stack + Image.network + gradient overlay)
///   • Title & genre chips
///   • Overview text
///   • Favorite / Rate / Share action buttons (with state toggle for Favorite)
///   • Trailer list with thumbnails
class MovieDetailScreen extends StatefulWidget {
  /// The movie whose details will be displayed.
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  // ── Local UI state ──────────────────────────────────────────────────────────

  /// Whether the user has marked this movie as a favourite.
  bool _isFavorite = false;

  /// User's personal rating (0 = not yet rated).
  int _userRating = 0;

  // ── Helpers ─────────────────────────────────────────────────────────────────

  /// Toggles the favourite state and shows a snack bar feedback.
  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite
              ? '${widget.movie.title} added to Favorites ❤️'
              : '${widget.movie.title} removed from Favorites',
        ),
        backgroundColor: const Color(0xFF313244),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Opens a rating bottom sheet.
  void _showRatingSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF6C7086),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Rate this Movie',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Outfit',
                ),
              ),
              const SizedBox(height: 20),
              // Star row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(10, (i) {
                  final starIndex = i + 1;
                  return GestureDetector(
                    onTap: () {
                      setSheetState(() => _userRating = starIndex);
                      setState(() => _userRating = starIndex);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        starIndex <= _userRating
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        color: const Color(0xFFF9E2AF),
                        size: 28,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),
              Text(
                _userRating == 0
                    ? 'Tap a star to rate'
                    : 'Your rating: $_userRating / 10',
                style: const TextStyle(color: Color(0xFF6C7086), fontSize: 13),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF89B4FA),
                    foregroundColor: const Color(0xFF11111B),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    if (_userRating > 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              'You rated "${widget.movie.title}" $_userRating/10 ⭐'),
                          backgroundColor: const Color(0xFF313244),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'Submit Rating',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Simulates sharing the movie (shows a snack bar).
  void _shareMovie() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing "${widget.movie.title}"… 📤'),
        backgroundColor: const Color(0xFF313244),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ── Build ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;

    return Scaffold(
      backgroundColor: const Color(0xFF11111B),
      body: CustomScrollView(
        slivers: [
          // ── 1. Hero Banner ─────────────────────────────────────────────────
          SliverToBoxAdapter(child: _buildHeroBanner(movie)),

          // ── 2. Title & Genres ──────────────────────────────────────────────
          SliverToBoxAdapter(child: _buildTitleSection(movie)),

          // ── 3. Overview ────────────────────────────────────────────────────
          SliverToBoxAdapter(child: _buildOverview(movie)),

          // ── 4. Action Buttons ──────────────────────────────────────────────
          SliverToBoxAdapter(child: _buildActionButtons()),

          // ── 5. Trailers ────────────────────────────────────────────────────
          SliverToBoxAdapter(child: _buildTrailerHeader()),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => _TrailerTile(trailer: movie.trailers[i]),
              childCount: movie.trailers.length,
            ),
          ),

          // Bottom padding
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }

  // ── Section builders ─────────────────────────────────────────────────────────

  /// Builds the hero banner: backdrop image + gradient + back button + rating badge.
  Widget _buildHeroBanner(Movie movie) {
    return Stack(
      children: [
        // Backdrop image with Hero animation
        Hero(
          tag: 'poster-${movie.id}',
          child: SizedBox(
            height: 320,
            width: double.infinity,
            child: Image.network(
              movie.backdropUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(
                height: 320,
                color: const Color(0xFF1E1E2E),
                child: const Center(
                  child: Icon(Icons.movie, color: Color(0xFF89B4FA), size: 64),
                ),
              ),
            ),
          ),
        ),

        // Dark gradient overlay (bottom-to-top)
        Positioned.fill(
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.4, 1.0],
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  Color(0xFF11111B),
                ],
              ),
            ),
          ),
        ),

        // Left-side dark gradient (for back button readability)
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.black.withValues(alpha: 0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // Back button
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Material(
              color: Colors.black.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(50),
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: () => Navigator.pop(context),
                child: const Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 20),
                ),
              ),
            ),
          ),
        ),

        // Rating badge (top-right)
        Positioned(
          top: MediaQuery.of(context).padding.top + 12,
          right: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: const Color(0xFFF9E2AF).withValues(alpha: 0.4), width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded,
                    color: Color(0xFFF9E2AF), size: 14),
                const SizedBox(width: 4),
                Text(
                  movie.rating.toStringAsFixed(1),
                  style: const TextStyle(
                    color: Color(0xFFF9E2AF),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the title, meta info row, and genre chips section.
  Widget _buildTitleSection(Movie movie) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Movie title
          Text(
            movie.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              fontFamily: 'Outfit',
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),

          // Year, duration, user rating
          Row(
            children: [
              const Icon(Icons.calendar_today_rounded,
                  color: Color(0xFF6C7086), size: 13),
              const SizedBox(width: 4),
              Text(
                '${movie.year}',
                style: const TextStyle(
                    color: Color(0xFF6C7086), fontSize: 13),
              ),
              _dot(),
              const Icon(Icons.schedule_rounded,
                  color: Color(0xFF6C7086), size: 13),
              const SizedBox(width: 4),
              Text(
                '${movie.durationMinutes} min',
                style: const TextStyle(
                    color: Color(0xFF6C7086), fontSize: 13),
              ),
              if (_userRating > 0) ...[
                _dot(),
                const Icon(Icons.star_rounded,
                    color: Color(0xFFCBA6F7), size: 13),
                const SizedBox(width: 4),
                Text(
                  'Your: $_userRating/10',
                  style: const TextStyle(
                      color: Color(0xFFCBA6F7), fontSize: 13),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),

          // Genre chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: movie.genres
                .map(
                  (genre) => Chip(
                    label: Text(genre),
                    labelStyle: const TextStyle(
                      color: Color(0xFF89B4FA),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: const Color(0xFF89B4FA).withValues(alpha: 0.15),
                    side: BorderSide(
                        color: const Color(0xFF89B4FA).withValues(alpha: 0.3)),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    visualDensity: VisualDensity.compact,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  /// Builds the overview text section.
  Widget _buildOverview(Movie movie) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Overview',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'Outfit',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            movie.overview,
            style: const TextStyle(
              color: Color(0xFFBAC2DE),
              fontSize: 14,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the three action buttons: Favorite, Rate, Share.
  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Row(
        children: [
          // Favorite button
          Expanded(
            child: _ActionButton(
              icon: _isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              label: _isFavorite ? 'Favorited' : 'Favorite',
              color: _isFavorite
                  ? const Color(0xFFF38BA8)
                  : const Color(0xFF6C7086),
              onTap: _toggleFavorite,
            ),
          ),
          const SizedBox(width: 12),

          // Rate button
          Expanded(
            child: _ActionButton(
              icon: _userRating > 0
                  ? Icons.star_rounded
                  : Icons.star_border_rounded,
              label: _userRating > 0 ? 'Rated $_userRating' : 'Rate',
              color: _userRating > 0
                  ? const Color(0xFFF9E2AF)
                  : const Color(0xFF6C7086),
              onTap: _showRatingSheet,
            ),
          ),
          const SizedBox(width: 12),

          // Share button
          Expanded(
            child: _ActionButton(
              icon: Icons.share_rounded,
              label: 'Share',
              color: const Color(0xFFA6E3A1),
              onTap: _shareMovie,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the "Trailers" section header.
  Widget _buildTrailerHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 28, 20, 12),
      child: Text(
        'Trailers',
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          fontFamily: 'Outfit',
        ),
      ),
    );
  }

  /// Small dot separator used in the meta info row.
  Widget _dot() => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 6),
        child: Text('•', style: TextStyle(color: Color(0xFF6C7086))),
      );
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

/// A tappable action button with an icon, label, and accent color.
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A single row in the trailer list showing the thumbnail, name, and type.
class _TrailerTile extends StatelessWidget {
  final dynamic trailer; // Trailer model

  const _TrailerTile({required this.trailer});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              bottomLeft: Radius.circular(14),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.network(
                  trailer.thumbnailUrl,
                  width: 120,
                  height: 72,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => Container(
                    width: 120,
                    height: 72,
                    color: const Color(0xFF313244),
                    child: const Icon(Icons.play_circle_outline_rounded,
                        color: Color(0xFF89B4FA), size: 36),
                  ),
                ),
                // Play button overlay
                Container(
                  width: 120,
                  height: 72,
                  color: Colors.black.withValues(alpha: 0.35),
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow_rounded,
                      color: Color(0xFF11111B), size: 20),
                ),
              ],
            ),
          ),

          // Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    trailer.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF89B4FA).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      trailer.type,
                      style: const TextStyle(
                        color: Color(0xFF89B4FA),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Arrow
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.open_in_new_rounded,
                color: Color(0xFF6C7086), size: 16),
          ),
        ],
      ),
    );
  }
}
