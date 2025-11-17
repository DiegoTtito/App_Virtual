import 'package:app_vcr/features/video/domain/domain.dart';
import 'package:app_vcr/features/video/infrastructure/infrastructure.dart';

class VideoRepositoryImpl extends VideoRepository {
  final VideoDatasource datasource;

  VideoRepositoryImpl({VideoDatasource? datasource})
      : datasource = datasource ?? VideoDatasourceImpl();

  @override
  Future<String> getStreamVideo(String token, String classId) {
    return datasource.getStreamVideo(token, classId);
  }
}
