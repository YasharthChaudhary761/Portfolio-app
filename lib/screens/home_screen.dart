import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/social_icon_button.dart';

/// Stateless widget — the Home screen simply reports navigation
/// intents back to the main navigation widget.
class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const HomeScreen({
    super.key,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'My Portfolio',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Builder(
                builder: (context) => IconButton(
                  onPressed: () => Scaffold.of(context).openDrawer(),
                  icon: const Icon(Icons.menu_rounded),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Profile Image
          Center(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: AppColors.brandGradient,
                ),
              ),
              child: const CircleAvatar(
                radius: 58,
                backgroundColor: Color(0xFF161C2E),

                // Replace with your own image.
                backgroundImage: AssetImage(
                  'assets/images/profile.jpg',
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// Name
          Center(
            child: Text(
              'Yasharth Chaudhary',
              style: Theme.of(context).textTheme.displaySmall,
            ),
          ),

          const SizedBox(height: 6),

          /// Role
          Center(
            child: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: AppColors.brandGradient,
              ).createShader(bounds),
              child: Text(
                'Flutter Developer | Java & Spring Boot',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          /// Introduction
          GlassCard(
            child: Text(
              'I am a Computer Science Engineering student at IILM University, '
              'Greater Noida, with a strong passion for Flutter, Java, and '
              'Spring Boot development. I enjoy building responsive mobile '
              'applications, developing backend services, and continuously '
              'improving my problem-solving skills through Data Structures '
              'and Algorithms. I am eager to contribute to innovative software '
              'projects while expanding my technical expertise.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),

          const SizedBox(height: 22),

          /// Buttons
          Row(
            children: [
              Expanded(
                child: GradientButton(
                  label: 'View Projects',
                  icon: Icons.grid_view_rounded,
                  onPressed: () => onNavigate(3),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GradientButton(
                  label: 'Contact Me',
                  icon: Icons.mail_outline_rounded,
                  outlined: true,
                  onPressed: () => onNavigate(4),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          /// Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              _StatBlock(
                value: '4',
                label: 'Projects',
              ),
              _StatBlock(
                value: '200+',
                label: 'DSA Problems',
              ),
              _StatBlock(
                value: '2027',
                label: 'Graduation',
              ),
            ],
          ),

          const SizedBox(height: 28),

          /// Social Links
          Text(
            'Find me on',
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              SocialIconButton(
                icon: Icons.code_rounded,
                tooltip: 'GitHub',
                onTap: () {
                  // TODO: Open GitHub profile
                },
              ),
              const SizedBox(width: 12),
              SocialIconButton(
                icon: Icons.business_center_rounded,
                tooltip: 'LinkedIn',
                onTap: () {
                  // TODO: Open LinkedIn profile
                },
              ),
              const SizedBox(width: 12),
              SocialIconButton(
                icon: Icons.alternate_email_rounded,
                tooltip: 'Email',
                onTap: () {
                  // TODO: Send Email
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String value;
  final String label;

  const _StatBlock({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(
                color: AppColors.secondary,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
