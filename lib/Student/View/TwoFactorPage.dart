import 'dart:developer';

import 'package:edutech/Student/Controller/settingsScreenController.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Twofactorpage extends StatefulWidget {
  const Twofactorpage({super.key});

  @override
  State<Twofactorpage> createState() => _TwofactorpageState();
}

class _TwofactorpageState extends State<Twofactorpage> {
  final getx = Get.find<GetController>();
  @override
  void initState() {
    check2faExpire();
    super.initState();
  }

  void check2faExpire() async {
    final prefs = await SharedPreferences.getInstance();
    getx.two_factor_expires_at.value = prefs
        .getString("two_factor_expires_at")
        .toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final cs = Theme.of(context).colorScheme.onTertiary;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Security Settings",
          style: TextStyle(
            color: colorScheme.onTertiary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              /// Title
              const Text(
                "Email-Only 2FA",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1D4ED8),
                  fontFamily: 'Serif',
                ),
              ),

              const SizedBox(height: 8),

              /// Green underline
              // Container(
              //   height: 6,
              //   width: 46,
              //   decoration: BoxDecoration(
              //     color: Color(0xFFB7E94B),
              //     borderRadius: BorderRadius.circular(20),
              //   ),
              // ),

              /// Description
              RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 15.5, height: 1.5, color: cs),
                  children: [
                    TextSpan(
                      text:
                          "To maintain the highest standards of academic integrity, CCLMS EDUTECH requires mandatory Two-Factor Authentication. Security codes will be managed exclusively through your ",
                    ),
                    TextSpan(
                      text: "registered institutional email address.",
                      style: TextStyle(
                        color: Color(0xFF1D4ED8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              /// Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.blue.shade100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(.08),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    /// Icon stack
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          height: 90,
                          width: 90,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF4FF),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.email_outlined,
                            size: 46,
                            color: Color(0xFF1D4ED8),
                          ),
                        ),
                        Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                            color: const Color(0xFFB7E94B),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.lock,
                            size: 18,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    Text(
                      "Institutional Email",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1D4ED8),
                        fontFamily: 'Serif',
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "Each time you log in from a new device, a secure 6-digit verification code will be sent to your primary student mailbox. This ensures only you can access your academic records.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.5,
                        height: 1.5,
                        color: colorScheme.onTertiary,
                        // color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Mail image placeholder
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3E6E73),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.mail_outline,
                        color: Colors.white,
                        size: 44,
                      ),
                    ),

                    const SizedBox(height: 22),

                    /// Encrypted delivery pill
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(.15),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.verified, color: Colors.blue, size: 18),
                          SizedBox(width: 8),
                          Text(
                            "ENCRYPTED DELIVERY",
                            style: TextStyle(
                              letterSpacing: 1,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const Text(
                "Verification emails are sent instantly. Please ensure your institutional account is active and accessible.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12.5, color: Colors.grey),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          border: Border(
            top: BorderSide(
              color: const Color.fromARGB(111, 96, 125, 139),
              width: 0.6,
            ),
          ),
        ),
        child: SizedBox(
          height: 50,
          child: Obx(() {
            final expiry = getx.two_factor_expires_at.value;

            if (expiry == "" || expiry.isEmpty) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1D4ED8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  
                  SettingsScreenController.enabled2FaAuth(context);
                },
                child: getx.loadingFlag.value
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Enable 2FA",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
              );
            }

            if (isExpired(expiry)) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1D4ED8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  if (UserData.user!.emailId == "") {
                    showCustomSnackbar(
                      title: "Failed",
                      subtitle: "Student have no EmailId",
                      backgroundColor: Colors.red,
                      icon: Icons.info,
                    );
                  } else {
                    SettingsScreenController.enabled2FaAuth(context);
                  }
                },
                child: getx.loadingFlag.value
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Enable 2FA",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
              );
            }

            return Center(
              child: Text(
                "Two-Factor Authentication is ON",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

bool isExpired(String dateTime) {
  if (dateTime.isEmpty || dateTime == "") return true;
  DateTime expiry = DateTime.parse(dateTime.replaceAll(' ', 'T'));
  DateTime now = DateTime.now();
  return now.isAfter(expiry);
}
