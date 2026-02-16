import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:edutech/Student/Controller/AttendanceController.dart';
import 'package:edutech/Student/View/Student_main_layout.dart';
import 'package:edutech/Student/View/wellcomeScreen.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/Student/Model/User.dart';
import 'package:edutech/core/User_data.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController usernameCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  static final getx = Get.find<GetController>();

  bool isLoading = false;
  bool obscurePassword = true;
  RxString deviceid = ''.obs;

  Future<void> saveUserSession(String token, Map<String, dynamic> info) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);
    await prefs.setString("user_info", jsonEncode(info));
  }

  Future<Map<String, dynamic>> getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return {};

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return {};
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      return {"latitude": position.latitude, "longitude": position.longitude};
    } catch (e) {
      return {};
    }
  }
  Future<Map<String, dynamic>> getDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return {
        "device_type": "android",
        "device_name": androidInfo.model,
        "device_id": androidInfo.id,
      };
    } else if (Platform.isWindows) {
      WindowsDeviceInfo windowsInfo = await deviceInfo.windowsInfo;
      return {
        "device_type": "windows",
        "device_name": windowsInfo.computerName,
        "device_id": windowsInfo.deviceId,
      };
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return {
        "device_type": "ios",
        "device_name": iosInfo.name,
        "device_id": iosInfo.identifierForVendor ?? "unknown",
      };
    } else {
      return {
        "device_type": "unknown",
        "device_name": "unknown",
        "device_id": "unknown_device",
      };
    }
  }

  Future<bool> login(BuildContext context) async {
    if (!formKey.currentState!.validate()) return false;

    isLoading = true;

    try {
      final device = await getDeviceInfo();
      final location = await getLocation();
      // deviceid.value = device["device_id"];
      // log(device["device_type"]);
      // log(location["latitude"].toString());
      // log(device["device_name"]);
      // log(location["longitude"].toString());
      // log(deviceid.toString());
      //========== Login Api Call Start=========
      final response = await http.post(
        Uri.parse("${studenturl}login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": usernameCtrl.text.trim(),
          "password": passwordCtrl.text.trim(),
          "device_type": device["device_type"] ?? "android",
          "device_name": device["device_name"] ?? "unknown",
          "device_id": device["device_id"] ?? "unknown_device",
          "latitude": location["latitude"] ?? 0.0,
          "longitude": location["longitude"] ?? 0.0,
        }),
      );

      final data = jsonDecode(response.body);
      // log(data.toString());
      if (data == null || data is! Map<String, dynamic>) {
        _showError(context, "Invalid response from server");
        return false;
      }
      //========== Login Api Call End=========
      if (response.statusCode == 200 && data['status']) {
        final prefs = await SharedPreferences.getInstance();

        // if (data['info'] != null) {
        //   UserData.user = UserModel.fromJson(data['info']);
        //   await AttendanceController.fetchStudentAttendance(
        //     data['info']["id"]!,
        //     data['token'],
        //   );
        // }
        await prefs.setString(
          "two_factor_expires_at",
          data['info']['two_factor_expires_at']?? "",
        );
        getx.two_factor_expires_at.value =
            data['info']['two_factor_expires_at'];
        UserData.token = data['token'].toString();
        UserData.user = UserModel.fromJson(data['info']);

        await prefs.setString("token", data['token'].toString());
        await prefs.setString("user_info", jsonEncode(data['info']));

        log("Token: ${data['token']?.toString()}");
        // await saveUserSession(
        //   data['token']?.toString() ?? "",
        //   data['info'] ?? {},
        // );

        Get.offAll(() => StudentMainLayout());
        prefs.setBool("isWealcomeScreenShow", true);
        final isWealcomeScreenShow =
            prefs.getBool("isWealcomeScreenShow") ?? false;
        if (!isWealcomeScreenShow) {
          wellcomeScreen(context);
        }
        return true;
      } else {
        _showError(context, data["error_message"] ?? "Invalid Details");
        return false;
      }
    } catch (e) {
      _showError(context, "Invalid response from server");
      return false;
    } finally {
      isLoading = false;
    }
  }
  void togglePassword() {
    obscurePassword = !obscurePassword;
  }

  void dispose() {
    usernameCtrl.dispose();
    passwordCtrl.dispose();
  }

  void _showError(BuildContext context, String msg) {
    showCustomSnackbar(
      title: 'Login error',
      subtitle: msg,
      backgroundColor: Colors.red,
      icon: Icons.error,
    );
    // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
