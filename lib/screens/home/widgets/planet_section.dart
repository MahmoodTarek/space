import 'package:flutter/material.dart';
import 'package:space/helpers/app_text_style.dart';
import 'package:space/helpers/mock_data.dart';
import 'package:space/widgets/circular_arrow.dart';

class PlanetSection extends StatefulWidget {
  final ValueChanged<int> onPageChanged;

  const PlanetSection({super.key, required this.onPageChanged});

  @override
  State<PlanetSection> createState() => _PlanetSectionState();
}

class _PlanetSectionState extends State<PlanetSection> {
  late final PageController _controller;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get canGoNext => currentIndex < planets.length - 1;

  void next() {
    if (canGoNext) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  bool get canGoPrevious => currentIndex > 0;

  void previous() {
    if (canGoPrevious) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: PageView.builder(
            controller: _controller,
            itemCount: planets.length,
            onPageChanged: (index) {
              setState(() => currentIndex = index);
              widget.onPageChanged(index);
            },
            itemBuilder: (context, index) {
              final currentPlanet = planets[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Image.asset(currentPlanet.image),
              );
            },
          ),
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircularArrow(
              onClick: canGoPrevious ? previous : null,
              isBackIcon: true,
            ),

            Expanded(
              child: Text(
                planets[currentIndex].name,
                style: AppTextStyles.headingMedium,
                textAlign: TextAlign.center,
              ),
            ),

            CircularArrow(onClick: canGoNext ? next : null, isBackIcon: false),
          ],
        ),
      ],
    );
  }
}
