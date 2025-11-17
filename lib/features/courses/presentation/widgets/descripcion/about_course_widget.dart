import 'package:app_vcr/features/courses/presentation/providers/course_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AboutCourseWidget extends ConsumerWidget {
  const AboutCourseWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(courseDetailsProvider).course;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(course!.courseAbout ?? ''),
    );
  }
}
