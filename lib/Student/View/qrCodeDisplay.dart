import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

class Qrcodedisplay extends StatefulWidget {
  final String upiId;
  final String instType;
  final String payAmount;

  const Qrcodedisplay({
    super.key,
    required this.upiId,
    required this.instType,
    required this.payAmount,
  });

  @override
  State<Qrcodedisplay> createState() => _QrcodedisplayState();
}

class _QrcodedisplayState extends State<Qrcodedisplay> {
  final GlobalKey qrKey = GlobalKey();
  final getx = Get.find<GetController>();
  String getUPIUrl() {
    return "upi://pay?pa=${widget.upiId}"
        "&pn="
        "&am=${widget.payAmount}"
        "&tn=${widget.instType}"
        "&cu=INR";
  }

  Future<void> shareQr() async {
    try {
      final boundary =
          qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      final Uint8List pngBytes = byteData!.buffer.asUint8List();

      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/upi_qr.png');
      await file.writeAsBytes(pngBytes);

      await Share.shareXFiles([
        XFile(file.path),
      ], text: 'Scan to pay ₹${widget.payAmount}');
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error sharing QR: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    final qrData = getUPIUrl();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: InkWell(onTap: Get.back, child: const Icon(Icons.close)),
        title: Text(
          "QR Payment",
          style: TextStyle(
            color: theme.onTertiary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
              color: theme.primaryContainer,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: InkWell(
                        onTap: shareQr,
                        child: const Icon(
                          Icons.share,
                          size: 30,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ],
                ),

                /// QR CODE
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: RepaintBoundary(
                    key: qrKey,
                    child: Container(
                      height: 280,
                      width: 280,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: QrImageView(
                        data: qrData,
                        version: QrVersions.auto,
                        size: 240,
                      ),
                    ),
                  ),
                ),

                /// Amount
                Text(
                  "₹ ${widget.payAmount}",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: theme.tertiary,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  widget.instType,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: theme.onTertiary,
                  ),
                ),

                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Container(
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: theme.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Center(
                          child: Text(
                            widget.upiId,
                            style: TextStyle(
                              fontSize: 16,
                              color: theme.onTertiary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.copy, color: Colors.blue),
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: widget.upiId),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "UPI ID copied",
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onTertiary,
                                    ),
                                  ),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
