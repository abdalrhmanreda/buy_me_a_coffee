import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';

class BrewingDialog extends StatefulWidget {
  final VoidCallback onBrewComplete;
  final VoidCallback onViewCart;

  const BrewingDialog({
    Key? key,
    required this.onBrewComplete,
    required this.onViewCart,
  }) : super(key: key);

  @override
  State<BrewingDialog> createState() => _BrewingDialogState();
}

class _BrewingDialogState extends State<BrewingDialog> with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _rippleController;
  late AnimationController _confettiController;
  
  List<_ConfettiParticle> _particles = [];
  bool _isBrewingDone = false;

  @override
  void initState() {
    super.initState();
    
    // Progress goes from 0.0 to 1.0 over 4 seconds
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    // Liquid surface ripples rotate phase loops
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    // Confetti runs for 1.2 seconds at the end
    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _progressController.addListener(() {
      setState(() {});
    });

    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _isBrewingDone = true;
        });
        _triggerConfettiBurst();
        widget.onBrewComplete();
      }
    });

    _confettiController.addListener(() {
      setState(() {
        for (var p in _particles) {
          p.x += p.vx;
          p.y += p.vy;
          p.vy += p.gravity; // apply gravity
          p.vx *= 0.98; // air resistance drag
        }
      });
    });

    // Start brewing
    _progressController.forward();
  }

  void _triggerConfettiBurst() {
    final rand = math.Random();
    _particles = List.generate(45, (index) {
      final angle = rand.nextDouble() * 2 * math.pi;
      final speed = 2.0 + rand.nextDouble() * 6.0;
      final colors = [
        const Color(0xFFFFD500), // Gold
        const Color(0xFF4E3629), // Espresso Coffee
        Colors.white,
        const Color(0xFFFF9800), // Orange
        const Color(0xFFFFE082), // Soft Yellow
      ];
      return _ConfettiParticle(
        x: 0,
        y: 0,
        vx: math.cos(angle) * speed,
        vy: math.sin(angle) * speed - 3.0, // push upwards
        color: colors[rand.nextInt(colors.length)],
        size: 3.5 + rand.nextDouble() * 4.5,
        gravity: 0.12 + rand.nextDouble() * 0.08,
      );
    });
    _confettiController.forward(from: 0.0);
  }

  @override
  void dispose() {
    _progressController.dispose();
    _rippleController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double progress = _progressController.value;
    
    // Dynamic status text
    String statusText = 'Grinding Premium Beans...';
    if (progress >= 0.25 && progress < 0.55) {
      statusText = 'Extracting Golden Espresso...';
    } else if (progress >= 0.55 && progress < 0.85) {
      statusText = 'Frothing Organic Velvety Milk...';
    } else if (progress >= 0.85 && progress < 0.98) {
      statusText = 'Stirring Caramel Sweetness...';
    } else if (progress >= 0.98) {
      statusText = 'Brew Complete! ☕⚡';
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Semi-transparent overlay with absolute positioning
          Positioned.fill(
            child: GestureDetector(
              onTap: () {
                if (_isBrewingDone) {
                  Navigator.of(context).pop();
                }
              },
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
          
          Center(
            child: Container(
              width: 320,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFFCF9F4),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFFFFD500), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD500).withValues(alpha: 0.2),
                    blurRadius: 32,
                    offset: const Offset(0, 16),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Dialog Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(IconsaxPlusLinear.flash_1, color: Color(0xFFFFD500), size: 24),
                          Spacing.horizontalSpaceSmall,
                          const AppHeading(
                            'LIGHTNING BREW',
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ],
                      ),
                      if (_isBrewingDone)
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(IconsaxPlusLinear.close_circle, color: Colors.black, size: 16),
                          ),
                        ),
                    ],
                  ),
                  const Divider(color: Color(0xFFE2E2E2), height: 24),
                  
                  // Central Brewing Cup Graphics Frame
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Coffee Cup Painter
                      SizedBox(
                        width: 160,
                        height: 160,
                        child: CustomPaint(
                          painter: _BrewingCupPainter(
                            progress: progress,
                            wavePhase: _rippleController.value * 2 * math.pi,
                          ),
                        ),
                      ),
                      
                      // Droplets fall into the cup while brewing
                      if (progress < 1.0)
                        const Positioned(
                          top: 10,
                          child: _CoffeeDropletsWidget(),
                        ),

                      // Floating Hot Steam loops while cup is filling
                      if (progress > 0.4 && !_isBrewingDone)
                        Positioned(
                          top: 20,
                          child: _FloatingSteamWidget(),
                        ),

                      // Confetti Burst Overlay at 100%
                      if (_particles.isNotEmpty)
                        IgnorePointer(
                          child: SizedBox(
                            width: 160,
                            height: 160,
                            child: CustomPaint(
                              painter: _ConfettiPainter(particles: _particles),
                            ),
                          ),
                        ),

                      // Success badge checkmark pop-up
                      if (_isBrewingDone)
                        TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0.0, end: 1.0),
                          duration: const Duration(milliseconds: 700),
                          curve: Curves.elasticOut,
                          builder: (context, val, child) {
                            return Transform.scale(
                              scale: val,
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFFFD500),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 10,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  IconsaxPlusBold.tick_circle,
                                  color: Colors.black,
                                  size: 38,
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Status Percentage or Complete label
                  AppHeading(
                    _isBrewingDone ? 'HOUSE BLEND Triple Shot' : '${(progress * 100).toInt()}%',
                    fontSize: 20,
                    color: Colors.black,
                  ),
                  const SizedBox(height: 6),
                  
                  // Active message state
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: AppText(
                      statusText,
                      key: ValueKey<String>(statusText),
                      color: Colors.grey[600]!,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Glowing visual Progress bar slider
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 8,
                      width: double.infinity,
                      color: const Color(0xFFE5E5E5),
                      child: Stack(
                        children: [
                          FractionallySizedBox(
                            widthFactor: progress,
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFD500),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFFD500).withValues(alpha: 0.5),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  AnimatedCrossFade(
                    firstChild: SizedBox(
                      width: double.infinity,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.center,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFFFFD500),
                              ),
                            ),
                            SizedBox(width: 12),
                            AppText(
                              'Brewing... Please wait',
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                    ),
                    secondChild: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey[350]!, width: 1.5),
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.white,
                              ),
                              alignment: Alignment.center,
                              child: const AppText(
                                'Close',
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(context).pop();
                              widget.onViewCart();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFD500),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFFD500).withValues(alpha: 0.3),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: const AppText(
                                'View Cart 🛒',
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    crossFadeState: _isBrewingDone
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 300),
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

