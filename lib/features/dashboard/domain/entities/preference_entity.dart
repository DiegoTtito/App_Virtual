class PreferenceEntity {
  final int id;
  final int? categoriesId;
  final String name;
  final String icon;

  PreferenceEntity({
    required this.id,
    required this.name,
    required this.icon,
    this.categoriesId,
  });

  factory PreferenceEntity.fromJson(Map<String, dynamic> json) {
    return PreferenceEntity(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
      categoriesId: json['categories_id'] ?? -1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'categories_id': categoriesId,
    };
  }
}
