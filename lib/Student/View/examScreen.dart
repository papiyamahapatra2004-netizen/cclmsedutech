import 'dart:async';
import 'dart:developer';

import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/widget/examScreenWidgets.dart';
import 'package:edutech/core/ExamQuestion_data.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ExamScreen extends StatefulWidget {
  final examData;
  const ExamScreen({super.key, required this.examData});

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

final getx = Get.find<GetController>();
final GlobalKey<ScaffoldState> _drawerKey = GlobalKey<ScaffoldState>();
final List questionAndOption = [
  {
    "question":
        "Which feature in Microsoft Word allows you to maintain consistent formatting throughout a large document by applying a set of predefined styles?",
    "options": [
      {"A": "Format Painter tool"},
      {"B": "Style Gallery and Themes"},
      {"C": "AutoCorrect settings"},
      {"D": "Track Changes and Reviewing"},
    ],
  },
  {
    "question":
        "Which option in Microsoft Word is used to check spelling and grammar errors in a document?",
    "options": [
      {"A": "Word Count"},
      {"B": "Spelling & Grammar"},
      {"C": "Track Changes"},
      {"D": "Thesaurus"},
    ],
  },
  {
    "question":
        "Which feature allows you to see edits made by different users in a shared Word document?",
    "options": [
      {"A": "Comments"},
      {"B": "Track Changes"},
      {"C": "Compare Documents"},
      {"D": "AutoSave"},
    ],
  },
  {
    "question":
        "Which tool in Microsoft Word helps you quickly apply formatting from one part of a document to another?",
    "options": [
      {"A": "Themes"},
      {"B": "Format Painter"},
      {"C": "Styles Pane"},
      {"D": "Find and Replace"},
    ],
  },
  {
    "question":
        "Which feature is used to automatically generate a table of contents in Microsoft Word?",
    "options": [
      {"A": "Index"},
      {"B": "Styles"},
      {"C": "Table of Contents"},
      {"D": "References"},
    ],
  },
  {
    "question":
        "Which tab in Microsoft Word contains the option to insert headers and footers?",
    "options": [
      {"A": "Home"},
      {"B": "Insert"},
      {"C": "Layout"},
      {"D": "View"},
    ],
  },
  {
    "question":
        "Which feature helps protect a document from unauthorized editing?",
    "options": [
      {"A": "Restrict Editing"},
      {"B": "Track Changes"},
      {"C": "Comments"},
      {"D": "Compare"},
    ],
  },
  {
    "question": "Which option is used to change page orientation in Word?",
    "options": [
      {"A": "Margins"},
      {"B": "Size"},
      {"C": "Orientation"},
      {"D": "Columns"},
    ],
  },
  {
    "question":
        "Which feature allows you to insert predefined text blocks like addresses or signatures?",
    "options": [
      {"A": "Quick Parts"},
      {"B": "Text Box"},
      {"C": "WordArt"},
      {"D": "SmartArt"},
    ],
  },
  {
    "question":
        "Which tool helps you find and replace words throughout a document?",
    "options": [
      {"A": "Find"},
      {"B": "Replace"},
      {"C": "Find and Replace"},
      {"D": "Navigation Pane"},
    ],
  },
  {
    "question":
        "Which feature allows automatic saving of documents to OneDrive?",
    "options": [
      {"A": "AutoCorrect"},
      {"B": "AutoSave"},
      {"C": "Version History"},
      {"D": "Cloud Sync"},
    ],
  },
  {
    "question": "Which option is used to insert page numbers in a document?",
    "options": [
      {"A": "Header"},
      {"B": "Footer"},
      {"C": "Page Number"},
      {"D": "Page Setup"},
    ],
  },
  {
    "question": "Which feature allows you to view multiple pages side by side?",
    "options": [
      {"A": "Split View"},
      {"B": "Multiple Pages"},
      {"C": "Read Mode"},
      {"D": "Zoom"},
    ],
  },
  {
    "question":
        "Which option helps to check the total number of words in a document?",
    "options": [
      {"A": "Word Count"},
      {"B": "Proofing"},
      {"C": "Statistics"},
      {"D": "Review Pane"},
    ],
  },
  {
    "question": "Which feature is used to insert charts and diagrams?",
    "options": [
      {"A": "WordArt"},
      {"B": "SmartArt"},
      {"C": "Shapes"},
      {"D": "Icons"},
    ],
  },
  {
    "question":
        "Which tool allows you to add comments for review without changing text?",
    "options": [
      {"A": "Notes"},
      {"B": "Track Changes"},
      {"C": "Comments"},
      {"D": "Compare"},
    ],
  },
  {
    "question": "Which option is used to change line spacing in a paragraph?",
    "options": [
      {"A": "Indent"},
      {"B": "Line Spacing"},
      {"C": "Alignment"},
      {"D": "Margins"},
    ],
  },
  {
    "question":
        "Which feature allows merging data from Excel into Word documents?",
    "options": [
      {"A": "Mail Merge"},
      {"B": "Quick Parts"},
      {"C": "References"},
      {"D": "Links"},
    ],
  },
  {
    "question":
        "Which tab contains options related to citations and bibliography?",
    "options": [
      {"A": "Review"},
      {"B": "Insert"},
      {"C": "References"},
      {"D": "Layout"},
    ],
  },
  {
    "question": "Which feature allows comparison between two Word documents?",
    "options": [
      {"A": "Track Changes"},
      {"B": "Compare"},
      {"C": "Comments"},
      {"D": "Review Pane"},
    ],
  },
  {
    "question": "Which option is used to apply columns to text?",
    "options": [
      {"A": "Indent"},
      {"B": "Columns"},
      {"C": "Spacing"},
      {"D": "Alignment"},
    ],
  },
  {
    "question": "Which feature allows inserting mathematical equations?",
    "options": [
      {"A": "Symbols"},
      {"B": "Equation"},
      {"C": "WordArt"},
      {"D": "SmartArt"},
    ],
  },
  {
    "question": "Which tool helps to zoom in or out of a document?",
    "options": [
      {"A": "Scale"},
      {"B": "Zoom"},
      {"C": "View Mode"},
      {"D": "Magnifier"},
    ],
  },
  {
    "question": "Which feature allows you to lock formatting styles?",
    "options": [
      {"A": "Restrict Editing"},
      {"B": "Protect Document"},
      {"C": "Styles Lock"},
      {"D": "Track Changes"},
    ],
  },
  {
    "question": "Which option is used to insert a watermark?",
    "options": [
      {"A": "Header"},
      {"B": "Footer"},
      {"C": "Watermark"},
      {"D": "Page Color"},
    ],
  },
  {
    "question": "Which feature allows automatic correction of typing mistakes?",
    "options": [
      {"A": "AutoText"},
      {"B": "AutoCorrect"},
      {"C": "Spell Check"},
      {"D": "Grammar Check"},
    ],
  },
  {
    "question": "Which tool is used to insert hyperlinks?",
    "options": [
      {"A": "Link"},
      {"B": "Hyperlink"},
      {"C": "Bookmark"},
      {"D": "Reference"},
    ],
  },
  {
    "question": "Which feature allows saving previous versions of a document?",
    "options": [
      {"A": "History"},
      {"B": "AutoSave"},
      {"C": "Version History"},
      {"D": "Backup"},
    ],
  },
  {
    "question":
        "Which option is used to align text to both left and right margins?",
    "options": [
      {"A": "Left Align"},
      {"B": "Right Align"},
      {"C": "Center"},
      {"D": "Justify"},
    ],
  },
];

