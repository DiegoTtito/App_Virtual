import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service_impl.dart';
import 'package:app_vcr/features/video/domain/repositories/video_repository.dart';
import 'package:app_vcr/features/video/infrastructure/repositories/video_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final videoUrlProvider =
    StateNotifierProvider.family<VideoUrlNotifier, VideoUrlState, String>(
        (ref, lessonId) {
  final videoRepository = VideoRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();
  return VideoUrlNotifier(
      videoRepository: videoRepository,
      keyValueStorageService: keyValueStorageService);
});

class VideoUrlNotifier extends StateNotifier<VideoUrlState> {
  final VideoRepository videoRepository;
  final KeyValueStorageService keyValueStorageService;

  VideoUrlNotifier({
    required this.videoRepository,
    required this.keyValueStorageService,
  }) : super(VideoUrlState());

  Future<void> fetchVideoUrl(String lessonId) async {
    state = state.copyWith(isLoading: true);
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) {
        state = state.copyWith(
            isLoading: false, errorMessage: "Token no encontrado.");
        return;
      }
      String videoUrl = await videoRepository.getStreamVideo(token, lessonId);

      state = state.copyWith(urlVideo: videoUrl, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }
}

class VideoUrlState {
  final String? urlVideo;
  final bool isLoading;
  final String? errorMessage;

  VideoUrlState({
    this.urlVideo,
    this.isLoading = false,
    this.errorMessage,
  });

  VideoUrlState copyWith({
    String? urlVideo,
    bool? isLoading,
    String? errorMessage,
  }) {
    return VideoUrlState(
      urlVideo: urlVideo ?? this.urlVideo,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
