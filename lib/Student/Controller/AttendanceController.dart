import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/Attendance.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AttendanceController {
  static Future<void> saveUserAttendence(AttendanceModel info) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("attendence_info", jsonEncode(info));
  }

  // ignore: strict_top_level_inference
  static Future fetchStudentAttendance(studentId, token) async {
    log("Id$studentId");
    try {
      final attendanceResponse = await http.post(
        Uri.parse("${studenturl}attendance/monthly"),
        headers: {
          'Authorization': 'Bearer $token',
          "Content-Type": "application/json",
        },
        body: jsonEncode({"student_id": studentId}),
      );
      final attendanceData = await jsonDecode(attendanceResponse.body);
      if (attendanceResponse.statusCode == 200 && attendanceData["status"]) {
        if (attendanceData['data'] != null) {
          AttendanceData.userAttendance = AttendanceModel.fromJson(
            attendanceData,
          );
          saveUserAttendence(AttendanceData.userAttendance!);

          log(
            name: 'attendence',
            "Attendance:${AttendanceData.userAttendance}",
          );
        }
      }
    } catch (err) {
      log(err.toString());
    }
  }
}
