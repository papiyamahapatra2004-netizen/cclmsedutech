import 'package:edutech/Student/View/Student_main_layout.dart';
import 'package:edutech/Student/widget/examScreenWiget/examScreenWidgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class AutoSubmitDialog extends StatefulWidget {
  final VoidCallback onGoHome;
  final totalQuestion;
  final examId;

  const AutoSubmitDialog({
    super.key,
    required this.onGoHome,
    required this.totalQuestion,
    required this.examId,
  });

  @override
  State<AutoSubmitDialog> createState() => _AutoSubmitDialogState();
}

class _AutoSubmitDialogState extends State<AutoSubmitDialog> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void callInitFun() async {
    submitExamDialog(context, widget.totalQuestion, widget.examId);
  }

  @override
  Widget build(BuildContext context) {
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
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(
                    0xFFFF9800,
                  ).withOpacity(0.15), // Light Orange
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.timer_off_rounded,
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
              Obx(
                () => getx.loadingFlag.value
                    ? SizedBox(
                        height: 25,
                        width: 25,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: Color(0xFFEF6C00),
                        ),
                      )
                    : SizedBox(),
              ),

              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.offAll(() => StudentMainLayout());
                    widget.onGoHome();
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
      ),
    );
  }
}

// --- Animation Function (Void) ---
void showAutoSubmitAnimation(
  BuildContext context,
  VoidCallback onDashboardRedirect,
  totalQuestion,
  examId,
) {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Auto Submit",
    transitionDuration: const Duration(milliseconds: 500),
    pageBuilder: (ctx, anim1, anim2) => const SizedBox(),
    transitionBuilder: (ctx, anim1, anim2, child) {
      // Scale + Fade Animation
      return ScaleTransition(
        scale: CurvedAnimation(parent: anim1, curve: Curves.elasticOut),
        child: FadeTransition(
          opacity: anim1,
          child: AutoSubmitDialog(
            onGoHome: onDashboardRedirect,
            totalQuestion: totalQuestion,
            examId: examId,
          ),
        ),
      );
    },
  );
}
