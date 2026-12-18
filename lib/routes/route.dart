import 'package:flutter/material.dart';
import 'package:taxi_kiki/screens/location_screen.dart';
import 'package:taxi_kiki/screens/onboarding_screen.dart';
import 'package:taxi_kiki/screens/popular_places_screen.dart';

import '../screens/home_screen.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => OnboardingScreen());
      case '/home':
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case '/popular_places_screen':
        return MaterialPageRoute(builder: (_) => PopularPlacesScreen());
      case '/location_screen':
        return MaterialPageRoute(builder: (_) => LocationScreen());
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                    child: Text('No route defined for ${settings.name}'),
                  ),
                ));
    }
  }
}
