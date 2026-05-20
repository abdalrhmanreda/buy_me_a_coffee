import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';
import '../../data/models/onboarding_model.dart';

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingPage page;
  final double parallaxOffset;

  const OnboardingPageWidget({
    Key? key,
    required this.page,
    required this.parallaxOffset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine the keyword to highlight
    String highlightWord = '';
    if (page.title.contains('Crafted')) {
      highlightWord = 'Crafted';
    } else if (page.title.contains('Roasted')) {
      highlightWord = 'Roasted';
    } else if (page.title.contains('Skip')) {
      highlightWord = 'Skip';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Hero Image Container with Parallax Clip
        Expanded(
          flex: 5,
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(48),
                bottomRight: Radius.circular(48),
              ),
              border: Border.all(
                color: Colors.black,
                width: 2.5,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black,
                  offset: Offset(0, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(45.5),
                bottomRight: Radius.circular(45.5),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    left: -40 - (parallaxOffset * 0.8),
                    right: -40 + (parallaxOffset * 0.8),
                    child: Image.network(
                      page.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Spacing.verticalSpaceMedium,
        // Text Content with Staggered Parallax
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingHuge,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Transform.translate(
                offset: Offset(parallaxOffset * 0.35, 0),
                child: highlightWord.isNotEmpty
                    ? HighlightedWord(
                        text: page.title,
                        highlight: highlightWord,
                      )
                    : AppHeading(
                        page.title,
                        fontSize: 32,
                        color: Colors.black,
                        textAlign: TextAlign.center,
                      ),
              ),
              Spacing.verticalSpaceMedium,
              Transform.translate(
                offset: Offset(parallaxOffset * 0.18, 0),
                child: AppBodyText(
                  page.description,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF4A4A4A),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class HighlightedWord extends StatelessWidget {
  final String text;
  final String highlight;
  final Color highlightColor;

  const HighlightedWord({
    Key? key,
    required this.text,
    required this.highlight,
    this.highlightColor = const Color(0xFFFFD500),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final parts = text.split(highlight);
    if (parts.length != 2) {
      return AppHeading(
        text,
        fontSize: 32,
        color: Colors.black,
        textAlign: TextAlign.center,
      );
    }

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (parts[0].isNotEmpty)
          AppHeading(
            parts[0],
            fontSize: 32,
            color: Colors.black,
          ),
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Positioned(
              bottom: 4,
              left: -2,
              right: -2,
              child: Container(
                height: 12,
                color: highlightColor,
              ),
            ),
            AppHeading(
              highlight,
              fontSize: 32,
              color: Colors.black,
            ),
          ],
        ),
        if (parts[1].isNotEmpty)
          AppHeading(
            parts[1],
            fontSize: 32,
            color: Colors.black,
          ),
      ],
    );
  }
}

