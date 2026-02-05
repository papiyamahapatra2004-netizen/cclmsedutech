import 'package:edutech/Student/View/examScreen.dart';
import 'package:flutter/material.dart';

class Internalexamresult extends StatefulWidget {
  const Internalexamresult({super.key});

  @override
  State<Internalexamresult> createState() => _InternalexamresultState();
}

class _InternalexamresultState extends State<Internalexamresult> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                children: [
                  const Icon(Icons.arrow_back_ios, size: 18),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "INSTITUTIONAL RECORD",
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 1.4,
                          color: Theme.of(context).colorScheme.onTertiary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Internal Assessment",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 28),

              /// SUBJECT
              Text(
                "CURRENT SUBJECT",
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.4,
                  color: Theme.of(context).colorScheme.onTertiary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Advanced Algorithms & Data\nStructures",
                style: TextStyle(
                  fontSize: 22,
                  height: 1.3,
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),

              const SizedBox(height: 20),

              /// SCORE CARDS
              Row(
                children: [
                  _scoreCard("INTERNAL TOTAL", "92", "/100"),
                  const SizedBox(width: 12),
                  _scoreCard("CLASS RANK", "05", "/60", highlight: true),
                ],
              ),

              const SizedBox(height: 28),

              /// PERFORMANCE
              Text(
                "PERFORMANCE BREAKDOWN",
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.4,
                  color: Theme.of(context).colorScheme.onTertiary,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),

              _performanceCard(
                title: "Theory Assessment",
                score: "46.5",
                total: "50",
                subtitle: "MID-TERMS & QUIZZES • 50% WEIGHT",
                progress: 0.93,
                footer: "Mid-term: 36.5/40    Quiz: 10/10",
              ),

              const SizedBox(height: 14),

              _performanceCard(
                title: "Practical Evaluation",
                score: "36.5",
                total: "40",
                subtitle: "LAB WORK & PROJECTS • 40% WEIGHT",
                progress: 0.91,
                footer: "Lab: 18.5/20    Project: 18/20",
              ),

              const SizedBox(height: 14),

              _performanceCard(
                title: "Class Participation",
                score: "9.0",
                total: "10",
                subtitle: "ATTENDANCE & ENGAGEMENT • 10% WEIGHT",
                progress: 0.9,
                footer: "Attendance: 5/5    Seminar: 4/5",
              ),

              const SizedBox(height: 24),

              /// FEEDBACK CARD
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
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
                    const Text(
                      "PROFESSOR’S NARRATIVE FEEDBACK",
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.3,
                        color: Color(0xFF7CFF00),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "“Outstanding performance throughout the internal assessment phase. Your understanding of complexity analysis and graph algorithms is exceptional. Continued focus on dynamic programming will ensure a perfect score in the final theory exam. Your contribution during practical lab sessions has also been exemplary.”",
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: Color(0xFF7CFF00),
                          child: Icon(Icons.person, color: Colors.black),
                        ),
                        SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Dr. Arthur Sterling",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              "Senior Faculty • CS Department",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Center(
                child: Column(
                  children: const [
                    Text(
                      "CCLMS EDUTECH OFFICIAL",
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "DOCUMENT ID: AS-2024-992-INT",
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _scoreCard(
    String title,
    String value,
    String suffix, {
    bool highlight = false,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: highlight ? Colors.black : Colors.transparent,
            width: 1.4,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.2,
                color: Theme.of(context).colorScheme.onTertiary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      fontSize: 28,
                      color: Theme.of(context).colorScheme.onTertiary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(
                    text: suffix,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _performanceCard({
    required String title,
    required String score,
    required String total,
    required String subtitle,
    required double progress,
    required String footer,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: score,
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.onTertiary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: " / $total",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              letterSpacing: 1.2,
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: const Color(0xFFEAEAEA),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF7CFF00)),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            footer,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
