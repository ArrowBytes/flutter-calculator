# Flutter Calculator

**A dark-themed calculator with animated buttons and full expression evaluation.**

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart_3-0175C2?style=flat-square&logo=dart&logoColor=white)
![Material 3](https://img.shields.io/badge/Material_3-757575?style=flat-square&logo=materialdesign&logoColor=white)

---

## Overview

A calculator built to practise state management, custom widgets and explicit animations in Flutter. Whole expressions are parsed and evaluated with correct operator precedence.

## Features

- **Operations:** `+`, `−`, `×`, `÷`, percentage and sign toggle (`+/-`).
- **Editing:** `C` clears, `DEL` removes the last character.
- **Evaluation:** expressions parsed with [`math_expressions`](https://pub.dev/packages/math_expressions); invalid input shows `Error` instead of crashing.
- **Animation:** custom `AnimatedButton` with press-scale feedback, and a fading, scaling result display.

## Tech stack

| Layer | Technology |
|---|---|
| UI | Flutter, Material 3 |
| State | `StatefulWidget`, `setState` |
| Animation | `AnimationController`, `ScaleTransition`, `AnimatedOpacity` |
| Parsing | `math_expressions` |

## Getting started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.8+

### Installation

```bash
git clone https://github.com/ArrowBytes/flutter-calculator.git
cd flutter-calculator
flutter pub get
flutter run
```

Runs on Android, iOS, web and desktop.

## Project structure

```
lib/main.dart          the whole app
test/widget_test.dart  widget test scaffold
```

---

<sub>Built by <a href="https://github.com/ArrowBytes">Pramath Ram</a> · <a href="https://linkedin.com/in/pramathram">LinkedIn</a> · <a href="mailto:rampramath@gmail.com">Email</a></sub>
