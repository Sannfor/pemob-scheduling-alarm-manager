/// Versi non-web: tidak ada browser notification.
bool get webNotificationSupported => false;

Future<bool> requestWebNotificationPermission() async => false;

Future<bool> showWebNotification({
  required String title,
  required String body,
}) async {
  return false;
}
