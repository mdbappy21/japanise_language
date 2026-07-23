import 'dart:async';

import 'package:get/get.dart';
import 'package:japanise_language/data/model/lesson_mock_test/lesson_mock_test_model.dart';
import 'package:japanise_language/data/model/lesson_mock_test/mock_test_question_model.dart';
import 'package:japanise_language/data/model/lesson_mock_test/mock_test_section_model.dart';
import 'package:japanise_language/presentation/state_holders/lesson_mock_controller.dart';
import 'package:japanise_language/presentation/ui/screens/lesson_mock_test/mock_result_screen.dart';

class MockExamController extends GetxController {
  final LessonMockController _lessonController =
      Get.find<LessonMockController>();

  //-----------------------------------------
  // Exam Data
  //-----------------------------------------

  late LessonMockTestModel lesson;

  final RxInt currentSectionIndex = 0.obs;
  final RxInt currentQuestionIndex = 0.obs;

  //-----------------------------------------
  // Timer
  //-----------------------------------------

  final RxInt remainingSeconds = 0.obs;

  Timer? _timer;

  //-----------------------------------------
  // Answers
  //-----------------------------------------

  /// section -> question -> answer index
  final Map<int, Map<int, int>> answers = {};

  //-----------------------------------------
  // Loading
  //-----------------------------------------

  final RxBool isExamFinished = false.obs;

  //-----------------------------------------
  // Getters
  //-----------------------------------------

  MockTestSectionModel get currentSection =>
      lesson.sections[currentSectionIndex.value];

  MockTestQuestionModel get currentQuestion =>
      currentSection.questions[currentQuestionIndex.value];

  int get totalQuestions => currentSection.questionCount;

  bool get isFirstQuestion => currentQuestionIndex.value == 0;

  bool get isLastQuestion =>
      currentQuestionIndex.value == currentSection.questions.length - 1;

  double get progress =>
      (currentQuestionIndex.value + 1) / currentSection.questions.length;

  //-----------------------------------------
  // Init
  //-----------------------------------------

  @override
  void onInit() {
    super.onInit();

    lesson = _lessonController.currentLesson.value!;

    startSection();
  }

  //-----------------------------------------
  // Section
  //-----------------------------------------

  void startSection() {
    currentQuestionIndex.value = 0;

    remainingSeconds.value = currentSection.timeLimit;
    update();
    _startTimer();
  }

  //-----------------------------------------
  // Timer
  //-----------------------------------------

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value <= 0) {
        submitSection();
        return;
      }

      remainingSeconds.value--;
    });
  }

  //-----------------------------------------
  // Answer
  //-----------------------------------------

  void selectAnswer(int answer) {
    answers.putIfAbsent(currentSection.id, () => {});

    answers[currentSection.id]![currentQuestion.id] = answer;
    update();
  }

  int? get selectedAnswer {
    return answers[currentSection.id]?[currentQuestion.id];
  }

  //-----------------------------------------
  // Question Navigation
  //-----------------------------------------

  void nextQuestion() {
    if (!isLastQuestion) {
      currentQuestionIndex.value++;
      update();
    }
  }

  void previousQuestion() {
    if (!isFirstQuestion) {
      currentQuestionIndex.value--;
      update();
    }
  }

  //-----------------------------------------
  // Section
  //-----------------------------------------

  void submitSection() {
    _timer?.cancel();

    if (currentSectionIndex.value < lesson.sections.length - 1) {
      currentSectionIndex.value++;

      startSection();

      return;
    }

    finishExam();
  }

  //-----------------------------------------
  // Score
  //-----------------------------------------

  int sectionScore(int sectionIndex) {
    final section = lesson.sections[sectionIndex];

    int score = 0;

    final userAnswers = answers[section.id] ?? {};

    for (final q in section.questions) {
      if (userAnswers[q.id] == q.correctAnswer) {
        score += section.markPerQuestion;
      }
    }

    return score;
  }

  int get totalScore {
    int score = 0;

    for (int i = 0; i < lesson.sections.length; i++) {
      score += sectionScore(i);
    }

    return score;
  }

  bool get isPassed => totalScore >= lesson.overallPassMark;

  //-----------------------------------------
  // Time Format
  //-----------------------------------------

  String get formattedTime {
    final minute = remainingSeconds.value ~/ 60;

    final second = remainingSeconds.value % 60;

    return "${minute.toString().padLeft(2, '0')}:${second.toString().padLeft(2, '0')}";
  }

  //-----------------------------------------
  // Finish
  //-----------------------------------------

  void finishExam() {
    _timer?.cancel();

    // print("Answers : $answers");

    Get.to(() => const MockResultScreen());
  }

  int get totalCorrect {
    int count = 0;

    for (final section in lesson.sections) {
      final userAnswers = answers[section.id] ?? {};

      for (final question in section.questions) {
        if (userAnswers[question.id] == question.correctAnswer) {
          count++;
        }
      }
    }

    return count;
  }

  //---------------result -----------------------//
  int get totalWrong {
    int count = 0;

    for (final section in lesson.sections) {
      final userAnswers = answers[section.id] ?? {};

      for (final question in section.questions) {
        final answer = userAnswers[question.id];

        if (answer != null && answer != question.correctAnswer) {
          count++;
        }
      }
    }

    return count;
  }

  int get totalUnanswered {
    return lesson.sections.fold<int>(
          0,
          (sum, section) => sum + section.questionCount,
        ) -
        totalCorrect -
        totalWrong;
  }

  int get totalQuestionCount {
    return lesson.sections.fold<int>(
      0,
      (sum, section) => sum + section.questionCount,
    );
  }

  int sectionCorrectCount(int sectionIndex) {
    final section = lesson.sections[sectionIndex];
    final userAnswers = answers[section.id] ?? {};

    int count = 0;

    for (final question in section.questions) {
      if (userAnswers[question.id] == question.correctAnswer) {
        count++;
      }
    }

    return count;
  }

  bool sectionPassed(int sectionIndex) {
    return sectionScore(sectionIndex) >= lesson.sections[sectionIndex].passMark;
  }

  int? userAnswer(int sectionIndex, int questionIndex) {
    final section = lesson.sections[sectionIndex];
    final question = section.questions[questionIndex];

    return answers[section.id]?[question.id];
  }

  bool isCorrect(int sectionIndex, int questionIndex) {
    final section = lesson.sections[sectionIndex];
    final question = section.questions[questionIndex];

    return userAnswer(sectionIndex, questionIndex) == question.correctAnswer;
  }

  bool isAnswered(int sectionIndex, int questionIndex) {
    return userAnswer(sectionIndex, questionIndex) != null;
  }

  void resetExam() {
    _timer?.cancel();

    answers.clear();

    currentSectionIndex.value = 0;
    currentQuestionIndex.value = 0;

    remainingSeconds.value = 0;

    isExamFinished.value = false;

    startSection();
  }

  //-----------------------------------------
  // Dispose
  //-----------------------------------------

  @override
  void onClose() {
    _timer?.cancel();

    super.onClose();
  }
}
