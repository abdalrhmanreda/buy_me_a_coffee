import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../constants/app_dimensions.dart';

class CommonScreen extends StatelessWidget {
  final Widget child;
  final String? appBarTitle;
  final bool showAppBar;
  final List<Widget>? appBarActions;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final bool hasBackButton;
  final VoidCallback? onBackPressed;

  const CommonScreen({
    Key? key,
    required this.child,
    this.appBarTitle,
    this.showAppBar = true,
    this.appBarActions,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.hasBackButton = true,
    this.onBackPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              title: Text(appBarTitle ?? 'App'),
              leading: hasBackButton
                  ? IconButton(
                      icon: const Icon(IconsaxPlusLinear.arrow_left),
                      onPressed:
                          onBackPressed ?? () => Navigator.of(context).pop(),
                    )
                  : null,
              actions: appBarActions,
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        child: child,
      ),
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
    );
  }
}
