import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../services/alarm_service.dart';

class AlarmController extends GetxController {
  final AlarmService _service = AlarmService();

  final RxBool siap = false.obs;
  final RxString status = 'Alarm belum dijadwalkan.'.obs;
  final RxInt idAktif = (-1).obs;

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  Future<void> _init() async {
    if (kIsWeb) {
      siap.value = true;
      status.value = 'Mode Chrome: alarm disimulasikan selama tab terbuka.';
      _service.onWebFired = () {
        status.value = 'Alarm berbunyi! Notifikasi browser dikirim.';
      };
      return;
    }
    if (!_service.didukung) {
      status.value = 'Alarm Manager hanya berjalan di Android.';
      return;
    }
    await _service.init();
    siap.value = true;
  }

  Future<void> jadwalkan(Duration delay) async {
    if (!siap.value) {
      Get.snackbar('Info', 'Alarm Manager belum siap.');
      return;
    }

    final int id = DateTime.now().millisecondsSinceEpoch.remainder(100000);
    final bool berhasil = await _service.schedule(delay: delay, id: id);

    if (berhasil) {
      idAktif.value = id;
      status.value = 'Alarm ${delay.inSeconds} detik dijadwalkan.';
      Get.snackbar(
        'Alarm dijadwalkan',
        'Tunggu ${delay.inSeconds} detik, lalu cek notifikasi.',
      );
    } else {
      status.value = 'Gagal menjadwalkan alarm.';
    }
  }

  Future<void> batalkan() async {
    if (idAktif.value < 0) return;
    await _service.cancel(idAktif.value);
    idAktif.value = -1;
    status.value = 'Alarm dibatalkan.';
    Get.snackbar('Dibatalkan', 'Alarm yang terjadwal sudah dihapus.');
  }
}
