import 'package:flutter/material.dart';
import 'package:space/helpers/app_text_style.dart';
import 'package:space/helpers/assets.dart';
import 'package:space/widgets/custom_button.dart';
import 'package:space/widgets/space_scaffold.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const screenName = 'login';

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      backgroundImage: Assets.bgLogin,
      position: Alignment.centerLeft,
      padding: EdgeInsets.only(left: 16),
      content: Text(
        'Explore\nThe\nUniverse',
        style: AppTextStyles.headingLarge,
      ),
      bottomButton: CustomButton(
        title: 'Explore',
        onPressed: () {
          Navigator.of(context).pushReplacementNamed('home');
        },
      ),
    );
  }
}
