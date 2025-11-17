class AchievementEntity {
  final int id;
  final String name;
  final String description;
  final String icon;
  final int level;
  final bool obtained;

  AchievementEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.level,
    required this.obtained,
  });

  AchievementEntity copyWith({
    int? id,
    String? name,
    String? description,
    String? icon,
    int? level,
    bool? obtained,
  }) {
    return AchievementEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      level: level ?? this.level,
      obtained: obtained ?? this.obtained,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'icon': icon,
      'level': level,
      'obtained': obtained,
    };
  }

  factory AchievementEntity.fromJson(Map<String, dynamic> map) {
    return AchievementEntity(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      icon: map['icon'],
      level: map['level'],
      obtained: map['obtained'],
    );
  }
}
