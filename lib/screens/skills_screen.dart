import 'package:flutter/material.dart';
import '../models/skill_model.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/section_header.dart';
import '../widgets/skill_progress_tile.dart';

/// Stateful widget: manages which skill category tab is active.
class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  SkillCategory _selected = SkillCategory.technical;

  final Map<SkillCategory, String> _labels = const {
    SkillCategory.technical: 'Technical',
    SkillCategory.soft: 'Soft Skills',
    SkillCategory.tool: 'Tools',
  };

  @override
  Widget build(BuildContext context) {
    final skills = SkillRepository.byCategory(_selected);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Skills & Expertise', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 8),
          Text('A snapshot of what I bring to a team.',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 20),
          Row(
            children: SkillCategory.values.map((cat) {
              final isSelected = cat == _selected;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () => setState(() => _selected = cat),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? const LinearGradient(colors: AppColors.brandGradient)
                          : null,
                      color: isSelected
                          ? null
                          : Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : Theme.of(context).dividerColor,
                      ),
                    ),
                    child: Text(
                      _labels[cat]!,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyMedium?.color,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 26),
          SectionHeader(title: _labels[_selected]!),
          const SizedBox(height: 16),

          // Technical & Soft skills read best as linear bars;
          // Tools read best as a circular grid — demonstrates varied
          // layout widget usage per the brief.
          if (_selected == SkillCategory.tool)
            GlassCard(
              child: GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 22,
                crossAxisSpacing: 8,
                children: skills.map((s) => SkillCircularTile(skill: s)).toList(),
              ),
            )
          else
            GlassCard(
              child: Column(
                children: skills.map((s) => SkillProgressTile(skill: s)).toList(),
              ),
            ),
        ],
      ),
    );
  }
}
