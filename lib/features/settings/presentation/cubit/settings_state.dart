import 'package:equatable/equatable.dart';
import 'package:filmexplore/core/constants/app_languages.dart';
import 'package:flutter/material.dart';

class SettingsState extends Equatable {
  const SettingsState({
    required this.language,
    required this.themeMode,
    required this.notificationsEnabled,
    required this.selectedGenreIds,
  });

  final AppLanguage language;
  final ThemeMode themeMode;
  final bool notificationsEnabled;
  final List<int> selectedGenreIds;

  SettingsState copyWith({
    AppLanguage? language,
    ThemeMode? themeMode,
    bool? notificationsEnabled,
    List<int>? selectedGenreIds,
  }) {
    return SettingsState(
      language: language ?? this.language,
      themeMode: themeMode ?? this.themeMode,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      selectedGenreIds: selectedGenreIds ?? this.selectedGenreIds,
    );
  }

  @override
  List<Object?> get props => [language.code, themeMode, notificationsEnabled, selectedGenreIds];
}
