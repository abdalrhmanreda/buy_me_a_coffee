import 'package:buy_me_a_coffee/features/cart/ui/widgets/cart_item_card.dart';
import 'package:buy_me_a_coffee/features/cart/ui/widgets/checkout_button.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';

class CartTab extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final Function(int index) onIncrement;
  final Function(int index) onDecrement;
  final VoidCallback onCheckout;
  final VoidCallback onExploreMenuTap;

  const CartTab({
    Key? key,
    required this.cartItems,
    required this.onIncrement,
    required this.onDecrement,
    required this.onCheckout,
    required this.onExploreMenuTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    final double actualTopPadding = topPadding > 0 ? topPadding : 20.0;

    double subtotal = 0.0;
    for (var item in cartItems) {
      subtotal += item['price'] * item['quantity'];
    }
    double deliveryFee = subtotal > 0 ? 1.50 : 0.0;
    double total = subtotal + deliveryFee;

    if (cartItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(IconsaxPlusLinear.bag_2, size: 64, color: Colors.grey),
            Spacing.verticalSpaceMedium,
            const AppHeading(
              'Your Cart is Empty',
              fontSize: 20,
              color: Colors.black,
            ),
            Spacing.verticalSpaceSmall,
            const AppBodyText(
              'Add delicious brews to get started.',
              color: Colors.grey,
            ),
            Spacing.verticalSpaceLarge,
            GestureDetector(
              onTap: onExploreMenuTap,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD500),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const AppText(
                  'Explore Menu',
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      );
    }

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AppHeading('My Cart', fontSize: 26, color: Colors.black),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD500),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: AppText(
                  '${cartItems.length} Items',
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          Spacing.verticalSpaceMedium,

          // Cart Items List
          Column(
            children: List.generate(cartItems.length, (index) {
              final item = cartItems[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: CartItemCard(
                  title: item['title'] as String,
                  subtitle: item['subtitle'] as String,
                  price: item['price'] as double,
                  quantity: item['quantity'] as int,
                  imageUrl: item['imageUrl'] as String,
                  onIncrement: () => onIncrement(index),
                  onDecrement: () => onDecrement(index),
                ),
              );
            }),
          ),
          Spacing.verticalSpaceMedium,

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E2E2), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppBodyText(
                      'Subtotal',
                      color: Color(0xFF6B6B6B),
                      fontWeight: FontWeight.w600,
                    ),
                    AppText(
                      '\$${subtotal.toStringAsFixed(2)}',
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ],
                ),
                Spacing.verticalSpaceSmall,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppBodyText(
                      'Delivery Fee',
                      color: Color(0xFF6B6B6B),
                      fontWeight: FontWeight.w600,
                    ),
                    AppText(
                      '\$${deliveryFee.toStringAsFixed(2)}',
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ],
                ),
                Spacing.verticalSpaceSmall,
                const Divider(color: Color(0xFFE2E2E2), thickness: 1.5),
                Spacing.verticalSpaceSmall,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppSubheading('Total', color: Colors.black),
                    AppText(
                      '\$${total.toStringAsFixed(2)}',
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Spacing.verticalSpaceLarge,

          // Checkout CTA
          CheckoutButton(onTap: onCheckout),
        ],
      ),
    );
  }
}
