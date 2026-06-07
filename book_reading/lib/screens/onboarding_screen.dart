import 'package:flutter/material.dart';
import 'home_screen.dart';

// ─────────────────────────────────────────────────────────────────────────────
// OnboardingScreen – Giới Thiệu Tính Năng
// Logic state: PageView.builder cho Carousel | Sự kiện: Vuốt để lướt xem
// Material Color: Primary Purple, Surface White, On-Surface Black
// ─────────────────────────────────────────────────────────────────────────────

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const _primaryPurple = Color(0xFF7C4DFF);
  static const _surfaceWhite = Color(0xFFFFFFFF);
  static const _bgDark = Color(0xFF0F0F1A);

  late AnimationController _btnController;
  late Animation<double> _btnScale;

  final List<_OnboardingPage> _pages = const [
    _OnboardingPage(
      icon: Icons.menu_book_rounded,
      iconBgStart: Color(0xFF7C4DFF),
      iconBgEnd: Color(0xFF512DA8),
      title: 'Tính Năng',
      subtitle:
          'Tìm bài cộp phỏng thấm hiểu đến từng dòng hàng hàng tiếp',
      tag: 'Đọc sách',
    ),
    _OnboardingPage(
      icon: Icons.bookmark_added_rounded,
      iconBgStart: Color(0xFFE040FB),
      iconBgEnd: Color(0xFF7C4DFF),
      title: 'Giới Thiệu',
      subtitle:
          'Tìm bài cộp và lưu trang yêu thích để không bao giờ mất vị trí đọc của bạn',
      tag: 'Đánh dấu',
    ),
    _OnboardingPage(
      icon: Icons.format_list_bulleted_rounded,
      iconBgStart: Color(0xFF00BCD4),
      iconBgEnd: Color(0xFF7C4DFF),
      title: 'Mục Lục',
      subtitle:
          'Duyệt qua các chương và nhảy đến bất kỳ phần nào bạn muốn đọc',
      tag: 'Điều hướng',
    ),
    _OnboardingPage(
      icon: Icons.night_shelter_rounded,
      iconBgStart: Color(0xFF4CAF50),
      iconBgEnd: Color(0xFF00897B),
      title: 'Trải Nghiệm',
      subtitle:
          'Giao diện tối đẹp mắt giúp bạn đọc thoải mái mọi lúc mọi nơi',
      tag: 'Giao diện',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 140),
      lowerBound: 0.0,
      upperBound: 1.0,
    )..value = 1.0;
    _btnScale = Tween<double>(begin: 0.96, end: 1.0).animate(
      CurvedAnimation(parent: _btnController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _btnController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
  }

  void _goToHome() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const HomeScreen(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
      ),
    );
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _goToHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: Column(
          children: [
            // ── Skip button ──────────────────────────────────────
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 16, right: 20),
                child: TextButton(
                  onPressed: _goToHome,
                  style: TextButton.styleFrom(
                    foregroundColor: _primaryPurple,
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  child: const Text('Bỏ qua'),
                ),
              ),
            ),

            // ── PageView carousel ────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                physics: const BouncingScrollPhysics(),
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _OnboardingPageWidget(page: _pages[index]);
                },
              ),
            ),

            // ── Dot indicators ───────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? _primaryPurple
                        : _primaryPurple.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),

            const SizedBox(height: 32),

            // ── Next / Bắt đầu button ────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: GestureDetector(
                onTapDown: (_) => _btnController.reverse(),
                onTapUp: (_) {
                  _btnController.forward();
                  _nextPage();
                },
                onTapCancel: () => _btnController.forward(),
                child: AnimatedBuilder(
                  animation: _btnScale,
                  builder: (_, child) =>
                      Transform.scale(scale: _btnScale.value, child: child),
                  child: Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF9C6FFF), Color(0xFF7C4DFF)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: _primaryPurple.withOpacity(0.45),
                          blurRadius: 20,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        isLast ? 'Bắt đầu' : 'Tiếp theo',
                        style: const TextStyle(
                          color: _surfaceWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Data model for each onboarding page
// ─────────────────────────────────────────────────────────────────────────────

class _OnboardingPage {
  final IconData icon;
  final Color iconBgStart;
  final Color iconBgEnd;
  final String title;
  final String subtitle;
  final String tag;

  const _OnboardingPage({
    required this.icon,
    required this.iconBgStart,
    required this.iconBgEnd,
    required this.title,
    required this.subtitle,
    required this.tag,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// _OnboardingPageWidget – Single carousel slide
// ─────────────────────────────────────────────────────────────────────────────

class _OnboardingPageWidget extends StatefulWidget {
  final _OnboardingPage page;

  const _OnboardingPageWidget({required this.page});

  @override
  State<_OnboardingPageWidget> createState() => _OnboardingPageWidgetState();
}

class _OnboardingPageWidgetState extends State<_OnboardingPageWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  static const _cardBg = Color(0xFF1A1A2E);
  static const _surfaceWhite = Color(0xFFFFFFFF);

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = widget.page;

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // ── Feature card (mimics image carousel in design) ───
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _cardBg,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: page.iconBgStart.withOpacity(0.25),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: page.iconBgStart.withOpacity(0.12),
                        blurRadius: 32,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Decorative glow blob
                      Positioned(
                        top: -30,
                        right: -30,
                        child: Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                page.iconBgStart.withOpacity(0.18),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -40,
                        left: -20,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                page.iconBgEnd.withOpacity(0.12),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Content
                      Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Icon container
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    page.iconBgStart,
                                    page.iconBgEnd,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(36),
                                boxShadow: [
                                  BoxShadow(
                                    color: page.iconBgStart.withOpacity(0.5),
                                    blurRadius: 32,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Icon(
                                  page.icon,
                                  color: _surfaceWhite,
                                  size: 60,
                                ),
                              ),
                            ),

                            const SizedBox(height: 36),

                            // Tag chip
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(
                                color: page.iconBgStart.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: page.iconBgStart.withOpacity(0.35),
                                ),
                              ),
                              child: Text(
                                page.tag,
                                style: TextStyle(
                                  color: page.iconBgStart,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Feature title
                            Text(
                              page.title,
                              style: const TextStyle(
                                color: _surfaceWhite,
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                              ),
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 14),

                            // Subtitle
                            Text(
                              page.subtitle,
                              style: TextStyle(
                                color: _surfaceWhite.withOpacity(0.6),
                                fontSize: 14,
                                height: 1.6,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
