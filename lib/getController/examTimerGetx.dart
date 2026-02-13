import 'dart:async';
import 'dart:developer';
import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/View/Student_main_layout.dart';
import 'package:edutech/Student/widget/examScreenWiget/autoSubmitTimesUpDialog.dart';
import 'package:edutech/core/ExamQuestion_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TimerController extends GetxController {
  Timer? timer;
  Rx<Duration> remainingTime = Duration.zero.obs;
  static final getx = Get.find<GetController>();

  Duration calculateDuration(String startTime, String endTime) {
    final startParts = startTime.split(":");
    final endParts = endTime.split(":");

    final start = Duration(
      hours: int.parse(startParts[0]),
      minutes: int.parse(startParts[1]),
      seconds: int.parse(startParts[2]),
    );

    final end = Duration(
      hours: int.parse(endParts[0]),
      minutes: int.parse(endParts[1]),
      seconds: int.parse(endParts[2]),
    );

    return end - start;
  }

  void startCountdown(String startTime, String endTime, BuildContext context) {
    remainingTime.value = calculateDuration(startTime, endTime);

    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (remainingTime.value.inSeconds <= 0) {
        t.cancel();
        // log("Hello");
        autoSubmitExamTimesUp(
          context,
          ExamquestionData.examQuestionData!.total_questions,
          ExamquestionData.examQuestionData!.exam_id,
        );
      } else {
        remainingTime.value -= const Duration(seconds: 1);
      }
    });
  }

  void autoSubmitExamTimesUp(BuildContext context, totalQuestion, examId) {
    if (getx.isSubmitted.value) return;

    getx.isSubmitted.value = true;
    ExamController.submitExam(
      context,
      examId,
      getx.selectedAnswers,
      getx.questionIds,
      true,
    );
    showAutoSubmitAnimation(
      context,
      () {
        StudentMainLayout();
      },
      totalQuestion,
      examId,
    );
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return "$hours:$minutes:$seconds";
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
