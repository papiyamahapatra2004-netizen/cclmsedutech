class UserModel {
  final int id;
  final int status;
  final String stdId;
  final String stdName;
  final String gender;
  final String guardianName;
  final String stdMobile;
  final String guardianMob;
  final int batchId;
  final int courseId;
  final String sem;
  final String address;
  final String caste;
  final int totalFees;
  final int discount;
  final int payableAmount;
  final String admissionDate;
  final String paymentType;
  final String wilNo;
  final String image;
  final String emailId;
  final int approveStatus;
  final String approveDate;
  final String courseName;
  final String batchName;
  final String theoryWeekday;
  final String theoryStartTime;
  final String theoryEndTime;
  final String practicalDay;
  final String practicalTime;
  final String two_factor_key;
  final String two_factor_expires_at;
  final String device_id;
  UserModel({
    required this.id,
    required this.status,
    required this.stdId,
    required this.stdName,
    required this.gender,
    required this.guardianName,
    required this.stdMobile,
    required this.guardianMob,
    required this.batchId,
    required this.courseId,
    required this.sem,
    required this.address,
    required this.caste,
    required this.totalFees,
    required this.discount,
    required this.payableAmount,
    required this.admissionDate,
    required this.paymentType,
    required this.wilNo,
    required this.image,
    required this.emailId,
    required this.approveStatus,
    required this.approveDate,
    required this.courseName,
    required this.batchName,
    required this.theoryWeekday,
    required this.theoryStartTime,
    required this.theoryEndTime,
    required this.practicalDay,
    required this.practicalTime,
    required this.two_factor_key,
    required this.two_factor_expires_at,
    required this.device_id,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] != null ? int.parse(json['id'].toString()) : 0,
      status: json['status'] != null ? int.parse(json['status'].toString()) : 0,

      stdId: json['std_id']?.toString() ?? "",
      stdName: json['std_name']?.toString() ?? "",
      gender: json['gender']?.toString() ?? "",
      guardianName: json['guardian_name']?.toString() ?? "",
      stdMobile: json['std_mobile']?.toString() ?? "",
      guardianMob: json['guardian_mob']?.toString() ?? "",

      batchId: json['batch_id'] != null
          ? int.parse(json['batch_id'].toString())
          : 0,
      courseId: json['course_id'] != null
          ? int.parse(json['course_id'].toString())
          : 0,

      sem: json['sem']?.toString() ?? "",
      address: json['address']?.toString() ?? "",
      caste: json['caste']?.toString() ?? "",

      totalFees: json['total_fees'] != null
          ? int.parse(json['total_fees'].toString())
          : 0,
      discount: json['discount'] != null
          ? int.parse(json['discount'].toString())
          : 0,
      payableAmount: json['payble_amount'] != null
          ? int.parse(json['payble_amount'].toString())
          : 0,

      admissionDate: json['admission_date']?.toString() ?? "",
      paymentType: json['payment_type']?.toString() ?? "",
      wilNo: json['wil_no']?.toString() ?? "",
      image: json['image']?.toString() ?? "",
      emailId: json['email_id']?.toString() ?? "",

      approveStatus: json['approve_status'] != null
          ? int.parse(json['approve_status'].toString())
          : 0,
      approveDate: json['approve_date']?.toString() ?? "",

      courseName: json['course_name']?.toString() ?? "",
      batchName: json['batch_name']?.toString() ?? "",

      theoryWeekday: json['theory_weekday']?.toString() ?? "",
      theoryStartTime: json['theory_start_time']?.toString() ?? "",
      theoryEndTime: json['theory_end_time']?.toString() ?? "",
      practicalDay: json['practical_day']?.toString() ?? "",
      practicalTime: json['practicalTime']?.toString() ?? "",
      two_factor_key: json['two_factor_key']?.toString() ?? "",
      two_factor_expires_at: json['two_factor_expires_at']?.toString() ?? "",
      device_id: json['device_id']?.toString() ?? "",
    );
  }
}
