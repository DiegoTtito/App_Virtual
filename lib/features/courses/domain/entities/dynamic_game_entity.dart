class DynamicGameEntity {
  int? id;
  String? gameType;
  String? title;
  dynamic detail;

  DynamicGameEntity({
    this.id,
    this.gameType,
    this.title,
    this.detail,
  });

  DynamicGameEntity copyWith({
    int? id,
    String? gameType,
    String? title,
    dynamic detail,
  }) {
    return DynamicGameEntity(
      id: id ?? this.id,
      gameType: gameType ?? this.gameType,
      title: title ?? this.title,
      detail: detail ?? this.detail,
    );
  }

  factory DynamicGameEntity.fromJson(Map<String, dynamic> json) {
    return DynamicGameEntity(
      id: json['game']['id'],
      gameType: json['game']['game_type'],
      title: json['game']['title'],
      detail: json['detail'] is List
          ? List<GameDetail>.from(
              json['detail'].map((x) => GameDetail.fromJson(x)))
          : json['detail'], // Assumes detail is a string if not a list
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'game': {
        'id': id,
        'game_type': gameType,
        'title': title,
      },
      'detail': detail is List<GameDetail>
          ? List<dynamic>.from(detail.map((x) => x.toJson()))
          : detail, // Keeps detail as string if it is an error message
    };
  }
}

class GameDetail {
  String? img;
  String? name;

  GameDetail({
    this.img,
    this.name,
  });

  factory GameDetail.fromJson(Map<String, dynamic> json) {
    return GameDetail(
      img: json['img'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'img': img,
      'name': name,
    };
  }
}
