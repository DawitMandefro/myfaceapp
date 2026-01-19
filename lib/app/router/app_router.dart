import 'package:facebook/core/auth_gate.dart';
import 'package:facebook/main.dart';
import 'package:facebook/screens/login.dart';
import 'package:facebook/screens/profile.dart';
import 'package:facebook/screens/signup.dart';
import 'package:facebook/screens/explore.dart';
import 'package:facebook/screens/messages.dart';
import 'package:facebook/screens/notifications.dart';
import 'package:facebook/screens/create_post_screen.dart';
import 'package:facebook/screens/settings.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: '/auth_gate',
  routes: [
    GoRoute(
      path: '/auth_gate',
      builder: (context, state) => const AuthGate(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const FacebookApp(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const Login(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const Signup(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const Profile(),
    ),
    GoRoute(
      path: '/explore',
      builder: (context, state) => const Explore(),
    ),
    GoRoute(
      path: '/messages',
      builder: (context, state) => const Messages(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: '/create_post',
      builder: (context, state) => const CreatePostScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
