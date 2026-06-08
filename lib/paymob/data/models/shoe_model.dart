import 'package:flutter/material.dart';

class ShoeVariant {
  final String name;
  final String subtitle;
  final double price;
  final double originalPrice;
  final Color swatchColor;
  final String imagePath;
  final int reviewCount;

  const ShoeVariant({
    required this.name,
    required this.subtitle,
    required this.price,
    required this.originalPrice,
    required this.swatchColor,
    required this.imagePath,
    required this.reviewCount,
  });
}

class ShoeModel {
  final List<ShoeVariant> variants;
  int selectedVariantIndex;
  int selectedSize;
  bool isFavorite;
  int cartCount;

  ShoeModel({
    required this.variants,
    this.selectedVariantIndex = 0,
    this.selectedSize = 41,
    this.isFavorite = false,
    this.cartCount = 2,
  });

  ShoeVariant get currentVariant => variants[selectedVariantIndex];

  static final List<int> sizes = [38, 39, 40, 41, 42, 43, 44];
  static final List<int> unavailableSizes = [38, 44];

  ShoeModel copyWith({
    int? selectedVariantIndex,
    int? selectedSize,
    bool? isFavorite,
    int? cartCount,
  }) {
    return ShoeModel(
      variants: variants,
      selectedVariantIndex: selectedVariantIndex ?? this.selectedVariantIndex,
      selectedSize: selectedSize ?? this.selectedSize,
      isFavorite: isFavorite ?? this.isFavorite,
      cartCount: cartCount ?? this.cartCount,
    );
  }

  static ShoeModel initial() => ShoeModel(
    variants: [
      const ShoeVariant(
        name: 'Air Apex One',
        subtitle: "Men's Running Shoe",
        price: 1700,
        originalPrice: 2400,
        swatchColor: Color(0xFF1A1A1A),
        imagePath: 'assets/images/shoe.png',
        reviewCount: 2481,
      ),
      const ShoeVariant(
        name: 'Luxe Drift',
        subtitle: 'Street Culture Edition',
        price: 1700,
        originalPrice: 319,
        swatchColor: Color(0xFFD4A017),
        imagePath: 'assets/images/shoe.png',
        reviewCount: 1027,
      ),
      const ShoeVariant(
        name: 'FlameRunner Pro',
        subtitle: 'High-Performance Sport',
        price: 1700,
        originalPrice: 289,
        swatchColor: Color(0xFFC84B4B),
        imagePath: 'assets/images/shoe.png',
        reviewCount: 3812,
      ),
      const ShoeVariant(
        name: 'Cobalt Rush',
        subtitle: 'Limited Edition — 2026',
        price: 1700,
        originalPrice: 349,
        swatchColor: Color(0xFF4A7FBD),
        imagePath: 'assets/images/shoe.png',
        reviewCount: 512,
      ),
      const ShoeVariant(
        name: 'Volt Strike',
        subtitle: 'Electric × Sustainable',
        price: 1700,
        originalPrice: 229,
        swatchColor: Color(0xFF3AE87A),
        imagePath: 'assets/images/shoe.png',
        reviewCount: 4200,
      ),
    ],
  );
}
