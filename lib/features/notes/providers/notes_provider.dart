import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/note_model.dart';

/// Provider untuk mengelola Catatan Pintar
class NotesProvider extends ChangeNotifier {
  static const String _storageKey = 'notes_data';
  
  List<NoteModel> _notes = [];
  List<NoteModel> _filteredNotes = [];
  String _searchQuery = '';
  bool _isLoading = false;
  
  List<NoteModel> get notes => _searchQuery.isEmpty ? _notes : _filteredNotes;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  bool get hasNotes => _notes.isNotEmpty;
  
  // Statistik
  int get totalNotes => _notes.length;
  int get pinnedNotes => _notes.where((n) => n.isPinned).length;
  
  NotesProvider() {
    _loadNotes();
  }
  
  /// Load catatan dari SharedPreferences
  Future<void> _loadNotes() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = prefs.getString(_storageKey);
      
      if (notesJson != null) {
        final List<dynamic> decoded = json.decode(notesJson);
        _notes = decoded.map((item) => NoteModel.fromMap(item)).toList();
        _sortNotes();
      }
    } catch (e) {
      debugPrint('Error loading notes: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  /// Simpan catatan ke SharedPreferences
  Future<void> _saveNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = json.encode(_notes.map((n) => n.toMap()).toList());
      await prefs.setString(_storageKey, notesJson);
    } catch (e) {
      debugPrint('Error saving notes: $e');
    }
  }
  
  /// Tambah catatan baru
  Future<void> addNote(NoteModel note) async {
    _notes.add(note);
    _sortNotes();
    await _saveNotes();
    _applySearch();
    notifyListeners();
  }
  
  /// Update catatan
  Future<void> updateNote(NoteModel note) async {
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _notes[index] = note.copyWith(updatedAt: DateTime.now());
      _sortNotes();
      await _saveNotes();
      _applySearch();
      notifyListeners();
    }
  }
  
  /// Hapus catatan
  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
    await _saveNotes();
    _applySearch();
    notifyListeners();
  }
  
  /// Toggle pin catatan
  Future<void> togglePin(String id) async {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notes[index] = _notes[index].copyWith(
        isPinned: !_notes[index].isPinned,
        updatedAt: DateTime.now(),
      );
      _sortNotes();
      await _saveNotes();
      _applySearch();
      notifyListeners();
    }
  }
  
  /// Cari catatan
  void searchNotes(String query) {
    _searchQuery = query.toLowerCase().trim();
    _applySearch();
    notifyListeners();
  }
  
  /// Clear pencarian
  void clearSearch() {
    _searchQuery = '';
    _filteredNotes = [];
    notifyListeners();
  }
  
  /// Terapkan filter pencarian
  void _applySearch() {
    if (_searchQuery.isEmpty) {
      _filteredNotes = [];
      return;
    }
    
    _filteredNotes = _notes.where((note) {
      final titleLower = note.title.toLowerCase();
      final contentLower = note.content.toLowerCase();
      return titleLower.contains(_searchQuery) || 
             contentLower.contains(_searchQuery);
    }).toList();
  }
  
  /// Sort catatan (pinned di atas, kemudian berdasarkan update terakhir)
  void _sortNotes() {
    _notes.sort((a, b) {
      // Pinned notes di atas
      if (a.isPinned && !b.isPinned) return -1;
      if (!a.isPinned && b.isPinned) return 1;
      
      // Sort by updated date
      return b.updatedAt.compareTo(a.updatedAt);
    });
  }
  
  /// Get catatan by ID
  NoteModel? getNoteById(String id) {
    try {
      return _notes.firstWhere((n) => n.id == id);
    } catch (e) {
      return null;
    }
  }
  
  /// Get catatan by color
  List<NoteModel> getNotesByColor(int colorIndex) {
    return _notes.where((n) => n.colorIndex == colorIndex).toList();
  }
  
  /// Refresh data
  Future<void> refresh() async {
    await _loadNotes();
  }
}