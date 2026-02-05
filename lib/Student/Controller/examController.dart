import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/examQuestionModel.dart';
import 'package:edutech/core/ExamQuestion_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;

class ExamController {
  static Future examQuestions() async {
    log("lll");
    try {
      String token = UserData.token.toString();
      final url = Uri.parse("${studenturl}exam/questions");
      final response = await http.post(
        url,
        headers: {'Authorization': 'Bearer $token'},
        body: {'exam_id': "2"},
      );
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        log(responseData.toString());
        ExamquestionData.examQuestionData = ExamQuestionModel.fromJson(
          responseData,
        );
        log(ExamquestionData.examQuestionData.toString());
      } else {
        log(response.body.toString());
      }
    } catch (err) {
      log(err.toString());
    }
  }
}
