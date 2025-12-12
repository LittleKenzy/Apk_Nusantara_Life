import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../models/habit_model.dart';
import '../providers/habits_provider.dart';

class AddEditHabitScreen extends StatefulWidget {
  final HabitModel? habit;

  const AddEditHabitScreen({super.key, this.habit});

  @override
  State<AddEditHabitScreen> createState() => _AddEditHabitScreenState();
}

class _AddEditHabitScreenState extends State<AddEditHabitScreen> {
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;

  String _selectedIcon = '💧'; // Default icon
  int _selectedColorIndex = 0;
  String _selectedFrequency = HabitFrequency.daily;
  int _targetCount = 1;

  bool _isEditing = false;

  // List of icons untuk dipilih
  final List<String> _iconOptions = [
    '💧',
    '🏃',
    '📚',
    '🧘',
    '💪',
    '🎯',
    '✍️',
    '🎵',
    '🍎',
    '☀️',
    '🌙',
    '💤',
    '🧠',
    '❤️',
    '🌱',
    '🔥'
  ];

  @override
  void initState() {
    super.initState();
    _isEditing = widget.habit != null;

    _nameController = TextEditingController(text: widget.habit?.name ?? '');
    _descriptionController =
        TextEditingController(text: widget.habit?.description ?? '');

    if (_isEditing && widget.habit != null) {
      _selectedIcon = widget.habit!.icon;
      _selectedColorIndex = widget.habit!.colorIndex;
      _selectedFrequency = widget.habit!.frequency;
      _targetCount = widget.habit!.targetCount;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Kebiasaan' : 'Tambah Kebiasaan'),
        actions: [
          IconButton(
            onPressed: _saveHabit,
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
            // Name Input
            TextField(
              controller: _nameController,
              style: AppTextStyles.h5(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              decoration: InputDecoration(
                hintText: 'Nama kebiasaan',
                border: InputBorder.none,
                hintStyle: AppTextStyles.h5(
                  color:
                      isDark ? AppColors.textHintDark : AppColors.textHintLight,
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const Divider(height: 32),

            // Description
            TextField(
              controller: _descriptionController,
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              decoration: InputDecoration(
                hintText: 'Deskripsi (opsional)',
                border: InputBorder.none,
                hintStyle: AppTextStyles.bodyMedium(
                  color:
                      isDark ? AppColors.textHintDark : AppColors.textHintLight,
                ),
              ),
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
            ),
            const Divider(height: 32),

            // Icon Selection
            _buildIconSection(isDark),
            const SizedBox(height: 24),

            // Frequency Selection
            _buildFrequencySection(isDark),
            const SizedBox(height: 24),

            // Target Count
            _buildTargetSection(isDark),
            const SizedBox(height: 24),

            // Color Selection
            _buildColorSelector(isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildIconSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ikon',
          style: AppTextStyles.labelMedium(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.cardDark : AppColors.cardLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.noteColors[_selectedColorIndex],
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Center(
                  child: Text(
                    _selectedIcon,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Pilih ikon yang sesuai',
                  style: AppTextStyles.bodyMedium(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ),
              const Icon(
                Icons.edit_outlined,
                color: AppColors.primary,
                size: 20,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Icon Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 8,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: _iconOptions.length,
          itemBuilder: (context, index) {
            final icon = _iconOptions[index];
            final isSelected = _selectedIcon == icon;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIcon = icon;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withOpacity(0.2)
                      : (isDark ? AppColors.cardDark : AppColors.cardLight),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    icon,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildFrequencySection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Frekuensi',
          style: AppTextStyles.labelMedium(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: HabitFrequency.all.map((frequency) {
            final isSelected = _selectedFrequency == frequency;
            return FilterChip(
              label: Text(HabitFrequency.getLabel(frequency)),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedFrequency = frequency;
                });
              },
              backgroundColor:
                  isDark ? AppColors.cardDark : AppColors.cardLight,
              selectedColor: AppColors.accent.withOpacity(0.2),
              checkmarkColor: AppColors.accent,
              labelStyle: TextStyle(
                color: isSelected
                    ? AppColors.accent
                    : (isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTargetSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Target',
          style: AppTextStyles.labelMedium(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(
              Icons.flag_outlined,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              '$_targetCount kali',
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
            const Spacer(),
            DropdownButton<int>(
              value: _targetCount,
              borderRadius: BorderRadius.circular(8),
              items: const [
                DropdownMenuItem(value: 1, child: Text('1 kali')),
                DropdownMenuItem(value: 2, child: Text('2 kali')),
                DropdownMenuItem(value: 3, child: Text('3 kali')),
                DropdownMenuItem(value: 4, child: Text('4 kali')),
                DropdownMenuItem(value: 5, child: Text('5 kali')),
                DropdownMenuItem(value: 10, child: Text('10 kali')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _targetCount = value;
                  });
                }
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildColorSelector(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Warna',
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

  void _saveHabit() {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama kebiasaan tidak boleh kosong'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final provider = context.read<HabitsProvider>();

    if (_isEditing) {
      // Update existing habit
      final updatedHabit = widget.habit!.copyWith(
        name: name,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        icon: _selectedIcon,
        colorIndex: _selectedColorIndex,
        frequency: _selectedFrequency,
        targetCount: _targetCount,
      );
      provider.updateHabit(updatedHabit);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kebiasaan berhasil diperbarui'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      // Create new habit
      final newHabit = HabitModel.create(
        name: name,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        icon: _selectedIcon,
        colorIndex: _selectedColorIndex,
        frequency: _selectedFrequency,
        targetCount: _targetCount,
      );
      provider.addHabit(newHabit);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kebiasaan berhasil ditambahkan'),
          backgroundColor: AppColors.success,
        ),
      );
    }

    Navigator.pop(context);
  }
}
