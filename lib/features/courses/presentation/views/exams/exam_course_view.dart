import 'dart:async';

import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/entities/exam_entity.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/course_exams_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/exam_provider.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ExamCourseView extends ConsumerStatefulWidget {
  const ExamCourseView({
    required this.courseId,
    Key? key,
  }) : super(key: key);
  final String courseId;

  @override
  ExamCourseViewState createState() => ExamCourseViewState();
}

class ExamCourseViewState extends ConsumerState<ExamCourseView>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      startTimer();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  String customFormatTime(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int remainingSeconds = seconds % 60;

    // Este formato incluye horas si son necesarias.
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void startTimer() {
    final exam = ref.watch(examProvider).exam;

    ref.read(examTimerProvider.notifier).state = exam != null ? exam.time : 0;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        _timer?.cancel();
        return;
      }

      // Decrementa el tiempo restante.
      final currentTime = ref.read(examTimerProvider.notifier).state;
      if (currentTime > 0) {
        ref.read(examTimerProvider.notifier).state = currentTime - 1;
      } else {
        _timer?.cancel();
      }
    });
  }

  Widget buildQuestionWidget(
      BuildContext context, Question question, int indexQuestion) {
    switch (question.type) {
      case '1':
        return SingleSelectQuestionWidget(
            question: question, indexQuestion: indexQuestion);
      case '2':
        return MultiSelectQuestionWidget(
            question: question, indexQuestion: indexQuestion);
      case '3':
        return TrueFalseQuestionWidget(
            question: question, indexQuestion: indexQuestion);
      default:
        return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    final exam = ref.watch(examProvider);
    final size = MediaQuery.of(context).size;
    final examTimeRemaining = ref.watch(examTimerProvider);
    final formattedTime = customFormatTime(
        examTimeRemaining); // Utiliza tu función formatTime para formatear el tiempo restante.

    return Stack(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: size.height * 0.05),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Prueba',
                    style: titleCourseDetailStyle(),
                  ),
                  CustomFilledButton(
                    text: formattedTime,
                    fontSize: 18,
                    onPressed: () async {},
                    radio: 10,
                    iconData: Icons.timer,
                  )
                ],
              ),
            ),
            SizedBox(
              height: size.height * 0.01,
            ),
            if (exam.exam != null && exam.exam!.questions.isNotEmpty)
              Column(
                children: [
                  SizedBox(
                    height: size.height * 0.6,
                    width: size.width * 1,
                    child: PageView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _pageController,
                      itemCount: exam.exam!.questions.length,
                      itemBuilder: (context, index) {
                        final currentQuestion = exam.exam!.questions[index];

                        return Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 20),
                              color: Colors.white,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: size.width * 0.7,
                                        child: Text(
                                          '${index + 1}) ${exam.exam?.questions[index].title}',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Text(
                                        '${exam.exam?.questions[index].points.toString()} pts.',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: size.height * 0.01,
                                  ),
                                  Text(
                                    exam.exam?.questions[index].type == "2"
                                        ? "Seleciona ${getCorrectAnswers(exam.exam?.questions[index].correct ?? "")} opciones" ??
                                            ""
                                        : "",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: ColorsCustom.senderChatMessage),
                                  ),
                                  SizedBox(
                                    height: size.height * 0.01,
                                  ),
                                  buildQuestionWidget(
                                      context, currentQuestion, index),
                                ],
                              ),
                            ),
                            Positioned(
                                bottom: 10,
                                right: 0,
                                left: 0,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomFilledButton(
                                      text: 'Anterior',
                                      radio: 10,
                                      onPressed: exam.firstQuestionId ==
                                              currentQuestion.id
                                          ? null
                                          : () {
                                              if (_pageController.hasClients &&
                                                  _pageController.page != 0) {
                                                checkExistingAnswer(
                                                    index - 1, ref);
                                                _pageController.previousPage(
                                                  duration: const Duration(
                                                      milliseconds: 500),
                                                  curve: Curves.easeOut,
                                                );
                                              }
                                            },
                                    ),
                                    SizedBox(width: size.width * 0.2),
                                    (index != exam.exam!.questions.length - 1)
                                        ? CustomFilledButton(
                                            text: 'Siguiente',
                                            radio: 10,
                                            onPressed: ((exam
                                                                .exam!
                                                                .questions[
                                                                    index]
                                                                .type ==
                                                            '1' &&
                                                        exam.answerSelected
                                                            .isEmpty) ||
                                                    (exam.exam!.questions[index]
                                                                .type ==
                                                            '2' &&
                                                        !ref
                                                            .read(examProvider
                                                                .notifier)
                                                            .selectedOptionsForQuestion(
                                                                index)) ||
                                                    (exam.exam!.questions[index]
                                                                .type ==
                                                            '3' &&
                                                        exam.answerSelected
                                                            .isEmpty))
                                                ? null
                                                : () {
                                                    if (exam.currentQuestionType ==
                                                            '2' &&
                                                        exam.multiSelectedOption !=
                                                            null) {
                                                      if (getCorrectAnswers(exam
                                                                  .exam
                                                                  ?.questions[
                                                                      index]
                                                                  .correct ??
                                                              "") !=
                                                          exam
                                                              .multiSelectedOption!
                                                              .selectedOptionIndexes
                                                              .length
                                                              .toString()) {
                                                        showDialog(
                                                          context: context,
                                                          builder: (BuildContext
                                                              context) {
                                                            return AlertDialog(
                                                              title: const Text(
                                                                  "Selección Incorrecta"),
                                                              content: Text(
                                                                  "Debes seleccionar ${getCorrectAnswers(exam.exam?.questions[index].correct ?? "")} respuestas."),
                                                              actions: <Widget>[
                                                                TextButton(
                                                                  child:
                                                                      const Text(
                                                                          "OK"),
                                                                  onPressed:
                                                                      () {
                                                                    Navigator.of(
                                                                            context)
                                                                        .pop(); // Cierra el diálogo
                                                                  },
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        );

                                                        return;
                                                      }
                                                    }

                                                    ref
                                                        .read(examProvider
                                                            .notifier)
                                                        .clear();

                                                    if (index <
                                                        exam.exam!.questions
                                                            .length) {
                                                      checkExistingAnswer(
                                                          index + 1, ref);
                                                    }

                                                    _pageController.nextPage(
                                                      duration: const Duration(
                                                          milliseconds: 500),
                                                      curve: Curves.easeOut,
                                                    );
                                                  },
                                          )
                                        : CustomFilledButton(
                                            text: 'Enviar',
                                            radio: 10,
                                            onPressed: ((exam
                                                                .exam!
                                                                .questions[
                                                                    index]
                                                                .type ==
                                                            '1' &&
                                                        exam.answerSelected
                                                            .isEmpty) ||
                                                    (exam.exam!.questions[index]
                                                                .type ==
                                                            '2' &&
                                                        !ref
                                                            .read(examProvider
                                                                .notifier)
                                                            .selectedOptionsForQuestion(
                                                                index)) ||
                                                    (exam.exam!.questions[index]
                                                                .type ==
                                                            '3' &&
                                                        exam.answerSelected
                                                            .isEmpty))
                                                ? null
                                                : () {
                                                    ref
                                                        .read(examProvider
                                                            .notifier)
                                                        .sendAnswers(
                                                            exam.exam!.id
                                                                .toString(),
                                                            widget.courseId,
                                                            exam.answersList,
                                                            getElapsedTime(exam
                                                                .exam!.time));

                                                    final route = ref.watch(
                                                        commingFromProvider);
                                                    ref
                                                        .read(examTimerProvider
                                                            .notifier)
                                                        .state = -1;
                                                    if (route == 'exams-view') {
                                                      context.push(
                                                          '/examenes/examen-result');
                                                    } else {
                                                      context.push(
                                                          '/mi-aprendizaje/course-temary/course-detail/examen-result');
                                                    }
                                                    // Lógica para enviar la prueba
                                                  },
                                          ),
                                  ],
                                ))
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
          ],
        ),
        if (examTimeRemaining == 0)
          Positioned.fill(
            child: Material(
              color: Colors.black.withOpacity(0.6),
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Tiempo Culminado",
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "El tiempo para completar el examen ha terminado. Por favor, inténtalo de nuevo.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, color: Colors.black54),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () async {
                          // Lógica para "Volver a intentarlo"
                          await ref.read(examProvider.notifier).clear();
                          await ref.read(examProvider.notifier).clearAnswers();
                          ref.read(examTimerProvider.notifier).state = -1;
                          Navigator.of(context).pop();
                          // Aquí puedes agregar cualquier otra lógica necesaria para reiniciar el examen
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context)
                              .primaryColor, // Background color
                        ),
                        child: const Text(
                          '        OK        ',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  void checkExistingAnswer(int index, WidgetRef ref) {
    //check if the question has been answered
    ref.read(examProvider.notifier).clear();
    if (ref.read(examProvider.notifier).questionExist(index)) {
      dynamic selectedOption =
          ref.read(examProvider.notifier).getQuestionByIndex(index);

      if (selectedOption != null) {
        if (selectedOption.questionType == "2") {
          //multi answers
          ref
              .read(examProvider.notifier)
              .updateCurrentQuestionType(selectedOption.questionType);

          ref.read(examProvider.notifier).updateSelectedOption(selectedOption);
        } else {
          // single answer
          ref
              .read(examProvider.notifier)
              .updateCurrentQuestionType(selectedOption.questionType);

          if (selectedOption.questionType == "1") {
            ref.read(examProvider.notifier).updateAnswerSelected(
                selectedOption.selectedOptionIndex.toString());
          } else {
            ref.read(examProvider.notifier).updateAnswerSelected(
                selectedOption.selectedOptionIndex == 0
                    ? 'Verdadero'
                    : 'Falso');
          }

          ref
              .read(examProvider.notifier)
              .updateSigleSelectedOption(selectedOption);
        }

        ref.read(examProvider.notifier).addAnswer();
      }
    }
  }

  String getCorrectAnswers(String correct) {
    if (correct.isEmpty) {
      return "0";
    }

    if (correct.contains(',')) {
      var answers =
          correct.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty);
      return answers.length.toString();
    }
    return "1";
  }

  int getElapsedTime(int examTime) {
    final elapsedTime = ref.watch(examTimerProvider.notifier).state;

    ref.read(examTimerProvider.notifier).state = 0;

    return examTime - elapsedTime;
  }
}

