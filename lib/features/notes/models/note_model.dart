import 'dart:convert';

/// Model untuk Catatan Pintar
class NoteModel {
  final String id;
  final String title;
  final String content;
  final int colorIndex; // Index untuk warna kategori
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPinned;
  
  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.colorIndex,
    required this.createdAt,
    required this.updatedAt,
    this.isPinned = false,
  });
  
  /// Constructor untuk membuat catatan baru
  factory NoteModel.create({
    required String title,
    required String content,
    required int colorIndex,
  }) {
    final now = DateTime.now();
    return NoteModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      colorIndex: colorIndex,
      createdAt: now,
      updatedAt: now,
    );
  }
  
  /// Copy dengan modifikasi
  NoteModel copyWith({
    String? id,
    String? title,
    String? content,
    int? colorIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPinned,
  }) {
    return NoteModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      colorIndex: colorIndex ?? this.colorIndex,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPinned: isPinned ?? this.isPinned,
    );
  }
  
  /// Convert ke Map untuk penyimpanan
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'colorIndex': colorIndex,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isPinned': isPinned,
    };
  }
  
  /// Create dari Map
  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      id: map['id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      colorIndex: map['colorIndex'] as int,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      isPinned: map['isPinned'] as bool? ?? false,
    );
  }
  
  /// Convert ke JSON
  String toJson() => json.encode(toMap());
  
  /// Create dari JSON
  factory NoteModel.fromJson(String source) => 
      NoteModel.fromMap(json.decode(source) as Map<String, dynamic>);
  
  @override
  String toString() {
    return 'NoteModel(id: $id, title: $title, colorIndex: $colorIndex)';
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NoteModel && other.id == id;
  }
  
  @override
  int get hashCode => id.hashCode;
}