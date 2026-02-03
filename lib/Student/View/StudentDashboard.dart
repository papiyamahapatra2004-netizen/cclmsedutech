import 'dart:developer';

import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Course/View/CourseDashboard.dart';
import 'package:edutech/Student/View/AttendanceView.dart';
import 'package:edutech/Student/View/LMSView.dart';
import 'package:edutech/Student/View/PaymentDetails.dart';
import 'package:edutech/Student/View/Setting.dart';
import 'package:edutech/Student/View/StudentProfile.dart';
import 'package:edutech/Student/View/StudentResultView.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final getx = Get.find<GetController>();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surface,
      appBar: AppBar(
        backgroundColor: theme.surface,
        surfaceTintColor: theme.surface,
        title: _topBar(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _profileCard(),
            const SizedBox(height: 18),
            _gpaCard(),
            const SizedBox(height: 18),
            _statsRow(),
            const SizedBox(height: 22),
            _quickActions(),
            const SizedBox(height: 22),
            _deadlines(),
            const SizedBox(height: 18),
            _upcomingClass(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  //  Top Bar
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

  //  Profile
  Widget _profileCard() {
    final theme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Color(0xFF8DFF1A), width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
              BoxShadow(
                color: Color(0xFF8DFF1A).withValues(alpha: 0.18),
                blurRadius: 10,
                spreadRadius: 0.5,
              ),
            ],
          ),
          child: Icon(Icons.person, size: 40, color: theme.scrim),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              UserData.user!.stdName,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: theme.onTertiary,
              ),
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E3A8A),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    UserData.user!.batchName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  UserData.user!.stdId,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  //  GPA Card
  Widget _gpaCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: getx.isdarkMode.value
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0E1A1F),
                  Color(0xFF13262C),
                  Color(0xFF18352F),
                ],
              )
            : LinearGradient(colors: [Color(0xFF1E3A8A), Color(0xFF1E4FFF)]),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.7),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
          BoxShadow(
            color: Color(0xFF8DFF1A).withValues(alpha: 0.25),
            blurRadius: 2,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "CUMULATIVE GPA",
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    "3.85",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    " / 4.0",
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6),
              Text(
                "+0.12 this sem",
                style: TextStyle(
                  color: Colors.lightGreenAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            height: 90,
            width: 90,
            child: CircularProgressIndicator(
              value: .85,
              strokeWidth: 8,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation(Colors.lightGreenAccent),
            ),
          ),
        ],
      ),
    );
  }

  // Attendance & Marks
  Widget _statsRow() {
    return Row(
      children: [
        _statCard(
          "ATTENDANCE",
          "${getTotalAttendancePercentageInt()}%",
          "STABLE",
          Colors.green,
          Icons.calendar_month,
        ),
        const SizedBox(width: 14),
        _statCard(
          "INTERNAL MARKS",
          "88 /100",
          "AVG +12%",
          Colors.orange,
          Icons.bar_chart,
        ),
      ],
    );
  }

  Widget _statCard(
    String title,
    String value,
    String badge,
    Color badgeColor,
    IconData icon,
  ) {
    final theme = Theme.of(context).colorScheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: theme.primaryContainer,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: badgeColor),
                const SizedBox(width: 6),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: .15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badge,
                    style: TextStyle(fontSize: 10, color: badgeColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 14),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: badgeColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quickActions() {
    final theme = Theme.of(context).colorScheme;
    final items = [
      Icons.account_balance_wallet,
      Icons.menu_book,
      Icons.assignment_turned_in,
      Icons.description,
      Icons.group,
      Icons.calendar_month_outlined,
    ];
    final colors = [
      Color(0xFF61A5FD),
      Color(0xFF818CF5),
      Color(0xFF4BE188),
      Color(0xFFFB923D),
      Color(0xFFC585FE),
      Color(0xFFF670B4),
    ];
    final labels = [
      "Fees",
      "Courses",
      "Results",
      "Exam",
      "Batch",
      "Attendance",
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemCount: labels.length,
      itemBuilder: (context, i) {
        return InkWell(
          onTap: () {
            if (labels[i] == "Fees") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Paymentdetails()),
              );
            } else if (labels[i] == "Courses") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CourseDashboard()),
              );
            } else if (labels[i] == "Results") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Studentresultview()),
              );
            } else if (labels[i] == "Batch") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AllBatchesPage()),
              );
            } else if (labels[i] == "Attendance") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Attendanceview()),
              );
            }
          },
          borderRadius: BorderRadius.circular(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: Colors.white,
                child: Icon(items[i], color: colors[i]),
              ),
              const SizedBox(height: 6),
              Text(
                labels[i],
                style: TextStyle(fontSize: 12, color: theme.onTertiary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  //  Deadlines
  Widget _deadlines() {
    final theme = Theme.of(context).colorScheme;
    final theoryDays = UserData.user!.theoryWeekday.split(",");
    final theoryStartTime = UserData.user!.theoryStartTime.split(",");
    final theoryEndTime = UserData.user!.theoryEndTime.split(",");
    final practicalDays = UserData.user!.practicalDay.split(",");
    final practicalTime = UserData.user!.practicalTime.split(",");
    return Column(
      children: [
        Row(
          children: [
            Text(
              "Deadlines",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: theme.onTertiary,
              ),
            ),
            Spacer(),
            Text(
              "View Schedule",
              style: TextStyle(
                color: theme.tertiary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // ======= Theroy ===========
        ListView.builder(
          shrinkWrap: true,
          itemCount: theoryDays.length,
          itemBuilder: (context, index) {
            DateTime today = DateTime.now(); // Current date & time
            //  Day name
            String dayName = DateFormat('EEEE').format(today);

            final day = theoryDays[index];
            DateTime startingTime = DateFormat(
              "HH:mm:ss",
            ).parse(theoryStartTime[index]);
            DateTime endingTime = DateFormat(
              "HH:mm:ss",
            ).parse(theoryEndTime[index]);
            // ============== Check if the Student Attend or Not ==============
            return _deadlineItem(
              day.toString(),
              "Theory",
              "Start- ${DateFormat('hh:mm a').format(startingTime)}\t End- ${DateFormat('hh:mm a').format(endingTime)}",
              dayName.toLowerCase() == day.toLowerCase()
                  ? "Today"
                  : isMondayAlreadyPassed()
                  ? currentWeekIsMondayAttended()
                        ? "Attend"
                        : "Not Attend"
                  : "PENDING",

              dayName.toLowerCase() == day.toLowerCase()
                  ? Colors.green
                  : isMondayAlreadyPassed()
                  ? currentWeekIsMondayAttended()
                        ? Colors.blue
                        : Colors.red
                  : Colors.orange,
            );
          },
        ),
        const SizedBox(height: 10),

        // ======= Practical ===========
        // ListView.builder(
        //   shrinkWrap: true,
        //   itemCount: practicalDays.length,
        //   itemBuilder: (context, index) {
        //     DateTime today = DateTime.now(); // Current date & time
        //     //  Day name
        //     String dayName = DateFormat('EEEE').format(today);

        //     final day = theoryDays[index];
        //     DateTime labTime = DateFormat(
        //       "HH:mm:ss",
        //     ).parse(practicalTime[index]);

        //     return _deadlineItem(
        //       day.toString(),
        //       "Lab",
        //       "Lab Complex - ${labTime}",
        //       dayName.toLowerCase() == day.toLowerCase() ? "Today" : "PENDING",
        //       dayName.toLowerCase() == day.toLowerCase()
        //           ? Colors.green
        //           : Colors.orange,
        //     );
        //   },
        // ),
        _deadlineItem(
          "Friday",
          "Lab",
          "Lab Complex · 02:00 PM",
          "PENDING",
          Colors.orange,
        ),
        const SizedBox(height: 10),
        _deadlineItem(
          "Monday",
          "Lab",
          "Lab Complex · 02:00 PM",
          "PENDING",
          Colors.orange,
        ),
      ],
    );
  }

  Widget _deadlineItem(
    String date,
    String title,
    String sub,
    String tag,
    Color color,
  ) {
    final theme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Column(
            children: date.split(" ").map((e) {
              return Text(
                e,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: theme.onTertiary,
                ),
              );
            }).toList(),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: theme.tertiary,
                  ),
                ),
                Text(
                  sub,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: .15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(tag, style: TextStyle(color: color, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  //  Upcoming Class
  Widget _upcomingClass() {
    final theme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.primaryContainer,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "UPCOMING NEXT",
                style: TextStyle(
                  color: theme.tertiary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              Text(
                "Starts From 15th Feb",
                style: TextStyle(
                  color: theme.tertiary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            "Excel Test",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: theme.onTertiary,
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 16),
              SizedBox(width: 4),
              Text(
                "Lab",
                style: TextStyle(
                  color: theme.onTertiary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 14),
              Icon(Icons.person_outline, size: 16),
              SizedBox(width: 4),
              Text(
                "Dr. Sarah Miller",
                style: TextStyle(
                  color: theme.onTertiary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  //  Bottom Nav
  Widget _bottomNav() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NavItem(Icons.home, "Home", true),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Lmsview()),
                );
              },
              child: _NavItem(Icons.school_outlined, "LMS", false),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Studentprofile(),
                  ),
                );
              },
              child: _NavItem(Icons.person_2_sharp, "Profile", false),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Setting()),
                );
              },
              child: _NavItem(Icons.settings, "Setting", false),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _NavItem(this.icon, this.label, this.active);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: active ? Colors.green : Colors.grey),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: active ? Colors.green : Colors.grey,
          ),
        ),
      ],
    );
  }
}

