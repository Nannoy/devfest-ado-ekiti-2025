import 'package:flutter/material.dart';
import 'scrolling_demo.dart';
import 'buttons_demo.dart';
import 'navigation_demo.dart';
import 'adaptive_demo.dart';
import 'dialogs_demo.dart';
import 'theming_demo.dart';
import 'animations_demo.dart';

/// Home page showcasing all native Flutter patterns
///
/// This page provides navigation to different demo sections that showcase
/// professional techniques for making Flutter apps feel native.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Native Flutter Showcase'),
        elevation: 0,
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildDemoCard(
            context: context,
            title: 'Scrolling Behaviors',
            subtitle: 'Bouncing, Clamping, and Elastic scrolls',
            icon: Icons.pan_tool,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ScrollingDemoPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildDemoCard(
            context: context,
            title: 'Buttons & Forms',
            subtitle: 'Material vs Cupertino buttons',
            icon: Icons.touch_app,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ButtonsDemoPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildDemoCard(
            context: context,
            title: 'Navigation Patterns',
            subtitle: 'Material tabs vs iOS segmented controls',
            icon: Icons.navigation,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NavigationDemoPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildDemoCard(
            context: context,
            title: 'Adaptive Layouts',
            subtitle: 'Responsive design for different screens',
            icon: Icons.dashboard,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdaptiveDemoPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildDemoCard(
            context: context,
            title: 'Dialogs & Modals',
            subtitle: 'Platform-specific dialogs and bottom sheets',
            icon: Icons.info,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DialogsDemoPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildDemoCard(
            context: context,
            title: 'Theming',
            subtitle: 'Dark mode and platform-specific theming',
            icon: Icons.palette,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ThemingDemoPage()),
            ),
          ),
          const SizedBox(height: 12),
          _buildDemoCard(
            context: context,
            title: 'Animations',
            subtitle: 'Page transitions and animations',
            icon: Icons.animation,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AnimationsDemoPage()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDemoCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
