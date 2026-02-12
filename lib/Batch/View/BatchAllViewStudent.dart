import 'package:cached_network_image/cached_network_image.dart';
import 'package:edutech/Batch/controller/batchController.dart';
import 'package:edutech/Batch/model/batchModel.dart';
import 'package:edutech/Student/View/examportal.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AllBatchesPage extends StatefulWidget {
  final String token;
  const AllBatchesPage({super.key, required this.token});

  @override
  State<AllBatchesPage> createState() => _AllBatchesPageState();
}

final getx = Get.find<GetController>();

class _AllBatchesPageState extends State<AllBatchesPage> {
  final Color bgWhite = Color.fromARGB(255, 250, 255, 252);
  final Color darkText = Color(0xFF0F172A);
  final Color chipDark = Color(0xFF0B1220);
  final Color chipLight = Color(0xFFF1F5F9);
  final Color accentGreen = Color.fromARGB(255, 109, 198, 20);
  final Color greyText = Color(0xFF64748B);
  final Color cardShadow = Color(0x14000000);
  int selectedTab = 0;

  late Future<BatchLearning> batchDetailsFetch;

  String formatTime(String value) {
    try {
      final parsedTime = DateFormat("HH:mm:ss").parse(value);

      final formattedTime = DateFormat("hh:mm a").format(parsedTime);

      return formattedTime;
    } catch (e) {
      print("Error formatting time: $e");
      return value;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    call();
    super.initState();
  }

  Future<void> call() async {
    try {
      BatchLearning batchDetailsFetch = await Batchcontroller()
          .fetchBatchDetails(widget.token);

      // print(UserData.token);
      print("API success");
      print(batchDetailsFetch);
    } catch (e) {
      print("API error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: bgWhite,

      /// APP BAR
      appBar: AppBar(
        elevation: 0,
        // backgroundColor: bgWhite,
        surfaceTintColor: getx.isdarkMode.value
            ? Color.fromARGB(255, 2, 0, 1)
            : const Color(0xFFF8FAFC),
        title: Text(
          "All Batches",
          style: TextStyle(
            color: Theme.of(context).colorScheme.onTertiary,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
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
      ),

      /// BODY
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        SizedBox(width: 16),
                        _tab("All", 0),
                        // SizedBox(width: 20),
                        _tab("Ongoing", 1),
                        // SizedBox(width: 20),
                        _tab("Upcoming", 2),
                        // SizedBox(width: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            FutureBuilder(
              future: Batchcontroller().fetchBatchDetails(widget.token),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return SizedBox(
                    height: 600,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error fetching fees:\n${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                } else if (snapshot.hasData) {
                  final batchData = snapshot.data!;
                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),

                        /// ACTIVE HEADER
                        if (selectedTab == 0) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Active Enrollment",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                ),
                              ),
                              Text(
                                "IN PROGRESS",
                                style: TextStyle(
                                  fontSize: 11,
                                  letterSpacing: 1,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onTertiary,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          Container(
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: Appcolor.boxShadow,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 155,
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(22),
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(22),
                                    ),
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        batchData
                                                        .currentBatchLearning
                                                        .course
                                                        .thumbnail !=
                                                    null &&
                                                batchData
                                                    .currentBatchLearning
                                                    .course
                                                    .thumbnail!
                                                    .isNotEmpty
                                            ? CachedNetworkImage(
                                                imageUrl: batchData
                                                    .currentBatchLearning
                                                    .course
                                                    .thumbnail!,
                                                fit: BoxFit.cover,

                                                placeholder: (context, url) => Center(
                                                  child: SizedBox(
                                                    height: 25,
                                                    width: 25,
                                                    child:
                                                        CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                          color:
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .onTertiary,
                                                        ),
                                                  ),
                                                ),

                                                errorWidget:
                                                    (
                                                      context,
                                                      url,
                                                      error,
                                                    ) => Image.asset(
                                                      "Assets/images/courseImage.avif",
                                                      fit: BoxFit.cover,
                                                    ),
                                              )
                                            : Image.asset(
                                                "Assets/images/courseImage.avif",
                                                fit: BoxFit.cover,
                                              ),

                                        Container(
                                          decoration: const BoxDecoration(
                                            gradient: LinearGradient(
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                              colors: [
                                                Color(0x66E7BBA8),
                                                Color(0x998A5A52),
                                              ],
                                            ),
                                          ),
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.all(14),
                                          child: Align(
                                            alignment: Alignment.bottomLeft,
                                            child: Text(
                                              "CURRENT BATCH",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 16),

                                /// CONTENT
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              UserData.user!.courseName,
                                              softWrap: true,
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w700,
                                                color: Theme.of(
                                                  context,
                                                ).colorScheme.onTertiary,
                                              ),
                                            ),
                                          ),

                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: accentGreen,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              "CURRENT BATCH",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: 6),
                                      Text(
                                        "👤 ${batchData.currentBatchLearning.batch.teacher}",
                                        style: TextStyle(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onTertiary,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.calendar_today,
                                            size: 16,
                                            color: accentGreen,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            batchData
                                                            .currentBatchLearning
                                                            .batch
                                                            .weekday !=
                                                        null &&
                                                    batchData
                                                        .currentBatchLearning
                                                        .batch
                                                        .weekday!
                                                        .isNotEmpty
                                                ? "${batchData.currentBatchLearning.batch.weekday}"
                                                : "",
                                            style: TextStyle(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onTertiary,
                                            ),
                                          ),
                                          SizedBox(width: 16),
                                          Icon(
                                            Icons.access_time,
                                            size: 16,
                                            color: accentGreen,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            formatTime(
                                              batchData
                                                  .currentBatchLearning
                                                  .batch
                                                  .startTime,
                                            ),
                                            style: TextStyle(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onTertiary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 16),

                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "ACTIVE LESSON",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onTertiary,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        "Lesson no ${batchData.currentBatchLearning.currentLesson?.lessonNo ?? "-"} : ${batchData.currentBatchLearning.currentLesson?.lessonTitle ?? "No lesson"}",
                                        style: TextStyle(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onTertiary,
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: LinearProgressIndicator(
                                          value: (() {
                                            final currentLessonNo =
                                                int.tryParse(
                                                  batchData
                                                          .currentBatchLearning
                                                          .currentLesson
                                                          ?.lessonNo
                                                          ?.toString() ??
                                                      '0',
                                                ) ??
                                                0;

                                            final totalLessons =
                                                batchData
                                                    .currentBatchLearning
                                                    .totalLessons ??
                                                0;

                                            if (totalLessons <= 0) return 0.0;

                                            return (currentLessonNo /
                                                    totalLessons)
                                                .clamp(0.0, 1.0);
                                          })(),
                                          minHeight: 8,
                                          backgroundColor: chipLight,
                                          color: accentGreen,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 30),

                                /// CTA
                                // Padding(
                                //   padding: const EdgeInsets.all(18.0),
                                //   child: Container(
                                //     decoration: BoxDecoration(
                                //       color: const Color.fromARGB(
                                //         38,
                                //         76,
                                //         175,
                                //         79,
                                //       ),
                                //       borderRadius: BorderRadius.circular(10),
                                //       border: Border.all(
                                //         color: Colors.green,
                                //         width: 1,
                                //       ),
                                //     ),
                                //     child: Center(
                                //       child: Padding(
                                //         padding: const EdgeInsets.all(10.0),
                                //         child: Row(
                                //           mainAxisSize: MainAxisSize.min,
                                //           children: [
                                //             Text(
                                //               "Contiune Learning",
                                //               style: GoogleFonts.poppins(
                                //                 color: Theme.of(
                                //                   context,
                                //                 ).colorScheme.onTertiary,
                                //                 fontWeight: FontWeight.w500,
                                //               ),
                                //             ),
                                //           ],
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),

                          SizedBox(height: 28),

                          Text(
                            "Other Batches",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // _otherBatch(
                          //   title: "Mobile App Masterclass",
                          //   teacher: "Dr. Elena Rodriguez",

                          //   lessonNo: "Lesson 05: Flutter Widgets",
                          //   lesson: "",
                          //   weekDay:"",
                          //   time: "Sat, Sun • 10:00 AM",
                          // ),
                          (batchData.otherBatchesLearning.isEmpty)
                              ? Center(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 20),
                                    child: Text(
                                      "No Other Batches Found",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onTertiary,
                                      ),
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount:
                                      batchData.otherBatchesLearning.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final batchOther =
                                        batchData.otherBatchesLearning[index];

                                    return _otherBatch(
                                      coursename:
                                          batchOther.batch.batchname ?? "N/A",
                                      teacher:
                                          batchOther.batch.teacher ??
                                          "Edutech faculty",
                                      lessonNo:
                                          "Lesson ${batchOther.currentLesson?.lessonNo ?? 'N/A'} : ",
                                      lesson:
                                          batchOther
                                              .currentLesson
                                              ?.lessonTitle ??
                                          "",
                                      weekDay: batchOther.batch.weekday,
                                      time:
                                          "${formatTime(batchOther.batch.startTime)} - ${formatTime(batchOther.batch.endTime)}",
                                      thumbnail:
                                          batchOther.course.thumbnail ?? "",
                                    );
                                  },
                                ),
                        ],

                        if (selectedTab == 1) ...[
                          batchData.otherBatchesLearning.isEmpty
                              ? SizedBox(
                                  height: 600,
                                  child: Center(
                                    child: Text(
                                      "No available",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onTertiary,
                                      ),
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount:
                                      batchData.otherBatchesLearning.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final batchOther =
                                        batchData.otherBatchesLearning[index];

                                    DateTime
                                    otherBatchStartDateTime = DateTime.parse(
                                      "${batchOther.batch.startDate} ${batchOther.batch.startTime}",
                                    );
                                    DateTime
                                    otherBatchEndDateTime = DateTime.parse(
                                      "${batchOther.batch.endDate} ${batchOther.batch.endTime}",
                                    );

                                    DateTime today = DateTime.now();

                                    bool conditionMet =
                                        (otherBatchStartDateTime.isBefore(
                                              today,
                                            ) ||
                                            otherBatchStartDateTime
                                                .isAtSameMomentAs(today)) &&
                                        (otherBatchEndDateTime.isAfter(today) ||
                                            otherBatchEndDateTime
                                                .isAtSameMomentAs(today));

                                    return conditionMet
                                        ? _otherBatch(
                                            coursename:
                                                batchOther.batch.batchname ??
                                                "N/A",
                                            teacher:
                                                batchOther.batch.teacher ??
                                                "Edutech faculty",
                                            lessonNo:
                                                "Lesson ${batchOther.currentLesson?.lessonNo ?? '-'} : ",
                                            lesson:
                                                batchOther
                                                    .currentLesson
                                                    ?.lessonTitle ??
                                                "-",
                                            weekDay: batchOther.batch.weekday,
                                            time:
                                                "${formatTime(batchOther.batch.startTime)} - ${formatTime(batchOther.batch.endTime)} ",
                                            thumbnail:
                                                batchOther.course.thumbnail ??
                                                "",
                                          )
                                        : SizedBox.shrink();
                                  },
                                ),
                        ],

                        if (selectedTab == 2) ...[
                          batchData.otherBatchesLearning.isEmpty
                              ? SizedBox(
                                  height: 600,
                                  child: Center(
                                    child: Text(
                                      "No available",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onTertiary,
                                      ),
                                    ),
                                  ),
                                )
                              : Builder(
                                  builder: (context) {
                                    // Filter out future batches only
                                    final futureBatches = batchData
                                        .otherBatchesLearning
                                        .where((batchOther) {
                                          DateTime
                                          otherBatchStartDateTime = DateTime.parse(
                                            "${batchOther.batch.startDate} ${batchOther.batch.startTime}",
                                          );
                                          DateTime today = DateTime.now();
                                          return otherBatchStartDateTime
                                              .isAfter(today);
                                        })
                                        .toList();

                                    // If no future batches found
                                    if (futureBatches.isEmpty) {
                                      return SizedBox(
                                        height: 600,
                                        child: Center(
                                          child: Text(
                                            "No available",
                                            style: TextStyle(
                                              fontSize: 18,
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onTertiary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }

                                    // If there are future batches, display them
                                    return ListView.builder(
                                      itemCount: futureBatches.length,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        final batchOther = futureBatches[index];

                                        return _otherBatch(
                                          coursename:
                                              batchOther.batch.batchname ??
                                              "N/A",
                                          teacher:
                                              batchOther.batch.teacher ??
                                              "Edutech faculty",
                                          lessonNo:
                                              "Lesson ${batchOther.currentLesson?.lessonNo ?? '-'} : ",
                                          lesson:
                                              batchOther
                                                  .currentLesson
                                                  ?.lessonTitle ??
                                              "-",
                                          weekDay: batchOther.batch.weekday,
                                          time:
                                              "${formatTime(batchOther.batch.startTime)} - ${formatTime(batchOther.batch.endTime)} ",
                                          thumbnail:
                                              batchOther.course.thumbnail ?? "",
                                        );
                                      },
                                    );
                                  },
                                ),
                        ],
                      ],
                    ),
                  );
                } else {
                  return const Center(child: Text('No fees data available'));
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(String text, int index) {
    final bool active = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: active
              ? Colors.blue
              : Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: active
                ? Colors.white
                : Theme.of(context).colorScheme.onTertiary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _otherBatch({
    required String coursename,
    required String teacher,
    required String lesson,
    required String time,
    required String weekDay,
    required String lessonNo,
    required String thumbnail,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: cardShadow, blurRadius: 14)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      thumbnail.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: thumbnail,
                              fit: BoxFit.cover,

                              placeholder: (context, url) => Center(
                                child: SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onTertiary,
                                  ),
                                ),
                              ),

                              errorWidget: (context, url, error) => Image.asset(
                                "Assets/images/courseImage.avif",
                                fit: BoxFit.cover,
                              ),
                            )
                          : Image.asset(
                              "Assets/images/courseImage.avif",
                              fit: BoxFit.cover,
                            ),

                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0x66E7BBA8), Color(0x998A5A52)],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      coursename,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "👤 $teacher",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "CURRENT LESSON",
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          lessonNo,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lesson,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.access_time, size: 18),
              SizedBox(width: 5),
              Text(
                time,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
              Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}
