class StudentFees {
  final bool status;
  final String studentId;
  final String? studentCode;
  final String? upiId; // Corrected to camelCase and renamed
  final Summary summary;
  final List<Installment> installments;
  final List<PaidFee> paidFees;
  final UpcomingFee upcomingFees;
  StudentFees({
    required this.status,
    required this.studentId,
    this.studentCode,
    required this.upiId, // Corrected here
    required this.summary,
    required this.installments,
    required this.paidFees,
    required this.upcomingFees,
  });

  factory StudentFees.fromJson(Map<String, dynamic> json) {
    return StudentFees(
      status: json['status'] ?? false,
      studentId: json['student_id'].toString(),
      studentCode: json['student_code']?.toString(),
      summary: Summary.fromJson(json['summary']),
      upiId: json['upi_id'], // Corrected to match the variable name
      installments: (json['installments'] as List<dynamic>? ?? [])
          .map((i) => Installment.fromJson(i))
          .toList(),
      paidFees: (json['paid_fees'] as List<dynamic>? ?? [])
          .map((p) => PaidFee.fromJson(p))
          .toList(),
      upcomingFees: UpcomingFee.fromJson(json['upcoming_fees']),
    );
  }
}

class Summary {
  final int totalInstallments;
  final double totalPaidAmount;
  final int totalPayments;

  Summary({
    required this.totalInstallments,
    required this.totalPaidAmount,
    required this.totalPayments,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      totalInstallments: json['total_installments'] ?? 0,
      totalPaidAmount:
          double.tryParse(json['total_paid_amount'].toString()) ?? 0.0,
      totalPayments: json['total_payments'] ?? 0,
    );
  }
}

class Installment {
  final String id;
  final String stdId;
  final String stdCode;
  final String batchId;
  final String instType;
  final double amount;
  final String? instDate;
  final String createdAt;
  final String updatedAt;

  Installment({
    required this.id,
    required this.stdId,
    required this.stdCode,
    required this.batchId,
    required this.instType,
    required this.amount,
    this.instDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Installment.fromJson(Map<String, dynamic> json) {
    return Installment(
      id: json['id'].toString(),
      stdId: json['std_id'].toString(),
      stdCode: json['std_code'].toString(),
      batchId: json['batch_id'].toString(),
      instType: json['inst_type'].toString(),
      amount: double.tryParse(json['amount'].toString()) ?? 0.0,
      instDate: json['inst_date'],
      createdAt: json['created_at'].toString(),
      updatedAt: json['updated_at'].toString(),
    );
  }
}

class PaidFee {
  final String id;
  final String feesType;
  final double payable_amount;
  final String feesDate;
  final String paidBy;
  final String created_at;

  PaidFee({
    required this.id,
    required this.feesType,
    required this.payable_amount,
    required this.feesDate,
    required this.paidBy,
    required this.created_at,
  });

  factory PaidFee.fromJson(Map<String, dynamic> json) {
    return PaidFee(
      id: json['id'].toString(),
      feesType: json['fees_type'].toString(),
      payable_amount: double.tryParse(json['payable_amount'].toString()) ?? 0.0,
      feesDate: json['fees_date'].toString(),
      paidBy: json['paid_by'].toString(),
      created_at: json['created_at'].toString(),
    );
  }
}

class UpcomingFee {
  final String id;
  final String stdId;
  final String stdCode;
  final String batchId;
  final String instType;
  final double amount;
  final String? instDate;
  final String createdAt;
  final String updatedAt;

  UpcomingFee({
    required this.id,
    required this.stdId,
    required this.stdCode,
    required this.batchId,
    required this.instType,
    required this.amount,
    this.instDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UpcomingFee.fromJson(Map<String, dynamic> json) {
    return UpcomingFee(
      id: json['id'].toString(),
      stdId: json['std_id'].toString(),
      stdCode: json['std_code'].toString(),
      batchId: json['batch_id'].toString(),
      instType: json['inst_type'].toString(),
      amount: double.tryParse(json['amount'].toString()) ?? 0.0,
      instDate: json['inst_date'],
      createdAt: json['created_at'].toString(),
      updatedAt: json['updated_at'].toString(),
    );
  }
}