class _ExamScreenState extends State<ExamScreen> {
  @override
  void initState() {
    super.initState();
    getx.initAnswer(ExamquestionData.examQuestionData!.questions.length);
    startTimer(
      "${widget.examData["time_duration"]} minute 20 second",
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color kPrimaryGreen = const Color(0xFFC3F25E);
    final Color kLightGreenBg = const Color(0xFFF2FCD6);
    final Color kGreyText = Colors.grey.shade600;

    return Scaffold(
      backgroundColor: Colors.white,
      key: _drawerKey,
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Color.fromRGBO(249, 250, 252, 1),
        leading: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: InkWell(
            onTap: () {
              _drawerKey.currentState?.openDrawer();
            },
            child: Icon(Icons.menu, size: 30),
          ),
        ),
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.only(left: 5.0),
          // --- Header Section ---
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 3,
            children: [
              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: "CCLMS",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A57A4),
                      ),
                    ),

                    TextSpan(
                      text: " EDUTECH",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF9ACD32),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "Advanced Word Processing",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color.fromARGB(147, 0, 0, 0)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.access_time_filled,
                  size: 16,
                  color: Colors.amberAccent,
                ),
                const SizedBox(width: 6),
                Obx(() {
                  return Text(
                    timeTextFun,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }),
              ],
            ),
          ),
          SizedBox(width: 10),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: Container(
            padding: EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 10),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Column(
              spacing: 2,
              children: [
                // --- Progress Section ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => Text(
                        "Question ${getx.changeQuestion.value + 1} of ${questionAndOption.length}",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Obx(() {
                      final percent =
                          ((getx.changeQuestion.value + 1) /
                              questionAndOption.length) *
                          100;

                      return Text(
                        "${percent.toInt()}%",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 8),
                Obx(
                  () => ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value:
                          (getx.changeQuestion.value + 1) /
                          questionAndOption.length,
                      minHeight: 8,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(kPrimaryGreen),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      drawer: Drawer(child: Drayar()),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                getx.changeQuestion.value != questionAndOption.length - 1
                    ? Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: kPrimaryGreen.withOpacity(0.5),
                          border: Border.all(color: kPrimaryGreen, width: 2),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "This is your final submission after that you can't give the exam again.",
                                style: TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  height: 1.2,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                submitExam(context, questionAndOption.length);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF8EE600),
                                foregroundColor: Colors.black,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: const Text(
                                "SUBMIT EXAM",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : SizedBox(),

                // --- Question Section ---
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        questionAndOption[getx.changeQuestion.value]["question"]
                            .toString(),
                        style: TextStyle(
                          fontSize: 22,
                          fontFamily:
                              'Times New Roman', // Serif font matches image
                          height: 1.3,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Column(
                      spacing: 4,
                      children: [
                        Obx(
                          () => Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(300),
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 0.8,
                              ),
                            ),
                            child: InkWell(
                              onTap: () {
                                getx.reViewQuestion[getx.changeQuestion.value] =
                                    !getx.reViewQuestion[getx
                                        .changeQuestion
                                        .value];
                              },
                              child: CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.grey.shade100,
                                child: Icon(
                                  getx.reViewQuestion[getx.changeQuestion.value]
                                      ? Icons.bookmark
                                      : Icons.bookmark_border_outlined,
                                  color:
                                      getx.reViewQuestion[getx
                                          .changeQuestion
                                          .value]
                                      ? kPrimaryGreen
                                      : Colors.black,
                                  size: 25,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "REVIEW",
                          style: TextStyle(fontSize: 10, color: kGreyText),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // --- Options Section ---
                ListView.builder(
                  shrinkWrap: true,
                  itemCount:
                      questionAndOption[getx.changeQuestion.value]["options"]
                          .length,
                  itemBuilder: (context, index) {
                    final option =
                        questionAndOption[getx.changeQuestion.value]["options"];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                      child: InkWell(
                        onTap: () {
                          getx.selectedAnswers[getx.changeQuestion.value] =
                              index;
                        },
                        child: _buildOptionCard(
                          option[index].keys.first.toString(), // A,B,C,D
                          option[index][option[index].keys.first]
                              .toString(), // Options
                          index,
                          Color(0xFF10162F),
                          kPrimaryGreen,
                          kLightGreenBg,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: // --- Bottom Navigation Bar ---
      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Obx(
          () => Row(
            spacing: 10,
            children: [
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {
                    if (getx.changeQuestion.value > 0) {
                      getx.changeQuestion.value--;
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: BorderSide(color: Colors.grey.shade300),
                    elevation: 0,
                  ),
                  child: Row(
                    spacing: 5,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.chevron_left, size: 20),
                      Text(
                        "PREVIOUS",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              getx.changeQuestion.value != questionAndOption.length - 1
                  ? Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {
                          if (getx.changeQuestion.value <
                              questionAndOption.length - 1) {
                            getx.changeQuestion.value++;
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF10162F),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          spacing: 5,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "NEXT",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Icon(Icons.chevron_right, size: 18),
                          ],
                        ),
                      ),
                    )
                  : Expanded(
                      flex: 3,
                      child: ElevatedButton(
                        onPressed: () {
                          submitExam(context, questionAndOption.length);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryGreen,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "SUBMIT EXAM",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard(
    String letter,
    String text,
    int index,
    Color darkColor,
    Color activeColor,
    Color activeBg,
  ) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: index == getx.selectedAnswers[getx.changeQuestion.value]
              ? activeBg
              : Colors.white,
          border: Border.all(
            color: index == getx.selectedAnswers[getx.changeQuestion.value]
                ? activeColor
                : Colors.grey.shade200,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: index == getx.selectedAnswers[getx.changeQuestion.value]
                    ? darkColor
                    : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      index == getx.selectedAnswers[getx.changeQuestion.value]
                      ? darkColor
                      : Colors.grey.shade300,
                ),
              ),
              child: Center(
                child: Text(
                  letter,
                  style: TextStyle(
                    color:
                        index == getx.selectedAnswers[getx.changeQuestion.value]
                        ? Colors.white
                        : Colors.grey.shade400,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color:
                      index == getx.selectedAnswers[getx.changeQuestion.value]
                      ? Colors.black
                      : Colors.grey.shade700,
                  fontSize: 16,
                  fontWeight:
                      index == getx.selectedAnswers[getx.changeQuestion.value]
                      ? FontWeight.bold
                      : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Drayar extends StatefulWidget {
  const Drayar({super.key});

  @override
  State<Drayar> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Drayar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15, top: 30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Exam Progress",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff061D5A),
                      ),
                    ),
                    InkWell(
                      onTap: () => _drawerKey.currentState?.closeDrawer(),
                      child: Icon(Icons.close),
                    ),
                  ],
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "CCLMS ",
                        style: GoogleFonts.abel(
                          textStyle: TextStyle(
                            fontSize: 13,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0A57A4),
                          ),
                        ),
                      ),
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "EDUTECH ",
                            style: GoogleFonts.abel(
                              textStyle: TextStyle(
                                fontSize: 13,
                                letterSpacing: 2,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF9ACD32),
                              ),
                            ),
                          ),
                          TextSpan(
                            text: "SECTION A ",
                            style: GoogleFonts.abel(
                              textStyle: TextStyle(
                                fontSize: 13,
                                letterSpacing: 2,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(185, 158, 158, 158),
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
          ),

          Divider(height: 0.6, color: const Color.fromARGB(65, 96, 125, 139)),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: GridView.builder(
                itemCount: questionAndOption.length,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 5.0, // Spacing between columns
                  // mainAxisSpacing: 5.0, // Spacing between rows
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  var count1 = index + 1;

                  return InkWell(
                    onTap: () {
                      getx.changeQuestion.value = index;
                      _drawerKey.currentState?.closeDrawer();
                    },
                    child: Obx(
                      () => Column(
                        spacing: 5,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: getx.reViewQuestion[index]
                                  ? Color(0xff002365)
                                  : getx.selectedAnswers[index] != (-1)
                                  ? Color(0xff32CD33)
                                  : Colors.white,
                              border: Border.all(
                                width: 1,
                                color: Color(0xffDCDEDF),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "${count1}",
                                style: TextStyle(
                                  fontSize: 17,
                                  color: getx.reViewQuestion[index]
                                      ? Colors.white
                                      : getx.selectedAnswers[index] != (-1)
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 2,
                            width: 25,
                            color: index == getx.changeQuestion.value
                                ? Colors.blue
                                : Colors.transparent,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(32, 96, 125, 139),
                  border: Border(
                    top: BorderSide(
                      width: 0.6,
                      color: const Color.fromARGB(65, 96, 125, 139),
                    ),
                  ),
                ),
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
                child: Text(
                  "LEGEND",
                  style: TextStyle(
                    color: Color(0xff002365),
                    fontSize: 18,
                    height: 1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Divider(
                height: 0.6,
                color: const Color.fromARGB(65, 96, 125, 139),
              ),
              ListTile(
                minTileHeight: 20,
                leading: Icon(
                  Icons.check_circle_outline_rounded,
                  color: Color(0xff002365),
                ),
                title: Text(
                  "Answered",
                  style: TextStyle(
                    fontSize: 16,
                    height: 2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: Obx(() {
                  int ans = 0;
                  for (var i = 0; i < getx.selectedAnswers.length; i++) {
                    if (getx.selectedAnswers[i] != (-1)) {
                      ans++;
                    }
                  }
                  return Text(
                    ans.toString(),
                    style: TextStyle(fontSize: 16, color: Color(0xffBBBDC2)),
                  );
                }),
              ),
              Divider(
                height: 0.6,
                color: const Color.fromARGB(65, 96, 125, 139),
              ),
              ListTile(
                minTileHeight: 10,
                leading: Icon(Icons.circle_outlined),
                title: Text(
                  "Unanswered",
                  style: TextStyle(
                    fontSize: 16,
                    height: 2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: Obx(() {
                  int notans = 0;
                  for (var i = 0; i < getx.selectedAnswers.length; i++) {
                    if (getx.selectedAnswers[i] == (-1)) {
                      notans++;
                    }
                  }
                  return Text(
                    notans.toString(),
                    style: TextStyle(fontSize: 16, color: Color(0xffBBBDC2)),
                  );
                }),
              ),
              Divider(
                height: 0.6,
                color: const Color.fromARGB(65, 96, 125, 139),
              ),

              ListTile(
                minTileHeight: 10,
                leading: Icon(Icons.error, color: Color(0xff32CD33)),
                title: Text(
                  "Marked for Recheck",
                  style: TextStyle(
                    fontSize: 16,
                    height: 2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: Obx(() {
                  int review = 0;
                  for (var i = 0; i < getx.selectedAnswers.length; i++) {
                    if (getx.reViewQuestion[i]) {
                      review++;
                    }
                  }
                  return Text(
                    review.toString(),
                    style: TextStyle(fontSize: 16, color: Color(0xffBBBDC2)),
                  );
                }),
              ),
              Divider(
                height: 0.6,
                color: const Color.fromARGB(65, 96, 125, 139),
              ),
              ListTile(
                minTileHeight: 10,
                title: Text(
                  "TOTAL QUESTIONS",
                  style: TextStyle(
                    fontSize: 16,
                    height: 3,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(169, 131, 131, 134),
                  ),
                ),
                trailing: Obx(() {
                  int giveans = 0;
                  for (var i = 0; i < getx.selectedAnswers.length; i++) {
                    if (getx.selectedAnswers[i] != (-1)) {
                      giveans++;
                    }
                  }
                  return Text(
                    "${giveans}/${questionAndOption.length}",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff323569),
                    ),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
