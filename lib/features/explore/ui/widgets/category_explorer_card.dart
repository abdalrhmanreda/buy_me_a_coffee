import 'package:flutter/material.dart';
import '../../../../core/utils/app_text.dart';

class CategoryExplorerCard extends StatefulWidget {
  final String name;
  final String count;
  final IconData icon;
  final List<Color> gradientColors;

  const CategoryExplorerCard({
    super.key,
    required this.name,
    required this.count,
    required this.icon,
    required this.gradientColors,
  });

  @override
  State<CategoryExplorerCard> createState() => _CategoryExplorerCardState();
}

class _CategoryExplorerCardState extends State<CategoryExplorerCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..scaleByDouble(
            _isPressed ? 0.96 : 1.0,
            _isPressed ? 0.96 : 1.0,
            1.0,
            1.0,
          ),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: widget.gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: widget.gradientColors[0].withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(widget.icon, color: Colors.white, size: 28),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  widget.name,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
                const SizedBox(height: 2),
                AppText(widget.count, fontSize: 12, color: Colors.white70),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
