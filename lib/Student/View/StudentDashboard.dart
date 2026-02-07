import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Course/View/CourseDashboard.dart';
import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/View/AttendanceView.dart';
import 'package:edutech/Student/View/PaymentDetails.dart';
import 'package:edutech/Student/View/Setting.dart';
import 'package:edutech/Student/View/StudentProfile.dart';
import 'package:edutech/Student/View/StudentResultView.dart';
import 'package:edutech/Student/View/certificateScreen.dart';
import 'package:edutech/Student/View/examportal.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final getx = Get.find<GetController>();

  @override
  void initState() {
    super.initState();
    // Fetch Exam Data
    if (UserData.user != null) {
      ExamController.getExamData(UserData.user!.id, UserData.token);
    }

    // 2FA Check Logic
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (await _canShow2FADialog() &&
          isExpired(getx.two_factor_expires_at.value)) {
        _showEnable2FADialog(context);
      }
    });
  }

  // --- 2FA Logic ---
  Future<bool> _canShow2FADialog() async {
    final prefs = await SharedPreferences.getInstance();
    if (UserData.user?.two_factor_key != null &&
        UserData.user!.two_factor_key.isNotEmpty) {
      return false;
    }
    return !(prefs.getBool('2fa_dialog_dismissed') ?? false);
  }

  Future<void> _dismiss2FADialog() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('2fa_dialog_dismissed', true);
  }

  void _showEnable2FADialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.verified_user, size: 50, color: Colors.green),
                const SizedBox(height: 20),
                Text(
                  "Enhance Your Security",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Enable 2FA for better protection.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: getx.isdarkMode.value
                        ? const Color.fromARGB(255, 64, 171, 21)
                        : const Color(0xFF5CFF1A),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () async {
                    await _dismiss2FADialog();
                    Get.back();
                  },
                  child: const Text(
                    "Enable Now",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    await _dismiss2FADialog();
                    Get.back();
                  },
                  child: Text(
                    "Remind Me Later",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<bool> _onWillPop(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20), // গোল কর্নার
            ),
            elevation: 10,
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            title: Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.orange,
                  size: 28,
                ),
                SizedBox(width: 10),
                Text(
                  "Exit App?",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
            content: Text(
              "Are you sure you want to exit the application?",
              style: TextStyle(
                color: Theme.of(context).colorScheme.onTertiary,
                fontSize: 16,
              ),
            ),
            actionsPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                style: TextButton.styleFrom(foregroundColor: Colors.grey[700]),
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ),
              SizedBox(width: 60),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: const Text("Yes, Exit", style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    final theoryData = filterTheory(UserData.user!.scheduleTime);
    final labData = filterLab(UserData.user!.scheduleTime);

    // Quick Action Items Data
    final actions = [
      {
        "icon": Icons.account_balance_wallet,
        "label": "Fees",
        "color": const Color(0xFF61A5FD),
        "page": () => Paymentdetails(token: UserData.token!),
      },
      {
        "icon": Icons.menu_book,
        "label": "Courses",
        "color": const Color(0xFF818CF5),
        "page": () => const CourseDashboard(),
      },
      {
        "icon": Icons.assignment_turned_in,
        "label": "Results",
        "color": const Color(0xFF4BE188),
        "page": () => const Studentresultview(),
      },
      {
        "icon": Icons.description,
        "label": "Exam",
        "color": const Color(0xFFFB923D),
        "page": () => const ExamPortalScreen(),
      },
      {
        "icon": Icons.group,
        "label": "Batch",
        "color": const Color(0xFFC585FE),
        "page": () => AllBatchesPage(token: UserData.token!),
      },
      {
        "icon": Icons.calendar_month_outlined,
        "label": "Attendance",
        "color": const Color(0xFFF670B4),
        "page": () => const Attendanceview(),
      },
      {
        "icon": Icons.verified,
        "label": "Certificate",
        "color": const Color(0xFFFB923D),
        "page": () => const CertificateScreen(),
      },
    ];

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        bool exit = await _onWillPop(context);
        if (exit) {
          // Get.back();
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: theme.surface,
        // --- Top App Bar ---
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
              IconButton(
                onPressed: () => Get.to(() => const Studentprofile()),
                icon: Icon(Icons.person_outline, color: theme.onTertiary),
              ),
              IconButton(
                onPressed: () => Get.to(() => const Studentprofile()),
                icon: Icon(Icons.notifications_none, color: theme.onTertiary),
              ),
            ],
          ),
        ),

        // --- Body ---
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Profile Card
              if (UserData.user != null)
                Row(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: const Color(0xFF8CF400),
                          child: CircleAvatar(
                            radius: 27,
                            backgroundImage: UserData.user!.image == "no image"
                                ? const AssetImage(
                                    "Assets/images/defaultProfileImg.png",
                                  )
                                : NetworkImage(
                                        "$studentimageurl${UserData.user!.image}",
                                      )
                                      as ImageProvider,
                          ),
                        ),
                        const CircleAvatar(
                          radius: 8,
                          backgroundColor: Color(0xFF22C55E),
                          child: Icon(
                            Icons.check,
                            size: 10,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          UserData.user!.stdName,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: theme.onTertiary,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E3A8A),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            "${UserData.user!.batchName}  |  ${UserData.user!.stdId}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

              const SizedBox(height: 20),

              // 2. Stats Row (Attendance & Marks)
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      "ATTENDANCE",
                      "${getTotalAttendancePercentageInt()}%",
                      Colors.green,
                      Icons.calendar_month,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      "INTERNAL MARKS",
                      "88%",
                      Colors.orange,
                      Icons.bar_chart,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              // 3. Quick Actions Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio:
                      MediaQuery.heightOf(context) / 1000, //edited
                ),
                itemCount: actions.length,
                itemBuilder: (context, i) {
                  final item = actions[i];
                  return InkWell(
                    onTap: () => Get.to(item['page']), // GetX Navigation
                    borderRadius: BorderRadius.circular(15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: theme.primaryContainer,
                          child: Icon(
                            item['icon'] as IconData,
                            color: item['color'] as Color,
                            size: 27,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item['label'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.onTertiary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              // 4. Deadlines List
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Deadlines",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: theme.onTertiary,
                    ),
                  ),
                  Text(
                    "View Schedule",
                    style: TextStyle(color: theme.tertiary),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Theory Days List
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: theoryData.length,
                itemBuilder: (context, index) {
                  return _buildDeadlineItem(context, theoryData[index]);
                },
              ),

              const SizedBox(height: 5),
              Text(
                "Upcoming Exams",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: theme.onTertiary,
                ),
              ),
              const SizedBox(height: 15),
              // 5. Upcoming Class
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "UPCOMING NEXT",
                          style: TextStyle(color: theme.tertiary),
                        ),
                        Text(
                          "Starts From 15th Feb",
                          style: TextStyle(color: theme.tertiary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Excel Test",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: theme.onTertiary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: theme.onTertiary,
                        ),
                        Text(" Lab", style: TextStyle(color: theme.onTertiary)),
                        const SizedBox(width: 15),
                        Icon(
                          Icons.person_outline,
                          size: 16,
                          color: theme.onTertiary,
                        ),
                        Text(
                          " Dr. Sarah Miller",
                          style: TextStyle(color: theme.onTertiary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    final theme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeadlineItem(BuildContext context, data) {
    final theme = Theme.of(context).colorScheme;
    DateTime startingTime = DateFormat("HH:mm:ss").parse(data["start_time"]);
    DateTime endingTime = DateFormat("HH:mm:ss").parse(data["end_time"]);

    Map<int, String> weekDays = {
      1: "Monday",
      2: "Tuesday",
      3: "Wednesday",
      4: "Thursday",
      5: "Friday",
      6: "Saturday",
      7: "Sunday",
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.primaryContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          // Day Text
          SizedBox(
            width: 80,
            child: Text(
              weekDays[data["weekday"] as int].toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: theme.onTertiary,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Theory",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: theme.tertiary,
                  ),
                ),
                Text(
                  "${DateFormat('hh:mm a').format(startingTime)} - ${DateFormat('hh:mm a').format(endingTime)}",
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          // Status Tag
          // Container(
          //   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          //   decoration: BoxDecoration(
          //     color: statusColor.withOpacity(0.15),
          //     borderRadius: BorderRadius.circular(8),
          //   ),
          //   child: Text(
          //     statusText,
          //     style: TextStyle(color: statusColor, fontSize: 10),
          //   ),
          // ),
        ],
      ),
    );
  }
}

// --- Logic Helpers ---

bool isMondayAlreadyPassed() {
  DateTime today = DateTime.now();
  DateTime monday = today.subtract(Duration(days: today.weekday - 1));
  return today.isAfter(monday);
}

bool currentWeekIsMondayAttended() {
  DateTime today = DateTime.now();
  if (today.weekday == DateTime.monday) return false;

  String currentMonth = DateFormat('MMMM yyyy').format(today);
  DateTime weekMonday = today.subtract(Duration(days: today.weekday - 1));

  Map<String, dynamic>? monthData;
  try {
    monthData = AttendanceData.userAttendance!.data.firstWhere(
      (m) => m['month'] == currentMonth,
    );
  } catch (e) {
    monthData = null;
  }

  if (monthData == null || monthData['dates'] == null) return false;

  return monthData['dates'].any((d) {
    DateTime dt = DateTime.parse(d['date']);
    return dt.year == weekMonday.year &&
        dt.month == weekMonday.month &&
        dt.day == weekMonday.day &&
        d['status'] == "Present";
  });
}

int getTotalAttendancePercentageInt() {
  final attendance = AttendanceData.userAttendance;
  if (attendance == null || attendance.data.isEmpty) return 0;

  int totalPresent = 0;
  int totalClasses = 0;

  for (var month in attendance.data) {
    totalPresent += (month['total_present'] as num?)?.toInt() ?? 0;
    totalClasses += (month['total_classes'] as num?)?.toInt() ?? 0;
  }

  if (totalClasses == 0) return 0;
  return ((totalPresent * 100) / totalClasses).round();
}

bool isExpired(String dateTime) {
  if (dateTime.isEmpty) return true;
  DateTime expiry = DateTime.parse(dateTime.replaceAll(' ', 'T'));
  return DateTime.now().isAfter(expiry);
}

List<Map<String, dynamic>> filterTheory(List scheduleTime) {
  return scheduleTime
      .where((item) => item['type'] == 'theory')
      .map<Map<String, dynamic>>((item) => Map<String, dynamic>.from(item))
      .toList();
}

List<Map<String, dynamic>> filterLab(List scheduleTime) {
  return scheduleTime
      .where((item) => item['type'] == 'lab')
      .map<Map<String, dynamic>>((item) => Map<String, dynamic>.from(item))
      .toList();
}
