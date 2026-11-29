import 'package:equatable/equatable.dart';

class Genre extends Equatable {
  const Genre({required this.id, required this.name});

  final int id;
  final String name;

  static List<Genre> listFrom(dynamic list) {
    if (list is! List) return const [];
    return list
        .whereType<Map<String, dynamic>>()
        .where((e) => e['id'] is int)
        .map((e) => Genre(id: e['id'] as int, name: (e['name'] as String?) ?? ''))
        .toList();
  }

  @override
  List<Object?> get props => [id, name];
}
