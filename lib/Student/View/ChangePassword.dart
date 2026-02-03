import 'dart:developer';

import 'package:flutter/material.dart';

class Changepassword extends StatefulWidget {
  const Changepassword({super.key});

  @override
  State<Changepassword> createState() => _ChangepasswordState();
}

class _ChangepasswordState extends State<Changepassword> {
  bool showCurrent = false;
  bool showNew = false;
  bool showConfirm = false;
  bool canSubmit = false;
  final TextEditingController newPasswordCtrl = TextEditingController();
  final TextEditingController confirmPasswordCtrl = TextEditingController();

  bool hasMinLength = false;
  bool hasSpecialChar = false;
  bool hasUppercase = false;
  bool hasNumber = false;

  int strength = 0;
  String strengthLabel = "Weak";
  void checkPassword(String value) {
    setState(() {
      hasMinLength = value.length >= 8;
      hasUppercase = value.contains(RegExp(r'[A-Z]'));
      hasNumber = value.contains(RegExp(r'[0-9]'));
      hasSpecialChar = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

      strength = [
        hasMinLength,
        hasUppercase,
        hasNumber,
        hasSpecialChar,
      ].where((e) => e).length;

      if (strength <= 1) {
        strengthLabel = "Weak";
      } else if (strength == 2 || strength == 3) {
        strengthLabel = "Medium";
      } else {
        strengthLabel = "Strong";
      }

      canSubmit =
          strength == 4 && newPasswordCtrl.text == confirmPasswordCtrl.text;

      log("New: ${newPasswordCtrl.text}");
      log("Confirm: ${confirmPasswordCtrl.text}");
      log("canSubmit: $canSubmit");
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme.onTertiary;
    final TextFormFieldcolor = Theme.of(context).colorScheme.primaryContainer;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,

        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new),
        ),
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
            _passwordField(
              hint: "Enter current password",
              visible: showCurrent,
              onTap: () => setState(() => showCurrent = !showCurrent),
            ),

            const SizedBox(height: 24),

            _label("NEW PASSWORD"),
            _passwordField(
              hint: "Enter new password",
              visible: showNew,
              onTap: () => setState(() => showNew = !showNew),
            ),

            const SizedBox(height: 12),

            Row(
              children: List.generate(4, (index) {
                return _strengthBar(active: index < strength);
              }),
            ),

            const SizedBox(height: 6),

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
                      color: strength == 4
                          ? const Color(0xFF6EDC00)
                          : strength >= 2
                          ? Colors.orange
                          : Colors.red,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _label("CONFIRM NEW PASSWORD"),
            _passwordField(
              hint: "Confirm new password",
              visible: showConfirm,
              onTap: () => setState(() => showConfirm = !showConfirm),
            ),

            const SizedBox(height: 28),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: TextFormFieldcolor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "PASSWORD REQUIREMENTS",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: cs,
                    ),
                  ),
                  SizedBox(height: 12),
                  _Requirement(
                    text: "At least 8 characters long",
                    done: hasMinLength,
                  ),
                  _Requirement(
                    text: "Must contain one special character (@, #, \$, etc.)",
                    done: hasSpecialChar,
                  ),
                  _Requirement(
                    text: "Include at least one uppercase letter",
                    done: hasUppercase,
                  ),
                  _Requirement(
                    text: "Must contain at least one number",
                    done: hasNumber,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Opacity(
              opacity: canSubmit ? 1 : 0.5,
              child: IgnorePointer(
                ignoring: !canSubmit,
                child: Container(
                  height: 54,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0B132B), Color(0xFF1C2541)],
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "Update Password",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),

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
    );
  }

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

  Widget _passwordField({
    required String hint,
    required bool visible,
    required VoidCallback onTap,
  }) {
    final TextFormFieldcolor = Theme.of(context).colorScheme.primaryContainer;
    final cs = Theme.of(context).colorScheme.onTertiary;
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: TextFormFieldcolor,
        border: Border.all(color: const Color(0xFFE4E7EC)),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          const Icon(Icons.lock_outline, size: 18, color: Color(0xFF98A2B3)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              style: TextStyle(color: cs),
              cursorColor: cs,
              controller: hint == "Enter new password"
                  ? newPasswordCtrl
                  : hint == "Confirm new password"
                  ? confirmPasswordCtrl
                  : null,
              obscureText: !visible,
              onChanged: hint == "Enter new password"
                  ? (val) => checkPassword(val)
                  : hint == "Confirm new password"
                  ? (val) => checkPassword(newPasswordCtrl.text)
                  : null,

              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hint,
                hintStyle: TextStyle(color: cs),
              ),
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: Icon(
              visible ? Icons.visibility : Icons.visibility_off,
              size: 18,
              color: const Color(0xFF98A2B3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _strengthBar({required bool active}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        height: 4,
        decoration: BoxDecoration(
          color: active ? const Color(0xFF6EDC00) : const Color(0xFFE4E7EC),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}

class _Requirement extends StatelessWidget {
  final String text;
  final bool done;

  const _Requirement({required this.text, required this.done});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme.onTertiary;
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
            child: Text(text, style: TextStyle(fontSize: 14, color: cs)),
          ),
        ],
      ),
    );
  }
}
