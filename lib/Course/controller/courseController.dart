import 'dart:convert';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:edutech/url.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Coursecontroller extends GetxController {
  var allData = Rxn<CourseModel>();
  var filteredCourses = [].obs;
  RxInt selectedIndex = (-1).obs;
  RxString course_Id = ''.obs;
  List<Map<String, dynamic>> allSearchData = [];
  var filteredSearchList = <Map<String, dynamic>>[].obs;
  var isSearching = false.obs;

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
        CourseModel model = CourseModel.fromJson(data);
        _prepareSearchData(model.allCourses);
        return model;
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  ///====================== Course Dashboard Search funtion =====================

  void _prepareSearchData(List<dynamic> courses) {
    allSearchData.clear();
    for (var course in courses) {
      // Course add kora holo
      allSearchData.add({
        "type": "Course",
        "title": course['course_code'],
        "subtitle": course['course_name'],
        "data": course,
      });

      // Lessons add kora holo
      if (course['lessons'] != null) {
        for (var lesson in course['lessons']) {
          allSearchData.add({
            "type": "Lesson",
            "title": lesson['lesson_title'],
            "subtitle": "From: ${course['course_code']}",
            "data": course, // Lesson e click korle oi course e jabe
          });
        }
      }
    }
  }

  void searchItems(String query) {
    if (query.isEmpty) {
      isSearching.value = false;
      filteredSearchList.clear();
    } else {
      isSearching.value = true;
      filteredSearchList.assignAll(
        allSearchData.where(
          (item) =>
              item['title'].toString().toLowerCase().contains(
                query.toLowerCase(),
              ) ||
              item['subtitle'].toString().toLowerCase().contains(
                query.toLowerCase(),
              ),
        ),
      );
    }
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

  //====================== Download pdf variable =============================
  var isDownloading = false.obs;
  var progressString = "".obs;
}
