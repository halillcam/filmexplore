import 'package:equatable/equatable.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';

/// Takvime eklenmiş, belirli bir zamanda izlenecek film.
class ScheduleItem extends Equatable {
  const ScheduleItem({
    required this.movie,
    required this.scheduledAt,
    this.watched = false,
    this.reminderTitle = '',
    this.reminderBody = '',
  });

  factory ScheduleItem.fromJson(Map<String, dynamic> json) => ScheduleItem(
        movie: Movie.fromJson(json['movie'] as Map<String, dynamic>),
        scheduledAt: DateTime.parse(json['scheduled_at'] as String),
        watched: (json['watched'] as bool?) ?? false,
        reminderTitle: (json['reminder_title'] as String?) ?? '',
        reminderBody: (json['reminder_body'] as String?) ?? '',
      );

  final Movie movie;
  final DateTime scheduledAt;
  final bool watched;

  /// Bildirim metni ekleme anındaki dilde saklanır; bildirimler yeniden
  /// açıldığında tekrar zamanlanabilmesi için.
  final String reminderTitle;
  final String reminderBody;

  /// Bildirim kimliği: her filmin en fazla bir hatırlatıcısı olur.
  int get notificationId => movie.id;

  bool get isUpcoming => !watched && scheduledAt.isAfter(DateTime.now());

  ScheduleItem copyWith({bool? watched}) => ScheduleItem(
        movie: movie,
        scheduledAt: scheduledAt,
        watched: watched ?? this.watched,
        reminderTitle: reminderTitle,
        reminderBody: reminderBody,
      );

  Map<String, dynamic> toJson() => {
        'movie': movie.toJson(),
        'scheduled_at': scheduledAt.toIso8601String(),
        'watched': watched,
        'reminder_title': reminderTitle,
        'reminder_body': reminderBody,
      };

  @override
  List<Object?> get props => [movie.id, scheduledAt, watched];
}
