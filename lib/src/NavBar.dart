import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:glassbottombar/glassbottombar.dart';

class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.items,
    this.currentIndex = 0,
    this.height = 60,
    this.width,
    this.onTap,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.itemPadding = const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    this.navBarPadding = const EdgeInsets.all(30), // NEW
    this.duration = const Duration(milliseconds: 500),
    this.curve = Curves.easeOutQuint,
    this.indicatorColor,
    this.borderRadius = 30,
    this.splashBorderRadius,
    this.backgroundColor = Colors.transparent,
    this.outlineBorderColor = Colors.white24,
    this.borderWidth = 0.0,
    this.boxShadow = const [],
    this.splashColor,
  });

  final List<bottomBarModel> items;
  final int currentIndex;
  final Function(int)? onTap;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final EdgeInsets itemPadding;
  final EdgeInsets navBarPadding; // NEW
  final Duration duration;
  final Curve curve;
  final Color? indicatorColor;

  /// User-defined border settings
  final double borderRadius;
  final double borderWidth;
  final Color outlineBorderColor;

  /// User-defined width and height
  final double? width;
  final double height;

  final Color? backgroundColor;
  final List<BoxShadow> boxShadow;
  final Color? splashColor;
  final double? splashBorderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
  padding: navBarPadding, // OUTSIDE padding
  child: ClipRRect(
    borderRadius: BorderRadius.circular(borderRadius),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaY: 10, sigmaX: 10),
      child: Container(
        width: width ?? double.infinity,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            width: borderWidth,
            color: outlineBorderColor,
          ),
          color: backgroundColor,
          boxShadow: boxShadow,
        ),
        child: Body(
          items: items,
          currentIndex: currentIndex,
          curve: curve,
          duration: duration,
          selectedItemColor: selectedItemColor,
          theme: theme,
          unselectedItemColor: unselectedItemColor,
          onTap: onTap!,
          itemPadding: itemPadding,
          indicatorColor: indicatorColor,
          splashColor: splashColor,
          splashBorderRadius: splashBorderRadius,
        ),
      ),
    ),
  ),
);
  }
}
