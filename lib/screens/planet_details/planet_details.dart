import 'package:flutter/material.dart';
import 'package:space/helpers/app_text_style.dart';
import 'package:space/widgets/circular_arrow.dart';
import 'package:space/widgets/custom_app_bar.dart';
import 'package:space/widgets/space_scaffold.dart';

import '../../planet.dart';

class PlanetDetails extends StatelessWidget {
  const PlanetDetails({super.key});

  static const screenName = 'details';

  @override
  Widget build(BuildContext context) {
    final planet = ModalRoute.of(context)!.settings.arguments as Planet;

    return SpaceScaffold(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      appBar: CustomAppBar(
        titleText: planet.name,
        subtitleText: planet.title,
        leading: CircularArrow(
          isBackIcon: true,
          onClick: () => Navigator.of(context).pop(),
        ),
      ),
      pgImageHeight: 144,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(planet.image),
          const SizedBox(height: 24),
          Text('About', style: AppTextStyles.headingMedium),
          const SizedBox(height: 8),
          Text(planet.about, style: AppTextStyles.bodySmall),
          const SizedBox(height: 16),
          Text(
            'Distance from Sun (km) : ${planet.distanceFromSun}',
            style: AppTextStyles.bodySmall,
          ),
          Text(
            'Length of Day (hours) :${planet.lengthOfDay}',
            style: AppTextStyles.bodySmall,
          ),
          Text(
            'Orbital Period (Earth years) : ${planet.orbitalPeriod}',
            style: AppTextStyles.bodySmall,
          ),
          Text(
            'Radius (km) : ${planet.radius}',
            style: AppTextStyles.bodySmall,
          ),
          Text('Mass (kg) : ${planet.mass}', style: AppTextStyles.bodySmall),
          Text(
            'Gravity (m/s²) : ${planet.gravity}',
            style: AppTextStyles.bodySmall,
          ),
          Text(
            'Surface Area (km²) :  ${planet.surfaceArea}',
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
