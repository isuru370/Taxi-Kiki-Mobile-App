/// Business details in one place. Change here, not inside screens.
class AppConfig {
  AppConfig._();

  /// Phone number in international format, digits only (no + or spaces).
  static const String phoneDigits = '96555430177';
  static String get phoneDisplay => '+$phoneDigits';

  static const String website = 'https://taxikiki.com';
  static const String email = 'taxikiki@gmail.com';

  /// Default map centre (Kuwait City) until the user's location is known.
  static const double defaultLat = 29.3759;
  static const double defaultLng = 47.9774;
}
