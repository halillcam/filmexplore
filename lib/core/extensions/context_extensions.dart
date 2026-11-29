import 'package:filmexplore/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension BuildContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  String get localeName => Localizations.localeOf(this).toLanguageTag();

  /// Kullanıcının dilinde uzun tarih (ör. 12 Mart 2025).
  String formatDate(DateTime date) => DateFormat.yMMMd(localeName).format(date);

  /// Kullanıcının dilinde tarih + saat.
  String formatDateTime(DateTime date) =>
      DateFormat.yMMMd(localeName).add_Hm().format(date);

  void showSnack(String message, {SnackBarAction? action}) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), action: action));
  }
}
