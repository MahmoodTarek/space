import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:space/helpers/assets.dart';
import 'package:space/helpers/colors_manager.dart';

class CircularArrow extends StatelessWidget {
  final VoidCallback? onClick;
  final bool isBackIcon;

  const CircularArrow({
    super.key,
    required this.onClick,
    required this.isBackIcon,
  });

  @override
  Widget build(BuildContext context) {
    final currentIcon = isBackIcon ? Assets.icArrowBack : Assets.icArrowForward;
    final bgColor = onClick != null ? ColorsManager.orange : ColorsManager.gray;

    final iconColor = onClick != null
        ? ColorsManager.white
        : ColorsManager.white.withValues(alpha: 0.4);

    return Material(
      color: bgColor,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onClick,
        highlightColor: Colors.red,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 14),
          child: SvgPicture.asset(
            currentIcon,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}