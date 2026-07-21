class ItemSoldEntry {
  final String name;
  final int quantity;
  final double totalPrice;

  const ItemSoldEntry({
    required this.name,
    required this.quantity,
    required this.totalPrice,
  });
}

class DailySummary {
  final DateTime date;
  final double totalSales;
  final double totalCollected;
  final double totalOwed;
  final String topItem;
  final int totalTransactions;
  final List<ItemSoldEntry> itemsSold;

  const DailySummary({
    required this.date,
    required this.totalSales,
    required this.totalCollected,
    required this.totalOwed,
    required this.topItem,
    required this.totalTransactions,
    this.itemsSold = const [],
  });

  factory DailySummary.fromJson(Map<String, dynamic> json) {
    return DailySummary(
      date: json['date'] != null
          ? DateTime.parse(json['date'] as String)
          : DateTime.now(),
      totalSales: (json['totalSales'] as num?)?.toDouble() ?? 0.0,
      totalCollected: (json['totalCollected'] as num?)?.toDouble() ?? 0.0,
      totalOwed: (json['totalOwed'] as num?)?.toDouble() ?? 0.0,
      topItem: json['topItem'] as String? ?? 'None',
      totalTransactions: (json['totalTransactions'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'totalSales': totalSales,
      'totalCollected': totalCollected,
      'totalOwed': totalOwed,
      'topItem': topItem,
      'totalTransactions': totalTransactions,
    };
  }
}
