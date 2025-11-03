import 'package:go_router/go_router.dart';
import '../../features/login/login.dart';
import '../../features/home/home.dart';

class AppRoutes {
  // Named route constants
  static const String login = '/login';
  static const String home = '/home';

  // GoRouter configuration
  static final GoRouter router = GoRouter(
    initialLocation: login,

    routes: [
      GoRoute(path: login, name: 'login', builder: (context, state) => const Login()),
      GoRoute(path: home, name: 'home', builder: (context, state) => const Home()),
    ],
  );
}
