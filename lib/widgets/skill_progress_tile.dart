import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../models/skill_model.dart';
import '../theme/app_theme.dart';

/// Reusable animated linear skill indicator (Technical / Soft skills).
class SkillProgressTile extends StatelessWidget {
  final SkillModel skill;

  const SkillProgressTile({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(skill.name, style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w600)),
              Text('${skill.levelPercent}%',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 8),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: skill.level),
            duration: const Duration(milliseconds: 1100),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return LinearPercentIndicator(
                percent: value,
                lineHeight: 10,
                barRadius: const Radius.circular(8),
                padding: EdgeInsets.zero,
                backgroundColor: Theme.of(context).dividerColor.withOpacity(0.4),
                linearGradient: const LinearGradient(colors: AppColors.brandGradient),
                animation: false,
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Reusable circular indicator variant — used for the "Tools & Tech" grid
/// to visually differentiate the category (progress-indicator variety
/// required by the brief).
class SkillCircularTile extends StatelessWidget {
  final SkillModel skill;

  const SkillCircularTile({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: skill.level),
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            return CircularPercentIndicator(
              radius: 42,
              lineWidth: 8,
              percent: value,
              animation: false,
              circularStrokeCap: CircularStrokeCap.round,
              backgroundColor: Theme.of(context).dividerColor.withOpacity(0.4),
              linearGradient: const LinearGradient(colors: AppColors.brandGradient),
              center: Text('${skill.levelPercent}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 15)),
            );
          },
        ),
        const SizedBox(height: 10),
        Text(
          skill.name,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
