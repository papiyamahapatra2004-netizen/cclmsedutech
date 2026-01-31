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
  final String theoryStartTime;
  final String theoryEndTime;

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
    required this.theoryStartTime,
    required this.theoryEndTime,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      status: json['status'],
      stdId: json['std_id'],
      stdName: json['std_name'],
      gender: json['gender'],
      guardianName: json['guardian_name'],
      stdMobile: json['std_mobile'],
      guardianMob: json['guardian_mob'],
      batchId: json['batch_id'],
      courseId: json['course_id'],
      sem: json['sem'],
      address: json['address'],
      caste: json['caste'],
      totalFees: json['total_fees'],
      discount: json['discount'],
      payableAmount: json['payble_amount'],
      admissionDate: json['admission_date'],
      paymentType: json['payment_type'],
      wilNo: json['wil_no'],
      image: json['image'],
      emailId: json['email_id'] ?? "",
      approveStatus: json['approve_status'],
      approveDate: json['approve_date'],
      courseName: json['course_name'],
      batchName: json['batch_name'],
      theoryStartTime: json['theory_start_time'],
      theoryEndTime: json['theory_end_time'],
    );
  }
}
