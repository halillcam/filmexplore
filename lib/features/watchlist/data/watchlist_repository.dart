import 'dart:convert';

import 'package:filmexplore/core/constants/storage_keys.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// İzleme listesini cihazda JSON olarak saklar.
class WatchlistRepository {
  WatchlistRepository(this._prefs);

  final SharedPreferences _prefs;

  List<Movie> load() {
    final raw = _prefs.getString(StorageKeys.watchlist);
    if (raw == null) return const [];
    try {
      return (jsonDecode(raw) as List)
          .whereType<Map<String, dynamic>>()
          .map(Movie.fromJson)
          .toList();
    } catch (e) {
      debugPrint('Watchlist parse failed: $e');
      return const [];
    }
  }

  Future<void> save(List<Movie> movies) => _prefs.setString(
        StorageKeys.watchlist,
        jsonEncode(movies.map((m) => m.toJson()).toList()),
      );
}
