import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// A single row used on the Menu / Profile screens: leading icon,
/// label, and either a trailing chevron, switch, or custom widget.
class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? badge;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color iconColor;
  final bool selected;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.label,
    this.badge,
    this.trailing,
    this.onTap,
    this.iconColor = AppColors.primaryPink,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: selected ? AppColors.lightPinkBg : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 21),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 14.5, color: AppColors.darkText),
              ),
            ),
            if (badge != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryPink,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(badge!,
                    style: const TextStyle(color: Colors.white, fontSize: 10)),
              ),
              const SizedBox(width: 8),
            ],
            trailing ??
                const Icon(Icons.chevron_right, color: AppColors.greyText, size: 20),
          ],
        ),
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 6, left: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.greyText,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
