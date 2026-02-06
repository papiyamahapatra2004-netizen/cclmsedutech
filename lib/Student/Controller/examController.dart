import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/examPortal.dart';
import 'package:edutech/Student/Model/examQuestionModel.dart';
import 'package:edutech/Student/View/StudentDashboard.dart';
import 'package:edutech/Student/View/Student_main_layout.dart';
import 'package:edutech/Student/View/examportal.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/core/ExamQuestion_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ExamController {
  static final getx = Get.find<GetController>();
  static void initAnswer(int totalQuestion) {
    getx.selectedAnswers.clear();
    getx.reViewQuestion.clear();
    getx.selectedAnswers.value = List.filled(totalQuestion, 0);
    getx.reViewQuestion.value = List.filled(totalQuestion, false);
  }

  static void allQuestionId(List questions) {
    if (questions == null || questions.isEmpty) return;

    getx.questionIds.clear();

    for (var q in questions) {
      getx.questionIds.add(q["question_id"]);
    }
  }

  static Future<bool> examQuestions() async {
    getx.examLoader.value = true;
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
        getx.examLoader.value = false;
        getx.examWarningCount.value = 0;
        return true;
      } else {
        showCustomSnackbar(
          title: "Faild",
          subtitle: "Server Error",
          backgroundColor: Colors.red,
          icon: Icons.info,
        );
        getx.examLoader.value = false;
        return false;
      }
    } catch (err) {
      log(err.toString());
      showCustomSnackbar(
        title: "Faild",
        subtitle: "Server Error",
        backgroundColor: Colors.red,
        icon: Icons.info,
      );
      getx.examLoader.value = false;
      return false;
    }
  }

  static Future submitExam(
    BuildContext context,
    examId,
    selectedAnswers,
    questionIds,
  ) async {
    try {
      String token = UserData.token.toString();

      int studentInt_id = int.parse(UserData.user!.stdId.toString());
      int exam_id = int.parse(examId.toString());

      getx.loadingFlag.value = true;

      final response = await http.post(
        Uri.parse("${studenturl}exam/submit"),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "student_id": studentInt_id,
          "exam_id": exam_id,
          "question_id": questionIds.toList(),
          "answers": selectedAnswers.toList(),
        }),
      );

      if (response.statusCode == 200) {
        log(response.body);
        Navigator.pop(context);
        Get.offAll(() => StudentMainLayout(currentIndex: 0));
      }

      getx.loadingFlag.value = false;
    } catch (err) {
      log(err.toString());
      getx.loadingFlag.value = false;
    }
  }

  //================== Exam Protal Controller Start ==================

  static Future getExamData(studentId, token) async {
    try {
      final respons = await http.post(
        Uri.parse(
          "http://cclmsit.com/CCLMSEdutech_ERP/public/api/students/exams",
        ),
        headers: {
          'Authorization': 'Bearer $token',
          "Content-Type": "application/json",
        },
        body: jsonEncode({"student_id": studentId}),
      );
      final datas = await jsonDecode(respons.body);
      Examportaldata.expamportaldatas = ExamPortalModel.fromJson(datas);
      log(name: 'ExamPortal', datas.toString());
    } catch (e) {
      log(name: 'ExamPortal', e.toString());
    }
  }

  //================== Exam Protal Controller End ==================
}
