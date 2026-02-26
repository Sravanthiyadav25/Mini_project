import 'package:flutter/material.dart';
import 'package:smart_notification_analyzer/models/models.dart';
import 'package:smart_notification_analyzer/models/database_service.dart';
import 'screens/home_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/app_permissions_screen.dart';
import 'screens/auth/security_check_screen.dart';
import 'screens/auth/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserDatabaseService.initializeDatabase();
  runApp(const SmartApp());
}

class SmartApp extends StatefulWidget {
  const SmartApp({super.key});

  @override
  State<SmartApp> createState() => _SmartAppState();
}

class _SmartAppState extends State<SmartApp> {
  late Future<User?> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = UserDatabaseService.getCurrentUser();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<User?>(
      future: _userFuture,
      builder: (context, snapshot) {
        Widget home = const SignupScreen();

        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.data != null) {
            home = HomeScreen(user: snapshot.data);
          }
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Smart Notification Analyzer',
          theme: ThemeData(
            useMaterial3: true,
            primarySwatch: Colors.indigo,
            appBarTheme: const AppBarTheme(elevation: 2, centerTitle: true),
          ),
          home: home,
          onGenerateRoute: (settings) {
            switch (settings.name) {
              case '/signup':
                return _buildPageRoute(const SignupScreen());
              case '/app-permissions':
                final user = settings.arguments as User;
                return _buildPageRoute(AppPermissionsScreen(user: user));
              case '/security-check':
                final user = settings.arguments as User;
                return _buildPageRoute(SecurityCheckScreen(user: user));
              case '/home':
                final user = settings.arguments as User?;
                return _buildPageRoute(HomeScreen(user: user));
              case '/settings':
                final user = settings.arguments as User;
                return _buildPageRoute(SettingsScreen(user: user));
              default:
                return null;
            }
          },
        );
      },
    );
  }

  /// Smooth slide transition route builder
  PageRoute _buildPageRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
              .animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeInOutCubic,
                ),
              ),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}
