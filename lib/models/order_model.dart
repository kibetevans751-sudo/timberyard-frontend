class OrderModel {
  final String id;
  final String orderNumber;
  final String timber;
  final String timberTitle;
  final String buyer;
  final String buyerName;
  final String seller;
  final String sellerName;
  final int quantity;
  final double pricePerUnit;
  final double totalAmount;
  final String status;
  final String paymentStatus;
  final String? paymentMethod;
  final String deliveryAddress;
  final String? deliveryNotes;
  final DateTime? estimatedDelivery;
  final DateTime createdAt;
  final DateTime updatedAt;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.timber,
    required this.timberTitle,
    required this.buyer,
    required this.buyerName,
    required this.seller,
    required this.sellerName,
    required this.quantity,
    required this.pricePerUnit,
    required this.totalAmount,
    required this.status,
    required this.paymentStatus,
    this.paymentMethod,
    required this.deliveryAddress,
    this.deliveryNotes,
    this.estimatedDelivery,
    required this.createdAt,
    required this.updatedAt,
  });

  String get totalFormatted => 'KES ${totalAmount.toStringAsFixed(2)}';
  bool get canCancel => status == 'pending' || status == 'processing';
  bool get isPaid => paymentStatus == 'completed';

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id']?.toString() ?? '',
      orderNumber: json['order_number'] ?? '',
      timber: json['timber']?.toString() ?? '',
      timberTitle: json['timber_title'] ?? '',
      buyer: json['buyer']?.toString() ?? '',
      buyerName: json['buyer_name'] ?? '',
      seller: json['seller']?.toString() ?? '',
      sellerName: json['seller_name'] ?? '',
      quantity: json['quantity'] ?? 0,
      pricePerUnit: (json['price_per_unit'] ?? 0.0).toDouble(),
      totalAmount: (json['total_amount'] ?? 0.0).toDouble(),
      status: json['status'] ?? 'pending',
      paymentStatus: json['payment_status'] ?? 'pending',
      paymentMethod: json['payment_method'],
      deliveryAddress: json['delivery_address'] ?? '',
      deliveryNotes: json['delivery_notes'],
      estimatedDelivery: json['estimated_delivery'] != null
          ? DateTime.parse(json['estimated_delivery'])
          : null,
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updated_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_number': orderNumber,
      'timber': timber,
      'quantity': quantity,
      'delivery_address': deliveryAddress,
      'delivery_notes': deliveryNotes,
    };
  }
}
