import 'package:flutter/material.dart';
import 'package:space/helpers/app_text_style.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String titleText;
  final String? subtitleText;
  final EdgeInsetsGeometry titlePadding;
  final Widget? leading;

  const CustomAppBar({
    super.key,
    required this.titleText,
    this.subtitleText,
    this.leading,
    this.titlePadding = const EdgeInsets.only(left: 16),
  });

  static const double subtitleHeight = 44;
  static const double subtitleTopSpacing = 8;

  static const double subtitleBottomSpacing = 8;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      leadingWidth: 60,
      surfaceTintColor: Colors.transparent,
      leading: leading != null
          ? Padding(padding: const EdgeInsets.only(left: 16), child: leading)
          : null,
      title: Padding(
        padding: titlePadding,
        child: Text(titleText, style: AppTextStyles.headingMedium),
      ),
      bottom: subtitleText != null
          ? PreferredSize(
              preferredSize: Size.fromHeight(subtitleHeight),
              child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(
                  top: subtitleTopSpacing,
                  bottom: subtitleBottomSpacing,
                  left: 20,
                ),
                child: Text(subtitleText!, style: AppTextStyles.headingMedium),
              ),
            )
          : null,
    );
  }

  @override
  Size get preferredSize {
    final height =
        kToolbarHeight +
        (subtitleText != null
            ? subtitleHeight + subtitleTopSpacing + subtitleBottomSpacing
            : 0);
    return Size.fromHeight(height);
  }
}
