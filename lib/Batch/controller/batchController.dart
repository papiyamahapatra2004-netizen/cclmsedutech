import 'dart:convert';
import 'dart:io';

import 'package:edutech/Batch/model/batchModel.dart';
import 'package:edutech/url.dart';
import 'package:http/io_client.dart';

class Batchcontroller {
  Future fetchBatchDetails(String token) async {
    final client = IOClient(
      HttpClient()
        ..badCertificateCallback =
            (X509Certificate cert, String host, int port) => true,
    );

    final url = Uri.parse('${studenturl}batch');

    final response = await client.get(
      url,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return BatchLearning.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to fetch fees');
    }
  }
}
