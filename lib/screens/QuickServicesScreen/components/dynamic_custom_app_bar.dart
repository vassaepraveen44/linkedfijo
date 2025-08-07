import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

class DynamicCustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  /// Total height of the custom app bar (including status bar and toolbar).
  final double height;

  /// An optional widget to display on the left side.
  final Widget? leading;

  /// An optional widget to display in the center (typically a title).
  final Widget? title;

  /// A list of widgets to display on the right side (e.g., icons/buttons).
  final List<Widget>? actions;

  /// An optional widget to display below the primary row (e.g., a search field).
  final Widget? subWidget;

  /// Background gradient of the app bar.
  final Gradient gradient;

  const DynamicCustomAppBar({
    Key? key,
    this.height = 150,
    this.leading,
    this.title,
    this.actions,
    this.subWidget,
    this.gradient = const LinearGradient(
      colors: [Colors.blue, Colors.blueAccent],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  }) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    // Ensure the status bar icons are displayed appropriately.
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        gradient: gradient,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Primary row for leading, title, and actions.
              Row(
                children: [
                  // Leading widget; if not provided, a placeholder is used.
                  leading ?? const SizedBox(),
                  // Spacer between leading and title.
                  const Spacer(),
                  // Title widget, if provided.
                  if (title != null) title! else const SizedBox(),
                  const Spacer(),
                  // A row for actions; if provided.
                  if (actions != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: actions!,
                    )
                  else
                    const SizedBox(),
                ],
              ),
              // Secondary widget row for additional content (e.g., a search bar).
              if (subWidget != null) subWidget!,
            ],
          ),
        ),
      ),
    );
  }
}
