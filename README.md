# Alex Chen — Personal Portfolio App

A premium, animated personal portfolio app built with **Flutter**, designed
to be shared with potential employers, clients, and collaborators.

<p align="center">
  <em>Dark-mode-first · Glassmorphism · Gradient-driven design system</em>
</p>

---

## 📱 Project Overview

This app is a fully modular, mobile-responsive digital portfolio covering
five core sections — Home, About Me, Skills, Projects, and Contact — wrapped
in a custom-built (non-default-Material) navigation shell with a floating
pill bottom nav, a slide-out Drawer, animated screen transitions, and Hero
animations between the Projects list and Project Detail screens.

The goal was to avoid the "generic AI-generated app" look: every card,
button, and list uses custom radii, gradients, subtle blurred glass
surfaces, and realistic placeholder content (a fictional senior developer,
"Alex Chen") rather than Lorem Ipsum.

---

## ✨ Features Implemented

### Core Screens
- **Home Screen** — profile photo, name, title, elevator-pitch intro, quick
  stats, and CTA buttons that jump straight to Projects / Contact.
- **About Me Screen** — background, education timeline, career objective,
  and an interests/hobbies chip cloud.
- **Skills Screen** — tabbed categories (Technical / Soft Skills / Tools)
  with **animated linear progress bars** for Technical & Soft skills and an
  **animated circular progress grid** for Tools — built with
  `percent_indicator` and `TweenAnimationBuilder`.
- **Projects Screen** — a scrollable list of custom glass `ProjectCard`
  widgets showing title, description, tech-stack chips, and year.
- **Project Detail Screen** — reached via a `Hero`-animated tap; shows the
  full case-study description plus "View on GitHub" / "Live Demo" actions.
- **Contact Screen** — Download Resume button, a direct-contact list
  (email, phone, LinkedIn, GitHub), and a social-links row.

### Navigation
- Custom floating **pill-shaped bottom navigation bar** (not the default
  Material `BottomNavigationBar`).
- Slide-out **Drawer** duplicating navigation plus a Dark Mode switch.
- `AnimatedSwitcher` fade/slide transitions between bottom-nav tabs.
- Custom `PageRouteBuilder` fade + slide transition into Project Detail.

### Bonus Features
- 🌗 **Dark Mode Support** — a dependency-free `ThemeController`
  (`ChangeNotifier`) toggled from the Drawer, instantly re-theming the
  entire app between a deep-navy dark theme and a soft light theme.
- 🎬 **Animations & Transitions** — Hero image transitions, animated
  progress indicators, animated tab pills, and custom page transitions.
- 🧩 **Project Detail Screens** — full case-study pages per project.
- 🔗 **Social Media Integration & Resume Download** — mocked
  `url_launcher`-style actions (see `_launch()` in `contact_screen.dart` and
  the GitHub/Live Demo buttons in `project_detail_screen.dart`) ready to be
  wired to real URLs.

---

## 🛠️ Tech Stack

| Layer            | Technology                                   |
|-------------------|-----------------------------------------------|
| Framework         | Flutter 3.x / Dart 3.x                        |
| Fonts             | `google_fonts` (Poppins + Inter)              |
| Progress UI       | `percent_indicator`                           |
| Link launching    | `url_launcher` (wired conceptually)           |
| List animation    | `flutter_staggered_animations`                |
| State management  | Native `StatefulWidget` + `ChangeNotifier`    |

### Dart Concepts Demonstrated
`Variables`, `Functions`, `Lists`, `enum`s, `Classes & Objects`
(`SkillModel`, `ProjectModel`), static repository classes for clean data
handling (`SkillRepository`, `ProjectRepository`).

### Flutter Concepts Demonstrated
`StatelessWidget` & `StatefulWidget`, `Navigator` push/pop routing,
`Hero` animations, `CustomScrollView` / `Sliver*`, `GridView`, `ListView`,
`Wrap`, custom `BackdropFilter` glassmorphism, `AnimatedContainer`,
`AnimatedSwitcher`, `TweenAnimationBuilder`.

---

## 📁 Project Structure

```
lib/
├── main.dart                     # App entry point + ThemeController wiring
├── models/
│   ├── skill_model.dart          # SkillModel, SkillCategory, SkillRepository
│   └── project_model.dart        # ProjectModel, ProjectRepository
├── screens/
│   ├── main_navigation.dart      # Bottom nav + Drawer shell
│   ├── home_screen.dart
│   ├── about_screen.dart
│   ├── skills_screen.dart
│   ├── projects_screen.dart
│   ├── project_detail_screen.dart
│   └── contact_screen.dart
├── theme/
│   └── app_theme.dart            # Colors, typography, light/dark ThemeData
└── widgets/
    ├── glass_card.dart           # Reusable glassmorphism container
    ├── gradient_button.dart      # Reusable branded CTA button
    ├── section_header.dart       # Reusable section title
    ├── skill_progress_tile.dart  # Linear + circular skill indicators
    ├── project_card.dart         # Reusable project list card
    ├── social_icon_button.dart   # Reusable circular social icon
    └── custom_bottom_nav.dart    # Custom pill bottom navigation bar

assets/
├── images/                       # Drop profile photo & project screenshots
└── resume/                       # Drop resume.pdf here
```

---

## 🚀 Installation Steps

1. **Install Flutter** (3.19+ recommended) — see
   [flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install)
   and confirm your setup with:
   ```bash
   flutter doctor
   ```

2. **Clone the repository**
   ```bash
   git clone https://github.com/alexchen-dev/portfolio-app.git
   cd portfolio-app
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **(Optional) Add real assets**
   Drop a profile photo and project screenshots into `assets/images/`, and
   your resume PDF into `assets/resume/`, then update the relevant
   `imageUrl` fields in `lib/models/project_model.dart`.

5. **Run the app**
   ```bash
   flutter run
   ```

6. **Build a release**
   ```bash
   flutter build apk        # Android
   flutter build ios        # iOS (requires Xcode & macOS)
   flutter build web        # Web
   ```

---

## 📸 Screenshots

_Add screenshots of Home, Skills, Projects, and Contact screens here once
the app is running on a device or simulator._

---

## 📄 License

This project was built as an educational Week 02 Minor Project submission
and is free to use as a personal portfolio template.
