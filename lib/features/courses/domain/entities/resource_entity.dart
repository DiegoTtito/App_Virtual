class ResourceEntity {
  final int id;
  final int classId;
  final String resourceFile;
  final String createdAt;
  final String updatedAt;
  final String filename;

  ResourceEntity({
    required this.id,
    required this.classId,
    required this.resourceFile,
    required this.createdAt,
    required this.updatedAt,
    required this.filename,
  });

  factory ResourceEntity.fromJson(Map<String, dynamic> json) {
    return ResourceEntity(
      id: json['id'],
      classId: json['class_id'],
      resourceFile: json['resource_file'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      filename: json['filename'],
    );
  }
}
