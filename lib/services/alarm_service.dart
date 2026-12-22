import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';

import '../utils/web_notification.dart';

/// Membungkus AndroidAlarmManager dan notifikasi lokal.
class AlarmService {
  static const String channelId = 'alarm_channel';
  static const String channelName = 'Alarm Notification';
  static const int notificationId = 501;

  Timer? _webTimer;
  void Function()? onWebFired;

  bool get didukung =>
      kIsWeb || defaultTargetPlatform == TargetPlatform.android;

  Future<void> init() async {
    if (!didukung || kIsWeb) return;

    await AndroidAlarmManager.initialize();
    await _initNotification();
  }

  Future<void> _initNotification() async {
    final FlutterLocalNotificationsPlugin plugin =
        FlutterLocalNotificationsPlugin();

    const AndroidInitializationSettings android =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings settings = InitializationSettings(
      android: android,
    );

    await plugin.initialize(settings);
    await plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  Future<bool> schedule({
    required Duration delay,
    required int id,
  }) async {
    if (kIsWeb) {
      _webTimer?.cancel();
      await requestWebNotificationPermission();
      _webTimer = Timer(delay, () async {
        await showWebNotification(
          title: 'Alarm berbunyi!',
          body: 'Simulasi Alarm Manager ${delay.inSeconds} detik di Chrome.',
        );
        onWebFired?.call();
      });
      return true;
    }

    if (!didukung) return false;

    return AndroidAlarmManager.oneShot(
      delay,
      id,
      alarmCallback,
      wakeup: true,
      exact: false,
      allowWhileIdle: true,
      rescheduleOnReboot: true,
      params: <String, dynamic>{'id': id},
    );
  }

  Future<bool> cancel(int id) async {
    if (kIsWeb) {
      _webTimer?.cancel();
      _webTimer = null;
      return true;
    }
    if (!didukung) return false;
    return AndroidAlarmManager.cancel(id);
  }
}

/// Callback ini berjalan di isolate alarm, jadi plugin notifikasi harus
/// diinisialisasi ulang di dalam callback.
@pragma('vm:entry-point')
Future<void> alarmCallback() async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();

  final FlutterLocalNotificationsPlugin plugin =
      FlutterLocalNotificationsPlugin();

  const AndroidInitializationSettings android =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  const InitializationSettings settings = InitializationSettings(
    android: android,
  );
  await plugin.initialize(settings);

  const AndroidNotificationDetails details = AndroidNotificationDetails(
    AlarmService.channelId,
    AlarmService.channelName,
    channelDescription: 'Notifikasi dari Alarm Manager',
    importance: Importance.max,
    priority: Priority.high,
    icon: '@mipmap/ic_launcher',
  );

  await plugin.show(
    AlarmService.notificationId,
    'Alarm berbunyi!',
    'Alarm Manager berhasil menjalankan callback.',
    const NotificationDetails(android: details),
    payload: 'alarm',
  );

  debugPrint('AlarmManager: callback berjalan pada ${DateTime.now()}');
}
