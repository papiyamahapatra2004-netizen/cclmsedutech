import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/Attendance.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AttendanceController {
  static Future<void> saveUserAttendence(Map<String, dynamic> info) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("attendence_info", jsonEncode(info));
  }

  // ignore: strict_top_level_inference
  static Future fetchStudentAttendance(examId, token, studentId) async {
    log("Id$studentId");
    try {
      final response = await http.post(
        Uri.parse("${studenturl}exam/result"),
        headers: {'Authorization': 'Bearer $token'},
        body: jsonEncode({"exam_id": examId, "student_id": studentId}),
      );
      final resultData = await jsonDecode(response.body);
      if (response.statusCode == 200 && resultData["attempted"]) {
        log(resultData);
        // if (resultData['data'] != null) {

        // }
      }
    } catch (err) {
      log(err.toString());
    }
  }
}
