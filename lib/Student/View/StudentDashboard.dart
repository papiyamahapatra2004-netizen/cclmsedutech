import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Course/View/CourseDashboard.dart';
import 'package:edutech/Student/View/AttendanceView.dart';
import 'package:edutech/Student/View/LMSView.dart';
import 'package:edutech/Student/View/PaymentDetails.dart';
import 'package:edutech/Student/View/Setting.dart';
import 'package:edutech/Student/View/StudentProfile.dart';
import 'package:edutech/Student/View/StudentResultView.dart';
import 'package:edutech/Student/View/examportal.dart';
import 'package:edutech/core/User_data.dart';
import 'package:flutter/material.dart';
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

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (await canShow2FADialog()) {
        showEnable2FADialog(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 248, 244),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 241, 248, 244),
        surfaceTintColor: Color.fromARGB(255, 241, 248, 244),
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
            } else if (labels[i] == "Exam") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ExamPortalScreen()),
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
                child: Icon(items[i], color: Colors.indigo),
              ),
              const SizedBox(height: 6),
              Text(
                labels[i],
                style: const TextStyle(fontSize: 12),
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
}
