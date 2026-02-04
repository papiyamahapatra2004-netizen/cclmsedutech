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
      status: json['status']??"",
      studentId: json['student_id'].toString(),
      currentCourse: json['current_course'],
      allCourses: json['all_courses']??"",
    );
  }
}
