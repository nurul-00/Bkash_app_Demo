import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_colors.dart';
import '../providers/user_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/settings_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.darkText),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  const Icon(Icons.send_rounded, color: AppColors.primaryPink),
                  const SizedBox(width: 8),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                children: [
                  // Name + phone + edit
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: AppColors.lightPinkBg,
                        child: Text(
                          user.name.isNotEmpty ? user.name[0] : '?',
                          style: const TextStyle(
                            color: AppColors.primaryPink,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                if (user.isVerified)
                                  const Icon(Icons.circle, color: AppColors.online, size: 8),
                                if (user.isVerified) const SizedBox(width: 5),
                                Text(user.phone,
                                    style: const TextStyle(color: AppColors.greyText, fontSize: 12.5)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primaryPink,
                          side: const BorderSide(color: AppColors.primaryPink),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        ),
                        onPressed: () => _showEditNameDialog(context, user.name),
                        child: const Text('Edit'),
                      ),
                    ],
                  ),

                  const SectionLabel('Set Your Transaction Features'),
                  SettingsTile(
                    icon: Icons.flash_on_rounded,
                    label: 'One-Tap Transaction',
                    trailing: Switch(
                      value: user.oneTapTransaction,
                      activeColor: AppColors.primaryPink,
                      onChanged: (v) => context.read<UserProvider>().toggleOneTapTransaction(v),
                    ),
                  ),
                  SettingsTile(
                    icon: Icons.nfc_rounded,
                    label: 'bKash NFC',
                    trailing: Switch(
                      value: user.bkashNfc,
                      activeColor: AppColors.primaryPink,
                      onChanged: (v) => context.read<UserProvider>().toggleBkashNfc(v),
                    ),
                  ),
                  SettingsTile(
                    icon: Icons.credit_card_rounded,
                    label: 'Saved cards',
                    onTap: () => _showComingSoon(context, 'Saved cards'),
                  ),
                  SettingsTile(
                    icon: Icons.link_rounded,
                    label: 'Linked Apps',
                    onTap: () => _showComingSoon(context, 'Linked Apps'),
                  ),
                  SettingsTile(
                    icon: Icons.fingerprint_rounded,
                    label: 'Touch/Face ID',
                    trailing: Switch(
                      value: user.touchFaceId,
                      activeColor: AppColors.primaryPink,
                      onChanged: (v) => context.read<UserProvider>().toggleTouchFaceId(v),
                    ),
                  ),

                  const SectionLabel('Select Your Preferences'),
                  Consumer<ThemeProvider>(
                    builder: (context, themeProvider, _) => SettingsTile(
                      icon: Icons.palette_rounded,
                      label: 'Select Theme',
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(themeProvider.themeLabel,
                              style: const TextStyle(color: AppColors.greyText, fontSize: 12.5)),
                          const SizedBox(width: 4),
                          const Icon(Icons.chevron_right, color: AppColors.greyText, size: 20),
                        ],
                      ),
                      onTap: () => _showThemeSheet(context),
                    ),
                  ),
                  SettingsTile(
                    icon: Icons.notifications_rounded,
                    label: 'Notification Management',
                    trailing: Switch(
                      value: user.notificationEnabled,
                      activeColor: AppColors.primaryPink,
                      onChanged: (v) => context.read<UserProvider>().toggleNotification(v),
                    ),
                  ),

                  const SectionLabel('Manage Your Account'),
                  SettingsTile(
                    icon: Icons.phone_android_rounded,
                    label: 'Update bKash Number',
                    onTap: () => _showEditPhoneDialog(context, user.phone),
                  ),
                  SettingsTile(
                    icon: Icons.more_horiz_rounded,
                    label: 'Others',
                    onTap: () => _showComingSoon(context, 'Others'),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditNameDialog(BuildContext context, String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.primaryPink),
            onPressed: () {
              context.read<UserProvider>().updateProfile(name: controller.text);
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showEditPhoneDialog(BuildContext context, String currentPhone) {
    final controller = TextEditingController(text: currentPhone);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Update bKash Number'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.primaryPink),
            onPressed: () {
              context.read<UserProvider>().updateProfile(phone: controller.text);
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showThemeSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) {
        final themeProvider = ctx.watch<ThemeProvider>();
        Widget option(String label, ThemeMode mode) => RadioListTile<ThemeMode>(
              title: Text(label),
              value: mode,
              groupValue: themeProvider.themeMode,
              activeColor: AppColors.primaryPink,
              onChanged: (m) {
                ctx.read<ThemeProvider>().setTheme(m!);
                Navigator.pop(ctx);
              },
            );
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Select Theme', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              option('Light', ThemeMode.light),
              option('Dark', ThemeMode.dark),
              option('System default', ThemeMode.system),
            ],
          ),
        );
      },
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature - coming soon'), backgroundColor: AppColors.primaryPink),
    );
  }
}
