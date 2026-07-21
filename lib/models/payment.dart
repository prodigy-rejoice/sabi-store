class Payment {
  final String transactionId;
  final String accountName;
  final String accountNumber;
  final String bankName;
  final double amount;
  final String status;
  final DateTime createdAt;

  const Payment({
    required this.transactionId,
    required this.accountName,
    required this.accountNumber,
    required this.bankName,
    required this.amount,
    required this.status,
    required this.createdAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      transactionId: json['transactionId'] as String? ?? '',
      accountName: json['accountName'] as String? ?? '',
      accountNumber: json['accountNumber'] as String? ?? '',
      bankName: json['bankName'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? 'PENDING',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transactionId': transactionId,
      'accountName': accountName,
      'accountNumber': accountNumber,
      'bankName': bankName,
      'amount': amount,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
