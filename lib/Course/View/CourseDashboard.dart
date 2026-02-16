import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:edutech/Course/View/CourseDetailsPage.dart';
import 'package:edutech/Course/View/currentCourse.dart';
import 'package:edutech/Course/controller/courseController.dart';
import 'package:edutech/Course/model/courseModel.dart';
import 'package:edutech/core/User_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:edutech/url.dart';
import 'package:edutech/util/Theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CourseDashboard extends StatefulWidget {
  const CourseDashboard({super.key});

  @override
  State<CourseDashboard> createState() => _CourseDashboardState();
}

class _CourseDashboardState extends State<CourseDashboard> {
  //  SEARCH CONTROLLER
  final TextEditingController _searchController = TextEditingController();
  final courseController = Get.find<Coursecontroller>();
  final getx = Get.find<GetController>();
  late Future<CourseModel> _futureCourseData;
  late Map<String, dynamic> current_course;
  late List<dynamic> all_courses;

  @override
  void dispose() {
    _searchController.dispose();
    courseController.searchItems("");
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _futureCourseData = courseController.fetchData("");
    filteredCourses = allCourses;
  }

  final List<String> allCourses = [
    "Mastering Fintech UI",
    "Quantum Algorithms",
    "UI/UX Design Fundamentals",
    "Data Structures in C++",
  ];

  List<String> filteredCourses = [];

