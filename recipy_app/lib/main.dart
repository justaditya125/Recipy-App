import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipy_app/stores/recipe_store.dart';
import 'package:recipy_app/stores/auth_store.dart';
import 'package:recipy_app/screens/home_screen.dart';
import 'package:recipy_app/screens/favorites_screen.dart';
import 'package:recipy_app/screens/login_screen.dart';
import 'package:recipy_app/screens/signup_screen.dart';

void main() async {
  // Ensure that plugin initialization is done
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    MultiProvider(
      providers: [
        Provider<RecipeStore>(
          create: (_) => RecipeStore(),
        ),  
        Provider<AuthStore>(
          create: (_) => AuthStore(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Book',
      theme: ThemeData(
        // Professional color scheme for a recipe app
        primarySwatch: Colors.deepOrange,
        primaryColor: const Color(0xFFE65100), // Deep orange
        scaffoldBackgroundColor: const Color(0xFFFFF8F0), // Light cream background
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE65100), // Deep orange
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.deepOrange,
        ).copyWith(
          secondary: const Color(0xFF4CAF50), // Green for accents
          background: const Color(0xFFFFF8F0), // Light cream
          surface: Colors.white,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onBackground: Colors.brown,
          onSurface: Colors.brown,
        ),
        // Text theme with professional styling
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.brown,
          ),
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.brown,
          ),
          headlineSmall: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.brown,
          ),
          titleLarge: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.brown,
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.brown,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: Colors.brown,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.brown,
          ),
        ),
        // Button theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE65100), // Deep orange
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        // Icon theme
        iconTheme: const IconThemeData(
          color: Colors.brown,
        ),
        // Input decoration theme for text fields
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            borderSide: BorderSide(
              color: Color(0xFFE65100),
              width: 2,
            ),
          ),
        ),
      ),
      home: const AuthWrapper(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/favorites': (context) => const FavoritesScreen(),
      },
      // Add error widget builder to catch layout errors
      builder: (context, widget) {
        // Wrap the entire app with a GestureDetector to hide keyboard on tap
        return GestureDetector(
          onTap: () {
            // Hide keyboard when tapping anywhere on the screen
            FocusScope.of(context).unfocus();
          },
          child: ErrorBoundary(
            child: widget ?? const SizedBox(),
          ),
        );
      },
    );
  }
}

class ErrorBoundary extends StatelessWidget {
  final Widget child;

  const ErrorBoundary({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use a regular widget instead of MaterialApp to avoid theme conflicts
    return Builder(
      builder: (context) {
        // Add global error handling for layout issues
        ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
          // Log the error for debugging
          FlutterError.dumpErrorToConsole(errorDetails);
          
          // Check if it's a layout overflow error
          if (errorDetails.exception.toString().contains('overflowed')) {
            return Material(
              color: const Color(0xFFFFF8F0), // Use app background color
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.warning,
                      size: 48,
                      color: Color(0xFFE65100), // Use app primary color
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Layout Adjustment Needed',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown, // Use app text color
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Some content may be adjusted to fit properly',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        // Try to rebuild the widget tree
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          // This will trigger a rebuild
                        });
                      },
                      child: const Text('Continue'),
                    ),
                  ],
                ),
              ),
            );
          }
          
          // Default error handling
          return Material(
            color: const Color(0xFFFFF8F0), // Use app background color
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: Color(0xFFE65100), // Use app primary color
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Layout Error',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown, // Use app text color
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Some content may not display properly',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The app will continue to work',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Try to restart the app
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const MyApp()),
                        (route) => false,
                      );
                    },
                    child: const Text('Restart App'),
                  ),
                ],
              ),
            ),
          );
        };
        return child;
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authStore = Provider.of<AuthStore>(context);
    
    return FutureBuilder<bool>(
      future: authStore.checkAuthStatus(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        
        if (authStore.currentUser != null) {
          return const HomeScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
