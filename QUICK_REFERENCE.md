# Native Flutter - Quick Reference Card

## Scroll Physics
```dart
BouncingScrollPhysics()    // iOS - bouncy
ClampingScrollPhysics()    // Android - stops at edge
```

## Material vs Cupertino Buttons
```dart
// Material (Android)
ElevatedButton()  OutlinedButton()  TextButton()

// Cupertino (iOS)
CupertinoButton()  CupertinoButton.filled()
```

## Navigation
```dart
// Material
BottomNavigationBar()  TabBar()

// Cupertino
CupertinoTabBar()  CupertinoSlidingSegmentedControl()
```

## Dialogs
```dart
showDialog() => AlertDialog()           // Material
showCupertinoDialog() => CupertinoAlertDialog()  // iOS
showModalBottomSheet()                  // Material bottom menu
showCupertinoModalPopup() => CupertinoActionSheet()  // iOS
```

## Theming
```dart
Theme.of(context).colorScheme.primary   // Get color
Theme.of(context).brightness            // Check light/dark
ColorScheme.fromSeed(seedColor: Colors.blue)  // Generate palette
```

## Responsive
```dart
MediaQuery.of(context).size.width       // Screen width
MediaQuery.of(context).orientation      // Portrait/Landscape
OrientationBuilder()                    // Rebuild on rotation
Expanded(flex: 2)  Flexible()           // Size distribution
```

## Animation Types
```dart
ScaleTransition()       // Size
RotationTransition()    // Rotation
SlideTransition()       // Position
AnimatedContainer()     // Implicit (easy)
AnimatedOpacity()       // Fade in/out
AnimatedBuilder()       // Custom with value
```

## One-Liners for Impact

1. **"Flutter respects platform conventions, not ignores them"**
2. **"Use Theme.of() - never hardcode colors"**
3. **"Scroll physics are a micro-interaction, not a detail"**
4. **"Responsive design = happy users everywhere"**
5. **"Dark mode isn't luxury, it's expected"**
6. **"Animations should surprise and delight, not distract"**
7. **"Test on real devices, emulators lie"**

## Debug Checklist Before Showing

- [ ] Run `flutter analyze` - no warnings
- [ ] Test on iOS device/simulator
- [ ] Test on Android device/emulator
- [ ] Test dark mode (Settings > Display)
- [ ] Test landscape orientation
- [ ] Test on tablet (if available)
- [ ] Verify all buttons are tappable
- [ ] Check animation smoothness (60fps)

## Time Allocation

- Intro & Philosophy: 2 min
- Scrolling: 3-4 min
- Buttons: 3-4 min
- Navigation: 3-4 min
- Adaptive: 3-4 min
- Dialogs: 2-3 min
- Theming: 2-3 min
- Animations: 2-3 min
- Q&A: 5-10 min

## Talking Points (One Per Section)

**Scrolling:** "Users feel the difference immediately"
**Buttons:** "Buttons are the most-tapped elements"
**Navigation:** "Navigation is cultural, not technical"
**Adaptive:** "One app, infinite screen sizes"
**Dialogs:** "Where users make important decisions"
**Theming:** "Dark mode is table-stakes now"
**Animations:** "Micro-interactions create big impressions"

## File Structure for Reference

```
lib/
├── main.dart               # Root app
└── pages/
    ├── home_page.dart      # Navigation hub
    ├── scrolling_demo.dart # Bouncing/Clamping/Elastic
    ├── buttons_demo.dart   # Material/Cupertino buttons
    ├── navigation_demo.dart # TabBar/SegmentedControl
    ├── adaptive_demo.dart  # Responsive/MediaQuery
    ├── dialogs_demo.dart   # Alert/ActionSheet/Modal
    ├── theming_demo.dart   # Dark mode/Colors
    └── animations_demo.dart # Scale/Rotate/Fade/Slide
```

## Keyboard Shortcuts (Development)

```
flutter run       - Run app
r                - Hot reload
R                - Hot restart
h                - Show help
q                - Quit
a                - Run on Android
i                - Run on iOS
```

## Common Commands

```bash
flutter pub get           # Install dependencies
flutter analyze          # Check code quality
flutter test            # Run tests
flutter build apk       # Build Android
flutter build ios       # Build iOS
flutter doctor          # Check setup
```

## Attendee Takeaway

"Platform-native feeling isn't about pixel-perfect copying. It's about respecting user expectations that were formed on their OS for years. Flutter makes this the easy path, not the hard one."

---

**Print this card and keep it nearby during your presentation!**
