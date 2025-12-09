# MySlides - AI-Powered Presentation Generator

A Flutter application that uses the MagicSlides API to generate professional presentations from topics using artificial intelligence.

## Features

- **User Authentication**: Secure signup/login with Supabase
- **AI-Powered Generation**: Create presentations using GPT-4, GPT-3.5, or DeepSeek
- **Multiple Templates**: Choose from default or editable presentation templates
- **Advanced Options**: Customize AI models, images, language, and audience
- **PDF Preview**: View generated presentations in-app
- **File Download**: Save presentations to device storage
- **Dark/Light Mode**: Toggle between themes
- **Responsive UI**: Modern, clean interface with animations

## Screenshots

*Add screenshots here after building the app*

## Architecture

- **Frontend**: Flutter with Material Design 3
- **State Management**: Provider pattern
- **Authentication**: Supabase Auth
- **Database**: Supabase (PostgreSQL)
- **API Integration**: MagicSlides REST API
- **PDF Viewing**: Syncfusion PDF Viewer
- **File Downloads**: Custom download service with permissions

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user_model.dart
│   └── presentation_model.dart
├── services/                 # Business logic services
│   ├── supabase_config.dart
│   ├── auth_service.dart
│   ├── magic_slides_service.dart
│   └── download_service.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   ├── presentation_provider.dart
│   └── theme_provider.dart
├── screens/                  # UI screens
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   ├── presentation_result_screen.dart
│   └── splash_screen.dart
├── widgets/                  # Reusable UI components
│   ├── template_selector.dart
│   └── advanced_options.dart
└── utils/                    # Utilities and constants
    ├── constants.dart
    └── validators.dart
```

## Setup Instructions

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Android Studio / VS Code
- Android device or emulator
- Supabase account
- MagicSlides API access

### 1. Clone the Repository

```bash
git clone <repository-url>
cd my_slides
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Supabase

1. Create a new project at [supabase.com](https://supabase.com)
2. Get your project URL and anon key
3. Update `lib/services/supabase_config.dart`:

```dart
static const String supabaseUrl = 'YOUR_SUPABASE_URL';
static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
```

### 4. Configure MagicSlides API

1. Get your access ID from MagicSlides
2. Update `lib/services/magic_slides_service.dart`:

```dart
static const String accessId = 'YOUR_MAGIC_SLIDES_ACCESS_ID';
```

### 5. Run the Application

```bash
flutter run
```

## Configuration Files to Update

Before running the app, make sure to update these configuration files with your actual credentials:

1. **Supabase Configuration** (`lib/services/supabase_config.dart`)
   - Replace `YOUR_SUPABASE_URL` with your Supabase project URL
   - Replace `YOUR_SUPABASE_ANON_KEY` with your Supabase anon key

2. **MagicSlides Configuration** (`lib/services/magic_slides_service.dart`)
   - Replace `YOUR_MAGIC_SLIDES_ACCESS_ID` with your MagicSlides access ID

## Building APK

To build a release APK:

```bash
flutter build apk --release
```

The APK will be generated at: `build/app/outputs/flutter-apk/app-release.apk`

## Supported Platforms

- ✅ Android
- ✅ iOS (with minor configuration changes)
- ✅ Web (with limitations on file downloads)

## Dependencies

### Core Dependencies
- `flutter`: SDK
- `supabase_flutter`: Authentication and database
- `provider`: State management
- `http` & `dio`: HTTP requests

### UI Dependencies
- `syncfusion_flutter_pdfviewer`: PDF viewing
- `lottie`: Animations
- `flutter_spinkit`: Loading indicators

### Utility Dependencies
- `path_provider`: File system access
- `permission_handler`: Android permissions
- `shared_preferences`: Local storage
- `email_validator`: Email validation

## Known Issues

1. **File Downloads on iOS**: May require additional configuration for file access
2. **PDF Viewing**: Some PDF files might not display correctly depending on format
3. **Network Connectivity**: App requires stable internet connection for API calls

## API Reference

The app integrates with the MagicSlides API:
- **Endpoint**: `https://api.magicslides.app/public/api/ppt_from_topic`
- **Method**: POST
- **Documentation**: [MagicSlides API Docs](https://www.magicslides.app/docs-api)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions:
- Create an issue in the repository
- Check the documentation
- Contact the development team

## Version History

- **v1.0.0**: Initial release with core features
  - User authentication
  - Presentation generation
  - PDF viewing and downloads
  - Dark/light mode support