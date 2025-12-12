import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/schedule_model.dart';

/// Provider untuk mengelola Agenda & Jadwal
class ScheduleProvider extends ChangeNotifier {
  static const String _storageKey = 'schedule_data';
  
  List<ScheduleModel> _schedules = [];
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;
  
  List<ScheduleModel> get schedules => _schedules;
  DateTime get selectedDate => _selectedDate;
  bool get isLoading => _isLoading;
  
  // Get jadwal hari ini
  List<ScheduleModel> get todaySchedules {
    final now = DateTime.now();
    return _schedules.where((s) {
      return s.dateTime.year == now.year &&
             s.dateTime.month == now.month &&
             s.dateTime.day == now.day;
    }).toList()..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }
  
  // Get jadwal untuk tanggal tertentu
  List<ScheduleModel> getSchedulesForDate(DateTime date) {
    return _schedules.where((s) {
      return s.dateTime.year == date.year &&
             s.dateTime.month == date.month &&
             s.dateTime.day == date.day;
    }).toList()..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }
  
  // Get upcoming schedules (7 hari ke depan)
  List<ScheduleModel> get upcomingSchedules {
    final now = DateTime.now();
    final sevenDaysLater = now.add(const Duration(days: 7));
    
    return _schedules.where((s) {
      return s.dateTime.isAfter(now) && 
             s.dateTime.isBefore(sevenDaysLater) &&
             !s.isCompleted;
    }).toList()..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }
  
  // Statistik
  int get totalSchedules => _schedules.length;
  int get completedSchedules => _schedules.where((s) => s.isCompleted).length;
  int get pendingSchedules => _schedules.where((s) => !s.isCompleted && !s.isPast).length;
  
  ScheduleProvider() {
    _loadSchedules();
  }
  
  /// Load jadwal dari SharedPreferences
  Future<void> _loadSchedules() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final prefs = await SharedPreferences.getInstance();
      final schedulesJson = prefs.getString(_storageKey);
      
      if (schedulesJson != null) {
        final List<dynamic> decoded = json.decode(schedulesJson);
        _schedules = decoded.map((item) => ScheduleModel.fromMap(item)).toList();
      }
    } catch (e) {
      debugPrint('Error loading schedules: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  /// Simpan jadwal ke SharedPreferences
  Future<void> _saveSchedules() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final schedulesJson = json.encode(_schedules.map((s) => s.toMap()).toList());
      await prefs.setString(_storageKey, schedulesJson);
    } catch (e) {
      debugPrint('Error saving schedules: $e');
    }
  }
  
  /// Tambah jadwal baru
  Future<void> addSchedule(ScheduleModel schedule) async {
    _schedules.add(schedule);
    await _saveSchedules();
    notifyListeners();
  }
  
  /// Update jadwal
  Future<void> updateSchedule(ScheduleModel schedule) async {
    final index = _schedules.indexWhere((s) => s.id == schedule.id);
    if (index != -1) {
      _schedules[index] = schedule;
      await _saveSchedules();
      notifyListeners();
    }
  }
  
  /// Hapus jadwal
  Future<void> deleteSchedule(String id) async {
    _schedules.removeWhere((s) => s.id == id);
    await _saveSchedules();
    notifyListeners();
  }
  
  /// Toggle complete jadwal
  Future<void> toggleComplete(String id) async {
    final index = _schedules.indexWhere((s) => s.id == id);
    if (index != -1) {
      _schedules[index] = _schedules[index].copyWith(
        isCompleted: !_schedules[index].isCompleted,
      );
      await _saveSchedules();
      notifyListeners();
    }
  }
  
  /// Set tanggal yang dipilih
  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }
  
  /// Get jadwal by ID
  ScheduleModel? getScheduleById(String id) {
    try {
      return _schedules.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }
  
  /// Get jadwal by category
  List<ScheduleModel> getSchedulesByCategory(String category) {
    return _schedules.where((s) => s.category == category).toList();
  }
  
  /// Refresh data
  Future<void> refresh() async {
    await _loadSchedules();
  }
  
  /// Check apakah ada jadwal di tanggal tertentu
  bool hasScheduleOnDate(DateTime date) {
    return _schedules.any((s) {
      return s.dateTime.year == date.year &&
             s.dateTime.month == date.month &&
             s.dateTime.day == date.day;
    });
  }
}