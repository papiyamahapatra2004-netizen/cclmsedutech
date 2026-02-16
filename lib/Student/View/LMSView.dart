import 'dart:developer';

import 'package:edutech/Course/View/CourseDetailsPage.dart';
import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:edutech/Student/Controller/lmsController.dart';
import 'package:edutech/util/Theme.dart';
import 'package:edutech/Student/View/StudentProfile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class Lmsview extends StatefulWidget {
  const Lmsview({super.key});

  @override
  State<Lmsview> createState() => _LmsviewState();
}

class _LmsviewState extends State<Lmsview> {
  late Future<CourseModel> _futureCourseData;
  late List<dynamic> all_courses;
  late List<dynamic> all_details;
  final courseController = Get.find<Coursecontroller>();

  @override
  void initState() {
    super.initState();
    _futureCourseData = courseController.fetchData("");
  }

  double calculateWeeklyTheoryHours({
    required String startDateStr,
    required String endDateStr,
    required List<DateTime> holidaysList,
    required String startTimeStr,
    required String endTimeStr,
    required int classDay,
  }) {
    DateTime startDate = DateTime.parse(startDateStr);
    DateTime endDate = DateTime.parse(endDateStr);

    double timeToDouble(String timeStr) {
      List<String> parts = timeStr.split(':');
      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);
      return hour + (minute / 60.0);
    }

    double startInDouble = timeToDouble(startTimeStr);
    double endInDouble = timeToDouble(endTimeStr);
    double hoursPerClass = endInDouble - startInDouble;

    List<DateTime> holidays = holidaysList;
    int totalClassDays = 0;

    for (int i = 0; i <= endDate.difference(startDate).inDays; i++) {
      DateTime currentDay = startDate.add(Duration(days: i));

      if (currentDay.weekday == classDay) {
        bool isHoliday = holidays.any(
          (h) =>
              h.year == currentDay.year &&
              h.month == currentDay.month &&
              h.day == currentDay.day,
        );

        if (!isHoliday) {
          totalClassDays++;
        }
      }
    }

