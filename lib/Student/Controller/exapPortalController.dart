import 'dart:convert';
import 'dart:developer';
import 'package:edutech/Student/Model/examPortal.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/url.dart';
import 'package:http/http.dart' as http;

class ExamPortalcontroller {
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
}
