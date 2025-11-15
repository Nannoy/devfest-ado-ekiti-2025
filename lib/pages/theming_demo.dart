import 'package:flutter/material.dart';

/// Demonstrates theming and dark mode support
///
/// This page showcases:
/// - Light and dark themes
/// - Theme switching
/// - Using Theme.of() to access colors
/// - Color scheme customization
/// - Material 3 color system
class ThemingDemoPage extends StatefulWidget {
  const ThemingDemoPage({super.key});

  @override
  State<ThemingDemoPage> createState() => _ThemingDemoPageState();
}

class _ThemingDemoPageState extends State<ThemingDemoPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theming'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDarkModeInfo(context),
            const SizedBox(height: 24),
            _buildColorSchemeDemo(context),
            const SizedBox(height: 24),
            _buildThemeColors(context),
            const SizedBox(height: 24),
            _buildBestPractices(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDarkModeInfo(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dark Mode Support',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Your app supports both light and dark themes',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(
                  isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  isDarkMode ? 'Dark Mode Active' : 'Light Mode Active',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Try changing your system settings to toggle between light and dark themes.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColorSchemeDemo(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Color Scheme Colors',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Material 3 color system provides semantic colors',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _buildColorTile(
              context: context,
              label: 'Primary',
              color: colorScheme.primary,
              onColor: colorScheme.onPrimary,
            ),
            _buildColorTile(
              context: context,
              label: 'Secondary',
              color: colorScheme.secondary,
              onColor: colorScheme.onSecondary,
            ),
            _buildColorTile(
              context: context,
              label: 'Tertiary',
              color: colorScheme.tertiary,
              onColor: colorScheme.onTertiary,
            ),
            _buildColorTile(
              context: context,
              label: 'Error',
              color: colorScheme.error,
              onColor: colorScheme.onError,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildColorTile({
    required BuildContext context,
    required String label,
    required Color color,
    required Color onColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: onColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildThemeColors(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Extended Color Palette',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Container and variant colors for complex layouts',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 16),
        Column(
          children: [
            _buildColorRow(
              context: context,
              label: 'Primary Container',
              color: colorScheme.primaryContainer,
            ),
            const SizedBox(height: 12),
            _buildColorRow(
              context: context,
              label: 'Secondary Container',
              color: colorScheme.secondaryContainer,
            ),
            const SizedBox(height: 12),
            _buildColorRow(
              context: context,
              label: 'Tertiary Container',
              color: colorScheme.tertiaryContainer,
            ),
            const SizedBox(height: 12),
            _buildColorRow(
              context: context,
              label: 'Error Container',
              color: colorScheme.errorContainer,
            ),
            const SizedBox(height: 12),
            _buildColorRow(
              context: context,
              label: 'Surface',
              color: colorScheme.surface,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildColorRow({
    required BuildContext context,
    required String label,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                '#${color.toARGB32().toRadixString(16).toUpperCase().padLeft(8, '0')}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                      fontFamily: 'monospace',
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBestPractices(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Theming Best Practices',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Guidelines for professional theme implementation',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 16),
        _buildBestPracticeTile(
          context: context,
          icon: Icons.check_circle,
          title: 'Use Theme.of()',
          description: 'Access colors from the current theme using Theme.of(context)',
        ),
        const SizedBox(height: 12),
        _buildBestPracticeTile(
          context: context,
          icon: Icons.check_circle,
          title: 'Semantic Colors',
          description: 'Use semantic colors from ColorScheme (primary, secondary, error)',
        ),
        const SizedBox(height: 12),
        _buildBestPracticeTile(
          context: context,
          icon: Icons.check_circle,
          title: 'Dark Mode Support',
          description: 'Provide both light and dark theme data in MaterialApp',
        ),
        const SizedBox(height: 12),
        _buildBestPracticeTile(
          context: context,
          icon: Icons.check_circle,
          title: 'Material 3',
          description: 'Use Material 3 design system (useMaterial3: true)',
        ),
        const SizedBox(height: 12),
        _buildBestPracticeTile(
          context: context,
          icon: Icons.check_circle,
          title: 'ColorScheme.fromSeed()',
          description:
              'Generate harmonious color schemes from a single seed color',
        ),
      ],
    );
  }

  Widget _buildBestPracticeTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
