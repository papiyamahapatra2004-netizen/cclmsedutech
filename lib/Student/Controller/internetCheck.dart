import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NetworkLostScreen extends StatefulWidget {
  const NetworkLostScreen({super.key});

  @override
  State<NetworkLostScreen> createState() => _NetworkLostScreenState();
}

class _NetworkLostScreenState extends State<NetworkLostScreen> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Lottie.asset(
                  'Assets/images/NoInternet.json',
                  width: 300,
                  height: 300,
                  fit: BoxFit.contain,
                  repeat: true,
                ),
              ),

              const SizedBox(height: 50),

              Text(
                "Whoops!",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "No internet connection found.\n Check your connection.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 60),

              // SizedBox(
              //   width: double.infinity,
              //   height: 55,
              //   child: ElevatedButton(
              //     onPressed: () {},
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: Colors.blueAccent,
              //       foregroundColor: Colors.white,
              //       elevation: 0,
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(16),
              //       ),
              //     ),
              //     child: const Text(
              //       "Try Again",
              //       style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
