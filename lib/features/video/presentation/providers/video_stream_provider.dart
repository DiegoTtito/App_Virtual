import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:app_vcr/features/video/domain/domain.dart';
import 'package:app_vcr/features/video/infrastructure/infrastructure.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';

final videoStreamProvider =
    StateNotifierProvider<VideoStreamNotifier, VideoStreamState>((ref) {
  final videoRepository = VideoRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return VideoStreamNotifier(
    videoRepository: videoRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class VideoStreamNotifier extends StateNotifier<VideoStreamState> {
  final VideoRepository videoRepository;
  final KeyValueStorageService keyValueStorageService;

  VideoStreamNotifier({
    required this.videoRepository,
    required this.keyValueStorageService,
  }) : super(VideoStreamState());

  Future<void> getStreamVideo(String classId) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingVideoStream: true);
      final videoStreamResponse =
          await videoRepository.getStreamVideo(token, classId);
      VideoPlayerController? newVideoController;
      newVideoController =
          VideoPlayerController.networkUrl(Uri.parse(videoStreamResponse));
      state = state.copyWith(
        urlVideo: videoStreamResponse,
        isLoadingVideoStream: false,
        errorMessage: "",
        videoController: newVideoController,
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> setVideoController(String urlVideo, String classId) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingVideoStream: true);
      await getStreamVideo(classId);
      VideoPlayerController? newVideoController;
      newVideoController =
          VideoPlayerController.networkUrl(Uri.parse(urlVideo));

      state = state.copyWith(
        isLoadingVideoStream: false,
        errorMessage: "",
        videoController: newVideoController,
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = VideoStreamState(
        urlVideo: null,
        isLoadingVideoStream: false,
        errorMessage: errorMessage ?? "",
        videoController: null,
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class VideoStreamState {
  final String? urlVideo;
  final bool isLoadingVideoStream;
  final String errorMessage;
  final VideoPlayerController? videoController;
  VideoStreamState({
    this.urlVideo,
    this.videoController,
    this.isLoadingVideoStream = false,
    this.errorMessage = "",
  });

  VideoStreamState copyWith({
    String? urlVideo,
    bool? isLoadingVideoStream,
    String? errorMessage,
    VideoPlayerController? videoController,
  }) =>
      VideoStreamState(
        urlVideo: urlVideo ?? this.urlVideo,
        isLoadingVideoStream: isLoadingVideoStream ?? this.isLoadingVideoStream,
        errorMessage: errorMessage ?? this.errorMessage,
        videoController: videoController ?? this.videoController,
      );
}
