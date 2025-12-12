import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_formatter.dart';
import '../models/schedule_model.dart';
import '../providers/schedule_provider.dart';

class AddEditScheduleScreen extends StatefulWidget {
  final ScheduleModel? schedule;

  const AddEditScheduleScreen({super.key, this.schedule});

  @override
  State<AddEditScheduleScreen> createState() => _AddEditScheduleScreenState();
}

class _AddEditScheduleScreenState extends State<AddEditScheduleScreen> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _locationController;

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  int _durationMinutes = 60;
  int _selectedColorIndex = 0;
  String _selectedCategory = ScheduleCategory.other;
  bool _hasReminder = true;
  int _reminderMinutesBefore = 15;

  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _isEditing = widget.schedule != null;

    _titleController =
        TextEditingController(text: widget.schedule?.title ?? '');
    _descriptionController =
        TextEditingController(text: widget.schedule?.description ?? '');
    _locationController =
        TextEditingController(text: widget.schedule?.location ?? '');

    if (_isEditing && widget.schedule != null) {
      _selectedDate = widget.schedule!.dateTime;
      _selectedTime = TimeOfDay.fromDateTime(widget.schedule!.dateTime);
      _durationMinutes = widget.schedule!.durationMinutes;
      _selectedColorIndex = widget.schedule!.colorIndex;
      _selectedCategory = widget.schedule!.category;
      _hasReminder = widget.schedule!.hasReminder;
      _reminderMinutesBefore = widget.schedule!.reminderMinutesBefore;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Jadwal' : 'Tambah Jadwal'),
        actions: [
          IconButton(
            onPressed: _saveSchedule,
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
            // Title Input
            TextField(
              controller: _titleController,
              style: AppTextStyles.h5(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              decoration: InputDecoration(
                hintText: 'Judul jadwal',
                border: InputBorder.none,
                hintStyle: AppTextStyles.h5(
                  color:
                      isDark ? AppColors.textHintDark : AppColors.textHintLight,
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const Divider(height: 32),

            // Date and Time Selection
            _buildDateTimeSection(isDark),
            const SizedBox(height: 24),

            // Duration
            _buildDurationSection(isDark),
            const SizedBox(height: 24),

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

            // Location
            TextField(
              controller: _locationController,
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              decoration: InputDecoration(
                hintText: 'Lokasi (opsional)',
                border: InputBorder.none,
                hintStyle: AppTextStyles.bodyMedium(
                  color:
                      isDark ? AppColors.textHintDark : AppColors.textHintLight,
                ),
                prefixIcon: Icon(
                  Icons.location_on_outlined,
                  color:
                      isDark ? AppColors.textHintDark : AppColors.textHintLight,
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const Divider(height: 32),

            // Category
            _buildCategorySection(isDark),
            const SizedBox(height: 24),

            // Color Selection
            _buildColorSelector(isDark),
            const SizedBox(height: 24),

            // Reminder
            _buildReminderSection(isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tanggal & Waktu',
          style: AppTextStyles.labelMedium(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildDateButton(isDark),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTimeButton(isDark),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark ? AppColors.cardDark : AppColors.cardLight,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            DateFormatter.formatDateTime(
              DateTime(
                _selectedDate.year,
                _selectedDate.month,
                _selectedDate.day,
                _selectedTime.hour,
                _selectedTime.minute,
              ),
            ),
            style: AppTextStyles.bodyMedium(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateButton(bool isDark) {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (date != null) {
          setState(() {
            _selectedDate = date;
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.cardLight,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              color: AppColors.primary,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              DateFormatter.formatDate(_selectedDate),
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeButton(bool isDark) {
    return InkWell(
      onTap: () async {
        final time = await showTimePicker(
          context: context,
          initialTime: _selectedTime,
        );
        if (time != null) {
          setState(() {
            _selectedTime = time;
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.cardLight,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.access_time_outlined,
              color: AppColors.primary,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              _selectedTime.format(context),
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDurationSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Durasi',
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
              Icons.schedule_outlined,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              '$_durationMinutes menit',
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
            const Spacer(),
            DropdownButton<int>(
              value: _durationMinutes,
              borderRadius: BorderRadius.circular(8),
              items: const [
                DropdownMenuItem(value: 15, child: Text('15 menit')),
                DropdownMenuItem(value: 30, child: Text('30 menit')),
                DropdownMenuItem(value: 60, child: Text('1 jam')),
                DropdownMenuItem(value: 90, child: Text('1.5 jam')),
                DropdownMenuItem(value: 120, child: Text('2 jam')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _durationMinutes = value;
                  });
                }
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategorySection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Kategori',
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
          children: ScheduleCategory.all.map((category) {
            final isSelected = _selectedCategory == category;
            return FilterChip(
              label: Text(ScheduleCategory.getLabel(category)),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
                });
              },
              backgroundColor:
                  isDark ? AppColors.cardDark : AppColors.cardLight,
              selectedColor: AppColors.primary.withOpacity(0.2),
              checkmarkColor: AppColors.primary,
              labelStyle: TextStyle(
                color: isSelected
                    ? AppColors.primary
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

  Widget _buildReminderSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.notifications_outlined,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              'Pengingat',
              style: AppTextStyles.labelMedium(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            const Spacer(),
            Switch(
              value: _hasReminder,
              onChanged: (value) {
                setState(() {
                  _hasReminder = value;
                });
              },
              activeThumbColor: AppColors.primary,
            ),
          ],
        ),
        if (_hasReminder) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                'Ingatkan ',
                style: AppTextStyles.bodyMedium(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              DropdownButton<int>(
                value: _reminderMinutesBefore,
                borderRadius: BorderRadius.circular(8),
                items: const [
                  DropdownMenuItem(value: 5, child: Text('5 menit')),
                  DropdownMenuItem(value: 15, child: Text('15 menit')),
                  DropdownMenuItem(value: 30, child: Text('30 menit')),
                  DropdownMenuItem(value: 60, child: Text('1 jam')),
                  DropdownMenuItem(value: 1440, child: Text('1 hari')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _reminderMinutesBefore = value;
                    });
                  }
                },
              ),
              Text(
                ' sebelum',
                style: AppTextStyles.bodyMedium(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  void _saveSchedule() {
    final title = _titleController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Judul jadwal tidak boleh kosong'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final scheduleDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    if (scheduleDateTime.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Waktu jadwal tidak boleh di masa lalu'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final provider = context.read<ScheduleProvider>();

    if (_isEditing) {
      // Update existing schedule
      final updatedSchedule = widget.schedule!.copyWith(
        title: title,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        dateTime: scheduleDateTime,
        durationMinutes: _durationMinutes,
        location: _locationController.text.trim().isEmpty
            ? null
            : _locationController.text.trim(),
        hasReminder: _hasReminder,
        reminderMinutesBefore: _reminderMinutesBefore,
        category: _selectedCategory,
        colorIndex: _selectedColorIndex,
      );
      provider.updateSchedule(updatedSchedule);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Jadwal berhasil diperbarui'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      // Create new schedule
      final newSchedule = ScheduleModel.create(
        title: title,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        dateTime: scheduleDateTime,
        durationMinutes: _durationMinutes,
        location: _locationController.text.trim().isEmpty
            ? null
            : _locationController.text.trim(),
        hasReminder: _hasReminder,
        reminderMinutesBefore: _reminderMinutesBefore,
        category: _selectedCategory,
        colorIndex: _selectedColorIndex,
      );
      provider.addSchedule(newSchedule);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Jadwal berhasil ditambahkan'),
          backgroundColor: AppColors.success,
        ),
      );
    }

    Navigator.pop(context);
  }
}
