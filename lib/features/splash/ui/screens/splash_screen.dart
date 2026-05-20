import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/extensions/nav_extensions.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _entranceController;
  late AnimationController _loopController;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _entranceController.forward();
    _loopController.repeat();

    _navigateToHome();
  }

  void _navigateToHome() {
    Future.delayed(AppDurations.splashDuration, () {
      if (mounted) {
        context.navigateToReplacement<void, void>('/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _loopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD500), // Vibrant Splash Yellow
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: CurvedAnimation(
                parent: _entranceController,
                curve: Curves.elasticOut,
              ),
              child: RotationTransition(
                turns: Tween<double>(begin: -0.05, end: 0.0).animate(
                  CurvedAnimation(
                    parent: _entranceController,
                    curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
                  ),
                ),
                child: SizedBox(
                  width: 140,
                  height: 220,
                  child: AnimatedBuilder(
                    animation: _loopController,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: CoffeeCupPainter(
                          liquidWavePhase: _loopController.value * 2 * math.pi,
                          steamProgress: _loopController.value,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            Spacing.verticalSpaceLarge,
            FadeTransition(
              opacity: CurvedAnimation(
                parent: _entranceController,
                curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
              ),
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.0, 0.3),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: _entranceController,
                    curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
                  ),
                ),
                child: const AppHeading(
                  'Buy a Coffe',
                  fontSize: 32,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CoffeeCupPainter extends CustomPainter {
  final double liquidWavePhase;
  final double steamProgress;

  const CoffeeCupPainter({
    required this.liquidWavePhase,
    required this.steamProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paintFill = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final paintStroke = Paint()
      ..color = const Color(0xFF1E1E1E) // Outline color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final paintLidFill = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final paintBgFill = Paint()
      ..color = const Color(0xFFFFD500) // Background yellow color inside cut-out
      ..style = PaintingStyle.fill;

    final double w = size.width;
    final double h = size.height;

    // 1. Draw Rising Steam Lines (drawn behind/above the cup)
    final paintSteam = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    final double startY = h * 0.17;
    final double endY = h * 0.02;

    for (int j = 0; j < 3; j++) {
      // Offset individual progress to stagger
      final double progress = (steamProgress + (j * 0.33)) % 1.0;
      final double opacity = math.sin(progress * math.pi); // Fades in and out
      
      paintSteam.color = const Color(0xFF1E1E1E).withValues(alpha: opacity * 0.35);

      final double currentStartY = startY - (progress * 0.5 * (startY - endY));
      final double currentEndY = currentStartY - 24.0;

      final double centerX = w * (0.36 + j * 0.14);

      final steamPath = Path();
      steamPath.moveTo(centerX + math.sin(progress * 2 * math.pi) * 4.0, currentStartY);
      steamPath.quadraticBezierTo(
        centerX + math.sin((progress + 0.25) * 2 * math.pi) * 8.0,
        (currentStartY + currentEndY) / 2,
        centerX + math.sin((progress + 0.5) * 2 * math.pi) * 4.0,
        currentEndY,
      );

      canvas.drawPath(steamPath, paintSteam);
    }

    // 2. Draw Cup Body
    final bodyPath = Path();
    bodyPath.moveTo(w * 0.22, h * 0.38);
    bodyPath.lineTo(w * 0.28, h * 0.85);
    bodyPath.quadraticBezierTo(w * 0.30, h * 0.92, w * 0.40, h * 0.92);
    bodyPath.lineTo(w * 0.60, h * 0.92);
    bodyPath.quadraticBezierTo(w * 0.70, h * 0.92, w * 0.72, h * 0.85);
    bodyPath.lineTo(w * 0.78, h * 0.38);
    bodyPath.close();

    canvas.drawPath(bodyPath, paintFill);

    // 3. Wave liquid effect inside cup (cutout matching background)
    canvas.save();
    canvas.clipPath(bodyPath);

    // Animate wave control and end points to ripple undulatingly
    final double waveCtrlY = h * 0.44 + math.sin(liquidWavePhase) * (h * 0.025);
    final double waveEndY = h * 0.49 + math.cos(liquidWavePhase) * (h * 0.015);
    final double waveStartY = h * 0.45 - math.cos(liquidWavePhase) * (h * 0.015);

    final liquidPath = Path();
    liquidPath.moveTo(w * 0.15, h * 0.35);
    liquidPath.lineTo(w * 0.85, h * 0.35);
    liquidPath.lineTo(w * 0.85, waveStartY);
    liquidPath.quadraticBezierTo(w * 0.50, waveCtrlY, w * 0.15, waveEndY);
    liquidPath.close();
    canvas.drawPath(liquidPath, paintBgFill);

    final waveStrokePaint = Paint()
      ..color = const Color(0xFF1E1E1E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.0
      ..strokeCap = StrokeCap.round;

    final wavePath = Path();
    wavePath.moveTo(w * 0.24, waveEndY * 1.01);
    wavePath.quadraticBezierTo(w * 0.50, waveCtrlY * 0.99, w * 0.76, (waveStartY + waveEndY) / 2);
    canvas.drawPath(wavePath, waveStrokePaint);

    canvas.restore();

    // Body Outline
    canvas.drawPath(bodyPath, paintStroke);

    // 4. Lid Rim
    final rimRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.16, h * 0.30, w * 0.68, h * 0.08),
      const Radius.circular(12),
    );
    canvas.drawRRect(rimRect, paintLidFill);
    canvas.drawRRect(rimRect, paintStroke);

    // 5. Lid Top
    final lidTopPath = Path();
    lidTopPath.moveTo(w * 0.23, h * 0.30);
    lidTopPath.quadraticBezierTo(w * 0.23, h * 0.20, w * 0.38, h * 0.20);
    lidTopPath.lineTo(w * 0.62, h * 0.20);
    lidTopPath.quadraticBezierTo(w * 0.77, h * 0.20, w * 0.77, h * 0.30);
    lidTopPath.close();

    canvas.drawPath(lidTopPath, paintLidFill);
    canvas.drawPath(lidTopPath, paintStroke);

    // 6. Lid detail swirl / curve
    final loopPath = Path();
    loopPath.moveTo(w * 0.28, h * 0.25);
    loopPath.quadraticBezierTo(w * 0.50, h * 0.21, w * 0.72, h * 0.25);
    canvas.drawPath(loopPath, paintStroke);
  }

  @override
  bool shouldRepaint(covariant CoffeeCupPainter oldDelegate) {
    return oldDelegate.liquidWavePhase != liquidWavePhase ||
        oldDelegate.steamProgress != steamProgress;
  }
}
