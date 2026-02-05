class ExamQuestionModel {
  final String exam_id;
  final int total_questions;
  final List questions;
  ExamQuestionModel({
    required this.exam_id,
    required this.total_questions,
    required this.questions,
  });
  factory ExamQuestionModel.fromJson(json) {
    return ExamQuestionModel(
      exam_id: json["exam_id"] ?? "",
      total_questions: json["total_questions"] ?? 0,
      questions: List.from(json["questions"] ?? []),
    );
  }
}
