import 'package:trainixprogram/models/training/training_categories.dart';

const Map<String, String> unitTitles = {
  'ICT313365': 'Communicate effectively in English for customer service',
  'ICT313366': 'Perform customer service delivery processes',
  'ICT313367': 'Engage customers effectively',
};

const Map<String, String> elementTitles = {
  '365-E1': 'Express yourself clearly and concisely',
  '365-E2': 'Listen and comprehend effectively',
  '366-E1': 'Answer a call following the inbound procedure',
  '366-E2': 'Identify a customer need',
  '366-E3': 'Capture and provide information and directions',
  '367-E1': 'Empathize with a customer',
  '367-E2': 'Manage difficult conversations',
};

const Map<String, String> elementShortLabels = {
  '365-E1': 'E1 Clear and concise',
  '365-E2': 'E2 Listen and comprehend',
  '366-E1': 'E1 Answer a call',
  '366-E2': 'E2 Identify the need',
  '366-E3': 'E3 Give information',
  '367-E1': 'E1 Empathize',
  '367-E2': 'E2 Difficult talks',
};

String elementUnit(String id) {
  final code = id.split('-').first;
  return 'ICT313$code';
}

String elementTitle(String id) {
  return elementTitles[id] ?? id;
}

String elementShortLabel(String id) {
  return elementShortLabels[id] ?? id;
}

String unitTitle(String unit) {
  return unitTitles[unit] ?? unit;
}

List<String> lessonElementIds(Lesson lesson) {
  final ids = <String>{};
  for (final assessment in lesson.assessments) {
    for (final question in assessment.quizQuestions ?? const <QuizQuestion>[]) {
      ids.addAll(question.elementIds);
    }
  }
  return ids.toList();
}

List<String> categoryElementIds(TrainingCategoryData data) {
  final ids = <String>{};
  for (final lesson in data.lessons) {
    ids.addAll(lessonElementIds(lesson));
  }
  for (final assessment in data.finalAssessments) {
    for (final question in assessment.quizQuestions ?? const <QuizQuestion>[]) {
      ids.addAll(question.elementIds);
    }
  }
  return ids.toList();
}

List<String> grandFinalElementIds() {
  final ids = <String>{};
  for (final assessment in grandFinalAssessments) {
    for (final question in assessment.quizQuestions ?? const <QuizQuestion>[]) {
      ids.addAll(question.elementIds);
    }
  }
  return ids.toList();
}
