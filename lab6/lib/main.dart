import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ENTRY POINT
// ─────────────────────────────────────────────────────────────────────────────
void main() {
  runApp(const ResponsiveMovieApp());
}

// ─────────────────────────────────────────────────────────────────────────────
// LAB 6.1 – Step 1: Movie Model
// ─────────────────────────────────────────────────────────────────────────────
/// Represents a single movie with the fields needed for browsing & filtering.
class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  const Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// LAB 6.1 – Step 2: Sample Data
// ─────────────────────────────────────────────────────────────────────────────
/// Sample movie catalogue – no API needed.
const List<Movie> allMovies = [
  Movie(
    title: 'Inception',
    year: 2010,
    genres: ['Action', 'Sci-Fi', 'Thriller'],
    posterUrl: 'https://image.tmdb.org/t/p/w500/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg',
    rating: 8.8,
  ),
  Movie(
    title: 'The Dark Knight',
    year: 2008,
    genres: ['Action', 'Crime', 'Drama'],
    posterUrl: 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
    rating: 9.0,
  ),
  Movie(
    title: 'Interstellar',
    year: 2014,
    genres: ['Adventure', 'Drama', 'Sci-Fi'],
    posterUrl: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
    rating: 8.6,
  ),
  Movie(
    title: 'Parasite',
    year: 2019,
    genres: ['Comedy', 'Drama', 'Thriller'],
    posterUrl: 'https://image.tmdb.org/t/p/w500/7IiTTgloROVKhFv5mRbbDFhPgm3.jpg',
    rating: 8.5,
  ),
  Movie(
    title: 'Dune: Part Two',
    year: 2024,
    genres: ['Action', 'Adventure', 'Drama', 'Sci-Fi'],
    posterUrl: 'https://image.tmdb.org/t/p/w500/8b8R8l88Qje9dn9OE8PY05Nxl1X.jpg',
    rating: 8.4,
  ),
  Movie(
    title: 'The Shawshank Redemption',
    year: 1994,
    genres: ['Crime', 'Drama'],
    posterUrl: 'https://image.tmdb.org/t/p/w500/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg',
    rating: 9.3,
  ),
  Movie(
    title: 'Forrest Gump',
    year: 1994,
    genres: ['Comedy', 'Drama', 'Romance'],
    posterUrl: 'https://image.tmdb.org/t/p/w500/arw2vcBveWOVZr6pxd9XTd1TdQa.jpg',
    rating: 8.8,
  ),
  Movie(
    title: 'The Matrix',
    year: 1999,
    genres: ['Action', 'Sci-Fi', 'Thriller'],
    posterUrl: 'https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
    rating: 8.7,
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
// LAB 6.1 – Step 3: Root Application Widget
// ─────────────────────────────────────────────────────────────────────────────
class ResponsiveMovieApp extends StatelessWidget {
  const ResponsiveMovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Browser',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F0F1A),
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1E1E2E),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(color: Color(0xFF8585A8)),
          prefixIconColor: const Color(0xFF8585A8),
        ),
      ),
      home: const GenreScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LAB 6.2 – Step 4-6: Main Genre Screen (Stateful)
// ─────────────────────────────────────────────────────────────────────────────
class GenreScreen extends StatefulWidget {
  const GenreScreen({super.key});

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  // ── State Variables ────────────────────────────────────────────────────────

  /// Lab 6.2 – Search query (Step 4)
  String _searchQuery = '';

  /// Lab 6.2 – Available genres & selected set (Step 5)
  final List<String> _genres = [
    'Action',
    'Adventure',
    'Comedy',
    'Crime',
    'Drama',
    'Romance',
    'Sci-Fi',
    'Thriller',
  ];
  final Set<String> _selectedGenres = {};

  /// Lab 6.2 – Sort option (Step 6)
  String _selectedSort = 'A–Z';
  final List<String> _sortOptions = ['A–Z', 'Z–A', 'Year', 'Rating'];

  // ── Controllers ────────────────────────────────────────────────────────────
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ── Lab 6.3 – Step 7: Filter & Sort Logic ─────────────────────────────────
  List<Movie> get _visibleMovies {
    // 1. Filter by search query (case-insensitive)
    List<Movie> filtered = allMovies.where((m) {
      final matchesSearch =
          m.title.toLowerCase().contains(_searchQuery.toLowerCase());
      // 2. Filter by selected genres (if any)
      final matchesGenre = _selectedGenres.isEmpty ||
          m.genres.any((g) => _selectedGenres.contains(g));
      return matchesSearch && matchesGenre;
    }).toList();

    // 3. Sort
    switch (_selectedSort) {
      case 'A–Z':
        filtered.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'Z–A':
        filtered.sort((a, b) => b.title.compareTo(a.title));
        break;
      case 'Year':
        filtered.sort((a, b) => a.year.compareTo(b.year));
        break;
      case 'Rating':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }

    return filtered;
  }

