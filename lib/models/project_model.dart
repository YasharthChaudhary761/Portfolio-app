/// Demonstrates: classes, objects, lists, and named constructors.
class ProjectModel {
  final String id;
  final String title;
  final String shortDescription;
  final String longDescription;
  final List<String> techStack;
  //final String imageUrl;
  final String githubUrl;
  final String liveUrl;
  final String year;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.longDescription,
    required this.techStack,
    //required this.imageUrl,
    required this.githubUrl,
    required this.liveUrl,
    required this.year,
  });
}

/// Static repository acting as a lightweight "data layer" so screens
/// never hard-code content inline — a small step toward a real
/// data-handling architecture (could later be swapped for an API call).
class ProjectRepository {
  static List<ProjectModel> get all => const [
        ProjectModel(
          id: 'Loan and Interest Management',
          title: 'SmartInterestX app',
          shortDescription:
              'A cross-platform mobile application for tracking and managing loan and interest finances.',
          longDescription:
              'SmartInterestX is an advanced financial management tool that goes beyond simple '
              'daily tracking. It empowers users to monitor detailed spending habits, calculate '
              'complex interest scenarios, and optimize their budgets through smart categorization. '
              'Built with a robust Flutter front-end, it delivers a seamless, high-performance '
              'native experience across both iOS and Android devices.',
          techStack: ['Flutter', 'Dart'],
          // imageUrl: 'assets/images/project_expense_tracker.png',
          githubUrl: 'https://github.com/YasharthChaudhary761/SmartInterestX',
          liveUrl: '',
          year: '2026',
        ),
        ProjectModel(
          id: 'jarvis-ai',
          title: 'Jarvis AI',
          shortDescription:
              'A custom AI assistant integrated with an open-source world monitor platform.',
          longDescription:
              'A specialized artificial intelligence tool designed to act as a personal assistant. '
              'It leverages advanced LLM capabilities and connects directly into the World Monitor '
              'software platform for real-time data access, environmental tracking, and task automation.',
          techStack: ['Claude AI', 'Java', 'Spring Boot'],
          //imageUrl: 'assets/images/project_jarvis.png',
          githubUrl: 'https://github.com/yourusername/jarvis-ai',
          liveUrl: '',
          year: '2025',
        ),
        ProjectModel(
          id: 'portfolio',
          title: 'Personal Portfolio App',
          shortDescription:
              'A responsive Flutter portfolio showcasing projects and skills.',
          longDescription:
              'Designed and developed a responsive portfolio application '
              'using Flutter to showcase personal projects, technical skills, '
              'education, and contact information. The application supports '
              'responsive layouts for both mobile and desktop devices.',
          techStack: ['Flutter', 'Dart', 'Responsive UI'],
          //imageUrl: 'assets/images/portfolio.png',
          githubUrl: 'https://github.com/yourusername/portfolio',
          liveUrl: '',
          year: '2026',
        ),
        ProjectModel(
          id: 'weather-app',
          title: 'Real-Time Weather App',
          shortDescription:
              'A mobile weather forecasting tool with dynamic UI updates.',
          longDescription:
              'An application that provides accurate, up-to-date weather forecasts and meteorological '
              'data based on user location. Designed with a clean interface to display current conditions '
              'and extended forecasts, utilizing asynchronous API calls and state management.',
          techStack: ['Flutter', 'Dart', 'REST APIs'],
          //imageUrl: 'assets/images/project_weather.png',
          githubUrl: 'https://github.com/YasharthChaudhary761/Weather-app',
          liveUrl: '',
          year: '2026',
        ),
      ];

  static ProjectModel byId(String id) =>
      all.firstWhere((p) => p.id == id, orElse: () => all.first);
}
