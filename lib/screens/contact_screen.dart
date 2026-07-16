import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_button.dart';
import '../widgets/section_header.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  void _launch(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Launching $label...'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.darkSurfaceElevated,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Let's Connect",
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Open to internships, full-time opportunities, and exciting software development projects.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          GradientButton(
            label: 'Download Resume (PDF)',
            icon: Icons.download_rounded,
            onPressed: () => _launch(context, 'Resume'),
          ),
          const SizedBox(height: 30),
          const SectionHeader(title: 'Direct Contact'),
          const SizedBox(height: 14),
          GlassCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _ContactRow(
                  icon: Icons.email_rounded,
                  label: 'Email',
                  value: 'yasharthchaudhary8@gmail.com',
                  onTap: () => _launch(context, 'Email'),
                ),
                Divider(
                  height: 1,
                  color: Theme.of(context).dividerColor,
                ),
                _ContactRow(
                  icon: Icons.phone_rounded,
                  label: 'Phone',
                  value: '+91 XXXXX XXXXX',
                  onTap: () => _launch(context, 'Phone'),
                ),
                Divider(
                  height: 1,
                  color: Theme.of(context).dividerColor,
                ),
                _ContactRow(
                  icon: Icons.business_center_rounded,
                  label: 'LinkedIn',
                  value:
                      'https://www.linkedin.com/in/yasharth-chaudhary-983794316/',
                  onTap: () => _launch(context, 'LinkedIn'),
                ),
                Divider(
                  height: 1,
                  color: Theme.of(context).dividerColor,
                ),
                _ContactRow(
                  icon: Icons.code_rounded,
                  label: 'GitHub',
                  value: 'https://github.com/YasharthChaudhary761',
                  onTap: () => _launch(context, 'GitHub'),
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: Text(
              '© 2026 Yasharth Chaudhary • Built with Flutter',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 11,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool isLast;

  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.vertical(
          top: label == 'Email'
              ? const Radius.circular(AppRadii.lg)
              : Radius.zero,
          bottom: isLast ? const Radius.circular(AppRadii.lg) : Radius.zero,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                ),
                child: Icon(
                  icon,
                  color: AppColors.secondary,
                  size: 19,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontSize: 11.5),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      value,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
