import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_button.dart';

/// Deep-link style detail screen reached by tapping a ProjectCard.
/// Demonstrates Navigator.push, Hero continuation, and a fully custom
/// (non-Material) app bar built from scratch.
class ProjectDetailScreen extends StatelessWidget {
  final ProjectModel project;

  const ProjectDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                Hero(
                  tag: 'project_image_${project.id}',
                  child: Container(
                    height: 260,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF232B43), Color(0xFF161C2E)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Center(
                      child: Icon(Icons.widgets_rounded,
                          size: 80, color: AppColors.secondary.withOpacity(0.7)),
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 16,
                  child: _CircleBackButton(onTap: () => Navigator.pop(context)),
                ),
                Positioned(
                  right: 16,
                  bottom: -24,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: AppColors.brandGradient),
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.primary.withOpacity(0.4),
                            blurRadius: 16,
                            offset: const Offset(0, 6)),
                      ],
                    ),
                    child: Text(project.year,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(22, 40, 22, 120),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(project.title, style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: project.techStack
                      .map((tech) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(AppRadii.pill),
                            ),
                            child: Text(tech,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: AppColors.secondary, fontSize: 12)),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 22),
                GlassCard(
                  child: Text(project.longDescription,
                      style: Theme.of(context).textTheme.bodyLarge),
                ),
                const SizedBox(height: 26),
                Row(
                  children: [
                    Expanded(
                      child: GradientButton(
                        label: 'View on GitHub',
                        icon: Icons.code_rounded,
                        onPressed: () {
                          // Conceptual: url_launcher.launchUrl(Uri.parse(project.githubUrl));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Opening ${project.githubUrl}')),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GradientButton(
                        label: 'Live Demo',
                        icon: Icons.open_in_new_rounded,
                        outlined: true,
                        onPressed: () {
                          // Conceptual: url_launcher.launchUrl(Uri.parse(project.liveUrl));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Opening ${project.liveUrl}')),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleBackButton extends StatelessWidget {
  final VoidCallback onTap;
  const _CircleBackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.35),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: const Padding(
          padding: EdgeInsets.all(10),
          child: Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}
