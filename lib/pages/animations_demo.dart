import 'dart:io';

import 'package:flutter/material.dart';

/// Demonstrates animations and transitions
///
/// This page showcases:
/// - AnimationController and Tween
/// - Animated widgets (AnimatedContainer, AnimatedOpacity)
/// - Implicit animations
/// - Page transitions
/// - Hero animations
class AnimationsDemoPage extends StatefulWidget {
  const AnimationsDemoPage({super.key});

  @override
  State<AnimationsDemoPage> createState() => _AnimationsDemoPageState();
}

class _AnimationsDemoPageState extends State<AnimationsDemoPage>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _rotateController;
  late AnimationController _colorController;
  late AnimationController _slideController;

  bool _isExpanded = false;
  bool _isVisible = true;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _rotateController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
    _colorController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _rotateController.dispose();
    _colorController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animations & Transitions'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 300,
              width: double.infinity,
              child: Center(
                  child: Platform.isIOS ? Text('IOS') : Text('Android')),
              ),
            _buildScaleAnimationDemo(context),
            const SizedBox(height: 24),
            _buildRotateAnimationDemo(context),
            const SizedBox(height: 24),
            _buildColorAnimationDemo(context),
            const SizedBox(height: 24),
            _buildContainerAnimationDemo(context),
            const SizedBox(height: 24),
            _buildOpacityAnimationDemo(context),
            const SizedBox(height: 24),
            _buildSlideAnimationDemo(context),
          ],
        ),
      ),
    );
  }

  Widget _buildScaleAnimationDemo(BuildContext context) {
    return _buildDemoCard(
      context: context,
      title: 'Scale Animation',
      description: 'Animate widget size with ScaleTransition',
      child: Column(
        children: [
          Center(
            child: ScaleTransition(
              scale: Tween<double>(begin: 1.0, end: 1.5).animate(
                CurvedAnimation(parent: _scaleController, curve: Curves.elasticInOut),
              ),
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.favorite,
                  color: Theme.of(context).colorScheme.onPrimary,
                  size: 40,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              if (_scaleController.isCompleted) {
                _scaleController.reverse();
              } else {
                _scaleController.forward();
              }
            },
            child: Text(
              _scaleController.isCompleted ? 'Shrink' : 'Expand',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRotateAnimationDemo(BuildContext context) {
    return _buildDemoCard(
      context: context,
      title: 'Rotate Animation',
      description: 'Continuous rotation with RotationTransition',
      child: Center(
        child: RotationTransition(
          turns: _rotateController,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.settings,
              color: Theme.of(context).colorScheme.onSecondary,
              size: 40,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildColorAnimationDemo(BuildContext context) {
    return _buildDemoCard(
      context: context,
      title: 'Color Animation',
      description: 'Smoothly animate between colors',
      child: Center(
        child: AnimatedBuilder(
          animation: _colorController,
          builder: (context, child) {
            final color = Color.lerp(
              Theme.of(context).colorScheme.tertiary,
              Theme.of(context).colorScheme.primary,
              _colorController.value,
            )!;
            return Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.lightbulb,
                color: Theme.of(context).colorScheme.onPrimary,
                size: 40,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContainerAnimationDemo(BuildContext context) {
    return _buildDemoCard(
      context: context,
      title: 'AnimatedContainer',
      description: 'Animate container properties implicitly',
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: _isExpanded ? 200 : 100,
            height: _isExpanded ? 200 : 100,
            decoration: BoxDecoration(
              color: _isExpanded
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(_isExpanded ? 20 : 8),
            ),
            child: Center(
              child: Icon(
                Icons.star,
                color: Theme.of(context).colorScheme.onPrimary,
                size: _isExpanded ? 60 : 40,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => setState(() => _isExpanded = !_isExpanded),
            child: Text(_isExpanded ? 'Shrink' : 'Expand'),
          ),
        ],
      ),
    );
  }

  Widget _buildOpacityAnimationDemo(BuildContext context) {
    return _buildDemoCard(
      context: context,
      title: 'AnimatedOpacity',
      description: 'Fade widgets in and out smoothly',
      child: Column(
        children: [
          AnimatedOpacity(
            opacity: _isVisible ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.tertiary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.visibility,
                color: Theme.of(context).colorScheme.onTertiary,
                size: 40,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => setState(() => _isVisible = !_isVisible),
            child: Text(_isVisible ? 'Hide' : 'Show'),
          ),
        ],
      ),
    );
  }

  Widget _buildSlideAnimationDemo(BuildContext context) {
    return _buildDemoCard(
      context: context,
      title: 'Slide Animation',
      description: 'Slide widget from edge with SlideTransition',
      child: Column(
        children: [
          SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(-1, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(parent: _slideController, curve: Curves.easeInOut),
            ),
            child: Container(
              width: 150,
              height: 60,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  'Slide In',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              if (_slideController.isCompleted) {
                _slideController.reverse();
              } else {
                _slideController.forward();
              }
            },
            child: Text(
              _slideController.isCompleted ? 'Slide Out' : 'Slide In',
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
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}
