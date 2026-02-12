import 'dart:convert';
import 'dart:developer';

import 'package:edutech/Student/Controller/settingsScreenController.dart';
import 'package:edutech/Student/View/studentpasswordchange.dart';
import 'package:edutech/Student/widget/snakebar.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:pinput/pinput.dart';
import 'package:http/http.dart' as http;

// ============ OTP Dialog =============
GetController getx = Get.find<GetController>();
Future divicelogout() async {
  try {
    // final Stu_Id = id;
    final token = UserData.token;

    final response = await http.post(
      Uri.parse("${studenturl}logout/device"),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'device_id': getx.device_id.value}),
    );
    if (response.statusCode == 200) {
      var datared = jsonDecode(response.body);
      // logout('${datared['message']}');
      Get.back();
      getx.devicen.removeAt(getx.index.value);
      getx.devicen.refresh();
      showCustomSnackbar(
        title: 'Log Out',
        subtitle: '${datared['message']}',
        backgroundColor: Colors.green,
        icon: Icons.logout,
      );
    }
  } catch (e) {
    throw Exception(e);
  }
}

// void logout(String message) {
//   showCustomSnackbar(
//     title: 'Log Out',
//     subtitle: message,
//     backgroundColor: Colors.green,
//     icon: Icons.logout,
//   );
//   Get.back();
// }

Future<dynamic> otpDialog(BuildContext context, otp, type) {
  final TextEditingController otpController = TextEditingController();
  final getx = Get.find<GetController>();

  // ======= OTP Boxes theme ========
  final defaultPinTheme = PinTheme(
    width: 56,
    height: 56,
    textStyle: TextStyle(
      fontSize: 20,
      color: Color.fromRGBO(30, 60, 87, 1),
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      border: Border.all(color: Theme.of(context).colorScheme.onTertiary),
      borderRadius: BorderRadius.circular(20),
    ),
  );

  final focusedPinTheme = defaultPinTheme.copyDecorationWith(
    border: Border.all(color: Color.fromRGBO(114, 178, 238, 1)),
    borderRadius: BorderRadius.circular(8),
  );

  final submittedPinTheme = defaultPinTheme.copyWith(
    decoration: defaultPinTheme.decoration!.copyWith(
      color: Color.fromRGBO(234, 239, 243, 1),
      // color: Theme.of(context).colorScheme.primaryContainer,
    ),
  );
  final GlobalKey<FormState> otpKey = GlobalKey<FormState>();
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return PopScope(
        canPop: false,
        child: Dialog(
          // backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Form(
                    key: otpKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.mail_outline_outlined,
                              size: 40,
                              color: Theme.of(
                                context,
                              ).colorScheme.primaryContainer,
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        Text(
                          "Verify OTP",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: getx.isdarkMode.value
                                ? Color.fromARGB(255, 78, 126, 215)
                                : Color(0xFF0E2246),
                            height: 1.3,
                            fontFamily: "Serif",
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Enter the 4-digit code sent to your\nregistered email",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: getx.isdarkMode.value
                                ? Color.fromARGB(255, 78, 126, 215)
                                : Color(0xFF0E2246),
                            height: 1.3,
                            fontFamily: "Serif",
                          ),
                        ),

                        const SizedBox(height: 18),

                        Pinput(
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: focusedPinTheme,
                          submittedPinTheme: submittedPinTheme,
                          controller: otpController,
                          validator: (s) {
                            if (s == null || s.length != 4) {
                              return 'Please enter a valid 4-digit OTP';
                            }
                            return null;
                          },
                          pinputAutovalidateMode:
                              PinputAutovalidateMode.onSubmit,
                        ),

                        const SizedBox(height: 28),

                        Obx(
                          () => SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: !getx.submitOtpFlag.value
                                ? ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      foregroundColor: Theme.of(
                                        context,
                                      ).colorScheme.scrim,
                                      backgroundColor: getx.isdarkMode.value
                                          ? const Color.fromARGB(
                                              255,
                                              51,
                                              131,
                                              193,
                                            )
                                          : const Color(0xff015697),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      elevation: 0,
                                    ),
                                    onPressed: () async {
                                      
                                      // submit OTP
                                      final isValid =
                                          otpKey.currentState?.validate() ??
                                          false;
                                      if (otp.toString() ==
                                              otpController.text.toString() &&
                                          isValid) {
                                        if (type == "settings") {
                                          await SettingsScreenController.enabled2FaAuthVarify(
                                            context,
                                            otp,
                                          );
                                        } else if (type ==
                                            'StudentForgotPassword') {
                                          Get.to(() => Confirempassword());
                                        } else if (type == 'Securitypage') {
                                          divicelogout();
                                        }
                                      } else {
                                        showCustomSnackbar(
                                          title: "Invalid OTP",
                                          subtitle: "Please input Valid OTP!",
                                          backgroundColor: Colors.red,
                                          icon: Icons.info,
                                        );
                                      }
                                    },

                                    child: Text(
                                      "Submit OTP",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                : Center(child: CircularProgressIndicator()),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Row(
                        //   children: [
                        //     Text("Didn't receive the code?"),
                        //     TextButton(
                        //       onPressed: () {
                        //         // Code to resend OTP
                        //         SettingsScreenController.Studentforgetpassword(
                        //           getx.forgetstudemtid.value,
                        //         );
                        //       },

                        //       child: Text(
                        //         "Resend OTP",
                        //         style: TextStyle(
                        //           fontSize: 16,
                        //           fontWeight: FontWeight.w600,
                        //           color: getx.isdarkMode.value
                        //               ? Color.fromARGB(255, 78, 126, 215)
                        //               : Color(0xFF0E2246),
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: 12,
                  right: 12,
                  child: InkWell(
                    onTap: () {
                      getx.isloding.value = true;
                      Navigator.pop(context);
                    },

                    child: Icon(
                      Icons.close,
                      size: 22,
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
