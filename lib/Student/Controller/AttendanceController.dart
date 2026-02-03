import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/Attendance.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;

class AttendanceController {
  // ignore: strict_top_level_inference
  static Future fetchStudentAttendance(studentId,token) async {
    log("Id" + studentId.toString());
    try {
      final attendanceResponse = await http.post(
        Uri.parse("${studenturl}attendance/monthly"),
        headers: {
             'Authorization': 'Bearer $token',
          "Content-Type": "application/json"},
        body: jsonEncode({"student_id": studentId}),
        
      );
      final attendanceData = await jsonDecode(attendanceResponse.body);
      log("attendanceData:" + attendanceData.toString());
      if (attendanceResponse.statusCode == 200 && attendanceData["status"]) {
        if (attendanceData['data'] != null) {
          AttendanceData.userAttendance = AttendanceModel.fromJson(
            attendanceData,
          );
          log("Attendance:" + AttendanceData.userAttendance.toString());
        }
      }
    } catch (err) {
      log(err.toString());
    }
  }
}
