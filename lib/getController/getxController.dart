import 'dart:async';
import 'package:edutech/Student/Model/feesModel.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GetController extends GetxController {
  //========= Exam Screen getxController Start=================
  // RxInt? selectOption = (-1).obs;
  RxBool isdarkMode = true.obs;
  RxInt changeQuestion = 0.obs;
  RxList<int> selectedAnswers = <int>[].obs;
  RxList<bool> reViewQuestion = <bool>[].obs;
  Timer? timer;
  RxBool examLoader = false.obs;

  RxInt remainingSeconds = 0.obs;
  void initAnswer(int totalQuestion) {
    selectedAnswers.value = List.filled(totalQuestion, -1);
    reViewQuestion.value = List.filled(totalQuestion, false);
  }

  //========= Exam Screen getxController End=================

  //=========Exam Protal Screen getxController Start====================
  var certifications = [].obs;

  // @override
  // void onInit() {
  //   super.onInit();
  //   loadData();
  // }

  // void loadData() {
  //   certifications.value = [
  //     {
  //       "title": "Microsoft Excel Specialist",
  //       "code": "MS-EX-2024",
  //       "status": "completed",
  //       "dateLabel": "EXAM DATE",
  //       "dateValue": "Oct 12, 2024",
  //       "infoLabel": "GRADE",
  //       "infoValue": "A+ (94/100)",
  //     },
  //     {
  //       "title": "Advanced Word Processing",
  //       "code": "MS-WD-2024",
  //       "status": "pending",
  //       "dateLabel": "EXAM DATE",
  //       "dateValue": "Oct 28, 2024",
  //       "infoLabel": "SCHEDULED TIME",
  //       "infoValue": "10:00 AM IST",
  //     },
  //     {
  //       "title": "IT Fundamentals",
  //       "code": "IT-FN-2024",
  //       "status": "expired",
  //       "dateLabel": "LAST DATE",
  //       "dateValue": "Sep 15, 2024",
  //       "infoLabel": "STATUS",
  //       "infoValue": "Expired",
  //     },
  //   ];
  // }

  // void handleAction(Map item) {
  //   String status = item['status'];
  //   String code = item['code'];

  //   if (status == 'completed') {
  //     Get.snackbar("Result", "viewResult");
  //   } else if (status == 'pending') {
  //     Get.snackbar("Exam", "ExamStart");
  //   } else {
  //     Get.snackbar("Re-Apply", "hello");
  //   }
  // }

  RxList getxExamList = [].obs;

  //=========Exam Protal Screen getxController End====================

  // =========== ChangePassword Controller Start =============

  // Observables for Visibility
  RxBool showCurrent = false.obs;
  RxBool showNew = false.obs;
  RxBool showConfirm = false.obs;
  // Observables for Real-time Text Tracking (Fixes the Crash)
  RxString newPassText = ''.obs;
  RxString confirmPassText = ''.obs;
  // Validation Observables
  RxBool hasMinLength = false.obs;
  RxBool hasUppercase = false.obs;
  RxBool hasNumber = false.obs;
  RxBool hasSpecialChar = false.obs;
  // Password Requirements Flag
  RxBool passwordRequirementFlag = false.obs;
  RxBool loadingFlag = false.obs;
  RxString two_factor_expires_at = "".obs;
  RxBool isloding = true.obs;
  RxString StudentId = ''.obs;

  RxString device_id = ''.obs;
  RxList devicen = [].obs;
  RxInt index = 0.obs;
  // =========== ChangePassword Controller End =============

  //============ SettingsScreen Controller ===============
  RxBool acadamicAlert = false.obs;
  RxBool submitOtpFlag = false.obs;
  RxInt privacyPercentage = 0.obs;
  RxBool loginAlertSwitch = false.obs;
  RxBool previcyShild = false.obs;

  // ================================Getx Fees Controller===========

  RxInt days = 0.obs;
  RxInt hours = 0.obs;
  RxInt mins = 0.obs;
  RxBool checkSearch = false.obs;
  RxBool showAll = false.obs;

  Timer? _timer;
  DateTime? dueDate;

  // ------countTime
  void startCountdown(String? instDate) {
    if (instDate == null) return;
    dueDate = DateTime.tryParse(instDate);
    if (dueDate == null) return;
    _updateTime();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateTime();
    });
  }

  // finalUpadte-------
  void _updateTime() {
    if (dueDate == null) return;

    Duration remaining = dueDate!.difference(DateTime.now());

    if (remaining.isNegative) {
      days.value = 0;
      hours.value = 0;
      mins.value = 0;
      _timer?.cancel();
    } else {
      days.value = remaining.inDays;
      hours.value = remaining.inHours % 24;
      mins.value = remaining.inMinutes % 60;
    }
  }

  // ==============search=========
  RxString searchText = ''.obs;

  // ===============fees Controller Finished==========

  //================= Privacy And Security ================
  var address = "Searching...".obs;

  // =========== theme==========
  // @override
  // void onInit() {
  //   loadtheme();
  //   super.onInit();
  // }

  // final RxString themekey = 'isdarkmode'.obs;
  // void loadtheme() async {
  //   SharedPreferences load = await SharedPreferences.getInstance();
  //   load.getBool(themekey.value);
  // }

  // void changetheme() async {
  //   SharedPreferences preferences = await SharedPreferences.getInstance();
  //   preferences.setBool(themekey.value, isdarkMode.value);
  // }
}
