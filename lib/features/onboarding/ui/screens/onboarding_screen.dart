import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/nav_extensions.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';
import '../../../../core/utils/neobrutalist_button.dart';
import '../../data/models/onboarding_model.dart';
import '../../logic/onboarding_cubit.dart';
import '../../logic/onboarding_state.dart';
import '../widgets/onboarding_page_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    context.read<OnboardingCubit>().initialize();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Color _getPageColor(int pageIndex) {
    return const Color(0xFFFFD500); // Primary yellow/gold coffee branding color
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingLoaded) {
          if (_pageController.hasClients &&
              _pageController.page?.round() != state.currentPage) {
            _pageController.animateToPage(
              state.currentPage,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        } else if (state is OnboardingCompleted) {
          context.navigateToReplacement<void, void>('/login');
        }
      },
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          if (state is OnboardingLoaded) {
            final isLastPage = state.currentPage == state.totalPages - 1;

            return Scaffold(
              backgroundColor: const Color(0xFFFAFAFA),
              body: SafeArea(
                child: Column(
                  children: [
                    // Header Section
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingLarge,
                        vertical: AppDimensions.paddingMedium,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                IconsaxPlusBold.coffee,
                                color: const Color(0xFFD4AF37),
                                size: 28,
                              ),
                              Spacing.horizontalSpaceSmall,
                              const AppHeading(
                                'Buy a Coffe',
                                fontSize: 22,
                                color: Colors.black,
                              ),
                            ],
                          ),
                          AnimatedOpacity(
                            opacity: isLastPage ? 0.0 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            child: TextButton(
                              onPressed: isLastPage
                                  ? null
                                  : () {
                                      context
                                          .read<OnboardingCubit>()
                                          .skipOnboarding();
                                    },
                              child: const AppText(
                                'Skip',
                                color: Color(0xFF6B6B6B),
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Sliding Onboarding Pages inside PageView
                    Expanded(
                      child: AnimatedBuilder(
                        animation: _pageController,
                        builder: (context, child) {
                          double pageOffset = 0.0;
                          if (_pageController.hasClients &&
                              _pageController.position.haveDimensions) {
                            pageOffset = _pageController.page ?? 0.0;
                          } else {
                            pageOffset = state.currentPage.toDouble();
                          }

                          return PageView.builder(
                            controller: _pageController,
                            physics: const BouncingScrollPhysics(),
                            itemCount: OnboardingModel.pages.length,
                            onPageChanged: (index) {
                              context.read<OnboardingCubit>().goToPage(index);
                            },
                            itemBuilder: (context, index) {
                              final double delta = index - pageOffset;

                              // Calculate rotation and scaling
                              final double rotation =
                                  delta * -0.06; // Standard 2D swing tilt
                              final double scale = (1.0 - (delta.abs() * 0.08))
                                  .clamp(0.85, 1.0);
                              final double parallaxTranslation = delta * 40.0;

                              return Transform(
                                transform: Matrix4.identity()
                                  ..setEntry(3, 2, 0.001) // perspective
                                  ..rotateY(rotation * 0.2) // subtle 3D rotate
                                  ..rotateZ(rotation) // 2D tilt swing
                                  ..scaleByDouble(scale, scale, 1.0, 1.0),
                                alignment: Alignment.center,
                                child: OnboardingPageWidget(
                                  page: OnboardingModel.pages[index],
                                  parallaxOffset: parallaxTranslation,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),

                    // Bottom Static Action Section
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingHuge,
                        vertical: AppDimensions.paddingLarge,
                      ),
                      child: Column(
                        children: [
                          // Custom Neobrutalist Progress Dots
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(state.totalPages, (index) {
                              final isActive = index == state.currentPage;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeInOut,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                ),
                                width: isActive ? 36 : 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? _getPageColor(state.currentPage)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 2.0,
                                  ),
                                ),
                              );
                            }),
                          ),
                          Spacing.verticalSpaceLarge,
                          // Custom 3D Press Neobrutalist Button
                          NeobrutalistButton(
                            text: isLastPage ? 'Get Started' : 'Next',
                            color: _getPageColor(state.currentPage),
                            onTap: () {
                              context.read<OnboardingCubit>().nextPage();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }
}
