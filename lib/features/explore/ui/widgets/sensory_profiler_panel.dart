import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/utils/app_text.dart';
import 'beaker_painter.dart';
import 'flavor_note_chip.dart';

class SensoryProfilerPanel extends StatelessWidget {
  final double roastLevelSlider;
  final Color fluidColor;
  final AnimationController waveController;
  final AnimationController steamController;
  final List<String> allFlavorNotes;
  final Set<String> selectedFlavorNotes;
  final ValueChanged<double> onRoastLevelChanged;
  final ValueChanged<String> onFlavorNoteToggled;

  const SensoryProfilerPanel({
    super.key,
    required this.roastLevelSlider,
    required this.fluidColor,
    required this.waveController,
    required this.steamController,
    required this.allFlavorNotes,
    required this.selectedFlavorNotes,
    required this.onRoastLevelChanged,
    required this.onFlavorNoteToggled,
  });

  String _getRoastLabel(double val) {
    if (val <= 1.5) return 'LIGHT';
    if (val <= 2.5) return 'MEDIUM';
    if (val <= 3.5) return 'MEDIUM-DARK';
    return 'DARK';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 100,
                height: 140,
                child: AnimatedBuilder(
                  animation: Listenable.merge([
                    waveController,
                    steamController,
                  ]),
                  builder: (context, child) {
                    return CustomPaint(
                      painter: BeakerPainter(
                        wavePhase: waveController.value * 2 * math.pi,
                        fillLevel: 0.35 + (roastLevelSlider * 0.12),
                        liquidColor: fluidColor,
                        steamOffset: steamController.value,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: AppBodyText(
                            'Roast Intensity',
                            color: Colors.black,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: fluidColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: AppBodyText(
                            _getRoastLabel(roastLevelSlider),
                            color: fluidColor,
                            fontWeight: FontWeight.w900,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: fluidColor,
                        inactiveTrackColor: Colors.grey.shade200,
                        thumbColor: fluidColor,
                        overlayColor: fluidColor.withValues(alpha: 0.1),
                        trackHeight: 6.0,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 10.0,
                        ),
                      ),
                      child: Slider(
                        value: roastLevelSlider,
                        min: 1.0,
                        max: 4.0,
                        divisions: 3,
                        onChanged: onRoastLevelChanged,
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: AppBodyText(
                            'Light',
                            color: Colors.grey,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            textAlign: TextAlign.start,
                          ),
                        ),
                        Expanded(
                          child: AppBodyText(
                            'Medium',
                            color: Colors.grey,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          child: AppBodyText(
                            'Med-Dark',
                            color: Colors.grey,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          child: AppBodyText(
                            'Dark',
                            color: Colors.grey,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            textAlign: TextAlign.end,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 32, thickness: 1),
          AppBodyText(
            'Select Desired Flavors',
            color: Colors.black,
            fontWeight: FontWeight.w800,
            fontSize: 14,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: allFlavorNotes.map((note) {
              return FlavorNoteChip(
                note: note,
                isSelected: selectedFlavorNotes.contains(note),
                onTap: () => onFlavorNoteToggled(note),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
