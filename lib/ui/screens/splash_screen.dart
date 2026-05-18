import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/gold_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            '${AppConstants.backgroundsPath}splashscreen.png',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(color: AppColors.darkBg),
          ),
          Container(color: Colors.black.withValues(alpha: 0.25)),
          // Pulsing teal portal glow centered roughly where the portal sits
          // in splashscreen.png (slightly below screen center).
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.iceTeal.withValues(alpha: 0.3),
                      blurRadius: 60,
                      spreadRadius: 40,
                    ),
                  ],
                ),
              )
                  .animate(onPlay: (c) => c.repeat(reverse: true))
                  .fadeIn(duration: 1200.ms)
                  .scaleXY(
                    begin: 0.85,
                    end: 1.15,
                    duration: 1800.ms,
                    curve: Curves.easeInOut,
                  ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const Spacer(flex: 2),
           
                      
                  const SizedBox(height: 12),
             
                  const Spacer(flex: 3),
                  GoldButton(
                    label: '• PRESS START •',
                    onTap: () => context.go('/select'),
                  )
                      .animate()
                      .fadeIn(delay: 800.ms, duration: 600.ms)
                      .slideY(begin: 0.4, end: 0, duration: 600.ms),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
