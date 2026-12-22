import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/alarm_controller.dart';
import 'views/alarm_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(AlarmController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Alarm Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFEA580C)),
        scaffoldBackgroundColor: const Color(0xFFFFF7ED),
      ),
      home: const AlarmView(),
    );
  }
}
