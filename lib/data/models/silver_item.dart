class SilverItem {
  final int? id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  SilverItem({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });

  // تحويل الكائن إلى Map لتخزينه في قاعدة البيانات
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
    };
  }

  // إنشاء كائن من البيانات الموجودة في قاعدة البيانات
  factory SilverItem.fromMap(Map<String, dynamic> map) {
    return SilverItem(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      price: map['price'],
      imageUrl: map['imageUrl'],
      category: map['category'],
    );
  }
}
