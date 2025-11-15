import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Demonstrates Material and Cupertino button styles
///
/// This page showcases:
/// - Material buttons (ElevatedButton, OutlinedButton, TextButton)
/// - Cupertino buttons (CupertinoButton)
/// - Adaptive buttons that switch based on platform
class ButtonsDemoPage extends StatefulWidget {
  const ButtonsDemoPage({super.key});

  @override
  State<ButtonsDemoPage> createState() => _ButtonsDemoPageState();
}

class _ButtonsDemoPageState extends State<ButtonsDemoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons & Forms'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              context: context,
              title: 'Material Buttons',
              description:
                  'Android-style buttons with Material Design 3 guidelines',
              children: [
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => _showSnackbar(context, 'Elevated Button pressed'),
                  child: const Text('Elevated Button'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => _showSnackbar(context, 'Outlined Button pressed'),
                  child: const Text('Outlined Button'),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => _showSnackbar(context, 'Text Button pressed'),
                  child: const Text('Text Button'),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => _showSnackbar(context, 'Icon Button pressed'),
                  icon: const Icon(Icons.download),
                  label: const Text('Download'),
                ),
                const SizedBox(height: 16),
                Text(
                  'Code: ElevatedButton(), OutlinedButton(), TextButton()',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                        fontFamily: 'monospace',
                      ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              context: context,
              title: 'Cupertino Buttons (iOS)',
              description: 'iOS-style buttons with Cupertino design',
              children: [
                const SizedBox(height: 12),
                CupertinoButton(
                  onPressed: () => _showSnackbar(context, 'Cupertino Button pressed'),
                  child: const Text('Cupertino Button'),
                ),
                const SizedBox(height: 12),
                CupertinoButton(
                  onPressed: () => _showSnackbar(context, 'Filled Button pressed'),
                  color: CupertinoColors.activeBlue,
                  child: const Text('Filled Button'),
                ),
                const SizedBox(height: 12),
                CupertinoButton.filled(
                  onPressed: () => _showSnackbar(context, 'Filled variant pressed'),
                  child: const Text('CupertinoButton.filled'),
                ),
                const SizedBox(height: 16),
                Text(
                  'Code: CupertinoButton(), CupertinoButton.filled()',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                        fontFamily: 'monospace',
                      ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              context: context,
              title: 'Form Fields',
              description: 'Input fields for both Material and iOS',
              children: [
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Material TextField',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 16),
                CupertinoTextField(
                  placeholder: 'Cupertino TextField',
                  prefix: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Icon(CupertinoIcons.person),
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: CupertinoColors.lightBackgroundGray,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                ),
                const SizedBox(height: 16),
                Text(
                  'Code: TextField() for Material, CupertinoTextField() for iOS',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                        fontFamily: 'monospace',
                      ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              context: context,
              title: 'Button Variations',
              description: 'Full-width and other button styles',
              children: [
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () =>
                        _showSnackbar(context, 'Full-width button pressed'),
                    child: const Text('Full-Width Button'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () =>
                        _showSnackbar(context, 'Icon button pressed'),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Next Step'),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _showSnackbar(context, 'Cancel'),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _showSnackbar(context, 'Confirm'),
                        child: const Text('Confirm'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required BuildContext context,
    required String title,
    required String description,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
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
        ...children,
      ],
    );
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
