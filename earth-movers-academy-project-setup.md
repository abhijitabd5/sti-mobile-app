# Earth Movers Training Academy - Admin App Setup Guide

**Project Type:** Flutter Admin Application  
**Target Platform:** Mobile (Android/iOS)  
**User Base:** Academy Administrators Only  
**Created:** April 2026

---

## 📋 Project Overview

### Business Context

An admin-only mobile application for Earth Movers Training Academy to manage:
- **Courses**: Create, update, and manage training courses
- **Students**: Enroll students, track progress, manage records
- **Transactions**: Record payments and financial transactions
- **Enquiries**: Handle student inquiries and communications
- **Certificates**: Issue and manage training certificates

### Key Constraints

- ✅ Admin-only access (no student-facing features)
- ✅ No payment gateway integration
- ✅ No OTP verification required
- ✅ Simple email/password authentication
- ✅ All features require authentication
- ✅ Offline-first not required (admin always online)

---

## 🏗️ Recommended Tech Stack

### Core Framework
- **Flutter**: Latest stable version
- **Dart**: Latest stable version

### Essential Dependencies

**State Management:**
- `flutter_riverpod` - Modern reactive state management
- `riverpod_annotation` + `riverpod_generator` - Code generation for providers

**Networking:**
- `dio` - HTTP client with interceptors
- `connectivity_plus` - Network status monitoring

**Secure Storage:**
- `flutter_secure_storage` - Encrypted token storage
- `shared_preferences` - Local preferences

**UI/UX:**
- `cached_network_image` - Image caching
- `flutter_svg` - SVG support
- `lottie` - Animations

**Utilities:**
- `intl` - Internationalization and formatting
- `logger` - Logging
- `freezed` + `json_serializable` - Immutable models and JSON serialization

**Dev Dependencies:**
- `build_runner` - Code generation
- `flutter_lints` - Linting rules

---

## 🏛️ Architecture Pattern

### Clean Architecture (Simplified)

```
lib/
├── core/                    # Shared infrastructure
│   ├── constants/          # API endpoints, app config
│   ├── theme/              # Material 3 theme
│   ├── widgets/            # Reusable widgets
│   ├── utils/              # Validators, formatters, helpers
│   ├── exceptions/         # Custom exceptions
│   └── navigation/         # Route guards, navigation
│
├── features/               # Feature modules
│   ├── auth/              # Authentication
│   │   ├── data/
│   │   │   ├── models/           # DTOs (API response models)
│   │   │   ├── datasources/      # API calls
│   │   │   └── repositories/     # Repository implementation
│   │   ├── domain/
│   │   │   ├── entities/         # Business models
│   │   │   └── repositories/     # Repository interface
│   │   └── presentation/
│   │       ├── screens/          # Login, forgot password
│   │       ├── widgets/          # Auth-specific widgets
│   │       └── providers/        # Auth state providers
│   │
│   ├── courses/           # Course management
│   ├── students/          # Student management
│   ├── transactions/      # Financial records
│   ├── enquiries/         # Inquiry management
│   ├── certificates/      # Certificate issuance
│   └── dashboard/         # Admin dashboard
│
├── services/              # Infrastructure services
│   ├── dio_client.dart           # HTTP client with interceptors
│   ├── secure_storage.dart       # Token storage
│   ├── session_manager.dart      # Session handling
│   └── logger_service.dart       # Logging
│
└── main.dart              # App entry point
```

### Why This Structure?

**Feature-First Organization:**
- Each feature is self-contained
- Easy to locate and modify feature code
- Clear boundaries between features

**Clean Architecture Layers:**
- **Data Layer**: API calls, data models, repository implementations
- **Domain Layer**: Business entities, repository contracts
- **Presentation Layer**: UI screens, widgets, state providers

**Shared Core:**
- Reusable components across features
- Consistent theming and styling
- Common utilities and helpers

---

## 🔐 Authentication Architecture

### Core Principle: Single Source of Truth

**Goal:** Keep authentication simple, reliable, and maintainable by centralizing all auth logic.

### Key Components

**1. Secure Storage Service**
- Store and retrieve authentication tokens securely
- Cache user profile data locally
- Provide methods to clear all stored data

**2. Session Manager**
- Initialize session on app launch (check stored token)
- Handle login flow (authenticate, store token, cache profile)
- Handle logout flow (clear token, clear cache)
- Refresh profile data when needed

**3. Auth State Provider**
- Single provider managing authentication state
- Exposes current user and authentication status
- Triggers session manager operations
- Updates UI reactively

**4. HTTP Client with Interceptors**
- Automatically inject auth token in all requests
- Handle 401 responses (token expired → logout)
- Centralized error handling

