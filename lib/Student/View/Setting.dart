import 'package:edutech/Student/Controller/settingsScreenController.dart';
import 'package:edutech/Student/View/SecurityPage.dart';
import 'package:edutech/Student/View/StudentLogin.dart';
import 'package:edutech/Student/View/aboutScreen.dart';
import 'package:edutech/Student/View/devlopersScreen.dart';
import 'package:edutech/Student/widget/otpDialog.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  // String appVersion = "";
  @override
  void initState() {
    super.initState();
    SettingsScreenController.getVersion();
  }

  /// ================= store theme status ================
  Future<void> saveThemeStatus(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDark);
  }

  // Future forgetpassword(BuildContext context) async {
  //   try {
  //     final device_id = UserData.user!.device_id;
  //     log(device_id.toString());
  //     final token = UserData.token;
  //     log(token.toString());

  //     final response = await http.post(
  //       Uri.parse(
  //         "http://cclmsit.com/CCLMSEdutech_ERP/public/api/students/logout",
  //       ),
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': 'Bearer $token',
  //         'Accept': 'application/json',
  //       },
  //       body: jsonEncode({'device_id': device_id}),
  //     );
  //     log(response.body.toString());
  //     if (response.statusCode == 200) {
  //       var datared = jsonDecode(response.body);
  //       log(datared.toString());
  //       // performLogout(datared['']);
  //     }
  //   } catch (e) {
  //     log(e.toString());
  //   }
  // }

  final controller = Get.find<GetController>();

  /// ================= logout ================
  void showLogoutDialog(BuildContext parentContext) {
    showDialog(
      context: parentContext,
      barrierDismissible: false,
      builder: (dialogContext) {
        final cs = Theme.of(context).colorScheme.primaryContainer;
        final textcolor = Theme.of(context).colorScheme.onTertiary;
        return AlertDialog(
          backgroundColor: cs,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.red),
              SizedBox(width: 8),
              Text("Confirm Logout", style: TextStyle(color: textcolor)),
            ],
          ),
          content: Text(
            "Are you sure you want to logout?\nYou will be signed out from this session.",
            style: TextStyle(color: textcolor),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text("Cancel", style: TextStyle(color: textcolor)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () async {
                if (getx.logout.value) return;

                getx.logout.value = true;

                try {
                  await SettingsScreenController.Logout();
                } catch (e) {
                  print(e);
                } finally {
                  getx.logout.value = false;
                }
              },

              child: Obx(
                () => getx.logout.value
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text("OK", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> performLogout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    // Show success snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Logged out successfully"),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
    await Future.delayed(const Duration(milliseconds: 200));
    if (!context.mounted) return;

    // Navigator.pushAndRemoveUntil(
    //   context,
    //   MaterialPageRoute(builder: (_) => const Studentlogin()),
    //   (route) => false,
    // );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "Settings",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w600,
            color: colorScheme.onTertiary,
          ),
        ),
        // actions: [
        //   Icon(Icons.search, size: 20, color: colorScheme.onTertiary),
        //   SizedBox(width: 30),
        // ],
        // leading: IconButton(
        //   onPressed: () => Navigator.pop(context),
        //   icon: Icon(Icons.arrow_back_ios_new, color: colorScheme.onTertiary),
        // ),
      ),
      body: Column(
        children: [
          // ================= APP BAR =================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ================= PROFILE CARD =================
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: Appcolor.boxShadow,
                    ),
                    child: Column(
                      children: [
                        /// Avatar
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF22C55E),
                                boxShadow: Appcolor.boxShadow,
                              ),
                              child: CircleAvatar(
                                radius: 52,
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
                                          loadingBuilder:
                                              (
                                                context,
                                                child,
                                                loadingProgress,
                                              ) {
                                                if (loadingProgress == null) {
                                                  return child;
                                                }

                                                return Center(
                                                  child: SizedBox(
                                                    height: 25,
                                                    width: 25,
                                                    child:
                                                        CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                          color:
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .onTertiary,
                                                        ),
                                                  ),
                                                );
                                              },
                                          "$studentimageurl${UserData.user!.image}",
                                        ),
                                ),
                              ),
                            ),
                            Container(
                              height: 22,
                              width: 22,
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: const BoxDecoration(
                                color: Color(0xFF22C55E),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),
                        Text(
                          UserData.user!.stdName,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onTertiary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "ID : ${UserData.user!.stdId}",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).colorScheme.scrim,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          UserData.user!.emailId == ""
                              ? "No Email"
                              : UserData.user!.emailId,
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFF22C55E),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            "ACCOUNT STATUS: ACTIVE",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ================= ACCOUNT & SECURITY =================
                  const SectionTitle(title: "ACCOUNT & SECURITY"),

                  InkWell(
                    onTap: () {
                      Get.to(() => Securitypage());
                    },
                    child: SettingsTile(
                      icon: Icons.lock_outline,
                      title: "Security & Password",
                      subtitle: "Update account security",
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  ),

                  // SettingsSwitchTile(
                  //   icon: Icons.security,
                  //   title: "Two-Factor Auth",
                  //   subtitle: "Protected session access",
                  //   value: true,
                  //   onchange: (_) {},
                  // ),

                  // ================= PREFERENCES =================
                  // const SectionTitle(title: "PREFERENCES"),

                  // Obx(
                  //   () => SettingsSwitchTile(
                  //     icon: Icons.notifications_none,
                  //     title: "Academic Alerts",
                  //     subtitle: "Grades, deadlines & updates",
                  //     value: getx.acadamicAlert.value,
                  //     onchange: (value) {
                  //       getx.acadamicAlert.value = value;
                  //     },
                  //   ),
                  // ),

                  // SettingsTile(
                  //   icon: Icons.language,
                  //   title: "Language & Region",
                  //   subtitle: "English (US), GMT+8",
                  //   trailing: const Icon(Icons.chevron_right),
                  // ),

                  // ================= SUPPORT =================
                  const SectionTitle(title: "SUPPORT & INFORMATION"),
                  Obx(
                    () => SettingsSwitchTile(
                      icon: Icons.dark_mode,
                      title: "Dark Mode",
                      subtitle: "Change app theme to dark",
                      value: controller.isdarkMode.value,
                      onchange: (value) async {
                        controller.isdarkMode.value = value;

                        Get.changeThemeMode(
                          value ? ThemeMode.dark : ThemeMode.light,
                        );

                        await saveThemeStatus(value);
                      },
                    ),
                  ),

                  InkWell(
                    onTap: () {
                      Get.to(() => DevelopersTeamScreen());
                    },
                    child: SettingsTile(
                      icon: Icons.group,
                      title: "Team",
                      subtitle: "CCLMS IT Team",
                    ),
                  ),

                  const SizedBox(height: 2),
                  InkWell(
                    onTap: () {
                      Get.to(() => AboutAppScreen());
                    },
                    child: SettingsTile(
                      icon: Icons.help_outline,
                      title: "About US",
                      subtitle: "App information",
                      trailing: Icon(
                        Icons.open_in_new,
                        size: 18,
                        color: colorScheme.onTertiary,
                      ),
                    ),
                  ),
                  Obx(
                    () => SettingsTile(
                      icon: Icons.info_outline,
                      title: "Platform Version",
                      subtitle: "V${controller.appVersion.value.toString()}",
                    ),
                  ),

                  InkWell(
                    onTap: () async {
                      showLogoutDialog(context);
                      // await forgetpassword(context);
                    },

                    child: Container(
                      width: double.infinity,
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: const Color.fromARGB(33, 198, 40, 40),
                        border: Border.all(
                          color: Colors.red.shade800,
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.logout,
                              size: 18,
                              color: Colors.red.shade800,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Log Out of Session",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.red.shade800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Center(
                    child: Text(
                      "CCLMS EDUTECH ACADEMIC PORTAL",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade400,
                        letterSpacing: 1,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= REUSABLE WIDGETS =================

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          letterSpacing: 1,
          fontWeight: FontWeight.w700,
          color: Theme.of(context).colorScheme.onTertiary,
        ),
      ),
    );
  }
}

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final circulercolor = Theme.of(context).colorScheme.surfaceDim;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(14),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: circulercolor,
            child: Icon(
              icon,
              size: 18,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onTertiary,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class SettingsSwitchTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onchange;

  const SettingsSwitchTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onchange,
  });

  @override
  State<SettingsSwitchTile> createState() => _SettingsSwitchTileState();
}

class _SettingsSwitchTileState extends State<SettingsSwitchTile> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final circulercolor = Theme.of(context).colorScheme.surfaceDim;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(14),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: circulercolor,
            child: Icon(
              widget.icon,
              size: 18,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    color: colorScheme.onTertiary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  widget.subtitle,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
          Switch(
            value: widget.value,
            onChanged: widget.onchange,
            thumbColor: MaterialStateProperty.resolveWith<Color>((states) {
              if (states.contains(MaterialState.disabled)) {
                return Colors.grey.shade400;
              }
              return widget.value ? Colors.green : Colors.white;
            }),
            trackColor: MaterialStateProperty.resolveWith<Color>((states) {
              if (states.contains(MaterialState.selected)) {
                return Colors.green.shade200;
              }
              return Colors.grey.shade300;
            }),
          ),
        ],
      ),
    );
  }
}
