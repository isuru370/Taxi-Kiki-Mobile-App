import 'package:flutter/material.dart';

import '../screens/home_screen.dart';
import '../screens/location_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/popular_places_screen.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case '/popular_places_screen':
        return MaterialPageRoute(builder: (_) => const PopularPlacesScreen());
      case '/location_screen':
        return MaterialPageRoute(builder: (_) => const LocationScreen());
      case '/home':
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
