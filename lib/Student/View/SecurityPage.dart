// ignore: file_names
import 'dart:convert';
import 'dart:developer';
import 'package:edutech/Student/View/ChangePassword.dart';
import 'package:edutech/Student/View/TwoFactorPage.dart';
import 'package:edutech/Student/widget/otpDialog.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/biometric_service.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Securitypage extends StatefulWidget {
  const Securitypage({super.key});

  @override
  State<Securitypage> createState() => _SecuritypageState();
}

<<<<<<< Updated upstream
=======
List devicen = [];


>>>>>>> Stashed changes
class _SecuritypageState extends State<Securitypage> {
  var devicecount;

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

  final deviceurl =
      'http://cclmsit.com/CCLMSEdutech_ERP/public/api/students/devices/login-info';

      
// ======================== device checking ==========================
  Future<void> devicecheck() async {
    var token = UserData.token;
    var id = UserData.user;
    var Stu_id = id!.id;
    log(id.toString());
    try {
      final response = await http.post(
        Uri.parse(deviceurl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'student_id': Stu_id}),
      );

      if (response.statusCode == 200) {
        var devicename = jsonDecode(response.body);
        var ligindevise = devicename['login_devices'];
        setState(() {
          devicecount = ligindevise['count'];
          getx.devicen.value = ligindevise['devices'];
        });
      } else {
        log(response.body.toString());
      }
    } catch (e) {
      log("Error connecting to server: ${e.toString()}");
    }
  }
  
  //===============find address from longtude & latitude=====================
  Future<String> getAddressFromLatLongRaw(double lat, double long) async {
    if (lat == 0.0 && long == 0.0) {
      return "Location unavailable";
    }
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, long);
      if (placemarks.isNotEmpty) {
        Placemark p = placemarks.first;
        String city = p.locality ?? p.subAdministrativeArea ?? "";
        String country = p.country ?? "";

        if (city.isNotEmpty && country.isNotEmpty) {
          return "$city, $country";
        } else {
          return city + country;
        }
      }
      return "Address not found";
    } catch (e) {
      return "Location Error";
    }
  }

  String data = '';
  Future forgetpassword() async {
    try {
      final Stu_Id = UserData.user!.stdId;
      log(Stu_Id.toString());

      final response = await http.post(
        Uri.parse("${studenturl}forgot-password"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'student_code': Stu_Id}),
      );
      if (response.statusCode == 200) {
        var datared = jsonDecode(response.body);
        getx.isloding.value = false;
        setState(() {
          data = datared['otp'].toString();
          // Status = datared['status'].toString();
        });

        log(datared.toString());
      }
    } catch (e) {
      log(e.toString());
    }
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
    devicelogin();
  }

  void devicelogin() async {
    await devicecheck();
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
                      // ignore: use_build_context_synchronously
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
<<<<<<< Updated upstream

            getx.devicen.isEmpty
=======
            devicen.isEmpty
>>>>>>> Stashed changes
                ? Center(
                    child: SizedBox(
                      height: 100,
                      child: Text(
                        "No device login",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                  )
                : Obx(
                    () => ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: getx.devicen.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        double longitude =
                            (getx.devicen[index]['longitude'] as num?)
                                ?.toDouble() ??
                            0.0;

<<<<<<< Updated upstream
                        double latitude =
                            (getx.devicen[index]['latitude'] as num?)
                                ?.toDouble() ??
                            0.0;
                        return _sessionTile(
                          "${getx.devicen[index]['device_name']}",
                          "${getx.devicen[index]['device_type']}",
                          "${getx.devicen[index]['last_seen_at']}",
                          longitude,
                          latitude,
                          "${getx.devicen[index]['status']}",
                          index,
                          context,
                        );
                      },
                    ),
=======
                      double latitude =
                          (devicen[index]['latitude'] as num?)?.toDouble() ??
                          0.0;
                      List<String> parts = devicen[index]['last_seen_at'].split(
                        " ",
                      );
                      String time = parts[1];
                      return _sessionTile(
                        "${devicen[index]['device_name']}",
                        "${devicen[index]['device_type']}",
                        time,
                        longitude,
                        latitude,
                        "${devicen[index]['status']}",
                        context,
                      );
                    },
>>>>>>> Stashed changes
                  ),

            const SizedBox(height: 10),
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

  Widget _sessionTile(
    String devicename,
    String devicetype,
    String lastseen,
    double long,
    double lat,
    String status,
    int index,
    BuildContext context,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D26),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF252936),
              borderRadius: BorderRadius.circular(15),
            ),
            child: icondata(devicetype),
          ),
          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        devicename == "null" || devicename.isEmpty
                            ? "Unknown Device"
                            : devicename,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),

                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: status == 'active'
                            ? Color(0xFF6EDC00)
                            : Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),

                    const SizedBox(width: 8),
                  ],
                ),
                SizedBox(
                  width: 150,
                  child: Text(
                    "${devicetype == "null" ? "Device" : devicetype} ${status == 'active' ? "" : "•"} ${status == 'active' ? "" : lastseen}",
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.grey, size: 14),
                    const SizedBox(width: 4),
                    Expanded(
                      child: FutureBuilder<String>(
                        future: getAddressFromLatLongRaw(lat, long),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Text(
                              "Finding location...",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            );
                          }
                          if (snapshot.hasError) {
                            return const Text(
                              "Location Error",
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontSize: 12,
                              ),
                            );
                          }
                          return Text(
                            snapshot.data ?? "Unknown",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                            overflow: TextOverflow.ellipsis,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              log(index.toString());
              await forgetpassword();
              getx.device_id.value = getx.devicen[index]['device_id'];
              getx.index.value = index;
              var result = await otpDialog(context, data, "Securitypage");
              if (result == true) {
                devicecheck();
              }
              await devicecheck();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFADFF2F),
              foregroundColor: Colors.black,
              shape: ContinuousRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              elevation: 0,
            ),
<<<<<<< Updated upstream
            child:
                // !getx.isloding.value
                //     ? Center(
                //         child: SizedBox(
                //           width: 20,
                //           height: 20,
                //           child: CircularProgressIndicator(),
                //         ),
                //       )
                //     :
                Text("End", style: TextStyle(fontWeight: FontWeight.bold)),
=======
            child: const Text(
              "Log Out",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
>>>>>>> Stashed changes
          ),
        ],
      ),
    );
  }

  bool isExpired(String dateTime) {
    if (dateTime == "") {
      return false;
    }
    DateTime expiry = DateTime.parse(dateTime.replaceAll(' ', 'T'));
    DateTime now = DateTime.now();
    return now.isAfter(expiry);
  }

  icondata(String devisetype) {
    if (devisetype == 'android') {
      return Icon(Icons.android_rounded, color: Colors.white70, size: 28);
    } else if (devisetype == 'desktop') {
      return Icon(Icons.desktop_mac_outlined, color: Colors.white70, size: 28);
    } else if (devisetype == 'ios') {
      return Icon(Icons.phone_iphone);
    } else {
      return Icon(Icons.help_outline);
    }
  }
}
