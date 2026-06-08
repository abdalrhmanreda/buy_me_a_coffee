import 'package:flutter/material.dart';


const _chip = Color(0xFFECEAE4);

class FavButton extends StatelessWidget {
  final bool isFav;
  final VoidCallback onTap;
  const FavButton({super.key, required this.isFav, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isFav ? const Color(0xFFFCEBEB) : _chip,
        ),
        child: Icon(
          isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: isFav ? const Color(0xFFE24B4A) : const Color(0xFF555555),
          size: 22,
        ),
      ),
    );
  }
}

