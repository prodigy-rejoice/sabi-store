class Product {
  final String id;
  final String name;
  final String unitType;
  final double price;
  final int stockQuantity;
  final String category;
  final String? smallUnitName;
  final int? smallUnitQuantity;
  final String? imagePath;
  final int lowStockThreshold;

  const Product({
    required this.id,
    required this.name,
    this.unitType = 'Bag',
    required this.price,
    required this.stockQuantity,
    required this.category,
    this.smallUnitName,
    this.smallUnitQuantity,
    this.imagePath,
    this.lowStockThreshold = 5,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      unitType: json['unitType'] as String? ?? 'Bag',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      stockQuantity: (json['stockQuantity'] as num?)?.toInt() ?? 0,
      category: json['category'] as String? ?? '',
      smallUnitName: json['smallUnitName'] as String?,
      smallUnitQuantity: (json['smallUnitQuantity'] as num?)?.toInt(),
      imagePath: json['imagePath'] as String?,
      lowStockThreshold: (json['lowStockThreshold'] as num?)?.toInt() ?? 5,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'unitType': unitType,
      'price': price,
      'stockQuantity': stockQuantity,
      'category': category,
      'smallUnitName': smallUnitName,
      'smallUnitQuantity': smallUnitQuantity,
      'imagePath': imagePath,
      'lowStockThreshold': lowStockThreshold,
    };
  }
}
