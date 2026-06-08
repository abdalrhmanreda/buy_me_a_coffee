import 'package:flutter/material.dart';
import 'fav_button.dart';
import 'size_row.dart';
import 'buy_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../logic/shoe_cubit.dart';
import '../../logic/shoe_state.dart';

const _dark = Color(0xFF0A100C);
const _card = Color(0xFFF5F4F0);

class BottomCard extends StatelessWidget {
  const BottomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 30,
            offset: Offset(0, -4),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
      child: SafeArea(
        top: false,
        child: BlocBuilder<ShoeCubit, ShoeState>(
          builder: (ctx, state) {
            final v = state.shoe.currentVariant;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + fav
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 260),
                            transitionBuilder: (child, anim) =>
                                FadeTransition(opacity: anim, child: child),
                            child: Text(
                              v.name,
                              key: ValueKey(v.name),
                              style: GoogleFonts.dmSans(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: _dark,
                                letterSpacing: -0.8,
                                height: 1.1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            v.subtitle,
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              color: const Color(0xFF888888),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Text(
                                '★★★★★',
                                style: TextStyle(
                                  color: Color(0xFFEF9F27),
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '(${_formatNum(v.reviewCount)} reviews)',
                                style: GoogleFonts.dmSans(
                                  fontSize: 12,
                                  color: const Color(0xFF999999),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    FavButton(
                      isFav: state.shoe.isFavorite,
                      onTap: () => ctx.read<ShoeCubit>().toggleFavorite(),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                // Size picker
                Text(
                  'SELECT SIZE (EU)',
                  style: GoogleFonts.dmSans(
                    fontSize: 11,
                    letterSpacing: 1.5,
                    color: const Color(0xFF999999),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                SizeRow(
                  selectedSize: state.shoe.selectedSize,
                  onSelect: (s) => ctx.read<ShoeCubit>().selectSize(s),
                ),
                const SizedBox(height: 20),
                // Price + buy
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '\$${v.originalPrice.toInt()}',
                          style: GoogleFonts.dmSans(
                            fontSize: 13,
                            color: const Color(0xFFAAAAAA),
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 260),
                          child: Text(
                            'EGP ${v.price.toInt()}',
                            key: ValueKey(v.price),
                            style: GoogleFonts.dmSans(
                              fontSize: 25,
                              fontWeight: FontWeight.w800,
                              color: _dark,
                              letterSpacing: -1,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: BuyButton(
                        buyState: state.buyState,
                        shoe: state.shoe,
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String _formatNum(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return '$n';
  }
}
