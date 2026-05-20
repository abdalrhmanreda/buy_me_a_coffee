import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../core/utils/app_text.dart';
import 'interactive_add_button.dart';
import 'specialty_coffee_profile.dart';

class PerfectMatchCard extends StatelessWidget {
  final SpecialtyCoffeeProfile recommended;
  final int matchPercent;
  final Set<String> selectedFlavorNotes;
  final VoidCallback onAddTap;

  const PerfectMatchCard({
    super.key,
    required this.recommended,
    required this.matchPercent,
    required this.selectedFlavorNotes,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: recommended.gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: recommended.gradientColors[0].withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 16),
          AppHeading(recommended.name, fontSize: 22, color: Colors.white),
          const SizedBox(height: 8),
          AppText(
            recommended.description,
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: 13,
            fontWeight: FontWeight.w500,
            height: 1.4,
          ),
          const SizedBox(height: 16),
          _buildFlavorTags(),
          const SizedBox(height: 20),
          _buildPriceRow(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  IconsaxPlusBold.coffee,
                  color: Colors.white,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: AppBodyText(
                    recommended.region,
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: const Color(0xFFFFD500), width: 1.0),
          ),
          child: AppBodyText(
            '$matchPercent% MATCH',
            color: const Color(0xFFFFD500),
            fontSize: 10,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  Widget _buildFlavorTags() {
    return Wrap(
      spacing: 6,
      children: recommended.flavorNotes.map((note) {
        final userSelectedNote = selectedFlavorNotes.contains(note);
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: userSelectedNote
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
            border: userSelectedNote
                ? Border.all(
                    color: Colors.white.withValues(alpha: 0.5),
                    width: 1,
                  )
                : null,
          ),
          child: AppBodyText(
            '#$note',
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPriceRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppBodyText(
              'Estimated price',
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
            AppHeading(
              '\$${recommended.price.toStringAsFixed(2)}',
              fontSize: 20,
              color: Colors.white,
            ),
          ],
        ),
        InteractiveAddButton(
          color: Colors.white,
          textColor: Colors.black,
          onTap: onAddTap,
        ),
      ],
    );
  }
}
