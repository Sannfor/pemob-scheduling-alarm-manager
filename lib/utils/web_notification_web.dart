import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// Browser Notification API (Chrome).
bool get webNotificationSupported => true;

Future<bool> requestWebNotificationPermission() async {
  try {
    if (web.Notification.permission == 'granted') return true;
    if (web.Notification.permission == 'denied') return false;

    final JSString result = await web.Notification.requestPermission().toDart;
    return result.toDart == 'granted';
  } catch (_) {
    return false;
  }
}

Future<bool> showWebNotification({
  required String title,
  required String body,
}) async {
  try {
    final bool granted = await requestWebNotificationPermission();
    if (!granted) return false;

    web.Notification(
      title,
      web.NotificationOptions(
        body: body,
        icon: 'icons/Icon-192.png',
        tag: 'scheduling-demo',
      ),
    );
    return true;
  } catch (_) {
    return false;
  }
}
