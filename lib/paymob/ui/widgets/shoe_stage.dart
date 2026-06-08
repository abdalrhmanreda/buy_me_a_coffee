import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/shoe_cubit.dart';
import '../../logic/shoe_state.dart';

class ShoeStage extends StatefulWidget {
  const ShoeStage({super.key});
  @override
  State<ShoeStage> createState() => ShoeStageState();
}

class ShoeStageState extends State<ShoeStage> with TickerProviderStateMixin {
  late final AnimationController _floatCtrl;
  late final Animation<double> _floatAnim;
  late final AnimationController _swapCtrl;
  late final Animation<double> _swapAnim;
  int _prevIndex = 0;
  int _prevSize = -1;

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);
    _floatAnim = Tween<double>(
      begin: 0,
      end: -12,
    ).animate(CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut));
    _swapCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _swapAnim = CurvedAnimation(parent: _swapCtrl, curve: Curves.easeOutBack);
  }

  @override
  void dispose() {
    _floatCtrl.dispose();
    _swapCtrl.dispose();
    super.dispose();
  }

  void _triggerSwapIfNeeded(int newIndex, int newSize) {
    bool changed = false;
    if (newIndex != _prevIndex) {
      _prevIndex = newIndex;
      changed = true;
    }
    if (newSize != _prevSize) {
      if (_prevSize != -1) changed = true; // don't pop on initial load
      _prevSize = newSize;
    }
    if (changed) {
      _swapCtrl.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShoeCubit, ShoeState>(
      buildWhen: (p, c) =>
          p.shoe.selectedVariantIndex != c.shoe.selectedVariantIndex ||
          p.shoe.selectedSize != c.shoe.selectedSize,
      builder: (ctx, state) {
        _triggerSwapIfNeeded(
          state.shoe.selectedVariantIndex,
          state.shoe.selectedSize,
        );
        return GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            _swapCtrl.forward(from: 0);
          },
          child: Center(
            child: AnimatedBuilder(
              animation: Listenable.merge([_floatCtrl, _swapCtrl]),
              builder: (_, _) {
                // Base size multiplier: 41 is 1.0, 44 is 1.15, 38 is 0.85
                final sizeMultiplier =
                    1.0 + ((state.shoe.selectedSize - 41) * 0.05);
                final scale =
                    (0.85 + (_swapAnim.value * 0.15)) * sizeMultiplier;
                final opacity = _swapCtrl.isAnimating
                    ? (_swapAnim.value < 0.5 ? _swapAnim.value * 2 : 1.0)
                    : 1.0;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    // Shadow
                    Transform.translate(
                      offset: Offset(0, _floatAnim.value),
                      child: Transform.scale(
                        scale: scale,
                        child: Opacity(
                          opacity: opacity.clamp(0.0, 1.0),
                          child: Transform.rotate(
                            angle: -0.38,
                            child: Image.asset(
                              state.shoe.currentVariant.imagePath,
                              height: 350,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => const Text(
                                '👟',
                                style: TextStyle(fontSize: 120),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