    return totalClassDays * hoursPerClass;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: theme.surface,
      appBar: AppBar(
        backgroundColor: theme.surface,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundColor: Color(0xFF1E3A8A),
              child: Text(
                "C",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "CCLMS EduTech",
                  style: TextStyle(fontSize: 12, color: theme.onTertiary),
                ),
                Text(
                  "Student Portal",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.onTertiary,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(300),
                boxShadow: Appcolor.boxShadow,
              ),
              child: InkWell(
                onTap: () => Get.to(() => const Studentprofile()),
                child: CircleAvatar(
                  backgroundColor: theme.primaryContainer,
                  child: Icon(Icons.person_outline, color: theme.onTertiary),
                ),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// LEARNING SUMMARY
            Text(
              "Learning Summary",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            const SizedBox(height: 16),
            FutureBuilder<List<dynamic>>(
              future: LmsController().fetchAllData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Row(
                    children: [
                      Expanded(child: _buildSummaryShimmer()),
                      const SizedBox(width: 14),
                      Expanded(child: _buildSummaryShimmer()),
                    ],
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      "Something went wrong",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  );
                } else if (!snapshot.hasData || snapshot.data == null) {
                  return Center(
                    child: Text(
                      "No data found",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  );
                }
                var Data = snapshot.data![0];
                final CourseModel courseModel =
                    snapshot.data![2] as CourseModel;
                var totalClassHours = calculateTotalClassHours(
                  months:
                      int.tryParse(
                        courseModel.allCourses[0]["duration"].toString(),
                      ) ??
                      0,
                  hoursPerClass: 1.5,
                );
                // log(totalClassHours.toString());
                var holidayJsonList = snapshot.data![1];
                var totalHourInt;
                var totalDesimal;
                var completedHourInt;
                var completedDesimal;
                if (holidayJsonList["status"]) {
                  final startDate =
                      Data['current_batch_learning']['batch']['start_date'];
                  final endDate =
                      Data['current_batch_learning']['batch']['end_date'];
                  final starttime =
                      Data['current_batch_learning']['batch']['start_time'];
                  final endtime =
                      Data['current_batch_learning']['batch']['end_time'];
                  final holiday = holidayJsonList['info'];
                  List<DateTime> holidayDates = [];

                  for (var i = 0; i < holiday.length; i++) {
                    String fullDate = holiday[i]['holiday_date'];
                    String onlyDate = fullDate.split('T')[0];

                    DateTime date = DateTime.parse(onlyDate);
                    holidayDates.add(date);
                  }
                  final DateTime today = DateTime.now();
                  final String date =
                      "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

                  double completeTheoryHours = calculateWeeklyTheoryHours(
                    startDateStr: startDate.toString(),
                    endDateStr: date.toString(),
                    holidaysList: holidayDates,
                    startTimeStr: starttime.toString(),
                    endTimeStr: endtime.toString(),
                    classDay: DateTime.sunday,
                  );

                  completedHourInt = completeTheoryHours.toString().split(
                    ".",
                  )[0];
                  completedDesimal = completeTheoryHours.toString().split(
                    ".",
                  )[1];
                } else {
                  completedHourInt = "0";
                  completedDesimal = "0";
                }
                totalHourInt = totalClassHours.toString().split(".")[0];
                totalDesimal = totalClassHours.toString().split(".")[1];
                return Row(
                  children: [
                    _summaryCard(
                      title: "TOTAL HOURS",
                      value: "${totalHourInt}:${totalDesimal}h",
                      icon: Icons.access_time,
                      context: context,
                    ),
                    const SizedBox(width: 14),
                    _summaryCard(
                      title: "COMPLETED",
                      value: "${completedHourInt}:${completedDesimal}h",
                      icon: Icons.check_circle_outline,
                      context: context,
                    ),
                  ],
                );
              },
            ),

            /// RECOMMENDED
            const SizedBox(height: 32),
            Text(
              "Recommended for You",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: theme.onTertiary,
              ),
            ),

            const SizedBox(height: 16),
            SizedBox(
              height: 210,
              child: FutureBuilder(
                future: _futureCourseData,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 14),
                          child: _buildCourseShimmer(),
                        );
                      },
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        "Something went wrong",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    );
                  } else if (!snapshot.hasData) {
                    return Center(
                      child: SizedBox(
                        height: 50,
                        child: Text(
                          "No data found",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                      ),
                    );
                  }
                  final data = snapshot.data!;
                  all_courses = data.allCourses;
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: all_courses.length,
                    itemBuilder: (context, index) {
                      final data = all_courses[index];
                      courseController.course_Id.value = index.toString();
                      return GestureDetector(
                        onTap: () {
                          Get.to(
                            () => CourseDetailsPage(
                              reciveData: data,
                              id: index + 1,
                            ),
                          );
                        },
                        child: courseCard(
                          data['course_code'],
                          "Total lessons ${all_courses[index]['total_lessons']}",
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            /// HOLIDAYS
            const SizedBox(height: 32),
            Text(
              "Holidays & Campus Events",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: theme.onTertiary,
              ),
            ),

            const SizedBox(height: 16),

            FutureBuilder(
              future: LmsController().currentMonthholidayList(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return ListView.builder(
                    itemCount: 3,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return _buildHolidayShimmer();
                    },
                  );
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      "Something went wrong",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  );
                }
                if (!snapshot.hasData || snapshot.data == null) {
                  return Center(
                    child: SizedBox(
                      height: 100,
                      child: Text(
                        "No Holidays",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                  );
                }

                var holidayList = snapshot.data;

                return ListView.builder(
                  itemCount: holidayList.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final data = holidayList[index];
                    DateTime parsedDate = DateTime.parse(data["holiday_date"]);
                    String date = DateFormat('dd').format(parsedDate);
                    String month = DateFormat('MMM').format(parsedDate);
                    return _eventTile(
                      month.toString(),
                      date.toString(),
                      data["event_name"].toString(),
                      data["remarks"] != null
                          ? data["remarks"].toString()
                          : "No Remarks",
                      context,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // --- SHIMMER WIDGETS ---

  Widget _buildSummaryShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }

  Widget _buildCourseShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 110,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 14, width: 120, color: Colors.white),
                  const SizedBox(height: 6),
                  Container(height: 12, width: 80, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHolidayShimmer() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Row(
          children: [
            Container(
              width: 56,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 14,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 8),
                  Container(height: 12, width: 150, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- ORIGINAL WIDGETS ---

  Widget courseCard(String title, String subtitle) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 110,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              child: Image.network(
                'https://img.freepik.com/free-photo/learning-education-ideas-insight-intelligence-study-concept_53876-120116.jpg?semt=ais_hybrid&w=740&q=80',
                fit: BoxFit.cover,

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
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  );
                },

                errorBuilder: (context, error, stackTrace) => Container(
                  child: const Icon(
                    Icons.broken_image,
                    size: 40,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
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
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required String value,
    required IconData icon,
    required BuildContext context,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(18),
          boxShadow: Appcolor.boxShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 12,
                letterSpacing: 0.6,
                color: colorScheme.onTertiary,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.blue,
                  ),
                ),
                Icon(icon, color: Colors.blue),
              ],
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }

  Widget _eventTile(
    String month,
    String date,
    String title,
    String subtitle,
    BuildContext context,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 56,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Text(
                  month,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                Text(
                  date,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar() {
    final theme = Theme.of(context).colorScheme;
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundColor: Color(0xFF1E3A8A),
          child: Text("C", style: TextStyle(color: Colors.white, fontSize: 20)),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "CCLMS EduTech",
              style: TextStyle(fontSize: 12, color: theme.onTertiary),
            ),
            Text(
              "Student Portal",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: theme.onTertiary,
              ),
            ),
          ],
        ),
        const Spacer(),

        Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_none, color: theme.onTertiary),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: Container(
                height: 8,
                width: 8,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

double calculateTotalClassHours({
  required int months,
  required double hoursPerClass,
  int classesPerWeek = 1,
}) {
  final totalWeeks = months * 4;
  return totalWeeks * hoursPerClass * classesPerWeek;
}
