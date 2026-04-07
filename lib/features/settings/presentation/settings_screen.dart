import 'package:flutter/material.dart';
import '../../../../constants/text_font_style.dart';
import '../../finance_core/theme/finance_theme.dart';
import '../../finance_core/widgets/glass_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FinanceColors.background,
      appBar: AppBar(
        title: Text('Settings', style: TextFontStyle.textStylec24cFFFFFFInter700),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(24.w),
          children: [
            _buildSection(
              title: 'Security',
              children: [
                _buildSettingTile(
                  icon: Icons.lock_outline,
                  title: 'PIN Lock',
                  trailing: Switch(
                    value: true,
                    onChanged: (val) {},
                    activeColor: FinanceColors.primary,
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.fingerprint,
                  title: 'Biometric Authentication',
                  trailing: Switch(
                    value: false,
                    onChanged: (val) {},
                    activeColor: FinanceColors.primary,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            _buildSection(
              title: 'Data & Backup',
              children: [
                _buildSettingTile(
                  icon: Icons.cloud_upload_outlined,
                  title: 'Backup to Cloud',
                ),
                _buildSettingTile(
                  icon: Icons.download_outlined,
                  title: 'Export to CSV',
                ),
              ],
            ),
            SizedBox(height: 24.h),
            _buildSection(
              title: 'Appearance',
              children: [
                _buildSettingTile(
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark Theme',
                  trailing: Switch(
                    value: true,
                    onChanged: (val) {},
                    activeColor: FinanceColors.primary,
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.attach_money_outlined,
                  title: 'Currency',
                  trailing: Text('USD (\$)', style: TextFontStyle.textStylec14cFFFFFFInter400),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
      {required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextFontStyle.textStylec18cFFFFFFInter600),
        SizedBox(height: 16.h),
        GlassCard(
          padding: EdgeInsets.all(8.w),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: FinanceColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, color: FinanceColors.primary, size: 24.w),
      ),
      title: Text(title, style: TextFontStyle.textStylec14cFFFFFFInter400),
      trailing: trailing ??
          Icon(Icons.chevron_right, color: FinanceColors.textSecondary),
      onTap: () {},
    );
  }
}
