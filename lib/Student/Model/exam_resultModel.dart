class ExamResultmodel {
  Map<String, dynamic> all;
  bool attempted;
  Map<String, dynamic> exam;
  Map<String, dynamic> result;
  List answers;

  ExamResultmodel({
    required this.all,
    required this.attempted,
    required this.exam,
    required this.result,
    required this.answers,
  });

  factory ExamResultmodel.fromJson(Map<String, dynamic> json) {
    return ExamResultmodel(
      all: Map<String, dynamic>.from(json['exam'] ?? {}),
      attempted: json['attempted'] ?? false,
      exam: Map<String, dynamic>.from(json['exam'] ?? {}),
      result: Map<String, dynamic>.from(json['result'] ?? {}),
      answers: (json['answers'] as List? ?? [])
          .map((e) => Map<String, dynamic>.from(e))
          .toList(),
    );
  }
}
