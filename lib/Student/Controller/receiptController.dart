import 'dart:convert';
import 'dart:io';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';

class ReceiptController {
  final GetController getx = Get.find<GetController>();

  Future<void> fetchReceiptAndSave(String id) async {
    Get.dialog(
      Center(
        child: CircularProgressIndicator(
          color: Theme.of(Get.context!).colorScheme.onTertiary,
        ),
      ),
      barrierDismissible: false,
    );

    try {
      final url = Uri.parse('${studenturl}fees/reciept');

      final response = await http.post(
        url,
        body: {'fees_id': id},
        headers: {'Authorization': 'Bearer ${UserData.token}'},
      );

      // Always hide loading after response
      Get.back();

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        String base64String = responseData['file_base64'] ?? '';
        String fileName = responseData['file_name'] ?? '';
        bool statusCheck = responseData['status'] ?? false;

        if (statusCheck && base64String.isNotEmpty) {
          await openPdfDio(base64String, fileName);
        } else {
          Get.snackbar(
            "Error",
            "Receipt not available.",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar(
          "Error",
          "Failed to fetch receipt.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.back(); // Close loading if error occurs
      debugPrint('Error: $e');
      Get.snackbar(
        "Error",
        "Could not fetch receipt.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> openPdfDio(String base64String, String fileName) async {
    if (base64String.isEmpty) {
      Get.snackbar(
        "Error",
        "No receipt available to download.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final bytes = base64Decode(base64String);

      Directory dir = Platform.isAndroid
          ? (await getExternalStorageDirectory())!
          : await getApplicationDocumentsDirectory();

      final savePath = "${dir.path}/$fileName.pdf";

      final file = File(savePath);
      await file.writeAsBytes(bytes);

      await OpenFile.open(savePath);
    } catch (e) {
      debugPrint("Error opening receipt: $e");
      Get.snackbar(
        "Error",
        "Failed to open receipt.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
