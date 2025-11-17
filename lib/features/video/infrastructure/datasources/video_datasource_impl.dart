import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/video/domain/domain.dart';
import 'package:dio/dio.dart';

class VideoDatasourceImpl extends VideoDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<String> getStreamVideo(String token, String classId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/video/stream-video?class_id=$classId");

      String url = response.data['data'];
      return url;
    } on DioException catch (dioError) {
      if (dioError.response != null && dioError.response!.statusCode == 500) {
        // Aquí manejas específicamente el error 500
        return "500-ERROR-SERVER";
      } else {
        // Otros errores de HTTP o de red
        throw Exception("Error en la solicitud: ${dioError.message}");
      }
    } catch (e) {
      // Otros errores no relacionados con Dio
      throw Exception("Get stream video error: $e");
    }
  }
}
