import 'package:shared_preferences/shared_preferences.dart';

/// Bildirim ayarlarını yöneten servis sınıfı
class NotificationPreferenceService {
  static const String _notificationsEnabledKey = 'notifications_enabled';

  /// Bildirimlerin açık/kapalı durumunu kaydet
  static Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notificationsEnabledKey, enabled);
  }

  /// Bildirimlerin açık/kapalı durumunu oku
  /// Varsayılan olarak true (açık)
  static Future<bool> areNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_notificationsEnabledKey) ?? true;
  }
}
