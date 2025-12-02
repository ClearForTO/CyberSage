import 'package:flutter/material.dart';

class StatsService extends ChangeNotifier {
  // Singleton pattern
  static final StatsService _instance = StatsService._internal();
  factory StatsService() => _instance;
  StatsService._internal();

  // Stats data
  int _trainingScore = 0;
  int _trainingSessionsCompleted = 0;
  int _totalTrainingQuestions = 0;
  int _correctAnswers = 0;
  int _detoxMinutesCompleted = 0;
  int _detoxSessionsCompleted = 0;

  // Getters
  int get trainingScore => _trainingScore;
  int get trainingSessionsCompleted => _trainingSessionsCompleted;
  int get detoxMinutesCompleted => _detoxMinutesCompleted;
  int get detoxSessionsCompleted => _detoxSessionsCompleted;

  // Calculate safety score (0-100) based on activity
  int get safetyScore {
    if (_totalTrainingQuestions == 0 && _detoxMinutesCompleted == 0) {
      return 50; // Default starting score
    }

    double score = 50.0; // Base score

    // Add points for training accuracy (up to +30)
    if (_totalTrainingQuestions > 0) {
      double accuracy = _correctAnswers / _totalTrainingQuestions;
      score += accuracy * 30;
    }

    // Add points for detox sessions (up to +20)
    // 1 point per 5 minutes, max 20 points
    score += (_detoxMinutesCompleted / 5).clamp(0, 20);

    return score.round().clamp(0, 100);
  }

  // Get score label
  String get scoreLabel {
    if (safetyScore >= 80) return 'EXCELLENT';
    if (safetyScore >= 60) return 'GOOD';
    if (safetyScore >= 40) return 'MODERATE';
    return 'BEGINNER';
  }

  // Training methods
  void recordTrainingResult({required int correct, required int total}) {
    _correctAnswers += correct;
    _totalTrainingQuestions += total;
    _trainingSessionsCompleted++;
    _trainingScore += correct * 10;
    notifyListeners();
  }

  // Detox methods
  void recordDetoxSession(int minutes) {
    _detoxMinutesCompleted += minutes;
    _detoxSessionsCompleted++;
    notifyListeners();
  }

  // Reset all stats
  void resetStats() {
    _trainingScore = 0;
    _trainingSessionsCompleted = 0;
    _totalTrainingQuestions = 0;
    _correctAnswers = 0;
    _detoxMinutesCompleted = 0;
    _detoxSessionsCompleted = 0;
    notifyListeners();
  }
}