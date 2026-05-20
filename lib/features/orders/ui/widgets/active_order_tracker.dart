import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';

class ActiveOrderTracker extends StatefulWidget {
  const ActiveOrderTracker({Key? key}) : super(key: key);

  @override
  State<ActiveOrderTracker> createState() => _ActiveOrderTrackerState();
}

class _ActiveOrderTrackerState extends State<ActiveOrderTracker> with TickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F0F0), width: 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AppSubheading('Active Order', color: Colors.black),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD500).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        return Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD500).withValues(alpha: _pulseController.value),
                            shape: BoxShape.circle,
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 6),
                    const AppText(
                      'BREWING',
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF705D00),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Spacing.verticalSpaceMedium,
          const AppBodyText(
            'Preparing your Golden Latte...',
            fontWeight: FontWeight.w600,
            color: Colors.black,
            fontSize: 15,
          ),
          Spacing.verticalSpaceMedium,

          // Stepped Progress Indicator
          Row(
            children: [
              _buildStepNode(true, 'Placed'),
              _buildStepLine(true),
              _buildStepNode(true, 'Brewing', isCurrent: true),
              _buildStepLine(false),
              _buildStepNode(false, 'Ready'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepNode(bool isDone, String label, {bool isCurrent = false}) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: isDone ? const Color(0xFFFFD500) : const Color(0xFFF4F3F3),
              shape: BoxShape.circle,
              border: Border.all(
                color: isDone ? const Color(0xFFFFD500) : const Color(0xFFE2E2E2),
                width: 1.5,
              ),
            ),
            child: isDone && !isCurrent
                ? const Icon(IconsaxPlusLinear.tick_circle, size: 14, color: Colors.black)
                : isCurrent
                    ? const Icon(IconsaxPlusLinear.coffee, size: 12, color: Colors.black)
                    : null,
          ),
          const SizedBox(height: 6),
          AppText(
            label,
            fontSize: 11,
            fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
            color: isDone ? Colors.black : Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _buildStepLine(bool isActive) {
    return Container(
      width: 40,
      height: 3,
      color: isActive ? const Color(0xFFFFD500) : const Color(0xFFE2E2E2),
    );
  }
}
