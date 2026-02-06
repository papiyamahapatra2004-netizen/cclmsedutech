import 'package:flutter/material.dart';

class ExamReviewPage extends StatelessWidget {
  const ExamReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data
    final List<Map<String, dynamic>> questions = [
      {
        "id": 1,
        "status": "Correct",
        "question":
            "Which of the following is used to handle side effects in a React functional component?",
        "options": ["useState", "useEffect", "useContext", "useReducer"],
        "selectedIndex": 1,
        "correctIndex": 1,
        "explanation":
            "SQL is the standard language for relational database management systems.",
      },
      {
        "id": 2,
        "status": "Incorrect",
        "question": "What does SQL stand for?",
        "options": [
          "Structured Query Language",
          "Stylish Question Language",
          "Statement Query Language",
          "Standard Query List",
        ],
        "selectedIndex": 2,
        "correctIndex": 0,
        "explanation":
            "SQL is the standard language for relational database management systems.",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back_ios, color: Colors.blue),
        title: const Text(
          "Exam Review",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header Score Section
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Full Stack Development",
                      style: TextStyle(color: Colors.white70),
                    ),
                    Text(
                      "Mid-Term Assessment",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  "85/100",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Scrollable Question List
          Expanded(
            // List view builder
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: questions.length, //Question length
              itemBuilder: (context, index) {
                return QuestionCard(data: questions[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class QuestionCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const QuestionCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    bool isCorrect = data['status'] == "Correct";

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: Colors.grey[200],
                child: Text(
                  "${data['id']}",
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isCorrect ? Icons.check_circle_outline : Icons.cancel_outlined,
                color: isCorrect ? Colors.green : Colors.red,
                size: 18,
              ),
              const SizedBox(width: 4),
              Text(
                data['status'],
                style: TextStyle(
                  color: isCorrect ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            data['question'],
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            data['options'].length,
            (index) => _buildOption(index),
          ),
          // if (data['explanation'] != null) ...[
          //   const SizedBox(height: 16),
          //   Container(
          //     padding: const EdgeInsets.all(12),
          //     decoration: BoxDecoration(
          //       color: Colors.blue[50],
          //       borderRadius: BorderRadius.circular(8),
          //       border: const Border(
          //         left: BorderSide(color: Colors.blue, width: 4),
          //       ),
          //     ),
          //     child: Text(
          //       "EXPLANATION\n${data['explanation']}",
          //       style: const TextStyle(fontSize: 13, color: Colors.blueGrey),
          //     ),
          //   ),
          // ]
        ],
      ),
    );
  }

  Widget _buildOption(int index) {
    bool isUserSelected = index == data['selectedIndex'];
    bool isCorrectOption = index == data['correctIndex'];

    Color borderColor = Colors.grey[200]!;
    Color bgColor = Colors.transparent;
    Widget? trailing;

    if (isCorrectOption) {
      borderColor = Colors.green;
      bgColor = Colors.green.withOpacity(0.05);
      trailing = const Icon(Icons.check_circle, color: Colors.green);
    } else if (isUserSelected && !isCorrectOption) {
      borderColor = Colors.red;
      bgColor = Colors.red.withOpacity(0.05);
      trailing = const Icon(Icons.error_outline, color: Colors.red);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(data['options'][index])),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
