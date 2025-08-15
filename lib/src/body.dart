import 'package:flutter/material.dart';
import 'package:glassbottombar/glassbottombar.dart';

class Body extends StatelessWidget {
  const Body({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.curve,
    required this.duration,
    required this.selectedItemColor,
    required this.theme,
    required this.unselectedItemColor,
    required this.onTap,
    required this.itemPadding,
    required this.indicatorColor,
    this.splashBorderRadius,
    this.splashColor,
  });

  final List<bottomBarModel> items;
  final int currentIndex;
  final Curve curve;
  final Duration duration;
  final Color? selectedItemColor;
  final ThemeData theme;
  final Color? unselectedItemColor;
  final Function(int index) onTap;
  final EdgeInsets itemPadding;
  final Color? indicatorColor;
  final Color? splashColor;
  final double? splashBorderRadius;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      children: List.generate(items.length, (index) {
        final item = items[index];

        return Expanded(
          child: TweenAnimationBuilder<double>(
            tween: Tween(
              end: index == currentIndex ? 1.0 : 0.0,
            ),
            curve: curve,
            duration: duration,
            builder: (context, t, _) {
              final selectedColor =
                  item.selectedColor ?? selectedItemColor ?? theme.primaryColor;
              final unselectedColor =
                  item.unselectedColor ?? unselectedItemColor ?? theme.iconTheme.color;

              return Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(splashBorderRadius ?? 8),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => onTap.call(index),
                  focusColor: splashColor ?? selectedColor.withOpacity(0.1),
                  highlightColor: splashColor ?? selectedColor.withOpacity(0.1),
                  splashColor: splashColor ?? selectedColor.withOpacity(0.1),
                  hoverColor: splashColor ?? selectedColor.withOpacity(0.1),
                  child: Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      if (item.badge != null)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: item.badge!,
                        ),
                      Padding(
                        padding: itemPadding +
                            const EdgeInsets.symmetric(horizontal: 2),
                        child: Icon(
                          index == currentIndex
                              ? item.icon
                              : (item.unselectedIcon ?? item.icon),
                          size: 24,
                          color: Color.lerp(unselectedColor, selectedColor, t),
                        ),
                      ),
                      ClipRect(
                        child: SizedBox(
                          height: 48,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            widthFactor: t,
                            child: Padding(
                              padding: EdgeInsetsDirectional.only(
                                start: itemPadding.right / 0.63,
                                end: itemPadding.right,
                              ),
                              child: Container(
                                height: 2,
                                width: 16,
                                decoration: BoxDecoration(
                                  color: indicatorColor ?? selectedColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
