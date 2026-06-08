import 'dart:async';
import 'package:buy_me_a_coffee/core/api/api_constant.dart';
import 'package:buy_me_a_coffee/core/di/dependancy_injection.dart';
import 'package:buy_me_a_coffee/paymob/logic/shoe_cubit.dart';
import 'package:buy_me_a_coffee/paymob/logic/shoe_state.dart';
import 'package:flutter/material.dart';
import 'package:paymob/paymob.dart';
import '../widgets/header_section.dart';
import '../widgets/shoe_stage.dart';
import '../widgets/bottom_card.dart';
import '../widgets/animated_toast.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

const _dark = Color(0xFF0A100C);
const _accent = Color(0xFF3AE87A);

class PaymobScreen extends StatelessWidget {
  const PaymobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ShoeCubit>(),
      child: const _ShoeView(),
    );
  }
}

class _ShoeView extends StatefulWidget {
  const _ShoeView();
  @override
  State<_ShoeView> createState() => _ShoeViewState();
}

class _ShoeViewState extends State<_ShoeView> {
  OverlayEntry? _toastEntry;
  Timer? _toastTimer;
  String? _lastIntentionId;

  void _showToast(BuildContext ctx, String msg) {
    _toastTimer?.cancel();
    _toastEntry?.remove();
    _toastEntry = _buildToastEntry(ctx, msg);
    Overlay.of(ctx).insert(_toastEntry!);
    _toastTimer = Timer(const Duration(milliseconds: 2400), () {
      _toastEntry?.remove();
      _toastEntry = null;
      if (ctx.mounted) ctx.read<ShoeCubit>().clearToast();
    });
  }

  OverlayEntry _buildToastEntry(BuildContext ctx, String msg) {
    return OverlayEntry(builder: (_) => AnimatedToast(message: msg));
  }


  @override
  void dispose() {
    _toastTimer?.cancel();
    _toastEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ShoeCubit, ShoeState>(
      listenWhen: (p, c) =>
          (c.toastMessage != null && c.toastMessage != p.toastMessage) ||
          (c.response != null && c.response?.id != p.response?.id),
      listener: (ctx, state) {
        if (state.toastMessage != null) {
          _showToast(ctx, state.toastMessage!);
        }
        if (state.response != null && state.response?.id != _lastIntentionId) {
          _lastIntentionId = state.response?.id;

          Paymob.pay(
                publicKey: ApiConstant.publicKey,
                clientSecret: state.response!.clientSecret,
                appName: 'Premium Shoe Store',
                buttonBackgroundColor: Colors.black,
                buttonTextColor: Colors.white,
                saveCardDefault: true,
                showSaveCard: true,
              )
              .then((result) {
                debugPrint("result status ${result.status.name}");
              });
        }
      },
      child: Scaffold(
        backgroundColor: _dark,
        body: Stack(
          children: [
            // Background radial glow
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 340,
                height: 340,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      _accent.withValues(alpha: 0.22),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 240,
              left: -70,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      _accent.withValues(alpha: 0.09),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HeaderSection(),
                  const Expanded(child: ShoeStage()),
                  const BottomCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
