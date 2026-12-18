import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
part 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(LanguageInitial()) {
    _loadSavedLanguage();
  }

  Future<void> changeLanguage(String languageCode) async {
    final newLocale = Locale(languageCode);
    emit(LanguageChanged(newLocale));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', languageCode);
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String? savedLanguage = prefs.getString('language_code');

    if (savedLanguage != null) {
      emit(LanguageChanged(Locale(savedLanguage)));
    } else {
      emit(LanguageChanged(const Locale('en'))); // Default to English
    }
  }
}
