import 'dart:convert';

/// Model untuk Habit Tracker
class HabitModel {
  final String id;
  final String name;
  final String? description;
  final String icon; // emoji atau icon name
  final int colorIndex;
  final String frequency; // 'daily', 'weekly', 'monthly'
  final int targetCount; // target per periode
  final DateTime createdAt;
  final List<String> completedDates; // list of ISO date strings
  final bool isActive;

  HabitModel({
    required this.id,
    required this.name,
    this.description,
    required this.icon,
    required this.colorIndex,
    this.frequency = 'daily',
    this.targetCount = 1,
    required this.createdAt,
    List<String>? completedDates,
    this.isActive = true,
  }) : completedDates = completedDates ?? [];

  /// Jumlah habit yang sudah dicatat hari ini (0 atau 1)
  int get currentCount {
    final today = _formatDate(DateTime.now());
    return completedDates.contains(today) ? 1 : 0;
  }

  /// Cek apakah habit sudah selesai hari ini
  bool get isCompletedToday {
    final today = _formatDate(DateTime.now());
    return completedDates.contains(today);
  }

  /// Hitung streak (hari berturut-turut)
  int get currentStreak {
    if (completedDates.isEmpty) return 0;

    final sortedDates = completedDates.map((d) => DateTime.parse(d)).toList()
      ..sort((a, b) => b.compareTo(a)); // descending

    int streak = 0;
    DateTime checkDate = DateTime.now();

    for (final date in sortedDates) {
      final dateOnly = DateTime(date.year, date.month, date.day);
      final checkOnly =
          DateTime(checkDate.year, checkDate.month, checkDate.day);

      if (dateOnly.isAtSameMomentAs(checkOnly) ||
          dateOnly
              .isAtSameMomentAs(checkOnly.subtract(const Duration(days: 1)))) {
        streak++;
        checkDate = dateOnly.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }

  /// Total hari diselesaikan
  int get totalCompleted => completedDates.length;

  /// Persentase penyelesaian minggu ini
  double get weeklyCompletionRate {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));

    int completedThisWeek = 0;
    int daysInWeek = now.weekday;

    for (int i = 0; i < daysInWeek; i++) {
      final date = _formatDate(weekStart.add(Duration(days: i)));
      if (completedDates.contains(date)) completedThisWeek++;
    }

    return daysInWeek > 0 ? (completedThisWeek / daysInWeek) : 0.0;
  }

  /// Tandai habit selesai hari ini
  HabitModel markAsCompleted() {
    final today = _formatDate(DateTime.now());
    if (completedDates.contains(today)) return this;
    final newDates = List<String>.from(completedDates)..add(today);
    return copyWith(completedDates: newDates);
  }

  /// Hapus tanda selesai hari ini
  HabitModel unmarkAsCompleted() {
    final today = _formatDate(DateTime.now());
    if (!completedDates.contains(today)) return this;
    final newDates = List<String>.from(completedDates)..remove(today);
    return copyWith(completedDates: newDates);
  }

  /// Copy dengan modifikasi
  HabitModel copyWith({
    String? id,
    String? name,
    String? description,
    String? icon,
    int? colorIndex,
    String? frequency,
    int? targetCount,
    DateTime? createdAt,
    List<String>? completedDates,
    bool? isActive,
  }) {
    return HabitModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      colorIndex: colorIndex ?? this.colorIndex,
      frequency: frequency ?? this.frequency,
      targetCount: targetCount ?? this.targetCount,
      createdAt: createdAt ?? this.createdAt,
      completedDates: completedDates ?? List.from(this.completedDates),
      isActive: isActive ?? this.isActive,
    );
  }

  /// Format date ke string YYYY-MM-DD
  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// Convert ke Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'icon': icon,
      'colorIndex': colorIndex,
      'frequency': frequency,
      'targetCount': targetCount,
      'createdAt': createdAt.toIso8601String(),
      'completedDates': completedDates,
      'isActive': isActive,
    };
  }

  /// Create dari Map
  factory HabitModel.fromMap(Map<String, dynamic> map) {
    return HabitModel(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      icon: map['icon'],
      colorIndex: map['colorIndex'],
      frequency: map['frequency'] ?? 'daily',
      targetCount: map['targetCount'] ?? 1,
      createdAt: DateTime.parse(map['createdAt']),
      completedDates: List<String>.from(map['completedDates'] ?? []),
      isActive: map['isActive'] ?? true,
    );
  }

  /// Convert ke JSON
  String toJson() => json.encode(toMap());

  /// Factory untuk membuat habit baru
  factory HabitModel.create({
    required String name,
    String? description,
    required String icon,
    required int colorIndex,
    required String frequency,
    required int targetCount,
  }) {
    return HabitModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      description: description,
      icon: icon,
      colorIndex: colorIndex,
      frequency: frequency,
      targetCount: targetCount,
      createdAt: DateTime.now(),
    );
  }

  /// Create dari JSON
  factory HabitModel.fromJson(String source) =>
      HabitModel.fromMap(json.decode(source));

  @override
  String toString() =>
      'HabitModel(id: $id, name: $name, streak: $currentStreak)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is HabitModel && other.id == id);

  @override
  int get hashCode => id.hashCode;
}

/// Frekuensi habit
class HabitFrequency {
  static const String daily = 'daily';
  static const String weekly = 'weekly';
  static const String monthly = 'monthly';

  static List<String> get all => [daily, weekly, monthly];

  static String getLabel(String frequency) {
    switch (frequency) {
      case daily:
        return 'Harian';
      case weekly:
        return 'Mingguan';
      case monthly:
        return 'Bulanan';
      default:
        return 'Harian';
    }
  }
}
