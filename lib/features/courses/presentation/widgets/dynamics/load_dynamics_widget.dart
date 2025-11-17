import 'package:app_vcr/features/courses/presentation/providers/course_details_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/dinamica/course_dinamica_provider.dart';
import 'package:app_vcr/features/courses/presentation/widgets/dynamics/dynamics_view_widget.dart';
import 'package:app_vcr/features/shared/presentation/widgets/retry_widget.dart';
//import 'package:flutter_unity_widget/flutter_unity_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

import '../../../../comments/presentation/widgets/comentarios_widget.dart';

class LoadDynamicsWidget extends ConsumerStatefulWidget {
  const LoadDynamicsWidget({Key? key}) : super(key: key);

  @override
  LoadDynamicsWidgetState createState() => LoadDynamicsWidgetState();
}

class LoadDynamicsWidgetState extends ConsumerState<LoadDynamicsWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final dynamics = ref.watch(courseDinamicaProvider);

    return _buildBody(dynamics, ref);
  }

  Widget _buildBody(CourseDinamicaState dynamics, WidgetRef ref) {
    final courseId = ref.read(purchasedCourseIdProvider);

    if (dynamics.isLoadingDinamicas || dynamics.isLoadingActiveDynamics) {
      // Si los cursos se están cargando, muestra un indicador de progreso
      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    } else if (dynamics.errorMessage.isNotEmpty) {
      // Si hay un error en los cursos, muestra un widget de reintento
      return RetryWidget(
        errorMessage: dynamics.errorMessage,
        onPressed: () =>
            ref.read(courseDinamicaProvider.notifier).getListDinamica(courseId),
      );
    } else if (dynamics.dinamicas != null && dynamics.dinamicas!.isNotEmpty) {
      // Si hay cursos disponibles, muestra la vista de contactos
      return const DynamicsViewWidget();
    } else {
      // Si no hay cursos disponibles, muestra un mensaje informativo
      return const Text('No hay dinamicas disponibles');
    }
  }
}
