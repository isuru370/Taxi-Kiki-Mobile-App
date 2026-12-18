part of 'language_cubit.dart';

@immutable
sealed class LanguageState {}

final class LanguageInitial extends LanguageState {}

class LanguageChanged extends LanguageState {
  final Locale locale;
  LanguageChanged(this.locale);
}
