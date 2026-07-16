/// Demonstrates: enums, classes, constructors, and clean data handling.
enum SkillCategory { technical, soft, tool }

class SkillModel {
  final String name;
  final double level; // 0.0 - 1.0
  final SkillCategory category;

  const SkillModel({
    required this.name,
    required this.level,
    required this.category,
  });

  int get levelPercent => (level * 100).round();
}

/// Central data source for the Skills screen.
class SkillRepository {
  static List<SkillModel> get all => const [
        // Technical Skills
        SkillModel(
          name: 'Java',
          level: 0.90,
          category: SkillCategory.technical,
        ),
        SkillModel(
          name: 'Flutter & Dart',
          level: 0.85,
          category: SkillCategory.technical,
        ),
        SkillModel(
          name: 'Spring Boot',
          level: 0.80,
          category: SkillCategory.technical,
        ),
        SkillModel(
          name: 'MySQL',
          level: 0.80,
          category: SkillCategory.technical,
        ),
        SkillModel(
          name: 'REST API',
          level: 0.75,
          category: SkillCategory.technical,
        ),
        SkillModel(
          name: 'Data Structures & Algorithms',
          level: 0.85,
          category: SkillCategory.technical,
        ),

        // Soft Skills
        SkillModel(
          name: 'Problem Solving',
          level: 0.90,
          category: SkillCategory.soft,
        ),
        SkillModel(
          name: 'Communication',
          level: 0.80,
          category: SkillCategory.soft,
        ),
        SkillModel(
          name: 'Teamwork',
          level: 0.85,
          category: SkillCategory.soft,
        ),
        SkillModel(
          name: 'Quick Learning',
          level: 0.88,
          category: SkillCategory.soft,
        ),

        // Tools
        SkillModel(
          name: 'Git & GitHub',
          level: 0.80,
          category: SkillCategory.tool,
        ),
        SkillModel(
          name: 'VS Code',
          level: 0.90,
          category: SkillCategory.tool,
        ),
        SkillModel(
          name: 'Android Studio',
          level: 0.85,
          category: SkillCategory.tool,
        ),
        SkillModel(
          name: 'Eclipse IDE',
          level: 0.80,
          category: SkillCategory.tool,
        ),
        SkillModel(
          name: 'IntelliJ',
          level: 0.75,
          category: SkillCategory.tool,
        ),

        SkillModel(
          name: 'Figma',
          level: 0.70,
          category: SkillCategory.tool,
        ),
      ];

  static List<SkillModel> byCategory(SkillCategory category) =>
      all.where((s) => s.category == category).toList();
}