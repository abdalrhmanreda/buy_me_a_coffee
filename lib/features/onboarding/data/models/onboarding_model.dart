import 'package:equatable/equatable.dart';

class OnboardingPage extends Equatable {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String? buttonText;

  const OnboardingPage({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.buttonText,
  });

  @override
  List<Object?> get props => [id, title, description, imageUrl, buttonText];
}

class OnboardingModel {
  static final List<OnboardingPage> pages = [
    OnboardingPage(
      id: 1,
      title: 'Crafted for You',
      description:
          'Every cup is a masterpiece, tailored exactly to your taste preferences. Experience coffee that understands your morning.',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDVfJZ2hx9y75nccekFy55bRNLKD646BiY3Kgf-LqwwicmfPvO21_uqxjBIMRm6Wljs4NXTBm_ux6-yhcQGOCk33_e2GKJF_NG1aalp5exgGqalcJXUJEnUnayr8U17e_AXKmJQCyrUcpAF0ig-kcdAR_TD1_UA68ShzbieIcTJjYifxhCJjiRDIR7GrJogmIJXegHN93Qlvln0HJbQ1hxjKd51IeRrJ_UJRt5UcjDnmT5bbiTGFQteTfmYpM7CcIV0XsuvLYDnWKt0',
      buttonText: 'Next',
    ),
    OnboardingPage(
      id: 2,
      title: 'Freshly Roasted',
      description:
          'We source the finest beans from sustainable farms around the world.',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCExn2DAAjVL6_nH3Tr3Zeq6sRuCoDIDkAC0Gy0JW9rNsDAB57HoaCeqqLuK9eWxUsJe5n7ZBmZ8Ayw1qjcS87jipi8vamNOUx_Y6ztQS2cvr7a7wxrZjtLtIfEiEYQyoaeX6iSFlpdYlkSJThQZ7lmZvQuvTkrR1qMBoMaB9fUI4LQN9490p6Y5pxuYdtJVUu8ikc1NGLgCnjF0kuL6xmwnzvWQpYg_Vn3pr84rBPT5G2UJqyd_Y01MTDsDatXZjBgTltB7i-S-JZP',
      buttonText: 'Next',
    ),
    OnboardingPage(
      id: 3,
      title: 'Skip the Line',
      description:
          'Order ahead and pick up at your local roastery without the wait.',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBufznh_Swg6HosyDouPyQG-FO9YIrEsweO5UecE4573-9tQ6BjIkoPzHFgPMzYb22OYsKNFRL4ScBA3UN7hvfPeKgX2sRfD9pN8O3GwWu5KgzLv9unzdt_fwpvvFhgda0e_BDJD8kaa1VVLlZJcwr34-eDYWwT_e97RmIXSV3hEq9JYADEKkPuS8E0QQLqkNQvE_tpjD2pCvdBsSVRuQ1nUzkKzj_A-rv4TQYiqSGRno-bQ0FW_vS5-Bjr1lRjxzU6gLSVL3vC09Ns',
      buttonText: 'Get Started',
    ),
  ];
}
