import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/Controller/exam_ResultController.dart';
import 'package:edutech/Student/Controller/studentResultController.dart';
import 'package:edutech/Student/View/examScreen.dart';
import 'package:edutech/Student/View/exam_Review.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/core/examResult.dart';
import 'package:edutech/core/studentResultdata.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:get/utils.dart';

class Studentresultview extends StatefulWidget {
  const Studentresultview({super.key});

  @override
  State<Studentresultview> createState() => _StudentresultviewState();
}

class _StudentresultviewState extends State<Studentresultview> {
  bool isLoad = true;

  @override
  void initState() {
    // log(
    //   Studentresultdata.studentResult!.overall["overall_rank"]
    //       .toString(),
    // );
    getData();
    // TODO: implement initState
    super.initState();
  }

  getData() async {
    await Studentresultcontroller.getStudentResult();
    setState(() {
      isLoad = false;
    });
  }

  Future isPublished(examId) async {
    await ExamResultController.getResultDate(
      examId,
      UserData.token,
      UserData.user!.id,
    );
    List exams = [];
    for (int i = 0; i < Examportaldata.expamportaldatas!.exams.length; i++) {
      ExamResult.resultdata!.all.containsKey("result")
          ? exams.add(ExamResult.resultdata!.all["result"])
          : null;
    }
    // Examportaldata.expamportaldatas!.exams;
    return exams;
  }

