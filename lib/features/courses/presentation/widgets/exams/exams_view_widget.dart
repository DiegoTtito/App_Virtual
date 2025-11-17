import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ExamsViewWidget extends ConsumerWidget {
  const ExamsViewWidget({super.key});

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
            await ref.read(courseDetailsProvider.notifier).cleanState();
            ref.read(courseDetailsProvider.notifier).getDetailsCourses(
                courses.coursesPurchased![index].id.toString());
            ref.read(courseExamsProvider.notifier).getExamListCourse(
                courses.coursesPurchased![index].id.toString());
            context.go('/examenes/examenes-detail',
                extra: courses.coursesPurchased![index].id.toString());
          },
          child: CourseCardWidget(
            course: courses.coursesPurchased![index],
          ),
        );
      },
    );
  }
}
