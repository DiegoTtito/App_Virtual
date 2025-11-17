import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/presentation/widgets/descripcion/lesson_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ModuleLessonsWidget extends ConsumerWidget {
  final Module module;
  final List<Module> modules;
  const ModuleLessonsWidget({
    super.key,
    required this.module,
    required this.modules
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = screenSize.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: screenHeight * 0.025),
        Text(
          module.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: module.lessons.length,
          itemBuilder: (context, index) {
            final lesson = module.lessons[index];

            return LessonWidget(lesson: lesson, modules: modules);
          },
        )
      ],
    );
  }
}
