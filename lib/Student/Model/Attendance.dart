class AttendanceModel {
  final String studentId;
  final String studentName;
  final String batchId;
  final String batchStartDate;
  final List data;
  AttendanceModel({
    required this.studentId,
    required this.studentName,
    required this.batchId,
    required this.batchStartDate,
    required this.data,
  });
  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      studentId: json['student_id'] ?? "0",
      studentName: json['student_name'] ?? "",
      batchId: json['batch_id'] ?? "0",
      batchStartDate: json['batch_start_date'] ?? "",
      data: json["data"] ?? [],
    );
  }
}
