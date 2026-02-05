import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SyllabusView extends StatelessWidget {
  const SyllabusView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1019),
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(
          "Current syllabus",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              _buildSectionHeader("MODULE 1: FOUNDATIONS", "4 Lessons"),
              _buildLessonCard(
                "Introduction to modern ES6+",
                "12 mins",
                status: LessonStatus.completed,

                context,
                "1",
              ),
              _buildLessonCard(
                "DOM Manipulation Masterclass",
                "24 mins",
                status: LessonStatus.completed,
                context,
                "2",
              ),

              const SizedBox(height: 20),
              _buildSectionHeader("MODULE 2: REACT FUNDAMENTALS", "6 Lessons"),
              _buildLessonCard(
                "Introduction to React Hooks",
                "15 mins • Now Playing",
                status: LessonStatus.playing,
                context,
                "",
              ),
              _buildLessonCard(
                "Custom Hooks & Optimization",
                "18 mins",
                status: LessonStatus.unlocked,
                context,
                "",
              ),
              _buildLessonCard(
                "Context API vs Redux",
                "32 mins",
                status: LessonStatus.locked,
                context,
                "",
              ),

              const SizedBox(height: 20),
              _buildSectionHeader("MODULE 3: ADVANCED PATTERNS", "5 Lessons"),
              _buildLessonCard(
                "Server Side Rendering",
                "45 mins",
                status: LessonStatus.locked,
                context,
                "",
              ),
              const SizedBox(height: 100),
            ],
          ),
        ],
      ),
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
                color: Colors.white,
                // color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              "CCLMS Edutech",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                //color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
          ],
        ),
        Stack(
          children: [
            const CircleAvatar(
              radius: 22,
              // backgroundColor: Color(0xffE9F7EF),
              child: Icon(Icons.person, color: Colors.green),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(
                radius: 7,
                backgroundColor: Colors.red,
                child: const Text(
                  "2",
                  style: TextStyle(fontSize: 9, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String count) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          Text(
            count,
            style: const TextStyle(color: Colors.white38, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonCard(
    String title,
    String subtitle,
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
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: status == LessonStatus.playing
            ? Border.all(color: Colors.greenAccent.withOpacity(0.3))
            : null,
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
                    color: textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ],
            ),
          ),
          Icon(
            status == LessonStatus.locked
                ? Icons.lock_outline
                : Icons.more_vert,
            color: Colors.white24,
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
