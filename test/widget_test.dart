import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taxi_kiki/bloc/language/language_cubit.dart';
import 'package:taxi_kiki/l10n/app_localizations.dart';
import 'package:taxi_kiki/screens/home_screen.dart';
import 'package:taxi_kiki/screens/onboarding_screen.dart';
import 'package:taxi_kiki/theme/app_theme.dart';

Widget _wrap(Widget child, {Locale locale = const Locale('en')}) {
  return BlocProvider(
    create: (_) => LanguageCubit(),
    child: MaterialApp(
      locale: locale,
      theme: AppTheme.light(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('Home shows call and WhatsApp buttons (EN)', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_wrap(const HomeScreen()));
    await tester.pump();
    expect(find.text('Call Now'), findsOneWidget);
    expect(find.text('Get a quote on WhatsApp'), findsOneWidget);
  });

  testWidgets('Home renders in Arabic (RTL)', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_wrap(const HomeScreen(), locale: const Locale('ar')));
    await tester.pump();
    expect(find.text('اتصل الآن'), findsOneWidget);
  });

  testWidgets('Onboarding Next goes to next page, not home', (tester) async {
    await tester.pumpWidget(_wrap(const OnboardingScreen()));
    await tester.pump();
    expect(find.text('Fast and Reliable Rides'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Easy Calling'), findsOneWidget);
  });
}
