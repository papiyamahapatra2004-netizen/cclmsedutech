import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/studentResultModel.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;

class Studentresultcontroller {
  static Future<Studentresultmodel> getStudentResult() async {
    try {
      final response = await http.post(
        Uri.parse("${studenturl}exam/result/all"),
        headers: {'Authorization': 'Bearer ${UserData.token.toString()}'},
        body: {'student_id': UserData.user!.id.toString()},
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        log(data.toString());
        Studentresultmodel model = Studentresultmodel.fromJson(data);
        // _prepareSearchData(model.allCourses);
        return model;
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (err) {
      throw Exception('Error: $err');
    }
  }
}
