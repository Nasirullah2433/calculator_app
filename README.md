# 📱 Flutter Calculator App

A simple calculator app built using **Flutter** and **BLoC State Management** with **Clean Architecture** principles.

---

## 🚀 Features

- Perform basic arithmetic operations: ➕ ➖ ✖️ ➗
- Clear input (`AC`) and delete last entry (`⌫`)
- Real-time expression evaluation
- Error handling for invalid inputs
- Clean Architecture (Domain, Data, Presentation layers)
- BLoC for state management

---

## 📂 Project Structure

lib/
├── core/ # Common utilities, constants
├── features/
│ └── calculator/
│ ├── data/ # Repository implementation
│ ├── domain/ # Entities & use cases
│ ├── presentation/
│ │ ├── bloc/ # Bloc, Events, States
│ │ ├── screens/ # UI Screens
│ │ └── widgets/ # Reusable Widgets
└── main.dart

---

## 🛠️ Technologies Used

- **Flutter** (UI framework)
- **BLoC** (State management)
- **Math Expressions** package (for calculations)

---

## 📦 Dependencies

Add these in your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  math_expressions: ^2.4.0

# Clone the repo
git clone https://github.com/yourusername/calculator_app.git

# Move into project folder
cd calculator_app

# Get dependencies
flutter pub get

# Run the app
flutter run


👨‍💻 Author

Developed by [Nasirullah] ✨
```
