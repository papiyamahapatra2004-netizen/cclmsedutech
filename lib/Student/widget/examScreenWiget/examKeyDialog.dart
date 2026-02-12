import 'dart:developer';

import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/View/examScreen.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/core/ExamQuestion_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';

class ExamKeyDialog extends StatefulWidget {
  final data;
  ExamKeyDialog({super.key, required this.data});

  @override
  State<ExamKeyDialog> createState() => _ExamKeyDialogState();
}

class _ExamKeyDialogState extends State<ExamKeyDialog> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 20,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceBright,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_open_rounded,
                  color: Color(0xFF1565C0), // Blue
                  size: 35,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Enter Exam Code",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D47A1),
                ),
              ),
              SizedBox(height: 20),

              // --- Input Field ---
              TextFormField(
                controller: _controller,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
                cursorColor: Theme.of(context).colorScheme.onTertiary,

                decoration: InputDecoration(
                  hintText: "TYPE CODE HERE",
                  hintStyle: TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surfaceBright,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: const Color.fromARGB(58, 158, 158, 158),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Color(0xFF1565C0),
                      width: 1.5,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Code is required";
                  return null;
                },
              ),

              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "Cancel",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            if (_controller.text == widget.data["exam_key"]) {
                              final bool result =
                                  await ExamController.examQuestions(
                                    widget.data,
                                  );
                              if (ExamquestionData
                                          .examQuestionData
                                          ?.questions ==
                                      null ||
                                  ExamquestionData
                                      .examQuestionData!
                                      .questions
                                      .isEmpty) {
                                showCustomSnackbar(
                                  title: "Question not Found",
                                  subtitle: "Question Length 0",
                                  backgroundColor: Colors.red,
                                  icon: Icons.info,
                                );
                                Navigator.pop(context);
                                return;
                              }
                              if (result) {
                                Navigator.pop(context);
                                Get.to(ExamScreen(examData: widget.data))!.then(
                                  (value) {
                                    if (value == true) {
                                      ExamController.getExamData(
                                        UserData.user!.id,
                                        UserData.token,
                                      );
                                    }
                                  },
                                );
                              }
                            } else {
                              showCustomSnackbar(
                                title: "Invalid",
                                subtitle: "Enter valid Exam Key",
                                backgroundColor: Colors.red,
                                icon: Icons.info,
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF1565C0),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: getx.examLoader.value
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text("START"),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showAnimatedKeyInput(BuildContext context, data) {
  showGeneralDialog(
    // barrierColor: Colors.red,
    context: context,
    barrierDismissible: false,
    barrierLabel: "Key Input",
    transitionDuration: Duration(milliseconds: 400),
    pageBuilder: (ctx, anim1, anim2) => SizedBox(),
    transitionBuilder: (ctx, anim1, anim2, child) {
      return ScaleTransition(
        scale: CurvedAnimation(parent: anim1, curve: Curves.easeOutBack),
        child: FadeTransition(
          opacity: anim1,
          child: ExamKeyDialog(data: data),
        ),
      );
    },
  );
}
