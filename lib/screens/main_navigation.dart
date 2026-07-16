import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_bottom_nav.dart';
import 'home_screen.dart';
import 'about_screen.dart';
import 'skills_screen.dart';
import 'projects_screen.dart';
import 'contact_screen.dart';

/// Root Stateful widget that owns bottom-nav state and hosts every
/// primary screen behind an IndexedStack + fade transition, plus a
/// Drawer for secondary/quick navigation.
class MainNavigation extends StatefulWidget {
  final ThemeController themeController;

  const MainNavigation({super.key, required this.themeController});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  static const _navItems = [
    NavItem(icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'Home'),
    NavItem(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'About'),
    NavItem(icon: Icons.bar_chart_outlined, activeIcon: Icons.bar_chart_rounded, label: 'Skills'),
    NavItem(icon: Icons.grid_view_outlined, activeIcon: Icons.grid_view_rounded, label: 'Projects'),
    NavItem(icon: Icons.mail_outline_rounded, activeIcon: Icons.mail_rounded, label: 'Contact'),
  ];

  void _goTo(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onNavigate: _goTo),
      const AboutScreen(),
      const SkillsScreen(),
      const ProjectsScreen(),
      const ContactScreen(),
    ];

    return Scaffold(
      extendBody: true,
      drawer: _PortfolioDrawer(
        currentIndex: _currentIndex,
        onSelect: (i) {
          Navigator.pop(context);
          _goTo(i);
        },
        themeController: widget.themeController,
      ),
      body: SafeArea(
        bottom: false,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, 0.02), end: Offset.zero)
                  .animate(animation),
              child: child,
            ),
          ),
          child: KeyedSubtree(
            key: ValueKey(_currentIndex),
            child: screens[_currentIndex],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: _goTo,
        items: _navItems,
      ),
    );
  }
}

class _PortfolioDrawer extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;
  final ThemeController themeController;

  const _PortfolioDrawer({
    required this.currentIndex,
    required this.onSelect,
    required this.themeController,
  });

  @override
  Widget build(BuildContext context) {
    final labels = ['Home', 'About Me', 'Skills', 'Projects', 'Contact'];
    final icons = [
      Icons.home_rounded,
      Icons.person_rounded,
      Icons.bar_chart_rounded,
      Icons.grid_view_rounded,
      Icons.mail_rounded,
    ];

    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: AppColors.brandGradient),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text('YC',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  ),
                  const SizedBox(width: 12),
                  Text('Yasharth Chaudhary', style: Theme.of(context).textTheme.titleLarge),
                ],
              ),
            ),
            const SizedBox(height: 30),
            for (int i = 0; i < labels.length; i++)
              ListTile(
                leading: Icon(icons[i],
                    color: i == currentIndex
                        ? AppColors.secondary
                        : Theme.of(context).textTheme.bodyMedium?.color),
                title: Text(
                  labels[i],
                  style: TextStyle(
                    fontWeight: i == currentIndex ? FontWeight.w700 : FontWeight.w400,
                    color: i == currentIndex ? AppColors.secondary : null,
                  ),
                ),
                onTap: () => onSelect(i),
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: AnimatedBuilder(
                animation: themeController,
                builder: (context, _) => SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Dark Mode'),
                  value: themeController.isDark,
                  activeThumbColor: AppColors.secondary,
                  onChanged: (_) => themeController.toggle(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
