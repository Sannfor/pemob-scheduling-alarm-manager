# Alarm Manager — Scheduling (2/5)

Latihan **Alarm Manager** untuk menjadwalkan callback pada waktu tertentu melalui `android_alarm_manager_plus` dan menampilkan hasilnya sebagai notifikasi.

## Fitur

- Menjadwalkan alarm **5 detik** atau **10 detik**.
- Android memakai `AndroidAlarmManager.oneShot` dengan `wakeup`, `allowWhileIdle`, dan `rescheduleOnReboot`; callback berjalan di isolate terpisah dan mengirim notifikasi lokal.
- Membatalkan alarm aktif dengan `AndroidAlarmManager.cancel`.
- Status jadwal dan hasil dapat dipantau di layar.
- Chrome menyediakan simulasi timer + Browser Notification API selama tab terbuka.

## Struktur

```text
lib/
├── controllers/alarm_controller.dart
├── services/alarm_service.dart
├── views/alarm_view.dart
├── utils/web_notification*.dart
└── main.dart
```

## Menjalankan

```bash
flutter pub get
flutter run -d emulator-5554
```

Izin notifikasi diminta saat inisialisasi; izinkan agar hasil alarm terlihat. Untuk mencoba cepat di browser: `flutter run -d chrome`.

## Pemeriksaan

```bash
flutter analyze
flutter test
```
