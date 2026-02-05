import 'dart:developer';

import 'package:edutech/Student/View/ChangePassword.dart';
import 'package:edutech/Student/View/TwoFactorPage.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/biometric_service.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Securitypage extends StatefulWidget {
  const Securitypage({super.key});

  @override
  State<Securitypage> createState() => _SecuritypageState();
}

class _SecuritypageState extends State<Securitypage> {
  final getx = Get.find<GetController>();
  bool biometricEnabled = false;

  final biometricService = BiometricService();
  Future<void> _loadBiometricState() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      biometricEnabled = prefs.getBool('biometricEnabled') ?? false;
    });
  }

  Future<void> _saveBiometricState(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('biometricEnabled', value);
  }

  @override
  void initState() {
    super.initState();
    _loadBiometricState().then((_) {
      if (biometricEnabled) {
        getx.privacyPercentage.value += 25;
        biometricService.authenticate();
      }
    });
  }

  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new, color: colorScheme.onTertiary),
        ),
        centerTitle: true,
        title: Text(
          "Privacy & Security",
          style: TextStyle(
            color: colorScheme.onTertiary,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: colorScheme.primaryContainer,
              child: Icon(Icons.verified_user, color: colorScheme.onTertiary),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SCORE CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: _cardDecoration(context),
              child: Column(
                children: [
                  Obx(
                    () => CircularPercentIndicator(
                      radius: 80,
                      lineWidth: 12,
                      // percent: (getx.privacyPercentage.value * 100)
                      //     .round()
                      //     .toDouble(),
                      percent: getx.privacyPercentage.value / 100,

                      animation: true,
                      circularStrokeCap: CircularStrokeCap.round,
                      backgroundColor: const Color(0xFFE6EAF2),
                      progressColor: const Color(0xFF7CFC00),
                      center: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Obx(
                            () => Text(
                              getx.privacyPercentage.value.toString(),
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onTertiary,
                              ),
                            ),
                          ),
                          Text(
                            "SCORE",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Account Safety: High",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onTertiary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Your credentials are well protected",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            _sectionTitle("SECURITY SETTINGS"),

            _settingsCard([
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Changepassword()),
                  );
                },
                child: _tile(
                  Icons.lock_outline,
                  "Change Password",
                  "Update your login credentials",
                  context: context,
                ),
              ),
              _switchTile(
                Icons.fingerprint,
                "Biometric Unlock",
                "Use FaceID or TouchID",
                context: context,
                biometricEnabled,
                onChanged: (value) async {
                  if (value) {
                    bool available = await biometricService
                        .isBiometricAvailable();

                    if (!available) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Biometric not available on this device",
                          ),
                        ),
                      );
                      return;
                    }

                    bool authenticated = await biometricService.authenticate();

                    if (authenticated) {
                      setState(() => biometricEnabled = true);
                      _saveBiometricState(true);
                      getx.privacyPercentage.value += 25;
                      showCustomSnackbar(
                        title: "Enabled",
                        subtitle: "Biometric disabled Successfully",
                        backgroundColor: Colors.green,
                        icon: Icons.check,
                      );
                    }
                  } else {
                    setState(() => biometricEnabled = false);
                    _saveBiometricState(false);
                    getx.privacyPercentage.value -= 25;
                    showCustomSnackbar(
                      title: "Disabled",
                      subtitle: "Biometric disabled Successfully",
                      backgroundColor: const Color.fromARGB(141, 255, 153, 0),
                      icon: Icons.check,
                    );
                  }
                },
              ),

              Obx(
                () => _switchTile(
                  Icons.notifications_none,
                  "Login Alerts",
                  "Get notified of new sign-ins",
                  getx.loginAlertSwitch.value,
                  context: context,
                  onChanged: (value) {
                    getx.loginAlertSwitch.value = value;
                    if (value) {
                      getx.privacyPercentage.value += 25;
                    } else {
                      getx.privacyPercentage.value -= 25;
                    }
                  },
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Twofactorpage()),
                  );
                },
                child: _tile(
                  Icons.security,
                  "Two-Factor Auth",
                  "Enabled (Authenticator)",
                  trailingGreen: true,
                  context: context,
                ),
              ),
            ]),

            const SizedBox(height: 24),
            _sectionTitle("PRIVACY CONTROLS"),

            _settingsCard([
              Obx(
                () => _switchTile(
                  Icons.shield,
                  "Privacy Shield",
                  "Anonymize usage statistics",

                  getx.previcyShild.value,
                  context: context,
                  onChanged: (value) {
                    getx.previcyShild.value = value;
                    if (value) {
                      getx.privacyPercentage.value += 25;
                    } else {
                      getx.privacyPercentage.value -= 25;
                    }
                  },
                ),
              ),
              _tile(
                Icons.remove_red_eye_outlined,
                "Profile Visibility",
                "Visible to instructors only",
                context: context,
              ),
            ]),

            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionTitle("ACTIVE SESSIONS"),
                Text(
                  "End All",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            _sessionTile("iPhone 15 Pro", "London, UK • Active Now", context),
            _sessionTile(
              "MacBook Pro M3",
              "Manchester, UK • 2 hours ago",
              context,
            ),

            const SizedBox(height: 32),
            const Center(
              child: Text(
                "Last security audit: Oct 24, 2023",
                style: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                "CCLMS EDUTECH",
                style: TextStyle(
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ---------- WIDGETS ----------

  BoxDecoration _cardDecoration(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return BoxDecoration(
      color: colorScheme.primaryContainer,
      // color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          letterSpacing: 1.2,
          color: Theme.of(context).colorScheme.onTertiary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _settingsCard(List<Widget> children) {
    return Container(
      decoration: _cardDecoration(context),
      child: Column(children: children),
    );
  }

  Widget _tile(
    IconData icon,
    String title,
    String subtitle, {
    bool trailingGreen = false,
    required BuildContext context,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final circulercolor = Theme.of(context).colorScheme.surfaceDim;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: circulercolor,
        child: Icon(icon, color: Theme.of(context).colorScheme.onTertiary),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: colorScheme.onTertiary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Theme.of(context).colorScheme.scrim),
      ),
      trailing: trailingGreen
          ? Obx(
              () => isExpired(getx.two_factor_expires_at.value)
                  ? Text("Enabled", style: TextStyle(color: Colors.green))
                  : Text(
                      "Authentication is ON",
                      style: TextStyle(color: Colors.green),
                    ),
            )
          : const Icon(Icons.chevron_right),
    );
  }

  Widget _switchTile(
    IconData icon,
    String title,
    String subtitle,
    bool value, {
    Function(bool)? onChanged,
    required BuildContext context,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final circulercolor = Theme.of(context).colorScheme.surfaceDim;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: circulercolor,
        child: Icon(icon, color: Theme.of(context).colorScheme.onTertiary),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: colorScheme.onTertiary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Theme.of(context).colorScheme.scrim),
      ),
      trailing: Switch(
        value: value,
        activeColor: Colors.white,
        activeTrackColor: const Color(0xFF7CFC00),
        onChanged: onChanged ?? (v) {},
      ),
    );
  }

  Widget _sessionTile(String device, String location, BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                device,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
              const SizedBox(height: 4),
              Text(location, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: colorScheme.tertiary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {},
            child: const Text("End"),
          ),
        ],
      ),
    );
  }
}

bool isExpired(String dateTime) {
  if (dateTime == "") {
    return false;
  }
  DateTime expiry = DateTime.parse(dateTime.replaceAll(' ', 'T'));
  DateTime now = DateTime.now();
  return now.isAfter(expiry);
}
