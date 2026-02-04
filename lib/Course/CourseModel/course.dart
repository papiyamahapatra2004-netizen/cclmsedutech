// class Course {
//   final String id;
//   final String status;
//   final String courseName;
//   final String courseCode;
//   final String duration;
//   final String totalFees;
//   final String admissionAmount;
//   final String examFees;
//   final String instNo;
//   final int totalLessons;

//   Course({
//     required this.id,
//     required this.status,
//     required this.courseName,
//     required this.courseCode,
//     required this.duration,
//     required this.totalFees,
//     required this.admissionAmount,
//     required this.examFees,
//     required this.instNo,
//     required this.totalLessons,
//   });

//   factory Course.fromJson(Map<String, dynamic> json) {
//     return Course(
//       id: json['id'].toString(),
//       status: json['status'].toString(),
//       courseName: json['course_name'] ?? '',
//       courseCode: json['course_code'] ?? '',
//       duration: json['duration'].toString(),
//       totalFees: json['total_fees'].toString(),
//       admissionAmount: json['admission_amount'].toString(),
//       examFees: json['exam_fees'].toString(),
//       instNo: json['inst_no'].toString(),
//       totalLessons: json['total_lessons'] ?? 0,
//     );
//   }
// }
