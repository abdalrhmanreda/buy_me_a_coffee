import 'package:buy_me_a_coffee/paymob/data/models/shoe_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../logic/shoe_cubit.dart';
import '../../logic/shoe_state.dart';

const _dark = Color(0xFF0A100C);

class BuyButton extends StatelessWidget {
  final BuyState buyState;
  final ShoeModel shoe;
  const BuyButton({super.key, required this.buyState, required this.shoe});

  @override
  Widget build(BuildContext context) {
    final isProcessing = buyState == BuyState.processing;
    final isDone = buyState == BuyState.done;

    return GestureDetector(
      onTap: isProcessing || isDone
          ? null
          : () {
              context.read<ShoeCubit>().createPaymentIntenetion();
            },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 52,
        decoration: BoxDecoration(
          color: isDone
              ? const Color(0xFF0E8038)
              : isProcessing
              ? const Color(0xFF1A2E1E)
              : _dark,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: isProcessing
                ? _key(
                    'proc',
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Processing…',
                          style: GoogleFonts.dmSans(
                            fontSize: 15,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  )
                : isDone
                ? _key(
                    'done',
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Order placed!',
                          style: GoogleFonts.dmSans(
                            fontSize: 15,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  )
                : _key(
                    'idle',
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.bolt_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Buy Now',
                          style: GoogleFonts.dmSans(
                            fontSize: 15,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _key(String k, Widget child) =>
      KeyedSubtree(key: ValueKey(k), child: child);
}
