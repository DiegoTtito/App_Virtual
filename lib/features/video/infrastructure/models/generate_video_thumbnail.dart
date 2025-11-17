import 'dart:io';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

class PersistentThumbnailCacheManager {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static void addThumbnailToCache(String lessonId, String filePath) {
    _prefs?.setString(lessonId, filePath);
  }

  static String? getThumbnailFromCache(String lessonId) {
    return _prefs?.getString(lessonId);
  }
}

class GenerateVideoThumbnail {
  static Future<File> getThumbnail(String videoUrl, String lessonId) async {
    final cachedFilePath =
        PersistentThumbnailCacheManager.getThumbnailFromCache(lessonId);
    if (cachedFilePath != null) {
      return File(cachedFilePath);
    }

    if (videoUrl == "500-ERROR-SERVER") {
      const imageUrl =
          "https://cdn.staticcrate.com/stock-hd/effects/footagecrate-red-error-icon@3X.png";
      final filename = await downloadImage(imageUrl, lessonId);
      return File(filename);
    }

    final filename = await VideoThumbnail.thumbnailFile(
      video: videoUrl,
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: ImageFormat.WEBP,
      quality: 100,
      maxHeight: 250,
      maxWidth: 250,
    );

    if (filename == null) {
      throw Exception('No se pudo generar la miniatura');
    }

    final thumbnail = File(filename);

    PersistentThumbnailCacheManager.addThumbnailToCache(
        lessonId, thumbnail.path);

    return thumbnail;
  }

  static Future<String> downloadImage(String url, String lessonId) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final documentDirectory = await getTemporaryDirectory();
        final filePath = '${documentDirectory.path}/$lessonId.png';
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        return filePath;
      }
      return 'ERROR-IN-DOWNLOAD-IMAGE';
    } catch (e) {
      return 'ERROR-IN-DOWNLOAD-IMAGE';
    }
  }

  static Future<void> getDefaultThumbnail(String lessonId) async {
    final cachedFilePath =
        PersistentThumbnailCacheManager.getThumbnailFromCache(lessonId);
    if (cachedFilePath != null) {
      return;
    }

    const imageUrl =
        "https://images.wondershare.com/recoverit/article/2019/11/common-video-errors-01.jpg";

    final httpResponse = await http.get(Uri.parse(imageUrl));
    if (httpResponse.statusCode == 200) {
      final directory = await getTemporaryDirectory();
      final filePath =
          path.join(directory.path, 'default_thumbnail_$lessonId.jpg');
      final file = File(filePath);

      await file.writeAsBytes(httpResponse.bodyBytes);

      PersistentThumbnailCacheManager.addThumbnailToCache(lessonId, filePath);
    } else {
      throw Exception('No se pudo descargar la imagen por defecto');
    }
  }
}
