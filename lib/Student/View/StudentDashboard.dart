import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Course/View/CourseDashboard.dart';
import 'package:edutech/Student/Controller/AttendanceController.dart';
import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/Controller/splashScreenController.dart';
import 'package:edutech/Student/Controller/studentResultController.dart';
import 'package:edutech/Student/View/AttendanceView.dart';
import 'package:edutech/Student/View/PaymentDetails.dart';
import 'package:edutech/Student/View/StudentProfile.dart';
import 'package:edutech/Student/View/StudentResultView.dart';
import 'package:edutech/Student/View/TwoFactorPage.dart';
import 'package:edutech/Student/View/certificateScreen.dart';
import 'package:edutech/Student/View/examportal.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/core/studentResultdata.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final getx = Get.find<GetController>();
  bool isLoading = true;
  dynamic attendanceData;

  @override
  void initState() {
    Studentresultcontroller.getStudentResult();
    super.initState();
    // Fetch Exam Data
    log(Studentresultdata.studentResult.toString());
    if (UserData.user != null) {
      ExamController.getExamData(UserData.user!.id, UserData.token);
      loadAttendance();
    }

    // 2FA Check Logic
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (await _canShow2FADialog() &&
          isExpired(getx.two_factor_expires_at.value)) {
        if (mounted) _showEnable2FADialog(context);
      }
    });
  }

  Future<void> loadAttendance() async {
    try {
      attendanceData = await AttendanceController.fetchStudentAttendance(
        UserData.user!.id.toInt(),
        UserData.token.toString(),
      );
      // log("att:${attendanceData}");
    } catch (e) {
      debugPrint('Attendance error: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _handleRefresh() async {
    try {
      await SplashScreenController.dashBoardApiFunction(
        UserData.token.toString(),
      );

      await ExamController.getExamData(UserData.user!.id, UserData.token);

      await Studentresultcontroller.getStudentResult();
      await loadAttendance();

      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      debugPrint("Refresh Error: $e");
    }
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
                    Get.to(() => Twofactorpage());
                  },
                  child: const Text(
                    "View Details",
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
              borderRadius: BorderRadius.circular(20),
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
              SizedBox(width: 10),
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
    // --- Loading State Refresh Indicator ---
    if (isLoading) {
      return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: RefreshIndicator(
          onRefresh: _handleRefresh,
          color: const Color(0xFF1E3A8A), // Spinner Color (Dark Blue)
          backgroundColor: Colors.white, // Background Color
          child: _buildPageShimmer(context),
        ),
      );
    }

    final theme = Theme.of(context).colorScheme;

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
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(300),
                  border: Border.all(color: Color(0xFF1E3A8A), width: 0.5),
                ),
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor: Color(0xFF1E3A8A),
                  backgroundImage: AssetImage(
                    "Assets/images/app_icon_foreground.png",
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "CCLMS EduTech",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: theme.onTertiary,
                    ),
                  ),
                  Text(
                    "${UserData.user!.branchName} (${UserData.user!.branchCode})",
                    style: TextStyle(fontSize: 14, color: theme.onTertiary),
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

        // --- Body (Loaded State) ---
        body: RefreshIndicator(
          onRefresh: _handleRefresh,

          color: const Color(0xFF1E3A8A),
          backgroundColor: Colors.white,

          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              if (UserData.user != null)
                Row(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(300),
                            boxShadow: Appcolor.boxShadow,
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: const Color(0xFF1E3A8A),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: ClipOval(
                                child: UserData.user!.image == "no image"
                                    ? Image.asset(
                                        "Assets/images/defaultProfileImg.png",

                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: double.infinity,
                                      )
                                    : CachedNetworkImage(
                                        imageUrl:
                                            "$studentimageurl${UserData.user!.image}",

                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: double.infinity,
                                        placeholder: (context, url) => Center(
                                          child: SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 4,
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onTertiary,
                                            ),
                                          ),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            Image.asset(
                                              "Assets/images/defaultProfileImg.png",

                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              height: double.infinity,
                                            ),
                                      ),
                              ),
                            ),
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
                      AttendanceData.userAttendance == null
                          ? "Class about to Start"
                          : "${AttendanceData.userAttendance!.batchAttendancePercentage}%",
                      Colors.green,
                      Icons.calendar_month,
                      false,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child:
                        Studentresultdata.studentResult == null ||
                            Studentresultdata.studentResult!.exams.isEmpty
                        ? _buildStatCard(
                            context,
                            "INTERNAL MARKS",
                            "No Exam taken",
                            Colors.orange,
                            Icons.bar_chart,
                            false,
                          )
                        : _buildStatCard(
                            context,
                            "INTERNAL MARKS",
                            "${Studentresultdata.studentResult!.overall["overall_percentage"]}%",
                            Colors.orange,
                            Icons.bar_chart,
                            false,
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
                  childAspectRatio: MediaQuery.heightOf(context) / 1100,
                ),
                itemCount: actions.length,
                itemBuilder: (context, i) {
                  final item = actions[i];
                  return InkWell(
                    onTap: () => Get.to(item['page']),
                    borderRadius: BorderRadius.circular(15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(300),
                            boxShadow: Appcolor.boxShadow,
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: theme.primaryContainer,
                            child: Icon(
                              item['icon'] as IconData,
                              color: item['color'] as Color,
                              size: 27,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item['label'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.onTertiary,
                            overflow: TextOverflow.ellipsis,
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
                    "Class Schedules",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: theme.onTertiary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Theory Days List
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: UserData.user!.scheduleTime.length,
                itemBuilder: (context, index) {
                  return _buildDeadlineItem(
                    context,
                    UserData.user!.scheduleTime[index],
                  );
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
              FutureBuilder(
                future: ExamController.getExamData(
                  UserData.user!.id,
                  UserData.token,
                ),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return _buildExamShimmer(context);
                  }
                  if (!snapshot.hasData || snapshot == null) {
                    return Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Text(
                          "No Upcoming Exam Found",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    );
                  }
                  final upcomintExams = snapshot.data;
                  if (upcomintExams!.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.all(5),
                      child: Center(
                        child: Text(
                          "No Upcoming Exam Found",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    );
                  }
                  log(upcomintExams.toString());
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: upcomintExams!.length,
                    itemBuilder: (context, index) {
                      final data = upcomintExams[index];
                      DateTime date = DateTime.parse(
                        upcomintExams[index]["start_date"],
                      );
                      return InkWell(
                        onTap: () {
                          Get.to(() => ExamPortalScreen());
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: theme.primaryContainer,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: Appcolor.boxShadow,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "UPCOMING NEXT",
                                    style: TextStyle(color: theme.tertiary),
                                  ),
                                  Text(
                                    "Starts On ${DateFormat('dd-MMM-yyyy').format(date)}",
                                    style: TextStyle(color: theme.tertiary),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                data["subject_name"],
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: theme.onTertiary,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                spacing: 3,
                                children: [
                                  Icon(
                                    Icons.assessment,
                                    size: 16,
                                    color: Colors.blueGrey,
                                  ),
                                  Text(
                                    "Marks: ${data["full_marks"]}",
                                    style: TextStyle(color: Colors.blueGrey),
                                  ),
                                  const SizedBox(width: 15),
                                  Icon(
                                    Icons.timer_sharp,
                                    size: 16,
                                    color: Colors.blueGrey,
                                  ),
                                  Text(
                                    "Time Duration: ${data["time_duration"]}",
                                    style: TextStyle(color: Colors.blueGrey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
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
    bool isresult,
  ) {
    final theme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          isresult
              ? Text(
                  value,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                )
              : AutoSizeText(
                  value,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 15,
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
    int weekday = int.tryParse(data["weekday"].toString()) ?? 7;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.primaryContainer,
        borderRadius: BorderRadius.circular(14),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 85,
            child: Text(
              weekDays[weekday].toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: theme.onTertiary,
                fontSize: 16,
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
                  data["type"].toString().toUpperCase(),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: theme.tertiary,
                  ),
                ),
                Text(
                  "${DateFormat('hh:mm a').format(startingTime)} - ${DateFormat('hh:mm a').format(endingTime)}",
                  style: TextStyle(color: Colors.blueGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageShimmer(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Row(
              children: [
                CircleAvatar(radius: 30, backgroundColor: Colors.white),
                SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(width: 150, height: 20, color: Colors.white),
                    SizedBox(height: 5),
                    Container(width: 100, height: 15, color: Colors.white),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: 8,
              itemBuilder: (_, __) => Column(
                children: [
                  CircleAvatar(radius: 20, backgroundColor: Colors.white),
                  SizedBox(height: 5),
                  Container(width: 40, height: 10, color: Colors.white),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(width: 180, height: 20, color: Colors.white),
            SizedBox(height: 15),
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamShimmer(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: 120,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}

// --- Logic Helpers ---

bool isExpired(String dateTime) {
  if (dateTime.isEmpty || dateTime == "" || dateTime == "null") return true;
  DateTime expiry = DateTime.parse(dateTime.replaceAll(' ', 'T'));
  return DateTime.now().isAfter(expiry);
}
