import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;

class LmsController {
  // ============ Holiday Api Start =================

  Future currentMonthholidayList() async {
    try {
      String token = UserData.token.toString();
      String currentMonth = DateTime.now().month.toString().padLeft(2, '0');
      String currentYear = DateTime.now().year.toString();
      // log(currentMonth + currentYear);

      final response = await http.post(
        Uri.parse("${studenturl}holidays"),
        headers: {'Authorization': 'Bearer $token'},
        body: {"month": currentMonth, "year": currentYear},
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // log(response.body.toString());
        return data["info"];
      }
    } catch (err) {
      log(err.toString());
    }
  }
  // ============ Holiday Api End =================

  Future<dynamic> getCurrentBatchLearning() async {
    String token = UserData.token.toString();
    final response = await http.get(
      Uri.parse('${studenturl}batch'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return jsonDecode(response.body);
  }

  Future<dynamic> getHolidays() async {
    String token = UserData.token.toString();
    final response = await http.post(
      Uri.parse("${studenturl}holidays"),
      headers: {'Authorization': 'Bearer $token'},
    );
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> fetchAllData() async {
    final courseDetails = Coursecontroller();

    final results = await Future.wait([
      getCurrentBatchLearning(),
      getHolidays(),
      courseDetails.fetchData("lms"),
    ]);

    return results;
  }
}
