import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Reusable circular icon button for social/contact links, used on
/// Home and Contact screens. Wraps the mocked `url_launcher` call.
class SocialIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;

  const SocialIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? AppColors.darkSurfaceElevated : AppColors.lightSurfaceElevated,
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Icon(icon, size: 20, color: AppColors.secondary),
          ),
        ),
      ),
    );
  }
}
