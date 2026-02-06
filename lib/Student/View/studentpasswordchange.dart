import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Controller/settingsScreenController.dart';
import 'package:edutech/Student/View/StudentLogin.dart';
import 'package:edutech/Student/widget/otpDialog.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Confirempassword extends StatefulWidget {
  const Confirempassword({super.key});

  @override
  State<Confirempassword> createState() => _ConfirempasswordState();
}

class _ConfirempasswordState extends State<Confirempassword> {
  final newPassCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final FocusNode newPassFocus = FocusNode();
  final confirmPassCtrl = TextEditingController();
  final FocusNode confirmPassFocus = FocusNode();
  final getx = Get.find<GetController>();
  int get strengthScore => [
    getx.hasMinLength.value,
    getx.hasUppercase.value,
    getx.hasNumber.value,
    getx.hasSpecialChar.value,
  ].where((e) => e).length;
  String get strengthLabel {
    if (strengthScore <= 1) return "Weak";
    if (strengthScore <= 3) return "Medium";
    return "Strong";
  }

  bool get canSubmit =>
      getx.newPassText.value == getx.confirmPassText.value &&
      strengthScore == 4;

  void onNewPasswordChanged(String value) {
    getx.newPassText.value = value;
    // Strength Validation Logic
    getx.hasMinLength.value = value.length >= 6;
    getx.hasUppercase.value = value.contains(RegExp(r'[A-Z]'));
    getx.hasNumber.value = value.contains(RegExp(r'[0-9]'));
    getx.hasSpecialChar.value = value.contains(
      RegExp(r'[!@#$%^&*(),.?":{}|<>]'),
    );
  }

  bool passwordVisible = false;
  bool confirmVisible = false;

  // final updateurl =
  //     'http://cclmsit.com/CCLMSEdutech_ERP/public/api/students/update-password';

  void toggle() {
    setState(() {
      passwordVisible = !passwordVisible;
    });
  }

  void confirmtoggle() {
    setState(() {
      confirmVisible = !confirmVisible;
    });
  }

