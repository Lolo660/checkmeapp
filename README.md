# CheckMe - Todo App

A Flutter todo app with Riverpod state management, theme switching, and comprehensive todo management features.

## Features

- ✅ Login screen with email and password validation
- 🏠 Home screen with user welcome message
- ➕ Add todos with title, description, due date, and category
- ✅ Mark todos as complete
- 🗑️ Delete todos (long press)
- 📋 Todo details page
- 📅 Due date with overdue detection
- 🔎 Search todos
- 🗂️ Todo categories with filtering
- 🎨 Theme switching (Dark, Light, System)

## Getting Started

1. Install dependencies:
```bash
flutter pub get
```

2. If platform folders (android/, ios/, etc.) don't exist, generate them:
```bash
flutter create .
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point with theme and auth wrapper
├── models/
│   ├── todo_model.dart      # Todo data model with categories
│   └── user_model.dart      # User data model
├── providers/
│   ├── auth_provider.dart   # Authentication state management
│   ├── theme_provider.dart  # Theme mode state management
│   └── todo_provider.dart   # Todo CRUD operations and filtering
└── screens/
    ├── login_screen.dart    # Login with email/password validation
    ├── home_screen.dart     # Main todo list with search and filters
    ├── add_todo_screen.dart # Add/Edit todo form
    └── todo_details_screen.dart # Todo details and actions
```

## State Management

This app uses **Riverpod** for state management:
- **Global State**: User authentication, theme mode, and todo list are managed globally
- **Local State**: Form inputs and UI state are managed locally
- **Providers**: StateNotifierProvider for complex state, StateProvider for simple state

## Login Credentials

For testing purposes, you can use any email and password (validation is performed but no actual authentication is implemented).

