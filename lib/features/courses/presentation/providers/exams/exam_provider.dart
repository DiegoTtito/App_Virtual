import 'dart:async';

import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/exam_entity.dart';
import 'package:app_vcr/features/courses/domain/entities/result_entity.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final examTimerProvider = StateProvider<int>((ref) => -1);

final examProvider = StateNotifierProvider<ExamNotifier, ExamState>((ref) {
  final coursesExamRepository = CoursesExamRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return ExamNotifier(
    coursesExamRepository: coursesExamRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class ExamNotifier extends StateNotifier<ExamState> {
  final CoursesExamRepository coursesExamRepository;
  final KeyValueStorageService keyValueStorageService;

  ExamNotifier({
    required this.coursesExamRepository,
    required this.keyValueStorageService,
  }) : super(ExamState());

  Future<void> getExam(String examId) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingExam: true);

      final exam = await coursesExamRepository.postExamCourse(token, examId);

      if (exam.questions.isNotEmpty) {
        state = state.copyWith(
          firstQuestionId: exam.questions.first.id,
          lastQuestionId: exam.questions.last.id,
        );
      }

      state = state.copyWith(
        exam: exam,
        isLoadingExam: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> onToggleInSingleQuestion(String option) async {
    state = state.copyWith(answerSelected: option);
  }

  void addAnswer() {
    //if singleSelectedOption is in the answersList, remove it

    for (var answer in state.answersList) {
      if (state.currentQuestionType == "2") {
        if (answer.questionIndex == state.multiSelectedOption!.questionIndex) {
          state.answersList.remove(answer);
          break;
        }
      } else {
        if (answer.questionIndex == state.singleSelectedOption!.questionIndex) {
          state.answersList.remove(answer);
          break;
        }
      }
    }

    switch (state.currentQuestionType) {
      case "1":
        state = state.copyWith(
            answersList: state.answersList + [state.singleSelectedOption]);
        break;
      case "2":
        state = state.copyWith(
            answersList: state.answersList + [state.multiSelectedOption]);
        break;
      case "3":
        state = state.copyWith(
            answersList: state.answersList + [state.singleSelectedOption]);
        break;
      default:
        state = state.copyWith(
            answersList: state.answersList + [state.singleSelectedOption]);
    }
  }

  bool optionInCurrentQuestion(int questionIndex, int optionIndex) {
    var question = state.answersList.firstWhere(
      (q) => q.questionIndex == questionIndex,
      orElse: () => null,
    );

    return question?.selectedOptionIndexes.contains(optionIndex) ?? false;
  }

  void updateAnswerSelected(String answerSelected) {
    state = state.copyWith(answerSelected: answerSelected);
  }

  void updateSelectedOption(dynamic option) {
    if (option.questionType == "2") {
      state = state.copyWith(multiSelectedOption: option);
    } else {
      state = state.copyWith(singleSelectedOption: option);
    }
  }

  // getQuestionByIndex
  dynamic getQuestionByIndex(int index) {
    for (var answer in state.answersList) {
      if (answer.questionIndex == index) {
        return answer;
      }
    }
    return null;
  }

  MultiSelectedOption getMultiQuestionByIndex(int index) {
    for (var answer in state.answersList) {
      if (answer.questionIndex == index) {
        return answer;
      }
    }
    return MultiSelectedOption(
      questionIndex: 0,
      selectedOptionIndexes: [],
      questionType: "",
    );
  }

  Future<int> optionSelected(int index) async {
    if (state.answersList.isEmpty) return 0;
    for (var answer in state.answersList) {
      if (answer.questionIndex == index) {
        return answer.selectedOptionIndex;
      }
    }
    return 0;
  }

  bool questionExist(int index) {
    if (state.answersList.isEmpty) return false;
    for (var answer in state.answersList) {
      if (answer.questionIndex == index) {
        return true;
      }
    }
    return false;
  }

  Future<void> clearAnswers() async {
    state = state.copyWith(answerSelected: '', answersList: const []);
  }

  Future<void> clear() async {
    state = state.copyWith(
      answerSelected: '',
      singleSelectedOption: null,
      multiSelectedOption: null,
      currentQuestionType: "",
      firstQuestionId: -1,
      lastQuestionId: -1,
    );
  }

  Future<void> sendAnswers(String idExam, String courseId,
      List<dynamic> answers, int secondsUsed) async {
    try {
      state = state.copyWith(isLoadingResult: true);

      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingExam: true);

      final result = await coursesExamRepository.answers(
          token, idExam, courseId, answers, secondsUsed);

      state = state.copyWith(
          result: result, isLoadingResult: false, isLoadingExam: false);
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  bool selectedOptionsForQuestion(int questionIndex) {
    final currentMultiSelectedOption = state.answersList.firstWhere(
        (element) => element.questionIndex == questionIndex,
        orElse: () => MultiSelectedOption(
            questionIndex: -1, selectedOptionIndexes: [], questionType: ""));

    return currentMultiSelectedOption.selectedOptionIndexes.isNotEmpty;
  }

  void updateSigleSelectedOption(SingleSelectedOption singleSelectedOption) {
    state = state.copyWith(singleSelectedOption: singleSelectedOption);
  }

  void updateMultiSelectedOption(MultiSelectedOption multiSelectedOption) {
    //is in current list? if not add if is set the options and replace
    final currentMultiSelectedOption = state.answersList.firstWhere(
        (element) => element.questionIndex == multiSelectedOption.questionIndex,
        orElse: () => MultiSelectedOption(
            questionIndex: -1, selectedOptionIndexes: [], questionType: ""));

    if (currentMultiSelectedOption.questionIndex ==
        multiSelectedOption.questionIndex) {
      //chech if multiSelectedOption options are in currentMultiSelectedOption

      final newMultiSelectedOption = MultiSelectedOption(
        questionIndex: currentMultiSelectedOption.questionIndex,
        selectedOptionIndexes: multiSelectedOption.selectedOptionIndexes +
            currentMultiSelectedOption.selectedOptionIndexes,
        questionType: currentMultiSelectedOption.questionType,
      );

      state = state.copyWith(
        multiSelectedOption: newMultiSelectedOption,
      );
    } else {
      state = state.copyWith(multiSelectedOption: multiSelectedOption);
    }
  }

  void removeOptionFromQuestion(int questionIndex, int optionIndex) {
    final currentMultiSelectedOption = state.answersList.firstWhere(
        (element) => element.questionIndex == questionIndex,
        orElse: () => MultiSelectedOption(
            questionIndex: -1, selectedOptionIndexes: [], questionType: ""));

    if (currentMultiSelectedOption.questionIndex == questionIndex) {
      final newSelectedOptionIndexes = currentMultiSelectedOption
          .selectedOptionIndexes
          .where((element) => element != optionIndex)
          .toList();

      final newMultiSelectedOption = MultiSelectedOption(
        questionIndex: currentMultiSelectedOption.questionIndex,
        selectedOptionIndexes: newSelectedOptionIndexes,
        questionType: currentMultiSelectedOption.questionType,
      );

      //answer list updated with newMultiSelectedOption

      final newAnswersList = state.answersList
          .map((e) =>
              e.questionIndex == questionIndex ? newMultiSelectedOption : e)
          .toList();

      state = state.copyWith(
        multiSelectedOption: newMultiSelectedOption,
        answersList: newAnswersList,
      );
    }
  }

  void updateCurrentQuestionType(String currentQuestionType) {
    state = state.copyWith(currentQuestionType: currentQuestionType);
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = ExamState(
        exam: null,
        isLoadingExam: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }

  //showErrorDialog
}

class ExamState {
  final ExamEntity? exam;
  final bool isLoadingExam;
  final String errorMessage;
  final bool isStarted;
  final int firstQuestionId;
  final int lastQuestionId;
  final List<dynamic> selectedAnswers;

  final ResultEntity? result;
  final bool isLoadingResult;

//manage all anwers
  final String answerSelected;
  final List<dynamic> answersList;
  final SingleSelectedOption? singleSelectedOption;
  final MultiSelectedOption? multiSelectedOption;
  final String currentQuestionType;

  ExamState({
    this.result,
    this.exam,
    this.isLoadingExam = false,
    this.isStarted = false,
    this.errorMessage = "",
    this.selectedAnswers = const [],
    this.answerSelected = "",
    this.answersList = const [],
    this.isLoadingResult = false,
    this.multiSelectedOption,
    this.singleSelectedOption,
    this.currentQuestionType = "",
    this.firstQuestionId = -1,
    this.lastQuestionId = -1,
  });

  ExamState copyWith({
    ExamEntity? exam,
    ResultEntity? result,
    bool? isLoadingExam,
    String? errorMessage,
    bool? isStarted,
    bool? isFirstQuestion,
    bool? isLastQuestion,
    List<dynamic>? selectedAnswers,
    String? answerSelected,
    List<String>? multiAnswersSelected,
    List<dynamic>? answersList,
    bool? isLoadingResult,
    SingleSelectedOption? singleSelectedOption,
    MultiSelectedOption? multiSelectedOption,
    String? currentQuestionType,
    int? firstQuestionId,
    int? lastQuestionId,
  }) =>
      ExamState(
        exam: exam ?? this.exam,
        result: result ?? this.result,
        isLoadingExam: isLoadingExam ?? this.isLoadingExam,
        errorMessage: errorMessage ?? this.errorMessage,
        isStarted: isStarted ?? this.isStarted,
        selectedAnswers: selectedAnswers ?? this.selectedAnswers,
        answerSelected: answerSelected ?? this.answerSelected,
        answersList: answersList ?? this.answersList,
        isLoadingResult: isLoadingResult ?? this.isLoadingResult,
        singleSelectedOption: singleSelectedOption ?? this.singleSelectedOption,
        multiSelectedOption: multiSelectedOption ?? this.multiSelectedOption,
        currentQuestionType: currentQuestionType ?? this.currentQuestionType,
        firstQuestionId: firstQuestionId ?? this.firstQuestionId,
        lastQuestionId: lastQuestionId ?? this.lastQuestionId,
      );
}

class SingleSelectedOption {
  int questionIndex;
  int selectedOptionIndex;
  String questionType;

  SingleSelectedOption({
    required this.questionIndex,
    required this.selectedOptionIndex,
    required this.questionType,
  });

  @override
  String toString() {
    return 'SingleSelectedOption(questionIndex: $questionIndex, selectedOptionIndex: $selectedOptionIndex, questionType: $questionType)';
  }
}

class MultiSelectedOption {
  int questionIndex;
  List<int> selectedOptionIndexes;
  String questionType;

  MultiSelectedOption({
    required this.questionIndex,
    required this.selectedOptionIndexes,
    required this.questionType,
  });

  @override
  String toString() {
    return 'MultiSelectedOption(questionIndex: $questionIndex, selectedOptionIndexes: $selectedOptionIndexes, questionType: $questionType)';
  }
}
