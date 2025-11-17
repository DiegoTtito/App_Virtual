import 'package:app_vcr/features/courses/presentation/providers/dinamica/course_dinamica_provider.dart';
import 'package:app_vcr/features/courses/presentation/widgets/dynamics/dynamic_view_widget.dart';
import 'package:app_vcr/features/shared/presentation/widgets/retry_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class LoadDynamicViewWidget extends ConsumerStatefulWidget {
  final String classId;
  const LoadDynamicViewWidget({Key? key, required this.classId})
      : super(key: key);

  @override
  LoadDynamicViewWidgetState createState() => LoadDynamicViewWidgetState();
}

class LoadDynamicViewWidgetState extends ConsumerState<LoadDynamicViewWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final dynamic = ref.watch(courseDinamicaProvider);

    return _buildBody(dynamic, ref);
  }

  Widget _buildBody(CourseDinamicaState dynamic, WidgetRef ref) {
    if (dynamic.isLoadingDynamicGame) {
      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    } else if (dynamic.errorMessage.isNotEmpty) {
      // Si hay un error en los cursos, muestra un widget de reintento
      return RetryWidget(
        errorMessage: dynamic.errorMessage,
        onPressed: () => ref
            .read(courseDinamicaProvider.notifier)
            .getDynamicGame(widget.classId),
      );
    } else if (dynamic.dynamicGame != null) {
      // Si hay cursos disponibles, muestra la vista de contactos
      return DynamicViewWidget(
        gameId: dynamic.dynamicGame!.id.toString(),
      );
    } else {
      // Si no hay cursos disponibles, muestra un mensaje informativo
      return const Center(child: Text("Error al cargar la dinámica."));
    }
  }
}
