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
import '../../logic/signup_cubit.dart';
import '../../logic/signup_state.dart';
import '../../../splash/ui/screens/splash_screen.dart';
import '../../../onboarding/ui/widgets/onboarding_page_widget.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>
    with TickerProviderStateMixin {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  late AnimationController _loopController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _loopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: BlocListener<SignUpCubit, SignUpState>(
          listener: (context, state) {
            if (state is SignUpSuccess) {
              SnackbarHelper.showSuccessSnackbar(
                context,
                'Sign up successful!',
              );
              Navigator.pushReplacementNamed(context, RouteNames.home);
            } else if (state is SignUpError) {
              SnackbarHelper.showErrorSnackbar(context, state.error.message);
            }
          },
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Spacing.verticalSpaceSmall,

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
                  'Buy a Coffee',
                  fontSize: 16,
                  color: Color(0xFF6B6B6B),
                ),
                Spacing.verticalSpaceSmall,

                // Neobrutalist Dynamic Highlighted Header
                const HighlightedWord(text: 'Sign Up', highlight: 'Up'),
                Spacing.verticalSpaceSmall,
                const AppBodyText(
                  'Join us to share your passion for coffee.',
                  color: Color(0xFF6B6B6B),
                  fontWeight: FontWeight.w600,
                ),

                Spacing.verticalSpaceMedium,

                // Input Fields Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Name Field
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
                          label: 'Full Name',
                          hint: 'Enter your full name',
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          decoration: InputDecoration(
                            labelText: 'Full Name',
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            labelStyle: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                            hintText: 'Enter your full name',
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
                              return 'Name is required';
                            }
                            if (value.length < 2) {
                              return 'Name must be at least 2 characters';
                            }
                            return null;
                          },
                        ),
                      ),

                      Spacing.verticalSpaceMedium,

                      // Email Field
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

                      Spacing.verticalSpaceMedium,

                      // Password Field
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

                      Spacing.verticalSpaceMedium,

                      // Confirm Password Field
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
                          label: 'Confirm Password',
                          hint: 'Confirm your password',
                          controller: _confirmPasswordController,
                          obscureText: true,
                          showPasswordToggle: true,
                          decoration: InputDecoration(
                            labelText: 'Confirm Password',
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            labelStyle: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                            hintText: 'Confirm your password',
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
                              return 'Please confirm your password';
                            }
                            if (value != _passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                Spacing.verticalSpaceLarge,

                // Sign Up Button
                BlocBuilder<SignUpCubit, SignUpState>(
                  builder: (context, state) {
                    return NeobrutalistButton(
                      text: AppStrings.signup,
                      isLoading: state is SignUpLoading,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<SignUpCubit>().signUp(
                            _nameController.text,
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

                // Social Connect Buttons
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

                // Bottom Sign-in Link
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, RouteNames.login);
                  },
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppBodyText(
                          'Already have an account?',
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
                              AppStrings.login,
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
