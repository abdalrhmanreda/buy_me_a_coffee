import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class FABQuickOrder extends StatefulWidget {
  final VoidCallback onTap;
  const FABQuickOrder({Key? key, required this.onTap}) : super(key: key);

  @override
  State<FABQuickOrder> createState() => _FABQuickOrderState();
}

class _FABQuickOrderState extends State<FABQuickOrder> {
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
        transform: Matrix4.identity()..scaleByDouble(_isPressed ? 0.85 : 1.0, _isPressed ? 0.85 : 1.0, 1.0, 1.0),
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFFFFD500),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2.0),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFD500).withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Center(
          child: Icon(IconsaxPlusLinear.flash_1, color: Colors.black, size: 28),
        ),
      ),
    );
  }
}
