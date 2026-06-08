class OrderEntity {
  final int? id;
  final String itemsDescription; // وصف سريع للمنتجات
  final double totalAmount;
  final String status; // Processing, Shipped, Delivered
  final String date;

  OrderEntity({
    this.id,
    required this.itemsDescription,
    required this.totalAmount,
    required this.status,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'itemsDescription': itemsDescription,
      'totalAmount': totalAmount,
      'status': status,
      'date': date,
    };
  }

  factory OrderEntity.fromMap(Map<String, dynamic> map) {
    return OrderEntity(
      id: map['id'],
      itemsDescription: map['itemsDescription'],
      totalAmount: map['totalAmount'],
      status: map['status'],
      date: map['date'],
    );
  }
}