// Custom Painter to render the Cup Filling Liquid & Waves
class _BrewingCupPainter extends CustomPainter {
  final double progress;
  final double wavePhase;

  _BrewingCupPainter({required this.progress, required this.wavePhase});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final cupPaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;

    final coffeePaint = Paint()
      ..color = const Color(0xFF4A2C11) // Espresso
      ..style = PaintingStyle.fill;

    final cremaPaint = Paint()
      ..color = const Color(0xFFFFD500) // Crema layer
      ..style = PaintingStyle.fill;

    // Draw the Cup Handle
    final handlePath = Path()
      ..moveTo(w * 0.70, h * 0.42)
      ..cubicTo(w * 0.90, h * 0.42, w * 0.90, h * 0.72, w * 0.70, h * 0.72);
    canvas.drawPath(handlePath, cupPaint);

    // Cup Core Base Path
    final cupPath = Path()
      ..moveTo(w * 0.25, h * 0.35)
      ..lineTo(w * 0.29, h * 0.76)
      ..quadraticBezierTo(w * 0.30, h * 0.81, w * 0.36, h * 0.81)
      ..lineTo(w * 0.64, h * 0.81)
      ..quadraticBezierTo(w * 0.70, h * 0.81, w * 0.71, h * 0.76)
      ..lineTo(w * 0.75, h * 0.35);

    // Clip to Cup cavity boundary
    canvas.save();
    final clipPath = Path()
      ..moveTo(w * 0.25, h * 0.35)
      ..lineTo(w * 0.29, h * 0.76)
      ..quadraticBezierTo(w * 0.30, h * 0.81, w * 0.36, h * 0.81)
      ..lineTo(w * 0.64, h * 0.81)
      ..quadraticBezierTo(w * 0.70, h * 0.81, w * 0.71, h * 0.76)
      ..lineTo(w * 0.75, h * 0.35)
      ..close();
    canvas.clipPath(clipPath);

    // Fill Rising Liquid
    if (progress > 0) {
      final fillHeight = h * 0.81 - (progress * (h * 0.42)); // rises from bottom
      final surfaceY = fillHeight;

      // Draw Espresso core
      final liquidPath = Path()
        ..moveTo(0, h);
      
      for (double x = 0; x <= w; x += 1.0) {
        final relativeX = x / w;
        final waveHeight = math.sin(relativeX * 3.5 * math.pi + wavePhase) * 3.5;
        liquidPath.lineTo(x, surfaceY + waveHeight);
      }
      liquidPath.lineTo(w, h);
      liquidPath.close();
      canvas.drawPath(liquidPath, coffeePaint);

      // Crema layer atop
      final cremaPath = Path()
        ..moveTo(0, h);
      for (double x = 0; x <= w; x += 1.0) {
        final relativeX = x / w;
        final waveHeight = math.sin(relativeX * 3.5 * math.pi + wavePhase) * 3.5;
        cremaPath.lineTo(x, surfaceY + waveHeight);
      }
      for (double x = w; x >= 0; x -= 1.0) {
        final relativeX = x / w;
        final waveHeight = math.sin(relativeX * 3.5 * math.pi + wavePhase) * 3.5;
        cremaPath.lineTo(x, surfaceY + 4.0 + waveHeight); // slightly below surface
      }
      cremaPath.close();
      canvas.drawPath(cremaPath, cremaPaint);
    }
    