class SingleSelectQuestionWidget extends ConsumerWidget {
  final Question question;
  final int indexQuestion;
  const SingleSelectQuestionWidget({
    super.key,
    required this.question,
    required this.indexQuestion,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        for (int i = 0; i < question.options.length; i++)
          RadioListTile(
            title: Text(question.options[i]),
            value: i.toString(),
            groupValue: ref.watch(examProvider).answerSelected,
            onChanged: (value) {
              ref
                  .read(examProvider.notifier)
                  .onToggleInSingleQuestion(i.toString());
              ref
                  .read(examProvider.notifier)
                  .updateCurrentQuestionType(question.type);
              ref.read(examProvider.notifier).updateSigleSelectedOption(
                  SingleSelectedOption(
                      questionIndex: indexQuestion,
                      selectedOptionIndex: i,
                      questionType: question.type));

              ref.read(examProvider.notifier).addAnswer();
            },
          ),
      ],
    );
  }
}

class MultiSelectQuestionWidget extends ConsumerWidget {
  final Question question;
  final int indexQuestion;

  const MultiSelectQuestionWidget({
    super.key,
    required this.question,
    required this.indexQuestion,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<int> selectedIndices = [];

    return Column(
      children: [
        for (int i = 0; i < question.options.length; i++)
          CheckboxListTile(
            title: Text(question.options[i]),
            onChanged: (value) {
              ref
                  .read(examProvider.notifier)
                  .updateCurrentQuestionType(question.type);

              selectedIndices.add(i);

              if (value! == true) {
                if (!ref
                    .read(examProvider.notifier)
                    .optionInCurrentQuestion(indexQuestion, i)) {
                  ref.read(examProvider.notifier).updateMultiSelectedOption(
                      MultiSelectedOption(
                          questionIndex: indexQuestion,
                          selectedOptionIndexes: selectedIndices,
                          questionType: question.type));

                  ref.read(examProvider.notifier).addAnswer();
                }
              } else {
                ref
                    .read(examProvider.notifier)
                    .removeOptionFromQuestion(indexQuestion, i);
              }
            },
            value: ref
                .read(examProvider.notifier)
                .optionInCurrentQuestion(indexQuestion, i),
          ),
      ],
    );
  }
}

class TrueFalseQuestionWidget extends ConsumerWidget {
  final Question question;
  final int indexQuestion;

