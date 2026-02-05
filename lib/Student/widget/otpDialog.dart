// import 'dart:developer';

// import 'package:edutech/Student/View/studentpasswordchange.dart';
// import 'package:edutech/Student/widget/snakebar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pinput/pinput.dart';
// // ============ OTP Dialog =============

// Future<dynamic> otpDialog(BuildContext context, String otpdata) {
//   final otpverify = TextEditingController();
//   // ======= OTP Boxes theme ========
//   final defaultPinTheme = PinTheme(
//     width: 56,
//     height: 56,
//     textStyle: TextStyle(
//       fontSize: 20,
//       color: Color.fromRGBO(30, 60, 87, 1),
//       fontWeight: FontWeight.w600,
//     ),
//     decoration: BoxDecoration(
//       border: Border.all(color: Colors.black),
//       borderRadius: BorderRadius.circular(20),
//     ),
//   );

//   final focusedPinTheme = defaultPinTheme.copyDecorationWith(
//     border: Border.all(color: Color.fromRGBO(114, 178, 238, 1)),
//     borderRadius: BorderRadius.circular(8),
//   );

//   final submittedPinTheme = defaultPinTheme.copyWith(
//     decoration: defaultPinTheme.decoration!.copyWith(
//       color: Color.fromRGBO(234, 239, 243, 1),
//     ),
//   );
//   final GlobalKey<FormState> otpKey = GlobalKey<FormState>();
//   return showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (context) {
//       return SingleChildScrollView(
//         child: Center(
//           child: Dialog(
//             backgroundColor: Colors.transparent,
//             insetPadding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Stack(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(22),
//                   ),
//                   child: Form(
//                     key: otpKey,
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Container(
//                           width: 90,
//                           height: 90,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: const Color(0xFFE5EEF4),
//                           ),
//                           child: Center(
//                             child: const Icon(
//                               Icons.mail_outline_outlined,
//                               size: 40,
//                               color: Color(0xFF0E2246),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 28),

//                         const Text(
//                           "Verify OTP",
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: 26,
//                             fontWeight: FontWeight.w700,
//                             color: Color(0xFF0E2246),
//                             height: 1.3,
//                             fontFamily: "Serif",
//                           ),
//                         ),
//                         SizedBox(height: 5),
//                         const Text(
//                           "Enter the 4-digit code sent to your\nregistered email",
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             color: Color(0xFF0E2246),
//                             height: 1.3,
//                             fontFamily: "Serif",
//                           ),
//                         ),

//                         const SizedBox(height: 18),

//                         Pinput(
//                           controller: otpverify,
//                           defaultPinTheme: defaultPinTheme,
//                           focusedPinTheme: focusedPinTheme,
//                           submittedPinTheme: submittedPinTheme,
//                           validator: (s) {
//                             if (s == null || s.length != 4) {
//                               return 'Please enter a valid 4-digit OTP';
//                             }
//                             return null;
//                           },
//                           pinputAutovalidateMode:
//                               PinputAutovalidateMode.onSubmit,
//                         ),

//                         const SizedBox(height: 28),

//                         SizedBox(
//                           width: double.infinity,
//                           height: 52,
//                           child: ElevatedButton(
//                             style: ElevatedButton.styleFrom(
//                               foregroundColor: Colors.white,
//                               backgroundColor: const Color(0xff015697),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                               ),
//                               elevation: 0,
//                             ),
//                             onPressed: () {
//                               if (otpverify.text == otpdata) {
//                                 showCustomSnackbar(
//                                   'Successfully',
//                                   "OTP verify successfully",
//                                   Colors.green,
//                                   Icon(Icons.verified_user_outlined),
//                                 );
//                                 Get.to(() => Confirempassword());
//                               } else {
//                                 showCustomSnackbar(
//                                   'Error',
//                                   "OTP not valid",
//                                   Colors.red,
//                                   Icon(Icons.verified_user_outlined),
//                                 );
//                               }

//                               if(otpverify.text==)

//                               if (isValid) {
//                                 log(otpKey.currentContext.);
//                               //   // showCustomSnackbar(
//                               //   //   'Successfully',
//                               //   //   "OTP verify successfully",
//                               //   //   Colors.green,
//                               //   //   Icon(Icons.verified_user_outlined),
//                               //   // );
//                               //   // Navigator.pop(context);
//                               // } else {
//                                 showCustomSnackbar(
//                                   'Error',
//                                   "OTP not valid",
//                                   Colors.red,
//                                   Icon(Icons.verified_user_outlined),
//                                 );
//                               }
//                             },

//                             child: const Text(
//                               "Submit OTP",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 18),

//                         Row(
//                           children: [
//                             Text("Didn't receive the code?"),
//                             TextButton(
//                               onPressed: () {
//                                 // Code to resend OTP
//                               },

//                               child: const Text(
//                                 "Resend OTP",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xFF0E2246),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 Positioned(
//                   top: 12,
//                   right: 12,
//                   child: InkWell(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },

//                     child: const Icon(
//                       Icons.close,
//                       size: 22,
//                       color: Color(0xFF0E2246),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }
