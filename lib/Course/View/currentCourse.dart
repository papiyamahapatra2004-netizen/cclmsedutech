import 'package:edutech/Batch/View/BatchAllViewStudent.dart';
import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SyllabusView extends StatefulWidget {
  const SyllabusView({super.key});

  @override
  State<SyllabusView> createState() => _SyllabusViewState();
}

class _SyllabusViewState extends State<SyllabusView> {
  late Future<CourseModel> _futureCourseData;
  final Controller = Get.find<Coursecontroller>();
  late Map<String, dynamic> current_course;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _futureCourseData = Controller.fetchData("");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF22C55E),
              ),
              child: CircleAvatar(
                radius: 20,
                backgroundImage: UserData.user!.image == "no image"
                    ? AssetImage("Assets/images/defaultProfileImg.png")
                    : NetworkImage("$studentimageurl${UserData.user!.image}"),
              ),
            ),
          ),
        ],
        elevation: 0,
        title: Text(
          "Current syllabus",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _futureCourseData,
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
          current_course = data.currentCourse;

          final theory = current_course['theories'];
          if (theory.isEmpty || theory == null) {
            return Center(
              child: Text(
                "No syllabus available",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            );
          }
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: theory.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final lessons = theory[index]['lessons'];
                  return Column(
                    children: [
                      _buildSectionHeader(
                        "Module ${index + 1}",
                        "${theory[index]['total_lessons']} Lessons",
                      ),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: lessons.length,
                        shrinkWrap: true,
                        itemBuilder: (context, indexx) {
                          return _buildLessonCard(
                            lessons[indexx]['lesson_title'],

                            status: LessonStatus.completed,
                            context,
                            (indexx + 1).toString(),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, String count) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onTertiary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          Text(
            count,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onTertiary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonCard(
    String title,
    BuildContext context,
    String number, {
    required LessonStatus status,
  }) {
    Color cardColor = status == LessonStatus.playing
        ? const Color(0xFF0F2D1F)
        : const Color(0xFF1A1F2B);
    Color textColor = status == LessonStatus.playing
        ? Colors.greenAccent
        : Colors.white;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: getx.isdarkMode.value
            ? cardColor
            : Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Row(
        children: [
          _buildLeadingIcon(status, context, number),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    // color: textColor,
                    color: getx.isdarkMode.value
                        ? textColor
                        : Theme.of(context).colorScheme.onTertiary,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeadingIcon(
    LessonStatus status,
    BuildContext context,
    String number,
  ) {
    if (status == LessonStatus.completed) {
      return CircleAvatar(
        backgroundColor: Colors.greenAccent,
        radius: 14,
        child: Text(
          "$number",
          style: TextStyle(color: Theme.of(context).colorScheme.onTertiary),
        ),
      );
    } else if (status == LessonStatus.playing) {
      return const CircleAvatar(
        backgroundColor: Colors.greenAccent,
        radius: 20,
        child: Icon(Icons.play_arrow, color: Colors.white),
      );
    } else if (status == LessonStatus.locked) {
      return CircleAvatar(
        backgroundColor: Colors.white.withOpacity(0.05),
        radius: 18,
        child: const Icon(Icons.lock, size: 16, color: Colors.white24),
      );
    }
    return CircleAvatar(
      backgroundColor: Colors.white.withOpacity(0.1),
      radius: 18,
      child: const Icon(Icons.play_arrow, size: 16, color: Colors.white60),
    );
  }
}

enum LessonStatus { completed, playing, unlocked, locked }
