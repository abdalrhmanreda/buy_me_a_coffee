import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/routes/route_names.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/app_text.dart';
import '../../../../core/utils/app_text_form_field.dart';
import '../../../../core/utils/snackbar_helper.dart';
import '../../../../core/utils/neobrutalist_button.dart';
import '../../logic/login_cubit.dart';
import '../../logic/login_state.dart';
import '../../../splash/ui/screens/splash_screen.dart';
import '../../../onboarding/ui/widgets/onboarding_page_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late AnimationController _loopController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _loopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA), // Neobrutalist Cream Background
      body: SafeArea(
        child: BlocListener<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              SnackbarHelper.showSuccessSnackbar(context, 'Login successful!');
              Navigator.pushReplacementNamed(context, RouteNames.home);
            } else if (state is LoginError) {
              SnackbarHelper.showErrorSnackbar(context, state.error.message);
            }
          },
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Spacing.verticalSpaceMedium,

                // Dynamic Vector Branding Header Logo
                SizedBox(
                  width: 90,
                  height: 140,
                  child: AnimatedBuilder(
                    animation: _loopController,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: CoffeeCupPainter(
                          liquidWavePhase: _loopController.value * 2 * math.pi,
                          steamProgress: _loopController.value,
                        ),
                      );
                    },
                  ),
                ),
                Spacing.verticalSpaceSmall,
                const AppHeading(
                  'Buy a Coffe',
                  fontSize: 16,
                  color: Color(0xFF6B6B6B),
                ),
                Spacing.verticalSpaceMedium,

                // Neobrutalist Dynamic Highlighted Header
                const HighlightedWord(text: 'Log In', highlight: 'In'),
                Spacing.verticalSpaceSmall,
                const AppBodyText(
                  'Welcome back! Your coffee is waiting.',
                  color: Color(0xFF6B6B6B),
                  fontWeight: FontWeight.w600,
                ),

                Spacing.verticalSpaceLarge,

                // Input Fields Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Modern Soft Shadow-backed Email Box
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              offset: const Offset(0, 4),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: AppTextFormField(
                          label: AppStrings.email,
                          hint: 'Enter your email',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: AppStrings.email,
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            labelStyle: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                            hintText: 'Enter your email',
                            hintStyle: const TextStyle(
                              color: Color(0xFF9E9E9E),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Colors.grey.shade200,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(
                                color: Color(0xFFFFD500),
                                width: 2.0,
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(
                                color: Colors.redAccent,
                                width: 1.5,
                              ),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(
                                color: Colors.redAccent,
                                width: 2.0,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.fieldRequired;
                            }
                            if (!RegExp(
                              r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                            ).hasMatch(value)) {
                              return AppStrings.invalidEmail;
                            }
                            return null;
                          },
                        ),
                      ),

                      Spacing.verticalSpaceLarge,

                      // Modern Soft Shadow-backed Password Box
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              offset: const Offset(0, 4),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: AppTextFormField(
                          label: AppStrings.password,
                          hint: 'Enter your password',
                          controller: _passwordController,
                          obscureText: true,
                          showPasswordToggle: true,
                          decoration: InputDecoration(
                            labelText: AppStrings.password,
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            labelStyle: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                            hintText: 'Enter your password',
                            hintStyle: const TextStyle(
                              color: Color(0xFF9E9E9E),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Colors.grey.shade200,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(
                                color: Color(0xFFFFD500),
                                width: 2.0,
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(
                                color: Colors.redAccent,
                                width: 1.5,
                              ),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(
                                color: Colors.redAccent,
                                width: 2.0,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.fieldRequired;
                            }
                            if (value.length < 6) {
                              return AppStrings.passwordTooShort;
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                Spacing.verticalSpaceMedium,

                // Neobrutalist Forgot Password Strip
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      SnackbarHelper.showSuccessSnackbar(
                        context,
                        'Forgot Password Triggered!',
                      );
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          bottom: 1,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 4,
                            color: const Color(0xFFFFD500),
                          ),
                        ),
                        const AppBodyText(
                          'Forgot Password?',
                          color: Colors.black,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ],
                    ),
                  ),
                ),

                Spacing.verticalSpaceLarge,

                // Neobrutalist Stateful 3D Action Button (supports progress spinner)
                BlocBuilder<LoginCubit, LoginState>(
                  builder: (context, state) {
                    return NeobrutalistButton(
                      text: AppStrings.login,
                      isLoading: state is LoginLoading,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<LoginCubit>().login(
                            _emailController.text,
                            _passwordController.text,
                          );
                        }
                      },
                    );
                  },
                ),

                Spacing.verticalSpaceLarge,

                // Divider Connect
                Row(
                  children: [
                    const Expanded(
                      child: Divider(color: Colors.black, thickness: 1.5),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: AppBodyText(
                        'or connect with',
                        color: const Color(0xFF6B6B6B),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Expanded(
                      child: Divider(color: Colors.black, thickness: 1.5),
                    ),
                  ],
                ),

                Spacing.verticalSpaceLarge,

                // Neobrutalist Social Connect Circular Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    NeobrutalistSocialButton(
                      icon: Icons.g_mobiledata,
                      isGoogle: true,
                      onTap: () {
                        SnackbarHelper.showSuccessSnackbar(
                          context,
                          'Google Connection Initialized!',
                        );
                      },
                    ),
                    Spacing.horizontalSpaceLarge,
                    NeobrutalistSocialButton(
                      icon: Icons.apple,
                      isGoogle: false,
                      onTap: () {
                        SnackbarHelper.showSuccessSnackbar(
                          context,
                          'Apple Connection Initialized!',
                        );
                      },
                    ),
                  ],
                ),

                Spacing.verticalSpaceExtraLarge,

                // Bottom Neobrutalist Highlighter Sign-up Link
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, RouteNames.signup);
                  },
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppBodyText(
                          AppStrings.noAccount,
                          color: const Color(0xFF6B6B6B),
                          fontWeight: FontWeight.w600,
                        ),
                        Spacing.horizontalSpaceSmall,
                        Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              bottom: 2,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 6,
                                color: const Color(0xFFFFD500),
                              ),
                            ),
                            AppBodyText(
                              AppStrings.signup,
                              color: Colors.black,
                              fontWeight: FontWeight.w900,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                Spacing.verticalSpaceMedium,
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class NeobrutalistSocialButton extends StatefulWidget {
  final IconData icon;
  final bool isGoogle;
  final VoidCallback onTap;

  const NeobrutalistSocialButton({
    Key? key,
    required this.icon,
    required this.isGoogle,
    required this.onTap,
  }) : super(key: key);

  @override
  State<NeobrutalistSocialButton> createState() =>
      _NeobrutalistSocialButtonState();
}

class _NeobrutalistSocialButtonState extends State<NeobrutalistSocialButton> {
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
        transform: Matrix4.identity()
          ..scaleByDouble(
            _isPressed ? 0.95 : 1.0,
            _isPressed ? 0.95 : 1.0,
            1.0,
            1.0,
          ),
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: _isPressed ? 0.04 : 0.08),
              blurRadius: _isPressed ? 6.0 : 12.0,
              offset: _isPressed ? const Offset(0, 3) : const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: widget.isGoogle
              ? const Text(
                  'G',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                    fontFamily: 'Exo2',
                  ),
                )
              : Icon(widget.icon, color: Colors.black, size: 28),
        ),
      ),
    );
  }
}
