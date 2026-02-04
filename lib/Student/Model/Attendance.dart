class AttendanceModel {
  final String studentId;
  final String studentName;
  final String batchId;
  final String batchStartDate;
  final List<Map<String, dynamic>> data;

  AttendanceModel({
    required this.studentId,
    required this.studentName,
    required this.batchId,
    required this.batchStartDate,
    required this.data,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      studentId: json['student_id']?.toString() ?? "0",
      studentName: json['student_name'] ?? "",
      batchId: json['batch_id']?.toString() ?? "0",
      batchStartDate: json['batch_start_date'] ?? "",
      data: List<Map<String, dynamic>>.from(json['data'] ?? []),
    );
  }

 
}
