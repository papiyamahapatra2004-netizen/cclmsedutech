import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showCustomSnackbar(String title, String subtitle, Color color,Icon icon) {
  Get.snackbar(
    title,
    subtitle,
    snackPosition: SnackPosition.TOP,
    backgroundColor: color,
    colorText: Colors.white,
    margin: const EdgeInsets.all(15),
    borderRadius: 15,
    icon: icon,
    shouldIconPulse: false,
    duration: const Duration(seconds: 3),
    isDismissible: true,
    forwardAnimationCurve: Curves.easeOutBack,
    reverseAnimationCurve: Curves.easeIn,
  );
}
