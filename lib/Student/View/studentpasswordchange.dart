import 'dart:developer';

import 'package:edutech/Student/View/StudentLogin.dart';
import 'package:edutech/Student/widget/otpDialog.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Confirempassword extends StatefulWidget {
  const Confirempassword({super.key});

  @override
  State<Confirempassword> createState() => _ConfirempasswordState();
}

class _ConfirempasswordState extends State<Confirempassword> {
  final GlobalKey<FormState> forgotPasswordKey = GlobalKey<FormState>();
  final passwordcontroller = TextEditingController();
  final confirempassword = TextEditingController();
  bool passwordVisible = false;
  bool confirmVisible = false;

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

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF),
      body: SingleChildScrollView(
        child: Stack(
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
                  color: const Color(0xFFDFF0C8),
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
                  color: const Color(0xFFD6E6EA),
                ),
              ),
            ),

            // MAIN CONTENT
            Container(
              height: screenheight,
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
                          color: Colors.white,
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
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          "Empowering your future",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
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
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Form(
                      key: forgotPasswordKey,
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
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "Enter Password",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                          TextFormField(
                            style: TextStyle(color: Colors.black),
                            onTapOutside: (event) =>
                                FocusManager.instance.primaryFocus!.unfocus(),
                            controller: passwordcontroller,
                            obscureText: passwordVisible,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Field required";
                              }
                              if (v.length < 6) return "Minimum 6 characters";
                              return null;
                            },
                            cursorColor: Colors.black,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Color(0xffF9FAFC),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              suffixIcon: IconButton(
                                onPressed: toggle,
                                icon: Icon(
                                  passwordVisible
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.black,
                                ),
                              ),

                              prefixIcon: Icon(
                                Icons.lock,
                                color: Colors.black38,
                              ),
                              hintText: "Enter Password",
                              hintStyle: TextStyle(color: Colors.black45),
                            ),
                          ),
                          TextFormField(
                            style: TextStyle(color: Colors.black),
                            onTapOutside: (event) =>
                                FocusManager.instance.primaryFocus!.unfocus(),
                            controller: confirempassword,
                            obscureText: confirmVisible,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Field required";
                              }
                              if (v != passwordcontroller.text) {
                                return "Passwords do not match";
                              }
                              return null;
                            },
                            cursorColor: Colors.black,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Color(0xffF9FAFC),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              suffixIcon: IconButton(
                                onPressed: confirmtoggle,
                                icon: Icon(
                                  confirmVisible
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.black,
                                ),
                              ),

                              prefixIcon: Icon(
                                Icons.lock,
                                color: Colors.black38,
                              ),
                              hintText: "Confirm Password",
                              hintStyle: TextStyle(color: Colors.black45),
                            ),
                          ),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff015697),
                              shape: ContinuousRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(20),
                              ),
                              fixedSize: Size(screenheight - 50, 50),
                            ),
                            onPressed: () {
                              if (forgotPasswordKey.currentState!.validate()) {
                                if (confirempassword.text ==
                                    passwordcontroller.text) {
                                  showCustomSnackbar(
                                  title:   'Successfully',
                                   subtitle:  "Password Change successfully",
                                   backgroundColor:  Colors.green,
                                   icon:  Icons.verified_user_outlined,
                                  );
                                  Get.offAll(() => Studentlogin());
                                } else {
                                  showCustomSnackbar(
                                  title:   'Error',
                                   subtitle:  "Password Not Match",
                                   backgroundColor:  Colors.green,
                                   icon:  Icons.verified_user_outlined,
                                  );
                                }
                              }
                            },
                            child: Row(
                              spacing: 5,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Change Password",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () {
                                  Get.offAll(() => Studentlogin());
                                },
                                child: Text(
                                  "Back to Login",
                                  style: TextStyle(
                                    color: Color(0xff015697),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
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
          ],
        ),
      ),
    );
  }
}
