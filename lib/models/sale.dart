class SaleItem {
  final String productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final String unit;

  const SaleItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    this.unit = 'pcs',
  });

  factory SaleItem.fromJson(Map<String, dynamic> json) {
    return SaleItem(
      productId: json['productId'] as String? ?? '',
      productName: json['productName'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0.0,
      unit: json['unit'] as String? ?? 'pcs',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'unit': unit,
    };
  }
}

class Sale {
  final String id;
  final List<SaleItem> items;
  final double totalAmount;
  final DateTime createdAt;
  final String rawText;
  final bool isPaid;
  final String? customerName;
  final String paymentMethod;
  final double amountPaid;
  final double amountOwed;
  final String status;
  final String? paymentReference;

  const Sale({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.createdAt,
    required this.rawText,
    this.isPaid = true,
    this.customerName,
    this.paymentMethod = 'cash',
    this.amountPaid = 0.0,
    this.amountOwed = 0.0,
    this.status = 'paid',
    this.paymentReference,
  });

  factory Sale.fromJson(Map<String, dynamic> json) {
    final total = (json['totalAmount'] as num?)?.toDouble() ?? 0.0;
    final legacyIsPaid = json['isPaid'] as bool? ?? true;

    return Sale(
      id: json['id'] as String? ?? '',
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => SaleItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalAmount: total,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      rawText: json['rawText'] as String? ?? '',
      isPaid: legacyIsPaid,
      customerName: json['customerName'] as String?,
      paymentMethod: json['paymentMethod'] as String? ?? 'cash',
      amountPaid: (json['amountPaid'] as num?)?.toDouble() ??
          (legacyIsPaid ? total : 0.0),
      amountOwed: (json['amountOwed'] as num?)?.toDouble() ??
          (legacyIsPaid ? 0.0 : total),
      status: json['status'] as String? ?? (legacyIsPaid ? 'paid' : 'pending'),
      paymentReference: json['paymentReference'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((e) => e.toJson()).toList(),
      'totalAmount': totalAmount,
      'createdAt': createdAt.toIso8601String(),
      'rawText': rawText,
      'isPaid': isPaid,
      'customerName': customerName,
      'paymentMethod': paymentMethod,
      'amountPaid': amountPaid,
      'amountOwed': amountOwed,
      'status': status,
      'paymentReference': paymentReference,
    };
  }
}
