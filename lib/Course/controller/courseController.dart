import 'dart:convert';
import 'dart:developer';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:edutech/url.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Coursecontroller extends GetxController {
  var allData = Rxn<CourseModel>();
  var filteredCourses = [].obs;
  RxInt selectedIndex = (-1).obs;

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
        return CourseModel.fromJson(data);
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  ///====================== Course Dashboard Search funtion =====================
  void searchCourse(String keyword) {
    log(keyword);
    if (keyword.isEmpty) {
      filteredCourses.value = allData.value!.allCourses;
      return;
    }
    log(keyword);
    // keyword = keyword.toLowerCase();
    // final lowercaseKeyword = keyword.toLowerCase();

    // filteredCourses.value = allData.value!.allCourses.where((course) {
    //   // Check course code
    //   final bool courseCodeMatch =
    //       course['course_code']?.toString().toLowerCase().contains(
    //         lowercaseKeyword,
    //       ) ??
    //       false;

    //   // Check lessons list
    //   final List lessons = course['lessons'] ?? [];
    //   final bool lessonMatch = lessons.any((lesson) {
    //     return lesson['lesson_title']?.toString().toLowerCase().contains(
    //           lowercaseKeyword,
    //         ) ??
    //         false;
    //   });

    //   return courseCodeMatch || lessonMatch;
    // }).toList();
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

  //====================== Download pdf funtion =============================
  var isDownloading = false.obs;
  var progressString = "".obs;

 
}
