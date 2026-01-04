
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
// If you run `flutterfire configure` it will generate `lib/firebase_options.dart`.
// After generating, uncomment the import line below and the `initializeApp` call in main().
import 'firebase_options.dart';

import 'login_screen.dart'; // Dosya ismine göre kontrol et

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase using the generated `firebase_options.dart`.
  // We created a minimal `lib/firebase_options.dart` from `android/app/google-services.json`.
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    print('Firebase initialized with DefaultFirebaseOptions.currentPlatform');
  } catch (e, st) {
    // Initialization failed — print details to help debugging
    print('Firebase.initializeApp error: $e');
    print(st);
  }

  // Sanity check: make sure at least one Firebase app was created
  if (Firebase.apps.isEmpty) {
    print('\nWARNING: No Firebase App was initialized (Firebase.apps is empty).');
  }

  runApp(ParcaBulApp());
}

class ParcaBulApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Parça Bul',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.yellow[700],
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.yellow[700],
          foregroundColor: Colors.black,
        ),
      ),
      // Uygulama ilk açıldığında LoginScreen sayfasını açar
      home: LoginScreen(), 
    );
  }
}