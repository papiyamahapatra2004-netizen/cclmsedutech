import 'dart:convert';
import 'dart:developer';
import 'package:edutech/Student/Controller/LoginController.dart';
import 'package:edutech/Student/widget/otpDialog.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class StudentForgotPassword extends StatefulWidget {
  const StudentForgotPassword({super.key});

  @override
  State<StudentForgotPassword> createState() => _StudentForgotPasswordState();
}

String data = '';
String Status = '';
final getx = Get.find<GetController>();

class _StudentForgotPasswordState extends State<StudentForgotPassword> {
  // var forgeturl =
  //     'http://cclmsit.com/CCLMSEdutech_ERP/public/api/students/forgot-password';
  final GlobalKey<FormState> forgotPasswordKey = GlobalKey<FormState>();
  final idEmailController = TextEditingController();

  Future forgetpassword(String id) async {
    try {
      final Stu_Id = id;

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
          Status = datared['status'].toString();
          var studeid = datared['student'];
          getx.StudentId.value = studeid['student_id'];
        });

        log(datared.toString());
      }
    } catch (e) {
      log(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      // backgroundColor: const Color(0xFFF8FBFF),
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
                  color: getx.isdarkMode.value
                      ? Color.fromRGBO(9, 12, 19, 1)
                      : Color(0xFFDFF0C8),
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
                  color: getx.isdarkMode.value
                      ? Color.fromRGBO(9, 12, 19, 1)
                      : Color(0xFFD6E6EA),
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
                          color: Theme.of(context).colorScheme.primaryContainer,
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
                            color: Theme.of(context).colorScheme.onTertiary,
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
                      color: Theme.of(context).colorScheme.primaryContainer,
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
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "STUDENT ID OR EMAIL",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                          TextFormField(
                            keyboardType: TextInputType.number,

                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                            onTapOutside: (event) =>
                                FocusManager.instance.primaryFocus!.unfocus(),
                            controller: idEmailController,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (v) => v == null || v.isEmpty
                                ? "Field required"
                                : null,
                            // keyboardType: TextInputType.number,
                            cursorColor: Theme.of(
                              context,
                            ).colorScheme.onTertiary,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Theme.of(
                                context,
                              ).colorScheme.surfaceBright,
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
                              prefixIcon: Icon(
                                Icons.person,
                                color: Theme.of(context).colorScheme.onTertiary,
                              ),
                              hintText: "Enter your ID",
                              hintStyle: TextStyle(
                                color: Theme.of(context).colorScheme.onTertiary,
                              ),
                            ),
                          ),

                          Text(
                            'We will send a One Time Password (OTP) to your registered email address for account verification.',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onTertiary,
                              fontSize: 13,
                            ),
                            // textAlign: TextAlign.center,
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff015697),
                              shape: ContinuousRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(20),
                              ),
                              fixedSize: Size(screenheight - 50, 50),
                            ),
                            onPressed: () async {
                              if (forgotPasswordKey.currentState!.validate()) {
                                await forgetpassword(idEmailController.text);
                                if (Status == '') {
                                  showCustomSnackbar(
                                    title: 'Sudent ID',
                                    subtitle: "Student Id Not Found",
                                    backgroundColor: Colors.red,
                                    icon: Icons.verified_user_outlined,
                                  );
                                } else {
                                  otpDialog(
                                    context,
                                    data,
                                    'StudentForgotPassword',
                                  );
                                  log(Status);
                                  Status = '';
                                }
                              }
                              // if (controller.isLoading) return;
                              // setState(() {});
                              // await controller.login(context);
                              // setState(() {});
                            },
                            child: Obx(
                              () => !getx.isloding.value
                                  ? CircularProgressIndicator(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primaryContainer,
                                    )
                                  : Row(
                                      spacing: 5,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "SEND OTP",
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
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () {
                                  getx.isloding = true.obs;
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  "Back to Login",
                                  style: TextStyle(
                                    color: getx.isdarkMode.value
                                        ? Color.fromARGB(255, 60, 158, 234)
                                        : Color(0xff015697),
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
