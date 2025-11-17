class SellEntity {
  final int id;
  final String photo;
  final String title;
  final double price;

  SellEntity({
    required this.id,
    required this.photo,
    required this.title,
    required this.price,
  });

  factory SellEntity.fromJson(Map<String, dynamic> json) {
    return SellEntity(
      id: json['id'],
      photo: json['photo'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'photo': photo,
      'title': title,
      'price': price,
    };
  }
}
