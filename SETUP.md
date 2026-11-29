# ⚙️ Setup

You only need to do this once.

## 1. Install Flutter

Follow the official guide for your system: https://docs.flutter.dev/get-started/install

Check it worked:

```bash
flutter --version
flutter doctor
```

## 2. VS Code

- Install [VS Code](https://code.visualstudio.com/).
- Install the **Flutter** extension (it brings the Dart extension with it).

## 3. Create a project to type along in

```bash
flutter create my_course_app
cd my_course_app
flutter pub add material_ui
```

The videos import Material widgets from `material_ui`:

```dart
import 'package:material_ui/material_ui.dart';
```

## 4. Use a lesson's code

1. Open the lesson folder, for example `sections/05-project-quiz-app/lessons/05.03-the-start-screen/`.
2. Copy everything inside `start/` into your project's `lib/` folder.
3. Run the app (`flutter run`, or F5 in VS Code) and follow the video.

## 5. Run a finished app

Each `final-app/` holds the app's `pubspec.yaml` and `lib/`. To add the platform folders and run it:

```bash
cd final-app
flutter create .
flutter pub get
flutter run
```

## 6. Dart-only lessons

Sections 1 and 2 are pure Dart. Run any program with:

```bash
dart run 01_hello.dart
```
