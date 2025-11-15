import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Demonstrates navigation patterns for Material and iOS
///
/// This page showcases:
/// - Material TabBar (bottom navigation)
/// - CupertinoTabBar (iOS-style tab bar)
/// - Segmented controls (iOS-style selection)
/// - Navigation rail (large screens)
class NavigationDemoPage extends StatefulWidget {
  const NavigationDemoPage({super.key});

  @override
  State<NavigationDemoPage> createState() => _NavigationDemoPageState();
}

class _NavigationDemoPageState extends State<NavigationDemoPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedSegment = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Patterns'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildDemoCard(
            context: context,
            title: 'Material TabBar (Bottom Navigation)',
            description:
                'Traditional Material Design tab navigation at the bottom',
            child: Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                    ),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    tabs: const [
                      Tab(icon: Icon(Icons.home), text: 'Home'),
                      Tab(icon: Icon(Icons.search), text: 'Search'),
                      Tab(icon: Icon(Icons.favorite), text: 'Likes'),
                      Tab(icon: Icon(Icons.person), text: 'Profile'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Swipe or tap to navigate between tabs',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Code: TabBar() with bottom: TabBar() in AppBar',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontFamily: 'monospace',
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildDemoCard(
            context: context,
            title: 'iOS Segmented Control',
            description: 'Native iOS-style segmented control for switching views',
            child: Column(
              children: [
                const SizedBox(height: 12),
                CupertinoSlidingSegmentedControl<int>(
                  groupValue: _selectedSegment,
                  onValueChanged: (value) {
                    setState(() => _selectedSegment = value ?? 0);
                  },
                  children: const {
                    0: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text('Grid'),
                    ),
                    1: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text('List'),
                    ),
                    2: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text('Map'),
                    ),
                  },
                ),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    'Selected: ${['Grid', 'List', 'Map'][_selectedSegment]}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Code: CupertinoSlidingSegmentedControl<T>()',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontFamily: 'monospace',
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildDemoCard(
            context: context,
            title: 'Material BottomNavigationBar',
            description: 'Traditional Android-style bottom navigation',
            child: Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                    ),
                  ),
                  child: BottomNavigationBar(
                    type: BottomNavigationBarType.fixed,
                    items: const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.shopping_bag),
                        label: 'Shop',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.favorite),
                        label: 'Saved',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.account_circle),
                        label: 'Account',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Code: BottomNavigationBar() with items array',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontFamily: 'monospace',
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildDemoCard(
            context: context,
            title: 'Navigation Tips',
            description: 'Best practices for cross-platform navigation',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                _buildTip(
                  context: context,
                  icon: Icons.check_circle,
                  title: 'Material Apps',
                  description: 'Use BottomNavigationBar or TabBar for primary navigation',
                ),
                const SizedBox(height: 12),
                _buildTip(
                  context: context,
                  icon: Icons.check_circle,
                  title: 'iOS Apps',
                  description:
                      'Use CupertinoTabBar or CupertinoSlidingSegmentedControl',
                ),
                const SizedBox(height: 12),
                _buildTip(
                  context: context,
                  icon: Icons.check_circle,
                  title: 'Adaptive',
                  description: 'Use DefaultTabController for responsive navigation',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDemoCard({
    required BuildContext context,
    required String title,
    required String description,
    required Widget child,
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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildTip({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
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
    );
  }
}
