import 'dart:convert';
import 'dart:developer';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Coursecontroller extends GetxController {
  var isLoading = false.obs;
  var allData = Rxn<CourseModel>();
  // Rx<CourseModel?> courseData = Rx<CourseModel?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      isLoading.value = true;

      final storesharepref = await SharedPreferences.getInstance();
      final token = storesharepref.getString("token");

      if (token == null || token.isEmpty) {
        log("Token not found");
        return;
      }

      final url = Uri.parse(
        'http://cclmsit.com/CCLMSEdutech_ERP/public/api/students/courses',
      );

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
        allData.value = CourseModel.fromJson(data);
        log(data.toString());
        final shortdata = allData.value!.allCourses;
        log(shortdata[0]['course_code'].toString());
      } else {
        log(' ${response.statusCode} ${response.body}');
        Get.snackbar("Error", "Failed to load courses");
      }
    } catch (e) {
      log('$e');
    } finally {
      isLoading.value = false;
    }
  }

  // List<dynamic> get currentLessons {
  //   final CourseModel? data = courseData.value;
  //   if (data != null && data.currentCourse['lessons'] != null) {
  //     return data.currentCourse['lessons'] as List<dynamic>;
  //   }
  //   return [];
  // }
}
