import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import '../../core/constants/app_colors.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
// import '../notes/models/note_model.dart';
import '../../notes/models/note_model.dart';
import '../../notes/providers/notes_provider.dart';

class AddEditNoteScreen extends StatefulWidget {
  final NoteModel? note;

  const AddEditNoteScreen({super.key, this.note});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  int _selectedColorIndex = 0;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _isEditing = widget.note != null;
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController =
        TextEditingController(text: widget.note?.content ?? '');
    _selectedColorIndex = widget.note?.colorIndex ?? 0;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Catatan' : 'Tambah Catatan'),
        actions: [
          IconButton(
            onPressed: _saveNote,
            icon: const Icon(Icons.check_rounded),
            tooltip: 'Simpan',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Color Selector
            _buildColorSelector(isDark),
            const SizedBox(height: 24),

            // Title Input
            TextField(
              controller: _titleController,
              style: AppTextStyles.h5(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              decoration: InputDecoration(
                hintText: 'Judul catatan',
                border: InputBorder.none,
                hintStyle: AppTextStyles.h5(
                  color:
                      isDark ? AppColors.textHintDark : AppColors.textHintLight,
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const Divider(height: 32),

            // Content Input
            TextField(
              controller: _contentController,
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              decoration: InputDecoration(
                hintText: 'Tulis catatan Anda di sini...',
                border: InputBorder.none,
                hintStyle: AppTextStyles.bodyMedium(
                  color:
                      isDark ? AppColors.textHintDark : AppColors.textHintLight,
                ),
              ),
              maxLines: null,
              minLines: 3,
              textCapitalization: TextCapitalization.sentences,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSelector(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pilih Warna',
          style: AppTextStyles.labelMedium(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(
            AppColors.noteColors.length,
            (index) => _buildColorOption(index),
          ),
        ),
      ],
    );
  }

  Widget _buildColorOption(int index) {
    final color = AppColors.noteColors[index];
    final isSelected = _selectedColorIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColorIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? AppColors.white : Colors.transparent,
            width: 3,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.5),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: isSelected
            ? const Icon(
                Icons.check_rounded,
                color: AppColors.white,
                size: 24,
              )
            : null,
      ),
    );
  }

  void _saveNote() {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Judul catatan tidak boleh kosong'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi catatan tidak boleh kosong'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final provider = context.read<NotesProvider>();

    if (_isEditing) {
      // Update existing note
      final updatedNote = widget.note!.copyWith(
        title: title,
        content: content,
        colorIndex: _selectedColorIndex,
        updatedAt: DateTime.now(),
      );
      provider.updateNote(updatedNote);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Catatan berhasil diperbarui'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      // Create new note
      final newNote = NoteModel.create(
        title: title,
        content: content,
        colorIndex: _selectedColorIndex,
      );
      provider.addNote(newNote);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Catatan berhasil ditambahkan'),
          backgroundColor: AppColors.success,
        ),
      );
    }

    Navigator.pop(context);
  }
}
