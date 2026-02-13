import 'dart:developer';
import 'dart:io';
import 'package:device_preview/device_preview.dart';
import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/Splash.dart';
import 'package:edutech/Student/Controller/internetCheckController.dart';
import 'package:edutech/getController/examTimerGetx.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initPrefs();
  DependencyInjection.init();
  Get.put(GetController());
  Get.put(Coursecontroller());
  Get.put(TimerController());
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

late SharedPreferences prefsMain;

Future<void> initPrefs() async {
  prefsMain = await SharedPreferences.getInstance();
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final getx = Get.find<GetController>();

  @override
  void initState() {
    super.initState();
    loadTheme();
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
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
      log("message");
      return Obx(
        () => GetMaterialApp(
          theme: Appcolor.lightthem,
          darkTheme: Appcolor.darkthem,
          defaultTransition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 200),

          themeMode: getx.isdarkMode.value ? ThemeMode.dark : ThemeMode.light,
          debugShowCheckedModeBanner: false,
          home: Splash(),
        ),
      );
    }
  }
}