  final exams = Studentresultdata.studentResult?.exams ?? [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: getx.isdarkMode.value
            ? Color.fromARGB(255, 2, 0, 1)
            : const Color(0xFFF8FAFC),
        elevation: 0,
        centerTitle: true,

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF22C55E),
                boxShadow: Appcolor.boxShadow,
              ),
              child: CircleAvatar(
                radius: 20,
                // backgroundColor: Colors.transparent,
                child: ClipOval(
                  child: UserData.user!.image == "no image"
                      ? Image.asset(
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          "Assets/images/defaultProfileImg.png",
                        )
                      : Image.network(
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }

                            return Center(
                              child: SizedBox(
                                height: 25,
                                width: 25,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                ),
                              ),
                            );
                          },
                          "$studentimageurl${UserData.user!.image}",
                        ),
                ),
              ),
            ),
          ),
        ],

        // actions: [
        //   Padding(
        //     padding: const EdgeInsets.only(right: 20),
        //     child: Icon(Icons.notifications_none_rounded),
        //   ),
        // ],
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "CCLMS EDUTECH",
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 1.2,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "Academic Results",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
          ],
        ),
      ),

      body: isLoad
          ? SizedBox(
              // height: MediaQuery.heightOf(context),
              child: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            )
          // :Examportaldata.expamportaldatas!.exams.isEmpty
          // ? Center(
          //     child: Text(
          //       'Exam data not found!',
          //       style: TextStyle(
          //         color: Theme.of(context).colorScheme.onTertiary,
          //         fontSize: 20,
          //       ),
          //     ),
          //   )
          // : Expanded(
          //     child: Padding(
          //       padding: EdgeInsets.all(10),
          //       child: ListView.builder(
          //         itemCount: Examportaldata.expamportaldatas!.exams.length,
          //         itemBuilder: (context, index) {
          //           // await isPublished(data[index]['exam_id'])
          //           return results(
          //             Examportaldata.expamportaldatas!.exams,
          //             index,
          //           );
          //         },
          //       ),
          //     ),
          //   ),
          : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Semester Overview
                    Text(
                      "Semester Overview",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Fall Semester 2024 • Computer Science",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Stat Cards
                    Row(
                      children: [
                        Studentresultdata
                                        .studentResult!
                                        .overall["total_marks_obtained"] ==
                                    null ||
                                Studentresultdata
                                        .studentResult!
                                        .overall["total_marks_obtained"] ==
                                    0
                            ? statCard("TOTAL POINTS", "No Points", "", 16.0)
                            : statCard(
                                "TOTAL POINTS",
                                "${Studentresultdata.studentResult!.overall["total_marks_obtained"]}/",
                                "${Studentresultdata.studentResult!.overall["total_full_marks"]}",
                                22.0,
                              ),

                        const SizedBox(width: 12),
                        Studentresultdata
                                        .studentResult!
                                        .overall["overall_rank"] ==
                                    null ||
                                Studentresultdata
                                        .studentResult!
                                        .overall["overall_rank"] !=
                                    0
                            ? statCard("RANKING", "No Rank", "", 16.0)
                            : statCard(
                                "RANKING",
                                "${Studentresultdata.studentResult!.overall["overall_rank"]}",
                                "",
                                10.0,
                              ),
                        const SizedBox(width: 12),
                        Studentresultdata
                                        .studentResult!
                                        .overall["overall_percentage"] ==
                                    null ||
                                Studentresultdata
                                        .studentResult!
                                        .overall["overall_percentage"] ==
                                    0
                            ? statCard("PERCENTAGE", "No Percentage", "", 16.0)
                            : statCard(
                                "PERCENTAGE",
                                "${Studentresultdata.studentResult!.overall["overall_percentage"]}",
                                "%",
                                22.0,
                              ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    /// Performance Analysis
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: Appcolor.boxShadow,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Performance Analysis",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                ),
                              ),
                              // const Spacer(),
                              // Container(
                              //   padding: const EdgeInsets.symmetric(
                              //     horizontal: 10,
                              //     vertical: 4,
                              //   ),
                              //   decoration: BoxDecoration(
                              //     color: const Color(0xFFE8FFCC),
                              //     borderRadius: BorderRadius.circular(12),
                              //   ),
                              //   child: const Text(
                              //     "+2.4%",
                              //     style: TextStyle(
                              //       color: Color(0xFF5DBB00),
                              //       fontWeight: FontWeight.w600,
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // =======================bars================
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              BarColumn(
                                //======for percentage==============
                                "${Studentresultcontroller.percentageCalculate(Studentresultdata.studentResult!.overall['total_theory_marks_obtained'], Studentresultdata.studentResult!.overall['theory_full_marks'])}%",
                                //======for bar height==============
                                double.tryParse(
                                      Studentresultcontroller.percentageCalculate(
                                        Studentresultdata
                                            .studentResult!
                                            .overall['total_theory_marks_obtained'],
                                        Studentresultdata
                                            .studentResult!
                                            .overall['theory_full_marks'],
                                      ),
                                    ) ??
                                    0,
                                "THEORY",
                              ),
                              BarColumn(
                                "${Studentresultcontroller.percentageCalculate(Studentresultdata.studentResult!.overall['total_practical_marks_obtained'], Studentresultdata.studentResult!.overall['practical_full_marks'])}%",
                                //======for bar height==============
                                double.tryParse(
                                      Studentresultcontroller.percentageCalculate(
                                        Studentresultdata
                                            .studentResult!
                                            .overall['total_practical_marks_obtained'],
                                        Studentresultdata
                                            .studentResult!
                                            .overall['practical_full_marks'],
                                      ),
                                    ) ??
                                    0,
                                "PRACTICAL",
                              ),
                              BarColumn(
                                "${Studentresultcontroller.percentageCalculate(Studentresultdata.studentResult!.overall['total_assignment_marks_obtained'], Studentresultdata.studentResult!.overall['assignment_full_marks'])}%",
                                //======for bar height==============
                                double.tryParse(
                                      Studentresultcontroller.percentageCalculate(
                                        Studentresultdata
                                            .studentResult!
                                            .overall['total_assignment_marks_obtained'],
                                        Studentresultdata
                                            .studentResult!
                                            .overall['assignment_full_marks'],
                                      ),
                                    ) ??
                                    0,
                                "ASSIGNMENT",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// Recent Results
                    Row(
                      children: [
                        Text(
                          "Recent Results",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        // const Spacer(),
                        // Text(
                        //   "VIEW ALL",
                        //   style: TextStyle(
                        //     fontWeight: FontWeight.w600,
                        //     color: Theme.of(context).colorScheme.onTertiary,
                        //   ),
                        // ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    exams.isEmpty
                        ? Center(
                            child: Text(
                              'Exam data not found!',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                          )
                        : Column(
                            children: List.generate(exams.length, (index) {
                              return resultTile(exams[index]);
                            }),
                          ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
    );
  }

  /// Small stat card
  Widget statCard(String title, String value, String suffix, double fontsize) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(16),
          boxShadow: Appcolor.boxShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AutoSizeText(
              title,
              maxLines: 1,
              style: TextStyle(
                fontSize: 11,

                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: AutoSizeText(
                    value,
                    maxLines: 1,
                    style: TextStyle(
                      overflow: TextOverflow.ellipsis,
                      fontSize:
                          value == "No Percentage" ||
                              value == "No Rank" ||
                              value == "No Points"
                          ? 10
                          : fontsize,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  ),
                ),
                AutoSizeText(
                  suffix,
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: fontsize,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Result tile
  Widget resultTile(data) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Container(
          constraints: const BoxConstraints(
            maxWidth: 450,
          ), // Limits width on tablets/web
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(24),
            boxShadow: Appcolor.boxShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row: Icon, Title, and Percentage Badge
              Row(
                children: [
                  _buildIcon(),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${data['subject_name']}",
                          maxLines: 2,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Theme.of(context).colorScheme.onTertiary,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          "Exam Date: ${ExamController.dateFormator(data['exam_date'])}",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${data['obtained_marks']}/${data['full_marks']}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onTertiary,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _infoRow(
                Icons.menu_book,
                'Theory marks: ${data['theory_marks']}',
                context,
              ),
              _infoRow(
                Icons.bar_chart_rounded,
                'Practical Marks: ${data['practical_marks']}',
                context,
              ),
              _infoRow(
                Icons.edit,
                'Assignment Marks: ${data['assignment_marks']}',
                context,
              ),
              // Footer Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${data['exam_status']}",
                    style: TextStyle(
                      color: Color.fromARGB(255, 0, 131, 197),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  data['exam_status'].toString().toLowerCase() == "completed"
                      ? _button(
                          true,
                          Colors.blue,
                          Colors.white,
                          "View answers",
                          Icons.arrow_forward_ios_rounded,
                          data['exam_id'],
                        )
                      : _button(
                          false,
                          Colors.transparent,
                          Colors.red,
                          'Absent',
                          Icons.close,
                          null,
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

/// Bar Column
class BarColumn extends StatelessWidget {
  final String percent;
  final double height;
  final String label;
  const BarColumn(this.percent, this.height, this.label, {super.key});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            percent,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: height + 2,
            width: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF8FFF2F),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 1,
              color: Theme.of(context).colorScheme.onTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildIcon() {
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: const Color(0xFFE3F2FD),
      borderRadius: BorderRadius.circular(12),
    ),
    child: const Icon(Icons.school, color: Color(0xFF1976D2), size: 28),
  );
}

// Percentage Badge Widget
// Widget _buildPercentageBadge(String text) {
//   return Container(
//     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//     decoration: BoxDecoration(
//       color: const Color(0xFF1976D2),
//       borderRadius: BorderRadius.circular(20),
//     ),
//     child: Text(
//       text,
//       style: const TextStyle(
//         color: Colors.white,
//         fontWeight: FontWeight.bold,
//         fontSize: 13,
//       ),
//     ),
//   );
// }

//=============rows========
Widget _infoRow(IconData icon, String text, BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Icon(icon, size: 18, color: Theme.of(context).colorScheme.onTertiary),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onTertiary,
            fontSize: 14,
          ),
        ),
      ],
    ),
  );
}

Widget _button(
  bool isClick,
  Color bgcolor,
  Color forColor,
  String text,
  IconData icon,
  examId,
) {
  return ElevatedButton.icon(
    onPressed: () {
      isClick ? Get.to(() => ExamReviewPage(examId: examId.toString())) : null;
    },
    icon: Text(
      text, //need to be update
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    label: Icon(icon, size: 18),
    style: ElevatedButton.styleFrom(
      elevation: 0,
      backgroundColor: bgcolor,
      foregroundColor: forColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        // side: BorderSide(color: Colors.black),
      ),
    ),
  );
}
