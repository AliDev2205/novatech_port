import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    // Durée suffisante pour lire le contenu du splash (~5 s au total avec la transition)
    await Future.delayed(const Duration(milliseconds: 4800));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const HomeScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.03),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 550),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: Stack(
        children: [
          Positioned.fill(child: _GridBackground()),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.1,
                  colors: [
                    AppColors.blue.withValues(alpha: 0.08),
                    AppColors.navy,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _LogoWidget(),
                  const SizedBox(height: AppSpacing.xxxl),
                  Text(
                    'NOVATECH',
                    style: AppTypography.sora(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      letterSpacing: 5,
                    ),
                  )
                      .animate(delay: 300.ms)
                      .fadeIn(duration: 550.ms)
                      .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    AppConstants.splashTagline,
                    textAlign: TextAlign.center,
                    style: AppTypography.sora(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blueLight,
                      letterSpacing: 1.2,
                    ),
                  ).animate(delay: 450.ms).fadeIn(duration: 500.ms),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'MAURITANIE',
                    style: AppTypography.sora(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.45),
                      letterSpacing: 4,
                    ),
                  ).animate(delay: 550.ms).fadeIn(duration: 450.ms),
                  const SizedBox(height: 72),
                  _LoadingIndicator().animate(delay: 700.ms).fadeIn(duration: 400.ms),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 36,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'v1.0.0 · Port Autonome de Nouadhibou',
                style: AppTypography.sora(
                  fontSize: 10,
                  color: Colors.white.withValues(alpha: 0.4),
                  letterSpacing: 0.8,
                ),
              ).animate(delay: 1000.ms).fadeIn(duration: 450.ms),
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        boxShadow: AppShadows.soft(AppColors.blue),
      ),
      child: const Icon(
        Icons.anchor_outlined,
        color: Colors.white,
        size: 44,
      ),
    )
        .animate()
        .scale(
          begin: const Offset(0.85, 0.85),
          end: const Offset(1, 1),
          duration: 650.ms,
          curve: Curves.easeOutCubic,
        )
        .fadeIn(duration: 400.ms);
  }
}

class _LoadingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 140,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              backgroundColor: Colors.white.withValues(alpha: 0.12),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.blue),
              minHeight: 3,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          'Initialisation du système...',
          style: AppTypography.sora(
            fontSize: 12,
            color: Colors.white.withValues(alpha: 0.55),
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}

class _GridBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _GridPainter(),
      child: const SizedBox.expand(),
    ).animate().fadeIn(duration: 900.ms);
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.04)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    const spacing = 44.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
