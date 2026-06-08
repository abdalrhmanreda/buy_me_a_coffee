import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/models/shoe_model.dart';

const _dark = Color(0xFF0A100C);
const _chip = Color(0xFFECEAE4);

class SizeRow extends StatelessWidget {
  final int selectedSize;
  final void Function(int) onSelect;
  const SizeRow({super.key, required this.selectedSize, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: ShoeModel.sizes.map((s) {
        final unavail = ShoeModel.unavailableSizes.contains(s);
        final selected = s == selectedSize;
        return GestureDetector(
          onTap: unavail ? null : () => onSelect(s),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 42,
            height: 38,
            decoration: BoxDecoration(
              color: selected ? _dark : _chip,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: selected ? _dark : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Center(
              child: Text(
                '$s',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: unavail
                      ? const Color(0xFFBBBBBB)
                      : selected
                      ? Colors.white
                      : const Color(0xFF555555),
                  decoration: unavail
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

