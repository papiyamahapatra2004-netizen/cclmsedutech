import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showCustomSnackbar({
  required String title,
  required String subtitle,
  required Color backgroundColor,
  required IconData icon,
}) {
  Get.snackbar(
    // Title & Message (Passed empty here to use custom Text widgets below for control)
    "",
    "",
    
    // Layout & Position
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    borderRadius: 15,
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
    
    // Colors & Styling
    backgroundColor: backgroundColor,
    colorText: Colors.white,
    
    // Animation
    forwardAnimationCurve: Curves.easeOutBack,
    reverseAnimationCurve: Curves.easeIn,
    duration: const Duration(seconds: 3),
    isDismissible: true,
    
    // Shadow (Softer, more "floating" look)
    boxShadows: [
      BoxShadow(
        color: backgroundColor.withOpacity(0.4), // Shadow matches the bg color
        blurRadius: 15,
        offset: const Offset(0, 6),
        spreadRadius: 2,
      ),
    ],

    // Icon Design (Glassmorphism effect)
    icon: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2), // Glass effect
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 24,
      ),
    ),

    // Custom Title Text
    titleText: Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700, // Bolder for hierarchy
        color: Colors.white,
        letterSpacing: 0.5,
      ),
    ),

    // Custom Message Text
    messageText: Padding(
      padding: const EdgeInsets.only(top: 4.0), // Spacing between title and msg
      child: Text(
        subtitle,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Colors.white.withOpacity(0.9),
          height: 1.3, // Better readability
        ),
      ),
    ),
  );
}