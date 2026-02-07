import 'dart:developer';

import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:edutech/Course/View/CourseDetailsPage.dart';
import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:edutech/Student/Controller/lmsController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class Lmsview extends StatefulWidget {
  const Lmsview({super.key});

  @override
  State<Lmsview> createState() => _LmsviewState();
}

class _LmsviewState extends State<Lmsview> {
  late Future<CourseModel> _futureCourseData;
  // late Map<String, dynamic> current_course;
  late List<dynamic> all_courses;
  final courseController = Get.find<Coursecontroller>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _futureCourseData = courseController.fetchData();
  }

  double calculateWeeklyTheoryHours({
    required String startDateStr, // Format: "2026-01-27"
    required String endDateStr, // Format: "2027-01-27"
    required List<DateTime> holidaysList,
    // API theke asha [{holiday_date: ...}]
    required String startTimeStr, // Format: "09:00:00" ba "09:00"
    required String endTimeStr, // Format: "12:30:00" ba "12:30"
    required int classDay, // DateTime.sunday = 7
  }) {
    // ১. Date Parsing
    DateTime startDate = DateTime.parse(startDateStr);
    DateTime endDate = DateTime.parse(endDateStr);

    // ২. Time Parsing (String to Double Hours)
    double timeToDouble(String timeStr) {
      List<String> parts = timeStr.split(':');
      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);
      return hour + (minute / 60.0);
    }

    double startInDouble = timeToDouble(startTimeStr);
    double endInDouble = timeToDouble(endTimeStr);
    double hoursPerClass = endInDouble - startInDouble;

    // ৩. Holiday Parsing (List<dynamic> to List<DateTime>)
    List<DateTime> holidays = holidaysList;

    int totalClassDays = 0;

    // ৪. Loop for calculation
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

  void getResult() {
    DateTime start = DateTime(2026, 01, 27);
    DateTime end = DateTime(2027, 01, 27);

    List<DateTime> publicHolidays = [
      DateTime(2026, 02, 21),
      DateTime(2026, 03, 26),
    ];

    double totalHours = calculateWeeklyTheoryHours(
      startDateStr: start.toString(),
      endDateStr: end.toString(),
      holidaysList: publicHolidays,
      startTimeStr: "09:00:00",
      endTimeStr: "12:30:00",
      classDay: DateTime.sunday,
      // startDate: start,
      // endDate: end,
      // holidays: publicHolidays,
      // // Ekhane class-er starting ebong ending time set korun
      // startTime: const TimeOfDay(hour: 9, minute: 0), // 09:00 AM
      // endTime: const TimeOfDay(
      //   hour: 12,
      //   minute: 30,
      // ), // 12:30 PM (mane 3.5 hours)
      // classDay: DateTime.sunday,
    );
    print(
      "Total Theory Hours based on time range: ${totalHours.toStringAsFixed(2)} hours",
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
        title: _topBar(),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            // const SizedBox(height: 16),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Row(
            //       children: [
            //         const CircleAvatar(
            //           radius: 22,
            //           backgroundImage: NetworkImage(
            //             'https://i.pravatar.cc/150',
            //           ),
            //         ),
            //         const SizedBox(width: 12),
            //         Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             Text(
            //               "STUDENT PORTAL",
            //               style: GoogleFonts.inter(
            //                 fontSize: 11,
            //                 fontWeight: FontWeight.w600,
            //                 color: Colors.blue,
            //                 letterSpacing: 0.6,
            //               ),
            //             ),
            //             Text(
            //               "CCLMS EDUTECH",
            //               style: GoogleFonts.inter(
            //                 fontSize: 16,
            //                 fontWeight: FontWeight.w700,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ],
            //     ),
            //     Container(
            //       padding: const EdgeInsets.all(10),
            //       decoration: BoxDecoration(
            //         color: Colors.white,
            //         shape: BoxShape.circle,
            //         boxShadow: [
            //           BoxShadow(
            //             color: Colors.black.withOpacity(0.05),
            //             blurRadius: 10,
            //           ),
            //         ],
            //       ),
            //       child: const Icon(Icons.notifications_none),
            //     ),
            //   ],
            // ),

            /// LEARNING SUMMARY
            // const SizedBox(height: 30),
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
                  return Center(
                    child: CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  );
                } else if (snapshot.hasError) {
                  return const Center(child: Text("Something went wrong"));
                } else if (!snapshot.hasData || snapshot.data == null) {
                  return const Center(child: Text("No data found"));
                }

                // API response extraction
                var Data = snapshot.data![0];
                var holidayJsonList = snapshot.data![1];
                log(Data.toString());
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
                  String onlyDate = fullDate.split('T')[0]; // 2025-12-31

                  DateTime date = DateTime.parse(onlyDate);
                  holidayDates.add(date);
                }
                double totalHours = calculateWeeklyTheoryHours(
                  startDateStr: startDate.toString(),
                  endDateStr: endDate.toString(),
                  holidaysList: holidayDates,
                  startTimeStr: starttime.toString(),
                  endTimeStr: endtime.toString(),
                  classDay: DateTime.sunday,
                );

                return Row(
                  children: [
                    _summaryCard(
                      title: "TOTAL HOURS",
                      value: "${totalHours}h",
                      subtitle: "Scheduled theory time",
                      icon: Icons.access_time,
                      context: context,
                    ),
                    const SizedBox(width: 14),
                    _summaryCard(
                      title: "COMPLETED",
                      value: "12",
                      subtitle: "+2 new certificates",
                      icon: Icons.check_circle_outline,
                      context: context,
                    ),
                  ],
                );
              },
            ),

            /// RECENT ACTIVITY
            // const SizedBox(height: 32),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Text(
            //       "Recent Activity",
            //       style: TextStyle(
            //         fontSize: 20,
            //         fontWeight: FontWeight.bold,
            //         color: Theme.of(context).colorScheme.onTertiary,
            //       ),
            //     ),
            //   ],
            // ),

            // const SizedBox(height: 18),
            // _activityTile(
            //   title: "Strategic Management",
            //   subtitle: "Class Note • 15 mins ago",
            //   // resume: true,
            //   context: context,
            // ),
            // SizedBox(height: 5),
            // _activityTile(
            //   title: "Advanced Data Analytics",
            //   subtitle: "Study Material • Yesterday",
            //   context: context,
            // ),
            // SizedBox(height: 5),
            // _activityTile(
            //   title: "Business Ethics 101",
            //   subtitle: "Class Note • 2 days ago",
            //   context: context,
            // ),

            /// RECOMMENDED
            const SizedBox(height: 32),
            Text(
              "Recommended for You",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: colorScheme.onTertiary,
              ),
            ),

            const SizedBox(height: 16),
            SizedBox(
              height: 210,
              child: FutureBuilder(
                future: _futureCourseData,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Something went wrong"));
                  } else if (!snapshot.hasData) {
                    return Center(
                      child: SizedBox(height: 50, child: Text("No data found")),
                    );
                  }
                  final data = snapshot.data!;
                  //current_course = data.currentCourse;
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
                            transition: Transition.rightToLeft,
                          );
                        },
                        child: courseCard(
                          data['course_code'],
                          "Course ${data['total_lessons']}",
                        ),
                      );
                      // return Container(
                      //   height: 100,
                      //   width: 100,
                      //   color: Colors.amber,
                      // );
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
                color: colorScheme.onTertiary,
              ),
            ),

            const SizedBox(height: 16),

            FutureBuilder(
              future: LmsController().currentMonthholidayList(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      "Something went wrong",
                      style: TextStyle(color: Colors.red),
                    ),
                  );
                }
                if (!snapshot.hasData || snapshot.data == null) {
                  return const Center(
                    child: SizedBox(
                      height: 100,
                      child: Text(
                        "No Holidays",
                        style: TextStyle(color: Colors.grey),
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

  Widget courseCard(String title, String subtitle) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 110,
            decoration: const BoxDecoration(
              color: Colors.black,
              image: DecorationImage(
                image: NetworkImage(
                  'https://img.freepik.com/free-photo/learning-education-ideas-insight-intelligence-study-concept_53876-120116.jpg?semt=ais_hybrid&w=740&q=80',
                ),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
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

  /// SUMMARY CARD
  Widget _summaryCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required BuildContext context,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF0A1D3A),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 12,
                letterSpacing: 0.6,
                color: Colors.white,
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
                    color: const Color(0xFFD6FF4B),
                  ),
                ),
                Icon(icon, color: const Color(0xFFD6FF4B)),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: GoogleFonts.inter(fontSize: 12, color: colorScheme.scrim),
            ),
          ],
        ),
      ),
    );
  }

  /// ACTIVITY TILE
  Widget _activityTile({
    required String title,
    required String subtitle,
    required BuildContext context,
    bool resume = false,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(bottom: 3),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              // backgroundColor: const Color(0xFFEFF3FF),
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Icon(Icons.description, color: Colors.blue),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 210,
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 15,

                        fontWeight: FontWeight.w600,
                        color: colorScheme.onTertiary,
                      ),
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
            // if (resume)
            //   Container(
            //     padding: const EdgeInsets.symmetric(
            //       horizontal: 14,
            //       vertical: 8,
            //     ),
            //     decoration: BoxDecoration(
            //       color: const Color(0xFFD6FF4B),
            //       borderRadius: BorderRadius.circular(20),
            //     ),
            //     child: Text(
            //       "RESUME →",
            //       style: GoogleFonts.inter(
            //         fontSize: 12,
            //         fontWeight: FontWeight.w600,
            //         color: Colors.black,
            //       ),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }

  /// COURSE CARD
  Widget _courseCard({
    required String title,
    required String category,
    required String rating,
    required String lessons,
    required BuildContext context,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1521737604893-d14cc237f11d',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "⭐ $rating",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                    Text(
                      lessons,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// EVENT TILE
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
              // color: const Color(0xFFF1F5FF),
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
