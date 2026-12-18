import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:taxi_kiki/routes/route.dart';
import 'package:taxi_kiki/services/place_service.dart';
import 'bloc/language/language_cubit.dart';
import 'bloc/location/location_bloc.dart';
import 'services/location_service.dart';

class MyApp extends StatefulWidget {
  final bool isFirstTime;
  const MyApp({super.key, required this.isFirstTime});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  initState() {
    super.initState();
    requestLocationPermission();
  }

  Future<void> requestLocationPermission() async {
    var status = await Permission.location.request();
    if (status.isGranted) {
      log("Location permission granted");
    } else {
      log("Location permission denied");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LanguageCubit>(
          create: (_) => LanguageCubit(),
        ),
        BlocProvider<LocationBloc>(
          create: (_) => LocationBloc(LocationService(), PlaceService()),
        ),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          Locale locale =
              (state is LanguageChanged) ? state.locale : const Locale('en');

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Taxi Kiki',
            locale: locale,
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(primarySwatch: Colors.blue),
            builder: (context, child) {
              return Directionality(
                textDirection: TextDirection.ltr,
                child: child!,
              );
            },
            initialRoute: widget.isFirstTime ? '/' : '/home',
            onGenerateRoute: AppRoutes.generateRoute,
          );
        },
      ),
    );
  }
}
