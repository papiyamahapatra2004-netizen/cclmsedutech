import 'package:flutter/material.dart';

class AutoSubmitDialog extends StatelessWidget {
  final VoidCallback onGoHome;

  const AutoSubmitDialog({super.key, required this.onGoHome});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 20,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // --- 1. Timer Icon (Warning/Time Up Color) ---
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFFF9800).withOpacity(0.15), // Light Orange
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.timer_off_rounded, // স্টপওয়াচ বা টাইম অফ আইকন
                color: Color(0xFFEF6C00), // Dark Orange
                size: 45,
              ),
            ),
            
            const SizedBox(height: 20),

            // --- 2. Title ---
            const Text(
              "Time's Up!",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Color(0xFFEF6C00),
              ),
            ),
            
            const SizedBox(height: 10),

            // --- 3. Description ---
            Text(
              "Your exam duration has ended.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "We are automatically submitting your answers. Please wait...",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 25),

            // --- 4. Loading Indicator (Submitting effect) ---
            const SizedBox(
              height: 25,
              width: 25,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: Color(0xFFEF6C00),
              ),
            ),
            
            const SizedBox(height: 25),

            // --- 5. Action Button ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // ডায়ালগ বন্ধ করবে
                  onGoHome(); // আপনার দেওয়া ফাংশন কল করবে
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF6C00), // Orange Theme
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 5,
                  shadowColor: const Color(0xFFEF6C00).withOpacity(0.4),
                ),
                child: const Text(
                  "GO TO DASHBOARD",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Animation Function (Void) ---
void showAutoSubmitAnimation(BuildContext context, VoidCallback onDashboardRedirect) {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Auto Submit",
    transitionDuration: const Duration(milliseconds: 500),
    pageBuilder: (ctx, anim1, anim2) => const SizedBox(),
    transitionBuilder: (ctx, anim1, anim2, child) {
      
      // Scale + Fade Animation
      return ScaleTransition(
        scale: CurvedAnimation(
          parent: anim1,
          curve: Curves.elasticOut,
        ),
        child: FadeTransition(
          opacity: anim1,
          child: AutoSubmitDialog(onGoHome: onDashboardRedirect),
        ),
      );
    },
  );
}
