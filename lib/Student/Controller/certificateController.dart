import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class CertificateController {
  Future<Map<String, dynamic>> certificateDataFetch(String id) async {
    try {
      final certUrl = Uri.parse('${studenturl}certificate');
      final batchUrl = Uri.parse('${studenturl}batch');
      log(UserData.token.toString());
      // log(id);

      // Fetch certificate data
      final certResponse = await http.post(
        certUrl,
        headers: {'Authorization': 'Bearer ${UserData.token}'},
        body: {'student_id': id},
      );

      // Fetch batch/course data
      final batchResponse = await http.get(
        batchUrl,
        headers: {'Authorization': 'Bearer ${UserData.token}'},
      );

      if (certResponse.statusCode != 200) {
        throw Exception('Failed to fetch certificate  data');
      }
      if (batchResponse.statusCode != 200) {
        throw Exception('Failed to fetchcourse data');
      }

      final certData = json.decode(certResponse.body);
      final batchData = json.decode(batchResponse.body);

      final courseData = batchData['current_batch_learning']?['course'] ?? {};
      final String courseThumbnail = courseData['thumbnail'] ?? '';
      final String courseTitle = courseData['title'] ?? 'N/A';

      return {
        'base64': certData['file_base64'] ?? '',
        'fileName': certData['file_name'] ?? '',
        'status': certData['status'] ?? false,
        'grade': certData['grade'] ?? 'N/A',
        'passfail': certData['passfail'] ?? '',
        'courseThumbnail': courseThumbnail,
        'courseTitle': courseTitle,
      };
    } catch (e) {
      rethrow;
    }
  }

  Future<void> downloadCertificateDio(
    BuildContext context,
    String base64Data,
    String fileName,
  ) async {
    if (base64Data.isEmpty) {
      Get.snackbar(
        "Error",
        "No certificate available to download.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final bytes = base64Decode(base64Data);

      Directory dir = Platform.isAndroid
          ? (await getExternalStorageDirectory())!
          : await getApplicationDocumentsDirectory();

      final savePath = "${dir.path}/$fileName.pdf";

      final file = File(savePath);
      await file.writeAsBytes(bytes);

      await OpenFile.open(savePath);
    } catch (e) {
      debugPrint("Error downloading certificate: $e");
      Get.snackbar(
        "Error",
        "Failed to download certificate.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> shareCertificate(String base64Data, String fileName) async {
    if (base64Data.isEmpty) return;

    try {
      final bytes = base64Decode(base64Data);

      // Get directory to save temporarily
      Directory dir = await getTemporaryDirectory();
      final filePath = "${dir.path}/$fileName.pdf";

      // Write bytes to file
      final file = File(filePath);
      await file.writeAsBytes(bytes);

      // Share the file
      await Share.shareXFiles([XFile(filePath)], text: "My Certificate");
    } catch (e) {
      print("Error sharing certificate: $e");
    }
  }
}