**5. Route Guard**
- Protect all routes requiring authentication
- Redirect to login if not authenticated
- Show splash screen during initialization

### Authentication Flow

**App Launch:**
1. Check secure storage for saved token
2. If token exists, validate with backend
3. If valid, load profile and set authenticated state
4. If invalid or missing, show login screen

**Login:**
1. Submit credentials to backend
2. Receive token and profile data
3. Store token securely
4. Cache profile data
5. Update auth state to authenticated

**Logout:**
1. Call logout endpoint (optional)
2. Clear secure storage
3. Clear cached data
4. Update auth state to unauthenticated
5. Navigate to login screen

**Token Management:**
- Store token in encrypted storage (flutter_secure_storage)
- Auto-inject token in HTTP headers via Dio interceptor
- On 401 response, clear session and redirect to login
- No complex token refresh (admin app, simple approach)

### Benefits

✅ Single source of truth for auth state  
✅ Automatic token injection in API calls  
✅ Persistent sessions across app restarts  
✅ Secure encrypted token storage  
✅ Profile data cached locally  
✅ All routes protected automatically  
✅ Simple logout clears everything  
✅ No complex token refresh logic

---

## 📦 Feature Module Pattern

### Standard Structure

Each feature follows the same pattern for consistency:

```
lib/features/[feature_name]/
├── data/
│   ├── models/              # DTOs (API response models)
│   ├── datasources/         # API calls
│   └── repositories/        # Repository implementation
├── domain/
│   ├── entities/            # Business models
│   └── repositories/        # Repository interface
└── presentation/
    ├── screens/             # Full-page screens
    ├── widgets/             # Feature-specific widgets
    └── providers/           # State providers
```

### Layer Responsibilities

**Data Layer:**
- Define DTOs matching API response structure
- Make HTTP requests via data sources
- Implement repository contracts
- Transform DTOs to domain entities

**Domain Layer:**
- Define business entities (clean models)
- Define repository interfaces (contracts)
- Business logic and validation rules

**Presentation Layer:**
- Build UI screens and widgets
- Manage UI state with Riverpod providers
- Handle user interactions
- Display data from providers

### Implementation Flow

1. **Create DTO** - Matches API response structure, uses `freezed` and `json_serializable`
2. **Create Entity** - Business model, may differ from DTO, includes `fromDto` factory
3. **Create Data Source** - Makes API calls using DioClient, returns DTOs
4. **Create Repository** - Implements interface, transforms DTOs to entities, handles errors
5. **Create Provider** - Exposes data to UI, manages state, provides mutation methods
6. **Build UI** - Watches providers, handles loading/error/data states

### Why Separate DTOs and Entities?

- **Separation of Concerns**: API structure ≠ Business logic
- **Flexibility**: API changes don't affect business logic
- **Type Safety**: Compile-time checks for transformations
- **Testability**: Easy to mock and test

---

## 🎯 State Management with Riverpod

### Provider Types

**Provider** - Immutable dependencies (services, repositories)  
**FutureProvider** - Async data fetching (one-time loads)  
**NotifierProvider** - Mutable state (counters, toggles)  
**AsyncNotifierProvider** - Async mutable state (auth, complex state)

### Key Patterns

**Dependency Injection:**
- Use `Provider` to expose services and repositories
- Inject dependencies via `ref.watch()` or `ref.read()`

**Family Providers:**
- Parameterized providers for detail views
- Example: `courseProvider.family<Course, int>`

**Auto-Dispose:**
- Use `.autoDispose` for temporary state
- Automatically cleans up when no longer watched

**Code Generation:**
- Use `@riverpod` annotation with `riverpod_generator`
- Reduces boilerplate, improves type safety

---

## 🎨 UI/UX Guidelines

### Material Design 3

- Use Flutter's built-in Material 3 theming
- Define `ColorScheme.fromSeed()` for consistent colors
- Configure component themes (AppBar, Card, Input, Button)
- Support both light and dark themes

### Common Reusable Widgets

Create in `lib/core/widgets/`:
- **app_button.dart** - Consistent button styles
- **app_text_field.dart** - Consistent input fields
- **app_card.dart** - Consistent card layouts
- **loading_overlay.dart** - Loading indicators
- **error_display.dart** - Error messages
- **empty_state.dart** - Empty list states

### Design Principles

- Consistent spacing and padding
- Clear visual hierarchy
- Accessible color contrast
- Responsive layouts
- Loading states for all async operations
- Error handling with user-friendly messages

---

## 🔧 Essential Utilities

### 1. Validators (`lib/core/utils/validators.dart`)
- Email validation
- Required field validation
- Phone number validation
- Custom validation rules
- Composable validators

