import 'dart:developer';

import 'package:edutech/Student/Controller/settingsScreenController.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Changepassword extends StatefulWidget {
  const Changepassword({super.key});

  @override
  State<Changepassword> createState() => _ChangepasswordState();
}

class _ChangepasswordState extends State<Changepassword> {
  final _formKey = GlobalKey<FormState>();
  final getx = Get.find<GetController>();

  final currentPassCtrl = TextEditingController();
  final newPassCtrl = TextEditingController();
  final confirmPassCtrl = TextEditingController();
  final FocusNode currentPassFocus = FocusNode();
  final FocusNode newPassFocus = FocusNode();
  final FocusNode confirmPassFocus = FocusNode();

  // Strength Logic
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

  // Submit Button Enable Check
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

  void submitForm() async {
    // Check form validation (Matched or not)
    if (_formKey.currentState!.validate()) {
      getx.loadingFlag.value = true;
      var result = await SettingsScreenController.changePasswordFun(
        currentPassCtrl.text,
        newPassCtrl.text,
        confirmPassCtrl.text,
      );
      if (result["status"]) {
        confirmPassFocus.unfocus();
        currentPassFocus.unfocus();
        newPassFocus.unfocus();
        confirmPassCtrl.clear();
        currentPassCtrl.text = "";
        newPassCtrl.text = "";
        confirmPassCtrl.text = "";
        // _formKey.currentState?.reset();

        // reset getx state
        getx.newPassText.value = "";
        getx.confirmPassText.value = "";

        getx.hasMinLength.value = false;
        getx.hasUppercase.value = false;
        getx.hasNumber.value = false;
        getx.hasSpecialChar.value = false;

        getx.loadingFlag.value = false;
        setState(() {});
      }
      showCustomSnackbar(
        title: !result["status"] ? "Failed" : "Sucess",
        subtitle: result["message"],
        backgroundColor: result["status"] ? Colors.green : Colors.red,
        icon: result["status"] ? Icons.check : Icons.info,
      );
    } else {
      log("Form Invalid");
    }
  }

  @override
  void dispose() {
    getx.hasMinLength.value = false;
    getx.hasUppercase.value = false;
    getx.hasNumber.value = false;
    getx.hasSpecialChar.value = false;
    currentPassCtrl.dispose();
    newPassCtrl.dispose();
    confirmPassCtrl.dispose();

    currentPassFocus.dispose();
    newPassFocus.dispose();
    confirmPassFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme.onTertiary;
    final fieldColor = Theme.of(context).colorScheme.primaryContainer;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          "Change Password",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: cs,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                "To secure your account, please choose a strong\npassword that you haven't used before.",
                style: TextStyle(
                  color: Color(0xFF7A869A),
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 28),

              _label("CURRENT PASSWORD"),
              Obx(
                () => _buildTextField(
                  controller: currentPassCtrl,
                  hint: "Enter current password",
                  isVisible: getx.showCurrent.value,
                  focusNodeController: currentPassFocus,
                  onEyeClick: () => getx.showCurrent.toggle(),
                  bgColor: fieldColor,
                  textColor: cs,
                  // validator: (val) =>
                  //     val!.isEmpty ? "Current password required" : null,
                ),
              ),

              const SizedBox(height: 24),

              // 2. NEW PASSWORD
              _label("NEW PASSWORD"),
              Obx(
                () => _buildTextField(
                  controller: newPassCtrl,
                  hint: "Enter new password",
                  isVisible: getx.showNew.value,
                  focusNodeController: newPassFocus,
                  onEyeClick: () => getx.showNew.toggle(),
                  onChanged: onNewPasswordChanged,
                  bgColor: fieldColor,
                  textColor: cs,
                  // validator: (val) {
                  //   if (val == null || val.isEmpty)
                  //     return "Please enter new password";
                  //   if (strengthScore < 4) return "Password is too weak";
                  //   return null;
                  // },
                ),
              ),

              const SizedBox(height: 12),

              // STRENGTH BARS
              Obx(
                () => Row(
                  children: List.generate(
                    4,
                    (index) => Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 6),
                        height: 4,
                        decoration: BoxDecoration(
                          color: index < strengthScore
                              ? const Color(0xFF6EDC00)
                              : const Color(0xFFE4E7EC),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 6),

              // STRENGTH LABEL
              Obx(
                () => Row(
                  spacing: 5,
                  children: [
                    InkWell(
                      onTap: () {
                        getx.passwordRequirementFlag.value =
                            !getx.passwordRequirementFlag.value;
                      },
                      child: Icon(Icons.info_outline, size: 20),
                    ),
                    Text.rich(
                      TextSpan(
                        text: "Strength: ",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: cs,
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

              const SizedBox(height: 10),
              // REQUIREMENTS
              Obx(
                () => getx.passwordRequirementFlag.value
                    ? Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: fieldColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "PASSWORD REQUIREMENTS",
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: cs,
                                ),
                              ),
                              const SizedBox(height: 12),
                              _reqRow(
                                "At least 6 characters long",
                                getx.hasMinLength.value,
                                cs,
                              ),
                              _reqRow(
                                "Must contain one special character",
                                getx.hasSpecialChar.value,
                                cs,
                              ),
                              _reqRow(
                                "Include at least one uppercase letter",
                                getx.hasUppercase.value,
                                cs,
                              ),
                              _reqRow(
                                "Must contain at least one number",
                                getx.hasNumber.value,
                                cs,
                              ),
                            ],
                          ),
                        ),
                      )
                    : SizedBox(),
              ),
              const SizedBox(height: 24),
              // 3. CONFIRM PASSWORD
              _label("CONFIRM NEW PASSWORD"),
              Obx(
                () => _buildTextField(
                  controller: confirmPassCtrl,
                  hint: "Confirm new password",
                  isVisible: getx.showConfirm.value,
                  focusNodeController: confirmPassFocus,
                  onEyeClick: () => getx.showConfirm.toggle(),
                  onChanged: (val) => getx.confirmPassText.value = val,
                  bgColor: fieldColor,
                  textColor: cs,
                  // ==== MATCHING VALIDATOR HERE ====
                  validator: (val) {
                    if (val == null || val.isEmpty) return null;
                    if (val != newPassCtrl.text) {
                      return "Confirm Password not Matched";
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 28),

              const SizedBox(height: 20),
              const Center(
                child: Text(
                  "CCLMS EDUTECH",
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 3,
                    color: Color(0xFFB0B7C3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: // SUBMIT BUTTON
      Obx(() {
        bool enabled = canSubmit;
        return InkWell(
          onTap: enabled ? submitForm : null,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            height: 54,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: enabled
                  ? const LinearGradient(
                      colors: [Color(0xFF5BC0BE), Color(0xFF3A86FF)],
                    )
                  : const LinearGradient(
                      colors: [Color(0xFF0B132B), Color(0xFF1C2541)],
                    ),
            ),
            child: Center(
              child: getx.loadingFlag.value
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(
                      "Update Password",
                      style: TextStyle(
                        color: enabled
                            ? Colors.white
                            : const Color.fromARGB(114, 158, 158, 158),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        );
      }),
    );
  }

  // --- Helper Methods ---

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF9AA5B1),
        ),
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
      maxLength: 6,
      cursorColor: Colors.blue,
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
        prefixIcon: const Icon(
          Icons.lock_outline,
          size: 18,
          color: Color(0xFF98A2B3),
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
            color: const Color(0xFF98A2B3),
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
}
