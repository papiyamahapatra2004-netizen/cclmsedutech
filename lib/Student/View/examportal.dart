import 'dart:developer';

import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/Controller/exam_ResultController.dart';
import 'package:edutech/Student/widget/examScreenWiget/examKeyDialog.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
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
    // log(getx.getxExamList.toString());
    // log(UserData.token.toString());
    setState(() {
      isLoad = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        // backgroundColor: const Color(0xFFF8F9FB),
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          // backgroundColor: Colors.white,
          elevation: 0,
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
          title: Text(
            "Exams Portal",
            style: TextStyle(
              color: Theme.of(context).colorScheme.onTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: isLoad
            ? Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              )
            : Obx(
                () => Column(
                  children: [
                    Container(
                      // color: Theme.of(context).colorScheme.primaryContainer,
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: TextFormField(
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                        cursorColor: Theme.of(context).colorScheme.onTertiary,
                        onChanged: (value) {
                          ExamController.search(value);
                        },
                        onTapOutside: (event) =>
                            FocusManager.instance.primaryFocus!.unfocus(),
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.search,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                          hintText: 'Search by Exam Subjects',
                          hintStyle: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                          fillColor: Theme.of(
                            context,
                          ).colorScheme.primaryContainer,
                          filled: true,
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blue),
                            borderRadius: BorderRadius.circular(15),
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

Widget ExamCard(Map data, context) {
  String title = data['subject_name'] ?? "";
  String marks = data['full_marks'] ?? "";
  String startTime = timeFormator(data['start_time'] ?? "00:00:00");
  String endTime = timeFormator(data['end_time'] ?? "00:00:00");
  String status = data['exam_status'] ?? "";
  String startDate = dateFormator(data['start_date']);
  if (DateTime.parse(data['start_date']).isAfter(DateTime.now())) {
    ExamController.upComming(data);
  }
  String duration = durationformater(data);
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer,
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
                    color: colors(status, data),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  status,
                  style: TextStyle(
                    color: colors(status, data),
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
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
        const SizedBox(height: 16),
        _infoRow(Icons.calendar_month, "Date: $startDate", context),
        _infoRow(
          Icons.calendar_today_outlined,
          "Time: $startTime",
          context,
        ), //need to be update
        _infoRow(Icons.access_time, "Duration: ${duration}m", context),
        _infoRow(Icons.stars_outlined, "Full Marks: $marks", context),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: button(status, context, data),
        ),
      ],
    ),
  );
}

Widget button(String text, context, data) {
  Widget btn;
  if (DateTime.parse(data['start_date']).isAfter(DateTime.now())) {
    return _button(
      context,
      data,
      false,
      Colors.transparent,
      Colors.orange,
      "Upcomming",
      Icons.access_time,
    );
  }
  switch (text.toLowerCase()) {
    case "not attempted":
      btn = _button(
        context,
        data,
        true,
        Colors.blue,
        Colors.white,
        "Start exam",
        Icons.arrow_forward_ios_rounded,
      );
      break;
    case "absent":
      btn = _button(
        context,
        data,
        false,
        Colors.transparent,
        colors(text, data),
        "Absent",
        Icons.block,
      );
      break;
    // case "completed":
    //   btn = _button(context, data, false);
    //   break;
    default:
      btn = _button(
        context,
        data,
        false,
        Colors.transparent,
        colors(text, data),
        "Completed",
        Icons.check,
      );
  }
  return btn;
}

Widget _button(
  context,
  data,
  bool isClick,
  Color bgcolor,
  Color forColor,
  String text,
  IconData icon,
) {
  return ElevatedButton.icon(
    onPressed: () {
      isClick ? showAnimatedKeyInput(context, data) : null;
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

Color colors(String text, data) {
  Color color;
  if (DateTime.parse(data['start_date']).isAfter(DateTime.now())) {
    return Colors.amber;
  }
  switch (text.toLowerCase()) {
    case "not attempted":
      color = Colors.amber;
      break;
    case "absent":
      color = Colors.red;
      break;
    // case "completed":
    //   color = Colors.green;
    //   break;
    default:
      color = Colors.green;
  }
  return color;
}

String timeFormator(String time24) {
  DateTime dateTime = DateFormat("HH:mm:ss").parse(time24);
  String time12 = DateFormat("hh:mm a").format(dateTime);
  return time12;
}

String durationformater(data) {
  DateTime start = DateTime.parse(
    '${data['start_date']} ${data['start_time']}',
  );
  DateTime end = DateTime.parse('${data['end_date']} ${data['end_time']}');
  return end.difference(start).inMinutes.toString();
}

String dateFormator(String date) {
  DateTime dateTime = DateTime.parse(date);
  String dt = DateFormat('dd-MM-yyyy').format(dateTime);
  return dt;
}
