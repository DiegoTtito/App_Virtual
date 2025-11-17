class RankingEntity {
  final int id;
  final String username;
  final String photo;
  final String latestRecord;
  final int totalPoints;
  final double avgTime;

  RankingEntity({
    required this.id,
    required this.username,
    required this.photo,
    required this.latestRecord,
    required this.totalPoints,
    required this.avgTime,
  });

  factory RankingEntity.fromJson(Map<String, dynamic> json) {
    return RankingEntity(
      id: json['id'],
      username: json['username'],
      photo: json['photo'],
      latestRecord: json['latest_record'],
      totalPoints: int.parse(json['total_points']),
      avgTime: double.parse(json['avg_time']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'photo': photo,
      'latest_record': latestRecord,
      'total_points': totalPoints.toString(),
      'avg_time': avgTime.toStringAsFixed(4),  // Usar toStringAsFixed para mantener la precisión del campo 'avg_time'
    };
  }
}
