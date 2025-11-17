import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchCourseQueryProvider = StateProvider<String>((ref) => "");

final searchCourseProvider =
    StateNotifierProvider<SearchCourseNotifier, SearchCourseState>(
  (ref) {
    return SearchCourseNotifier(
      ref: ref,
    );
  },
);

class SearchCourseNotifier extends StateNotifier<SearchCourseState> {
  final Ref ref;

  SearchCourseNotifier({required this.ref})
      : super(SearchCourseState(courseRelatedEntity: []));

  Future<List<CourseRelatedEntity>> searchCourseByQuery(String query) async {
    if (query.isEmpty) {
      state = state.copyWith(courseRelatedEntity: []);
      ref.read(searchCourseQueryProvider.notifier).update((state) => query);
      return [];
    }

    final courses = ref.read(courseRelatedProvider);
    final filteredTeams = filterCourseByQuery(courses.courses ?? [], query);

    state = state.copyWith(courseRelatedEntity: filteredTeams);
    ref.read(searchCourseQueryProvider.notifier).update((state) => query);

    return filteredTeams;
  }

  // Método para filtrar contactos por consulta
  List<CourseRelatedEntity> filterCourseByQuery(
      List<CourseRelatedEntity> courses, String query) {
    return courses.where((course) {
      return course.title.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Método para limpiar contactos y query
  void clearConversationsAndQuery() {
    ref.read(searchCourseQueryProvider.notifier).update((state) => "");
    state = state.copyWith(courseRelatedEntity: []);
  }

  // Método para manejar la desconexión del usuario
  Future<void> logout([String? errorMessage]) async {
    state = state.copyWith(
      courseRelatedEntity: [],
      errorMessage: errorMessage ?? "",
      isLoading: false,
    );
  }
}

class SearchCourseState {
  final List<CourseRelatedEntity> courseRelatedEntity;
  final String errorMessage;
  final bool isLoading;

  SearchCourseState({
    required this.courseRelatedEntity,
    this.errorMessage = "",
    this.isLoading = false,
  });

  SearchCourseState copyWith({
    List<CourseRelatedEntity>? courseRelatedEntity,
    String? errorMessage,
    bool? isLoading,
  }) =>
      SearchCourseState(
        courseRelatedEntity: courseRelatedEntity ?? this.courseRelatedEntity,
        errorMessage: errorMessage ?? this.errorMessage,
        isLoading: isLoading ?? this.isLoading,
      );
}
