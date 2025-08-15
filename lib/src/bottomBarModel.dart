import 'package:flutter/material.dart';

/// A tab to display in a [CrystalNavigationBar]
class bottomBarModel {
  /// An icon to display.
  final IconData icon;

  /// An icon to display.
  final IconData? unselectedIcon;

  ///badge
  final Badge? badge;

  /// A primary color to use for this tab.
  final Color? selectedColor;

  /// The color to display when this tab is not selected.
  final Color? unselectedColor;

  bottomBarModel({
    required this.icon,
    this.unselectedIcon,
    this.selectedColor,
    this.unselectedColor,
    this.badge,
  });
}
