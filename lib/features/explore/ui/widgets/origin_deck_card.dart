import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../core/utils/app_text.dart';

class OriginDeckCard extends StatelessWidget {
  final String country;
  final String region;
  final String altitude;
  final String process;
  final String funFact;
  final String taste;
  final List<Color> bgGradient;

  const OriginDeckCard({
    super.key,
    required this.country,
    required this.region,
    required this.altitude,
    required this.process,
    required this.funFact,
    required this.taste,
    required this.bgGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16, bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [_buildHeader(), _buildStats(), _buildTasteNotes()],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeading(
                country,
                fontSize: 18,
                color: Colors.black,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              AppBodyText(
                region,
                color: Colors.grey.shade600,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: bgGradient[0],
            shape: BoxShape.circle,
          ),
          child: const Icon(
            IconsaxPlusLinear.global,
            color: Colors.black,
            size: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBodyText(
                  'Altitude: ',
                  color: Colors.black87,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
                AppBodyText(
                  altitude,
                  color: Colors.grey.shade800,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBodyText(
                  'Process: ',
                  color: Colors.black87,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
                AppBodyText(
                  process,
                  color: Colors.grey.shade800,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),
        AppText(
          funFact,
          color: Colors.grey.shade700,
          fontSize: 10,
          fontWeight: FontWeight.w500,
          height: 1.3,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildTasteNotes() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      decoration: BoxDecoration(
        color: bgGradient[0].withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(IconsaxPlusLinear.star, color: Colors.black87, size: 10),
          const SizedBox(width: 4),
          Expanded(
            child: AppBodyText(
              'Notes: $taste',
              color: Colors.black87,
              fontSize: 9,
              fontWeight: FontWeight.bold,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
