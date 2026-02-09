import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:edutech/Student/Controller/internetCheck.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NetworkController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _streamSubscription;

  var isConnected = true.obs;
  bool _dialogOpen = false;

  @override
  void onInit() {
    super.onInit();
    _checkInitialConnection();
    _streamSubscription = _connectivity.onConnectivityChanged.listen(
      _updateConnectionStatus,
    );
  }

  Future<void> _checkInitialConnection() async {
    List<ConnectivityResult> results = await _connectivity.checkConnectivity();
    _updateConnectionStatus(results);
  }

  void _updateConnectionStatus(List<ConnectivityResult> results) {
    if (results.contains(ConnectivityResult.none)) {
      isConnected.value = false;

      if (!_dialogOpen) {
        _dialogOpen = true;
        Get.dialog(
          const NetworkLostScreen(),
          barrierDismissible: false,
          useSafeArea: false,
        );
      }
    } else {
      isConnected.value = true;

      if (_dialogOpen) {
        _dialogOpen = false;
        Get.back();
      }
    }
  }

  @override
  void onClose() {
    _streamSubscription.cancel();
    super.onClose();
  }
}

class DependencyInjection {
  static void init() {
    Get.put(NetworkController(), permanent: true);
  }
}
