import 'dart:ui';

import 'package:animate_gradient/animate_gradient.dart';

import '../../../../../common_libs.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimateGradient(
      primaryBeginGeometry: AlignmentDirectional.bottomCenter,
      primaryEndGeometry: const AlignmentDirectional(0, 2),
      secondaryBeginGeometry: const AlignmentDirectional(2, 0),
      secondaryEndGeometry: const AlignmentDirectional(0, -0.8),
      textDirectionForGeometry: TextDirection.rtl,
      primaryColors: const [
        Color(0xFFE8E5FF),
        Color(0xFFF0E8FF),
        Color(0xFFF5F0FF),
        Color(0xFFFFE8F5),
        Colors.white,
      ],
      secondaryColors: const [
        Color(0xFFE8E5FF),
        Color(0xFFF0E8FF),
        Color(0xFFF5F0FF),
        Color(0xFFFFE8F5),
        Colors.white,
      ],
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 4,
                    children: [
                      Text('ziif.ai', style: context.textTheme.displayMedium),
                      const Icon(HugeIcons.strokeRoundedSparkles, size: 36),
                    ],
                  ),
                  gap32,
                  Text(
                    'Your AI-powered twin that \n lives,learns, and earns for you',
                    style: context.textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.colorScheme.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  gap12,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
