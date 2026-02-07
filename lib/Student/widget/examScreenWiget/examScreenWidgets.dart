import 'dart:async';
import 'dart:developer';

import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/widget/examScreenWiget/autoSubmitTimesUpDialog.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';

final getx = Get.find<GetController>();

//=========SubmitBox Start===============
void submitExamDialog(BuildContext context, int totalQuestion, examId) {
  // final ExamController getx = Get.find<ExamController>();

  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Submit Exam",
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, animation, secondaryAnimation) {
      return const SizedBox(); // Placeholder
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      return PopScope(
        canPop: false,
        child: ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          child: FadeTransition(
            opacity: animation,
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 10,
              backgroundColor: Colors.white,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: getx.isdarkMode.value
                            ? Color.fromARGB(255, 173, 212, 135)
                            : const Color(0xff7FE617).withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.assignment_turned_in_rounded,
                        color: Color(0xff012052), // Brand Blue
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // --- Title ---
                    Text(
                      'Submit Your Exam?',
                      style: TextStyle(
                        color: getx.isdarkMode.value
                            ? Colors.white
                            : Color(0xff012052),
                        fontWeight: FontWeight.w800,
                        fontSize: 22,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Are you sure you want to end this exam? You cannot undo this action.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                            "Total",
                            totalQuestion.toString(),
                            getx.isdarkMode.value
                                ? Colors.white
                                : Colors.grey.shade700,
                          ),
                          Container(
                            height: 30,
                            width: 1,
                            color: Colors.grey.shade300,
                          ),
                          Obx(() {
                            int ans = 0;

                            for (
                              var i = 0;
                              i < getx.selectedAnswers.length;
                              i++
                            ) {
                              if (getx.selectedAnswers[i] != 0) {
                                ans++;
                              }
                            }
                            return _buildStatItem(
                              "Answered",
                              ans.toString(),
                              const Color(0xff012052),
                            );
                          }),
                          Container(
                            height: 30,
                            width: 1,
                            color: Colors.grey.shade300,
                          ),

                          Obx(() {
                            int notans = 0;
                            for (
                              var i = 0;
                              i < getx.selectedAnswers.length;
                              i++
                            ) {
                              if (getx.selectedAnswers[i] == 0) {
                                notans++;
                              }
                            }
                            return _buildStatItem(
                              "Skipped",
                              notans.toString(),
                              Colors.redAccent,
                            );
                          }),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // --- Buttons ---
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              side: const BorderSide(color: Color(0xFFD0D5D9)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              'Review',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onTertiary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Submit Button (Filled)
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              ExamController.submitExam(
                                context,
                                examId,
                                getx.selectedAnswers,
                                getx.questionIds,
                                false,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              backgroundColor: const Color(
                                0xff7FE617,
                              ), // Neon Green
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Obx(
                              () => getx.loadingFlag.value
                                  ? SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      'Submit Now',
                                      style: TextStyle(
                                        color: Colors.black, // Brand Blue Text
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),
                    const Text(
                      'CCLMS EDUTECH',
                      style: TextStyle(
                        color: Color(0xffA1A4AB),
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

Widget _buildStatItem(String label, String value, Color color) {
  return Column(
    children: [
      Text(
        value,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: getx.isdarkMode.value ? Colors.white : color,
        ),
      ),
      const SizedBox(height: 4),
      Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: getx.isdarkMode.value ? Colors.white : Colors.grey.shade600,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
//=========SubmitBox End===============

//=========Timer Start===============
int parseTimeToSeconds(String time) {
  final minuteReg = RegExp(r'(\d+)\s*minute');
  final secondReg = RegExp(r'(\d+)\s*second');

  int minutes = 0;
  int seconds = 0;

  final minuteMatch = minuteReg.firstMatch(time);
  final secondMatch = secondReg.firstMatch(time);

  if (minuteMatch != null) {
    minutes = int.parse(minuteMatch.group(1)!);
  }

  if (secondMatch != null) {
    seconds = int.parse(secondMatch.group(1)!);
  }

  return (minutes * 60) + seconds;
}

// Start timer
void startTimer(String apiTime, BuildContext context, totalQuestion, examId) {
  getx.remainingSeconds.value = parseTimeToSeconds(apiTime);

  getx.timer?.cancel(); // safety

  getx.timer = Timer.periodic(const Duration(seconds: 1), (timer) {
    if (getx.remainingSeconds.value <= 0) {
      getx.timer?.cancel();
      autoSubmitExamTimesUp(context, totalQuestion, examId);
    } else {
      getx.remainingSeconds.value--;
      if (getx.remainingSeconds.value == 0) {}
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
      Get.back();
    },
    totalQuestion,
    examId,
  );
}

// MM:SS format
String get timeTextFun {
  final minutes = getx.remainingSeconds.value ~/ 60;
  final seconds = getx.remainingSeconds.value % 60;
  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

//=========Timer End===============
