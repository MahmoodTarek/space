import 'package:flutter/material.dart';
import 'package:space/helpers/colors_manager.dart';
import 'package:space/screens/home/home.dart';
import 'package:space/screens/login/login.dart';
import 'package:space/screens/planet_details/planet_details.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: LoginScreen.screenName,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case LoginScreen.screenName:
            return MaterialPageRoute(
              builder: (_) => const LoginScreen(),
              settings: settings,
            );
          case HomeScreen.screenName:
            return MaterialPageRoute(
              builder: (_) => const HomeScreen(),
              settings: settings,
            );
          case PlanetDetails.screenName:
            return PageRouteBuilder(
              pageBuilder: (_, __, ___) => const PlanetDetails(),
              settings: settings,
              transitionDuration: const Duration(milliseconds: 150),
              reverseTransitionDuration: const Duration(milliseconds: 150),
              opaque: true,
            );
        }
        return null;
      },
      theme: ThemeData(
        fontFamily: 'space_grotesk',
        scaffoldBackgroundColor: ColorsManager.smokyBlack,
      ),
    );
  }
}
