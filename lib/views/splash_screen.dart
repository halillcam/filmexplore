import 'package:filmexplore/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  final bool languageSelected;
  final bool categoriesSelected;
  final bool hasSeenOnboarding;

  const SplashScreen({
    super.key,
    required this.languageSelected,
    required this.categoriesSelected,
    required this.hasSeenOnboarding,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Animasyon controller'ı
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Fade animasyonu
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    // Scale animasyonu
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    // Animasyonu başlat
    _animationController.forward();

    // 2 saniye sonra yönlendir (daha hızlı)
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _navigateToNextScreen();
      }
    });
  }

  void _navigateToNextScreen() {
    // Yeni flow: Language -> Onboarding -> Category -> Main
    if (!widget.languageSelected) {
      // Dil seçilmedi
      Get.offAllNamed('/language');
    } else if (!widget.hasSeenOnboarding) {
      // Dil seçildi, onboarding gösterilmedi
      Get.offAllNamed('/onboarding');
    } else if (!widget.categoriesSelected) {
      // Dil ve onboarding tamamlandı, kategori seçilmedi
      Get.offAllNamed('/category');
    } else {
      // Tümü tamamlandı
      Get.offAllNamed('/main');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProjectColors.scaffoldBgColor,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ProjectColors.scaffoldBgColor,
              ProjectColors.surface,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Image.asset(
                  'assets/filmexplore_logo.png',
                  width: 200,
                  height: 200,
                ),
              ),
            ),

            const SizedBox(height: 40),

            // CircularProgressIndicator
            FadeTransition(
              opacity: _fadeAnimation,
              child: SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    ProjectColors.primary,
                  ),
                  strokeWidth: 3.5,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Loading yazısı
            FadeTransition(
              opacity: _fadeAnimation,
              child: Text(
                'Loading...',
                style: TextStyle(
                  color: ProjectColors.textSecondary,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
