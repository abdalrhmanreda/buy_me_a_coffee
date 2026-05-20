import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';
import '../widgets/brew_card.dart';
import '../widgets/category_chip.dart';

class HomeTab extends StatefulWidget {
  final ScrollController scrollController;
  final Function(String title, String subtitle, double price, String imageUrl) onAddItemToCart;
  final VoidCallback onTriggerLightningBrewAnimation;

  const HomeTab({
    Key? key,
    required this.scrollController,
    required this.onAddItemToCart,
    required this.onTriggerLightningBrewAnimation,
  }) : super(key: key);

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String _selectedCategory = 'Hot Coffee';

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    final double actualTopPadding = topPadding > 0 ? topPadding : 20.0;

    return SingleChildScrollView(
      controller: widget.scrollController,
      physics: const BouncingScrollPhysics(),
      // Top padding starts directly under the status bar, creating a modern, spacious safe layout
      padding: EdgeInsets.only(top: actualTopPadding + 16, bottom: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: const Color(0xFFFFD500).withValues(alpha: 0.3),
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD500).withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              IconsaxPlusLinear.sun_1,
                              color: Color(0xFFFFD500),
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            AppText(
                              'WELCOME BACK',
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              color: Colors.grey[500]!,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const AppHeading(
                          'Good morning, Alex',
                          fontSize: 24,
                          color: Colors.black,
                        ),
                        const SizedBox(height: 4),
                        const AppBodyText(
                          'Your first fresh brew is just a tap away.',
                          fontSize: 13,
                          color: Color(0xFF6B6B6B),
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // BOLD Capsule & Profile Photo Row
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFD500).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFFFFD500).withValues(alpha: 0.4),
                            width: 1.0,
                          ),
                        ),
                        child: const Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              IconsaxPlusLinear.crown,
                              color: Color(0xFF705D00),
                              size: 18,
                            ),
                            SizedBox(height: 4),
                            AppText(
                              'BOLD',
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF705D00),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFFFFD500), width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(21)),
                          child: Image(
                            image: AssetImage(
                              'assets/images/profile.jpg',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Spacing.verticalSpaceMedium,

          // Modern Soft Shadow Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFEEEEEE),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const TextField(
                style: TextStyle(fontFamily: 'Exo2', fontWeight: FontWeight.w600, fontSize: 16),
                decoration: InputDecoration(
                  hintText: 'Search your favorite brew...',
                  hintStyle: TextStyle(color: Color(0xFF6B6B6B), fontFamily: 'Exo2'),
                  prefixIcon: Icon(IconsaxPlusLinear.search_normal_1, color: Color(0xFF6B6B6B)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                ),
              ),
            ),
          ),
          Spacing.verticalSpaceMedium,

          // Horizontal sliding Category Selector Chips
          _buildCategoryList(),
          Spacing.verticalSpaceMedium,

          // Popular Brews Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const AppHeading(
                  'Popular Brews',
                  fontSize: 20,
                  color: Colors.black,
                ),
                TextButton(
                  onPressed: () {},
                  child: const AppText(
                    'View all',
                    color: Color(0xFF705D00),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Spacing.verticalSpaceSmall,

          // Modern Grid Layout for Popular Cards
          _buildPopularGrid(),
          Spacing.verticalSpaceLarge,

          // Promotional Banner
          _buildPromoBanner(),
        ],
      ),
    );
  }

  Widget _buildCategoryList() {
    final categories = ['Hot Coffee', 'Cold Brew', 'Signature', 'Coffee Beans'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: categories.map((category) {
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CategoryChip(
              label: category,
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPopularGrid() {
    final brews = [
      {
        'title': 'Golden Latte',
        'subtitle': 'Signature Espresso & Oat',
        'price': 5.50,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCOr-B5wfcv9LN9BV6YZWf0u2jxZJwZsP80LqMioYmUOGkIaa8mEw9d5ZqQxpw6y5DCTlGlLryJEwRLPzTouoLcZCEor0A0qb02kBe9CODtiRBjBj_aR4PndgFaNHR9gEj8kOl_mDkK_qAiBxQoY_XN5Pb1IF0hgexnSdV17jNeH7nXymZIRfYZLYjpIEfAsI0p3rqKKCeFcGNyWMyQu5cZd9ofyirO1nYKreieQNRf0D4jEau4-WHuRWM67TWDeWYIOWM_q1h8cjmV',
      },
      {
        'title': 'Midnight Cold Brew',
        'subtitle': '12-hour Steeped Roast',
        'price': 4.75,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuB8pIqGG99l6LDwdf-PnzRca2hqcgUD7lSNTPBrNAx3-9eEfmYbXvuep4sAQNprt6ptgj74QnwdtlyQaSZCqQp44KlndEtRMqJWAV3Y3jhKVC-wo0R15_HmeRoxZruI2IqjAmJlpJuy7KtOprTb_jOMRkkO2ceqckg66F1FqMbQ-4YIylkKZ153bvgWxviBWYIeVOj-6BGuBaFw2cys3Q36YS9r6e4sAGZ7KEaqLyrI8R_cQGtz7aqK1jzPWPA0iC5k-PEow5RIXmas',
      },
      {
        'title': 'Spanish Cortado',
        'subtitle': 'Espresso & Sweetened Milk',
        'price': 4.50,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDVfJZ2hx9y75nccekFy55bRNLKD646BiY3Kgf-LqwwicmfPvO21_uqxjBIMRm6Wljs4NXTBm_ux6-yhcQGOCk33_e2GKJF_NG1aalp5exgGqalcJXUJEnUnayr8U17e_AXKmJQCyrUcpAF0ig-kcdAR_TD1_UA68ShzbieIcTJjYifxhCJjiRDIR7GrJogmIJXegHN93Qlvln0HJbQ1hxjKd51IeRrJ_UJRt5UcjDnmT5bbiTGFQteTfmYpM7CcIV0XsuvLYDnWKt0',
      }
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;
          if (isWide) {
            return Row(
              children: brews.map((brew) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: BrewCard(
                      title: brew['title'] as String,
                      subtitle: brew['subtitle'] as String,
                      price: brew['price'] as double,
                      imageUrl: brew['imageUrl'] as String,
                      onAddTap: () => widget.onAddItemToCart(
                        brew['title'] as String,
                        brew['subtitle'] as String,
                        brew['price'] as double,
                        brew['imageUrl'] as String,
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          } else {
            return Column(
              children: brews.map((brew) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: BrewCard(
                    title: brew['title'] as String,
                    subtitle: brew['subtitle'] as String,
                    price: brew['price'] as double,
                    imageUrl: brew['imageUrl'] as String,
                    onAddTap: () => widget.onAddItemToCart(
                      brew['title'] as String,
                      brew['subtitle'] as String,
                      brew['price'] as double,
                      brew['imageUrl'] as String,
                    ),
                  ),
                );
              }).toList(),
            );
          }
        },
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1B1512), // Deep roasted espresso
            Color(0xFF2E241F), // Rich warm crema undertone
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFFFD500).withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFD500).withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD500),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const AppText(
                    'MEMBER ONLY',
                    color: Colors.black,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Spacing.verticalSpaceSmall,
                const AppSubheading(
                  'Double Shot Mondays',
                  fontSize: 22,
                  color: Color(0xFFFFD500),
                ),
                const SizedBox(height: 6),
                const AppBodyText(
                  'Join Bold Rewards and get a free double shot espresso upgrade with any large brew every Monday.',
                  fontSize: 13,
                  color: Color(0xFFE2E2E2),
                  fontWeight: FontWeight.w500,
                ),
                Spacing.verticalSpaceMedium,
                _PromoJoinButton(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const AppBodyText('Joined Bold Rewards! Enjoy your double shot upgrades.', color: Colors.black, fontWeight: FontWeight.bold),
                        backgroundColor: const Color(0xFFFFD500),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Spacing.horizontalSpaceMedium,
          Expanded(
            flex: 2,
            child: Container(
              height: 130,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFFD500).withValues(alpha: 0.2), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(14)),
                child: Image(
                  image: NetworkImage(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuCExn2DAAjVL6_nH3Tr3Zeq6sRuCoDIDkAC0Gy0JW9rNsDAB57HoaCeqqLuK9eWxUsJe5n7ZBmZ8Ayw1qjcS87jipi8vamNOUx_Y6ztQS2cvr7a7wxrZjtLtIfEiEYQyoaeX6iSFlpdYlkSJThQZ7lmZvQuvTkrR1qMBoMaB9fUI4LQN9490p6Y5pxuYdtJVUu8ikc1NGLgCnjF0kuL6xmwnzvWQpYg_Vn3pr84rBPT5G2UJqyd_Y01MTDsDatXZjBgTltB7i-S-JZP',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoJoinButton extends StatefulWidget {
  final VoidCallback onTap;

  const _PromoJoinButton({Key? key, required this.onTap}) : super(key: key);

  @override
  State<_PromoJoinButton> createState() => _PromoJoinButtonState();
}

class _PromoJoinButtonState extends State<_PromoJoinButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: Matrix4.identity()..scaleByDouble(_isPressed ? 0.95 : 1.0, _isPressed ? 0.95 : 1.0, 1.0, 1.0),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const AppText(
          'Join Now',
          fontWeight: FontWeight.bold,
          color: Color(0xFFFFD500),
          fontSize: 14,
        ),
      ),
    );
  }
}
