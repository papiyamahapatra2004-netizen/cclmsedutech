import 'dart:developer';

import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/widget/examScreenWiget/examKeyDialog.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';
import 'package:intl/intl.dart';

class ExamPortalScreen extends StatefulWidget {
  const ExamPortalScreen({super.key});

  @override
  State<ExamPortalScreen> createState() => _ExamPortalScreenState();
}

final getx = Get.find<GetController>();

class _ExamPortalScreenState extends State<ExamPortalScreen> {
  bool isLoad = true;
  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }

  getData() async {
    await ExamController.getExamData(UserData.user!.id, UserData.token);
    getx.getxExamList.value = Examportaldata.expamportaldatas!.exams;
    log(getx.getxExamList.toString());
    log(UserData.token.toString());
    setState(() {
      isLoad = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.blue,
              size: 20,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: const Text(
            "Exams",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: isLoad
            ? Center(child: CircularProgressIndicator())
            : Obx(
                () => Column(
                  children: [
                    // Container(height: 100, color: Colors.amber,child: Row(children: [],),),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        onChanged: (value) {
                          ExamController.search(value);
                        },
                        onTapOutside: (event) =>
                            FocusManager.instance.primaryFocus!.unfocus(),
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: 'Search by Exam name',
                          hintStyle: TextStyle(),
                          fillColor: Colors.white,
                          filled: true,
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blue),
                          ),
                        ),
                      ),
                    ),
                    Expanded(child: _buildActiveTab(getx.getxExamList)),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildActiveTab(examLists) {
    // var  = getx.getxExamList;
    return ListView.builder(
      itemCount: examLists.length,
      itemBuilder: (context, index) {
        Widget exam = ExamCard(examLists[index], context);
        return exam;
      },
      padding: const EdgeInsets.all(16),
    );
  }
}

Widget _infoRow(IconData icon, String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Icon(icon, size: 18, color: Colors.blueGrey[400]),
        const SizedBox(width: 10),
        Text(text, style: TextStyle(color: Colors.blueGrey[700], fontSize: 14)),
      ],
    ),
  );
}

Widget ExamCard(Map data, context) {
  String title = data['subject_name'] ?? "";
  String duration = data['time_duration'] ?? "";
  String marks = data['full_marks'] ?? "";
  String startTime = timeToAmPm(data['start_time'] ?? "00:00:00");
  String endTime = timeToAmPm(data['end_time'] ?? "00:00:00");
  String status = data['exam_status'] ?? "";
  String startDate = data['start_date'] ?? "";
  String endDate = data['end_date'] ?? "";
  log(DateFormat("dd-MM-yy").parse(startDate).toString());

  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: colors(status),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  status,
                  style: TextStyle(
                    color: colors(status),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.calendar_today_rounded,
                color: Colors.blue,
                size: 20,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        _infoRow(Icons.calendar_month, "Date: $startDate to $endDate"),
        _infoRow(
          Icons.calendar_today_outlined,
          "Time: $startTime to $endTime",
        ), //need to be update
        _infoRow(Icons.access_time, "Duration: ${duration}m"),
        _infoRow(Icons.stars_outlined, "Full Marks: $marks"),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: () {
              // Attempt, completed
              status ==
                      "Not Attempted" //need to be update
                  ? showAnimatedKeyInput(context, data)
                  : null;
            },
            icon: const Text(
              "Start Exam", //need to be update
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            label: const Icon(Icons.arrow_forward_ios_rounded, size: 24),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Color colors(String text) {
  Color color;
  switch (text.toLowerCase()) {
    case "pending":
      color = Colors.amber;
      break;
    case "absent":
      color = Colors.red;
      break;
    case "completed":
      color = Colors.green;
      break;
    default:
      color = Colors.blue;
  }
  return color;
}

String timeToAmPm(String time24) {
  DateTime dateTime = DateFormat("HH:mm:ss").parse(time24);
  String time12 = DateFormat("hh:mm a").format(dateTime);
  return time12;
}

DateTime timeToRealTime(String time24) {
  DateTime dateTime = DateFormat("HH:mm:ss").parse(time24);
  return dateTime;
}
