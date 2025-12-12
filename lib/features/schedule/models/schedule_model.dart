import 'dart:convert';

/// Model untuk Agenda & Jadwal
class ScheduleModel {
  final String id;
  final String title;
  final String? description;
  final DateTime dateTime;
  final int durationMinutes;
  final String? location;
  final bool hasReminder;
  final int reminderMinutesBefore;
  final bool isCompleted;
  final String category; // 'work', 'personal', 'health', 'other'
  final int colorIndex;
  
  ScheduleModel({
    required this.id,
    required this.title,
    this.description,
    required this.dateTime,
    this.durationMinutes = 60,
    this.location,
    this.hasReminder = true,
    this.reminderMinutesBefore = 15,
    this.isCompleted = false,
    this.category = 'other',
    required this.colorIndex,
  });
  
  /// Constructor untuk membuat jadwal baru
  factory ScheduleModel.create({
    required String title,
    String? description,
    required DateTime dateTime,
    int durationMinutes = 60,
    String? location,
    bool hasReminder = true,
    int reminderMinutesBefore = 15,
    String category = 'other',
    required int colorIndex,
  }) {
    return ScheduleModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      dateTime: dateTime,
      durationMinutes: durationMinutes,
      location: location,
      hasReminder: hasReminder,
      reminderMinutesBefore: reminderMinutesBefore,
      category: category,
      colorIndex: colorIndex,
    );
  }
  
  /// Copy dengan modifikasi
  ScheduleModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dateTime,
    int? durationMinutes,
    String? location,
    bool? hasReminder,
    int? reminderMinutesBefore,
    bool? isCompleted,
    String? category,
    int? colorIndex,
  }) {
    return ScheduleModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      location: location ?? this.location,
      hasReminder: hasReminder ?? this.hasReminder,
      reminderMinutesBefore: reminderMinutesBefore ?? this.reminderMinutesBefore,
      isCompleted: isCompleted ?? this.isCompleted,
      category: category ?? this.category,
      colorIndex: colorIndex ?? this.colorIndex,
    );
  }
  
  /// Waktu berakhir jadwal
  DateTime get endTime => dateTime.add(Duration(minutes: durationMinutes));
  
  /// Apakah jadwal sudah lewat
  bool get isPast => DateTime.now().isAfter(endTime);
  
  /// Apakah jadwal hari ini
  bool get isToday {
    final now = DateTime.now();
    return dateTime.year == now.year &&
           dateTime.month == now.month &&
           dateTime.day == now.day;
  }
  
  /// Convert ke Map untuk penyimpanan
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'location': location,
      'hasReminder': hasReminder,
      'reminderMinutesBefore': reminderMinutesBefore,
      'isCompleted': isCompleted,
      'category': category,
      'colorIndex': colorIndex,
    };
  }
  
  /// Create dari Map
  factory ScheduleModel.fromMap(Map<String, dynamic> map) {
    return ScheduleModel(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String?,
      dateTime: DateTime.parse(map['dateTime'] as String),
      durationMinutes: map['durationMinutes'] as int? ?? 60,
      location: map['location'] as String?,
      hasReminder: map['hasReminder'] as bool? ?? true,
      reminderMinutesBefore: map['reminderMinutesBefore'] as int? ?? 15,
      isCompleted: map['isCompleted'] as bool? ?? false,
      category: map['category'] as String? ?? 'other',
      colorIndex: map['colorIndex'] as int,
    );
  }
  
  /// Convert ke JSON
  String toJson() => json.encode(toMap());
  
  /// Create dari JSON
  factory ScheduleModel.fromJson(String source) => 
      ScheduleModel.fromMap(json.decode(source) as Map<String, dynamic>);
  
  @override
  String toString() {
    return 'ScheduleModel(id: $id, title: $title, dateTime: $dateTime)';
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScheduleModel && other.id == id;
  }
  
  @override
  int get hashCode => id.hashCode;
}

/// Kategori jadwal
class ScheduleCategory {
  static const String work = 'work';
  static const String personal = 'personal';
  static const String health = 'health';
  static const String other = 'other';
  
  static List<String> get all => [work, personal, health, other];
  
  static String getLabel(String category) {
    switch (category) {
      case work:
        return 'Pekerjaan';
      case personal:
        return 'Pribadi';
      case health:
        return 'Kesehatan';
      case other:
      default:
        return 'Lainnya';
    }
  }
}