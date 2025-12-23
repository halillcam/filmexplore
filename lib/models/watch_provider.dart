/// Watch Provider modeli - JustWatch verileri
class WatchProviders {
  String? link; // Film için deep link
  List<Provider>? flatrate; // Abonelik (Netflix, Disney+ vs.)
  List<Provider>? rent; // Kiralama
  List<Provider>? buy; // Satın alma

  WatchProviders({
    this.link,
    this.flatrate,
    this.rent,
    this.buy,
  });

  factory WatchProviders.fromJson(Map<String, dynamic> json) {
    return WatchProviders(
      link: json['link'] as String?,
      flatrate: _parseProviders(json['flatrate']),
      rent: _parseProviders(json['rent']),
      buy: _parseProviders(json['buy']),
    );
  }

  static List<Provider>? _parseProviders(dynamic data) {
    if (data == null) return null;
    if (data is! List) return null;

    try {
      return data
          .map((item) {
            try {
              return Provider.fromJson(item as Map<String, dynamic>);
            } catch (e) {
              print('Error parsing provider: $e');
              return null;
            }
          })
          .whereType<Provider>()
          .toList();
    } catch (e) {
      print('Error parsing providers list: $e');
      return null;
    }
  }

  /// Tüm sağlayıcıları tek bir listede döndür
  List<Provider> getAllProviders() {
    final allProviders = <Provider>[];
    if (flatrate != null) allProviders.addAll(flatrate!);
    if (rent != null) allProviders.addAll(rent!);
    if (buy != null) allProviders.addAll(buy!);

    // Aynı sağlayıcıları filtrele (provider_id'ye göre)
    final uniqueProviders = <int, Provider>{};
    for (var provider in allProviders) {
      if (provider.providerId != null) {
        uniqueProviders[provider.providerId!] = provider;
      }
    }

    return uniqueProviders.values.toList();
  }
}

/// Platform sağlayıcı modeli (Netflix, Disney+ vs.)
class Provider {
  int? providerId;
  String? providerName;
  String? logoPath;
  int? displayPriority;

  Provider({
    this.providerId,
    this.providerName,
    this.logoPath,
    this.displayPriority,
  });

  factory Provider.fromJson(Map<String, dynamic> json) {
    return Provider(
      providerId: json['provider_id'] as int?,
      providerName: json['provider_name'] as String?,
      logoPath: json['logo_path'] as String?,
      displayPriority: json['display_priority'] as int?,
    );
  }
}
