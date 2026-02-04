import 'dart:convert';
import 'dart:developer';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;

class SettingsScreenController {
  static final getx = Get.find<GetController>();
  // ignore: strict_top_level_inference
  static Future changePasswordFun(oldPass, newPass, confirmPass) async {
    try {
      String token = UserData.token.toString();
      String student_id = UserData.user!.stdId.toString();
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
       getx.loadingFlag.value = false;
      return jsonDecode(response.body);
      
    } catch (err) {
      log(err.toString());
      return err;
    }
  }
}
