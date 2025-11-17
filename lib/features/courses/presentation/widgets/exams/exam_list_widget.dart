import 'package:app_vcr/config/helper/show_alert.dart';
import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/course_exams_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/exam_provider.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ExamListWidget extends ConsumerWidget {
  final CourseExamEntity exams;
  final String courseId;
  const ExamListWidget({
    super.key,
    required this.exams,
    required this.courseId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Exams> allExams = [
      ...exams.examsClass,
      ...exams.examsModule,
    ];

    if (exams.examCourse.examId != null) {
      allExams.add(exams.examCourse.toExamType());
    }

    final List<Exams> availableExams =
        allExams.where((exam) => exam.exist).toList();

    return availableExams.isEmpty
        ? const Center(
            child: Text('Examen no disponible'),
          )
        : ListView.builder(
            itemCount: availableExams.length,
            itemBuilder: (context, index) {
              Exams exam = availableExams[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ExamRow(
                  exams: exam,
                  courseId: courseId,
                ),
              );
            },
          );
  }
}

class ExamRow extends ConsumerWidget {
  final Exams exams;
  final String courseId;
  const ExamRow({
    Key? key,
    required this.exams,
    required this.courseId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exam = ref.watch(examProvider);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          child: Row(
            children: [
              exams.approved
                  ? const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    )
                  : const Icon(Icons.check_circle_outline, color: Colors.grey),
              const SizedBox(width: 4.0),
              Text(
                exams.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        CustomFilledButton(
          text: !exams.approved ? 'Empezar' : 'Aprobado',
          onPressed: !exams.approved
              ? () async {
                  exam.isLoadingExam
                      ? {
                          CustomDialogs().showSnackbar(
                              context, 'Se está cargando el examen...'),
                        }
                      : {
                          await ref.read(examProvider.notifier).getExam(
                              exams.examId != null
                                  ? exams.examId.toString()
                                  : "-1"),
                          if (exam.exam == null)
                            {
                              CustomDialogs().showSnackbar(
                                  context, 'Intentalo de nuevo...'),
                            }
                          else
                            {
                              //clear

                              ref.read(examProvider.notifier).clearAnswers(),
                              ref.read(examProvider.notifier).clear(),

                              await ref
                                  .read(examProvider.notifier)
                                  .getExam(exams.examId.toString()),

                              if (exam.exam!.questions.isNotEmpty)
                                {
                                  ref.read(examTimerProvider.notifier).state =
                                      -1,
                                  ref.read(commingFromProvider.notifier).state =
                                      'exams-view',
                                  context.push('/examenes/examen-course',
                                      extra: courseId),
                                }
                              else
                                {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title:
                                            const Text("Examen sin preguntas"),
                                        content: const Text(
                                            "Este examen no tiene preguntas, por favor contacta a tu profesor para que lo corrija."),
                                        actions: <Widget>[
                                          TextButton(
                                            child: const Text("OK"),
                                            onPressed: () {
                                              Navigator.of(context)
                                                  .pop(); // Cierra el diálogo
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  )
                                }
                            }
                        };
                }
              : null,
          radio: 10,
        )
      ],
    );
  }
}
