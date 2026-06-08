class FavoriteEntity {
  final int? id;
  final int productId;
  final String productName;
  final String productImage;
  final double productPrice;
  final String addedDate;

  FavoriteEntity({
    this.id,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.productPrice,
    required this.addedDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'productPrice': productPrice,
      'addedDate': addedDate,
    };
  }

  factory FavoriteEntity.fromMap(Map<String, dynamic> map) {
    return FavoriteEntity(
      id: map['id'],
      productId: map['productId'],
      productName: map['productName'],
      productImage: map['productImage'],
      productPrice: map['productPrice'],
      addedDate: map['addedDate'],
    );
  }
}