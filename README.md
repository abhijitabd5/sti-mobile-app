# Shahabuddin Training Institute - Admin App

Flutter admin mobile application for managing training institute operations.

## 🏗️ Architecture

**Clean Architecture** with **Feature-First** organization
- **Data Layer**: API calls, DTOs, repository implementations
- **Domain Layer**: Business entities, repository contracts  
- **Presentation Layer**: UI screens, widgets, Riverpod providers

## 📁 Folder Structure

```
lib/
├── core/                    # Shared infrastructure
│   ├── constants/          # API endpoints, app config
│   ├── theme/              # Material 3 theme
│   ├── widgets/            # Reusable UI components
│   ├── utils/              # Validators, formatters, helpers
│   ├── exceptions/         # Custom exceptions
│   └── navigation/         # Route guards, navigation
│
├── features/               # Feature modules
│   ├── auth/              # Authentication
│   ├── courses/           # Course management
│   ├── students/          # Student management
│   ├── transactions/      # Financial records
│   ├── enquiries/         # Inquiry management
│   ├── certificates/      # Certificate issuance
│   └── dashboard/         # Admin dashboard
│
├── services/              # Infrastructure services
│   ├── dio_client.dart           # HTTP client + interceptors
│   ├── secure_storage.dart       # Token storage
│   ├── session_manager.dart      # Session handling
│   └── logger_service.dart       # Logging
│
└── main.dart              # App entry point
```

## 🔑 Key Files

### Core Infrastructure
- `main.dart` - App initialization, error handling
- `core/theme/app_theme.dart` - Material 3 theming
- `core/navigation/app_router.dart` - Navigation + route guards

### Services
- `services/dio_client.dart` - HTTP client with auth interceptors
- `services/secure_storage.dart` - Encrypted token storage
- `services/session_manager.dart` - Authentication session management

### Authentication
- `features/auth/domain/entities/user.dart` - User entity + extensions
- `features/auth/presentation/providers/auth_state_provider.dart` - Auth state management
- `features/auth/presentation/screens/login_screen.dart` - Login UI

## 🛠️ Tech Stack

**Core**: Flutter, Dart, Riverpod (state management)
**Networking**: Dio, Connectivity Plus
**Storage**: Flutter Secure Storage, Shared Preferences  
**UI**: Material 3, Cached Network Image, SVG, Lottie
**Code Gen**: Freezed, JSON Serializable, Riverpod Generator

## 🔧 Key Utilities

### Core Utils
- `Validators` - Email, password, phone validation
- `DateFormatter` - Date/time formatting + parsing
- `ErrorHandler` - Dio exception handling

### Core Widgets  
- `AppButton` - Consistent button styles
- `AppTextField` - Consistent input fields
- `LoadingOverlay` - Loading indicators

### Core Constants
- `AppConstants` - App config, timeouts, formats
- `ApiEndpoints` - API endpoint definitions

## 🚀 Getting Started

```bash
# Install dependencies
flutter pub get

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Run app
flutter run
```

## 🔐 Authentication Flow

1. **App Launch**: Check stored token → validate with backend
2. **Login**: Submit credentials → store token → cache profile  
3. **Auto-inject**: Token added to all API requests via interceptor
4. **Session**: Persistent across app restarts
5. **Logout**: Clear token + cache → redirect to login

## 📱 Features

- **Dashboard**: Overview stats, quick actions, recent activities
- **Authentication**: Secure login with persistent sessions
- **Course Management**: CRUD operations for courses
- **Student Management**: Enrollment, progress tracking
- **Transaction Management**: Payment records
- **Enquiry Management**: Lead management
- **Certificate Management**: Issue and track certificates

## 🎯 Key Patterns

- **Single Source of Truth**: Centralized auth state
- **Repository Pattern**: Data access abstraction
- **Provider Pattern**: Dependency injection via Riverpod
- **Extension Methods**: Enhanced entity functionality
- **Error Boundaries**: Global error handling
- **Route Guards**: Protected navigation