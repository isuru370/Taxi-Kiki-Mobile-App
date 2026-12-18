import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taxi_kiki/app.dart';
import 'package:taxi_kiki/simple_bloc_observer.dart';

void main() async{
  WidgetsBinding widgetsBinding =   WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = SimpleBlocObserver();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  FlutterNativeSplash.remove();

  runApp(MyApp(isFirstTime: isFirstTime));
}
