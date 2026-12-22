import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:alarm_manager/controllers/alarm_controller.dart';
import 'package:alarm_manager/main.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets('menampilkan kontrol Alarm Manager', (WidgetTester tester) async {
    Get.put(AlarmController());
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Alarm Manager'), findsOneWidget);
    expect(find.text('Scheduling Alarm'), findsOneWidget);
    expect(find.text('Alarm 5 Detik'), findsOneWidget);
    expect(find.text('Alarm 10 Detik'), findsOneWidget);
    expect(find.text('Batalkan Alarm'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
