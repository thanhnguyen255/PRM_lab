import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import '../services/auth_service.dart';

// ─────────────────────────────────────────────────────────────────────────────
// SplashScreen – Khởi Động
// Logic: Tự động kích hoạt → Kiểm tra Token cục bộ → Chuyển hướng màn hình
// ─────────────────────────────────────────────────────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _progressController;
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<double> _progressValue;

  // Primary Purple palette (Material Color: Primary Purple, Surface White, On-Surface Black)
  static const _primaryPurple = Color(0xFF7C4DFF);
  static const _surfaceWhite = Color(0xFFFFFFFF);
  static const _bgDark = Color(0xFF0F0F1A);

  @override
  void initState() {
    super.initState();

    // Logo animation: scale + fade in
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    // Progress spinner (indeterminate feel via repeating)
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
    _progressValue = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );

    _logoController.forward();
    _startNavigation();
  }

  Future<void> _startNavigation() async {
    // Wait for logo animation + token check
    await Future.delayed(const Duration(milliseconds: 2200));
    if (!mounted) return;

    final token = await AuthService.getToken();

    if (!mounted) return;
    if (token != null && token.isNotEmpty) {
      // Token valid → go directly to Home
      Navigator.pushReplacement(
        context,
        _buildRoute(const HomeScreen()),
      );
    } else {
      // No token → go to Login
      Navigator.pushReplacement(
        context,
        _buildRoute(const LoginScreen()),
      );
    }
  }

  Route _buildRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionDuration: const Duration(milliseconds: 500),
      transitionsBuilder: (_, animation, __, child) => FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ── Logo ──────────────────────────────────────────
            FadeTransition(
              opacity: _logoFade,
              child: ScaleTransition(
                scale: _logoScale,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: _primaryPurple,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: _primaryPurple.withOpacity(0.45),
                        blurRadius: 40,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.auto_stories_rounded,
                      color: _surfaceWhite,
                      size: 52,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // ── App Name ─────────────────────────────────────
            FadeTransition(
              opacity: _logoFade,
              child: const Text(
                'Đọc Sách',
                style: TextStyle(
                  color: _surfaceWhite,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),

            const SizedBox(height: 56),

            // ── Circular progress indicator ───────────────────
            SizedBox(
              width: 36,
              height: 36,
              child: AnimatedBuilder(
                animation: _progressValue,
                builder: (_, __) => CircularProgressIndicator(
                  value: null,
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    _primaryPurple,
                  ),
                  backgroundColor: _primaryPurple.withOpacity(0.15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
