import 'dart:developer';

import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Course/View/CourseDashboard.dart';
import 'package:edutech/Student/View/AttendanceView.dart';
import 'package:edutech/Student/View/LMSView.dart';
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
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  Future<bool> canShow2FADialog() async {
    final prefs = await SharedPreferences.getInstance();

    if (isTwoFactorEnabled(UserData.user?.two_factor_key)) {
      return false;
    }

    return !(prefs.getBool('2fa_dialog_dismissed') ?? false);
  }

  Future<void> dismiss2FADialog() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('2fa_dialog_dismissed', true);
  }

  bool isTwoFactorEnabled(String? twoFactorKey) {
    if (twoFactorKey == "" || twoFactorKey == null) {
      return false;
    }
    return true;
  }

  void showEnable2FADialog(BuildContext context) {
    if (isTwoFactorEnabled(UserData.user?.two_factor_key)) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 18),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.2),
                    blurRadius: 30,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.arrow_back_ios_new, size: 18),
                        ),
                        const Spacer(),
                        const Text(
                          "CCLMS EDUTECH",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),

                  const Divider(height: 1),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 26, 24, 28),
                    child: Column(
                      children: [
                        // Shield Icon
                        Container(
                          height: 72,
                          width: 72,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F8F4),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.verified_user,
                              size: 40,
                              color: Colors.lightGreen.shade600,
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        const Text(
                          "Security Verification",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "To further secure your account, a 6-digit\nverification code has been sent to your\nregistered email: al***@cclms.com",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.6,
                            color: Color(0xFF6B7280),
                          ),
                        ),

                        const SizedBox(height: 26),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            6,
                            (index) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 6),
                              height: 12,
                              width: 12,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade400,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 26),

                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0F172A),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 0,
                            ),
                            onPressed: () {
                              // Verify OTP
                            },
                            child: const Text(
                              "Verify Account",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        TextButton(
                          onPressed: () {
                            // Resend OTP
                          },
                          child: const Text(
                            "Resend Code",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "PROTECTED BY CCLMS SECURITY",
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 2,
                            color: Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: Stack(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF0E2246),
                        border: Border.all(
                          color: const Color(0xFF1F4D3B),
                          width: 4,
                        ),
                      ),
                      child: Center(
                        child: Container(
                          width: 46,
                          height: 46,
                          decoration: const BoxDecoration(
                            color: Color(0xFF5CFF1A),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.lock,
                            size: 26,
                            color: Color(0xFF0E2246),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      "Enhance Your\nSecurity",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0E2246),
                        height: 1.3,
                        fontFamily: "Serif",
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      "Protect your CCLMS EDUTECH account. Enabling 2FA adds an extra layer of protection by sending a secure code to your registered email during login.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Color(0xFF5A6B84),
                      ),
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5CFF1A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () async {
                          await dismiss2FADialog();
                          Navigator.pop(context);
                          // Call Enable 2FA API here
                        },

                        child: const Text(
                          "Enable Now",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0E2246),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    TextButton(
                      onPressed: () async {
                        await dismiss2FADialog();
                        Navigator.pop(context);
                      },

                      child: const Text(
                        "Remind Me Later",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0E2246),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 12,
                right: 12,
                child: InkWell(
                  onTap: () async {
                    await dismiss2FADialog();
                    Navigator.pop(context);
                  },

                  child: const Icon(
                    Icons.close,
                    size: 22,
                    color: Color(0xFF0E2246),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
  }

  void auth2FaDialog() async {
    final prefs = await SharedPreferences.getInstance();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (await canShow2FADialog() &&
          isExpired(getx.two_factor_expires_at.value)) {
        showEnable2FADialog(context);
      }
    });
  }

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
            // _gpaCard(),
            // const SizedBox(height: 18),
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
        /// Avatar
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF8CF400),
              ),
              child: CircleAvatar(
                radius: 25,
                backgroundImage: UserData.user!.image == "no image"
                    ? AssetImage("Assets/images/defaultProfileImg.png")
                    : NetworkImage("$studentimageurl${UserData.user!.image}"),
              ),
            ),
            Container(
              height: 15,
              width: 15,
              margin: EdgeInsets.only(bottom: 6),
              decoration: const BoxDecoration(
                color: Color(0xFF22C55E),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, size: 14, color: Colors.white),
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
          "88%",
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
      Icons.verified,
    ];
    final colors = [
      Color(0xFF61A5FD),
      Color(0xFF818CF5),
      Color(0xFF4BE188),
      Color(0xFFFB923D),
      Color(0xFFC585FE),
      Color(0xFFF670B4),
      Color(0xFFFB923D),
    ];
    final labels = [
      "Fees",
      "Courses",
      "Results",
      "Exam",
      "Batch",
      "Attendance",
      "Certificate",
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
                MaterialPageRoute(
                  builder: (_) => Paymentdetails(token: UserData.token!),
                ),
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
            } else if (labels[i] == "Certificate") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CertificateScreen()),
              );
            } else if (labels[i] == "Exam") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ExamPortalScreen()),
              );
            }
          },
          borderRadius: BorderRadius.circular(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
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
              return SizedBox(
                width: 75,
                child: Text(
                  e,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: theme.onTertiary,
                  ),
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

bool isExpired(String dateTime) {
  DateTime expiry = DateTime.parse(dateTime.replaceAll(' ', 'T'));
  DateTime now = DateTime.now();
  return now.isAfter(expiry);
}
