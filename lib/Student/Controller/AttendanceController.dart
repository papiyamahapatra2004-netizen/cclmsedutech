// import 'dart:convert';
// import 'dart:developer';

// import 'package:edutech/Student/Model/Attendance.dart';
// import 'package:edutech/core/Attendance_data.dart';
// import 'package:edutech/url.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// class AttendanceController {
//   static Future<void> saveUserAttendence(Map<String, dynamic> info) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString("attendence_info", jsonEncode(info));
//   }

//   // ignore: strict_top_level_inference
//   static Future fetchStudentAttendance(studentId, token) async {
//     log("Id$studentId");
//     try {
//       final attendanceResponse = await http.post(
//         Uri.parse("${studenturl}attendance/monthly"),
//         headers: {
//           'Authorization': 'Bearer $token',
//           "Content-Type": "application/json",
//         },
//         body: jsonEncode({"student_id": studentId}),
//       );
//       final attendanceData = await jsonDecode(attendanceResponse.body);
//       if (attendanceResponse.statusCode == 200 && attendanceData["status"]) {
//         if (attendanceData['data'] != null) {
//           AttendanceData.userAttendance = AttendanceModel.fromJson(
//             attendanceData,
//           );
//           saveUserAttendence(attendanceData);

//           log(
//             name: 'attendence',
//             "Attendance:${AttendanceData.userAttendance}",
//           );
//         }
//       }
//     } catch (err) {
//       log(err.toString());
//     }
//   }
// }

import 'dart:convert';
import 'dart:developer';
import 'package:edutech/core/Attendance_data.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Model/Attendance.dart';
import 'package:http/http.dart' as http;
import '../../url.dart';

class AttendanceController extends GetxController {
  Rx<AttendanceModel?> attendance = Rx<AttendanceModel?>(
    AttendanceData.userAttendance,
  );

  // Fetch attendance from API
  static Future<AttendanceModel?> fetchStudentAttendance(
    int studentId,
    String token,
  ) async {
    try {
      final attendanceResponse = await http.post(
        Uri.parse("${studenturl}attendance/monthly"),
        headers: {
          'Authorization': 'Bearer $token',
          "Content-Type": "application/json",
        },
        body: jsonEncode({"student_id": studentId}),
      );

      final data = jsonDecode(attendanceResponse.body);
      if (data != null && data['status']) {
        // log(data.toString());
        AttendanceModel model = AttendanceModel.fromJson(data);
        // log(model.dates.toString());
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('attendance_data', jsonEncode(model.toJson()));
        AttendanceData.userAttendance = model; // save globally
        return model;
      }
      return null;
    } catch (e) {
      print("Attendance fetch error: $e");
      return null;
    }
  }

  // Load from local storage
  Future<void> loadAttendance() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonData = prefs.getString('attendance_data');
    if (jsonData != null) {
      attendance.value = AttendanceModel.fromJson(jsonDecode(jsonData));
      AttendanceData.userAttendance = attendance.value;
    }
  }

  bool isLoggedIn() => attendance.value != null;

  Future<void> clearAttendance() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('attendance_data');
    attendance.value = null;
    AttendanceData.userAttendance = null;
  }
}
