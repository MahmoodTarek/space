import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:space/helpers/assets.dart';
import 'package:space/helpers/colors_manager.dart';
import 'package:space/helpers/app_text_style.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final String iconPath;
  final Color backgroundColor;
  final Color iconColor;
  final EdgeInsets padding;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.iconPath = Assets.icArrowForward,
    this.backgroundColor = ColorsManager.orange,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
    this.iconColor = ColorsManager.white,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          minimumSize: Size(double.infinity, 40),
          backgroundColor: backgroundColor,
          iconColor: iconColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(29),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: AppTextStyles.subtitle),
              SvgPicture.asset(iconPath)
            ],
          ),
        ),
      ),
    );
  }
}
