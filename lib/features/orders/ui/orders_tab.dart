import 'package:buy_me_a_coffee/features/orders/ui/widgets/active_order_tracker.dart';
import 'package:buy_me_a_coffee/features/orders/ui/widgets/past_order_card.dart';
import 'package:flutter/material.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';

class OrdersTab extends StatelessWidget {
  final Function(String title, String subtitle, double price, String imageUrl)
  onReorder;

  const OrdersTab({Key? key, required this.onReorder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    final double actualTopPadding = topPadding > 0 ? topPadding : 20.0;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(
        top: actualTopPadding + 16,
        bottom: 100,
        left: 24,
        right: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppHeading('Your Orders', fontSize: 26, color: Colors.black),
          Spacing.verticalSpaceMedium,

          // Preparing / Active order tracker
          const ActiveOrderTracker(),
          Spacing.verticalSpaceLarge,

          const AppSubheading('Past Orders', color: Colors.black),
          Spacing.verticalSpaceMedium,

          PastOrderCard(
            title: 'Espresso Double Shot',
            date: 'May 19, 2026',
            price: 3.50,
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuCOr-B5wfcv9LN9BV6YZWf0u2jxZJwZsP80LqMioYmUOGkIaa8mEw9d5ZqQxpw6y5DCTlGlLryJEwRLPzTouoLcZCEor0A0qb02kBe9CODtiRBjBj_aR4PndgFaNHR9gEj8kOl_mDkK_qAiBxQoY_XN5Pb1IF0hgexnSdV17jNeH7nXymZIRfYZLYjpIEfAsI0p3rqKKCeFcGNyWMyQu5cZd9ofyirO1nYKreieQNRf0D4jEau4-WHuRWM67TWDeWYIOWM_q1h8cjmV',
            onReorder: () {
              onReorder(
                'Espresso Double Shot',
                'Classic Rich Espresso',
                3.50,
                'https://lh3.googleusercontent.com/aida-public/AB6AXuCOr-B5wfcv9LN9BV6YZWf0u2jxZJwZsP80LqMioYmUOGkIaa8mEw9d5ZqQxpw6y5DCTlGlLryJEwRLPzTouoLcZCEor0A0qb02kBe9CODtiRBjBj_aR4PndgFaNHR9gEj8kOl_mDkK_qAiBxQoY_XN5Pb1IF0hgexnSdV17jNeH7nXymZIRfYZLYjpIEfAsI0p3rqKKCeFcGNyWMyQu5cZd9ofyirO1nYKreieQNRf0D4jEau4-WHuRWM67TWDeWYIOWM_q1h8cjmV',
              );
            },
          ),
          Spacing.verticalSpaceMedium,
          PastOrderCard(
            title: 'Pistachio Latté',
            date: 'May 18, 2026',
            price: 5.75,
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuDVfJZ2hx9y75nccekFy55bRNLKD646BiY3Kgf-LqwwicmfPvO21_uqxjBIMRm6Wljs4NXTBm_ux6-yhcQGOCk33_e2GKJF_NG1aalp5exgGqalcJXUJEnUnayr8U17e_AXKmJQCyrUcpAF0ig-kcdAR_TD1_UA68ShzbieIcTJjYifxhCJjiRDIR7GrJogmIJXegHN93Qlvln0HJbQ1hxjKd51IeRrJ_UJRt5UcjDnmT5bbiTGFQteTfmYpM7CcIV0XsuvLYDnWKt0',
            onReorder: () {
              onReorder(
                'Pistachio Latté',
                'Gourmet Pistachio & Espresso',
                5.75,
                'https://lh3.googleusercontent.com/aida-public/AB6AXuDVfJZ2hx9y75nccekFy55bRNLKD646BiY3Kgf-LqwwicmfPvO21_uqxjBIMRm6Wljs4NXTBm_ux6-yhcQGOCk33_e2GKJF_NG1aalp5exgGqalcJXUJEnUnayr8U17e_AXKmJQCyrUcpAF0ig-kcdAR_TD1_UA68ShzbieIcTJjYifxhCJjiRDIR7GrJogmIJXegHN93Qlvln0HJbQ1hxjKd51IeRrJ_UJRt5UcjDnmT5bbiTGFQteTfmYpM7CcIV0XsuvLYDnWKt0',
              );
            },
          ),
        ],
      ),
    );
  }
}
