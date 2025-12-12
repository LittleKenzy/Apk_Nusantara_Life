import 'package:flutter/material.dart';
import '../models/habit_model.dart';

class HabitsProvider extends ChangeNotifier {
  final List<HabitModel> _habits = [];

  List<HabitModel> get habits => List.unmodifiable(_habits);
  List<HabitModel> get activeHabits =>
      _habits.where((h) => h.isActive).toList();

  void addHabit(HabitModel habit) {
    _habits.add(habit);
    notifyListeners();
  }

  void updateHabit(HabitModel updatedHabit) {
    final index = _habits.indexWhere((h) => h.id == updatedHabit.id);
    if (index != -1) {
      _habits[index] = updatedHabit;
      notifyListeners();
    }
  }

  void toggleHabitToday(String id) {
    final habit = _habits.firstWhere((h) => h.id == id);
    if (habit.isCompletedToday) {
      final updated = habit.unmarkAsCompleted();
      updateHabit(updated);
    } else {
      final updated = habit.markAsCompleted();
      updateHabit(updated);
    }
  }

  void deleteHabit(String id) {
    _habits.removeWhere((h) => h.id == id);
    notifyListeners();
  }
}
