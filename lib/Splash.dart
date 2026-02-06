import 'dart:async';
import 'dart:convert';
import 'package:edutech/Student/Model/Attendance.dart';
import 'package:edutech/Student/Model/User.dart';
import 'package:edutech/Student/View/StudentLogin.dart';
import 'package:edutech/Student/View/Student_main_layout.dart';
import 'package:edutech/core/Attendance_data.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  int _activeIndex = 0;
  Timer? _dotTimer;
  Timer? _navigateTimer;
  final getx = Get.find<GetController>();

  @override
  void initState() {
    super.initState();
    _clear2FADialogFlag();
    _dotTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (!mounted) return;
      setState(() {
        _activeIndex = (_activeIndex + 1) % 3;
      });
    });

    _checkLoginAndNavigate();
  }

  Future<void> _clear2FADialogFlag() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('2fa_dialog_dismissed');
  }

  Future<void> _checkLoginAndNavigate() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    final userJson = prefs.getString("user_info");
    final userAttendenceJson = prefs.getString("attendence_info");
    final two_factor_expires_at = prefs
        .getString("two_factor_expires_at")
        .toString();

    if (token != null && userJson != null) {
      // RESTORE GLOBAL USER
      UserData.token = token;
      UserData.user = UserModel.fromJson(jsonDecode(userJson));
      getx.two_factor_expires_at.value = two_factor_expires_at;
      // RESTOR ATTENDENCE DATA
      if (userAttendenceJson != null) {
        AttendanceData.userAttendance = AttendanceModel.fromJson(
          jsonDecode(userAttendenceJson),
        );
      }

      //GO TO DASHBOARD
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const StudentMainLayout()),
        );
      }
    } else {
      // GO TO LOGIN
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Studentlogin()),
        );
      }
    }
  }

  @override
  void dispose() {
    _dotTimer?.cancel();
    _navigateTimer?.cancel();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // TOP RIGHT CURVE
          Positioned(
            top: -120,
            right: -120,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: getx.isdarkMode.value
                    ? Color.fromRGBO(9, 12, 19, 1)
                    : Color(0xFFDFF0C8),
              ),
            ),
          ),

          // BOTTOM LEFT CURVE
          Positioned(
            bottom: -160,
            left: -160,
            child: Container(
              width: 360,
              height: 360,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: getx.isdarkMode.value
                    ? Color.fromRGBO(9, 12, 19, 1)
                    : Color(0xFFD6E6EA),
              ),
            ),
          ),

          // MAIN CONTENT
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 80),

                // LOGO
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: const DecorationImage(
                          image: AssetImage("Assets/images/cclms_logo.png"),
                          fit: BoxFit.cover,
                        ),
                        border: Border.all(
                          color: const Color(0xFF9ACD32),
                          width: 2,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                // TITLE
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "CCLMS ",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A57A4),
                        ),
                      ),
                      TextSpan(
                        text: "EDUTECH",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF9ACD32),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // SUB TITLE
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    "Under Sarada Devi Educational & Charitable Trust",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "REGISTERED UNDER MINISTRY OF LABOUR &\nEMPLOYMENT, GOVT OF INDIA",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 30),

                // DOT INDICATOR
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _dot(_activeIndex == 0),
                    _dot(_activeIndex == 1),
                    _dot(_activeIndex == 2),
                  ],
                ),

                const SizedBox(height: 35),

                // TAGLINE
                const Text(
                  "Empowering your future...",
                  style: TextStyle(fontSize: 18, color: Color(0xFF6AA8E6)),
                ),

                const SizedBox(height: 40),

                // ICON FEATURES
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _Feature(icon: Icons.verified, label: "CERTIFIED"),
                    _Feature(icon: Icons.school, label: "ACADEMIC"),
                    _Feature(icon: Icons.language, label: "DIGITAL LAB"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? const Color(0xFF0A57A4) : const Color(0xFF9ACD32),
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Feature({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 28, color: Colors.grey),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            letterSpacing: 1,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
