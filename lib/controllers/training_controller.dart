import 'package:flutter/foundation.dart';
import '../models/performed_workout.dart';
import '../models/muscle_group.dart';

class TrainingController extends ChangeNotifier {
  final List<PerformedWorkout> _sessions = [];

  List<PerformedWorkout> get sessions => List.unmodifiable(_sessions);

  void addSession(PerformedWorkout s) {
    _sessions.add(s);
    notifyListeners();
  }

  void addSessions(List<PerformedWorkout> list) {
    _sessions.addAll(list);
    notifyListeners();
  }

  /// Soma de minutos por grupo nos últimos 7 dias.
  Map<MuscleGroup, double> weeklyMinutesByGroup() {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    final map = {for (final g in MuscleGroup.values) g: 0.0};

    for (final s in _sessions) {
      final end = s.end.toLocal();
      final inRange = end.isAfter(weekAgo) && !end.isAfter(now);
      if (inRange) {
        map[s.group] = (map[s.group] ?? 0) + (s.duration.inSeconds / 60.0);
      }
    }

    return map;
  }
}
