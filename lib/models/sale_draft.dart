class SaleDraft {
  final String itemName;
  final double quantity;
  final String unit;
  final double totalPrice;
  final String paymentMethod;
  final String? customerName;
  final double? amountPaid;
  final String rawTranscript;

  const SaleDraft({
    required this.itemName,
    required this.quantity,
    required this.unit,
    required this.totalPrice,
    required this.paymentMethod,
    this.customerName,
    this.amountPaid,
    required this.rawTranscript,
  });

  factory SaleDraft.fromJson(Map<String, dynamic> json, {String rawTranscript = ''}) {
    return SaleDraft(
      itemName: json['itemName'] as String? ?? 'Item',
      quantity: (json['quantity'] as num?)?.toDouble() ?? 1.0,
      unit: json['unit'] as String? ?? 'pcs',
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: (json['paymentMethod'] as String? ?? 'cash').toLowerCase(),
      customerName: json['customerName'] as String?,
      amountPaid: (json['amountPaid'] as num?)?.toDouble(),
      rawTranscript: rawTranscript,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'itemName': itemName,
      'quantity': quantity,
      'unit': unit,
      'totalPrice': totalPrice,
      'paymentMethod': paymentMethod,
      'customerName': customerName,
      'amountPaid': amountPaid,
      'rawTranscript': rawTranscript,
    };
  }
}