  // ── Helpers ────────────────────────────────────────────────────────────────
  void _toggleGenre(String genre) {
    setState(() {
      if (_selectedGenres.contains(genre)) {
        _selectedGenres.remove(genre);
      } else {
        _selectedGenres.add(genre);
      }
    });
  }

  void _clearFilters() {
    setState(() {
      _searchQuery = '';
      _searchController.clear();
      _selectedGenres.clear();
      _selectedSort = 'A–Z';
    });
  }

  // ─────────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    // Read screen width with MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth >= 800; // breakpoint: tablet / wide web

    return Scaffold(
      // Lab 6.1 – SafeArea to respect notch / status bar
      body: SafeArea(
        child: isWide
            // ── Wide layout (tablet / web) ─────────────────────────────────
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left sidebar with controls
                  SizedBox(
                    width: 280,
                    child: _buildSidebar(context),
                  ),
                  const VerticalDivider(
                    width: 1,
                    color: Color(0xFF2A2A40),
                  ),
                  // Right area with movie grid
                  Expanded(
                    child: _buildMovieArea(context, isWide: true),
                  ),
                ],
              )
            // ── Narrow layout (phone) ─────────────────────────────────────
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  _buildSearchBar(context),
                  _buildGenreChips(context),
                  _buildSortBar(context),
                  Expanded(
                    child: _buildMovieArea(context, isWide: false),
                  ),
                ],
              ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Widget Builders
  // ─────────────────────────────────────────────────────────────────────────

  /// Tablet sidebar with all controls stacked vertically
  Widget _buildSidebar(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 8),
          _buildSearchBar(context),
          const SizedBox(height: 8),
          _buildGenreChips(context),
          const SizedBox(height: 8),
          _buildSortBar(context),
        ],
      ),
    );
  }

  // ── Lab 6.1: Hero Heading ─────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App brand row
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C63FF), Color(0xFFE040FB)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.movie_filter_rounded,
                    color: Colors.white, size: 18),
              ),
              const SizedBox(width: 8),
              const Text(
                'CineScope',
                style: TextStyle(
                  color: Color(0xFF6C63FF),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Main title
          const Text(
            'Find a Movie',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${_visibleMovies.length} of ${allMovies.length} titles',
            style: const TextStyle(color: Color(0xFF8585A8), fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ── Lab 6.2: Search Bar (Step 4) ──────────────────────────────────────────
  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Search movies…',
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close_rounded,
                      color: Color(0xFF8585A8)),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
        ),
      ),
    );
  }

  // ── Lab 6.2: Genre Chips using Wrap (Step 5) ──────────────────────────────
  Widget _buildGenreChips(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header with badge
          Row(
            children: [
              const Text(
                'Genres',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              if (_selectedGenres.isNotEmpty) ...[
                const SizedBox(width: 8),
                // Badge showing number of selected genres (Bonus)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6C63FF), Color(0xFFE040FB)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_selectedGenres.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              // Bonus: Clear filters button
              if (_selectedGenres.isNotEmpty || _searchQuery.isNotEmpty)
                TextButton(
                  onPressed: _clearFilters,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Clear all',
                    style: TextStyle(
                      color: Color(0xFF6C63FF),
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          // Wrap ensures chips flow to the next line on small screens
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _genres.map((genre) {
              final isSelected = _selectedGenres.contains(genre);
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: GestureDetector(
                  onTap: () => _toggleGenre(genre),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [Color(0xFF6C63FF), Color(0xFFE040FB)],
                            )
                          : null,
                      color: isSelected ? null : const Color(0xFF1E1E2E),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : const Color(0xFF3A3A55),
                      ),
                    ),
                    child: Text(
                      genre,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFFBBBBDD),
                        fontSize: 13,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ── Lab 6.2: Sort Dropdown (Step 6) ───────────────────────────────────────
  Widget _buildSortBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.sort_rounded, color: Color(0xFF8585A8), size: 18),
          const SizedBox(width: 8),
          const Text(
            'Sort by:',
            style: TextStyle(color: Color(0xFF8585A8), fontSize: 13),
          ),
          const SizedBox(width: 10),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2E),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF3A3A55)),
            ),
            child: DropdownButton<String>(
              value: _selectedSort,
              dropdownColor: const Color(0xFF1E1E2E),
              style: const TextStyle(color: Colors.white, fontSize: 13),
              underline: const SizedBox(),
              icon: const Icon(Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFF8585A8), size: 18),
              items: _sortOptions.map((opt) {
                return DropdownMenuItem<String>(
                  value: opt,
                  child: Text(opt),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) setState(() => _selectedSort = value);
              },
            ),
          ),
        ],
      ),
    );
  }

  // ── Lab 6.3: Responsive Movie Area (Step 8) ───────────────────────────────
  Widget _buildMovieArea(BuildContext context, {required bool isWide}) {
    final movies = _visibleMovies;

    if (movies.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.movie_outlined,
                color: Color(0xFF3A3A55), size: 64),
            const SizedBox(height: 16),
            const Text(
              'No movies found',
              style: TextStyle(color: Color(0xFF8585A8), fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _clearFilters,
              child: const Text(
                'Clear filters',
                style: TextStyle(color: Color(0xFF6C63FF)),
              ),
            ),
          ],
        ),
      );
    }

    // LayoutBuilder decides between single-column list and 2-column grid
    return LayoutBuilder(
      builder: (context, constraints) {
        final useGrid = constraints.maxWidth >= 800 || isWide;

        if (useGrid) {
          // Two-column grid for wide screens
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.72,
            ),
            itemCount: movies.length,
            itemBuilder: (ctx, i) => _MovieCard(movie: movies[i]),
          );
        } else {
          // Single-column list for narrow screens
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: movies.length,
            itemBuilder: (ctx, i) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _MovieListTile(movie: movies[i]),
            ),
          );
        }
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Movie Card Widget – used in the Grid (wide screens)
// ─────────────────────────────────────────────────────────────────────────────
class _MovieCard extends StatelessWidget {
  final Movie movie;

