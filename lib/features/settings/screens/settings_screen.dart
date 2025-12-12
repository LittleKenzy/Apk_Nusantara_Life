import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/custom_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pengaturan',
          style: AppTextStyles.h5(
            color:
                isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
        ),
        backgroundColor:
            isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Settings Section
            _buildSectionTitle(context, 'Pengaturan Aplikasi'),
            const SizedBox(height: 16),

            // Dark Mode Toggle
            CustomCard(
              child: SwitchListTile(
                title: Text(
                  'Mode Gelap',
                  style: AppTextStyles.bodyMedium(
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  'Aktifkan mode gelap untuk tampilan yang lebih nyaman di malam hari',
                  style: AppTextStyles.caption(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
                value: isDark,
                onChanged: (value) {
                  context.read<ThemeProvider>().toggleTheme();
                },
                activeColor: AppColors.primary,
                inactiveThumbColor: AppColors.grey400,
                inactiveTrackColor: AppColors.grey300,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // About Section
            _buildSectionTitle(context, 'Tentang Aplikasi'),
            const SizedBox(height: 16),

            CustomCard(
              child: Column(
                children: [
                  _buildListTile(
                    context,
                    icon: Icons.info_outline_rounded,
                    title: 'Versi Aplikasi',
                    subtitle: '1.0.0',
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  _buildListTile(
                    context,
                    icon: Icons.code_rounded,
                    title: 'Dikembangkan dengan',
                    subtitle: 'Flutter',
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  _buildListTile(
                    context,
                    icon: Icons.help_outline_rounded,
                    title: 'Bantuan',
                    subtitle: 'Panduan penggunaan',
                    onTap: () => _showHelpDialog(context, isDark),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Actions Section
            _buildSectionTitle(context, 'Aksi'),
            const SizedBox(height: 16),

            CustomCard(
              child: Column(
                children: [
                  _buildListTile(
                    context,
                    icon: Icons.clear_all_rounded,
                    title: 'Bersihkan Data',
                    subtitle: 'Hapus semua data aplikasi',
                    onTap: () => _showClearDataDialog(context, isDark),
                    textColor: AppColors.warning,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Text(
      title,
      style: AppTextStyles.h6(
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      onTap: onTap,
      leading: Icon(
        icon,
        color: textColor ??
            (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
        size: 24,
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyMedium(
          color: textColor ??
              (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.caption(
          color: isDark
              ? AppColors.textSecondaryDark
              : AppColors.textSecondaryLight,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 16,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),
    );
  }

  void _showHelpDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.cardDark : AppColors.cardLight,
          title: Text(
            'Bantuan',
            style: AppTextStyles.h5(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NusantaraLife adalah aplikasi life tracker yang membantu Anda mengelola catatan, jadwal, dan kebiasaan harian.',
                style: AppTextStyles.bodyMedium(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Fitur yang tersedia:',
                style: AppTextStyles.bodyMedium(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '• Catatan: Buat dan kelola catatan harian\n'
                '• Jadwal: Atur jadwal dan reminder\n'
                '• Kebiasaan: Lacak dan bangun kebiasaan baik',
                style: AppTextStyles.bodyMedium(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Tutup',
                style: AppTextStyles.labelMedium(color: AppColors.primary),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showClearDataDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.cardDark : AppColors.cardLight,
          title: Text(
            'Bersihkan Data',
            style: AppTextStyles.h5(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          content: Text(
            'Apakah Anda yakin ingin menghapus semua data aplikasi? Tindakan ini tidak dapat dibatalkan.',
            style: AppTextStyles.bodyMedium(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Batal',
                style: AppTextStyles.labelMedium(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _clearAllData(context);
              },
              child: Text(
                'Hapus',
                style: AppTextStyles.labelMedium(color: AppColors.warning),
              ),
            ),
          ],
        );
      },
    );
  }

  void _clearAllData(BuildContext context) {
    // TODO: Implement clear data functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Fitur menghapus data akan segera hadir'),
        backgroundColor: AppColors.warning,
      ),
    );
  }
}
