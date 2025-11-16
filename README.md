# SplitEdit - Animated Time Picker

A beautiful, animated time picker widget for Flutter that smoothly morphs from a compact display view to an expanded edit mode. Built with physics-based spring animations using the [motor](https://pub.dev/packages/motor) package and enhanced with [flutter_animate](https://pub.dev/packages/flutter_animate).

![Flutter](https://img.shields.io/badge/Flutter-3.9.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.9.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/license-MIT-blue)

## ✨ Features

- 🎨 **Smooth Morphing Animation** - Seamless transition between collapsed and expanded states
- 🎯 **Physics-Based Springs** - Natural, responsive animations using motor's `CupertinoMotion`
- 📱 **iOS Design Language** - Follows Cupertino design principles
- ⌨️ **Editable Fields** - Text input fields for hours and minutes when expanded
- 🎭 **Icon Transitions** - Smooth fade and scale animations for edit/confirm icons
- 📐 **Responsive Layout** - Adapts container widths and spacing dynamically
- 🎪 **Haptic Feedback** - Tactile response on interaction

## 📦 Installation

Add the required dependencies to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  flutter_animate: ^4.5.2
  motor: ^1.0.1
```

Then run:

```bash
flutter pub get
```

## 🚀 Quick Start

```dart
import 'package:splittoedit/split_edit_picker.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: SplitEditPicker(),
        ),
      ),
    );
  }
}
```

## 🎬 Animation Details

### Animation System

The widget uses a combination of:
- **Motor Package** - Physics-based spring animations (`CupertinoMotion.bouncy()`)
- **Flutter Animate** - Declarative animation effects for icons and transitions
- **AnimatedContainer** - Smooth property transitions

### Animation Phases

1. **Collapsed State**
   - Single container with hours, minutes, and edit icon
   - Compact layout with rounded corners on left/right edges

2. **Expansion Trigger**
   - Tap on edit icon triggers expansion
   - Haptic feedback provides tactile response

3. **Expanded State**
   - Container morphs into three separate sections
   - Hours and minutes become editable text fields
   - Edit icon transforms to confirm checkmark
   - Smooth spring animations for all transitions

4. **Collapse**
   - Tap checkmark to confirm and collapse
   - Reverse animation with same smooth springs

### Spring Configurations

- **Container Expansion**: `CupertinoMotion.bouncy()` - Playful, responsive bounce
- **Smooth Transitions**: `CupertinoMotion.smooth()` - Subtle, elegant motion
- **Icon Animations**: Flutter Animate with custom curves

## 🎨 Customization

### Dimensions

```dart
double defaultHeight = 60.0;  // Container height
const double kContainerRadius = 24.0;  // Border radius
```

### Container Widths

```dart
final double hourExpanded = 120.0;
final double hourCollapsed = 64.0;
final double minuteExpanded = 220.0;
final double minuteCollapsed = 103.0;
final double iconExpanded = 80.0;
final double iconCollapsed = 40.0;
```

### Animation Duration

```dart
const int kAnimDuration = 250;  // milliseconds
```

## 📱 Usage Example

```dart
import 'package:flutter/material.dart';
import 'package:splittoedit/split_edit_picker.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Time Picker Demo'),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: SplitEditPicker(),
        ),
      ),
    );
  }
}
```

## 🏗️ Architecture

### Widget Structure

```
SplitEditPicker
├── _buildHourContainer()
│   ├── SingleMotionBuilder (width animation)
│   └── TextFormField (editable when expanded)
├── _buildMinuteContainer()
│   ├── SingleMotionBuilder (width animation)
│   └── TextFormField (editable when expanded)
└── _buildIconContainer()
    ├── SingleMotionBuilder (width animation)
    └── AnimatedSwitcher (icon transition)
```

### Key Components

- **SingleMotionBuilder** - Wraps container width animations with spring physics
- **AnimatedContainer** - Handles border radius and margin transitions
- **AnimatedSwitcher** - Manages icon transitions (edit ↔ checkmark)
- **TextFormField** - Editable input fields with validation

## 🎯 Features Breakdown

### Editable Fields
- Numeric input only (digits)
- Maximum 2 characters
- Center-aligned text
- Auto-focus on expansion

### Visual Design
- Cupertino system colors
- Rounded corners (24px radius)
- Smooth border radius transitions
- Dynamic spacing and margins

### Animations
- Spring-based physics for natural motion
- Staggered animations for visual hierarchy
- Smooth icon transitions
- Responsive to user interaction

## 📚 Dependencies

- **[motor](https://pub.dev/packages/motor)** - Unified motion system with physics-based springs
- **[flutter_animate](https://pub.dev/packages/flutter_animate)** - Declarative animation effects
- **cupertino_icons** - iOS-style icons

## 🔧 Development

### Running the Project

```bash
# Install dependencies
flutter pub get

# Run on iOS
flutter run -d ios

# Run on Android
flutter run -d android

# Run on macOS
flutter run -d macos
```

### Project Structure

```
lib/
├── main.dart                 # App entry point
├── home_screen.dart          # Demo screen
└── split_edit_picker.dart    # Main widget implementation
```

## 🎨 Design Principles

- **iOS-First Design** - Follows Apple's Human Interface Guidelines
- **Smooth Animations** - Physics-based springs for natural motion
- **Minimal UI** - Clean, focused interface
- **Accessibility** - Haptic feedback and clear visual states

## 📝 License

This project is open source and available under the MIT License.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

## 🙏 Acknowledgments

- [motor](https://pub.dev/packages/motor) - For the excellent physics-based animation system
- [flutter_animate](https://pub.dev/packages/flutter_animate) - For declarative animation effects
- Flutter team - For the amazing framework

---

Made with ❤️ using Flutter
