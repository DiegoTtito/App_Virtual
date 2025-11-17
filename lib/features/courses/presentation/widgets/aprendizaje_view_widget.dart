import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AprendizajeViewWidget extends ConsumerWidget {
  const AprendizajeViewWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursePurchasedProvider);

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 2.0,
        mainAxisSpacing: 2.0,
      ),
      itemCount: courses.coursesPurchased!.length,
      itemBuilder: (_, index) {
        return GestureDetector(
          onTap: () async {
            ref.read(courseTemaryProvider.notifier).setLoading(true);
            ref.read(courseDetailsProvider.notifier).setLoading(true);

            context.go('/mi-aprendizaje/course-temary');

            final courseId = courses.coursesPurchased![index].id.toString();
            await ref.read(courseTemaryProvider.notifier).getTemary(courseId);
            final temaryData = ref.watch(courseTemaryProvider);

            await ref
                .read(courseExamsProvider.notifier)
                .getExamListCourse(courseId);

            ref.read(purchasedCourseIdProvider.notifier).state = courseId;

            if (temaryData.temary != null &&
                temaryData.temary!.modules.isNotEmpty) {
              await ref
                  .read(courseDetailsProvider.notifier)
                  .getDetailsCourses(courseId);

              ref
                  .read(courseLessonProvider.notifier)
                  .loadLessons(getAllLessons(temaryData.temary!));

              ref
                  .read(courseDinamicaProvider.notifier)
                  .getListDinamica(courseId);
            } else {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('No hay contenido'),
                    content:
                        const Text('El curso no tiene contenido disponible.'),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text('Cerrar'),
                      ),
                    ],
                  );
                },
              );
            }
          },
          child: CourseCardWidget(
            course: courses.coursesPurchased![index],
          ),
        );
      },
    );
  }
}
