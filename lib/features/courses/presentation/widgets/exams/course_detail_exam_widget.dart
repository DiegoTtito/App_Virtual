import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/entities/course_exam_entity.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_details_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_id_selected_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/course_exams_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/exam_provider.dart';
import 'package:flutter/material.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CourseDetailExamWitget extends ConsumerWidget {
  const CourseDetailExamWitget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courseExams = ref.watch(courseExamsProvider);
    final courseId = ref.watch(courseIdSelectedProvider);

    List<Exams> classExams = [];

    print("afdsafdsAAADSFSD");

    if (courseExams.exams != null) {
      print("PUNTO 34");
      if (courseExams.exams!.examsClass.isNotEmpty) {
        print("PUNTO 50");
        classExams = courseExams.exams!.examsClass;
      }
    }
    
    var availableExam;

    if (classExams.isNotEmpty) {
      final allClassExam = [];

      for (var i = 0; i < classExams.length; i++) {
        if (classExams[i].exist &&
            classExams[i].classId.toString() == courseId) {
          allClassExam.add(classExams[i]);
        }
      }

      if (allClassExam.isNotEmpty && allClassExam[0].exist) {
        availableExam = allClassExam[0];
      } else {
        availableExam = null;
      }
    }

    //this is class Id really
    final purchasedCourseId = ref.watch(purchasedCourseIdProvider);

    return Center(
        child: availableExam != null
            ? availableExam.approved
                ? CustomFilledButton(
                    text: 'Has aprobado este examen',
                    fontSize: 18,
                    radio: 10,
                    onPressed: () async {},
                  )
                : CustomFilledButton(
                    text: 'Empezar examen',
                    onPressed: () async {
                      ref.read(examProvider.notifier).clearAnswers();
                      ref.read(examProvider.notifier).clear();
                      await ref
                          .read(examProvider.notifier)
                          .getExam(availableExam.examId.toString());
                      final exam = ref.read(examProvider);

                      if (exam.exam!.questions.isNotEmpty) {
                        ref.read(examTimerProvider.notifier).state = -1;
                        ref.read(commingFromProvider.notifier).state =
                            'course-details';
                        context.push(
                            '/mi-aprendizaje/course-temary/course-detail/examen-course',
                            extra: purchasedCourseId);
                      } else {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Examen sin preguntas"),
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
                        );
                      }
                    },
                    radio: 10,
                  )
            : const CustomFilledButton(
                text: 'Esta clase no tiene examenes',
                fontSize: 18,
                radio: 10,
                buttonColor: ColorsCustom.darkGrey,
              ));
  }
}
