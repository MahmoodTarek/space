import 'package:flutter/material.dart';
import 'package:space/helpers/colors_manager.dart';

import '../helpers/assets.dart';

class SpaceScaffold extends StatelessWidget {
  final Color backgroundColor;
  final Alignment position;
  final String backgroundImage;
  final PreferredSizeWidget? appBar;
  final Widget content;
  final Widget? bottomButton;
  final EdgeInsets padding;
  final double pgImageHeight;

  const SpaceScaffold({
    super.key,
    this.backgroundImage = Assets.bgTop,
    this.backgroundColor = ColorsManager.smokyBlack,
    this.position = Alignment.topCenter,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
    this.appBar,
    required this.content,
    this.bottomButton,
    this.pgImageHeight = 237,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: appBar,
      extendBodyBehindAppBar: true,
      body: Stack(
        alignment: position,
        children: [
          Align(
            alignment: position,
            child: Image.asset(
              backgroundImage,
              fit: BoxFit.fitWidth,
              width: double.infinity,
              height: position == Alignment.topCenter ? pgImageHeight : null,
            ),
          ),
          if (position == Alignment.topCenter)
            Align(
              alignment: position,
              child: Container(
                width: double.infinity,
                height: 237,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, ColorsManager.smokyBlack],
                  ),
                ),
              ),
            ),
          SingleChildScrollView(
            child: SafeArea(
              child: Padding(padding: padding, child: content),
            ),
          ),
          Align(alignment: Alignment.bottomCenter, child: bottomButton),
        ],
      ),
    );
  }
}
