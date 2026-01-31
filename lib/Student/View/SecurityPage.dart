import 'package:edutech/Student/View/ChangePassword.dart';
import 'package:edutech/Student/View/TwoFactorPage.dart';
import 'package:edutech/biometric_service.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Securitypage extends StatefulWidget {
  const Securitypage({super.key});

  @override
  State<Securitypage> createState() => _SecuritypageState();
}

class _SecuritypageState extends State<Securitypage> {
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
        biometricService.authenticate();
      }
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 248, 244),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 241, 248, 244),
        surfaceTintColor: Color.fromARGB(255, 241, 248, 244),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black),
        ),
        centerTitle: true,
        title: const Text(
          "Privacy & Security",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Color(0xFFF0F3F9),
              child: Icon(Icons.verified_user, color: Colors.black),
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
              decoration: _cardDecoration(),
              child: Column(
                children: [
                  CircularPercentIndicator(
                    radius: 80,
                    lineWidth: 12,
                    percent: 0.85,
                    animation: true,
                    circularStrokeCap: CircularStrokeCap.round,
                    backgroundColor: const Color(0xFFE6EAF2),
                    progressColor: const Color(0xFF7CFC00),
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          "85",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "SCORE",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Account Safety: High",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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
                ),
              ),
              _switchTile(
                Icons.fingerprint,
                "Biometric Unlock",
                "Use FaceID or TouchID",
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

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Biometric enabled")),
                      );
                    }
                  } else {
                    setState(() => biometricEnabled = false);
                    _saveBiometricState(false);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Biometric disabled")),
                    );
                  }
                },
              ),

              _switchTile(
                Icons.notifications_none,
                "Login Alerts",
                "Get notified of new sign-ins",
                true,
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
                ),
              ),
            ]),

            const SizedBox(height: 24),
            _sectionTitle("PRIVACY CONTROLS"),

            _settingsCard([
              _switchTile(
                Icons.shield,
                "Privacy Shield",
                "Anonymize usage statistics",
                false,
              ),
              _tile(
                Icons.remove_red_eye_outlined,
                "Profile Visibility",
                "Visible to instructors only",
              ),
            ]),

            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionTitle("ACTIVE SESSIONS"),
                const Text(
                  "End All",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            _sessionTile("iPhone 15 Pro", "London, UK • Active Now"),
            _sessionTile("MacBook Pro M3", "Manchester, UK • 2 hours ago"),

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

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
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
        style: const TextStyle(
          fontSize: 12,
          letterSpacing: 1.2,
          color: Colors.grey,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _settingsCard(List<Widget> children) {
    return Container(
      decoration: _cardDecoration(),
      child: Column(children: children),
    );
  }

  Widget _tile(
    IconData icon,
    String title,
    String subtitle, {
    bool trailingGreen = false,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFF0F3F9),
        child: Icon(icon, color: Colors.black),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: trailingGreen
          ? const Text("Enabled", style: TextStyle(color: Colors.green))
          : const Icon(Icons.chevron_right),
    );
  }

  Widget _switchTile(
    IconData icon,
    String title,
    String subtitle,
    bool value, {
    Function(bool)? onChanged,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFF0F3F9),
        child: Icon(icon, color: Colors.black),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        activeColor: Colors.white,
        activeTrackColor: const Color(0xFF7CFC00),
        onChanged: onChanged ?? (v) {},
      ),
    );
  }

  Widget _sessionTile(String device, String location) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(device, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(location, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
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
