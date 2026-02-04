
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllBatchesPage extends StatefulWidget {
  const AllBatchesPage({super.key});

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
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new),
        ),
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
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xff7ED957), width: 2),
                image: const DecorationImage(
                  image: NetworkImage("https://i.pravatar.cc/150"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),

      /// BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),

            /// FILTER TABS
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _tab("All", true),
                  _tab("Ongoing", false),
                  _tab("Upcoming", false),
                  _tab("History", false),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// ACTIVE HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Active Enrollment",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                Text(
                  "IN PROGRESS",
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// ACTIVE CARD
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: cardShadow,
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// GRADIENT IMAGE
                  Container(
                    height: 155,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(22),
                      ),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFE7BBA8), Color(0xFF8A5A52)],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: accentGreen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "CURRENT BATCH",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// CONTENT
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Advanced UI/UX Systems",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "👤 Dr. Sarah Jenkins",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 16,
                              color: accentGreen,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "Mon, Wed, Fri",
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onTertiary,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Icon(
                              Icons.access_time,
                              size: 16,
                              color: accentGreen,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "06:00 PM EST",
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onTertiary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// PROGRESS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "ACTIVE LESSON",
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Lesson 14: Design Tokens",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: 0.65,
                            minHeight: 8,
                            backgroundColor: chipLight,
                            color: accentGreen,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// CTA
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.bookmark_border,
                          color: Colors.black,
                        ),
                        label: const Text(
                          "Continue Learning",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accentGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text(
              "Other Batches",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),

            const SizedBox(height: 16),

            _otherBatch(
              title: "Fullstack Engineering",
              teacher: "Prof. Michael Chen",
              lesson: "Lesson 08: API Architecture",
              time: "Tue, Thu • 08:00 PM",
            ),

            _otherBatch(
              title: "Mobile App Masterclass",
              teacher: "Dr. Elena Rodriguez",
              lesson: "Lesson 05: Flutter Widgets",
              time: "Sat, Sun • 10:00 AM",
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(String text, bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: active
            ? Colors.green.withValues(alpha: 0.4)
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
    );
  }

  Widget _otherBatch({
    required String title,
    required String teacher,
    required String lesson,
    required String time,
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
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE7BBA8), Color(0xFF8A5A52)],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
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
                    Text(
                      lesson,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                time,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
              Spacer(),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: chipDark,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Join Now",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
