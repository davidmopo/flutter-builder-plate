import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import '../../core/theme/app_colors.dart';
import '../../services/storage_service.dart';
import '../../services/auth_service.dart';
import '../auth/login_screen.dart';
import '../home/home_screen.dart';

/// Onboarding screen with introduction slides
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "Welcome to Flutter Builder Plate",
          body:
              "A comprehensive boilerplate for building modern mobile applications with Flutter.",
          image: _buildImage(context, Icons.rocket_launch, AppColors.primary),
          decoration: _getPageDecoration(context),
        ),
        PageViewModel(
          title: "Feature-Rich & Modular",
          body:
              "Pre-configured with authentication, AI integration, notifications, and more.",
          image: _buildImage(context, Icons.widgets, AppColors.accent),
          decoration: _getPageDecoration(context),
        ),
        PageViewModel(
          title: "Beautiful UI Components",
          body:
              "Customizable themes, reusable widgets, and smooth animations out of the box.",
          image: _buildImage(context, Icons.palette, AppColors.info),
          decoration: _getPageDecoration(context),
        ),
        PageViewModel(
          title: "Ready to Build",
          body:
              "Start creating amazing apps with a solid foundation and best practices.",
          image: _buildImage(context, Icons.check_circle, AppColors.success),
          decoration: _getPageDecoration(context),
        ),
      ],
      onDone: () => _onDone(context),
      onSkip: () => _onDone(context),
      showSkipButton: true,
      skip: const Text('Skip', style: TextStyle(fontWeight: FontWeight.w600)),
      next: const Icon(Icons.arrow_forward),
      done: const Text(
        'Get Started',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      dotsDecorator: DotsDecorator(
        size: const Size.square(10.0),
        activeSize: const Size(20.0, 10.0),
        activeColor: AppColors.primary,
        color: AppColors.textSecondary.withOpacity(0.3),
        spacing: const EdgeInsets.symmetric(horizontal: 3.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),
      globalBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
      animationDuration: 300,
      curve: Curves.easeInOut,
    );
  }

  Widget _buildImage(BuildContext context, IconData icon, Color color) {
    return Center(
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 100, color: color),
      ),
    );
  }

  PageDecoration _getPageDecoration(BuildContext context) {
    return PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 28.0,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.textLight
            : AppColors.textPrimary,
      ),
      bodyTextStyle: TextStyle(
        fontSize: 18.0,
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.textLight.withOpacity(0.7)
            : AppColors.textSecondary,
      ),
      imagePadding: const EdgeInsets.only(top: 60),
      pageColor: Theme.of(context).scaffoldBackgroundColor,
      bodyPadding: const EdgeInsets.symmetric(horizontal: 16.0),
      titlePadding: const EdgeInsets.only(top: 40, bottom: 24),
      bodyAlignment: Alignment.center,
      imageAlignment: Alignment.center,
    );
  }

  void _onDone(BuildContext context) async {
    // Mark onboarding as complete
    await StorageService.setOnboardingComplete();

    // Navigate to home screen with fade transition
    if (context.mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const HomeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }
}
