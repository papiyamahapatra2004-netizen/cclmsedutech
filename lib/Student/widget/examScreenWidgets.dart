import 'dart:async';

import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

final getx = Get.find<GetController>();

//=========SubmitBox Start===============
void submitExam(BuildContext context, totalQuestion) {
  // start of dialog
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        insetPadding: EdgeInsets.all(15),
        contentPadding: EdgeInsets.all(0),
        content: Container(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.sizeOf(context).height / 1.4,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Column(
            // spacing: 20,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top gray line
              Container(
                height: 5,
                width: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xffE6E7EB),
                ),
              ),
              CircleAvatar(
                radius: 30,
                backgroundColor: Color(0xff012052),
                child: Icon(Icons.info, color: Color(0xff7FE617), size: 35),
              ),
              Column(
                crossAxisAlignment:CrossAxisAlignment .center,
                children: [
                  Text(
                    'Confirm Submission',
                    style: TextStyle(
                      color: Color(0xff012052),
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  // green line
                  Container(
                    height: 5,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xff7FE617),
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xffF9FAFC),
                ),
                child: Column(
                  spacing: 8,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Questions',
                          style: TextStyle(
                            color: Color(0xff69707A),
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          totalQuestion.toString(),
                          style: TextStyle(
                            color: Color(0xff012052),
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    Divider(color: Color(0xFFD0D5D9)),
                    Row(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Answered',
                          style: TextStyle(
                            color: Color(0xff69707A),
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                        Obx(() {
                          int ans = 0;
                          for (
                            var i = 0;
                            i < getx.selectedAnswers.length;
                            i++
                          ) {
                            if (getx.selectedAnswers[i] != (-1)) {
                              ans++;
                            }
                          }
                          return Text(
                            ans.toString(),
                            style: TextStyle(
                              color: Color(0xff012052),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          );
                        }),
                      ],
                    ),
                    Divider(color: Color(0xFFD0D5D9)),
                    Row(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Unanswered',
                          style: TextStyle(
                            color: Color(0xff69707A),
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                        Obx(() {
                          int notans = 0;
                          for (
                            var i = 0;
                            i < getx.selectedAnswers.length;
                            i++
                          ) {
                            if (getx.selectedAnswers[i] == (-1)) {
                              notans++;
                            }
                          }
                          return Text(
                            notans.toString(),
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          );
                        }),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                'Once submitted, you cannot change your answers. Please ensure you have reviewed all flagged questions.',
                style: TextStyle(
                  color: Color(0xff64758D),
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  fixedSize: Size(MediaQuery.widthOf(context), 50),
                  backgroundColor: Color(0xff7FE617),
                ),
                onPressed: () {},
                child: Text(
                  'Submit Now',
                  style: TextStyle(
                    color: Color(0xff012052),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Color(0xFFD0D5D9)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  fixedSize: Size(MediaQuery.widthOf(context), 50),
                  backgroundColor: Colors.white,
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Review Answers',
                  style: TextStyle(
                    color: Color(0xff012052),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
              Text(
                'CCLMS EDUTECH',
                style: TextStyle(
                  color: Color(0xffA1A4AB),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
  // end of dialog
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
  void startTimer(String apiTime) {
   getx. remainingSeconds.value = parseTimeToSeconds(apiTime);

   getx. timer?.cancel(); // safety

    getx. timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (getx. remainingSeconds.value <= 0) {
       getx. timer?.cancel();
      } else {
       getx. remainingSeconds.value--;
      }
    });
  }

  // MM:SS format
  String get timeTextFun {
    final minutes =getx. remainingSeconds.value ~/ 60;
    final seconds =getx. remainingSeconds.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
//=========Timer End===============
