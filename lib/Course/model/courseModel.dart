import 'dart:ffi';

class CourseModel {
  bool status;
  String studentId;
  Map<String, dynamic> currentCourse;
  List<dynamic> allCourses;

  CourseModel({
    required this.status,
    required this.studentId,
    required this.currentCourse,
    required this.allCourses,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      status: json['status'] ?? "",
      studentId: json['student_id'].toString(),
      currentCourse: json['current_course'],
      allCourses: json['all_courses'] ?? "",
    );
  }
}

class CourseData {
  final bool status;
  final Map<String, dynamic> course;
  final List<dynamic> syllabus;
  final int totalLessons;
  CourseData({
    required this.status,
    required this.course,
    required this.syllabus,
    required this.totalLessons,
  });

  factory CourseData.fromJson(Map<String, dynamic> json) {
    return CourseData(
      status: json['status'] ?? false,
      course: json['course'] ?? {},
      syllabus: json['syllabus'] ?? [],
      totalLessons: json['total_lessons'] ?? 0,
    );
  }
}
