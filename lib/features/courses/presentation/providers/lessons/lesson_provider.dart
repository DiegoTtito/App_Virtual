import 'package:app_vcr/features/courses/domain/entities/temary_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseLessonProvider =
    StateNotifierProvider<CourseLessonNotifier, CourseLessonState>((ref) {
  return CourseLessonNotifier();
});

class CourseLessonState {
  final List<Lesson> lessons;
  final int currentIndex;

  CourseLessonState({required this.lessons, this.currentIndex = 0});

  Lesson get currentLesson => lessons.isNotEmpty
      ? lessons[currentIndex]
      : throw Exception('No lessons available');
}

class CourseLessonNotifier extends StateNotifier<CourseLessonState> {
  CourseLessonNotifier() : super(CourseLessonState(lessons: []));

  void loadLessons(List<Lesson> lessons) {
    state = CourseLessonState(lessons: lessons);
  }

  void nextLesson() {
    if (state.currentIndex < state.lessons.length - 1) {
      state = CourseLessonState(
          lessons: state.lessons, currentIndex: state.currentIndex + 1);
    }
  }

  void previousLesson() {
    if (state.currentIndex > 0) {
      state = CourseLessonState(
          lessons: state.lessons, currentIndex: state.currentIndex - 1);
    }
  }

  String getPreviousLessonId() {
    if (state.currentIndex > 0) {
      return state.lessons[state.currentIndex - 1].id.toString();
    } else {
      return state.lessons[state.currentIndex].id.toString();
    }
  }

  String getNextLessonId() {
    if (state.currentIndex < state.lessons.length - 1) {
      return state.lessons[state.currentIndex + 1].id.toString();
    } else {
      return state.lessons[state.currentIndex].id.toString();
    }
  }

  Lesson getLessonById(String lessonId) {
    return state.lessons
        .firstWhere((lesson) => lesson.id.toString() == lessonId);
  }

  void updateCurrentIndex(String lessonId) {
    var index = 0;
    for (var i = 0; i < state.lessons.length; i++) {
      if (state.lessons[i].id.toString() == lessonId) {
        index = i;
        break;
      }
    }

    if (index != -1) {
      state = CourseLessonState(lessons: state.lessons, currentIndex: index);
    }
  }
}

List<Lesson> getAllLessons(TemaryEntity temary) {
  List<Lesson> allLessons = [];

  for (Module module in temary.modules) {
    allLessons.addAll(module.lessons);
  }

  return allLessons;
}
