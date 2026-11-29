import 'dart:convert';

import 'package:filmexplore/core/constants/storage_keys.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/schedule/data/schedule_item.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Takvim kayıtlarını cihazda JSON olarak saklar.
class ScheduleRepository {
  ScheduleRepository(this._prefs);

  final SharedPreferences _prefs;

  List<ScheduleItem> load() {
    final raw = _prefs.getString(StorageKeys.schedule);
    if (raw == null) return const [];
    try {
      return (jsonDecode(raw) as List)
          .whereType<Map<String, dynamic>>()
          .map(ScheduleItem.fromJson)
          .toList();
    } catch (e) {
      debugPrint('Schedule parse failed: $e');
      return const [];
    }
  }

  Future<void> save(List<ScheduleItem> items) => _prefs.setString(
        StorageKeys.schedule,
        jsonEncode(items.map((i) => i.toJson()).toList()),
      );

  /// Eski sürümün `movie_date_<key>`, `movie_title_<key>` … kayıtlarını
  /// yeni biçime taşır, sonra eski anahtarları siler. Açılışta bir kez çağrılır.
  Future<void> migrateLegacy() async {
    final keys = _prefs.getKeys();
    final dateKeys =
        keys.where((k) => k.startsWith(StorageKeys.legacyScheduleDatePrefix)).toList();
    if (dateKeys.isEmpty) return;

    final migrated = <ScheduleItem>[];
    for (final dateKey in dateKeys) {
      final key = dateKey.substring(StorageKeys.legacyScheduleDatePrefix.length);
      final date = DateTime.tryParse(_prefs.getString(dateKey) ?? '');
      final id = _prefs.getInt('movie_id_$key');
      if (date == null || id == null) continue;
      migrated.add(
        ScheduleItem(
          movie: Movie(
            id: id,
            title: _prefs.getString('movie_title_$key') ?? '',
            posterPath: _prefs.getString('movie_poster_$key'),
            overview: _prefs.getString('movie_overview_$key') ?? '',
            releaseDate: DateTime.tryParse(_prefs.getString('movie_release_date_$key') ?? ''),
            voteAverage: _prefs.getDouble('movie_rating_$key') ?? 0,
          ),
          scheduledAt: date,
          watched: _prefs.getBool('movie_watched_$key') ?? false,
        ),
      );
    }

    final merged = {for (final i in [...load(), ...migrated]) i.movie.id: i}.values.toList();
    await save(merged);

    final legacyKeys =
        keys.where((k) => StorageKeys.legacySchedulePrefixes.any(k.startsWith)).toList();
    for (final k in legacyKeys) {
      await _prefs.remove(k);
    }
  }
}
