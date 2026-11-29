import 'dart:ui';

import 'package:filmexplore/core/constants/app_languages.dart';
import 'package:filmexplore/core/network/tmdb_client.dart';
import 'package:filmexplore/features/settings/data/settings_repository.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Uygulama genelindeki tercihler: dil, tema, bildirimler, tür seçimi.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._repository, this._client)
      : super(
          SettingsState(
            language: _initialLanguage(_repository),
            themeMode: _repository.themeMode,
            notificationsEnabled: _repository.notificationsEnabled,
            selectedGenreIds: _repository.selectedGenreIds,
          ),
        ) {
    _client.language = state.language;
  }

  final SettingsRepository _repository;
  final TmdbClient _client;

  /// Kayıtlı dil yoksa cihaz dili (destekleniyorsa) kullanılır.
  static AppLanguage _initialLanguage(SettingsRepository repo) {
    final saved = repo.languageCode;
    if (saved != null) return AppLanguages.byCode(saved);
    return AppLanguages.byCode(PlatformDispatcher.instance.locale.languageCode);
  }

  Future<void> setLanguage(AppLanguage language) async {
    _client.language = language;
    emit(state.copyWith(language: language));
    await _repository.setLanguageCode(language.code);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    await _repository.setThemeMode(mode);
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    emit(state.copyWith(notificationsEnabled: enabled));
    await _repository.setNotificationsEnabled(enabled);
  }

  Future<void> setSelectedGenres(List<int> ids) async {
    emit(state.copyWith(selectedGenreIds: List.unmodifiable(ids)));
    await _repository.setSelectedGenreIds(ids);
  }
}
