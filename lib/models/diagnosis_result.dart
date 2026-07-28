import '../models/diagnosis_result.dart';
class DiagnosisResult {
  final int score;
  final String level;
  final List<String> reasons;
  final List<String> advice;

  DiagnosisResult({
    required this.score,
    required this.level,
    required this.reasons,
    required this.advice,
  });
}