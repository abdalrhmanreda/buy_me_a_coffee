import 'package:flutter/material.dart';
import '../../../../core/utils/app_text.dart';

class CategoryChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    Key? key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  State<CategoryChip> createState() => _CategoryChipState();
}

class _CategoryChipState extends State<CategoryChip> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: Matrix4.identity()..scaleByDouble(_isPressed ? 0.95 : 1.0, _isPressed ? 0.95 : 1.0, 1.0, 1.0),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: widget.isSelected ? const Color(0xFFFFD500) : const Color(0xFFF4F3F3),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: widget.isSelected ? const Color(0xFFFFD500) : const Color(0xFFE2E2E2),
            width: 1.0,
          ),
          boxShadow: widget.isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFFFD500).withValues(alpha: 0.3),
                    blurRadius: 12.0,
                    offset: const Offset(0, 6),
                  )
                ]
              : null,
        ),
        child: AppText(
          widget.label,
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: widget.isSelected ? Colors.black : const Color(0xFF6B6B6B),
        ),
      ),
    );
  }
}
