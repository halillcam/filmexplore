import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:flutter/foundation.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Bildirim servisini başlat
  static Future<void> initialize() async {
    // Zaman dilimi veritabanını başlat
    tz.initializeTimeZones();

    // Android ayarları
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS ayarları
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    // Genel başlatma ayarları
    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    // Servisi başlat
    await _notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // Bildirime tıklandığında yapılacak işlemler
        if (kDebugMode) {
          print('Bildirime tıklandı: ${response.payload}');
        }
      },
    );

    // Android için kanal oluşturmayı ve izinleri ele al
    await _ensureAndroidNotificationChannel();

    // İzinleri iste
    await _requestPermissions();
  }

  /// Bildirim izinlerini iste
  static Future<void> _requestPermissions() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation = _notificationsPlugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

      if (androidImplementation != null) {
        await androidImplementation.requestNotificationsPermission();
        // Android 12+ için exact alarm izni (zamanlama doğruluğu için gerekli)
        try {
          final bool? canScheduleExact =
              await androidImplementation.canScheduleExactNotifications();
          if (canScheduleExact == false) {
            await androidImplementation.requestExactAlarmsPermission();
          }
        } catch (_) {
          // Eski sürümlerde mevcut değilse sessiz geç
        }
        if (kDebugMode) {
          print('Android bildirim izni istendi');
        }
      }
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      // iOS için izinler initialize sırasında DarwinInitializationSettings ile istendi.
      if (kDebugMode) {
        print('iOS izinleri initialize aşamasında istendi');
      }
    }
  }

  /// Bildirim izinlerini kontrol et ve gerekirse tekrar iste
  static Future<bool> checkAndRequestPermissions() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation = _notificationsPlugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

      // Mevcut izin durumunu kontrol et
      final bool? granted = await androidImplementation?.areNotificationsEnabled();

      if (granted == false) {
        // İzin verilmemişse tekrar iste
        final bool? result = await androidImplementation?.requestNotificationsPermission();
        if (result != true) return false;
      }

      // Android 12+ için exact alarm iznini doğrula
      try {
        final bool? canScheduleExact = await androidImplementation?.canScheduleExactNotifications();
        if (canScheduleExact == false) {
          await androidImplementation?.requestExactAlarmsPermission();
          final bool? grantedExact = await androidImplementation?.canScheduleExactNotifications();
          if (grantedExact != true) {
            if (kDebugMode) {
              print('Exact alarm izni verilmedi: Zamanlama başarısız olabilir');
            }
            return false;
          }
        }
      } catch (_) {
        // API mevcut değilse sorun etme
      }

      return true;
    }
    return true; // iOS ve diğer platformlar için
  }

  /// Zamanlanmış bildirim gönder
  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    try {
      // Zaman dilimi dönüşümü
      final tz.TZDateTime scheduledTZDate = tz.TZDateTime.from(
        scheduledDate,
        tz.local,
      );

      // Android bildirim detayları
      const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
        'movie_reminder_channel',
        'Film Hatırlatıcıları',
        channelDescription: 'İzlenecek filmler için hatırlatıcılar',
        importance: Importance.max,
        priority: Priority.high,
        showWhen: true,
        enableVibration: true,
        playSound: true,
        enableLights: true,
        channelShowBadge: true,
        ongoing: false,
        autoCancel: true,
        visibility: NotificationVisibility.public,
      );

      // iOS bildirim detayları
      const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      // Platform detaylarını birleştir
      const NotificationDetails notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      // Bildirimi zamanla
      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        scheduledTZDate,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: payload,
      );

      if (kDebugMode) {
        print('Bildirim zamanlandı: $title - ${scheduledTZDate.toString()}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Bildirim zamanlama hatası: $e');
      }
      rethrow;
    }
  }

  /// Belirli bir bildirimi iptal et
  static Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
    if (kDebugMode) {
      print('Bildirim iptal edildi: $id');
    }
  }

  /// Tüm bildirimleri iptal et
  static Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
    if (kDebugMode) {
      print('Tüm bildirimler iptal edildi');
    }
  }

  /// Bekleyen bildirimleri listele
  static Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notificationsPlugin.pendingNotificationRequests();
  }

  /// Android 8.0+ için kanalın varlığını ve önemini garanti altına al
  static Future<void> _ensureAndroidNotificationChannel() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    final AndroidFlutterLocalNotificationsPlugin? android = _notificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;
    try {
      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'movie_reminder_channel',
        'Film Hatırlatıcıları',
        description: 'İzlenecek filmler için hatırlatıcılar',
        importance: Importance.max,
        showBadge: true,
      );
      await android.createNotificationChannel(channel);
    } catch (e) {
      if (kDebugMode) {
        print('Kanal oluşturma hatası: $e');
      }
    }
  }
}
