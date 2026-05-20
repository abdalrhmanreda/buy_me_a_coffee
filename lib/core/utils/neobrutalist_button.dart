import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../helpers/spacing.dart';
import 'app_text.dart';

class NeobrutalistButton extends StatefulWidget {
  final VoidCallback onTap;
  final String text;
  final bool isLoading;
  final Color color;
  final bool showArrow;

  const NeobrutalistButton({
    super.key,
    required this.onTap,
    required this.text,
    this.isLoading = false,
    this.color = const Color(0xFFFFD500),
    this.showArrow = true,
  });

  @override
  State<NeobrutalistButton> createState() => _NeobrutalistButtonState();
}

class _NeobrutalistButtonState extends State<NeobrutalistButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final textColor = widget.color.computeLuminance() > 0.5
        ? Colors.black
        : Colors.white;

    if (widget.isLoading) {
      return Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: widget.color.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: 0.2),
              blurRadius: 12.0,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation(textColor),
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..scaleByDouble(
            _isPressed ? 0.97 : 1.0,
            _isPressed ? 0.97 : 1.0,
            1.0,
            1.0,
          ),
        alignment: Alignment.center,
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: _isPressed ? 0.2 : 0.4),
              blurRadius: _isPressed ? 8.0 : 16.0,
              offset: _isPressed ? const Offset(0, 4) : const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText(
              widget.text,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: textColor,
            ),
            if (widget.showArrow) ...[
              Spacing.horizontalSpaceSmall,
              Icon(IconsaxPlusLinear.arrow_right, color: textColor, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}
