import 'package:flutter/material.dart';

class SpecialtyCoffeeProfile {
  final String name;
  final String region;
  final String description;
  final double price;
  final int roastLevel;
  final List<String> flavorNotes;
  final List<Color> gradientColors;
  final Color liquidColor;
  final String imageUrl;

  const SpecialtyCoffeeProfile({
    required this.name,
    required this.region,
    required this.description,
    required this.price,
    required this.roastLevel,
    required this.flavorNotes,
    required this.gradientColors,
    required this.liquidColor,
    required this.imageUrl,
  });
}
