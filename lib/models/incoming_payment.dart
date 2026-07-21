class IncomingPayment {
  final String id;
  final String title;
  final String timestamp;
  final double amount;
  final bool isMatched;
  final String? linkedSaleId;
  final bool isBankTransfer;

  const IncomingPayment({
    required this.id,
    required this.title,
    required this.timestamp,
    required this.amount,
    required this.isMatched,
    this.linkedSaleId,
    this.isBankTransfer = false,
  });

  factory IncomingPayment.fromJson(Map<String, dynamic> json) {
    return IncomingPayment(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      timestamp: json['timestamp'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      isMatched: json['isMatched'] as bool? ?? false,
      linkedSaleId: json['linkedSaleId'] as String?,
      isBankTransfer: json['isBankTransfer'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'timestamp': timestamp,
      'amount': amount,
      'isMatched': isMatched,
      'linkedSaleId': linkedSaleId,
      'isBankTransfer': isBankTransfer,
    };
  }
}
