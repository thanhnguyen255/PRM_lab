import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/book.dart';
import '../services/bookmark_service.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ReadingScreen – Màn hình đọc sách
// ─────────────────────────────────────────────────────────────────────────────

class ReadingScreen extends StatefulWidget {
  final Book book;
  final int initialChapterIndex;

  const ReadingScreen({
    super.key,
    required this.book,
    required this.initialChapterIndex,
  });

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen>
    with TickerProviderStateMixin {
  late int _currentChapterIndex;
  late PageController _pageController;
  bool _isBookmarked = false;
  bool _showUI = true;
  double _fontSize = 16.0;
  bool _isDarkMode = true;

  // Animation for bookmark
  late AnimationController _bookmarkAnimController;
  late Animation<double> _bookmarkScaleAnim;

  // Animation for page transition
  late AnimationController _contentFadeController;
  late Animation<double> _contentFadeAnim;

  @override
  void initState() {
    super.initState();
    _currentChapterIndex = widget.initialChapterIndex;
    _pageController = PageController(initialPage: _currentChapterIndex);

    _bookmarkAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _bookmarkScaleAnim = Tween<double>(begin: 1.0, end: 1.4).animate(
      CurvedAnimation(
          parent: _bookmarkAnimController, curve: Curves.elasticOut),
    );

    _contentFadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    )..value = 1.0;
    _contentFadeAnim = _contentFadeController;

    _loadBookmarkStatus();
  }

  Future<void> _loadBookmarkStatus() async {
    final isMarked = await BookmarkService.isBookmarked(
      widget.book.id,
      _currentChapterIndex,
    );
    if (mounted) setState(() => _isBookmarked = isMarked);
  }

