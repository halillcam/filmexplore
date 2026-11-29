import 'package:equatable/equatable.dart';
import 'package:filmexplore/core/state/load_status.dart';

/// Tek bir veri parçası yükleyen ekranlar için genel state.
class DataState<T> extends Equatable {
  const DataState({this.status = LoadStatus.initial, this.data});

  const DataState.loading() : this(status: LoadStatus.loading);
  const DataState.success(T value) : this(status: LoadStatus.success, data: value);
  const DataState.failure() : this(status: LoadStatus.failure);

  final LoadStatus status;
  final T? data;

  @override
  List<Object?> get props => [status, data];
}
