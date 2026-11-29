import 'package:filmexplore/core/state/data_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Tek bir async kaynağı yükleyen, tekrar denemeyi destekleyen cubit.
/// Detay, oyuncu ve tür listesi gibi ekranlar bunu genişletir.
abstract class DataCubit<T> extends Cubit<DataState<T>> {
  DataCubit() : super(const DataState());

  @protected
  Future<T> fetch();

  Future<void> load() async {
    emit(DataState<T>.loading());
    try {
      final value = await fetch();
      if (!isClosed) emit(DataState<T>.success(value));
    } catch (e) {
      debugPrint('$runtimeType failed: $e');
      if (!isClosed) emit(DataState<T>.failure());
    }
  }
}
