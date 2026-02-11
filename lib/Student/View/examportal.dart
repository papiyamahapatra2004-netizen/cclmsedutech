import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/widget/examScreenWiget/examKeyDialog.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';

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
    // store in upcomming
    ExamController.upComming();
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
            : Column(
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
                  Expanded(
                    child: Obx(() {
                      if (getx.getxExamList.isEmpty) {
                        return Center(
                          child: Text(
                            "No exams found",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                        );
                      }

                      return _buildActiveTab(getx.getxExamList);
                    }),
                  ),
                ],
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
  String startTime = ExamController.timeFormator(
    data['start_time'] ?? "00:00:00",
  );
  String endTime = ExamController.timeFormator(data['end_time'] ?? "00:00:00");
  String status = data['exam_status'] ?? "";
  String startDate = ExamController.dateFormator(data['start_date']);
  String duration = data['time_duration'].toString();
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer,
      borderRadius: BorderRadius.circular(16),
      boxShadow: Appcolor.boxShadow,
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
                    color: colors(data),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                //===========card status===========
                Text(
                  ExamController.getStatus(data).toUpperCase(),
                  style: TextStyle(
                    color: colors(data),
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
          Icons.access_time,
          "Time: $startTime",
          context,
        ), //need to be update
        _infoRow(Icons.timer_outlined, "Duration: ${duration} m", context),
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
  String examStatus = ExamController.getStatus(data);
  Widget btn;
  if (examStatus == 'upcoming') {
    return _button(
      context,
      data,
      false,
      Colors.transparent,
      Colors.orange,
      "Upcomming",
      Icons.access_time,
    );
  } else if (examStatus == 'absent' && text.toLowerCase() == "not attempted") {
    return _button(
      context,
      data,
      false,
      Colors.transparent,
      Colors.red,
      "Absent",
      Icons.block,
    );
  } else {
    btn = _button(
      context,
      data,
      false,
      Colors.transparent,
      Colors.green,
      "Complete",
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

Color colors(data) {
  String examStatus = ExamController.getStatus(data);
  Color color;
  switch (examStatus) {
    case "upcoming":
      color = Colors.orange;
      break;
    case "absent":
      color = Colors.red;
      break;
    default:
      color = Colors.green;
  }
  return color;
}
