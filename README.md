# 🧮 Flutter Calculator

A clean, dark-themed calculator app built with **Flutter**, featuring animated buttons and full expression evaluation.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)

## Features

- Standard operations: `+`, `−`, `×`, `÷`, percentage and sign toggle (`+/-`)
- `C` to clear and `DEL` to delete the last character
- Evaluates the whole expression with correct operator precedence using the [`math_expressions`](https://pub.dev/packages/math_expressions) parser
- Shows `Error` instead of crashing on invalid input
- Custom `AnimatedButton` widget with a press-scale animation, and a fading result display

## What I practised

- Managing UI state with `StatefulWidget` and `setState`
- Building reusable widgets and explicit animations with `AnimationController` and `AnimatedBuilder`
- Laying out a responsive button grid with `GridView`
- Using a third-party package from pub.dev

## Run it

Requires the [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart 3).

```bash
git clone https://github.com/ArrowBytes/flutter_calculator.git
cd flutter_calculator
flutter pub get
flutter run
```

Runs on Android, iOS, web and desktop.
