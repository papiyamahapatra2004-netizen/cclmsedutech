import 'dart:convert';
import 'dart:developer';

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
      log(currentMonth + currentYear);

      final response = await http.post(
        Uri.parse("${studenturl}holidays"),
        headers: {'Authorization': 'Bearer $token'},
        body: {"month": "01", "year": currentYear},
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        log(response.body.toString());
        return data["info"];
      }
    } catch (err) {
      log(err.toString());
    }
  }

  // ============ Holiday Api End =================
}
