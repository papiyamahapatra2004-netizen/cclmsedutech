import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

void wellcomeScreen(BuildContext context) async {
  Timer? timer;
  final prefs = await SharedPreferences.getInstance();
  prefs.setBool("isWealcomeScreenShow", true);
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Welcome",
    barrierColor: Colors.black.withOpacity(0.5),
    transitionDuration: const Duration(milliseconds: 600),
    pageBuilder: (ctx, anim1, anim2) {
      timer = Timer(const Duration(seconds: 4), () {
        if (ctx.mounted) {
          Navigator.of(ctx, rootNavigator: true).pop();
        }
      });

      return PopScope(
        onPopInvokedWithResult: (didPop, result) {
          timer?.cancel();
        },
        child: FadeTransition(
          opacity: anim1,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              color: Colors.black.withOpacity(0.2),
              child: Scaffold(
                backgroundColor: Colors.transparent,
                body: Center(
                  child: ScaleTransition(
                    scale: CurvedAnimation(
                      parent: anim1,
                      curve: Curves.elasticOut,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Lottie.asset(
                          'Assets/images/Welcome.json',
                          width: MediaQuery.of(context).size.width * 0.75,
                          repeat: false,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
