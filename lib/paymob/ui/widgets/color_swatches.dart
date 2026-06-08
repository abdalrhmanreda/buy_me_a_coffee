import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/shoe_cubit.dart';
import '../../logic/shoe_state.dart';


class ColorSwatches extends StatelessWidget {
  const ColorSwatches({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShoeCubit, ShoeState>(
      buildWhen: (p, c) =>
          p.shoe.selectedVariantIndex != c.shoe.selectedVariantIndex,
      builder: (ctx, state) {
        final variants = state.shoe.variants;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: List.generate(variants.length, (i) {
              final selected = state.shoe.selectedVariantIndex == i;
              return GestureDetector(
                onTap: () => ctx.read<ShoeCubit>().selectVariant(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  width: selected ? 26 : 22,
                  height: selected ? 26 : 22,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: variants[i].swatchColor,
                    border: Border.all(
                      color: selected ? Colors.white : Colors.transparent,
                      width: 2.5,
                    ),
                    boxShadow: selected
                        ? [
                            BoxShadow(
                              color: variants[i].swatchColor.withValues(alpha: 0.5),
                              blurRadius: 8,
                            ),
                          ]
                        : [],
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}

