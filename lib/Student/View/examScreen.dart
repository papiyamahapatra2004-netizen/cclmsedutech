import 'dart:developer';

import 'package:edutech/Student/Controller/examController.dart';
import 'package:edutech/Student/widget/examScreenWiget/autoSubmitWaringDialog.dart';
import 'package:edutech/Student/widget/examScreenWiget/examScreenWidgets.dart';
import 'package:edutech/Student/widget/examScreenWiget/warningAlert.dart';
import 'package:edutech/core/ExamQuestion_data.dart';
import 'package:edutech/getController/examTimerGetx.dart';
import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:screen_protector/screen_protector.dart';

class ExamScreen extends StatefulWidget {
  final examData;
  const ExamScreen({super.key, required this.examData});

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

final getx = Get.find<GetController>();
final timerGetx = Get.find<TimerController>();
bool isWarningShown = false;
List formatKey = ["A", "B", "C", "D"];
final GlobalKey<ScaffoldState> _drawerKey = GlobalKey<ScaffoldState>();

class _ExamScreenState extends State<ExamScreen> with WidgetsBindingObserver {
  @override
  @override
  void initState() {
    super.initState();

    ExamController.initAnswer(
      ExamquestionData.examQuestionData!.questions.length,
    );

    ExamController.allQuestionId(
      ExamquestionData.examQuestionData!.questions.toList(),
    );

    ScreenProtector.preventScreenshotOn();

    final currentTime = DateTime.now();

    String formattedTime =
        "${currentTime.hour.toString().padLeft(2, '0')}:"
        "${currentTime.minute.toString().padLeft(2, '0')}:"
        "${currentTime.second.toString().padLeft(2, '0')}";

    log(widget.examData["end_time"].toString());

    timerGetx.startCountdown(
      formattedTime,
      // "13:20:00",
      widget.examData["end_time"],
      context,
    );

    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    ScreenProtector.preventScreenshotOff();
    WidgetsBinding.instance.removeObserver(this);
    getx.examWarningCount.value = 0;
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if ((state == AppLifecycleState.inactive ||
            state == AppLifecycleState.paused) &&
        !isWarningShown) {
      isWarningShown = true;
      detectCheating();
    }
    if (state == AppLifecycleState.resumed) {
      isWarningShown = false;
    }
  }

