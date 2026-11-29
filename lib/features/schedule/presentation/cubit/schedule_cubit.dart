import 'package:filmexplore/core/services/notification_service.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/schedule/data/schedule_item.dart';
import 'package:filmexplore/features/schedule/data/schedule_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// [ScheduleCubit.add] sonucu.
enum ScheduleResult { scheduled, savedWithoutReminder, permissionDenied }

/// Takvim. State, tarihe göre sıralı kayıt listesidir.
class ScheduleCubit extends Cubit<List<ScheduleItem>> {
  ScheduleCubit(this._repository, this._notifications) : super(_sorted(_repository.load()));

  final ScheduleRepository _repository;
  final NotificationService _notifications;

  bool contains(int movieId) => state.any((i) => i.movie.id == movieId);

  /// Filmi takvime ekler (aynı film varsa günceller) ve gerekiyorsa hatırlatıcı kurar.
  Future<ScheduleResult> add({
    required Movie movie,
    required DateTime at,
    required bool notificationsEnabled,
    required String reminderTitle,
    required String reminderBody,
  }) async {
    final item = ScheduleItem(
      movie: movie,
      scheduledAt: at,
      reminderTitle: reminderTitle,
      reminderBody: reminderBody,
    );
    await _persist([...state.where((i) => i.movie.id != movie.id), item]);

    if (!notificationsEnabled || !item.isUpcoming) return ScheduleResult.savedWithoutReminder;
    if (!await _notifications.requestPermission()) return ScheduleResult.permissionDenied;
    await _scheduleReminder(item);
    return ScheduleResult.scheduled;
  }

  Future<void> toggleWatched(int movieId) async {
    final updated = state
        .map((i) => i.movie.id == movieId ? i.copyWith(watched: !i.watched) : i)
        .toList();
    await _persist(updated);
    final item = updated.firstWhere((i) => i.movie.id == movieId);
    if (item.watched) await _notifications.cancel(item.notificationId);
  }

  Future<void> remove(int movieId) async {
    await _notifications.cancel(movieId);
    await _persist(state.where((i) => i.movie.id != movieId).toList());
  }

  /// Silinen kaydı geri alır (snackbar "Geri al" için).
  Future<void> restore(ScheduleItem item, {required bool notificationsEnabled}) async {
    await _persist([...state, item]);
    if (notificationsEnabled && item.isUpcoming) await _scheduleReminder(item);
  }

  Future<void> clearAll() async {
    await _notifications.cancelAll();
    await _persist(const []);
  }

  /// Bildirim ayarı değişince hatırlatıcıları iptal eder ya da yeniden kurar.
  Future<void> syncReminders({required bool enabled}) async {
    if (!enabled) {
      await _notifications.cancelAll();
      return;
    }
    for (final item in state.where((i) => i.isUpcoming)) {
      await _scheduleReminder(item);
    }
  }

  Future<void> _scheduleReminder(ScheduleItem item) async {
    if (item.reminderTitle.isEmpty) return;
    try {
      await _notifications.schedule(
        id: item.notificationId,
        title: item.reminderTitle,
        body: item.reminderBody,
        at: item.scheduledAt,
      );
    } catch (e) {
      debugPrint('Reminder schedule failed: $e');
    }
  }

  Future<void> _persist(List<ScheduleItem> items) async {
    final sorted = _sorted(items);
    emit(sorted);
    await _repository.save(sorted);
  }

  static List<ScheduleItem> _sorted(List<ScheduleItem> items) =>
      List.unmodifiable([...items]..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt)));
}
