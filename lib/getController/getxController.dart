import 'dart:async';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class GetController extends GetxController {
  //========= Exam Screen getxController Start=================
  // RxInt? selectOption = (-1).obs;
  RxBool isdarkMode = false.obs;
  RxInt changeQuestion = 0.obs;
  RxList<int> selectedAnswers = <int>[].obs;
  RxList questionIds = [].obs;
  RxList<bool> reViewQuestion = <bool>[].obs;
  Timer? timer;
  RxBool examLoader = false.obs;
  RxInt examWarningCount = 0.obs;

  RxInt remainingSeconds = 0.obs;
  RxString forgetstudemtid = ''.obs;
  RxBool isSubmitted = false.obs;
  RxBool deviceLoader = false.obs;
  //========= Exam Screen getxController End=================

  //=========Exam Protal Screen getxController Start====================
  var certifications = [].obs;

  RxList getxExamList = [].obs;
  RxList upCommingExam = [].obs;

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

  RxBool logout = false.obs;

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

  RxString data = ''.obs;
  RxString otpdata = ''.obs;
  RxString otpStatus = ''.obs;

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
  // =============== Exam portal===========
  RxBool isLoadExamPortal = false.obs;
  // ==================Studentresultview=======================
  RxBool isResult = false.obs;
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
  //=======================

  RxString appVersion = "".obs;
  RxBool imageloading=false.obs;
}
