import 'dart:convert';
import 'dart:developer';
import 'package:edutech/Student/Model/exam_resultModel.dart';
import 'package:edutech/core/examResult.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;

class ExamResultController {
  static Future getResultDate(examId, token, studentId) async {
    try {
      final response = await http.post(
        Uri.parse("${studenturl}exam/result"),
        headers: {
          'Authorization': 'Bearer $token',
          "Content-Type": "application/json",
        },
        body: jsonEncode({"exam_id": examId, "student_id": studentId}),
      );
      final resultData = await jsonDecode(response.body);
      // log(resultData.toString());
      if (response.statusCode == 200 && resultData["status"]) {
        if (resultData != null) {
          ExamResult.resultdata = ExamResultmodel(
            all: resultData,
            attempted: resultData["attempted"],
            exam: resultData["exam"],
            result: resultData['result'],
            answers: resultData['answers'],
          );
        }
      }
    } catch (err) {
      throw Exception(err);
    }
  }
}
