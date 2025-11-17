// Definimos un tipo de callback para la búsqueda de chats
import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';

typedef SearchCourseCallback = Future<List<CourseRelatedEntity>> Function(
    String query);

class SearchCoursesDelegate extends SearchDelegate<CourseRelatedEntity?> {
  final SearchCourseCallback searchCourse;
  List<CourseRelatedEntity> initialCourse;
  StreamController<List<CourseRelatedEntity>> debounceCourse =
      StreamController.broadcast();
  StreamController<bool> isLoadingStream = StreamController.broadcast();
  Timer? _debounceTimer;

  SearchCoursesDelegate({
    required this.initialCourse,
    super.searchFieldLabel,
    super.searchFieldStyle,
    super.searchFieldDecorationTheme,
    super.keyboardType,
    super.textInputAction,
    required this.searchCourse,
  });

  // Método para limpiar los streams al cerrar la búsqueda
  void clearStreams() {
    debounceCourse.close();
  }

  // Método para manejar cambios en la consulta de búsqueda
  void _onQueryChanges(String query) {
    isLoadingStream.add(true);
    //Si el timer está activo se va limpiar
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    //Luego de 500 milesimas inicia la búsqueda
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      if (debounceCourse.isClosed) return;
      final asesorTeam = await searchCourse(query);
      initialCourse = asesorTeam;
      debounceCourse.add(asesorTeam);
      isLoadingStream.add(false);
    });
  }

  // Método para construir los resultados y sugerencias
  Widget _buildResultsAndSuggestions() {
    return StreamBuilder(
      initialData: initialCourse,
      stream: debounceCourse.stream,
      builder: (context, snapshot) {
        final courses = snapshot.data ?? [];
        return ListView.builder(
          itemCount: courses.length,
          itemBuilder: (context, index) {
            final course = courses[index];
            return InkWell(
                onTap: () {
                  clearStreams();
                  close(context, course);
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: MarketCourseCardWidget(
                    course: course,
                  ),
                ));
          },
        );
      },
    );
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    return ThemeData(
        appBarTheme: const AppBarTheme(
          elevation: 0,
          color: ColorsCustom.darkColor2,
        ),
        inputDecorationTheme:
            const InputDecorationTheme(border: InputBorder.none));
  }

  @override
  String get searchFieldLabel => "Buscar curso";

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      StreamBuilder(
        initialData: false,
        stream: isLoadingStream.stream,
        builder: (context, snapshot) {
          if (snapshot.data ?? false) {
            return SpinPerfect(
              duration: const Duration(seconds: 20),
              spins: 10,
              child: IconButton(
                splashRadius: 20,
                onPressed: () => query = "",
                icon: const Icon(Icons.refresh_rounded),
              ),
            );
          }
          return FadeIn(
            animate: query.isNotEmpty,
            child: IconButton(
              splashRadius: 20,
              onPressed: () => query = "",
              icon: const Icon(Icons.clear),
            ),
          );
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      splashRadius: 20,
      onPressed: () {
        clearStreams();
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildResultsAndSuggestions();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    _onQueryChanges(query);
    return _buildResultsAndSuggestions();
  }
}