    canvas.restore();

    // Draw main cup outline
    canvas.drawPath(cupPath, cupPaint);

    final boltPaint = Paint()
      ..color = const Color(0xFFFFD500).withValues(alpha: 0.25 + (0.75 * progress))
      ..style = PaintingStyle.fill;
    final boltPath = Path()
      ..moveTo(w * 0.50, h * 0.46)
      ..lineTo(w * 0.54, h * 0.55)
      ..lineTo(w * 0.48, h * 0.55)
      ..lineTo(w * 0.52, h * 0.69)
      ..lineTo(w * 0.46, h * 0.59)
      ..lineTo(w * 0.52, h * 0.59)
      ..close();
    canvas.drawPath(boltPath, boltPaint);

    final boltOutline = Paint()
      ..color = Colors.black.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawPath(boltPath, boltOutline);
  }

  @override
  bool shouldRepaint(covariant _BrewingCupPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.wavePhase != wavePhase;
  }
}

// Particle class
class _ConfettiParticle {
  double x;
  double y;
  double vx;
  double vy;
  Color color;
  double size;
  double gravity;

  _ConfettiParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.color,
    required this.size,
    required this.gravity,
  });
}

// Confetti painter
class _ConfettiPainter extends CustomPainter {
  final List<_ConfettiParticle> particles;

  _ConfettiPainter({required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.55; // surface point

    for (var p in particles) {
      final paint = Paint()
        ..color = p.color
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(cx + p.x, cy + p.y), p.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) => true;
}

// Hot Steam vector lines widget
class _FloatingSteamWidget extends StatefulWidget {
  const _FloatingSteamWidget({Key? key}) : super(key: key);

  @override
  State<_FloatingSteamWidget> createState() => _FloatingSteamWidgetState();
}

class _FloatingSteamWidgetState extends State<_FloatingSteamWidget> with SingleTickerProviderStateMixin {
  late AnimationController _steamController;

  @override
  void initState() {
    super.initState();
    _steamController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _steamController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _steamController,
      builder: (context, child) {
        return CustomPaint(
          size: const Size(60, 36),
          painter: _SteamPainter(progress: _steamController.value),
        );
      },
    );
  }
}

class _SteamPainter extends CustomPainter {
  final double progress;

  _SteamPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    
    final paint = Paint()
      ..color = const Color(0xFFFFD500).withValues(alpha: (1.0 - progress) * 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 3; i++) {
      final offset = i * (w / 4) + (w / 8);
      final path = Path();
      final currentY = h * (1.0 - progress);
      path.moveTo(offset, h);
      
      path.cubicTo(
        offset - 4.5 * math.sin(progress * 2 * math.pi + i),
        h - h * 0.35,
        offset + 4.5 * math.sin(progress * 2 * math.pi + i),
        h - h * 0.65,
        offset,
        currentY,
      );
      
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SteamPainter oldDelegate) => oldDelegate.progress != progress;
}

// Dripping coffee droplets falling animation widget
class _CoffeeDropletsWidget extends StatefulWidget {
  const _CoffeeDropletsWidget({Key? key}) : super(key: key);

  @override
  State<_CoffeeDropletsWidget> createState() => _CoffeeDropletsWidgetState();
}

class _CoffeeDropletsWidgetState extends State<_CoffeeDropletsWidget> with SingleTickerProviderStateMixin {
  late AnimationController _dropletController;

  @override
  void initState() {
    super.initState();
    _dropletController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _dropletController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _dropletController,
      builder: (context, child) {
        return CustomPaint(
          size: const Size(20, 50),
          painter: _DropletPainter(progress: _dropletController.value),
        );
      },
    );
  }
}

class _DropletPainter extends CustomPainter {
  final double progress;

  _DropletPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final h = size.height;

    // Dispenser tube outlet at top
    final dispenserPaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 7, 0, 14, 6),
        const Radius.circular(3),
      ),
      dispenserPaint,
    );

    // Falling droplet
    final dropPaint = Paint()
      ..color = const Color(0xFFFFD500)
      ..style = PaintingStyle.fill;

    final y = 6.0 + (progress * (h - 12.0));

    final path = Path()
      ..moveTo(cx, y - 3.5)
      ..cubicTo(cx - 2.5, y + 1.5, cx + 2.5, y + 1.5, cx, y - 3.5)
      ..addOval(Rect.fromCircle(center: Offset(cx, y), radius: 2.5));
    canvas.drawPath(path, dropPaint);
  }

  @override
  bool shouldRepaint(covariant _DropletPainter oldDelegate) => oldDelegate.progress != progress;
}
