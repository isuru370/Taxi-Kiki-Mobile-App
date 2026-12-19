import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'bloc/language/language_cubit.dart';
import 'bloc/location/location_bloc.dart';
import 'l10n/app_localizations.dart';
import 'routes/route.dart';
import 'services/location_service.dart';
import 'theme/app_theme.dart';

class MyApp extends StatelessWidget {
  final bool isFirstTime;
  const MyApp({super.key, required this.isFirstTime});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LanguageCubit>(create: (_) => LanguageCubit()),
        BlocProvider<LocationBloc>(
          create: (_) => LocationBloc(LocationService()),
        ),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          final locale =
              state is LanguageChanged ? state.locale : const Locale('en');

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (ctx) => AppLocalizations.of(ctx).title,
            locale: locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.light(),
            initialRoute: isFirstTime ? '/' : '/home',
            onGenerateRoute: AppRoutes.generateRoute,
          );
        },
      ),
    );
  }
}