bool isMondayAlreadyPassed() {
  DateTime today = DateTime.now();

  DateTime monday = today.subtract(Duration(days: today.weekday - 1));

  return today.isAfter(monday);
}

bool currentWeekIsMondayAttended() {
  DateTime today = DateTime.now();

  // 👉 যদি আজ Monday হয়, তাহলে check করবে না
  if (today.weekday == DateTime.monday) {
    return false;
  }

  // Current month (e.g. February 2026)
  String currentMonth = DateFormat('MMMM yyyy').format(today);

  // Current week Monday
  DateTime weekMonday = today.subtract(Duration(days: today.weekday - 1));

  // 🔹 Find current month data safely
  Map<String, dynamic>? monthData;

  try {
    monthData = AttendanceData.userAttendance!.data.firstWhere(
      (m) => m['month'] == currentMonth,
    );
  } catch (e) {
    monthData = null;
  }

  if (monthData == null || monthData['dates'] == null) {
    return false;
  }

  // 🔹 Check Monday attendance
  bool isMondayPresent = monthData['dates'].any((d) {
    DateTime dt = DateTime.parse(d['date']);
    return dt.year == weekMonday.year &&
        dt.month == weekMonday.month &&
        dt.day == weekMonday.day &&
        d['status'] == "Present";
  });

  return isMondayPresent;
}

int getTotalAttendancePercentageInt() {
  final attendance = AttendanceData.userAttendance;

  if (attendance == null || attendance.data.isEmpty) {
    log("message");
    return 0;
  }

  int totalPresent = 0;
  int totalClasses = 0;

  for (var month in attendance.data) {
    totalPresent += (month['total_present'] as num?)?.toInt() ?? 0;
    totalClasses += (month['total_classes'] as num?)?.toInt() ?? 0;
  }

  if (totalClasses == 0) return 0;
  log(((totalPresent * 100) / totalClasses).round().toString());
  return ((totalPresent * 100) / totalClasses).round();
}
