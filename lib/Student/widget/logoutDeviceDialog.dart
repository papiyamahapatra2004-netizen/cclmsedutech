import 'dart:developer';

import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';

// --- 1. The Dialog Widget ---
class EmailOtpLogoutDialog extends StatelessWidget {
  final String email;
  final VoidCallback onSendOtp;

  const EmailOtpLogoutDialog({
    super.key,
    required this.email,
    required this.onSendOtp,
  });

  @override
  Widget build(BuildContext context) {
    final getx = Get.find<GetController>();
    getx.isloding.value = false;
    return PopScope(
      canPop: false,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceBright,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 25,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF5C6BC0),
                      Color(0xFF3949AB),
                    ], // Indigo Gradient
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mark_email_unread_rounded,
                  color: Colors.white,
                  size: 40,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Secure Logout",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: getx.isdarkMode.value
                      ? Colors.white
                      : Color(0xFF283593), // Dark Indigo
                ),
              ),

              const SizedBox(height: 10),

              // --- 3. Description ---
              Text(
                "To complete the logout process, we need to verify it's you.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.blueGrey),
              ),

              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 15,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primaryContainer, // Light Indigo BG
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFC5CAE9)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.email_outlined,
                      size: 18,
                      color: getx.isdarkMode.value
                          ? Colors.white
                          : Color(0xFF3949AB),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        email,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: getx.isdarkMode.value
                              ? Colors.white
                              : Color(0xFF283593),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              const Text(
                "An OTP will be sent to this address.",
                style: TextStyle(fontSize: 12, color: Colors.blueGrey),
              ),

              const SizedBox(height: 25),

              // --- 5. Action Buttons ---
              Row(
                children: [
                  // Cancel Button
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onTertiary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Send OTP Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        onSendOtp();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: getx.isdarkMode.value
                            ? Color(0xFF22C55E)
                            : Color(0xFF3949AB),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 3,
                      ),
                      child: Obx(
                        () => getx.deviceLoader.value
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                "SEND OTP",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showLogoutOtpConfirmation(
  BuildContext context,
  String userEmail,
  VoidCallback onConfirm,
) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Logout OTP",
    transitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (ctx, anim1, anim2) => const SizedBox(),
    transitionBuilder: (ctx, anim1, anim2, child) {
      return ScaleTransition(
        scale: CurvedAnimation(parent: anim1, curve: Curves.easeOutBack),
        child: FadeTransition(
          opacity: anim1,
          child: EmailOtpLogoutDialog(email: userEmail, onSendOtp: onConfirm),
        ),
      );
    },
  );
}