  const _MovieCard({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A40)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Poster with rating badge overlay
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  movie.posterUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (ctx, child, progress) {
                    if (progress == null) return child;
                    return Container(
                      color: const Color(0xFF1E1E2E),
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Color(0xFF6C63FF),
                        ),
                      ),
                    );
                  },
                  errorBuilder: (ctx, error, stack) => Container(
                    color: const Color(0xFF1E1E2E),
                    child: const Icon(Icons.broken_image_outlined,
                        color: Color(0xFF3A3A55), size: 40),
                  ),
                ),
                // Gradient overlay at bottom
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 60,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Color(0xFF1A1A2E), Colors.transparent],
                      ),
                    ),
                  ),
                ),
                // Rating badge (Bonus)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Color(0xFFFFC107), size: 12),
                        const SizedBox(width: 3),
                        Text(
                          movie.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Movie info
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded,
                        color: Color(0xFF8585A8), size: 11),
                    const SizedBox(width: 4),
                    Text(
                      '${movie.year}',
                      style: const TextStyle(
                          color: Color(0xFF8585A8), fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                // Genre tags
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: movie.genres.take(2).map((g) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        g,
                        style: const TextStyle(
                          color: Color(0xFF9B98F5),
                          fontSize: 10,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Movie List Tile Widget – used in the ListView (narrow/phone screens)
// ─────────────────────────────────────────────────────────────────────────────
class _MovieListTile extends StatelessWidget {
  final Movie movie;

  const _MovieListTile({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF2A2A40)),
      ),
      child: Row(
        children: [
          // Poster thumbnail
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              bottomLeft: Radius.circular(14),
            ),
            child: Image.network(
              movie.posterUrl,
              width: 85,
              height: 120,
              fit: BoxFit.cover,
              loadingBuilder: (ctx, child, progress) {
                if (progress == null) return child;
                return Container(
                  width: 85,
                  height: 120,
                  color: const Color(0xFF1E1E2E),
                  child: const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFF6C63FF),
                    ),
                  ),
                );
              },
              errorBuilder: (ctx, err, stack) => Container(
                width: 85,
                height: 120,
                color: const Color(0xFF1E1E2E),
                child: const Icon(Icons.broken_image_outlined,
                    color: Color(0xFF3A3A55)),
              ),
            ),
          ),
          // Movie details
          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Year & rating row
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded,
                          color: Color(0xFF8585A8), size: 12),
                      const SizedBox(width: 4),
                      Text(
                        '${movie.year}',
                        style: const TextStyle(
                            color: Color(0xFF8585A8), fontSize: 12),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.star_rounded,
                          color: Color(0xFFFFC107), size: 13),
                      const SizedBox(width: 3),
                      Text(
                        movie.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Color(0xFFFFC107),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Genre chips
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: movie.genres.map((g) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6C63FF).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: const Color(0xFF6C63FF).withValues(alpha: 0.4),
                          ),
                        ),
                        child: Text(
                          g,
                          style: const TextStyle(
                            color: Color(0xFF9B98F5),
                            fontSize: 11,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
