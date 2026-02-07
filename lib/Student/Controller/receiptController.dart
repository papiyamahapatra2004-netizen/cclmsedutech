import 'dart:convert';
import 'dart:io';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:share_plus/share_plus.dart';

class ReceiptController {
  final GetController getx = Get.find<GetController>();

  Future<void> fetchReceiptAndSave(String id) async {
    try {
      final url = Uri.parse('${studenturl}fees/reciept');

      Get.dialog(
        Center(
          child: CircularProgressIndicator(
            color: Theme.of(Get.context!).colorScheme.onTertiary,
          ),
        ),
        barrierDismissible: false,
      );

      final response = await http.post(
        url,
        body: {'fees_id': id},
        headers: {'Authorization': 'Bearer ${UserData.token}'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        String base64String = responseData['file_base64'] ?? '';
        String fileName = responseData['file_name'] ?? '';
        bool statusCheck = responseData['status'] ?? false;

        if (statusCheck && base64String.isNotEmpty) {
          await openPdf(base64String, fileName);
        }
      }
    } catch (e) {
      print('Error: $e');
      Get.snackbar("Error", "Could not fetch receipt");
    }
  }

  Future<void> openPdf(String base64String, String fileName) async {
    try {
      final decodedBytes = base64Decode(base64String);
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$fileName';
      final file = File(filePath);

      if (!await file.parent.exists()) {
        await file.parent.create(recursive: true);
      }

      await file.writeAsBytes(decodedBytes);
      await _openPdfViewer(filePath);
    } catch (e) {
      print('Save Error: $e');
    }
  }

  Future<void> _openPdfViewer(String filePath) async {
    if (await File(filePath).exists()) {
      Get.off(() => PdfViewerScreen(filePath: filePath));
    }
  }
}

// getx.isLoadingReceipt.value
class PdfViewerScreen extends StatelessWidget {
  final String filePath;
  PdfViewerScreen({required this.filePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Receipt',
          style: TextStyle(color: Theme.of(context).colorScheme.onTertiary),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () async {
              final result = await Share.shareXFiles([
                XFile(filePath),
              ], text: 'Here is my fee receipt.');

              if (result.status == ShareResultStatus.success) {
                print('Thank you for sharing!');
              }
            },
          ),
        ],
      ),
      body: PDFView(
        backgroundColor: Theme.of(context).colorScheme.primary,
        filePath: filePath,
        enableSwipe: true,
        swipeHorizontal: false,
        autoSpacing: false,
        pageFling: false,
        onError: (error) {
          print(error.toString());
        },
        onPageError: (page, error) {
          print('$page: ${error.toString()}');
        },
      ),
    );
  }
}
