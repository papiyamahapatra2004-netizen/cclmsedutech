import 'dart:developer';

import 'package:edutech/Student/Controller/exapPortalController.dart';
import 'package:edutech/Student/widget/examKeyDialog.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExamPortalScreen extends StatefulWidget {
  const ExamPortalScreen({super.key});

  @override
  State<ExamPortalScreen> createState() => _ExamPortalScreenState();
}

class _ExamPortalScreenState extends State<ExamPortalScreen> {
  bool isLoad = true;
  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }

  getData() async {
    await ExamPortalcontroller.getExamData(UserData.user!.id, UserData.token);
    setState(() {
      isLoad = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // final controller = Get.find<GetController>();
    return isLoad
        ? Center(child: CircularProgressIndicator(color: Colors.white))
        : Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              surfaceTintColor: Colors.transparent,
              backgroundColor: Colors.white,
              title: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1F2F75),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        "C",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "CCLMS EDUTECH",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Examination Center",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF1F2F75),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const CircleAvatar(
                    backgroundColor: Color(0xFFE0A978),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Exam Portal",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Serif',
                              color: Color(0xFF161B33),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Manage and track your certifications",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.black12,
                                width: 1.5,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: TextField(
                              cursorColor: Colors.black,
                              decoration: const InputDecoration(
                                icon: Icon(Icons.search, color: Colors.grey),
                                hintText: "Search exams or certificates...",
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              onTapOutside: (_) =>
                                  FocusScope.of(context).unfocus(),
                            ),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),

                    //---------- list -----------
                    ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: Examportaldata.expamportaldatas!.exams.length,
                      // itemCount: controller.certifications.length,
                      itemBuilder: (context, index) {
                        // final item = controller.certifications[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: ExamCard(
                            data: Examportaldata.expamportaldatas!.exams[index],
                            // onPrimaryPress: () =>
                            //     controller.handleAction(item),
                          ),
                        );
                      },
                    ),

                    //---------- Footer ----------
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          children: [
                            Text(
                              "CCLMS ACADEMIC MANAGEMENT SYSTEMS",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[400],
                                letterSpacing: 1.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "v2.4.0 • Secured Exam Environment",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[300],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
  }
}

//------- Card widget -------
class InfoField {
  final String label;
  final String value;
  final IconData icon;
  const InfoField({
    required this.label,
    required this.value,
    required this.icon,
  });
}

class ExamCard extends StatelessWidget {
  final Map data;
  // final VoidCallback onPrimaryPress;
  const ExamCard({super.key, required this.data});
  @override
  Widget build(BuildContext context) {
    String status = data['exam_status'];
    Color statusColor;
    bool isStatusFilled;
    bool isGreyedOut = false;
    String statusText;
    String primaryBtnText;
    Color primaryBtnColor;
    Color primaryBtnTextColor;
    bool isOutlinedBtn = false;

    if (status == 'completed') {
      statusColor = const Color(0xFFAEF45B);
      isStatusFilled = true;
      statusText = "COMPLETED";
      primaryBtnText = "VIEW RESULT";
      primaryBtnColor = const Color(0xFF161B33);
      primaryBtnTextColor = Colors.white;
    } else if (status == 'Not Attempted') {
      statusColor = const Color(0xFF161B33);
      isStatusFilled = false;
      statusText = "PENDING";
      primaryBtnText = "START EXAM";
      primaryBtnColor = const Color(0xFFAEF45B);
      primaryBtnTextColor = const Color(0xFF161B33);
    } else {
      statusColor = Colors.grey;
      isStatusFilled = false;
      isGreyedOut = true;
      statusText = "INCOMPLETE";
      primaryBtnText = "RE-APPLY";
      primaryBtnColor = Colors.transparent;
      primaryBtnTextColor = Colors.black;
      isOutlinedBtn = true;
    }
    Color titleColor = isGreyedOut
        ? Colors.grey[400]!
        : const Color(0xFF161B33);
    Color codeColor = Colors.grey[400]!;
    // List<InfoField> fields = [
    // InfoField(
    //   label: data['dateLabel'],
    //   value: data['dateValue'],
    //   icon: Icons.calendar_today_outlined,
    // ),
    // InfoField(
    //   label: data['infoLabel'],
    //   value: data['infoValue'],
    //   icon: status == 'completed'
    //       ? Icons.verified_outlined
    //       : (status == 'expired' ? Icons.history : Icons.access_time),
    // ),
    // ];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['subject_name'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: titleColor,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Certification Code:",
                      style: TextStyle(fontSize: 12, color: codeColor),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isStatusFilled ? statusColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: isStatusFilled
                      ? null
                      : Border.all(color: statusColor.withOpacity(0.5)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!isStatusFilled && !isGreyedOut) ...[
                      Icon(
                        Icons.access_time_filled,
                        size: 14,
                        color: statusColor,
                      ),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: isStatusFilled
                            ? const Color(0xFF161B33)
                            : (isGreyedOut ? Colors.grey : statusColor),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Full Marks',
                      style: TextStyle(
                        // fontSize: 10,
                        color: Color(0xFF161B33),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data['full_marks'],
                      style: TextStyle(
                        // fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isGreyedOut
                            ? Colors.grey[400]
                            : const Color(0xFF161B33),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total time',
                      style: TextStyle(
                        // fontSize: 10,
                        color: Color(0xFF161B33),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      spacing: 5,
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 16,
                          color: isGreyedOut
                              ? Colors.grey[300]
                              : const Color(0xFF161B33),
                        ),
                        // const SizedBox(width: 6),
                        Text(
                          "${data['time_duration']}m",
                          style: TextStyle(
                            // fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isGreyedOut
                                ? Colors.grey[400]
                                : const Color(0xFF161B33),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: isOutlinedBtn
                      ? OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Colors.black,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            primaryBtnText,
                            style: TextStyle(
                              color: primaryBtnTextColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : ElevatedButton(
                          onPressed: () {
                            showAnimatedKeyInput(
                              context,
                              data["exam_key"],
                              data["exam_id"],
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryBtnColor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            primaryBtnText,
                            style: TextStyle(
                              color: primaryBtnTextColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                ),
              ),

              // if (data['status'] == 'expired') ...[
              //   const SizedBox(width: 12),
              //   Expanded(
              //     child: SizedBox(
              //       height: 48,
              //       child: OutlinedButton(
              //         onPressed: () {
              //           Get.snackbar("title", "message");
              //         },
              //         style: OutlinedButton.styleFrom(
              //           side: BorderSide(color: Colors.grey.shade300, width: 1),
              //           shape: RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(12),
              //           ),
              //         ),
              //         child: Text(
              //           "SUPPORT",
              //           style: TextStyle(
              //             color: Colors.grey[600],
              //             fontWeight: FontWeight.bold,
              //           ),
              //         ),
              //       ),
              //     ),
              //   ),
              // ],
            ],
          ),
        ],
      ),
    );
  }
}
