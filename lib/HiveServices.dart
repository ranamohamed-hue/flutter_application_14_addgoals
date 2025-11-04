import 'package:flutter_application_14_addgoals/goal_modle.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Hiveservices {
  static const String boxName = 'goalsbox';

  // CREATED GOAL
  Future<void> creategoal(GoalModle goal) async {
    try {
      final box = Hive.box<GoalModle>(boxName);
      await box.put(goal.id, goal);
      print('Goal created with id: ${goal.id}');
    } catch (e) {
      print('Error creating goal: $e');
    }
  }

  // GET ALL GOALS
  List<GoalModle> getAllGoals() {
    try {
      final box = Hive.box<GoalModle>(boxName);
      return box.values.toList();
    } catch (e) {
      print('Error retrieving goals: $e');
      return [];
    }
  }

  Future<void> deleteGoal(String id) async {
    try {
      final box = Hive.box<GoalModle>(boxName);
      print('Trying to delete goal with id: $id');
      print(' All existing keys: ${box.keys}');
      await box.delete(id);
      print('Goal deleted with id: $id');
    } catch (e) {
      print('Error deleting goal: $e');
    }
  }

  //UPDATE GOALS
  Future<void> upgateGoals(GoalModle goal) async {
    try {
      final box = Hive.box<GoalModle>(boxName);
      await box.put(goal.id, goal);
      print('Goal updated with id: ${goal.id}');
    } catch (e) {
      print('Error updating goal: $e');
    }
  }
}
