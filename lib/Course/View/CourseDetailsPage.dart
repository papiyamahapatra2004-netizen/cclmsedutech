import 'dart:developer';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:edutech/Student/widget/contactOfficeDialog.dart';

import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

class CourseDetailsPage extends StatefulWidget {
  final dynamic reciveData;
  final int id;
  const CourseDetailsPage({
    super.key,
    required this.reciveData,
    required this.id,
  });

  @override
  State<CourseDetailsPage> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {
  final getx = Get.find<GetController>();
  final corseController = Get.find<Coursecontroller>();
  final formatter = NumberFormat("##,##0");
  late Future<CourseData> _futureCourseDetailsData;
  // String id = id.toString();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _futureCourseDetailsData = corseController.getCourseDetails(
      courseId: widget.id.toString(),
    );
  }

  Future<void> downloadFile(String path) async {
    corseController.isDownloading.value = true;
    corseController.progressString.value = "0%";

    try {
      Directory? dir;

      if (Platform.isAndroid) {
        dir = await getExternalStorageDirectory();
      }

      final savePath = "${dir!.path}/Edutech.pdf";
      final url = "${studentimageurl}${path}";

      Dio dio = Dio();

      await dio.download(
        url,
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            corseController.progressString.value =
                "${(received / total * 100).toStringAsFixed(0)}%";
          }
        },
      );
      Get.defaultDialog(
        title: "Success",
        titleStyle: TextStyle(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onTertiary,
        ),
        content: Column(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 10),
            Text(
              "Download Completed!",
              style: TextStyle(color: Theme.of(context).colorScheme.onTertiary),
            ),
          ],
        ),
        textConfirm: "OPEN",
        confirmTextColor: Theme.of(context).colorScheme.onTertiary,
        buttonColor: Get.theme.colorScheme.primary,
        onConfirm: () {
          Get.back();
          OpenFile.open(savePath);
        },
        textCancel: "CLOSE",
        cancelTextColor: Theme.of(context).colorScheme.onTertiary,
      );
    } catch (e) {
      debugPrint("Download error: $e");
    } finally {
      corseController.isDownloading.value = false;
    }
  }

  void showMyDialogapply(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Text(
              'Contact with office.',
              style: TextStyle(
                fontSize: 20,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () {
                Get.back();
              },
              child: Text(
                "OK",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: getx.isdarkMode.value
            ? Color.fromARGB(255, 2, 0, 1)
            : Color.fromARGB(255, 253, 255, 254),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF22C55E),
                boxShadow: Appcolor.boxShadow,
              ),
              child: CircleAvatar(
                radius: 20,
                // backgroundColor: Colors.transparent,
                child: ClipOval(
                  child: UserData.user!.image == "no image"
                      ? Image.asset(
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          "Assets/images/defaultProfileImg.png",
                        )
                      : Image.network(
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }

                            return Center(
                              child: SizedBox(
                                height: 25,
                                width: 25,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                ),
                              ),
                            );
                          },
                          "$studentimageurl${UserData.user!.image}",
                        ),
                ),
              ),
            ),
          ),
        ],
        centerTitle: true,
        title: Text(
          "Course Details",
          style: TextStyle(
            fontSize: 25,
            color: Theme.of(context).colorScheme.onTertiary,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        // actions: [
        //   IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
        // ],
      ),
      body: FutureBuilder(
        future: _futureCourseDetailsData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                "Something went wrong",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            );
          } else if (!snapshot.hasData) {
            return Center(
              child: Text(
                "No data found",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            );
          }
          final data = snapshot.data!;
          final courseInfo = data.course;
          final syllabusList = data.syllabus;
          final path = courseInfo['syllabus'];

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HERO SECTION
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: getx.isdarkMode.value
                        ? LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF0E1A1F),
                              Color(0xFF13262C),
                              Color(0xFF18352F),
                            ],
                          )
                        : LinearGradient(
                            colors: [Color(0xFF1E3A8A), Color(0xFF1E4FFF)],
                          ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16),
                      Text(
                        "COURSE\n${courseInfo['course_name']}",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        courseInfo['course_code'],
                        // widget.reciveData['course_code'],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          height: 1.3,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Accelerate your career with world-class leadership training.",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      SizedBox(height: 90),
                    ],
                  ),
                ),

                /// INFO CARD
                Transform.translate(
                  offset: const Offset(0, -60),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _InfoItem(
                            icon: Icons.currency_rupee,
                            title: "TOTAL FEES",
                            value: formatter.format(
                              double.parse(courseInfo['total_fees'].toString()),
                            ),
                          ),
                          _VerticalDivider(),
                          _InfoItem(
                            icon: Icons.calendar_month,
                            title: "DURATION",
                            value: courseInfo['duration'],
                          ),
                          _VerticalDivider(),
                          _InfoItem(
                            icon: Icons.people,
                            title: "FREQUENCY",
                            value: "3 Days/Wk",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                /// COURSE OVERVIEW
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SectionTitle("COURSE OVERVIEW"),
                      SizedBox(height: 8),
                      syllabusList.length > 0
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  syllabusList[0]['title'],
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  syllabusList[0]['description'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.6,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                ),
                              ],
                            )
                          : SizedBox(
                              height: 60,
                              child: Center(
                                child: Text(
                                  "No syllabus available",
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                /// ENROLL BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF062A4E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        showMyDialogapply(context);
                      },
                      child: Text(
                        "ENROLL NOW  →",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                /// SYLLABUS
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: widget.reciveData['total_lessons'] == 0
                      ? Center(
                          child: Text(
                            "No lesson available",
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: syllabusList[0]['theories'].length,
                          itemBuilder: (context, index) {
                            final data = widget.reciveData['lessons'][index];
                            return Theme(
                              data: Theme.of(
                                context,
                              ).copyWith(dividerColor: Colors.transparent),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 3,
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Obx(
                                    () => ExpansionTile(
                                      key: Key(
                                        index.toString() +
                                            (corseController
                                                        .selectedIndex
                                                        .value ==
                                                    index)
                                                .toString(),
                                      ),
                                      initiallyExpanded:
                                          index ==
                                          corseController.selectedIndex.value,
                                      onExpansionChanged: (bool isExpanded) {
                                        if (isExpanded) {
                                          corseController.selectedIndex.value =
                                              index;
                                        } else {
                                          corseController.selectedIndex.value =
                                              -1;
                                        }
                                      },
                                      backgroundColor: Theme.of(
                                        context,
                                      ).colorScheme.primaryContainer,
                                      collapsedBackgroundColor: Theme.of(
                                        context,
                                      ).colorScheme.primaryContainer,
                                      iconColor: Theme.of(
                                        context,
                                      ).colorScheme.onTertiary,
                                      collapsedIconColor: Theme.of(
                                        context,
                                      ).colorScheme.onTertiary,
                                      collapsedShape:
                                          const ContinuousRectangleBorder(
                                            side: BorderSide(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(20),
                                            ),
                                          ),
                                      shape: const ContinuousRectangleBorder(
                                        side: BorderSide(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(20),
                                        ),
                                      ),
                                      leading: CircleAvatar(
                                        radius: 16,
                                        backgroundColor: Theme.of(
                                          context,
                                        ).colorScheme.surfaceDim,
                                        child: Text(data['lesson_no']),
                                      ),
                                      title: Text(
                                        "Module ${index + 1}",
                                        style: TextStyle(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onTertiary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      children: [
                                        Container(
                                          color: const Color.fromARGB(
                                            107,
                                            230,
                                            230,
                                            230,
                                          ),
                                          padding: EdgeInsets.only(
                                            top: 10,
                                            bottom: 10,
                                          ),
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemCount:
                                                syllabusList[0]['theories'][index]['lesson_count'],
                                            itemBuilder: (context, indexx) {
                                              return Container(
                                                margin: EdgeInsets.only(
                                                  left: 10,
                                                  right: 10,
                                                  bottom: 5,
                                                ),
                                                // margin: EdgeInsets.symmetric(
                                                //   vertical: 5,
                                                //   horizontal: 10,
                                                // ),
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 10,
                                                  horizontal: 5,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .primaryContainer,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 20,
                                                        vertical: 4,
                                                      ),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.check_circle,
                                                        size: 20,
                                                        color: Color.fromARGB(
                                                          255,
                                                          145,
                                                          221,
                                                          74,
                                                        ),
                                                      ),
                                                      SizedBox(width: 3),
                                                      Text(
                                                        syllabusList[0]['theories'][index]['lessons'][indexx]['lesson_title'],
                                                        style: TextStyle(
                                                          color:
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .onTertiary,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),

                /// BOTTOM CTA
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF062A4E),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Need more info?",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Get the full curriculum PDF",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Obx(() {
                          // syllabus
                          if (corseController.isDownloading.value) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 25,
                                  width: 25,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "Downloading... ${corseController.progressString.value}",
                                  style: TextStyle(
                                    // color: Theme.of(
                                    //   context,
                                    // ).colorScheme.onTertiary,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF9BE11D),
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                downloadFile(path);
                              },
                              icon: const Icon(Icons.download),
                              label: const Text("SYLLABUS"),
                            );
                          }
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// ================= SMALL WIDGETS =================

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 22),
        const SizedBox(height: 6),
        Text(
          title,
          style: TextStyle(
            fontSize: 11,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(height: 40, width: 1, color: Colors.grey.shade300);
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 4, height: 18, color: Color(0xFF9BE11D)),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
      ],
    );
  }
}

// ignore: unused_element
class _SyllabusCollapsed extends StatelessWidget {
  final String index;
  final String title;

  const _SyllabusCollapsed(this.index, this.title);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Theme.of(context).colorScheme.surfaceDim,
            child: Text(index),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down),
        ],
      ),
    );
  }
}
