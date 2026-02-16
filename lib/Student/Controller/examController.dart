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
import 'package:intl/intl.dart';

class ExamController {
  static final getx = Get.find<GetController>();
  static void initAnswer(int totalQuestion) {
    getx.selectedAnswers.clear();
    getx.reViewQuestion.clear();

    getx.selectedAnswers.assignAll(List.generate(totalQuestion, (_) => 0));

    getx.reViewQuestion.assignAll(List.generate(totalQuestion, (_) => false));
  }

  static void allQuestionId(List questions) {
    if (questions == null || questions.isEmpty) return;

    getx.questionIds.clear();

    for (var q in questions) {
      getx.questionIds.add(q["question_id"]);
    }
  }

  static Future<bool> examQuestions(examid) async {
    getx.examLoader.value = true;
    try {
      String token = UserData.token.toString();
      final url = Uri.parse("${studenturl}exam/questions");
      final response = await http.post(
        url,
        headers: {'Authorization': 'Bearer $token'},
        body: {'exam_id':  examid["exam_id"].toString()},
      );

      // log(response.body.toString());
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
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
    dynamic examId,
    RxList selectedAnswers,
    RxList questionIds,
    bool isAutoSubmit,
  ) async {
    // log("Question Ids: ${questionIds}");
    // log("selectedAnswers Id: ${selectedAnswers}");
    try {
      String token = UserData.token.toString();

      int studentInt_id = int.parse(UserData.user!.id.toString());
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
        final data = jsonDecode(response.body);
        getx.examWarningCount.value = 0;
        getx.changeQuestion.value = 0;
        if (!isAutoSubmit) {
          Get.back();
          Get.back();

          showCustomSnackbar(
            title: "Success",
            subtitle: data["message"].toString(),
            backgroundColor: Colors.blue,
            icon: Icons.check,
          );
          Get.off(() => StudentMainLayout());
        }
      } else {
        showCustomSnackbar(
          title: "Failed",
          subtitle: "Something went wrong",
          backgroundColor: Colors.red,
          icon: Icons.error,
        );
      }

      getx.loadingFlag.value = false;
    } catch (err) {
      log(err.toString());

      showCustomSnackbar(
        title: "Failed",
        subtitle: "Server Error",
        backgroundColor: Colors.red,
        icon: Icons.error,
      );

      getx.loadingFlag.value = false;
    }
  }

  //================== Exam Protal Controller Start ==================

  static Future<List> getExamData(studentId, token) async {
    try {
      final respons = await http.post(
        Uri.parse("${studenturl}exams"),
        headers: {
          'Authorization': 'Bearer $token',
          "Content-Type": "application/json",
        },
        body: jsonEncode({"student_id": studentId}),
      );
      final datas = await jsonDecode(respons.body);
      Examportaldata.expamportaldatas = ExamPortalModel.fromJson(datas);
      // log(name: 'ExamPortal', datas.toString());
    } catch (e) {
      // log(name: 'ExamPortal', e.toString());
    }
    return upComming();
  }

  static void search(String text) {
    List newList = [];
    if (text == "") {
      getx.getxExamList.value = Examportaldata.expamportaldatas!.exams;
      // log(name: 'Examlist', getx.getxExamList.toString());
      return;
    }
    for (int i = 0; i < getx.getxExamList.length; i++) {
      if (getx.getxExamList[i]['subject_name']
          .toString()
          .toUpperCase()
          .contains(text.toUpperCase())) {
        newList.add(getx.getxExamList[i]);
      }
    }
    getx.getxExamList.value = newList;
  }

  static List upComming() {
    List upCommingExam = [];
    if(Examportaldata.expamportaldatas != null){
      for (var exam in Examportaldata.expamportaldatas!.exams) {
      DateTime examDate = DateTime.parse(
        '${exam['start_date']} ${exam['start_time']}',
      );
      bool isUpcoming = examDate.isAfter(DateTime.now());
      if (isUpcoming) {
        upCommingExam.add(exam);
      }
    }
    }
    
    return upCommingExam;
  }

  static String timeFormator(String time24) {
    DateTime dateTime = DateFormat("HH:mm:ss").parse(time24);
    String time12 = DateFormat("hh:mm a").format(dateTime);
    return time12;
  }

  static Duration calculateDuration(String startTime, String endTime) {
    final startParts = startTime.split(":");
    final endParts = endTime.split(":");

    final start = Duration(
      hours: int.parse(startParts[0]),
      minutes: int.parse(startParts[1]),
      seconds: int.parse(startParts[2]),
    );

    final end = Duration(
      hours: int.parse(endParts[0]),
      minutes: int.parse(endParts[1]),
      seconds: int.parse(endParts[2]),
    );

    return end - start;
  }

  static String dateFormator(String date) {
    DateTime dateTime = DateTime.parse(date);
    String dt = DateFormat('dd-MM-yyyy').format(dateTime);
    return dt;
  }

  static String getStatus(data) {
    // ======== Check is isupcomming =========
    // DateTime examStart = DateTime.parse(
    //   '${data['start_date']} ${data['start_time']}',
    // );
    DateTime examStartDate = DateTime.parse(data['start_date']); // yyyy-MM-dd

    // start_time = "06:53:00"
    List<String> t = data['start_time'].split(':');

    DateTime examStart = DateTime(
      examStartDate.year,
      examStartDate.month,
      examStartDate.day,
      int.parse(t[0]),
      int.parse(t[1]),
      int.parse(t[2]),
    );

    DateTime now = DateTime.now();
    // ======== Check is isaAbcent =========
    DateTime examEnd = DateTime.parse(
      '${data['end_date']} ${data['end_time']}',
    );
    bool isAbsent =
        examEnd.isBefore(DateTime.now()) && data['exam_status'] != 'Completed';
    bool isUpcoming = examStart.isAfter(now);

    if (isUpcoming) {
      return 'upcoming';
    } else if (isAbsent) {
      return 'absent';
    } else if (data['exam_status'].toString().toLowerCase() ==
            "not attempted" &&
        !isUpcoming) {
      return 'start';
    } else {
      return 'complete';
    }
  }

  //================== Exam Protal Controller End ==================
}
