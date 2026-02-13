import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/widget/examScreenWiget/examKeyDialog.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/examPortalData.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class ExamPortalScreen extends StatefulWidget {
  const ExamPortalScreen({super.key});
  static final GlobalKey<_ExamPortalScreenState> globalKey =
      GlobalKey<_ExamPortalScreenState>();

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

  Future<void> getData() async {
    // log("Pritam");
    isLoad = true;
    await ExamController.getExamData(UserData.user!.id, UserData.token);
    getx.getxExamList.value = Examportaldata.expamportaldatas!.exams;
    ExamController.upComming();

    if (mounted) {
      setState(() {
        isLoad = false;
      });
    }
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
          title: Text(
            "Exams Portal",
            style: TextStyle(
              color: Theme.of(context).colorScheme.onTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            await getData();
          },
          color: const Color(0xFF1E3A8A),
          backgroundColor: Colors.white,
          child: isLoad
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
                          return ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.35,
                              ),
                              Center(
                                child: Text(
                                  "No exams found",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }

                        return _buildActiveTab(getx.getxExamList);
                      }),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildActiveTab(examLists) {
    // --- ADDED REFRESH INDICATOR HERE ---
    return ListView.builder(
      // Added physics to ensure pull-to-refresh works even if list is short
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: examLists.length,
      itemBuilder: (context, index) {
        Widget exam = ExamCard(examLists[index], context);
        return exam;
      },
      padding: const EdgeInsets.all(16),
    );
  }
}

Widget _infoRow(
  IconData icon,
  String label,
  String value,
  BuildContext context,
) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF64748B)),
        const SizedBox(width: 10),
        Text(
          "$label:",
          style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
        ),
        const SizedBox(width: 6),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
      ],
    ),
  );
}

Widget _actionButton(String status, context, data) {
  final ButtonStyle commonStyle = ButtonStyle(
    padding: WidgetStateProperty.all(
      const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    ),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );

  if (status == "start") {
    return ElevatedButton(
      onPressed: () => showAnimatedKeyInput(context, data),
      style: commonStyle.copyWith(
        backgroundColor: WidgetStateProperty.all(const Color(0xFF9AF04D)),
        foregroundColor: WidgetStateProperty.all(Colors.black),
        elevation: WidgetStateProperty.all(0),
      ),
      child: const Text(
        "Start Exam",
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      ),
    );
  }

  if (status == "upcoming") {
    return OutlinedButton(
      onPressed: null,
      style: commonStyle,
      child: const Text("Upcoming"),
    );
  }

  if (status == "absent") {
    return OutlinedButton(
      onPressed: null,
      style: commonStyle.copyWith(
        foregroundColor: MaterialStateProperty.all(Colors.red),
      ),
      child: const Text("Absent"),
    );
  }

  return OutlinedButton(
    onPressed: null,
    style: commonStyle.copyWith(
      foregroundColor: MaterialStateProperty.all(Colors.green),
    ),
    child: const Text("Completed"),
  );
}

Widget _statusChip(String status) {
  late Color bg;
  late Color fg;
  late String text;

  switch (status) {
    case "start":
      bg = const Color(0xFFE6F9EE);
      fg = const Color(0xFF16A34A);
      text = "LIVE NOW";
      break;
    case "upcoming":
      bg = const Color(0xFFF1F5F9);
      fg = const Color(0xFFEA580C);
      text = "UPCOMING";
      break;
    case "absent":
      bg = const Color(0xFFFFE4E6);
      fg = const Color(0xFFDC2626);
      text = "MISSED";
      break;
    default:
      bg = const Color(0xFFE6F9EE);
      fg = const Color(0xFF16A34A);
      text = "COMPLETED";
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(50),
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.9,
        color: fg,
      ),
    ),
  );
}

Widget ExamCard(Map data, BuildContext context) {
  final String title = data['subject_name'] ?? "";
  final String marks = data['full_marks']?.toString() ?? "";
  final String startTime = ExamController.timeFormator(
    data['start_time'] ?? "00:00:00",
  );
  final String endTime = ExamController.timeFormator(
    data['end_time'] ?? "00:00:00",
  );
  final String status = ExamController.getStatus(data);
  final String startDate = ExamController.dateFormator(data['start_date']);
  final String duration = data['time_duration'].toString();

  final bool isLive = status == "start";
  final bool isUpcoming = status == "upcoming";
  final bool isAbsent = status == "absent";
  final bool isCompleted = status == "completed";

  return Container(
    margin: const EdgeInsets.only(bottom: 18),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: isAbsent
          ? const Color.fromARGB(93, 187, 114, 119)
          : Theme.of(context).colorScheme.primaryContainer,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// STATUS + ICON ROW
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _statusChip(status),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.calendar_today_rounded,
                size: 18,
                color: Color(0xFF2563EB),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        /// SUBJECT TITLE
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.2,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),

        const SizedBox(height: 16),

        /// META INFO
        _infoRow(Icons.calendar_month, "Date", startDate, context),
        _infoRow(Icons.access_time, "Time", "$startTime - $endTime", context),

        if (!isAbsent && !isCompleted) ...[
          _infoRow(Icons.timer_outlined, "Duration", "$duration mins", context),
          _infoRow(Icons.star_outline, "Full Marks", marks, context),
        ],

        const SizedBox(height: 22),

        /// ACTION BUTTON
        /// if
        if (!(isCompleted || isUpcoming || isAbsent))
          SizedBox(
            width: double.infinity,
            height: 52,
            child: _actionButton(status, context, data),
          ),
        // if (!(isCompleted || isUpcoming || isAbsent))
        //   SizedBox(
        //     width: double.infinity,
        //     height: 52,
        //     child: _actionButton(status, context, data),
        //   ),
        SizedBox(),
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
  } else if (examStatus == 'start') {
    return _button(
      context,
      data,
      true,
      const Color.fromARGB(195, 150, 193, 150),
      const Color.fromARGB(255, 50, 144, 3),
      "start",
      Icons.start,
    );
  } else if (examStatus == 'absent') {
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
      const Color.fromARGB(0, 0, 0, 0),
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
