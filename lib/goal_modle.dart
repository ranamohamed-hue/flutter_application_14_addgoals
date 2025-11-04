import 'package:hive_flutter/hive_flutter.dart';
part 'goal_modle.g.dart';

@HiveType(typeId: 0)
class GoalModle extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final DateTime createdAT;

  GoalModle({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAT,
  });
}
