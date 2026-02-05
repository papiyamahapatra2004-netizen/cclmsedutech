import 'dart:convert';
import 'dart:io';

import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Student/Model/feesModel.dart';
import 'package:get/get.dart';
import 'package:http/io_client.dart';
import 'package:url_launcher/url_launcher.dart';

class Feescontroller {
  Future<StudentFees> fetchStudentFees(String token) async {
    final client = IOClient(
      HttpClient()
        ..badCertificateCallback =
            (X509Certificate cert, String host, int port) => true,
    );

    final url = Uri.parse(
      'https://cclmsit.com/CCLMSEdutech_ERP/public/api/students/fees',
    );

    final response = await client.get(
      url,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return StudentFees.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to fetch fees');
    }
  }

  // =============url=======
  void openPdfInDrive(String pdfUrl) async {
  final driveUrl = "https://drive.google.com/viewerng/viewer?embedded=true&url=$pdfUrl";
  final uri = Uri.parse(driveUrl);

  try {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      print("Could not launch PDF in Drive");
    }
  } catch (e) {
    print("Error launching PDF: $e");
  }
}
void searchFeesHistory(String value) {
   getx. searchText.value = value;
   getx. checkSearch.value = value.isNotEmpty;
  }

  List<PaidFee> filteredPaidFees(List<PaidFee> allFees) {
    if (getx.searchText.value.isEmpty) return allFees;

    final query = getx.searchText.value.toLowerCase();

    return allFees.where((paid) {
      final amountStr = paid.payable_amount.toString();
      return paid.feesType.toLowerCase().contains(query) ||
          paid.feesDate.toLowerCase().contains(query) ||
          amountStr.contains(query) ||
          paid.paidBy.toLowerCase().contains(query);
    }).toList();
  }

}
