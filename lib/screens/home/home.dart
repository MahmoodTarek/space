import 'package:flutter/material.dart';
import 'package:space/helpers/app_text_style.dart';
import 'package:space/helpers/mock_data.dart';
import 'package:space/screens/home/widgets/planet_section.dart';
import 'package:space/widgets/custom_app_bar.dart';
import 'package:space/widgets/custom_button.dart';
import 'package:space/widgets/space_scaffold.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const screenName = 'home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentPosition = 0;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery
        .of(context)
        .size
        .height;
    return SpaceScaffold(
      padding: EdgeInsets.only(
        left: 16,
        bottom: 22,
        right: 16,
        top: screenHeight / 14,
      ),
      appBar: CustomAppBar(titleText: 'Explore'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Which planet\nwould you like to explore?',
            style: AppTextStyles.headingMedium,
          ),
          const SizedBox(height: 24),
          PlanetSection(
            onPageChanged: (index) {
              setState(() {
                currentPosition = index;
              });
            },
          ),
        ],
      ),
      bottomButton: CustomButton(
        title: 'Explore',
        onPressed: () {
          Navigator.of(
            context,
          ).pushNamed('details', arguments: planets[currentPosition]);
        },
      ),
    );
  }
}