  Future<void> updatepassword(String stud_Id, String Password) async {
    try {
      final response = await http.post(
        Uri.parse("${studenturl}update-password"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'student_id': stud_Id, 'new_password': Password}),
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        var messageupdate = data['message'];
        showCustomSnackbar(
          title: "Password Update",
          subtitle: messageupdate,
          backgroundColor: Colors.green,
          icon: Icons.update,
        );
        getx.loadingFlag.value = true;
      } else {
        log(response.body);
      }
    } catch (e) {
      log(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    // final cs = Theme.of(context).colorScheme.onTertiary;

    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      // backgroundColor: const Color(0xFFF8FBFF),
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            Stack(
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
                      color: Theme.of(context).colorScheme.surface,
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
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                ),

                // MAIN CONTENT
                ConstrainedBox(
                  constraints: BoxConstraints(minHeight: screenheight),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Column(
                      // spacing: 50,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          spacing: 5,
                          children: [
                            SizedBox(height: 40),
                            // LOGO
                            Container(
                              width: 103,
                              height: 103,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Theme.of(
                                  context,
                                ).colorScheme.primaryContainer,
                                border: Border.all(
                                  color: const Color(0xFF9ACD32),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.08),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Container(
                                  width: 90,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,

                                    border: Border.all(
                                      color: const Color(0xFF9ACD32),
                                      width: 2,
                                    ),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.school,
                                      color: Color(0xFF9ACD32),
                                      size: 50,
                                    ),
                                  ),
                                ),
                              ),
                            ),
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
                            // SUB TITLE
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 30),
                              child: Text(
                                "Empowering your future",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.all(20),
                          margin: EdgeInsets.symmetric(horizontal: 30),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 0),
                                blurRadius: 8,
                                color: Colors.black38,
                              ),
                            ],
                            color: Theme.of(
                              context,
                            ).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              spacing: 15,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "FORGOT PASSWORD",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onTertiary,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  "Enter Password",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                ),

                                Obx(
                                  () => _buildTextField(
                                    controller: newPassCtrl,
                                    hint: "Enter new password",
                                    isVisible: getx.showNew.value,
                                    focusNodeController: newPassFocus,
                                    onEyeClick: () => getx.showNew.toggle(),
                                    onChanged: onNewPasswordChanged,
                                    bgColor: Theme.of(
                                      context,
                                    ).colorScheme.surfaceBright,
                                    textColor: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                    validator: (val) {
                                      if (val == null || val.isEmpty)
                                        return "Please enter new password";
                                      // if (strengthScore < 7)
                                      //   return "Password is too weak";
                                      return null;
                                    },
                                  ),
                                ),
                                Obx(
                                  () => _buildTextField(
                                    controller: confirmPassCtrl,
                                    hint: "Confirm new password",
                                    isVisible: getx.showConfirm.value,
                                    focusNodeController: confirmPassFocus,
                                    onEyeClick: () => getx.showConfirm.toggle(),
                                    onChanged: (val) =>
                                        getx.confirmPassText.value = val,
                                    bgColor: Theme.of(
                                      context,
                                    ).colorScheme.surfaceBright,
                                    textColor: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                    // ==== MATCHING VALIDATOR HERE ====
                                    validator: (val) {
                                      if (val == null || val.isEmpty)
                                        return 'Please enter Confirm password';
                                      if (val != newPassCtrl.text) {
                                        return "Confirm Password not Matched";
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                Obx(
                                  () => Row(
                                    children: List.generate(
                                      4,
                                      (index) => Expanded(
                                        child: Container(
                                          margin: const EdgeInsets.only(
                                            right: 6,
                                          ),
                                          height: 4,
                                          decoration: BoxDecoration(
                                            color: index < strengthScore
                                                ? const Color(0xFF6EDC00)
                                                : const Color(0xFFE4E7EC),
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                Obx(
                                  () => Row(
                                    spacing: 5,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          getx.passwordRequirementFlag.value =
                                              !getx
                                                  .passwordRequirementFlag
                                                  .value;
                                        },
                                        child: Icon(
                                          Icons.info_outline,
                                          size: 20,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onTertiary,
                                        ),
                                      ),
                                      Text.rich(
                                        TextSpan(
                                          text: "Strength: ",
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onTertiary,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: strengthLabel,
                                              style: TextStyle(
                                                color: strengthScore == 4
                                                    ? const Color(0xFF6EDC00)
                                                    : strengthScore >= 2
                                                    ? Colors.orange
                                                    : Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Obx(
                                  () => getx.passwordRequirementFlag.value
                                      ? Container(
                                          padding: const EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.surfaceBright,
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                          ),
                                          child: Obx(
                                            () => Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "PASSWORD REQUIREMENTS",
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w700,
                                                    color: Theme.of(
                                                      context,
                                                    ).colorScheme.onTertiary,
                                                  ),
                                                ),
                                                const SizedBox(height: 12),
                                                _reqRow(
                                                  "At least 8 characters long",
                                                  getx.hasMinLength.value,
                                                  Theme.of(
                                                    context,
                                                  ).colorScheme.onTertiary,
                                                ),
                                                _reqRow(
                                                  "Must contain one special character",
                                                  getx.hasSpecialChar.value,
                                                  Theme.of(
                                                    context,
                                                  ).colorScheme.onTertiary,
                                                ),
                                                _reqRow(
                                                  "Include at least one uppercase letter",
                                                  getx.hasUppercase.value,
                                                  Theme.of(
                                                    context,
                                                  ).colorScheme.onTertiary,
                                                ),
                                                _reqRow(
                                                  "Must contain at least one number",
                                                  getx.hasNumber.value,
                                                  Theme.of(
                                                    context,
                                                  ).colorScheme.onTertiary,
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      : SizedBox(),
                                ),

                                Obx(() {
                                  bool enabled = canSubmit;
                                  return InkWell(
                                    onTap: enabled
                                        ? () {
                                            // যদি enabled true হয় তবেই ফাংশন কাজ করবে
                                            if (_formKey.currentState!
                                                .validate()) {
                                              updatepassword(
                                                getx.StudentId.value,
                                                newPassCtrl.text,
                                              );
                                              getx.isloding = true.obs;
                                              getx.hasMinLength.value = false;
                                              getx.hasUppercase.value = false;
                                              getx.hasNumber.value = false;
                                              getx.hasSpecialChar.value = false;
                                              Get.offAll(() => Studentlogin());
                                            }
                                          }
                                        : null,
                                    child: Container(
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 15,
                                      ),
                                      height: 54,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(28),
                                        gradient: enabled
                                            ? const LinearGradient(
                                                colors: [
                                                  Color(0xFF5BC0BE),
                                                  Color(0xFF3A86FF),
                                                ],
                                              )
                                            : const LinearGradient(
                                                colors: [
                                                  Color(0xFF0B132B),
                                                  Color(0xFF1C2541),
                                                ],
                                              ),
                                      ),
                                      child: Center(
                                        child: getx.loadingFlag.value
                                            ? const CircularProgressIndicator(
                                                color: Colors.white,
                                              )
                                            : Text(
                                                "Update Password",
                                                style: TextStyle(
                                                  color: enabled
                                                      ? Colors.white
                                                      : const Color.fromARGB(
                                                          114,
                                                          158,
                                                          158,
                                                          158,
                                                        ),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                      ),
                                    ),
                                  );
                                }),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    TextButton(
                                      onPressed: () {
                                        getx.isloding = true.obs;
                                        getx.hasMinLength.value = false;
                                        getx.hasUppercase.value = false;
                                        getx.hasNumber.value = false;
                                        getx.hasSpecialChar.value = false;

                                        Get.offAll(() => Studentlogin());
                                      },
                                      child: Text(
                                        "Back to Login",
                                        style: TextStyle(
                                          color: getx.isdarkMode.value
                                              ? Color.fromARGB(
                                                  255,
                                                  63,
                                                  152,
                                                  220,
                                                )
                                              : Color(0xff015697),
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                // SizedBox(height: 80),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: screenwidth / 1.5,
                          child: Column(
                            spacing: 8,
                            children: [
                              Text(
                                "UNDER SARADA DEVI EDUCATION  CHARITABLE TRUST",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Row(
                                spacing: 5,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 5,
                                    backgroundColor: Color(0xffAED983),
                                  ),
                                  CircleAvatar(
                                    radius: 5,
                                    backgroundColor: Color(0xff7399B7),
                                  ),
                                  CircleAvatar(
                                    radius: 5,
                                    backgroundColor: Color(0xffAED983),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _reqRow(String text, bool done, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 18,
            color: done ? const Color(0xFF6EDC00) : const Color(0xFFCBD2D9),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 14, color: color)),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required bool isVisible,
    required FocusNode focusNodeController,
    required VoidCallback onEyeClick,
    required Color bgColor,
    required Color textColor,
    Function(String)? onChanged,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      style: TextStyle(color: textColor),
      obscureText: !isVisible,
      onChanged: onChanged,
      maxLength: 8,
      cursorColor: Theme.of(context).colorScheme.onTertiary,
      focusNode: focusNodeController,
      decoration: InputDecoration(
        filled: true,
        counterText: "",
        fillColor: bgColor,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xFFE4E7EC)),
          borderRadius: BorderRadius.circular(26),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xFF3A86FF), width: 1),
          borderRadius: BorderRadius.circular(26),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(26),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(26),
        ),
        prefixIcon: Icon(
          Icons.lock_outline,
          size: 18,
          color: Theme.of(context).colorScheme.onTertiary,
        ),

        // Hint Text
        hintText: hint,
        hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 20,
        ),
        isDense: true,
        suffixIcon: IconButton(
          onPressed: onEyeClick,
          icon: Icon(
            isVisible ? Icons.visibility : Icons.visibility_off,
            size: 18,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),

        // Error Style
        errorStyle: const TextStyle(
          color: Colors.red,
          fontSize: 12,
          height: 1.2,
        ),
      ),
    );
  }
}
