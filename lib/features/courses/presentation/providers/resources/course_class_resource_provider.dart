import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/repositories/course_class_resource_repository_impl.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final classResourceProvider = StateNotifierProvider<CourseClassResourceNotifier,
    CourseClassResourceState>((ref) {
  final repository = CourseClassResourceRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseClassResourceNotifier(
    repository: repository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseClassResourceNotifier
    extends StateNotifier<CourseClassResourceState> {
  final CourseClassResourceRepository _repository;
  final KeyValueStorageService keyValueStorageService;

  CourseClassResourceNotifier({
    required CourseClassResourceRepository repository,
    required this.keyValueStorageService,
  })  : _repository = repository,
        super(CourseClassResourceState.initial());

  Future<void> getCourseClassResources(String className) async {
    final token = await keyValueStorageService.getValue<String>("token");
    if (token == null) return logout("Token no encontrado.");

    state = state.copyWith(isLoading: true, hasError: false, errorMessage: '');
    try {
      final resources =
          await _repository.getCourseClassResources(token, className);
      state = state.copyWith(resources: resources, isLoading: false);
    } catch (e) {
      state = state.copyWith(
          isLoading: false, hasError: true, errorMessage: e.toString());
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = CourseClassResourceState(
        resources: [],
        isLoading: false,
        hasError: false,
        errorMessage: errorMessage ?? '',
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseClassResourceState {
  final List<ResourceEntity> resources;
  final bool isLoading;
  final bool hasError;
  final String errorMessage;

  CourseClassResourceState({
    required this.resources,
    required this.isLoading,
    required this.hasError,
    required this.errorMessage,
  });

  factory CourseClassResourceState.initial() {
    return CourseClassResourceState(
      resources: [],
      isLoading: false,
      hasError: false,
      errorMessage: '',
    );
  }

  CourseClassResourceState copyWith({
    List<ResourceEntity>? resources,
    bool? isLoading,
    bool? hasError,
    String? errorMessage,
  }) {
    return CourseClassResourceState(
      resources: resources ?? this.resources,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
