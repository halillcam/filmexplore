/// Ağdan veri yükleyen ekranların ortak durumu.
enum LoadStatus {
  initial,
  loading,
  success,
  failure;

  bool get isLoading => this == LoadStatus.loading || this == LoadStatus.initial;
  bool get isFailure => this == LoadStatus.failure;
  bool get isSuccess => this == LoadStatus.success;
}