  void onSearch(String value) {
    setState(() {
      filteredCourses = allCourses
          .where((e) => e.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  // void openCourseSearchDialog() {
  //   Get.dialog(
  //     Dialog(
  //       insetPadding: const EdgeInsets.all(16),
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  //       child: Container(
  //         padding: const EdgeInsets.symmetric(vertical: 10),
  //         height: 500,
  //         child: Column(
  //           children: [
  //             Padding(
  //               padding: const EdgeInsets.all(12),
  //               child: TextField(
  //                 style: TextStyle(
  //                   color: Theme.of(context).colorScheme.onTertiary,
  //                 ),
  //                 cursorColor: Theme.of(context).colorScheme.onTertiary,
  //                 autofocus: true,
  //                 onChanged: (value) => courseController.searchItems(value),
  //                 decoration: InputDecoration(
  //                   hintText: "Search course or lesson...",
  //                   prefixIcon: Icon(
  //                     Icons.search,
  //                     color: Theme.of(context).colorScheme.onTertiary,
  //                   ),
  //                   fillColor: Theme.of(context).colorScheme.primaryContainer,
  //                   filled: true,
  //                   border: OutlineInputBorder(
  //                     borderSide: BorderSide(
  //                       color: Theme.of(context).colorScheme.onTertiary,
  //                     ),
  //                     borderRadius: BorderRadius.circular(15),
  //                   ),
  //                   enabledBorder: OutlineInputBorder(
  //                     borderSide: BorderSide(
  //                       color: Theme.of(context).colorScheme.onTertiary,
  //                     ),
  //                     borderRadius: BorderRadius.circular(15),
  //                   ),
  //                   focusedBorder: OutlineInputBorder(
  //                     borderSide: BorderSide(color: Colors.blue),
  //                     borderRadius: BorderRadius.circular(15),
  //                   ),
  //                 ),
  //               ),
  //             ),
  //             const Divider(),
  //             Expanded(
  //               child: Obx(() {
  //                 if (courseController.filteredSearchList.isEmpty) {
  //                   return const Center(child: Text("No results found"));
  //                 }
  //                 return ListView.builder(
  //                   itemCount: courseController.filteredSearchList.length,
  //                   itemBuilder: (context, index) {
  //                     final item = courseController.filteredSearchList[index];
  //                     bool isCourse = item['type'] == "Course";
  //                     return Card(
  //                       margin: const EdgeInsets.symmetric(
  //                         horizontal: 12,
  //                         vertical: 6,
  //                       ),
  //                       child: ListTile(
  //                         leading: Icon(
  //                           isCourse ? Icons.book : Icons.play_lesson_outlined,
  //                           color: isCourse ? Colors.amber : Colors.green,
  //                         ),
  //                         title: Text(
  //                           item['title'],
  //                           style: const TextStyle(fontWeight: FontWeight.bold),
  //                         ),
  //                         subtitle: Text(item['subtitle']),
  //                         onTap: () {
  //                           Get.back(); // close dialog
  //                           Get.to(
  //                             () => CourseDetailsPage(
  //                               reciveData: item['data'],
  //                               id: item['data']['id'],
  //                             ),
  //                           );
  //                         },
  //                       ),
  //                     );
  //                   },
  //                 );
  //               }),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: theme.surface,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: header(),
        leadingWidth: 30,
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
      body: FutureBuilder<CourseModel>(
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
          //log(current_course['theories'].length.toString());
          all_courses = data.allCourses;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                searchBar(),
                Obx(() {
                  if (courseController.isSearching.value) {
                    return searchResultList();
                  } else {
                    return dashboardContent();
                  }
                }),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget dashboardContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 18),
        section("Current Course"),
        const SizedBox(height: 14),
        dailyGoal(),
        // const SizedBox(height: 22),
        // stats(),
        const SizedBox(height: 26),
        section("Recommended for You"),
        const SizedBox(height: 14),
        recommended(),
        // const SizedBox(height: 26),
        // section("Suggested Workshops"),
        // const SizedBox(height: 14),
        // workshop(),
        // const SizedBox(height: 26),
        // section("Recent Lessons"),
        // const SizedBox(height: 14),
        // lesson(
        //   title: "UI/UX Design Fundamentals",
        //   author: "SARAH JENKINS",
        //   progress: "45% Completed",
        // ),
        // const SizedBox(height: 12),
        // lesson(
        //   title: "Data Structures in C++",
        //   author: "DR. AMIT VERMA",
        //   progress: "12% Completed",
        // ),
        const SizedBox(height: 70),
      ],
    );
  }

  Widget header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ACADEMIC PORTAL",
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.2,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              "CCLMS Edutech",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Widget stats() {
  //   return Row(
  //     children: [
  //       statCard("04", "ENROLLED COURSES", Icons.menu_book),
  //       const SizedBox(width: 14),
  //       statCard("02", "CERTIFICATES", Icons.emoji_events),
  //     ],
  //   );
  // }

  Widget searchResultList() {
    if (courseController.filteredSearchList.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.only(top: 40),
          child: Text("No courses or lessons found."),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: courseController.filteredSearchList.length,
      itemBuilder: (context, index) {
        final item = courseController.filteredSearchList[index];

        return Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Icon(Icons.play_lesson_outlined, color: Colors.green),
            title: Text(
              item['title'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            subtitle: Text(
              item['subtitle'],
              style: TextStyle(color: Theme.of(context).colorScheme.scrim),
            ),
            onTap: () {
              Get.to(
                () => CourseDetailsPage(
                  reciveData: item['data'],
                  id: item['data']['id'],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget searchBar() {
    return TextField(
      controller: _searchController,
      cursorColor: Theme.of(context).colorScheme.onTertiary,
      style: TextStyle(color: Theme.of(context).colorScheme.onTertiary),
      onChanged: (value) => courseController.searchItems(value),

      decoration: InputDecoration(
        fillColor: Theme.of(context).colorScheme.primaryContainer,
        filled: true,
        prefixIcon: Icon(
          Icons.search,
          color: Theme.of(context).colorScheme.onTertiary,
        ),
        hintText: "Search courses, lessons...",
        hintStyle: TextStyle(color: Colors.grey.shade600),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onTertiary,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onTertiary,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.circular(15),
        ),
        suffixIcon: Obx(
          () => courseController.isSearching.value
              ? IconButton(
                  icon: Icon(Icons.cancel, color: Colors.grey),
                  onPressed: () {
                    _searchController.clear();
                    courseController.searchItems(""); // Reset search
                  },
                )
              : SizedBox.shrink(),
        ),
      ),
    );
  }

  // DAILY GOAL
  Widget dailyGoal() {
    return GestureDetector(
      onTap: () {
        Get.to(() => SyllabusView());
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF123B33), Color(0xFF0B1A18)],
          ),
          borderRadius: BorderRadius.circular(18),
          border: BoxBorder.all(color: Color.fromARGB(255, 34, 78, 58)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Color.fromARGB(255, 12, 32, 27),
                      ),
                      child: Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Text(
                          current_course['course_name'],
                          style: TextStyle(
                            color: Color.fromARGB(255, 34, 197, 94),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.schedule, color: Colors.grey, size: 18),
                    SizedBox(width: 5),
                    Text(
                      "${current_course['duration']} Months",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: 300,
              child: Text(
                current_course['course_code'],
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),

            Text(
              (current_course['syllabus'] != null &&
                      current_course['syllabus'].isNotEmpty)
                  ? current_course['syllabus'][0]['description']
                  : "No syllabus available",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Theme.of(context).colorScheme.scrim),
            ),

            SizedBox(height: 10),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Column(
            //       children: [
            //         Row(
            //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           children: [
            //             Column(
            //               children: [
            //                 Text("data", style: TextStyle(color: Colors.white)),
            //               ],
            //             ),
            //             Column(
            //               children: [
            //                 Text("data", style: TextStyle(color: Colors.white)),
            //               ],
            //             ),
            //           ],
            //         ),
            //       ],
            //     ),
            //     Column(
            //       children: [
            //         GestureDetector(
            //           onTap: () {

            //           },
            //           child: Container(
            //             padding: EdgeInsets.all(15),
            //             decoration: BoxDecoration(
            //               color: Color.fromARGB(255, 33, 197, 96),
            //               borderRadius: BorderRadius.circular(10),
            //             ),
            //             child: Icon(
            //               Icons.arrow_forward_ios,
            //               size: 20,
            //               color: Colors.white,
            //             ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget statCard(String count, String label, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(height: 14),
            Text(
              count,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  //  SECTION TITLE
  Widget section(String title, {String action = ""}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
      ],
    );
  }

  //recommended
  Widget recommended() {
    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: all_courses.length,
        itemBuilder: (context, index) {
          final data = all_courses[index];
          return GestureDetector(
            onTap: () {
              Get.to(
                () => CourseDetailsPage(reciveData: data, id: index + 1),
                transition: Transition.rightToLeft,
              );
            },
            child: courseCard(
              data['course_code'],
              "Total lessons ${all_courses[index]['total_lessons']}",
              index,
            ),
          );
        },
      ),
    );
  }

  Widget courseCard(String title, String subtitle, int index) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
        boxShadow: Appcolor.boxShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 110,
            decoration: BoxDecoration(
              color: Colors.black,
              // image: DecorationImage(
              //   image:
              //       (all_courses[index]['thumbnail'] == null ||
              //           all_courses[index]['thumbnail'].isBlank)
              //       ? const AssetImage('Assets/images/courseImage.png')
              //       : CachedNetworkImageProvider(
              //           all_courses[index]['thumbnail'],
              //         ),

              //   fit: BoxFit.cover,
              // ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
            ),

            child:
                (all_courses[index]['thumbnail'] == null ||
                    all_courses[index]['thumbnail'].isBlank)
                ? ClipRRect(
                    borderRadius: BorderRadiusGeometry.vertical(
                      top: Radius.circular(18),
                    ),
                    child: Image.asset(
                      'Assets/images/courseImage.png',
                      fit: BoxFit.cover,
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadiusGeometry.vertical(
                      top: Radius.circular(18),
                    ),
                    child: Image.network(
                      all_courses[index]['thumbnail'],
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
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => ClipRRect(
                        borderRadius: BorderRadiusGeometry.vertical(
                          top: Radius.circular(18),
                        ),
                        child: Image.asset(
                          'Assets/images/courseImage.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //  WORKSHOP
  Widget workshop() {
    return Container(
      padding: const EdgeInsets.all(18),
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
            : LinearGradient(colors: [Color(0xFF1E3A8A), Color(0xFF1E4FFF)]),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "UPCOMING",
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Industry Expert Workshop: AI Ethics",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Learn the future of responsible AI with lead designers.",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Oct 24, 2023 • 05:00 PM",
                style: TextStyle(color: Colors.white),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {},
                child: const Text("Register Now"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  //  LESSON
  Widget lesson({
    required String title,
    required String author,
    required String progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Text("E1", style: TextStyle(color: Colors.white)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(author, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 6),
                Text(progress, style: const TextStyle(color: Colors.blue)),
              ],
            ),
          ),
          const Icon(Icons.play_circle_fill, color: Colors.blue, size: 30),
        ],
      ),
    );
  }
}