### 2. Error Handler (`lib/core/utils/error_handler.dart`)
- Parse Dio exceptions
- Extract user-friendly error messages
- Handle network errors
- Handle server errors
- Centralized error transformation

### 3. Date Formatter (`lib/core/utils/date_formatter.dart`)
- Format dates (dd MMM yyyy)
- Format times (hh:mm a)
- Format date-time combinations
- Relative time (2 hours ago, yesterday)

### 4. Logger Service (`lib/services/logger_service.dart`)
- Debug logging
- Info logging
- Error logging with stack traces
- Conditional logging (debug mode only)

---

## 📱 App Modules

### 1. Dashboard
- Overview statistics
- Recent activities
- Quick actions
- Notifications

### 2. Course Management
- List, create, edit, delete courses
- View course details
- Assign instructors
- Set schedules

### 3. Student Management
- List, enroll, edit students
- View student profiles
- Track progress
- Manage documents

### 4. Transaction Management
- Record payments
- View history
- Generate receipts
- Filter and search

### 5. Enquiry Management
- List and add enquiries
- Update status
- Follow-up reminders
- Convert to enrollment

### 6. Certificate Management
- Issue certificates
- View issued certificates
- Download/share
- Certificate templates

---

## 🚀 Project Setup Steps

### 1. Create Project
```bash
flutter create earth_movers_academy_admin
cd earth_movers_academy_admin
```

### 2. Add Dependencies
Update `pubspec.yaml` with all dependencies listed in Tech Stack section

### 3. Create Folder Structure
```bash
mkdir -p lib/core/{constants,theme,widgets,utils,exceptions,navigation}
mkdir -p lib/features/{auth,courses,students,transactions,enquiries,certificates,dashboard}/{data/{models,datasources,repositories},domain/{entities,repositories},presentation/{screens,widgets,providers}}
mkdir -p lib/services
```

### 4. Setup Core Infrastructure
- Constants (API endpoints, app config)
- Theme (Material 3 configuration)
- Services (DioClient, SecureStorage, SessionManager, Logger)
- Utilities (Validators, ErrorHandler, DateFormatter)

### 5. Implement Authentication First
- Build auth module following the architecture
- Implement SecureStorage, SessionManager, AuthProvider
- Create login screen and route guard
- Test authentication flow thoroughly

### 6. Build Feature Modules Incrementally
- Start with Dashboard (simple overview)
- Add Course Management
- Add Student Management
- Add remaining modules

### 7. Testing
- Unit tests for repositories
- Widget tests for screens
- Integration tests for critical flows

---

## ✅ Best Practices

### Code Quality
- Use `const` constructors wherever possible
- Follow Dart naming conventions
- Add comments for complex logic
- Use `freezed` for immutable models
- Run `flutter analyze` regularly

### State Management
- Use Riverpod for all state
- Prefer `ConsumerWidget` over `StatefulWidget`
- Use `autoDispose` for temporary state
- Invalidate providers after mutations

### API Integration
- Always use DTOs for API responses
- Transform DTOs to entities in repositories
- Handle all error cases
- Add request/response logging
- Validate responses

### Security
- Store tokens in flutter_secure_storage
- Never log sensitive data
- Validate all user inputs
- Use HTTPS for all API calls
- Implement proper logout

### UI/UX
- Show loading indicators
- Display meaningful error messages
- Add empty states
- Implement pull-to-refresh
- Confirm destructive actions

### Performance
- Use `ListView.builder` for long lists
- Cache network images
- Lazy load data
- Dispose controllers
- Avoid unnecessary rebuilds

---

## 🔄 Development Workflow

### Daily Development
1. Pull latest code
2. Run `flutter pub get`
3. Run `flutter analyze`
4. Develop feature
5. Test manually
6. Commit with meaningful message

### Before Committing
```bash
flutter format .
flutter analyze
flutter test
```

### Code Generation
```bash
# One-time generation
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode (auto-generate)
flutter pub run build_runner watch --delete-conflicting-outputs
```

---

## 🎉 Summary

This setup provides:

✅ **Simple, robust authentication** - Centralized session management  
✅ **Scalable architecture** - Clean separation of concerns  
✅ **Type-safe state management** - Riverpod with code generation  
✅ **Consistent patterns** - Every feature follows same structure  
✅ **Developer-friendly** - Clear guidelines, reusable utilities  
✅ **Production-ready** - Security, error handling, logging built-in

**Start with authentication, then build features incrementally. Keep it simple, keep it consistent.**

---

**Document Version:** 1.0  
**Last Updated:** April 2026
