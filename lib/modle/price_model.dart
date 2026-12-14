class PriceModel {
  final double price;
  final DateTime timestamp;

  const PriceModel({required this.price, required this.timestamp});

  factory PriceModel.fromJson(Map<String, dynamic> json) {
    return PriceModel(
      price: (json['price'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
