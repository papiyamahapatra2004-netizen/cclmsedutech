import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:edutech/Batch/model/batchModel.dart';
import 'package:edutech/Student/Controller/certificateController.dart';
import 'package:edutech/Student/Model/User.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';

class CertificateScreen extends StatefulWidget {
  const CertificateScreen({super.key});

  @override
  State<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends State<CertificateScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xFFF5F9FF),
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text(
          "Certificate",
          style: TextStyle(
            color: Theme.of(context).colorScheme.onTertiary,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
        // backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: CertificateController().certificateDataFetch(
          UserData.user!.id.toString(),
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return Center(
              child: Text(
                'No certificate data found',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            );
          }

          final data = snapshot.data!;
          final courseThumbnail = data['courseThumbnail'] as String;
          final courseTitle = data['courseTitle'] as String;
          final gradeFinal = data['grade'] as String;
          final passfail = data['passfail'] as String;

          return SingleChildScrollView(
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 500),
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF8CF400),
                          ),
                          child: CircleAvatar(
                            radius: 50,
                            child: ClipOval(
                              child: UserData.user!.image == "no image"
                                  ? Image.asset(
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                      "Assets/images/defaultProfileImg.png",
                                    )
                                  : CachedNetworkImage(
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                      imageUrl:
                                          "$studentimageurl${UserData.user!.image}",

                                      placeholder: (context, url) => Center(
                                        child: SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onTertiary,
                                          ),
                                        ),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Image.asset(
                                            "Assets/images/defaultProfileImg.png",

                                            fit: BoxFit.cover,
                                          ),
                                    ),
                            ),
                          ),
                        ),
                        Container(
                          height: 15,
                          width: 15,
                          margin: EdgeInsets.only(bottom: 6),
                          decoration: const BoxDecoration(
                            color: Color(0xFF22C55E),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      UserData.user!.stdName,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                    Text(
                      "Batch: ${UserData.user!.batchName}",
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // --- Certificate Card ---
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                            child:
                                (courseThumbnail != null &&
                                    courseThumbnail.isNotEmpty)
                                ? Image.network(
                                    courseThumbnail,
                                    fit: BoxFit.cover,
                                    height: 200,
                                    width: double.infinity,

                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                          if (loadingProgress == null) {
                                            return child;
                                          }

                                          return Container(
                                            height: 200,
                                            child: Center(
                                              child: SizedBox(
                                                height: 30,
                                                width: 30,
                                                child:
                                                    CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                      color: Theme.of(
                                                        context,
                                                      ).colorScheme.onTertiary,
                                                    ),
                                              ),
                                            ),
                                          );
                                        },

                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        height: 200,
                                        color: Colors.grey[200],
                                        child: const Icon(
                                          Icons.broken_image,
                                          size: 50,
                                          color: Colors.grey,
                                        ),
                                      );
                                    },
                                  )
                                : Image.asset(
                                    'Assets/images/courseImage.avif',
                                    fit: BoxFit.cover,
                                    height: 200,
                                    width: double.infinity,
                                  ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "COURSE NAME ",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  UserData.user!.courseName,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                ),
                                Divider(height: 30),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Final Assessment",
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            "Grade : ${gradeFinal}",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    data['status'] != 'true'
                                        ? Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: passfail != 'pass'
                                                  ? Colors.green.shade100
                                                  : Colors.red.shade100,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              passfail != 'pass'
                                                  ? "PASSED"
                                                  : "FAILED",
                                              style: TextStyle(
                                                color: passfail != 'pass'
                                                    ? Colors.green
                                                    : Colors.red,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          )
                                        : SizedBox(),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),

                    // --- Buttons ---
                    data['status'] != 'true'
                        ? _buildButton(
                            Icons.download,
                            "DOWNLOAD CERTIFICATE",
                            Colors.blue,
                            Colors.white,
                            onPressed: () {
                              final base64Data = data['base64'] as String;
                              final fileName =
                                  data['fileName'] as String? ?? 'certificate';
                              CertificateController().downloadCertificateDio(
                                context,
                                base64Data,
                                fileName,
                              );
                            },
                          )
                        : SizedBox.shrink(),
                    const SizedBox(height: 15),
                    data['status'] != 'true'
                        ? _buildButton(
                            Icons.share_outlined,
                            "SHARE CERTIFICATE",
                            Colors.white,
                            Colors.blue,
                            isOutlined: true,
                            onPressed: () {
                              final base64Data = data['base64'] as String;
                              final fileName =
                                  data['fileName'] as String? ?? 'certificate';
                              CertificateController().shareCertificate(
                                base64Data,
                                fileName,
                              );
                            },
                          )
                        : SizedBox.shrink(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Refactored button helper for cleaner code
  Widget _buildButton(
    IconData icon,
    String label,
    Color bg,
    Color text, {
    bool isOutlined = false,
    VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: isOutlined
          ? OutlinedButton.icon(
              onPressed: onPressed,
              icon: Icon(icon, color: text),
              label: Text(label, style: TextStyle(color: text)),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: text),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            )
          : ElevatedButton.icon(
              onPressed: onPressed, // ✅ Fixed here
              icon: Icon(icon, color: text),
              label: Text(label, style: TextStyle(color: text)),
              style: ElevatedButton.styleFrom(
                backgroundColor: bg,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
    );
  }
}
