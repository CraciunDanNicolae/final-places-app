import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:improved_places_app/firebase_options.dart';
import 'package:improved_places_app/screens/auth_screen.dart';
import 'package:improved_places_app/screens/places.dart';


const Color primaryPurple     = Color(0xFF4A3F8F);
const Color accentTeal        = Color(0xFF2EC4B6);
const Color accentTealLight   = Color(0xFFE0F7F5);
const Color background        = Color(0xFFF8F8FC);
const Color cardBackground    = Color(0xFFFFFFFF);
const Color borderColor       = Color(0xFFE2E0F0);
const Color textPrimary       = Color(0xFF1C1B33);
const Color textSecondary     = Color(0xFF9391A8);

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: background,

  colorScheme: const ColorScheme.light(
    primary: primaryPurple,
    secondary: accentTeal,
    tertiary: accentTealLight,
    surface: cardBackground,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: textPrimary,
    outline: borderColor,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: primaryPurple,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.3,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: accentTeal,
      foregroundColor: Colors.white,
      elevation: 0,
      shadowColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: primaryPurple,
      side: const BorderSide(color: borderColor, width: 1.5),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      textStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: primaryPurple,
      textStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),


  inputDecorationTheme: InputDecorationTheme(
    filled: false,
    labelStyle: const TextStyle(color: textSecondary, fontSize: 14),
    hintStyle: const TextStyle(color: textSecondary, fontSize: 14),
    enabledBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: borderColor, width: 1.5),
    ),
    focusedBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: primaryPurple, width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 10),
  ),

  iconTheme: const IconThemeData(
    color: primaryPurple,
    size: 22,
  ),

  textTheme: const TextTheme(
    headlineMedium: TextStyle(
      color: textPrimary,
      fontSize: 22,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.3,
    ),
    titleMedium: TextStyle(
      color: textPrimary,
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
    bodyMedium: TextStyle(
      color: textPrimary,
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      color: textSecondary,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    ),
  ),

  dividerTheme: const DividerThemeData(
    color: borderColor,
    thickness: 1,
    space: 1,
  ),
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      title: 'Flutter Demo',
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshots) {
          if (snapshots.hasData) {
            return PlacesScreen();
          } else {
            return AuthScreen();
          }
        },
      ),
    );
  }
}
