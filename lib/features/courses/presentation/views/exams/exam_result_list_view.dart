import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/exam_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExamResultsScreen extends ConsumerStatefulWidget {
  const ExamResultsScreen({Key? key}) : super(key: key);

  @override
  _ExamResultsScreenState createState() => _ExamResultsScreenState();
}

class _ExamResultsScreenState extends ConsumerState<ExamResultsScreen> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final examState =
        ref.watch(examProvider); // Asume que tienes un estado del examen

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ColorsCustom.colorPromolider,
        title: Text('Resultados del Examen', style: appBarExamStyle()),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView.builder(
        itemCount: examState.exam!.questions.length,
        itemBuilder: (context, index) {
          final question = examState.exam!.questions[index];
          final answer = examState.answersList[
              index]; // Asume que esta lista contiene tus respuestas

          String selectedAnswer = "";

          if (answer.questionType == "2") {
            selectedAnswer = converToSplit(answer.selectedOptionIndexes);
          } else {
            selectedAnswer = answer.selectedOptionIndex.toString();
          }

          bool isCorrect = false;

          if (answer.questionType == "2") {
            isCorrect = compareStringList(
                question.correct.split(","), selectedAnswer.split(","));
          } else {
            isCorrect = question.correct == selectedAnswer;
          }

          final String answerToShow = answer.questionType == "2"
              ? answer.selectedOptionIndexes
                  .map((e) => question.options[e])
                  .toList()
                  .cast<String>()
                  .join(", ")
              : question.options[answer.selectedOptionIndex];

          final String questionCorrectAnswersText = question.correct
              .split(",")
              .map((index) => question.options[int.parse(index)])
              .join(", "); // Convierte índices a texto y luego une

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            child: Column(
              children: [
                ListTile(
                  title: Text('Pregunta ${index + 1}: ${question.title}'),
                  subtitle: Text(
                    'Respuesta seleccionada: $answerToShow \n'
                    'Respuesta correcta: $questionCorrectAnswersText',
                    style:
                        TextStyle(color: isCorrect ? Colors.green : Colors.red),
                  ),
                  trailing: Icon(
                    isCorrect ? Icons.check : Icons.close,
                    color: isCorrect ? Colors.green : Colors.red,
                  ),
                ),
                const Divider(),
              ],
            ),
          );
        },
      ),
    );
  }

  String converToSplit(List<int> selectedOptionIndexes) {
    String result = "";
    for (int i = 0; i < selectedOptionIndexes.length; i++) {
      result += selectedOptionIndexes[i].toString();
      if (i < selectedOptionIndexes.length - 1) {
        result += ",";
      }
    }
    return result;
  }

  bool compareStringList(List<String> correct, List<String> selected) {
    if (correct.length != selected.length) {
      return false;
    }

    correct.sort();
    selected.sort();

    for (int i = 0; i < correct.length; i++) {
      if (correct[i] != selected[i]) {
        return false;
      }
    }
    return true;
  }
}
