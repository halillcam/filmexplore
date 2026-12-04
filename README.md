# Filmexplore

Filmexplore, sinemaseverler için geliştirilmiş bir film keşif uygulamasıdır. Trend, vizyondaki ve yakında çıkacak filmleri gösterir, film ve oyuncu detaylarını sunar, izleme listesi tutar ve izlemek istediğin filmler için seçtiğin saatte hatırlatma gönderir.

Uygulama Flutter ile yazılmıştır, veriyi [TMDB](https://www.themoviedb.org/) API'sinden alır ve Google Play'de `com.natanzdev.filmexplore` paket adıyla yayındadır.

<p align="center">
  <img src="store/screenshots/tr/01_home.png" width="19%" alt="Keşfet" />
  <img src="store/screenshots/tr/02_detail.png" width="19%" alt="Film detayı" />
  <img src="store/screenshots/tr/03_search.png" width="19%" alt="Arama" />
  <img src="store/screenshots/tr/04_watchlist.png" width="19%" alt="Listem" />
  <img src="store/screenshots/tr/05_calendar.png" width="19%" alt="Takvim" />
</p>

## Özellikler

- **Keşfet:** Öne çıkan trend filmler ve "Sana özel", "Vizyonda", "Yakında", "Bugün trend", "En yüksek puanlılar" bölümleri. Bölümler paralel yüklenir; biri hata verse de diğerleri gösterilir.
- **Kişisel öneriler:** İlk kurulumda seçilen türlere göre tek istekle oluşturulan öneri listesi. Türler ayarlardan değiştirilebilir.
- **Arama:** Yazarken arama. İstekler debounce edilir, eski cevaplar yok sayılır.
- **Film detayı:** Arka plan görseli, süre, türler, puan, özet, oyuncular, YouTube fragmanı ve JustWatch kaynaklı izleme platformları (abonelik, kiralama, satın alma). Platformlar kullanıcının bölgesine göre gösterilir.
- **Oyuncu sayfası:** Biyografi, doğum bilgileri ve popülerliğe göre sıralı filmografi.
- **Listem:** Yer imi simgesiyle filmleri cihazda saklanan bir izleme listesine ekleme.
- **Takvim ve hatırlatıcılar:** Filmi bir tarih ve saate planlama, yerel bildirimle hatırlatma, izlendi olarak işaretleme, kaydırarak silme ve geri alma.
- **7 dil:** Türkçe, İngilizce, İspanyolca, Almanca, Fransızca, Rusça ve İtalyanca. Arayüzle birlikte TMDB verisi de (başlık, özet, afiş) seçilen dilde gelir.
- **Tema:** Koyu, açık ve sistem teması.
- **Hata durumları:** Bağlantı sorunlarında "Tekrar dene" ekranı, boş listeler için açıklayıcı boş ekranlar.

## Teknolojiler

| Alan | Kullanılan |
| --- | --- |
| Arayüz | Flutter, Material 3 |
| Durum yönetimi | `flutter_bloc` (Cubit), `equatable` |
| Bağımlılık yönetimi | `get_it` |
| Ağ | `dio` |
| Görseller | `cached_network_image` |
| Yerel depolama | `shared_preferences` |
| Çoklu dil | Flutter `gen-l10n` (ARB dosyaları), `intl` |
| Bildirimler | `flutter_local_notifications`, `timezone` |
| Reklam | `google_mobile_ads` |
| Test | `flutter_test`, `bloc_test` |

## Mimari

Proje **feature-first** düzendedir. Her özellik kendi klasöründe veri katmanını (`data`) ve sunum katmanını (`presentation`) barındırır. Sunum katmanı da kendi içinde iş mantığını tutan `cubit`, ekranları oluşturan `pages` ve bu ekranlardan ayrılmış `widgets` olarak bölünür. Ortak altyapı `core` altında toplanır.

```
lib/
├── main.dart                 # Başlatma: bağımlılıklar, bildirim servisi, reklamlar
├── app.dart                  # MaterialApp, uygulama geneli cubit'ler, tema ve dil
├── core/
│   ├── constants/            # API, uygulama, reklam, dil ve depolama sabitleri
│   ├── di/                   # get_it servis kayıtları
│   ├── extensions/           # BuildContext kısayolları (l10n, tema, tarih biçimi)
│   ├── network/              # Tek TMDB istemcisi ve hata modeli
│   ├── routes/               # Rota adları, router ve navigasyon kısayolları
│   ├── services/             # Bildirim ve reklam servisleri
│   ├── state/                # Ortak yükleme durumu ve DataCubit
│   ├── theme/                # Renk paleti ve açık/koyu tema
│   ├── utils/                # Harici bağlantı açma
│   └── widgets/              # Ortak arayüz parçaları
├── features/
│   ├── movies/               # Ortak film modelleri, repository ve film kartları
│   ├── home/                 # Keşfet sekmesi
│   ├── search/               # Arama sekmesi
│   ├── movie_detail/         # Film detayı
│   ├── actor/                # Oyuncu sayfası
│   ├── watchlist/            # Listem
│   ├── schedule/             # Takvim ve hatırlatıcılar
│   ├── settings/             # Dil, tema, bildirim ve tür tercihleri
│   ├── onboarding/           # Dil seçimi, tanıtım ve tür seçimi
│   └── shell/                # Alt navigasyonlu ana iskelet
└── l10n/                     # 7 dilin ARB dosyaları ve üretilen çeviri sınıfları
```

### Veri akışı

```mermaid
flowchart LR
    UI["Sayfa / Widget"] -- "olay (ör. load, toggle)" --> C["Cubit"]
    C -- "yeni state" --> UI
    C --> R["Repository"]
    R --> T["TmdbClient (Dio)"]
    T --> API[("TMDB API")]
    R --> SP[("SharedPreferences")]
```

- **Widget'lar yalnızca çizer.** Kullanıcı etkileşimini ilgili cubit'e iletir, state'e göre yeniden çizilir. Gereksiz yeniden çizimleri önlemek için `BlocSelector`, `context.select` ve `buildWhen` kullanılır.
- **Cubit'ler iş mantığını tutar.** Hata yakalama, yükleme durumları, debounce ve eski isteklerin yok sayılması burada yapılır. Tek bir kaynağı yükleyen ekranlar ortak `DataCubit<T>` sınıfını genişletir.
- **Repository'ler veriye erişimin tek noktasıdır.** `MovieRepository` TMDB'ye, `SettingsRepository`, `WatchlistRepository` ve `ScheduleRepository` cihaz depolamasına erişir. Ağ hataları `ApiException`'a çevrilir.
- **Tek ağ istemcisi.** `TmdbClient` her isteğe API anahtarını ve kullanıcının dilini otomatik ekler; dil değişince bütün istekler yeni dilde yapılır.

### Cubit'lerin kapsamı

| Cubit | Kapsam | Görevi |
| --- | --- | --- |
| `SettingsCubit` | Uygulama geneli | Dil, tema, bildirim tercihi, seçili türler |
| `WatchlistCubit` | Uygulama geneli | İzleme listesi |
| `ScheduleCubit` | Uygulama geneli | Takvim kayıtları ve hatırlatıcıların kurulması |
| `HomeCubit`, `SearchCubit` | Ana iskelet | Keşfet ve arama sekmeleri |
| `MovieDetailCubit`, `ActorCubit`, `GenreSelectionCubit` | Sayfa | Sayfa açılınca oluşturulur, kapanınca kapatılır |

Sayfaya özel cubit'ler router içinde `BlocProvider` ile oluşturulur. Rotalar `AppRoutes` sabitlerinde tanımlıdır ve `context.openMovie(movie)` gibi tip güvenli kısayollarla açılır.

### Çoklu dil

Bütün arayüz metinleri `lib/l10n/app_<dil>.arb` dosyalarındadır ve derleme sırasında tip güvenli `AppLocalizations` sınıfına çevrilir. Çoğul ifadeler (ör. "3 tür seçildi") ve TMDB'den gelen bölüm adları ICU `plural` ve `select` biçimleriyle çevrilir. Film türleri ise doğrudan TMDB'den kullanıcının dilinde alınır.

### Performans

- Ana sayfanın beş bölümü `Future.wait` ile paralel yüklenir.
- Görseller önbelleğe alınır ve bellekte ekranda kapladıkları boyuta göre küçültülerek tutulur (`memCacheWidth`). Her görsel için gösterildiği yere uygun TMDB boyutu istenir.
- Uzun listeler `ListView.builder` ve `SliverGrid` ile tembel oluşturulur; arama sonuçları sabit satır yüksekliği kullanır.
- Alt navigasyondaki sekmeler ilk açıldıklarında oluşturulur, sonra durumları korunur.
- Fontlar çalışma anında indirilmez; uygulama paketine yalnızca kullanılan görseller eklenir.
- Reklam SDK'sı ilk kare çizildikten sonra başlatılır.

### Bildirimler ve izinler

Uygulama açılışta izin istemez. Bildirim izni yalnızca kullanıcı ilk hatırlatıcıyı kurarken istenir. Tam zamanlı alarm izni varsa hatırlatıcı tam seçilen saatte, yoksa Android'in izin verdiği en yakın zamanda gönderilir; kullanıcı sistem ayarlarına yönlendirilmez. Bildirim metni ekleme anındaki dilde saklanır, böylece bildirimler kapatılıp açıldığında hatırlatıcılar yeniden kurulabilir.

### Reklamlar

Banner ve geçiş reklamları `AdService` üzerinden yönetilir ve `AdsConfig` ile tek yerden açılıp kapatılabilir. Debug derlemelerde her zaman Google'ın test reklam kimlikleri kullanılır; gerçek reklamlar yalnızca release derlemede yüklenir.

### Güvenlik

TMDB API anahtarı koda ve depoya yazılmaz; derleme sırasında git dışında tutulan bir dosyadan `--dart-define-from-file` ile okunur. Release derlemesi yalnızca upload anahtarıyla imzalanır; imza bilgileri bulunamazsa derleme durur.

## Testler

`test/` klasöründe model ayrıştırma, yerel depolama (eski sürüm verilerinin taşınması dahil), izleme listesi ve arama cubit'inin debounce davranışı için birim testleri bulunur.

## Mağaza dosyaları

`store/` klasörü Play Store'a ait dosyaları içerir: 7 dilde sürüm notları, 7 dilde 1080×1920 mağaza görselleri, 7 dilde 1024×500 öne çıkan grafik (banner) ve bu görselleri uygulamanın gerçek verisiyle yeniden üreten script'ler.

## Veri kaynağı

Film verileri [TMDB](https://www.themoviedb.org/) API'sinden alınır. İzleme platformu bilgileri JustWatch tarafından sağlanır. Bu ürün TMDB API'sini kullanır ancak TMDB tarafından onaylanmamış veya sertifikalandırılmamıştır.
