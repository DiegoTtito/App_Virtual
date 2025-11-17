import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CertificacionesView extends ConsumerWidget {
  const CertificacionesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursePurchasedProvider);

    return _buildBody(courses, ref);
  }

  Widget _buildBody(CoursePurchasedState courses, WidgetRef ref) {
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
      return const CertificationViewWidget();
    } else {
      // Si no hay cursos disponibles, muestra un mensaje informativo
      return const Center(child: Text("No hay cursos disponibles."));
    }
  }
}
