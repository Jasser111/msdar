import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme/app_theme.dart';
import 'core/services/auth_service.dart';
import 'features/auth/screens/welcome_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/signup_screen.dart';
import 'features/client/screens/client_dashboard.dart';
import 'features/entreprise/screens/entreprise_dashboard.dart';
import 'features/technicien/screens/technicien_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Check if already logged in and determine initial route
  final authService = AuthService();
  final loggedIn = await authService.isLoggedIn();
  final role = loggedIn ? await authService.getRole() : null;

  String initialRoute = '/';
  if (loggedIn && role != null) {
    switch (role.toUpperCase()) {
      case 'CLIENT':      initialRoute = '/client';      break;
      case 'ENTREPRISE':  initialRoute = '/entreprise';  break;
      case 'TECHNICIEN':  initialRoute = '/technicien';  break;
    }
  }

  runApp(AmzdarApp(initialRoute: initialRoute));
}

class AmzdarApp extends StatelessWidget {
  final String initialRoute;
  const AmzdarApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amzdar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialRoute: initialRoute,
      routes: {
        '/':           (_) => const WelcomeScreen(),
        '/login':      (_) => const LoginScreen(),
        '/signup':     (_) => const SignupScreen(),
        '/client':     (_) => const ClientDashboard(),
        '/entreprise': (_) => const EntrepriseDashboard(),
        '/technicien': (_) => const TechnicienDashboard(),
      },
    );
  }
}