  Future<void> _toggleBookmark() async {
    HapticFeedback.mediumImpact();
    final chapter = widget.book.chapters[_currentChapterIndex];
    final bookmark = Bookmark(
      bookId: widget.book.id,
      chapterIndex: _currentChapterIndex,
      bookTitle: widget.book.title,
      chapterTitle: chapter.title,
      savedAt: DateTime.now(),
    );

    final wasAdded = await BookmarkService.toggleBookmark(bookmark);

    if (mounted) {
      setState(() => _isBookmarked = wasAdded);
      _bookmarkAnimController.forward().then((_) {
        _bookmarkAnimController.reverse();
      });

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            wasAdded
                ? '📖 Đã thêm bookmark: ${chapter.title}'
                : '🗑️ Đã xóa bookmark',
          ),
          backgroundColor:
              wasAdded ? const Color(0xFF2E7D32) : const Color(0xFF6D4C41),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _navigateToChapter(int index) async {
    if (index < 0 || index >= widget.book.chapters.length) return;
    await _contentFadeController.reverse();
    setState(() => _currentChapterIndex = index);
    await _loadBookmarkStatus();
    await _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    _contentFadeController.forward();
  }

  void _showChapterPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                'Chọn chương',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.book.chapters.length,
                itemBuilder: (ctx, i) {
                  final chapter = widget.book.chapters[i];
                  final isCurrent = i == _currentChapterIndex;
                  return ListTile(
                    leading: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? const Color(0xFF7C4DFF).withOpacity(0.3)
                            : Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${i + 1}',
                          style: TextStyle(
                            color: isCurrent
                                ? const Color(0xFF7C4DFF)
                                : Colors.white54,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      chapter.title,
                      style: TextStyle(
                        color: isCurrent ? Colors.white : Colors.white70,
                        fontWeight: isCurrent
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: 14,
                      ),
                    ),
                    trailing: isCurrent
                        ? const Icon(Icons.check_rounded,
                            color: Color(0xFF7C4DFF), size: 18)
                        : null,
                    onTap: () {
                      Navigator.pop(ctx);
                      _navigateToChapter(i);
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  void _showSettingsPanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) => Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(bottom: 20),
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const Text(
                  'Cài đặt đọc sách',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                // Font size
                const Text(
                  'Cỡ chữ',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    const Text('A',
                        style: TextStyle(color: Colors.white54, fontSize: 13)),
                    Expanded(
                      child: Slider(
                        value: _fontSize,
                        min: 12,
                        max: 24,
                        divisions: 6,
                        activeColor: const Color(0xFF7C4DFF),
                        inactiveColor: Colors.white12,
                        onChanged: (val) {
                          setModalState(() {});
                          setState(() => _fontSize = val);
                        },
                      ),
                    ),
                    const Text('A',
                        style: TextStyle(color: Colors.white, fontSize: 20)),
                  ],
                ),
                const SizedBox(height: 16),
                // Dark / Light mode
                Row(
                  children: [
                    const Text(
                      'Nền tối',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const Spacer(),
                    Switch(
                      value: _isDarkMode,
                      activeColor: const Color(0xFF7C4DFF),
                      onChanged: (val) {
                        setModalState(() {});
                        setState(() => _isDarkMode = val);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  Color get _bgColor =>
      _isDarkMode ? const Color(0xFF0F0F1A) : const Color(0xFFFFF8F0);

  Color get _textColor =>
      _isDarkMode ? const Color(0xFFE0E0FF) : const Color(0xFF2D1B00);

  Color get _appBarColor =>
      _isDarkMode ? const Color(0xFF1A1A2E) : const Color(0xFFF5ECD0);

  @override
  void dispose() {
    _pageController.dispose();
    _bookmarkAnimController.dispose();
    _contentFadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chapter = widget.book.chapters[_currentChapterIndex];
    final progress = (_currentChapterIndex + 1) / widget.book.totalChapters;

    return Scaffold(
      backgroundColor: _bgColor,
      body: GestureDetector(
        onTap: () => setState(() => _showUI = !_showUI),
        child: Stack(
          children: [
            // ── Content ──────────────────────────────────
            FadeTransition(
              opacity: _contentFadeAnim,
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.book.chapters.length,
                itemBuilder: (_, index) {
                  return _ChapterContent(
                    chapter: widget.book.chapters[index],
                    fontSize: _fontSize,
                    textColor: _textColor,
                    bgColor: _bgColor,
                  );
                },
              ),
            ),

            // ── Top Bar ───────────────────────────────────
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              top: _showUI ? 0 : -120,
              left: 0,
              right: 0,
              child: _TopBar(
                book: widget.book,
                chapter: chapter,
                isBookmarked: _isBookmarked,
                bookmarkScaleAnim: _bookmarkScaleAnim,
                appBarColor: _appBarColor,
                textColor: _textColor,
                onBack: () => Navigator.pop(context),
                onBookmark: _toggleBookmark,
                onSettings: _showSettingsPanel,
                onChapterList: _showChapterPicker,
              ),
            ),

            // ── Bottom Navigation Bar ─────────────────────
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              bottom: _showUI ? 0 : -120,
              left: 0,
              right: 0,
              child: _BottomNavBar(
                currentIndex: _currentChapterIndex,
                total: widget.book.totalChapters,
                progress: progress,
                appBarColor: _appBarColor,
                textColor: _textColor,
                accentColor: const Color(0xFF7C4DFF),
                onPrev: () => _navigateToChapter(_currentChapterIndex - 1),
                onNext: () => _navigateToChapter(_currentChapterIndex + 1),
                onChapterList: _showChapterPicker,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _ChapterContent – scrollable reading area
// ─────────────────────────────────────────────────────────────────────────────

class _ChapterContent extends StatelessWidget {
  final Chapter chapter;
  final double fontSize;
  final Color textColor;
  final Color bgColor;

  const _ChapterContent({
    required this.chapter,
    required this.fontSize,
    required this.textColor,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 120, 24, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chapter title
          Text(
            chapter.title,
            style: TextStyle(
              color: textColor,
              fontSize: fontSize + 4,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 3,
            width: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF7C4DFF),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          // Chapter content
          Text(
            chapter.content.trim(),
            style: TextStyle(
              color: textColor.withOpacity(0.85),
              fontSize: fontSize,
              height: 1.8,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _TopBar Widget
// ─────────────────────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  final Book book;
  final Chapter chapter;
  final bool isBookmarked;
  final Animation<double> bookmarkScaleAnim;
  final Color appBarColor;
  final Color textColor;
  final VoidCallback onBack;
  final VoidCallback onBookmark;
  final VoidCallback onSettings;
  final VoidCallback onChapterList;

  const _TopBar({
    required this.book,
    required this.chapter,
    required this.isBookmarked,
    required this.bookmarkScaleAnim,
    required this.appBarColor,
    required this.textColor,
    required this.onBack,
    required this.onBookmark,
    required this.onSettings,
    required this.onChapterList,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appBarColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded,
                    color: textColor, size: 20),
                onPressed: onBack,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      book.title,
                      style: TextStyle(
                        color: textColor.withOpacity(0.6),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      chapter.title,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              // Chapter list
              IconButton(
                icon: Icon(Icons.format_list_bulleted_rounded,
                    color: textColor, size: 20),
                onPressed: onChapterList,
              ),
              // Settings
              IconButton(
                icon: Icon(Icons.text_fields_rounded,
                    color: textColor, size: 20),
                onPressed: onSettings,
              ),
              // Bookmark button
              ScaleTransition(
                scale: bookmarkScaleAnim,
                child: IconButton(
                  icon: Icon(
                    isBookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isBookmarked
                        ? const Color(0xFFFFD700)
                        : textColor,
                    size: 24,
                  ),
                  onPressed: onBookmark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _BottomNavBar Widget
// ─────────────────────────────────────────────────────────────────────────────

class _BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final int total;
  final double progress;
  final Color appBarColor;
  final Color textColor;
  final Color accentColor;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onChapterList;

  const _BottomNavBar({
    required this.currentIndex,
    required this.total,
    required this.progress,
    required this.appBarColor,
    required this.textColor,
    required this.accentColor,
    required this.onPrev,
    required this.onNext,
    required this.onChapterList,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appBarColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Progress bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      'Chương ${currentIndex + 1}/$total',
                      style: TextStyle(
                        color: textColor.withOpacity(0.5),
                        fontSize: 11,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${(progress * 100).round()}%',
                      style: TextStyle(
                        color: accentColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: textColor.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                    minHeight: 3,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // Navigation buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _NavButton(
                    icon: Icons.skip_previous_rounded,
                    label: 'Trước',
                    onTap: currentIndex > 0 ? onPrev : null,
                    textColor: textColor,
                    accentColor: accentColor,
                  ),
                  GestureDetector(
                    onTap: onChapterList,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.menu_book_rounded,
                              color: accentColor, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'Mục lục',
                            style: TextStyle(
                              color: accentColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  _NavButton(
                    icon: Icons.skip_next_rounded,
                    label: 'Sau',
                    onTap: currentIndex < total - 1 ? onNext : null,
                    textColor: textColor,
                    accentColor: accentColor,
                    iconRight: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color textColor;
  final Color accentColor;
  final bool iconRight;

  const _NavButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.textColor,
    required this.accentColor,
    this.iconRight = false,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onTap != null;
    final color = isEnabled ? textColor : textColor.withOpacity(0.25);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: iconRight
              ? [
                  Text(label,
                      style: TextStyle(
                          color: color,
                          fontSize: 13,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(width: 4),
                  Icon(icon, color: color, size: 20),
                ]
              : [
                  Icon(icon, color: color, size: 20),
                  const SizedBox(width: 4),
                  Text(label,
                      style: TextStyle(
                          color: color,
                          fontSize: 13,
                          fontWeight: FontWeight.w500)),
                ],
        ),
      ),
    );
  }
}
