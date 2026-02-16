import 'package:get/get.dart';

class Studentresultmodel {
  final bool status;
  final String studentName;
  final int totalExamsAttempted;
  final Map overall;
  final List<Map> exams;

  Studentresultmodel({
    required this.status,
    required this.studentName,
    required this.totalExamsAttempted,
    required this.overall,
    required this.exams,
  });

  factory Studentresultmodel.fromJson(Map<String, dynamic> json) {
    return Studentresultmodel(
      status: json['status'] ?? false,
      studentName: json['student'] != null ? json['student']['name'] ?? "" : "",
      totalExamsAttempted: json['total_exams_attempted'] ?? 0,
      overall: json['overall'] != null
          ? Map<String, dynamic>.from(json['overall'])
          : {},
      exams: json['exams'] != null || json['exams'].isBlank
          ? List<Map<String, dynamic>>.from(
              (json['exams'] as List).map((e) => Map<String, dynamic>.from(e)),
            )
          : [],
    );
  }
}
