# College Automation Portal - Flutter App

A Flutter application converted from the web-based College Automation Portal. This app provides students with access to their academic information, attendance records, marks, and more.

## Features

- **Student Login**: Secure authentication for students
- **Dashboard**: Main navigation hub with side menu
- **Profile Section**: View personal details, education information, and parent details
- **Academic Register**: Daily attendance tracking with detailed calendar view
- **Attendance**: Summary of attendance statistics by subject
- **Internal Marks**: View internal assessment marks and totals
- **External Marks/Results**: Semester-wise grade reports with SGPA
- **Backlogs**: Track failed subjects and supplementary exam details
- **Responsive Design**: Optimized for various screen sizes

## Screenshots

The app features a modern, gradient-based design with:
- Animated background particles
- Glass-morphism effects
- Smooth transitions and animations
- Color-coded attendance and grades
- Interactive expandable sections

## Technical Stack

- **Flutter**: Cross-platform mobile app framework
- **Dart**: Programming language
- **Google Fonts**: Typography
- **Shared Preferences**: Local data storage
- **Material Design 3**: UI components and theming

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/
│   ├── home_screen.dart      # Login selection screen
│   ├── student_login_screen.dart  # Student authentication
│   └── student_dashboard_screen.dart  # Main dashboard
└── widgets/
    ├── animated_background.dart    # Animated particle effects
    ├── login_card.dart            # Expandable login cards
    ├── side_navigation.dart       # Navigation menu
    ├── profile_section.dart       # Student profile information
    ├── academic_register_section.dart  # Attendance calendar
    ├── attendance_section.dart    # Attendance summary
    ├── marks_section.dart         # Internal marks
    ├── results_section.dart       # External results
    └── backlogs_section.dart      # Backlog tracking
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd flutter_portal
```

2. Install dependencies:
```bash
flutter pub get
```

3. Create assets folder and add images:
```
assets/
├── images/
    ├── header.jpg
    ├── student_photo.jpg
    ├── student-logo.png
    └── teacher-logo.png
```

4. Run the app:
```bash
flutter run
```

## Usage

1. **Login**: Select "Student Portal" and enter credentials
2. **Navigation**: Use the side menu to switch between sections
3. **Profile**: View personal and academic information
4. **Academic Register**: Check daily attendance records
5. **Results**: View semester-wise grades and CGPA
6. **Backlogs**: Track failed subjects and supplementary exams

## Key Features

### Animated Background
- Floating particle effects
- Gradient overlays
- Smooth animations

### Interactive Elements
- Expandable login cards
- Collapsible profile sections
- Hover effects on navigation items
- Color-coded attendance (P/A) and grades

### Data Visualization
- Attendance tables with percentage calculations
- Grade color coding (S/A/B/C/D/E/F)
- SGPA and CGPA calculations
- Backlog tracking with totals

### Responsive Design
- Adaptive layouts for different screen sizes
- Scrollable tables for wide content
- Mobile-optimized navigation

## Customization

### Theming
Update the color scheme in `main.dart`:
```dart
theme: ThemeData(
  primaryColor: const Color(0xFF667eea),
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF667eea),
    primary: const Color(0xFF667eea),
    secondary: const Color(0xFF764ba2),
  ),
),
```

### Adding New Sections
1. Create a new widget in `widgets/`
2. Add navigation item in `side_navigation.dart`
3. Update `student_dashboard_screen.dart` to handle the new section

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions, please open an issue on the GitHub repository.
