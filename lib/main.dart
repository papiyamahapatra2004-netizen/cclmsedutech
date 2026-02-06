import 'dart:io';
import 'package:device_preview/device_preview.dart';
import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/Splash.dart';
import 'package:edutech/Student/Controller/internetCheckController.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  DependencyInjection.init();
  Get.put(GetController());
  Get.put(Coursecontroller());
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final getx = Get.find<GetController>();
    if (Platform.isWindows) {
      return DevicePreview(
        enabled: true,
        builder: (context) => const GetMaterialApp(
          debugShowCheckedModeBanner: false,
          useInheritedMediaQuery: true,
          home: Splash(),
        ),
      );
    } else {
      return Obx(
        () => GetMaterialApp(
          theme: Appcolor.lightthem,
          darkTheme: Appcolor.darkthem,
          themeMode: getx.isdarkMode.value ? ThemeMode.dark : ThemeMode.light,
          debugShowCheckedModeBanner: false,
          home: Splash(),
        ),
      );
    }
  }
}
