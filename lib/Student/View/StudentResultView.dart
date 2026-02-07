import 'dart:developer';

import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/Controller/exam_ResultController.dart';
import 'package:edutech/Student/View/InternalExamResult.dart';
import 'package:edutech/Student/View/examScreen.dart';
import 'package:edutech/Student/View/exam_Review.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/core/examResult.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Studentresultview extends StatefulWidget {
  const Studentresultview({super.key});

  @override
  State<Studentresultview> createState() => _StudentresultviewState();
}

class _StudentresultviewState extends State<Studentresultview> {
  bool isLoad = true;

  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }

  getData() async {
    await ExamController.getExamData(UserData.user!.id, UserData.token);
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
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF22C55E),
              ),
              child: CircleAvatar(
                radius: 20,
                backgroundImage: UserData.user!.image == "no image"
                    ? AssetImage("Assets/images/defaultProfileImg.png")
                    : NetworkImage("$studentimageurl${UserData.user!.image}"),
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
                        statCard("TOTAL POINTS", "845", "/900"),
                        const SizedBox(width: 12),
                        statCard("RANKING", "12th", "/ 450"),
                        const SizedBox(width: 12),
                        statCard("PERCENTAGE", "98", "%"),
                      ],
                    ),

                    const SizedBox(height: 24),

                    /// Performance Analysis
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(18),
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
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8FFCC),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  "+2.4%",
                                  style: TextStyle(
                                    color: Color(0xFF5DBB00),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: const [
                              BarColumn("92%", 120, "INTERNAL"),
                              BarColumn("78%", 95, "PRACTICAL"),
                              BarColumn("85%", 110, "THEORY"),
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
                    ...List.generate(
                      Examportaldata.expamportaldatas!.exams.length,
                      (index) => results(
                        Examportaldata.expamportaldatas!.exams,
                        index,
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
    );
  }

  /// Small stat card
  Widget statCard(String title, String value, String suffix) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                text: value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
                children: [
                  TextSpan(
                    text: suffix,
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget results(List data, index) {
    //  List<dynamic> publishedExams= await isPublished(data[index]);
    //  await isPublished(data[index]['exam_id']);
    // log(ExamResult.resultdata!.all.containsKey('result').toString());

    if (data[index]['exam_status'].toString().toLowerCase() == "completed") {
      return InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ExamReviewPage(examId: data[index]['exam_id']),
            ),
          );
        },
        child: resultTile(
          data[index]['subject_name'],
          DateFormat(
            'dd-MM-yyyy',
          ).format(DateTime.parse(data[index]['start_date'])),
        ),
      );
    }
    return SizedBox();
  }

  /// Result tile
  Widget resultTile(String title, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.school),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sub,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              // color: const Color(0xFF22C55E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.arrow_forward_ios, size: 18),
          ),
        ],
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
            height: height,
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
            ),
          ),
        ],
      ),
    );
  }
}
