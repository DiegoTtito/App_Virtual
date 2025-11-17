import 'dart:convert';

import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/comments/domain/domain.dart';
import 'package:dio/dio.dart';

class CommentDatasourceImpl extends CommentsDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<List<CommentClassEntity>> getShowCommentsClass(
      String token, String classId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response =
          await dio.get("/comments/show-comments?class_id=$classId");

      if (response.data is List) {
        // Convertir los datos de comentarios a la lista de entidades
        List<CommentClassEntity> comments = (response.data as List<dynamic>)
            .map((commentData) => CommentClassEntity.fromJson(commentData))
            .toList();

        return comments;
      } else {
        // Manejar el caso en el que no hay comentarios
        return [];
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<String> sendCommentClass(
    String token,
    String emisorId,
    String receptorId,
    String classId,
    String comment,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final data = {
        "issuing_user_id": emisorId,
        "receiving_user_id": receptorId,
        "class_id": classId,
        "comments": comment
      };

      final response =
          await dio.post("/comments/send-comments", data: json.encode(data));

      String rsp = response.data["message"];
      return rsp;
    } catch (e) {
      throw handleError(e);
    }
  }
}
