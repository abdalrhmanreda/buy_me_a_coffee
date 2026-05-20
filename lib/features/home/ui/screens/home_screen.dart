import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../core/utils/app_text.dart';
import '../tabs/home_tab.dart';
import '../../../explore/ui/explore_tab.dart';
import '../../../cart/ui/cart_tab.dart';
import '../../../orders/ui/orders_tab.dart';
import '../../../orders/ui/widgets/brewing_dialog.dart';
import '../../../orders/ui/widgets/fab_quick_order.dart';
import '../widgets/nav_bar_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTabIndex = 0;
  final ScrollController _scrollController = ScrollController();
  
  // Cart items state to show dynamic additions
  final List<Map<String, dynamic>> _cartItems = [
    {
      'title': 'Golden Latte',
      'subtitle': 'Signature Espresso & Oat',
      'price': 5.50,
      'quantity': 1,
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCOr-B5wfcv9LN9BV6YZWf0u2jxZJwZsP80LqMioYmUOGkIaa8mEw9d5ZqQxpw6y5DCTlGlLryJEwRLPzTouoLcZCEor0A0qb02kBe9CODtiRBjBj_aR4PndgFaNHR9gEj8kOl_mDkK_qAiBxQoY_XN5Pb1IF0hgexnSdV17jNeH7nXymZIRfYZLYjpIEfAsI0p3rqKKCeFcGNyWMyQu5cZd9ofyirO1nYKreieQNRf0D4jEau4-WHuRWM67TWDeWYIOWM_q1h8cjmV',
    },
    {
      'title': 'Midnight Cold Brew',
      'subtitle': '12-hour Steeped Roast',
      'price': 4.75,
      'quantity': 1,
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuB8pIqGG99l6LDwdf-PnzRca2hqcgUD7lSNTPBrNAx3-9eEfmYbXvuep4sAQNprt6ptgj74QnwdtlyQaSZCqQp44KlndEtRMqJWAV3Y3jhKVC-wo0R15_HmeRoxZruI2IqjAmJlpJuy7KtOprTb_jOMRkkO2ceqckg66F1FqMbQ-4YIylkKZ153bvgWxviBWYIeVOj-6BGuBaFw2cys3Q36YS9r6e4sAGZ7KEaqLyrI8R_cQGtz7aqK1jzPWPA0iC5k-PEow5RIXmas',
    },
    {
      'title': 'Spanish Cortado',
      'subtitle': 'Espresso & Sweetened Milk',
      'price': 4.50,
      'quantity': 1,
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDVfJZ2hx9y75nccekFy55bRNLKD646BiY3Kgf-LqwwicmfPvO21_uqxjBIMRm6Wljs4NXTBm_ux6-yhcQGOCk33_e2GKJF_NG1aalp5exgGqalcJXUJEnUnayr8U17e_AXKmJQCyrUcpAF0ig-kcdAR_TD1_UA68ShzbieIcTJjYifxhCJjiRDIR7GrJogmIJXegHN93Qlvln0HJbQ1hxjKd51IeRrJ_UJRt5UcjDnmT5bbiTGFQteTfmYpM7CcIV0XsuvLYDnWKt0',
    }
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _addItemToCart(String title, String subtitle, double price, String imageUrl) {
    setState(() {
      final index = _cartItems.indexWhere((item) => item['title'] == title);
      if (index != -1) {
        _cartItems[index]['quantity']++;
      } else {
        _cartItems.add({
          'title': title,
          'subtitle': subtitle,
          'price': price,
          'quantity': 1,
          'imageUrl': imageUrl,
        });
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: AppBodyText('Added $title to Cart!', color: Colors.black, fontWeight: FontWeight.bold),
        backgroundColor: const Color(0xFFFFD500),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _triggerLightningBrewAnimation() {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: 'LightningBrew',
      barrierColor: Colors.black.withValues(alpha: 0.65),
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) {
        return BrewingDialog(
          onBrewComplete: () {
            _addItemToCart(
              '⚡ Lightning Espresso',
              'House Blend Triple Shot',
              4.99,
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCOr-B5wfcv9LN9BV6YZWf0u2jxZJwZsP80LqMioYmUOGkIaa8mEw9d5ZqQxpw6y5DCTlGlLryJEwRLPzTouoLcZCEor0A0qb02kBe9CODtiRBjBj_aR4PndgFaNHR9gEj8kOl_mDkK_qAiBxQoY_XN5Pb1IF0hgexnSdV17jNeH7nXymZIRfYZLYjpIEfAsI0p3rqKKCeFcGNyWMyQu5cZd9ofyirO1nYKreieQNRf0D4jEau4-WHuRWM67TWDeWYIOWM_q1h8cjmV',
            );
          },
          onViewCart: () {
            setState(() {
              _currentTabIndex = 2; // Switch to Cart tab
            });
          },
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final scale = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.elasticOut),
        );
        final opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeIn),
        );
        return FadeTransition(
          opacity: opacity,
          child: ScaleTransition(
            scale: scale,
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    final double navBarHeight = 72.0 + bottomPadding;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Stack(
        children: [
          // Content pages
          Positioned.fill(
            child: _buildPageContent(),
          ),

          // Custom Bottom Navigation Bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomNavigationBar(bottomPadding),
          ),

          // Contextual FAB for Quick Order on Home tab
          if (_currentTabIndex == 0)
            Positioned(
              right: 24,
              bottom: navBarHeight + 16,
              child: FABQuickOrder(
                onTap: _triggerLightningBrewAnimation,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPageContent() {
    switch (_currentTabIndex) {
      case 0:
        return HomeTab(
          scrollController: _scrollController,
          onAddItemToCart: _addItemToCart,
          onTriggerLightningBrewAnimation: _triggerLightningBrewAnimation,
        );
      case 1:
        return ExploreTab(
          onAddItemToCart: _addItemToCart,
        );
      case 2:
        return CartTab(
          cartItems: _cartItems,
          onIncrement: (index) {
            setState(() {
              _cartItems[index]['quantity']++;
            });
          },
          onDecrement: (index) {
            setState(() {
              if (_cartItems[index]['quantity'] > 1) {
                _cartItems[index]['quantity']--;
              } else {
                _cartItems.removeAt(index);
              }
            });
          },
          onCheckout: () {
            setState(() {
              _cartItems.clear();
              _currentTabIndex = 3; // Swaps to Orders Tab
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const AppBodyText('Order placed successfully! Brewing in progress.', color: Colors.black, fontWeight: FontWeight.bold),
                backgroundColor: const Color(0xFFFFD500),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
          },
          onExploreMenuTap: () {
            setState(() {
              _currentTabIndex = 0;
            });
          },
        );
      case 3:
        return OrdersTab(
          onReorder: _addItemToCart,
        );
      default:
        return HomeTab(
          scrollController: _scrollController,
          onAddItemToCart: _addItemToCart,
          onTriggerLightningBrewAnimation: _triggerLightningBrewAnimation,
        );
    }
  }

  // ================= NAVIGATION BUILDERS =================
  Widget _buildBottomNavigationBar(double bottomPadding) {
    return Container(
      padding: EdgeInsets.only(top: 12, bottom: bottomPadding > 0 ? bottomPadding : 16, left: 16, right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(
            color: Color(0xFFF0F0F0),
            width: 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 24,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavBarItem(
            icon: IconsaxPlusLinear.home_1,
            label: 'Home',
            isActive: _currentTabIndex == 0,
            onTap: () => setState(() => _currentTabIndex = 0),
          ),
          NavBarItem(
            icon: IconsaxPlusLinear.search_normal_1,
            label: 'Explore',
            isActive: _currentTabIndex == 1,
            onTap: () => setState(() => _currentTabIndex = 1),
          ),
          NavBarItem(
            icon: IconsaxPlusLinear.shopping_bag,
            label: 'Cart',
            isActive: _currentTabIndex == 2,
            onTap: () => setState(() => _currentTabIndex = 2),
            showBadge: _cartItems.isNotEmpty,
          ),
          NavBarItem(
            icon: IconsaxPlusLinear.receipt_item,
            label: 'Orders',
            isActive: _currentTabIndex == 3,
            onTap: () => setState(() => _currentTabIndex = 3),
          ),
        ],
      ),
    );
  }
}
