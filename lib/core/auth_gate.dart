import 'package:facebook/main.dart';
import 'package:facebook/screens/login.dart';
import 'package:facebook/splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    // If Firebase isn't initialized in the test environment, show splash
    try {
      if (Firebase.apps.isEmpty) {
        return const SplashScreen();
      }
    } catch (e) {
      return const SplashScreen();
    }

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 1️⃣ Still checking
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        }

        // 2️⃣ User logged in
        if (snapshot.hasData) {
          return const FacebookApp();
        }

        // 3️⃣ User not logged in
        return const Login();
      },
    );
  }
}
