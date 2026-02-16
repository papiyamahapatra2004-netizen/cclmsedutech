import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/studentResultModel.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/studentResultdata.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;

class Studentresultcontroller {
  static Future getStudentResult() async {
    try {
      final response = await http.post(
        Uri.parse("${studenturl}exam/result/all"),
        headers: {
          'Authorization': 'Bearer ${UserData.token.toString()}',
          'Accept': 'application/json',
        },
        body: {'student_id': UserData.user!.id.toString()},
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        Studentresultdata.studentResult = Studentresultmodel.fromJson(data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (err) {
      log("Pritam");
      log('message Error: $err');
      // throw Exception('Error: $err');
    }
  }

  static String percentageCalculate(obtained, full) {
    if (full == 0 || full == null) return "0";
    if (obtained == null) return "0";

    double percent = (obtained / full) * 100;

    if (percent.isNaN || percent.isInfinite) return "0";

    return percent.toStringAsFixed(0);
  }
}
