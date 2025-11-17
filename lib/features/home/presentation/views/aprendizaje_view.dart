import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/ranking/presentation/views/clasificacion_view.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AprendizajeView extends ConsumerWidget {
  final String commingFrom;
  const AprendizajeView({super.key, required this.commingFrom});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursePurchasedProvider);

    return _buildBody(courses, ref, commingFrom);
  }

  Widget _buildBody(
      CoursePurchasedState courses, WidgetRef ref, String commingFrom) {
    if (courses.isLoadingPurchasedCourses) {
      // Si los cursos se están cargando, muestra un indicador de progreso
      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    } else if (courses.errorMessage.isNotEmpty) {
      // Si hay un error en los cursos, muestra un widget de reintento
      return RetryWidget(
        errorMessage: courses.errorMessage,
        onPressed: () =>
            ref.read(coursePurchasedProvider.notifier).getPurchasedCourses(),
      );
    } else if (courses.coursesPurchased != null &&
        courses.coursesPurchased!.isNotEmpty) {
      // Si hay cursos disponibles, muestra la vista de contactos
      return commingFrom == "aprendizaje"
          ? const AprendizajeViewWidget()
          : const ClasificacionView();
    } else {
      // Si no hay cursos disponibles, muestra un mensaje informativo
      return const Center(child: Text("No hay cursos disponibles."));
    }
  }
}
