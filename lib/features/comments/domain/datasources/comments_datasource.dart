import 'package:app_vcr/features/comments/domain/domain.dart';

abstract class CommentsDatasource {
  Future<List<CommentClassEntity>> getShowCommentsClass(
      String token, String classId);
  Future<String> sendCommentClass(
    String token,
    String emisorId,
    String receptorId,
    String classId,
    String comment,
  );
}
