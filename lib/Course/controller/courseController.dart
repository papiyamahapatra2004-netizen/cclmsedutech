import 'dart:convert';
import 'dart:developer';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:edutech/url.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Coursecontroller extends GetxController {
  var allData = Rxn<CourseModel>();
  var filteredCourses = [].obs;

  ///====================== Course Dashboard Data =====================
  Future<CourseModel> fetchData() async {
    try {
      final url = Uri.parse('${studenturl}courses');
      final response = await http.get(
        url,
        headers: {
          'Authorization':
              'Bearer 82|2mfPpCf3WriYcWE6tMoE7Cp81ufxZ84O3Rb994xf7f32f40d',
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        //log(data.toString());
        return CourseModel.fromJson(data);
        // filteredCourses.value = allData.value!.allCourses;
        // log(allData.value!.allCourses[0]['course_code'].toString());
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  ///====================== Course Dashboard Search funtion =====================
  void searchCourse(String keyword) {
    if (keyword.isEmpty) {
      filteredCourses.value = allData.value!.allCourses;
      return;
    }

    keyword = keyword.toLowerCase();
    filteredCourses.value = allData.value!.allCourses.where((course) {
      // course_code match
      final courseCodeMatch = course['course_code']
          .toString()
          .toLowerCase()
          .contains(keyword);

      // lesson_title match
      final lessons = course['lessons'] ?? [];
      final lessonMatch = lessons.any(
        (lesson) =>
            lesson['lesson_title'].toString().toLowerCase().contains(keyword),
      );

      return courseCodeMatch || lessonMatch;
    }).toList();
  }

  ///====================== Course Details Data =====================
  Future<CourseData> getCourseDetails({required String courseId}) async {
    final String token = '82|2mfPpCf3WriYcWE6tMoE7Cp81ufxZ84O3Rb994xf7f32f40d';
    try {
      final response = await http.post(
        Uri.parse("${studenturl}course/details"),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        body: {'course_id': courseId},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        //log(data.toString());
        return CourseData.fromJson(data);
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
