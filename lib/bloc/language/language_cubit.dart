import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  static const _key = 'language_code';

  LanguageCubit() : super(LanguageInitial()) {
    _loadSavedLanguage();
  }

  Future<void> changeLanguage(String languageCode) async {
    emit(LanguageChanged(Locale(languageCode)));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, languageCode);
  }

  Future<void> toggle() async {
    final isEn = state is! LanguageChanged ||
        (state as LanguageChanged).locale.languageCode == 'en';
    await changeLanguage(isEn ? 'ar' : 'en');
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    emit(LanguageChanged(Locale(prefs.getString(_key) ?? 'en')));
  }
}
