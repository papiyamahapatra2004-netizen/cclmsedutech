import 'dart:async';
import 'dart:developer';

import 'package:edutech/Student/Controller/settingsScreenController.dart';
import 'package:edutech/Student/View/ChangePassword.dart';
import 'package:edutech/Student/View/TwoFactorPage.dart';
import 'package:edutech/Student/widget/logoutDeviceDialog.dart';
import 'package:edutech/Student/widget/otpDialog.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/biometric_service.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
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

  @override
  void initState() {
    super.initState();
    getx.loadingFlag.value = false;

    _loadBiometricState().then((_) async {
      if (biometricEnabled) {
        getx.privacyPercentage.value += 50;
        if (await biometricService.authenticate()) {
          showCustomSnackbar(
            title: "Welcome Back",
            subtitle: "Biometric authentication successful",
            backgroundColor: Colors.green,
            icon: Icons.check,
          );
        } else {
          // setState(() => biometricEnabled = false);
          Get.back();
          // _saveBiometricState(false);
          getx.privacyPercentage.value -= 50;
          showCustomSnackbar(
            title: "Authentication Failed",
            subtitle: "Biometric authentication failed, disabled for security",
            backgroundColor: Colors.redAccent,
            icon: Icons.error,
          );
          await Future.delayed(Duration(milliseconds: 700));
          Get.back();
        }
      }
    });
    devicelogin();
    if (isExpired(getx.two_factor_expires_at.value)) {
      if (getx.privacyPercentage.value != 0) {
        getx.privacyPercentage.value -= 50;
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        showCustomSnackbar(
          title: "Two-Factor Expired",
          subtitle:
              "Please re-enable two-factor authentication for enhanced security",
          backgroundColor: Colors.orangeAccent,
          icon: Icons.warning,
        );
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    getx.privacyPercentage.value = 0;
  }

  void devicelogin() async {
    await SettingsScreenController.devicecheck();
  }

  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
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
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(300),
                boxShadow: Appcolor.boxShadow,
              ),
              child: CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                child: Icon(Icons.verified_user, color: colorScheme.onTertiary),
              ),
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
                      percent: getx.privacyPercentage.value < 0
                          ? 0.0
                          : (getx.privacyPercentage.value / 100).toDouble() < 0
                          ? 0.0
                          : (getx.privacyPercentage.value / 100).toDouble(),

                      animation: true,
                      circularStrokeCap: CircularStrokeCap.round,
                      backgroundColor: const Color(0xFFE6EAF2),
                      progressColor: Color(0xFF22C55E),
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
              Divider(
                color: Theme.of(context).colorScheme.primary,
                thickness: 2,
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
                      getx.privacyPercentage.value += 50;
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
                    getx.privacyPercentage.value -= 50;
                    showCustomSnackbar(
                      title: "Disabled",
                      subtitle: "Biometric disabled Successfully",
                      backgroundColor: const Color.fromARGB(141, 255, 153, 0),
                      icon: Icons.check,
                    );
                  }
                },
              ),

              // Obx(
              //   () => _switchTile(
              //     Icons.notifications_none,
              //     "Login Alerts",
              //     "Get notified of new sign-ins",
              //     getx.loginAlertSwitch.value,
              //     context: context,
              //     onChanged: (value) {
              //       getx.loginAlertSwitch.value = value;
              //       if (value) {
              //         getx.privacyPercentage.value += 25;
              //       } else {
              //         getx.privacyPercentage.value -= 25;
              //       }
              //     },
              //   ),
              // ),
              Divider(
                color: Theme.of(context).colorScheme.primary,
                thickness: 2,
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

            // const SizedBox(height: 24),
            // _sectionTitle("PRIVACY CONTROLS"),

            // _settingsCard([
            //   Obx(
            //     () => _switchTile(
            //       Icons.shield,
            //       "Privacy Shield",
            //       "Anonymize usage statistics",

            //       getx.previcyShild.value,
            //       context: context,
            //       onChanged: (value) {
            //         getx.previcyShild.value = value;
            //         if (value) {
            //           getx.privacyPercentage.value += 25;
            //         } else {
            //           getx.privacyPercentage.value -= 25;
            //         }
            //       },
            //     ),
            //   ),
            //   _tile(
            //     Icons.remove_red_eye_outlined,
            //     "Profile Visibility",
            //     "Visible to instructors only",
            //     context: context,
            //   ),
            // ]),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionTitle("ACTIVE SESSIONS"),
                // Text(
                //   "End All",
                //   style: TextStyle(
                //     fontWeight: FontWeight.w600,
                //     color: Theme.of(context).colorScheme.onTertiary,
                //   ),
                // ),
              ],
            ),

            Obx(
              () => getx.devicen.isEmpty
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
                  : ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: getx.devicen.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        double longitude =
                            (getx.devicen[index]['longitude'] as num?)
                                ?.toDouble() ??
                            0.0;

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
            ),

            // const SizedBox(height: 10),
            // const Center(
            //   child: Text(
            //     "Last security audit: Oct 24, 2023",
            //     style: TextStyle(color: Colors.grey),
            //   ),
            // ),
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
      boxShadow: Appcolor.boxShadow,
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
                  ? Text("Not Enabled", style: TextStyle(color: Colors.red))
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
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(15),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceDim,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: icondata(devicetype),
              ),
              if (status == "active")
                Positioned(
                  bottom: -2,
                  right: -3,
                  child: Container(
                    width: 15,
                    height: 15,
                    decoration: BoxDecoration(
                      color: Colors.greenAccent,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                  ),
                ),
            ],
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
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onTertiary,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  width: 150,
                  child: Text(
                    "${devicetype == "null" ? "Device" : devicetype} • $lastseen",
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
              showLogoutOtpConfirmation(
                context,
                UserData.user!.emailId,
                () async {
                  await SettingsScreenController.deviceLogoutOtp();
                  getx.device_id.value = getx.devicen[index]['device_id'];
                  getx.index.value = index;
                  var result = await otpDialog(
                    context,
                    getx.data.value,
                    "Securitypage",
                  );
                  if (result == true) {
                    SettingsScreenController.devicecheck();
                  }
                  await SettingsScreenController.devicecheck();
                },
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(169, 244, 67, 54),
              foregroundColor: Colors.black,
              shape: ContinuousRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(15),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              elevation: 0,
            ),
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
                Text(
                  "Logout",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
          ),
        ],
      ),
    );
  }

  bool isExpired(String dateTime) {
    if (dateTime.isEmpty || dateTime == "") return true;
    if (dateTime == "") {
      return false;
    }
    DateTime expiry = DateTime.parse(dateTime.replaceAll(' ', 'T'));
    DateTime now = DateTime.now();
    return now.isAfter(expiry);
  }

  icondata(String devisetype) {
    if (devisetype == 'android') {
      return Icon(
        Icons.android_rounded,
        color: Theme.of(context).colorScheme.onTertiary,
        size: 28,
      );
    } else if (devisetype == 'desktop') {
      return Icon(
        Icons.desktop_mac_outlined,
        color: Theme.of(context).colorScheme.onTertiary,
        size: 28,
      );
    } else if (devisetype == 'ios') {
      return Icon(
        Icons.phone_iphone,
        color: Theme.of(context).colorScheme.onTertiary,
      );
    } else {
      return Icon(
        Icons.help_outline,
        color: Theme.of(context).colorScheme.onTertiary,
      );
    }
  }
}
