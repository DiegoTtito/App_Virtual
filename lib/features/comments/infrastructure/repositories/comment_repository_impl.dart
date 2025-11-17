import 'package:app_vcr/features/comments/domain/domain.dart';
import 'package:app_vcr/features/comments/infrastructure/infrastructure.dart';

class CommentRepositoryImpl extends CommentRepository {
  final CommentsDatasource datasource;

  CommentRepositoryImpl({CommentsDatasource? datasource})
      : datasource = datasource ?? CommentDatasourceImpl();

  @override
  Future<List<CommentClassEntity>> getShowCommentsClass(
      String token, String classId) {
    return datasource.getShowCommentsClass(token, classId);
  }

  @override
  Future<String> sendCommentClass(
    String token,
    String emisorId,
    String receptorId,
    String classId,
    String comment,
  ) {
    return datasource.sendCommentClass(
      token,
      emisorId,
      receptorId,
      classId,
      comment,
    );
  }
}
