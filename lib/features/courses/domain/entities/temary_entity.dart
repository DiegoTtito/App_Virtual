import 'dart:convert';

TemaryEntity temaryEntityFromJson(Map<String, dynamic> json) =>
    TemaryEntity.fromJson(json);

String temaryEntityToJson(TemaryEntity data) => json.encode(data.toJson());

class TemaryEntity {
  final String title;
  final List<Module> modules;

  TemaryEntity({
    required this.title,
    required this.modules,
  });

  TemaryEntity copyWith({
    String? title,
    List<Module>? modules,
  }) =>
      TemaryEntity(
        title: title ?? this.title,
        modules: modules ?? this.modules,
      );

  factory TemaryEntity.fromJson(Map<String, dynamic> json) => TemaryEntity(
        title: json["title"],
        modules:
            List<Module>.from(json["modules"].map((x) => Module.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "modules": List<dynamic>.from(modules.map((x) => x.toJson())),
      };
}

class Module {
  final String name;
  final List<Lesson> lessons;

  Module({
    required this.name,
    required this.lessons,
  });

  Module copyWith({
    String? name,
    List<Lesson>? lessons,
  }) =>
      Module(
        name: name ?? this.name,
        lessons: lessons ?? this.lessons,
      );

  factory Module.fromJson(Map<String, dynamic> json) => Module(
        name: json["name"],
        lessons:
            List<Lesson>.from(json["lessons"].map((x) => Lesson.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "lessons": List<dynamic>.from(lessons.map((x) => x.toJson())),
      };
}

class Lesson {
  final int id;
  final String name;
  final String? time; // Modificación aquí
  final String url;
  final String description;

  Lesson({
    required this.id,
    required this.name,
    this.time, // Modificación aquí
    required this.url,
    required this.description,
  });

  Lesson copyWith({
    int? id,
    String? name,
    String? time,
    String? url,
    String? description,
  }) =>
      Lesson(
        id: id ?? this.id,
        name: name ?? this.name,
        time: time ?? this.time,
        url: url ?? this.url,
        description: description ?? this.description,
      );

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
        id: json["id"],
        name: json["name"],
        time: json["time"],
        url: json["url"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "time": time,
        "url": url,
        "description": description,
      };
}
