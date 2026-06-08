import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../logic/shoe_cubit.dart';
import '../../logic/shoe_state.dart';

const _accent = Color(0xFF3AE87A);

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'NEW DROP — 2026',
            style: GoogleFonts.dmSans(
              fontSize: 11,
              letterSpacing: 2.5,
              color: _accent,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          BlocBuilder<ShoeCubit, ShoeState>(
            buildWhen: (p, c) =>
                p.shoe.selectedVariantIndex != c.shoe.selectedVariantIndex,
            builder: (_, state) {
              final headlines = [
                'collection.',
                'drip.',
                'fire.',
                'vibe.',
                'future.',
              ];
              final word = headlines[state.shoe.selectedVariantIndex];
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(anim),
                    child: child,
                  ),
                ),
                child: RichText(
                  key: ValueKey(word),
                  text: TextSpan(
                    style: GoogleFonts.dmSans(
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.08,
                      letterSpacing: -1.5,
                    ),
                    children: [
                      const TextSpan(text: 'Your best\n'),
                      TextSpan(
                        text: word,
                        style: const TextStyle(color: _accent),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

