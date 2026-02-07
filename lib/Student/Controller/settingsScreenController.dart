import 'dart:convert';
import 'dart:developer';
import 'package:edutech/Student/View/StudentLogin.dart';
import 'package:edutech/Student/widget/otpDialog.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreenController {
  static final getx = Get.find<GetController>();
  // ignore: strict_top_level_inference
  static Future changePasswordFun(oldPass, newPass, confirmPass) async {
    try {
      String token = UserData.token.toString();
      String student_id = UserData.user!.id.toString();
      final response = await http.post(
        Uri.parse("${studenturl}change-password"),
        headers: {
          // 'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "student_id": student_id,
          "old_password": oldPass.toString(),
          "new_password": newPass.toString(),
          "new_password_confirmation": confirmPass.toString(),
        },
      );
      log(response.body.toString());
      getx.loadingFlag.value = false;
      return jsonDecode(response.body);
    } catch (err) {
      log(err.toString());
      return err;
    }
  }

  //========== 2FA Authontication Start ==================
  static Future enabled2FaAuth(BuildContext context) async {
    try {
      String token = UserData.token.toString();
      String student_id = UserData.user!.stdId.toString();
      getx.loadingFlag.value = true;
      final response = await http.post(
        Uri.parse("${studenturl}2fa/send"),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      getx.loadingFlag.value = false;
      if (response.statusCode == 200) {
        log(response.body.toString());
        final data = jsonDecode(response.body);
        otpDialog(context, data["code"], "settings");
        showCustomSnackbar(
          title: "Success",
          subtitle: data["message"],
          backgroundColor: Colors.blue,
          icon: Icons.check_circle_outline_outlined,
        );
        return data["code"];
      } else {
        final data = jsonDecode(response.body);
        showCustomSnackbar(
          title: "Failed",
          subtitle: data["message"],
          backgroundColor: Colors.red,
          icon: Icons.info,
        );
        return 0;
      }
    } catch (err) {
      log("message");
      showCustomSnackbar(
        title: "Failed",
        subtitle: "Server Error",
        backgroundColor: Colors.red,
        icon: Icons.info,
      );
      return 0;
    }
  }

  static Future enabled2FaAuthVarify(BuildContext context, code) async {
    final prefs = await SharedPreferences.getInstance();
    try {
      String token = UserData.token.toString();
      getx.submitOtpFlag.value = true;
      final url = Uri.parse("${studenturl}2fa/verify");
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'code': code.toString()}),
      );
      getx.submitOtpFlag.value = false;
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        showCustomSnackbar(
          title: "Success",
          subtitle: data["message"],
          backgroundColor: Colors.blue,
          icon: Icons.check_circle_outline_outlined,
        );
        await prefs.setString(
          "two_factor_expires_at",
          data['two_factor_expires_at'].toString(),
        );
        getx.two_factor_expires_at.value = prefs
            .getString("two_factor_expires_at")
            .toString();
        Navigator.pop(context);
        return true;
      } else {
        final data = jsonDecode(response.body);
        showCustomSnackbar(
          title: "Failed",
          subtitle: data["message"],
          backgroundColor: Colors.red,
          icon: Icons.info,
        );
        return false;
      }
    } catch (err) {
      log(err.toString());
      showCustomSnackbar(
        title: "Failed",
        subtitle: "Server Error",
        backgroundColor: Colors.red,
        icon: Icons.info,
      );
      getx.submitOtpFlag.value = false;
      return false;
    }
  }

  //========== 2FA Authontication End ==================

  // ================= Logout Function Other Device Start ==================

  // ================= Logout Function Other Device End ==================

  static Future<void> devicecheck() async {
    var token = UserData.token;
    var id = UserData.user;
    var Stu_id = id!.id;
    log(id.toString());
    try {
      final response = await http.post(
        Uri.parse("${studenturl}devices/login-info"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'student_id': Stu_id}),
      );

      if (response.statusCode == 200) {
        var devicename = jsonDecode(response.body);
        var ligindevise = devicename['login_devices'];

        getx.devicen.value = ligindevise['devices'];
      } else {
        log(response.body.toString());
      }
    } catch (e) {
      log("Error connecting to server: ${e.toString()}");
    }
  }

  ///================ other device logout ==================
  static Future deviceLogoutOtp() async {
    try {
      final Stu_Id = UserData.user!.stdId;
      log(Stu_Id.toString());
      getx.loadingFlag.value = true;
      final response = await http.post(
        Uri.parse("${studenturl}forgot-password"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'student_code': Stu_Id}),
      );
      var datared;
      if (response.statusCode == 200) {
        getx.loadingFlag.value = false;
        datared = jsonDecode(response.body);

        getx.data.value = datared['otp'].toString();
        showCustomSnackbar(
          title: "Sucess",
          subtitle: "Otp Send Successfully on your EmailId",
          backgroundColor: Colors.blue,
          icon: Icons.check_circle_outline_outlined,
        );
        log(datared.toString());
      } else {
        getx.isloding.value = false;
        showCustomSnackbar(
          title: "Failed",
          subtitle: datared["message"],
          backgroundColor: Colors.red,
          icon: Icons.check_circle_outline_outlined,
        );
      }
    } catch (e) {
      log(e.toString());
      getx.loadingFlag.value = false;
      showCustomSnackbar(
        title: "Failed",
        subtitle: "Server Error",
        backgroundColor: Colors.red,
        icon: Icons.check_circle_outline_outlined,
      );
    }
  }

  ///================ Forget Password Function ==================
  static Future Studentforgetpassword(String id) async {
    try {
      final Stu_Id = id;
      final response = await http.post(
        Uri.parse("${studenturl}forgot-password"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'student_code': Stu_Id}),
      );
      if (response.statusCode == 200) {
        var datared = jsonDecode(response.body);

        getx.otpdata.value = datared['otp'].toString();
        getx.otpStatus.value = datared['status'].toString();
        var studeid = datared['student'];
        getx.StudentId.value = studeid['student_id'];
      }
    } catch (e) {
      throw Exception('$e');
    }
  }

  ///================ Logout Function your Device ==================
  // ignore: non_constant_identifier_names
  static Future Logout() async {
    try {
      final device_id = UserData.user!.device_id;
      // log(device_id.toString());
      final token = UserData.token;
      // log(token.toString());

      final response = await http.post(
        Uri.parse("${studenturl}logout"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        body: jsonEncode({'device_id': device_id}),
      );
      if (response.statusCode == 200) {
        var datared = jsonDecode(response.body);
        // log(datared.toString());
        getx.logout.value = true;
        showCustomSnackbar(
          title: "LogOut",
          subtitle: "${datared['message']}",
          backgroundColor: Colors.green,
          icon: Icons.logout,
        );
        Get.offAll(() => Studentlogin());
      } else {
        throw Exception('${response.statusCode}');
      }
    } catch (e) {
      throw Exception('$e');
    }
  }

  /// ================= get app version ================
  static Future<void> getVersion() async {
    final info = await PackageInfo.fromPlatform();
    getx.appVersion.value = info.version;
    log(getx.appVersion.value.toString());
    // setState(() {
    //   appVersion = info.version;      // e.g. 1.0.0
    //   // info.buildNumber -> build number
    //   print("App Version: ${info.version}");
    // });
  }
}
