class ExamPortalModel {
  bool status;
  String studentId, batchId;
  List exams;
  ExamPortalModel({
    required this.status,
    required this.studentId,
    required this.batchId,
    required this.exams,
  });
  factory ExamPortalModel.fromJson(Map<String, dynamic> json) {
    return ExamPortalModel(
      studentId: json['student_id']?.toString() ?? "0",
      status: json['status'] ?? false,
      batchId: json['batch_id']?.toString() ?? "0",
      exams: List<Map<String, dynamic>>.from(json['exams'] ?? []),
    );
  }

  void operator [](int other) {}
}
