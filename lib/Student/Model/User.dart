// class UserModel {
//   final int id;
//   final int status;
//   final String stdId;
//   final String stdName;
//   final String gender;
//   final String guardianName;
//   final String stdMobile;
//   final String guardianMob;
//   final int batchId;
//   final int courseId;
//   final String sem;
//   final String address;
//   final String caste;
//   final int totalFees;
//   final int discount;
//   final int payableAmount;
//   final String admissionDate;
//   final String paymentType;
//   final String wilNo;
//   final String image;
//   final String emailId;
//   final int approveStatus;
//   final String approveDate;
//   final String courseName;
//   final String batchName;
//   final List scheduleTime;
//   final String two_factor_key;
//   final String two_factor_expires_at;
//   final String device_id;
//   UserModel({
//     required this.id,
//     required this.status,
//     required this.stdId,
//     required this.stdName,
//     required this.gender,
//     required this.guardianName,
//     required this.stdMobile,
//     required this.guardianMob,
//     required this.batchId,
//     required this.courseId,
//     required this.sem,
//     required this.address,
//     required this.caste,
//     required this.totalFees,
//     required this.discount,
//     required this.payableAmount,
//     required this.admissionDate,
//     required this.paymentType,
//     required this.wilNo,
//     required this.image,
//     required this.emailId,
//     required this.approveStatus,
//     required this.approveDate,
//     required this.courseName,
//     required this.batchName,
//     required this.scheduleTime,
//     required this.two_factor_key,
//     required this.two_factor_expires_at,
//     required this.device_id,
//   });

//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json['id'] != null ? int.parse(json['id'].toString()) : 0,
//       status: json['status'] != null ? int.parse(json['status'].toString()) : 0,

//       stdId: json['std_id'] ?? "",
//       stdName: json['std_name'] ?? "",
//       gender: json['gender'] ?? "",
//       guardianName: json['guardian_name'] ?? "",
//       stdMobile: json['std_mobile'] ?? "",
//       guardianMob: json['guardian_mob'] ?? "",

//       batchId: json['batch_id'] != null
//           ? int.parse(json['batch_id'].toString())
//           : 0,
//       courseId: json['course_id'] != null
//           ? int.parse(json['course_id'].toString())
//           : 0,

//       sem: json['sem'] ?? "",
//       address: json['address'] ?? "",
//       caste: json['caste'] ?? "",

//       totalFees: json['total_fees'] != null
//           ? int.parse(json['total_fees'].toString())
//           : 0,
//       discount: json['discount'] != null
//           ? int.parse(json['discount'].toString())
//           : 0,
//       payableAmount: json['payble_amount'] != null
//           ? int.parse(json['payble_amount'].toString())
//           : 0,

//       admissionDate: json['admission_date'] ?? "",
//       paymentType: json['payment_type'] ?? "",
//       wilNo: json['wil_no'] ?? "",
//       image: json['image'] ?? "",
//       emailId: json['email_id'] ?? "",

//       approveStatus: json['approve_status'] != null
//           ? int.parse(json['approve_status'].toString())
//           : 0,
//       approveDate: json['approve_date'] ?? "",

//       courseName: json['course_name'] ?? "",
//       batchName: json['batch_name'] ?? "",
//       scheduleTime: List.from(json['schedule_time'] ?? []),
//       two_factor_key: json['two_factor_key'] ?? "",
//       two_factor_expires_at: json['two_factor_expires_at'] ?? "",
//       device_id: json['device_id'] ?? "",
//     );
//   }
// }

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
  final int branchId;
  final String branchName;
  final String branchCode;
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
  final List scheduleTime;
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
    required this.branchId,
    required this.branchName,
    required this.branchCode,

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
    required this.scheduleTime,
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
      branchId: json['branch_id'] != null
          ? int.parse(json['branch_id'].toString())
          : 0,
      branchName: json['branch_name']?.toString() ?? "",
      branchCode: json['branch_code']?.toString() ?? "",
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
      scheduleTime: List.from(json['schedule_time'] ?? []),
      two_factor_key: json['two_factor_key'] == null
          ? ""
          : json['two_factor_key'].toString(),
      two_factor_expires_at: json['two_factor_expires_at'] == null
          ? ""
          : json['two_factor_expires_at'].toString(),

      device_id: json['device_id']?.toString() ?? "",
    );
  }
}
