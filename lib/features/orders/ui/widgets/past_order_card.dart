import 'package:flutter/material.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';

class PastOrderCard extends StatefulWidget {
  final String title;
  final String date;
  final double price;
  final String imageUrl;
  final VoidCallback onReorder;

  const PastOrderCard({
    Key? key,
    required this.title,
    required this.date,
    required this.price,
    required this.imageUrl,
    required this.onReorder,
  }) : super(key: key);

  @override
  State<PastOrderCard> createState() => _PastOrderCardState();
}

class _PastOrderCardState extends State<PastOrderCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F0F0), width: 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFFF4F3F3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              child: Image(
                image: NetworkImage(widget.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Spacing.horizontalSpaceMedium,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  widget.title,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
                const SizedBox(height: 2),
                AppText(
                  widget.date,
                  fontSize: 12,
                  color: const Color(0xFF6B6B6B),
                ),
                const SizedBox(height: 4),
                AppText(
                  '\$${widget.price.toStringAsFixed(2)}',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.black,
                ),
              ],
            ),
          ),
          Spacing.horizontalSpaceSmall,

          GestureDetector(
            onTapDown: (_) => setState(() => _isPressed = true),
            onTapUp: (_) => setState(() => _isPressed = false),
            onTapCancel: () => setState(() => _isPressed = false),
            onTap: widget.onReorder,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeOut,
              transform: Matrix4.identity()..scaleByDouble(_isPressed ? 0.93 : 1.0, _isPressed ? 0.93 : 1.0, 1.0, 1.0),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFFFD500), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD500).withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const AppText(
                'Reorder',
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
