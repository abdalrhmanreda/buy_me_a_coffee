import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../core/utils/app_text.dart';

class InteractiveAddButton extends StatefulWidget {
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  final String label;

  const InteractiveAddButton({
    super.key,
    required this.color,
    required this.textColor,
    required this.onTap,
    this.label = 'Add Brew',
  });

  @override
  State<InteractiveAddButton> createState() => _InteractiveAddButtonState();
}

class _InteractiveAddButtonState extends State<InteractiveAddButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 60),
        transform: Matrix4.translationValues(
          _isPressed ? 3.0 : 0.0,
          _isPressed ? 3.0 : 0.0,
          0.0,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black, width: 2),
          boxShadow: _isPressed
              ? []
              : [const BoxShadow(color: Colors.black, offset: Offset(3, 3))],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(IconsaxPlusLinear.add, color: widget.textColor, size: 16),
            const SizedBox(width: 6),
            AppBodyText(
              widget.label,
              color: widget.textColor,
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ],
        ),
      ),
    );
  }
}
