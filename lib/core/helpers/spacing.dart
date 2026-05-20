import 'package:flutter/material.dart';

class Spacing {
  // Vertical spacing
  static const SizedBox verticalSpaceSmall = SizedBox(height: 4);
  static const SizedBox verticalSpaceTiny = SizedBox(height: 8);
  static const SizedBox verticalSpaceLow = SizedBox(height: 12);
  static const SizedBox verticalSpaceMedium = SizedBox(height: 16);
  static const SizedBox verticalSpaceLarge = SizedBox(height: 24);
  static const SizedBox verticalSpaceExtraLarge = SizedBox(height: 32);
  static const SizedBox verticalSpaceHuge = SizedBox(height: 48);

  // Horizontal spacing
  static const SizedBox horizontalSpaceSmall = SizedBox(width: 4);
  static const SizedBox horizontalSpaceTiny = SizedBox(width: 8);
  static const SizedBox horizontalSpaceLow = SizedBox(width: 12);
  static const SizedBox horizontalSpaceMedium = SizedBox(width: 16);
  static const SizedBox horizontalSpaceLarge = SizedBox(width: 24);
  static const SizedBox horizontalSpaceExtraLarge = SizedBox(width: 32);
  static const SizedBox horizontalSpaceHuge = SizedBox(width: 48);

  // Custom spacing
  static SizedBox verticalSpacing(double height) => SizedBox(height: height);
  static SizedBox horizontalSpacing(double width) => SizedBox(width: width);
}
