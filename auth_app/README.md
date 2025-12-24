# Flutter Authentication App

A beautiful Flutter application demonstrating authentication using the DummyJSON API with Dio package.

## Features

- ✅ User authentication with DummyJSON API
- ✅ Modern, gradient-based UI design
- ✅ Comprehensive error handling
- ✅ Loading states and animations
- ✅ Form validation
- ✅ User profile display
- ✅ State management with Provider

## Technologies Used

- **Flutter** - UI framework
- **Dio** - HTTP client for API calls
- **Provider** - State management
- **Google Fonts** - Custom typography

## API Integration

This app uses the [DummyJSON Authentication API](https://dummyjson.com/docs/auth#auth-login) for user login.

### Test Credentials

You can use these credentials to test the app:

- **Username:** `emilys`
- **Password:** `emilyspass`

Other test users from DummyJSON:
- Username: `michaelw` / Password: `michaelwpass`
- Username: `sophiab` / Password: `sophiabpass`

## Getting Started

### Prerequisites

- Flutter SDK (3.10.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone or download this project
2. Navigate to the project directory:
   ```bash
   cd auth_app
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── user_model.dart      # User data model
├── providers/
│   └── auth_provider.dart   # Authentication state management
├── services/
│   └── auth_service.dart    # API service with Dio
└── screens/
    ├── login_screen.dart    # Login UI
    └── home_screen.dart     # Dashboard UI
```

## Features Breakdown

### Authentication Flow
1. User enters credentials
2. Form validation
3. API call with loading indicator
4. Success: Navigate to dashboard
5. Failure: Display error message

### Error Handling
- Network errors
- Invalid credentials (401)
- Server errors (500)
- Timeout handling
- User-friendly error messages

### UI/UX Highlights
- Gradient backgrounds
- Smooth animations
- Responsive design
- Material Design 3
- Custom fonts (Poppins)
- Loading states
- Success/error feedback

## Assignment Requirements

✅ **Use DummyJSON API** - Implemented with `/auth/login` endpoint  
✅ **Use Dio Package** - HTTP client for all API calls  
✅ **Log in existing user** - Full login functionality  
✅ **Handle Success & Failure** - Comprehensive error handling with user feedback

## Screenshots

The app features:
- Modern login screen with gradient background
- Animated form fields
- User dashboard with profile information
- Clean, professional design

## License

This project is created for educational purposes.
