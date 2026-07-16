import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/section_header.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Me',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 20),

          /// Profile
          const SectionHeader(title: 'Profile'),
          const SizedBox(height: 12),
          GlassCard(
            child: Text(
              'I am a Computer Science Engineering student at IILM University, '
              'Greater Noida, with a strong interest in Flutter, Java, and '
              'Spring Boot development. I enjoy building responsive mobile '
              'applications and continuously improving my problem-solving skills '
              'through Data Structures and Algorithms. I am passionate about '
              'learning new technologies and developing real-world software '
              'solutions.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),

          const SizedBox(height: 26),

          /// Education
          const SectionHeader(title: 'Education'),
          const SizedBox(height: 12),
          GlassCard(
            child: const Column(
              children: [
                _TimelineTile(
                  title: 'B.Tech, Computer Science & Engineering',
                  place: 'IILM University, Greater Noida',
                  period: '2023 – 2027',
                  icon: Icons.school_rounded,
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          /// Career Objective
          const SectionHeader(title: 'Career Objective'),
          const SizedBox(height: 12),
          GlassCard(
            child: Text(
              'To begin my career as a Software Developer where I can apply my '
              'knowledge of Flutter, Java, Spring Boot, and MySQL while '
              'continuously learning new technologies and contributing to '
              'innovative software solutions.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),

          const SizedBox(height: 26),

          /// Interests
          const SectionHeader(title: 'Interests & Hobbies'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _HobbyChip(
                icon: Icons.sports_esports_rounded,
                label: 'Playing Chess',
              ),
              _HobbyChip(
                icon: Icons.movie_rounded,
                label: 'Gym and WeightLifting',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  final String title;
  final String place;
  final String period;
  final IconData icon;

  const _TimelineTile({
    required this.title,
    required this.place,
    required this.period,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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
            size: 20,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontSize: 15),
              ),
              const SizedBox(height: 2),
              Text(
                place,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 2),
              Text(
                period,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.secondary,
                      fontSize: 12,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HobbyChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HobbyChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: AppColors.secondary,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}