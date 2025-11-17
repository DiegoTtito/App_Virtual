import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExamDetailView extends ConsumerStatefulWidget {
  const ExamDetailView({
    required this.courseId,
    Key? key,
  }) : super(key: key);
  final String courseId;
  @override
  ExamDetailViewState createState() => ExamDetailViewState();
}

class ExamDetailViewState extends ConsumerState<ExamDetailView>
    with SingleTickerProviderStateMixin {

  @override
  void initState() {
    super.initState();
    ref.read(courseExamsProvider.notifier).getExamListCourse(widget.courseId);
  }    

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final coursedetails = ref.watch(courseDetailsProvider);
    final courseExams = ref.watch(courseExamsProvider);

    return Container(
      color: ColorsCustom.backgroundGrey,
      child: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            width: MediaQuery.of(context).size.width,
            child: !coursedetails.isLoadingCoursesDetails
                ? Image.network(
                    coursedetails.course?.urlPortada ?? '',
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const SizedBox(
                        height: 60,
                        width: 60,
                        child: Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Container(
                          height: size.height * 0.30,
                          width: double.infinity,
                          decoration: const BoxDecoration(color: Colors.white),
                          child: const Icon(Icons.image_not_supported_rounded),
                        ),
                      );
                    },
                  )
                : const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
          ),
          const SizedBox(height: 16.0),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    coursedetails.course?.title ?? '',
                    style: titleCourseDetailStyle(),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Progreso actual',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                        '${courseExams.isLoadingCourseExams ? 0 : courseExams.exams != null ? courseExams.exams!.examProgress : 0}%'),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: size.height * 0.02,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.05, vertical: size.height * 0.015),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10), color: Colors.white),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Lista de examenes',
                  style: titleExpandableCardStyle(),
                ),
              ),
            ),
          ),
          SizedBox(
            height: size.height * 0.01,
          ),
          courseExams.isLoadingCourseExams
    ? const Expanded(
        child: Center(child: CircularProgressIndicator()))
    : (courseExams.exams != null)
        ? Expanded(
            child: ListView(
              children: [
                // Mostrar examen del curso
                if (courseExams.exams!.examCourse.exist) ...[
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Examen del Curso",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  ListTile(
                    title: Text(courseExams.exams!.examCourse.title),
                    subtitle: Text("Slug: ${courseExams.exams!.examCourse.slug}"),
                    trailing: Icon(
                      courseExams.exams!.examCourse.approved != null
                          ? Icons.check_circle
                          : Icons.cancel,
                      color: courseExams.exams!.examCourse.approved != null
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                ],
              ],
            ),
          )
                  : const Expanded(
                      child: Align(
                          alignment: Alignment.center,
                          child: Text('Sin exámenes disponibles')),
                    ),
        ],
      ),
    );
  }
}
