<<<<<<< HEAD
// class AttendanceModel {
//   final String studentId;
//   final String studentName;
//   final String batchId;
//   final String batchStartDate;
//   final List<Map<String, dynamic>> data;

//   AttendanceModel({
//     required this.studentId,
//     required this.studentName,
//     required this.batchId,
//     required this.batchStartDate,
//     required this.data,
//   });

//   factory AttendanceModel.fromJson(Map<String, dynamic> json) {
//     return AttendanceModel(
//       studentId: json['student_id']?.toString() ?? "0",
//       studentName: json['student_name'] ?? "",
//       batchId: json['batch_id']?.toString() ?? "0",
//       batchStartDate: json['batch_start_date'] ?? "",
//       data: List<Map<String, dynamic>>.from(json['data'] ?? []),
//     );
//   }

 
// }


import 'dart:convert';

=======
import 'dart:convert';

>>>>>>> db3edc7e109d424dea193df5b81b37dbad377e44
class AttendanceDate {
  String date;
  String status;
  String? attendanceType;
  bool extraClass;

  AttendanceDate({
    required this.date,
    required this.status,
    this.attendanceType,
    required this.extraClass,
  });

  factory AttendanceDate.fromJson(Map<String, dynamic> json) {
    return AttendanceDate(
      date: json['date'] ?? "",
      status: json['status'] ?? "Absent",
      attendanceType: json['attendance_type'],
      extraClass: json['extra_class'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    "date": date,
    "status": status,
    "attendance_type": attendanceType,
    "extra_class": extraClass,
  };

  void operator [](String other) {}
<<<<<<< HEAD
=======
}

class AttendanceModel {
  bool status;
  int studentId;
  String studentName;
  String batchId;
  String selectedMonth;
  int monthTotalClasses;
  int monthTotalPresent;
  int monthExtraClasses;
  String batchStartDate;
  String batchEndDate;
  int batchTotalClasses;
  int batchTotalPresent;
  double batchAttendancePercentage;
  List<AttendanceDate> dates;

  AttendanceModel({
    required this.status,
    required this.studentId,
    required this.studentName,
    required this.batchId,
    required this.selectedMonth,
    required this.monthTotalClasses,
    required this.monthTotalPresent,
    required this.monthExtraClasses,
    required this.batchStartDate,
    required this.batchEndDate,
    required this.batchTotalClasses,
    required this.batchTotalPresent,
    required this.batchAttendancePercentage,
    required this.dates,
  });

  // ======================== DYNAMIC CALCULATION ========================
  /// Calculates extra classes (present on non-scheduled days)
  /// Calculates extra classes (present on non-scheduled days) for a given month
  int calculateExtraClasses(List<int> scheduledWeekdays, {DateTime? month}) {
    int extraCount = 0;

    for (var record in dates) {
      DateTime recordDate = DateTime.parse(record.date);

      // If month is provided, skip records from other months
      if (month != null &&
          (recordDate.year != month.year || recordDate.month != month.month)) {
        continue;
      }

      if (record.status == "Present" &&
          !scheduledWeekdays.contains(recordDate.weekday)) {
        extraCount++;
      }
    }

    return extraCount;
  }

  /// Calculates total presents on scheduled days for a given month
  int calculateScheduledPresent(
    List<int> scheduledWeekdays, {
    DateTime? month,
  }) {
    int presentCount = 0;

    for (var record in dates) {
      DateTime recordDate = DateTime.parse(record.date);

      if (month != null &&
          (recordDate.year != month.year || recordDate.month != month.month)) {
        continue;
      }

      if (record.status == "Present" &&
          scheduledWeekdays.contains(recordDate.weekday)) {
        presentCount++;
      }
    }

    return presentCount;
  }

  /// Calculates total absents on scheduled days for a given month
  int calculateScheduledAbsent(List<int> scheduledWeekdays, {DateTime? month}) {
    int absentCount = 0;

    for (var record in dates) {
      DateTime recordDate = DateTime.parse(record.date);

      if (month != null &&
          (recordDate.year != month.year || recordDate.month != month.month)) {
        continue;
      }

      if (record.status == "Absent" &&
          scheduledWeekdays.contains(recordDate.weekday)) {
        absentCount++;
      }
    }

    return absentCount;
  }

  // =====================================================================

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    var dateList = json['dates'] as List;
    List<AttendanceDate> dates = dateList
        .map((e) => AttendanceDate.fromJson(e))
        .toList();

    return AttendanceModel(
      status: json['status'],
      studentId: json['student_id'],
      studentName: json['student_name'],
      batchId: json['batch_id'],
      selectedMonth: json['selected_month'],
      monthTotalClasses: json['month_total_classes'],
      monthTotalPresent: json['month_total_present'],
      monthExtraClasses: json['month_extra_classes'],
      batchStartDate: json['batch_start_date'],
      batchEndDate: json['batch_end_date'],
      batchTotalClasses: json['batch_total_classes'],
      batchTotalPresent: json['batch_total_present'],
      batchAttendancePercentage: (json['batch_attendance_percentage'] ?? 0)
          .toDouble(),
      dates: dates,
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "student_id": studentId,
    "student_name": studentName,
    "batch_id": batchId,
    "selected_month": selectedMonth,
    "month_total_classes": monthTotalClasses,
    "month_total_present": monthTotalPresent,
    "month_extra_classes": monthExtraClasses,
    "batch_start_date": batchStartDate,
    "batch_end_date": batchEndDate,
    "batch_total_classes": batchTotalClasses,
    "batch_total_present": batchTotalPresent,
    "batch_attendance_percentage": batchAttendancePercentage,
    "dates": dates.map((e) => e.toJson()).toList(),
  };
>>>>>>> db3edc7e109d424dea193df5b81b37dbad377e44
}

class AttendanceModel {
  bool status;
  int studentId;
  String studentName;
  String batchId;
  String selectedMonth;
  int monthTotalClasses;
  int monthTotalPresent;
  int monthExtraClasses;
  String batchStartDate;
  String batchEndDate;
  int batchTotalClasses;
  int batchTotalPresent;
  double batchAttendancePercentage;
  List<AttendanceDate> dates;

  AttendanceModel({
    required this.status,
    required this.studentId,
    required this.studentName,
    required this.batchId,
    required this.selectedMonth,
    required this.monthTotalClasses,
    required this.monthTotalPresent,
    required this.monthExtraClasses,
    required this.batchStartDate,
    required this.batchEndDate,
    required this.batchTotalClasses,
    required this.batchTotalPresent,
    required this.batchAttendancePercentage,
    required this.dates,
  });

  // ======================== DYNAMIC CALCULATION ========================
  /// Calculates extra classes (present on non-scheduled days)
  /// Calculates extra classes (present on non-scheduled days) for a given month
  int calculateExtraClasses(List<int> scheduledWeekdays, {DateTime? month}) {
    int extraCount = 0;

    for (var record in dates) {
      DateTime recordDate = DateTime.parse(record.date);

      // If month is provided, skip records from other months
      if (month != null &&
          (recordDate.year != month.year || recordDate.month != month.month)) {
        continue;
      }

      if (record.status == "Present" &&
          !scheduledWeekdays.contains(recordDate.weekday)) {
        extraCount++;
      }
    }

    return extraCount;
  }

  /// Calculates total presents on scheduled days for a given month
  int calculateScheduledPresent(
    List<int> scheduledWeekdays, {
    DateTime? month,
  }) {
    int presentCount = 0;

    for (var record in dates) {
      DateTime recordDate = DateTime.parse(record.date);

      if (month != null &&
          (recordDate.year != month.year || recordDate.month != month.month)) {
        continue;
      }

      if (record.status == "Present" &&
          scheduledWeekdays.contains(recordDate.weekday)) {
        presentCount++;
      }
    }

    return presentCount;
  }

  /// Calculates total absents on scheduled days for a given month
  int calculateScheduledAbsent(List<int> scheduledWeekdays, {DateTime? month}) {
    int absentCount = 0;

    for (var record in dates) {
      DateTime recordDate = DateTime.parse(record.date);

      if (month != null &&
          (recordDate.year != month.year || recordDate.month != month.month)) {
        continue;
      }

      if (record.status == "Absent" &&
          scheduledWeekdays.contains(recordDate.weekday)) {
        absentCount++;
      }
    }

    return absentCount;
  }

  // =====================================================================

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    var dateList = json['dates'] as List;
    List<AttendanceDate> dates = dateList
        .map((e) => AttendanceDate.fromJson(e))
        .toList();

    return AttendanceModel(
      status: json['status'],
      studentId: json['student_id'],
      studentName: json['student_name'],
      batchId: json['batch_id'],
      selectedMonth: json['selected_month'],
      monthTotalClasses: json['month_total_classes'],
      monthTotalPresent: json['month_total_present'],
      monthExtraClasses: json['month_extra_classes'],
      batchStartDate: json['batch_start_date'],
      batchEndDate: json['batch_end_date'],
      batchTotalClasses: json['batch_total_classes'],
      batchTotalPresent: json['batch_total_present'],
      batchAttendancePercentage: (json['batch_attendance_percentage'] ?? 0)
          .toDouble(),
      dates: dates,
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "student_id": studentId,
    "student_name": studentName,
    "batch_id": batchId,
    "selected_month": selectedMonth,
    "month_total_classes": monthTotalClasses,
    "month_total_present": monthTotalPresent,
    "month_extra_classes": monthExtraClasses,
    "batch_start_date": batchStartDate,
    "batch_end_date": batchEndDate,
    "batch_total_classes": batchTotalClasses,
    "batch_total_present": batchTotalPresent,
    "batch_attendance_percentage": batchAttendancePercentage,
    "dates": dates.map((e) => e.toJson()).toList(),
  };
}

