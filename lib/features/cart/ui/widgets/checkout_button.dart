import 'package:flutter/material.dart';
import '../../../../core/utils/app_text.dart';

class CheckoutButton extends StatefulWidget {
  final VoidCallback onTap;

  const CheckoutButton({Key? key, required this.onTap}) : super(key: key);

  @override
  State<CheckoutButton> createState() => _CheckoutButtonState();
}

class _CheckoutButtonState extends State<CheckoutButton> {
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
        transform: Matrix4.identity()..scaleByDouble(_isPressed ? 0.97 : 1.0, _isPressed ? 0.97 : 1.0, 1.0, 1.0),
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFFFFD500),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFD500).withValues(alpha: _isPressed ? 0.15 : 0.3),
              blurRadius: _isPressed ? 12.0 : 20.0,
              offset: _isPressed ? const Offset(0, 4) : const Offset(0, 8),
            ),
          ],
        ),
        child: const Center(
          child: AppText(
            'Proceed to Checkout',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}
