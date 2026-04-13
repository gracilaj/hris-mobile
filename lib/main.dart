import 'package:flutter/material.dart';

import 'screens/qr_attendance_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HrisMobileApp());
}

/// Demo token: replace with login flow (shared_preferences + your auth API).
class HrisMobileApp extends StatelessWidget {
  const HrisMobileApp({super.key});

  static const String demoToken = String.fromEnvironment(
    'HRIS_TOKEN',
    defaultValue: '',
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HRIS Attendance',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF047857),
        ),
        useMaterial3: true,
      ),
      home: demoToken.isEmpty
          ? const _TokenPlaceholder()
          : QrAttendanceScreen(authToken: demoToken),
    );
  }
}

class _TokenPlaceholder extends StatelessWidget {
  const _TokenPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HRIS Attendance')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Set an API token to use the scanner.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 12),
            Text(
              'After logging in on the web app, copy the Bearer token and run:\n\n'
              'flutter run --dart-define=HRIS_TOKEN=your_token_here\n\n'
              'Or implement login in this app calling POST /api/v1/auth/login.',
              style: TextStyle(fontSize: 14, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
