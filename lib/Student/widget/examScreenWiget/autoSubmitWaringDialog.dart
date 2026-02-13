import 'package:edutech/Student/View/Student_main_layout.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ViolationSubmitDialog extends StatelessWidget {
  final VoidCallback onRedirect;

  const ViolationSubmitDialog({super.key, required this.onRedirect});

  @override
  Widget build(BuildContext context) {
    final getx = Get.find<GetController>();
    return PopScope(
      canPop: false,
      child: Dialog(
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
                    colors: [Colors.red.shade400, Colors.red.shade700],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.gpp_bad_rounded,
                  color: Colors.white,
                  size: 40,
                ),
              ),

              const SizedBox(height: 25),

              // --- 2. Title ---
              const Text(
                "Exam Terminated",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFFC62828), // Dark Red
                ),
              ),

              const SizedBox(height: 10),

              // --- 3. Warning Count Badge ---
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Text(
                  "VIOLATION LIMIT: 3/3",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade800,
                    letterSpacing: 1,
                  ),
                ),
              ),

              const SizedBox(height: 15),
              Text(
                "Suspicious activity was detected multiple times.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "As per the anti-cheating protocol, your exam has been automatically submitted based on your last recorded answers.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 10),
              Obx(
                () => getx.loadingFlag.value
                    ? CircularProgressIndicator(color: Colors.red)
                    : SizedBox(),
              ),
              const SizedBox(height: 10),
              // --- 5. Action Button ---
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.offAll(() => StudentMainLayout());
                    onRedirect();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC62828), // Red
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 4,
                    shadowColor: Colors.red.withOpacity(0.4),
                  ),
                  child: const Text(
                    "RETURN TO Exam Portal",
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
      ),
    );
  }
}

void showViolationSubmitDialog(BuildContext context, VoidCallback onExitExam) {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Violation Submit",
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (ctx, anim1, anim2) => const SizedBox(),
    transitionBuilder: (ctx, anim1, anim2, child) {
      return ScaleTransition(
        scale: CurvedAnimation(parent: anim1, curve: Curves.easeOutBack),
        child: FadeTransition(
          opacity: anim1,
          child: ViolationSubmitDialog(onRedirect: onExitExam),
        ),
      );
    },
  );
}
