import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Model/examPortal.dart';
import 'package:edutech/Student/Model/examQuestionModel.dart';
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

  //================== Exam Protal Controller Start ==================

  static Future getExamData(studentId, token) async {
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
      log(name: 'ExamPortal', datas.toString());
    } catch (e) {
      log(name: 'ExamPortal', e.toString());
    }
  }

  static void search(String text) {
    List newList = [];
    if (text == "") {
      getx.getxExamList.value = Examportaldata.expamportaldatas!.exams;
      log(name: 'Examlist', getx.getxExamList.toString());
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

    // log(name: 'Examlist', getx.getxExamList.toString());
  }

  static void upComming(Map data) {
    getx.upCommingExam.add(data);
  }

  //================== Exam Protal Controller End ==================
}
