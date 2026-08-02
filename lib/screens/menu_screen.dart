import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_colors.dart';
import '../providers/menu_provider.dart';
import '../widgets/settings_tile.dart';

class MenuScreen extends StatelessWidget {
  /// When embedded=true this is rendered inside a Drawer (no Scaffold/AppBar).
  /// When embedded=false it is pushed as its own full page with a back button.
  final bool embedded;

  const MenuScreen({super.key, this.embedded = false});

  static const List<Map<String, dynamic>> _items = [
    {'icon': Icons.home_rounded, 'label': 'Home'},
    {'icon': Icons.description_rounded, 'label': 'Statements'},
    {'icon': Icons.speed_rounded, 'label': 'Limit'},
    {'icon': Icons.support_agent_rounded, 'label': 'Customer Service'},
    {'icon': Icons.map_rounded, 'label': 'bKash Map'},
    {'icon': Icons.info_rounded, 'label': 'Information Update'},
    {'icon': Icons.explore_rounded, 'label': 'Discover bKash', 'badge': 'New!'},
    {'icon': Icons.person_add_alt_1_rounded, 'label': 'Refer bKash App'},
    {'icon': Icons.logout_rounded, 'label': 'Log out'},
  ];

  @override
  Widget build(BuildContext context) {
    final menu = context.watch<MenuProvider>();

    final body = SafeArea(
      child: Column(
        children: [
          // Header: title + language toggle
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Row(
              children: [
                if (!embedded)
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                const Expanded(
                  child: Text(
                    'bKash Menu',
                    style: TextStyle(
                        fontSize: 19, fontWeight: FontWeight.bold, color: AppColors.darkText),
                  ),
                ),
                _LanguageToggle(
                  isEnglish: menu.isEnglish,
                  onChanged: (v) => context.read<MenuProvider>().setLanguage(v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          // AVA banner
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.lightPinkBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.smart_toy_rounded, color: AppColors.primaryPink, size: 22),
                  const SizedBox(width: 10),
                  const Text('AVA', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                    decoration: BoxDecoration(
                      color: AppColors.primaryPink,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text('New',
                        style: TextStyle(color: Colors.white, fontSize: 9)),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text('Active virtual Assistant',
                        style: TextStyle(fontSize: 12, color: AppColors.greyText)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          // Menu items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return SettingsTile(
                  icon: item['icon'] as IconData,
                  label: item['label'] as String,
                  badge: item['badge'] as String?,
                  selected: menu.selectedIndex == index,
                  onTap: () {
                    context.read<MenuProvider>().selectItem(index);
                    if (item['label'] == 'Log out') {
                      _confirmLogout(context);
                    } else if (embedded) {
                      Navigator.of(context).maybePop();
                    }
                  },
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 14),
            child: Text('Version 7.0.0',
                style: TextStyle(fontSize: 11, color: AppColors.greyText)),
          ),
        ],
      ),
    );

    if (embedded) return Material(color: Colors.white, child: body);

    return Scaffold(backgroundColor: Colors.white, body: body);
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log out'),
        content: const Text('Are you sure you want to log out of bKash?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Log out', style: TextStyle(color: AppColors.primaryPink)),
          ),
        ],
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  final bool isEnglish;
  final ValueChanged<bool> onChanged;

  const _LanguageToggle({required this.isEnglish, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppColors.lightPinkBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _langChip('Eng', isEnglish, () => onChanged(true)),
          _langChip('বাং', !isEnglish, () => onChanged(false)),
        ],
      ),
    );
  }

  Widget _langChip(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active ? AppColors.primaryPink : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: active ? Colors.white : AppColors.darkText,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
