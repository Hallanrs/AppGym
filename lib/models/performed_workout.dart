import 'muscle_group.dart';

class PerformedWorkout {
  final DateTime start;
  final DateTime end;
  final MuscleGroup group;
  Duration get duration => end.difference(start);

  PerformedWorkout({
    required this.start,
    required this.end,
    required this.group,
  });
}