  const TrueFalseQuestionWidget({
    super.key,
    required this.question,
    required this.indexQuestion,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //Verdadero -> 0
    //Falso -> 1

    return Column(
      children: [
        RadioListTile(
          title: const Text('Verdadero'),
          value: 'Verdadero',
          onChanged: (value) {
            ref.read(examProvider.notifier).onToggleInSingleQuestion(value!);

            ref
                .read(examProvider.notifier)
                .updateCurrentQuestionType(question.type);
            ref.read(examProvider.notifier).updateSigleSelectedOption(
                SingleSelectedOption(
                    questionIndex: indexQuestion,
                    selectedOptionIndex: 0,
                    questionType: question.type));

            ref.read(examProvider.notifier).addAnswer();
          },
          groupValue: ref.watch(examProvider).answerSelected,
        ),
        RadioListTile(
          title: const Text('Falso'),
          value: 'Falso',
          onChanged: (value) {
            ref.read(examProvider.notifier).onToggleInSingleQuestion(value!);
            ref
                .read(examProvider.notifier)
                .updateCurrentQuestionType(question.type);
            ref.read(examProvider.notifier).updateSigleSelectedOption(
                SingleSelectedOption(
                    questionIndex: indexQuestion,
                    selectedOptionIndex: 1,
                    questionType: question.type));

            ref.read(examProvider.notifier).addAnswer();
          },
          groupValue: ref.watch(examProvider).answerSelected,
        ),
      ],
    );
  }
}
