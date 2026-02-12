import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/Attendance.dart';
import 'package:edutech/Student/Model/User.dart';
import 'package:edutech/Student/View/StudentLogin.dart';
import 'package:edutech/Student/View/Student_main_layout.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreenController {
  static final getx = Get.find<GetController>();

  static Future dashBoardApiFunction(String token) async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final response = await http.post(
        Uri.parse("${studenturl}dashboard"),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      final data = jsonDecode(response.body);
      // log("Pritam: " + data.toString());
      // API failed
      if (response.statusCode != 200 || data['info'] == null) {
        prefs.clear();
        Get.offAll(() => Studentlogin());
        return;
      }
      // Token mismatch
      if (data["token"].toString() != token) {
        prefs.clear();
        Get.offAll(() => Studentlogin());
        return;
      }

      // Not approved user
      if (data['info']["approve_status"].toString() != "1") {
        prefs.clear();
        Get.offAll(() => Studentlogin());
        return;
      }

      /// =============================
      /// SAVE API DATA
      /// =============================
      UserData.token = data['token'].toString();
      UserData.user = UserModel.fromJson(data['info']);

      await prefs.setString("token", data['token'].toString());
      await prefs.setString("user_info", jsonEncode(data['info']));

      /// 2FA expire time save
      await prefs.setString(
        "two_factor_expires_at",
        data['info']['two_factor_expires_at'].toString(),
      );

      getx.two_factor_expires_at.value = data['info']['two_factor_expires_at']
          .toString();

      /// =============================
      /// ATTENDANCE SAVE
      /// =============================
      // if (data['attendance'] != null) {
      //   AttendanceData.userAttendance = AttendanceModel.fromJson(
      //     data['attendance'],
      //   );

      //   await prefs.setString(
      //     "attendence_info",
      //     jsonEncode(data['attendance']),
      //   );
      // }

      /// =============================
      /// NAVIGATE DASHBOARD
      /// =============================
      Get.offAll(() => StudentMainLayout());
    } catch (err) {
      log(err.toString());

      /// If API crash → restore from local
      final tokenLocal = prefs.getString("token");
      final userJson = prefs.getString("user_info");
      final attendenceJson = prefs.getString("attendence_info");
      final twoFactorExpire = prefs.getString("two_factor_expires_at") ?? "";

      if (tokenLocal != null && userJson != null) {
        UserData.token = tokenLocal;
        UserData.user = UserModel.fromJson(jsonDecode(userJson));
        getx.two_factor_expires_at.value = twoFactorExpire;

        if (attendenceJson != null) {
          AttendanceData.userAttendance = AttendanceModel.fromJson(
            jsonDecode(attendenceJson),
          );
        }

        Get.offAll(() => StudentMainLayout());
      } else {
        Get.offAll(() => Studentlogin());
      }
    }
  }
}
