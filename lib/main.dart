// import 'package:flutter/material.dart';
// import 'screens/home_screen.dart';

// void main() {
//   runApp(const PotholeApp());
// }

// class PotholeApp extends StatelessWidget {
//   const PotholeApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Pothole Detector',
//       theme: ThemeData.dark(),
//       home: const HomeScreen(),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import 'screens/home_screen.dart';
// import 'services/settings_provider.dart';
// import 'services/notification_provider.dart';

// void main() {
//   runApp(const PotholeApp());
// }

// class PotholeApp extends StatelessWidget {
//   const PotholeApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => SettingsProvider()),
//         ChangeNotifierProvider(create: (_) => NotificationProvider()),
//         // Add other providers here as needed
//       ],
//       child: MaterialApp(
//         title: 'Pothole Detector',
//         theme: ThemeData.dark(),
//         home: const HomeScreen(),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:potholes_predictor/auth/screens/login_screen.dart';
import 'package:provider/provider.dart';

import 'screens/home_screen.dart';
import 'screens/profile/edit_profile_screen.dart';
import 'screens/support/contact_support_screen.dart';
import 'screens/settings/settings_screen.dart';

import 'services/settings_provider.dart';
import 'services/notification_provider.dart';

void main() {
  runApp(const PotholeApp());
}

class PotholeApp extends StatelessWidget {
  const PotholeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: MaterialApp(
        title: 'Pothole Detector',
        theme: ThemeData.dark(),
        home: LoginScreen(),
        routes: {
          //'/edit_profile': (context) => EditProfileScreen(),

          '/login': (context) => const LoginScreen(),
          '/contact_support': (context) => ContactSupportScreen(),
          '/settings': (context) => SettingsScreen(),
        },
      ),
    );
  }
}
