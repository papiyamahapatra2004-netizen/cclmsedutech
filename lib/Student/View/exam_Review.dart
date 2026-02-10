import 'package:edutech/Student/Controller/exam_ResultController.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/core/examResult.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';

class ExamReviewPage extends StatefulWidget {
  final String examId;
  const ExamReviewPage({super.key, required this.examId});

  @override
  State<ExamReviewPage> createState() => _ExamReviewPageState(examId: examId);
}

class _ExamReviewPageState extends State<ExamReviewPage> {
  final String examId;
  _ExamReviewPageState({required this.examId});
  bool isLoad = true;
  String fullMarks = '';
  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }

  getData() async {
    await ExamResultController.getResultDate(
      examId,
      UserData.token,
      UserData.user!.id,
    );

    for (int i = 0; i < Examportaldata.expamportaldatas!.exams.length; i++) {
      if (Examportaldata.expamportaldatas!.exams[i]["exam_id"] ==
          examId.toString()) {
        fullMarks = Examportaldata.expamportaldatas!.exams[i]["full_marks"];
      }
    }
    setState(() {
      isLoad = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Exam Review",
          style: TextStyle(
            color: Theme.of(context).colorScheme.onTertiary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: isLoad
          ? Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            )
          : Column(
              children: [
                // Header Score Section
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: Appcolor.boxShadow,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Exam Name',
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            ExamResult.resultdata!.exam['subject_name'],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${ExamResult.resultdata!.result['total_marks']}/${fullMarks}",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Scrollable Question List
                Expanded(
                  // List view builder
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount:
                        ExamResult.resultdata!.answers.length, //Question length
                    itemBuilder: (context, index) {
                      return QuestionCard(
                        data: ExamResult.resultdata!.answers[index],
                        index: index,
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

class QuestionCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final int index;
  const QuestionCard({super.key, required this.data, required this.index});

  @override
  Widget build(BuildContext context) {
    bool isAnswered =
        (data['given_answer'] == null || data['given_answer'] == '0')
        ? false
        : true;
    bool isCorrect = data['answer_status'] == "Correct";

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: Colors.grey[200],
                child: Text(
                  "${index + 1}",
                  style: TextStyle(color: Colors.black),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isCorrect ? Icons.check_circle_outline : Icons.cancel_outlined,
                color: isCorrect ? Colors.green : Colors.red,
                size: 18,
              ),
              const SizedBox(width: 4),
              Text(
                isAnswered ? data['answer_status'] : "Not Attempted",
                style: TextStyle(
                  color: isCorrect ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            data['questions'],
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),
          const SizedBox(height: 16),
          // ============= Questions card ============
          ...List.generate(
            4,
            (index) => _buildOption(index, isAnswered, context),
          ),

          // ================explanation============
          // _buildOption(4)
          // if (data['explanation'] != null) ...[
          //   const SizedBox(height: 16),
          //   Container(
          //     padding: const EdgeInsets.all(12),
          //     decoration: BoxDecoration(
          //       color: Colors.blue[50],
          //       borderRadius: BorderRadius.circular(8),
          //       border: const Border(
          //         left: BorderSide(color: Colors.blue, width: 4),
          //       ),
          //     ),
          //     child: Text(
          //       "EXPLANATION\n${data['explanation']}",
          //       style: const TextStyle(fontSize: 13, color: Colors.blueGrey),
          //     ),
          //   ),
          // ]
        ],
      ),
    );
  }

  Widget _buildOption(int index, isAnswered, context) {
    bool isUserSelected =
        index ==
        (isAnswered ? int.parse(data['given_answer']) - 1 : isAnswered);
    bool isCorrectOption = index == int.parse(data['correct_answer']) - 1;

    Color borderColor = Colors.grey[200]!;
    Color bgColor = Colors.transparent;
    Widget? trailing;

    if (isCorrectOption) {
      borderColor = Colors.green;
      bgColor = Colors.green.withOpacity(0.05);
      trailing = const Icon(Icons.check_circle, color: Colors.green);
    } else if (isUserSelected && !isCorrectOption) {
      borderColor = Colors.red;
      bgColor = Colors.red.withOpacity(0.05);
      trailing = const Icon(Icons.error_outline, color: Colors.red);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              data['option${index + 1}'],
              style: TextStyle(color: Theme.of(context).colorScheme.onTertiary),
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
