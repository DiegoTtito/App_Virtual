import 'package:app_vcr/features/courses/domain/entities/temary_entity.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_temary_provider.dart';
import 'package:app_vcr/features/courses/presentation/widgets/descripcion/module_lessons_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemaryCourseWidget extends ConsumerWidget {
  const TemaryCourseWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final temary = ref.watch(courseTemaryProvider);
    final modules = temary.temary?.modules ?? [];

    return modules.isEmpty
        ? const Center(
            child: Text('Temario no disponible'),
          )
        : ListView.builder(
            itemCount: modules.length,
            itemBuilder: (BuildContext context, int index) {
              Module module = modules[index];
              return ModuleLessonsWidget(module: module, modules: modules,);
            },
          );
  }
}
