import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Course/View/CourseDashboard.dart';
import 'package:edutech/Course/View/CourseDetailsPage.dart';
import 'package:edutech/Student/View/AttendanceView.dart';
import 'package:edutech/Student/View/PaymentDetails.dart';
import 'package:edutech/Student/View/Setting.dart';
import 'package:edutech/Student/View/StudentLogin.dart';
import 'package:edutech/core/User_data.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentDashboard(),
    );
  }
}

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 248, 244),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 241, 248, 244),
        surfaceTintColor: Color.fromARGB(255, 241, 248, 244),
        title: _topBar(),
      ),
      bottomNavigationBar: _bottomNav(),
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
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundColor: Color(0xFF1E3A8A),
          child: Text("C", style: TextStyle(color: Colors.white, fontSize: 20)),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "CCLMS EduTech",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              "Student Portal",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const Spacer(),

        Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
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
    return Row(
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.lightGreen, width: 3),
          ),
          child: const Icon(Icons.person, size: 40, color: Colors.grey),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              UserData.user!.stdName,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
                    style: TextStyle(color: Colors.white, fontSize: 12),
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
        gradient: const LinearGradient(
          colors: [Color(0xFF1E3A8A), Color(0xFF1E4FFF)],
        ),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("CUMULATIVE GPA", style: TextStyle(color: Colors.white70)),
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
                  Text(" / 4.0", style: TextStyle(color: Colors.white70)),
                ],
              ),
              SizedBox(height: 6),
              Text(
                "+0.12 this sem",
                style: TextStyle(color: Colors.lightGreenAccent),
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
          "92%",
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
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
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
                    color: badgeColor.withOpacity(.15),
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
    final items = [
      Icons.account_balance_wallet,
      Icons.menu_book,
      Icons.assignment_turned_in,
      Icons.description,
      Icons.group,
      Icons.calendar_month_outlined,
    ];

    final labels = [
      "Fees",
      "Courses",
      "Results",
      "Exam Form",
      "Batch",
      "Attendance",
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(labels.length, (i) {
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: InkWell(
              onTap: () {
                if (labels[i] == "Fees") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Paymentdetails()),
                  );
                } else if (labels[i] == "Courses") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CourseDashboard()),
                  );
                } else if (labels[i] == "Batch") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AllBatchesPage()),
                  );
                } else if (labels[i] == "Attendance") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Attendanceview()),
                  );
                }
              },
              borderRadius: BorderRadius.circular(30),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white,
                    child: Icon(items[i], color: Colors.indigo),
                  ),
                  const SizedBox(height: 6),
                  Text(labels[i], style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  //  Deadlines
  Widget _deadlines() {
    return Column(
      children: [
        Row(
          children: const [
            Text(
              "Deadlines",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            Text("View Schedule", style: TextStyle(color: Colors.blue)),
          ],
        ),
        const SizedBox(height: 14),
        _deadlineItem(
          "Tuesday",
          "Theory",
          "Lab Complex · 11:30 AM",
          "Today",
          Colors.green,
        ),
        const SizedBox(height: 10),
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
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Column(
            children: date.split(" ").map((e) {
              return Text(
                e,
                style: const TextStyle(fontWeight: FontWeight.bold),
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
                  style: const TextStyle(fontWeight: FontWeight.w600),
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
              color: color.withOpacity(.15),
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
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF5FF),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Row(
            children: [
              Text("UPCOMING NEXT", style: TextStyle(color: Colors.blue)),
              Spacer(),
              Text(
                "Starts From 15th Feb",
                style: TextStyle(color: Colors.blue),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            "Excel Test",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 16),
              SizedBox(width: 4),
              Text("Lab"),
              SizedBox(width: 14),
              Icon(Icons.person_outline, size: 16),
              SizedBox(width: 4),
              Text("Dr. Sarah Miller"),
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
            _NavItem(Icons.school_outlined, "LMS", false),

            _NavItem(Icons.chat_bubble_outline, "Inbox", false),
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
