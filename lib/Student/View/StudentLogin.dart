import 'dart:math';

import 'package:edutech/Student/Controller/LoginController.dart';
import 'package:flutter/material.dart';

class Studentlogin extends StatefulWidget {
  const Studentlogin({super.key});

  @override
  State<Studentlogin> createState() => _StudentloginState();
}

class _StudentloginState extends State<Studentlogin> {
  late LoginController controller;
  @override
  void initState() {
    super.initState();
    controller = LoginController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          _dottedBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 60),

                  _logo(),
                  const SizedBox(height: 22),

                  _brandText(),
                  const SizedBox(height: 48),

                  _title(),
                  const SizedBox(height: 10),

                  _subtitle(),
                  const SizedBox(height: 46),

                  Form(
                    key: controller.formKey,
                    child: Column(
                      children: [
                        _inputLabel("ACCOUNT IDENTIFIER"),
                        _usernameField(),
                        const SizedBox(height: 26),

                        _inputLabel("ACCESS KEY"),
                        _passwordField(),
                        const SizedBox(height: 14),
                      ],
                    ),
                  ),

                  _recovery(),
                  const SizedBox(height: 34),

                  _primaryButton(),
                  const SizedBox(height: 46),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===================== UI PARTS =====================

  Widget _logo() {
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 14, 0, 139),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Center(
        child: Text(
          "C",
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontFamily: 'Georgia',
          ),
        ),
      ),
    );
  }

  Widget _brandText() {
    return const Text(
      "CCLMS EDUTECH",
      style: TextStyle(
        letterSpacing: 2,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }

  Widget _title() {
    return const Text(
      "Welcome back",
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: Colors.black,
      ),
    );
  }

  Widget _subtitle() {
    return const Text(
      "Please enter your credentials to continue",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 14.5, color: Colors.black54),
    );
  }

  Widget _inputLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          letterSpacing: 1,
          fontWeight: FontWeight.w600,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _usernameField() {
    return TextFormField(
      controller: controller.usernameCtrl,
      validator: (v) => v == null || v.isEmpty ? "Username required" : null,
    );
  }

  Widget _passwordField() {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: controller.passwordCtrl,
            obscureText: controller.obscurePassword,
            // validator: (v) =>
            //     v == null || v.length < 6 ? "Minimum 6 characters" : null,
          ),
        ),
        IconButton(
          icon: Icon(
            controller.obscurePassword
                ? Icons.visibility_off
                : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              controller.togglePassword();
            });
          },
        ),
      ],
    );
  }

  Widget _recovery() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {},
        child: const Text(
          "Forgot password?",
          style: TextStyle(color: Colors.black87),
        ),
      ),
    );
  }

  Widget _primaryButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () async {
          if (controller.isLoading) return;
          setState(() {});
          await controller.login(context);
          setState(() {});
        },
        child: controller.isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text("SIGN IN"),
      ),
    );
  }

  // ===================== BACKGROUND =====================

  Widget _dottedBackground() {
    return Positioned.fill(child: CustomPaint(painter: _DotPainter()));
  }
}

// ===================== DOT PAINTER =====================

class _DotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.04)
      ..style = PaintingStyle.fill;

    const double gap = 28;
    const double radius = 1.4;

    for (double x = 0; x < size.width; x += gap) {
      for (double y = 0; y < size.height; y += gap) {
        canvas.drawCircle(
          Offset(x + Random().nextDouble() * 6, y),
          radius,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
