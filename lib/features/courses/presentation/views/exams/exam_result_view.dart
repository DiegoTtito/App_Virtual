import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/course_exams_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/exam_provider.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/video/presentation/providers/video_stream_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ExamResultView extends ConsumerWidget {
  const ExamResultView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exam = ref.watch(examProvider);
    final size = MediaQuery.of(context).size;
    return exam.isLoadingResult
        ? const Center(
            child: CircularProgressIndicator(),
          )
        : Center(
            child: Container(
              width: size.width * 0.7,
              height: size.height * 0.5,
              decoration: BoxDecoration(
                  color: exam.result!.message == 'Aprobado'
                      ? Colors.green
                      : Colors.red,
                  borderRadius: BorderRadius.circular(30)),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      exam.result!.message == 'Aprobado'
                          ? Icons.check_circle
                          : Icons.dangerous,
                      color: Colors.white,
                      size: 50,
                    ),
                    Text(
                      exam.result?.message.toString() ?? '0',
                      style: const TextStyle(fontSize: 25),
                    ),
                    Text('Resultado: ${exam.result?.rank.toString() ?? '0'}'),
                    Text('Ranking: ${exam.result?.points.toString() ?? '0'}'),
                    SizedBox(
                      height: size.height * 0.05,
                    ),
                    CustomFilledButton(
                      text: 'Ver Respuestas',
                      onPressed: () {
                        final route = ref.watch(commingFromProvider);

                        if (route == 'exams-view') {
                          context.push(
                              '/examenes/examen-result/examen-result-list');
                        } else {
                          context.push(
                              '/mi-aprendizaje/course-temary/course-detail/examen-result/examen-result-list');
                        }
                      },
                      buttonColor: ColorsCustom.darkColor,
                    ),
                    CustomFilledButton(
                      text: '      Regresar      ',
                      onPressed: () {
                        final route = ref.watch(commingFromProvider);

                        if (route == 'exams-view') {
                          context.push('/examenes');
                        } else {
                          final videoUrl =
                              ref.watch(videoStreamProvider).urlVideo;

                          // context.push(
                          //     '/mi-aprendizaje/course-temary/course-detail',
                          //     extra: videoUrl ?? '');
                          context.push(
                              '/mi-aprendizaje/course-temary/course-detail',
                              extra: {'videoUrl': videoUrl ?? ''});
                        }
                        ref.read(commingFromProvider.notifier).state = '';
                      },
                      buttonColor: ColorsCustom.darkColor,
                    ),
                  ]),
            ),
          );
  }
}
