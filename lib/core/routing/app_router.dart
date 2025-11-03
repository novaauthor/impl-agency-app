import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/login/login.dart';
import '../../features/home/home.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (BuildContext context, GoRouterState state) => const Login(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (BuildContext context, GoRouterState state) => const Home(),
      ),
    ],
  );
}