  void detectCheating() {
    getx.examWarningCount.value++;
    if (getx.examWarningCount.value <= 3) {
      showExamWarningDialog(context);
    } else {
      ExamController.submitExam(
        context,
        widget.examData["exam_id"],
        getx.selectedAnswers,
        getx.questionIds,
        true,
      );
      showViolationSubmitDialog(context, () {
        Get.back(result: true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color kPrimaryGreen = const Color(0xFFC3F25E);
    final Color kLightGreenBg = const Color(0xFFF2FCD6);

    return PopScope(
      canPop: false,
      child: Scaffold(
        // backgroundColor: Colors.white,
        key: _drawerKey,
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          toolbarHeight: 70,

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
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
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
                      timerGetx.formatDuration(timerGetx.remainingTime.value),
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onTertiary,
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
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: 20,
                top: 10,
              ),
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
                          "Question ${getx.changeQuestion.value + 1} of ${ExamquestionData.examQuestionData!.questions.length}",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onTertiary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Obx(() {
                        final percent =
                            ((getx.changeQuestion.value + 1) /
                                ExamquestionData
                                    .examQuestionData!
                                    .questions
                                    .length) *
                            100;

                        return Text(
                          "${percent.toInt()}%",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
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
                            ExamquestionData.examQuestionData!.questions.length,
                        minHeight: 8,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF22C55E),
                        ),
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
                  getx.changeQuestion.value !=
                          ExamquestionData.examQuestionData!.questions.length -
                              1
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
                                    color: getx.isdarkMode.value
                                        ? const Color.fromARGB(
                                            255,
                                            168,
                                            218,
                                            243,
                                          )
                                        : Colors.blueGrey,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                  ),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  submitExamDialog(
                                    context,
                                    ExamquestionData
                                        .examQuestionData!
                                        .questions
                                        .length,
                                    widget.examData["exam_id"],
                                  );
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
                          "${(getx.changeQuestion.value + 1).toString().padLeft(2, '0')}. ${ExamquestionData.examQuestionData!.questions[getx.changeQuestion.value]["questions"].toString().trim()}",
                          style: TextStyle(
                            fontSize: 22,
                            fontFamily:
                                'Times New Roman', // Serif font matches image
                            height: 1.3,
                            color: Theme.of(context).colorScheme.onTertiary,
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
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.surfaceBright,
                                  width: 0.8,
                                ),
                              ),
                              child: InkWell(
                                onTap: () {
                                  getx.reViewQuestion[getx
                                          .changeQuestion
                                          .value] =
                                      !getx.reViewQuestion[getx
                                          .changeQuestion
                                          .value];
                                },
                                child: CircleAvatar(
                                  radius: 20,
                                  backgroundColor: Theme.of(
                                    context,
                                  ).colorScheme.surfaceBright,
                                  child: Icon(
                                    getx.reViewQuestion[getx
                                            .changeQuestion
                                            .value]
                                        ? Icons.bookmark
                                        : Icons.bookmark_border_outlined,

                                    color:
                                        getx.reViewQuestion[getx
                                            .changeQuestion
                                            .value]
                                        ? Colors.deepOrangeAccent
                                        : Theme.of(
                                            context,
                                          ).colorScheme.onTertiary,
                                    size: 25,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            "REVIEW",
                            style: TextStyle(
                              fontSize: 10,
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // --- Options Section ---
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: 4,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5.0),
                        child: InkWell(
                          onTap: () {
                            getx.selectedAnswers[getx.changeQuestion.value] =
                                index + 1;
                          },
                          child: _buildOptionCard(
                            formatKey[index], // A,B,C,D
                            ExamquestionData
                                .examQuestionData!
                                .questions[getx
                                    .changeQuestion
                                    .value]["option${index + 1}"]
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
            color: Theme.of(context).colorScheme.primaryContainer,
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
                getx.changeQuestion.value !=
                        ExamquestionData.examQuestionData!.questions.length - 1
                    ? Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: () {
                            if (getx.changeQuestion.value <
                                ExamquestionData
                                        .examQuestionData!
                                        .questions
                                        .length -
                                    1) {
                              getx.changeQuestion.value++;
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF22C55E),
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
                            submitExamDialog(
                              context,
                              ExamquestionData
                                  .examQuestionData!
                                  .questions
                                  .length,
                              widget.examData["exam_id"],
                            );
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
          color: (index + 1) == getx.selectedAnswers[getx.changeQuestion.value]
              ? getx.isdarkMode.value
                    ? Color(0xFFC3F25E).withOpacity(0.5)
                    : activeBg
              : Theme.of(context).colorScheme.primaryContainer,
          border: Border.all(
            color:
                (index + 1) == getx.selectedAnswers[getx.changeQuestion.value]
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
                color:
                    (index + 1) ==
                        getx.selectedAnswers[getx.changeQuestion.value]
                    ? darkColor
                    : Theme.of(context).colorScheme.surfaceBright,
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      (index + 1) ==
                          getx.selectedAnswers[getx.changeQuestion.value]
                      ? darkColor
                      : Colors.grey.shade300,
                ),
              ),
              child: Center(
                child: Text(
                  letter,
                  style: TextStyle(
                    color:
                        (index + 1) ==
                            getx.selectedAnswers[getx.changeQuestion.value]
                        ? Colors.white
                        : Theme.of(context).colorScheme.onTertiary,
                    // color:
                    //     (index + 1) ==
                    //         getx.selectedAnswers[getx.changeQuestion.value]
                    //     ? Theme.of(context).colorScheme.onTertiary
                    //     : Theme.of(context).colorScheme.onTertiary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text.trim(),
                style: TextStyle(
                  color:
                      (index + 1) ==
                          getx.selectedAnswers[getx.changeQuestion.value]
                      ? Theme.of(context).colorScheme.onTertiary
                      : Theme.of(context).colorScheme.onTertiary,
                  fontSize: 16,
                  fontWeight:
                      (index + 1) ==
                          getx.selectedAnswers[getx.changeQuestion.value]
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
      color: Theme.of(context).colorScheme.surface,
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
                        color: getx.isdarkMode.value
                            ? Color.fromARGB(255, 26, 68, 186)
                            : Color(0xff061D5A),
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
                            color: getx.isdarkMode.value
                                ? Color.fromARGB(255, 56, 103, 234)
                                : Color(0xFF0A57A4),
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
          ),

          Divider(height: 0.6, color: const Color.fromARGB(65, 96, 125, 139)),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: GridView.builder(
                itemCount: ExamquestionData.examQuestionData!.questions.length,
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
                                  : getx.selectedAnswers[index] != 0
                                  ? Color(0xff32CD33)
                                  : getx.isdarkMode.value
                                  ? Theme.of(
                                      context,
                                    ).colorScheme.primaryContainer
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
                                      : getx.selectedAnswers[index] != 0
                                      ? Colors.white
                                      : getx.isdarkMode.value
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
                    color: getx.isdarkMode.value
                        ? Color.fromARGB(255, 26, 68, 186)
                        : Color(0xff002365),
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
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
                title: Text(
                  "Answered",
                  style: TextStyle(
                    fontSize: 16,
                    height: 2,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                trailing: Obx(() {
                  int ans = 0;
                  for (var i = 0; i < getx.selectedAnswers.length; i++) {
                    if (getx.selectedAnswers[i] != 0) {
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
                leading: Icon(
                  Icons.circle_outlined,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
                title: Text(
                  "Unanswered",
                  style: TextStyle(
                    fontSize: 16,
                    height: 2,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                trailing: Obx(() {
                  int notans = 0;
                  for (var i = 0; i < getx.selectedAnswers.length; i++) {
                    if (getx.selectedAnswers[i] == 0) {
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
                    color: Theme.of(context).colorScheme.onTertiary,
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
                    if (getx.selectedAnswers[i] != 0) {
                      giveans++;
                    }
                  }
                  return Text(
                    "${giveans}/${ExamquestionData.examQuestionData!.questions.length}",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onTertiary,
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
