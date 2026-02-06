import 'dart:io';
import 'package:device_preview/device_preview.dart';
import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/Splash.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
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
  final getx = Get.find<GetController>(); // এখানে ডিফাইন করুন

  @override
  void initState() {
    super.initState();
    loadTheme(); // initState এ কল করুন
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    // SharedPreferences থেকে ডাটা নিয়ে GetX ভেরিয়েবলে সেট করা
    getx.isdarkMode.value = prefs.getBool('isDarkMode') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isWindows) {
      return DevicePreview(
        enabled: true,
        builder: (context) => const GetMaterialApp(
          debugShowCheckedModeBanner: false,
          home: Splash(),
        ),
      );
    } else {
      return Obx(
        () => GetMaterialApp(
          theme: Appcolor.lightthem,
          darkTheme: Appcolor.darkthem,
          // GetX ভেরিয়েবল অনুযায়ী থিম মোড সেট হবে
          themeMode: getx.isdarkMode.value ? ThemeMode.dark : ThemeMode.light,
          debugShowCheckedModeBanner: false,
          home: Splash(),
        ),
      );
    }
  }
}